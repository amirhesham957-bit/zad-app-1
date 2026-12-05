// بند ٤٩: «دفعتوا كذا» للبيت في حدود موافقة مشاركة المصروف.
import { assertEquals } from "jsr:@std/assert@1";
import { paidBefore, spendingVisibleUsers } from "./ownPurchasePrice.ts";

function sb(granted: string[]) {
  const family = { select: () => family, eq: () => family, limit: () => family, maybeSingle: () => Promise.resolve({ data: { family_id: "f" } }), then: (r: (v: unknown) => unknown) => r({ data: [{ user_id: "me" }, { user_id: "mum" }, { user_id: "dad" }], error: null }) };
  return {
    from: () => family,
    rpc: (_: string, a: { p_owner: string; p_scope: string }) => Promise.resolve({ data: a.p_scope === "spending" && granted.includes(a.p_owner) }),
    // deno-lint-ignore no-explicit-any
  } as any;
}

Deno.test("only members who shared their spending are counted", async () => {
  assertEquals(await spendingVisibleUsers(sb([]), "me"), ["me"]);
  assertEquals(await spendingVisibleUsers(sb(["mum"]), "me"), ["me", "mum"]);
});

Deno.test("another member's receipt is said as the household's, naming nobody", () => {
  const row = { currency: "EGP", created_at: "2026-11-01T00:00:00Z", lines: [{ name: "رز 5 كيلو", price: 170, quantity: 1 }] };
  assertEquals(paidBefore([{ ...row, by_house: true }], "رز 5 كيلو", 150, "EGP")?.by_house, true);
  assertEquals("by_house" in (paidBefore([row], "رز 5 كيلو", 150, "EGP") ?? {}), false);
});
