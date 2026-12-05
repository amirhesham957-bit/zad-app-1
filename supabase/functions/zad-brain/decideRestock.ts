// decideRestock.ts — ٧٫١٢ (E33-12): «الرز والخضار هيخلصوا قبل الويك إند، وعرض كذا يوفر كذا». قراءة بس.
//
//   - مين هيخلص: توقع المخزن (pantryForecast) قبل أول يوم ويك إند في بلد العميل.
//   - التوفير: رقم بس لو ليه سعر مرجعي بمصدر وتاريخ — سعر قبل الخصم من مصدر العرض، أو فاتورته هو لنفس العبوة
//     (paidBefore). غير كده السعر لوحده.
//   - الصحة وزن بسبب ظاهر، مش منع: ملاحظة حساسية في البيت بتأخّر العرض ومابتشيلوش. المطابقة هنا في السيرفر،
//     والموديل بياخد اسم المكوّن بس — من غير أسامي ولا تشخيص ولا تاريخ.

import type { SupabaseClient } from "jsr:@supabase/supabase-js@2";
import { acceptStoredDeal } from "../_shared/dealFreshness.ts";
import { offerValue } from "../_shared/or/offerValue.ts";
import { type LevelReading, pantryForecast } from "../_shared/or/pantryForecast.ts";
import { loadPaidRows, type PaidRow, paidBefore } from "./ownPurchasePrice.ts";
import { offerMatchesNeed } from "./productIdentity.ts";
import { isAllergyNote } from "./pinnedFacts.ts";
import { dealCountry } from "./tasteDeals.ts";

export const MAX_RUNNING_OUT = 6;
const NEED_PROB = 0.9;
/** وزن العرض اللي فيه مكوّن عليه ملاحظة حساسية: بيتأخر، مابيتشالش. */
export const HEALTH_WEIGHT = 0.5;

const FRIDAY_WEEKEND = new Set(["EG", "SA", "KW", "QA", "BH", "OM", "JO", "IQ", "DZ", "LY", "SD", "SY", "YE", "PS"]);

/** كام يوم على أول يوم في الويك إند الجاي (١–٧). [today] = YYYY-MM-DD بتوقيت العميل. نقي. */
export function daysToWeekend(today: string, country: string): number {
  const day = new Date(`${today}T00:00:00Z`).getUTCDay();
  const start = FRIDAY_WEEKEND.has(country) ? 5 : 6;
  return ((start - day + 7) % 7) || 7;
}

export interface ForecastRow {
  item_name: string;
  quantity: number | string;
  prior_daily: number | string | null;
  readings: LevelReading[] | null;
}

export interface RunningOut {
  name: string;
  daysLeft: number;
}

/** اللي هيخلص قبل [horizon] يوم، الأقرب الأول. من غير معدل استهلاك = مش معروف، مش «هيخلص» (إلا لو خلص). نقي. */
export function runningOut(rows: readonly ForecastRow[], horizon: number, nowMs: number): RunningOut[] {
  return rows
    .map((r) => {
      const qty = Number(r.quantity);
      if (Number.isFinite(qty) && qty <= 0) return { name: r.item_name, daysLeft: 0 };
      const f = pantryForecast(qty, r.readings ?? [], Number(r.prior_daily ?? 0), nowMs);
      return f.daysLeft === null ? null : { name: r.item_name, daysLeft: f.daysLeft };
    })
    .filter((r): r is RunningOut => !!r && !!r.name && r.daysLeft <= horizon)
    .sort((a, b) => a.daysLeft - b.daysLeft || a.name.localeCompare(b.name))
    .slice(0, MAX_RUNNING_OUT);
}

// المكوّن: اسمه اللي بيتقال، وكلمته في ملاحظة الحساسية، وكلماته في اسم المنتج.
const ALLERGENS: Array<[string, RegExp, RegExp]> = [
  ["ألبان", /لبن|البان|ألبان|حليب|لاكتوز|dairy|milk|lactose/i, /لبن|حليب|جبن|زبادي|قشط|سمنه|زبده|milk|cheese|yogh?urt|butter/i],
  ["بيض", /بيض|egg/i, /بيض|egg|مايونيز/i],
  ["فول سوداني", /سوداني|peanut/i, /سوداني|peanut/i],
  ["مكسرات", /مكسرات|لوز|بندق|كاجو|فستق|nut/i, /مكسرات|لوز|بندق|كاجو|فستق|عين الجمل|almond|cashew|hazelnut|\bnuts?\b/i],
  ["قمح وجلوتين", /قمح|جلوتين|gluten|wheat/i, /قمح|دقيق|مكرون|عيش|خبز|بسكويت|wheat|flour|pasta|bread/i],
  ["سمك", /سمك|اسماك|أسماك|fish/i, /سمك|تونه|تونة|سردين|رنجه|fish|tuna/i],
  ["قشريات", /جمبري|قشريات|shellfish|shrimp/i, /جمبري|استاكوزا|كابوريا|shrimp|prawn/i],
  ["سمسم", /سمسم|sesame/i, /سمسم|طحين|حلاوه طحينيه|sesame|tahin/i],
  ["صويا", /صويا|soy/i, /صويا|soy/i],
];

