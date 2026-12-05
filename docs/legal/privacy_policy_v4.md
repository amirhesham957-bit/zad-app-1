# Zad Privacy Policy

**Version 4.0. Last updated: December 5, 2026.**
Developer: AstraLabs. Contact: astralabs.supp@gmail.com

Zad is a household money and home assistant. This policy explains what Zad collects, why, who
processes it, and how you control it. It replaces version 3.1.

## 1. What we collect

**What you enter.** Your account (email or sign-in provider), country and currency, salary day,
budgets, expenses and income, obligations and debts, pantry items, shopping lists, pharmacy items
and dose times, appointments, subscriptions, documents you choose to scan, family chat messages,
family tasks, and what you write or say to Zad's assistant.

**What you allow through permissions** (each is optional and asked for when you first use the
feature):

- **Notification access.** Android lets Zad see the notifications on your phone, even when the app
  is closed. Zad takes the text only from: your SMS app, a list of banking and wallet apps it knows,
  and the other apps you choose on the "What does Zad read?" screen (all off until you switch them
  on). Chat apps such as WhatsApp and Telegram cannot be chosen and are never read, and nothing is
  read on a child's account. For an app that is not read, only its name is kept, on your phone, to
  offer it to you. From the Absher app only the type of notice and its date are kept, never ID
  numbers, plates or codes (an Absher SMS is read like any other SMS). The purpose is to record
  purchases and remind you. Bank messages usually reach your phone inside your messaging
  app's notification. A notification Zad cannot classify on the phone is sent to our
  server to be classified, and is kept only if it is a transaction. Zad never asks for bank
  logins, PINs, CVV codes or one-time passwords, and ignores OTP messages. Full card numbers are masked
  before storage (see section 3).
- **Booking, travel and document notices (separate switches, off until you turn them on).** If you
  turn them on, Zad can also read a doctor-booking notice (to add an appointment), a flight notice
  (to add a trip) and a government-service notice such as Absher (to add a document due date). Each
  has its own switch. Zad keeps only the extracted fields (date, time, place) and deletes the raw
  notification text right after extraction. These notices are never shared with advertisers, are
  never used to choose or target ads, and never reach Google AdMob.
- **Location.** Asked only after an in-app explanation that you accept or decline. While the app is
  open: a reading when you open nearby shops or tap a button that needs your location. A point rounded
  to about 100 m is sent to our server, kept as your last location (never for a child account), and sent to map and weather
  services (Google Places, LocationIQ, OpenStreetMap, Open-Meteo). A place you save for a child is
  stored at the exact point and sent to the child's phone. **In the background, even when the app is
  closed**, only if you turn on street alerts or agree to a family member's places: the phone watches
  those areas, and our server receives the shop you pass, the times you left and returned home, an
  approximate point when shops are looked up, or the "entered" and "left" events for a family place.
  You can turn it off in Zad or in Android settings at any time.
  When you return from an outing, Zad also keeps, for up to 90 days and only for you, when you left and came back, what you spent in between and the shop names; you can delete any of them.
- **Camera and photos.** Used for scanning receipts, pantry items, medicines, documents and
  bank statements that you choose to photograph.
- **Microphone.** Used only while you hold the voice button to speak to Zad.
- **Notifications, exact alarms, battery optimisation exemption.** Used for reminders (doses,
  appointments, bills) and to keep bank-message reading working in the background.

**Collected automatically.** Device model, Android version, app version, crash reports and
diagnostics, approximate usage of features, and your IP address. Crash reports are sent without
personal data or screenshots.

**Advertising data.** On the free plan, Google AdMob collects the advertising ID and device data to
show and measure ads (see section 6).

## 2. Health-related data

Zad is a household organiser, not a medical service.

- **Pharmacy list:** medicine name, active ingredient, category, dosage, quantity and unit, doses per
  day, dose times, expiry date, price, who it is for, and whether you marked it private.
- **Dose records:** when a dose was due and whether and when it was taken.
- **Medicine photos:** a photo of a box you scan is sent to an AI service to read it.
- **Blood glucose and insulin:** Off until you turn it on. Zad stores the readings you enter, insulin doses, meter photos you take, and the limits you give from your doctor, and builds patterns and a report from them. Only people you name can see them, and an alert sent to them about a dangerous reading carries no numbers. It is not a medical device and gives no diagnosis or dosing advice.
- **Appointments:** including medical ones you add, or read from a booking notice if you turned that
  switch on.
- **Sleep window:** usual bedtime and wake time estimated from when the screen is locked and unlocked.
  Off unless you turn it on in Zad, after an explanation you accept; turning it off clears what was learned. The screen times stay on your phone; only the bedtime,
  wake time and number of nights are sent.
- **What you tell the assistant:** health details you say, type or photograph may be kept in your chat
  and the assistant's memory of your household.

