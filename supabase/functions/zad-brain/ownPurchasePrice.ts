// سعر صنف من بنود فواتير العميل نفسه (zad_purchases.lines) — قبل أي بحث نت.
//
// بلاغ المالك ٢٠٢٦-١١-٢٨: سجّل فاتورة «بشاير للخضراوات» بأصنافها وأسعارها (منها الملوخية)، وسأل البوت
// «سعر الملوخية كام» فرد «تفاصيل الأصناف مش ظاهرة». السبب: ماكانش فيه أداة بتقرا بنود الفواتير؛ كلها كانت
// بتقرا بحث النت أو لقطة الإجمالي. بند الفاتورة `price` = إجمالي البند، فسعر الوحدة = price ÷ quantity.
import type { SupabaseClient } from "jsr:@supabase/supabase-js@2";
import { normalizeItemName, samePantryItem, unitKey } from "./pantryMatch.ts";
import { offerMatchesNeed } from "./productIdentity.ts";
import { householdFamilyId } from "../_shared/household.ts";
import { householdUserIds } from "./restockJudge.ts";

export interface PurchaseRow {
  id?: string;
  created_at?: string | null;
  lines?: unknown;
  shop?: string | null;
}

export interface OwnPrice {
  name: string;
  unitPrice: number;
  total: number;
  quantity: number;
  unit: string | null;
  at: string | null;
  shop: string | null;
}

/** أحدث الأسعار المسجّلة للصنف (الأحدث الأول). بند من غير سعر أو من غير كمية مابيتحسبش. */
export function ownPricesFor(rows: PurchaseRow[], item: string): OwnPrice[] {
  const key = normalizeItemName(item);
  if (key.length < 2) return [];
  const out: OwnPrice[] = [];
  for (const r of rows) {
    if (!Array.isArray(r.lines)) continue;
    for (const raw of r.lines as Array<Record<string, unknown>>) {
      const names = [raw?.name, raw?.product].filter((n): n is string => typeof n === "string" && n.trim().length > 0);
      if (!names.some((n) => samePantryItem(n, item) || normalizeItemName(n).includes(key))) continue;
      const total = Number(raw.price);
      const qty = Number(raw.quantity) > 0 ? Number(raw.quantity) : 1;
      if (!(total > 0)) continue;
      out.push({
        name: String(names[0]), unitPrice: Math.round((total / qty) * 100) / 100, total, quantity: qty,
        unit: typeof raw.unit === "string" && raw.unit.trim() ? raw.unit.trim() : null,
        at: r.created_at ?? null, shop: r.shop ?? null,
      });
    }
  }
  return out.sort((a, b) => String(b.at ?? "").localeCompare(String(a.at ?? "")));
}

/** رد للموديل: الأسعار الفعلية المسجّلة بتاريخها، أو null لو مفيش (يكمّل بحث النت). */
export function ownPriceReply(prices: OwnPrice[], item: string, currency: string | null): string | null {
  if (prices.length === 0) return null;
  const cur = currency ? ` ${currency}` : "";
  const lines = prices.slice(0, 3).map((p) => {
    const day = p.at ? String(p.at).slice(0, 10) : "تاريخ مش مسجّل";
    const per = p.unit ? ` لكل ${p.unit}` : " للوحدة";
    return `- ${p.name}: ${p.unitPrice}${cur}${per} (البند ${p.total}${cur} × ${p.quantity})${p.shop ? ` من ${p.shop}` : ""} — ${day}`;
  });
  return `سعر "${item}" من فواتير العميل نفسه (مسجّل، مش تقدير):\n${lines.join("\n")}`;
}

/** سعر الصنف من فواتير العميل (آخر ١٨٠ يوم) أو null = مفيش بنود بالصنف، والمنادي يكمّل بحث النت. */
export async function ownPriceAnswer(
  sb: SupabaseClient, userId: string, item: string, currency: string | null,
): Promise<string | null> {
  const wanted = item.trim();
  if (wanted.length < 2) return null;
  const since = new Date(Date.now() - 180 * 86_400_000).toISOString();
  const { data: purchases } = await sb.from("zad_purchases").select("id,lines,created_at,transaction_id")
    .eq("user_id", userId).gte("created_at", since).order("created_at", { ascending: false }).limit(300);
  const rows = (purchases ?? []) as Array<{ lines: unknown; created_at: string; transaction_id: string }>;
  const matching = rows.filter((r) => ownPricesFor([r], wanted).length > 0);
  if (matching.length === 0) return null;
  const { data: tx } = await sb.from("zad_transactions").select("id,title")
    .in("id", matching.map((r) => r.transaction_id).slice(0, 20));
  const shopById = new Map(((tx ?? []) as Array<{ id: string; title: string | null }>).map((x) => [x.id, x.title]));
  return ownPriceReply(ownPricesFor(rows.map((r) => ({ ...r, shop: shopById.get(r.transaction_id) ?? null })), wanted), wanted, currency);
}

// ── العرض قصاد اللي دفعه (بند ٤٩) ──────────────────────────────────────────────
// فواتير الحساب نفسه بس (zad_purchases مقروءة لصاحبها بس). السعر بيتعرض باسم البند اللي اتشرى، و«أرخص بكذا» بتتقال بس
// لو هو نفس الاسم ونفس العبوة (رقم المقاس في الاسم، والوحدة قطعة) ونفس العملة — غير كده مفيش خصم مؤلَّف.

export interface PaidRow extends PurchaseRow {
  currency?: string | null;
  /** فاتورة فرد تاني في البيت شارك مصروفه معاه — بيتقال «البيت دفع»، من غير مين. */
  by_house?: boolean;
}

