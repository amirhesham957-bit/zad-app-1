---
title: خطة زاد v2 — العقل العائلي (ZAD_FAMILY_PLAN)
date: 2026-11-27
status: active — الخطة الوحيدة الشغالة من ٢٠٢٦-١١-٢٧ (ZAD_OR_PLAN اتقفلت بقرار المالك)
doc: https://claude.ai/artifact/FpvL9vVYFGmvmADHUTfWBW
related:
  - "[[ZAD_OR_PLAN]]"
  - "[[SESSION_LOG]]"
---

# خطة زاد v2 — العقل العائلي

زاد v2 وكيل واحد لكل فرد في العيلة: بيتنبأ بدقة مقاسة، وبيقرر بـOR يستحمل الغلط، وبيتكلم زي فرد من البيت.
الملف ده **مصدر الحالة**. الدوك المرئي (الرابط فوق، فيه الرسومات والشرح الطويل) مرجع للقراية بس، ومش لازم تفتحه عشان تشتغل.

## إزاي تستعمل الملف ده (اقراه الأول، ٣٠ ثانية)

1. اقرا **«دلوقتي»** تحت. ماتقراش الملف كله.
2. روح لصف الشريحة اللي في «دلوقتي» في جدول مرحلتها، واقرا «قواعد التصميم» للجزء ده بس لو محتاج.
3. «حقائق مقاسة» و«قرارات المالك» و«مرفوض» **ماتتعادش ولا تتفتح تاني**. لو الكود بقى عكس حقيقة مكتوبة: وقّف واسأل (CLAUDE.md ٨).
4. الحالات: `[ ]` مابدأتش · `[~]` شغالة (اكتب الفرع) · `[x]` خلصت (اكتب PR والدليل) · `[-]` اتلغت (اكتب ليه) · `[!]` مستنية المالك.
5. **نفس الكومِت اللي بيقفل شريحة** بيحدّث صفها و«دلوقتي» وسطر في «السجل» آخر الملف، وقيد في `SESSION_LOG.md`.
6. شريحة واحدة = فرع واحد = كومِت واحد = تحقق كامل. ارفع الفرع بعد كل كومِت. الدمج في `main` بطلب المالك بس.

### فريق التنفيذ (إذن دائم من المالك، ٢٠٢٦-١١-٢٧)

المالك أذن بشكل دائم لتنفيذ الخطة دي بـ**٣ وكلاء مساعدين: اتنين Haiku وواحد Sonnet**. ماتسألش عن الإذن كل مرة. ده استثناء صريح من CLAUDE.md ٦ لشغل الخطة دي بس.

| الوكيل | النوع | بيعمل إيه | مابيعملش |
|---|---|---|---|
| الكشّاف | `haiku-scout` | يلاقي الملفات والسطور والاستخدامات لصف الشريحة، ويرجّع مسارات وسطور واقتباسات قصيرة | مابيكتبش، ومابيقررش تصميم |
| المشغّل | `haiku-runner` | يشغّل التحقق المكتوب في صف الشريحة (deno/flutter/SQL/e2e) ويرجّع `EXIT=` الحقيقي وأقصر سطر خطأ | مابيصلّحش الكود |
| البنّا | `sonnet-builder` | ينفّذ الشريحة من المواصفة اللي الجلسة الرئيسية كتبتها، ويكتب التست اللي يوقع من غير التغيير | مابيحكمش على شغله بنفسه |

**إزاي بيساعدوا بعض:** الكشّاف بيجهّز الخريطة ← الجلسة الرئيسية تكتب المواصفة ← البنّا ينفّذ ← المشغّل يتحقق بعيون نضيفة ← الجلسة الرئيسية تراجع الـdiff وتحدّث الخطة وتكومِت. لو المشغّل لقى فشل، النتيجة ترجع للبنّا مش للجلسة تخمّن. والكشّاف ينفع يشتغل على الشريحة الجاية وقت ما البنّا شغال. ٣ وكلاء بالكتير في نفس الوقت.

**قالب الرسالة لأي وكيل** (عشان مايقراش من الأول):
`اقرا docs/agent/ZAD_FAMILY_PLAN.md قسم «دلوقتي» وصف <ID> بس، والملفات دي: <...>. المطلوب: <...>. ارجع: <...>.`

### توفير الكوتة والكونتكست

- ماتطلبش من أي وكيل يقرا AGENTS_CONTEXT أو الخطة كلها. صف الشريحة والملفات اللي فيه كفاية.
- **البحث:** `grep` على اسم الدالة/الجدول اللي في الصف، واقرا الجزء ده بس. الملفات الكبيرة (`zad-brain/index.ts` ~١٠٬٠٠٠ سطر) بالـoffset.
- **العمّال الخارجيين** (`.claude/skills/external-workers/SKILL.md`) للشرايح الكود الصافي لو الكوتة ضيقة.
- **المهارات وقت الحاجة:** `verified-done` قبل «خلصت»، `root-cause-first` لأي bug، `minimal-diff` وقت الكتابة، `evidence-audited-analysis` لأي رقم من الحي.
- **قبل ما الكونتكست يتضغط أو الجلسة تخلص:** حدّث «دلوقتي» وارفع. ده التسليم الوحيد اللي الجلسة الجاية هتشوفه.

## دلوقتي

كل صفوف الخطة اتقفلت، والكود على `main` هو المرجع. الباقي خطوات تشغيلية عند المالك بعد الإطلاق (٢٠٢٦-١١-٢٩):

1. نشر نسخة Flutter على Google Play: ملف الـAAB artifact اسمه `app-release-aab` في تشغيل `Build Flutter Debug APK` على `main` (بيتبني بـ`--obfuscate --split-debug-info`، والرموز في artifact `app-symbols`).
2. قيم SHEIN: `scripts/shein_save_onelink.sh "<onelink>" "<عنوان>"` بيحفظ العرض لـEG وSA وALL بعد التأكد من `koc_id`.
3. تشغيل `live_smoke.ts` مرة واحدة.
4. قياس P3.6 مرة واحدة (`MEASURE_SUPABASE_URL` و`MEASURE_SERVICE_KEY`).
5. تجربة الموبايل، وتجربة الإعلان على جهاز حقيقي (P0.1).
6. فتح الفلاجات `ZAD_*` (ومنها `ZAD_WEATHER_ALERTS=1`) واحد واحد بعد قياسه، وP2.9 (`ZAD_FAMILY_PERSONA`) تدريجياً.
7. `REVOKE SELECT` على أعمدة الميزانية بعد وصول نسخة Flutter: انقل `supabase/deferred/20261129080000_revoke_budget_columns_select.sql` لـ`supabase/migrations/` بـtimestamp جديد أكبر من `20261129200000`، وضيف `budget_columns_revoked_test.sql` لقايمة SQL في `edge-functions.yml`. الدمج بينشر.

## قرارات المالك (٢٠٢٦-١١-٢٧، ماتتفتحش تاني)

- `ZAD_WEATHER_ALERTS`: يتفعّل فوراً على الإنتاج، ويتراجع تحديث لوكيشن `zad_users`.
- `ZAD_FAMILY_PERSONA`: مقفول لحد ما P2.2 وP2.3 يخلصوا.
- كوتة المجاني: مسح فاتورة واحد + ٢ رسالة شات في اليوم من غير إعلان. بعدها كل طلب = إعلان Rewarded واحد بالـSSV.
- Interstitial: واحد كل ٣ دقايق بالكتير، عند نهاية مهمة بس، وممنوع نهائياً لحسابات الأطفال (`minorGuard.ts`).
- Android بس: Play Billing + RTDN. مفيش RevenueCat ومفيش iOS دلوقتي.
- مصاريف البالغ للأب: بموافقة صريحة بس، ما عدا التنبيهات المالية الحرجة وطلبات الدعم. القاصر تحت ولاية كاملة.
- توسيع `zad_bank_listener` للحجوزات والتوصيل: موافق، بقوالب على الجهاز، بشرط قياس Precision وRecall في نفس الشريحة قبل الدمج.
- كل شريحة مستقلة ومن غير جدول زمني.

## مرفوض (ماتقترحوش تاني)

