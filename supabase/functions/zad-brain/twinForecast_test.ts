// ٧٫٦: توقّع الأسبوع من البروفايل، وقياسه قبل ما يتفتح.
import { assert, assertEquals, assertStringIncludes } from "jsr:@std/assert@1";
import { forecastWeek, measure, twinForecastOn, weekAheadLine } from "./twinForecast.ts";

const DAY = 86_400_000;
const NOW = Date.parse("2026-12-01T12:00:00Z");

const spend = (daysAgo: number, amount: number, merchant: string, category = "أخرى") => ({
  created_at: new Date(NOW - daysAgo * DAY).toISOString(), amount, category, merchant_name: merchant, title: null,
  is_expense: true, txn_kind: "expense",
});

// ١٠٠ كل أسبوع، و١٠٠٠ إيجار كل ٣٠ يوم.
const house = [
  ...Array.from({ length: 30 }, (_, w) => spend(w * 7 + 3, 100, "كشك")),
  ...Array.from({ length: 7 }, (_, m) => spend(m * 30 + 20, 1000, "إيجار الشقة")),
];

Deno.test("the flag is off unless set to 1", () => {
  assertEquals(twinForecastOn(() => undefined), false);
  assertEquals(twinForecastOn(() => "0"), false);
  assertEquals(twinForecastOn(() => "1"), true);
});

Deno.test("a monthly payment is counted in the week it falls, not averaged over every week", () => {
  // Last rent 20 days before NOW: due again about 10 days after it.
  const due = forecastWeek(house, "Africa/Cairo", NOW + 7 * DAY);
  assertEquals(due?.due.map((d) => d.amount), [1000]);
  const quiet = forecastWeek(house, "Africa/Cairo", NOW - 5 * DAY);
  assertEquals(quiet?.due, []);
  assert((quiet?.profile ?? 0) < (quiet?.baseline ?? 0));
  assertEquals(forecastWeek([spend(3, 100, "كشك")], "Africa/Cairo", NOW), null);
});

Deno.test("the harness compares both on held-out weeks and gates on the sample", () => {
  const m = measure(Array.from({ length: 4 }, () => ({ txns: house, tz: "Africa/Cairo" })), NOW);
  assertEquals(m.households, 4);
  assert(m.n >= 40);
  assert((m.profileMae ?? 0) < (m.baselineMae ?? 0), JSON.stringify(m));
  assertEquals(m.decision?.deploy, true);
  assertEquals(measure([{ txns: house, tz: "Africa/Cairo" }], NOW).decision, null);
});

Deno.test("the line is an estimate and names what is due", () => {
  assertStringIncludes(weekAheadLine({ baseline: 1, profile: 1100, due: [{ name: "إيجار", amount: 1000 }] }, "EGP"), "إيجار 1000");
  assertEquals(weekAheadLine(null, "EGP"), "");
});
