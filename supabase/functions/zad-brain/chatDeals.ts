// chatDeals.ts — «هاتلي عروض كيتا»، «فيه عروض إيه؟»، «عروض على الزيت» في الشات (طلب المالك ٧/١١).
//
// قبل كده الوكيل مكانش معاه أداة بتقرا العروض المتخزنة غير where_to_buy (صنف واحد بس)، فطلب «دوّرلي على عروض» كان
// بيرجع نصيحة («ميزانيتنا فاضل فيها ٧٠٠… انزل بص بنفسك») بدل العروض. find_deals بيقرا zad_deals و zad_deal_codes
// في بلد العميل (أو بلد السفر)، من غير المصادر الموقوفة بالبلاغات، وبيرجّع العروض بأسعارها ولينكاتها. الميزانية مش شرط:
// العميل ممكن يخطط للشهر الجاي أو عنده فلوس تانية.

import type { SupabaseClient } from "jsr:@supabase/supabase-js@2";
import { codeStoreKey } from "./dealCodes.ts";
import { isGroceryTerm } from "../_shared/groceryLexicon.ts";
import { offerValue } from "../_shared/or/offerValue.ts";
import { acceptStoredDeal } from "../_shared/dealFreshness.ts";
import { offerMatchesNeed } from "./productIdentity.ts";
import { itemKey } from "./shared.ts";
import { customerCity, dealCountry, dealsForCity, runningOutNames } from "./tasteDeals.ts";
import type { CatalogRow } from "../_shared/amazonNeeds.ts";
import type { Env } from "../_shared/commissionLinks.ts";
import { pickAuthor, shopOptions, type ShopOption, type WebPriceRow, webPriceLine } from "./chatShop.ts";
import { loadPaidRows, paidBefore, type PaidRow } from "./ownPurchasePrice.ts";
import { WEB_PRICE_TTL_DAYS, webPriceKey } from "./webPrice.ts";

export const CHAT_DEALS_MAX = 8;
export const CHAT_CODES_MAX = 4;
export const CHAT_PICKS_MAX = 5;
export const CHAT_SHEIN_MAX = 4;

/**
 * عرض SHEIN للخليج (zad_affiliate_offers، المالك ١١/١١). الرابط رابط لوحة SHEIN اللي shein-link-converter اتأكد إن صفحته
 * شايلة koc_id بتاعنا قبل ما يتحفظ؛ النسبة جواه، فبيتبعت للعميل زي ما هو بالحرف. كود إحالة المالك مش هنا ومابيتقالش للعميل.
 */
export interface SheinOfferRow {
  title: string;
  affiliate_url: string;
  coupon_code: string | null;
  category: string | null;
}

/** عرض جه للعميل نفسه في إشعار تطبيق (zad_notification_offers، ١٠.١٤) — بتاعه هو بس. */
export interface OwnOfferRow {
  store: string;
  item: string | null;
  discount_percent: number | string | null;
  discount_amount: number | string | null;
  currency: string | null;
  code: string | null;
  link: string | null;
  expires_at: string;
}

export const CHAT_OWN_MAX = 5;

/** عروض الإشعارات اللي تطابق الطلب: المحل لو اتطلب، والصنف لو اتقال (أو العرض على المحل كله). الأحدث الأول. نقي. */
export function matchOwnOffers(
  rows: readonly OwnOfferRow[], store: string, item: string, max = CHAT_OWN_MAX, needed: readonly string[] = [],
): OwnOfferRow[] {
  const wantItem = isGroceryTerm(item) ? "" : item.trim();
  const matched = rows
    .filter((r) => r.store)
    .filter((r) => !store.trim() || sameStore(store, r.store))
    .filter((r) => !wantItem || !r.item || offerMatchesNeed(wantItem, r.item));
  return rankOwnOffers(matched, needed).slice(0, max);
}

/**
 * م٦.١: العرض على صنف قرّب يخلص من المخزن (needed) بيتقدّم. القيمة = التوفير × احتمال الاحتياج (٠٫٩ لو الصنف
 * ناقص، ٠٫٣ غير كده)؛ التوفير بالنسبة المئوية لو معروفة (وإلا المبلغ). مفيش بيانات سعر معتاد هنا فالتوفير بوحدة العرض
 * نفسها، ومن غير `needed` الترتيب بالأحدث زي ما كان (الفرز ثابت). مابيخبّيش عرض، بس بيرتّب.
 */