const fold = (s: string) => s.replace(/ة/g, "ه").replace(/[أإآ]/g, "ا");

/** المكوّنات اللي عليها ملاحظة حساسية في البيت. نقي. */
export function allergensIn(notes: readonly string[]): string[] {
  const text = notes.filter(isAllergyNote).join(" \n ");
  return ALLERGENS.filter(([, note]) => note.test(text)).map(([label]) => label);
}

/** أول مكوّن من [avoid] باين في اسم المنتج، أو null. نقي. */
export function healthFlag(item: string, avoid: readonly string[]): string | null {
  const name = fold(item);
  return ALLERGENS.find(([label, , product]) => avoid.includes(label) && (product.test(item) || product.test(name)))?.[0] ?? null;
}

export interface DecisionDeal {
  store: string;
  item_name: string;
  price: number | string;
  price_before?: number | string | null;
  currency?: string | null;
  source_kind: string;
  source_url?: string | null;
  valid_until?: string | null;
  found_at?: string | null;
}

export interface Pick {
  deal: DecisionDeal;
  saving: number | null;
  /** السعر المرجعي بمصدره وتاريخه، أو null. */
  basis: string | null;
  flag: string | null;
  value: number;
}

const day = (s: string | null | undefined) => /^\d{4}-\d{2}-\d{2}/.exec(String(s ?? ""))?.[0] ?? null;

/** أحسن عرض للصنف: القيمة = التوفير × الاحتياج (offerValue) × وزن الصحة؛ من غير توفير معروف الأرخص. نقي. */
export function bestOffer(
  need: string, deals: readonly DecisionDeal[], paid: readonly PaidRow[], avoid: readonly string[],
): Pick | null {
  const picks: Pick[] = deals
    .filter((d) => d.store && Number(d.price) > 0 && offerMatchesNeed(need, d.item_name))
    .map((deal) => {
      const price = Number(deal.price);
      const mine = paidBefore(paid, deal.item_name, price, deal.currency);
      const before = Number(deal.price_before);
      const url = /^https:\/\/\S{4,500}$/.test(String(deal.source_url ?? "")) ? String(deal.source_url) : null;
      const seen = day(deal.found_at);
      let usual: number | null = null;
      let basis: string | null = null;
      if (mine?.cheaper_by && day(mine.at)) {
        usual = mine.price;
        basis = `قصاد ${mine.price} ${deal.currency ?? ""} ${mine.by_house ? "اللي البيت دفعه" : "اللي دفعه"} يوم ${day(mine.at)} (فاتورة)`;
      } else if (before > price && url && seen) {
        usual = before;
        basis = `قصاد سعره قبل الخصم ${before} ${deal.currency ?? ""} — ${deal.store}، اتشاف ${seen}، ${url}`;
      }
      const saving = usual === null ? null : Math.round((usual - price) * 100) / 100;
      const flag = healthFlag(deal.item_name, avoid);
      const value = offerValue({ id: deal.item_name, price, usualPrice: usual ?? price, needProb: NEED_PROB, annoyance: 0 }) *
        (flag ? HEALTH_WEIGHT : 1);
      return { deal, saving, basis, flag, value };
    });
  // نفس القيمة: اللي من غير وزن صحي الأول، وبعده الأرخص.
  picks.sort((a, b) => b.value - a.value || Number(!!a.flag) - Number(!!b.flag) || Number(a.deal.price) - Number(b.deal.price));
  return picks[0] ?? null;
}

