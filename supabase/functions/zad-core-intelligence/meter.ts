// العدّاد (فحص ما قبل الإطلاق ٢٠٢٦-١٠-١٢): الفنكشن دي ماكانتش بتخصم محاولات ولا بتعدّ —
// مسح الصور والصوت وكل الأكشنات النصية كانت مفتوحة لأي توكن، من غير حد. سكريبت واحد كان
// يقدر يخلّص مفاتيح Gemini المشتركة (٢٠ طلب في اليوم لكل مفتاح على 3.5-flash) على كل العملاء.
//
// القاعدة:
//   * توكن عميل: حد في الدقيقة وفي اليوم لكل نوع (zad_rate_take)، والمسح بيخصم محاولتين
//     (zad_entitlement_consume 'scan')، والسؤال الصوتي (voice_agent) بيخصم محاولة صوت واحدة —
//     المجاني من ١٠/١١: صورتين و٣ أسئلة صوتية كل ساعتين (20261110210000)، والمدفوع زي ما هو.
//     قراية الرد بصوت (voice_synthesize) بتتعدّ بس ومابتخصمش: السؤال ورده محاولة واحدة،
//     وقراية ردود الشات مجانية للكل.
//   * مسح أو سؤال صوتي رجع فاضي (صورة مش مقروءة، الموديل ماردّش) بيرجّع اللي اتخصم — العميل مابيدفعش
//     على حاجة ماخدهاش، والحد في الدقيقة واليوم هو اللي بيمنع استغلال ده.
//   * توكن الخدمة (العقل، بوت تليجرام): من غير عدّاد هنا — ليهم بواباتهم.
//   * من غير حساب (مفتاح anon اللي جوه الـAPK): المسح والصوت مرفوضين.
//
// الحدود دي حماية من الإساءة، مش حدود منتج: المسح ٦ في الدقيقة (العميل الحقيقي بيصوّر فاتورة
// كل كام دقيقة)، والصوت ٤٠ (رد واحد بيتقطّع لـ٦–١٠ أجزاء، voice_output_controller.dart)،
// والباقي ٤٠ (الشاشة الرئيسية بتطلب كذا أكشن مع بعض).

export type Bucket = "vision" | "voice" | "other";

export interface Meter {
  bucket: Bucket;
  /** نوع الخصم في zad_entitlement_consume، أو null لو الأكشن مابيخصمش. */
  kind: "scan" | "voice" | null;
  perMinute: number;
  perDay: number;
}

const SCAN_ACTIONS = new Set([
  "analyze_receipt",
  "analyze_inventory_image",
  "analyze_medicine_image",
  "analyze_document_image",
  "analyze_statement",
  "analyze_glucose_meter",
]);
const VOICE_ACTIONS = new Set(["voice_synthesize", "voice_agent"]);
// ليها حراسها الخاصة (مفتاح الخدمة أو أدمن) ومابتصرفش من مفاتيح العملاء.
const OWN_GUARD = new Set(["provider_health", "voice_selftest", "admin_recent_activity"]);

/** عدّاد الأكشن، أو null لو مالوش عدّاد هنا. */
export function meterFor(action: unknown): Meter | null {
  if (typeof action !== "string" || !action || OWN_GUARD.has(action)) return null;
  if (SCAN_ACTIONS.has(action)) return { bucket: "vision", kind: "scan", perMinute: 6, perDay: 100 };
  if (action === "voice_agent") return { bucket: "voice", kind: "voice", perMinute: 40, perDay: 1000 };
  if (VOICE_ACTIONS.has(action)) return { bucket: "voice", kind: null, perMinute: 40, perDay: 1000 };
  return { bucket: "other", kind: null, perMinute: 40, perDay: 800 };
}

/** المسح رجع من غير قراءة، أو السؤال الصوتي من غير كلام — الأشكال الفاضية اللي كل أكشن بيرجّعها في index.ts. */
export function scanCameBackEmpty(action: string, body: unknown): boolean {
  if (!body || typeof body !== "object") return true;
  const b = body as Record<string, unknown>;
  if (typeof b.error === "string") return true;
  switch (action) {
    case "analyze_receipt":
      return !(Number(b.total) > 0) && !(Array.isArray(b.items) && b.items.length > 0);
    case "analyze_inventory_image":
      return !(Array.isArray(b.items) && b.items.length > 0);
    case "analyze_medicine_image":
      return b.medicine == null;
    case "analyze_document_image":
      return b.document == null;
    case "analyze_statement":
      return b.statement == null;
    case "analyze_glucose_meter":
      return b.reading == null;
    case "voice_agent":
      return !(typeof b.transcript === "string" && b.transcript.trim());
    default:
      return false;
  }
}