export function rankOwnOffers(rows: readonly OwnOfferRow[], needed: readonly string[]): OwnOfferRow[] {
  if (!needed.length) return rows.slice();
  const scored = rows.map((r, i) => {
    const pct = Number(r.discount_percent);
    const amt = Number(r.discount_amount);
    const saving = Number.isFinite(pct) && pct > 0 ? pct : Number.isFinite(amt) && amt > 0 ? amt : 0;
    const isNeeded = !!r.item && needed.some((n) => offerMatchesNeed(n, r.item as string));
    return { r, i, v: offerValue({ id: String(i), price: 0, usualPrice: saving, needProb: isNeeded ? 0.9 : 0.3, annoyance: 0 }) };
  });
  return scored.sort((a, b) => b.v - a.v || a.i - b.i).map((x) => x.r);
}

/**
 * منتج من «بار» SHEIN (zad_shein_picks_for): web_url/app_url لينك أفلييت من لوحة المالك (onelink، universal link بيفتح تطبيق SHEIN
 * على أندرويد وiOS وبيرجع للويب). منتجات بلد العميل لو فيه، وإلا العامة؛ المحتاج أولاً.
 */
export interface SheinPickRow {
  title: string;
  price: number | string | null;
  currency: string | null;
  reason: string;
  web_url: string;
  app_url: string | null;
}

/**
 * ديب لينك المنتج: onelink لوحة SHEIN، أو لينك مركّب من قالب المالك (shein_affiliate_url) — https من أي هوست بيحدده القالب.
 * لينك عادي على shein.com (من غير نسبة) مابيعدّيش أبداً.
 */
export function sheinPickLink(p: SheinPickRow): string | null {
  for (const u of [p.app_url, p.web_url]) {
    const url = (u ?? "").trim();
    if (ONELINK.test(url)) return url;
    if (url.length > 1000 || /\s/.test(url)) continue;
    let h: URL;
    try {
      h = new URL(url);
    } catch {
      continue;
    }
    if (h.protocol === "https:" && !h.username && !h.password && !(h.hostname === "shein.com" || h.hostname.endsWith(".shein.com"))) return url;
  }
  return null;
}

/** منتجات «بار» SHEIN اللي تناسب الطلب (نفس بوابة matchSheinOffers: محل غير SHEIN أو صنف بقالة = مفيش). المحتاج الأول. نقي. */
export function matchSheinPicks(rows: readonly SheinPickRow[], store: string, item: string, max = CHAT_SHEIN_MAX): SheinPickRow[] {
  const wantStore = store.trim();
  if (wantStore && !/شي ?ان|shein/.test(wantStore)) return [];
  const want = item.trim();
  if (want && !wantStore && !SHEIN_TOPIC.test(want)) return [];
  const ok = rows.filter((r) => r.title && sheinPickLink(r));
  return [...ok.filter((r) => r.reason === "needed"), ...ok.filter((r) => r.reason !== "needed")].slice(0, max);
}

/** البلاد اللي عروضها بتتقيّد على target_countries؛ باقي الدول (مصر وغيرها) بياخدوا لينك اللوحة العالمي. */
export const SHEIN_COUNTRIES = new Set(["SA", "AE"]);

const ONELINK = /^https:\/\/onelink\.shein\.com\/\d+\/[A-Za-z0-9]+\/?(\?\S*)?$/;

/** طلب لبس أو أطفال أو بيت وديكور — اللي SHEIN بتبيعه، مش بقالة. */
const SHEIN_TOPIC =
  /شي ?ان|shein|لبس|ملابس|هدوم|فستان|فساتين|بلوز|قميص|بنطلون|جيبه|عبايه|جزمه|شنط|شنطه|اكسسوار|اطفال|عيال|بيبي|مواليد|ديكور|مفارش|ستاير|سجاد|مخدات|مطبخ|تنظيم|fashion|dress|kids|decor/;

