# AGENTS_CONTEXT — ابدأ من هنا

**أول حاجة: اقرا `docs/agent/HANDOFF.md` (١٥ سطر) وماتستكشفش المشروع.**

ملخص مضغوط لأي جلسة أو عامل جديد. **حدّثه في نفس الكومِت** لما حاجة هنا تتغير.
التفاصيل والتاريخ في `docs/agent/CLAUDE_HISTORY.md` (بالـgrep) و`docs/agent/ZAD_OR_PLAN.md` و`docs/agent/SESSION_LOG.md`. افتحهم لما تحتاج تفصيلة، مش في أول الجلسة.
آخر تحديث: ٢٠٢٦-١١-٢٩ (P4.2 موصّل خلف `ZAD_LAYERED_SOLVE`، وبحث الذاكرة الهجين خلف `ZAD_HYBRID_MEMORY`).

## قاعدة التكامل (توجيه المالك ٢٠٢٦-١١-٢٩): مشروع واحد

- **أي RPC أو view أو ميجريشن جديد لازم يتوصّل بشاشة في نفس الـPR**، أو يتسجّل في `ZAD_FAMILY_PLAN.md` كـ«سيرفر بس» ومعاه اسم الصف اللي هيستهلكه. السيرفر من غير مستهلك = شغل ناقص.
- **مفيش منطق أعمال في Dart** (ميزانية، نواقص، توقعات، خصم رصيد). الشاشة بتقرا وجبة جاهزة من RPC وتعرضها بس («السندوتش»).
- طلبات المالك المفتوحة والترتيب: `docs/agent/SESSION_LOG.md` قسم «توجيه المالك — مشروع واحد» وصفوف U0–U4 في الخطة.

## المنتج والريبو

- زاد: مساعد مالي ومنزلي للعيلة، عربي (لهجة البيت)، على Google Play. Flutter بس (`zad_flutter/lib/`)، والسيرفر Supabase.
- **الدمج في `main` بينشر** المايجريشنز والـedge functions على الإنتاج (`.github/workflows/edge-functions.yml`). الـCI بيشغّل `deno check` و`deno test` وتستات SQL قبل النشر.
- الريبو اللي بيتشحن: `amirhesham957-bit/zad-app-1` (فرع من `main`، وPR، ودمج لما الـCI يخضر وبطلب المالك).

## المعمارية (٤ طبقات)

1. **الحواس:** موديل lite بيحوّل الكلام والفاتورة والإشعار لنية. مابيكتبش في أي جدول.
2. **نواة البيانات:** Postgres. `zad_events` دفتر مابيتمسحش. `zad_commit_intent(p_intent jsonb)` هو **الباب الوحيد للكتابة**.
3. **المحرك الحسابي** (م٣ وم٥، شغال جزئياً): دوال صافية في `supabase/functions/_shared/or/` (TSB، سؤال الأسبوع، ميزانية الانتباه، Hungarian، knapsack…). اتربط: تنبؤ المخزن في اللقطة (م٣.١)، والسؤال الأسبوعي في البوت (م٣.٣)، وميزانية الرسايل في المُرسِل (م٥.١).
   - التفاصيل التشغيلية لكل ميزة (P1.3 وP2.5 وP2.8 وP3.x وP4.x وم٣–م٨ وv2 والفلاجات المقفولة): **`docs/agent/ENGINE_REFERENCE.md`، بالطلب فقط** (grep على الاسم). أي ميزة جديدة تتوثق هناك مش هنا.