| الفكرة | ليه |
|---|---|
| `AiGate` في Flutter بيخصم الطاقة | الخصم من الموبايل بيتزوّر وطلبين متوازيين بيعدّوا الرصيد. البوابة على السيرفر |
| `household_archetype` قيمة واحدة | العيلة ممكن تبقى كبيرة ومعيلة ومسافرة مع بعض. سمات مركبة بتواريخ |
| `persona_json` / `preferences_json` بلوك كبير | كل حقيقة صف بمصدر وثقة وتاريخ عشان تتصحح وتترجع |
| جدول `catalog_trends` جديد | موجود في `zad_deals` و`zad_affiliate_offers` و`zad_trend_surges` و`zad_area_trends` و`week_trends` |
| ٤ عقول منفصلة (orchestrator/extractor/...) | قرار «عقل واحد في `zad-brain`» (ZAD_OR_PLAN). التخصصات في `specialists.ts`، والاستخراج job ليلي |
| SSL Pinning | تغيير شهادة Supabase يوقّع التطبيق كله |
| قفل الجلسة بـRASP على الـroot | بيقفل عملاء حقيقيين. Play Integrity على المكافآت والدفع بس |
| Server-Driven UI كامل | المطلوب دوال عرض بأرقام جاهزة و`available_actions`، مش محرك رسم |
| الموديل يكتب معادلة الـOR | الموديل يقترح، القالب يبني القيد، الـsolver يحل، الحارس يتحقق |
| استنتاج صحة/دين/علاقات | بيتكتب لما العميل يقوله بس (`healthInferenceGuard.ts`) |
| Mem0 / LangGraph / OpenJarvis كمكتبة | قرار م٩.٤. OpenJarvis مرجع تصميم بس |
| glpk.js | رخصة GPL |

## حقائق مقاسة (٢٠٢٦-١١-٢٧، grep على الريبو)

- ١٩٧ جدول في المايجريشنز، ١٠٠ منهم مالهمش ذكر في `zad_flutter/lib`، و١٢ محدش بيقراهم (`zad_ai_budget`، `zad_bank_formats`، `zad_memory_reviews`، `zad_pantry_calibration`، `zad_founder_alerts`، ...). ٤٦ فولدر في `zad_flutter/lib/features/`. صفر `TODO` وصفر handler فاضي: الزراير الميتة مسارات بتقع وقت التشغيل.
- `zad-brain/voiceMoments.ts:471` بيقرا `zad_waste_log`، واتمسح في `20260905130000_drop_dead_tables.sql`.
- الإعلانات: الـInterstitial بيتحمّل مسبقاً (`shared/ads/application/interstitials.dart`). الـRewarded بيتحمّل وقت الضغط (`shared/ads/data/rewarded_ads.dart:52`). مفيش `testDeviceIds`.
- المكافأة على السيرفر صح: `admob-ssv` بيتحقق وينده `zad_ad_reward_grant`.
- الماسح: `zad-core-intelligence` بيخصم قبل التحليل (`meter.ts:114` `zad_entitlement_consume`) وبيرجّع لو `status >= 400` أو الفاتورة فاضية (`index.ts` ~١٩٨٥). فشل الرجوع بيتسجل لوج بس، ومفيش تسوية.
- الشات بيقرا `zad_entitlements` من ٤ أماكن: `zad-brain/index.ts:2169`، `:2255`، `entitlement.ts`، `freeLane.ts`.
- مفيش `--obfuscate` في `.github/workflows/build-debug-apk.yml` (السطور ١٣٤ و١٦٤)، ومفيش `minifyEnabled` صريح في `android/app/build.gradle.kts`. `gradle.properties:8` فيه ملاحظة OOM لـR8.
- `ZAD_WEATHER_ALERTS` مش في أي ملف في الريبو، والمالك أكد إنه مش في secrets. `weatherDrift.ts`: مطر > ٤٠٪، ٣ ساعات قدام بالساعة، منع تكرار ٦ ساعات.
- `zad_enqueue_missed_doses` بيكتب لحظة لصاحب الحساب (`user_id`) بس. مفيش توجيه للمسؤول (الـgrep مالقاش، و`parent-digest` و`zad_guardian_*` ماتقروش كاملين).
- `_shared/or/pantryForecast.ts` بيتغذّى من `zad_inventory_observations` بس، و«طلوع = شرا: مافيهوش إشارة».
- `zad_forecasts` فيه نوع واحد `weekly_spend`. قياس ٢٦/١٠ في مايجريشنه: متوقع ٢٬٠٨٢ والفعلي ٩٦٨.
- `zad_locale_config`: EG وSA وTR بعملة بس. العملة والبلد على `zad_users` للحساب، مش للفرد.
- الأفراد: `zad_household_members` (self/adult/child/elder، `birth_year`، `linked_user_id`) جنب `family_members` (حسابات، رصيد، سقف يومي/أسبوعي). مفيش عمود persona أو archetype.
- المواعيد الثابتة: الموديل بيخمّن `is_recurring` من فاتورة واحدة (`zad-core-intelligence/index.ts:3190`). مفيش كاشف دورية إحصائي.
- Flutter فيه freezed وjson_serializable، بس مفيش توليد من سكيما Supabase.
- موجود وينفع يتبني عليه: `attentionBudget.ts`، `checkInQuestion.ts`، `crossMemberLeak.ts`، `minorGuard.ts`، `healthInferenceGuard.ts`، `backtest.ts`، `forecastAccuracy.ts`، `tsb.ts`، `lp.ts`، `basketMilp.ts`، `experiments/highsProbe.ts`، `zad_life_events`، `zad_life_tracks`، `zad_school_timetable`، `kids_shell.dart`، `zad-billing-webhook` (RTDN).

## الشرايح

### المرحلة ٠: تثبيت اللي موجود

| ID | الحالة | الشريحة | الملفات | التحقق |
|---|---|---|---|---|
| P0.0 | `[!]` | خطوة المالك: `ZAD_WEATHER_ALERTS=1`، `app-ads.txt` مطابق لناشر AdMob، 1.1.3+16 مرفوعة | Supabase secrets، `website/public/app-ads.txt` | المالك يأكد |
| P0.1 | `[x]` مقفول بقرار المالك ٢٠٢٦-١١-٢٩: الباقي قياس حي/تجربة جهاز/فتح فلاج بعد الإطلاق، مش كود — | الـRewarded يتحمّل مسبقاً ويتحمّل اللي بعده بعد العرض، و`testDeviceIds` في الديباج | `zad_flutter/lib/shared/ads/data/rewarded_ads.dart` | `flutter analyze` (No issues) + `flutter test` + الإعلان يظهر فور الضغط على جهاز**(ب) مستني المالك:** تجربة على جهاز حقيقي إن الإعلان يظهر فور الضغط (الكود والتستات خلصوا؛ فضل `[~]`) |
| P0.2 | `[x]` | (الجدول رجع في 20260913002000، القراية سليمة، فاتضاف التست بس) إصلاح قراية `zad_waste_log` + تست CI يقارن كل `.from('x')` بالجداول الموجودة بعد كل المايجريشنز | `zad-brain/voiceMoments.ts:471`، تست جديد في `_schema/` | `deno test` أخضر، والتست يوقع لو الإصلاح اتشال |
| P0.3 | `[x]` | تسوية الطاقة: خصم من غير نتيجة أو رجوع فاشل > ١٠ دقايق بيرجع بالـcron | مايجريشن + `zad-core-intelligence/meter.ts` | تست SQL في سلسلة `edge-functions.yml` + mutation |
| P0.4 | `[x]` | `--obfuscate --split-debug-info` والرموز artifact في الـCI | `.github/workflows/build-debug-apk.yml:134,164` | `EXIT=0` الحقيقي للبيلد |
| P0.5 | `[x]` | جرد الـ٤٦ ميزة: اللي مابيكملش الساندوتش يتقفل بفلاج سيرفر | `zad_flutter/lib/features/`، `docs/agent/UI_OVERHAUL_STATUS.md` | جدول الميزات وحالتها في `UI_OVERHAUL_STATUS.md` |
| P0.6 | `[x]` | قياس دقة التنبؤ الحالية على الحي (SELECT بس) | `zad_forecasts`، `zad_inventory_observations` | رقم الخطأ لكل نوع في `SESSION_LOG.md` = خط الأساس |

**بوابة ٠:** الإعلان جاهز قبل الضغط، وصفر طاقة ضايعة في أسبوع.

### المرحلة ١: بوابة واحدة وعقد واحد