/** نص الأداة. نقي. */
export function describeDecision(
  out: readonly RunningOut[], horizon: number, picks: ReadonlyMap<string, Pick>, avoid: readonly string[],
): string {
  if (!out.length) return `مفيش صنف متوقع يخلص قبل الويك إند (بعد ${horizon} يوم) حسب قرايات المخزن. قول للعميل كده، ومتخترعش أصناف.`;
  const lines = out.map((r) => {
    const left = r.daysLeft <= 0 ? "خلص" : `باقي حوالي ${r.daysLeft} يوم`;
    const own = healthFlag(r.name, avoid);
    const head = `- ${r.name}: ${left}${own ? ` (تنبيه: فيه ${own}، وفيه ملاحظة حساسية في البيت)` : ""}`;
    const p = picks.get(r.name);
    if (!p) return `${head}\n  مفيش عرض متخزن عليه.`;
    const link = /^https:\/\//.test(String(p.deal.source_url ?? "")) ? ` — ${p.deal.source_url}` : "";
    const money = p.saving === null
      ? `${Number(p.deal.price)} ${p.deal.currency ?? ""} (مفيش سعر مرجعي موثّق: متقولش توفير)${link}`
      : `${Number(p.deal.price)} ${p.deal.currency ?? ""}، يوفر ${p.saving} ${p.basis}`;
    const health = p.flag ? `\n  وزن صحي: «${p.deal.item_name}» فيه ${p.flag} وفيه ملاحظة حساسية في البيت — اتأخر في الترتيب، مش ممنوع.` : "";
    return `${head}\n  عرض: ${p.deal.item_name} — ${p.deal.store}: ${money}${health}`;
  });
  return [
    `هيخلص قبل الويك إند (بعد ${horizon} يوم):`,
    ...lines,
    "الأرقام دي بس. قول للعميل القرار في سطرين بسببه، ولو فيه وزن صحي قول سببه من غير تشخيص ولا أسامي.",
  ].join("\n");
}

/** [today] وnow من المنادي. فشل قراية المخزن = مفيش قرار؛ فشل الباقي = من غيره. */
export async function decideRestock(sb: SupabaseClient, userId: string, today: string, now = Date.now()): Promise<string> {
  const { data: rows, error } = await sb.rpc("zad_pantry_forecast_inputs", { p_user: userId });
  if (error) return "مقدرتش أقرا المخزن دلوقتي — قول للعميل كده.";
  const { data: me } = await sb.from("zad_users").select("country,travel_country,travel_since").eq("id", userId).maybeSingle();
  const country = dealCountry(me as { country?: string | null; travel_country?: string | null; travel_since?: string | null } | null, now);
  const horizon = daysToWeekend(today, country);
  const out = runningOut((rows ?? []) as ForecastRow[], horizon, now);
  if (!out.length) return describeDecision(out, horizon, new Map(), []);
  const soft = <T>(q: PromiseLike<{ data: T | null }>) => Promise.resolve(q).then((r) => r.data, () => null);
  const [deals, paused, notes, facts, paid] = await Promise.all([
    /^[A-Z]{2}$/.test(country)
      ? soft(sb.from("zad_deals").select("store,item_name,price,price_before,currency,source_kind,source_url,valid_until,found_at")
        .eq("country", country).gt("expires_at", new Date(now).toISOString()).order("found_at", { ascending: false }).limit(400))
      : Promise.resolve(null),
    soft(sb.rpc("zad_deal_paused_sources", { p_days: 14 })),
    soft(sb.from("zad_memory").select("note,valid_until").eq("user_id", userId).is("superseded_by", null)
      .or("note.ilike.*حساسي*,note.ilike.*allerg*").limit(40)),
    soft(sb.from("zad_member_facts").select("key,value,expires_at").eq("user_id", userId).limit(200)),
    loadPaidRows(sb, userId, now),
  ]);
  const live = (until: unknown) => !until || Date.parse(String(until)) > now;
  const avoid = allergensIn([
    ...((notes ?? []) as Array<{ note: string | null; valid_until?: string | null }>)
      .filter((n) => live(n.valid_until)).map((n) => String(n.note ?? "")),
    ...((facts ?? []) as Array<{ key: string; value: string; expires_at?: string | null }>)
      .filter((f) => live(f.expires_at)).map((f) => `${f.key} ${f.value}`),
  ]);
  const off = new Set(((paused ?? []) as Array<{ source_kind: string }>).map((r) => r.source_kind));
  const fresh = ((deals ?? []) as DecisionDeal[]).filter((d) => !off.has(d.source_kind) && acceptStoredDeal(d, new Date(now)));
  const picks = new Map<string, Pick>();
  for (const r of out) {
    const p = bestOffer(r.name, fresh, paid, avoid);
    if (p) picks.set(r.name, p);
  }
  return describeDecision(out, horizon, picks, avoid);
}