4. **العقل المتكلم:** `supabase/functions/zad-brain/index.ts` (حوالي ١٠٬٠٠٠ سطر، والأدوات بقت في `toolDefs.ts` و`chatTools.ts`)، بيحكي النتيجة. أي رقم في الرد لازم يكون ليه مصدر.

   - U3 (شات العيلة، ميجريشن `20261129140000`): `zad_family_chat_state(family)` قراية واحدة للشاشة (حضور من `zad_member_card` = نفس قواعد «آخر ظهور»: بموافقة أو لولي الأمر، الطفل لولي أمره بس، القاصر مايشوفش حد؛ مين بيكتب؛ إيصالات رسايلي، والأطفال في المستلمين لولي الأمر بس)، `zad_family_chat_mark(family, read)` وصلت/اتقرت، `zad_family_typing_set` هي الكتابة الوحيدة في `family_typing_status` (الجدول اتقفل على insert/update المباشر وفهرس فريد). كلهم بيتحققوا من `get_my_family_ids()`. المرفقات: دلو خاص `family-chat` (`20261129140100`، المسار `<family>/<user>/<ملف>`) ورسالة IMAGE/FILE بـ`metadata.path` والتريجر `zad_chat_attachment_guard` بيقفل المسار ومايتعدلش. Flutter: `family_chat_extras.dart` + حقل `chat` في `FamilyLifeView`، polling كل ٤ ثواني والتاب ظاهر بس.

## الباب الوحيد (م٢.٥ خلص ٢٢/١١)

- النية: `{user_id, kind, client_event_id (≤١٠٠ حرف، مفتاح التكرار), source (manual|receipt|bank|model|cron), payload, member_id?, confidence?, occurred_at?}`.
- الباب بيتأكد من صاحب الطلب والشكل والتكرار. التكرار بيرجع `duplicate:true` من غير كتابة.
- بعد كده بيندَه `zad_intent_<المجال>(p_uid, p_kind, p_payload, p_occurred)` وبيكتب الحدث في نفس الترانزاكشن. أي رفض بيتسجل في `zad_guard_events`.
- المجالات: inventory، shopping، pharmacy، money، subscription، debt، obligation، maintenance، document، appointment، settings، goal. التوزيع بـ`if/elsif` (`case` بيقع لو دالة مجال لسه مش موجودة).
- دالة المجال بترجع `{ok:true,row_id,payload:{...,before,after}}` أو `{ok:false,reason:'snake_code'}`. الصف بيتدوّر عليه بـ`id` و`user_id = p_uid` مع `for update`.
- آخر المايجريشن: `revoke all … from public, anon, authenticated, service_role`.
- في TS: `commitIntent(sb, userId, scope, tool, input, kind, payload)` في `zad-brain/commitIntent.ts`. الرفض بيرجع `refusalText(reason)`، والكود لازم يتضاف لـ`REASONS` بالعربي، **ومن غير تكرار مفاتيح**. التكرار بيرجع `DUPLICATE_REPLY`.
- المصدر من `intentSource(scope)`: لفة شات = `model`، كرون = `cron`، زرار أو تأكيد = `manual`. أدوات الفلوس (`CONFIRM_REQUIRED_TOOLS`) بتتسجل `manual`.
- `recordAction(...)` لازم يفضل بنفس الجدول والـid والـprevious/next، عشان `zad_agent_undo` يعرف يرجّع.
- `member_id` إلزامي على المخزن والتفضيلات والأهداف (م٢.٦): trigger بيملاه بصف «أنا» لو مااتبعتش، و`payload.member_id` لازم يكون لنفس المستخدم وإلا `member_not_found` (بيتفحص عند إضافة صف جديد بس).
- Flutter بيكتب من غلاف الموبايل `zad_commit_my_intent(p_kind, p_client_event_id, p_payload, p_occurred_at, p_trace_id)` (المستخدم من الـJWT، المصدر manual): مساعد `core/data/commit_my_intent.dart`. الأنواع المسموحة: المخزن، وP1.6b: `money.logged/updated/deleted/limit_set/category_budget_set` و`settings.emergency_fund_set`، و`debt.added/updated/deleted` و`obligation.added/updated/deleted` و`subscription.added/updated/deleted` (الإضافة بـ`item_id` = id الصف من الـOutbox وتكراره مابيعملش صف تاني)، وإعدادات الحساب: `money.limit_set` (بيكتب `balance_anchored_at` كمان) و`settings.cycle_start_set` (`day:null` = مسح) و`settings.market_set` و`settings.app_flag_set`، وقراءة الإشعارات `settings.notification_switch_set` وفك ربط تيليجرام `settings.telegram_unlinked` (كود الربط نفسه insert مباشر عن قصد: إثبات الهوية وماينفعش يدخل دفتر الأحداث)، والبيت: `maintenance.added/updated/deleted` (+`purchase_date`) و`document.saved/deleted` (الفنيين الموثوقين لسه مباشرة: مفيش نوع ليهم)، والمواعيد `appointment.added/updated/deleted` (الإضافة بـ`item_id` اختياري = id الصف من الـOutbox؛ تذكيرات وزيارات الأماكن `zad_place_*` لسه مباشرة، مفيش مجال ليها)؛ مراية `zad_user_budget` بتمشي لوحدها لأن الباب بيكتب `zad_users`. نوع جديد لزرار = يتضاف في قايمة الغلاف بميجريشن (انسخ تعريف الغلاف من **آخر** ميجريشن بيعرّفه، حالياً `20261129210000`، وأنواع العيلة `family.chore_added/chore_pref_set/goal_added/spend_limits_set/fund_added/fund_contributed/challenge_added`) + تست `member_profile_door_test.sql` (اسم الفرد وإيموجيه) أو `money_buttons_test.sql` أو `debts_buttons_test.sql` أو `settings_buttons_test.sql` أو `telegram_notifications_test.sql` أو `home_buttons_test.sql` أو `appointments_buttons_test.sql`.
- `oneDoor_test.ts` بيفشل لو أي ملف في `zad-brain` (أو `_shared/doseDoor.ts`) كتب مباشرة في جدول من الـ١٦ اللي ورا الباب.