export const TOO_FAST_MESSAGE = "بالراحة عليّ شوية 😅 طلبات كتير ورا بعض — جرّب تاني بعد دقيقة.";
export const DAY_CAP_MESSAGE = "وصلت لحد النهارده من الطلبات دي — نكمّل بكرة 🙏";
export const NO_ATTEMPTS_SCAN_MESSAGE =
  "رصيد محاولاتك مايكفيش قراية الصورة (القراية بمحاولتين). الرصيد بيتجدد لوحده، أو تقدر تشوف الباقات.";
export const NO_ATTEMPTS_VOICE_MESSAGE = "رصيد الصوت خلص لحد التجديد الجاي.";
export const NO_VOICE_TODAY_MESSAGE =
  "خلصت أسئلتك الصوتية النهارده (٦ في اليوم في الباقة المجانية) — بترجع بكرة. اكتب سؤالك عادي، أو اشترك وكلّم زاد بصوتك من غير حد.";

// المجاني (20261110210000): ٢ صورة و٣ أسئلة صوتية كل ساعتين، كل نوع لوحده، والإعلان بيزوّدهم.
export const NO_IMAGES_NOW_MESSAGE =
  "خلصت صورك المجانية (٢ كل ساعتين) — بترجع لوحدها، أو شاهد إعلان وخد صورة زيادة، أو شوف الباقات.";
export const NO_VOICE_NOW_MESSAGE =
  "خلصت أسئلتك الصوتية (٣ كل ساعتين) — بترجع لوحدها، أو شاهد إعلان وخد سؤال صوتي زيادة. وتقدر تكتب سؤالك عادي.";

// سقف أمان للتصوير (قرار المالك ٢٠٢٦-١٢-٠٣): ١٥ صورة في اليوم للحساب حتى مع الإعلانات والباقات، عشان
// فاتورة موديل الرؤية. بيتعدّ في bucket لوحده بعد الخصم، فالطلب المرفوض مابيتحسبش.
export const PHOTOS_PER_DAY = 15;
export const PHOTO_DAY_MESSAGE = "وصلت لحد التصوير النهارده (١٥ صورة) — بيرجع بكرة. تقدر تكتب البيانات بإيدك.";

// سقف المجاني في اليوم بتوقيته، فوق رصيد المحاولات (قرار المالك ٢٠٢٦-١٢-٠٥، 20261228000000). الرقم هنا بس.
export const FREE_PHOTOS_PER_DAY = 3;
export const FREE_PHOTO_CAP_MESSAGE =
  `خلصت صور النهارده المجانية (${FREE_PHOTOS_PER_DAY} في اليوم) — بترجع بكرة. سجّلها بالصوت أو اكتبها بإيدك.`;
/** مزوّد قراية الصور مش متاح (حصة أو عطل) — مش «صورتك مش واضحة». */
export const VISION_UNAVAILABLE_MESSAGE = "معرفتش أقرا الصورة دلوقتي — جرّب كمان شوية أو سجّلها بالصوت.";
export const VISION_UNAVAILABLE_BODY = { error: "vision_unavailable", message: VISION_UNAVAILABLE_MESSAGE };

export type Rpc = (fn: string, args: Record<string, unknown>) => Promise<{ data: unknown; error: { message: string } | null }>;

export interface GateResult {
  /** رد جاهز بدل تشغيل الأكشن. */
  refusal?: { status: number; body: Record<string, unknown> };
  /** اتخصم من الرصيد فعلاً — يرجع لو الأكشن رجع فاضي. */
  charged?: "scan" | "voice";
  /** صف الدفتر (zad_energy_ledger) للخصم ده — لو اتسجّل. من غيره الرجوع بالطريقة القديمة. */
  chargeId?: string;
  /** إعادة لنفس الطلب (zad_charge_once): اتخصم قبل كده، ففشلها مابيرجّعش خصم الأولاني. */
  replay?: boolean;
  /** اتعدّت من سقف الصور المجاني — ترجع لو القراية فشلت أو رجعت فاضية. */
  freePhoto?: boolean;
}

