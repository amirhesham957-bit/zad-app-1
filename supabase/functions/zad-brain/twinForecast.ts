// ٧٫٦: توقّع صرف الأسبوع الجاي من بروفايل التوأم، ومعاه أداة قياسه. حساب بس.
//
//   الأساس (baseline): متوسط آخر ٤ أسابيع.
//   من البروفايل: متوسط آخر ٤ أسابيع من غير الدفعات الشهرية الثابتة + الدفعات اللي ميعادها جوه الأسبوع
//   (commitmentTraits، نفس قاعدة التوأم، محسوبة وقتها — مفيش تسريب من المستقبل).
//
// مقفول (ZAD_TWIN_FORECAST) لحد ما measure() تقول إنه أدق من الأساس على بيوت حقيقية.

import type { SupabaseClient } from "jsr:@supabase/supabase-js@2";
import { type ForecastOutcome, mae } from "../_shared/or/forecastAccuracy.ts";
import { type DeployDecision, shouldDeploy } from "../_shared/or/modelGate.ts";
import { restockKey } from "../_shared/restockCycle.ts";
import { commitmentTraits, type TwinTxn } from "../update-behavior-profile/traits.ts";

const DAY_MS = 86_400_000;
const WEEK_MS = 7 * DAY_MS;
const MONTH_DAYS = 30.4;
export const TRAIN_WEEKS = 4;
export const MAX_EVAL_WEEKS = 12;
/** أقل عيّنة قبل ما البوابة تقول «انشر». */
export const MIN_SAMPLES = 40;

export const twinForecastOn = (env: (k: string) => string | undefined = (k) => Deno.env.get(k)): boolean =>
  env("ZAD_TWIN_FORECAST") === "1";

const spendOf = (t: TwinTxn): number => {
  const amount = Number(t.amount);
  return t.is_expense && t.txn_kind !== "transfer" && amount > 0 ? amount : 0;
};

/** معاملات [from, to). */
function between(txns: readonly TwinTxn[], from: number, to: number): TwinTxn[] {
  return txns.filter((t) => {
    const at = Date.parse(String(t.created_at ?? ""));
    return Number.isFinite(at) && at >= from && at < to;
  });
}

export interface WeekForecast {
  baseline: number;
  profile: number;
  /** الدفعات الشهرية المتوقعة في الأسبوع ده. */
  due: Array<{ name: string; amount: number }>;
}

/** توقّع الأسبوع اللي بيبدأ [start] من اللي قبله بس. null لو التاريخ أقل من ٤ أسابيع. نقي. */
export function forecastWeek(txns: readonly TwinTxn[], tz: string, start: number): WeekForecast | null {
  const past = between(txns, start - 400 * DAY_MS, start);
  const first = Math.min(...past.map((t) => Date.parse(String(t.created_at))));
  if (!past.length || first > start - TRAIN_WEEKS * WEEK_MS) return null;
  const commitments = commitmentTraits(past, tz, start).map((r) => {
    const v = r.value as unknown as { name: string; amount: number; last_seen: string };
    return { key: r.key, name: v.name, amount: Number(v.amount), last: Date.parse(`${v.last_seen}T12:00:00Z`) };
  });
  const keys = new Set(commitments.map((c) => c.key));
  const recent = between(past, start - TRAIN_WEEKS * WEEK_MS, start);
  const total = recent.reduce((s, t) => s + spendOf(t), 0);
  const everyday = recent.reduce(
    (s, t) => s + (keys.has(restockKey(String(t.merchant_name || t.title || "").replace(/\s+/g, " ").trim().slice(0, 60))) ? 0 : spendOf(t)),
    0,
  );
  const due = commitments.filter((c) => {
    for (let k = 1; k <= 3; k++) {
      const at = c.last + k * MONTH_DAYS * DAY_MS;
      if (at >= start && at < start + WEEK_MS) return true;
    }
    return false;
  }).map((c) => ({ name: c.name, amount: c.amount }));
  return {
    baseline: total / TRAIN_WEEKS,
    profile: everyday / TRAIN_WEEKS + due.reduce((s, d) => s + d.amount, 0),
    due,
  };
}

export interface Measurement {
  households: number;
  n: number;
  baselineMae: number | null;
  profileMae: number | null;
  householdsImproved: number;
  /** null لو العيّنة أقل من MIN_SAMPLES. */
  decision: DeployDecision | null;
}