## قاعدة العمّال والتحقق (توجيه المالك ٢٠٢٦-١١-٢٩)

- **٢ عمّال بالكتير في نفس الوقت.** مراقبة الانتظار بخلفية واحدة من غير تكرار تقارير.
- **التحقق المحلي = ملف التست المستهدف بس.** ممنوع `flutter test` الكامل محلياً (الـCI بيعمله). ينطبق على `flutter test <ملف>` / `deno test <ملف>`.

## التستات (محلي، قبل أي كومِت)

```bash
cd supabase/functions && ~/.deno/bin/deno check zad-brain/index.ts zad-telegram-bot/index.ts && ~/.deno/bin/deno test -A zad-brain/ _shared/ _schema/
# SQL: حاوية Postgres اسمها zadpg. كل سطر في LIST بتاع edge-functions.yml = داتابيز جديدة والملفات بالترتيب، والأخير هو التست
db=t_x_$RANDOM; docker exec zadpg createdb -U postgres $db; for f in <chain>; do docker exec -i zadpg psql -U postgres -d $db -v ON_ERROR_STOP=1 -q < "$f"; done
# e2e (Postgres + PostgREST + كود العقل الحقيقي، مش الحي أبداً):
E2E_DB=t_e2e_x E2E_PORT=39xx E2E_REST=zad-e2e-rest-x bash supabase/sql/e2e/run_commit_intent_e2e.sh   # آخر سطر: e2e: all checks passed (بيشغّل كمان ساندوتش الزرار P1.6a: button_manifest.json + button_e2e.ts؛ حارسه في _schema/button_manifest_test.ts؛ job button-e2e في الـCI)
```
- السقالة (`supabase/sql/tests/*_scaffold.sql`) بتعيد شكل الجداول **زي الحي**: اقرا `information_schema` و`pg_constraint` بـSELECT بس.
- Mutation check: التست الجديد لازم يوقع لو الميجريشن بتاعته اتشالت.
- Flutter: `flutter analyze` (لازم «No issues found!») و`flutter test`. **ممنوع `flutter build` والمحاكي والـSDK داخل الكودسبيس** (المساحة): البناء والسكرين شوتس في `emulator-visual-check.yml` بالسحابة. اقرا `EXIT=` الحقيقي، مش آخر سطر في `| tail`.

## قواعد مابتتكسرش