/**
 * عروض SHEIN اللي تطابق الطلب: محل اتطلب غير SHEIN = مفيش؛ صنف بقالة = مفيش؛ صنف لبس/بيت = اللي عنوانه فيه الصنف الأول
 * وبعدهم الأحدث؛ من غير محل ولا صنف = الأحدث. رابط مش من لوحة SHEIN بيتشال هنا كمان. نقي.
 */
export function matchSheinOffers(rows: readonly SheinOfferRow[], store: string, item: string, max = CHAT_SHEIN_MAX): SheinOfferRow[] {
  const wantStore = itemKey(store);
  if (wantStore && !/شي ?ان|shein/.test(wantStore)) return [];
  const want = itemKey(item);
  if (want && !wantStore && !SHEIN_TOPIC.test(want)) return [];
  const valid = rows.filter((r) => r.title?.trim() && ONELINK.test(String(r.affiliate_url ?? "").trim()));
  // كلمة بكلمة: «لبس أطفال» يلاقي «طقم ولادي أطفال»؛ الكلمات العامة (لبس، عروض) مابتعدّش.
  const words = want.split(" ").filter((w) => w.length >= 3 && !/^(لبس|ملابس|هدوم|عروض|عرض|حاجه|حاجات|من|شي|ان|shein)$/.test(w));
  const score = (r: SheinOfferRow) => words.filter((w) => itemKey(r.title).includes(w)).length;
  return valid
    .map((r, i) => ({ r, i, s: score(r) }))
    .sort((a, b) => b.s - a.s || a.i - b.i)
    .slice(0, max)
    .map((x) => x.r);
}

/** ترشيح من تيك توك أو إنستجرام من غير سعر (zad_social_picks، طلب المالك ١٠/١١). */
export interface ChatPickRow {
  platform: string;
  kind: string;
  store: string | null;
  title: string;
  summary: string;
  discount_percent: number | string | null;
  likes: number | string | null;
  source_url: string;
}

const PICK_KIND_WORD: Record<string, string> = {
  offer: "عرض", recipe: "وصفة", idea: "فكرة", restaurant: "مطعم", supermarket: "سوبرماركت", delivery: "توصيل",
};

/**
 * الترشيحات اللي تطابق الطلب: محل اتطلب = بتوعه بس؛ صنف اتطلب = اللي عنوانه أو ملخصه فيه الصنف؛ من غير الاتنين = الأحدث.
 * الأكتر لايكات الأول في نفس الدرجة. نقي.
 */
export function matchChatPicks(rows: ChatPickRow[], store: string, item: string, max = CHAT_PICKS_MAX): ChatPickRow[] {
  const want = itemKey(item);
  const out = rows.filter((r) => {
    if (store && !(r.store && sameStore(r.store, store))) return false;
    if (want.length >= 2 && !itemKey(`${r.title} ${r.summary}`).includes(want)) return false;
    return true;
  });
  return out.sort((a, b) => (Number(b.likes) || 0) - (Number(a.likes) || 0)).slice(0, max);
}

export interface ChatDealRow {
  store: string;
  item_name: string;
  price: number | string;
  price_before?: number | string | null;
  currency?: string | null;
  source_kind: string;
  source_url?: string | null;
  valid_until?: string | null;
  city?: string | null;
}

export interface ChatCodeRow {
  store: string;
  store_key: string;
  code: string;
  discount_percent: number | string | null;
  discount_amount: number | string | null;
  currency: string | null;
  min_order: number | string | null;
  valid_until: string | null;
  source_url: string;
}

const sameStore = (a: string, b: string) => {
  const ka = codeStoreKey(a);
  const kb = codeStoreKey(b);
  return ka.length >= 2 && kb.length >= 2 && (ka === kb || ka.includes(kb) || kb.includes(ka));
};

const saving = (r: ChatDealRow): number | null => {
  const price = Number(r.price);
  const before = Number(r.price_before);
  return Number.isFinite(before) && before > price && price > 0 ? Math.round((before - price) / before * 100) : null;
};

const https = (u: unknown) => typeof u === "string" && /^https:\/\/\S{4,500}$/.test(u.trim()) ? u.trim() : null;