export const RETRY_LIMIT_MESSAGE = "الطلب ده اتعاد كتير — جرّب بصورة أو تسجيل جديد.";

/**
 * حد العميل، وبعده الخصم. الحد اللي فشل في الداتابيز مفتوح؛ الخصم اللي فشل مقفول.
 * [requestKey] = بصمة الطلب: إعادة نفس الصورة/الملف/التسجيل مابتتخصمش تاني (zad_charge_once).
 */
export async function openGate(rpc: Rpc, userId: string, meter: Meter, requestKey?: string): Promise<GateResult> {
  const { data: rate, error: rateErr } = await rpc("zad_rate_take", {
    p_user: userId, p_bucket: meter.bucket, p_per_minute: meter.perMinute, p_per_day: meter.perDay,
  });
  if (rateErr) console.error("[meter] zad_rate_take failed, letting the call through:", rateErr.message);
  const r = rate as { ok?: boolean; reason?: string } | null;
  if (!rateErr && r?.ok === false) {
    const day = r.reason === "day";
    return {
      refusal: {
        status: 429,
        body: { error: day ? "daily_cap" : "too_fast", message: day ? DAY_CAP_MESSAGE : TOO_FAST_MESSAGE },
      },
    };
  }
  if (!meter.kind) return {};
  const photoCapped = { refusal: { status: 429, body: { error: "daily_cap", message: PHOTO_DAY_MESSAGE } } };
  if (meter.kind === "scan") {
    // قبل الخصم: اللي وصل للسقف ورصيده صفر مايتقالوش «شاهد إعلان».
    const { data: used, error: usedErr } = await rpc("zad_photos_today", { p_user: userId });
    if (usedErr) console.error("[meter] zad_photos_today failed:", usedErr.message);
    if (!usedErr && typeof used === "number" && used >= PHOTOS_PER_DAY) return photoCapped;
  }

  const { data, error } = requestKey
    ? await rpc("zad_charge_once", { p_user: userId, p_key: requestKey, p_kind: meter.kind, p_tz: "UTC" })
    : await rpc("zad_entitlement_consume", { p_user: userId, p_kind: meter.kind, p_tz: "UTC" });
  if (error) {
    console.error("[meter] charge failed:", error.message);
    return { refusal: { status: 503, body: { error: "entitlement_unavailable" } } };
  }
  const c = data as { allowed?: boolean; reason?: string; charge_id?: string } | null;
  const freeCapped = {
    refusal: { status: 429, body: { error: "free_photo_cap", message: FREE_PHOTO_CAP_MESSAGE } },
  };
  // رصيده خلص وسقف اليوم كمان: «شاهد إعلان» مش هتنفعه.
  if (meter.kind === "scan" && c?.allowed !== true && c?.reason !== "retry_limit") {
    const { data: peek } = await rpc("zad_free_photo_take", { p_user: userId, p_limit: FREE_PHOTOS_PER_DAY, p_peek: true });
    if ((peek as { ok?: boolean } | null)?.ok === false) return freeCapped;
  }
  if (c?.allowed !== true && c?.reason === "retry_limit") {
    return { refusal: { status: 429, body: { error: "daily_cap", message: RETRY_LIMIT_MESSAGE } } };
  }
  if (c?.allowed !== true && c?.reason === "voice_daily_cap") {
    return { refusal: { status: 402, body: { error: "no_voice_today", message: NO_VOICE_TODAY_MESSAGE, entitlement: c } } };
  }
  if (c?.allowed !== true) {
    return {
      refusal: {
        status: 402,
        body: {
          error: "no_attempts",
          message: c?.reason === "image_cycle_cap"
            ? NO_IMAGES_NOW_MESSAGE
            : c?.reason === "voice_cycle_cap"
            ? NO_VOICE_NOW_MESSAGE
            : meter.kind === "scan"
            ? NO_ATTEMPTS_SCAN_MESSAGE
            : NO_ATTEMPTS_VOICE_MESSAGE,
          entitlement: c,
        },
      },
    };
  }
  let freePhoto = false;
  if (meter.kind === "scan" && c.reason !== "already_charged") {
    const { data: free, error: freeErr } = await rpc("zad_free_photo_take", { p_user: userId, p_limit: FREE_PHOTOS_PER_DAY });
    if (freeErr) console.error("[meter] zad_free_photo_take failed, letting the call through:", freeErr.message);
    const f = free as { ok?: boolean; counted?: boolean } | null;
    if (!freeErr && f?.ok === false) {
      if (c.reason === "quota") {
        if (c.charge_id) await rpc("zad_energy_refund", { p_id: c.charge_id, p_by: "function" });
        else await rpc("zad_entitlement_refund", { p_user: userId, p_kind: "scan" });
      }
      return freeCapped;
    }
    freePhoto = !freeErr && f?.counted === true;
  }
  const free = freePhoto ? { freePhoto: true } : {};
  if (meter.kind === "scan") {
    const { data: taken, error: takeErr } = await rpc("zad_rate_take", {
      p_user: userId, p_bucket: "photo_day", p_per_minute: 1000, p_per_day: PHOTOS_PER_DAY,
    });
    if (takeErr) console.error("[meter] photo_day take failed, letting the call through:", takeErr.message);
    // طلبين في نفس اللحظة على آخر صورة: الخصم بيرجع.
    if (!takeErr && (taken as { ok?: boolean } | null)?.ok === false) {
      // خصم ليه صف دفتر لازم يرجع منه، وإلا الإعادة تعدّي ببلاش والكرون يرجّعه مرة تانية.
      if (c.reason === "quota") {
        if (c.charge_id) await rpc("zad_energy_refund", { p_id: c.charge_id, p_by: "function" });
        else await rpc("zad_entitlement_refund", { p_user: userId, p_kind: "scan" });
      }
      if (freePhoto) await rpc("zad_free_photo_refund", { p_user: userId });
      return photoCapped;
    }
  }
  if (c.reason === "already_charged") return { charged: meter.kind, chargeId: c.charge_id, replay: true };
  // 'quota' بس معناها إن فيه خصم حصل؛ media_pass و unlimited مابيخصموش.
  if (c.reason !== "quota") return { ...free };
  // zad_charge_once فتح صف الدفتر بنفسه.
  if (c.charge_id) return { charged: meter.kind, chargeId: c.charge_id, ...free };
  // الدفتر: الخصم من غير نتيجة أو الرجوع الفاشل بيتسوّى بالكرون بعد ١٠ دقايق (zad_energy_settle).
  // تسجيل الدفتر فشل = نفس السلوك القديم، مايوقفش الأكشن.
  const { data: id, error: ledgerErr } = await rpc("zad_energy_open", { p_user: userId, p_kind: meter.kind });
  if (ledgerErr) console.error("[meter] zad_energy_open failed:", ledgerErr.message);
  return typeof id === "string" && id && !ledgerErr
    ? { charged: meter.kind, chargeId: id, ...free }
    : { charged: meter.kind, ...free };
}