/**
 * إعادة تشغيل متدحرجة على كل بيت: كل أسبوع من آخر ١٢ بيتوقّع من اللي قبله ويتقارن باللي حصل. المقياس MAE بوحدة عملة
 * البيت نفسه، فالمقارنة جوه البيت وعلى المجموع. مابيكتبش حاجة.
 */
export function measure(households: ReadonlyArray<{ txns: readonly TwinTxn[]; tz: string }>, now: number): Measurement {
  const base: ForecastOutcome[] = [];
  const prof: ForecastOutcome[] = [];
  let used = 0;
  let improved = 0;
  for (const h of households) {
    const b: ForecastOutcome[] = [];
    const p: ForecastOutcome[] = [];
    for (let w = MAX_EVAL_WEEKS; w >= 1; w--) {
      const start = now - w * WEEK_MS;
      const f = forecastWeek(h.txns, h.tz, start);
      if (!f) continue;
      const actual = between(h.txns, start, start + WEEK_MS).reduce((s, t) => s + spendOf(t), 0);
      b.push({ predicted: f.baseline, actual });
      p.push({ predicted: f.profile, actual });
    }
    if (!b.length) continue;
    used++;
    if ((mae(p) ?? 0) < (mae(b) ?? 0)) improved++;
    base.push(...b);
    prof.push(...p);
  }
  const baselineMae = mae(base);
  const profileMae = mae(prof);
  return {
    households: used,
    n: base.length,
    baselineMae,
    profileMae,
    householdsImproved: improved,
    decision: base.length >= MIN_SAMPLES && baselineMae !== null && profileMae !== null
      ? shouldDeploy(
        { version: "twin_commitments", mae: profileMae, n: prof.length },
        { version: "mean_4w", mae: baselineMae, n: base.length },
        { minN: MIN_SAMPLES, margin: 0.05 },
      )
      : null,
  };
}

/** سطر اللقطة (والفلاج مفتوح بس)، أو "". */
export function weekAheadLine(f: WeekForecast | null, currency: string): string {
  if (!f || !(f.profile > 0)) return "";
  const due = f.due.length ? ` منها دفعات ميعادها: ${f.due.map((d) => `${d.name} ${Math.round(d.amount)}`).join("، ")}.` : "";
  return `تقدير صرف الأسبوع الجاي من عادته: حوالي ${Math.round(f.profile)} ${currency}.${due} تقدير مش وعد.`;
}

type Row = TwinTxn & { user_id?: string };
const COLUMNS = "created_at,amount,category,merchant_name,title,is_expense,txn_kind";

/** سطر اللقطة لحساب واحد، والفلاج مفتوح. أي فشل = "". */
export async function loadWeekAhead(sb: SupabaseClient, userId: string, tz: string, currency: string, now = Date.now()): Promise<string> {
  if (!twinForecastOn()) return "";
  try {
    const { data } = await sb.from("zad_transactions").select(COLUMNS).eq("user_id", userId).eq("txn_kind", "expense")
      .gte("created_at", new Date(now - 400 * DAY_MS).toISOString()).limit(3000);
    return weekAheadLine(forecastWeek((data ?? []) as Row[], tz, now), currency);
  } catch {
    return "";
  }
}

/** القياس على البيوت الحقيقية (`twin_forecast_measure`، بسر الكرون): أرقام مجمّعة بس، من غير أي كتابة ولا هوية. */
export async function measureLive(sb: SupabaseClient, now = Date.now()): Promise<Measurement> {
  const rows: Row[] = [];
  for (let page = 0; page < 20; page++) {
    const { data, error } = await sb.from("zad_transactions").select(`user_id,${COLUMNS}`).eq("txn_kind", "expense")
      .gte("created_at", new Date(now - 400 * DAY_MS).toISOString()).order("created_at", { ascending: false })
      .range(page * 1000, page * 1000 + 999);
    if (error) throw new Error(error.message);
    rows.push(...((data ?? []) as Row[]));
    if ((data?.length ?? 0) < 1000) break;
  }
  const byUser = new Map<string, Row[]>();
  for (const r of rows) byUser.set(String(r.user_id), [...(byUser.get(String(r.user_id)) ?? []), r]);
  // الأسبوع بيتحسب باللحظة، والمنطقة بتفرق في تاريخ اليوم بس: القاهرة للقياس.
  return measure([...byUser.values()].map((txns) => ({ txns, tz: "Africa/Cairo" })), now);
}