/**
 * العروض والأكواد اللي تطابق الطلب: [store] (اسم المحل أو التطبيق) و/أو [item] (الصنف). من غير الاتنين = أقوى الخصومات
 * في البلد. الخصم الأكبر الأول، الصنف مرة، والمحل مرتين بالكتير لو مش هو اللي اتطلب.
 */
export function matchChatDeals(
  deals: readonly ChatDealRow[],
  codes: readonly ChatCodeRow[],
  store: string,
  item: string,
): { deals: ChatDealRow[]; codes: ChatCodeRow[] } {
  const wantStore = store.trim();
  // «عروض المقاضي» = العروض كلها (٤.٢٥).
  const wantItem = isGroceryTerm(item) ? "" : item.trim();
  const picked = deals
    .filter((d) => d.store && d.item_name && Number(d.price) > 0)
    .filter((d) => !wantStore || sameStore(wantStore, d.store))
    .filter((d) => !wantItem || offerMatchesNeed(wantItem, d.item_name))
    .map((d, i) => ({ d, i, s: saving(d) ?? 0 }))
    .sort((a, b) => b.s - a.s || a.i - b.i);
  const out: ChatDealRow[] = [];
  const items = new Set<string>();
  const perStore = new Map<string, number>();
  for (const { d } of picked) {
    const ik = `${itemKey(d.item_name)}|${codeStoreKey(d.store)}`;
    const sk = codeStoreKey(d.store);
    if (items.has(ik) || (!wantStore && (perStore.get(sk) ?? 0) >= 2)) continue;
    items.add(ik);
    perStore.set(sk, (perStore.get(sk) ?? 0) + 1);
    out.push(d);
    if (out.length >= CHAT_DEALS_MAX) break;
  }
  const codeOut = codes
    .filter((c) => (!wantStore || sameStore(wantStore, c.store)) && (!wantItem || wantStore || out.some((d) => sameStore(d.store, c.store))))
    .slice(0, CHAT_CODES_MAX);
  return { deals: out, codes: codeOut };
}

