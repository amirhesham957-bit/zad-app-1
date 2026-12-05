# Google Play: Data safety form answers

Package `com.aistudio.zad.wrtqvx`. Prepared 2026-12-03 from the code, re-checked against `main` on 2026-12-04. Paths are relative to the repo.
Answers marked (owner, 2026-12-04) were the owner's decision; they are not proven by code.

## Form-level answers

| Question | Answer | Proof |
|---|---|---|
| Collects or shares user data? | Yes | below |
| All collected data encrypted in transit? | Yes (owner, 2026-12-04): our endpoints are HTTPS and the manifest enables no cleartext; third-party SDK traffic not inspected | `zad_flutter/android/app/src/main/AndroidManifest.xml`, `zad_flutter/lib/shared/nearby/data/nearby_remote.dart` |
| Account creation | Email and password only (the app calls no other sign-in method) | `zad_flutter/lib/shared/auth/data/auth_gateway.dart` |
| Can users request deletion? | Yes: in app, or by email. URL `https://astralabshq.vercel.app/delete-account.html` (answered 200 on 2026-12-04) | `supabase/functions/delete-account/index.ts`, `supabase/migrations/20261108140000_account_deletion_grace_and_audit.sql`, `website/public/delete-account.html` |
| Independent security review | No (owner, 2026-12-04) | |

**"Shared" rule used here.** Google does not count transfers to service providers that process data for
us, or transfers the user starts or clearly agrees to, as "shared". Supabase, Gemini, Groq, Azure,
Google Places, LocationIQ, Open-Meteo, OpenStreetMap, Sentry, FCM, Telegram, Resend (support requests,
`supabase/functions/zad-support/email.ts`) and the web search services (Tavily, Bing, Google Custom Search,
Brave, `supabase/functions/zad-core-intelligence/index.ts`) are treated as that. The brain can be pointed at
another model provider by server settings (`ZAD_PROVIDER`, `supabase/functions/zad-brain/callModel.ts`).
Production (owner, 2026-12-04, secret values not inspected from the repo): Gemini and Groq keys only, both with
training on the data turned off, and no free OpenRouter model that stores data. Both are service providers on
those terms.
AdMob is declared as shared. Gemini is called with paid keys only (`ZAD_PAID_KEY_*`, confirmed set in
production by the owner, 2026-12-03), and there is no free-key fallback for customer data
(`supabase/functions/_shared/keyPool.ts`, `freeAfterPaidKeys`). If the paid keys are ever removed, the
free ones take over and this answer becomes wrong. Overpass (OpenStreetMap) is a public service with no contract; not counted as sharing because the user starts the nearby search (owner, 2026-12-04).

Deletion for every row: removed with the account after 14 days, except what is listed at the end.

## Data types

Purposes: AF app functionality, PE personalisation, AD advertising, AN analytics, FR fraud/security,
AM account management.