**Why:** dose reminders, running-low and expiry alerts, appointment reminders, answering you.
**Who can see it:** you; other adults in your family can see your medicines unless you mark one
private; a family member you allow to follow your medicines.
**Who processes it:** Supabase; the AI services below (can include medicine names, doses and dose
times); the voice service for spoken replies; search services receive a medicine's name and your
country when you ask its price; Telegram if you link it. Zad does not put health records in its ad
requests.

### Pharmacy radar

- **Finding pharmacies.** The point rounded to about 100 m and the local day and time are sent to our
  server, which asks OpenStreetMap, LocationIQ and, within a daily limit, Google Places for pharmacies,
  phone numbers and opening hours. From Google's answer we keep nothing but the place identifier. If
  you ask Zad to search web pages, the medicine name and city are sent to the search services we use,
  without your identity.
- **Helping others find medicine (separate switch, off until you turn it on; never for a child
  account).** What is shared: a medicine name from a pharmacy receipt or from "I found the medicine",
  the pharmacy, the city and the week; "I found it open"; and, if street alerts are on, that someone
  reached a pharmacy. No name, account, price, photo or time of day is stored with it. It appears to
  others after a few days and is deleted after about 12 weeks. Psychiatric, addiction, sexually
  transmitted disease, fertility, contraception and abortion medicines are excluded by a list of names,
  and medicines you marked private are excluded. Turning the switch off stops new signals; signals
  already shared are anonymous and cannot be traced back or removed per person. To limit abuse we keep a
  weekly count of how many signals your account sent, without what or where.
- Zad never states that a medicine is in stock and never suggests a substitute.

**Fasting hours.** While you use fasting mode, or during Ramadan once the prayer screen is set up, your phone sends our server the daily start and end time of the fast (rounded) and the last day it applies, so non-urgent alerts wait until Maghrib. No position is sent with it, and a child account sends nothing.


### The private space and cycle tracking («حاجتي أنا»)

An adult can turn on a private space inside the app: private notes, a list of their own things, their
own spending, and a menstrual cycle log (start and end days and symptoms). The cycle log is
**reproductive health data**. It is optional, and it does not exist for child accounts or in kids mode.

- **Encrypted on your phone.** Each entry is encrypted on the phone before it is sent, with a key made
  on that phone. We never receive the key. Our server stores only the encrypted result and cannot read
  it, and neither can we. This statement is about what is inside this space only.
- **What the server can still see:** that the entries belong to your account, how many there are, their
  approximate size, and when they were created and changed.
- **Recovery key:** the app shows it so you can copy it and keep it. A new phone needs it. If you lose
  it and your phone, the entries cannot be recovered by anyone.
- **Not used elsewhere:** the entries are not shown to your family or its head, and do not go to the
  assistant, AI services, Telegram, shared lists, reports, crowd prices or ads. Spending written there
  is not added to the household budget.
- **Estimate and reminder:** the next period is estimated on your phone, as a range. It is not
  contraception, fertility planning or diagnosis. The optional supplies reminder is made on your phone
  and its text says nothing about what it is for.
- **Control:** delete an entry or the whole space in the app at any time. Account deletion erases it.
  A data export includes these entries only in their encrypted form.

## 3. Financial data

- **Money records:** income and expenses (amount, title, category, merchant, bank or wallet name,
  currency, date), budgets and limits, salary day, savings goals and funds, debts, bills, instalments
  and subscriptions.
- **Bank and payment notifications** (only with notification access): title and text of the
  notifications treated as bank or payment messages, stored after masking IBANs, full card numbers,
  phone numbers, email addresses and long numbers. The last four digits of a card may be kept.
- **Receipts and statements:** a photo or file you choose is sent to an AI service to read its lines.
- **Purchases in Zad:** Google Play subscription and purchase records; Zad never receives your card
  number from Google Play.

Zad does not connect to your bank account.
**Why:** to record and categorise spending, warn about limits and due dates, answer money questions.
**Who can see it:** you, and family members only for what you share or allow.
**Who processes it:** Supabase; Google Play (purchases); the AI services below (can include amounts,
merchants, bank names, balances, debts and the text of a bank message the phone could not read);
Telegram if you link it. Zad does not put financial records in its ad requests, and does not sell them.

**AI services.** Google Gemini API (chat, photos, documents, voice). If it is unavailable, text and
speech-to-text may go to Groq. Spoken replies may be generated by Gemini or Microsoft Azure Speech.
Photos and files are not sent to Groq.

## 4. How we use it

To run the features you use; to record and categorise your spending; to remind you; to answer you
through the assistant; to keep your family's shared data in sync; to prevent abuse and enforce
usage limits; to fix crashes; to process purchases; and, on the free plan, to show ads. We do not
sell your personal data.