- شريحة واحدة = كومِت واحد = تحقق كامل. ماتقولش «خلص» من غير نتيجة تست اتشغّل **بعد** التغيير.
- الداتابيز الحية: SELECT بس للقياس. أي تغيير يبقى ميجريشن في الريبو والـCI ينشره. ممنوع `apply_migration` بإيدك، وممنوع `repair --status reverted`.
- RLS على أي جدول جديد. `family_id` اللي جاي من العميل مايتصدقش (`get_my_family_ids()`).
- النصوص العربي اللي **بتتطابق أو بتتخزن** (پارسر البنك، الفئات، الوحدات، البرومبتات) ماتتترجمش.
- الفلوس `Double` بـ`asMoney()`. مفيش DI framework.
- البرومبت: البيانات اللي جاية من العميل أو من الـOCR تفضل جوه بلوكات `=== SECTION ===`، والقواعد فوقها.
- Flutter: `ZadSpacing` و`ZadType` و`ZadColors`، وحالة فاضي حقيقية لكل لستة، والأهداف اللي بتتلمس ≥ ٤٤dp، و`showFieldDialog` للحقول. والـfeature مابيستوردش feature تانية (`feature_boundaries_test`).
- الوقت المدني = منطقة السوق بتاعة الحساب (`accountTimeZoneProvider`)، مش الجهاز.
- `supabase/config.toml` فيه `verify_jwt` لكل فانكشن، ماتشيلوش (بوت التليجرام هيقع).
- الموديلات: Gemini (٥ مفاتيح `ZAD_API_KEY_1..5`) وبعده Groq `openai/gpt-oss-120b`. الـsecret بيغلب الـdefault اللي في الكود. الرؤية مابتعديش على Groq أبداً.
- مفيش Mem0 ولا Graphiti ولا LangGraph (قرار م٩.٤). الذاكرة بتتبني جوه Postgres.
- بحث الذاكرة الهجين (P3.2، `20261129100000`): `zad_memory_hybrid_search(user, text, embedding?, limit, member?)` = رجل نص (`zad_arabic_norm`) + رجل cosine بـRRF، service_role بس، موصّل في zad-brain خلف `ZAD_HYBRID_MEMORY` (مقفول افتراضياً، الرجوع للبحث الدلالي القديم؛ `hybridMemoryWiring.ts`). الـCI (`sql-tests` و`button-e2e`) على `pgvector/pgvector:pg17` فتستات الـembedding (`vector_schema_test` و`memory_heals_test` و`memory_time_entities_test` و`memory_occasions_test` و`memory_hybrid_search_test`) بتشتغل في كل PR.

## فين إيه

| الحاجة | المكان |
|---|---|
| تسليم سريع للجلسة | `docs/agent/HANDOFF.md` |
| تفاصيل المحرك P1–P4 والفلاجات (بالطلب) | `docs/agent/ENGINE_REFERENCE.md` |
| **الخطة الشغالة** (شرايح P0…P4، القرارات، المرفوض، الحقائق المقاسة، فريق التنفيذ) | `docs/agent/ZAD_FAMILY_PLAN.md`: قسم «دلوقتي» بس |
| الخطة القديمة (م١…م٩، اتقفلت ٢٧/١١) | `docs/agent/ZAD_OR_PLAN.md` (مرجع) |
| آخر جلسة وفخاخها | آخر قيد في `docs/agent/SESSION_LOG.md` |
| شغل الواجهة | `docs/agent/UI_OVERHAUL_STATUS.md` (حدّثه في نفس الكومِت) |
| Flutter: الاتفاقات والفجوات | `docs/agent/FLUTTER_MIGRATION.md` |
| قناة البنك (ماتشددش الفلترة من غير قياس) | `docs/agent/BANK_NOTIFICATION_CHANNEL.md` |
| توزيع الشغل على عمّال | `.claude/skills/orchestrate-workers/SKILL.md` (المراجعة والدمج) و`.claude/skills/external-workers/SKILL.md` (NVIDIA وGemini وGroq عبر opencode) |
| مواصفات شرايح م٣ الجاهزة للعمّال | `.claude/tasks/<slice>/TASK_WORKER.md` (مش متتبعة في git) |
| الترندز / تيك توك / العروض مابتوصلش | `docs/agent/SEARCH_HEALTH_RUNBOOK.md` |

## آخر الجلسة

علّم مربع الخطة في الكومِت اللي بيقفله، وضيف قيد في `SESSION_LOG.md` (اتعمل إيه، واتقاس إيه، والمالك قال إيه، وفاضل إيه، والفخاخ)، وحدّث الملف ده لو حاجة فيه اتغيرت.
