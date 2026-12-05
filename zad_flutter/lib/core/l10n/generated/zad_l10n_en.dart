// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'zad_l10n.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class ZadL10nEn extends ZadL10n {
  ZadL10nEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Zad';

  @override
  String get splashSlogan => 'Smart planning for a calm home';

  @override
  String get splashPrivacy => 'Your data privacy always comes first';

  @override
  String get settingsLanguageSection => 'Language';

  @override
  String get languageSystem => 'Same as phone';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageEnglishPreview =>
      'English is still being translated — many screens stay in Arabic until it is done.';

  @override
  String get languageTurkish => 'Türkçe';

  @override
  String get languageTurkishPreview =>
      'Turkish is still new — many screens stay in Arabic until it is done.';

  @override
  String get authTagline => 'Smart running for a calm home';

  @override
  String get authSignInTitle => 'Sign in';

  @override
  String get authSignInSubtitle => 'Enter your email and password';

  @override
  String get authEmail => 'Email';

  @override
  String get authPassword => 'Password';

  @override
  String get authTogglePassword => 'Show or hide password';

  @override
  String get authForgotPassword => 'Forgot your password?';

  @override
  String get authSignInButton => 'Sign in';

  @override
  String get authNoAccount => 'Don\'t have an account? ';

  @override
  String get authSignUpNow => 'Sign up now';

  @override
  String get authResetTitle => 'Reset password';

  @override
  String get authResetBody =>
      'Enter your email. We\'ll send you a link to reset your password.';

  @override
  String get authResetSent => 'Link sent!';

  @override
  String get authNewPasswordTitle => 'New password';

  @override
  String get authNewPasswordBody => 'Type the new password for your account.';

  @override
  String get authNewPasswordSave => 'Save';

  @override
  String get authNewPasswordDone => 'Your password was changed.';

  @override
  String get commonClose => 'Close';

  @override
  String get commonSend => 'Send';

  @override
  String get authTermsDecline => 'Decline';

  @override
  String get authTermsAccept => 'Agree and continue';

  @override
  String get authCountry => 'Country';

  @override
  String get authPickCountry => 'Choose your country';

  @override
  String get authSignUpTitle => 'Create account';

  @override
  String get authSignUpSubtitle => 'Enter your details to continue';

  @override
  String get authName => 'Your name';

  @override
  String get authNameHint => 'Sara Ahmed';

  @override
  String get authAgreeTo => 'I agree to ';

  @override
  String get authTermsLink => 'the terms and privacy policy';

  @override
  String get authSignUpDone => 'You\'re signed up! Taking you in…';

  @override
  String get authHaveAccount => 'Already have an account? ';

  @override
  String get authSignOut => 'Sign out';

  @override
  String get authSignOutTitle => 'Sign out?';

  @override
  String get authSignOutBody =>
      'You\'ll need to sign in again to reach your accounts.';

  @override
  String get commonWait => 'Wait';

  @override
  String get adInlineLabel => 'Ad';

  @override
  String get authSignOutConfirm => 'Sign out';

  @override
  String get authErrorInvalidCredentials => 'The email or password is wrong.';

  @override
  String get authErrorEmailTaken =>
      'This email already has an account. Try signing in with it, or reset the password.';

  @override
  String get authErrorWeakPassword =>
      'The password is too short — use at least 6 characters.';

  @override
  String get authErrorInvalidEmail => 'This email doesn\'t look right.';

  @override
  String get authErrorEmailNotConfirmed =>
      'You still need to confirm your email. Check your inbox for the link we sent.';

  @override
  String get authErrorRateLimited =>
      'Too many tries in a short time. Wait a little and try again.';

  @override
  String get authErrorSignupDisabled => 'Sign-up is closed right now.';

  @override
  String get authErrorUserBanned => 'This account is suspended.';

  @override
  String get authErrorOffline =>
      'No internet connection — signing in needs one.';

  @override
  String get authErrorServer =>
      'The service isn\'t answering right now. Try again in a bit.';

  @override
  String get authErrorUnknown => 'Something unexpected went wrong. Try again.';

  @override
  String authSignOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count changes haven\'t reached the server yet. If you sign out now they won\'t be sent. Better to wait until you\'re back online.',
      one: 'One change hasn\'t reached the server yet. If you sign out now it won\'t be sent. Better to wait until you\'re back online.',
    );
    return '$_temp0';
  }

  @override
  String get paywallBasicTitle => 'Basic';

  @override
  String get paywallBasicBadge => 'Best value';

  @override
  String get paywallBasicPerkNoAds => 'No ads at all';

  @override
  String get paywallBasicPerkAttempts =>
      '300 attempts a month (about 10 a day)';

  @override
  String get paywallBasicPerkPriority =>
      'Your place is kept at busy times, and Zad remembers your conversations longer';

  @override
  String get paywallBasicPerkTelegram =>
      'Photos and voice notes in the Telegram bot';

  @override
  String get paywallPlusTitle => 'Plus';

  @override
  String get paywallPlusBadge => 'Most popular';

  @override
  String get paywallAllBasicPerks => 'Everything in Basic';

  @override
  String get paywallPlusPerkAttempts =>
      '1,000 attempts a month (about 33 a day)';

  @override
  String get paywallPlusPerkDaily =>
      'Enough for receipt scans and a deep analysis every day';

  @override
  String get paywallFamilyTitle => 'Family';

  @override
  String get paywallFamilyBadge => 'Biggest allowance';

  @override
  String get paywallFamilyPerkAttempts =>
      '2,500 attempts a month (about 83 a day)';

  @override
  String get paywallFamilyPerkHeavy => 'For whoever leans on Zad most at home';

  @override
  String get paywallNoPlayTitle => 'Google Play isn\'t available';

  @override
  String get paywallNoPlayBody =>
      'Subscriptions go through Google Play. If Zad was installed from a file rather than the store, install it from Google Play and subscribe here.';

  @override
  String get paywallNotOnPlayTitle => 'This plan isn\'t in the store yet';

  @override
  String get paywallNotOnPlayBody =>
      'This plan isn\'t live on Google Play yet. Try again soon.';

  @override
  String get paywallFailedTitle => 'We couldn\'t open Google Play';

  @override
  String get paywallFailedBody =>
      'Something went wrong opening the payment. Check your connection and try again.';

  @override
  String get commonOk => 'OK';

  @override
  String get paywallTitle => 'Zad Premium (Zad VIP)';

  @override
  String get paywallHeadline => 'Choose the Zad plan that fits your family';

  @override
  String get paywallSubhead =>
      'No ads, more attempts, a place kept at busy times — paid through the official Google Play store.';

  @override
  String get paywallSafePayment => 'Safe, secure payment';

  @override
  String get paywallBillingNote =>
      'Payment and renewal go securely through your Google Play account, and you can cancel any time from the store.';

  @override
  String get paywallStayFree => 'Or stay on the free plan';

  @override
  String get paywallFreeTerms =>
      'Every 2 hours: 20 messages, 3 voice questions and 2 images, and logging expenses is always free. A deep analysis costs 3 messages.';

  @override
  String get paywallFromPlay => 'From Google Play';

  @override
  String get paywallAutoRenew => 'Monthly, renews automatically';

  @override
  String paywallSubscribeTo(String plan) {
    return 'Subscribe to $plan on Google Play';
  }

  @override
  String paywallAttemptsPerMonth(int count) {
    return '$count attempts a month';
  }

  @override
  String get paywallPeriodMonthly => 'Monthly';

  @override
  String get paywallPeriodYearly => 'Yearly';

  @override
  String get paywallAutoRenewYearly => 'Yearly, renews automatically';

  @override
  String paywallPricePerYear(String price) {
    return '$price a year';
  }

  @override
  String paywallPricePerMonth(String price) {
    return '$price a month';
  }

  @override
  String paywallStatePlan(String plan) {
    return 'Your plan now: $plan';
  }

  @override
  String get paywallStateInvite => 'Pick the plan that fits your home';

  @override
  String get navHome => 'Home';

  @override
  String get navMoney => 'My money';

  @override
  String get navHomeStock => 'My home';

  @override
  String get navMore => 'More';

  @override
  String get navFamily => 'Family';

  @override
  String get navMyFamily => 'My family';

  @override
  String get navVoiceAssistant => 'Zad — voice assistant';

  @override
  String get navCamera => 'Photograph receipts and products';

  @override
  String get pulseOneSaved => 'one thing saved';

  @override
  String get pulseTwoSaved => 'two things saved';

  @override
  String pulseFewSaved(int n) {
    return '$n things saved';
  }

  @override
  String pulseManySaved(int n) {
    return '$n things saved';
  }

  @override
  String pulseOffline(String what) {
    return 'No internet — $what, sent as soon as you\'re back online';
  }

  @override
  String get pulseThinking => 'Zad is thinking…';

  @override
  String get pulseSyncing => 'Syncing…';

  @override
  String get authPreparingAccount => 'Getting your account ready…';

  @override
  String get shareTooLarge =>
      'The file is too big for Zad to read in one go — send a smaller one';

  @override
  String get shareUnsupported =>
      'Zad reads text, pictures, PDF and CSV files only';

  @override
  String get shareUnreadable =>
      'I couldn\'t open what was shared — try sending it again';

  @override
  String get shareWhatImage => 'What is this picture?';

  @override
  String get shareWhatImageHint =>
      'Zad will read it and show you what it found before saving anything';

  @override
  String get shareReceipt => 'A shopping receipt';

  @override
  String get shareStatement => 'A bank statement';

  @override
  String get drawerCompanion => 'Zad companion';

  @override
  String get drawerBrain => 'Zad\'s brain';

  @override
  String get drawerAppointments => 'My appointments';

  @override
  String get drawerPlaces => 'My places';

  @override
  String get drawerObligations => 'My commitments';

  @override
  String get drawerPlans => 'Zad\'s monthly plans';

  @override
  String get drawerShopping => 'Shopping list';

  @override
  String get drawerPharmacy => 'Family pharmacy';

  @override
  String get drawerMaintenance => 'Home maintenance';

  @override
  String get drawerDocuments => 'My documents';

  @override
  String get drawerNearby => 'Deals and shops nearby';

  @override
  String get drawerTips => 'Zad\'s tips';

  @override
  String get drawerTasbiha => 'Tasbiha';

  @override
  String get drawerNotifications => 'Notifications';

  @override
  String get drawerAccount => 'My account';

  @override
  String get drawerGroupZad => 'Zad';

  @override
  String get drawerGroupMoney => 'Money';

  @override
  String get drawerGroupHome => 'Home and family';

  @override
  String get drawerAllFeatures => 'All features';

  @override
  String get placesOrbitHome => 'Home';

  @override
  String get placesOrbitCaption =>
      'Closest to home means you go most often, not the real distance.';

  @override
  String placesHabitVisits(int count) {
    return '$count visits';
  }

  @override
  String placesHabitVisitsOn(int count, String day) {
    return '$count visits · usually $day';
  }

  @override
  String placesOrbitNode(String name, int count) {
    return '$name, $count visits';
  }

  @override
  String get memoryGraphResetView => 'Put the graph back';

  @override
  String get drawerGroupMore => 'More';

  @override
  String get drawerKidsMode => 'Kids mode';

  @override
  String get drawerFullMode => 'Full mode';

  @override
  String get shellOpenProfile => 'Tap to see your profile';

  @override
  String get shellZadUser => 'Zad user';

  @override
  String get shellHello => 'Welcome';

  @override
  String shellHelloName(String name) {
    return 'Hello, $name';
  }

  @override
  String shellCompanionTag(String name, int level) {
    return '$name · level $level';
  }

  @override
  String widgetSeasonTomorrow(String name) {
    return '$name is tomorrow';
  }

  @override
  String widgetSeasonTwoDays(String name) {
    return 'Two days to $name';
  }

  @override
  String widgetSeasonDays(int n, String name) {
    return '$n days to $name';
  }

  @override
  String homeFxExcluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count transactions left out of the total — their currency has no exchange rate',
      one: 'One transaction left out of the total — its currency has no exchange rate',
    );
    return '$_temp0';
  }

  @override
  String get homeBankListening =>
      'Listening to bank messages and updating your balance';

  @override
  String get homeBankStopped =>
      'Listening to bank messages stopped — tap to fix';

  @override
  String get homeBirthday => 'Happy birthday!';

  @override
  String homeBirthdayName(String who) {
    return 'Happy birthday, $who!';
  }

  @override
  String get homeBirthdayWish =>
      'Zad wishes you a lovely year full of good things and peace of mind.';

  @override
  String get homeBirthdayThanks => 'Thank you, Zad';

  @override
  String get commonHide => 'Hide';

  @override
  String homeStoriesLabel(String name) {
    return 'Zad\'s stories: $name';
  }

  @override
  String get homeStories => 'Zad\'s stories';

  @override
  String get homeCloseDay => 'Close your day';

  @override
  String get homeCloseDayHint =>
      'Ten seconds: did you pay cash for anything today? And your companion gets dinner';

  @override
  String get coverageBlind => 'I can\'t see any spending this cycle yet';

  @override
  String get coverageBlindHint =>
      'Close your day or link your bank so I can see';

  @override
  String get coverageFull => 'I can see nearly all your spending';

  @override
  String get coverageFullHint => 'Keep it up — the numbers above are real';

  @override
  String coveragePartial(String share) {
    return 'I can see about $share of your spending';
  }

  @override
  String get coveragePartialHint =>
      'Close your day or link your bank so I can see more';

  @override
  String get briefTitle => 'Zad\'s brief for today';

  @override
  String get briefAllGood => 'All good — nothing urgent today.';

  @override
  String get briefAskZad => 'Ask Zad anything';

  @override
  String get glanceStockTitle => 'Stock health and shortages';

  @override
  String get glanceStockSubtitle =>
      'Watching spoilage and what you really need';

  @override
  String get glanceOpenStock => 'Open the pantry →';

  @override
  String get glanceStockHealth => 'Pantry health';

  @override
  String glanceStockPercent(int percent) {
    return '$percent% stocked';
  }

  @override
  String get glanceStockEmpty => 'The pantry is empty';

  @override
  String get glanceStockEmptyHint =>
      'Photograph a supermarket receipt or add your items, and Zad tells you what\'s running out before you need it';

  @override
  String glanceLowCount(int count) {
    return '$count running low';
  }

  @override
  String get glanceExpired => 'Expired';

  @override
  String glanceDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days left',
      one: '1 day left',
    );
    return '$_temp0';
  }

  @override
  String glanceQtyLeft(String qty) {
    return '$qty left';
  }

  @override
  String get glanceRunningOut => 'Running out';

  @override
  String get glanceAddToCart => 'Add to the list';

  @override
  String get glancePharmacyEmptyLabel => 'No medicines yet';

  @override
  String glanceAdherence(int percent, String verdict) {
    return 'Doses taken: $percent% • $verdict';
  }

  @override
  String get glanceAdherenceGood => 'on track';

  @override
  String get glanceAdherenceLow => 'needs attention';

  @override
  String glanceActiveMedicines(int count) {
    return '$count active medicines • still gathering how doses go';
  }

  @override
  String get glancePharmacyTitle => 'Family pharmacy and doses';

  @override
  String get glanceOpenPharmacy => 'Open the pharmacy →';

  @override
  String get glancePharmacyEmpty => 'The pharmacy is empty';

  @override
  String get glancePharmacyEmptyHint =>
      'Photograph a medicine strip or add it by hand, and Zad reminds you of doses and warns you before it runs out';

  @override
  String get glanceNextDose => 'Next dose';

  @override
  String get glanceTookDose => 'I took it';

  @override
  String glanceDosesPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doses a day',
      one: '1 dose a day',
    );
    return '$_temp0';
  }

  @override
  String get glanceSubsTitle => 'Monthly subscriptions';

  @override
  String get glanceSubsNone => 'No subscriptions yet';

  @override
  String glanceSubsTotal(String amount) {
    return 'Monthly total: $amount';
  }

  @override
  String get glanceSeeAll => 'See all →';

  @override
  String get glanceSubsEmpty => 'No subscriptions yet';

  @override
  String get glanceSubsEmptyHint =>
      'Add your monthly subscriptions so Zad counts them in what\'s available and reminds you of renewals';

  @override
  String glanceNextRenewal(String title) {
    return 'Next renewal: $title';
  }

  @override
  String glanceInstalment(String amount) {
    return 'Payment: $amount';
  }

  @override
  String groceryWhatToAdd(String shop, String amount) {
    return 'You bought from $shop for $amount — what goes in the pantry?';
  }

  @override
  String get groceryOtherItem => 'Another item\'s name…';

  @override
  String get commonAdd => 'Add';

  @override
  String groceryAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Added $count items',
      one: 'Added 1 item',
    );
    return '$_temp0';
  }

  @override
  String get commonDone => 'Done';

  @override
  String get activationTitle => 'Set Zad up for your home';

  @override
  String get activationSubtitle =>
      'Four steps that make the balance, alerts and forecasts useful from day one';

  @override
  String activationProgress(int done, int total) {
    return '$done of $total';
  }

  @override
  String get activationBalance => 'Set your starting balance';

  @override
  String get activationBalanceHint =>
      'Enter what you have now so Zad tracks money in and out accurately';

  @override
  String get activationBank => 'Turn on bank notification reading';

  @override
  String get activationBankHint =>
      'Let Zad pick up transactions and show them for you to confirm';

  @override
  String get activationFirstItem => 'Add your first home item';

  @override
  String get activationFirstItemHint =>
      'Start with something you buy often so Zad learns how fast you use it';

  @override
  String get activationGoal => 'Set your home\'s first goal';

  @override
  String get activationGoalHint => 'Zad follows it with you every week';

  @override
  String get activationAllSet =>
      'All set! Try telling Zad \"spent 50 on groceries\" by voice or in the Telegram bot — it asks you to confirm and records it.';

  @override
  String get commonOpen => 'Open';

  @override
  String get amazonOutOfStock => 'Out of your pantry';

  @override
  String get amazonRunningLow => 'Running low';

  @override
  String get amazonOnList => 'On your shopping list';

  @override
  String get amazonSuggestion => 'A suggestion for your home';

  @override
  String get amazonShop => 'Shop on Amazon';

  @override
  String get amazonApproxPrice => 'Approximate price';

  @override
  String get amazonUpdatedToday => 'Updated today';

  @override
  String amazonPriceAge(int days) {
    return 'Price from $days days ago';
  }

  @override
  String get amazonName => 'Amazon';

  @override
  String get amazonDisclosure =>
      'Affiliate link — Zad earns a commission at no extra cost to you';

  @override
  String get amazonOut => 'Ran out';

  @override
  String get amazonLow => 'Running low';

  @override
  String get amazonNoNeeds => 'Add what you\'re missing, or see today\'s deals';

  @override
  String amazonOneNeed(String name) {
    return 'You\'re out of $name — order it from Amazon';
  }

  @override
  String amazonManyNeeds(int count) {
    return 'You\'re missing $count things — order each with a tap';
  }

  @override
  String get amazonSuggest => 'Suggestion';

  @override
  String get amazonDeals => 'Deals';

  @override
  String get amazonOrder => 'Order it';

  @override
  String get amazonBuyChip => 'From Amazon';

  @override
  String amazonBuyChipLabel(String name) {
    return 'Order $name from Amazon';
  }

  @override
  String get amazonChipsNote => 'Amazon links · Zad may earn a commission';

  @override
  String get homeOffline => 'No internet connection';

  @override
  String get homeOfflineHint =>
      'Your data is saved on the phone and syncs as soon as you\'re back online';

  @override
  String get homeTalkToZad => 'Talk to Zad';

  @override
  String homeHello(String name) {
    return 'Hello, $name!';
  }

  @override
  String get homeBrainActive => 'Zad\'s brain is on';

  @override
  String get homeScanPantry => 'Scan the pantry';

  @override
  String get homeRecent => 'Recent transactions';

  @override
  String get commonSeeAll => 'See all';

  @override
  String get homeRecentEmpty => 'Your bank transactions will show here';

  @override
  String get homeAllTransactions => 'All transactions';

  @override
  String get dayToday => 'Today';

  @override
  String get dayYesterday => 'Yesterday';

  @override
  String dayAgo(int days) {
    return '$days days ago';
  }

  @override
  String get homeServerDown => 'I couldn\'t reach the server';

  @override
  String get homePreparing => 'Getting your budget ready';

  @override
  String get homeServerDownHint =>
      'We\'ll try again on our own. You can pull the screen down now.';

  @override
  String get homePreparingHint => 'One second and everything will be here.';

  @override
  String checkInFinished(String item) {
    return 'Is the $item finished?';
  }

  @override
  String get checkInHint => 'By how fast you use it, it should be nearly gone';

  @override
  String get checkInDone => 'Finished';

  @override
  String get checkInNotYet => 'Not yet';

  @override
  String get metricsSafeDaily => 'Safe daily spend';

  @override
  String get metricsToMonthEnd => 'To the end of the month';

  @override
  String get metricsToPayday => 'To payday';

  @override
  String metricsDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get commonNotNow => 'Not now';

  @override
  String get quietRestoreFailed =>
      'I couldn\'t bring the alerts back. Try again.';

  @override
  String get quietRestore => 'Bring the alerts back';

  @override
  String metricsPaydayOn(int day, String month) {
    return '$month $day';
  }

  @override
  String get sectionPantry => 'Pantry';

  @override
  String get sectionBudget => 'Budget';

  @override
  String get sectionSubscriptions => 'Subscriptions';

  @override
  String get sectionStatement => 'Import a statement';

  @override
  String get sectionPlans => 'Zad\'s smart monthly plans';

  @override
  String sectionWithBadge(String name, int count) {
    return '$name, $count';
  }

  @override
  String get sectionsFewer => 'Fewer sections';

  @override
  String sectionsAll(int count) {
    return 'All sections ($count)';
  }

  @override
  String get tasbihaGarden => 'The tasbih garden';

  @override
  String tasbihaProgress(int clicks, int target) {
    return '$clicks of $target tasbih';
  }

  @override
  String travelSwitch(String country, String currency) {
    return 'Looks like you\'re in $country — switch to $currency?';
  }

  @override
  String get travelSwitchButton => 'Switch';

  @override
  String get commonDismiss => 'Dismiss';

  @override
  String recipeAskSpoil(String items) {
    return 'Suggest recipes with $items before they spoil';
  }

  @override
  String recipeAskRunOut(String items) {
    return 'Suggest recipes with $items before they run out';
  }

  @override
  String get listSeparator => ', ';

  @override
  String recipeStagnant(String names) {
    return 'You\'ve had $names a while and haven\'t used it';
  }

  @override
  String recipeRunningOut(String names) {
    return 'Your $names will run out soon';
  }

  @override
  String get recipeStagnantHint => 'Recipes to use it before it spoils';

  @override
  String get recipeRunningOutHint => 'Recipes with it before it goes to waste';

  @override
  String get recipeOpenChat => 'Tap for more in Zad\'s chat →';

  @override
  String get profileSaveFailed => 'We couldn\'t save your profile — try again';

  @override
  String get whoTitle => 'Introduce yourself';

  @override
  String get whoBody =>
      'Your name, how you\'d like to be addressed, your work and payday — so I talk to you right and remember you.';

  @override
  String get whoGo => 'Let\'s get acquainted';

  @override
  String get commonLater => 'Later';

  @override
  String monthName(String month) {
    String _temp0 = intl.Intl.selectLogic(month, {
      'm1': 'January',
      'm2': 'February',
      'm3': 'March',
      'm4': 'April',
      'm5': 'May',
      'm6': 'June',
      'm7': 'July',
      'm8': 'August',
      'm9': 'September',
      'm10': 'October',
      'm11': 'November',
      'm12': 'December',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get chatVoiceUnavailable =>
      'Voice isn\'t available right now — the reply is written in front of you';

  @override
  String get chatNewTooltip => 'Start a new conversation';

  @override
  String get chatNewTitle => 'Start a new conversation?';

  @override
  String get chatNewBody =>
      'The conversation so far is cleared from this phone. What Zad has learned about you stays as it is.';

  @override
  String get chatClear => 'Clear';

  @override
  String get chatWelcome =>
      'Welcome! I\'m Zad, your smart family assistant. How can I help you today?\nAsk me about recipes, check your fridge, or add what\'s missing to the shopping list!';

  @override
  String get chatBusy =>
      'The AI is a bit busy right now Try again in a moment.';

  @override
  String get chatUnexpected => 'Something unexpected went wrong.';

  @override
  String get chatResend => 'Didn\'t arrive — send it again';

  @override
  String get chatUndo => 'Undo';

  @override
  String get chatUndone => 'Undone';

  @override
  String get chatUndoFailed => 'Couldn\'t undo it, nothing changed';

  @override
  String get chatStopVoice => 'Stop the voice';

  @override
  String get chatListen => 'Hear the reply';

  @override
  String get chatReport => 'Report this reply';

  @override
  String get chatReportTitle => 'What\'s wrong with this reply?';

  @override
  String get chatReportOffensive => 'Offensive or inappropriate';

  @override
  String get chatReportWrong => 'Wrong or misleading';

  @override
  String get chatReportHarmful => 'Advice that could cause harm';

  @override
  String get chatReportOther => 'Something else';

  @override
  String get chatReportSent =>
      'Thanks — we got your report and will review this reply.';

  @override
  String get chatReportFailed => 'The report didn\'t go through — try again';

  @override
  String get chatWorldEyebrow => 'Ask anything';

  @override
  String get chatStateThinking => 'Thinking…';

  @override
  String get chatStateListening => 'Listening…';

  @override
  String get chatStateSpeaking => 'Speaking…';

  @override
  String get chatStateEmpty => 'I\'m listening';

  @override
  String chatStateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count messages',
      one: '1 message',
    );
    return '$_temp0';
  }

  @override
  String get chatThinking => 'Thinking…';

  @override
  String get chatChecking => 'Checking…';

  @override
  String get refillBack => 'Your attempts are back — send your message again';

  @override
  String refillDays(int days) {
    return 'Your attempts refill in $days days';
  }

  @override
  String get refillHour => 'an hour';

  @override
  String get refillTwoHours => 'two hours';

  @override
  String refillFewHours(int h) {
    return '$h hours';
  }

  @override
  String refillManyHours(int h) {
    return '$h hours';
  }

  @override
  String refillMinutes(int m) {
    return '$m minutes';
  }

  @override
  String get refillAnd => ' and ';

  @override
  String refillIn(String span) {
    return 'Your attempts refill in $span';
  }

  @override
  String get chatSubscribeFeature => 'Subscribe to turn this on';

  @override
  String get chatSubscribeMore => 'Subscribe for more attempts';

  @override
  String get chatNotDone => 'Not done yet.';

  @override
  String get chatDoIt => 'Do it';

  @override
  String get chatTranscribing => 'Turning speech into text…';

  @override
  String get chatHint => 'Write to Zad…';

  @override
  String get chatSend => 'Send';

  @override
  String get voiceTooShort =>
      'That was a quick tap — press, start talking, then stop.';

  @override
  String get voiceDenied =>
      'I need microphone permission. Open the app\'s settings and allow recording.';

  @override
  String get voiceFailed => 'I couldn\'t turn the speech into text. Try again.';

  @override
  String get subscribePulseTitle => 'Subscribe and keep Zad with you';

  @override
  String get subscribePulseBody =>
      'No ads, more attempts, and voice without a limit.';

  @override
  String get subscribePulseClose => 'Close';

  @override
  String get voiceOutToday =>
      'That\'s your voice questions (3 every 2 hours) — they come back on their own, or watch an ad for one more. Type your question, or subscribe to talk to Zad without a limit.';

  @override
  String get voiceRecord => 'Record voice';

  @override
  String get commonCancel => 'Cancel';

  @override
  String get voiceDone => 'Done';

  @override
  String chatEmergency(String trade) {
    return 'An emergency at home? Your $trade is one tap away.';
  }

  @override
  String get chatTechnicians => 'My technicians';

  @override
  String get intChatTitle => 'Chat with Zad';

  @override
  String get intChatSubtitle =>
      'Ask about your spending, your pantry, or anything';

  @override
  String get intChatHide => 'Hide the chat';

  @override
  String get intChatOpen => 'Open the chat';

  @override
  String get intPromptRecipe => 'Suggest a recipe from the fridge';

  @override
  String get intPromptSpending => 'Analyse my spending this month';

  @override
  String get intPromptShopping => 'What am I missing for shopping?';

  @override
  String get intPromptSave => 'How can I save more this month?';

  @override
  String get intPromptSubs => 'Find my subscriptions';

  @override
  String get intPromptHealthy => 'A quick healthy meal';

  @override
  String get intChatClear => 'Clear the chat';

  @override
  String get intChatClearBody =>
      'We\'ll clear every message in the chat with Zad\'s brain. Your money data and pantry aren\'t affected.';

  @override
  String get intChatEmpty => 'Ask Zad anything';

  @override
  String get intChatInputHint => 'Ask Zad about your fridge or your budget...';

  @override
  String get intChatListen => 'Listen';

  @override
  String intChatMemoryUsed(int count) {
    return 'Built on $count things Zad remembers about you';
  }

  @override
  String get meshThinking => 'The neural network is working...';

  @override
  String get meshFinance => 'Money agent connected';

  @override
  String get meshPantry => 'Kitchen and pantry agent connected';

  @override
  String get meshPharmacy => 'Pharmacy agent connected';

  @override
  String get meshFamily => 'Family agent connected';

  @override
  String get meshDefault => 'Zad\'s agent network';

  @override
  String get voiceChipSpending => 'Analyse my spending';

  @override
  String get voiceChipMeal => 'Suggest a meal';

  @override
  String get voiceChipLeft => 'How much is left in the budget?';

  @override
  String get voiceChipCoffee => 'I spent 50 on coffee';

  @override
  String get voiceSheetDenied =>
      'Give the app permission to use the microphone';

  @override
  String get voiceSheetFailed => 'Something went wrong recognising your voice';

  @override
  String get voiceSheetOutToday =>
      'That\'s your voice questions — 3 every 2 hours, back on their own';

  @override
  String get voiceOutOfAttempts =>
      'You\'re out of attempts — watch an ad and I\'ll transcribe your recording without you repeating it.';

  @override
  String get voiceSheetOutOfAttempts =>
      'You\'re out of attempts — watch an ad and I\'ll carry on';

  @override
  String get voiceSheetTooShort => 'I didn\'t hear anything clear — try again';

  @override
  String get voiceSheetBrainDown => 'I couldn\'t reach Zad\'s brain right now';

  @override
  String get voiceSpeaking => 'Zad is speaking…';

  @override
  String get voiceWriting => 'Writing down what you said…';

  @override
  String get voiceThinking => 'Thinking…';

  @override
  String get voicePreparing => 'Getting the voice ready…';

  @override
  String get voiceTitle => 'Zad\'s voice assistant';

  @override
  String voiceErrorRetry(String error) {
    return '$error\nTap the mic and try again';
  }

  @override
  String get voiceInterruptHint =>
      'Zad is speaking… talk any time to interrupt';

  @override
  String get voiceWorking =>
      'Zad\'s brain is thinking and doing what you asked…';

  @override
  String get voiceListening => 'Zad is listening — take your time';

  @override
  String get voiceTapMic => 'Tap the mic and talk to Zad';

  @override
  String get voiceHoldToTalk => 'Press and hold to talk';

  @override
  String get voiceReleaseToReply => 'I\'m listening… let go so I can answer';

  @override
  String get voicePressToInterrupt => 'Press and talk to interrupt me';

  @override
  String get voiceOrPick => 'Or pick a ready question:';

  @override
  String budgetSuggest(String amount) {
    return 'Zad suggests changing your budget to $amount, based on the last two months\' average';
  }

  @override
  String get commonApply => 'Apply';

  @override
  String get txFilterAll => 'All';

  @override
  String get txFilterExpenses => 'Expenses';

  @override
  String get txFilterIncome => 'Income';

  @override
  String get txFilterBank => 'Bank';

  @override
  String get budgetThisMonth => 'This month';

  @override
  String get budgetNoTransactions => 'No transactions yet.';

  @override
  String get budgetNoTransactionsHint =>
      'Add a transaction or link your bank to track spending automatically';

  @override
  String get txEdit => 'Edit transaction';

  @override
  String get txDelete => 'Delete transaction';

  @override
  String get financesTitle => 'Budget and commitments';

  @override
  String get financesTabMoves => 'Movements and budget';

  @override
  String get financesAddTx => 'Transaction';

  @override
  String get financesCategoryBudgets => 'Category budgets';

  @override
  String get financesSetCategory => 'Set a category';

  @override
  String get financesNoCategories =>
      'You haven\'t set a budget for any category yet. Tap \"Set a category\" so Zad follows each one on its own.';

  @override
  String get financesAvailable => 'Available';

  @override
  String get financesEditBalance => 'Edit balance';

  @override
  String get financesNoBudget => 'You haven\'t set your budget yet';

  @override
  String financesRemainingCommitted(String remaining, String committed) {
    return '$remaining left · $committed committed';
  }

  @override
  String financesNoLimit(String amount) {
    return '$amount — no limit';
  }

  @override
  String get financesSmartAnalysis => 'Smart analysis';

  @override
  String get financesSetCategoryBudget => 'Set a category budget';

  @override
  String financesEditCategoryBudget(String category) {
    return 'Edit the $category budget';
  }

  @override
  String get financesCategory => 'Category';

  @override
  String get financesMonthlyBudget => 'Monthly budget';

  @override
  String get commonSave => 'Save';

  @override
  String financesInsightTitle(String category) {
    return 'Smart analysis: $category';
  }

  @override
  String get financesAnalysing => 'Analysing...';

  @override
  String get financesInsightEmpty =>
      'Not enough data to analyse this category yet.';

  @override
  String financesPredictedNext(String amount) {
    return 'Expected next month: $amount';
  }

  @override
  String get gateTitle => 'Before we start, how much do you have this month?';

  @override
  String get gateBody =>
      'Zad doesn\'t make numbers up. This is what \"available\" and \"left\" are worked out from each day, and you can change it any time.';

  @override
  String get gateMarket => 'Country and currency';

  @override
  String get commonChange => 'Change';

  @override
  String get gateCeiling => 'Your balance for this month';

  @override
  String get gateStart => 'Let\'s start';

  @override
  String get budgetOver => 'Over budget! Try to cut back';

  @override
  String budgetNear(int pct) {
    return 'You\'ve reached $pct% of your budget. Be careful';
  }

  @override
  String budgetFine(int pct) {
    return 'You\'ve spent $pct% of your budget. Doing well';
  }

  @override
  String budgetGreat(int pct) {
    return 'Great! You\'re on track — only $pct% spent';
  }

  @override
  String get trendUp => 'Rising';

  @override
  String get trendDown => 'Falling';

  @override
  String get trendFlat => 'Steady';

  @override
  String eventToday(String title) {
    return 'Raised for «$title» today';
  }

  @override
  String eventAhead(String title, String when) {
    return 'Keeping some aside for «$title» $when';
  }

  @override
  String get eventTomorrow => 'tomorrow';

  @override
  String eventOnDay(String day) {
    return 'on $day';
  }

  @override
  String weekdayName(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'd1': 'Monday',
      'd2': 'Tuesday',
      'd3': 'Wednesday',
      'd4': 'Thursday',
      'd5': 'Friday',
      'd6': 'Saturday',
      'd7': 'Sunday',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get eventOuting => 'an outing';

  @override
  String get txNoTitle => 'No description';

  @override
  String get txAddExpense => 'Add an expense';

  @override
  String get txAddIncome => 'Add income or salary';

  @override
  String get txKindExpense => 'Debit (expense)';

  @override
  String get txKindIncome => 'Credit (salary)';

  @override
  String get txDescriptionExample => 'Description (e.g. salary, rent)';

  @override
  String get txAmount => 'Amount';

  @override
  String get txDebit => 'Deduct the amount';

  @override
  String get txCredit => 'Add the amount';

  @override
  String get commonDelete => 'Delete';

  @override
  String txDeleteConfirm(String title) {
    return 'Are you sure you want to delete \"$title\"?';
  }

  @override
  String get txDescription => 'Description';

  @override
  String get txForPerson =>
      'For whom? (leave empty if for you or the whole house)';

  @override
  String get txForPersonHint => 'Mum, Dad, Youssef…';

  @override
  String txForPersonTag(String person) {
    return 'for $person';
  }

  @override
  String get habitTrialTitle => 'Two-week trial';

  @override
  String get habitTrialTry => 'Try for two weeks';

  @override
  String get habitTrialNo => 'No thanks';

  @override
  String get habitTrialKeep => 'Keep it';

  @override
  String get habitTrialDrop => 'Drop it';

  @override
  String get habitTrialStarted =>
      'Let\'s go. The trial starts today for two weeks, then I\'ll tell you how it went in numbers.';

  @override
  String get habitTrialDeclined => 'OK, I won\'t suggest it again for a while.';

  @override
  String get habitTrialKept =>
      'Done. It\'s kept — I\'ll remember it and build on it.';

  @override
  String get habitTrialDropped => 'OK, dropped. Thanks for trying.';

  @override
  String get habitTrialAlready => 'OK, your answer was already recorded.';

  @override
  String get habitTrialGone => 'That trial no longer exists.';

  @override
  String get habitTrialFailed =>
      'Sorry, I couldn\'t record your answer right now — try again in a bit.';

  @override
  String get learningTitle => 'I\'ve learned';

  @override
  String get learningRight => 'Right';

  @override
  String get learningWrong => 'Not right';

  @override
  String get openOfferSource => 'Open the offer';

  @override
  String get learningKept => 'Got it. I\'ll remember that.';

  @override
  String get learningCorrected =>
      'OK, thanks for correcting me — I won\'t say it again.';

  @override
  String get learningAlready => 'OK, your answer was already recorded.';

  @override
  String get learningGone => 'That note no longer exists.';

  @override
  String get learningFailed =>
      'Sorry, I couldn\'t record your answer right now — try again in a bit.';

  @override
  String get txType => 'Type';

  @override
  String get txExpense => 'Expense';

  @override
  String get txIncome => 'Income';

  @override
  String get quickCash => 'Cash expense';

  @override
  String get quickExpense => 'Quick expense';

  @override
  String get quickSubtitle => 'Log your expense in seconds';

  @override
  String get quickName => 'Name';

  @override
  String get quickNameHint => 'e.g. haircut, groceries';

  @override
  String get quickCategory => 'Category';

  @override
  String get txScanReceipt => 'Photograph a receipt';

  @override
  String get txLog => 'Log a transaction';

  @override
  String get txTitle => 'Transactions';

  @override
  String get txNoneHere => 'No transactions here';

  @override
  String get txTryFilter => 'Try another filter.';

  @override
  String get commonEdit => 'Edit';

  @override
  String get walletCash => 'Cash';

  @override
  String get walletCard => 'Card';

  @override
  String get walletBank => 'Bank';

  @override
  String get txPendingOne => 'Still saved here';

  @override
  String txPendingCount(int count) {
    return '$count still saved here';
  }

  @override
  String get txLoadFailed => 'I couldn\'t load the transactions';

  @override
  String get txNonePeriod => 'No transactions this period';

  @override
  String get txPullToRetry => 'Pull the screen down to try again.';

  @override
  String get txNoneHint =>
      'As soon as you log an expense — or a bank message arrives — you\'ll find it here.';

  @override
  String get dateDayHeader => 'EEEE, d MMMM';

  @override
  String get cycleYearly => 'Yearly';

  @override
  String get cycleWeekly => 'Weekly';

  @override
  String get cycleMonthly => 'Monthly';

  @override
  String get subsTabAll => 'All';

  @override
  String get subsTabSubs => 'Subscriptions';

  @override
  String get subsTabBills => 'Bills';

  @override
  String get subsTabInstalments => 'Instalments';

  @override
  String get subsTabLoans => 'Loans';

  @override
  String get subsNone => 'No subscriptions';

  @override
  String get subsNoneInTab => 'Nothing in this category';

  @override
  String get subsActive => 'Active';

  @override
  String get subsMonthlyTotal => 'Monthly subscriptions total';

  @override
  String get subsActiveCount => 'Active subscriptions';

  @override
  String subsDetected(int count) {
    return '$count found automatically';
  }

  @override
  String get subsClearAll => 'Clear all';

  @override
  String get subsBnpl => 'Buy now, pay later';

  @override
  String get subsLoans => 'Instalments, loans and rent';

  @override
  String subsPaid(String title) {
    return 'Recorded the payment for $title and moved the date to next month';
  }

  @override
  String get subsFixed => 'Fixed commitments';

  @override
  String get subsTitle => 'Subscriptions and bills';

  @override
  String get subsWorldNone => 'No subscriptions yet';

  @override
  String subsWorldTotal(String amount) {
    return '$amount a month';
  }

  @override
  String subsWorldNextToday(String amount, String title) {
    return '$amount a month · $title renews today';
  }

  @override
  String subsWorldNext(String amount, String title, int days) {
    return '$amount a month · $title in $days days';
  }

  @override
  String get subsEmptyHint => 'Tap Add and Zad will track the next renewal.';

  @override
  String subsBnplTag(String name) {
    return 'Buy now pay later · $name';
  }

  @override
  String get subsRenewsToday => 'Renews today';

  @override
  String subsExpiredAgo(int days) {
    return 'Ended $days days ago';
  }

  @override
  String subsRenewsIn(int days) {
    return 'Renews in $days days';
  }

  @override
  String subsPerYear(String amount) {
    return '≈ $amount/year';
  }

  @override
  String get subsPaidMark => 'Paid';

  @override
  String get subsToggleAuto => 'Turn auto-debit on or off';

  @override
  String get subsDisable => 'Disable';

  @override
  String get subsEnable => 'Enable';

  @override
  String get subsAdd => 'Add a new subscription';

  @override
  String get subsEdit => 'Edit subscription';

  @override
  String get commonConfirm => 'Confirm';

  @override
  String get subsSuggested => 'Suggested services and subscriptions:';

  @override
  String get subsKind => 'Kind of commitment:';

  @override
  String get subsKindSub => 'Monthly subscription';

  @override
  String get subsKindInstalment => 'Instalment';

  @override
  String get subsKindBill => 'Bill';

  @override
  String get subsKindRent => 'Commitment';

  @override
  String get subsTotalAmount => 'Total amount';

  @override
  String get subsRemaining => 'Instalments left';

  @override
  String get subsNameHint => 'Subscription name (e.g. Netflix)';

  @override
  String subsAmount(String symbol) {
    return 'Amount ($symbol)';
  }

  @override
  String get subsProvider => 'Provider';

  @override
  String get subsRenewalDate => 'Renewal date (YYYY-MM-DD)';

  @override
  String get commonPickDate => 'Pick a date';

  @override
  String get subsCycle => 'Billing cycle';

  @override
  String subsSuggestedCategory(String category) {
    return 'Suggested category: $category';
  }

  @override
  String get oblKindRent => 'Rent';

  @override
  String get oblKindInstallment => 'Instalment';

  @override
  String get oblKindDebt => 'Debt';

  @override
  String get oblKindTuition => 'School fees';

  @override
  String get oblKindUtility => 'Utility bill';

  @override
  String get oblKindOther => 'Other';

  @override
  String get recurMonthly => 'Monthly';

  @override
  String get recurQuarterly => 'Quarterly';

  @override
  String get recurYearly => 'Yearly';

  @override
  String get recurOnce => 'Once';

  @override
  String get oblStatusPaid => 'Paid';

  @override
  String get oblStatusPending => 'Due';

  @override
  String get oblStatusScheduled => 'Scheduled';

  @override
  String oblInDays(int days) {
    return 'In $days days';
  }

  @override
  String get oblTotal => 'Total commitments';

  @override
  String get oblAdd => 'Add a commitment';

  @override
  String get oblNone => 'No commitments';

  @override
  String get oblNoneHint =>
      'Fixed instalments and bills show here as soon as they\'re recorded';

  @override
  String oblDeleteConfirm(String title) {
    return 'Remove «$title» from your commitments?';
  }

  @override
  String get oblAddNew => 'Add a new commitment';

  @override
  String get oblEdit => 'Edit commitment';

  @override
  String get oblNameHint => 'Commitment name (rent, electricity...)';

  @override
  String oblAmountIn(String currency) {
    return 'Amount ($currency)';
  }

  @override
  String get oblDueDay => 'Monthly due day (1-31)';

  @override
  String get oblDayRange => 'From 1 to 31';

  @override
  String get oblRecurrence => 'Repeats';

  @override
  String get debtSaveFailed => 'Not saved — check your connection.';

  @override
  String debtPaymentOn(String name) {
    return 'A payment on $name';
  }

  @override
  String debtRemaining(String amount) {
    return 'Left: $amount';
  }

  @override
  String get debtPaidAmount => 'Amount paid';

  @override
  String get debtDelete => 'Delete the debt';

  @override
  String debtDeleteConfirm(String name) {
    return 'Remove «$name» from your debts?';
  }

  @override
  String get debtPlanner => 'Debt payoff planner';

  @override
  String get debtAdd => 'Add a debt';

  @override
  String get debtPickStrategy => 'Pick the payoff strategy that suits you';

  @override
  String get debtNone => 'No debts recorded';

  @override
  String get debtNoneHint =>
      'Add your debts and we\'ll help you plan the payoff';

  @override
  String get debtSnowball => 'Snowball (smallest first)';

  @override
  String get debtAvalanche => 'Avalanche (highest interest first)';

  @override
  String debtMonths(int months) {
    return '$months months';
  }

  @override
  String get debtLogPayment => 'Log a payment';

  @override
  String debtMonthsToPayoff(int months) {
    return '$months months to pay it all';
  }

  @override
  String debtTotalInterest(String amount) {
    return 'Total interest: $amount';
  }

  @override
  String get debtAnalysing => 'Zad is analysing...';

  @override
  String get debtExplain => 'Explain with AI';

  @override
  String get debtName => 'Debt name';

  @override
  String get debtLeft => 'Amount left';

  @override
  String get debtRate => 'Annual interest rate %';

  @override
  String get debtMinimum => 'Minimum monthly payment';

  @override
  String dealDiscount(String pct) {
    return '$pct% off';
  }

  @override
  String dealAt(String price, String store) {
    return '$price at $store';
  }

  @override
  String dealCached(String when) {
    return 'Search is busy right now — these are the last deals we found$when';
  }

  @override
  String get dealTitle => 'Deals on what you\'re missing';

  @override
  String get dealLive => 'Live search result';

  @override
  String get dealSubtitle => 'Real deals on the items you\'re short of';

  @override
  String get dealTapRefresh => 'Tap to refresh the results from the web';

  @override
  String get dealSearching => 'Searching the web...';

  @override
  String get dealFailed =>
      'Couldn\'t search right now — try refreshing in a bit';

  @override
  String get dealFailedHint =>
      'The search service is busy. Tap refresh again in a bit — and if it keeps happening, check your connection.';

  @override
  String get dealNone => 'No specific results right now';

  @override
  String get dealRefresh => 'Refresh from the web';

  @override
  String get goalTitle => 'What\'s your home\'s most important goal right now?';

  @override
  String get goalBody =>
      'Pick one — Zad follows it with you every week for 3 months, and you can cancel any time.';

  @override
  String get goalSave => 'Save an amount every month';

  @override
  String get goalSaveHint =>
      'Set the amount, and Zad watches your spending so you reach it';

  @override
  String get goalMonthly => 'Monthly amount';

  @override
  String get goalBudget => 'Stay within the month\'s budget';

  @override
  String get goalBudgetHint =>
      'Zad warns you before spending outruns the budget';

  @override
  String get goalDebts => 'Pay off my debts';

  @override
  String get goalDebtsHint =>
      'Zad follows what\'s left and the next instalment with you';

  @override
  String get goalWaste => 'Waste less food';

  @override
  String get goalWasteHint => 'Zad reminds you of items before they spoil';

  @override
  String get goalOwn => 'Another goal, in my words';

  @override
  String get goalOwnHint => 'Write it the way you\'d say it';

  @override
  String get goalWrite => 'Write your goal';

  @override
  String get goalTooMany =>
      'You have 5 goals running — finish or cancel one first';

  @override
  String get goalSaveFailed => 'I couldn\'t save the goal — try again';

  @override
  String get goalStart => 'Start the goal';

  @override
  String get heldTitle => 'What I held back, and why';

  @override
  String get heldNone =>
      'Nothing held back this week — everything worth saying was said.';

  @override
  String get heldFailed => 'I can\'t read what I held back right now.';

  @override
  String get heldLoading => 'Reading…';

  @override
  String get heldAskHint =>
      'You can ask me «what didn\'t you tell me?» in the chat for the details.';

  @override
  String heldTimes(int count) {
    return '$count times';
  }

  @override
  String get heldActionDropped => 'not sent';

  @override
  String get heldActionWaiting => 'still waiting';

  @override
  String get heldActionPostponed => 'sent later';

  @override
  String get heldReasonMuted => 'you asked me to stop this kind for a while';

  @override
  String get heldReasonLearnedQuiet =>
      'I noticed you rarely act on this kind, so I send it less';

  @override
  String get heldReasonQuietHours => 'it was your sleeping time';

  @override
  String get heldReasonReplyHour =>
      'I waited for the hour you usually reply in';

  @override
  String get heldReasonPacing => 'something had just reached you';

  @override
  String get heldReasonDailyCap => 'the day\'s messages were used up';

  @override
  String get heldReasonBusyDay => 'your day was full of appointments';

  @override
  String get heldReasonCircumstance => 'I was giving you space';

  @override
  String get heldReasonDuplicate => 'I had said it a little before';

  @override
  String get heldReasonExpired => 'it went stale before a good moment came';

  @override
  String get heldReasonNotRelevant => 'it no longer mattered (done or changed)';

  @override
  String get heldReasonNothingNew => 'there was nothing new to say';

  @override
  String get heldReasonOther => 'another reason';

  @override
  String get heldKindGoodNight => 'Good night';

  @override
  String get heldKindCloseDay => '«Close your day»';

  @override
  String get heldKindMorning => 'Good morning';

  @override
  String get heldKindWeeklyStory => 'The week\'s money story';

  @override
  String get heldKindNewcomer => 'The getting-to-know-you question';

  @override
  String get heldKindSalary => '«Is this the salary?»';

  @override
  String get heldKindVoice => 'A voice message';

  @override
  String get heldKindDigest => 'The home digest';

  @override
  String get heldKindForecast => 'The week\'s spending forecast';

  @override
  String get heldKindSpendingAhead => 'Spending ahead of the budget';

  @override
  String get heldKindBill => 'A bill reminder';

  @override
  String get heldKindWarranty => 'A warranty about to end';

  @override
  String get heldKindGoal => 'Your goal follow-up';

  @override
  String get heldKindHabit => 'A repeating habit';

  @override
  String get heldKindShortage => 'Things running out soon';

  @override
  String get heldKindRestock => 'An essential ran out';

  @override
  String get heldKindPet => 'Your companion\'s call';

  @override
  String get heldKindNote => 'A note from Zad';

  @override
  String get exampleCityEg => 'e.g. Cairo, Giza';

  @override
  String get exampleCitySa => 'e.g. Riyadh, Jeddah';

  @override
  String get exampleCityOther => 'e.g. your city';

  @override
  String get exampleStoreEg => 'e.g. Carrefour, Spinneys';

  @override
  String get exampleStoreSa => 'e.g. Panda, Othaim';

  @override
  String get exampleStoreOther => 'e.g. the supermarket\'s name';

  @override
  String get walletBankEg => 'Wallet / InstaPay';

  @override
  String get walletBankSa => 'Wallet / STC Pay';

  @override
  String get walletBankOther => 'Wallet / transfer';

  @override
  String get keepAliveAllow => 'Keep Zad running';

  @override
  String get diagTitle => 'Automation check';

  @override
  String get diagMenuSubtitle =>
      'Bank notifications and Zad\'s messages — where exactly they stop';

  @override
  String get diagRefresh => 'Refresh';

  @override
  String get diagBankTitle => 'What reached the server from bank notifications';

  @override
  String get diagBankNote =>
      'The last 14 days: every notification the phone sent, and what Zad did with it and why.';

  @override
  String get diagReadFailedTitle => 'Couldn\'t read from the server';

  @override
  String get diagReadFailedBody =>
      'Check your connection and pull down to refresh.';

  @override
  String get diagBankEmptyTitle => 'No notification reached the server';

  @override
  String get diagBankEmptyBody =>
      'If you paid by card lately, the break is on the phone — see the section above.';

  @override
  String get diagNotification => 'Notification';

  @override
  String get diagBankNoAccess =>
      'Stopped at the first step: notification access is off. Turn it on in the section above.';

  @override
  String get diagBankNotBound =>
      'Access is on but the reading service never connected. Turn access off and on again.';

  @override
  String get diagBankSilent =>
      'The reading service has seen nothing for two days — Android stopped it. Turn access off and on, and take Zad out of battery saving.';

  @override
  String get diagBankStuck =>
      'Some notifications were read on the phone but not sent yet. Go online and keep Zad open for a minute.';

  @override
  String get diagBankNothing =>
      'The phone is working but no bank notification reached the server. If you paid by card, your bank sends from an app we don\'t follow — tell us its name.';

  @override
  String get diagBankSetAside =>
      'Notifications reached the server but all were set aside — the reason is next to each one below.';

  @override
  String get diagBankWaiting =>
      'Some transactions are waiting for you. Confirm them from the notification or the home screen so they are recorded.';

  @override
  String get diagBankOk => 'Working: notifications arrive and are recorded.';

  @override
  String get diagProTitle => 'Messages Zad starts';

  @override
  String get diagProNote =>
      'Good morning, doses, appointments, «close your day» — whether they arrived and why.';

  @override
  String get diagTelegram => 'Telegram';

  @override
  String get diagPush => 'App notifications';

  @override
  String get diagUnknown => 'Unknown';

  @override
  String get diagLinked => 'Linked';

  @override
  String get diagNotLinked => 'Not linked';

  @override
  String get diagPushOff =>
      'This phone is not registered for Zad\'s notifications';

  @override
  String get diagProEmptyTitle => 'Zad started no message in the last 14 days';

  @override
  String get diagProEmptyBody =>
      'The first good-morning arrives next morning if there is a way to reach you.';

  @override
  String get diagProNoChannel =>
      'Zad has no way to reach you: no Telegram linked and this phone isn\'t registered for notifications. Link Telegram in settings, or open the app and allow notifications.';

  @override
  String get diagProNothing =>
      'The server sent nothing in 14 days. That isn\'t normal — send us a screenshot of this.';

  @override
  String get diagProFailing =>
      'Most messages failed — the reason is next to each one below.';

  @override
  String get diagProOk => 'Working: Zad starts messages and they reach you.';

  @override
  String get diagMomentMorning => 'Good morning';

  @override
  String get diagMomentNight => 'Good night';

  @override
  String get diagMomentCloseDay => 'Close your day';

  @override
  String get diagMomentDoseDue => 'Dose time';

  @override
  String get diagMomentDoseMissed => 'Missed dose';

  @override
  String get diagMomentDoseNudge => 'Dose reminder';

  @override
  String get diagMomentAppointment => 'Appointment soon';

  @override
  String get diagMomentWeekly => 'Weekly summary';

  @override
  String get diagMomentMonthly => 'Monthly story';

  @override
  String get diagIngestRecorded => 'Recorded as an expense';

  @override
  String get diagIngestWaiting => 'Waiting for you to confirm';

  @override
  String get diagIngestPromo => 'Judged an advert, not money moving';

  @override
  String get diagIngestOtp => 'A verification code or security alert';

  @override
  String get diagIngestOrder => 'An order or delivery status';

  @override
  String get diagIngestPersonal => 'A personal message';

  @override
  String get diagIngestNonFinancial => 'Not about money';

  @override
  String get diagIngestUnavailable =>
      'The brain didn\'t answer and the sender is unknown';

  @override
  String get diagIngestInfo => 'An information message (balance or alert)';

  @override
  String get diagIngestFailedTxn => 'A failed or pending transaction';

  @override
  String get diagIngestMerged =>
      'The same transaction arrived elsewhere and was merged';

  @override
  String get diagIngestServerError => 'A server error — it will be retried';

  @override
  String get diagIngestReviewing => 'Arrived, still being reviewed';

  @override
  String get diagMomentNoChannel =>
      'No way to reach you: no Telegram and no app notifications';

  @override
  String get diagMomentSkipped =>
      'Postponed or dropped (quiet hours or the daily cap)';

  @override
  String get diagMomentSent => 'Delivered';

  @override
  String get diagMomentPending => 'Waiting for its time';

  @override
  String diagPushOn(int count) {
    return 'This phone is registered ($count)';
  }

  @override
  String diagIngestKind(String kind) {
    return 'Classified as $kind';
  }

  @override
  String get introTagline => 'Smart care for a calm home';

  @override
  String get introPantryTitle => 'Your pantry';

  @override
  String get introPantryBody =>
      'Keep track of everything in your kitchen and home';

  @override
  String get introFamilyTitle => 'The whole family';

  @override
  String get introFamilyBody => 'Share the budget and chores with your family';

  @override
  String get introAssistantTitle => 'A smart assistant';

  @override
  String get introAssistantBody =>
      'AI that sees what you need and learns from you';

  @override
  String get introBudgetTitle => 'A smarter budget';

  @override
  String get introBudgetBody => 'See where your money goes and save more';

  @override
  String get introNext => 'Next';

  @override
  String get introStart => 'Start with Zad';

  @override
  String get introSkip => 'Skip';

  @override
  String get introSignUp => 'No account? Create one';

  @override
  String get introLogoLabel => 'Zad logo';

  @override
  String get appointmentGuardTitle => 'Before I save it:';

  @override
  String get appointmentGuardAsk => 'Save it like this, or change the time?';

  @override
  String get appointmentGuardKeep => 'Save anyway';

  @override
  String get qtyLeftLittle => 'A little left';

  @override
  String get qtyLeftHalf => 'About half left';

  @override
  String get qtyLeftMost => 'Most of it left';

  @override
  String get scanLineToPharmacy => 'To pharmacy';

  @override
  String get scanPantryWithMedicines =>
      'What you have goes up, what\'s on the shopping list comes off it, and medicines go to the pharmacy.';

  @override
  String scanBankQuestion(String amount, String merchant) {
    return 'The bank already recorded $amount at $merchant. Is this receipt the same payment?';
  }

  @override
  String get scanBankSame => 'Same payment (no second deduction)';

  @override
  String get scanBankCash => 'I paid in cash';

  @override
  String get scanBankOther => 'Something else (record both)';

  @override
  String get scanBankCashHint =>
      'That bank record will count as a cash withdrawal, and this receipt comes out of your cash.';

  @override
  String scanDeductQuestion(String amount) {
    return 'Deduct $amount from the balance and record the receipt, or record the items in the pantry/log only, with no deduction?';
  }

  @override
  String get scanDeductYes => 'Stock + expense';

  @override
  String get scanDeductLinesOnly => 'Stock only';

  @override
  String get dealsTabNearby => 'Shops nearby';

  @override
  String get dealsFailedTitle => 'Couldn\'t load the deals';

  @override
  String get dealsFailedBody =>
      'Check your connection and pull down to try again.';

  @override
  String get dealsCodesHeader => 'Discount codes';

  @override
  String get dealsStoresHeader => 'Store deals';

  @override
  String get dealsFootnote =>
      'Deals come from their sources with their dates — a deal may have ended. The Amazon button opens a search in your country\'s store, and Zad earns a small commission from it.';

  @override
  String get dealsOnAmazon => 'On Amazon';

  @override
  String dealsCopied(String code) {
    return 'Copied $code';
  }

  @override
  String dealsCodeTitle(String store, String off) {
    return '$store — $off off';
  }

  @override
  String dealsPercent(String n) {
    return '$n%';
  }

  @override
  String dealsPrice(String store, String price, String currency) {
    return '$store · $price $currency';
  }

  @override
  String dealsWasPrice(String price) {
    return 'instead of $price';
  }

  @override
  String dealsMinOrder(String amount) {
    return 'on orders of $amount or more';
  }

  @override
  String dealsUntil(String date) {
    return 'until $date';
  }

  @override
  String get dealsSourceVideo => 'Store\'s video';

  @override
  String get dealsSourcePost => 'Store\'s post';

  @override
  String get dealsSourcePage => 'Store\'s page';

  @override
  String get dealsSourceFlyer => 'Store\'s flyer';

  @override
  String get dealsSourceReceipts => 'Receipts from homes near you';

  @override
  String get dealsSourcePartner => 'Partner link';

  @override
  String get dealsSourceOther => 'Source';

  @override
  String get homeDealsTitle => 'Deals on what you\'re out of';

  @override
  String get recipesWeekGroup => 'This week\'s plan';

  @override
  String get recipesWeekAction => 'Week plan';

  @override
  String get recipesAddToPantry => 'Add to the pantry';

  @override
  String recipesWeekDay(int day) {
    return 'Day $day';
  }

  @override
  String get recipesChefSecret => 'Chef\'s secret';

  @override
  String get recipesOnDeal => 'On offer now';

  @override
  String recipesFromCreator(String handle) {
    return 'From @$handle\'s video';
  }

  @override
  String get recipesTrendingGroup => 'Trending now';

  @override
  String chefWorldState(int total, int ready) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total recipes',
      one: '1 recipe',
    );
    return '$_temp0 · $ready complete';
  }

  @override
  String get chefStateEmpty =>
      'The pantry is empty — add food and I will suggest';

  @override
  String get chefStateReady => 'Ready to suggest a dish from your pantry';

  @override
  String get chefStateThinking => 'Thinking of a dish from your pantry…';

  @override
  String get chefError => 'I could not reach Chef Zad. Try again in a moment.';

  @override
  String get chefStale =>
      'Your pantry has changed since the last suggestions — ask for new ones if you like.';

  @override
  String get chefReadyTitle => 'Chef Zad is ready';

  @override
  String get chefReadyBody =>
      'Tap \"Recipes from my pantry\" and Chef Zad tells you what to cook from what you have, and what is only missing a little.';

  @override
  String get chefEmptyTitle => 'The pantry is empty';

  @override
  String get chefEmptyBody =>
      'Add what you have to the pantry and Chef Zad suggests dishes from it.';

  @override
  String get chefAskCta => 'Recipes from my pantry';

  @override
  String get chefAsking => 'Chef Zad is thinking…';

  @override
  String get chefAskAgain => 'New suggestions';

  @override
  String get chefGroupPantry => 'From your pantry';

  @override
  String get chefGroupMore => 'More meals';

  @override
  String get chefComplete => 'Complete';

  @override
  String chefMissingCount(int count) {
    return 'Missing $count';
  }

  @override
  String chefMinutes(int count) {
    return '$count min';
  }

  @override
  String get chefHaveHeading => 'You have';

  @override
  String get chefMissingHeading => 'Missing';

  @override
  String get chefMethodHeading => 'Method';

  @override
  String get chefStepByStep => 'Full recipe, step by step';

  @override
  String chefAddMissing(int count) {
    return 'Add the missing to the shopping list ($count)';
  }

  @override
  String get chefAddedOne => 'Added 1 item to the shopping list.';

  @override
  String chefAddedMany(int count) {
    return 'Added $count items to the shopping list.';
  }

  @override
  String get chefNothingToAdd =>
      'Everything missing is already on the list or in the pantry.';

  @override
  String get chefRatePrompt => 'Did you like it? Chef Zad remembers.';

  @override
  String get chefLike => 'I liked it';

  @override
  String get chefDislike => 'Not for me';

  @override
  String get chefDetailIngredients => 'Ingredients';

  @override
  String get chefDetailSteps => 'Method';

  @override
  String get chefDetailAddToShopping => 'Add missing to the list';

  @override
  String get chefDetailClose => 'Close';

  @override
  String get chefDetailRetry => 'Try again';

  @override
  String get chefDetailLoading => 'Chef Zad is preparing the recipe…';

  @override
  String get chefDetailEmpty => 'Chef Zad did not send this recipe — try again';

  @override
  String get chefDetailSlow => 'Chef Zad is slow to answer — try again';

  @override
  String get chefDetailFailed =>
      'Sorry, something went wrong loading the recipe';

  @override
  String get chefHomeTitle => 'Chef Zad (smart suggestions)';

  @override
  String get chefHomeAllDepleted =>
      'Your pantry is all used up — put the shortages on the shopping list and I will suggest food.';

  @override
  String get chefHomePantryEmpty =>
      'Add items to your pantry so Chef Zad can suggest today\'s dish.';

  @override
  String get chefHomeComplete => 'Complete from your pantry';

  @override
  String chefHomeMinutes(int count) {
    return '$count min';
  }

  @override
  String chefHomeMissingList(String items) {
    return 'Missing: $items';
  }

  @override
  String get chefHomeAddMissing => 'Add them to the shopping list';

  @override
  String get chefHomeTapSteps => 'Tap for the steps';

  @override
  String get homeDealsSeeAll => 'All deals';

  @override
  String get homeDealsSearching =>
      'Looking for deals in your stores — tap to see what we found';

  @override
  String get sheinShop => 'Shop on SHEIN';

  @override
  String get sheinDisclosure =>
      'Zad earns a commission from SHEIN on purchases through these links, at no extra cost to you.';

  @override
  String get homeNearbyTitle => 'Shops near you';

  @override
  String get homeNearbySeeAll => 'My places';

  @override
  String get homeNearbyFind =>
      'See the supermarkets and pharmacies near you — tap to set your location';

  @override
  String get homeDealsOrderOnAmazon => 'Order it on Amazon — fast delivery';

  @override
  String get amazonAssociatesDisclosure =>
      'As an Amazon Associate, Zad earns from qualifying purchases — at no extra cost to you.';

  @override
  String get homeDealsWhyNeed => 'You\'re out';

  @override
  String get homeDealsWhyFavorite => 'Your store';

  @override
  String get homeDealsWhyFire => 'Big discount';

  @override
  String get homeDealsWhyWant => 'You asked about it';

  @override
  String get homeDealsWhySeason => 'Ahead of the season';

  @override
  String get homeDealsWhyTop => 'Top discount';

  @override
  String homeDealsCode(String code) {
    return 'Code $code';
  }

  @override
  String get bankTestLifeEvent => 'An appointment or event';

  @override
  String get outOfAttemptsTitle => 'You\'re out of attempts';

  @override
  String get lowAttemptsTitle => 'You\'re almost out of attempts';

  @override
  String get outOfAttemptsBody => 'Watch an ad for 5 messages, or subscribe.';

  @override
  String get outOfAttemptsPlans => 'See the plans';

  @override
  String get patternTitle => 'Your shopping pattern';

  @override
  String get patternMenuSubtitle =>
      'Your stores, when you shop, and each item\'s cycle';

  @override
  String get patternLearningTitle => 'Still learning';

  @override
  String get patternLearningMessage =>
      'Zad works out your pattern every night from your receipts and spending. Scan a receipt or log a purchase and check back tomorrow.';

  @override
  String get patternReadFailed =>
      'Couldn\'t read your pattern right now. Pull down to try again.';

  @override
  String get patternWeekly => 'Your average weekly spending';

  @override
  String get patternStores => 'Your stores';

  @override
  String patternStoreLine(String visits, String share) {
    return '$visits visits · $share% of your store spending';
  }

  @override
  String get patternWhen => 'When you shop';

  @override
  String patternWhenLine(String day, String part) {
    return 'Usually on $day, $part';
  }

  @override
  String patternEvery(String days) {
    return 'A shopping trip about every $days days';
  }

  @override
  String get patternWhenUnknown =>
      'I need at least 4 shopping trips to know when you shop';

  @override
  String get patternPartMorning => 'in the morning';

  @override
  String get patternPartNoon => 'at midday';

  @override
  String get patternPartEvening => 'in the evening';

  @override
  String get patternPartNight => 'at night';

  @override
  String get patternItems => 'Each item\'s cycle';

  @override
  String get patternItemsHint => 'Tap an item to tell Zad how often you buy it';

  @override
  String patternItemEvery(String days) {
    return 'Every $days days';
  }

  @override
  String get patternSourceCustomer => 'Set by you';

  @override
  String get patternSourceLearned => 'From your purchases';

  @override
  String get patternSourceEstimate => 'First estimate';

  @override
  String get patternDueNow => 'Time to buy';

  @override
  String patternDueIn(String days) {
    return 'Next purchase in $days days';
  }

  @override
  String patternEditTitle(String item) {
    return 'How often do you buy $item?';
  }

  @override
  String get patternEditField => 'Days';

  @override
  String get patternEditInvalid => 'Enter a number from 1 to 365';

  @override
  String get patternEditSave => 'Save';

  @override
  String get patternEditReset => 'Let Zad decide';

  @override
  String get patternEditNotInPantry =>
      'This item isn\'t in your pantry right now';

  @override
  String patternEditSaved(String item) {
    return 'Saved — Zad will plan $item by that';
  }

  @override
  String get homeBankOffBanner =>
      'Bank message reading has stopped. Tap here to turn it back on so your balance and spending update by themselves.';

  @override
  String get homeBankStalledHint =>
      'If it is already on: switch it off and on again on the screen that opens.';

  @override
  String get homeLocationOffBanner =>
      'Your location is off. Turn it on so Zad can match supermarket deals and nearby shops and do its job properly.';

  @override
  String get homeLocationLater => 'Not now';

  @override
  String get channelCardTitle => 'Zad has no way to reach you';

  @override
  String get channelCardBody =>
      'Notifications are off and Telegram isn\'t linked, so medicine times, bills and budget alerts won\'t reach you. Either one is enough.';

  @override
  String get channelCardNotifications => 'Turn on notifications';

  @override
  String get channelCardTelegram => 'Link Telegram';

  @override
  String get briefWhy => 'Why?';

  @override
  String briefWhyDose(String name, String time) {
    return 'From $name\'s schedule: the $time dose, with nothing recorded yet.';
  }

  @override
  String briefWhyMissed(String count) {
    return 'Today\'s doses past their time with nothing recorded: $count.';
  }

  @override
  String get briefWhyOverspent =>
      'This period\'s available money is below zero: the opening balance minus what was spent and the fixed commitments.';

  @override
  String briefWhyRenewal(String name) {
    return '«$name» is in your subscriptions, and this is its next renewal.';
  }

  @override
  String briefWhyShortage(String name, String left, String threshold) {
    return '$name: $left left, which is where it counts as low ($threshold).';
  }

  @override
  String briefWhyRunningOut(String name, String left, String perDay) {
    return '$name: $left left, and you use about $perDay a day.';
  }

  @override
  String briefWhyRunningOutApprox(String name, String left, String perDay) {
    return '$name: $left left; your usage is still being measured — about $perDay a day, so this is an estimate.';
  }

  @override
  String get briefWhyFamily =>
      'Someone in the family chat said it\'s needed, and Zad picked it up reviewing the chat.';

  @override
  String briefMedicineLow(String name, String days) {
    return '$name runs out in $days days';
  }

  @override
  String get briefMedicineLowDetail => 'Get a new box before it runs out';

  @override
  String briefBudgetDanger(String daily, String days) {
    return 'Budget at risk: $daily a day left for $days days';
  }

  @override
  String get briefBudgetDangerDetail =>
      'Open money — there\'s still time to catch up';

  @override
  String briefSeasonRamadan(String days) {
    return 'Ramadan in $days days';
  }

  @override
  String briefSeasonHijjah(String days) {
    return 'The first ten days of Dhul Hijjah in $days days';
  }

  @override
  String get briefSeasonDetail => 'Get the basics in before prices go up';

  @override
  String briefWhyMedicineLow(String name, String days) {
    return '$name: pills left ÷ doses a day = $days days.';
  }

  @override
  String briefWhyBudgetDanger(String available, String days, String daily) {
    return '$available available over $days days = $daily a day, and your spending so far says it won\'t last.';
  }

  @override
  String get briefWhySeason =>
      'From the Umm al-Qura calendar in your country\'s time — prices rise before the season.';

  @override
  String get accountRestoreTitle => 'Your account is scheduled for deletion';

  @override
  String accountRestoreBody(int days) {
    return 'You asked to delete your account. It and all its data will be erased in $days days. Restore it?';
  }

  @override
  String get accountRestoreLeave => 'Sign out';

  @override
  String get accountRestoreYes => 'Restore my account';

  @override
  String get accountRestoreFailed =>
      'Couldn\'t restore the account right now. Reopen the app and try again.';

  @override
  String get settingsCompanionSection => 'Your companion';

  @override
  String get settingsFoodPatternTitle => 'Your home\'s food picture';

  @override
  String get settingsFoodPatternBody =>
      'At most once a month, Zad describes your home\'s food from recorded purchases and suggests additions. A description of purchases, not medical advice.';

  @override
  String get commuteTitle => 'Learn when I leave and come back';

  @override
  String get commuteBody => 'Optional. Times only, no places or routes.';

  @override
  String get commuteConsentTitle => 'Let Zad learn your daily times?';

  @override
  String get commuteConsentBody =>
      'Zad works out when you usually leave home and return, from your leaving and coming home, so it can fit reminders to your day and reach you at the right time.\n\nThis is worked out on your phone. Only a summary of times and weekdays goes to the server: no coordinates, workplace or route. Nobody in your family sees it. Turning this off erases it from your phone and the server.';

  @override
  String get commuteConsentAgree => 'I agree';

  @override
  String get commuteConsentDecline => 'Not now';

  @override
  String get settingsPetCallsTitle => 'Zado\'s calls';

  @override
  String get settingsPetCallsBody =>
      'Zado messages you when it\'s hungry or thirsty, on Telegram and by notification. Turning this off doesn\'t stop the morning greeting or the deals.';

  @override
  String get settingsFourthWallTitle => 'Zado\'s chatter';

  @override
  String get settingsFourthWallBody =>
      'Zado sometimes comments on taps or on you being away. Turn it off and he stays quiet; everything else works as before.';

  @override
  String get homeWidgetSubs => 'Subscriptions';

  @override
  String get homeWidgetSubsEmpty => 'Add one';

  @override
  String get homeWidgetSubsToday => 'Today';

  @override
  String get homeWidgetSubsTomorrow => 'Tomorrow';

  @override
  String homeWidgetSubsInDays(Object days) {
    return 'In $days days';
  }

  @override
  String get homeWidgetPantry => 'Pantry';

  @override
  String homeWidgetPantryShort(Object count) {
    return '$count low';
  }

  @override
  String get homeWidgetPantryFine => 'All good';

  @override
  String homeWidgetPantryCount(Object count) {
    return '$count items';
  }

  @override
  String get homeWidgetPantryEmpty => 'Add items';

  @override
  String get homeWidgetPharmacy => 'Pharmacy';

  @override
  String get homeWidgetPharmacyNone => 'No doses left';

  @override
  String homeWidgetPharmacyActive(Object count) {
    return '$count medicines';
  }

  @override
  String get homeWidgetPharmacyEmpty => 'Add one';

  @override
  String get homeWidgetShortages => 'To buy';

  @override
  String homeWidgetShortagesCount(int count) {
    return '$count to get';
  }

  @override
  String get homeWidgetShortagesEmpty => 'Nothing missing';

  @override
  String get placesOffersTitle => 'My places and offers';

  @override
  String get placesTabMine => 'My places';

  @override
  String get placesOutingsTurnOn => 'Start recording my outings';

  @override
  String get placesOutingsWaiting =>
      'It\'s on. Your next trip out and back will appear here.';

  @override
  String get familyHeaderTitle => 'My family';

  @override
  String get shellLanguageShort => 'EN';

  @override
  String get chefHomeTapHint =>
      'Tap and I\'ll suggest a dish from your pantry.';

  @override
  String get chefFullRecipe => 'Full recipe and chef\'s secrets';

  @override
  String get chefSecrets => 'Chef\'s secrets';

  @override
  String get chefSourceLink => 'See the recipe at its source';

  @override
  String chefSourceHandle(Object handle) {
    return 'See it at @$handle';
  }

  @override
  String get chefAsk => 'Ask the chef about this dish';

  @override
  String chefAskPrefill(Object name) {
    return 'Chef, about $name: ';
  }

  @override
  String familyTitleOf(Object name) {
    return '$name\'s family';
  }

  @override
  String familyMembersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count members',
      one: '1 member',
    );
    return '$_temp0';
  }

  @override
  String get familyActionInvite => 'Invite';

  @override
  String get familyActionShare => 'Share';

  @override
  String get familyActionSos => 'SOS';

  @override
  String get familyChatTools => 'Chat tools';

  @override
  String get familyChatQuickReplies => 'Quick replies';

  @override
  String get familyChatRequest => 'Money request';

  @override
  String get familyChatPoll => 'Poll';

  @override
  String get familyChatTask => 'New task';

  @override
  String get familyChatGrocery => 'Grocery request';

  @override
  String get familyChatSos => 'Emergency call';

  @override
  String get pulseTitle => 'Your money\'s pulse';

  @override
  String pulseLastDays(num days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Last $days days',
    );
    return '$_temp0';
  }

  @override
  String pulseLess(Object pct) {
    return '$pct% less than the period before';
  }

  @override
  String pulseMore(Object pct) {
    return '$pct% more than the period before';
  }

  @override
  String get pulseDaily => 'Daily average';

  @override
  String get pulsePeak => 'Highest day';

  @override
  String get pulseTop => 'Biggest category';

  @override
  String pulseAskPrompt(Object category) {
    return 'Analyse my spending on $category';
  }

  @override
  String get brainReportWaits =>
      'Log 3 expenses and Zad\'s full report is ready';

  @override
  String get profileLanguageSubtitle => 'Arabic, English or Türkçe';

  @override
  String get profileCompanionTitle => 'Zad companion';

  @override
  String get profileCompanionSubtitle => 'Zado, outfits, games and level';

  @override
  String get profilePremiumTitle => 'Zad Premium';

  @override
  String get profilePremiumSubtitle => 'Your plan, perks and balance';

  @override
  String get tourOpen => 'Tour of Zad';

  @override
  String get profileTourSubtitle =>
      'A quick walk through every part of the app';

  @override
  String get tourNext => 'Next';

  @override
  String get tourSkip => 'Skip';

  @override
  String get tourDone => 'Let\'s start';

  @override
  String tourStepOf(Object step, Object total) {
    return '$step of $total';
  }

  @override
  String get tourWelcomeTitle => 'Welcome to Zad';

  @override
  String get tourWelcomeBody =>
      'In half a minute you\'ll know where everything is.';

  @override
  String get tourHomeTitle => 'Home';

  @override
  String get tourHomeBody =>
      'Your available money, and what matters most today.';

  @override
  String get tourMoneyTitle => 'My money';

  @override
  String get tourMoneyBody =>
      'Your budget, spending and monthly commitments, from this menu.';

  @override
  String get tourMicTitle => 'Talk to Zad';

  @override
  String get tourMicBody =>
      'Say \"log 50 for coffee\" or ask anything, and Zad answers.';

  @override
  String get tourCameraTitle => 'Scan a receipt';

  @override
  String get tourCameraBody =>
      'Snap a receipt and Zad logs the spending and fills the pantry.';

  @override
  String get tourHouseTitle => 'My home';

  @override
  String get tourHouseBody =>
      'Pantry, shopping list, pharmacy and the chef\'s recipes.';

  @override
  String get tourMoreTitle => 'More';

  @override
  String get tourMoreBody => 'Zad\'s brain, your account and every feature.';

  @override
  String get tourFamilyTitle => 'My family';

  @override
  String get tourFamilyBody =>
      'Family members, shared spending and tasks in one place.';

  @override
  String get homeQuickRecipes => 'What to cook?';

  @override
  String get homeQuickOffers => 'Today\'s offers';

  @override
  String get tourBellTitle => 'Notifications';

  @override
  String get tourBellBody => 'All of Zad\'s alerts and reminders in one place.';

  @override
  String get shoppingBasketEmpty => 'The basket is empty — add what you need';

  @override
  String get rewardVoiceOne => 'a voice question';

  @override
  String rewardVoiceMany(String n) {
    return '$n voice questions';
  }

  @override
  String get rewardImageOne => 'an image';

  @override
  String rewardImageMany(String n) {
    return '$n images';
  }

  @override
  String get messagesOne => '1 message';

  @override
  String get messagesTwo => '2 messages';

  @override
  String messagesFew(String n) {
    return '$n messages';
  }

  @override
  String messagesMany(String n) {
    return '$n messages';
  }

  @override
  String get quotaKindMessages => 'Messages';

  @override
  String get quotaKindVoice => 'Voice questions';

  @override
  String get quotaKindImages => 'Images';

  @override
  String quotaOfTotal(String left, String total) {
    return '$left of $total';
  }

  @override
  String get quotaScanFromImages => '1 image from your images';

  @override
  String get tickerLoading => 'Fetching prices...';

  @override
  String get tickerError => 'Couldn\'t fetch live prices right now — try again';

  @override
  String get tickerEmpty =>
      'No live prices for your country yet — tap to refresh';

  @override
  String get tickerRefresh => 'Refresh prices';

  @override
  String get tickerContribute => 'Add a price';

  @override
  String get householdTitle => 'Home';

  @override
  String get householdPrices => 'Prices';

  @override
  String get householdFamily => 'Family';

  @override
  String get householdPantry => 'Pantry';

  @override
  String get householdShopping => 'Shopping';

  @override
  String get householdPharmacy => 'Pharmacy';

  @override
  String get householdRecipes => 'Recipes';

  @override
  String get notifTitle => 'Notifications';

  @override
  String notifUnread(int count) {
    return '$count unread';
  }

  @override
  String get notifReadAloud => 'Read notifications aloud';

  @override
  String get notifEmptyTitle => 'No notifications right now.';

  @override
  String get notifEmptyBody =>
      'We\'ll let you know as soon as something needs your attention';

  @override
  String get notifBankSection => 'Bank transactions waiting for you';

  @override
  String get notifInsightsSection => 'Zad\'s insights';

  @override
  String get notifBrainSection => 'Zad\'s brain alerts';

  @override
  String get notifAppSection => 'App notifications';

  @override
  String get notifNotImportant => 'Not important';

  @override
  String get notifWrongNumber => 'The number is wrong';

  @override
  String get notifAlreadyKnew => 'I already knew';

  @override
  String notifOnAmazon(String name) {
    return '$name on Amazon';
  }

  @override
  String get notifBell => 'Notifications';

  @override
  String notifBellUnread(int count) {
    return 'Notifications — $count unread';
  }

  @override
  String get shopNoReach => 'Couldn\'t reach Zad right now. Try again.';

  @override
  String get shopAddHint => 'What do you need to buy?';

  @override
  String get shopAddTooltip => 'Add';

  @override
  String get shopAddProduct => 'Add a product to the list';

  @override
  String get shopSmartFill => 'Smart fill';

  @override
  String get shopWhatsApp => 'WhatsApp';

  @override
  String get shopPriorityHigh => 'Urgent';

  @override
  String get shopPriorityMedium => 'Medium';

  @override
  String get shopPriorityLow => 'Low';

  @override
  String get shopEmptyTitle => 'Nothing missing right now';

  @override
  String get shopEmptyBody =>
      'Add what you need to the shopping list and it shows up here with its picture';

  @override
  String get shopFilterEmptyTitle => 'Nothing with this priority';

  @override
  String get shopFilterEmptyBody => 'Try another priority.';

  @override
  String get shopBought => 'Bought';

  @override
  String get shopBasketTitle => 'Zad\'s smart basket';

  @override
  String shopBasketPartial(int priced, int lines) {
    return 'Estimate for $priced of $lines items — «Smart fill» estimates the rest';
  }

  @override
  String get shopBudgetLeftUnknown => 'Budget left: —';

  @override
  String shopBudgetLeft(String amount) {
    return 'Budget left: $amount';
  }

  @override
  String shopBudgetPct(int pct) {
    return '$pct% of the budget';
  }

  @override
  String get shopOverBudget => 'This list is over the budget you have left!';

  @override
  String get shopMayNeed => 'You may also need';

  @override
  String get shopAddToList => 'Add to list';

  @override
  String shopStockLow(String qty) {
    return 'Only $qty at home';
  }

  @override
  String shopStockEnough(String qty) {
    return '$qty at home — not short';
  }

  @override
  String shopRunsOutIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Runs out in $days days',
      one: 'Runs out in 1 day',
    );
    return '$_temp0';
  }

  @override
  String shopBoughtItem(String name) {
    return 'Bought $name';
  }

  @override
  String shopRemoveGroupTitle(String name) {
    return 'Remove $name from the list?';
  }

  @override
  String shopRemoveGroupBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lines will be removed together.',
      one: '1 line will be removed.',
    );
    return '$_temp0';
  }

  @override
  String get shopRemoveThem => 'Remove them';

  @override
  String shopGroupKinds(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count kinds',
      one: '$name · 1 kind',
    );
    return '$_temp0';
  }

  @override
  String get shopHideKinds => 'Hide kinds';

  @override
  String get shopShowKinds => 'Show kinds';

  @override
  String get shopFieldName => 'Product name';

  @override
  String get shopFieldQty => 'Quantity';

  @override
  String get shopFieldPrice => 'Estimated price';

  @override
  String get shopFieldStore => 'Store (optional)';

  @override
  String get pantryEmptyTitle => 'Your pantry is empty';

  @override
  String get pantryEmptyBody =>
      'Start adding products to organise your home\'s pantry';

  @override
  String get pantryScan => 'Scan';

  @override
  String get pantrySearchEmptyTitle => 'No results';

  @override
  String get pantrySearchEmptyBody => 'Try a different word';

  @override
  String get pantryAllOutTitle => 'What ran out is on your shopping list';

  @override
  String get pantryAllOutBody =>
      'Tick it there when you buy it and it comes back here';

  @override
  String get pantryScanTooltip => 'Scan the pantry';

  @override
  String get pantryAddManual => 'Add by hand';

  @override
  String pantryLowBanner(int count) {
    return 'Running low ($count)';
  }

  @override
  String get pantryUnspecified => ' (unspecified)';

  @override
  String get pantryToShopping => 'Add to shopping';

  @override
  String get pantryExpiringSoon => 'Expiring soon';

  @override
  String get pantrySuggestRecipe => 'Suggest a recipe';

  @override
  String get pantryExpired => 'Expired';

  @override
  String pantryDaysLeft(String days) {
    return '$days days left';
  }

  @override
  String get pantryLow => 'Low';

  @override
  String get pantryExpiredShort => 'Expired';

  @override
  String pantryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days',
      one: '1 day',
    );
    return '$_temp0';
  }

  @override
  String get pantryUseOne => 'Use one';

  @override
  String get pantryAddOne => 'Add one';

  @override
  String get pantryEditItem => 'Edit item';

  @override
  String get pantryOut => 'Out';

  @override
  String pantryKinds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kinds',
      one: '1 kind',
    );
    return '$_temp0';
  }

  @override
  String get pantryShowKinds => 'Show kinds';

  @override
  String get pantryUsedOne => 'Used one';

  @override
  String get pantryIncreaseOne => 'Add one';

  @override
  String pantryQty(String qty) {
    return 'Quantity: $qty';
  }

  @override
  String get pantryAdded => 'Added';

  @override
  String get pantryAddTitle => 'Add a new product';

  @override
  String get pantryClose => 'Close';

  @override
  String get pantryNameHint => 'e.g. milk';

  @override
  String get pantryUnit => 'Unit';

  @override
  String get pantryCategory => 'Section';

  @override
  String get pantryExpiryField => 'Expiry date (optional)';

  @override
  String get pantryOccasional => 'I buy it now and then';

  @override
  String get pantryOccasionalBody =>
      'It won\'t count as short when it runs out, and I won\'t remind you';

  @override
  String get pantryExpiryPick => 'Pick a date';

  @override
  String pantryExpiryEstimate(String date) {
    return 'Estimated: $date';
  }

  @override
  String get pantryExpiryEstimateNote =>
      'Leave it and I\'ll save this estimate; change it if you know the real date';

  @override
  String get pantryExpiryIn3Days => '3 days';

  @override
  String get pantryExpiryInWeek => 'A week';

  @override
  String get pantryExpiryInMonth => 'A month';

  @override
  String get pantryExpiryClear => 'Clear the date';

  @override
  String get notifNoneNew => 'No new notifications';

  @override
  String get pantryFinish => 'Used up';

  @override
  String pantryFinishedSnack(String name) {
    return '$name is used up';
  }

  @override
  String get pantryUndo => 'Undo';

  @override
  String get pantryDeleteItem => 'Delete item';

  @override
  String get pantryStarterTitle => 'Add your home\'s basics in one tap';

  @override
  String get pantryStarterBody =>
      'Tick what you have now; Zad keeps track and tells you before it runs out.';

  @override
  String pantryStarterAdd(int count) {
    return 'Add $count';
  }

  @override
  String get pantryStarterReceipt => 'Or photograph a receipt';

  @override
  String get introTitle => 'Tell me about you';

  @override
  String get introLead =>
      'Five questions and one optional, so I talk to you right and look after the people you care for.';

  @override
  String get introNameQuestion => 'What should I call you?';

  @override
  String get introNameHint => 'Your name or a nickname';

  @override
  String get introGenderQuestion => 'How should I address you?';

  @override
  String get introGenderMale => 'A man';

  @override
  String get introGenderFemale => 'A woman';

  @override
  String get introRoleQuestion => 'Who are you at home?';

  @override
  String get introRoleFather => 'Father';

  @override
  String get introRoleMother => 'Mother';

  @override
  String get introRoleHusband => 'Husband';

  @override
  String get introRoleWife => 'Wife';

  @override
  String get introRoleSon => 'Son';

  @override
  String get introRoleDaughter => 'Daughter';

  @override
  String get introRoleSingle => 'I live alone';

  @override
  String get introRoleStudent => 'Student';

  @override
  String get introRoleGrandparent => 'Grandparent';

  @override
  String get introRoleOther => 'Something else';

  @override
  String get introCaresQuestion => 'Who do you look after?';

  @override
  String get introCaresHint => 'Pick all that apply.';

  @override
  String get introCaresChildren => 'My children';

  @override
  String get introCaresParents => 'My parents';

  @override
  String get introCaresSpouse => 'My spouse';

  @override
  String get introCaresSiblings => 'My siblings';

  @override
  String get introCaresGrandparents => 'My grandparents';

  @override
  String get introCaresNobody => 'Nobody — just myself';

  @override
  String get introHouseholdQuestion => 'How many people live at home?';

  @override
  String get introHouseholdHint =>
      'Counting you. So I can work out what the home uses.';

  @override
  String get introHouseholdMany => '7 or more';

  @override
  String get introTraitsQuestion => 'What describes your home?';

  @override
  String get introTraitsHint => 'Optional. Pick what applies, or skip it.';

  @override
  String get introTraitNewlywed => 'Newly married';

  @override
  String get introTraitStudentAbroad => 'Studying abroad';

  @override
  String get introTraitSingleParent => 'Single parent';

  @override
  String get introTraitAlone => 'Just me at home';

  @override
  String get introPayDayQuestion => 'Which day of the month are you paid?';

  @override
  String get introPayDayHint => 'Optional — so I count your month from payday.';

  @override
  String get introPayDayNone => 'It varies / I\'d rather not say';

  @override
  String introPayDay(int day) {
    return 'Day $day';
  }

  @override
  String get introSave => 'Let\'s go';

  @override
  String get introSaveFailed =>
      'I couldn\'t save — check your connection and try again.';

  @override
  String get firstStepsTitle => 'First steps';

  @override
  String get firstStepsLead =>
      'Three steps in two minutes, and Zad starts working with you today.';

  @override
  String get firstStepsSpendTitle => 'Log your first expense';

  @override
  String get firstStepsSpendBody =>
      'Anything you spent today — coffee, a ride, bread. That\'s where Zad starts to understand your month.';

  @override
  String get firstStepsSpendDone => 'Logged ✓';

  @override
  String get firstStepsSpendAction => 'Log an expense';

  @override
  String get firstStepsAlertsTitle => 'Turn on notifications';

  @override
  String get firstStepsAlertsBody =>
      'So I can tell you when the budget is running low, and remind you of medicine and bills on time.';

  @override
  String get firstStepsAlertsDone => 'On ✓';

  @override
  String get firstStepsAlertsAction => 'Turn on';

  @override
  String get firstStepsTelegramTitle => 'Connect the Telegram bot';

  @override
  String get firstStepsTelegramBody =>
      'Without it, reminders and the «close your day» question won\'t reach you outside the app.';

  @override
  String get firstStepsGo => 'On to Zad';

  @override
  String get firstStepsLater => 'Finish later — open Zad';

  @override
  String get petLinesHungry =>
      'My tummy\'s rumbling… feed me?\nSo hungry, just a little something\nSmell food? No, that\'s me being hungry';

  @override
  String get petLinesThirsty =>
      'Thirsty… a little water?\nMy mouth is dry, water me\nOne glass of water and I\'m perfect';

  @override
  String get petLinesSleepy =>
      'Sleepy… good night\nYaaawn, carry on tomorrow?\nMy eyes are closing on their own…';

  @override
  String petLinesSad(String name) {
    return 'I missed you… and you forgot my food and water\n$name is a little sad… come sit with me';
  }

  @override
  String get petLinesHappy =>
      'I\'m happy with you\nThanks for remembering me\nYou\'re the best friend';

  @override
  String get petFirstMicHint =>
      'Try saying: “add an expense of 50”\nTap here and talk to me';

  @override
  String get petLinesIdleLogged =>
      'How\'s your day?\nI\'m here if you need me\nYou logged today — well done';

  @override
  String get petLinesIdleNotLogged =>
      'Logged your spending today?\nJust one expense and I\'ll be proud of you';

  @override
  String get petLinesFed => 'Yum yum!\nThank you\nBest meal ever';

  @override
  String get petLinesFull => 'I\'m full\nI can\'t eat any more';

  @override
  String get petLinesWatered => 'Ahh, refreshed!\nMuch better';

  @override
  String get petLinesNotThirsty => 'I don\'t want water now\nI\'ve had enough';

  @override
  String get petLinesPetted => 'Hehe, that tickles\nMore! More!\nLove you';

  @override
  String get cookDone => 'Cooked it';

  @override
  String get cookSheetTitle => 'Take what you used off the pantry';

  @override
  String get cookSheetHint =>
      'These are my guesses — change them if you used more or less.';

  @override
  String cookConfirm(int count) {
    return 'Take off $count';
  }

  @override
  String get cookNothing =>
      'None of this recipe\'s ingredients are in your pantry.';

  @override
  String cookDoneSnack(int count) {
    return 'Took $count off the pantry';
  }

  @override
  String get cookLess => 'Less';

  @override
  String get cookMore => 'More';

  @override
  String get profileRegionTitle => 'Your region';

  @override
  String get profileRegionHijazi => 'Hijazi';

  @override
  String get profileRegionNajdi => 'Najdi';

  @override
  String get profileRegionEast => 'Eastern';

  @override
  String get profileRegionSouth => 'Southern';

  @override
  String get profileRegionGeneral => 'General';

  @override
  String get pantryCatAll => 'All';

  @override
  String get pantryCatGrocery => 'Grocery';

  @override
  String get pantryCatVegetables => 'Vegetables';

  @override
  String get pantryCatFruit => 'Fruit';

  @override
  String get pantryCatMeat => 'Meat';

  @override
  String get pantryCatDairy => 'Dairy';

  @override
  String get pantryCatDrinks => 'Drinks';

  @override
  String get pantryCatCare => 'Personal care';

  @override
  String get pantryCatOther => 'Other';

  @override
  String get pantryUnitPiece => 'Piece';

  @override
  String get pantryUnitKilo => 'kg';

  @override
  String get pantryUnitGram => 'g';

  @override
  String get pantryUnitLitre => 'Litre';

  @override
  String get pantryUnitCan => 'Can / box';

  @override
  String get pantryUnitBag => 'Bag';

  @override
  String get pantryUnitBottle => 'Bottle';

  @override
  String get pantryUnitCrate => 'Crate';

  @override
  String get shopShareHeader => 'Zad shopping list:';

  @override
  String shopShareTotal(String total, String currency) {
    return 'Total: $total $currency';
  }

  @override
  String shopShareEstimate(int priced, int all) {
    return '(estimate for $priced of $all items)';
  }

  @override
  String get agentToolSetAppSetting => 'Changed a setting';

  @override
  String get agentToolDeleteMemory => 'Forgot a note';

  @override
  String get agentToolRestoreDeleted => 'Brought back something deleted';

  @override
  String get agentToolMarkSubscriptionPaid => 'Paid a subscription';

  @override
  String get agentToolAddShortages => 'Shortages to the list';

  @override
  String get agentToolSnoozeDose => 'Put a dose off';

  @override
  String get agentToolReportPrice => 'Reported a price';

  @override
  String get agentToolClearPlaceVisits => 'Cleared places visited';

  @override
  String get agentToolRateRecipe => 'Rated a recipe';

  @override
  String get agentToolDismissInsight => 'Closed an insight';

  @override
  String get rewardsCardTitle => 'Zad rewards';

  @override
  String get rewardsCardBody =>
      'Watch an ad for extra messages, or subscribe and skip the ads.';

  @override
  String get rewardsSubscribe => 'Go Zad Premium';

  @override
  String get rewardsTelegram => 'Zad bot on Telegram';

  @override
  String get profileTelegramSubtitle =>
      'Link your account so reminders reach you';

  @override
  String get profileExportTitle => 'Export my data';

  @override
  String get profileExportSubtitle =>
      'A copy of everything Zad knows about you';

  @override
  String get profileExportFailed => 'Couldn\'t prepare the file, try again';

  @override
  String get profileExportSubject => 'My data from Zad';

  @override
  String get homeCareRenewsToday => 'Renews today';

  @override
  String get homeCareRenewsTomorrow => 'Renews tomorrow';

  @override
  String homeCareRenewsInDays(Object days) {
    return 'Renews in $days days';
  }

  @override
  String homeCareDoseAt(Object time) {
    return 'Dose at $time';
  }

  @override
  String get homeCareDoseNow => 'Dose due now';

  @override
  String get introSayPantry => 'This fridge is mine!';

  @override
  String get introSayFamily => 'The whole house in one hand';

  @override
  String get introSayAssistant => 'I learn from you every day';

  @override
  String get introSayBudget => 'And we save together';

  @override
  String get authZadoWatching =>
      'Zado watches what you type… except the password.';

  @override
  String get authZadoNotLooking => 'Not looking, promise';

  @override
  String authZadoHello(String name) {
    return 'Hi $name!';
  }

  @override
  String get consentTitle => 'Before we start, here is our deal';

  @override
  String consentVersionLine(String terms, String updated) {
    return 'Terms $terms and Privacy Policy 4.0 · $updated';
  }

  @override
  String get consentPoint1Lead => 'We only keep what you enter.';

  @override
  String get consentPoint1Body =>
      'Your account, money, pantry, medicines, appointments and family chat, so Zad can help you with them.';

  @override
  String get consentPoint2Lead => 'Every permission is yours to give.';

  @override
  String get consentPoint2Body =>
      'Bank notifications, location, camera and microphone: each one is asked for when you use the feature, and you can switch it off at any time.';

  @override
  String get consentPoint3Lead => 'We never sell your data.';

  @override
  String get consentPoint3Body =>
      'And we never read bank passwords, card numbers or OTP codes.';

  @override
  String get consentPointAiLead =>
      'What you send goes to outside AI providers.';

  @override
  String get consentPointAiBody =>
      'To understand you and answer, what you type or say, your bank messages and your receipts are sent to third-party AI providers (such as Google and Groq) to be processed, and for nothing else.';

  @override
  String get consentPoint4Lead => 'The AI helps, and it can be wrong.';

  @override
  String get consentPoint4Body =>
      'Check the numbers before any decision; Zad is not a bank or a financial adviser.';

  @override
  String get consentPoint5Lead => 'The free plan has ads';

  @override
  String get consentPoint5Body =>
      ' from Google. Children\'s accounts have no ads at all.';

  @override
  String get consentPoint6Lead => 'Your data is yours.';

  @override
  String get consentPoint6Body =>
      'Export it at any time, or delete your account; deletion completes after 14 days, during which you can come back.';

  @override
  String get consentPoint7Lead => 'Zad is for adults, 18 and over.';

  @override
  String get consentPoint7Body =>
      'Children join as members of their guardian\'s family.';

  @override
  String get consentLegalToggle => 'Full legal text (in English)';

  @override
  String get consentPrivacyLink => 'Privacy Policy';

  @override
  String get consentTermsLink => 'Terms of Use';

  @override
  String get consentTermsVersion => '2.2';

  @override
  String get consentTermsUpdated => 'November 2026';

  @override
  String get worldLabelBrain => 'Zad\'s brain';

  @override
  String get worldLabelChef => 'Chef Zad';

  @override
  String get worldLabelInv => 'Pantry';

  @override
  String get worldLabelShop => 'Shopping';

  @override
  String get worldLabelTx => 'Transactions';

  @override
  String get worldLabelBudget => 'Budget';

  @override
  String get worldLabelStmt => 'Statement';

  @override
  String get worldLabelSubs => 'Subscriptions';

  @override
  String get worldLabelPh => 'Pharmacy';

  @override
  String get worldLabelAppt => 'Appointments';

  @override
  String get worldLabelMaint => 'Maintenance';

  @override
  String get worldLabelDocs => 'Documents';

  @override
  String get worldLabelPlaces => 'My places';

  @override
  String get worldLabelComp => 'Zad\'s companion';

  @override
  String get worldLabelChat => 'Chat';

  @override
  String get worldLabelNotif => 'Notifications';

  @override
  String get worldLabelProfile => 'My account';

  @override
  String get worldLabelPrem => 'Premium';

  @override
  String get worldLabelTas => 'Tasbih garden';

  @override
  String get worldLabelGames => 'Zado\'s games';

  @override
  String get worldLabelPrices => 'Today\'s prices';

  @override
  String get worldLabelOffers => 'My offers';

  @override
  String get worldLabelAch => 'Achievements';

  @override
  String get worldLinksTitle => 'Connected to';

  @override
  String get worldLinksHint => 'What happens here affects:';

  @override
  String get worldBack => 'Back';

  @override
  String pantryWorldEyebrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items',
      one: '1 item',
      zero: 'No items yet',
    );
    return '$_temp0';
  }

  @override
  String pantryWorldState(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count things are running out',
      one: '1 thing is running out',
      zero: 'Nothing is running out',
    );
    return '$_temp0';
  }

  @override
  String pantryLegendLow(int count) {
    return '$count running out';
  }

  @override
  String pantryLegendExpiring(int count) {
    return '$count expiring soon';
  }

  @override
  String pantryLegendOk(int count) {
    return '$count fine';
  }

  @override
  String get brainWorldState => 'Connected and learning';

  @override
  String brainWorldEyebrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items connected',
      one: '1 item connected',
      zero: 'Nothing connected yet',
    );
    return '$_temp0';
  }

  @override
  String get brainFilterAll => 'All';

  @override
  String get brainFilterLabel => 'Area filters';

  @override
  String get brainNetworkEmptyTitle => 'Zad is still learning about you';

  @override
  String get brainNetworkEmptyMessage =>
      'Log your spending or add pantry items and medicines, and this network grows.';

  @override
  String get brainCardsTitle => 'Inside Zad\'s brain';

  @override
  String get brainCardStaffTitle => 'Zad\'s team';

  @override
  String get brainCardStaffBody =>
      'What the staff noticed on the morning round of your home, money and family';

  @override
  String get brainCardMemoryTitle => 'What Zad knows about me';

  @override
  String get brainCardMemoryBody =>
      'What Zad remembers about you and talks to you from — correct it or let it forget';

  @override
  String get brainCardGraphTitle => 'Zad\'s network';

  @override
  String get brainCardGraphBody =>
      'The people, places and things Zad knows and how they connect — export to Obsidian';

  @override
  String get brainCardMapTitle => 'Zad\'s map';

  @override
  String get brainCardMapBody =>
      'How your budget, subscriptions and home connect — full screen';

  @override
  String get brainCardLogTitle => 'Zad\'s change log';

  @override
  String get brainCardLogBody =>
      'Everything Zad recorded or changed for you, with undo if it got it wrong';

  @override
  String get brainCardHealthTitle => 'Zad\'s brain health';

  @override
  String get brainCardHealthBody =>
      'Whether Zad is working in the background or stopped, and why';

  @override
  String brainTelemetryLinks(int active, int total) {
    return 'Links: $active/$total';
  }

  @override
  String get brainTelemetryDecisions => 'Decisions today';

  @override
  String get brainTelemetryGauge => 'Stability';

  @override
  String get brainTelemetryStable => 'Stable';

  @override
  String get brainTelemetryAlert => 'Alert';

  @override
  String get zadStatusTitle => 'Zad status';

  @override
  String get zadStatusAllGood => 'Zad is working and watching';

  @override
  String get zadStatusNeedsFix =>
      'Something has stopped and needs one step from you';

  @override
  String zadStatusAllButOne(String what) {
    return 'All working except: $what';
  }

  @override
  String get zadStatusWorking => 'Working';

  @override
  String get zadStatusStopped => 'Stopped';

  @override
  String get zadStatusMaybe => 'May stop';

  @override
  String get zadStatusBank => 'Bank message reading';

  @override
  String get zadStatusBankOk =>
      'Zad is reading your bank messages and logging them.';

  @override
  String get zadStatusBankOff =>
      'Bank message reading is off. Turn it on so your balance and spending update by themselves.';

  @override
  String get zadStatusBankStalled =>
      'The service has not seen a notification for a while. If it is on: switch it off and on again on the screen that opens.';

  @override
  String get zadStatusBankSilent =>
      'On, but no message has arrived yet. If you expect a bank message and it did not come: switch it off and on again.';

  @override
  String get zadStatusNotifications => 'Notifications';

  @override
  String get zadStatusNotificationsOk =>
      'Dose, bill and budget alerts reach you.';

  @override
  String get zadStatusNotificationsOff =>
      'Notifications are off, so dose and bill alerts will not reach you.';

  @override
  String get zadStatusLocation => 'Location';

  @override
  String get zadStatusLocationOk =>
      'Location is on; deals and nearby shops are worked out from where you are.';

  @override
  String get zadStatusLocationServiceOff =>
      'Location is switched off on the phone, so readings will not be from where you really are.';

  @override
  String get zadStatusLocationDenied =>
      'Zad is not allowed to know where you are, so deals and nearby shops will not work.';

  @override
  String get zadStatusBackground => 'Location all the time';

  @override
  String get zadStatusBackgroundOk =>
      'Street alerts work even with the app closed.';

  @override
  String get zadStatusBackgroundOff =>
      'Without \"all the time\", street alerts will not work while the app is closed.';

  @override
  String get zadStatusBattery => 'Battery saver';

  @override
  String get zadStatusBatteryOk =>
      'The phone is not restricting Zad in the background.';

  @override
  String get zadStatusBatteryWarn =>
      'The phone may stop Zad in the background. Choose \"Unrestricted\" so reading does not cut out.';

  @override
  String get zadStatusFixOpenSettings => 'Open settings';

  @override
  String get zadStatusFixAllow => 'Allow';

  @override
  String get zadStatusFixLocationOn => 'Turn location on';

  @override
  String get zadStatusFixBattery => 'Remove limits';

  @override
  String get zadStatusFixPaste => 'Share or paste the message here';

  @override
  String get pasteMessageTitle => 'Paste the bank message';

  @override
  String get pasteMessageBody =>
      'Copy the bank or bill message and paste it here, or share it to Zad from your messages. Zad asks you before saving anything.';

  @override
  String get pasteMessageHint => 'Paste the message here';

  @override
  String get pasteMessageSend => 'Send to Zad';

  @override
  String get pasteMessageSent =>
      'Zad got it — it will ask you before saving anything';

  @override
  String get pasteMessageFailed => 'It was not sent — try again';

  @override
  String get rescueBankTitle => 'Bank message reading stopped';

  @override
  String get rescueBankBody =>
      'The phone shut Zad down in the background, so new payments are not being recorded. Turn notification access back on and remove the battery limits.';

  @override
  String get rescueLocationTitle => 'Location was switched off for Zad';

  @override
  String get rescueLocationBody =>
      'Without location, store and area alerts do not work. Allow it again.';

  @override
  String get rescueOpenListener => 'Notification access';

  @override
  String get rescueBattery => 'Battery limits';

  @override
  String get rescueAutostart => 'Autostart';

  @override
  String get gamesHubButton => 'Zado\'s games';

  @override
  String get gamesHubTitle => 'Zado\'s games';

  @override
  String get gamesBackTooltip => 'Back';

  @override
  String get gamesHubIntro => 'Play, keep the streak, earn seeds';

  @override
  String gamesHubToday(int target, String game) {
    return 'Today\'s challenge: $target points in \"$game\"';
  }

  @override
  String gamesHubWeekly(int days, int goal) {
    return 'Weekly box: $days of $goal days in a row';
  }

  @override
  String gamesHubStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days in a row',
      one: '1 day',
      zero: 'Start your streak today',
    );
    return '$_temp0';
  }

  @override
  String gamesHubBest(int score) {
    return 'Best: $score';
  }

  @override
  String get gamesHubNotPlayed => 'Not played yet';

  @override
  String get gamesHubPlay => 'Play';

  @override
  String get gamesHubChallengeDone => 'Today\'s challenge done';

  @override
  String get gameNameBall => 'Catch the ball';

  @override
  String get gameNameRun => 'Zado\'s Hop';

  @override
  String get gameNameSort => 'Zado Sorts';

  @override
  String get gameNameStar => 'Catch the Stars';

  @override
  String get gameBlurbBall =>
      'A ball keeps dodging: catch it fast and build a combo';

  @override
  String get gameBlurbRun =>
      'Jump the crates, grab seeds, the pace keeps rising';

  @override
  String get gameBlurbSort => 'Merge matching seeds, a new puzzle every day';

  @override
  String get gameBlurbStar => 'Move Zado and catch the stars before they land';

  @override
  String gameBest(int score) {
    return 'Best: $score';
  }

  @override
  String get gameNewBest => 'New best!';

  @override
  String get gameEndTitle => 'Round over';

  @override
  String gameEndScore(int score) {
    return '$score points';
  }

  @override
  String gameChallenge(int target) {
    return 'Today\'s challenge: reach $target points';
  }

  @override
  String gameChallengeProgress(int done, int target) {
    return '$done of $target';
  }

  @override
  String get gameChallengeDone => 'Challenge done today, well played!';

  @override
  String gameSeedsGranted(int count) {
    return '+$count seeds';
  }

  @override
  String gameSeedsLeft(int count) {
    return '$count seeds left today';
  }

  @override
  String get gameSeedsCapped => 'Daily seed limit reached';

  @override
  String get gameDouble => 'Double the seeds';

  @override
  String get gameDoubleHint => 'With a short ad';

  @override
  String get gameContinue => 'Continue from here';

  @override
  String get gameContinueHint => 'With a short ad, once per round';

  @override
  String get gameAdUnavailable => 'No ad available right now';

  @override
  String get gameAdDismissed =>
      'The ad was closed early. Watch it to the end to double the seeds';

  @override
  String get gameAdFailed => 'The ad didn\'t load. Try again in a moment';

  @override
  String get gameAgain => 'Play again';

  @override
  String get gameDone => 'Done';

  @override
  String get gamePaused => 'Game paused';

  @override
  String get gameResume => 'Resume';

  @override
  String gameScoreSemantics(int score) {
    return 'Score $score';
  }

  @override
  String gameCombo(int n) {
    return 'Combo ×$n';
  }

  @override
  String gameLevel(int n) {
    return 'Level $n';
  }

  @override
  String gameLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count lives',
      one: '1 life',
      zero: 'No lives left',
    );
    return '$_temp0';
  }

  @override
  String runGameTitle(String name) {
    return '$name\'s Hop';
  }

  @override
  String runGameHint(String name) {
    return 'Tap the screen to make $name jump';
  }

  @override
  String runGameHit(String name) {
    return '$name bumped!';
  }

  @override
  String runGameSeedsSemantics(int count) {
    return 'Seeds $count';
  }

  @override
  String get sortGameTitle => 'Zado Sorts';

  @override
  String get sortGameHint =>
      'Swipe any way or use the arrows, and merge matching seeds';

  @override
  String get sortGameDaily => 'Today\'s puzzle';

  @override
  String get sortGameStuck => 'No moves left';

  @override
  String get sortGameLeft => 'Left';

  @override
  String get sortGameRight => 'Right';

  @override
  String get sortGameUp => 'Up';

  @override
  String get sortGameDown => 'Down';

  @override
  String sortGameTile(int value) {
    return 'Seed of level $value';
  }

  @override
  String sortGameStage(int stage) {
    return 'Stage $stage';
  }

  @override
  String get starGameTitle => 'Catch the Stars';

  @override
  String starGameHint(String name) {
    return 'Drag $name left and right to catch the stars';
  }

  @override
  String get starGameOver => 'The stars got away';

  @override
  String shopWorldEyebrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count things missing',
      one: '1 thing missing',
      zero: 'Nothing missing',
    );
    return '$_temp0';
  }

  @override
  String shopWorldStores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'From $count shops',
      one: 'From 1 shop',
    );
    return '$_temp0';
  }

  @override
  String get shopWorldAnyStore => 'From any shop';

  @override
  String get shopWorldDone => 'The list is empty';

  @override
  String get shopGroupAnyStore => 'Any shop';

  @override
  String shopPantryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items in the pantry',
      one: '1 item in the pantry',
      zero: 'The pantry is empty',
    );
    return '$_temp0';
  }

  @override
  String apptWorldToday(String weekday) {
    return 'Today is $weekday';
  }

  @override
  String apptWorldNext(String title, String when) {
    return '$title $when';
  }

  @override
  String get apptWorldNone => 'Nothing coming up';

  @override
  String get apptNextLabel => 'Next up';

  @override
  String get apptInNow => 'now';

  @override
  String apptInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count minutes',
      one: 'in 1 minute',
    );
    return '$_temp0';
  }

  @override
  String apptInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count hours',
      one: 'in 1 hour',
    );
    return '$_temp0';
  }

  @override
  String apptInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'in $count days',
      one: 'in 1 day',
    );
    return '$_temp0';
  }

  @override
  String phEyebrowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count medicines',
      one: '1 medicine',
    );
    return '$_temp0';
  }

  @override
  String get phFamilyEyebrow => 'Family pharmacy';

  @override
  String phMemberState(String name) {
    return '$name\'s schedule';
  }

  @override
  String get phNoDosesToday => 'No doses today';

  @override
  String phDoseDueNow(String name) {
    return '$name is due now';
  }

  @override
  String phNextDose(String when) {
    return 'Next dose $when';
  }

  @override
  String phDoseMissedLine(String name) {
    return 'You missed $name';
  }

  @override
  String get phDosesDone => 'Today\'s doses are done';

  @override
  String get phPeriodMorning => 'in the morning';

  @override
  String get phPeriodNoon => 'at noon';

  @override
  String get phPeriodAfternoon => 'in the afternoon';

  @override
  String get phPeriodNight => 'at night';

  @override
  String phClockWords(String hour, String minutes, String period) {
    return '$hour$minutes $period';
  }

  @override
  String get phDoseTaken => 'Taken';

  @override
  String get phDoseDue => 'Due now';

  @override
  String get phDoseMissed => 'Missed';

  @override
  String get phDoseUpcoming => 'Coming up';

  @override
  String get phDoseSnoozed => 'Snoozed';

  @override
  String get phDosePassed => 'Time passed';

  @override
  String get phSnooze => 'Later';

  @override
  String get phTake => 'Take';

  @override
  String get phTakeFor => 'Mark taken';

  @override
  String phForPerson(String name) {
    return 'For $name';
  }

  @override
  String get phCourseDone => 'Course finished';

  @override
  String phExpiredAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Expired $count days ago',
      one: 'Expired 1 day ago',
    );
    return '$_temp0';
  }

  @override
  String phExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Expires in $count days',
      one: 'Expires in 1 day',
    );
    return '$_temp0';
  }

  @override
  String phRemaining(int count, String unit) {
    return '$count $unit left';
  }

  @override
  String phSupplyDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Lasts $count days',
      one: 'Lasts 1 day',
      zero: 'Lasts under a day',
    );
    return '$_temp0';
  }

  @override
  String get phDelete => 'Delete';

  @override
  String get phBadDoseTime => 'A dose time is not understood — fix it';

  @override
  String get phNoSchedule => 'No times — I won\'t remind you';

  @override
  String get phSetTimes => 'Set times';

  @override
  String get phConfirmQtyBadge => 'Quantity needs confirming';

  @override
  String get phTakeDose => 'Take a dose';

  @override
  String get phRefill => 'Reorder';

  @override
  String get phToShopping => 'Add to shopping';

  @override
  String get phHowMuchLeft => 'How much is really left?';

  @override
  String phAddedToShopping(String name) {
    return 'Added $name to the shopping list';
  }

  @override
  String get phDosesToday => 'Today\'s doses';

  @override
  String get phNoDosesLeft => 'No doses left today.';

  @override
  String get phNoTimesYet =>
      'No medicine has times yet — set times on one below and I will remind you.';

  @override
  String get phLoadFailed => 'Couldn\'t load the medicines';

  @override
  String get phEmptyTitle => 'No medicines yet';

  @override
  String get phPullRetry => 'Pull down to try again.';

  @override
  String get phEmptyGuide =>
      'Add it with the button, photograph the box, or tell Zad: \"I take Concor one tablet morning and night\" and it will log it with its times.';

  @override
  String get phMedicines => 'Medicines';

  @override
  String phTimesTitle(String name) {
    return '$name times';
  }

  @override
  String get phTimesHint =>
      'I will remind you at each time, and you can log the dose in one tap.';

  @override
  String get phSaveTimes => 'Save times';

  @override
  String get phAdherence => 'Dose adherence';

  @override
  String get phAdherenceWaiting => 'Waiting for the first dose';

  @override
  String get phCountTotal => 'Medicines';

  @override
  String get phCountExpiring => 'Expiring soon';

  @override
  String get phCountLow => 'Low stock';

  @override
  String phExpiredBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count expired medicines — dispose of them safely',
      one: '1 expired medicine — dispose of it safely',
    );
    return '$_temp0';
  }

  @override
  String get phExpiringHeading => 'Expiring soon — dispose of them safely';

  @override
  String get phCostSpending => 'Health spending this month';

  @override
  String get phCostBoxes => 'Medicine box prices';

  @override
  String get phTabMe => 'Me';

  @override
  String get phTabMember => 'Member';

  @override
  String get phMemberFallback => 'the member';

  @override
  String phHeadNote(String name) {
    return 'You are the family head — you see $name\'s schedule, edit it and mark a dose if you helped';
  }

  @override
  String phReadOnlyNote(String name) {
    return '$name\'s schedule is for following only — the family head edits';
  }

  @override
  String phAddFor(String name) {
    return 'Medicine for $name';
  }

  @override
  String phMemberLoadFailed(String name) {
    return 'Couldn\'t load $name\'s medicines';
  }

  @override
  String get phMemberEmptyTitle => 'No medicines you can see yet';

  @override
  String get phMemberEmptyGuide =>
      'Each person\'s medicines show here once they agree — ask to follow from their page in My Family';

  @override
  String phMemberDoses(String name) {
    return '$name\'s doses today';
  }

  @override
  String get phEdit => 'Edit';

  @override
  String phEditTitle(String name) {
    return 'Edit $name';
  }

  @override
  String get phPhoto => 'Photograph a medicine';

  @override
  String get phAdd => 'Add';

  @override
  String get phScanUnclear =>
      'Couldn\'t read the box clearly — try a better angle';

  @override
  String get phScanOk => 'Medicine details read';

  @override
  String get phScanReading => 'Reading the medicine box with AI...';

  @override
  String get phScanBtn => 'Scan the box with the camera';

  @override
  String get phAddTitle => 'Add a medicine';

  @override
  String get phReviewTitle => 'Review the medicine';

  @override
  String get phReadFromBox =>
      'Read from the box — fix anything wrong before you save.';

  @override
  String get phFieldName => 'Medicine name';

  @override
  String get phCareTitle => 'Who gets the reminders?';

  @override
  String get phCareHint =>
      'Dose and missed-dose reminders go to that person and say whose medicine it is. With no choice they stay with you.';

  @override
  String phCareFor(String person) {
    return '$person\'s medicines';
  }

  @override
  String get phCarePending =>
      'Waiting for a yes — reminders stay with you until then';

  @override
  String get phCareAccepted => 'Accepted — reminders go there';

  @override
  String get phCareDeclined => 'Declined — reminders stay with you';

  @override
  String phCareRequest(String owner, String person) {
    return '$owner asked you to look after the reminders for $person\'s medicines';
  }

  @override
  String phCareMine(String person) {
    return 'You look after the reminders for $person\'s medicines';
  }

  @override
  String get phCareOwner => 'The head of the family';

  @override
  String get phCareAccept => 'Accept';

  @override
  String get phCareReject => 'I can\'t';

  @override
  String get phCareStop => 'Stop looking after it';

  @override
  String get phCareFailed => 'Not saved — check the connection and try again';

  @override
  String get phFieldForWhom => 'For whom? (leave empty if it is yours)';

  @override
  String get phHintPeople => 'Mum, Dad, Youssef…';

  @override
  String get phFieldDosageNote => 'Dosage (e.g. after food)';

  @override
  String get phFieldTimesOptional => 'Dose times (optional)';

  @override
  String get phTimesNone => 'No times, no reminders — pick the times yourself.';

  @override
  String get phFieldAmount => 'Amount';

  @override
  String phFieldAmountCur(String currency) {
    return 'Amount ($currency)';
  }

  @override
  String get phMoreDetails => 'More details (optional)';

  @override
  String get phSave => 'Save';

  @override
  String get phCancel => 'Cancel';

  @override
  String get phConfirm => 'Confirm';

  @override
  String get phPickTime => 'Pick a dose time';

  @override
  String get phAddTime => 'Add a time';

  @override
  String get phPickExpiry => 'Expiry date — tap to pick';

  @override
  String get phFieldQty => 'Quantity left';

  @override
  String get phFieldUnit => 'Unit';

  @override
  String get phFieldDailyCount => 'Doses a day';

  @override
  String phFieldPerDose(String unit) {
    return 'How many $unit per dose?';
  }

  @override
  String get phPresetMorning => 'Morning';

  @override
  String get phPresetNoon => 'Noon';

  @override
  String get phPresetEvening => 'Evening';

  @override
  String get phPresetBed => 'Bedtime';

  @override
  String get phFieldIngredient => 'Active ingredient';

  @override
  String get phFieldDosageFreq => 'Dosage (e.g. a tablet every 8 hours)';

  @override
  String get phChronic => 'Chronic medicine / monthly repeat prescription';

  @override
  String get phForFamilyMember => 'For which family member';

  @override
  String get phNone => 'None';

  @override
  String phDeleteBody(String name) {
    return 'Delete \"$name\" from the pharmacy?';
  }

  @override
  String phQtyCurrent(String name, int count, String unit) {
    return '$name — recorded quantity: $count $unit';
  }

  @override
  String get phPerDoseHelp =>
      'Without this I can\'t work out how many days the stock lasts';

  @override
  String phRefillTitle(String name) {
    return 'Reorder $name';
  }

  @override
  String phAddedQty(String unit) {
    return 'Quantity added ($unit)';
  }

  @override
  String get phPrice => 'Price';

  @override
  String get phExpiryDate => 'Expiry date';

  @override
  String get phAlarmHint =>
      'Turn on \"Exact alarms\" in Settings so dose reminders ring on time';

  @override
  String get phErrNotHead =>
      'Only the family head can edit a family member\'s medicines.';

  @override
  String get phErrOffline =>
      'No internet right now — nothing was saved. Try again when it is back.';

  @override
  String get phErrNotFound =>
      'That medicine is no longer there — refresh the page.';

  @override
  String get phErrDuplicate =>
      'This member already has a medicine with that name.';

  @override
  String get phErrRejected => 'The server refused to save. Try again.';

  @override
  String get tasEyebrow => 'A flower every 33 · a new tree stage every 99';

  @override
  String tasStateLine(int count, int flowers) {
    return '$count tasbih · $flowers flowers';
  }

  @override
  String get tasStateEmpty => 'Say your first tasbih and flowers will bloom';

  @override
  String get tasTabMine => 'My garden';

  @override
  String get tasTabFamily => 'Family trees';

  @override
  String get tasTabChallenges => 'Challenges';

  @override
  String get tasStage1 => 'Seed';

  @override
  String get tasStage2 => 'Sprout';

  @override
  String get tasStage3 => 'Sapling';

  @override
  String get tasStage4 => 'Tree';

  @override
  String get tasStage5 => 'Fruiting tree';

  @override
  String get tasStatLevel => 'Stage';

  @override
  String tasStatLevelValue(int level) {
    return '$level/5';
  }

  @override
  String get tasStatTotal => 'All-time';

  @override
  String get tasStatStreak => 'Streak';

  @override
  String get tasStatFlowers => 'Flowers';

  @override
  String get tasStatSession => 'This session';

  @override
  String tasNext(int score, int next) {
    return '$score / $next to the next stage';
  }

  @override
  String get tasComplete => 'Complete!';

  @override
  String tasStreakDays(int days) {
    return '$days days in a row';
  }

  @override
  String get tasTapLabel => 'Count';

  @override
  String get tasReset => 'Reset';

  @override
  String get tasCycle => 'Cycle';

  @override
  String get tasLevelUp => 'Your tree grew!';

  @override
  String get tasBloom => 'A new flower bloomed!';

  @override
  String tasSeedsGranted(int seeds) {
    return '+$seeds seeds';
  }

  @override
  String tasMyTrees(int count) {
    return 'My trees ($count)';
  }

  @override
  String get tasNewTree => 'New tree';

  @override
  String get tasNoTreeTitle => 'No tree yet';

  @override
  String get tasNoTreeMsg => 'Plant your first tree and start counting.';

  @override
  String get tasTreeNameLabel => 'Tree name';

  @override
  String get tasRenameTitle => 'Name the tree';

  @override
  String get tasNewTreeHint => 'Add a new tree to your garden!';

  @override
  String get tasTreeNameExample => 'e.g. the apple tree';

  @override
  String get tasCancel => 'Cancel';

  @override
  String get tasSave => 'Save';

  @override
  String get tasAdd => 'Add';

  @override
  String get tasLeaderboard => 'Leaderboard';

  @override
  String get tasShare => 'Share the ranking';

  @override
  String get tasNoTreesTitle => 'No trees yet';

  @override
  String get tasNoTreesMsg =>
      'As soon as someone in the family counts, their tree shows up here.';

  @override
  String tasMemberTrees(int trees, int mature) {
    return '$trees trees | $mature fruiting';
  }

  @override
  String get tasUnit => 'tasbih';

  @override
  String get tasChallengesTitle => 'Family challenges';

  @override
  String get tasChallengesTagline => 'Challenge your family to count!';

  @override
  String get tasNewChallenge => 'New challenge';

  @override
  String get tasNoChallengesTitle => 'No challenges right now';

  @override
  String get tasNoChallengesAdmin =>
      'Tap + to start the family\'s first challenge.';

  @override
  String get tasNoChallengesMember => 'Ask the admin to start a new challenge!';

  @override
  String get tasOngoing => 'Ongoing';

  @override
  String get tasChallengeTitleLabel => 'Challenge title';

  @override
  String get tasChallengeDescLabel => 'Description (optional)';

  @override
  String get tasChallengeTargetLabel => 'Goal (number of tasbih)';

  @override
  String get tasNightSky => 'The garden at night';

  @override
  String get tasDaySky => 'The garden by day';

  @override
  String txWorldEyebrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count transactions',
      one: '1 transaction',
      zero: 'No transactions yet',
    );
    return '$_temp0';
  }

  @override
  String txWorldState(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count logged themselves today',
      one: '1 logged itself today',
      zero: 'Nothing logged itself today',
    );
    return '$_temp0';
  }

  @override
  String get txSourceBank => 'A bank message';

  @override
  String txSourceBankNamed(String bank) {
    return '$bank · message';
  }

  @override
  String get txSourceReceipt => 'A photographed receipt';

  @override
  String get txSourceVoice => 'You said it';

  @override
  String get txSourceStatement => 'From a statement';

  @override
  String get txSourcePharmacy => 'Pharmacy refill';

  @override
  String get txSourceManual => 'Typed by you';

  @override
  String budgetWorldUntil(int day) {
    return 'Until day $day';
  }

  @override
  String budgetWorldDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days left',
      one: '1 day left',
      zero: 'Last day',
    );
    return '$_temp0';
  }

  @override
  String budgetWorldState(String amount, String perDay) {
    return '$amount available · $perDay a day';
  }

  @override
  String budgetWorldAvailable(String amount) {
    return '$amount available';
  }

  @override
  String statementWorldStateLess(int pct) {
    return 'You spent $pct% less than the same days last month';
  }

  @override
  String statementWorldStateMore(int pct) {
    return 'You spent $pct% more than the same days last month';
  }

  @override
  String get statementWorldStateSame =>
      'Your spending is level with last month';

  @override
  String get statementWorldStateNone =>
      'Import a statement to see where your money goes';

  @override
  String get statementWorldBreakdownTitle =>
      'Where your money comes from and goes';

  @override
  String get statementWorldIn => 'Income';

  @override
  String get statementWorldEmptyTitle => 'Nothing this month yet';

  @override
  String get statementWorldEmptyBody =>
      'Import a statement or log a transaction and your income and spending by category show up here.';

  @override
  String get statementPickBody =>
      'Choose your statement: a PDF from your bank app, a photo, or a CSV file. Zad reads the entries and checks them against the statement balance, and nothing is saved until you review it.';

  @override
  String get statementReading =>
      'Reading the statement… a long one takes a minute';

  @override
  String get statementPickButton => 'Choose statement';

  @override
  String get statementMapIntro =>
      'Say which column of the file is which — files differ from bank to bank';

  @override
  String get statementMapDate => 'Date column';

  @override
  String get statementMapTitle => 'Description column';

  @override
  String get statementMapAmount => 'Amount column';

  @override
  String get statementMapCategory => 'Category column (optional)';

  @override
  String get statementMapInvert =>
      'Flip the amount sign (if negative means money in here)';

  @override
  String get statementMapContinue => 'Continue to review';

  @override
  String get statementMapNone => 'None';

  @override
  String statementMapColumnN(int n) {
    return 'Column $n';
  }

  @override
  String statementPreviewCount(int rows, int checked) {
    return '$rows rows — $checked selected to import';
  }

  @override
  String get statementPreviewEmptyTitle => 'No transactions found in the file';

  @override
  String get statementPreviewEmptyBody =>
      'The file was read but has no rows I can import — make sure it is a statement in CSV or readable PDF form.';

  @override
  String get statementRowUnreadable =>
      'The date or amount of this row could not be read';

  @override
  String get statementRowBalance =>
      'The statement balance does not match this row — check the amount';

  @override
  String get statementCheckBalanced =>
      'The numbers match the statement balance';

  @override
  String get statementCheckMismatch =>
      'Some numbers do not match the statement balance — those rows are left unticked, review them';

  @override
  String get statementCheckUnknown =>
      'The statement has no balance to check against — review every row before importing';

  @override
  String statementDropped(String text, int n) {
    return '$text. $n rows could not be read.';
  }

  @override
  String placesWorldEyebrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count outings',
      one: '1 outing',
      zero: 'No outings yet',
    );
    return '$_temp0';
  }

  @override
  String placesWorldState(int count, String alerts) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count places',
      one: '1 place',
      zero: 'No places',
    );
    String _temp1 = intl.Intl.selectLogic(alerts, {
      'on': 'street alerts on',
      'other': 'street alerts off',
    });
    return '$_temp0 · $_temp1';
  }

  @override
  String docsEyebrowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count documents',
      one: '1 document',
    );
    return '$_temp0';
  }

  @override
  String get docsStateEmpty => 'The drawer is empty — add your first document';

  @override
  String docsStateNearest(String name, String status) {
    return 'Nearest: $name — $status';
  }

  @override
  String get docsPrivacy =>
      'Zad keeps only the kind of document and its expiry date — no number, no photo — and reminds you ahead.';

  @override
  String get docsDueOne => 'One document needs renewing soon';

  @override
  String docsDueMany(int count) {
    return '$count documents need renewing soon';
  }

  @override
  String get docsEmptyTitle => 'No documents yet';

  @override
  String get docsEmptyMessage =>
      'Add your passport, ID or licence with its expiry date and Zad reminds you in good time to renew. Or tell Zad in chat: \"my passport expires 15 March 2027\".';

  @override
  String get docsAdd => 'Add a document';

  @override
  String get docsDelete => 'Delete';

  @override
  String docsExpires(String date) {
    return 'Expires $date';
  }

  @override
  String get docsSaveFailedEdit =>
      'Not saved — a document with the same kind and name may exist, or you are offline.';

  @override
  String get docsSaveFailedAdd => 'Not saved — check your connection.';

  @override
  String get docsDeleteFailed => 'Not removed — check your connection.';

  @override
  String maintEyebrowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count appliances',
      one: '1 appliance',
    );
    return '$_temp0';
  }

  @override
  String get maintStateNone => 'Nothing registered yet';

  @override
  String get maintStateNoSchedule =>
      'Set a service interval and Zad reminds you';

  @override
  String maintStateNext(String name, String status) {
    return 'Next: $name — $status';
  }

  @override
  String maintStateOverdue(String name, int days) {
    return '$name is $days days late';
  }

  @override
  String maintServiceOverdue(int days) {
    return '$days days late';
  }

  @override
  String maintServiceIn(int days) {
    return 'Service in $days days';
  }

  @override
  String get maintServiceSoon => 'Service soon';

  @override
  String get maintWarrantyEnded => 'Warranty ended';

  @override
  String maintWarrantyIn(int days) {
    return 'Warranty ends in $days days';
  }

  @override
  String get maintStatDevices => 'Appliances';

  @override
  String get maintStatSoon => 'Service soon';

  @override
  String get maintStatWarranty => 'Warranty ending';

  @override
  String maintOverdueBanner(int count) {
    return '$count appliances are past their service date';
  }

  @override
  String get maintEmptyTitle => 'No appliances yet';

  @override
  String get maintEmptyMessage =>
      'Add the AC, the water heater or the car and Zad reminds you of its service and warranty.';

  @override
  String get maintAdd => 'Add an appliance';

  @override
  String get maintServicedToday => 'Serviced today';

  @override
  String get maintDelete => 'Delete';

  @override
  String get maintTechnicians => 'Technicians I trust';

  @override
  String get maintTechniciansHint =>
      'Call or WhatsApp a technician you have tried';

  @override
  String get maintAddFailed =>
      'The appliance was not saved — check your connection.';

  @override
  String get notifMarkAllRead => 'Mark all read';

  @override
  String get notifAllRead => 'All read';

  @override
  String achWorldState(int done, int total) {
    return '$done of $total achievements';
  }

  @override
  String achLevel(int level) {
    return 'Level $level';
  }

  @override
  String achLevelPoints(int points, int next) {
    return '$points of $next points';
  }

  @override
  String get achOnTrack => 'You are on the right track!';

  @override
  String get achContributions => 'Contributions';

  @override
  String get achStreak => 'Streak';

  @override
  String get achShelf => 'Achievements';

  @override
  String get achNext => 'Next achievement';

  @override
  String get achLocked => 'Locked';

  @override
  String get achLoadFailed => 'Could not load the achievements';

  @override
  String get achLoadFailedHint => 'Check your connection and try again';

  @override
  String get achRetry => 'Try again';

  @override
  String get pricesEyebrow => 'Price board';

  @override
  String get pricesWorldNeutral => 'Market prices, reported by people';

  @override
  String get pricesWorldFlat => 'Prices are steady today';

  @override
  String pricesWorldUp(String name) {
    return '$name is rising';
  }

  @override
  String pricesWorldDown(String name) {
    return '$name is falling';
  }

  @override
  String pricesWorldUpDown(String up, String down) {
    return '$up rising, $down falling';
  }

  @override
  String get pricesMine => 'Your reports';

  @override
  String get pricesReportNew => 'Report a price';

  @override
  String get pricesCheapestTitle => 'Cheapest near you';

  @override
  String get pricesCheapestNote =>
      'From Zad community reports in the last 14 days — not official prices';

  @override
  String get pricesCityLabel => 'City or area (optional)';

  @override
  String get pricesSearch => 'Search';

  @override
  String get pricesFetchFailed => 'Couldn\'t get prices right now';

  @override
  String get pricesFetchFailedHint => 'Check your connection and try again';

  @override
  String get pricesRetry => 'Try again';

  @override
  String get pricesNoReportsTitle => 'No reports here yet';

  @override
  String get pricesNoReportsHint =>
      'Be the first to report a price — your neighbours will thank you';

  @override
  String get pricesFirstReport => 'Report the first price';

  @override
  String pricesRowMeta(String where, int count) {
    return '$where · $count reports';
  }

  @override
  String get pricesTrendsTitle => 'Your market\'s trends';

  @override
  String pricesTrendsNote(int days) {
    return 'What many homes in your country bought or listed in the last $days days — no names, no stores';
  }

  @override
  String get pricesTrendsNoMarket => 'Pick your country first';

  @override
  String get pricesTrendsNoMarketHint => 'Trends are worked out per country.';

  @override
  String get pricesTrendsEmpty => 'No trend in your market yet';

  @override
  String pricesTrendsEmptyHint(int homes) {
    return 'An item shows here once at least $homes different homes buy or list it — so nobody can be recognised from their purchases. Every receipt you scan brings that day closer.';
  }

  @override
  String get pricesTrendUp => 'Rising';

  @override
  String get pricesTrendDown => 'Falling';

  @override
  String get pricesTrendFlat => 'Steady';

  @override
  String get pricesTrendFresh => 'New';

  @override
  String pricesHomes(int n) {
    return '$n homes';
  }

  @override
  String get pricesTopTitle => 'Top contributors';

  @override
  String get pricesTopNone => 'No contributions yet';

  @override
  String get pricesTopNoneHint =>
      'Report the first price you saw in the market — your report shows here and helps neighbours find the cheapest place.';

  @override
  String pricesContributor(int rank) {
    return 'Contributor $rank';
  }

  @override
  String pricesContribCount(int n) {
    return '$n reports';
  }

  @override
  String get profileGroupMe => 'Me and Zad';

  @override
  String get profileGroupAccount => 'Account and family';

  @override
  String get profileGroupMoney => 'Money';

  @override
  String get profileGroupPlan => 'Companion and plan';

  @override
  String get profilePlanFree => 'Free';

  @override
  String get profilePlanBasic => 'Basic';

  @override
  String get profilePlanPlus => 'Plus';

  @override
  String get profilePlanUltra => 'Family';

  @override
  String get profileSettingsTitle => 'Settings';

  @override
  String get profileSettingsSubtitle => 'Limit, sounds, ads and privacy';

  @override
  String get settingsWorldTitle => 'Settings';

  @override
  String get settingsGroupMoney => 'Money';

  @override
  String get settingsGroupCompanion => 'Your companion';

  @override
  String get settingsGroupSounds => 'Sounds and language';

  @override
  String get settingsGroupPrivacy => 'Ads and privacy';

  @override
  String get settingsGroupAccount => 'Account';

  @override
  String get settingsAdsTitle => 'Ads';

  @override
  String get settingsAdsBody =>
      'Personalised for you? Change your choice any time';

  @override
  String get settingsAdsUnavailable =>
      'No privacy choices are available right now';

  @override
  String get crowdSharingTitle => 'Share your prices with the crowd';

  @override
  String get crowdSharingBody =>
      'The prices you report and items on your shopping list feed the cheapest prices and the trends. Medicine and health items never do. If you turn it off, your data drops out of the shared numbers from the next refresh. Nothing is deleted.';

  @override
  String get crowdSharingSaveFailed =>
      'Couldn\'t save that just now. Try again when you\'re online.';

  @override
  String get settingsTermsTitle => 'Terms and conditions';

  @override
  String get settingsTermsBody => 'Usage and privacy policy';

  @override
  String get worldLabelHome => 'Home';

  @override
  String homeGreetDawn(String name) {
    return 'Good morning, $name';
  }

  @override
  String homeGreetMorning(String name) {
    return 'Hello, $name';
  }

  @override
  String homeGreetNoon(String name) {
    return 'Good day, $name';
  }

  @override
  String homeGreetEvening(String name) {
    return 'Good evening, $name';
  }

  @override
  String homeGreetNight(String name) {
    return 'A quiet night, $name';
  }

  @override
  String homeStateMoney(String amount, String currency, String days) {
    return '$amount $currency available · $days';
  }

  @override
  String get homeStateIdle => 'Your whole home, in one place';

  @override
  String get homeWorldsTitle => 'Your worlds';

  @override
  String get homeWorldsHint => 'Every part of your home, in its place';

  @override
  String get homeTodayTitle => 'Today in your home';

  @override
  String get homeTodayEmpty => 'No shortages, doses or renewals coming up';

  @override
  String get homeTodayEmptyHint =>
      'A calm day. Anything that needs you will show here.';

  @override
  String get homeTodayShortTitle => 'Running short';

  @override
  String homeTodayShortSub(String name, int count) {
    return '$count items · first $name';
  }

  @override
  String get homeGreetDawnAnon => 'Good morning';

  @override
  String get homeGreetMorningAnon => 'Hello';

  @override
  String get homeGreetNoonAnon => 'Good day';

  @override
  String get homeGreetEveningAnon => 'Good evening';

  @override
  String get homeGreetNightAnon => 'A quiet night';

  @override
  String get tasbihaHomeStart => 'Plant your garden with a first tasbih';

  @override
  String tasbihaHomeMature(int score) {
    return 'Fully grown · $score tasbihs';
  }

  @override
  String get amazonShopEmoji => 'Shop on Amazon';

  @override
  String get homeCareTitle => 'Your subscriptions and medicines';

  @override
  String compEyebrow(int level) {
    return 'Level $level';
  }

  @override
  String compStateAsleep(String name) {
    return '$name is asleep — pat to wake';
  }

  @override
  String compStateMissions(int n) {
    return '$n of today\'s tasks left';
  }

  @override
  String compStateAllDone(String name) {
    return '$name is happy — all of today\'s tasks done';
  }

  @override
  String get compAsleepLine => 'Zzz… pat me to wake up.';

  @override
  String compPet(String name) {
    return 'Pat $name';
  }

  @override
  String get compUnreachableTitle => 'Your companion cannot be reached';

  @override
  String get compUnreachableMsg =>
      'Make sure you are signed in and online, then come back.';

  @override
  String get compRetry => 'Try again';

  @override
  String compLevel(int level) {
    return 'Level $level';
  }

  @override
  String compXpOf(int xp, int need) {
    return '$xp / $need';
  }

  @override
  String get compStatStreak => 'days in a row';

  @override
  String get compStatSeeds => 'seeds';

  @override
  String get compStatToday => 'points today';

  @override
  String get compMissionsTitle => 'Today\'s tasks';

  @override
  String get compMissionLog => 'Log an expense or income';

  @override
  String get compMissionHome => 'Update the pantry or shopping list';

  @override
  String get compMissionScan => 'Scan a receipt';

  @override
  String compXpGain(int n) {
    return '+$n';
  }

  @override
  String compMissionsAllDone(int n) {
    return 'All three done! You earned $n seeds today.';
  }

  @override
  String compMissionsReward(int n) {
    return 'Finish all three and get $n seeds.';
  }

  @override
  String get compWeekTitle => 'This week\'s challenge';

  @override
  String compWeekDone(int days) {
    return 'Done! You logged on $days days this week';
  }

  @override
  String compWeekLeft(int goal, int left) {
    return 'Log an expense on $goal of 7 days — $left to go.';
  }

  @override
  String compJourney(String name) {
    return '$name\'s journey';
  }

  @override
  String compMaxStage(String name) {
    return '$name reached the top stage: the house sage.';
  }

  @override
  String compSoon(String next) {
    return 'Soon it will grow into $next!';
  }

  @override
  String compNeeds(String next, String what) {
    return 'To become $next: $what.';
  }

  @override
  String compNeedLevel(int n) {
    return 'level $n';
  }

  @override
  String compNeedAge(int n, int left) {
    return '$n days old ($left to go)';
  }

  @override
  String get compNeedJoin => '  and ';

  @override
  String get compWardrobe => 'Wardrobe';

  @override
  String get compTabPersona => 'Characters';

  @override
  String get compTabOutfit => 'Outfits';

  @override
  String get compTabBackground => 'Backgrounds';

  @override
  String compTakeOff(String outfit) {
    return 'Take off $outfit';
  }

  @override
  String get compWorn => 'Wearing';

  @override
  String get compWear => 'Wear';

  @override
  String get compLocked => 'Locked';

  @override
  String compOrUsd(String price) {
    return 'or $price';
  }

  @override
  String compBuyTitle(String name) {
    return 'Get $name?';
  }

  @override
  String compBuyBody(int price) {
    return '$price seeds will be spent, and it stays yours for good.';
  }

  @override
  String get compBuyNo => 'Not now';

  @override
  String get compBuyYes => 'Get it';

  @override
  String compBought(String name) {
    return 'Congratulations! $name is yours';
  }

  @override
  String compMissing(String n) {
    return 'You are $n seeds short — finish today\'s tasks to get there.';
  }

  @override
  String get compCodeTitle => 'Your friend\'s code';

  @override
  String get compCancel => 'Cancel';

  @override
  String get compConfirm => 'Confirm';

  @override
  String get compEnterCode => 'Have a friend\'s code? Enter it here';

  @override
  String get compCodeOk =>
      'Done! Log your first expense and you and your friend both get seeds';

  @override
  String get compReasonNotOwned => 'You do not own it yet — unlock it first.';

  @override
  String get compReasonOwned => 'You already own it.';

  @override
  String get compReasonSeason => 'It only shows up in its season.';

  @override
  String get compReasonNotForSeeds => 'It is not sold for seeds.';

  @override
  String get compReasonWrongCode => 'That code is not right — check it again.';

  @override
  String get compReasonClaimed => 'You already entered a friend\'s code.';

  @override
  String get compReasonTooLate =>
      'A friend\'s code can only be entered in the first 14 days.';

  @override
  String get compReasonTooMany => 'Too many tries — try again in an hour.';

  @override
  String get compReasonOffline => 'No connection right now — try again.';

  @override
  String get compPlayUnavailable =>
      'Google Play is not available on this phone.';

  @override
  String get compPlayNotOnPlay => 'Not on Google Play yet — try seeds.';

  @override
  String get compPlayFailed => 'The purchase did not go through — try again.';

  @override
  String get compSeedShopTitle => 'In a hurry? Top up seeds';

  @override
  String get compSeedShopBody =>
      'Seeds are free from your habits; this is for those who do not want to wait.';

  @override
  String compAllCharacters(String price) {
    return 'All characters at once · $price';
  }

  @override
  String get compInviteTitle => 'Invite your friends';

  @override
  String get compInviteBody =>
      'Each friend who logs a first expense = 200 seeds for you and 100 for them. One friend unlocks Felfool, three unlock the graduation cap and the crew background.';

  @override
  String get compInviteCopy => 'Copy the code';

  @override
  String get compInviteCopied => 'Code copied';

  @override
  String get compInviteSend => 'Send it';

  @override
  String get compInviteSubject => 'Try Zad';

  @override
  String compInviteCount(int n) {
    return 'Signed up: $n';
  }

  @override
  String compInvitePending(int n) {
    return 'Waiting for a first expense: $n';
  }

  @override
  String get compHowTitle => 'How does the companion grow?';

  @override
  String get compHowXp =>
      'Points come from your habits only: expense +10, receipt +20, pantry or list +5, a streak day +25, a new family member +200.';

  @override
  String get compHowSeeds =>
      'Seeds: each new level +50, the three daily tasks +30, 7 days in a row +100, and 30 days +300.';

  @override
  String get compHowAi =>
      'Seeds are for the wardrobe only — they do not turn into AI attempts.';

  @override
  String get compHowSleep =>
      'If you are away two days it sleeps. Come back and it wakes up happy with a gift.';

  @override
  String get compHowKind =>
      'It never gets upset with you and never drops a level.';

  @override
  String get gamesWorldEmpty => 'You have not played yet';

  @override
  String get gamesWorldEmptyHint =>
      'Start with any game — your first round begins your streak and earns seeds.';

  @override
  String offersEyebrowMine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count from your notifications',
      one: '1 from your notifications',
    );
    return '$_temp0';
  }

  @override
  String offersStateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count live offers',
      one: '1 live offer',
    );
    return '$_temp0';
  }

  @override
  String get offersStateEmpty => 'No live offers right now';

  @override
  String get offersMineTitle => 'From your notifications';

  @override
  String get offersPartnerTitle => 'Coupons for your country';

  @override
  String get offersCopy => 'Copy';

  @override
  String offersCopied(String code) {
    return 'Code $code copied';
  }

  @override
  String get offersNoCode => 'No code needed';

  @override
  String get offersExpiresToday => 'Ends today';

  @override
  String offersExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Ends in $count days',
      one: 'Ends tomorrow',
    );
    return '$_temp0';
  }

  @override
  String offersPercentOff(String percent) {
    return '$percent% off';
  }

  @override
  String offersAmountOff(String amount, String currency) {
    return '$amount $currency off';
  }

  @override
  String get offersFallbackTitle => 'Special offer';

  @override
  String get offersEmptyTitle => 'No live offers';

  @override
  String get offersEmptyMessage =>
      'When a coupon for your country shows up, or a shopping app sends you a discount notification, it lands here. Pull down to refresh.';

  @override
  String get offersOpenFailed => 'Could not open the offer';

  @override
  String get worldLabelFamily => 'Family';

  @override
  String get familyWorldNone => 'No family yet';

  @override
  String familyWorldChores(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tasks ahead',
      one: '1 task ahead',
    );
    return '$_temp0';
  }

  @override
  String familyWorldRequests(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count money requests waiting on you',
      one: '1 money request waiting on you',
    );
    return '$_temp0';
  }

  @override
  String get familyLoadingTitle => 'Looking for your family';

  @override
  String get familyLoadingMessage =>
      'The first time needs internet. Pull down if it takes long.';

  @override
  String get familyRetry => 'Try again';

  @override
  String get familyWelcomeTitle => 'Welcome to your Zad family';

  @override
  String get familyWelcomeBody =>
      'Create a new family and be its admin, or join an existing one with an invite code.';

  @override
  String get familyCreateButton => 'Create a new family as admin';

  @override
  String get familyJoinButton => 'Join the family';

  @override
  String get familyAliasCardTitle => 'Your name in the family';

  @override
  String get familyAliasLabel => 'Your name in the family (optional)';

  @override
  String get familyAliasHint => 'For example: Ahmed';

  @override
  String get familyJoinCardTitle => 'Have an invite code?';

  @override
  String get familyCodeLabel => 'Invite code';

  @override
  String get familyCodeHint => 'For example: ZAD-1234';

  @override
  String get familyJoinPasteLink => 'Have an invite link? Open the join window';

  @override
  String get familyChatCardTitle => 'Family chat';

  @override
  String get familyChatCardEmpty => 'Start the family\'s first message';

  @override
  String get familyChatCardYou => 'You';

  @override
  String get familyChatCardMedia => 'Attachment';

  @override
  String familyChatCardTyping(String name) {
    return '$name is typing…';
  }

  @override
  String familyChatOnlineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count online now',
      one: '1 online now',
    );
    return '$_temp0';
  }

  @override
  String get familyAddTitle => 'Add someone to the family';

  @override
  String get familyAddLabel => 'Add';

  @override
  String get familySectionsTitle => 'Family sections';

  @override
  String get familyTabTasks => 'Tasks';

  @override
  String get familyTabMembers => 'Members';

  @override
  String get familyTabGroceries => 'Groceries';

  @override
  String get familyTabKids => 'Kids';

  @override
  String get familyTabGoals => 'Goals';

  @override
  String get familyToolSavings => 'Savings funds';

  @override
  String get familyToolAchievements => 'Achievements and ranks';

  @override
  String get familyToolTasbiha => 'Tasbiha';

  @override
  String get familyFollowStarted => 'Following started.';

  @override
  String get choreSaved => 'Saved.';

  @override
  String get chorePrefNotSaved =>
      'Not saved. Only an admin can change someone else\'s preferences.';

  @override
  String get chorePlanFailed => 'Couldn\'t distribute the chores right now.';

  @override
  String get choreServerUnreachable => 'Couldn\'t reach the server. Try again.';

  @override
  String get choreAdminsOnly => 'Only an admin can distribute chores.';

  @override
  String get choreNotOpen =>
      'A chore was done or removed since. Distribute again.';

  @override
  String get chorePlanNotApplied => 'The distribution wasn\'t applied.';

  @override
  String choreAssignedCount(int count) {
    return '$count chores assigned.';
  }

  @override
  String get choreMinutesLabel => 'Duration in minutes (optional)';

  @override
  String get choreMinutesHint => 'e.g. 20';

  @override
  String get chorePrefsButton => 'Time & preferences';

  @override
  String get choreDistributeButton => 'Distribute chores';

  @override
  String get chorePlanTitle => 'Chore distribution';

  @override
  String get chorePlanSubtitle =>
      'By each chore\'s duration and each member\'s time and taste.';

  @override
  String get chorePlanEmptyTitle => 'No open chores to distribute';

  @override
  String get chorePlanEmptyMessage =>
      'Add chores first, or give members more time.';

  @override
  String choreMinutesValue(int minutes) {
    return '$minutes min';
  }

  @override
  String choreNoTimeFor(String titles) {
    return 'Nobody has time for: $titles';
  }

  @override
  String choreLoadLine(String name, int minutes, int week) {
    return '$name: $minutes of $week minutes a week';
  }

  @override
  String get choreApplyPlan => 'Apply';

  @override
  String get chorePrefsTitle => 'Time & preferences';

  @override
  String get chorePrefsMember => 'Member';

  @override
  String get chorePrefsMinutes => 'Minutes a week for chores';

  @override
  String get chorePrefsMinutesHelper => '0 to 2000';

  @override
  String get chorePrefsLikes => 'Chores they like (comma separated)';

  @override
  String get chorePrefsLikesHint => 'Sweeping, cooking';

  @override
  String get chorePrefsDislikes => 'Chores they dislike (comma separated)';

  @override
  String get chorePrefsDislikesHint => 'Dishes';

  @override
  String get choreCancel => 'Cancel';

  @override
  String get choreSave => 'Save';

  @override
  String get guardEventsTitle => 'Mind health';

  @override
  String get guardEventsEmptyTitle => 'Zad hasn\'t refused anything yet';

  @override
  String get guardEventsEmptyBody =>
      'When Zad refuses to write something (a wrong amount, an item that doesn\'t exist…) the reason will show here.';

  @override
  String get guardEventsLast7Days => 'Last 7 days';

  @override
  String get guardEventsNone7Days => 'No refusals in the last 7 days';

  @override
  String get guardEventsRecent => 'Latest refusals';

  @override
  String get guardEventsErrorTitle => 'Couldn\'t load the refusals';

  @override
  String get guardEventsErrorBody => 'Pull down to try again.';

  @override
  String get settingsGuardEventsSubtitle =>
      'What Zad refused to write, and why';

  @override
  String get guardReason_item_not_found => 'This record isn’t in your account';

  @override
  String get guardReason_member_not_found =>
      'That person isn’t in your household';

  @override
  String get guardReason_name_invalid =>
      'The item name must be 2 to 120 characters';

  @override
  String get guardReason_qty_not_positive =>
      'The quantity must be more than zero';

  @override
  String get guardReason_qty_too_large =>
      'The quantity is unreasonably large — check with the customer';

  @override
  String get guardReason_qty_negative => 'The quantity can’t be negative';

  @override
  String get guardReason_category_unknown =>
      'The category isn’t one of the known categories';

  @override
  String get guardReason_expiry_bad_format =>
      'The expiry date must be YYYY-MM-DD';

  @override
  String get guardReason_expiry_before_purchase =>
      'The expiry date is before today — check with the customer';

  @override
  String get guardReason_amount_invalid =>
      'The amount used must be more than zero';

  @override
  String get guardReason_amount_too_large =>
      'The amount used is unreasonably large';

  @override
  String get guardReason_restock_mode_unknown =>
      'The type must be staple or occasional';

  @override
  String get guardReason_already_purchased =>
      'This line was already crossed off the list';

  @override
  String get guardReason_member_not_granted =>
      'This person isn’t in the family, or hasn’t agreed to let you follow their medicines';

  @override
  String get guardReason_patch_empty => 'There’s nothing to change';

  @override
  String get guardReason_patch_field_unknown =>
      'This field can’t be changed from here';

  @override
  String get guardReason_dose_times_invalid =>
      'Dose times must be HH:MM, separated by commas';

  @override
  String get guardReason_dose_count_invalid =>
      'The number of doses a day must be 1 to 24';

  @override
  String get guardReason_qty_invalid =>
      'The quantity must be a whole number from 0 to 10,000';

  @override
  String get guardReason_dosage_too_long => 'The dosage text is too long';

  @override
  String get guardReason_dose_already_logged =>
      'This dose was already logged — the quantity wasn’t deducted again';

  @override
  String get guardReason_amount_not_positive =>
      'The amount must be a positive number';

  @override
  String get guardReason_amount_over_cap =>
      'This amount is unreasonably large — please double-check it';

  @override
  String get guardReason_title_invalid =>
      'Write a short description for the transaction (up to 80 characters)';

  @override
  String get guardReason_title_guessed =>
      'This description is a guess — ask the customer what the money was spent on before you record it';

  @override
  String get guardReason_txn_kind_unknown =>
      'The type must be expense or income';

  @override
  String get guardReason_wallet_unknown =>
      'The wallet must be cash, card or bank';

  @override
  String get guardReason_transfer_to_missing =>
      'The transfer must say where it’s going';

  @override
  String get guardReason_transfer_change_unsupported =>
      'A transfer can’t be edited — record it as a new transaction';

  @override
  String get guardReason_text_too_long =>
      'The category or shop name is too long';

  @override
  String get guardReason_for_person_invalid =>
      '“For whom” must be 1 to 40 characters';

  @override
  String get guardReason_date_invalid =>
      'The transaction date isn’t valid, is in the future, or is more than a year old';

  @override
  String get guardReason_category_invalid =>
      'The category name must be 2 to 40 characters';

  @override
  String get guardReason_no_category_budget =>
      'This category has no budget limit to begin with';

  @override
  String get guardReason_subscription_title_invalid =>
      'The subscription name must be 2 to 120 characters';

  @override
  String get guardReason_renewal_date_invalid =>
      'The renewal date must be a real date in YYYY-MM-DD format';

  @override
  String get guardReason_billing_cycle_invalid =>
      'The billing cycle must be MONTHLY or YEARLY';

  @override
  String get guardReason_due_day_invalid => 'The due day must be 1 to 31';

  @override
  String get guardReason_is_active_invalid => 'Active must be true or false';

  @override
  String get guardReason_debt_name_invalid =>
      'The debt name must be 2 to 120 characters';

  @override
  String get guardReason_minimum_invalid =>
      'The monthly minimum must be a non-negative number';

  @override
  String get guardReason_interest_invalid =>
      'The interest rate must be 0 to 1,000';

  @override
  String get guardReason_balance_negative =>
      'The remaining balance can’t be negative';

  @override
  String get guardReason_obligation_title_invalid =>
      'The obligation name must be 2 to 120 characters';

  @override
  String get guardReason_obligation_kind_invalid =>
      'The obligation type must be rent, installment, tuition, utility or other';

  @override
  String get guardReason_recurrence_invalid =>
      'The recurrence must be monthly, quarterly, yearly or once';

  @override
  String get guardReason_installments_invalid =>
      'The number of installments must be a whole number from 1 to 600';

  @override
  String get guardReason_already_inactive =>
      'This obligation was already cancelled';

  @override
  String get guardReason_device_name_invalid =>
      'The device name must be 2 to 120 characters';

  @override
  String get guardReason_device_category_invalid =>
      'The device category is too long (60 characters at most)';

  @override
  String get guardReason_day_invalid =>
      'The date must be a real day in YYYY-MM-DD format';

  @override
  String get guardReason_interval_invalid =>
      'The gap between maintenance visits must be a positive whole number of days';

  @override
  String get guardReason_cost_invalid =>
      'The cost must be a positive number within a reasonable range';

  @override
  String get guardReason_kind_invalid =>
      'The type isn’t one of the known types';

  @override
  String get guardReason_holder_invalid =>
      'The document holder’s name must have no extra spaces and be up to 40 characters';

  @override
  String get guardReason_label_invalid =>
      'The document name must have no extra spaces and be up to 40 characters';

  @override
  String get guardReason_label_required =>
      'A document marked “other” needs a name';

  @override
  String get guardReason_date_out_of_range =>
      'The expiry date isn’t reasonable (between 2000 and 2100)';

  @override
  String get guardReason_appt_title_invalid =>
      'The appointment name must be 2 to 160 characters';

  @override
  String get guardReason_starts_at_invalid =>
      'The appointment time isn’t clear';

  @override
  String get guardReason_appt_recurrence_invalid =>
      'The recurrence must be once, hourly, daily, weekly or monthly';

  @override
  String get guardReason_source_invalid =>
      'The appointment’s source isn’t known';

  @override
  String get guardReason_remind_invalid =>
      'The reminder before it must be a whole number of minutes from 0 to 10,080';

  @override
  String get guardReason_place_too_long =>
      'The place name is too long (120 characters at most)';

  @override
  String get guardReason_status_invalid =>
      'The status must be upcoming, done or cancelled';

  @override
  String get guardReason_user_not_found =>
      'The customer’s account wasn’t found';

  @override
  String get guardReason_cycle_day_invalid =>
      'The cycle start day must be a whole number from 1 to 31';

  @override
  String get guardReason_currency_invalid =>
      'The currency must be a 3-letter uppercase ISO code (such as EGP)';

  @override
  String get guardReason_country_invalid =>
      'The country must be a 2-letter uppercase ISO code (such as EG)';

  @override
  String get guardReason_balance_invalid =>
      'The balance must be a non-negative number';

  @override
  String get guardReason_sleep_time_invalid =>
      'Times must be in HH:MM format (24-hour)';

  @override
  String get guardReason_sleep_bed_out_of_range =>
      'Bedtime must be between 20:00 and 03:00 — night shift? Ask, and don’t save it';

  @override
  String get guardReason_sleep_wake_out_of_range =>
      'Wake-up must be between 04:00 and 12:00';

  @override
  String get guardReason_setting_unknown =>
      'The setting must be pet_calls or food_pattern';

  @override
  String get guardReason_goal_title_invalid =>
      'The goal title must be 4 to 200 characters';

  @override
  String get guardReason_metric_too_long =>
      'The measure description is too long';

  @override
  String get guardReason_target_invalid =>
      'The target amount must be a reasonable positive number';

  @override
  String get guardReason_deadline_invalid => 'The goal date isn’t clear';

  @override
  String get guardReason_unit_invalid => 'The unit must be money or count';

  @override
  String get guardReason_goal_not_found =>
      'The customer has no goal with that name';

  @override
  String get guardReason_goal_amount_invalid =>
      'The amount must be a non-zero number within reason';

  @override
  String get guardReason_goal_not_amount =>
      'This goal is counted by tasks, not money — its progress is worked out on its own.';

  @override
  String get guardReason_challenge_already_active =>
      'They already have a challenge running — encourage them to finish it, or ask if they want to stop it first (stop_savings_challenge).';

  @override
  String get guardReason_no_active_challenge =>
      'There’s no challenge running to begin with';

  @override
  String get guardReason_challenge_cap_invalid =>
      'The daily cap must be a reasonable positive number';

  @override
  String get guardReason_challenge_length_invalid =>
      'The challenge length must be 7 to 90 days';

  @override
  String get guardReason_challenge_date_invalid =>
      'The challenge start date isn’t clear';

  @override
  String get guardReason_dose_slot_invalid =>
      'The dose time isn’t a clear date';

  @override
  String get guardReason_snooze_minutes_invalid =>
      'The snooze must be 5 to 240 minutes';

  @override
  String get guardReason_fallback => 'The write was refused';

  @override
  String get pantryWhoseField => 'Whose is it?';

  @override
  String get pantryWhoseMe => 'Me';

  @override
  String pantryRateEstimate(String days) {
    return 'We estimate it lasts about $days days';
  }

  @override
  String get pantryRateFaster => 'Runs out faster';

  @override
  String get pantryRateSlower => 'Runs out slower';

  @override
  String get pantryRateSaved => 'Your correction is saved';

  @override
  String get permSheetTitle => 'Let Zad work for your home from day one';

  @override
  String get permSheetBody =>
      'So Zad can alert you and follow your home without opening the app, it needs these permissions. Each is optional and you can change it in phone settings any time.';

  @override
  String get permNotificationsTitle => 'Notifications';

  @override
  String get permNotificationsWhy =>
      'Alerts for doses, appointments, bills and the morning brief.';

  @override
  String get permBankTitle => 'Reading bank notifications';

  @override
  String get permBankWhy =>
      'Zad reads bank and payment notifications to record purchases for you. Before you turn it on you will see exactly what is read and who receives it.';

  @override
  String get permBatteryTitle => 'Background work';

  @override
  String get permBatteryWhy =>
      'So notification reading and reminders are not stopped when the phone saves battery.';

  @override
  String get permLocationAlwaysTitle => 'Location all the time';

  @override
  String get permLocationAlwaysWhy =>
      'So street alerts and the kids\' zones work while the app is closed.';

  @override
  String get permEnable => 'Enable';

  @override
  String get permLater => 'Not now';

  @override
  String get permDone => 'Done';

  @override
  String get permPrivacy =>
      'Your data is handled as the published privacy policy says; Zad promises nothing beyond it.';

  @override
  String get permCardBody =>
      'Turn them on in one tap so Zad\'s alerts reach you.';

  @override
  String permCardTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count permissions missing',
      one: 'One permission missing',
    );
    return '$_temp0';
  }

  @override
  String tripTitle(String country) {
    return 'Your trip to $country';
  }

  @override
  String tripSpent(String amount, String currency) {
    return 'You\'ve spent about $amount $currency since the trip began';
  }

  @override
  String tripLeft(String amount, String currency) {
    return '$amount $currency left of the trip budget';
  }

  @override
  String tripOver(String amount, String currency) {
    return 'Over the trip budget by $amount $currency';
  }

  @override
  String get tripSetBudget => 'Set a trip budget';

  @override
  String tripBudgetHint(String currency) {
    return 'Budget in $currency';
  }

  @override
  String get tripBudgetSave => 'Save';

  @override
  String get notifReadsSwitchesTitle => 'Notification reading';

  @override
  String get notifReadsPrivacy =>
      'Each one stays off until you turn it on yourself. You can turn it off any time.';

  @override
  String get notifReadsAppointment => 'Doctor bookings';

  @override
  String get notifReadsTrip => 'Flights';

  @override
  String get notifReadsDocument => 'Absher and services';

  @override
  String get notifReadsExplain =>
      'We read the notification and pull out only the date and place; the text is deleted.';

  @override
  String get notifReadsSaveFailed => 'Could not save the change, try again';

  @override
  String get notifReadsTodayTitle => 'What Zad read today';

  @override
  String get notifReadsEmptyTitle => 'Nothing read yet today';

  @override
  String get notifReadsEmptyBody =>
      'When a notification of a kind you turned on arrives, the date and place we pulled out of it will show here.';

  @override
  String get notifReadsLoadFailed => 'Could not load, tap to try again';

  @override
  String get notifReadsDate => 'Date';

  @override
  String get notifReadsTime => 'Time';

  @override
  String get notifReadsPlace => 'Place';

  @override
  String get stuckNotificationRecord => 'Record it';

  @override
  String get wsLowStock => 'Running low';

  @override
  String get wsOutOfStock => 'Out';

  @override
  String wsExpiring7d(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items expire this week',
      one: '1 item expires this week',
    );
    return '$_temp0';
  }

  @override
  String wsRunsOut48h(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count items run out within 48 hours',
      one: '1 item runs out within 48 hours',
    );
    return '$_temp0';
  }

  @override
  String wsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days days left',
      one: '1 day left',
      zero: 'Under a day left',
    );
    return '$_temp0';
  }

  @override
  String get wsMedicines => 'Active medicines';

  @override
  String wsMissed7d(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count doses missed in the last 7 days',
      one: '1 dose missed in the last 7 days',
    );
    return '$_temp0';
  }

  @override
  String wsNextAppointment(String title) {
    return 'Next: $title';
  }

  @override
  String wsNextDose(String name) {
    return 'Next dose: $name';
  }

  @override
  String get wsAvailable => 'Available';

  @override
  String wsPerDay(String amount) {
    return '$amount a day';
  }

  @override
  String wsDebtsRow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count open debts',
      one: '1 open debt',
    );
    return '$_temp0';
  }

  @override
  String wsSubsRow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count subscriptions',
      one: '1 subscription',
    );
    return '$_temp0';
  }

  @override
  String get wsFamilyMembers => 'Family members';

  @override
  String wsMemberMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count missed doses',
      one: '1 missed dose',
    );
    return '$_temp0';
  }

  @override
  String wsMemberTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count open tasks',
      one: '1 open task',
      zero: 'No open tasks',
    );
    return '$_temp0';
  }

  @override
  String get wsOnlineNow => 'Online now';

  @override
  String get wsLastSeenNever => 'Not seen yet';

  @override
  String wsLastSeen(String when) {
    return 'Last seen $when';
  }

  @override
  String wsAgoMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count minutes ago',
      one: '1 minute ago',
    );
    return '$_temp0';
  }

  @override
  String wsAgoHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count hours ago',
      one: '1 hour ago',
    );
    return '$_temp0';
  }

  @override
  String wsAgoDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count days ago',
      one: '1 day ago',
    );
    return '$_temp0';
  }

  @override
  String get wsRoleAdmin => 'Admin';

  @override
  String get wsRoleChild => 'Child';

  @override
  String get wsRoleMember => 'Member';

  @override
  String get wsNumSpent30d => 'Spent, last 30 days';

  @override
  String get wsNumAppts7d => 'Appointments this week';

  @override
  String get wsNumGoals => 'Active goals';

  @override
  String get wsNumInventory => 'Pantry items';

  @override
  String get wsMemberDetails => 'From Zad';

  @override
  String get storeTitle => 'My store';

  @override
  String get storeSubtitle =>
      'Pick a category and browse it in your Amazon store';

  @override
  String get storeDisclosure =>
      'Affiliate links: Zad may earn a small commission at no extra cost to you';

  @override
  String get storeOpenError =>
      'Couldn\'t open the store right now, try again shortly';

  @override
  String get storeChipClothes => 'Clothes';

  @override
  String get storeChipHome => 'Home items';

  @override
  String get storeChipKitchen => 'Kitchen';

  @override
  String get storeChipElectronics => 'Electronics';

  @override
  String get storeChipBeauty => 'Beauty & care';

  @override
  String get storeChipKids => 'Kids';

  @override
  String get storeChipGrocery => 'Grocery';

  @override
  String storeChipLabel(String category) {
    return 'Shop $category in your store';
  }

  @override
  String get kidsPlayWithZado => 'Play with Zado';

  @override
  String get kidsChoreDone => 'Done';

  @override
  String get kidsSchoolToday => 'Today\'s school timetable';

  @override
  String get familyChatAttachTooBig => 'The file is over 10 MB';

  @override
  String get familyChatAttachFailed =>
      'The attachment was not sent. Check your connection and try again.';

  @override
  String get familyChatPhoto => 'Photo';

  @override
  String get familyChatFile => 'File';

  @override
  String familyChatTypingOne(String name) {
    return '$name is typing…';
  }

  @override
  String familyChatTypingMany(int count) {
    return '$count people are typing…';
  }

  @override
  String get familyChatTickSent => 'Sent';

  @override
  String get familyChatTickDelivered => 'Delivered';

  @override
  String get familyChatTickRead => 'Read';

  @override
  String get familyChatReceiptsTitle => 'Message details';

  @override
  String get familyChatReceiptRead => 'Read by';

  @override
  String get familyChatReceiptDelivered => 'Delivered to';

  @override
  String get familyChatReceiptNobody => 'Nobody has it yet';

  @override
  String get familyChatImageFailed => 'The picture did not load';

  @override
  String get familyChatOpenFile => 'Open file';

  @override
  String get schoolTimetableTitle => 'School timetable';

  @override
  String get schoolTimetableEmpty => 'No lessons yet';

  @override
  String get schoolTimetableAdd => 'Add a lesson';

  @override
  String get schoolSubjectLabel => 'Subject';

  @override
  String get schoolRoomLabel => 'Room (optional)';

  @override
  String get schoolSlotFailed => 'The lesson was not saved, try again';

  @override
  String get schoolDayLabel => 'Day';

  @override
  String get picksBarTitle => 'Picks from Zad';

  @override
  String get sheinBarTitle => 'Shop on SHEIN';

  @override
  String get sheinBarSub => 'Trending now and what your home needs';

  @override
  String get sheinBarTrending => 'Trending';

  @override
  String get sheinBarNeeded => 'You need it';

  @override
  String get sheinBarOpen => 'View item';

  @override
  String get homeSeeMore => 'See more';

  @override
  String get homeSeeLess => 'Show less';

  @override
  String get homeFamilyStripTitle => 'Family right now';

  @override
  String get homeCriticalTitle => 'Critical shortages';

  @override
  String homeCriticalPantry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count pantry items are out or expired',
      one: '1 pantry item is out or expired',
    );
    return '$_temp0';
  }

  @override
  String homeCriticalMeds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count medicines are out, running out or expired',
      one: '1 medicine is out, running out or expired',
    );
    return '$_temp0';
  }

  @override
  String get fourthWallRepeatedPetTap1 =>
      'Enough tickling, I am a character in an app, not a tapping game.';

  @override
  String get fourthWallRepeatedPetTap2 =>
      'Keep tapping like that and the carrot will get upset.';

  @override
  String get fourthWallRepeatedPetTap3 =>
      'I can feel you from behind the screen.';

  @override
  String get fourthWallLongIdle1 =>
      'You have been quiet for a while, need anything?';

  @override
  String get fourthWallLongIdle2 =>
      'I am right here, on the screen in front of you.';

  @override
  String get fourthWallLongIdle3 =>
      'If you do not know where to start, tap the mic and say anything.';

  @override
  String get fourthWallPointAtAction1 =>
      'The button you are looking for is here.';

  @override
  String get fourthWallPointAtAction2 => 'This is the right place.';

  @override
  String get fourthWallPointAtAction3 => 'Tap here and I will go on with you.';

  @override
  String get fourthWallReturnAfterAbsence1 => 'I missed you, where were you?';

  @override
  String get fourthWallReturnAfterAbsence2 =>
      'Welcome back, home was waiting for you.';

  @override
  String get fourthWallReturnAfterAbsence3 =>
      'You came back, and I am still here.';

  @override
  String fourthWallAwayHours1(int hours) {
    return 'You were gone $hours hours, not that I missed you or anything.';
  }

  @override
  String fourthWallAwayHours2(int hours) {
    return 'You are back! $hours hours of me staring at the door.';
  }

  @override
  String fourthWallAwayHours3(int hours) {
    return '$hours hours? I was counting tiles.';
  }

  @override
  String get fourthWallAwayDay1 =>
      'A whole day without you, I thought you forgot me.';

  @override
  String get fourthWallAwayDay2 =>
      'A full day? I was sitting here counting tiles.';

  @override
  String get fourthWallAwayDay3 =>
      'A whole day without you, the house was very quiet.';

  @override
  String fourthWallSmallHours1(int hour) {
    return 'It is $hour at night! What are you doing up?';
  }

  @override
  String fourthWallSmallHours2(int hour) {
    return 'We are both awake at $hour, our secret.';
  }

  @override
  String fourthWallSmallHours3(int hour) {
    return 'It is $hour and everything is quiet, need anything?';
  }

  @override
  String get fourthWallDawn1 => 'Up early, or have you not slept yet?';

  @override
  String get fourthWallDawn2 =>
      'Dawn has only just come up and you are here? Well done.';

  @override
  String get fourthWallDawn3 => 'An early morning, I am ready if you are.';

  @override
  String get fourthWallPeek1 =>
      'Boo! I was hiding behind the edge of the screen.';

  @override
  String get fourthWallPeek2 => 'Looking for me? Right here.';

  @override
  String get fourthWallPeek3 =>
      'Back from behind the screen, and you are still here.';

  @override
  String get fourthWallPetMoved1 => 'Here? Fine, the view is better from here.';

  @override
  String get fourthWallPetMoved2 => 'Moving me? Warn me first.';

  @override
  String get fourthWallPetMoved3 => 'Okay, I will sit here and watch you.';

  @override
  String get fourthWallSpendLogged1 =>
      'I saw you log that, the numbers are straight.';

  @override
  String get fourthWallSpendLogged2 =>
      'Logged right in front of me, well done.';

  @override
  String get fourthWallSpendLogged3 =>
      'Every entry helps me know your home better.';

  @override
  String get fourthWallGameInvite1 => 'Fancy a quick game with me? Tap here.';

  @override
  String get fourthWallGameInvite2 =>
      'I am free and a game is waiting, tap here.';

  @override
  String get fourthWallGameInvite3 =>
      'I have a fun game, will you play? Tap here.';

  @override
  String fourthWallPaywall1(String name) {
    return 'I see you looking at the prices, take your time.';
  }

  @override
  String fourthWallPaywall2(String name) {
    return 'I will not push you, but $name would be very happy.';
  }

  @override
  String fourthWallPaywall3(String name) {
    return 'Do not worry, I am with you either way.';
  }

  @override
  String get gameNameQuest => 'Zado\'s Quest';

  @override
  String get gameBlurbQuest =>
      'Run and jump over gaps and spikes, stomp enemies, collect seeds';

  @override
  String questTitle(String name) {
    return '$name\'s Quest';
  }

  @override
  String questHint(String name) {
    return 'Touch the screen to make $name jump, keep touching to jump higher';
  }

  @override
  String questOver(String name) {
    return '$name ran out of hearts';
  }

  @override
  String questLevel(int level) {
    return 'Level $level';
  }

  @override
  String questLivesSemantics(int count) {
    return 'Hearts $count';
  }

  @override
  String get questMoveLeft => 'Slower';

  @override
  String get questMoveRight => 'Faster';

  @override
  String get petPlayButton => 'Play with it';

  @override
  String petPlayedLine(int score) {
    return 'We played and I caught $score!';
  }

  @override
  String ballGameTitle(String name) {
    return 'Play with $name';
  }

  @override
  String get ballGameHint => 'Catch the ball before it gets away!';

  @override
  String ballGameClock(int n) {
    return '$n s';
  }

  @override
  String ballVerdict0(String name) {
    return '$name is waiting to play again';
  }

  @override
  String ballVerdict1(String name) {
    return 'Nice! $name is happy';
  }

  @override
  String ballVerdict2(String name) {
    return 'Bravo! $name is over the moon';
  }

  @override
  String ballVerdict3(String name) {
    return 'Legend! $name can\'t believe it';
  }

  @override
  String get savingsSceneWaiting => 'Gathering your funds, one moment…';

  @override
  String get savingsSceneEmpty =>
      'No fund yet. Open the first one and I will count with you.';

  @override
  String savingsSceneProgress(int done, int total) {
    return '$done of $total funds complete, keep going.';
  }

  @override
  String get savingsSceneAllDone =>
      'Every fund is complete. Well done, all of you!';

  @override
  String get aiSceneWaiting =>
      'Reading your transactions and writing the report, one moment…';

  @override
  String aiSceneEmpty(int count) {
    return '$count of 3 expenses logged. Keep going and I will analyse them with you.';
  }

  @override
  String get aiSceneResult => 'The report is ready. Here is what I found.';

  @override
  String get nearbySceneWaiting => 'Looking around you, one moment…';

  @override
  String get nearbySceneEmpty =>
      'Nothing near you right now. Set your location and I will look.';

  @override
  String nearbySceneResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Found $count shops near you.',
      one: 'Found 1 shop near you.',
    );
    return '$_temp0';
  }

  @override
  String get scanSceneWaiting => 'Reading your receipt, one moment…';

  @override
  String get scanSceneEmpty =>
      'I can\'t make the paper out. Photograph it again and I\'m with you.';

  @override
  String get scanSceneResult =>
      'Read it. Check the amount and category, I\'m right here.';

  @override
  String get supportSceneWaiting => 'Ask me anything about Zad, I\'m with you.';

  @override
  String get supportSceneChatting =>
      'Keep going with me. If we get nowhere, talk to the support team.';

  @override
  String get supportSceneTicketSent =>
      'Your message reached the support team. They will reply by email.';

  @override
  String get marketScenePicking =>
      'Pick your country and I\'ll set the dialect and currency.';

  @override
  String get marketScenePicked => 'Done. Tap continue and I\'m with you.';

  @override
  String get bankSceneNotGranted =>
      'Let me read your bank notifications and I\'ll log your spending.';

  @override
  String get bankSceneSilent => 'On • waiting for the first notification.';

  @override
  String get bankSceneStalled =>
      'I stopped seeing bank messages. Switch the access off and on again.';

  @override
  String get bankSceneFlowing =>
      'Bank messages are coming in and I\'m logging them with you.';

  @override
  String get bankSceneGuideStep =>
      'One step at a time, I\'m with you. You only turn this on once.';

  @override
  String get budgetSuggestionSceneIdle =>
      'I worked out a budget closer to what you really spend. Want to apply it?';

  @override
  String get budgetSuggestionSceneApplied => 'Applied. Your budget is updated.';

  @override
  String get budgetSuggestionSceneDismissed => 'Okay, we left it as it is.';

  @override
  String get affiliateSuggestionSceneConsent =>
      'I can suggest alternatives for what you ran out of. Your call.';

  @override
  String get affiliateSuggestionSceneBrowsing =>
      'These are alternatives for what you finished. Pick what suits you.';

  @override
  String get chefSceneToss => 'Hup! Flipped it in the air';

  @override
  String get chefSceneTaste => 'Mmm... needs a pinch of salt';

  @override
  String get chefScenePot => 'The pot is bubbling... smells amazing';

  @override
  String get chefSceneZadoLabel => 'Zado the chef';

  @override
  String get chefScenePotLabel => 'The chef\'s pot';

  @override
  String get chefCookStart => 'Cook along with Zado';

  @override
  String get chefCookNext => 'Next';

  @override
  String get chefCookBack => 'Back';

  @override
  String get chefCookFinish => 'We\'re done cooking';

  @override
  String get chefCookExit => 'Leave cooking';

  @override
  String get chefCookIngredients => 'Get the ingredients ready';

  @override
  String get chefCookTimerStart => 'Start timer';

  @override
  String get chefCookTimerStop => 'Stop timer';

  @override
  String get chefCookTimerDone => 'Time is up';

  @override
  String chefCookTimerLeft(String time) {
    return '$time left';
  }

  @override
  String chefCookPotLabel(int n, int total) {
    return 'Pot: $n of $total ingredients in';
  }

  @override
  String get chefCookStarsLabel => 'Three stars for the cook';

  @override
  String chefCookStepOf(int n, int total) {
    return 'Step $n of $total';
  }

  @override
  String get chefPicksTitle => 'Chef\'s picks';

  @override
  String get chefPicksSub => 'From your pantry, your taste and today\'s trends';

  @override
  String chefPicksFamily(int n) {
    return 'Sized for a household of $n';
  }

  @override
  String chefPickExpiring(String items) {
    return '$items will spoil soon, use it up';
  }

  @override
  String chefPickPantry(String items) {
    return 'You have $items';
  }

  @override
  String get chefPickTrend => 'Trending today';

  @override
  String chefPickTrendItem(String item) {
    return 'Everyone is buying $item today';
  }

  @override
  String get chefPickLiked => 'You liked it before';

  @override
  String get chefPickDefault => 'The chef\'s pick today';

  @override
  String chefPickMissing(String items) {
    return 'Missing: $items';
  }

  @override
  String chefChipAdd(String name) {
    return 'Add $name to the shopping list';
  }

  @override
  String chefChipAdded(String name) {
    return '$name is on the list';
  }

  @override
  String get chefSecretLocked => 'Tap to open the chef\'s secret';

  @override
  String get chefSecretOpened => 'The chef\'s secret is open';

  @override
  String get chefStuckButton => 'Stuck on something?';

  @override
  String get chefStuckField => 'Ask about this step';

  @override
  String get chefStuckSend => 'Ask Zado';

  @override
  String get chefStuckCancel => 'Cancel';

  @override
  String get chefStuckClose => 'Close';

  @override
  String get chefStuckRetry => 'Try again';

  @override
  String get chefStuckFailed => 'Zado could not answer this time. Try again.';

  @override
  String get chefStuckBusy =>
      'Zado is still answering another question. Wait a moment.';

  @override
  String get chefStuckLocked =>
      'You reached today\'s question limit. We continue tomorrow.';

  @override
  String get chefStuckWait1 => 'Zado is stirring the pot and thinking…';

  @override
  String get chefStuckWait2 => 'Looking through the chef\'s notebook…';

  @override
  String get chefStuckWait3 =>
      'A moment, the answer is coming. Keep an eye on the pot.';

  @override
  String get chefStuckWait4 => 'Tasting and adjusting the salt…';

  @override
  String get chefStuckSaid => 'Zado says';

  @override
  String get tasbihaHomeNudge => 'No tasbih yet today, let us say one together';

  @override
  String get shopTitle => 'Buy what you\'re missing';

  @override
  String get shopSub => 'From Amazon and shops near you, in one tap';

  @override
  String get shopOrder => 'Order it';

  @override
  String get shopNearbyTitle => 'Near you';

  @override
  String get shopKindMarket => 'Market';

  @override
  String get shopKindPharmacy => 'Pharmacy';

  @override
  String get parentReportTitle => 'Weekly report';

  @override
  String get parentReportSubtitle =>
      'A summary for each child, not each purchase.';

  @override
  String get parentReportSceneWaiting => 'Fetching the weekly reports…';

  @override
  String get parentReportSceneEmpty => 'No report yet. One arrives every week.';

  @override
  String get parentReportSceneReady => 'The weekly reports are in.';

  @override
  String get parentReportChildFallback => 'Child';

  @override
  String parentReportSpent(String amount) {
    return 'Spent $amount';
  }

  @override
  String parentReportTxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count purchases',
      one: '1 purchase',
    );
    return '$_temp0';
  }

  @override
  String parentReportTopCategory(String name) {
    return 'Top category: $name';
  }

  @override
  String parentReportDeltaUp(String pct) {
    return '$pct% more than last week';
  }

  @override
  String parentReportDeltaDown(String pct) {
    return '$pct% less than last week';
  }

  @override
  String get parentReportDeltaFlat => 'Same as last week';

  @override
  String get parentReportDeltaNone => 'No earlier week to compare with';

  @override
  String parentReportLimitExceeded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Went over the daily limit on $count days',
      one: 'Went over the daily limit on 1 day',
    );
    return '$_temp0';
  }

  @override
  String parentReportWeekOf(String date) {
    return 'Week of $date';
  }

  @override
  String get parentReportEarlier => 'Earlier weeks';

  @override
  String get txHeroExpense => 'Say what you spent and the balance follows';

  @override
  String get txHeroIncome => 'New income? Log it and the balance grows';

  @override
  String get txHeroEdit => 'Fix whatever needs fixing';

  @override
  String get groceryHeroLine => 'Pick what you bought to stock the pantry';

  @override
  String get proposalsHeroLine => 'Nothing counts until you decide';

  @override
  String get proposalsLoading => 'Checking for requests';

  @override
  String get proposalsLoadingHint => 'One moment.';

  @override
  String get oblHeroLine => 'Add it once and Zad keeps its date in view';

  @override
  String get familyLoading => 'Loading your family\'s data…';

  @override
  String get morningDigestTitle => 'Morning digest';

  @override
  String get morningDigestToday => 'Today';

  @override
  String get morningDigestYesterday => 'Yesterday';

  @override
  String get adOrPremiumSubscribe => 'Go Premium';

  @override
  String get familyLoungeTitle => 'Family living room';

  @override
  String get familyLoungeInventory => 'Pantry items';

  @override
  String get familyLoungeMedicines => 'Medicines you can see';

  @override
  String get familyLoungeChores => 'Open chores';

  @override
  String get familyLoungeAdults => 'Adults at home';

  @override
  String get familyLoungeBudget => 'Family budget total';

  @override
  String get memberScoreLabel => 'Done';

  @override
  String get memberTasksLabel => 'Chores';

  @override
  String get memberTreesLabel => 'Trees';

  @override
  String get memberRoleAdmin => 'Family admin';

  @override
  String get memberRoleChild => 'Child';

  @override
  String get memberRoleMember => 'Member';

  @override
  String get familyReportTile => 'Family report';

  @override
  String get familyAddWho => 'Who are you adding?';

  @override
  String get familyAddKindDad => 'Dad';

  @override
  String get familyAddKindMom => 'Mom';

  @override
  String get familyAddKindSon => 'Son';

  @override
  String get familyAddKindDaughter => 'Daughter';

  @override
  String get familyAddKindElder => 'Grandparent';

  @override
  String get choreAssignMinor => 'A minor can\'t hand out chores.';

  @override
  String get choreAssignNotAllowed =>
      'Only a family admin or whoever invited the member can assign a chore.';

  @override
  String get choreAssignInvalidTitle =>
      'Write the chore\'s name (up to 120 characters).';

  @override
  String get choreAssignFailed => 'The chore wasn\'t assigned. Try again.';

  @override
  String choreAssignMessage(String assigner, String assignee, String title) {
    return '$assigner asked $assignee to do: $title';
  }

  @override
  String get choreRespondNotYours => 'This chore is someone else\'s.';

  @override
  String get choreRespondNotPending => 'This chore was already answered.';

  @override
  String get choreRespondFailed => 'Couldn\'t save your answer. Try again.';

  @override
  String get choreSuggestFailed => 'Couldn\'t get Zad\'s suggestion right now.';

  @override
  String get memberTraitsNotAllowed =>
      'Only the admin or the member\'s inviter can edit this.';

  @override
  String get memberTraitsFailed => 'Couldn\'t save. Try again.';

  @override
  String get memberTraitsSaved => 'Member details saved.';

  @override
  String choreCardAssignee(String name) {
    return 'Assigned to: $name';
  }

  @override
  String choreCardMinutes(String minutes) {
    return '$minutes min';
  }

  @override
  String get choreStatusPending => 'Waiting for an answer';

  @override
  String get choreStatusAccepted => 'Accepted';

  @override
  String get choreStatusRejected => 'Declined';

  @override
  String get choreStatusDone => 'Done';

  @override
  String get choreCardGone => 'This chore was cancelled.';

  @override
  String choreCardReason(String reason) {
    return 'Reason: $reason';
  }

  @override
  String get choreAccept => 'Accept';

  @override
  String get choreReject => 'Decline';

  @override
  String get choreRejectReasonLabel => 'Reason (optional)';

  @override
  String get choreRejectConfirm => 'Decline the chore';

  @override
  String get choreUndoAssign => 'Take the assignment back';

  @override
  String memberAssignAction(String name) {
    return 'Give $name a chore';
  }

  @override
  String get memberAssignSheetTitle => 'Assign a chore';

  @override
  String get memberAssignTitleLabel => 'Chore name';

  @override
  String get memberAssignSuggest => 'Zad suggests';

  @override
  String get memberAssignSuggestHint =>
      'Zad ranks members by load and taste; you decide.';

  @override
  String get memberAssignNoMembers => 'No members to rank.';

  @override
  String get memberAssignWho => 'Assigned to';

  @override
  String get memberAssignSend => 'Assign';

  @override
  String get memberAssignTitleFirst => 'Write the chore\'s name first.';

  @override
  String get memberTraitsAction => 'Member details';

  @override
  String get memberTraitsKindLabel => 'Relation';

  @override
  String get memberTraitsBirthYear => 'Birth year (optional)';

  @override
  String get memberTraitsSave => 'Save';

  @override
  String get memberKindNone => 'Not set';

  @override
  String get memberKindParent => 'Parent';

  @override
  String get memberKindSpouse => 'Spouse';

  @override
  String get memberKindChild => 'Child';

  @override
  String get memberKindElder => 'Grandparent';

  @override
  String get memberKindRelative => 'Relative';

  @override
  String get memberKindOther => 'Other';

  @override
  String get choreUndoAnswered =>
      'This assignment was answered or is done, so it can\'t be taken back.';

  @override
  String get choreUndoFailed =>
      'Couldn\'t take the assignment back. Try again.';

  @override
  String get profileTabTasks => 'Tasks';

  @override
  String get profileTabTrees => 'Trees';

  @override
  String get profileTabAbout => 'About';

  @override
  String profileDoneTitle(String count) {
    return 'Done ($count)';
  }

  @override
  String profileUpcomingTitle(String count) {
    return 'Upcoming ($count)';
  }

  @override
  String get profileDoneEmpty => 'Nothing done yet.';

  @override
  String get profileUpcomingEmpty => 'Nothing coming up.';

  @override
  String get profileTreesEmpty =>
      'No tasbiha tree yet. The first tasbiha plants one.';

  @override
  String profileResponsibleBy(String name) {
    return 'Looked after by $name';
  }

  @override
  String profileAge(String age) {
    return '$age years old';
  }

  @override
  String get profileScoreHint =>
      'Score = tasks and commitments, an adult\'s savings goal, and tasbiha. Never compared by money.';

  @override
  String get profileScoreNone =>
      'Nothing to count yet. The first task starts the score.';

  @override
  String profileReward(String amount) {
    return 'Reward: $amount';
  }

  @override
  String get profileSpendLimit => 'Spending limit';

  @override
  String get profileEdit => 'Edit';

  @override
  String get profileDaily => 'Daily';

  @override
  String get profileWeekly => 'Weekly';

  @override
  String get profileRoleTitle => 'Role in the family';

  @override
  String get profileRemove => 'Remove from the family';

  @override
  String profileRemoveAsk(String name) {
    return 'Remove $name from the family?';
  }

  @override
  String get profileRemoveYes => 'Remove';

  @override
  String get profileReportAction => 'Family report PDF';

  @override
  String get profileRetry => 'Try again';

  @override
  String get familyAddBirthYear => 'Birth year (optional)';

  @override
  String get familyAddResponsible =>
      'When they join with the code, you are recorded as the one who invited them and look after them, and their kind and age are saved with them.';

  @override
  String get familyAddChildNote =>
      'Children join with no money items, and you do the following.';

  @override
  String profilePercent(String value) {
    return '$value%';
  }

  @override
  String get familyAddBirthYearBad =>
      'That year is not valid. Use four digits like 2012.';

  @override
  String get undoChoreAnswered =>
      'This chore was already answered or finished, so it cannot be taken back.';

  @override
  String get undoChoreFinal =>
      'Accepting or declining a chore is final, so it cannot be taken back.';

  @override
  String get familyAddPrepareFailed =>
      'The invite went out, but the kind and year were not saved. You can add them from the profile after they join.';

  @override
  String get brainWeekTitle => 'What I learned this week';

  @override
  String get brainWeekSubtitle =>
      'What Zad found out about you in the last 7 days. Anything wrong, take it back.';

  @override
  String get brainWeekEmptyTitle => 'Nothing new learned yet';

  @override
  String get brainWeekEmptyBody =>
      'Whenever you talk to Zad or tell it about your home, what it understood shows up here.';

  @override
  String get brainDecisionsTitle => 'Decisions you can undo';

  @override
  String get brainDecisionsSubtitle =>
      'What Zad recorded or changed in the last 7 days. Undoing puts it back as it was.';

  @override
  String get brainDecisionsEmptyTitle => 'No decisions this week';

  @override
  String get brainDecisionsEmptyBody =>
      'Anything Zad records or changes for you shows up here, and you can undo it.';

  @override
  String get brainWeekFailedTitle => 'Couldn\'t load Zad\'s week';

  @override
  String get brainWeekFailedBody => 'Check your connection and try again.';

  @override
  String get brainWeekRetry => 'Try again';

  @override
  String get brainWeekUndo => 'Undo';

  @override
  String get brainWeekUndone => 'Undone';

  @override
  String get brainWeekNotUndoable => 'Can\'t be undone';

  @override
  String brainWeekUndoConfirmTitle(String label) {
    return 'Undo \"$label\"?';
  }

  @override
  String get brainWeekUndoConfirmBody =>
      'Zad will put it back as it was before the change. You won\'t be able to undo the undo.';

  @override
  String get brainWeekUndoKeep => 'Wait';

  @override
  String brainWeekUndoDone(String label) {
    return 'Undid \"$label\"';
  }

  @override
  String brainWeekShowAll(int count) {
    return 'Show all ($count)';
  }

  @override
  String get brainWeekShowLess => 'Show less';

  @override
  String get brainLabCardTitle => 'Zad\'s lab';

  @override
  String get brainLabCardBody =>
      'Try before you decide: can your home afford it? What is the cheapest basket? Who does what?';

  @override
  String get brainLabEyebrow => 'Experiments on your real data';

  @override
  String get brainLabState => 'Calculations only, nothing changes';

  @override
  String get brainLabNotAllowedTitle => 'The lab is for adults';

  @override
  String get brainLabNotAllowedBody =>
      'These numbers belong to the adults of the home.';

  @override
  String get brainLabFailedTitle => 'Couldn\'t calculate';

  @override
  String get brainLabFailedBody =>
      'Check your connection and try again shortly.';

  @override
  String get brainLabResTitle => 'Can your home afford it?';

  @override
  String get brainLabResBody =>
      'Enter an amount you will pay once or every month, and Zad works it out over 6 months from your home\'s real history.';

  @override
  String get brainLabResOneTime => 'One-time amount';

  @override
  String get brainLabResMonthly => 'Monthly amount';

  @override
  String get brainLabResRun => 'Calculate';

  @override
  String get brainLabResNeedAmount => 'Enter an amount first';

  @override
  String get brainLabResNoHistoryTitle => 'Not enough activity yet';

  @override
  String get brainLabResNoHistoryBody =>
      'Record some income and spending first, and Zad will calculate it.';

  @override
  String get brainLabVerdictAffordable => 'You can afford it comfortably';

  @override
  String get brainLabVerdictTight =>
      'It will be tight, but you will not go under';

  @override
  String get brainLabVerdictNot =>
      'You can\'t afford it: the balance goes below zero';

  @override
  String brainLabResFirstNegative(String month) {
    return 'The balance first goes below zero in $month';
  }

  @override
  String brainLabResLowest(String amount, String month) {
    return 'Lowest balance: $amount in $month';
  }

  @override
  String brainLabResPayback(int months) {
    return 'The monthly surplus pays it back in $months months';
  }

  @override
  String brainLabResDailyCut(String amount) {
    return 'You would need to save $amount a day to break even';
  }

  @override
  String get brainLabResLowHistory =>
      'Under two months of history, so this is approximate';

  @override
  String get brainLabResFits => 'This cycle: absorbed without you noticing';

  @override
  String get brainLabResNoticeable => 'This cycle: you will feel it a little';

  @override
  String get brainLabResHeavy => 'This cycle: heavy on what is left';

  @override
  String get brainLabResOver => 'This cycle: more than what is available';

  @override
  String get brainLabBasketTitle => 'Cheapest basket';

  @override
  String get brainLabBasketBody =>
      'Zad splits your shopping list across the stores for the lowest total from prices people reported.';

  @override
  String get brainLabBasketRun => 'Calculate from my list';

  @override
  String get brainLabBasketEmptyTitle => 'Your shopping list is empty';

  @override
  String get brainLabBasketEmptyBody => 'Add things to the list and come back.';

  @override
  String get brainLabBasketNoPricesTitle => 'Not enough trusted prices';

  @override
  String get brainLabBasketNoPricesBody =>
      'Zad only quotes a price once at least three homes reported it.';

  @override
  String brainLabBasketTotal(String amount) {
    return 'Total: $amount';
  }

  @override
  String brainLabBasketLine(String item, int qty, String amount) {
    return '$item x $qty: $amount';
  }

  @override
  String brainLabBasketUnavailable(String items) {
    return 'No trusted price for $items';
  }

  @override
  String get brainLabBasketThin =>
      'Few prices are available, so the comparison is approximate';

  @override
  String get brainLabChoreTitle => 'Who does what';

  @override
  String get brainLabChoreBody =>
      'Zad proposes how to share the open chores by each person\'s time and taste. You decide.';

  @override
  String get brainLabChoreRun => 'Propose a split';

  @override
  String get brainLabChoreApply => 'Apply the split';

  @override
  String get brainLabChoreApplied =>
      'Applied. If you change your mind, find it under \"Decisions you can undo\" above.';

  @override
  String get brainLabChoreNoFamily =>
      'The split is for a family. Add members from My family first.';

  @override
  String get agentToolFamilyChorePlanApply => 'Family chore split';

  @override
  String get balanceCardOwnLabel => 'Your balance now';

  @override
  String balanceCardFreeLine(String free, String currency) {
    return 'Free to spend $free $currency';
  }

  @override
  String monthlyLimitSpentCounted(String amount) {
    return 'Spent, counted in the balance · $amount';
  }

  @override
  String get monthlyLimitCycleTransactions => 'This cycle\'s transactions';

  @override
  String balanceCardSemantics(
    String balance,
    String free,
    String currency,
    int days,
  ) {
    return 'Your balance $balance $currency, free to spend $free $currency, $days days left';
  }

  @override
  String get stockSignalsCardTitle => 'Your home in numbers';

  @override
  String get trackRecordCardTitle => 'Zad\'s record';

  @override
  String get trackRecordCardBody =>
      'How accurate its memory is, what followed its messages, and what is trending.';

  @override
  String get trackRecordEyebrow => 'In numbers';

  @override
  String get trackRecordTitle => 'Zad\'s record';

  @override
  String get trackRecordState => 'Counted from what actually happened';

  @override
  String get trackAccuracyTitle => 'Memory accuracy (last 90 days)';

  @override
  String get trackAccuracyNone =>
      'Zad has not asked you to check anything it remembers yet.';

  @override
  String trackAccuracyFew(int answered, int asked) {
    return 'You answered $answered of $asked questions. Too few for a percentage.';
  }

  @override
  String trackAccuracyScore(int pct, int yes, int answered) {
    return '$pct% right ($yes of $answered answers)';
  }

  @override
  String get trackOutcomesTitle =>
      'What followed Zad\'s messages (last 60 days)';

  @override
  String get trackOutcomesNone => 'No message has a counted outcome yet.';

  @override
  String trackOutcomeCounts(int sent, int replied, int acted, int dismissed) {
    return 'Sent $sent · replied within a day $replied · acted on $acted · dismissed $dismissed';
  }

  @override
  String trackKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'bill_reminder': 'Bill reminder',
      'car_reminder': 'Car reminder',
      'goal_review': 'Goal review',
      'habit_budget': 'Habit budget',
      'habit_trial': 'Habit trial',
      'habit_trial_result': 'Habit trial result',
      'home_weekly_digest': 'Weekly summary',
      'listener_gap_alert': 'Bank notifications stopped',
      'med_followup': 'Medicine follow-up',
      'memory_check': 'Memory check',
      'pet_call': 'Companion call',
      'predicted_shortage': 'Running out soon',
      'restock_link': 'Restock link',
      'spend_forecast': 'Spending forecast',
      'spending_ahead': 'Spending ahead of the month',
      'warranty_reminder': 'Warranty reminder',
      'other': 'Other messages',
    });
    return '$_temp0';
  }

  @override
  String get trackTrendsTitle => 'Trending in your country';

  @override
  String get trackTrendsNone => 'No verified trending videos right now.';

  @override
  String trackTrendSource(String platform) {
    return 'A video on $platform';
  }

  @override
  String get trackTrendOpenFailed => 'Could not open the link.';

  @override
  String get trackLoadFailed => 'Could not load this from the server.';

  @override
  String get stockSignalsCardBody =>
      'Pantry, medicine, prices and bills, each number with its source.';

  @override
  String get stockSignalsEyebrow =>
      'Numbers from the server, with their source';

  @override
  String get stockSignalsState =>
      'Calculations only. Nothing changes unless you tap it';

  @override
  String get stockSignalsNotAllowedTitle => 'These numbers are for adults';

  @override
  String get stockSignalsNotAllowedBody =>
      'These are the pantry and money numbers of the adults in the home.';

  @override
  String get stockSignalsFailedTitle => 'The numbers did not come';

  @override
  String get stockSignalsFailedBody =>
      'Check your connection and try again shortly.';

  @override
  String get stockSignalsRetry => 'Try again';

  @override
  String get stockSignalsChannelFailed =>
      'This section could not be read, which is not the same as nothing to show. Try again shortly.';

  @override
  String get stockSignalsSugTitle => 'Today\'s suggestions';

  @override
  String stockSignalsSugBody(int count) {
    return 'Zad shows at most $count suggestions a day so it does not nag. Medicine that ran out always shows.';
  }

  @override
  String get stockSignalsSugEmpty =>
      'No suggestion today: nothing is running short.';

  @override
  String stockSignalsSugHeld(int count) {
    return '$count more suggestions held for later so we do not nag';
  }

  @override
  String get stockSignalsSugAdd => 'Add to the list';

  @override
  String get stockSignalsOnList => 'On the list';

  @override
  String stockSignalsAdded(String name) {
    return 'Added $name to the list';
  }

  @override
  String stockSignalsAlready(String name) {
    return '$name is already on the list';
  }

  @override
  String get stockSignalsUndo => 'Undo';

  @override
  String stockSignalsUndone(String name) {
    return 'Took $name off the list';
  }

  @override
  String get stockSignalsAddFailed => 'Could not add it. Try again.';

  @override
  String get stockSignalsOut => 'Out';

  @override
  String get stockSignalsSoon => 'Running out';

  @override
  String get stockSignalsMedOut => 'Medicine is out';

  @override
  String get stockSignalsMedSoon => 'Medicine is running out';

  @override
  String get stockSignalsEssential => 'Needed';

  @override
  String get stockSignalsRegular => 'Regular';

  @override
  String get stockSignalsStockTitle => 'Pantry: out or running out';

  @override
  String get stockSignalsStockBody =>
      'Judged from your home\'s buying cycle, not a guess. Needed means you buy it often or marked it a staple; the rest is bought when it comes to mind.';

  @override
  String get stockSignalsStockEmpty =>
      'Everything in the pantry is there. Nothing is running out.';

  @override
  String get stockSignalsMedTitle => 'Medicine: by dose and duration';

  @override
  String get stockSignalsMedBody =>
      'Stock ÷ doses a day × units per dose, not a general consumption rate.';

  @override
  String get stockSignalsMedEmpty =>
      'Every medicine has more than a week of stock.';

  @override
  String stockSignalsMedDays(int days) {
    return 'Lasts $days days';
  }

  @override
  String get stockSignalsMedNoForecast => 'No forecast';

  @override
  String get stockSignalsMedAsNeeded =>
      'As needed with no dose schedule, so we do not forecast when it runs out.';

  @override
  String get stockSignalsTrendsTitle => 'What homes are buying today';

  @override
  String get stockSignalsTrendsBody =>
      'Pooled numbers from 5 homes or more. A description, not buying advice.';

  @override
  String get stockSignalsTrendsEmpty => 'No jump in buying today.';

  @override
  String stockSignalsTrendLine(String item, int count) {
    return '$item: $count purchases today';
  }

  @override
  String get stockSignalsAudTitle => 'Where is what you are short of?';

  @override
  String get stockSignalsAudBody =>
      'The chance the item is in stock at the store, from people\'s reports over the last 90 days.';

  @override
  String get stockSignalsAudEmpty =>
      'Not enough reports yet about the items you are short of.';

  @override
  String stockSignalsAudLine(String item, String store, int pct) {
    return '$item: $store, $pct%';
  }

  @override
  String get stockSignalsPriceTitle => 'Prices that rose';

  @override
  String get stockSignalsPriceBody =>
      'Median of the last 14 days against the median of the 15 to 60 days before.';

  @override
  String get stockSignalsPriceEmpty => 'No item has clearly risen in price.';

  @override
  String stockSignalsPriceLine(
    String item,
    int pct,
    String before,
    String recent,
  ) {
    return '$item: +$pct% ($before → $recent)';
  }

  @override
  String stockSignalsPriceSource(int recent, int before) {
    return 'From $recent recent reports and $before before (at least 3 on each side)';
  }

  @override
  String get stockSignalsBillTitle => 'Bills against last year';

  @override
  String get stockSignalsBillBody =>
      'The same month last year, actual numbers. The seasonal forecast stays off until it is measured.';

  @override
  String get stockSignalsBillEmpty => 'No utility bill this month or last.';

  @override
  String stockSignalsBillLine(String label, String month, String amount) {
    return '$label $month: $amount';
  }

  @override
  String stockSignalsBillVs(String last, int pct) {
    return 'Same month last year $last: $pct%';
  }

  @override
  String get stockSignalsBillNoLastYear =>
      'No bill from the same month last year to compare with.';

  @override
  String get agentToolStockSuggestionAdd => 'Added a suggestion to the list';

  @override
  String get chefJourneyStock => 'Pantry';

  @override
  String get chefJourneyAsk => 'Ideas';

  @override
  String get chefJourneyCook => 'Cook';

  @override
  String chefJourneyStepLabel(int n, String name) {
    return 'Stage $n of 3: $name';
  }

  @override
  String chefCookNowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dishes ready from your pantry',
      one: '1 dish ready from your pantry',
    );
    return '$_temp0';
  }

  @override
  String get familyStockTitle => 'Household stock';

  @override
  String get familyStockItems => 'Items in stock';

  @override
  String get familyStockLow => 'Running low';

  @override
  String get familyStockOut => 'Finished';

  @override
  String get familyStockExpiring => 'Expire within a week';

  @override
  String get familyStockLowListTitle => 'Closest to running out';

  @override
  String get familyStockEmpty =>
      'The stock is still empty. The first item anyone at home adds will show here.';

  @override
  String get remoteMemberTitle => 'From afar';

  @override
  String get remoteBadge => 'Away';

  @override
  String get remoteAskAction => 'Ask permission';

  @override
  String get remoteAskPending => 'Request sent. Waiting for their answer.';

  @override
  String get remoteAskSent =>
      'Your request was sent. They will get a notification.';

  @override
  String get remoteAskFailed => 'Could not send the request. Try again.';

  @override
  String get remoteStockTitle => 'Their stock';

  @override
  String get remoteStockEmpty => 'No items recorded on their side yet.';

  @override
  String get remoteMedicinesTitle => 'Their medicines';

  @override
  String get remoteSpendingTitle => 'Their spending, last 30 days';

  @override
  String get remoteLockedMedicines =>
      'Their medicines need their consent before you can see them.';

  @override
  String get remoteLockedSpending =>
      'Their spending needs their consent before you can see it.';

  @override
  String familyStockLowItem(String name, int qty) {
    return '$name: $qty left';
  }

  @override
  String remoteMedicinesLine(int active, int missed) {
    return '$active medicines in use, $missed doses missed this week';
  }

  @override
  String remoteMedicinesLowLine(int count) {
    return '$count medicines nearly finished';
  }

  @override
  String remoteStockLine(int items, int low) {
    return '$items items, $low running low';
  }

  @override
  String medTaskForPerson(String person) {
    return 'For $person';
  }

  @override
  String medTaskDaysLeft(int count) {
    return 'What is left lasts $count days';
  }

  @override
  String get medTaskNotEnoughToday =>
      'What is left will not cover today\'s doses';

  @override
  String get medTaskPharmacyStep => 'Next step: the pharmacy';

  @override
  String medTaskNearest(String name, int meters) {
    return '$name, $meters m away';
  }

  @override
  String get medTaskNoPharmacy =>
      'No recent location, so no pharmacy is suggested.';

  @override
  String get medTaskDoneButton => 'Record the refill';

  @override
  String get medTaskQtyTitle => 'How much did you get';

  @override
  String get medTaskQtyLabel => 'Quantity';

  @override
  String get medTaskQtyInvalid => 'Enter a number from 1 to 10000.';

  @override
  String get medTaskQtyConfirm => 'Record';

  @override
  String get medTaskQueued =>
      'Saved on your phone; it is sent as soon as you are back online.';

  @override
  String get medTaskRecorded => 'Refill recorded and the stock went up.';

  @override
  String get medTaskDoneFailed => 'Could not record the refill. Try again.';

  @override
  String get medTaskUndo => 'Take the refill back';

  @override
  String get medTaskUndone => 'The refill was taken back.';

  @override
  String get medTaskUndoFailed => 'Could not take the refill back.';

  @override
  String get medTaskStripTitle => 'Medicine to pick up';

  @override
  String get medTaskStripEmpty => 'No medicine needs a refill right now.';

  @override
  String get medTaskUseCard =>
      'Record the refill from the medicine card so the stock goes up.';

  @override
  String get settingsSeasonTitle => 'Seasonal look';

  @override
  String get eidDateApprox =>
      'The Eid date is approximate, subject to the official moon sighting.';

  @override
  String widgetSeasonApprox(String line) {
    return '$line (approx., pending moon sighting)';
  }

  @override
  String get settingsSeasonCountry => 'Occasions of the country you are in';

  @override
  String get settingsSeasonBody =>
      'Quiet colours by themselves: Christmas and New Year from Dec 25 to Jan 7, and the occasion days of the country you are in. Turn it off if you prefer.';

  @override
  String get settingsSeasonChristmas => 'Christmas';

  @override
  String get settingsSeasonNewYear => 'New Year';

  @override
  String purchaseRatingTitle(String item) {
    return 'How was \"$item\"?';
  }

  @override
  String get purchaseRatingNecessary => 'Needed it';

  @override
  String get purchaseRatingImpulse => 'Impulse or by chance';

  @override
  String get purchaseRatingDisliked => 'Did not like it';

  @override
  String get purchaseRatingDismiss => 'Not now';

  @override
  String get purchaseRatingFailed => 'Not saved — check your connection.';

  @override
  String get purchaseRatingSaved => 'Saved, thanks.';

  @override
  String get rescuePlanTitle => 'Rescue plan until payday';

  @override
  String get rescuePlanHint =>
      'A suggestion only. Tap an item to open it and decide. Nothing is paid or postponed on its own.';

  @override
  String get rescuePlanPayNow => 'Pay these first';

  @override
  String get rescuePlanDefer => 'Can wait';

  @override
  String get rescuePlanUncovered => 'Needs your decision';

  @override
  String rescuePlanShortfall(String amount) {
    return 'Short by $amount';
  }

  @override
  String get apptWentYes => 'Yes, I went';

  @override
  String get apptWentTitle => 'My appointments';

  @override
  String get apptWentDone => 'Done, the appointment is marked as attended.';

  @override
  String get apptWentGone =>
      'This appointment was cancelled or no longer exists, so nothing changed.';

  @override
  String get apptWentFailed =>
      'Sorry, I couldn\'t record that — press “Done” in My appointments.';

  @override
  String get apptWentChildYes => 'Yes, they went';

  @override
  String get apptWentChildDone => 'Done, recorded that they went.';

  @override
  String get apptWentChildFailed =>
      'Sorry, I couldn\'t record that — try again in a little while.';

  @override
  String get familyChatSosAck => 'I saw it, I\'m on it';

  @override
  String familyChatSosAcked(String name) {
    return '$name confirmed seeing the call';
  }

  @override
  String get familyChatSosAckFailed => 'Couldn\'t record that. Try again.';

  @override
  String get familyLinksTitle => 'Linked homes';

  @override
  String get familyLinksNote =>
      'Linking alone opens no data. Only the people you pick by name can see your medicines.';

  @override
  String get familyLinksCreate => 'Create a link code';

  @override
  String get familyLinksEnter => 'I have a link code';

  @override
  String get familyLinksCodeLabel => 'Link code';

  @override
  String get familyLinksLink => 'Link the two homes';

  @override
  String get familyLinksOtherHome => 'A linked home';

  @override
  String familyLinksWithName(String name) {
    return '$name\'s home';
  }

  @override
  String get familyLinksWaiting =>
      'Waiting for the other home. The code works once, for 7 days.';

  @override
  String get familyLinksCopy => 'Copy the code';

  @override
  String get familyLinksCopied => 'Code copied';

  @override
  String get familyLinksUnlink => 'Unlink';

  @override
  String get familyLinksDropCode => 'Cancel the code';

  @override
  String get familyLinksUnlinkAsk => 'Unlink from this home?';

  @override
  String get familyLinksInvalidCode => 'That code isn\'t right.';

  @override
  String get familyLinksUsedCode =>
      'That code was already used or cancelled. Ask for a new one.';

  @override
  String get familyLinksExpiredCode =>
      'That code has expired. Ask for a new one.';

  @override
  String get familyLinksSelf =>
      'That\'s your own home\'s code. Send it to the other home.';

  @override
  String get familyLinksAlready => 'These two homes are already linked.';

  @override
  String get familyLinksTooMany => 'Too many tries. Try again later.';

  @override
  String get familyLinksTooManyCodes =>
      'Too many codes are waiting. Cancel one first.';

  @override
  String get familyLinksFailed => 'That didn\'t go through. Try again.';

  @override
  String get bankDiscloseTitle => 'Zad needs to read your notifications';

  @override
  String get bankDiscloseBody =>
      '\"Notification access\" lets Zad see all notifications on your phone, even when the app is closed. On the phone, Zad takes the text only from your SMS app, the banks it knows and the apps you choose, to record your spending and remind you of what concerns you. It does not take the text of chat apps or of apps you did not choose, and nothing is read on a child\'s account.\n\nSent to Zad\'s server (title and text): from those only: bank and wallet notifications, any notification that carries an amount (even from a messaging app), offers from shopping and delivery apps, and notices about appointments, government paperwork, results (including lab results) and parcels. A copy with account and card numbers masked is kept until you delete your account.\n\nWho receives it: Zad\'s server, the AI service (Google Gemini or Groq) to understand it, and Telegram if you linked it. We do not sell it or use it for ads. One-time passcodes (OTP) are ignored.\n\nYou can turn the access off in your phone\'s settings at any time.';

  @override
  String get pharmacyNotMedical =>
      'Zad is a household organiser, not a medical device: it does not diagnose, treat, cure or prevent any condition. Ask your doctor or pharmacist before any decision about medicine.';

  @override
  String get locationDiscloseTitle => 'Zad needs your location';

  @override
  String get locationDiscloseBody =>
      'Zad reads your phone\'s location when you open \"Near you\" or tap a button that needs it, to show nearby shops and pharmacies, to turn on street alerts, and to save a place you set for your children.\n\nWho receives it: an approximate point (about 100 m) goes to Zad\'s server and is kept as your last location, to map services (Google Places, LocationIQ, OpenStreetMap) and to a weather service (Open-Meteo). The AI assistant (Google Gemini or Groq) may receive your city and the names of nearby shops. If you save where you are as a place for your child, the exact point is stored and sent to their phone.\n\nThis permission is only while the app is open. Background use has its own separate permission.';

  @override
  String get locationDiscloseBackgroundTitle =>
      'Location all the time, even when the app is closed';

  @override
  String get locationDiscloseBackgroundBody =>
      'Zad uses your phone\'s location in the background, even when the app is closed or not in use, for:\n• Street alerts: reminding you of what you are missing near a supermarket or pharmacy, and noticing when you leave home and come back.\n• Pharmacy radar: if you turned on \"Help others find medicine\", reaching a pharmacy is shared as an anonymous signal that someone was there.\n• Children\'s places: if you agreed to be followed, the person following learns that you entered or left a place they set.\n\nWho receives it: Zad\'s server gets the name and position of a shop you pass, the times you left and returned, and an approximate point (about 100 m) when it looks for shops. Map services (Google Places, LocationIQ, OpenStreetMap) get the approximate point, and the AI assistant (Google Gemini or Groq) may see your outings and shop names. The person following you gets entered and left only.\n\nYou can stop it in Zad or in Android settings at any time. On the next step, choose \"Allow all the time\".';

  @override
  String get locationDiscloseAccept => 'I agree';

  @override
  String get locationDiscloseDecline => 'No thanks';

  @override
  String get staplesTitle => 'Buying habits Zad noticed';

  @override
  String get staplesBody =>
      'From your purchase days only. Confidence drops if the habit stops.';

  @override
  String get staplesEmpty =>
      'None yet: it takes at least 3 purchase days of the same item, evenly spaced.';

  @override
  String get staplesFailed => 'Could not read the habits right now.';

  @override
  String staplesLine(String item, int days) {
    return 'You buy $item about every $days days';
  }

  @override
  String staplesWhy(int count, int window, String date, int confidence) {
    return 'Why: $count different purchase days in the last $window days, last on $date. Zad is $confidence% sure';
  }

  @override
  String get staplesRight => 'Right';

  @override
  String get staplesWrong => 'Wrong';

  @override
  String get staplesConfirmed => 'You said this is right';

  @override
  String get staplesRightSaid => 'Noted';

  @override
  String get staplesWrongTitle => 'Is this habit wrong?';

  @override
  String staplesWrongBody(String item) {
    return 'It will be hidden for 30 days and $item will not be suggested. It may show again after that, and you can bring it back any time.';
  }

  @override
  String get staplesWrongYes => 'Yes, wrong';

  @override
  String get staplesWrongSaid => 'Hidden for 30 days';

  @override
  String get staplesUndo => 'Undo';

  @override
  String get staplesMutedTitle => 'Hidden for now';

  @override
  String staplesMutedLine(String item, String date) {
    return '$item: may show again from $date';
  }

  @override
  String get staplesRestore => 'Bring back';

  @override
  String get staplesRestored => 'Brought back';

  @override
  String get staplesNotSaved => 'That was not saved. Try again.';

  @override
  String get twinTitle => 'Other things Zad noticed';

  @override
  String get twinBody =>
      'From what you have recorded only. Confidence drops if the habit changes.';

  @override
  String get twinEmpty => 'Not enough evidence yet.';

  @override
  String twinConsumption(String item, String amount) {
    return '$item: about $amount used a week';
  }

  @override
  String twinWeekly(String day) {
    return 'Home shopping repeats on $day';
  }

  @override
  String twinSeason(String season, int percent) {
    String _temp0 = intl.Intl.selectLogic(season, {
      'winter': 'winter',
      'spring': 'spring',
      'summer': 'summer',
      'other': 'autumn',
    });
    return 'Grocery spending rises about $percent% in $_temp0';
  }

  @override
  String twinCommitment(String name, String amount) {
    return 'A monthly payment: $name, about $amount';
  }

  @override
  String twinTransport(String mode, int count) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'fuel': 'You pay for fuel',
      'ride': 'You pay for taxis or ride apps',
      'other': 'You pay for public transport',
    });
    return '$_temp0 (about $count a month)';
  }

  @override
  String twinWhy(String evidence, int window, String date, int confidence) {
    return 'Why: $evidence in the last $window days, last on $date. Zad is $confidence% sure';
  }

  @override
  String twinEvidenceUse(int count) {
    return 'the stock went down $count times';
  }

  @override
  String twinEvidenceRepurchase(int count) {
    return 'an estimate from $count repeat purchases';
  }

  @override
  String twinEvidenceWeekly(int count, int total) {
    return '$count of $total shopping days fell on this day';
  }

  @override
  String twinEvidenceSeason(int count) {
    return 'this season ran above usual in $count years';
  }

  @override
  String twinEvidenceCommitment(int count) {
    return '$count payments about a month apart';
  }

  @override
  String twinEvidenceTransport(int count) {
    return 'this spend was recorded on $count days';
  }

  @override
  String get twinWrongBody =>
      'It will be hidden for 30 days. It may show again after that, and you can bring it back any time.';

  @override
  String get sleepDiscloseTitle => 'Let Zad learn your sleep times?';

  @override
  String get sleepDiscloseBody =>
      'If you agree, your phone records when the screen is locked and unlocked at night, even while the app is closed, so Zad stays quiet while you sleep. Those moments stay on your phone; only your bedtime, wake time and the number of nights are sent to Zad\'s server. You can turn it off at any time, which clears what was learned.';

  @override
  String get adSheetWatch => 'Watch an ad and carry on';

  @override
  String get adSheetBody => 'One ad, and your request is sent again by itself.';

  @override
  String get adSheetConfirming =>
      'Confirming the reward, then sending your request…';

  @override
  String get adSheetLate => 'The reward has not reached your balance yet.';

  @override
  String get adSheetCheckAgain => 'Check again';

  @override
  String get adCardTitle => 'Watch an ad, get attempts';

  @override
  String adCardGives(String reward) {
    return 'This ad gives you $reward';
  }

  @override
  String get adCardMore => 'Watch more, get more';

  @override
  String pricesPrivateRefused(String item) {
    return 'The price for “$item” was not shared: medicine and health prices are private and are never shown to others.';
  }

  @override
  String get familyLinksMeds => 'Who sees my medicines';

  @override
  String get familyLinksMedsNote =>
      'Nobody until you switch them on. They see names, doses and times only, never your stock or spending. Private medicines stay private.';

  @override
  String get familyLinksMedsShared => 'Medicines opened to you';

  @override
  String familyLinksMedsFrom(String name) {
    return 'From $name';
  }

  @override
  String get familyLinksMedsNone => 'No medicines to show yet.';

  @override
  String familyLinksMedsFor(String name) {
    return 'For $name';
  }

  @override
  String get familyLinksSomeone => 'Someone from the other home';

  @override
  String get urgentRelayTitle => 'If I\'m asleep, also tell someone awake';

  @override
  String get urgentRelayNote =>
      'Urgent only (an unconfirmed dose or appointment, an SOS). You still get it; a copy goes to an awake family member who is allowed to know.';

  @override
  String get urgentRelayFailed => 'That wasn\'t saved. Try again.';

  @override
  String get carsTitle => 'Cars';

  @override
  String get carsHint =>
      'Oil, tyres, battery, insurance and licence, by date and by km';

  @override
  String carsStateCount(int count) {
    return 'Cars saved: $count';
  }

  @override
  String get carAdd => 'Add a car';

  @override
  String get carName => 'Car name';

  @override
  String get carOdometer => 'Odometer now (km), optional';

  @override
  String carReading(int km, String date) {
    return 'Odometer: $km km (on $date)';
  }

  @override
  String carReadingNoDate(int km) {
    return 'Odometer: $km km';
  }

  @override
  String get carReadingUnknown => 'Odometer not entered';

  @override
  String get carUpdateReading => 'Update odometer';

  @override
  String get carDelete => 'Delete car';

  @override
  String carDeleteConfirm(String name) {
    return '\"$name\" and all its items will be deleted.';
  }

  @override
  String get carAddTask => 'Add item';

  @override
  String get carTaskOil => 'Engine oil';

  @override
  String get carTaskTyres => 'Tyres';

  @override
  String get carTaskBattery => 'Battery';

  @override
  String get carTaskInsurance => 'Insurance';

  @override
  String get carTaskLicence => 'Licence';

  @override
  String get carIntervalDays => 'Every how many days, optional';

  @override
  String get carIntervalKm => 'Every how many km, optional';

  @override
  String get carLastDate => 'Last time (YYYY-MM-DD), optional';

  @override
  String get carLastKm => 'Odometer last time (km), optional';

  @override
  String get carDueDate => 'Expiry date (YYYY-MM-DD)';

  @override
  String get carDoneToday => 'Done today';

  @override
  String get carDoneKm =>
      'Odometer now (km); without it there is no km reminder';

  @override
  String get carEdit => 'Edit';

  @override
  String get carSave => 'Save';

  @override
  String get carCancel => 'Cancel';

  @override
  String carExpiresOn(String date) {
    return 'Expires on $date';
  }

  @override
  String carExpiredOn(String date) {
    return 'Expired on $date';
  }

  @override
  String carDueOn(String date) {
    return 'Due on $date';
  }

  @override
  String carWasDueOn(String date) {
    return 'Was due on $date';
  }

  @override
  String carKmLeft(int left, int due, int reading) {
    return '$left km left until $due km, from your last reading ($reading km)';
  }

  @override
  String carKmOver(int due, int reading) {
    return 'Past due ($due km), from your last reading ($reading km)';
  }

  @override
  String get carKmNeeds =>
      'A km reminder needs the odometer now and at the last time';

  @override
  String get carUnknown => 'Unknown yet, add its details';

  @override
  String get carSaveFailed => 'Not saved, check your connection.';

  @override
  String get guardReason_car_task_invalid => 'Unknown car item';

  @override
  String get guardReason_car_not_found =>
      'That car is not saved in your account';

  @override
  String get guardReason_car_task_exists =>
      'That item is already saved for this car';

  @override
  String get guardReason_car_field_invalid =>
      'That field does not belong to this item';

  @override
  String get guardReason_km_invalid =>
      'Odometer or distance must be a whole number of km';

  @override
  String get pantryMergeAction => 'Same as another item? Merge';

  @override
  String pantryMergeTitle(String item) {
    return 'Which item is “$item” the same as?';
  }

  @override
  String get pantryMergeKeepTitle => 'Which name should stay?';

  @override
  String pantryMergeKeepBody(String a, String b) {
    return '“$a” and “$b” become one item in the pantry and shopping list, and their quantities add up. Merging cannot be undone.';
  }

  @override
  String pantryMergeDone(String item) {
    return 'Merged into “$item”';
  }

  @override
  String get pantryMergeFailed =>
      'Nothing was merged. Check your connection and try again.';

  @override
  String get pantryMergeNotSame => 'Not the same product';

  @override
  String get pantryMergeNotSameDone =>
      'Got it, we won\'t ask about these two again';

  @override
  String get pantryMergeNotSameFailed =>
      'The answer was not saved. Check your connection and try again.';

  @override
  String get notifShareTitle =>
      'Sharing what was learned from your notifications';

  @override
  String get notifShareNote =>
      'Titles, dates and offers only: no notification text, amounts or codes. Without your yes nobody sees anything.';

  @override
  String notifShareAsk(String name) {
    return 'Let $name see them?';
  }

  @override
  String get notifShareYes => 'Allow';

  @override
  String get notifShareNo => 'No';

  @override
  String notifShareAllowed(String name) {
    return '$name can see them';
  }

  @override
  String get notifShareStop => 'Stop';

  @override
  String get notifShareSaved => 'Your choice is saved.';

  @override
  String get notifShareFailed => 'Not saved. Try again.';

  @override
  String get notifShareItemsTitle =>
      'From their notifications (shared with you)';

  @override
  String get notifShareSomeone => 'A family member';

  @override
  String get familyPantryAlertHint =>
      'When Zad tells them something is running out, you get a line with the items in Notifications.';

  @override
  String get familyPantryOpenNotifications => 'Open notifications';

  @override
  String get familyReportPantry =>
      'Pantry shortages: sent to your notifications';

  @override
  String get familySharePantry => 'Pantry';

  @override
  String familyShareAskPantry(String name) {
    return '$name wants to see whether things are in your pantry and be alerted when something runs low';
  }

  @override
  String weekdayShort(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'd1': 'Mon',
      'd2': 'Tue',
      'd3': 'Wed',
      'd4': 'Thu',
      'd5': 'Fri',
      'd6': 'Sat',
      'd7': 'Sun',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get schoolLoadFailed => 'Could not load the school timetable';

  @override
  String get commonRetry => 'Try again';

  @override
  String get loadFailedTitle => 'Could not load';

  @override
  String get loadFailedBody => 'Check your connection and try again.';

  @override
  String get traitPromptTitle => 'Let the family admin see your traits?';

  @override
  String get traitPromptBody =>
      'Zad works some things out from your own data, and only you see them. You can let the family admin see them, or keep them private. You can change this from your own page in Family.';

  @override
  String get traitPromptKeep => 'Keep private';

  @override
  String get traitCardTitle => 'Traits';

  @override
  String get traitCardPrivate =>
      'Worked out from your own data. No one else sees what was inferred unless you approve.';

  @override
  String get traitCardShared =>
      'You approved: the family admin can see what is below.';

  @override
  String get traitCardSharedWithYou =>
      'This person approved you seeing what was inferred from their data.';

  @override
  String get traitCardMinor =>
      'Nothing is inferred about a child. Only what was typed in is here.';

  @override
  String get traitCardNoAccount =>
      'No account of their own, so nothing is inferred. Only what was typed in is here.';

  @override
  String get traitCardStopped => 'You stopped inference about you.';

  @override
  String get traitCardNotApproved =>
      'Nothing inferred is shown to you until they approve it from their account.';

  @override
  String get traitCardEmpty => 'Nothing yet.';

  @override
  String get traitCardAdd => 'Add a note';

  @override
  String get traitCardAddHint => 'For example: likes food without chilli';

  @override
  String get traitCardSave => 'Save';

  @override
  String get traitCardDelete => 'Delete this note';

  @override
  String get traitCardApprove => 'Let the family admin see them';

  @override
  String get traitCardUnshare => 'Stop sharing';

  @override
  String get traitCardStop => 'Stop inference';

  @override
  String get traitCardResume => 'Turn inference back on';

  @override
  String traitCardSpending(String category, int share) {
    return 'Often spends on «$category» ($share% of purchases)';
  }

  @override
  String traitCardInterest(String name) {
    return 'Keeps going back to «$name»';
  }

  @override
  String traitCardCommitment(String title, String recurrence) {
    String _temp0 = intl.Intl.selectLogic(recurrence, {
      'monthly': 'monthly',
      'quarterly': 'quarterly',
      'yearly': 'yearly',
      'other': 'recurring',
    });
    return 'Recurring commitment: $title ($_temp0)';
  }

  @override
  String traitCardSubscription(String title) {
    return 'Subscribes to $title';
  }

  @override
  String traitCardAppointment(String title, String recurrence) {
    String _temp0 = intl.Intl.selectLogic(recurrence, {
      'daily': 'daily',
      'weekly': 'weekly',
      'monthly': 'monthly',
      'other': 'recurring',
    });
    return 'Recurring appointment: $title ($_temp0)';
  }

  @override
  String traitCardSource(String source) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'you': 'You wrote it',
      'member': 'They wrote it',
      'holder': 'From the family admin',
      'said': 'You told Zad in chat',
      'transactions': 'From spending',
      'obligations': 'From commitments',
      'subscriptions': 'From subscriptions',
      'appointments': 'From appointments',
      'other': 'Another source',
    });
    return '$_temp0';
  }

  @override
  String traitCardFrom(String source, String date) {
    return '$source · $date';
  }

  @override
  String get navMenu => 'Menu';

  @override
  String supportAgentLine(String body) {
    return 'Support: $body';
  }

  @override
  String get supportLiveStarted =>
      'You are now with a support agent. Write here and they will get it; their reply shows here.';

  @override
  String get supportLiveFailed =>
      'I couldn\'t connect you just now — try again in a little while.';

  @override
  String get supportLiveSendFailed =>
      'Your message didn\'t arrive — send it again.';

  @override
  String get supportLiveNow => 'You\'re talking to a support agent';

  @override
  String get supportLiveEnd => 'End chat';

  @override
  String get supportLiveAsk => 'Live chat';

  @override
  String get custodyTitle => 'Where the child stays';

  @override
  String get custodyNote =>
      'The other home must approve before a schedule works. Either home can stop it.';

  @override
  String get custodyPropose => 'Propose a schedule';

  @override
  String get custodyEdit => 'Propose a change';

  @override
  String get custodyOtherHome => 'the other home';

  @override
  String custodyTodayOurs(String child) {
    return '$child is at our home today';
  }

  @override
  String custodyTodayAt(String child, String home) {
    return '$child is at $home today';
  }

  @override
  String custodyNextOurs(String when) {
    return 'Next handover to our home: $when';
  }

  @override
  String custodyNextTheirs(String when) {
    return 'Next handover to the other home: $when';
  }

  @override
  String custodyZone(String zone) {
    return '$zone time';
  }

  @override
  String get custodyWaitingMine => 'Waiting for the other home to approve';

  @override
  String custodyWaitingTheirs(String child) {
    return 'The other home proposed a schedule for $child';
  }

  @override
  String get custodyOldStays =>
      'The approved schedule keeps working until the change is approved.';

  @override
  String get custodyApprove => 'Approve';

  @override
  String get custodyDecline => 'Decline';

  @override
  String get custodyStop => 'Stop the schedule';

  @override
  String custodyStopAsk(String child) {
    return 'Stop $child\'s schedule? It stops for both homes.';
  }

  @override
  String get custodyWhichHome => 'With which home?';

  @override
  String get custodyChild => 'Child';

  @override
  String get custodyChildTyped => 'I\'ll type the name';

  @override
  String get custodyChildName => 'Child\'s name';

  @override
  String get custodyWeek => 'One week';

  @override
  String get custodyTwoWeeks => 'Two weeks';

  @override
  String get custodyDaysHint =>
      'Tap a day to switch it. Each home needs at least one day.';

  @override
  String custodyWeekOf(String date) {
    return 'Week of $date';
  }

  @override
  String custodyDayOurs(String day) {
    return '$day · ours';
  }

  @override
  String custodyDayTheirs(String day) {
    return '$day · theirs';
  }

  @override
  String custodyHandover(String time) {
    return 'Handover time: $time';
  }

  @override
  String get custodyTimezone => 'Time zone';

  @override
  String get custodySend => 'Send the proposal';

  @override
  String get custodyStale => 'The proposal changed. Look at the latest one.';

  @override
  String get custodyChildExists => 'This child already has a schedule.';

  @override
  String get custodyFailed => 'That didn\'t go through. Try again.';

  @override
  String get custodyDelegate => 'Hand responsibility to the other home';

  @override
  String get custodyDelegateUntil => 'Until the end of which day?';

  @override
  String custodyDelegatedOurs(String date) {
    return 'Delegated to our home to the end of $date';
  }

  @override
  String custodyDelegatedTheirs(String date) {
    return 'Delegated to the other home to the end of $date';
  }

  @override
  String custodyDelegationWaiting(String date) {
    return 'Waiting for the other home to accept, to the end of $date';
  }

  @override
  String custodyDelegationAsk(String child, String date) {
    return 'The other home asks you to be responsible for $child to the end of $date';
  }

  @override
  String get custodyDelegationAccept => 'Take it on';

  @override
  String get custodyDelegationDecline => 'Turn it down';

  @override
  String get custodyDelegationEnd => 'End the delegation';

  @override
  String get custodyDelegationWithdraw => 'Withdraw the offer';

  @override
  String get custodyDelegateNotYours =>
      'Only the home responsible right now can delegate.';

  @override
  String get introCarQuestion => 'Do you have a car?';

  @override
  String get introCarYes => 'Yes';

  @override
  String get introCarNo => 'No';

  @override
  String scanBankDayQuestion(String amount, String merchant, String day) {
    return '$amount at $merchant on $day: is this receipt that bank charge?';
  }

  @override
  String get scanStockOnlySame => 'Stock only (same payment)';

  @override
  String get scanStockAndExpense => 'Stock + expense';

  @override
  String cashLeftRecorded(String amount) {
    return 'Recorded, $amount cash left';
  }

  @override
  String get discPrivacyTitle => 'Your home’s safety and privacy';

  @override
  String get discPrivacySubtitle =>
      'Your home is a trust: how your data is protected';

  @override
  String get discPrivacyIsolated =>
      'Your data is kept apart from every other home.';

  @override
  String get discPrivacyTransit =>
      'Encrypted on the way between your phone and our server.';

  @override
  String get discPrivacySharing =>
      'Optional sharing stays off until you turn it on.';

  @override
  String get discPrivacyNoSale => 'We do not sell your data.';

  @override
  String get discPrivacyControl => 'Download or delete it whenever you like.';

  @override
  String get discPrivacyWhere =>
      'Download and account deletion are in your account screen.';

  @override
  String get discPrivacyFull => 'The full privacy policy';

  @override
  String get discTry => 'Try';

  @override
  String get discTourTitle => 'A quick tour of Zad';

  @override
  String get discTourSubtitle => 'The four main things in a minute';

  @override
  String get discTourChat => 'Send anything';

  @override
  String get discTourChatBody =>
      'A receipt photo, a bank message, a voice note or a question, in one box.';

  @override
  String get discTourHome => 'Spending and the pantry';

  @override
  String get discTourHomeBody =>
      'What you have, what is running out, what you spent.';

  @override
  String get discTourHealth => 'Family health and medicines';

  @override
  String get discTourHealthBody =>
      'Dose times and a warning before a medicine runs out.';

  @override
  String get discTourOffers => 'Offers and saving';

  @override
  String get discTourOffersBody => 'Offers on what your home needs.';

  @override
  String get discWhatCanI => 'What can I do?';

  @override
  String get discSendAnything =>
      'Send anything here (photo, voice, bank message or a question) and I will file it.';

  @override
  String get discWelcomeSafety =>
      '🔒 Your data is kept apart from other homes, and sharing is off until you turn it on.';

  @override
  String get discButtonExpense => 'Try recording an expense';

  @override
  String get discButtonTour => 'Quick tour';

  @override
  String get discExampleExpense => 'I spent 50 on transport';

  @override
  String get discExampleShopping => 'Add milk and bread to the shopping list';

  @override
  String get discExampleMedicine => 'Remind me of my medicine daily at 9 am';

  @override
  String get discExampleMeal => 'What can I cook with what I have?';

  @override
  String get discExampleAppointment =>
      'I have a doctor’s appointment Thursday at 6 pm';

  @override
  String get discExampleMonth => 'How much did I spend this month?';

  @override
  String get heldReasonLowValue =>
      'I was not sure it was worth interrupting you';

  @override
  String get heldReasonFasting => 'I waited for Maghrib while you were fasting';

  @override
  String twinSpendStore(String name, int percent) {
    return 'Most grocery shopping is at $name ($percent% of shopping days)';
  }

  @override
  String twinSpendSmall(String name, String amount) {
    return 'Small payments add up at $name: about $amount a month';
  }

  @override
  String twinSpendDay(String day, int percent) {
    return 'Spending runs high on $day: $percent% of everyday spending';
  }

  @override
  String twinEvidenceSpend(int count) {
    return 'this spend was recorded on $count days';
  }

  @override
  String get tasteTitle => 'Food likes and dislikes';

  @override
  String get tasteBody =>
      'Used only for meal suggestions, without names. No food is ruled out.';

  @override
  String get tasteEmpty => 'Nothing recorded yet.';

  @override
  String get tasteFailed => 'Could not read the food tastes right now.';

  @override
  String tasteLikes(String item) {
    return 'Likes: $item';
  }

  @override
  String tasteDislikes(String item) {
    return 'Not to their taste: $item';
  }

  @override
  String get tasteAddLike => 'Add a favourite';

  @override
  String get tasteAddDislike => 'Add a dislike';

  @override
  String get tasteHint => 'For example: okra';

  @override
  String get glTitle => 'Glucose and insulin';

  @override
  String get glNotMedical =>
      'Zad is not a medical device and does not replace your doctor or emergency services.';

  @override
  String get glIntro =>
      'Record your readings and doses. Zad watches them with you, alerts you at the limits your doctor gave you and prepares them for your visit. Zad does not diagnose and never suggests a dose.';

  @override
  String get glTurnOn => 'Turn tracking on';

  @override
  String get glTurnOff => 'Turn tracking off';

  @override
  String get glTurnOffAsk =>
      'Turn tracking off? Your records stay, and nobody but you can see them.';

  @override
  String get glGuardianOnly => 'Your guardian turns this on and sets it up.';

  @override
  String get glChooseUnit =>
      'First choose your meter\'s unit (mg/dL or mmol/L) in settings.';

  @override
  String get glAlertOff =>
      'The danger alert is not working. Enter the low and high limits your doctor gave you.';

  @override
  String get glAddReading => 'Add reading';

  @override
  String get glAddDose => 'Add dose';

  @override
  String get glAte => 'I ate';

  @override
  String get glReadings => 'Readings';

  @override
  String get glDoses => 'Doses';

  @override
  String get glNoReadings => 'No readings yet.';

  @override
  String get glNoDoses => 'No doses yet.';

  @override
  String get glRegimen => 'Insulin from your prescription';

  @override
  String get glAddRegimen => 'Add insulin from the prescription';

  @override
  String get glFromPrescription =>
      'Type what your prescription says, as it is. Zad never calculates or changes a number.';

  @override
  String get glKindMeal => 'Meal-time';

  @override
  String get glKindLong => 'Long-acting';

  @override
  String get glInsulinName => 'Insulin name';

  @override
  String get glPrescribedUnits => 'Units on the prescription';

  @override
  String get glAddTime => 'Add a time';

  @override
  String get glPenOpened => 'Pen or vial opened on';

  @override
  String get glPenValidDays => 'Days it keeps once opened (from the leaflet)';

  @override
  String glPenExpired(String name) {
    return '$name: the period you entered after opening has passed. Check the leaflet or ask a pharmacist.';
  }

  @override
  String glPenUntil(String date) {
    return 'Pen until $date';
  }

  @override
  String get glUnitsTaken => 'Units you actually took';

  @override
  String glUnitsCount(String units) {
    return '$units units';
  }

  @override
  String get glUnitsInvalid => 'Enter the number of units.';

  @override
  String get glSite => 'Injection site';

  @override
  String glLastSite(String site) {
    return 'Last site you recorded: $site';
  }

  @override
  String get glSiteAbdomenLeft => 'Abdomen, left';

  @override
  String get glSiteAbdomenRight => 'Abdomen, right';

  @override
  String get glSiteThighLeft => 'Left thigh';

  @override
  String get glSiteThighRight => 'Right thigh';

  @override
  String get glSiteArmLeft => 'Left arm';

  @override
  String get glSiteArmRight => 'Right arm';

  @override
  String get glSiteButtockLeft => 'Buttock, left';

  @override
  String get glSiteButtockRight => 'Buttock, right';

  @override
  String glDuplicate(int minutes) {
    return 'You recorded a dose $minutes minutes ago. Are you sure?';
  }

  @override
  String get glValue => 'Reading';

  @override
  String get glValueInvalid => 'Type the number as the meter shows it.';

  @override
  String glUnusual(String value, String unit) {
    return '$value $unit is outside the usual range. Is that what the meter shows?';
  }

  @override
  String get glCtxFasting => 'Fasting';

  @override
  String get glCtxBeforeMeal => 'Before a meal';

  @override
  String get glCtxAfterMeal => 'After a meal';

  @override
  String get glCtxBedtime => 'Bedtime';

  @override
  String get glCtxOther => 'Other';

  @override
  String get glConfirmPhotoTitle => 'Confirm the reading';

  @override
  String get glConfirmPhotoBody =>
      'Check the number, unit and time against the meter. Nothing is saved until you confirm.';

  @override
  String get glConfirmSave => 'Yes, save';

  @override
  String get glSave => 'Save';

  @override
  String get glCancel => 'Cancel';

  @override
  String get glYes => 'Yes';

  @override
  String get glNo => 'No';

  @override
  String get glRemove => 'Delete';

  @override
  String get glRemoveAsk => 'Delete this record?';

  @override
  String get glClear => 'Clear date';

  @override
  String get glNotSet => 'Not set';

  @override
  String get glSaveFailed => 'Not saved. Check your connection and try again.';

  @override
  String get glLoadFailed => 'Could not read the data right now.';

  @override
  String get glOfflineCopy => 'This is the copy kept on your phone.';

  @override
  String get glSettings => 'Tracking settings';

  @override
  String get glUnit => 'Meter unit';

  @override
  String get glLimitsFromDoctor =>
      'Take the limits from your doctor. Zad does not set numbers of its own.';

  @override
  String get glLowLimit => 'Dangerous low limit';

  @override
  String get glHighLimit => 'Dangerous high limit';

  @override
  String get glDoctorInstructions =>
      'My doctor\'s instructions for a low or a high';

  @override
  String get glDoctorPhone => 'Doctor\'s number';

  @override
  String get glEmergencyPhone => 'Emergency number';

  @override
  String get glContactPhone => 'My number (for my caregiver to call)';

  @override
  String get glMealCheckMinutes =>
      'Ask “did you eat?” how many minutes after a meal-time dose (empty = never)';

  @override
  String get glHba1cEvery => 'HbA1c every how many months';

  @override
  String get glLastHba1c => 'Last HbA1c test';

  @override
  String get glNextCheckup => 'Next check-up';

  @override
  String get glSleepOptIn => 'Compare readings with my sleep hours';

  @override
  String get glLimitsInvalid =>
      'Check the unit and limits: the high must be above the low.';

  @override
  String get glRemindersInvalid => 'Minutes are 15 to 360, months 1 to 12.';

  @override
  String get glSharing => 'Who can see';

  @override
  String get glSharingBody =>
      'Off until you choose someone by name, and you can revoke it any time. It never appears in the family group or a Telegram group.';

  @override
  String get glAlertNeedsInternet =>
      'The danger alert on your phone works offline; the caregiver notification needs internet.';

  @override
  String get glNoOneToChoose => 'No adult in your family has an account yet.';

  @override
  String get glUnnamed => 'Family member';

  @override
  String get glCanSee => 'Can see my readings and doses';

  @override
  String get glGetsAlerts => 'And is notified when a reading crosses my limit';

  @override
  String get glChannelAlerts => 'Glucose alerts';

  @override
  String glDangerTitle(String value) {
    return 'Your reading is $value';
  }

  @override
  String get glDoctorSays => 'Your doctor\'s instructions:';

  @override
  String get glMeasureAgainHint =>
      'Measure again, and call your doctor or emergency services if needed.';

  @override
  String get glPastLow =>
      'This reading is at the low limit your doctor gave you. Stay calm.';

  @override
  String get glPastHigh =>
      'This reading is at the high limit your doctor gave you. Stay calm.';

  @override
  String get glCallDoctor => 'Call the doctor';

  @override
  String get glCallEmergency => 'Call emergency';

  @override
  String get glMeasureAgain => 'Measure again';

  @override
  String get glCareTitle => 'People I check on';

  @override
  String glNeedsCheck(String name) {
    return '$name needs you to check on them';
  }

  @override
  String get glCall => 'Call';

  @override
  String get glCheckedOnThem => 'I checked on them';

  @override
  String get glNoOneSharedWithMe =>
      'Nobody has shared their readings with you.';

  @override
  String get glChildTracking => 'Glucose tracking for my child';

  @override
  String get glAteQuestion => 'Did you eat?';

  @override
  String get glAteQuestionBody =>
      'You recorded a meal-time dose and no meal after it. Without food, sugar can drop. If you ate, tap “I ate”.';

  @override
  String get glChannelChecks => 'Glucose tracking reminders';

  @override
  String get glPhoto => 'Photograph the meter';

  @override
  String get glPhotoPrivacy =>
      'The meter photo is read by a paid service only and is not stored; nothing is recorded until you confirm.';

  @override
  String get glUnclear => 'The photo is not clear. Type the number yourself.';

  @override
  String get glOtherUnit =>
      'The photo shows a different unit from yours. Check the meter and type the number.';

  @override
  String get prayerTitle => 'Prayer and Ramadan';

  @override
  String get prayerFajr => 'Fajr (fast begins)';

  @override
  String get prayerSunrise => 'Sunrise';

  @override
  String get prayerDhuhr => 'Dhuhr';

  @override
  String get prayerAsr => 'Asr';

  @override
  String get prayerMaghrib => 'Maghrib (iftar)';

  @override
  String get prayerIsha => 'Isha';

  @override
  String get prayerFromPhone =>
      'Computed on your phone from its location. The location is not sent.';

  @override
  String get prayerFromCapital =>
      'These are your country capital\'s times. Allow location in My places for your own.';

  @override
  String get prayerCheck =>
      'Calculated to the minute. Compare with your mosque and correct with plus and minus.';

  @override
  String get prayerHanafi => 'Hanafi Asr';

  @override
  String get prayerIftarAlert => 'Alert me at Maghrib';

  @override
  String get prayerSuhoorAlert =>
      'Suhoor alert (household time, or 45 minutes before Fajr)';

  @override
  String get prayerThirstTitle => 'To be less thirsty';

  @override
  String get prayerThirstBody =>
      'At suhoor go easy on salty and pickled food, caffeine and heavy sweets. Water, yoghurt, cucumber and fruit help. Spread your water between Maghrib and Fajr. With a chronic condition, medicine or pregnancy, ask your doctor about fasting and dose times.';

  @override
  String get prayerChannel => 'Zad — iftar and suhoor';

  @override
  String get prayerIftarTitle => 'It is Maghrib';

  @override
  String get prayerIftarBody => 'Start gently with water and dates';

  @override
  String get prayerSuhoorTitle => 'Suhoor time';

  @override
  String get prayerSuhoorBody => 'Eat before Fajr';

  @override
  String get glPatterns => 'This month\'s observations';

  @override
  String glPatternsNotEnough(int min, int count) {
    return 'Not enough yet. At least $min readings in the last month are needed; you have $count.';
  }

  @override
  String get glPatternsNone =>
      'Nothing repeating shows in this month\'s readings.';

  @override
  String get glSlotNight => 'night';

  @override
  String get glSlotMorning => 'morning';

  @override
  String get glSlotMidday => 'midday';

  @override
  String get glSlotEvening => 'evening';

  @override
  String glNoteAverage(String slot, String average, int count) {
    return 'Observation ($slot): your average is $average over $count readings.';
  }

  @override
  String glNoteHigh(String slot, int high, int count) {
    return 'Observation ($slot): $high of $count readings were at or above your high limit.';
  }

  @override
  String glNoteLow(String slot, int low, int count) {
    return 'Observation ($slot): $low of $count readings were at or below your low limit.';
  }

  @override
  String glNoteSleep(int inSleep, int total) {
    return 'Observation: $inSleep of $total readings outside your limits fell within your usual sleep hours.';
  }

  @override
  String get glRegularityTitle => 'Doses recorded in the last month';

  @override
  String glRegularity(String name, int doses, int days, int perDay) {
    return '$name: $doses doses recorded on $days days (prescription: $perDay a day).';
  }

  @override
  String glRegularityNoTimes(String name, int doses, int days) {
    return '$name: $doses doses recorded on $days days.';
  }

  @override
  String get glHba1cReminder => 'HbA1c test due';

  @override
  String get glCheckupReminder => 'Doctor visit';

  @override
  String glCareReminderBody(String day) {
    return 'On $day.';
  }

  @override
  String glHba1cNext(String day) {
    return 'Next HbA1c test: $day';
  }

  @override
  String glHba1cOverdue(String day) {
    return 'The HbA1c test was due on $day. If you did it, enter its date in the settings.';
  }

  @override
  String glCheckupOn(String day) {
    return 'Doctor visit: $day';
  }

  @override
  String get glReportShare => 'Share the month\'s report (PDF)';

  @override
  String get glReportPrivacy =>
      'The report is made on your phone; nobody gets it unless you share it.';

  @override
  String get glReportTitle => 'Glucose and insulin report';

  @override
  String glReportPeriod(String from, String to) {
    return 'From $from to $to';
  }

  @override
  String get glReportFailed => 'The report could not be made. Try again.';

  @override
  String get hcTitle => 'My health';

  @override
  String get hcIntro =>
      'It only reorders food ideas and never blocks one. The AI gets a short preference without your name, diagnosis or history.';

  @override
  String get hcDiabetes => 'I have diabetes';

  @override
  String get hcHypertension => 'I have high blood pressure';

  @override
  String get hcAllergy => 'I have a food allergy';

  @override
  String get hcPregnancy => 'Pregnancy';

  @override
  String get hcAllergens => 'Allergic to what?';

  @override
  String get hcAllergenMilk => 'Milk';

  @override
  String get hcAllergenEggs => 'Eggs';

  @override
  String get hcAllergenPeanuts => 'Peanuts';

  @override
  String get hcAllergenNuts => 'Tree nuts';

  @override
  String get hcAllergenWheat => 'Wheat and gluten';

  @override
  String get hcAllergenFish => 'Fish';

  @override
  String get hcAllergenShellfish => 'Shellfish';

  @override
  String get hcAllergenSesame => 'Sesame';

  @override
  String get hcAllergenSoy => 'Soy';

  @override
  String get hcAllergyWarning =>
      'Suggestions are no guarantee: always check the ingredients yourself.';

  @override
  String get hcSaveFailed =>
      'Not saved. This is for adults only and needs the internet.';

  @override
  String get rmFasting => 'I am fasting';

  @override
  String get rmWaterAlert =>
      'Remind me to drink water between Maghrib and Fajr';

  @override
  String get rmWaterHint => 'Works in Ramadan, or while “I am fasting” is on';

  @override
  String get rmWaterTitle => 'Time for water';

  @override
  String get rmWaterBody => 'A glass, slowly, before Fajr';

  @override
  String rmEasyOn(String items) {
    return 'From your pantry, go easy on these at suhoor: $items';
  }

  @override
  String rmPrefer(String items) {
    return 'Good at suhoor from your pantry: $items';
  }

  @override
  String get rmMedsTitle => 'Some medicine times fall while fasting';

  @override
  String get rmMedsBody =>
      'Ask your doctor about them, and do not change a time on your own. Dose reminders stay as they are.';

  @override
  String get rmOpenPharmacy => 'Open the pharmacy';

  @override
  String get rmFamilyTitle => 'Household suhoor';

  @override
  String get rmFamilyNone => 'No time set yet';

  @override
  String rmFamilyTime(String time) {
    return 'Time: $time';
  }

  @override
  String rmFamilySuggest(String time) {
    return 'Suits the most of you: $time';
  }

  @override
  String get rmFamilySet => 'Set the time';

  @override
  String get rmFamilyUse => 'Use the suggestion';

  @override
  String rmNotSuit(String names) {
    return 'This time does not suit $names';
  }

  @override
  String rmUnknown(int count) {
    return 'Members who have not said when they sleep: $count. Ask them.';
  }

  @override
  String get rmBeforeFajr => 'Suhoor has to be before Fajr';

  @override
  String get rmSaveFailed => 'Not saved. It needs the internet.';

  @override
  String get rmPlanTitle => 'Your sleep around suhoor';

  @override
  String get rmPlanAsk =>
      'Tell Zad when you usually sleep and wake. Without that we will not guess.';

  @override
  String get rmPlanSet => 'Set my sleep times';

  @override
  String get rmPlanBed => 'When do you usually go to bed?';

  @override
  String get rmPlanWake => 'And when do you wake?';

  @override
  String rmPlanFirst(String from, String to) {
    return 'Sleep from $from to $to';
  }

  @override
  String rmPlanSecond(String from, String to) {
    return 'After Fajr, from $from to $to';
  }

  @override
  String rmPlanNap(int minutes) {
    return 'And a nap of about $minutes minutes after midday';
  }

  @override
  String rmPlanBusy(String time) {
    return 'Your first thing that morning: $time';
  }

  @override
  String get rmSleepRange =>
      'Bedtime from 8 pm to 3 am, waking from 4 am to noon';

  @override
  String get rxTitle => 'Pharmacy radar';

  @override
  String get rxIntro =>
      'The nearest open pharmacies around you, also while travelling.';

  @override
  String get rxTravel =>
      'Travelling? Carry enough medicine for the trip and some spare, with your prescription. If you take insulin and the time zone changes, ask your doctor about the timing.';

  @override
  String get rxMedicine => 'Medicine name (optional)';

  @override
  String get rxFind => 'Search around me';

  @override
  String get rxWebToo => 'Also search web pages for the medicine';

  @override
  String get rxNoLocation =>
      'I need your location to find the nearest pharmacy.';

  @override
  String get rxFailed => 'The search did not work. Try again.';

  @override
  String get rxNone => 'No pharmacies found around you.';

  @override
  String get rxOpen24 => 'Open 24 hours';

  @override
  String get rxOpenNow => 'Open now';

  @override
  String get rxClosedNow => 'Closed now';

  @override
  String get rxUnknownHours => 'Hours unknown: call to check before you go';

  @override
  String rxToday(String hours) {
    return 'Today: $hours';
  }

  @override
  String get rxSourceOfficial => 'Hours from the pharmacy\'s website';

  @override
  String get rxSourceOsm => 'Hours from OpenStreetMap';

  @override
  String get rxSourceGoogle => 'Hours from Google';

  @override
  String get rxAttribution =>
      'Place data: © OpenStreetMap contributors, some from Google.';

  @override
  String rxSold(String week) {
    return 'Signal: sold here, week of $week (from a customer\'s receipt)';
  }

  @override
  String rxFound(String week) {
    return 'Signal: someone found it here, week of $week';
  }

  @override
  String rxSeenOpen(String week) {
    return 'Signal: someone found it open, week of $week';
  }

  @override
  String rxVisited(String week) {
    return 'Signal: someone was there, week of $week';
  }

  @override
  String get rxCallFirst => 'Call to check before you go.';

  @override
  String get rxSightings => 'Seen for this medicine in your city';

  @override
  String get rxWeb => 'From web search, not a confirmation';

  @override
  String get rxNeverAvailable =>
      'Zad cannot promise a medicine is in stock and never suggests another one. Ask only a pharmacist about the active ingredient.';

  @override
  String get rxCall => 'Call';

  @override
  String get rxMap => 'Map';

  @override
  String get rxFoundOpen => 'I found it open';

  @override
  String get rxFoundIt => 'I found the medicine';

  @override
  String get rxShareTitle => 'Help others find medicine';

  @override
  String get rxShareBody =>
      'Off until you turn it on. Shared: a medicine name from a pharmacy receipt, the pharmacy, the city and the week. If street alerts are on and you reach a pharmacy: that someone was there. No name, price, photo or time of day, and it appears days later. Psychiatric, addiction, sexually transmitted disease, fertility and abortion medicines are never shared. Turn it off at any time; what was shared before is anonymous and cannot be traced to you.';

  @override
  String get rxShareFirst => 'Turn on \"Help others find medicine\" first.';

  @override
  String get rxShareFailed => 'Not saved. It needs the internet.';

  @override
  String get rxThanks => 'Thank you. Others will see it in a few days.';

  @override
  String get rxSensitive => 'This medicine is one that is never shared.';

  @override
  String get rxNotSaved => 'It could not be recorded now.';

  @override
  String get psTitle => 'Just mine';

  @override
  String get psMenuSubtitle => 'Your own notes, things and spending, encrypted';

  @override
  String get psOnlyYou =>
      'What is in here is only yours. Even we cannot see it';

  @override
  String get psIntro =>
      'Private notes, your own things and spending, and a cycle log. All of it is encrypted on your phone before it is saved.';

  @override
  String get psNotInBudget =>
      'Spending written here is not added to the household budget.';

  @override
  String get psStart => 'Turn it on';

  @override
  String get psRecoveryTitle => 'Recovery key';

  @override
  String get psRecoveryExplain =>
      'This is the only key that brings your data back on a new phone. Copy it and keep it somewhere safe, away from this phone.';

  @override
  String get psRecoveryWarning =>
      'If you lose both this key and your phone, this data is gone for good. We cannot recover it.';

  @override
  String get psCopy => 'Copy the key';

  @override
  String get psCopied => 'Copied';

  @override
  String get psSavedConfirm => 'I saved the key somewhere safe';

  @override
  String get psPin => 'PIN (4 to 8 digits)';

  @override
  String get psPinAgain => 'PIN again';

  @override
  String get psActivate => 'Activate';

  @override
  String get psRestoreExplain =>
      'This space is already on for your account. Enter the recovery key and choose a PIN for this phone.';

  @override
  String get psRestore => 'Restore';

  @override
  String get psMistyped => 'The key is incomplete or mistyped';

  @override
  String get psWrongKey => 'That is not the key of this space';

  @override
  String get psFailed =>
      'Could not connect. Check your internet and try again.';

  @override
  String get psRetry => 'Try again';

  @override
  String get psUnlock => 'Open';

  @override
  String get psWrongPin => 'Wrong PIN';

  @override
  String psPinWait(int seconds) {
    return 'Wait $seconds seconds and try again';
  }

  @override
  String get psForgotPin => 'I forgot the PIN';

  @override
  String get psStartOver => 'I lost my key: delete the space and start over';

  @override
  String get psDeleteSpace => 'Delete the whole space';

  @override
  String get psDeleteSpaceConfirm =>
      'Everything in the space will be permanently deleted from the server and this phone. Continue?';

  @override
  String get psShowKey => 'Show the recovery key';

  @override
  String get psLock => 'Lock';

  @override
  String get psTabNotes => 'Notes';

  @override
  String get psTabItems => 'My things';

  @override
  String get psTabExpenses => 'My spending';

  @override
  String get psTabCycle => 'Cycle';

  @override
  String get psEmptyNotes => 'No notes yet';

  @override
  String get psEmptyItems => 'No things yet';

  @override
  String get psEmptyExpenses => 'No spending yet';

  @override
  String get psEmptyCycle => 'No periods logged yet';

  @override
  String get psEmptyHint => 'Tap + to add';

  @override
  String get psAdd => 'Add';

  @override
  String get psSave => 'Save';

  @override
  String get psCancel => 'Cancel';

  @override
  String get psDelete => 'Delete';

  @override
  String get psDeleteConfirm => 'Delete this entry?';

  @override
  String get psNote => 'Note';

  @override
  String get psItemName => 'What it is';

  @override
  String get psAmount => 'Amount';

  @override
  String get psExpenseWhat => 'What for';

  @override
  String psTotal(String total) {
    return 'This month: $total';
  }

  @override
  String psPeriodStart(String day) {
    return 'Start: $day';
  }

  @override
  String psPeriodEnd(String day) {
    return 'End: $day';
  }

  @override
  String get psPeriodEndOpen => 'End: not yet';

  @override
  String get psSevere => 'The symptoms are severe';

  @override
  String get psSymCramps => 'Cramps';

  @override
  String get psSymHeadache => 'Headache';

  @override
  String get psSymBack => 'Back pain';

  @override
  String get psSymFatigue => 'Tiredness';

  @override
  String get psSymMood => 'Mood changes';

  @override
  String get psSymBloating => 'Bloating';

  @override
  String get psSymNausea => 'Nausea';

  @override
  String get psSymDizzy => 'Dizziness';

  @override
  String get psSymHeavy => 'Heavy flow';

  @override
  String psEstimate(String day) {
    return 'Next one (estimate): around $day';
  }

  @override
  String psEstimateRange(String from, String to) {
    return 'Likely range: $from to $to';
  }

  @override
  String get psEstimateNeeds => 'Log at least two starts to see an estimate';

  @override
  String get psEstimateNote =>
      'This is only an estimate: not contraception, fertility planning or a diagnosis.';

  @override
  String get psSeeDoctor => 'It is better to ask a doctor';

  @override
  String get psSupply => 'Remind me about supplies before then';

  @override
  String get psSupplyHint => 'A reminder on this phone that shows no details';

  @override
  String get psReminderText => 'A reminder from Zad';

  @override
  String homeDealsCheaperBy(String amount) {
    return '$amount less than you paid';
  }

  @override
  String homeDealsPaid(String price, String name) {
    return 'You paid $price for $name';
  }

  @override
  String get brainCardAnalysisTitle => 'Zad analysis';

  @override
  String get brainCardAnalysisBody =>
      'Where the money goes and what changed, in numbers';

  @override
  String get brainCardFamilyBody =>
      'The home\'s dates, tasks and family medicine, on their own page';

  @override
  String get periodReportTitle => 'Report for a period';

  @override
  String get periodReportBody =>
      'A week, a month or three, for the home or one person';

  @override
  String get periodReportWeek => 'Week';

  @override
  String get periodReportMonth => 'Month';

  @override
  String get periodReportQuarter => '3 months';

  @override
  String get periodReportEveryone => 'Everyone';

  @override
  String get periodReportTotal => 'Spent';

  @override
  String periodReportCount(int count) {
    return 'Transactions: $count';
  }

  @override
  String periodReportRange(String from, String to) {
    return '$from to $to';
  }

  @override
  String periodReportChange(String pct) {
    return '$pct% against the period before';
  }

  @override
  String get periodReportTooFew =>
      'Too few transactions to draw shares or a comparison.';

  @override
  String get periodReportByCategory => 'By category';

  @override
  String get periodReportByDay => 'Day by day';

  @override
  String get periodReportShare => 'Save or share PDF';

  @override
  String get periodReportFailed => 'Could not build the file, try again.';

  @override
  String get chefSceneWash => 'Zado is washing';

  @override
  String get chefSceneChop => 'Zado is chopping';

  @override
  String get chefSceneKnead => 'Zado is kneading';

  @override
  String get chefSceneStir => 'Zado is stirring';

  @override
  String get chefScenePour => 'Zado is adding';

  @override
  String get chefSceneFry => 'Zado is frying';

  @override
  String get chefSceneBoil => 'On the stove';

  @override
  String get chefSceneBake => 'In the oven';

  @override
  String get chefSceneRest => 'Let it rest';

  @override
  String get chefSceneServe => 'Time to serve';

  @override
  String get chefSceneOther => 'Zado is with you';

  @override
  String get zadStatusNotOn => 'Not on';

  @override
  String get zadStatusStreets => 'Alerts near shops';

  @override
  String get zadStatusSleep => 'Sleep time learning';

  @override
  String get zadStatusBankIdle =>
      'Zad is not reading bank notifications. Turn it on to record purchases automatically.';

  @override
  String get zadStatusStreetsIdle =>
      'A reminder of what home is missing when you pass a shop or pharmacy.';

  @override
  String get zadStatusStreetsNoLocation =>
      'Location is off or refused, so shop alerts are stopped.';

  @override
  String get zadStatusSleepOk =>
      'Learned from screen lock times at night, so Zad stays quiet while you sleep.';

  @override
  String get zadStatusSleepIdle =>
      'Uses screen lock times at night. Needs notification access.';

  @override
  String get zadStatusSleepNoAccess =>
      'On, but nothing is recorded without notification access.';

  @override
  String get zadStatusTurnOn => 'Turn on';

  @override
  String get zadStatusTurnOff => 'Turn off';

  @override
  String get zadStatusTurnOffSettings => 'Turn off in settings';

  @override
  String get zadStatusYourCall =>
      'You decide what is on, and can change it any time.';

  @override
  String get activationStreetsFailed =>
      'Could not turn it on just now. Try again from “My places”.';

  @override
  String activationReminderTitle(String what) {
    return 'Turn on: $what';
  }

  @override
  String get activationReminderBody =>
      'It was on and has stopped. Open Zad if you want it back.';

  @override
  String get zadStatusApps => 'Your apps';

  @override
  String get zadStatusAppsOk => 'Zad reads the apps you chose.';

  @override
  String get zadStatusAppsIdle =>
      'No app chosen. Banks and SMS are covered by bank reading.';

  @override
  String get zadStatusChoose => 'Choose';

  @override
  String get appChoiceTitle => 'What does Zad read?';

  @override
  String get appChoiceAskBody =>
      'Zad now reads only your SMS app and the banks it knows. Any other app (delivery, shops, Absher, or a bank it does not know) is not read unless you choose it.';

  @override
  String get appChoiceAlways =>
      'Your SMS app and the banks Zad knows are read while access is on. If your bank\'s app is not being recorded, choose it below.';

  @override
  String get appChoiceOffByDefault =>
      'Every other app is off until you switch it on. Only its name is kept on your phone, to list it here.';

  @override
  String get appChoiceNeverChat =>
      'Chat apps such as WhatsApp and Telegram are never read, and one-time passcodes (OTP) are not sent.';

  @override
  String get appChoiceWhatIsSent =>
      'Sorting happens on the phone: what carries an amount, a declined or pending payment, an offer, an appointment, a result, a parcel or government paperwork, and any message from a bank app Zad knows even without an amount, is sent to Zad\'s server and its AI service (Google Gemini or Groq), and a copy with numbers masked is kept until you delete your account.';

  @override
  String get appChoiceAbsher =>
      'From the Absher app: only the type and the date, no ID numbers, plates or codes.';

  @override
  String get appChoiceChildNothing => 'Nothing is read on a child\'s account.';

  @override
  String get appChoiceChild => 'Nothing is read on a child\'s account.';

  @override
  String get appChoiceNeedsAccess =>
      'Notification access is needed for any choice to work.';

  @override
  String get appChoiceSuggested => 'Suggested, from your phone';

  @override
  String get appChoiceOthers => 'Apps that sent notifications';

  @override
  String get appChoiceEmpty =>
      'No apps to show yet. Any app that sends a notification will appear here.';

  @override
  String get bankDiscloseReads =>
      'Read, even when the app is closed: notifications of your SMS app, the banks Zad knows, and only the apps you choose.';

  @override
  String get bankDiscloseSends =>
      'For what concerns you (an amount, a payment, an offer, an appointment, a parcel), the title and text are sent to Zad\'s server, its AI service (Google Gemini or Groq), and Telegram if you linked it.';

  @override
  String get bankDiscloseWhy =>
      'Why: to record your spending and remind you. We do not sell it or use it for ads.';

  @override
  String get bankDiscloseOtp => 'One-time passcodes (OTP) are ignored.';

  @override
  String get bankDiscloseOff =>
      'You can switch it off any time in your phone\'s settings.';

  @override
  String get bankDiscloseMore => 'Full details';

  @override
  String get bankWaitingFirst => 'On • waiting for the first notification';

  @override
  String get presenceTitle => 'Who\'s home';

  @override
  String get presenceShare => 'Share my status with the family';

  @override
  String get presenceShareNote =>
      'Only at home or out. Your location is not sent to anyone.';

  @override
  String get presenceHome => 'Home 🏠';

  @override
  String get presenceAway => 'Out 🚗';

  @override
  String get presenceAsleep => 'Home — asleep 😴';

  @override
  String get presenceUnknown => 'Unknown';

  @override
  String get presenceSomeone => 'A family member';

  @override
  String get presenceSaveWifi => 'Save the home Wi-Fi';

  @override
  String get presenceUpdateWifi => 'Update the home Wi-Fi';

  @override
  String get presenceWifiSaved => 'Home Wi-Fi saved';

  @override
  String get presenceNoWifi =>
      'Connect to the home Wi-Fi, turn location on and try again';

  @override
  String get presenceLocationWhy =>
      'So Zad can tell you are home, Android needs location permission while you use the app: to read the home Wi-Fi, and to compare where you are on your phone only. Your location is not sent.';

  @override
  String get presenceContinue => 'Continue';

  @override
  String get presenceFailed => 'That didn\'t work, try again';

  @override
  String get bankDiscloseTls =>
      'Your data is encrypted in transit with the global security standard (TLS).';

  @override
  String get brainStatusTitle => 'Zad\'s status';

  @override
  String get brainStatusConnected => 'Connected';

  @override
  String get brainStatusOffline => 'Can\'t reach Zad right now';

  @override
  String get brainStatusChecking => 'Checking…';

  @override
  String get brainStatusNotifications => 'Notifications';

  @override
  String get brainStatusBank => 'Reading bank messages';

  @override
  String get brainStatusAllowed => 'Allowed';

  @override
  String get brainStatusAllow => 'Allow';

  @override
  String brainStatusQuota(int percent) {
    return 'You\'ve used $percent% of today\'s allowance';
  }

  @override
  String get brainMapTabSections => 'Sections';

  @override
  String get brainMapTabNetwork => 'People and places';

  @override
  String brainNotesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count notes',
      one: '1 note',
      zero: 'no notes',
    );
    return '$_temp0';
  }

  @override
  String get hcBadgeDiabetes => 'Diabetes';

  @override
  String get hcBadgeHypertension => 'Blood pressure';

  @override
  String get hcBadgeAllergy => 'Food allergy';

  @override
  String get hcBadgePregnancy => 'Pregnancy';

  @override
  String get hcMenuSubtitle => 'What Zad takes into account with food';
}