You can switch off sharing the prices you report and your shopping-list items with other households in
Settings, under Privacy; once it is off, they stop counting in the shared price figures from the next
update, and nothing already stored is deleted.

## 5. Who processes your data

| Service | What it does | What it receives |
|---|---|---|
| **Supabase** | Hosting, database, sign-in, server functions | All account data, stored with per-user access rules |
| **Google Gemini API** | Main AI: chat answers, receipt and document reading, bank-message classification, voice | The text, image or audio needed for the request you made |
| **Groq** | Backup AI when Gemini is unavailable; speech-to-text | The text or audio needed for that request |
| **Microsoft Azure Speech** | Backup voice for spoken replies | The reply text to be spoken |
| **Google AdMob** | Ads on the free plan | Advertising ID, device and usage data, approximate location from IP |
| **Google Play Billing** | Subscriptions and purchases | Purchase details; Zad never sees your card |
| **Firebase Cloud Messaging** | Push notifications | A device token |
| **Sentry** | Crash reporting | Crash data, device and app version, no personal data |
| **Google Places, LocationIQ, OpenStreetMap** | Nearby shops, and your city's name | An approximate location |
| **Open-Meteo** | Weather | An approximate location or city |
| **Tavily, Microsoft Bing, Google Custom Search** | Finding prices, offers and recipes | Product, store and city names. Never your identity |
| **Telegram** | Only if you link Zad's Telegram bot | The messages, photos and voice notes you send the bot, under Telegram's own policy |
| **Amazon Associates and other affiliate programs** | Product suggestions | Nothing from your account. Amazon sees you only if you open its link. Zad keeps a record of the product links you open. |

**About the Gemini API.** Zad sends your requests to Google's Gemini API on a paid (billed) project. Under Google's terms for paid services, Google does not use that content to improve its products, and keeps it for a limited period to detect abuse. Zad sends only what each request needs. See Google's Gemini API terms for details.

Public content Zad reads to suggest recipes and offers (for example public TikTok, Instagram and
YouTube posts found through search) contains none of your data.

## 6. Ads

The free plan shows ads from Google AdMob: rewarded ads you choose to watch for extra messages,
voice or images, occasional full-screen ads at natural pauses, small banner and native ads (marked as
ads) between content on some screens, including while the assistant is working, and an occasional
app-open ad when you come back to the app. Paid plans show no ads. Child
accounts and kids mode show no ads at all. Where the law requires it, Google's consent form asks
for your choice before any ad. You can reset or delete your advertising ID in Android settings.

## 7. Family and children

Zad is for adults (18 and over). An adult can create a family and invite members. A parent may add
a **child member**, who signs in to their own account inside the family, and may also turn on
**kids mode** on their own phone, protected by a PIN.

For child members and in kids mode: no ads and no advertising ID. The child sees a reduced app
(tasks, savings challenges, family chat). A parent can view and delete a child's data.

**School zones** (optional): a parent can ask to be told when a child leaves a place the parent set,
such as school, during the hours the parent set. It works only after the **child agrees on their
own phone**. The child's phone shows a permanent notice while it is on, and either side can stop
it. Zad sends only "entered" and "left" events. It does not store the child's route or position, and the server keeps no last location for a child account.
Zad does not offer location tracking of any adult.

**Who is home** (optional, adults only, off by default): an adult can let their family see whether
they are "at home" or "out". The family head may save the home Wi-Fi once; Zad stores only a salted
hash of that access point. While the app is open, the phone compares the Wi-Fi it is on, or its own
location against the home it learned, **on the phone**; no location and no Wi-Fi name is sent. In
the background Zad only notices that the phone has no Wi-Fi at all, and the state becomes unknown.
A state older than about 14 hours is treated as unknown. It is used to show the family who is home
and to send an SOS or an unacknowledged glucose alert also to the right adult at home. Turning the
switch off erases the state.

## 8. Retention and deletion

Your data stays while your account is active. To delete your account: **Zad → My account → Delete
account**, or email astralabs.supp@gmail.com with the subject "Delete my account".

After a deletion request your account is closed at once and stops receiving messages. You have
**14 days** to restore it by signing in again. After 14 days, your account and the data linked to it are erased by a daily job. A
minimal record that a deletion happened (no amounts and no text) is kept for security. Backups are
overwritten within 30 days. Data that the law requires us to keep is kept only as long as required.

## 9. Security

Data is sent over encrypted connections. Each table on our server is protected by access rules so
that only you, and family members you share with, can read your data. Secret keys stay on the
server and never ship in the app.

## 10. Your rights

You can see and correct your data in the app, export it, withdraw any permission in Android
settings, unlink Telegram, and delete your account. For anything else, email
astralabs.supp@gmail.com. We answer within 30 days.

## 11. Changes

If this policy changes, we will update the effective date at the top of this page, and if the change is material we will let you know through the contact channels available to us or with an app update.