/** نتيجة الأداة للموديل: أرقام ولينكات جاهزة، والتعليمات اللي تمنع الوصاية. */
export function describeChatDeals(
  found: {
    deals: ChatDealRow[];
    codes: ChatCodeRow[];
    picks?: ChatPickRow[];
    shein?: SheinOfferRow[];
    sheinPicks?: SheinPickRow[];
    own?: OwnOfferRow[];
    shop?: ShopOption[];
    web?: WebPriceRow | null;
    paid?: PaidRow[];
  },
  store: string,
  item: string,
): string {
  const what = [item && `«${item}»`, store && `في ${store}`].filter(Boolean).join(" ") || "في بلده";
  const picks = found.picks ?? [];
  const shein = found.shein ?? [];
  const sheinPicks = found.sheinPicks ?? [];
  const own = found.own ?? [];
  const shop = found.shop ?? [];
  const webLine = webPriceLine(found.web ?? null);
  if (!shop.length && !webLine && !found.deals.length && !found.codes.length && !picks.length && !shein.length && !sheinPicks.length && !own.length) {
    return `مفيش عروض متخزنة شغالة ${what} دلوقتي. قول كده للعميل بوضوح، واعرض تدوّر على النت (web_search) لو عايز.`;
  }
  const lines = found.deals.map((d) => {
    const s = saving(d);
    const before = s !== null ? ` بدل ${Number(d.price_before)} (خصم ${s}٪)` : "";
    const until = d.valid_until ? ` لحد ${String(d.valid_until).slice(0, 10)}` : "";
    const link = https(d.source_url);
    const mine = paidBefore(found.paid ?? [], d.item_name, Number(d.price), d.currency);
    const paid = mine
      ? ` (${mine.by_house ? "حد في البيت دفع" : "هو دفع"} ${mine.price} ${d.currency ?? ""} في «${mine.name}»${mine.at ? ` يوم ${mine.at.slice(0, 10)}` : ""}${mine.cheaper_by ? ` — العرض أرخص بـ${mine.cheaper_by}` : ""})`
      : "";
    return `- ${d.item_name} — ${d.store}: ${Number(d.price)} ${d.currency ?? ""}${before}${until}${paid}${link ? ` — ${link}` : ""}`;
  });
  const codeLines = found.codes.map((c) => {
    const off = Number(c.discount_percent) > 0 ? `${Number(c.discount_percent)}٪` : Number(c.discount_amount) > 0 ? `${Number(c.discount_amount)} ${c.currency ?? ""}` : "خصم";
    const min = Number(c.min_order) > 0 ? ` على طلب ${Number(c.min_order)} أو أكتر` : "";
    const until = c.valid_until ? ` لحد ${String(c.valid_until).slice(0, 10)}` : "";
    const link = https(c.source_url);
    return `- كود ${c.code} — ${c.store}: ${off}${min}${until}${link ? ` — ${link}` : ""}`;
  });
  const pickLines = picks.map((p) => {
    const where = p.platform === "instagram" ? "إنستجرام" : p.platform === "youtube" ? "يوتيوب" : "تيك توك";
    const off = Number(p.discount_percent) > 0 ? ` (خصم ${Number(p.discount_percent)}٪)` : "";
    const summary = p.summary ? ` — ${p.summary}` : "";
    const author = pickAuthor(p.source_url, p.store);
    return `- ${PICK_KIND_WORD[p.kind] ?? "ترشيح"} على ${where}: ${p.title}${author ? ` (${author})` : ""}${off}${summary} — ${p.source_url}`;
  });
  const ownLines = own.map((o) => {
    const off = Number(o.discount_percent) > 0
      ? ` خصم ${Number(o.discount_percent)}٪`
      : Number(o.discount_amount) > 0
      ? ` خصم ${Number(o.discount_amount)} ${o.currency ?? ""}`.trimEnd()
      : "";
    const code = o.code ? ` — كود ${o.code}` : "";
    const until = ` لحد ${String(o.expires_at).slice(0, 10)}`;
    const link = https(o.link);
    return `- ${o.store}${o.item ? `: ${o.item}` : ""}${off}${code}${until}${link ? ` — ${link}` : ""}`;
  });
  const sheinLines = shein.map((o) => {
    const code = o.coupon_code ? ` — كود خصم للمشتري: ${o.coupon_code}` : "";
    return `- ${o.title} — SHEIN${code} — ${o.affiliate_url.trim()}`;
  });
  // اللي عليه عمولة المالك ومناسب للطلب الأول (قرار ٤/١٢). من غير طلب محدد الترتيب زي ما كان.
  const affiliate = [
    ...(shop.length
      ? [
        shop[0].affiliate ? "لينك شرا من أمازون (بتاعنا؛ من غير سعر مؤكد — السعر على الصفحة):" : "بحث في المتاجر المحلية (من غير سعر — السعر على الصفحة):",
        ...shop.map((o) => `- ${o.title} — ${o.store} — ${o.url}`),
        ...(shop[0].affiliate ? ["زاد بياخد عمولة صغيرة من الشراء منه من غير ما السعر يزيد — قول كده في سطر واحد."] : []),
      ]
      : []),
    ...(sheinLines.length || sheinPicks.length
      ? [
        "اختيارات من SHEIN (لبس وبيت؛ من غير أسعار مكتوبة — السعر على الصفحة؛ اللينك بيفتح تطبيق SHEIN لو متثبت):",
        ...sheinPicks.map((p) => `- ${p.title} — SHEIN${p.reason === "needed" ? " (محتاجه)" : ""} — ${sheinPickLink(p)}`),
        ...sheinLines,
        "لينكات SHEIN دي لينكات أفلييت: انسخها بالحرف زي ما هي، ماتختصرهاش ولا تضيف عليها ولا تشيل منها حاجة. " +
        "زاد بياخد عمولة صغيرة من الشراء منها من غير ما السعر يزيد على العميل — قول كده في سطر لو عرضتها.",
      ]
      : []),
  ];
  const first = !!(store || item);
  return [
    ...(first ? affiliate : []),
    ...(ownLines.length
      ? ["عروض جاتله هو في إشعارات تطبيقاته (بتاعته هو بس — ماتقولش إن حد تاني جاله نفس العرض):", ...ownLines]
      : []),
    ...(lines.length ? [`العروض الشغالة ${what} (من صفحات المحلات وفيديوهاتهم، ممكن تكون خلصت):`, ...lines] : []),
    ...(codeLines.length ? ["أكواد خصم:", ...codeLines] : []),
    ...(pickLines.length
      ? ["ترشيحات حديثة من تيك توك وإنستجرام (من غير أسعار مكتوبة؛ اعرضها بلينكاتها زي ما هي وقول إن التفاصيل في الفيديو):", ...pickLines]
      : []),
    ...(first ? [] : affiliate),
    ...(webLine ? ["أسعار معروفة من بحث النت:", webLine] : []),
    ...(affiliate.length
      ? ["لينكات أمازون وSHEIN مترشحة الأول عشان مناسبة، مش عشان الأرخص: ماتقولش عليها «الأرخص» أو «أفضل سعر»، ولو فيه سعر أقل في القايمة قوله."]
      : []),
    "اعرضهم للعميل الأول، بأسعارهم ولينكاتهم زي ما هم. الميزانية مش سبب تحجب أو تأجّل بيه العروض؛ لو عندك ملاحظة فلوس فسطر واحد في الآخر.",
  ].join("\n");
}