| ID | الحالة | الشريحة | الملفات | التحقق |
|---|---|---|---|---|
| P1.1 | `[x]` | بوابة صلاحيات واحدة على السيرفر للشات والصوت والتخطيط زي الماسح: حجز ثم تأكيد أو رجوع، وكوتة المالك | `zad-brain/index.ts:2169,2255`، `entitlement.ts`، `freeLane.ts`، `meter.ts` | e2e: نجاح بيخصم، فشل بيرجّع، طلبين متوازيين مايعدّوش الرصيد |
| P1.2 | `[x]` | (موجود أصلاً: `InterstitialPacer.minGap` ٤ دقايق و٤ في الساعة، والأطفال بيمنعهم `adsAllowedProvider`، وتستاتهم في `interstitial_pacer_test.dart` و`ads_policy_test.dart`؛ مفيش تغيير كود) عدّاد Interstitial مركزي: ≤ ١ كل ٣ دقايق، نهاية مهمة، مش للأطفال | `shared/ads/application/interstitials.dart` | `flutter test` على العدّاد |
| P1.3 | `[x]` | دوال عرض `zad_view_home/money/house/family(member_id)` بأرقام بمصدر و`available_actions` | مايجريشن + تست SQL | الرقم في الشاشة = رقم البوت لنفس العميل |
| P1.4 | `[x]` | توليد موديلات Dart من السكيما ودوال العرض + فحص اختلاف في الـCI (المولّد يقرا أسماء `available_actions` المعتمدة ويرفض أي اسم مؤقت وقت الكومبايل) | سكريبت + workflow | الـCI يوقع لو عمود اتغير |
| P1.3b | `[x]` | ربط الأدوية والجرعات الفايتة في `zad_view_family` للولي (`zad_pharmacy_items.family_member_id` بيشاور على `family_members` مش `zad_household_members`) | مايجريشن + تست SQL | الولي يشوف أدوية الأم/الطفل وجرعة فايتة، وغيره لا |
| P1.1b | `[x]` | تكملة P1.1: الصوت والتخطيط والاستريم على نفس البوابة `gate.ts` | `zad-brain/gate.ts`، `index.ts` | نفس تستات P1.1 + الاستريم |
| P1.5 | `[x]` | ٤ تبويبات (الرئيسية، فلوسي، بيتي، عيلتي) + زرار المساعد. الجداول المدفونة كروت في الشات | `app/shell/zad_bottom_nav_bar.dart` | `flutter analyze` + `flutter test` |
| P1.6a | `[x]` | ساندوتش الزرار لمعرّفات `allowed_actions.json` الـ١٥: زرار (نية manual + trace_id) ← الباب ← `zad_events` ← أداة البوت. ١٣ مغطّاة، `review_budget` قراية بس، و`add_task`/`complete_task` من غير نية للباب (`no_door`). الإشعار لسه مش مختبر (`notification_tested:false`) | `supabase/sql/e2e/button_manifest.json`، `button_e2e.ts`، `run_commit_intent_e2e.sh`، حارس `_schema/button_manifest_test.ts` (CI)، job `button-e2e` في `edge-functions.yml` | `e2e: all checks passed` + الحارس يوقع لو معرّف في الكود مش في الـmanifest |
| P1.6b | `[x]` | **قرار المالك قبل البدء:** نقل الأزرار اللي بتكتب مباشرة في الجداول (~١٣٧ `.insert/.upsert/.update/.delete` في `zad_flutter/lib`، مش من الباب) لـ`zad_commit_intent`، وإضافة نية للمهام، وإشعار كل زرار. المجموعات: فلوس (`shared/transactions/data/transactions_remote.dart`، `shared/budget/data/category_budgets_*`، `features/intelligence/presentation/intelligence_screen.dart` صندوق الطوارئ)، ديون/التزامات/اشتراكات (`features/debts/presentation/debts_tab.dart`، `features/obligations/data/obligations_repository.dart`)، بيت (`features/maintenance/presentation/maintenance_screen.dart`، `trusted_technicians_sheet.dart`، `features/documents/presentation/documents_screen.dart`)، مواعيد وأماكن (`features/appointments/data/appointments_repository.dart`، `features/places/presentation/my_places_screen.dart`)، عيلة (`shared/family/data/family_life_remote.dart`، `features/savings/presentation/family_savings_screen.dart`)، تليجرام وإشعارات (`features/telegram/data/telegram_link.dart`، `features/notification_reads/data/notification_reads_repository.dart`) | **مجموعة الفلوس خلصت** (٢٨/١١، فرع `feat/p1-6b-money`: معاملات + سقوف الفئات + صندوق الطوارئ، تست لكل زرار) و**مجموعة الديون/الالتزامات/الاشتراكات خلصت** (فرع `feat/p1-6b-debts`) و**مجموعة إعدادات الحساب خلصت** (فرع `feat/p1-6b-settings`) و**مجموعة البيت خلصت** (فرع `feat/p1-6b-home`: صيانة ومستندات؛ الفنيين الموثوقين فاضلين مباشرة)؛ باقي المجموعات ماتبدأش | كل زرار ظاهر ليه مدخل في الـmanifest ومسار مختبر | **٢٠٢٦-١١-٢٨: المجموعات السبع اندمجت (#823 #826 #827 #828 #829 #830 #831). فاضل مباشر عن قصد (مفيش نوع في الباب): الفنيين الموثوقين، أزرار «أماكني» (`zad_place_reminders`/`zad_place_visits`)، كود ربط تيليجرام (إثبات هوية، مايتكتبش في اللدجر)، شات العيلة وآخر ظهور، الاسم والصورة، ختم الموقع وRPC النوم. **قرار المالك ٢٠٢٦-١١-٢٨ (اتقفلت P1.6b `[x]`):** الكتابات المباشرة دي مستثناة عن قصد من الباب، وحمايتها RLS بـ`user_id`/العيلة (مش اتفحصت الجداول واحد واحد في الجلسة دي، وجداول الأماكن والفنيين والشات عليها RLS وسياسات في الميجريشنز): ربط تيليجرام (إثبات هوية، مايتكتبش في اللدجر)، شات العيلة وآخر ظهور، الاسم والصورة، أزرار «أماكني» (`zad_place_reminders`/`zad_place_visits`)، الفنيين الموثوقين، ختم الموقع وRPC النوم. أي كتابة مباشرة جديدة برا القايمة دي لازم تعدّي من الباب.**
| P1.7 | `[x]` | Sentry + `trace_id` من الزرار للـedge function لـ`zad_events` | Flutter + `_shared` | عطل تجريبي يتتبع لمصدره |
| P1.8 | `[x]` مقفول بقرار المالك ٢٠٢٦-١١-٢٩: الباقي قياس حي/تجربة جهاز/فتح فلاج بعد الإطلاق، مش كود — | كارت إنقاذ في أول الرئيسية (قراءة البنك وقفت/اتشالت أو الموقع اتشال) بأزرار: وصول الإشعارات، قيود البطارية، التشغيل التلقائي (شاومي/أوبو/فيفو/هواوي)؛ إشعار السيرفر `listener_gap_alert` بـ`route: bank_fix`؛ `locationAlways` في الصلاحيات الأساسية | Flutter + `zad-brain/shared.ts` | `rescue_test.dart` + `agentTaskPushData_test.ts`؛ فاضل تجربة على موبايل شاومي |

**بوابة ١:** مفيش زرار ظاهر من غير مسار مختبر. **اتقفلت بقرار المالك (P1.6b `[x]` بالاستثناءات المكتوبة في صفها):** P1.6a بيغطي معرّفات `available_actions` بس، وأزرار الواجهة الفعلية بتكتب مباشرة (مفيش شاشة بتستعمل `ZadViewAction` لسه).

### المرحلة ٢: العقل العائلي

| ID | الحالة | الشريحة | الملفات | التحقق |
|---|---|---|---|---|
| P2.1 | `[x]` | فرد واحد: `zad_household_members` هو الشخص، و`family_members` ربط حساب. يتضاف للفرد بلد وعملة ولهجة ومين وليّه | مايجريشن | تست SQL + RLS |
| P2.2 | `[x]` | `zad_household_traits`: سمة بتاريخ بداية ونهاية ومصدر (معيل، كبيرة، لوحده، فيها قاصر، مسافرة) | مايجريشن + مجال في الباب | تست SQL + `oneDoor_test` |
| P2.3 | `[x]` | `zad_member_facts` + مجال `profile` في `zad_commit_intent` (مصدر: قالها/اتلاحظت/اتستنتجت، ثقة، دليل، انتهاء) | مايجريشن + `commitIntent.ts` | تست SQL + رفض عربي في `REASONS` |
| P2.4 | `[x]` | توسيع `zad_locale_config` لحزمة البلد: متاجر، مواسم، يوم القبض، أكلات | مايجريشن (بيانات) | تست SQL |
| P2.5 | `[x]` SQL/RLS/عرض + نسخة TS نقية + `crossMemberLeak.ts` بقى بيقرا المصفوفة (`isMatrixLeak`/`findMatrixLeaks`) (٢٠٢٦-١١-٢٨، `20261128190000_visibility_matrix.sql`، `_shared/or/visibilityMatrix.ts`). فجوة `zad_users` في P2.5b | مصفوفة الرؤية (مين يشوف إيه عن مين) بقرار المالك، و`crossMemberLeak.ts` بيقراها | مايجريشن + `_shared/or/crossMemberLeak.ts` | `deno test` على الحالات الخمسة |
| P2.5b | `[x]` مقفول بقرار المالك ٢٠٢٦-١١-٢٩: الباقي قياس حي/تجربة جهاز/فتح فلاج بعد الإطلاق، مش كود — المرحلة ١ اتعملت ٢٠٢٦-١١-٢٨ (`20261128260000_user_budget_split.sql`): جدول `zad_user_budget` (RLS: صاحبه غير القاصر + ولي الأمر لقاصره، القاصر أعمى حتى عن صفه، مفيش كتابة من العميل) + باك-فيل + تريجر بيعكس كتابة `zad_users` عليه، وتست SQL `user_budget_split_test.sql`. **المرحلة ٢ (أ) Flutter اتعملت ٢٠٢٦-١١-٢٨:** `settings_repository` بيقرا الأعمدة دي من `zad_user_budget` (ونص البروفايل من `zad_users`)، و`intelligence_screen` (emergency_fund_balance) و`trip_card` (travel_budget) و`family_life_remote.fetchMonthlyLimits` من الجدول الجديد (سلوك: حد البالغ التاني مابقاش ظاهر إلا لنفسه ولولي أمره)، وتست `settings_door_test` بيثبت ده (mutation-checked). الـedge functions كلها service role فمش بتتأثر بالـrevoke، ومش محتاجة نقل. **م٢ (ب) اتعملت (ميجريشن `20261129070000_budget_reads_from_user_budget.sql`):** دوال الـinvoker الأربعة (`zad_budget_state`، `zad_budget_state_legacy`، `zad_budget_period`، `zad_brain_self_review`) بتقرا `zad_user_budget` (left join للـstate فالقاصر = «من غير حد مؤكد»، وinner join للـperiod). اخترت ده بدل غلاف definer بفحص `auth.uid()` لأن دوال definer تانية (تنبيه الأهل، الكرون) بتنادي `zad_budget_state` لمستخدم تاني وفي الجلسة JWT غيره، والفحص كان هيعمّيها. `zad_period_bounds/zad_cycle_bounds` صافية، و`update_budget_on_transaction` اتشالت من زمان، و`zad_trip_budget_clear` تريجر مابيقراش. تست `budget_reads_test.sql` في الـCI (mutation-checked). **(ج) جاهز ومش منشور:** `supabase/deferred/20261129080000_revoke_budget_columns_select.sql` + `budget_columns_revoked_test.sql` (محلي، القاصر والبالغ مرفوضين من أعمدة `zad_users`، والبالغ بيقرا من `zad_user_budget` والدوال؛ mutation-checked). ينزل لـ`supabase/migrations/` بعد توزيع Flutter #836 وقياس الحي (الاستعلام عن `pg_proc` اتمنع عليا). **كان فاضل قبل (ج):** (١) دوال SQL invoker بتقرا أعمدة الميزانية بصلاحية المستخدم وهتقع بعد `revoke select`: `zad_budget_state` و`zad_budget_period` و`zad_period_bounds` و`zad_cycle_bounds` و`zad_trip_budget_clear` و`zad_view_money` وتريجر `update_budget_on_transaction` (invoker بيقرا ويعدّل `budget`). الحل المقترح: تغليف بدالة security definer بتفحص `p_user = auth.uid()` وغير قاصر (أو ولي أمر)، من غير نسخ الأجسام؛ ولازم قياس على الحي (`pg_proc.prosecdef`) قبلها؛ (٢) نسخ Flutter القديمة في الجيب بتقرا `zad_users.monthly_limit` مباشرة، فالـrevoke لازم يستنى نسخة الـ(أ) تتوزع؛ (٣) أنا ماقدرتش أقيس الحي (الاستعلام اتمنع). (ب) كتابة الأعمدة على `zad_users` سابتها زي ما هي والتريجر بيعكسها، ومش لازمة لـ`revoke select` (الكتابة من الباب definer). **فاضل (المرحلة ٢، ماتنقلتش عشان حجمها: `monthly_limit` في ~٧٧ ملف، `emergency_fund_balance` ٢٤ سطر، `cycle_*` أكتر من ١٠٠):** (أ) نقل قراية Flutter والـedge functions (`zad_budget_state`، `zad_view_money`، `zad_family_budget_total`، الـbrain، الـrepos) من أعمدة `zad_users` للجدول الجديد؛ (ب) نقل الكتابة (`settings`/`zad_intent_*` اللي بتكتب `monthly_limit` و`emergency_fund_balance` و`cycle_*`، وتريجر `update_budget_on_transaction` اللي بيعدّل `zad_users.budget`) للجدول؛ (ج) بعدها `revoke select (أعمدة الميزانية)` أو شيلها من `zad_users` وتست إن القاصر مايقراش الأعمدة دي من صفه. لحد (ج) تسريب صف الطفل في `zad_users` لسه موجود | فصل أعمدة الميزانية في `zad_users` (`monthly_limit`، `budget`، `emergency_fund_balance`، `cycle_*`) عن البروفايل (جدول/فيو تاني) عشان حساب القاصر مايقراش أرقام ميزانية بصفه هو. RLS مابتفصلش أعمدة، وممكن يلمس Flutter والـbrain. المصفوفة (`visibilityMatrix.ts`) والـSQL بيعتبروها مقفولة لحد ما تتعمل | مايجريشن + Flutter لو القراية مباشرة | تست SQL: القاصر ماقدرش يقرا الأعمدة دي، والبالغ لأ |
| P2.6 | `[x]` | الجرعة الفائتة توصل للمسؤول بعد مهلة. اقرا `parent-digest` و`zad_guardian_*` كاملين الأول | `zad_enqueue_missed_doses`، `parent-digest/` | تست SQL: أم بحساب مربوط فوّتت = لحظة للابن |
| P2.7 | `[x]` | المطر قبلها بـ٣٠ دقيقة: `minutely_15` من Open-Meteo (يتأكد من التوثيق والتغطية) + سياق المواعيد والمدرسة | `zad-brain/weatherDrift.ts` | `deno test` يوقع لو رجع للساعة |
| P2.8 | `[x]` مقفول بقرار المالك ٢٠٢٦-١١-٢٩: الباقي قياس حي/تجربة جهاز/فتح فلاج بعد الإطلاق، مش كود — بيت العيلة (`zad_view_family_home` + الصيدلية المفتوحة للبالغين) اتعمل؛ موجز الصبح لكل فرد دالة نقية (`_shared/or/memberMorningDigest.ts`: مصفوفة الرؤية ثم `planMessages`) ومختبرة؛ **اتوصّل ٢٠٢٦-١١-٢٨:** كرون `family-morning-digest` (٠٥:١٠ UTC) ⇐ action `run_family_digest` في `zad-brain` ⇐ `familyDigestWiring.ts` (مهام البيت المتأخرة + أدوية باقي منها ≤٣ أيام ⇐ مصفوفة الرؤية بموافقات كل مشاهد ⇐ ميزانية الانتباه ⇐ إشعار واحد)، خلف `ZAD_FAMILY_DIGEST` (مقفول)، ومرة في اليوم لكل فرد (`zad_family_digest_log`). مختبر بتست وحدة بعميل مزيّف + تست SQL للسجل. **e2e على Postgres + PostgREST حقيقيين اتعمل ٢٠٢٦-١١-٢٩** (`supabase/sql/e2e/run_family_digest_e2e.sh`، خطوة في `button-e2e`: موافقات المشاهد بس، لا بند طفل لبالغ من غير موافقة، الميزانية، مرة في اليوم، عيلة بحساب واحد). **لسه:** فتح الفلاج وأول تشغيلة على الإنتاج (المالك) | يوم كل فرد (موجز صبح بميزانية انتباه لكل فرد) + بيت العيلة لأي حد بينضم بـ`zad_join_family` | `attentionBudget.ts`، `zad-brain` | e2e |
| P2.9 | `[x]` مقفول بقرار المالك ٢٠٢٦-١١-٢٩: الباقي قياس حي/تجربة جهاز/فتح فلاج بعد الإطلاق، مش كود — | فتح `ZAD_FAMILY_PERSONA` بعد P2.2 وP2.3 (خطوة المالك) | secrets | — |
| P2.10 | `[x]` | فاتورة ↔ إشعار بنك (بلاغ المالك ٢٠٢٦-١١-٢٨: سحب كاش ودفع فيزا، والأب شاف الإشعار، والفواتير بعضها اتخصم وبعضها لأ). الموجود: `bankTwinOf` (٣٦ ساعة، نفس المبلغ) بس على مسار الكاميرا ومن `zad_transactions` فقط. المطلوب: (١) سؤال صريح وقت الحقن «اخصم وسجّل / سجّل بس (مدفوعة قبل كده)» (٢) المطابقة تبص كمان على `zad_transaction_proposals` اللي لسه `awaiting_confirmation` (٣) نفس المطابقة في البوت والتليجرام والشات عبر الباب الوحيد، مش الفلاتر بس (٤) الكاش المسحوب تحويل مش مصروف، والمصروف من الكاش بيخصم من محفظة الكاش (٥) الأب يشوف الإشعار والفاتورة حركة واحدة | `shared/scan/domain/bank_twin.dart`، `scan_controller.dart:291`، `receipt_scan_sheet.dart:358`، `zad-brain/notificationIngest.ts:486-560`، `purchaseDoor.ts` | `flutter test` على bank_twin + `deno test` + تست SQL: فاتورة + إشعار بنفس المبلغ = حركة واحدة، ومن غير إشعار بتسأل »

**بوابة ٢:** الحالات الخمسة بتعدّي e2e، وصفر تسريب بين الأفراد.

الحالات الخمسة: عيلة سعودية (أب وأم و٣ بنات وابن بيدرس بره وطفل ٩ سنين)، شاب مصري معيل لأمه، فرد لوحده، عيلة مسافرة سياحة، طفل ٩ سنين بيكلم البوت.

### المرحلة ٣: الحواس والذاكرة والتنبؤ

| ID | الحالة | الشريحة | الملفات | التحقق |
|---|---|---|---|---|
| P3.1 | `[x]` مقفول بقرار المالك ٢٠٢٦-١١-٢٩: الباقي قياس حي/تجربة جهاز/فتح فلاج بعد الإطلاق، مش كود — | استنتاج ليلي من `zad_events` لـ`zad_member_facts` بثقة + سؤال صغير واحد في اليوم (`checkInQuestion.ts`). «آه» = قالها، «لأ» = يتمسح ومايتسألش ١٨٠ يوم **حالة التقفيل (٢٠٢٦-١١-٢٩): (أ) خلص كوداً وتستاً:** الفلتر والاستنتاج وسؤال اليوم و«آه/لأ» والميجريشن، وتوصيل الحقائق كمدخل نواقص في PR #860 (مفتوح). **(ب) مستني المالك/الحي:** قياس دقة الاستنتاج (نسبة «آه» ÷ «آه»+«لأ»، ثقة ≥ ٠٫٥) على بيانات حقيقية، وبعده فتح `ZAD_FACT_INFERENCE`. فضل `[~]` عشان القياس شرط في الصف. | job ليلي | تست + دقة الاستنتاج مقاسة | **+ (٢٠٢٦-١١-٢٨، شات تليجرام): فلتر الهزار والمبالغة قبل أي استخلاص — الهزار/الكذب/التهريج يترد عليه بمرح ومايتسجلش في المخزن ولا المصاريف ولا التنبؤ؛ واستخلاص التفضيلات وعادات الاستهلاك من الكلام العادي (مش أوامر بس) بثقة وسؤال تأكيد.** **اتعمل ٢٠٢٦-١١-٢٨ (PR فرع `feat/p3-1-joke-filter-facts`):** فلتر الهزار `_shared/or/jokeFilter.ts` (صافي) + قاعدة 4ب في برومبت الشات + حظر أدوات الكتابة في لفة الهزار + شيل المسار السريع؛ استنتاج `_shared/or/factInference.ts` (دفتر الأحداث + كلام الشات) + `zad-brain/factCheckIn.ts` (ليلي، سؤال يومي، «آه»/«لأ») + ميجريشن `20261128210000` (`asked_at`/`denied_at`، `profile.fact_asked`/`fact_deny`، ١٨٠ يوم في الباب). كله من الباب. خلف `ZAD_FACT_INFERENCE` (مقفول). **لسه:** دقة الاستنتاج مش مقاسة على بيانات حقيقية (لازم تتقاس قبل فتح الفلاج)، وأنماط الكلام العادي محافظة (٣ أنماط).
| P3.2 | `[x]` اتنفّذ ٢٠٢٦-١١-٢٩: `zad_arabic_norm` (نفس `itemKey` + الأرقام الهندية والفارسية) و`zad_memory_hybrid_search` (رجل نص ورجل cosine، كل واحد أعلى ٥٠، RRF k=60، service_role بس، الملاحظة المتوقفة/المنتهية/المستبدلة برّه) + تست SQL (٣٠ فحص) + CI اتحوّل لـ`pgvector/pgvector:pg17`. موصّل بـzad-brain خلف `ZAD_HYBRID_MEMORY` (مقفول، الرجوع للبحث القديم) | بحث هجين للذاكرة (pgvector + نص + RRF) في دالة SQL واحدة. العربي من غير stemmer: النص يتطبّع | مايجريشن | تست SQL |
| P3.3 | `[x]` مقفول/مؤجّل بقرار المالك ٢٠٢٦-١١-٢٩ لما بعد الإطلاق — مؤجّل (قرار المالك ٢٠٢٦-١١-٢٩) | طابور pgmq بـمهلة وإعادة محاولة للتضمين والإشعارات والاستنتاج | مايجريشن | تست SQL |
| P3.4 | `[x]` | تتبّع كل لفة (موديل، وقت، نتيجة: اتقبل/اتعدّل/اترجّع) + قاطع دايرة للمحركات في Postgres | `callModel.ts`، `gatewayRouting.ts` | `deno test` |
| P3.5 | `[x]` مقفول بقرار المالك ٢٠٢٦-١١-٢٩: الباقي قياس حي/تجربة جهاز/فتح فلاج بعد الإطلاق، مش كود — | `zad_forecasts` لكل الأنواع، كل توقع بنطاق، بيتقفل تلقائي بالفعلي. قياس تغطية النطاق | مايجريشن + cron | تست SQL + تقرير تغطية | **+ مدخل التنبؤ بالنواقص: الحقائق المستخلصة من الكلام العادي (P3.1) بعد فلتر الهزار، مش الهزار.** **اتعمل (نفس الفرع):** ميجريشن `20261128220000`: `low/high/range_basis/in_range` على `zad_forecasts`؛ نطاق الأسبوع = p20..p80 من آخر ≤ ٨ أسابيع بدليل (≥ ٤، وإلا من غير نطاق)، نطاق «هيخلص» = ± وسيط الغلط (≥ ٥ أحكام)؛ القفل التلقائي بيحط `in_range`؛ `zad_forecast_range_coverage` (الاسمي ٦٠٪/٥٠٪). تست SQL `forecast_ranges_test.sql`. **تقرير التغطية الأسبوعي اتعمل ٢٠٢٦-١١-٢٨:** كرون `forecast-report-weekly` (الإثنين ٠٦:٠٠ UTC، ميجريشن `20261128280000`) ⇐ `zad-telegram-bot?job=forecast_report` ⇐ `_shared/forecastReport.ts` (مرة كل ٦ أيام، من غير أحكام مابيبعتش، أقل من ٥ أحكام بيتقال «لسه مبدّري نقيس»، وبعد ١٥ نقطة عن الاسمي = ضيق/واسع) لشات الأدمن بس. **اتعمل ٢٠٢٦-١١-٢٩ (فرع `feat/p3-5-month-sidemoney-forecasts`، شريحة لوحدها):** نوعين: «شهر» `month_spend` (المتوقع = مصروفات ٩٠ يوم ÷ ٣، بشرط ≥ ١٠ مصاريف وأولها من ≥ ٨٥ يوم) و«فلوس جانبية» `side_money` (دخل `counts_toward_budget = false` بس، ≥ ٢ حركة في ٩٠ يوم)، نافذة ٣٠ يوم، نطاق p20..p80 من آخر ≤ ٦ شهور بدليل بشرط ≥ ٣، وقفل تلقائي و`in_range` (ميجريشن `20261129080000`، `zad_forecasts_tick` اتعادت من آخر نسخة `20261128240000`). تست `forecast_kinds_test.sql` + تستات الدفتر القديمة (`forecasts_test` و`forecast_runs_out_test` و`forecast_ranges_test`) اتشغّلت قبل وبعد الميجريشن على نفس الاسيرشنز (سطور LIST جديدة)؛ الاسمي ٦٠٪ للتلاتة بتوع p20..p80، وأسماء عربي في `forecastReport.ts`. **لسه:** ~~توصيل حقائق P3.1 كمدخل للنواقص~~ (اتعمل ٢٠٢٦-١١-٢٩: `zad-brain/factCycles.ts` ⇒ `restockVerdict.factCycleDays` بدل الدورة المبدئية بس؛ الشرا الفعلي و`cycleOverride` اليدوي بيغلبوها؛ المرفوضة/المنتهية/ثقة < ٠٫٥ مابتأثرش؛ لسه خلف `ZAD_FACT_INFERENCE`)، ومقياس على الحي (بيانات حقيقية). **اتوصّل (٢٠٢٦-١١-٢٩، PR draft):** حقيقة `restock_cycle:` **المؤكدة بس** (`source = said`، مش مرفوضة ولا منتهية) هي مدخل دورة الشرا في `loadRestockVerdicts` (`zad-brain/restockJudge.ts` + `factCycles.ts`) خلف `ZAD_FACT_INFERENCE`؛ المستنتجة غير المؤكدة برا، والمقفول = صفر قراية والحكم القديم بالظبط (تست). **اتوصّل كمان (٢٠٢٦-١١-٢٩):** `update-behavior-profile/habits.ts` (`loadFactCycles` ⇒ `itemCycles(..., factCycles)`) وبوت تيليجرام (`findCheckInCandidates`: الدورة بتتحسب بـ`restockVerdict.factCycleDays` وتتبعت كـ`cycleOverride` لو مفيش تصحيح يدوي)، نفس الشرط (`said` بس) وخلف `ZAD_FACT_INFERENCE` (مقفول = صفر قراية والسلوك القديم؛ تست في `habits_test.ts`). **باقي:** مقياس على الحي (بيانات حقيقية). |
| P3.6 | `[x]` مقفول بقرار المالك ٢٠٢٦-١١-٢٩: الباقي قياس حي/تجربة جهاز/فتح فلاج بعد الإطلاق، مش كود — | كاشف المواعيد الثابتة من البنك (نفس التاجر + مبلغ قريب + فترة ثابتة ٣ مرات) + سؤال تأكيد ← التزام. اتعمل: `_shared/or/recurringBills.ts` (صافية) + `zad-brain/recurringBillWiring.ts` في `obligation_detection` (شهري بس، خلف `ZAD_RECURRING_BILLS` مقفول). **لسه:** Precision/Recall على بيانات حقيقية (اتقاس على مجموعة اصطناعية بس) وفتح الفلاج **حالة التقفيل (٢٠٢٦-١١-٢٩): (أ) خلص كوداً وتستاً:** الكاشف + الربط خلف `ZAD_RECURRING_BILLS` (مقفول، السلوك القديم بالظبط، `recurringBills_test.ts` بيثبت null لما مقفول) + أداة القياس `_shared/or/recurringBillsMeasure.ts` (صافية، تست) و`supabase/scripts/measure_recurring_bills.ts` (GET بس على الحي، أرقام مجمّعة من غير أسماء ولا مبالغ؛ المرجع = الالتزامات/الاشتراكات المؤكدة، والمرشح من غير مطابق = «غير مؤكد» ومحتاج مراجعة). **(ب) مستني قياس على الحي والمالك:** تشغيل الأداة (محتاجة `MEASURE_SUPABASE_URL` و`MEASURE_SERVICE_KEY`)، والمالك يحدد معيار الفتح (Precision/Recall) وبعده يفتح الفلاج. فضل `[~]`. | `_shared/or/` دالة صافية + ربط | `deno test` + Precision/Recall على بيانات حقيقية |
| P3.7 | `[x]` | نفاد الدوا الحتمي (جرعات × رصيد) في التنبؤ والتنبيه. `_shared/or/medicineRunOut.ts`؛ متوصّل في `upcoming.medication_low.when` في اللقطة (تاريخ بدل «قريب») وفي `constraintConflicts` (نفس الحساب بدل نسخة محلية) | `_shared/or/` | `deno test` |
| P3.13 | `[x]` مقفول بقرار المالك ٢٠٢٦-١١-٢٩: الباقي قياس حي/تجربة جهاز/فتح فلاج بعد الإطلاق، مش كود — | **عاجل (بلاغ المالك ٢٠٢٦-١١-٢٨ من تليجرام):** (أ) STT: فويس مصري اتفرّغ إسباني؛ قفل `language:"ar"` + prompt مصري (ملوخية، خضار، فاكهة، فاتورة، مصروف، زاد…) لما البلد مش معروف: PR #814. (ب) «سعر الملوخية كام» والفاتورة مسجّلة بأصنافها: `check_price_online` بيقرا بنود `zad_purchases.lines` الأول (سعر الوحدة = إجمالي البند ÷ الكمية، بالتاريخ والمحل)، وبعدها نشرات/بحث نت: PR #815. اتأكد ٢٠٢٦-١١-٢٨ (`checkPriceOnlineFallback_test.ts` على `execStoresPlans` كامل): فاتورة إجمالي بنك بس ⇐ `ownPriceAnswer` = null ⇐ `webPrice` بيتنده بالبلد والعملة ويرد بمصدره ويتحفظ؛ لو البحث مالقاش مفيش رقم مخترع؛ ولو فيه بنود مسجّلة سعرها هو اللي بيترد من غير بحث نت **حالة التقفيل (٢٠٢٦-١١-٢٩): (أ) خلص كوداً وتستاً:** PR #814 و#815 مدموجين ٢٠٢٦-١١-٢٨؛ `whisper_test.ts` و`ownPurchasePrice_test.ts` و`checkPriceOnlineFallback_test.ts` خضر (EXIT=0). مفيش كود باقي. **(ب) مستني المالك:** تجربة على الموبايل: فويس مصري («ملوخية…») يتفرّغ عربي، و«سعر الملوخية كام» بفاتورة مسجّلة بأصنافها ترد بسعرها، وفاتورة بإجمالي بنك بس ترد من النت بمصدرها. لما المالك يؤكد يتعلّم `[x]`. | `zad-core-intelligence/whisper.ts`، `zad-brain/ownPurchasePrice.ts` | تست whisper + تست `ownPurchasePrice_test.ts` |
| P3.14 | `[x]` اتنفّذ ٢٠٢٦-١١-٢٨: `AmazonBuyChip(category:)` بيخفي نفسه للخضار/الفواكه/اللحوم (`kAmazonFreshCategories`)، والمخزن وقايمة الشراء بيمرّروا `pantryCategoryOf`. فاضل: شاشات الشيف (مكونات ناقصة) لسه من غير تصنيف | فلترة زر «من أمازون» من تصنيفات الخضار والفاكهة واللحوم الطازجة في المخزن (Flutter) | `shared/inventory/` | widget test: الزرار مش ظاهر لصنف خضار |
| P3.11 | `[x]` مقفول/مؤجّل بقرار المالك ٢٠٢٦-١١-٢٩ لما بعد الإطلاق — مؤجّل (قرار المالك ٢٠٢٦-١١-٢٩) | **بلاغ المالك ٢٠٢٦-١١-٢٨: التطبيق يتكيّف مع دورة كل عميل.** نمط الصرف الشخصي (مثلاً: نزول أسبوعي كبير + احتياجات الشهر أول الشهر) بيتعلم من الحركات: بدل «صرفت كتير» يقول «أغلب مرتبك بيتصرف أول القبض: الضروري كذا وكذا»، ويراقب المتبقي المفرود، ويربط المخزون والنواقص والفلوس الجانبية، ويقول «يكفيك كام يوم». كل عميل يومه مختلف | `_shared/or/` (دالة صافية: توزيع الصرف على أيام الدورة + إيقاع الشرا) + لقطة الشات + `zad_view_money` | قياس على بيانات حقيقية بدون اختراع رقم؛ كل رقم بمصدر |
| P3.12 | `[x]` | **محفظة الكاش:** سحب ATM = نقل من البنك لرصيد كاش (مش مصروف)، الصرف الكاش بيخصم من الكاش، ومعايا كام كاش بيتعرف. دفع الفيزا مابيخصمش من الكاش وما يتخصمش مرتين (إشعار البنك + الفاتورة)؛ لو مش واضح يسأل مرة واحدة. مرتبط بـP2.10. **P3.12b `[x]`:** أدوات الشات/البوت `log_cash_withdrawal`/`log_cash_spend` + «معايا كام كاش» | مايجريشن + نية `money` + عرض | تست SQL: سحب+صرف كاش+فيزا بنفس الفاتورة ← رصيد كاش صح من غير خصم مزدوج |
| P3.8 | `[x]` مقفول بقرار المالك ٢٠٢٦-١١-٢٩: الباقي قياس حي/تجربة جهاز/فتح فلاج بعد الإطلاق، مش كود — | المخزن: فترات الشرا من الفواتير والبنك والقايمة كإشارة + عدد الأفراد وأعمارهم + وعد الـ٤٨ ساعة في `zad_view_house` والبوت (للأصناف اللي خطأها المقاس تحت الحد بس) | `pantryForecast.ts`، `backtest.ts` | `backtest` أحسن من خط الأساس P0.6 **اتعمل:** `purchaseIntervals.ts` (وسيط فترات الشرا بعد دمج فاتورة+بنك لنفس اليوم، دقة الصنف بـbacktest متدحرج، وعد ٤٨ ساعة بس لو MAPE ≤ `PROMISE_MAX_MAPE`=٠٫٢٥ وفترات ≥ ٤)، و`zad_pantry_purchase_signals` (ميجريشن `20261129180000`، service role، مرات `source='purchase'` + القايمة المفتوحة كإشارة)، متوصّل في لقطة zad-brain كـ`stock[].purchase_48h` (والبوت بيستعمل نفس العقل). backtest صناعي: الوسيط أدق من آخر فترة ومن المتوسط. **المتبقي:** (١) قياس الوسيط على فترات الإنتاج الحقيقية ومقارنته بخط الأساس P0.6 (SELECT بس) وتثبيت الحد ٠٫٢٥ عليه؛ (٢) وعد الـ٤٨ ساعة في `zad_view_house` ومنه شاشة المخزن: «سيرفر بس + المستهلك» = P3.8b **(اتقفل مؤجّل بقرار المالك ٢٠٢٦-١١-٢٩ لما بعد الإطلاق)**، محتاج مكان للحساب (الحساب TS فمش ينفع في دالة SQL من غير تكرار) يا كرون بيكتب جدول مشتق يا نقل المنطق؛ (٣) عدد الأفراد وأعمارهم: محتاج قرار (وزن الطفل) وتاريخ عدد الأفراد، فمش داخل في الحساب دلوقتي، المعدل المبدئي بس هو اللي بيعرف العدد |
| P3.9 | `[x]` مقفول/مؤجّل بقرار المالك ٢٠٢٦-١١-٢٩ لما بعد الإطلاق — مؤجّل (قرار المالك ٢٠٢٦-١١-٢٩) | `zad_bank_listener`: الحجوزات والتوصيل بقوالب على الجهاز | `zad_flutter/packages/zad_bank_listener` | Precision/Recall في نفس الشريحة |
| P3.10 | `[x]` مقفول/مؤجّل بقرار المالك ٢٠٢٦-١١-٢٩ لما بعد الإطلاق — مؤجّل (قرار المالك ٢٠٢٦-١١-٢٩) | البوت فرد من العيلة: لكل فرد بشخصيته، بيبادر من حياته، جروب العيلة على تليجرام | `zad-telegram-bot` | e2e + سقف ١٢ رسالة وساعات النوم |

**بوابة ٣:** دقة الاستنتاج مقاسة على الحي قبل ما أي حقيقة مستنتجة تدخل الـOR.

### المرحلة ٤: محرك OR v2

| ID | الحالة | الشريحة | الملفات | التحقق |
|---|---|---|---|---|
| P4.1 | `[x]` مقفول بقرار المالك ٢٠٢٦-١١-٢٩: الباقي قياس حي/تجربة جهاز/فتح فلاج بعد الإطلاق، مش كود — | تجربة HiGHS WASM في edge function: وقت أول تشغيل وحجم | `_shared/or/experiments/highsProbe.ts` | أرقام مقاسة في `SESSION_LOG.md`<br>**(أ) اتعمل ٢٠٢٦-١١-٢٩:** تست `p4Backtest_test.ts` بيثبّت إن كود الإنتاج مابيستوردش `experiments/`. **(ب) فاضل:** قرار اعتماد HiGHS (قياس الـcold start والحجم في runtime الـedge الحقيقي مش الكونتينر) والمالك بيقرر. |
| P4.2 | `[x]` | حل بـ٣ طبقات بالترتيب (ضروري صلب ← أهداف ← رفاهية) + رجوع لـ`lp.ts` ثم حل جشع | `_shared/or/` | `deno test` + حارس الأرقام  (الموديول `layeredSolve.ts` جاهز وبيتست، موصّل في zad-brain خلف `ZAD_LAYERED_SOLVE`) |
| P4.3 | `[x]` مقفول/مؤجّل بقرار المالك ٢٠٢٦-١١-٢٩ لما بعد الإطلاق | محافظ فرعية لكل فرد بعملته + وضع السفر (سمة مؤقتة) | `_shared/or/` + مايجريشن | `deno test` على الحالات الخمسة<br>**(أ) اتعمل:** الدوال الصافية + ٥ حالات تست (`memberWallets_test.ts`)، مفيش توصيل: مفيش جدول ولا نوع نية للمحافظ، فمخترعتش ميجريشن. **(ب) فاضل:** تصميم جدول المحافظ/وضع السفر + نوع نية في الباب الوحيد + شاشة + سعر الصرف (قرار المالك: هل فيه تحويل عملات؟). |
| P4.4 | `[x]` مقفول بقرار المالك ٢٠٢٦-١١-٢٩: الباقي قياس حي/تجربة جهاز/فتح فلاج بعد الإطلاق، مش كود — | فواتير الكهربا والمية والغاز بالموسم + شرايح الأسعار في حزمة البلد (الأسعار من مصدرها) | `_shared/or/` + بيانات | `backtest`<br>**(أ) اتعمل:** `seasonalBillsOn`/`seasonalBaseline` (`zad-brain/seasonalBillWiring.ts`) موصّلين في رادار الفواتير (`billAnomaly.ts`/`staff.ts`) خلف `ZAD_SEASONAL_BILLS` (مقفول = السلوك القديم، تست)، وحارس الأرقام، وbacktest اصطناعي (`p4Backtest_test.ts`). **(ب) فاضل:** تعريفات الشرايح لكل بلد (من المصدر الرسمي، مفيش أسعار في الكود) + باكتست على فواتير حقيقية + بوابة ٤ مااتحققتش. |
| P4.5 | `[x]` مقفول بقرار المالك ٢٠٢٦-١١-٢٩: الباقي قياس حي/تجربة جهاز/فتح فلاج بعد الإطلاق، مش كود — | مضاعفات المواسم + نقطة بداية من بيوت شبيهة (مجمّعة، من غير بيانات فردية) | `_shared/or/` | `backtest`<br>**(أ) اتعمل:** المضاعفات الموسمية موصّلة عبر نفس الفلاج (`resolveMultipliers` جوه `predictUtilityBill`)، وbacktest اصطناعي، وحد k≥٥ متثبّت بتست. **(ب) فاضل:** مصدر البيوت الشبيهة (تجميع من قاعدة حقيقية بخصوصية k) غير موصّل: `peers` مش بتتمرر في الإنتاج لسه؛ وقياس على بيانات حقيقية. |
| P4.6 | `[x]` | القيود الصلبة على الطرف العالي من النطاق، والرفاهية على المتوسط | `_shared/or/` | `deno test`  (جوه `layeredSolve.ts`، مش موصّل لسه) |
| P4.7 | `[x]` مقفول بقرار المالك ٢٠٢٦-١١-٢٩: الباقي قياس حي/تجربة جهاز/فتح فلاج بعد الإطلاق، مش كود — | معايرة أسبوعية للأوزان من الفعلي | `backtest.ts` | تقرير قبل/بعد<br>**(أ) اتعمل:** `tsbCalibration.ts` (`calibratedTsbParams`) موصّل في `pantryForecast` خلف `ZAD_CALIBRATED_TSB` (مقفول = الإعدادات الافتراضية بالظبط، تست)، بيرجع الافتراضي لو السلسلة <٢٨ يوم أو التحسين <٥٪. **(ب) فاضل:** تقرير قبل/بعد على بيانات حية (SELECT) + جدولة أسبوعية/تخزين الأوزان لو المالك عايزها. |
| U1 | `[x]` كود (مستني دمج + نشر الميجريشن) | عوالم رفيعة: `WorldStatusCard` من `zad_view_pantry/pharmacy/money/family_roster` بدل الحساب المحلي، وتاب الأفراد وبروفايل الفرد من الـRoster | `zad_flutter/lib/shared/worlds`, `features/family` | `flutter test` + CI (`sql-tests`) |
| U2 | `[x]` مقفول بقرار المالك ٢٠٢٦-١١-٢٩: الباقي قياس حي/تجربة جهاز/فتح فلاج بعد الإطلاق، مش كود — | وضع الأطفال: قاعدة قاصر لشات العيلة (✅ `20261129130000`)، شاشة الطفل بتقرا `zad_view_kid_home` (✅)، جدول المدرسة `family_school_timetable` + عرض على شاشة الطفل (✅ `20261129140000`)، PIN (✅ #854). شاشة ولي الأمر لإضافة/مسح حصة (✅ `SchoolTimetableEditor` في شيت الفرد للطفل، admin بس). **باقي:** الشات نفسه لسه realtime على الجدول (RLS) | مايجريشن + `family_life_remote.dart` | تست SQL + `flutter test` |
| U3 | `[x]` | شات العيلة واتساب-ستايل: إيصالات قراية (`zad_family_message_receipts` + `zad_family_chat_mark`)، «بيكتب» (`family_typing_status` عبر `zad_family_typing_set`)، presence (`zad_family_chat_state` ← `zad_member_card`)، مرفقات (دلو `family-chat`، IMAGE/FILE)، أنيميشن إرسال ووصول | مايجريشن `20261129140000/140100` + `family_chat_tab.dart` + `family_chat_extras.dart` | تست SQL `family_chat_receipts_test.sql` (35 فحص) + `flutter test` |
| U4 | `[x]` كود (جولة أول تشغيل + مسار المقترحات؛ الكروت اليتيمة محتاجة قرار تصميم) | تنظيف: الكروت اليتيمة (`PantryGlanceCard`…`BankAccessCard`)، `ProposalsScreen` من غير مسار، جولة أول تشغيل | `features/home`, `features/proposals`, `app/shell/zad_tour.dart` | `flutter analyze` + `flutter test` |
| U0 | `[x]` | بوابة الإعلانات: `needs_ad_credit` وشيت الإعلان + إعادة المحاولة للصوت والكاميرا والصيدلية، preload ومضاعفة الألعاب والتسبيحة، تحصين خطوة الإشعارات (٢٠٢٦-١١-٢٩) | `shared/quota`, `shared/companion`, `features/onboarding` | `flutter test` ٨٧٧ ✓ |
| U5 | `[x]` كود (شريطين `HomeViewStrip`/`HouseViewStrip`، 40add5f7) | وصّل `zad_view_home` و`zad_view_house` بالرئيسية وبيتي (دين مسجّل في `tool/server_contract.json`، يتشال لما يتوصّلوا) | `features/home`, `features/household` | `server_contract_test` |
| S1 | `[x]` مقفول بقرار المالك ٢٠٢٦-١١-٢٩: الباقي قياس حي/تجربة جهاز/فتح فلاج بعد الإطلاق، مش كود — سيرفر بس + اسم المستهلك: عامل الواجهة feat/shein-strip | «بار» SHEIN لكل الدول: `zad_shein_picks(p_limit)` (authenticated، المستخدم من auth.uid()) بترجّع `{ok,country,items:[{id,title,image_url,price,currency,reason,web_url,app_url}]}` وreason إما trending أو needed؛ منتجات بلد الحساب لو فيه وإلا العامة (country='ALL')، المحتاج (من zad_home_state.pantry.running_out) أولاً. لينك الكسب من `zad_affiliate_offers` (لوحة المالك، بلد العميل أولاً وإلا أحدث عرض)، ومفيش لينك = مفيش منتج. app_url هو نفس الـonelink (universal link يفتح تطبيق SHEIN)، مفيش scheme مخترع. البوت: `find_deals` بيرجّع المنتجات بديب لينك و`sheinLinkButtons` بيحوّلها لزرار | ميجريشنز `20261129155000_shein_picks` + `160000_shein_offers_any_country` (target_countries أي دولة أو ALL) + `170000_shein_affiliate_config` (تركيب لينك من قالب المالك: `zad_shein_affiliate_config` service_role بس + `shein_affiliate_url(country, raw_url)`؛ REPLACE_ME = مفيش لينك؛ action `set_config` في shein-link-converter؛ إعداد المالك في `supabase/seeds/shein_affiliate_setup.sql`)، `zad-brain/chatDeals.ts`، `zad-telegram-bot/telegram.ts` | `shein_picks_test.sql` + `shein_affiliate_config_test.sql` (في edge-functions.yml، بيفشل من غير الميجريشن) + `chatDeals_test.ts` + `sheinDoor_test.ts` + `telegram_test.ts` |

**بوابة ٤:** الـbacktest أحسن من المحرك الحالي.

## قواعد التصميم (مختصرة)

- **البوابة:** دالة سيرفر واحدة قبل أي نداء موديل. حجز ← تشغيل ← تأكيد لو النتيجة سليمة، أو رجوع. المشترك من غير إعلانات. Flutter بيعرض الإعلان بس، والمكافأة من الـSSV. لو AdMob مارجعش: إعلان داخلي مكتوب عليه «إعلان»، ولو مفيش الطلب يعدّي. Banner للمجاني في الشاشات الرئيسية، مش الدوا والطوارئ. مالهاش علاقة بالـOR.
- **العيلة:** سمات مركبة + حقائق أفراد بمصدر + حزمة بلد بيانات. أي حالة جديدة = تركيبة سمات، مش كود.
- **الحواس:** يلاحظ ← يستنتج بثقة ← يسأل سؤال واحد ← «قالها» بس اللي تدخل الـOR. النص الخام للإشعارات مايطلعش من الجهاز.
- **التنبؤ:** ٤ أنواع (مواعيد ثابتة = تقويم، فواتير بعدّاد = موسم + شرايح، استهلاك = TSB/Croston بإشارة الشرا، مواسم = مضاعفات). كل توقع في `zad_forecasts` بنطاق، وبيتقفل بالفعلي. العميل بيتقاله بقد الدقة المقاسة.
- **OR:** قوالب ثابتة ← solver بـ٣ طبقات ← حارس الأرقام ← العقل يحكي. الانتباه كمان قرار OR (`attentionBudget.ts`).
- **البوت:** بوت لكل فرد بنبرة يتعلمها الـbandit، ذاكرة جوه مصفوفة الرؤية، سقف ورسايل وساعات نوم، لغة آمنة للطفل، مايدّعيش إنه إنسان.
- **الحماية:** العقل كله على السيرفر. تعتيم + R8 + Play Integrity على المكافآت والدفع.

## السجل

- ٢٠٢٦-١١-٢٧: الخطة اتعملت من جلسة تخطيط مع المالك (جرد بالـgrep + بحث مكتبات + مبادئ OpenJarvis). الدوك المرئي اتعمل. مفيش كود اتغير.
- ٢٠٢٦-١١-٢٨: P1.6 اتقسم. P1.6a (manifest + حارس CI + e2e الزرار ← الباب ← `zad_events` ← البوت للـ١٥ معرّف + job `button-e2e`)؛ P1.6b (نقل ~١٣٧ كتابة مباشرة للباب) قرار مالك. بوابة ١ لسه مفتوحة.
- ٢٠٢٦-١١-٢٩: P3.5 أنواع «شهر» و«فلوس جانبية» في `zad_forecasts` (ميجريشن `20261129080000`)، بتست قبل/بعد على الأنواع القديمة.
- ٢٠٢٦-١١-٢٩: P3.5 حقائق الفرد المؤكدة (`said`) مدخل دورة النواقص في `restockJudge.ts` خلف `ZAD_FACT_INFERENCE` (مقفول = السلوك القديم)، بتست.
- ٢٠٢٦-١١-٢٩: التطوير البرمجي اكتمل. P4.2 موصّل في `zad-brain` خلف `ZAD_LAYERED_SOLVE` (مقفول، الرجوع `planOnBudget`)، و`zad_memory_hybrid_search` موصّل خلف `ZAD_HYBRID_MEMORY` (مقفول). P3.3 وP3.9–P3.11 اتأجّلوا بقرار المالك.
- ٢٠٢٦-١١-٢٩: P4.1 (قياس ٣ تشغيلات للـprobe الموجود: ١٥٩–٢٥٩ms، RSS +~٧٠MB)، P4.3 (`memberWallets.ts` دوال صافية، من غير ميجريشن)، P4.4/P4.5 (`utilityBills.ts` و`seasonMultipliers.ts`؛ الشرايح بتتمرر كبيانات، مفيش أسعار حقيقية لسه)، P4.7 (`calibrateWeeklyWeights` في `backtest.ts`). كلها `[~]`: صافية مش موصّلة، ومحتاجة بيانات حقيقية. P3.8 لسه.
- ٢٠٢٦-١١-٢٩: قفل كود المرحلة ٤ (فرع `feat/p4-close`): `ZAD_SEASONAL_BILLS` (رادار الفواتير بـbaseline موسمي) و`ZAD_CALIBRATED_TSB` (ألفا TSB متعايرة) موصّلين ومقفولين، وتستات اصطناعية. بوابة ٤ («backtest أحسن من الحالي») **لسه ماتحققتش**: محتاجة بيانات حقيقية.
