# UI overhaul: the ledger

**Read this before touching any screen, and update it in the commit that changes one.**
It records what changed, how far each change was really checked, what is broken and what
is left, so a fix in one place doesn't quietly break another. If this file and the code
disagree, the code is right and this file gets corrected.

The owner's request list is the source of this work. The owner's code rules are at the end.

> **Owner, 2026-11-13, after seeing the full redesign: evolution, not revolution.** Keep the current UI; add illustrations, motion, illustrated icons and a fourth-wall Zado only in the intro, login, home widgets (chef first), عيلتي and above all عقل زاد; logo and heading font are the owner's pick. Prototype: https://claude.ai/artifact/A828CzsTFJwVnuMtRSYURu — ZAD_PLAN ١٠.٨ has the order. The note below is now a list of principles, not a plan to restyle every screen.
>
> **Visual direction since 2026-11-13 (owner): «Editorial», not Material.** Custom `ZadBentoCard` / `ZadPillButton` /
> `ZadGlassHeader` instead of `Card` / `ElevatedButton` / `ListTile` / `AppBar`; big bold headings, generous space, huge
> money figures; «فلوسي» dark (`#09090B`, cards `#141417`, 1px white borders at 0.08, a soft warm ambient glow), home and
> «بيتي» warm light (`#F7F6F2`, white cards, radius 28, no heavy shadows) with a floating pill nav bar; bouncing scroll
> everywhere and a soft spring press on every card and button. All of it as tokens inside `lib/core/design/`, never hex
> in a screen. Full rules and the first slice: ZAD_PLAN ١٠.٨. The six reference images are meant to live in
> `.claude/design-refs/` — local only (gitignored: other people's work; the level to reach, never to copy). Look at them before building, not at this summary. Prototype the owner picks the type from: https://claude.ai/artifact/CJ6ZNeA3M9BHsRKsbWY1yr

## How far each thing was checked

"Tests" means `flutter analyze` and the full `flutter test`, which include
`test/app/shell_walkthrough_test.dart`. "Phone" means seen working on the emulator on the
owner's real account, where only read-only taps are allowed.

| PR | What changed | Tests | Phone |
|---|---|---|---|
| item 60 | «زاد يقرا من إيه؟» screen (from home's activation card and the bank guide), asked once; notification disclosure reworded as short lines under an animated shield with the detail folded; «مفعّل • في انتظار أول إشعار» (green, no settings button) while nothing has arrived | `flutter analyze`, widget and unit tests; Kotlin not compiled | not seen |
| item 61 | «حالة زاد» on home is the activation card: adds street alerts and sleep learning rows, offers what is off, turns each off (own switch or system settings), a child sees only the phone's permissions, one local reminder per stop (location, «طول الوقت», street alerts) | `flutter analyze`, widget tests of home/profile/places/app/l10n/architecture | not seen |
| — | «ملفي» (ZAD_PLAN ١٠.١٦ شريحة ٥): chips «منطقتك» — حجازي/نجدي/شرقي/جنوبي/عام — only when the dialect is Saudi (chosen, or a Saudi account with none); the Gulf markets (AE/QA/KW/BH/OM) and the «خليجي» dialect read the `ar_SA` screens | `flutter analyze` clean, 2,111 tests incl. the shell walkthrough | no |
| — | بيتي tidied (ZAD_PLAN ١٠.١ slice 5): one add button, on the right (it sat on the left beside a second camera button — the bar's camera is the way to scan); the − / + steppers are 44dp (were 26); «خلص» on the card takes a row to zero as one use, with «تراجع»; a tap on the card edits it and delete moved into the edit dialog; an empty pantry shows «أضف أساسيات بيتك بلمسة» — the market's staples ticked (Egypt: لبن/عيش, Gulf: حليب/خبز/تمر), one button adds them, a receipt link under it | widget tests (`pantry_cleanup_test.dart`), the 44dp guard mutation-checked, analyze, full suite | no |
| — | بيتي, «منخفض» (ZAD_PLAN ١٠.١ slice 3): a row's low level is a quarter of what was added, never below half a counted pack / 0.25 kg·l / 100 g·ml — the same rule on the phone (`defaultLowStockThreshold`) and in the server's insert trigger (`zad_default_low_stock_threshold`); the column's default of 2 is gone and the rows that carried it are recomputed (live: 29 of 40 «منخفض» ⇒ 2). The low banner names what is short instead of «(غير محدد)» | SQL test on a scratch Postgres + mutation; Flutter unit test, analyze, full suite | no |
| #438 | «ضيف للبيت» is no longer logged as an expense | passed, merged | no |
| #439 | Live prices on top, language button beside the bell | passed, merged | seen on Home |
| #440 | Chef: full recipe, secrets, source link, ask the chef | passed, merged | yes: suggestions, full recipe, secrets; the source link needs a recipe that has one |
| #441 | Family: named header, labelled buttons, iPhone tool sheet, chat bubbles | passed, merged | yes: header, tool sheet, members tab; fixes below in the next APK |
| #442 | Brain: live money pulse, ring that answers a touch, charts from the first expense | passed, merged | yes: pulse card, 7/14/30, highest day |
| #443 | Profile: coloured badges, language, companion and Premium rows | passed, merged | yes: header and first groups; lower rows not opened |
| #444 | Guided tour over the real buttons, button on Home | passed, merged | yes: all 8 stops |
| #445 | Home needs: item photo, animation when there is none, store ids pinned by a test | passed, merged | not yet, needs the next APK |
| #448 | Pantry rows, Home glance and Amazon needs share one item photo | passed, merged | not yet, needs the next APK |
| #449 | Floating buttons and the companion step aside while a list is read (Money, pantry, Home); room under each list; pantry names on two lines | passed | not yet, needs the next APK |
| #450 | Home: the tour and the occasion's story on one line; balance card in the occasion's first colour with the second as a corner glow | passed | not yet, needs the next APK; card colours seen only in a test render |
| #452 | Category ceilings on the account (`zad_category_budgets`), queued offline; the agent's `set_category_budget`; a phone's old ceilings go up once | passed | not yet, needs merging and the next APK |
| #455 | The other six screens with floating buttons (transactions, documents, maintenance, pharmacy, appointments, subscriptions) step them aside too, with room under each list | passed | not yet, needs the next APK |
| #456 | Home on the emulator (test account, White Friday): the balance card no longer fades to grey while it shrinks; the occasion banner uses the first colour with a corner glow; the greeting card's occasion outline is a faint hint | passed | seen before the fix on the emulator; after needs the next APK |
| #458 | The first three screens of a new account: «عرّفني بيك» in cards on Zad's canvas with green chosen answers; the budget gate on the canvas with a hero wallet and a large amount field, worded as the balance; «أول خطوة» with a progress bar, checks on done steps and step 3 lined up | passed | not yet, needs the next APK |
| #459 | Home: the deals on what the home is short of sit beside the pantry, subscriptions and pharmacy glance; the live-prices strip takes no room once it answered with nothing | passed | not yet, needs the next APK |
| #461 | Home shows one Telegram card at a time: the quiet «بوت زاد على تليجرام» card only when the link banner is snoozed and the account is unlinked, none once linked (seen doubled on the emulator) | passed | seen doubled before the fix; after needs the next APK |
| #462 | Home: the money comes right after the greeting, with the occasion banner and the tour below it; the glance tiles and report buttons use the same white card and coloured icon chip as the sections (`ZadIconChip`) | passed | not yet, needs the next APK; the companion should no longer sit on the balance card |
| #464 | «فلوسي»: the figures first (balance, summary, insight, obligations, category budgets), the broke-mode and 30-day offers after them, then the transactions; the balance block takes Zad's gradient and lift instead of flat green | passed | seen before the fix on the emulator; after needs the next APK |
| #465 | «بيتي»: each tab label on one line (shrinks a little when narrow); the pantry search is a filled rounded field instead of a bare underline | passed | seen before the fix on the emulator; after needs the next APK |
| #466 | «بيتي» empty states: the smart basket says «السلة فاضية» instead of «— EGP»; the pharmacy's three zero counts wait for the first medicine | passed | seen before the fix on the emulator; after needs the next APK |
| #467 | Recipes on an empty pantry: «ضيف للمخزن» in the empty state opens the add sheet; the two greyed chef buttons are hidden until the pantry has stock | passed | seen before the fix on the emulator; after needs the next APK |
| #468 | «عقل زاد» / «العائلة»: the four (and three) unnamed icons on the bar become named buttons with a coloured chip, in one row under the tabs | passed | seen unnamed before the fix; after needs the next APK |
| #469 | Home on the #467 APK: the empty live-prices strip and «ساهم بسعر» share one line; the companion peeks from the edge until the customer places it, instead of standing on the balance card | passed | both seen before the fix on the emulator; after needs the next APK |
| — | Free quota every 2 hours per kind (20 messages, 3 voice, 2 images), one balance with the bot; the ad ladder (5 · voice+5 · voice+image+5 · then 3); a paced full-screen ad at natural breaks (off in release until `ADMOB_INTERSTITIAL_UNIT` is set); the «طاقة زاد» sheet shows the three balances | passed | not yet, needs the next APK |
| — | Ads (owner 11/11: one ad per AI request and per receipt scan, never over a task or a button): an inline «إعلان» banner in its own room under each reply that answered a request in this run, and on the «بقرا الفاتورة…» wait; a full-screen ad on every third AI reply (after the reply is on screen) and after a scan is saved, both under the existing pacer; a native ad (Google's small template, its own Ad badge) between the cards of the deals list and the recipes list, after the third card and then every sixth. CI now passes `ADMOB_INTERSTITIAL_UNIT`, `ADMOB_INLINE_UNIT` and `ADMOB_NATIVE_UNIT` (until now no Play build had an interstitial unit at all) | passed | not yet; the owner created the banner, interstitial and native units on 11/11; they still have to be added as repository secrets |
| — | Home deals: the cheapest local store first under each item, Amazon after it; the button reads «اطلبه من أمازون، يوصلك بسرعة»; the Amazon Associates line under the list; every amazon.eg/sa link the phone opens carries its own store tag. Family: on the chat tab the big card folds to one slim row (member count + SOS, back when pushed), and the screen no longer lifts itself over the keyboard inside the shell | passed | not yet: the emulator logged in and showed Home, then crashed twice for lack of memory |
| — | Home in the agreed order (ZAD_PLAN 10.8, `feat/home-identity`): money ⇒ four glance tiles ⇒ «كل الأقسام» as one line (`SectionsGrid(compact: true)`; its first two rows repeated the tiles) ⇒ deals bar ⇒ **new** «ماركتات وصيدليات جنبك» bar (`ZadSlots.homeNearbyStores`, kept snapshot only, a letter mark in its kind's colour, taps open «أماكني») ⇒ Amazon ⇒ chef ⇒ brief ⇒ bank pill and latest transactions; the rest after them. The tour moved to the profile («أنا وعيلتي»), the month's PDF and the dossier to «فلوسي» under the summary, the tasbih off Home (it is in the drawer's «المزيد»), Telegram lower on Home (it also raises the link sheet). Deals bar 336 ⇒ 284 (the «why» badge on the picture, the code an icon button beside Amazon, one row pinned to the foot, squircle with a soft shadow); «بندوّرلك» is one full-width line; the Associates line only under real cards | passed (`home_deal_card_test` guards the fullest card at 284, mutation-checked at 220) | not yet; seen only in `tool/screens` renders |
| — | Home: «جهّز زاد لبيتك» is one line (`HomeActivationLine`: a ring with the steps done, «٣ من ٤», the next undone step as a button, a chevron that opens the four-step card under it), instead of the full card between the transactions and Telegram | passed (`home_activation_line_test`: under 80dp tall, the step and the line act apart) | not yet; seen in a `tool/screens` render |
| — | Deals bar: the running occasion's badge and name beside «عروض على نواقصك» in its own colour (`OccasionMark`), passed from Home through `ZadSlots.homeDealsCarousel(occasion:)` so the deals feature never reads Home's campaign provider; only when the occasion's colours read on white | passed (`occasion_mark_test`) | not yet; needs a running campaign |
| — | Deals bar, SA/AE accounts: SHEIN offers from `zad_affiliate_offers` after the local deals and Amazon, the size of a deal card (picture, name, «تسوّق على SHEIN», a copy button only for a real shopper code), with SHEIN's commission line under them. The owner's referral code is never shown | passed (`shein_offers_test`: parser keeps onelink rows only — mutation-checked —, the card fits 284, `B8U6U` absent from `lib/`) | not yet; needs offers in the table and a Saudi account |
| — | Every tab: the header's 26sp title folds into the bar as the tab scrolls (56dp of scroll, `headerFoldDistance`), and the tab's name takes «زاد»'s place in the bar, the way an iPhone's large title folds; switching tabs opens it again. The shell turns vertical scrolls into `fold` (0–1). Not yet glass: the content does not run under the header, so a blur would have nothing behind it | passed (`header_fold_test`: ≥40dp shorter folded, the name shows only folded, opens back) | not yet; seen in `tool/screens` renders |
| — | «بيتي» expiry (0 of 40 rows had a date, 2026-11-12): the add and edit dialogs drop the free-text `YYYY-MM-DD` box (hint `2025-12-31`) for a field that opens the calendar from the account zone's today, chips «٣ أيام» / «أسبوع» / «شهر» and an × to clear. Left empty on add, the item gets its kind's usual shelf life (`shelf_life.dart`: meat 3, bread 4, veg 5, dairy/fruit 7, eggs 21, frozen 90, dry/grocery 180, cleaning and unknown none), shown as «تقديري: …»; receipt and shelf-photo intake give new rows the same guess. The row stores no «estimated» flag (no migration), so after saving the guess reads like any date | passed (`shelf_life_test`, `pantry_view_test`: «أسبوع» saves the Riyadh day + 7; `photo_scan_test`: intake guess; guard mutation-checked) | not yet; needs the next APK |
| — | «بيتي» labels (ZAD_PLAN ١٠.١٦ slice 7): the category chips and the category menu show a translated label (`_categoryLabel`) while the stored key stays Arabic; the unit menu reads from the ARB (`_unitLabel`); the WhatsApp share text's header, total and «تقدير لـ» follow the app language. In Arabic nothing visible changes | analyze, full suite, `shopping_list_view_test` (English share text) | not needed in Arabic; English needs the next APK |
| — | Chat: a flag under each of Zad's replies («بلّغ عن الرد», ZAD_PLAN 8.3 — Google Play's AI-content policy) opens a sheet with four reasons; the report goes through `zad_report_reply` (one per reply per customer, 50 a day) and a snackbar says whether it arrived | analyze, full suite (`reply_report_test`), SQL test in CI | not yet; needs the next APK |
| — | New account, Saudi (ZAD_PLAN ١٠.١ slice 1 / ١٠.١٦): the screens follow the account's market the moment the settings cache fills (`cachedAccountSettingsProvider`) instead of after a restart — the zone too; «عرّفني بيك» and «أول خطوة» and the companion's lines are in the ARB with Saudi overrides; «عرّفني بيك» asks how many live at home (`household_size`, «عايش لوحدي» answers 1); the home greets with the «أناديك بإيه» name | `flutter analyze` clean, full suite, two mutation checks | the sign-up flow was walked on the emulator before the fix (Egyptian ticker seen); after the fix not yet — the emulator crashes on draw |
| — | Home «هل خلص X؟», stagnant rows, «هيخلص إمتى» in the export: read from the server (`zad_pantry_learning`, the home's rate across members) instead of the phone's Hive learner; every answer judges a bet (`zad_pantry_bets`) through the outbox, and the card stops asking at once (ZAD_PLAN ١٠.١ slice 4a) | passed (`pantry_learning_test` ×5, two mutations; SQL `pantry_learning_test`, three mutations) | not yet; needs the migration live and the next APK |
| — | Recipe detail: «طبختها» beside «إضافة النواقص» opens a sheet of the pantry rows the recipe names, each with a suggested amount by unit and a 44dp stepper, ticked by default; «اخصم N» takes them off through the pantry's own path (ZAD_PLAN ١٠.١ slice 4c) | passed (`cooking_plan_test` ×5, two mutations; arabic-literals and sheet-safe-area guards) | not yet |
| — | Voice sheet (the centre mic, the app's main way to ask Zad): each answer now carries one inline ad under it (`ZadInlineAd`, keyed per answer so every request asks for its own); a failed turn shows none. Until 2026-11-14 the mic's answers had no ad at all — the owner's «أي طلب ذكاء فيه إعلان». Release CI APK on the emulator showed a reply with no ad before the fix | analyze, full suite (2144), `zad_voice_sheet_test` (mutation-checked) | not yet; needs the next APK |
| — | The other five places an AI answer is shown now carry one inline ad each (`ZadInlineAd`, keyed per answer, none while loading or on failure): brain screen (written report, under its card; and each «اشرح بالذكاء الاصطناعي» answer), support assistant (under its latest answer, none on the failure text), statement import (under the balance banner once the AI has read the statement), shopping list (under «قد تحتاج أيضاً» after «تعبئة ذكية»), recipe detail (under the steps, only when the chef wrote them, not for saved steps) | analyze, full suite, one widget test per screen (mutation-checked) | not yet; needs the next APK |
| — | Every AI **wait** now carries one inline ad too (owner 15/11, «إعلان في كل انتظار ذكاء»): photo scans (pantry and medicine, `camera_screen` while `_analyzing`), the pharmacy box scan (under the disabled scan button; its label no longer overflows the button by 219px), the document reader («بقرا الورقة…»), the chef's list (top of the list while asking; the old list's native and end ads are hidden meanwhile so there is never a second banner) and recipe detail («شيف زاد يجهز لك الوصفة…»), both chats (under the thinking bubble/typing indicator; the per-answer ad takes over when the reply lands) and the voice sheet (while `thinking`; the previous reply's ad is hidden then). One ad per request, never two | analyze, full suite, a widget test per screen (camera, document, chat ×2, pharmacy, recipes ×2, voice); mutation-checked on chat, camera, voice and the recipes double-ad guard | not yet; needs the next APK |
| — | Video on every wait (owner 15/11): each of those waits now uses `ZadAiWaitAd` (`shared/ads/presentation/ai_wait_ad.dart`) — Google's medium native template (muted video), the inline banner as fallback when there is no native unit or it fails — and reports `InterstitialBreak.aiWait`, so the full-screen ad covers the wait under the pacer (4 min gap, 4/hour). The after-reply full-screen (`aiReply`, every 3rd reply) is gone; it would have covered the answer | analyze, full suite, `ai_wait_ad_test` (one break per wait, none on rebuild or when ads are off), mutation-checked | not yet; needs the next APK |
| — | Home motion (owner 15/11, «الحالية عجباني بس ينقصها تنظيم وانميشن», `feat/home-motion`): the four glance icons move on their own (box lift, cart wiggle, pill bob, renew turn), staggered; a new sideways bar «اشتراكاتك وأدويتك» (today's open doses, then renewals soonest first; hidden when empty); the tasbih garden back under the tiles; one native ad (medium template, video) between Amazon and the chef; «مكافآت زاد» moved up under the chef, the ad button with a wiggling gift, a shine and a «+٥» pill, the subscribe button with a crown; the header shows the whole «زاد» and the folded tab name shrinks instead of «الـ...»; «عروض على نواقصك» on one line. All idle motion stops with reduced motion | analyze, full suite (2187), `home_care_bar_test` (ordering mutation-checked), `zad_idle_motion_test`, home order test (care bar, tasbih, ad before chef, rewards after chef) | yes, emulator 360×640 with the qa4 account: header, tasbih, native ad (AdMob validator: no issues), rewards card; the care bar needs an account with subscriptions or medicines; the folded title and deals title fixes need the next APK |
| — | Intro, sign-in, sign-up and consent (owner approved the preview 15/11, `feat/intro-login-moments`): painted, animated intro scenes with Zado and a bubble; sign-in/up on a dark emerald hero where Zado follows the email and covers his eyes on the password; the terms as a bottom sheet of seven Arabic points with links to the English Vercel pages. Terms 2.2 drop SMS reading (2.1(b), 5.4); the sheet's version line reads «٢٫٢ · نوفمبر ٢٠٢٦» from the ARB | analyze, full suite (2179), `terms_version_test` (mutation-checked), login tests rewritten for the new layout | yes, emulator 360×640: intro page 1, sign-up, consent sheet (the mixed «2.2 · November» line seen and fixed) |

## Home as a world (2026-11-20, `feat/worlds-home`)

- `ZadWorld.home` (colour `1B4332`, house art). The page is a `ZadWorldScaffold`: a sky scene (`home_world_scene.dart`) that follows the hour in the **account's** zone (dawn, morning, noon, sunset, night with moon and stars), the companion posed per phase (sleepy at night), the greeting by name as the title, one money line ("available X, N days") as the state line.
- Order: attention banners, live prices, the mic/camera row, the money (balance card, daily rate, coverage), care bar, «عوالمك» (the sections grid, drawn art in each world's colour, badges kept, 18 sections still reachable), «النهارده في بيتك» (`home_today_card.dart`: shortages, shopping, open doses, renewals within a week, each row opens its world, real empty state), tasbih, offers (Shein deals slot, shops near you, Amazon strip), then every older block unchanged.
- Removed: `HomeGlanceWidgets` (four tiles), replaced by the today card and the grid badges. Emoji removed from the companion row.
- Checked: widget tests (noon and 23:00-night skies from the account zone, empty day, greeting, state line), screenshot `build/screens/world_home.png` (ZAD_SCREENS=1). **Not checked on a phone.**
- Left: the `homeHello` string (with an emoji) is now unused anywhere; delete it in a later l10n cleanup.

## Open bugs

- **Signing:** two CI builds on 2026-11-09 carried different keys, so Android refused to update one over the other. The `ZAD_DEBUG_KEYSTORE_B64` secret is missing or invalid, and only a person can set it. Until then an APK update on the owner's phone means uninstalling first.

## Left to do

- Verify on the phone everything marked "no" above.
- Luxury look on every remaining screen, iPhone-style components, animation, drawings.
- The occasion's vibe across the app, mostly in Premium, with small personal discounts.
- Chef: `nadia.elsayed.official` joined `RECIPE_ACCOUNTS`, and each country's trend hashtags (`RECIPE_HASHTAGS`) are searched like the topics (2026-11-10). More handles from the owner go in the same list.
- Brain map: a 3D sphere already exists (`knowledge_map_screen.dart`). Judge it on the phone before rebuilding.
- The bottom bar's mic still blends both occasion colours (`campaignGradient`); small enough to judge on the phone.
- Seen on the #467 APK (2026-11-10): the money now follows the greeting and the occasion banner sits under it (#462 confirmed). The empty price strip and the companion on the card were still there; #469 addresses both.
- Seen on the emulator 2026-11-10, still to do (Home order addressed on `feat/home-identity`, 11/11): Home stacks the location banner, an empty live-prices bar, «ساهم بسعر», the tour row, the greeting and the occasion banner above the money; Home mixes three tile styles (export buttons, glance cards, section squares); the companion sits on the balance card at rest.
- Recipes tab on an empty pantry: both buttons are disabled and nothing leads to the pantry (emulator, 2026-11-10).
- Explainer video.
- Privacy policy: v4.0 written to match the app (`docs/legal/privacy_policy_v4.md`, 2026-11-10). The owner pastes it into the Google Site; until then the site still says v3.1.
- Audit of Supabase columns per screen, and UI for tables that have none.
- "Anything I ask the bot isn't in the UI", measured 2026-11-09. Real accounts wrote almost nothing from app chat in 30 days (2 `set_life_goal`; the 253 runs in `agent_actions` are the acceptance account `a11ce000`). On the owner's account: 20 chat runs in 14 days, 1 write, 2 runs rejected. Causes found: "add X to my pantry quantity 1" became an expense (fixed in #438); a sleep time became a money proposal (fixed in #451); a spending cap per category had no tool because those caps lived only on the device, so the model tried `set_monthly_limit` and was refused (closed by #452). App chat text is not stored on the server, so the requests behind the other runs can't be read. Screens that load on open (appointments, debts, maintenance) are not stale after a chat.
- 136 of 499 Dart files are over 300 lines (measured 2026-11-09). Split one folder at a time.
- iPhone: there is no `ios/` folder yet.

## Checked and found fine (2026-11-09)

- All 62 tables and 10 functions the app calls directly exist on the live database; all 159 tables have RLS on. Column types were not checked.
- Each need's Amazon link carries the store's own id: `zad04-21` for amazon.eg, `zad0b-21` for amazon.sa.

## Decided

- Item pictures: a real photo that moves slowly (`ZadItemPhoto`). No animation library covers every grocery item realistically, and a video per row is too heavy.

## Traps already paid for

- Running "Build Flutter Debug APK" by hand on a feature branch uploads that build to Google Play. Don't. PR runs build no APK; take it from a `main` run.
- A new merge cancels the running `main` build, so wait for the last one.
- Parallel branches always conflict in the ARB and generated l10n files. Merge the keys of both, regenerate, and check for conflict markers before committing.
- `/tmp` can be wiped between sessions, including the Android SDK and scratch scripts.
- The emulator must stay in airplane mode with Wi-Fi on, or the app reports the US and marks the account as travelling.
- Tests miss what a real phone shows: the family overflow appeared only on the emulator. Check every changed screen there.
- Look at the screen before every emulator tap. A back press can leave the app and the next tap lands on the launcher.
- Never tap «اعملها», add, delete or «حذف العائلة» on the owner's real account.

## Decisions waiting on the owner

- Folder layout: `pages/`, `components/` and `data/` inside each feature (recommended), or one top-level `lib/pages/`.
- iPhone cannot read other apps' notifications, so bank reading needs another route there.

## The owner's code rules (2026-11-09)

Readable by a beginner. Screens in `pages/`, shared pieces in `components/`, saving and
loading in `data/`. One job per file. No file over 300 lines. Check for an existing piece
before writing a new one. Clean up one folder at a time without changing behaviour. Legal
sources only: official APIs and the search pool, no scraping of TikTok or Instagram, no
proxy rotation. Zero-cost infrastructure. Keep the `admob-ssv` verification.

## م٦.٤ Flutter (2026-11-22, `worktree-agent-af341907c24a18648`)

`features/notification_reads`: three switches (appointment, trip, document_due), all off by default, each with the one-line honest explanation, and the screen «زاد قرا إيه النهارده» (day starts at midnight in `accountTimeZoneProvider`). Data goes through `NotificationReadsRepository` (Supabase impl on `zad_notification_switches` / `zad_notification_reads`, the server half owns the migration; tests use a fake). Not yet wired to a route or to Settings, and م٦.٤ is not ticked until the server half is merged and a real notification is read end to end.

## جرد الميزات (P0.5، ٢٠٢٦-١١-٢٧)

٤٧ مجلد تحت `zad_flutter/lib/features/` (الخطة قالت ٤٦). الفحص وجود بس: كل جدول وRPC وedge function بتشاور عليه الميزات موجود في `supabase/migrations` و`supabase/functions`. مفيش ميزة بتشاور على حاجة ناقصة، فمفيش حاجة تتقفل بفلاج دلوقتي.
الوصول بيتم من `ZadScreens.*` (`lib/app/wiring/screens_wiring.dart`) و`ZadSlots.*` وقايمة `zadSections` (`sections_grid.dart`).

| الميزة | الحالة | ملاحظة |
|---|---|---|
| brain_family | وصول ضعيف | بتتفتح من `zad_shell` بس، و`ZadScreens.showBrainFamily` مابتتنادى من برا الـwiring |
| goals | من غير تست | بتتفتح من `home_activation_card.dart:124`، ومفيش تست |
| affiliate | جزئي | مفيش شاشة ليها، بتتستخدم من مركز الإشعارات |
| proposals | وصول ما اتأكدش | الشاشة في `wiring:63` |
| باقي الـ٤٣ | سليمة | شاشة متوصلة، وbackend موجود، وتست واحد على الأقل |

**ماتفحصش:** وصول كل ميزة من الرئيسية، والسلوك وقت التشغيل، والكيانات اللي اتحذفت بعد ما اتعملت (ده بيغطيه `_schema/from_tables_test.ts` للجداول).

## بار SHEIN على الرئيسية (٢٠٢٦-١١-٢٩، `feat/shein-strip`)

`HomeSheinStrip` (`features/home/presentation/home_shein_strip.dart`) جنب بار أمازون، بيقرا `zad_shein_picks(p_limit)` عن طريق `worldRpcProvider`. السيرفر بيرتّب ويختار الدولة، ومفيش قايمة دول في Dart: الشريط بيظهر لأي حساب، ويتخفى بس لو الـRPC فشل أو رجّع فاضي أو `ok:false`. الضغط بيفتح `app_url` وبعده `web_url`. تست: `test/features/home/home_shein_strip_test.dart`. **ماتفحصش على جهاز:** الديب لينك الحقيقي، والـRPC على السيرفر (بيتبني على `feat/shein-server`).

## E25 دفعة ١ (٢٠٢٦-١٢-٠١، `feat/e25-visual-b1`)

`ZadSheetHero`/`ZadHeroArt` (`core/design/components/zad_sheet_hero.dart`) و`ZadEmptyState(art:)`، متوصّلين بشيتات المصاريف وإقفال اليوم وحد الشهر وبلوكات الرئيسية والاقتراحات والديون والالتزامات. تست: `test/core/design/zad_sheet_hero_test.dart`. **ماتفحصش على جهاز ولا لقطات.** الخطة: `docs/agent/E25_VISUAL_PLAN.md`.

## E25 تلميع الرئيسية (٢٠٢٦-١٢-٠١، `feat/e25-home-polish`)

أسماء «عوالمك» و«معدل الصرف اليومي الآمن» بتظهر كاملة (سطرين، والاسم الأعرض من البلاطة بيصغر) والكارتين نفس الارتفاع؛ «النهارده في بيتك» الفاضي برسمة، وكارتين العروض و«جنبك» الفاضيين بقوا `NearbyInviteCard` (`features/nearby/presentation/nearby_invite_card.dart`). تست: `home_polish_test.dart` و`nearby_invite_card_test.dart`. **ماتفحصش على جهاز ولا لقطات.** المواصفة: `docs/agent/E25_HOME_POLISH.md`.

## E25 دفعة ٢: العيلة (٢٠٢٦-١٢-٠١، `feat/e25-visual-b2`)

تابات المهام والأعضاء والبقالة والأبناء والأهداف وشيت العضو، وتحميل/فاضي الشات، وشيتات المتابعة وتوزيع المهام، وحوارات العيلة: رسومات `ZadArt` و`ZadSheetHero` و`ZadSlideIn`، والقطع المشتركة في `features/family/presentation/family_art.dart` (رأس الحوار بيختفي مع الكيبورد أو الشاشة القصيرة). هيدر الشات والإيموجي المخزّن أو اللي التستات بتطابقه زي ما هم. تست: `test/features/family/family_visual_test.dart`. **ماتفحصش على جهاز ولا لقطات.**

## remaining-ui-2: البنود ١٣ و١٦ و١٩ (٢٠٢٦-١٢-٠٣، `feat/remaining-ui-2`)

- **الرفيق** مابقاش عايم: `CompanionDockedPet` في آخر سطر عنوان الرئيسية (`ZadTopHeader.pet`)، وبيتطوي مع العنوان في السكرول. السحب و«الاستغماية» اتشالوا.
- **الستارة:** `ZadWorldScaffold.floatClearance` للزراير العايمة (المحتوى بيعدي وراها وفيه مساحة في الآخر)، و`dockHeight` فضل للبارات الكاملة بس.
- «فلوسي» التاب من غير زرار كاميرا (الصفحة المفتوحة لوحدها لسه فيها).
- كارت مخزن العيلة من غير «عند مين».
- العقل: عداد العناصر صفر لما الخريطة فاضية، ومؤشر الثبات «—» من غير التزامات، وعقدة المخزن/الصيدلية بنفس عدّ صفحتها.
- **متفحصش على جهاز ولا لقطات** (widget tests بس).

## ZAD_REMAINING 12 و15 و17 و23 (٢٠٢٦-١٢-٠٣، `feat/remaining-ui-1`)

أفاتار واحد لأفراد العيلة (`shared/worlds/presentation/roster_avatar.dart`) في الرئيسية والعقل والمهام والأبناء والشات، و«آخر ظهور» بتلف سطرين. صفحة الشيف: الوصفات الأول ومشهد المطبخ أصغر بعدها. `AmazonNamedBuys` جنب النواقص (مخزون العيلة، العاجل في الرئيسية، موجز النهارده، قايمة «جنبك»)، **والأدوية من غير لينك شرا**. دعوة زادو للعب: مرة في اليوم، مش من ١١ بالليل لـ٧، ومقفولة مع قفل النداءات؛ **إيقاف الحارس لنداء `pet_call` سيرفر بس ومش مقري في التطبيق**. تست ملفات مستهدفة بس، **ماتفحصش على جهاز ولا لقطات.**

## ملاحظات لقطات المحاكي (٢٠٢٦-١٢-٠٣، `fix/emulator-findings`)

- أسماء الأيام القصيرة تحت أعمدة «سلوكك في الصرف»؛ جدول المدرسة بيقول «ماقدرتش أحمّل» مع إعادة.
- الشل بيشيل `padding.top` تحت الهيدر (كان فيه شريط فاضي في «فلوسي» و«بيتي»).
- `ZadWorldScaffold.headerAction`: زرار طوارئ العيلة بقى جنب العنوان وبيتسكرل معاه (مش عايم فوق الكروت).
- زرار «أماكني» بيتنحّى وقت القراية زي باقي الزراير العايمة.
- القراءات بتقف بعد `kScreenReadTimeout` (١٢ث) وبتعرض «ماقدرتش أحمّل»؛ الذاكرة وبستان التسبيح مابيقولوش «مفيش» لقراية فشلت.
- لعبة الكورة: كور بس (التنس كان مضرب).
- **متفحصش على جهاز ولا لقطات جديدة** (widget tests بس).
- من تشغيل `47230690982`: أيام التغطية كانت ١١٩ بدل ١٢٠؛ ورقة الرصيد مابتقولش «ماوصلش للسيرفر» غير لو فيه كتابة مستنية؛ الجولة مابتدورش على المفتاح السنوي في مصر، وحسابها بقى فاضي بعد الرحلات.