export interface PaidBefore {
  name: string;
  price: number;
  at: string | null;
  /** الفرق لصالح العرض، أو null لو المقارنة مش أكيدة. */
  cheaper_by: number | null;
  by_house?: boolean;
}

/** آخر سعر دفعه في [item] بنفس عملة العرض، أو null. نقي. */
export function paidBefore(rows: readonly PaidRow[], item: string, price: number, currency: string | null | undefined): PaidBefore | null {
  const cur = String(currency ?? "").trim().toUpperCase();
  if (!cur || !item.trim()) return null;
  const mine = rows.filter((r) => String(r.currency ?? "").trim().toUpperCase() === cur);
  const found: Array<OwnPrice & { same: boolean; by_house: boolean }> = [];
  for (const r of mine) {
    if (!Array.isArray(r.lines)) continue;
    for (const raw of r.lines as Array<Record<string, unknown>>) {
      const name = [raw?.name, raw?.product].find((n): n is string => typeof n === "string" && n.trim().length > 0);
      const total = Number(raw?.price);
      if (!name || !(total > 0)) continue;
      const same = samePantryItem(name, item);
      if (!same && !offerMatchesNeed(name, item)) continue;
      const qty = Number(raw.quantity) > 0 ? Number(raw.quantity) : 1;
      found.push({
        name, same, total, quantity: qty, by_house: r.by_house === true, unitPrice: Math.round((total / qty) * 100) / 100,
        unit: typeof raw.unit === "string" ? raw.unit : null, at: r.created_at ?? null, shop: null,
      });
    }
  }
  // نفس الصنف بالظبط الأول، وبعده الأحدث.
  found.sort((a, b) => Number(b.same) - Number(a.same) || String(b.at ?? "").localeCompare(String(a.at ?? "")));
  const best = found[0];
  if (!best) return null;
  const comparable = best.same && /\d/.test(normalizeItemName(best.name)) && unitKey(best.unit) === "piece";
  const diff = Math.round((best.unitPrice - price) * 100) / 100;
  return {
    name: best.name, price: best.unitPrice, at: best.at,
    cheaper_by: comparable && price > 0 && diff > 0 ? diff : null,
    ...(best.by_house ? { by_house: true } : {}),
  };
}

/**
 * مين فواتيره تتحسب: هو، ومعاه أفراد بيته اللي شاركوا «مصروفهم» معاه بموافقتهم (zad_family_shares scope=spending).
 * غير كده فاتورة الفرد خاصة بيه. أي فشل = هو بس.
 */
export async function spendingVisibleUsers(sb: SupabaseClient, userId: string): Promise<string[]> {
  try {
    const others = (await householdUserIds(sb, userId, await householdFamilyId(sb, userId))).filter((u) => u !== userId);
    const shared = await Promise.all(others.map(async (owner) => {
      const { data } = await sb.rpc("zad_family_share_granted", { p_viewer: userId, p_owner: owner, p_scope: "spending" });
      return data === true ? owner : null;
    }));
    return [userId, ...shared.filter((u): u is string => !!u)];
  } catch {
    return [userId];
  }
}

/** بنود الفواتير المسموح بيها (آخر ١٨٠ يوم) وعملة كل فاتورة. أي فشل = من غيرها. */
export async function loadPaidRows(sb: SupabaseClient, userId: string, now = Date.now()): Promise<PaidRow[]> {
  try {
    const users = await spendingVisibleUsers(sb, userId);
    const { data } = await sb.from("zad_purchases").select("user_id,lines,created_at,transaction_id")
      .in("user_id", users).gte("created_at", new Date(now - 180 * 86_400_000).toISOString())
      .order("created_at", { ascending: false }).limit(300);
    const rows = (data ?? []) as Array<{ user_id: string; lines: unknown; created_at: string; transaction_id: string }>;
    if (!rows.length) return [];
    const { data: tx } = await sb.from("zad_transactions").select("id,currency")
      .in("user_id", users).in("id", rows.map((r) => r.transaction_id));
    const cur = new Map(((tx ?? []) as Array<{ id: string; currency: string | null }>).map((t) => [t.id, t.currency]));
    return rows.map((r) => ({
      lines: r.lines, created_at: r.created_at, currency: cur.get(r.transaction_id) ?? null, by_house: r.user_id !== userId,
    }));
  } catch {
    return [];
  }
}

/** أقصى عروض في نداء `deals_paid`. */
export const DEALS_PAID_MAX = 150;

/**
 * تبويب العروض: لكل عرض اتبعت (بترتيبه) اللي البيت دفعه فيه، أو null. وضع الأطفال = مفيش. القراية بالفواتير المسموحة بس.
 */
export async function paidForDeals(sb: SupabaseClient, userId: string, items: unknown): Promise<Array<PaidBefore | null>> {
  if (!Array.isArray(items) || !items.length) return [];
  const asked = items.slice(0, DEALS_PAID_MAX) as Array<{ item?: unknown; price?: unknown; currency?: unknown }>;
  const child = await sb.from("family_members").select("role").eq("user_id", userId).eq("role", "child").limit(1)
    .then((r) => r.error ? true : (r.data?.length ?? 0) > 0, () => true);
  if (child) return asked.map(() => null);
  const rows = await loadPaidRows(sb, userId);
  return asked.map((d) => paidBefore(rows, String(d.item ?? "").slice(0, 80), Number(d.price), String(d.currency ?? "")));
}