| Data type | Collected | Shared | Optional | Purpose | Proof |
|---|---|---|---|---|---|
| Approximate location | Yes (about 100 m point, kept as last location) | No (see rule) | Optional | AF, PE | `zad_flutter/lib/features/nearby/application/nearby_controller.dart`, `zad_flutter/lib/shared/places/data/place_server.dart`, `supabase/functions/zad-core-intelligence/index.ts` (`nearby_pois`), `supabase/functions/zad-brain/weather.ts` |
| Approximate location from IP (AdMob) | Yes (SDK behaviour, owner, 2026-12-04) | Yes | Required on free plan | AD, AN, FR | `zad_flutter/lib/shared/ads/` |
| Precise location | Yes: a place saved for a child is stored at the exact fix; background geofences use fine location | No | Optional | AF | `zad_flutter/lib/features/family/presentation/family_follow.dart`, `zad_flutter/packages/zad_geofence/` |
| App activity from places: outings (time left and came back, spending and shop names in between; recorded only with street alerts on, kept up to 90 days, the user can delete any) | Yes | No | Optional, off by default | AF, PE | table `zad_place_visits` (`supabase/migrations/20260914006000_place_visits.sql`), `place_event` in `supabase/functions/zad-brain/index.ts` |
| Name | Yes (display and member names) | No | Optional (sign-up works without it) | AF, AM | `zad_flutter/lib/shared/auth/data/auth_gateway.dart` |
| Email address | Yes | No | Required | AM | same |
| User IDs | Yes | No | Required | AF, AM | same |
| Other personal info (birth year of household members, country, dialect) | Yes | No | Required (country is needed to sign up) | AF, PE | table `zad_household_members`, `zad_users` |
| Purchase history | Yes (Play purchases and the user's spending records) | No | Optional | AF, AM | `supabase/functions/verify-purchase/index.ts`, `zad_flutter/lib/core/data/commit_my_intent.dart` |
| Other financial info (income, debts, bills, balances, bank names, card last 4) | Yes | No (see rule) | Optional | AF, PE | tables `zad_transactions`, `zad_debts`, `zad_obligations`, `zad_transaction_proposals`; `supabase/functions/zad-brain/notificationIngest.ts` |
| Health info (medicines for the user and relatives, doses, prescription and medicine-box photos, medical appointments, health details told to the assistant such as allergies; blood glucose readings, insulin doses, meter photos and the doctor's limits) | Yes | No (see rule). Medicines are visible to family adults unless private; the user can also open them to a named person in a linked home, name a responsible adult for a relative, or switch on urgent-alert relay. Glucose data is off by default and seen only by people the patient names; a danger alert to them carries no numbers; meter photos and glucose chat go to paid model keys only (PR #984) | Optional | AF | tables `zad_pharmacy_items`, `zad_pharmacy_doses`, `zad_dose_log`, `zad_memory`; `analyze_medicine_image` and `analyze_document_image` in `supabase/functions/zad-core-intelligence/index.ts`; `supabase/migrations/20261128190000_visibility_matrix.sql`, `20261203180000_home_link_medicines.sql`, `20261203190000_urgent_relay_when_asleep.sql`, `20261204000000_relative_care.sql`, `20261215000000_glucose_tables.sql` |
| Health info: menstrual cycle log (reproductive health; period days and symptoms) in the private space, with its private notes, own things and own spending | Yes (declare it, although it is encrypted on the phone with a key the developer never receives and the server stores ciphertext only) | No | Optional, adults only | AF | `zad_flutter/lib/features/private_space/`, `supabase/migrations/20261224000000_private_space.sql` |
| Health/fitness: sleep window | Yes (bed and wake time; the phone works them out from screen on/off moments, which stay on the phone) | No | Optional, off by default | AF | `zad_flutter/lib/shared/sleep/application/sleep_sync.dart` |
| Other user data: home presence (at home / out, adults only, shared with the family only after the adult turns the switch on) and a salted hash of the home Wi-Fi access point; location itself is compared on the phone and not sent | Yes (state and hash) | No | Optional, off by default | AF | `zad_flutter/lib/shared/presence/`, tables `zad_home_presence`, `zad_family_wifi` |
| Personal info: religious beliefs (fasting hours: two clock times and a last day, sent while fasting mode or Ramadan prayer times are used, so non-urgent alerts wait for Maghrib) | Yes | No | Optional | AF | `zad_flutter/lib/shared/alerts/application/local_reminders.dart` (`_syncAlertHold`), `supabase/migrations/20261222000000_alert_hold.sql` |
| SMS or MMS / Other messages (title and text of bank, amount-carrying, shopping-offer and appointment / government / result / parcel notifications, read through notification access from the SMS app, a built-in list of banking apps and the apps the customer chooses (off by default; never chat apps, never on a child's account; Absher app: type and date only); a masked copy is kept until account deletion) | Yes: declare both SMS or MMS and Other messages (owner, 2026-12-04); no SMS permission is used | No (see rule) | Optional | AF | `zad_flutter/packages/zad_bank_listener/`, `supabase/functions/zad-brain/notificationIngest.ts`, `supabase/functions/zad-brain/redact.ts` |
| Other in-app messages (family chat, assistant chat) | Yes | No | Optional | AF, PE | table `chat_messages`, `supabase/functions/zad-brain/index.ts` |
| Photos | Yes (receipts, pantry, medicine boxes, prescriptions, school timetables, documents, avatar, chat images) | No (see rule) | Optional | AF | `supabase/functions/zad-core-intelligence/index.ts` (`analyze_*`), `zad_flutter/lib/shared/profile/application/profile_controller.dart` |
| Voice or sound recordings | Yes (push-to-talk; Telegram voice notes if linked). Sent for transcription and not stored by Zad: the phone deletes its temporary file and the AI log strips the audio. Do not mark it as processed ephemerally (owner, 2026-12-04) | No (see rule) | Optional | AF | `zad_flutter/lib/shared/chat/data/voice_recorder.dart`, `voice_agent` in `supabase/functions/zad-core-intelligence/index.ts`, `supabase/functions/zad-core-intelligence/redact.ts` |
| Files and docs (statements, chat files) | Yes | No | Optional | AF | `analyze_statement` in `zad-core-intelligence/index.ts`, `zad_flutter/lib/shared/family/data/family_life_remote.dart` |
| Calendar events | No (in-app appointments only; no calendar permission) | | | | manifest |
| Contacts | No (no permission) | | | | manifest |
| Web browsing history | No (owner, 2026-12-04) | | | | |
| App interactions | Yes | Yes (AdMob) | Required | AN, AD | `zad_flutter/lib/shared/session/product_events.dart` |
| In-app search history | Yes (product names looked up for prices, and shopping items with no catalogue match) | No (see rule) | Optional | AF | `zad_flutter/lib/shared/affiliate/application/affiliate_match_controller.dart` (`affiliate_catalog_requests`), `zad_flutter/lib/features/prices/application/live_market_controller.dart`, `agent_logs` in `supabase/functions/zad-core-intelligence/index.ts` |
| Other user content (pantry, shopping list, tasks, home and car maintenance, memory, support requests) | Yes | No (see rule) | Optional | AF, PE | `zad_flutter/lib/core/data/commit_my_intent.dart`, `supabase/migrations/20261204120000_car_maintenance.sql`, `zad_flutter/lib/features/support/data/support_tickets.dart` |
| Installed apps | Yes (owner, 2026-12-04): notification access exposes the posting app's package name, sent with bank notices. The phone also keeps the names of apps that posted and were not read, and checks which of a declared list (`<queries>`, no `QUERY_ALL_PACKAGES`) is installed, to offer them; those two lists are not sent | No | Optional | AF | `supabase/functions/zad-brain/notificationIngest.ts` (`package_name`) |
| Crash logs, diagnostics | Yes (Sentry, only if a DSN is built in; no PII, no screenshots; a crash log can also be sent with a support request) | No | Required | AN | `zad_flutter/lib/app/bootstrap.dart`, `zad_flutter/lib/features/support/data/support_tickets.dart` |
| Device or other IDs (FCM token, advertising ID) | Yes | Yes (advertising ID, AdMob) | Required (no ads on paid and child accounts) | AF, AD, FR | `zad_flutter/pubspec.yaml` (`firebase_messaging`, `google_mobile_ads`), `zad_flutter/lib/shared/ads/` |

## Pharmacy radar (item 51)

- **Approximate location**: the radar sends the same coarse point (about 100 m) to find pharmacies
  (`supabase/functions/zad-core-intelligence/pharmacyRadar.ts`). Already declared above.
- **Health info / In-app search history**: an optional medicine name typed in the radar; with web
  search ticked it goes with the city to the search services, without identity (service providers).
- **Shared signals** (`supabase/migrations/20261223000000_pharmacy_radar.sql`): off by default, separate
  consent, never for child accounts; medicine, pharmacy, city, week, with no user identifier, shown to
  other users after 3 to 6 days. The data cannot be linked to a person and the user agrees to it in the
  app, so under the "Shared" rule above it is not declared as shared. This reading of Google's
  anonymised-data and user-consent exceptions was not reviewed by the owner or a lawyer.
- The per-account weekly count (`zad_pharmacy_signal_rate`) and the consent row are deleted with the
  account and included in the data export. The signals have no person column, so deletion does not
  reach them; they expire after about 12 weeks.

## Kept after account deletion

Since `supabase/migrations/20261203080000_account_purge_complete.sql` (#931) the purge removes the budget row,
bandit / energy / goal-offer rows, support-access log, trash and (through `account-storage-purge`) the user's
files in `avatars` and `family-chat`. Kept by design (`supabase/functions/_schema/account_purge_test.ts`):
data the family still shares, `price_index` rows with the user set to null, `zad_deletion_audit` and
`zad_account_deletions`. Production check 2026-12-04: 3 deletions `purged` with no errors, 4 pending inside the 14 days. Storage files were not inspected.

## Other Play declarations (owner, Play Console > App content)

Option names read from Google's help pages on 2026-12-03.

- **Health apps declaration** (support.google.com/googleplay/android-developer/answer/14738291): tick
  *Medication and Treatment Management* (medicines, dose reminders), *Healthcare Services and Management*
  (medical appointments, owner 2026-12-04) and *Sleep Management* (opt-in sleep window). Not a medical device.
  With glucose follow-up, also tick the chronic or disease management category if the console offers one
  (exact name not verified).
  Do not tick Nutrition or Emergency categories (owner, 2026-12-04).
  With the private space, also tick the period tracking / reproductive health category (exact name not
  verified). Google's Data safety help has an exemption for end-to-end encrypted data; it was not
  re-read here, so the row above declares the data.
- **Health disclaimer**: non-device health apps must say so in the store description and remind users to
  consult a healthcare professional (answer/16679511). Both are in `docs/agent/PLAY_STORE_LISTING.md`.
- **Financial features declaration** (answer/13849271), required from every developer: Zad lends nothing,
  moves no money and holds none. It tracks spending and answers money questions, so tick *Other*
  (expense tracking) (owner, 2026-12-04); do not tick loan, wallet or banking options.
- **Background location** (answer/9799150): declare one feature only, with a video of 30 seconds or less
  showing the in-app disclosure and the system prompt. See `docs/agent/PLAY_CONSOLE_BACKGROUND_LOCATION.md`.
- **Account deletion URL** (answer/13327111): `https://astralabshq.vercel.app/delete-account.html`. It
  answered 200 on 2026-12-04.
- **Advertising ID**: declare yes (AdMob). **Ads**: yes.
- **Target audience**: **18+ only** (owner, 2026-12-04): the app is for adults managing a household, not aimed at
  children. Rule (owner, 2026-12-04): any account not in child mode is an adult. A child account is the rare case:
  a parent adds it and turns child mode on, and the child gets a limited page of their own. No legal review of
  that has been done.