/**
 * بعد الأكشن: فاضي يرجّع المحاولة، وغير كده يقفل الخصم. الرجوع الفاشل بيفضل مفتوح في الدفتر
 * والكرون يعيده. قفل 'done' الفاشل بيتعاد مرة، عشان الكرون مايرجّعش نتيجة اتسلّمت.
 */
export async function settleCharge(rpc: Rpc, gate: GateResult, userId: string, empty: boolean): Promise<void> {
  if (empty && gate.freePhoto) {
    const { error } = await rpc("zad_free_photo_refund", { p_user: userId });
    if (error) console.error("[meter] free photo refund failed:", error.message);
  }
  if (!gate.charged) return;
  if (empty) {
    if (gate.replay) return;
    const { error } = gate.chargeId
      ? await rpc("zad_energy_refund", { p_id: gate.chargeId, p_by: "function" })
      : await rpc("zad_entitlement_refund", { p_user: userId, p_kind: gate.charged });
    if (error) console.error("[meter] refund failed:", error.message);
    return;
  }
  if (!gate.chargeId) return;
  for (let i = 0; i < 2; i++) {
    const { error } = await rpc("zad_energy_done", { p_id: gate.chargeId });
    if (!error) return;
    console.error("[meter] zad_energy_done failed:", error.message);
  }
}
