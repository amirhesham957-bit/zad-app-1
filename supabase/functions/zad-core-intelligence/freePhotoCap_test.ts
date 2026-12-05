// سقف الصور المجاني (قرار المالك ٢٠٢٦-١٢-٠٥).
import { assert, assertEquals } from "jsr:@std/assert@1";
import { FREE_PHOTOS_PER_DAY, meterFor, openGate, type Rpc, settleCharge } from "./meter.ts";

function rpc(answers: Record<string, unknown>, calls: string[]): Rpc {
  return (fn, args) => {
    calls.push(fn);
    const a = fn === "zad_free_photo_take" && args.p_peek ? answers.peek : answers[fn];
    return Promise.resolve({ data: a ?? null, error: null });
  };
}
const scan = meterFor("analyze_receipt")!;
const charged = { zad_entitlement_consume: { allowed: true, reason: "quota", charge_id: "c1" } };

Deno.test("three a day, one constant", () => assertEquals(FREE_PHOTOS_PER_DAY, 3));

Deno.test("over the cap: refused with its own code and the charge refunded", async () => {
  const calls: string[] = [];
  const gate = await openGate(rpc({ ...charged, zad_free_photo_take: { ok: false } }, calls), "u", scan);
  assertEquals(gate.refusal?.body.error, "free_photo_cap");
  assert(calls.includes("zad_energy_refund"));
  assert(!calls.includes("zad_free_photo_refund"), "nothing was counted");
});

Deno.test("out of balance and over the cap says the cap, not «watch an ad»", async () => {
  const gate = await openGate(
    rpc({ zad_entitlement_consume: { allowed: false, reason: "image_cycle_cap" }, peek: { ok: false } }, []),
    "u",
    scan,
  );
  assertEquals(gate.refusal?.body.error, "free_photo_cap");
});

Deno.test("a failed or empty read gives the photo back; a good one keeps it", async () => {
  const calls: string[] = [];
  const run = rpc({ ...charged, zad_free_photo_take: { ok: true, counted: true } }, calls);
  const gate = await openGate(run, "u", scan);
  assert(gate.freePhoto);
  await settleCharge(run, gate, "u", false);
  assert(!calls.includes("zad_free_photo_refund"));
  await settleCharge(run, gate, "u", true);
  assert(calls.includes("zad_free_photo_refund"));
});

Deno.test("a paid account is not counted and voice is untouched", async () => {
  const gate = await openGate(
    rpc({ zad_entitlement_consume: { allowed: true, reason: "unlimited" }, zad_free_photo_take: { ok: true, counted: false } }, []),
    "u",
    scan,
  );
  assertEquals(gate, {});
  const calls: string[] = [];
  await openGate(rpc(charged, calls), "u", meterFor("voice_agent")!);
  assert(!calls.includes("zad_free_photo_take"));
});