/** يقرا عروض وأكواد بلد العميل ويرجّع النص للموديل. */
export async function findChatDeals(
  sb: SupabaseClient,
  userId: string,
  store: string,
  item: string,
  now = Date.now(),
  // لينكات SHEIN اللي اتعرضت على الموديل من القاعدة: دي بس اللي تعدّي في الرد وتبقى زرار (commissionLinks.ts).
  approved: Set<string> = new Set(),
  env: Env = (n) => Deno.env.get(n),
): Promise<string> {
  const approve = (picks: readonly SheinPickRow[], offers: readonly SheinOfferRow[] = []) => {
    for (const p of picks) {
      const url = sheinPickLink(p);
      if (url) approved.add(url);
    }
    for (const o of offers) approved.add(o.affiliate_url.trim());
  };
  const { data: me } = await sb.from("zad_users").select("country,travel_country,travel_since").eq("id", userId).maybeSingle();
  const country = dealCountry(me as { country?: string | null; travel_country?: string | null; travel_since?: string | null } | null, now);
  if (!/^[A-Z]{2}$/.test(country)) {
    // بلد مجهول: عروض المحلات مستحيلة، لكن «بار» SHEIN بيرجّع المنتجات العامة (لينك اللوحة العالمي).
    const { data: g } = await sb.rpc("zad_shein_picks_for", { p_user: userId, p_limit: 8 }).then((r) => r, () => ({ data: null }));
    const generic = matchSheinPicks(((g as { items?: unknown } | null)?.items ?? []) as SheinPickRow[], store, item);
    approve(generic);
    if (generic.length) return describeChatDeals({ deals: [], codes: [], sheinPicks: generic }, store, item);
    return "بلد العميل مش معروف، فمقدرش أجيب عروض. اسأله هو في أنهي بلد.";
  }
  const [{ data: deals, error }, { data: codes }, { data: paused }, city] = await Promise.all([
    sb.from("zad_deals").select("store,item_name,price,price_before,currency,source_kind,source_url,valid_until,city")
      .eq("country", country).gt("expires_at", new Date(now).toISOString()).order("found_at", { ascending: false }).limit(400),
    sb.from("zad_deal_codes").select("store,store_key,code,discount_percent,discount_amount,currency,min_order,valid_until,source_url")
      .eq("country", country).gt("expires_at", new Date(now).toISOString()).order("found_at", { ascending: false }).limit(100),
    sb.rpc("zad_deal_paused_sources", { p_days: 14 }),
    customerCity(sb, userId, country).catch(() => ""),
  ]);
  const { data: picks } = await sb.from("zad_social_picks")
    .select("platform,kind,store,title,summary,discount_percent,likes,source_url")
    .eq("country", country).gt("expires_at", new Date(now).toISOString()).order("found_at", { ascending: false }).limit(80)
    .then((r) => r, () => ({ data: null }));
  if (error) return "مقدرتش أقرا العروض دلوقتي — قول للعميل كده بصراحة.";
  const pausedKinds = new Set(((paused ?? []) as Array<{ source_kind: string }>).map((r) => r.source_kind));
  const fresh = ((deals ?? []) as ChatDealRow[]).filter((d) => acceptStoredDeal(d, new Date(now)));
  const rows = dealsForCity(fresh, city).filter((d) => !pausedKinds.has(d.source_kind));
  const found = matchChatDeals(rows, (codes ?? []) as ChatCodeRow[], store, item);
  // تركيا من غير SHEIN (المالك ٤/١٢).
  const noShein = country === "TR";
  // SHEIN للخليج بس (المالك ١١/١١): السعودية والإمارات؛ مصر على أمازون.
  // ٢٩/١١: لكل الدول. الخليج بيتقيّد على عروض بلده، وباقي الدول (مصر…) على لينك اللوحة العالمي.
  const sheinQuery = sb.from("zad_affiliate_offers").select("title,affiliate_url,coupon_code,category").eq("is_active", true);
  const { data: shein } = await (SHEIN_COUNTRIES.has(country) ? sheinQuery.contains("target_countries", [country]) : sheinQuery)
    .order("created_at", { ascending: false }).limit(60).then((r) => r, () => ({ data: null }));
  // «بار» SHEIN: ديب لينك المنتج حسب بلد حسابه (RPC بيقرا بلده والنواقص، service_role بس).
  const { data: sheinPickData } = await sb.rpc("zad_shein_picks_for", { p_user: userId, p_limit: 8 })
    .then((r) => r, () => ({ data: null }));
  const sheinPicks = noShein ? [] : ((sheinPickData as { items?: unknown } | null)?.items ?? []) as SheinPickRow[];
  // ١٠.١٤: عروضه هو من إشعاراته، الشغالة بس. RLS بتاعة الجدول user_id = auth.uid()، والفلتر هنا صريح كمان.
  const { data: own } = await sb.from("zad_notification_offers")
    .select("store,item,discount_percent,discount_amount,currency,code,link,expires_at")
    .eq("user_id", userId).gt("expires_at", new Date(now).toISOString()).order("created_at", { ascending: false }).limit(40)
    .then((r) => r, () => ({ data: null }));
  const { data: home } = await sb.from("zad_home_state").select("state").eq("user_id", userId).maybeSingle()
    .then((r) => r, () => ({ data: null }));
  const needed = runningOutNames((home as { state?: unknown } | null)?.state);
  const sheinOffers = noShein ? [] : matchSheinOffers((shein ?? []) as SheinOfferRow[], store, item);
  const picked = matchSheinPicks(Array.isArray(sheinPicks) ? sheinPicks : [], store, item);
  approve(picked, sheinOffers);
  // «عايز أشتري كذا»: لينك شرا للصنف وسعر النت المعروف (بند ٥٢).
  const wanted = isGroceryTerm(item) ? "" : item.trim();
  const { data: catalog } = wanted
    ? await sb.from("affiliate_products").select("id,product_name_ar,product_name_search_keywords,asin,asin_verified,image_url,average_price_sar,is_active")
      .eq("is_active", true).limit(200).then((r) => r, () => ({ data: null }))
    : { data: null };
  const { data: web } = wanted
    ? await sb.from("zad_web_prices").select("name,store,price_low,price_high,currency,sources")
      .eq("country", country).eq("name_key", webPriceKey(wanted, null))
      .gt("found_at", new Date(now - WEB_PRICE_TTL_DAYS * 86_400_000).toISOString()).maybeSingle()
      .then((r) => r, () => ({ data: null }))
    : { data: null };
  const paid = found.deals.length ? await loadPaidRows(sb, userId, now) : [];
  return describeChatDeals({
    ...found,
    own: matchOwnOffers((own ?? []) as OwnOfferRow[], store, item, CHAT_OWN_MAX, needed),
    picks: matchChatPicks((picks ?? []) as ChatPickRow[], store, item),
    shein: sheinOffers,
    sheinPicks: picked,
    shop: shopOptions(country, store, wanted, (catalog ?? []) as CatalogRow[], env),
    web: (web ?? null) as WebPriceRow | null,
    paid,
  }, store, item);
}
