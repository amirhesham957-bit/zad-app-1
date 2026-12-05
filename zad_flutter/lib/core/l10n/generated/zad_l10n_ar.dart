// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'zad_l10n.dart';

// ignore_for_file: type=lint

/// The translations for Arabic (`ar`).
class ZadL10nAr extends ZadL10n {
  ZadL10nAr([String locale = 'ar']) : super(locale);

  @override
  String get appTitle => 'زاد';

  @override
  String get splashSlogan => 'تدبير ذكي لبيت هادئ';

  @override
  String get splashPrivacy => 'خصوصية بياناتك أولوية، دائماً';

  @override
  String get settingsLanguageSection => 'اللغة';

  @override
  String get languageSystem => 'زي الموبايل';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageEnglishPreview =>
      'الإنجليزي لسه بيتترجم — شاشات كتير هتفضل عربي لحد ما يخلص.';

  @override
  String get languageTurkish => 'Türkçe';

  @override
  String get languageTurkishPreview =>
      'التركي لسه جديد — شاشات كتير هتفضل عربي لحد ما يخلص.';

  @override
  String get authTagline => 'تدبير ذكي لبيت هادئ';

  @override
  String get authSignInTitle => 'تسجيل الدخول';

  @override
  String get authSignInSubtitle => 'أدخل بريدك الإلكتروني وكلمة المرور';

  @override
  String get authEmail => 'البريد الإلكتروني';

  @override
  String get authPassword => 'كلمة المرور';

  @override
  String get authTogglePassword => 'إظهار/إخفاء كلمة المرور';

  @override
  String get authForgotPassword => 'نسيت كلمة المرور؟';

  @override
  String get authSignInButton => 'دخول';

  @override
  String get authNoAccount => 'ليس لديك حساب؟ ';

  @override
  String get authSignUpNow => 'سجل الآن';

  @override
  String get authResetTitle => 'استعادة كلمة المرور';

  @override
  String get authResetBody =>
      'أدخل بريدك الإلكتروني. سنرسل لك رابطاً لاستعادة كلمة المرور.';

  @override
  String get authResetSent => 'تم إرسال الرابط بنجاح!';

  @override
  String get authNewPasswordTitle => 'كلمة سر جديدة';

  @override
  String get authNewPasswordBody => 'اكتب كلمة السر الجديدة لحسابك.';

  @override
  String get authNewPasswordSave => 'احفظ';

  @override
  String get authNewPasswordDone => 'اتغيرت كلمة السر.';

  @override
  String get commonClose => 'إغلاق';

  @override
  String get commonSend => 'إرسال';

  @override
  String get authTermsDecline => 'رفض';

  @override
  String get authTermsAccept => 'موافق ومتابعة';

  @override
  String get authCountry => 'البلد';

  @override
  String get authPickCountry => 'اختار بلدك';

  @override
  String get authSignUpTitle => 'إنشاء حساب';

  @override
  String get authSignUpSubtitle => 'أدخل بياناتك للمتابعة';

  @override
  String get authName => 'اسم المستخدم';

  @override
  String get authNameHint => 'محمد أحمد';

  @override
  String get authAgreeTo => 'أوافق على ';

  @override
  String get authTermsLink => 'الشروط وسياسة الخصوصية';

  @override
  String get authSignUpDone => 'تم التسجيل بنجاح! جاري التوجيه...';

  @override
  String get authHaveAccount => 'لديك حساب بالفعل؟ ';

  @override
  String get authSignOut => 'اخرج من الحساب';

  @override
  String get authSignOutTitle => 'تخرج من الحساب؟';

  @override
  String get authSignOutBody => 'هنحتاج تدخل تاني عشان توصل لحساباتك.';

  @override
  String get commonWait => 'استنى';

  @override
  String get adInlineLabel => 'إعلان';

  @override
  String get authSignOutConfirm => 'اخرج';

  @override
  String get authErrorInvalidCredentials => 'الإيميل أو كلمة السر مش مظبوطة.';

  @override
  String get authErrorEmailTaken =>
      'الإيميل ده مسجّل قبل كده. جرّب تدخل بيه، أو غيّر كلمة السر.';

  @override
  String get authErrorWeakPassword =>
      'كلمة السر قصيرة — خليها ٦ حروف على الأقل.';

  @override
  String get authErrorInvalidEmail => 'الإيميل ده شكله مش مظبوط.';

  @override
  String get authErrorEmailNotConfirmed =>
      'لسه محتاج تأكّد الإيميل. بصّ في رسايلك على اللينك اللي بعتناه.';

  @override
  String get authErrorRateLimited =>
      'جرّبت مرات كتير في وقت قصير. استنى شوية وحاول تاني.';

  @override
  String get authErrorSignupDisabled => 'التسجيل مقفول دلوقتي.';

  @override
  String get authErrorUserBanned => 'الحساب ده موقوف.';

  @override
  String get authErrorOffline => 'مفيش اتصال بالنت — الدخول محتاج نت.';

  @override
  String get authErrorServer => 'الخدمة مش بتردّ دلوقتي. حاول تاني بعد شوية.';

  @override
  String get authErrorUnknown => 'حصل خطأ مش متوقع. حاول تاني.';

  @override
  String authSignOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'فيه $count عمليات لسه ما اتبعتش للسيرفر. لو خرجت دلوقتي مش هتتبعت. الأحسن تستنى لما النت يرجع.',
      one:
          'فيه $count عملية لسه ما اتبعتش للسيرفر. لو خرجت دلوقتي مش هتتبعت. الأحسن تستنى لما النت يرجع.',
    );
    return '$_temp0';
  }

  @override
  String get paywallBasicTitle => 'الأساسية (Basic)';

  @override
  String get paywallBasicBadge => 'الأكثر اقتصاداً';

  @override
  String get paywallBasicPerkNoAds => 'من غير إعلانات خالص';

  @override
  String get paywallBasicPerkAttempts =>
      '300 محاولة في الشهر (حوالي 10 في اليوم)';

  @override
  String get paywallBasicPerkPriority =>
      'مكانك محجوز وقت الزحمة، وزاد بيفتكر كلامكم أطول';

  @override
  String get paywallBasicPerkTelegram => 'صور وفويس في بوت تليجرام';

  @override
  String get paywallPlusTitle => 'المتقدمة (Plus)';

  @override
  String get paywallPlusBadge => 'الأكثر شعبية';

  @override
  String get paywallAllBasicPerks => 'كل مزايا الأساسية';

  @override
  String get paywallPlusPerkAttempts =>
      '1000 محاولة في الشهر (حوالي 33 في اليوم)';

  @override
  String get paywallPlusPerkDaily => 'تكفي مسح فواتير وتحليل عميق كل يوم';

  @override
  String get paywallFamilyTitle => 'العيلة (Family)';

  @override
  String get paywallFamilyBadge => 'أكبر رصيد';

  @override
  String get paywallFamilyPerkAttempts =>
      '2500 محاولة في الشهر (حوالي 83 في اليوم)';

  @override
  String get paywallFamilyPerkHeavy => 'لأكتر حد بيعتمد على زاد في البيت';

  @override
  String get paywallNoPlayTitle => 'Google Play مش متاح';

  @override
  String get paywallNoPlayBody =>
      'الاشتراك بيتم من Google Play. لو زاد متثبت من ملف مش من المتجر، نزّله من Google Play وبعدين اشترك من هنا.';

  @override
  String get paywallNotOnPlayTitle => 'الباقة لسه مش على المتجر';

  @override
  String get paywallNotOnPlayBody =>
      'الباقة دي لسه ماتفعّلتش على Google Play. جرّب تاني قريب.';

  @override
  String get paywallFailedTitle => 'مقدرناش نفتح Google Play';

  @override
  String get paywallFailedBody =>
      'حصلت مشكلة وإحنا بنفتح الدفع. اتأكد من النت وجرّب تاني.';

  @override
  String get commonOk => 'تمام';

  @override
  String get paywallTitle => 'اشتراكات زاد بريميوم (Zad VIP)';

  @override
  String get paywallHeadline => 'اختر خطة زاد المناسبة لعائلتك';

  @override
  String get paywallSubhead =>
      'من غير إعلانات، برصيد محاولات أكبر، ومكان محجوز وقت الزحمة — والدفع عبر متجر Google Play الرسمي.';

  @override
  String get paywallSafePayment => 'دفع آمن ومحمي';

  @override
  String get paywallBillingNote =>
      'يتم الدفع وتجديد الاشتراك بأمان عبر حساب Google Play الخاص بك، مع إمكانية الإلغاء في أي وقت من متجر التطبيقات.';

  @override
  String get paywallStayFree => 'أو كمّل على المجاني';

  @override
  String get paywallFreeTerms =>
      'كل ساعتين: ٢٠ رسالة و٣ أسئلة صوتية وصورتين، وتسجيل المصاريف مجاني دايماً. التحليل العميق بـ٣ رسايل.';

  @override
  String get paywallFromPlay => 'من Google Play';

  @override
  String get paywallAutoRenew => 'اشتراك شهري تجديد تلقائي';

  @override
  String paywallSubscribeTo(String plan) {
    return 'اشترك في $plan عبر Google Play';
  }

  @override
  String paywallAttemptsPerMonth(int count) {
    return '$count محاولة في الشهر';
  }

  @override
  String get paywallPeriodMonthly => 'شهري';

  @override
  String get paywallPeriodYearly => 'سنوي';

  @override
  String get paywallAutoRenewYearly => 'اشتراك سنوي تجديد تلقائي';

  @override
  String paywallPricePerYear(String price) {
    return '$price في السنة';
  }

  @override
  String paywallPricePerMonth(String price) {
    return '$price في الشهر';
  }

  @override
  String paywallStatePlan(String plan) {
    return 'خطتك دلوقتي: $plan';
  }

  @override
  String get paywallStateInvite => 'اختار الباقة اللي تناسب بيتك';

  @override
  String get navHome => 'الرئيسية';

  @override
  String get navMoney => 'فلوسي';

  @override
  String get navHomeStock => 'بيتي';

  @override
  String get navMore => 'المزيد';

  @override
  String get navFamily => 'العائلة';

  @override
  String get navMyFamily => 'عيلتي';

  @override
  String get navVoiceAssistant => 'زاد — المساعد الصوتي';

  @override
  String get navCamera => 'تصوير الفواتير والمنتجات';

  @override
  String get pulseOneSaved => 'حاجة واحدة محفوظة';

  @override
  String get pulseTwoSaved => 'حاجتين محفوظين';

  @override
  String pulseFewSaved(int n) {
    return '$n حاجات محفوظة';
  }

  @override
  String pulseManySaved(int n) {
    return '$n حاجة محفوظة';
  }

  @override
  String pulseOffline(String what) {
    return 'مفيش نت — $what وهتتبعت أول ما النت يرجع';
  }

  @override
  String get pulseThinking => 'زاد بيفكر…';

  @override
  String get pulseSyncing => 'بنزامن…';

  @override
  String get authPreparingAccount => 'بنجهّز حسابك…';

  @override
  String get shareTooLarge =>
      'الملف أكبر من إن زاد يقراه مرة واحدة — ابعته أصغر';

  @override
  String get shareUnsupported => 'زاد بيقرا الكلام والصور وملفات PDF وCSV بس';

  @override
  String get shareUnreadable => 'مقدرتش أفتح اللي اتشارك — جرّب تبعته تاني';

  @override
  String get shareWhatImage => 'الصورة دي إيه؟';

  @override
  String get shareWhatImageHint =>
      'زاد هيقراها ويوريك اللي لقاه قبل ما يسجل أي حاجة';

  @override
  String get shareReceipt => 'فاتورة شرا';

  @override
  String get shareStatement => 'كشف حساب';

  @override
  String get drawerCompanion => 'رفيق زاد';

  @override
  String get drawerBrain => 'عقل زاد';

  @override
  String get drawerAppointments => 'مواعيدي';

  @override
  String get drawerPlaces => 'أماكني';

  @override
  String get drawerObligations => 'التزاماتي';

  @override
  String get drawerPlans => 'باقات زاد الشهرية';

  @override
  String get drawerShopping => 'قائمة التسوق';

  @override
  String get drawerPharmacy => 'صيدلية العائلة';

  @override
  String get drawerMaintenance => 'صيانة المنزل';

  @override
  String get drawerDocuments => 'مستنداتي';

  @override
  String get drawerNearby => 'العروض والمحلات القريبة';

  @override
  String get drawerTips => 'نصايح زاد';

  @override
  String get drawerTasbiha => 'تسبيحة';

  @override
  String get drawerNotifications => 'الإشعارات';

  @override
  String get drawerAccount => 'حسابي';

  @override
  String get drawerGroupZad => 'زاد';

  @override
  String get drawerGroupMoney => 'الفلوس';

  @override
  String get drawerGroupHome => 'البيت والعيلة';

  @override
  String get drawerAllFeatures => 'كل المزايا';

  @override
  String get placesOrbitHome => 'البيت';

  @override
  String get placesOrbitCaption =>
      'الأقرب للبيت هو اللي بتروحه أكتر، مش المسافة الحقيقية.';

  @override
  String placesHabitVisits(int count) {
    return '$count مرات';
  }

  @override
  String placesHabitVisitsOn(int count, String day) {
    return '$count مرات · غالباً $day';
  }

  @override
  String placesOrbitNode(String name, int count) {
    return '$name، $count مرات';
  }

  @override
  String get memoryGraphResetView => 'رجّع الشبكة مكانها';

  @override
  String get drawerGroupMore => 'أكتر';

  @override
  String get drawerKidsMode => 'وضع الأطفال';

  @override
  String get drawerFullMode => 'الوضع الكامل';

  @override
  String get shellOpenProfile => 'اضغط لعرض الملف الشخصي';

  @override
  String get shellZadUser => 'مستخدم زاد';

  @override
  String get shellHello => 'أهلاً بيك';

  @override
  String shellHelloName(String name) {
    return 'أهلاً يا $name';
  }

  @override
  String shellCompanionTag(String name, int level) {
    return '$name · لفل $level';
  }

  @override
  String widgetSeasonTomorrow(String name) {
    return 'بكرة $name';
  }

  @override
  String widgetSeasonTwoDays(String name) {
    return 'باقي يومين على $name';
  }

  @override
  String widgetSeasonDays(int n, String name) {
    return 'باقي $n أيام على $name';
  }

  @override
  String homeFxExcluded(int count) {
    return 'استُبعدت $count معاملة من الإجمالي — عملتها مالهاش سعر صرف';
  }

  @override
  String get homeBankListening => 'بسمع رسايل البنك وحدّث رصيدك تلقائياً';

  @override
  String get homeBankStopped => 'الاستماع لرسايل البنك وقف — اضغط للإصلاح';

  @override
  String get homeBirthday => 'كل سنة وإنت طيب!';

  @override
  String homeBirthdayName(String who) {
    return 'كل سنة وإنت طيب يا $who!';
  }

  @override
  String get homeBirthdayWish => 'زاد بيتمنالك سنة حلوة مليانة خير وراحة بال.';

  @override
  String get homeBirthdayThanks => 'شكراً يا زاد';

  @override
  String get commonHide => 'إخفاء';

  @override
  String homeStoriesLabel(String name) {
    return 'حكايات زاد: $name';
  }

  @override
  String get homeStories => 'حكايات زاد';

  @override
  String get homeCloseDay => 'اقفل يومك';

  @override
  String get homeCloseDayHint =>
      'عشر ثواني: صرفت حاجة كاش النهارده؟ ورفيقك يتعشى';

  @override
  String get coverageBlind => 'لسه مش شايف أي مصروف الدورة دي';

  @override
  String get coverageBlindHint => 'قفّل يومك أو اربط البنك عشان أشوف';

  @override
  String get coverageFull => 'أنا شايف تقريباً كل مصروفك';

  @override
  String get coverageFullHint => 'كمّل كده، الأرقام اللي فوق دي حقيقية';

  @override
  String coveragePartial(String share) {
    return 'أنا شايف حوالي $share من مصروفك';
  }

  @override
  String get coveragePartialHint => 'قفّل يومك أو اربط البنك عشان أشوف أكتر';

  @override
  String get briefTitle => 'موجز زاد النهارده';

  @override
  String get briefAllGood => 'كله تمام — مفيش حاجة مستعجلة النهارده.';

  @override
  String get briefAskZad => 'اسأل زاد عن أي حاجة';

  @override
  String get glanceStockTitle => 'صحة المخزون والنواقص';

  @override
  String get glanceStockSubtitle => 'مراقبة التلف والاحتياج الفعلي';

  @override
  String get glanceOpenStock => 'فتح المخزون ←';

  @override
  String get glanceStockHealth => 'مؤشر سلامة المؤونة';

  @override
  String glanceStockPercent(int percent) {
    return '$percent% مكتمل';
  }

  @override
  String get glanceStockEmpty => 'المخزن لسه فاضي';

  @override
  String get glanceStockEmptyHint =>
      'صوّر فاتورة السوبرماركت أو ضيف أصنافك، وزاد يقولك إيه قرب يخلص قبل ما تحتاجه';

  @override
  String glanceLowCount(int count) {
    return '$count قارب النفاد';
  }

  @override
  String get glanceExpired => 'انتهت صلاحيته';

  @override
  String glanceDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'متبقي $days يوم',
      few: 'متبقي $days أيام',
      two: 'متبقي $days أيام',
      one: 'متبقي $days أيام',
      zero: 'متبقي $days أيام',
    );
    return '$_temp0';
  }

  @override
  String glanceQtyLeft(String qty) {
    return 'متبقي $qty';
  }

  @override
  String get glanceRunningOut => 'قارب ينتهي';

  @override
  String get glanceAddToCart => 'أضف للسلة';

  @override
  String get glancePharmacyEmptyLabel => 'مفيش أدوية مسجّلة';

  @override
  String glanceAdherence(int percent, String verdict) {
    return 'الالتزام بالجرعات: $percent% • $verdict';
  }

  @override
  String get glanceAdherenceGood => 'منتظم';

  @override
  String get glanceAdherenceLow => 'محتاج انتباه';

  @override
  String glanceActiveMedicines(int count) {
    return '$count دواء نشط • لسه بنجمّع بيانات الالتزام';
  }

  @override
  String get glancePharmacyTitle => 'صيدلية العائلة والجرعات';

  @override
  String get glanceOpenPharmacy => 'فتح الصيدلية ←';

  @override
  String get glancePharmacyEmpty => 'الصيدلية فاضية';

  @override
  String get glancePharmacyEmptyHint =>
      'صوّر شريط الدواء أو ضيفه يدوي، وزاد هيفكّرك بمواعيد الجرعات وينبّهك قبل ما يخلص';

  @override
  String get glanceNextDose => 'الجرعة التالية';

  @override
  String get glanceTookDose => 'خدت الجرعة';

  @override
  String glanceDosesPerDay(int count) {
    return '$count جرعة يومياً';
  }

  @override
  String get glanceSubsTitle => 'الاشتراكات الشهرية';

  @override
  String get glanceSubsNone => 'مفيش اشتراكات مسجّلة';

  @override
  String glanceSubsTotal(String amount) {
    return 'إجمالي شهري: $amount';
  }

  @override
  String get glanceSeeAll => 'عرض الكل ←';

  @override
  String get glanceSubsEmpty => 'مفيش اشتراكات لسه';

  @override
  String get glanceSubsEmptyHint =>
      'ضيف اشتراكاتك الشهرية عشان زاد يحسبها في المتاح ويفكّرك بمواعيد التجديد';

  @override
  String glanceNextRenewal(String title) {
    return 'التجديد القادم: $title';
  }

  @override
  String glanceInstalment(String amount) {
    return 'القسط: $amount';
  }

  @override
  String groceryWhatToAdd(String shop, String amount) {
    return 'اشتريت من $shop بـ $amount — ضيف إيه للمخزون؟';
  }

  @override
  String get groceryOtherItem => 'اسم منتج تاني…';

  @override
  String get commonAdd => 'إضافة';

  @override
  String groceryAdded(int count) {
    return 'أضفت $count أصناف';
  }

  @override
  String get commonDone => 'تم';

  @override
  String get activationTitle => 'جهّز زاد لبيتك';

  @override
  String get activationSubtitle =>
      'أربع خطوات تجعل الرصيد والتنبيهات والتوقعات مفيدة من أول يوم';

  @override
  String activationProgress(int done, int total) {
    return '$done من $total';
  }

  @override
  String get activationBalance => 'ثبّت رصيد البداية';

  @override
  String get activationBalanceHint =>
      'اكتب المبلغ الموجود الآن ليحسب زاد السحب والإيداع بدقة';

  @override
  String get activationBank => 'فعّل قراءة إشعارات البنك';

  @override
  String get activationBankHint => 'اسمح لزاد بالتقاط العمليات وعرضها للتأكيد';

  @override
  String get activationFirstItem => 'أضف أول صنف للبيت';

  @override
  String get activationFirstItemHint => 'ابدأ بصنف متكرر ليتعلم زاد استهلاكك';

  @override
  String get activationGoal => 'حدد أول هدف لبيتك';

  @override
  String get activationGoalHint => 'زاد هيتابعه معاك كل أسبوع';

  @override
  String get activationAllSet =>
      'كل حاجة جاهزة! جرب تقول لزاد \"صرفت ٥٠ بقالة\" بالصوت أو من بوت تليجرام — هيسألك تأكيد ويسجلها.';

  @override
  String get commonOpen => 'فتح';

  @override
  String get amazonOutOfStock => 'خلص من مخزونك';

  @override
  String get amazonRunningLow => 'قارب على النفاد';

  @override
  String get amazonOnList => 'في قايمة التسوق';

  @override
  String get amazonSuggestion => 'اقتراح لبيتك';

  @override
  String get amazonShop => 'تسوق من أمازون';

  @override
  String get amazonApproxPrice => 'سعر تقريبي';

  @override
  String get amazonUpdatedToday => 'اتحدث النهاردة';

  @override
  String amazonPriceAge(int days) {
    return 'سعر منذ $days يوم';
  }

  @override
  String get amazonName => 'أمازون';

  @override
  String get amazonDisclosure =>
      'رابط شراء أفلييت — عمولة لزاد بدون أي زيادة عليك';

  @override
  String get amazonOut => 'خلص';

  @override
  String get amazonLow => 'قرب يخلص';

  @override
  String get amazonNoNeeds => 'ضيف اللي ناقصك، أو شوف عروض النهارده';

  @override
  String amazonOneNeed(String name) {
    return 'ناقصك $name — اطلبه من أمازون';
  }

  @override
  String amazonManyNeeds(int count) {
    return 'ناقصك $count حاجات — اطلب كل واحدة بضغطة';
  }

  @override
  String get amazonSuggest => 'اقتراح';

  @override
  String get amazonDeals => 'العروض';

  @override
  String get amazonOrder => 'اطلبه';

  @override
  String get amazonBuyChip => 'من أمازون';

  @override
  String amazonBuyChipLabel(String name) {
    return 'اطلب $name من أمازون';
  }

  @override
  String get amazonChipsNote => 'روابط أمازون · زاد ممكن ياخد عمولة';

  @override
  String get homeOffline => 'مفيش اتصال بالإنترنت';

  @override
  String get homeOfflineHint =>
      'بياناتك بتتحفظ محلياً وهتتزامن أول ما النت يرجع';

  @override
  String get homeTalkToZad => 'كلّم زاد';

  @override
  String homeHello(String name) {
    return 'أهلاً يا $name!';
  }

  @override
  String get homeBrainActive => 'عقل زاد نشط';

  @override
  String get homeScanPantry => 'مسح مخزون';

  @override
  String get homeRecent => 'أحدث المعاملات';

  @override
  String get commonSeeAll => 'عرض الكل';

  @override
  String get homeRecentEmpty => 'سيتم عرض المعاملات البنكية هنا';

  @override
  String get homeAllTransactions => 'السجل الكامل للمعاملات';

  @override
  String get dayToday => 'اليوم';

  @override
  String get dayYesterday => 'أمس';

  @override
  String dayAgo(int days) {
    return 'قبل $days أيام';
  }

  @override
  String get homeServerDown => 'مقدرتش أوصل للسيرفر';

  @override
  String get homePreparing => 'بنجهّز ميزانيتك';

  @override
  String get homeServerDownHint =>
      'هنحاول تاني لوحدنا. تقدر تسحب الشاشة لتحت دلوقتي.';

  @override
  String get homePreparingHint => 'ثانية واحدة وهتلاقي كل حاجة هنا.';

  @override
  String checkInFinished(String item) {
    return 'هل خلص $item؟';
  }

  @override
  String get checkInHint => 'حسب معدل استهلاكك، المفروض قرب يخلص';

  @override
  String get checkInDone => 'خلص';

  @override
  String get checkInNotYet => 'لسه';

  @override
  String get metricsSafeDaily => 'معدل الصرف اليومي الآمن';

  @override
  String get metricsToMonthEnd => 'لحد آخر الشهر';

  @override
  String get metricsToPayday => 'لحد القبض';

  @override
  String metricsDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم',
      few: '$days أيام',
      two: 'يومين',
      one: 'يوم',
    );
    return '$_temp0';
  }

  @override
  String get commonNotNow => 'مش دلوقتي';

  @override
  String get quietRestoreFailed => 'مقدرتش أرجّع التنبيهات. جرّب تاني.';

  @override
  String get quietRestore => 'رجّع التنبيهات';

  @override
  String metricsPaydayOn(int day, String month) {
    return 'يوم $day $month';
  }

  @override
  String get sectionPantry => 'المخزون';

  @override
  String get sectionBudget => 'الميزانية';

  @override
  String get sectionSubscriptions => 'الاشتراكات';

  @override
  String get sectionStatement => 'استيراد كشف حساب';

  @override
  String get sectionPlans => 'باقات زاد الشهرية الذكية';

  @override
  String sectionWithBadge(String name, int count) {
    return '$name، $count';
  }

  @override
  String get sectionsFewer => 'أقسام أقل';

  @override
  String sectionsAll(int count) {
    return 'كل الأقسام ($count)';
  }

  @override
  String get tasbihaGarden => 'بستان التسبيح';

  @override
  String tasbihaProgress(int clicks, int target) {
    return '$clicks من $target تسبيحة';
  }

  @override
  String travelSwitch(String country, String currency) {
    return 'شكلك في $country — أحوّل لـ $currency؟';
  }

  @override
  String get travelSwitchButton => 'تحويل';

  @override
  String get commonDismiss => 'تجاهل';

  @override
  String recipeAskSpoil(String items) {
    return 'اقترح وصفات بـ $items قبل ما تتلف';
  }

  @override
  String recipeAskRunOut(String items) {
    return 'اقترح وصفات بـ $items قبل ما تخلص';
  }

  @override
  String get listSeparator => '، ';

  @override
  String recipeStagnant(String names) {
    return 'عندك $names من فترة وماستخدمتهاش';
  }

  @override
  String recipeRunningOut(String names) {
    return 'عندك $names هيخلص قريب';
  }

  @override
  String get recipeStagnantHint => 'وصفات تساعدك تستخدمها قبل ما تتلف';

  @override
  String get recipeRunningOutHint => 'وصفات مقترحة بيه قبل ما يضيع';

  @override
  String get recipeOpenChat => 'اضغط للمزيد في شات زاد ←';

  @override
  String get profileSaveFailed => 'مقدرناش نحفظ الملف — جرب تاني';

  @override
  String get whoTitle => 'عرّفني بنفسك';

  @override
  String get whoBody =>
      'اسمك، وتحب أكلمك بصيغة راجل ولا ست، وشغلك وميعاد قبضك — عشان أكلمك صح وأفتكرك.';

  @override
  String get whoGo => 'يلا نتعرّف';

  @override
  String get commonLater => 'لاحقاً';

  @override
  String monthName(String month) {
    String _temp0 = intl.Intl.selectLogic(month, {
      'm1': 'يناير',
      'm2': 'فبراير',
      'm3': 'مارس',
      'm4': 'أبريل',
      'm5': 'مايو',
      'm6': 'يونيو',
      'm7': 'يوليو',
      'm8': 'أغسطس',
      'm9': 'سبتمبر',
      'm10': 'أكتوبر',
      'm11': 'نوفمبر',
      'm12': 'ديسمبر',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get chatVoiceUnavailable => 'الصوت مش متاح دلوقتي — الرد مكتوب قدامك';

  @override
  String get chatNewTooltip => 'ابدأ محادثة جديدة';

  @override
  String get chatNewTitle => 'تبدأ محادثة جديدة؟';

  @override
  String get chatNewBody =>
      'الكلام اللي فات هيتمسح من التليفون ده. اللي زاد اتعلمه عنك هيفضل زي ما هو.';

  @override
  String get chatClear => 'امسح';

  @override
  String get chatWelcome =>
      'أهلاً بيك! أنا زاد، مساعدك العائلي الذكي. أقدر أساعدك إزاي النهاردة؟\nاسألني عن الوصفات، أو راجع ثلاجتك، أو ضيف النواقص لقائمة التسوق!';

  @override
  String get chatBusy =>
      'الذكاء الاصطناعي مشغول شوية دلوقتي جرب تاني بعد لحظات.';

  @override
  String get chatUnexpected => 'حصل خطأ غير متوقع.';

  @override
  String get chatResend => 'ماوصلتش — ابعتها تاني';

  @override
  String get chatUndo => 'ارجع فيه';

  @override
  String get chatUndone => 'رجّعته';

  @override
  String get chatUndoFailed => 'معرفتش أرجّعه، ومفيش حاجة اتغيرت';

  @override
  String get chatStopVoice => 'وقّف الصوت';

  @override
  String get chatListen => 'اسمع الرد';

  @override
  String get chatReport => 'بلّغ عن الرد';

  @override
  String get chatReportTitle => 'إيه المشكلة في الرد ده؟';

  @override
  String get chatReportOffensive => 'مسيء أو غير لائق';

  @override
  String get chatReportWrong => 'معلومة غلط أو مضللة';

  @override
  String get chatReportHarmful => 'نصيحة ممكن تأذي';

  @override
  String get chatReportOther => 'حاجة تانية';

  @override
  String get chatReportSent => 'وصل بلاغك، شكراً. هنراجع الرد ده.';

  @override
  String get chatReportFailed => 'البلاغ ماوصلش — جرّب تاني';

  @override
  String get chatWorldEyebrow => 'اسأل أي حاجة';

  @override
  String get chatStateThinking => 'بيفكّر…';

  @override
  String get chatStateListening => 'بيسمعك…';

  @override
  String get chatStateSpeaking => 'بيتكلم…';

  @override
  String get chatStateEmpty => 'أنا سامعك';

  @override
  String chatStateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسالة',
      few: '$count رسايل',
      two: 'رسالتين',
      one: 'رسالة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get chatThinking => 'بفكر…';

  @override
  String get chatChecking => 'جاري التحقق…';

  @override
  String get refillBack => 'رصيدك رجع — ابعت رسالتك تاني';

  @override
  String refillDays(int days) {
    return 'رصيدك بيتجدد بعد $days أيام';
  }

  @override
  String get refillHour => 'ساعة';

  @override
  String get refillTwoHours => 'ساعتين';

  @override
  String refillFewHours(int h) {
    return '$h ساعات';
  }

  @override
  String refillManyHours(int h) {
    return '$h ساعة';
  }

  @override
  String refillMinutes(int m) {
    return '$m دقيقة';
  }

  @override
  String get refillAnd => ' و';

  @override
  String refillIn(String span) {
    return 'رصيدك بيتجدد بعد $span';
  }

  @override
  String get chatSubscribeFeature => 'اشترك وفعّل الميزة دي';

  @override
  String get chatSubscribeMore => 'اشترك وخد محاولات أكتر';

  @override
  String get chatNotDone => 'لسه ماتنفذش.';

  @override
  String get chatDoIt => 'اعملها';

  @override
  String get chatTranscribing => 'بحوّل الكلام…';

  @override
  String get chatHint => 'اكتب لزاد…';

  @override
  String get chatSend => 'ابعت';

  @override
  String get voiceTooShort => 'مسكت الزرار بسرعة — دوس وابدأ اتكلم، وبعدين قف.';

  @override
  String get voiceDenied =>
      'محتاج إذن المايك. افتح إعدادات التطبيق واسمح بالتسجيل.';

  @override
  String get voiceFailed => 'مقدرتش أحوّل الكلام. جرب تاني.';

  @override
  String get subscribePulseTitle => 'اشترك وزاد يبقى معاك على طول';

  @override
  String get subscribePulseBody =>
      'من غير إعلانات، ومحاولات أكتر، وصوت من غير حد.';

  @override
  String get subscribePulseClose => 'اقفل';

  @override
  String get voiceOutToday =>
      'خلصت أسئلتك الصوتية (٣ كل ساعتين) — بترجع لوحدها، أو شاهد إعلان وخد سؤال زيادة. اكتب سؤالك، أو اشترك وكلّم زاد من غير حد.';

  @override
  String get voiceRecord => 'سجّل صوت';

  @override
  String get commonCancel => 'إلغاء';

  @override
  String get voiceDone => 'خلصت';

  @override
  String chatEmergency(String trade) {
    return 'طوارئ في البيت؟ الـ$trade بتاعك قدامك بنقرة.';
  }

  @override
  String get chatTechnicians => 'فنييني';

  @override
  String get intChatTitle => 'محادثة مع زاد';

  @override
  String get intChatSubtitle => 'اسأل عن مصاريفك، مخزونك، أو أي حاجة';

  @override
  String get intChatHide => 'إخفاء المحادثة';

  @override
  String get intChatOpen => 'افتح المحادثة';

  @override
  String get intPromptRecipe => 'اقترح وصفة من الثلاجة';

  @override
  String get intPromptSpending => 'حلل مصاريفي هذا الشهر';

  @override
  String get intPromptShopping => 'ما الذي ينقصني للتسوق؟';

  @override
  String get intPromptSave => 'كيف أوفر أكثر هذا الشهر؟';

  @override
  String get intPromptSubs => 'اكتشف اشتراكاتي';

  @override
  String get intPromptHealthy => 'وجبة صحية سريعة';

  @override
  String get intChatClear => 'مسح المحادثة';

  @override
  String get intChatClearBody =>
      'هنمسح كل رسائل المحادثة مع عقل زاد. البيانات المالية والمخزون مش هتتأثر.';

  @override
  String get intChatEmpty => 'اسأل زاد عن أي شيء';

  @override
  String get intChatInputHint => 'اسأل زاد عن ثلاجتك أو ميزانيتك...';

  @override
  String get intChatListen => 'استمع';

  @override
  String intChatMemoryUsed(int count) {
    return 'اتبنى على $count حاجة زاد فاكرها عنك';
  }

  @override
  String get meshThinking => 'الشبكة العصبية بتشتغل...';

  @override
  String get meshFinance => 'وكيل المال متصل';

  @override
  String get meshPantry => 'وكيل المطبخ والمخزون متصل';

  @override
  String get meshPharmacy => 'وكيل الصيدلية متصل';

  @override
  String get meshFamily => 'وكيل العائلة متصل';

  @override
  String get meshDefault => 'شبكة وكلاء زاد';

  @override
  String get voiceChipSpending => 'حلل مصاريفي';

  @override
  String get voiceChipMeal => 'اقترح وجبة';

  @override
  String get voiceChipLeft => 'كام فاضل في الميزانية؟';

  @override
  String get voiceChipCoffee => 'صرفت 50 على القهوة';

  @override
  String get voiceSheetDenied => 'امنح التطبيق إذن استخدام الميكروفون';

  @override
  String get voiceSheetFailed => 'حدث خطأ في التعرف على الصوت';

  @override
  String get voiceSheetOutToday =>
      'خلصت أسئلتك الصوتية — ٣ كل ساعتين، وبترجع لوحدها';

  @override
  String get voiceOutOfAttempts =>
      'محاولاتك خلصت — شاهد إعلان وهحوّل تسجيلك من غير ما تعيده.';

  @override
  String get voiceSheetOutOfAttempts =>
      'محاولاتك خلصت — شاهد إعلان وهكمّل من غير ما تعيد';

  @override
  String get voiceSheetTooShort => 'لم أسمع كلامًا واضحًا، حاول مرة أخرى';

  @override
  String get voiceSheetBrainDown => 'ماقدرتش أوصل لعقل زاد دلوقتي';

  @override
  String get voiceSpeaking => 'زاد بيتكلم…';

  @override
  String get voiceWriting => 'بكتب كلامك…';

  @override
  String get voiceThinking => 'بيفكر…';

  @override
  String get voicePreparing => 'بيجهز صوته…';

  @override
  String get voiceTitle => 'مساعد زاد الصوتي';

  @override
  String voiceErrorRetry(String error) {
    return '$error\nاضغط المايك وجرّب تاني';
  }

  @override
  String get voiceInterruptHint => 'زاد بيتكلم… اتكلم في أي وقت تقاطعه';

  @override
  String get voiceWorking => 'يفكر عقل زاد وينفذ طلبك…';

  @override
  String get voiceListening => 'زاد سامعك — اتكلم براحتك';

  @override
  String get voiceTapMic => 'اضغط المايك وكلّم زاد';

  @override
  String get voiceHoldToTalk => 'دوس مع الاستمرار واتكلم';

  @override
  String get voiceReleaseToReply => 'بسمعك… سيب عشان أرد';

  @override
  String get voicePressToInterrupt => 'دوس واتكلم عشان تقاطعني';

  @override
  String get voiceOrPick => 'أو اختار سؤال جاهز:';

  @override
  String budgetSuggest(String amount) {
    return 'زاد يقترح تعديل ميزانيتك إلى $amount بناءً على متوسط آخر شهرين';
  }

  @override
  String get commonApply => 'تطبيق';

  @override
  String get txFilterAll => 'الكل';

  @override
  String get txFilterExpenses => 'المصروفات';

  @override
  String get txFilterIncome => 'الدخل';

  @override
  String get txFilterBank => 'البنك';

  @override
  String get budgetThisMonth => 'هذا الشهر';

  @override
  String get budgetNoTransactions => 'لا توجد معاملات بعد.';

  @override
  String get budgetNoTransactionsHint =>
      'أضف معاملة أو اربط البنك لتتبع مصاريفك تلقائياً';

  @override
  String get txEdit => 'تعديل المعاملة';

  @override
  String get txDelete => 'مسح المعاملة';

  @override
  String get financesTitle => 'الميزانية والالتزامات';

  @override
  String get financesTabMoves => 'الحركات والميزانية';

  @override
  String get financesAddTx => 'معاملة';

  @override
  String get financesCategoryBudgets => 'ميزانيات الفئات';

  @override
  String get financesSetCategory => 'تحديد فئة';

  @override
  String get financesNoCategories =>
      'لسه ما حددتش ميزانية لأي فئة. اضغط \"تحديد فئة\" عشان زاد يتابعلك كل فئة لوحدها.';

  @override
  String get financesAvailable => 'متاح';

  @override
  String get financesEditBalance => 'تعديل الرصيد';

  @override
  String get financesNoBudget => 'لسه محددتش ميزانيتك';

  @override
  String financesRemainingCommitted(String remaining, String committed) {
    return 'متبقي $remaining · محجوز $committed';
  }

  @override
  String financesNoLimit(String amount) {
    return '$amount — بدون حد';
  }

  @override
  String get financesSmartAnalysis => 'تحليل ذكي';

  @override
  String get financesSetCategoryBudget => 'تحديد ميزانية فئة';

  @override
  String financesEditCategoryBudget(String category) {
    return 'تعديل ميزانية $category';
  }

  @override
  String get financesCategory => 'الفئة';

  @override
  String get financesMonthlyBudget => 'الميزانية الشهرية';

  @override
  String get commonSave => 'حفظ';

  @override
  String financesInsightTitle(String category) {
    return 'تحليل ذكي: $category';
  }

  @override
  String get financesAnalysing => 'جاري التحليل...';

  @override
  String get financesInsightEmpty =>
      'مفيش بيانات كافية لتحليل الفئة دي حالياً.';

  @override
  String financesPredictedNext(String amount) {
    return 'المتوقع الشهر القادم: $amount';
  }

  @override
  String get gateTitle => 'قبل ما نبدأ، معاك كام الشهر ده؟';

  @override
  String get gateBody =>
      'زاد ما بيخترعش أرقام. من الرقم ده بنحسب «المتاح» و«المتبقي» كل يوم، وتقدر تعدّله في أي وقت.';

  @override
  String get gateMarket => 'البلد والعملة';

  @override
  String get commonChange => 'تغيير';

  @override
  String get gateCeiling => 'رصيدك للشهر ده';

  @override
  String get gateStart => 'يلا نبدأ';

  @override
  String get budgetOver => 'تجاوزت الميزانية! حاول تقليل المصاريف';

  @override
  String budgetNear(int pct) {
    return 'وصلت لـ $pct% من ميزانيتك. كن حذراً';
  }

  @override
  String budgetFine(int pct) {
    return 'صرفت $pct% من ميزانيتك. أداء جيد';
  }

  @override
  String budgetGreat(int pct) {
    return 'رائع! أنت في المسار الصحيح. صرفت $pct% فقط';
  }

  @override
  String get trendUp => 'في ازدياد';

  @override
  String get trendDown => 'في انخفاض';

  @override
  String get trendFlat => 'مستقر';

  @override
  String eventToday(String title) {
    return 'زوّدناه عشان «$title» النهارده';
  }

  @override
  String eventAhead(String title, String when) {
    return 'شايلين حاجة لـ«$title» $when';
  }

  @override
  String get eventTomorrow => 'بكرة';

  @override
  String eventOnDay(String day) {
    return 'يوم $day';
  }

  @override
  String weekdayName(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'd1': 'الاتنين',
      'd2': 'التلات',
      'd3': 'الأربع',
      'd4': 'الخميس',
      'd5': 'الجمعة',
      'd6': 'السبت',
      'd7': 'الحد',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get eventOuting => 'مشوار';

  @override
  String get txNoTitle => 'بدون وصف';

  @override
  String get txAddExpense => 'إضافة مصروف';

  @override
  String get txAddIncome => 'إضافة دخل/راتب';

  @override
  String get txKindExpense => 'خصم (مصروف)';

  @override
  String get txKindIncome => 'إيداع (راتب)';

  @override
  String get txDescriptionExample => 'الوصف (مثال: راتب، إيجار)';

  @override
  String get txAmount => 'المبلغ';

  @override
  String get txDebit => 'خصم المبلغ';

  @override
  String get txCredit => 'إضافة المبلغ';

  @override
  String get commonDelete => 'حذف';

  @override
  String txDeleteConfirm(String title) {
    return 'هل أنت متأكد من حذف معاملة \"$title\"؟';
  }

  @override
  String get txDescription => 'الوصف';

  @override
  String get txForPerson => 'لمين؟ (سيبها فاضية لو ليك أو للبيت كله)';

  @override
  String get txForPersonHint => 'ماما، بابا، يوسف…';

  @override
  String txForPersonTag(String person) {
    return 'لـ$person';
  }

  @override
  String get habitTrialTitle => 'تجربة الأسبوعين';

  @override
  String get habitTrialTry => 'نجرب أسبوعين';

  @override
  String get habitTrialNo => 'لأ شكراً';

  @override
  String get habitTrialKeep => 'ثبّتها';

  @override
  String get habitTrialDrop => 'بطّلها';

  @override
  String get habitTrialStarted =>
      'يلا بينا. التجربة بدأت النهارده لمدة أسبوعين، وبعدها هقولك النتيجة بالأرقام.';

  @override
  String get habitTrialDeclined => 'تمام، مش هقترحها تاني الفترة دي.';

  @override
  String get habitTrialKept => 'تمام، ثبّتناها — هفتكرها وأبني عليها.';

  @override
  String get habitTrialDropped => 'تمام، بطّلناها. شكراً إنك جرّبت.';

  @override
  String get habitTrialAlready => 'تمام، ردك اتسجّل قبل كده.';

  @override
  String get habitTrialGone => 'التجربة دي مابقتش موجودة.';

  @override
  String get habitTrialFailed =>
      'معلش، ماقدرتش أسجّل ردك دلوقتي — جرّب تاني بعد شوية.';

  @override
  String get learningTitle => 'اتعلمت إن';

  @override
  String get learningRight => 'صح';

  @override
  String get learningWrong => 'مش صح';

  @override
  String get openOfferSource => 'افتح العرض';

  @override
  String get learningKept => 'تمام، هفتكرها.';

  @override
  String get learningCorrected => 'تمام، شكراً إنك صحّحتني — مش هقولها تاني.';

  @override
  String get learningAlready => 'تمام، ردك اتسجّل قبل كده.';

  @override
  String get learningGone => 'الملاحظة دي مابقتش موجودة.';

  @override
  String get learningFailed =>
      'معلش، ماقدرتش أسجّل ردك دلوقتي — جرّب تاني بعد شوية.';

  @override
  String get txType => 'النوع';

  @override
  String get txExpense => 'مصروف';

  @override
  String get txIncome => 'دخل';

  @override
  String get quickCash => 'مصروف كاش';

  @override
  String get quickExpense => 'مصروف سريع';

  @override
  String get quickSubtitle => 'سجّل مصروفك في ثوانٍ';

  @override
  String get quickName => 'الاسم';

  @override
  String get quickNameHint => 'مثال: حلاقة، بقالة';

  @override
  String get quickCategory => 'التصنيف';

  @override
  String get txScanReceipt => 'صوّر فاتورة';

  @override
  String get txLog => 'سجّل عملية';

  @override
  String get txTitle => 'المعاملات';

  @override
  String get txNoneHere => 'مفيش معاملات هنا';

  @override
  String get txTryFilter => 'جرّب فلتر تاني.';

  @override
  String get commonEdit => 'تعديل';

  @override
  String get walletCash => 'كاش';

  @override
  String get walletCard => 'بطاقة';

  @override
  String get walletBank => 'بنك';

  @override
  String get txPendingOne => 'لسه محفوظة';

  @override
  String txPendingCount(int count) {
    return '$count لسه محفوظة';
  }

  @override
  String get txLoadFailed => 'مقدرتش أجيب المعاملات';

  @override
  String get txNonePeriod => 'مفيش معاملات الفترة دي';

  @override
  String get txPullToRetry => 'اسحب الشاشة لتحت عشان نحاول تاني.';

  @override
  String get txNoneHint =>
      'أول ما تسجّل مصروف — أو توصلك رسالة من البنك — هتلاقيها هنا.';

  @override
  String get dateDayHeader => 'EEEE، d MMMM';

  @override
  String get cycleYearly => 'سنوي';

  @override
  String get cycleWeekly => 'أسبوعي';

  @override
  String get cycleMonthly => 'شهري';

  @override
  String get subsTabAll => 'الكل';

  @override
  String get subsTabSubs => 'اشتراكات';

  @override
  String get subsTabBills => 'فواتير';

  @override
  String get subsTabInstalments => 'أقساط';

  @override
  String get subsTabLoans => 'قروض';

  @override
  String get subsNone => 'لا توجد اشتراكات';

  @override
  String get subsNoneInTab => 'لا توجد عناصر في هذا التصنيف';

  @override
  String get subsActive => 'النشطة';

  @override
  String get subsMonthlyTotal => 'إجمالي الاشتراكات الشهرية';

  @override
  String get subsActiveCount => 'اشتراكات نشطة';

  @override
  String subsDetected(int count) {
    return '$count اشتراك مكتشف تلقائياً';
  }

  @override
  String get subsClearAll => 'مسح الكل';

  @override
  String get subsBnpl => 'اشتري دلوقتي وادفع بعدين';

  @override
  String get subsLoans => 'أقساط وقروض وإيجار';

  @override
  String subsPaid(String title) {
    return 'تم تسجيل سداد $title وترحيل الموعد للشهر القادم بنجاح';
  }

  @override
  String get subsFixed => 'التزامات ثابتة';

  @override
  String get subsTitle => 'الاشتراكات والفواتير';

  @override
  String get subsWorldNone => 'مفيش اشتراكات لسه';

  @override
  String subsWorldTotal(String amount) {
    return '$amount في الشهر';
  }

  @override
  String subsWorldNextToday(String amount, String title) {
    return '$amount في الشهر · $title بيجدد النهارده';
  }

  @override
  String subsWorldNext(String amount, String title, int days) {
    return '$amount في الشهر · $title بعد $days يوم';
  }

  @override
  String get subsEmptyHint => 'اضغط «إضافة» وزاد يحسب لك التجديد الجاي.';

  @override
  String subsBnplTag(String name) {
    return 'اشتري وادفع بعدين · $name';
  }

  @override
  String get subsRenewsToday => 'يُجدد اليوم';

  @override
  String subsExpiredAgo(int days) {
    return 'منتهي منذ $days يوم';
  }

  @override
  String subsRenewsIn(int days) {
    return 'يُجدد بعد $days يوم';
  }

  @override
  String subsPerYear(String amount) {
    return '≈ $amount/سنة';
  }

  @override
  String get subsPaidMark => 'تم الدفع';

  @override
  String get subsToggleAuto => 'تفعيل/إيقاف الخصم التلقائي';

  @override
  String get subsDisable => 'تعطيل';

  @override
  String get subsEnable => 'تفعيل';

  @override
  String get subsAdd => 'إضافة اشتراك جديد';

  @override
  String get subsEdit => 'تعديل الاشتراك';

  @override
  String get commonConfirm => 'تأكيد';

  @override
  String get subsSuggested => 'الخدمات والاشتراكات المقترحة:';

  @override
  String get subsKind => 'تصنيف الالتزام:';

  @override
  String get subsKindSub => 'اشتراك شهري';

  @override
  String get subsKindInstalment => 'قسط';

  @override
  String get subsKindBill => 'فاتورة';

  @override
  String get subsKindRent => 'التزام';

  @override
  String get subsTotalAmount => 'إجمالي المبلغ';

  @override
  String get subsRemaining => 'الأقساط المتبقية';

  @override
  String get subsNameHint => 'اسم الاشتراك (مثال: Netflix)';

  @override
  String subsAmount(String symbol) {
    return 'المبلغ ($symbol)';
  }

  @override
  String get subsProvider => 'مزود الخدمة';

  @override
  String get subsRenewalDate => 'تاريخ التجديد (YYYY-MM-DD)';

  @override
  String get commonPickDate => 'اختر التاريخ';

  @override
  String get subsCycle => 'دورة الفوترة';

  @override
  String subsSuggestedCategory(String category) {
    return 'الفئة المقترحة: $category';
  }

  @override
  String get oblKindRent => 'إيجار';

  @override
  String get oblKindInstallment => 'قسط';

  @override
  String get oblKindDebt => 'دين';

  @override
  String get oblKindTuition => 'مصاريف دراسية';

  @override
  String get oblKindUtility => 'فاتورة مرافق';

  @override
  String get oblKindOther => 'أخرى';

  @override
  String get recurMonthly => 'شهري';

  @override
  String get recurQuarterly => 'ربع سنوي';

  @override
  String get recurYearly => 'سنوي';

  @override
  String get recurOnce => 'مرة واحدة';

  @override
  String get oblStatusPaid => 'مدفوع';

  @override
  String get oblStatusPending => 'مستحق';

  @override
  String get oblStatusScheduled => 'مجدول';

  @override
  String oblInDays(int days) {
    return 'بعد $days يوم';
  }

  @override
  String get oblTotal => 'إجمالي الالتزامات';

  @override
  String get oblAdd => 'إضافة التزام';

  @override
  String get oblNone => 'لا توجد التزامات';

  @override
  String get oblNoneHint => 'الأقساط والفواتير الثابتة هتظهر هنا أول ما تتسجل';

  @override
  String oblDeleteConfirm(String title) {
    return 'حذف «$title» من قائمة الالتزامات؟';
  }

  @override
  String get oblAddNew => 'إضافة التزام جديد';

  @override
  String get oblEdit => 'تعديل الالتزام';

  @override
  String get oblNameHint => 'اسم الالتزام (إيجار، كهرباء...)';

  @override
  String oblAmountIn(String currency) {
    return 'المبلغ ($currency)';
  }

  @override
  String get oblDueDay => 'يوم الاستحقاق الشهري (1-31)';

  @override
  String get oblDayRange => 'من 1 لـ 31';

  @override
  String get oblRecurrence => 'التكرار';

  @override
  String get debtSaveFailed => 'ماتسجلش — اتأكد من النت.';

  @override
  String debtPaymentOn(String name) {
    return 'دفعة على $name';
  }

  @override
  String debtRemaining(String amount) {
    return 'المتبقي: $amount';
  }

  @override
  String get debtPaidAmount => 'المبلغ المدفوع';

  @override
  String get debtDelete => 'حذف الدين';

  @override
  String debtDeleteConfirm(String name) {
    return 'حذف «$name» من قائمة الديون؟';
  }

  @override
  String get debtPlanner => 'مخطط سداد الديون';

  @override
  String get debtAdd => 'إضافة دين';

  @override
  String get debtPickStrategy => 'اختر استراتيجية السداد المناسبة لك';

  @override
  String get debtNone => 'لا توجد ديون مسجلة';

  @override
  String get debtNoneHint => 'أضف ديونك لنساعدك في التخطيط للسداد';

  @override
  String get debtSnowball => 'كرة الثلج (الأصغر أولاً)';

  @override
  String get debtAvalanche => 'الانهيار الجليدي (الأعلى فائدة أولاً)';

  @override
  String debtMonths(int months) {
    return '$months شهر';
  }

  @override
  String get debtLogPayment => 'سجّل دفعة';

  @override
  String debtMonthsToPayoff(int months) {
    return '$months شهر للسداد الكامل';
  }

  @override
  String debtTotalInterest(String amount) {
    return 'إجمالي الفوائد: $amount';
  }

  @override
  String get debtAnalysing => 'زاد يقوم بالتحليل...';

  @override
  String get debtExplain => 'اشرح بالذكاء الاصطناعي';

  @override
  String get debtName => 'اسم الدين';

  @override
  String get debtLeft => 'المبلغ المتبقي';

  @override
  String get debtRate => 'معدل الفائدة السنوي %';

  @override
  String get debtMinimum => 'الحد الأدنى للدفعة الشهرية';

  @override
  String dealDiscount(String pct) {
    return 'خصم $pct%';
  }

  @override
  String dealAt(String price, String store) {
    return '$price عند $store';
  }

  @override
  String dealCached(String when) {
    return 'البحث مشغول دلوقتي — دي آخر عروض لقيناها$when';
  }

  @override
  String get dealTitle => 'العروض المتاحة لنواقصك';

  @override
  String get dealLive => 'نتيجة بحث حي';

  @override
  String get dealSubtitle => 'عروض حقيقية على الأصناف الناقصة عندك';

  @override
  String get dealTapRefresh => 'اضغط لتحديث النتائج من الإنترنت';

  @override
  String get dealSearching => 'يبحث في الإنترنت...';

  @override
  String get dealFailed => 'تعذّر البحث الآن — جرّب تحدّث تاني بعد شوية';

  @override
  String get dealFailedHint =>
      'خدمة البحث مشغولة دلوقتي. دوس تحديث تاني بعد شوية — ولو اتكررت شوف النت.';

  @override
  String get dealNone => 'لا توجد نتائج بحث محددة متوفرة حالياً';

  @override
  String get dealRefresh => 'تحديث من النت';

  @override
  String get goalTitle => 'إيه أهم هدف لبيتك دلوقتي؟';

  @override
  String get goalBody =>
      'اختار واحد — زاد هيتابعه معاك كل أسبوع لمدة ٣ شهور، وتقدر تلغيه في أي وقت.';

  @override
  String get goalSave => 'أوفّر مبلغ كل شهر';

  @override
  String get goalSaveHint => 'حدد المبلغ، وزاد يتابع صرفك عشان توصله';

  @override
  String get goalMonthly => 'المبلغ الشهري';

  @override
  String get goalBudget => 'ألتزم بميزانية الشهر';

  @override
  String get goalBudgetHint => 'زاد ينبهك قبل ما الصرف يسبق الميزانية';

  @override
  String get goalDebts => 'أسدد ديوني';

  @override
  String get goalDebtsHint => 'زاد يتابع معاك المتبقي وأقرب قسط';

  @override
  String get goalWaste => 'أقلل هدر المطبخ';

  @override
  String get goalWasteHint => 'زاد يفكرك بالأصناف قبل ما تبوظ';

  @override
  String get goalOwn => 'هدف تاني بكلامي';

  @override
  String get goalOwnHint => 'اكتبه زي ما بتقوله';

  @override
  String get goalWrite => 'اكتب هدفك';

  @override
  String get goalTooMany => 'عندك ٥ أهداف شغالة — خلّص واحد أو ألغيه الأول';

  @override
  String get goalSaveFailed => 'معرفتش أسجل الهدف — جرّب تاني';

  @override
  String get goalStart => 'ابدأ الهدف';

  @override
  String get heldTitle => 'اللي سكتّ عنه وليه';

  @override
  String get heldNone =>
      'الأسبوع ده ماسكتّش عن أي حاجة — كل اللي كان يستاهل يتقال اتقال.';

  @override
  String get heldFailed => 'مش قادر أقرا اللي سكتّ عنه دلوقتي.';

  @override
  String get heldLoading => 'بقرا…';

  @override
  String get heldAskHint =>
      'تقدر تسألني «إيه اللي ماقولتليش عليه؟» في الشات وأقولك بالتفصيل.';

  @override
  String heldTimes(int count) {
    return '$count مرات';
  }

  @override
  String get heldActionDropped => 'ماقولتهاش';

  @override
  String get heldActionWaiting => 'لسه مستنية';

  @override
  String get heldActionPostponed => 'أجّلتها';

  @override
  String get heldReasonMuted => 'إنت قلتلي أبطّل النوع ده لفترة';

  @override
  String get heldReasonLearnedQuiet =>
      'لاحظت إنك مابتتعاملش مع النوع ده غالباً، فبقلّل منه';

  @override
  String get heldReasonQuietHours => 'كان وقت نومك';

  @override
  String get heldReasonReplyHour => 'استنيت الساعة اللي بترد فيها عادة';

  @override
  String get heldReasonPacing => 'كان لسه واصلك حاجة من شوية';

  @override
  String get heldReasonDailyCap => 'وصلت لعدد الرسايل بتاع اليوم';

  @override
  String get heldReasonBusyDay => 'يومك كان مليان مواعيد';

  @override
  String get heldReasonCircumstance => 'كنت مراعي ظرفك';

  @override
  String get heldReasonDuplicate => 'كنت قلتهالك قبلها بشوية';

  @override
  String get heldReasonExpired => 'كلامها قدم قبل ما ألاقي وقت مناسب';

  @override
  String get heldReasonNotRelevant => 'مابقتش تفرق (اتعملت أو اتغيرت)';

  @override
  String get heldReasonNothingNew => 'ماكانش فيه جديد يتقال';

  @override
  String get heldReasonOther => 'سبب تاني';

  @override
  String get heldKindGoodNight => 'تصبح على خير';

  @override
  String get heldKindCloseDay => '«اقفل يومك»';

  @override
  String get heldKindMorning => 'صباح الخير';

  @override
  String get heldKindWeeklyStory => 'حكاية فلوس الأسبوع';

  @override
  String get heldKindNewcomer => 'سؤال التعارف';

  @override
  String get heldKindSalary => '«ده المرتب؟»';

  @override
  String get heldKindVoice => 'رسالة صوتية';

  @override
  String get heldKindDigest => 'ملخص البيت';

  @override
  String get heldKindForecast => 'توقّع مصروف الأسبوع';

  @override
  String get heldKindSpendingAhead => 'الصرف أسرع من الميزانية';

  @override
  String get heldKindBill => 'تذكير فاتورة';

  @override
  String get heldKindWarranty => 'ضمان قرب ينتهي';

  @override
  String get heldKindGoal => 'متابعة هدفك';

  @override
  String get heldKindHabit => 'عادة بتتكرر';

  @override
  String get heldKindShortage => 'حاجات هتخلص قريب';

  @override
  String get heldKindRestock => 'حاجة ضرورية خلصت';

  @override
  String get heldKindPet => 'نداء رفيقك';

  @override
  String get heldKindNote => 'ملاحظة من زاد';

  @override
  String get exampleCityEg => 'مثل: القاهرة، الجيزة';

  @override
  String get exampleCitySa => 'مثل: الرياض، جدة';

  @override
  String get exampleCityOther => 'مثل: اسم مدينتك';

  @override
  String get exampleStoreEg => 'مثل: كارفور، سبينيز';

  @override
  String get exampleStoreSa => 'مثل: بنده، العثيم';

  @override
  String get exampleStoreOther => 'مثل: اسم السوبر ماركت';

  @override
  String get walletBankEg => 'محفظة / إنستاباي';

  @override
  String get walletBankSa => 'محفظة / STC Pay';

  @override
  String get walletBankOther => 'محفظة / تحويل';

  @override
  String get keepAliveAllow => 'خلّي زاد شغال دايماً';

  @override
  String get diagTitle => 'تشخيص الأتمتة';

  @override
  String get diagMenuSubtitle => 'إشعارات البنك ورسايل زاد — واقفة فين بالظبط';

  @override
  String get diagRefresh => 'حدّث التشخيص';

  @override
  String get diagBankTitle => 'اللي وصل السيرفر من إشعارات البنك';

  @override
  String get diagBankNote =>
      'آخر ١٤ يوم: كل إشعار الموبايل بعته، وزاد عمل بيه إيه وليه.';

  @override
  String get diagReadFailedTitle => 'ماقدرتش أقرا من السيرفر';

  @override
  String get diagReadFailedBody => 'اتأكد من النت واسحب لتحت عشان تحدّث.';

  @override
  String get diagBankEmptyTitle => 'مفيش إشعار وصل السيرفر';

  @override
  String get diagBankEmptyBody =>
      'لو دفعت بالكارت الأيام دي، العطل على الموبايل — شوف القسم اللي فوق.';

  @override
  String get diagNotification => 'إشعار';

  @override
  String get diagBankNoAccess =>
      'واقفة عند أول خطوة: صلاحية قراءة الإشعارات مقفولة. فعّلها من القسم اللي فوق.';

  @override
  String get diagBankNotBound =>
      'الصلاحية شغالة بس خدمة القراءة عمرها ما اتوصلت. اقفل الصلاحية وافتحها تاني.';

  @override
  String get diagBankSilent =>
      'خدمة القراءة ماشافتش ولا إشعار من يومين — أندرويد وقّفها. اقفل الصلاحية وافتحها، وشيل زاد من توفير البطارية.';

  @override
  String get diagBankStuck =>
      'فيه إشعارات اتقرت على الموبايل ولسه مااتبعتتش للسيرفر. افتح النت وسيب زاد مفتوح دقيقة.';

  @override
  String get diagBankNothing =>
      'الموبايل شغال بس مفيش إشعار بنك وصل السيرفر. لو دفعت بالكارت، يبقى البنك بيبعت الرسالة من تطبيق مش متابَع — ابعتلنا اسمه.';

  @override
  String get diagBankSetAside =>
      'الإشعارات وصلت السيرفر بس كلها اتشالت — السبب جنب كل واحدة تحت.';

  @override
  String get diagBankWaiting =>
      'فيه حركات مستنية تأكيدك. أكّدها من الإشعار أو من الرئيسية عشان تتسجل.';

  @override
  String get diagBankOk => 'السلسلة شغالة: الإشعارات بتوصل وبتتسجل.';

  @override
  String get diagProTitle => 'رسايل زاد اللي بيبدأها';

  @override
  String get diagProNote =>
      'صباح الخير، الجرعات، المواعيد، «اقفل يومك» — وصلت ولا لأ وليه.';

  @override
  String get diagTelegram => 'تليجرام';

  @override
  String get diagPush => 'إشعارات التطبيق';

  @override
  String get diagUnknown => 'مش عارف';

  @override
  String get diagLinked => 'مربوط';

  @override
  String get diagNotLinked => 'مش مربوط';

  @override
  String get diagPushOff => 'الموبايل مش متسجّل لاستقبال إشعارات زاد';

  @override
  String get diagProEmptyTitle => 'زاد مابدأش أي رسالة آخر ١٤ يوم';

  @override
  String get diagProEmptyBody =>
      'أول تحية صباح بتوصل الصبح الجاي لو فيه طريق يوصلك.';

  @override
  String get diagProNoChannel =>
      'زاد مش لاقي طريق يوصلك: لا تليجرام مربوط ولا الموبايل متسجّل للإشعارات. اربط تليجرام من الإعدادات، أو افتح التطبيق واسمح بالإشعارات.';

  @override
  String get diagProNothing =>
      'السيرفر مابعتش حاجة آخر ١٤ يوم. ده مش طبيعي — ابعتلنا لقطة الشاشة دي.';

  @override
  String get diagProFailing => 'أغلب الرسايل فشلت — السبب جنب كل واحدة تحت.';

  @override
  String get diagProOk => 'السلسلة شغالة: زاد بيبدأ وبيوصلك.';

  @override
  String get diagMomentMorning => 'صباح الخير';

  @override
  String get diagMomentNight => 'تصبح على خير';

  @override
  String get diagMomentCloseDay => 'اقفل يومك';

  @override
  String get diagMomentDoseDue => 'ميعاد جرعة';

  @override
  String get diagMomentDoseMissed => 'جرعة فاتت';

  @override
  String get diagMomentDoseNudge => 'تذكير جرعة';

  @override
  String get diagMomentAppointment => 'ميعاد قريب';

  @override
  String get diagMomentWeekly => 'ملخص الأسبوع';

  @override
  String get diagMomentMonthly => 'حكاية الشهر';

  @override
  String get diagIngestRecorded => 'اتسجلت مصروف';

  @override
  String get diagIngestWaiting => 'مستنية تأكيدك («أكّد الحركة»)';

  @override
  String get diagIngestPromo => 'العقل شافها إعلان أو عرض، مش فلوس اتحركت';

  @override
  String get diagIngestOtp => 'كود تحقق أو تنبيه أمان';

  @override
  String get diagIngestOrder => 'حالة طلب أو توصيل';

  @override
  String get diagIngestPersonal => 'رسالة شخصية';

  @override
  String get diagIngestNonFinancial => 'مالهاش علاقة بالفلوس';

  @override
  String get diagIngestUnavailable => 'العقل ماردّش وقتها والمصدر مش معروف';

  @override
  String get diagIngestInfo => 'رسالة معلومات (رصيد أو تنبيه)';

  @override
  String get diagIngestFailedTxn => 'عملية فشلت أو لسه معلّقة';

  @override
  String get diagIngestMerged => 'نفس العملية وصلت من مكان تاني واتدمجت';

  @override
  String get diagIngestServerError => 'خطأ في السيرفر — هتتجرب تاني';

  @override
  String get diagIngestReviewing => 'وصلت ولسه بتتراجع';

  @override
  String get diagMomentNoChannel =>
      'مفيش طريق يوصلك: لا تليجرام ولا إشعارات التطبيق';

  @override
  String get diagMomentSkipped => 'اتأجلت أو اتشالت (هدوء أو سقف اليوم)';

  @override
  String get diagMomentSent => 'وصلت';

  @override
  String get diagMomentPending => 'مستنية ميعادها';

  @override
  String diagPushOn(int count) {
    return 'الموبايل متسجّل ($count)';
  }

  @override
  String diagIngestKind(String kind) {
    return 'اتصنفت $kind';
  }

  @override
  String get introTagline => 'تدبير ذكي لبيت هادئ';

  @override
  String get introPantryTitle => 'إدارة المخزون';

  @override
  String get introPantryBody => 'تتبع كل ما في مطبخك وبيتك بذكاء';

  @override
  String get introFamilyTitle => 'العائلة كلها';

  @override
  String get introFamilyBody => 'شارك الميزانية والمهام مع عائلتك';

  @override
  String get introAssistantTitle => 'مساعد ذكي';

  @override
  String get introAssistantBody => 'ذكاء اصطناعي يتنبأ باحتياجاتك ويتعلم منك';

  @override
  String get introBudgetTitle => 'الميزانية بذكاء';

  @override
  String get introBudgetBody => 'حلل إنفاقك ووفّر أكثر باقتراحات ذكية';

  @override
  String get introNext => 'التالي';

  @override
  String get introStart => 'ابدأ مع زاد';

  @override
  String get introSkip => 'تخطي';

  @override
  String get introSignUp => 'ليس لديك حساب؟ أنشئ حساباً جديداً';

  @override
  String get introLogoLabel => 'شعار زاد';

  @override
  String get appointmentGuardTitle => 'قبل ما أسجّله:';

  @override
  String get appointmentGuardAsk => 'تسجّله كده ولا تغيّر الوقت؟';

  @override
  String get appointmentGuardKeep => 'احفظه برضه';

  @override
  String get qtyLeftLittle => 'فاضل قليل';

  @override
  String get qtyLeftHalf => 'فاضل نصه';

  @override
  String get qtyLeftMost => 'فاضل كتير';

  @override
  String get scanLineToPharmacy => 'للصيدلية';

  @override
  String get scanPantryWithMedicines =>
      'اللي موجود هتزيد كميته، واللي في قايمة المشتريات هيتشال منها، والأدوية هتروح الصيدلية.';

  @override
  String scanBankQuestion(String amount, String merchant) {
    return 'البنك سجّل $amount من $merchant قبل كده. الفاتورة دي هي نفس الدفعة؟';
  }

  @override
  String get scanBankSame => 'نفس الدفعة (من غير خصم تاني)';

  @override
  String get scanBankCash => 'دفعتها كاش';

  @override
  String get scanBankOther => 'حاجة تانية (سجّل الاتنين)';

  @override
  String get scanBankCashHint =>
      'حركة البنك دي هتتحسب سحب كاش، والفاتورة هتتخصم من الكاش.';

  @override
  String scanDeductQuestion(String amount) {
    return 'اخصم $amount من الرصيد وسجّل الفاتورة، ولا أسجّل البنود في المخزن/السجل بس من غير خصم؟';
  }

  @override
  String get scanDeductYes => 'المخزن + مصروف';

  @override
  String get scanDeductLinesOnly => 'المخزن بس';

  @override
  String get dealsTabNearby => 'المحلات القريبة';

  @override
  String get dealsFailedTitle => 'ماقدرناش نجيب العروض';

  @override
  String get dealsFailedBody => 'اتأكد من النت واسحب لتحت عشان تجرب تاني.';

  @override
  String get dealsCodesHeader => 'أكواد خصم';

  @override
  String get dealsStoresHeader => 'عروض المحلات';

  @override
  String get dealsFootnote =>
      'العروض من مصادرها ومتعلَّم عليها بتاريخها — ممكن يكون العرض خلص. زرار أمازون بيفتح بحث في متجر بلدك، وزاد بياخد عمولة صغيرة منه.';

  @override
  String get dealsOnAmazon => 'على أمازون';

  @override
  String dealsCopied(String code) {
    return 'اتنسخ $code';
  }

  @override
  String dealsCodeTitle(String store, String off) {
    return '$store — خصم $off';
  }

  @override
  String dealsPercent(String n) {
    return '$n٪';
  }

  @override
  String dealsPrice(String store, String price, String currency) {
    return '$store · $price $currency';
  }

  @override
  String dealsWasPrice(String price) {
    return 'بدل $price';
  }

  @override
  String dealsMinOrder(String amount) {
    return 'على طلب $amount أو أكتر';
  }

  @override
  String dealsUntil(String date) {
    return 'لحد $date';
  }

  @override
  String get dealsSourceVideo => 'فيديو المحل';

  @override
  String get dealsSourcePost => 'بوست المحل';

  @override
  String get dealsSourcePage => 'صفحة المحل';

  @override
  String get dealsSourceFlyer => 'نشرة المحل';

  @override
  String get dealsSourceReceipts => 'فواتير بيوت حواليك';

  @override
  String get dealsSourcePartner => 'رابط شراكة';

  @override
  String get dealsSourceOther => 'المصدر';

  @override
  String get homeDealsTitle => 'عروض على نواقصك';

  @override
  String get recipesWeekGroup => 'خطة الأسبوع';

  @override
  String get recipesWeekAction => 'خطة الأسبوع';

  @override
  String get recipesAddToPantry => 'ضيف للمخزن';

  @override
  String recipesWeekDay(int day) {
    return 'اليوم $day';
  }

  @override
  String get recipesChefSecret => 'سر الشيف';

  @override
  String get recipesOnDeal => 'عليه عرض دلوقتي';

  @override
  String recipesFromCreator(String handle) {
    return 'من فيديو @$handle';
  }

  @override
  String get recipesTrendingGroup => 'ترند دلوقتي';

  @override
  String chefWorldState(int total, int ready) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total وصفة',
      few: '$total وصفات',
      two: 'وصفتين',
      one: 'وصفة واحدة',
    );
    return '$_temp0 · $ready منها مكتملة';
  }

  @override
  String get chefStateEmpty => 'المخزن فاضي — ضيف أكلك وأنا أقترح';

  @override
  String get chefStateReady => 'جاهزة أقترحلك أكلة من مخزنك';

  @override
  String get chefStateThinking => 'بفكر في أكلة من مخزنك…';

  @override
  String get chefError => 'مقدرتش أوصل لشيف زاد. جرّب تاني بعد شوية.';

  @override
  String get chefStale => 'مخزنك اتغيّر من آخر اقتراحات — اطلب جديدة لو حابب.';

  @override
  String get chefReadyTitle => 'شيف زاد جاهزة';

  @override
  String get chefReadyBody =>
      'دوس «وصفات من مخزني» وهتقولك تطبخ إيه من اللي عندك، واللي ناقصه حاجة بسيطة.';

  @override
  String get chefEmptyTitle => 'المخزن فاضي';

  @override
  String get chefEmptyBody =>
      'ضيف اللي عندك في المخزن، وشيف زاد تقترح أكلات منه.';

  @override
  String get chefAskCta => 'وصفات من مخزني';

  @override
  String get chefAsking => 'شيف زاد بتفكر…';

  @override
  String get chefAskAgain => 'اقتراحات جديدة';

  @override
  String get chefGroupPantry => 'من مخزونك';

  @override
  String get chefGroupMore => 'وجبات تانية';

  @override
  String get chefComplete => 'مكتملة';

  @override
  String chefMissingCount(int count) {
    return 'ناقصك $count';
  }

  @override
  String chefMinutes(int count) {
    return '$count دقيقة';
  }

  @override
  String get chefHaveHeading => 'من عندك';

  @override
  String get chefMissingHeading => 'ناقصك';

  @override
  String get chefMethodHeading => 'الطريقة';

  @override
  String get chefStepByStep => 'الوصفة كاملة خطوة بخطوة';

  @override
  String chefAddMissing(int count) {
    return 'ضيف الناقص لقايمة التسوق ($count)';
  }

  @override
  String get chefAddedOne => 'ضفت صنف لقايمة التسوق.';

  @override
  String chefAddedMany(int count) {
    return 'ضفت $count أصناف لقايمة التسوق.';
  }

  @override
  String get chefNothingToAdd => 'الناقص كله في قايمة التسوق أو المخزن.';

  @override
  String get chefRatePrompt => 'عجبتك؟ شيف زاد بتفتكر.';

  @override
  String get chefLike => 'عجبتني';

  @override
  String get chefDislike => 'مش لذوقي';

  @override
  String get chefDetailIngredients => 'المقادير';

  @override
  String get chefDetailSteps => 'طريقة التحضير';

  @override
  String get chefDetailAddToShopping => 'إضافة الناقص للتسوق';

  @override
  String get chefDetailClose => 'إغلاق';

  @override
  String get chefDetailRetry => 'إعادة المحاولة';

  @override
  String get chefDetailLoading => 'شيف زاد يجهز لك الوصفة…';

  @override
  String get chefDetailEmpty => 'شيف زاد مارجّعش الوصفة دي — جرب تاني';

  @override
  String get chefDetailSlow => 'شيف زاد اتأخر في الرد — جرب تاني';

  @override
  String get chefDetailFailed => 'عذراً، حدث خطأ أثناء تحميل الوصفة';

  @override
  String get chefHomeTitle => 'شيف زاد (اقتراحات ذكية)';

  @override
  String get chefHomeAllDepleted =>
      'مخزونك كله خلص — نزّل النواقص في التسوق وأنا أقترحلك أكل.';

  @override
  String get chefHomePantryEmpty =>
      'ضيف أصناف لمخزونك عشان شيف زاد يقترح لك طبق اليوم.';

  @override
  String get chefHomeComplete => 'مكتملة من مخزونك';

  @override
  String chefHomeMinutes(int count) {
    return '$count د';
  }

  @override
  String chefHomeMissingList(String items) {
    return 'ناقصك: $items';
  }

  @override
  String get chefHomeAddMissing => 'ضيفهم لقائمة التسوق';

  @override
  String get chefHomeTapSteps => 'اضغط للخطوات';

  @override
  String get homeDealsSeeAll => 'كل العروض';

  @override
  String get homeDealsSearching =>
      'بندوّرلك على عروض في محلاتك — اضغط تشوف اللي لقيناه';

  @override
  String get sheinShop => 'تسوّق على SHEIN';

  @override
  String get sheinDisclosure =>
      'زاد بياخد عمولة من SHEIN على المشتريات من الروابط دي، من غير ما السعر يزيد عليك.';

  @override
  String get homeNearbyTitle => 'ماركتات وصيدليات جنبك';

  @override
  String get homeNearbySeeAll => 'أماكني';

  @override
  String get homeNearbyFind =>
      'اعرف الماركتات والصيدليات اللي جنبك — اضغط وحدّد مكانك';

  @override
  String get homeDealsOrderOnAmazon => 'اطلبه من أمازون، يوصلك بسرعة';

  @override
  String get amazonAssociatesDisclosure =>
      'بصفتنا شريك في Amazon Associates، زاد بياخد عمولة من المشتريات المؤهلة — من غير أي زيادة عليك.';

  @override
  String get homeDealsWhyNeed => 'ناقص عندك';

  @override
  String get homeDealsWhyFavorite => 'من محلك';

  @override
  String get homeDealsWhyFire => 'خصم كبير';

  @override
  String get homeDealsWhyWant => 'بتدوّر عليه';

  @override
  String get homeDealsWhySeason => 'قبل الموسم';

  @override
  String get homeDealsWhyTop => 'من أقوى الخصومات';

  @override
  String homeDealsCode(String code) {
    return 'كود $code';
  }

  @override
  String get bankTestLifeEvent => 'ميعاد أو حدث';

  @override
  String get outOfAttemptsTitle => 'محاولاتك خلصت';

  @override
  String get lowAttemptsTitle => 'محاولاتك قربت تخلص';

  @override
  String get outOfAttemptsBody => 'شاهد إعلان وخد ٥ رسايل، أو اشترك وارتاح.';

  @override
  String get outOfAttemptsPlans => 'شوف الباقات';

  @override
  String get patternTitle => 'نمط استهلاكك';

  @override
  String get patternMenuSubtitle => 'محلاتك، ومواعيد شراك، ودورة كل صنف';

  @override
  String get patternLearningTitle => 'لسه بتعلّم';

  @override
  String get patternLearningMessage =>
      'زاد بيحسب نمطك كل ليلة من فواتيرك ومصروفك. صوّر فاتورة أو سجّل مصروف وارجع بكرة.';

  @override
  String get patternReadFailed =>
      'مقدرتش أقرا نمطك دلوقتي. اسحب لتحت وجرّب تاني.';

  @override
  String get patternWeekly => 'متوسط صرفك في الأسبوع';

  @override
  String get patternStores => 'محلاتك';

  @override
  String patternStoreLine(String visits, String share) {
    return '$visits زيارة · $share٪ من صرفك فيهم';
  }

  @override
  String get patternWhen => 'إمتى بتشتري';

  @override
  String patternWhenLine(String day, String part) {
    return 'غالباً يوم $day $part';
  }

  @override
  String patternEvery(String days) {
    return 'مشوار شرا كل $days أيام تقريباً';
  }

  @override
  String get patternWhenUnknown =>
      'محتاج ٤ مشاوير شرا على الأقل عشان أعرف إمتى بتشتري';

  @override
  String get patternPartMorning => 'الصبح';

  @override
  String get patternPartNoon => 'الضهر';

  @override
  String get patternPartEvening => 'المسا';

  @override
  String get patternPartNight => 'بالليل';

  @override
  String get patternItems => 'دورة كل صنف';

  @override
  String get patternItemsHint => 'دوس على صنف عشان تقول لزاد بتشتريه كل قد إيه';

  @override
  String patternItemEvery(String days) {
    return 'كل $days يوم';
  }

  @override
  String get patternSourceCustomer => 'انت اللي حددتها';

  @override
  String get patternSourceLearned => 'من مرات شراك';

  @override
  String get patternSourceEstimate => 'تقدير مبدئي';

  @override
  String get patternDueNow => 'وقت شراه';

  @override
  String patternDueIn(String days) {
    return 'الشرا الجاي بعد $days يوم';
  }

  @override
  String patternEditTitle(String item) {
    return 'بتشتري $item كل قد إيه؟';
  }

  @override
  String get patternEditField => 'عدد الأيام';

  @override
  String get patternEditInvalid => 'اكتب رقم من ١ لـ٣٦٥';

  @override
  String get patternEditSave => 'حفظ';

  @override
  String get patternEditReset => 'خلّي زاد يحكم';

  @override
  String get patternEditNotInPantry => 'الصنف ده مش في مخزنك دلوقتي';

  @override
  String patternEditSaved(String item) {
    return 'اتحفظ — زاد هيحسب $item على كده';
  }

  @override
  String get homeBankOffBanner =>
      'قراءة رسائل البنك متوقفة.. اضغط هنا لإعادة تفعيلها لتحديث رصيدك ومصاريفك تلقائياً';

  @override
  String get homeBankStalledHint =>
      'لو هي مفعّلة: اطفيها وشغّلها تاني من الصفحة اللي هتفتح.';

  @override
  String get homeLocationOffBanner =>
      'موقعك غير مفعّل.. فعّل اللوكيشن عشان زاد يربط عروض السوبرماركت والمحلات القريبة منك ويقوم بمهامه صح';

  @override
  String get homeLocationLater => 'مش دلوقتي';

  @override
  String get channelCardTitle => 'مفيش طريقة أوصلك بيها';

  @override
  String get channelCardBody =>
      'الإشعارات مقفولة وتليجرام مش مربوط، فمواعيد الدوا والفواتير وتنبيه الميزانية مش هتوصلك. واحدة منهم كفاية.';

  @override
  String get channelCardNotifications => 'فعّل الإشعارات';

  @override
  String get channelCardTelegram => 'اربط تليجرام';

  @override
  String get briefWhy => 'ليه؟';

  @override
  String briefWhyDose(String name, String time) {
    return 'من جدول $name: جرعة الساعة $time، ومفيش تسجيل إنها اتاخدت.';
  }

  @override
  String briefWhyMissed(String count) {
    return 'جرعات النهارده اللي عدّى ميعادها ومااتسجلتش: $count.';
  }

  @override
  String get briefWhyOverspent =>
      'المتاح للدورة دي تحت الصفر: رصيد أول الدورة ناقص اللي اتصرف والالتزامات الثابتة.';

  @override
  String briefWhyRenewal(String name) {
    return '«$name» متسجل في اشتراكاتك، وده ميعاد تجديده الجاي.';
  }

  @override
  String briefWhyShortage(String name, String left, String threshold) {
    return '$name: فاضل $left، وده الحد اللي بيبقى عنده ناقص ($threshold).';
  }

  @override
  String briefWhyRunningOut(String name, String left, String perDay) {
    return '$name: فاضل $left، وبتستهلك حوالي $perDay في اليوم.';
  }

  @override
  String briefWhyRunningOutApprox(String name, String left, String perDay) {
    return '$name: فاضل $left، واستهلاكك لسه بيتقاس — حوالي $perDay في اليوم، فده تقدير.';
  }

  @override
  String get briefWhyFamily =>
      'حد في شات العيلة قال إنها ناقصة، وزاد لقطها وهو بيراجع الشات.';

  @override
  String briefMedicineLow(String name, String days) {
    return '$name هيخلص بعد $days يوم';
  }

  @override
  String get briefMedicineLowDetail => 'اطلب علبة جديدة قبل ما يخلص';

  @override
  String briefBudgetDanger(String daily, String days) {
    return 'الميزانية في خطر: باقي $daily في اليوم لـ$days يوم';
  }

  @override
  String get briefBudgetDangerDetail => 'شوف فلوسي — لسه فيه وقت تلحق';

  @override
  String briefSeasonRamadan(String days) {
    return 'رمضان بعد $days يوم';
  }

  @override
  String briefSeasonHijjah(String days) {
    return 'العشر من ذي الحجة بعد $days يوم';
  }

  @override
  String get briefSeasonDetail => 'جهّز الأساسيات قبل ما الأسعار تعلى';

  @override
  String briefWhyMedicineLow(String name, String days) {
    return '$name: الحبوب اللي فاضلة ÷ الجرعات في اليوم = $days يوم.';
  }

  @override
  String briefWhyBudgetDanger(String available, String days, String daily) {
    return 'المتاح $available على $days يوم = $daily في اليوم، ومعدل صرفك لحد دلوقتي بيقول إنه مش هيكفي.';
  }

  @override
  String get briefWhySeason =>
      'من تقويم أم القرى بتوقيت بلدك — والأسعار بتعلى قبل الموسم.';

  @override
  String get accountRestoreTitle => 'حسابك مجدول للحذف';

  @override
  String accountRestoreBody(int days) {
    return 'طلبت حذف حسابك، وهيتمسح هو وكل بياناته نهائياً بعد $days يوم. تحب ترجّعه؟';
  }

  @override
  String get accountRestoreLeave => 'خروج';

  @override
  String get accountRestoreYes => 'رجّع حسابي';

  @override
  String get accountRestoreFailed =>
      'تعذر استرجاع الحساب دلوقتي. افتح التطبيق تاني وجرّب.';

  @override
  String get settingsCompanionSection => 'رفيقك';

  @override
  String get settingsFoodPatternTitle => 'صورة أكل البيت';

  @override
  String get settingsFoodPatternBody =>
      'مرة في الشهر بالكتير، زاد يوصف أكل البيت من المشتريات المتسجلة ويقترح إضافات. وصف مشتريات مش نصيحة طبية.';

  @override
  String get commuteTitle => 'أتعلم مواعيد نزولك ورجوعك';

  @override
  String get commuteBody => 'اختياري. مواعيد بس، من غير أماكن ولا مشاوير.';

  @override
  String get commuteConsentTitle => 'زاد يتعلم مواعيد يومك؟';

  @override
  String get commuteConsentBody =>
      'زاد هيحسب إمتى بتنزل من البيت وبترجع، من خروجك ورجوعك للبيت. عشان يظبط تنبيهاتك على يومك ويكلمك في الوقت المناسب.\n\nبيتحسب على موبايلك، وللسيرفر بيروح ملخص المواعيد والأيام بس، من غير أي إحداثيات أو أماكن شغل أو خط سير. محدش من العيلة بيشوفه. ولو قفلت المفتاح، بيتمسح من الموبايل والسيرفر.';

  @override
  String get commuteConsentAgree => 'موافق';

  @override
  String get commuteConsentDecline => 'لأ، مش دلوقتي';

  @override
  String get settingsPetCallsTitle => 'نداءات زادو';

  @override
  String get settingsPetCallsBody =>
      'زادو بيبعتلك لما يجوع أو يعطش، على تليجرام والإشعارات. قفلها مش بيوقف تحية الصبح ولا العروض.';

  @override
  String get settingsFourthWallTitle => 'كلام زادو';

  @override
  String get settingsFourthWallBody =>
      'زادو بيعلّق أحياناً على اللمس أو الغياب بجمل قصيرة. قفله وهيسكت، والباقي شغال زي ما هو.';

  @override
  String get homeWidgetSubs => 'اشتراكات';

  @override
  String get homeWidgetSubsEmpty => 'ضيف اشتراك';

  @override
  String get homeWidgetSubsToday => 'النهارده';

  @override
  String get homeWidgetSubsTomorrow => 'بكرة';

  @override
  String homeWidgetSubsInDays(Object days) {
    return 'بعد $days يوم';
  }

  @override
  String get homeWidgetPantry => 'المخزون';

  @override
  String homeWidgetPantryShort(Object count) {
    return '$count ناقص';
  }

  @override
  String get homeWidgetPantryFine => 'كله تمام';

  @override
  String homeWidgetPantryCount(Object count) {
    return '$count صنف';
  }

  @override
  String get homeWidgetPantryEmpty => 'ضيف أصناف';

  @override
  String get homeWidgetPharmacy => 'الصيدلية';

  @override
  String get homeWidgetPharmacyNone => 'مفيش جرعات';

  @override
  String homeWidgetPharmacyActive(Object count) {
    return '$count دوا';
  }

  @override
  String get homeWidgetPharmacyEmpty => 'ضيف دوا';

  @override
  String get homeWidgetShortages => 'النواقص';

  @override
  String homeWidgetShortagesCount(int count) {
    return '$count تتجاب';
  }

  @override
  String get homeWidgetShortagesEmpty => 'مفيش نواقص';

  @override
  String get placesOffersTitle => 'أماكني وعروضي';

  @override
  String get placesTabMine => 'أماكني';

  @override
  String get placesOutingsTurnOn => 'فعّل تسجيل خروجاتي';

  @override
  String get placesOutingsWaiting =>
      'شغال. أول ما تخرج وترجع البيت، خروجتك هتظهر هنا.';

  @override
  String get familyHeaderTitle => 'عيلتي';

  @override
  String get shellLanguageShort => 'ع';

  @override
  String get chefHomeTapHint =>
      'اضغط وأنا أقترحلك طبق من اللي عندك في المخزون.';

  @override
  String get chefFullRecipe => 'الشرح الكامل وأسرار الشيف';

  @override
  String get chefSecrets => 'أسرار الشيف';

  @override
  String get chefSourceLink => 'شوف الوصفة في مصدرها';

  @override
  String chefSourceHandle(Object handle) {
    return 'شوف الوصفة عند @$handle';
  }

  @override
  String get chefAsk => 'اسأل الشيف عن الوصفة دي';

  @override
  String chefAskPrefill(Object name) {
    return 'يا شيف، في وصفة $name: ';
  }

  @override
  String familyTitleOf(Object name) {
    return 'عيلة $name';
  }

  @override
  String familyMembersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count فرد',
      few: '$count أفراد',
      two: 'فردين',
      one: 'فرد واحد',
    );
    return '$_temp0';
  }

  @override
  String get familyActionInvite => 'دعوة';

  @override
  String get familyActionShare => 'مشاركة';

  @override
  String get familyActionSos => 'طوارئ';

  @override
  String get familyChatTools => 'أدوات الشات';

  @override
  String get familyChatQuickReplies => 'ردود سريعة';

  @override
  String get familyChatRequest => 'طلب مصروف';

  @override
  String get familyChatPoll => 'تصويت';

  @override
  String get familyChatTask => 'مهمة جديدة';

  @override
  String get familyChatGrocery => 'طلب بقالة';

  @override
  String get familyChatSos => 'نداء طوارئ';

  @override
  String get pulseTitle => 'نبض فلوسك';

  @override
  String pulseLastDays(num days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'آخر $days يوم',
      few: 'آخر $days أيام',
    );
    return '$_temp0';
  }

  @override
  String pulseLess(Object pct) {
    return 'أقل $pct٪ من الفترة اللي قبلها';
  }

  @override
  String pulseMore(Object pct) {
    return 'أكتر $pct٪ من الفترة اللي قبلها';
  }

  @override
  String get pulseDaily => 'متوسط اليوم';

  @override
  String get pulsePeak => 'أعلى يوم';

  @override
  String get pulseTop => 'أكبر بند';

  @override
  String pulseAskPrompt(Object category) {
    return 'حلل صرفي على $category';
  }

  @override
  String get brainReportWaits => 'سجل 3 مصاريف وتقرير زاد الكامل يجهز';

  @override
  String get profileLanguageSubtitle => 'عربي أو English أو Türkçe';

  @override
  String get profileCompanionTitle => 'رفيق زاد';

  @override
  String get profileCompanionSubtitle => 'زادو، هدومه وألعابه ولفله';

  @override
  String get profilePremiumTitle => 'زاد بريميوم';

  @override
  String get profilePremiumSubtitle => 'اشتراكك ومميزاتك ورصيدك';

  @override
  String get tourOpen => 'جولة في زاد';

  @override
  String get profileTourSubtitle => 'لفّة سريعة على كل حتة في التطبيق';

  @override
  String get tourNext => 'التالي';

  @override
  String get tourSkip => 'تخطي';

  @override
  String get tourDone => 'يلا نبدأ';

  @override
  String tourStepOf(Object step, Object total) {
    return '$step من $total';
  }

  @override
  String get tourWelcomeTitle => 'أهلاً بيك في زاد';

  @override
  String get tourWelcomeBody => 'في نص دقيقة هنوريك كل حاجة فين.';

  @override
  String get tourHomeTitle => 'الرئيسية';

  @override
  String get tourHomeBody => 'فلوسك المتاحة، وأهم اللي محتاج يتعمل النهارده.';

  @override
  String get tourMoneyTitle => 'فلوسي';

  @override
  String get tourMoneyBody =>
      'ميزانيتك ومصاريفك والتزاماتك الشهرية، من القائمة دي.';

  @override
  String get tourMicTitle => 'كلّم زاد';

  @override
  String get tourMicBody =>
      'قول «سجل ٥٠ جنيه قهوة» أو اسأل أي سؤال، وزاد يرد عليك.';

  @override
  String get tourCameraTitle => 'صوّر الفاتورة';

  @override
  String get tourCameraBody =>
      'صوّر إيصال، وزاد يسجله في مصاريفك ويضيف الحاجات للمخزن.';

  @override
  String get tourHouseTitle => 'بيتي';

  @override
  String get tourHouseBody => 'المخزن والنواقص والصيدلية ووصفات الشيف.';

  @override
  String get tourMoreTitle => 'المزيد';

  @override
  String get tourMoreBody => 'عقل زاد وحسابك وكل المزايا.';

  @override
  String get tourFamilyTitle => 'عيلتي';

  @override
  String get tourFamilyBody =>
      'أفراد العيلة والمصروف المشترك والمهام في مكان واحد.';

  @override
  String get homeQuickRecipes => 'نطبخ إيه؟';

  @override
  String get homeQuickOffers => 'عروض اليوم';

  @override
  String get tourBellTitle => 'الإشعارات';

  @override
  String get tourBellBody => 'كل تنبيهات زاد وتذكيراته في مكان واحد.';

  @override
  String get shoppingBasketEmpty => 'السلة فاضية — ضيف اللي ناقصك';

  @override
  String get rewardVoiceOne => 'سؤال صوتي';

  @override
  String rewardVoiceMany(String n) {
    return '$n أسئلة صوتية';
  }

  @override
  String get rewardImageOne => 'صورة';

  @override
  String rewardImageMany(String n) {
    return '$n صور';
  }

  @override
  String get messagesOne => 'رسالة';

  @override
  String get messagesTwo => 'رسالتين';

  @override
  String messagesFew(String n) {
    return '$n رسايل';
  }

  @override
  String messagesMany(String n) {
    return '$n رسالة';
  }

  @override
  String get quotaKindMessages => 'رسايل';

  @override
  String get quotaKindVoice => 'أسئلة صوتية';

  @override
  String get quotaKindImages => 'صور';

  @override
  String quotaOfTotal(String left, String total) {
    return '$left من $total';
  }

  @override
  String get quotaScanFromImages => 'صورة من رصيد الصور';

  @override
  String get tickerLoading => 'جاري جلب الأسعار...';

  @override
  String get tickerError => 'تعذر جلب الأسعار الحية الآن — جرب تاني';

  @override
  String get tickerEmpty => 'لسه مفيش أسعار حية لبلدك — اضغط للتحديث';

  @override
  String get tickerRefresh => 'تحديث الأسعار';

  @override
  String get tickerContribute => 'ساهم بسعر';

  @override
  String get householdTitle => 'البيت';

  @override
  String get householdPrices => 'الأسعار';

  @override
  String get householdFamily => 'العيلة';

  @override
  String get householdPantry => 'المخزن';

  @override
  String get householdShopping => 'نواقص وتسوق';

  @override
  String get householdPharmacy => 'الصيدلية';

  @override
  String get householdRecipes => 'وصفات';

  @override
  String get notifTitle => 'الإشعارات';

  @override
  String notifUnread(int count) {
    return '$count غير مقروء';
  }

  @override
  String get notifReadAloud => 'قراءة التنبيهات صوتيًا';

  @override
  String get notifEmptyTitle => 'لا توجد إشعارات حالياً.';

  @override
  String get notifEmptyBody => 'هنعلمك أول ما يحصل حاجة تستاهل انتباهك';

  @override
  String get notifBankSection => 'عمليات بنكية بانتظارك';

  @override
  String get notifInsightsSection => 'تنبيهات ذكاء زاد';

  @override
  String get notifBrainSection => 'تنبيهات عقل زاد';

  @override
  String get notifAppSection => 'إشعارات التطبيق';

  @override
  String get notifNotImportant => 'مش مهم';

  @override
  String get notifWrongNumber => 'الرقم غلط';

  @override
  String get notifAlreadyKnew => 'عرفت خلاص';

  @override
  String notifOnAmazon(String name) {
    return '$name على أمازون';
  }

  @override
  String get notifBell => 'التنبيهات';

  @override
  String notifBellUnread(int count) {
    return 'التنبيهات — $count مش مقروء';
  }

  @override
  String get shopNoReach => 'مقدرتش أوصل لزاد دلوقتي. جرّب تاني.';

  @override
  String get shopAddHint => 'محتاج تشتري إيه؟';

  @override
  String get shopAddTooltip => 'ضيف';

  @override
  String get shopAddProduct => 'إضافة منتج للقائمة';

  @override
  String get shopSmartFill => 'تعبئة ذكية';

  @override
  String get shopWhatsApp => 'واتساب';

  @override
  String get shopPriorityHigh => 'حرج';

  @override
  String get shopPriorityMedium => 'متوسط';

  @override
  String get shopPriorityLow => 'منخفض';

  @override
  String get shopEmptyTitle => 'مفيش ناقص دلوقتي';

  @override
  String get shopEmptyBody =>
      'ضيف اللي ناقصك في قايمة التسوق وهيظهر هنا بصورته';

  @override
  String get shopFilterEmptyTitle => 'لا توجد عناصر بهذا التصنيف';

  @override
  String get shopFilterEmptyBody => 'جرّب أولوية تانية.';

  @override
  String get shopBought => 'اتشترى';

  @override
  String get shopBasketTitle => 'سلة زاد الذكية';

  @override
  String shopBasketPartial(int priced, int lines) {
    return 'تقدير لـ $priced من $lines صنف — «تعبئة ذكية» تقدّر الباقي';
  }

  @override
  String get shopBudgetLeftUnknown => 'الميزانية المتبقية: —';

  @override
  String shopBudgetLeft(String amount) {
    return 'الميزانية المتبقية: $amount';
  }

  @override
  String shopBudgetPct(int pct) {
    return '$pct% من الميزانية';
  }

  @override
  String get shopOverBudget => 'هذه القائمة تتجاوز الميزانية المتبقية!';

  @override
  String get shopMayNeed => 'قد تحتاج أيضاً';

  @override
  String get shopAddToList => 'إضافة للقائمة';

  @override
  String shopStockLow(String qty) {
    return 'في البيت $qty بس';
  }

  @override
  String shopStockEnough(String qty) {
    return 'في البيت $qty — مش ناقص';
  }

  @override
  String shopRunsOutIn(int days) {
    return 'ينفد بعد $days أيام';
  }

  @override
  String shopBoughtItem(String name) {
    return 'تم شراء $name';
  }

  @override
  String shopRemoveGroupTitle(String name) {
    return 'تشيل $name من القائمة؟';
  }

  @override
  String shopRemoveGroupBody(int count) {
    return 'هيتشالوا $count سطور مع بعض.';
  }

  @override
  String get shopRemoveThem => 'شيلهم';

  @override
  String shopGroupKinds(String name, int count) {
    return '$name · $count أنواع';
  }

  @override
  String get shopHideKinds => 'اخفي الأنواع';

  @override
  String get shopShowKinds => 'وريني الأنواع';

  @override
  String get shopFieldName => 'اسم المنتج';

  @override
  String get shopFieldQty => 'الكمية';

  @override
  String get shopFieldPrice => 'السعر التقديري';

  @override
  String get shopFieldStore => 'المتجر (اختياري)';

  @override
  String get pantryEmptyTitle => 'المخزون فارغ';

  @override
  String get pantryEmptyBody => 'ابدأ بإضافة منتجات لتنظم مخزون منزلك';

  @override
  String get pantryScan => 'تصوير';

  @override
  String get pantrySearchEmptyTitle => 'لا توجد نتائج';

  @override
  String get pantrySearchEmptyBody => 'جرّب البحث بكلمة مختلفة';

  @override
  String get pantryAllOutTitle => 'كل اللي خلص على قايمة التسوق';

  @override
  String get pantryAllOutBody => 'اشطبه هناك لما تشتريه وهيرجع هنا';

  @override
  String get pantryScanTooltip => 'تصوير المخزون';

  @override
  String get pantryAddManual => 'إضافة يدوية';

  @override
  String pantryLowBanner(int count) {
    return 'نواقص المخزون ($count)';
  }

  @override
  String get pantryUnspecified => ' (غير محدد)';

  @override
  String get pantryToShopping => 'نزّلها في التسوق';

  @override
  String get pantryExpiringSoon => 'ينتهي قريباً';

  @override
  String get pantrySuggestRecipe => 'اقتراح وصفة';

  @override
  String get pantryExpired => 'منتهي الصلاحية';

  @override
  String pantryDaysLeft(String days) {
    return 'باقي $days يوم';
  }

  @override
  String get pantryLow => 'منخفض';

  @override
  String get pantryExpiredShort => 'منتهي';

  @override
  String pantryDays(int days) {
    return '$days يوم';
  }

  @override
  String get pantryUseOne => 'استهلاك واحدة';

  @override
  String get pantryAddOne => 'زيادة واحدة';

  @override
  String get pantryEditItem => 'تعديل الصنف';

  @override
  String get pantryOut => 'خلص';

  @override
  String pantryKinds(int count) {
    return '$count أنواع';
  }

  @override
  String get pantryShowKinds => 'اعرض الأنواع';

  @override
  String get pantryUsedOne => 'استهلكت واحدة';

  @override
  String get pantryIncreaseOne => 'زوّد واحدة';

  @override
  String pantryQty(String qty) {
    return 'الكمية: $qty';
  }

  @override
  String get pantryAdded => 'أُضيفت';

  @override
  String get pantryAddTitle => 'إضافة منتج جديد';

  @override
  String get pantryClose => 'إغلاق';

  @override
  String get pantryNameHint => 'مثلاً: حليب';

  @override
  String get pantryUnit => 'الوحدة';

  @override
  String get pantryCategory => 'القسم';

  @override
  String get pantryExpiryField => 'تاريخ الصلاحية (اختياري)';

  @override
  String get pantryOccasional => 'بشتريها على فترات';

  @override
  String get pantryOccasionalBody =>
      'مش هتتحسب ناقصة لما تخلص، ومش هفكّرك بيها';

  @override
  String get pantryExpiryPick => 'اختار التاريخ';

  @override
  String pantryExpiryEstimate(String date) {
    return 'تقديري: $date';
  }

  @override
  String get pantryExpiryEstimateNote =>
      'لو سبته كده هحفظ التاريخ التقديري، غيّره لو عارف التاريخ الحقيقي';

  @override
  String get pantryExpiryIn3Days => '٣ أيام';

  @override
  String get pantryExpiryInWeek => 'أسبوع';

  @override
  String get pantryExpiryInMonth => 'شهر';

  @override
  String get pantryExpiryClear => 'امسح التاريخ';

  @override
  String get notifNoneNew => 'مفيش تنبيهات جديدة';

  @override
  String get pantryFinish => 'خلص';

  @override
  String pantryFinishedSnack(String name) {
    return '$name خلص';
  }

  @override
  String get pantryUndo => 'تراجع';

  @override
  String get pantryDeleteItem => 'حذف الصنف';

  @override
  String get pantryStarterTitle => 'ضيف أساسيات بيتك بلمسة';

  @override
  String get pantryStarterBody =>
      'علّم على اللي عندك دلوقتي، وزاد يتابعه ويقولك قبل ما يخلص.';

  @override
  String pantryStarterAdd(int count) {
    return 'ضيف $count';
  }

  @override
  String get pantryStarterReceipt => 'أو صوّر فاتورة الشرا';

  @override
  String get introTitle => 'عرّفني بيك';

  @override
  String get introLead =>
      'خمس أسئلة وسؤال اختياري، عشان أكلمك صح وآخد بالي من اللي في رعايتك.';

  @override
  String get introNameQuestion => 'أناديك بإيه؟';

  @override
  String get introNameHint => 'اسمك أو اسم الدلع';

  @override
  String get introGenderQuestion => 'أكلمك بصيغة إيه؟';

  @override
  String get introGenderMale => 'راجل';

  @override
  String get introGenderFemale => 'ست';

  @override
  String get introRoleQuestion => 'إنت مين في البيت؟';

  @override
  String get introRoleFather => 'أب';

  @override
  String get introRoleMother => 'أم';

  @override
  String get introRoleHusband => 'زوج';

  @override
  String get introRoleWife => 'زوجة';

  @override
  String get introRoleSon => 'ابن';

  @override
  String get introRoleDaughter => 'بنت';

  @override
  String get introRoleSingle => 'عايش لوحدي';

  @override
  String get introRoleStudent => 'طالب';

  @override
  String get introRoleGrandparent => 'جد/جدة';

  @override
  String get introRoleOther => 'غير كده';

  @override
  String get introCaresQuestion => 'مين في رعايتك؟';

  @override
  String get introCaresHint => 'اختار كل اللي ينطبق.';

  @override
  String get introCaresChildren => 'أولادي';

  @override
  String get introCaresParents => 'أبويا أو أمي';

  @override
  String get introCaresSpouse => 'زوجي أو زوجتي';

  @override
  String get introCaresSiblings => 'إخواتي';

  @override
  String get introCaresGrandparents => 'جدي أو جدتي';

  @override
  String get introCaresNobody => 'محدش — مسؤول عن نفسي بس';

  @override
  String get introHouseholdQuestion => 'كام واحد عايش في البيت؟';

  @override
  String get introHouseholdHint => 'معاك إنت. عشان أحسب استهلاك البيت صح.';

  @override
  String get introHouseholdMany => '7 أو أكتر';

  @override
  String get introTraitsQuestion => 'إيه اللي بيوصف بيتك؟';

  @override
  String get introTraitsHint => 'اختياري. اختار اللي ينطبق، أو سيبه.';

  @override
  String get introTraitNewlywed => 'عرسان جداد';

  @override
  String get introTraitStudentAbroad => 'بدرس بعيد عن بلدي';

  @override
  String get introTraitSingleParent => 'بربي ولادي لوحدي';

  @override
  String get introTraitAlone => 'في البيت لوحدي';

  @override
  String get introPayDayQuestion => 'بتقبض يوم كام في الشهر؟';

  @override
  String get introPayDayHint => 'اختياري — عشان أحسب شهرك من يوم القبض.';

  @override
  String get introPayDayNone => 'مش ثابت / مش عايز أقول';

  @override
  String introPayDay(int day) {
    return 'يوم $day';
  }

  @override
  String get introSave => 'يلا بينا';

  @override
  String get introSaveFailed => 'مقدرتش أحفظ — اتأكد من النت وجرّب تاني.';

  @override
  String get firstStepsTitle => 'أول خطوة';

  @override
  String get firstStepsLead =>
      'تلات خطوات في دقيقتين، وزاد يبدأ يشتغل معاك من النهارده.';

  @override
  String get firstStepsSpendTitle => 'سجّل أول مصروف';

  @override
  String get firstStepsSpendBody =>
      'أي حاجة صرفتها النهارده — قهوة، مواصلات، عيش. من هنا زاد بيبدأ يفهم شهرك.';

  @override
  String get firstStepsSpendDone => 'اتسجل ✓';

  @override
  String get firstStepsSpendAction => 'سجّل مصروف';

  @override
  String get firstStepsAlertsTitle => 'فعّل الإشعارات';

  @override
  String get firstStepsAlertsBody =>
      'عشان أقولك لما الميزانية تقرب تخلص، وتوصلك مواعيد الدوا والفواتير في وقتها.';

  @override
  String get firstStepsAlertsDone => 'متفعّلة ✓';

  @override
  String get firstStepsAlertsAction => 'فعّل';

  @override
  String get firstStepsTelegramTitle => 'اربط بوت تليجرام';

  @override
  String get firstStepsTelegramBody =>
      'من غيره التذكيرات وسؤال «اقفل يومك» مش هتوصلك وانت برّه التطبيق.';

  @override
  String get firstStepsGo => 'يلا على زاد';

  @override
  String get firstStepsLater => 'كمّل بعدين — افتح زاد';

  @override
  String get petLinesHungry =>
      'بطني بتصوصو… تأكّلني؟\nجعان أوي. حاجة صغيرة بس\nشامم ريحة أكل؟ لأ ده أنا اللي جعان';

  @override
  String get petLinesThirsty =>
      'عطشان… شوية مية؟\nريقي ناشف. اسقيني\nكوباية مية واحدة وأبقى زي الفل';

  @override
  String get petLinesSleepy =>
      'نعسان… تصبح على خير\nهاااه. نكمّل بكرة؟\nعيني بتقفل لوحدها…';

  @override
  String petLinesSad(String name) {
    return 'وحشتني… ونسيت أكلي وميتي\n$name زعلان شوية… تعالى نقعد سوا';
  }

  @override
  String get petLinesHappy => 'أنا مبسوط معاك\nشكراً إنك فاكرني\nإنت أحلى صاحب';

  @override
  String get petFirstMicHint =>
      'جرّب تقولي: «ضيف مصروف ٥٠ جنيه»\nاضغط هنا وكلّمني';

  @override
  String get petLinesIdleLogged =>
      'يومك عامل إيه؟\nأنا هنا لو احتجتني\nسجّلت النهارده — برافو عليك';

  @override
  String get petLinesIdleNotLogged =>
      'سجّلت مصروفاتك النهارده؟\nمصروف واحد بس وأفرح بيك';

  @override
  String get petLinesFed => 'يمّ يمّ!\nتسلم إيدك\nأحلى أكلة';

  @override
  String get petLinesFull => 'شبعان خلاص\nمش قادر آكل تاني';

  @override
  String get petLinesWatered => 'آآه انتعشت!\nكده أحسن بكتير';

  @override
  String get petLinesNotThirsty => 'مش عايز مية دلوقتي\nشربت كفاية';

  @override
  String get petLinesPetted => 'هيهي بتزغزغني\nكمان! كمان!\nبحبك';

  @override
  String get cookDone => 'طبختها';

  @override
  String get cookSheetTitle => 'اخصم اللي استخدمته من البيت';

  @override
  String get cookSheetHint =>
      'دي الكميات اللي أتوقعها — عدّلها لو استخدمت أكتر أو أقل.';

  @override
  String cookConfirm(int count) {
    return 'اخصم $count';
  }

  @override
  String get cookNothing => 'مالقيتش مكونات الوصفة دي في بيتك.';

  @override
  String cookDoneSnack(int count) {
    return 'خصمت $count من البيت';
  }

  @override
  String get cookLess => 'أقل';

  @override
  String get cookMore => 'أكتر';

  @override
  String get profileRegionTitle => 'منطقتك';

  @override
  String get profileRegionHijazi => 'حجازي';

  @override
  String get profileRegionNajdi => 'نجدي';

  @override
  String get profileRegionEast => 'شرقي';

  @override
  String get profileRegionSouth => 'جنوبي';

  @override
  String get profileRegionGeneral => 'عام';

  @override
  String get pantryCatAll => 'الكل';

  @override
  String get pantryCatGrocery => 'البقالة';

  @override
  String get pantryCatVegetables => 'الخضار';

  @override
  String get pantryCatFruit => 'الفواكه';

  @override
  String get pantryCatMeat => 'اللحوم';

  @override
  String get pantryCatDairy => 'الألبان';

  @override
  String get pantryCatDrinks => 'المشروبات';

  @override
  String get pantryCatCare => 'العناية';

  @override
  String get pantryCatOther => 'أخرى';

  @override
  String get pantryUnitPiece => 'حبة';

  @override
  String get pantryUnitKilo => 'كجم';

  @override
  String get pantryUnitGram => 'جرام';

  @override
  String get pantryUnitLitre => 'لتر';

  @override
  String get pantryUnitCan => 'علبة';

  @override
  String get pantryUnitBag => 'كيس';

  @override
  String get pantryUnitBottle => 'قرشة';

  @override
  String get pantryUnitCrate => 'صندوق';

  @override
  String get shopShareHeader => 'قائمة تسوق زاد:';

  @override
  String shopShareTotal(String total, String currency) {
    return 'الإجمالي: $total $currency';
  }

  @override
  String shopShareEstimate(int priced, int all) {
    return '(تقدير لـ $priced من $all صنف)';
  }

  @override
  String get agentToolSetAppSetting => 'تغيير إعداد';

  @override
  String get agentToolDeleteMemory => 'نسيان ملاحظة';

  @override
  String get agentToolRestoreDeleted => 'رجّع حاجة اتمسحت';

  @override
  String get agentToolMarkSubscriptionPaid => 'دفع اشتراك';

  @override
  String get agentToolAddShortages => 'النواقص للقايمة';

  @override
  String get agentToolSnoozeDose => 'تأجيل جرعة';

  @override
  String get agentToolReportPrice => 'بلاغ سعر';

  @override
  String get agentToolClearPlaceVisits => 'مسح الأماكن';

  @override
  String get agentToolRateRecipe => 'رأيك في وصفة';

  @override
  String get agentToolDismissInsight => 'قفل تنبيه';

  @override
  String get rewardsCardTitle => 'مكافآت زاد';

  @override
  String get rewardsCardBody =>
      'شوف إعلان وخد رسايل زيادة، أو اشترك وارتاح من الإعلانات.';

  @override
  String get rewardsSubscribe => 'اشترك في زاد بريميوم';

  @override
  String get rewardsTelegram => 'بوت زاد على تليجرام';

  @override
  String get profileTelegramSubtitle => 'اربط حسابك وخلّي التذكيرات توصلك';

  @override
  String get profileExportTitle => 'تصدير بياناتي';

  @override
  String get profileExportSubtitle => 'نسخة من كل اللي زاد عارفه عنك';

  @override
  String get profileExportFailed => 'معرفناش نجهز الملف، جرّب تاني';

  @override
  String get profileExportSubject => 'بياناتي من زاد';

  @override
  String get homeCareRenewsToday => 'بيتجدد النهارده';

  @override
  String get homeCareRenewsTomorrow => 'بيتجدد بكرة';

  @override
  String homeCareRenewsInDays(Object days) {
    return 'بيتجدد بعد $days يوم';
  }

  @override
  String homeCareDoseAt(Object time) {
    return 'الجرعة $time';
  }

  @override
  String get homeCareDoseNow => 'جرعتها دلوقتي';

  @override
  String get introSayPantry => 'التلاجة دي بتاعتي!';

  @override
  String get introSayFamily => 'البيت كله في إيد واحدة';

  @override
  String get introSayAssistant => 'بتعلّم منك كل يوم';

  @override
  String get introSayBudget => 'ونوفّر سوا';

  @override
  String get authZadoWatching => 'زادو بيبص على اللي بتكتبه… إلا كلمة السر.';

  @override
  String get authZadoNotLooking => 'مش باصص، والله';

  @override
  String authZadoHello(String name) {
    return 'أهلاً يا $name!';
  }

  @override
  String get consentTitle => 'قبل ما نبدأ، ده اتفاقنا';

  @override
  String consentVersionLine(String terms, String updated) {
    return 'الشروط $terms وسياسة الخصوصية ٤٫٠ · $updated';
  }

  @override
  String get consentPoint1Lead => 'بنحفظ اللي بتدخّله بس.';

  @override
  String get consentPoint1Body =>
      'حسابك وفلوسك ومخزونك وأدويتك ومواعيدك ورسايل العيلة، عشان زاد يساعدك بيهم.';

  @override
  String get consentPoint2Lead => 'كل إذن بموافقتك.';

  @override
  String get consentPoint2Body =>
      'إشعارات البنك والموقع والكاميرا والمايك، كل واحد بيتطلب لما تستخدم الميزة، وتقدر تقفله في أي وقت.';

  @override
  String get consentPoint3Lead => 'مابنبيعش بياناتك لحد.';

  @override
  String get consentPoint3Body =>
      'ومابنقراش كلمات سر البنك ولا أرقام الكروت ولا أكواد OTP.';

  @override
  String get consentPointAiLead => 'كلامك بيتبعت لذكاء اصطناعي من شركات تانية.';

  @override
  String get consentPointAiBody =>
      'عشان زاد يفهمك ويرد عليك، اللي بتكتبه أو بتقوله ورسايل البنك وفواتيرك بتتبعت لمزودي ذكاء اصطناعي خارجيين (زي Google و Groq) يعالجوها، وبس.';

  @override
  String get consentPoint4Lead => 'الذكاء الاصطناعي بيساعد، وممكن يغلط.';

  @override
  String get consentPoint4Body =>
      'راجع الأرقام قبل أي قرار؛ زاد مش بنك ولا مستشار مالي.';

  @override
  String get consentPoint5Lead => 'الخطة المجانية فيها إعلانات';

  @override
  String get consentPoint5Body =>
      ' من Google. حسابات الأطفال مفيهاش إعلانات خالص.';

  @override
  String get consentPoint6Lead => 'بياناتك ملكك.';

  @override
  String get consentPoint6Body =>
      'تصدّرها في أي وقت، أو تمسح حسابك، والمسح بيتم بعد ١٤ يوم تقدر ترجع فيهم.';

  @override
  String get consentPoint7Lead => 'زاد للكبار من ١٨ سنة.';

  @override
  String get consentPoint7Body => 'الأطفال بيدخلوا كأفراد في عيلة وليّ أمرهم.';

  @override
  String get consentLegalToggle => 'النص القانوني الكامل (بالإنجليزي)';

  @override
  String get consentPrivacyLink => 'سياسة الخصوصية';

  @override
  String get consentTermsLink => 'شروط الاستخدام';

  @override
  String get consentTermsVersion => '٢٫٢';

  @override
  String get consentTermsUpdated => 'نوفمبر ٢٠٢٦';

  @override
  String get worldLabelBrain => 'عقل زاد';

  @override
  String get worldLabelChef => 'شيف زاد';

  @override
  String get worldLabelInv => 'المخزون';

  @override
  String get worldLabelShop => 'التسوق';

  @override
  String get worldLabelTx => 'المعاملات';

  @override
  String get worldLabelBudget => 'الميزانية';

  @override
  String get worldLabelStmt => 'كشف الحساب';

  @override
  String get worldLabelSubs => 'الاشتراكات';

  @override
  String get worldLabelPh => 'الصيدلية';

  @override
  String get worldLabelAppt => 'المواعيد';

  @override
  String get worldLabelMaint => 'الصيانة';

  @override
  String get worldLabelDocs => 'المستندات';

  @override
  String get worldLabelPlaces => 'أماكني';

  @override
  String get worldLabelComp => 'رفيق زاد';

  @override
  String get worldLabelChat => 'الشات';

  @override
  String get worldLabelNotif => 'الإشعارات';

  @override
  String get worldLabelProfile => 'حسابي';

  @override
  String get worldLabelPrem => 'بريميوم';

  @override
  String get worldLabelTas => 'بستان التسبيح';

  @override
  String get worldLabelGames => 'ألعاب زادو';

  @override
  String get worldLabelPrices => 'أسعار النهارده';

  @override
  String get worldLabelOffers => 'عروضي';

  @override
  String get worldLabelAch => 'إنجازاتي';

  @override
  String get worldLinksTitle => 'متصلة بـ';

  @override
  String get worldLinksHint => 'اللي بيحصل هنا بيأثر في:';

  @override
  String get worldBack => 'رجوع';

  @override
  String pantryWorldEyebrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صنف',
      few: '$count أصناف',
      two: 'صنفين',
      one: 'صنف واحد',
      zero: 'لسه مفيش أصناف',
    );
    return '$_temp0';
  }

  @override
  String pantryWorldState(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حاجة قربت تخلص',
      few: '$count حاجات قربت تخلص',
      two: 'حاجتين قربوا يخلصوا',
      one: 'حاجة واحدة قربت تخلص',
      zero: 'مفيش حاجة قربت تخلص',
    );
    return '$_temp0';
  }

  @override
  String pantryLegendLow(int count) {
    return '$count قربت تخلص';
  }

  @override
  String pantryLegendExpiring(int count) {
    return '$count هتبوظ قريب';
  }

  @override
  String pantryLegendOk(int count) {
    return '$count تمام';
  }

  @override
  String get brainWorldState => 'متصل ويتعلم';

  @override
  String brainWorldEyebrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر متصل',
      zero: 'لسه مفيش عناصر',
    );
    return '$_temp0';
  }

  @override
  String get brainFilterAll => 'الكل';

  @override
  String get brainFilterLabel => 'فلتر المجالات';

  @override
  String get brainNetworkEmptyTitle => 'زاد لسه بيتعلم عنك';

  @override
  String get brainNetworkEmptyMessage =>
      'سجّل مصاريفك أو ضيف مخزون وأدوية، وهتلاقي الشبكة بتكبر هنا.';

  @override
  String get brainCardsTitle => 'جوه عقل زاد';

  @override
  String get brainCardStaffTitle => 'فريق زاد';

  @override
  String get brainCardStaffBody =>
      'اللي الموظفين لاحظوه في جولة الصبح على بيتك وفلوسك وعيلتك';

  @override
  String get brainCardMemoryTitle => 'زاد عارف عني إيه';

  @override
  String get brainCardMemoryBody =>
      'اللي زاد فاكره عنك وبيكلمك على أساسه — صحّحه أو خلّيه ينساه';

  @override
  String get brainCardGraphTitle => 'شبكة زاد';

  @override
  String get brainCardGraphBody =>
      'الناس والأماكن والحاجات اللي زاد عارفها ومترابطة إزاي — وصدّرها لأوبسيديان';

  @override
  String get brainCardMapTitle => 'خريطة زاد';

  @override
  String get brainCardMapBody =>
      'إزاي ميزانيتك واشتراكاتك وبيتك متصلين ببعض — بملء الشاشة';

  @override
  String get brainCardLogTitle => 'سجل تعديلات زاد';

  @override
  String get brainCardLogBody =>
      'كل حاجة زاد سجّلها أو عدّلها لك، وترجع فيها لو غلط';

  @override
  String get brainCardHealthTitle => 'صحة عقل زاد';

  @override
  String get brainCardHealthBody =>
      'زاد شغال في الخلفية ولا واقف — ولو واقف، ليه';

  @override
  String brainTelemetryLinks(int active, int total) {
    return 'الروابط: $active/$total';
  }

  @override
  String get brainTelemetryDecisions => 'قرارات النهارده';

  @override
  String get brainTelemetryGauge => 'مؤشر الثبات';

  @override
  String get brainTelemetryStable => 'مستقر';

  @override
  String get brainTelemetryAlert => 'تنبيه';

  @override
  String get zadStatusTitle => 'حالة زاد';

  @override
  String get zadStatusAllGood => 'زاد شغال وبيتابع';

  @override
  String get zadStatusNeedsFix => 'في حاجة واقفة ومحتاجة منك خطوة';

  @override
  String zadStatusAllButOne(String what) {
    return 'كله شغال ما عدا: $what';
  }

  @override
  String get zadStatusWorking => 'شغال';

  @override
  String get zadStatusStopped => 'واقف';

  @override
  String get zadStatusMaybe => 'ممكن يقف';

  @override
  String get zadStatusBank => 'قراءة رسائل البنك';

  @override
  String get zadStatusBankOk => 'زاد بيقرا رسائل البنك ويسجّلها.';

  @override
  String get zadStatusBankOff =>
      'قراءة رسائل البنك متوقفة. شغّلها عشان رصيدك ومصاريفك تتحدّث لوحدها.';

  @override
  String get zadStatusBankStalled =>
      'الخدمة مابقتش بتشوف إشعارات من فترة. لو هي مفعّلة: اطفيها وشغّلها تاني من الصفحة اللي هتفتح.';

  @override
  String get zadStatusBankSilent =>
      'مفعّلة، بس لسه ماجاتش ولا رسالة. لو مستني رسالة من البنك ومجتش: اطفيها وشغّلها تاني.';

  @override
  String get zadStatusNotifications => 'الإشعارات';

  @override
  String get zadStatusNotificationsOk =>
      'تنبيهات الجرعات والفواتير والميزانية بتوصلك.';

  @override
  String get zadStatusNotificationsOff =>
      'الإشعارات مقفولة، فتنبيهات الجرعات والفواتير مش هتوصلك.';

  @override
  String get zadStatusLocation => 'الموقع';

  @override
  String get zadStatusLocationOk =>
      'الموقع شغال، والعروض والمحلات القريبة بتتحسب من مكانك.';

  @override
  String get zadStatusLocationServiceOff =>
      'الموقع مقفول في الموبايل، فالقراءات مش هتبقى من مكانك الحقيقي.';

  @override
  String get zadStatusLocationDenied =>
      'زاد مش مسموحله يعرف مكانك، فالعروض والمحلات القريبة مش هتشتغل.';

  @override
  String get zadStatusBackground => 'الموقع طول الوقت';

  @override
  String get zadStatusBackgroundOk =>
      'تنبيهات الطريق شغالة حتى والتطبيق مقفول.';

  @override
  String get zadStatusBackgroundOff =>
      'من غير «طول الوقت» تنبيهات الطريق مش هتشتغل والتطبيق مقفول.';

  @override
  String get zadStatusBattery => 'توفير البطارية';

  @override
  String get zadStatusBatteryOk => 'الموبايل مش بيقيّد زاد في الخلفية.';

  @override
  String get zadStatusBatteryWarn =>
      'الموبايل ممكن يوقف زاد في الخلفية. اختار «بدون قيود» عشان القراءة ماتقطعش.';

  @override
  String get zadStatusFixOpenSettings => 'افتح الإعدادات';

  @override
  String get zadStatusFixAllow => 'اسمح';

  @override
  String get zadStatusFixLocationOn => 'شغّل الموقع';

  @override
  String get zadStatusFixBattery => 'فكّ القيود';

  @override
  String get zadStatusFixPaste => 'شارك الرسالة أو الصقها هنا';

  @override
  String get pasteMessageTitle => 'الصق رسالة البنك';

  @override
  String get pasteMessageBody =>
      'انسخ رسالة البنك أو الفاتورة والصقها هنا، أو شاركها لزاد من الرسايل. زاد هيسألك قبل ما يسجل أي حاجة.';

  @override
  String get pasteMessageHint => 'الصق الرسالة هنا';

  @override
  String get pasteMessageSend => 'ابعت لزاد';

  @override
  String get pasteMessageSent => 'وصلت لزاد — هيسألك قبل ما يسجل أي حاجة';

  @override
  String get pasteMessageFailed => 'ما اتبعتتش — جرّب تاني';

  @override
  String get rescueBankTitle => 'قراءة رسائل البنك وقفت';

  @override
  String get rescueBankBody =>
      'الموبايل قفل زاد في الخلفية، فالدفعات الجديدة مابتتسجلش. فعّل الوصول للإشعارات وفكّ قيود البطارية.';

  @override
  String get rescueLocationTitle => 'الموقع اتقفل عن زاد';

  @override
  String get rescueLocationBody =>
      'من غير الموقع تنبيهات المحلات والمناطق مابتشتغلش. اسمح بيه تاني.';

  @override
  String get rescueOpenListener => 'الوصول للإشعارات';

  @override
  String get rescueBattery => 'قيود البطارية';

  @override
  String get rescueAutostart => 'التشغيل التلقائي';

  @override
  String get gamesHubButton => 'ألعاب زادو';

  @override
  String get gamesHubTitle => 'ألعاب زادو';

  @override
  String get gamesBackTooltip => 'رجوع';

  @override
  String get gamesHubIntro => 'العب، كمّل السلسلة، اكسب بذور';

  @override
  String gamesHubToday(int target, String game) {
    return 'تحدي النهارده: $target نقطة في «$game»';
  }

  @override
  String gamesHubWeekly(int days, int goal) {
    return 'صندوق الأسبوع: $days من $goal أيام ورا بعض';
  }

  @override
  String gamesHubStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أيام ورا بعض',
      one: 'يوم واحد',
      zero: 'ابدأ سلسلتك النهارده',
    );
    return '$_temp0';
  }

  @override
  String gamesHubBest(int score) {
    return 'أحسن نتيجة: $score';
  }

  @override
  String get gamesHubNotPlayed => 'لسه ما لعبتش';

  @override
  String get gamesHubPlay => 'العب';

  @override
  String get gamesHubChallengeDone => 'تحدي النهارده خلص';

  @override
  String get gameNameBall => 'اصطاد الكورة';

  @override
  String get gameNameRun => 'نطّة زادو';

  @override
  String get gameNameSort => 'زادو بيرتّب';

  @override
  String get gameNameStar => 'اصطاد النجوم';

  @override
  String get gameBlurbBall => 'كورة بتهرب، اصطادها بسرعة وكوّن كومبو';

  @override
  String get gameBlurbRun => 'انط فوق الصناديق وخد البذور والسرعة بتزيد';

  @override
  String get gameBlurbSort => 'ادمج البذور المتشابهة، ولغز جديد كل يوم';

  @override
  String get gameBlurbStar => 'حرّك زادو وامسك النجوم قبل ما تقع';

  @override
  String gameBest(int score) {
    return 'أحسن نتيجة: $score';
  }

  @override
  String get gameNewBest => 'رقم قياسي جديد!';

  @override
  String get gameEndTitle => 'خلصت الجولة';

  @override
  String gameEndScore(int score) {
    return '$score نقطة';
  }

  @override
  String gameChallenge(int target) {
    return 'تحدي النهارده: اوصل $target نقطة';
  }

  @override
  String gameChallengeProgress(int done, int target) {
    return '$done من $target';
  }

  @override
  String get gameChallengeDone => 'خلصت التحدي النهارده، برافو!';

  @override
  String gameSeedsGranted(int count) {
    return '+$count بذور';
  }

  @override
  String gameSeedsLeft(int count) {
    return 'باقي $count بذور النهارده';
  }

  @override
  String get gameSeedsCapped => 'وصلت للحد اليومي للبذور';

  @override
  String get gameDouble => 'ضاعف البذور';

  @override
  String get gameDoubleHint => 'بإعلان قصير';

  @override
  String get gameContinue => 'كمّل من مكانك';

  @override
  String get gameContinueHint => 'بإعلان قصير، مرة واحدة في الجولة';

  @override
  String get gameAdUnavailable => 'مفيش إعلان متاح دلوقتي';

  @override
  String get gameAdDismissed =>
      'الإعلان اتقفل قبل ما يخلص — اتفرج للآخر عشان البذور تتضاعف';

  @override
  String get gameAdFailed => 'الإعلان ماتحمّلش. جرّب كمان شوية';

  @override
  String get gameAgain => 'جولة تانية';

  @override
  String get gameDone => 'خلصت';

  @override
  String get gamePaused => 'اللعبة واقفة';

  @override
  String get gameResume => 'كمّل';

  @override
  String gameScoreSemantics(int score) {
    return 'النقط $score';
  }

  @override
  String gameCombo(int n) {
    return 'كومبو ×$n';
  }

  @override
  String gameLevel(int n) {
    return 'مستوى $n';
  }

  @override
  String gameLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محاولات',
      one: 'محاولة واحدة',
      zero: 'مفيش محاولات',
    );
    return '$_temp0';
  }

  @override
  String runGameTitle(String name) {
    return 'نطّة $name';
  }

  @override
  String runGameHint(String name) {
    return 'المس الشاشة عشان $name ينط';
  }

  @override
  String runGameHit(String name) {
    return '$name خبط!';
  }

  @override
  String runGameSeedsSemantics(int count) {
    return 'بذور $count';
  }

  @override
  String get sortGameTitle => 'زادو بيرتّب';

  @override
  String get sortGameHint =>
      'اسحب في أي اتجاه أو استخدم الأسهم، وادمج البذور المتشابهة';

  @override
  String get sortGameDaily => 'لغز النهارده';

  @override
  String get sortGameStuck => 'مفيش حركات تانية';

  @override
  String get sortGameLeft => 'يسار';

  @override
  String get sortGameRight => 'يمين';

  @override
  String get sortGameUp => 'فوق';

  @override
  String get sortGameDown => 'تحت';

  @override
  String sortGameTile(int value) {
    return 'بذرة بمستوى $value';
  }

  @override
  String sortGameStage(int stage) {
    return 'مرحلة $stage';
  }

  @override
  String get starGameTitle => 'اصطاد النجوم';

  @override
  String starGameHint(String name) {
    return 'اسحب $name يمين وشمال عشان يمسك النجوم';
  }

  @override
  String get starGameOver => 'النجوم خلصت منك';

  @override
  String shopWorldEyebrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حاجة ناقصة',
      few: '$count حاجات ناقصة',
      two: 'حاجتين ناقصين',
      one: 'حاجة واحدة ناقصة',
      zero: 'مفيش حاجة ناقصة',
    );
    return '$_temp0';
  }

  @override
  String shopWorldStores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'من $count محل',
      few: 'من $count محلات',
      two: 'من محلين',
      one: 'من محل واحد',
    );
    return '$_temp0';
  }

  @override
  String get shopWorldAnyStore => 'من أي محل';

  @override
  String get shopWorldDone => 'القايمة فاضية';

  @override
  String get shopGroupAnyStore => 'أي محل';

  @override
  String shopPantryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'في المخزن $count صنف',
      few: 'في المخزن $count أصناف',
      two: 'في المخزن صنفين',
      one: 'في المخزن صنف واحد',
      zero: 'المخزن فاضي',
    );
    return '$_temp0';
  }

  @override
  String apptWorldToday(String weekday) {
    return 'النهارده $weekday';
  }

  @override
  String apptWorldNext(String title, String when) {
    return '$title $when';
  }

  @override
  String get apptWorldNone => 'مفيش مواعيد جاية';

  @override
  String get apptNextLabel => 'الميعاد الجاي';

  @override
  String get apptInNow => 'دلوقتي';

  @override
  String apptInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بعد $count دقيقة',
      few: 'بعد $count دقايق',
      two: 'بعد دقيقتين',
      one: 'بعد دقيقة',
    );
    return '$_temp0';
  }

  @override
  String apptInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بعد $count ساعة',
      few: 'بعد $count ساعات',
      two: 'بعد ساعتين',
      one: 'بعد ساعة',
    );
    return '$_temp0';
  }

  @override
  String apptInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بعد $count يوم',
      few: 'بعد $count أيام',
      two: 'بعد يومين',
      one: 'بعد يوم',
    );
    return '$_temp0';
  }

  @override
  String phEyebrowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دواء',
      few: '$count أدوية',
      two: 'دواءين',
      one: 'دوا واحد',
    );
    return '$_temp0';
  }

  @override
  String get phFamilyEyebrow => 'صيدلية العيلة';

  @override
  String phMemberState(String name) {
    return 'جدول $name';
  }

  @override
  String get phNoDosesToday => 'مفيش جرعات النهارده';

  @override
  String phDoseDueNow(String name) {
    return 'جرعة $name وقتها دلوقتي';
  }

  @override
  String phNextDose(String when) {
    return 'الجرعة الجاية $when';
  }

  @override
  String phDoseMissedLine(String name) {
    return 'فاتتك جرعة $name';
  }

  @override
  String get phDosesDone => 'خلصت جرعات النهارده';

  @override
  String get phPeriodMorning => 'الصبح';

  @override
  String get phPeriodNoon => 'الضهر';

  @override
  String get phPeriodAfternoon => 'العصر';

  @override
  String get phPeriodNight => 'بالليل';

  @override
  String phClockWords(String hour, String minutes, String period) {
    return '$hour$minutes $period';
  }

  @override
  String get phDoseTaken => 'اتاخدت';

  @override
  String get phDoseDue => 'وقتها دلوقتي';

  @override
  String get phDoseMissed => 'فاتت';

  @override
  String get phDoseUpcoming => 'جاية';

  @override
  String get phDoseSnoozed => 'اتأجلت شوية';

  @override
  String get phDosePassed => 'الميعاد عدّى';

  @override
  String get phSnooze => 'بعدين';

  @override
  String get phTake => 'خدته';

  @override
  String get phTakeFor => 'خدها';

  @override
  String phForPerson(String name) {
    return 'لـ$name';
  }

  @override
  String get phCourseDone => 'الكورس خلص';

  @override
  String phExpiredAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منتهي من $count يوم',
      few: 'منتهي من $count أيام',
      two: 'منتهي من يومين',
      one: 'منتهي من يوم',
    );
    return '$_temp0';
  }

  @override
  String phExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تنتهي خلال $count يوم',
      few: 'تنتهي خلال $count أيام',
      two: 'تنتهي خلال يومين',
      one: 'تنتهي خلال يوم',
    );
    return '$_temp0';
  }

  @override
  String phRemaining(int count, String unit) {
    return 'متبقي $count $unit';
  }

  @override
  String phSupplyDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يكفي $count يوم',
      few: 'يكفي $count أيام',
      two: 'يكفي يومين',
      one: 'يكفي يوم',
      zero: 'يكفي أقل من يوم',
    );
    return '$_temp0';
  }

  @override
  String get phDelete => 'حذف';

  @override
  String get phBadDoseTime => 'وقت جرعة مش مفهوم — عدّله';

  @override
  String get phNoSchedule => 'مالوش مواعيد — مش هفكّرك بيه';

  @override
  String get phSetTimes => 'حدد مواعيده';

  @override
  String get phConfirmQtyBadge => 'الكمية محتاجة تأكيد';

  @override
  String get phTakeDose => 'تناول جرعة';

  @override
  String get phRefill => 'تجديد الطلب';

  @override
  String get phToShopping => 'ضيفه للتسوق';

  @override
  String get phHowMuchLeft => 'فاضل قد إيه فعلاً؟';

  @override
  String phAddedToShopping(String name) {
    return 'ضفت $name لقايمة التسوق';
  }

  @override
  String get phDosesToday => 'جرعات النهارده';

  @override
  String get phNoDosesLeft => 'مفيش جرعات فاضلة النهارده.';

  @override
  String get phNoTimesYet =>
      'ولا دوا ليه مواعيد لسه — حدد مواعيد أي دوا تحت عشان أفكّرك بيه.';

  @override
  String get phLoadFailed => 'مقدرتش أجيب الأدوية';

  @override
  String get phEmptyTitle => 'لا توجد أدوية مسجلة بعد';

  @override
  String get phPullRetry => 'اسحب لتحت نجرب تاني.';

  @override
  String get phEmptyGuide =>
      'ضيفه بالزرار، أو صوّر العلبة، أو قول لزاد: \"باخد كونكور قرص الصبح وبالليل\" وهو يسجّله بمواعيده.';

  @override
  String get phMedicines => 'الأدوية';

  @override
  String phTimesTitle(String name) {
    return 'مواعيد $name';
  }

  @override
  String get phTimesHint => 'هفكّرك في كل ميعاد، وتقدر تسجّل الجرعة بضغطة.';

  @override
  String get phSaveTimes => 'احفظ المواعيد';

  @override
  String get phAdherence => 'الالتزام بالجرعات';

  @override
  String get phAdherenceWaiting => 'في انتظار أول جرعة';

  @override
  String get phCountTotal => 'إجمالي الأدوية';

  @override
  String get phCountExpiring => 'قرب الانتهاء';

  @override
  String get phCountLow => 'مخزون منخفض';

  @override
  String phExpiredBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دواء منتهي الصلاحية — تخلص منه بأمان',
      few: '$count أدوية منتهية الصلاحية — تخلص منها بأمان',
      two: 'دواءين منتهيين الصلاحية — تخلص منهم بأمان',
      one: 'دواء منتهي الصلاحية — تخلص منه بأمان',
    );
    return '$_temp0';
  }

  @override
  String get phExpiringHeading => 'قرب الانتهاء — تخلص منها بأمان';

  @override
  String get phCostSpending => 'صرف الصحة الشهر ده';

  @override
  String get phCostBoxes => 'أسعار علب الأدوية';

  @override
  String get phTabMe => 'أنا';

  @override
  String get phTabMember => 'عضو';

  @override
  String get phMemberFallback => 'العضو';

  @override
  String phHeadNote(String name) {
    return 'إنت رب الأسرة — بتشوف جدول $name وتعدّل فيه وتعلّم الجرعة لو ساعدته';
  }

  @override
  String phReadOnlyNote(String name) {
    return 'جدول $name للمتابعة بس — رب الأسرة هو اللي يعدّل';
  }

  @override
  String phAddFor(String name) {
    return 'دوا لـ$name';
  }

  @override
  String phMemberLoadFailed(String name) {
    return 'مقدرتش أجيب أدوية $name';
  }

  @override
  String get phMemberEmptyTitle => 'لسه مفيش أدوية تقدر تشوفها';

  @override
  String get phMemberEmptyGuide =>
      'أدوية كل فرد بتظهر هنا بعد ما يوافق — اطلب المتابعة من صفحته في «عيلتي»';

  @override
  String phMemberDoses(String name) {
    return 'جرعات $name النهارده';
  }

  @override
  String get phEdit => 'تعديل';

  @override
  String phEditTitle(String name) {
    return 'تعديل $name';
  }

  @override
  String get phPhoto => 'صوّر الدوا';

  @override
  String get phAdd => 'إضافة';

  @override
  String get phScanUnclear =>
      'تعذر قراءة العلبة بدقة، يرجى المحاولة بزاوية أوضح';

  @override
  String get phScanOk => 'تم استخراج بيانات الدواء بنجاح';

  @override
  String get phScanReading => 'جاري قراءة علبة الدواء بالذكاء الاصطناعي...';

  @override
  String get phScanBtn => 'مسح العبوة بالكاميرا';

  @override
  String get phAddTitle => 'إضافة دواء';

  @override
  String get phReviewTitle => 'راجع الدواء';

  @override
  String get phReadFromBox =>
      'قريت ده من العلبة — عدّل أي حاجة غلط قبل ما تحفظ.';

  @override
  String get phFieldName => 'اسم الدواء';

  @override
  String get phCareTitle => 'مين المسؤول عن التذكير؟';

  @override
  String get phCareHint =>
      'تذكير الجرعة والجرعة الفايتة بيروحوا للمسؤول، ومكتوب فيهم دوا مين. من غير اختيار بيفضلوا عندك.';

  @override
  String phCareFor(String person) {
    return 'أدوية $person';
  }

  @override
  String get phCarePending => 'مستني موافقته — التذكير عندك لحد ما يوافق';

  @override
  String get phCareAccepted => 'وافق — التذكير بيروحله';

  @override
  String get phCareDeclined => 'رفض — التذكير عندك';

  @override
  String phCareRequest(String owner, String person) {
    return '$owner طلب إنك تبقى المسؤول عن تذكيرات أدوية $person';
  }

  @override
  String phCareMine(String person) {
    return 'إنت المسؤول عن تذكيرات أدوية $person';
  }

  @override
  String get phCareOwner => 'رب الأسرة';

  @override
  String get phCareAccept => 'أوافق';

  @override
  String get phCareReject => 'مش هقدر';

  @override
  String get phCareStop => 'مش هقدر أكمّل';

  @override
  String get phCareFailed => 'ماتحفظش — اتأكد من النت وجرّب تاني';

  @override
  String get phFieldForWhom => 'لمين؟ (سيبها فاضية لو ليك)';

  @override
  String get phHintPeople => 'ماما، بابا، يوسف…';

  @override
  String get phFieldDosageNote => 'الجرعة (مثال: بعد الأكل)';

  @override
  String get phFieldTimesOptional => 'مواعيد الجرعة (اختياري)';

  @override
  String get phTimesNone => 'من غير مواعيد مش هفكّرك — اختار المواعيد بنفسك.';

  @override
  String get phFieldAmount => 'المبلغ';

  @override
  String phFieldAmountCur(String currency) {
    return 'المبلغ ($currency)';
  }

  @override
  String get phMoreDetails => 'تفاصيل إضافية (اختياري)';

  @override
  String get phSave => 'حفظ';

  @override
  String get phCancel => 'إلغاء';

  @override
  String get phConfirm => 'تأكيد';

  @override
  String get phPickTime => 'اختر ميعاد الجرعة';

  @override
  String get phAddTime => 'إضافة ميعاد';

  @override
  String get phPickExpiry => 'تاريخ الانتهاء — اضغط لاختيار التاريخ';

  @override
  String get phFieldQty => 'الكمية المتبقية';

  @override
  String get phFieldUnit => 'الوحدة';

  @override
  String get phFieldDailyCount => 'جرعات اليوم';

  @override
  String phFieldPerDose(String unit) {
    return 'الجرعة الواحدة كام $unit؟';
  }

  @override
  String get phPresetMorning => 'صباحاً';

  @override
  String get phPresetNoon => 'ظهراً';

  @override
  String get phPresetEvening => 'مساءً';

  @override
  String get phPresetBed => 'قبل النوم';

  @override
  String get phFieldIngredient => 'المادة الفعالة';

  @override
  String get phFieldDosageFreq => 'الجرعة (مثال: قرص كل 8 ساعات)';

  @override
  String get phChronic => 'دواء مزمن / روشتة متجددة شهرياً';

  @override
  String get phForFamilyMember => 'لمين في العائلة';

  @override
  String get phNone => 'بدون';

  @override
  String phDeleteBody(String name) {
    return 'حذف «$name» من الصيدلية؟';
  }

  @override
  String phQtyCurrent(String name, int count, String unit) {
    return '$name — الكمية الحالية المسجلة: $count $unit';
  }

  @override
  String get phPerDoseHelp =>
      'من غير الرقم ده مقدرش أحسب المخزون هيكفي كام يوم';

  @override
  String phRefillTitle(String name) {
    return 'تجديد طلب $name';
  }

  @override
  String phAddedQty(String unit) {
    return 'الكمية المضافة ($unit)';
  }

  @override
  String get phPrice => 'السعر';

  @override
  String get phExpiryDate => 'تاريخ الانتهاء';

  @override
  String get phAlarmHint =>
      'فعّل \"المنبهات الدقيقة\" من الإعدادات عشان تنبيهات مواعيد الدواء تشتغل بدقة';

  @override
  String get phErrNotHead => 'بس رب الأسرة يقدر يعدّل أدوية حد من العيلة.';

  @override
  String get phErrOffline =>
      'مفيش نت دلوقتي — ما اتحفظش حاجة. جرّب تاني لما يرجع.';

  @override
  String get phErrNotFound =>
      'الدوا ده مش موجود عند العضو دلوقتي — حدّث الصفحة.';

  @override
  String get phErrDuplicate => 'العضو عنده دوا بنفس الاسم ده.';

  @override
  String get phErrRejected => 'السيرفر رفض الحفظ. جرّب تاني.';

  @override
  String get tasEyebrow => 'ورد كل ٣٣ · شجرة كل ٩٩';

  @override
  String tasStateLine(int count, int flowers) {
    return '$count تسبيحة · $flowers وردة';
  }

  @override
  String get tasStateEmpty => 'ابدأ أول تسبيحة والورد هيفتّح';

  @override
  String get tasTabMine => 'بستاني';

  @override
  String get tasTabFamily => 'أشجار العيلة';

  @override
  String get tasTabChallenges => 'التحديات';

  @override
  String get tasStage1 => 'بذرة';

  @override
  String get tasStage2 => 'بذرة نبتت';

  @override
  String get tasStage3 => 'شتلة';

  @override
  String get tasStage4 => 'شجرة';

  @override
  String get tasStage5 => 'شجرة مثمرة';

  @override
  String get tasStatLevel => 'المرحلة';

  @override
  String tasStatLevelValue(int level) {
    return '$level/5';
  }

  @override
  String get tasStatTotal => 'إجمالي التسبيح';

  @override
  String get tasStatStreak => 'السلسلة';

  @override
  String get tasStatFlowers => 'الورد';

  @override
  String get tasStatSession => 'في الجلسة دي';

  @override
  String tasNext(int score, int next) {
    return '$score / $next للمرحلة التالية';
  }

  @override
  String get tasComplete => 'اكتملت!';

  @override
  String tasStreakDays(int days) {
    return '$days يوم ورا بعض';
  }

  @override
  String get tasTapLabel => 'سبّح';

  @override
  String get tasReset => 'تصفير';

  @override
  String get tasCycle => 'الدورة';

  @override
  String get tasLevelUp => 'مبروك! شجرتك كبرت!';

  @override
  String get tasBloom => 'وردة جديدة فتّحت!';

  @override
  String tasSeedsGranted(int seeds) {
    return '+$seeds بذور';
  }

  @override
  String tasMyTrees(int count) {
    return 'أشجاري ($count)';
  }

  @override
  String get tasNewTree => 'شجرة جديدة';

  @override
  String get tasNoTreeTitle => 'لسه مفيش شجرة';

  @override
  String get tasNoTreeMsg => 'ازرع أول شجرة وابدأ التسبيح.';

  @override
  String get tasTreeNameLabel => 'اسم الشجرة';

  @override
  String get tasRenameTitle => 'تسمية الشجرة';

  @override
  String get tasNewTreeHint => 'أضف شجرة جديدة لبستانك!';

  @override
  String get tasTreeNameExample => 'مثال: شجرة التفاح';

  @override
  String get tasCancel => 'إلغاء';

  @override
  String get tasSave => 'حفظ';

  @override
  String get tasAdd => 'إضافة';

  @override
  String get tasLeaderboard => 'لوحة المتصدرين';

  @override
  String get tasShare => 'شارك الترتيب';

  @override
  String get tasNoTreesTitle => 'لا توجد أشجار بعد';

  @override
  String get tasNoTreesMsg => 'أول ما حد من العيلة يسبّح، شجرته هتظهر هنا.';

  @override
  String tasMemberTrees(int trees, int mature) {
    return '$trees أشجار | $mature مثمرة';
  }

  @override
  String get tasUnit => 'تسبيحة';

  @override
  String get tasChallengesTitle => 'التحديات العائلية';

  @override
  String get tasChallengesTagline => 'تحدَ أفراد عائلتك في التسبيحة!';

  @override
  String get tasNewChallenge => 'تحدي جديد';

  @override
  String get tasNoChallengesTitle => 'لا توجد تحديات حالياً';

  @override
  String get tasNoChallengesAdmin => 'اضغط + وابدأ أول تحدي للعيلة.';

  @override
  String get tasNoChallengesMember => 'اطلب من المدير إنشاء تحدي جديد!';

  @override
  String get tasOngoing => 'مستمر';

  @override
  String get tasChallengeTitleLabel => 'عنوان التحدي';

  @override
  String get tasChallengeDescLabel => 'الوصف (اختياري)';

  @override
  String get tasChallengeTargetLabel => 'الهدف (عدد التسبيحات)';

  @override
  String get tasNightSky => 'ليل البستان';

  @override
  String get tasDaySky => 'نهار البستان';

  @override
  String txWorldEyebrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معاملة',
      few: '$count معاملات',
      two: 'معاملتين',
      one: 'معاملة واحدة',
      zero: 'لسه مفيش معاملات',
    );
    return '$_temp0';
  }

  @override
  String txWorldState(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اتسجلوا لوحدهم النهارده',
      few: '$count اتسجلوا لوحدهم النهارده',
      two: 'اتنين اتسجلوا لوحدهم النهارده',
      one: 'واحدة اتسجلت لوحدها النهارده',
      zero: 'لسه مفيش حاجة اتسجلت لوحدها النهارده',
    );
    return '$_temp0';
  }

  @override
  String get txSourceBank => 'رسالة من البنك';

  @override
  String txSourceBankNamed(String bank) {
    return '$bank · رسالة';
  }

  @override
  String get txSourceReceipt => 'فاتورة اتصورت';

  @override
  String get txSourceVoice => 'قولتها بصوتك';

  @override
  String get txSourceStatement => 'من كشف الحساب';

  @override
  String get txSourcePharmacy => 'تعبئة الصيدلية';

  @override
  String get txSourceManual => 'كتبتها بإيدك';

  @override
  String budgetWorldUntil(int day) {
    return 'لحد يوم $day';
  }

  @override
  String budgetWorldDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'فاضل $count يوم',
      few: 'فاضل $count أيام',
      two: 'فاضل يومين',
      one: 'فاضل يوم واحد',
      zero: 'آخر يوم',
    );
    return '$_temp0';
  }

  @override
  String budgetWorldState(String amount, String perDay) {
    return 'متاح $amount · $perDay في اليوم';
  }

  @override
  String budgetWorldAvailable(String amount) {
    return 'متاح $amount';
  }

  @override
  String statementWorldStateLess(int pct) {
    return 'صرفت $pct٪ أقل من نفس الفترة الشهر اللي فات';
  }

  @override
  String statementWorldStateMore(int pct) {
    return 'صرفت $pct٪ أكتر من نفس الفترة الشهر اللي فات';
  }

  @override
  String get statementWorldStateSame => 'صرفك زي الشهر اللي فات';

  @override
  String get statementWorldStateNone => 'استورد كشفك وشوف فلوسك رايحة فين';

  @override
  String get statementWorldBreakdownTitle => 'فلوسك داخلة منين وخارجة فين';

  @override
  String get statementWorldIn => 'الدخل';

  @override
  String get statementWorldEmptyTitle => 'مفيش حركات الشهر ده لسه';

  @override
  String get statementWorldEmptyBody =>
      'استورد كشفك أو سجّل معاملة، وهتلاقي هنا الدخل والمصروف حسب الفئة.';

  @override
  String get statementPickBody =>
      'اختار كشف حسابك: PDF من تطبيق البنك، أو صورة، أو ملف CSV. زاد بيقرا الحركات ويراجعها على رصيد الكشف، ومفيش حاجة بتتسجل غير بعد ما تراجعها.';

  @override
  String get statementReading => 'بقرا الكشف… الكشف الطويل بياخد دقيقة';

  @override
  String get statementPickButton => 'اختيار الكشف';

  @override
  String get statementMapIntro =>
      'حدد أي عمود من الملف يمثل كل بيانة — الملف مختلف من بنك لبنك';

  @override
  String get statementMapDate => 'عمود التاريخ';

  @override
  String get statementMapTitle => 'عمود الوصف/العنوان';

  @override
  String get statementMapAmount => 'عمود المبلغ';

  @override
  String get statementMapCategory => 'عمود التصنيف (اختياري)';

  @override
  String get statementMapInvert =>
      'اعكس إشارة المبلغ (لو السالب هنا معناه دخل مش مصروف)';

  @override
  String get statementMapContinue => 'متابعة للمراجعة';

  @override
  String get statementMapNone => 'بدون';

  @override
  String statementMapColumnN(int n) {
    return 'عمود $n';
  }

  @override
  String statementPreviewCount(int rows, int checked) {
    return '$rows صف — $checked محدد للاستيراد';
  }

  @override
  String get statementPreviewEmptyTitle => 'ما لقيتش أي معاملة في الملف';

  @override
  String get statementPreviewEmptyBody =>
      'الملف اتقرا لكن مفيهوش صفوف أقدر أستوردها — اتأكد إنه كشف حساب وإن صيغته CSV أو PDF مقروء.';

  @override
  String get statementRowUnreadable =>
      'تعذّرت قراءة التاريخ أو المبلغ في هذا الصف';

  @override
  String get statementRowBalance =>
      'الرصيد في الكشف مش متطابق مع الصف ده — راجع المبلغ';

  @override
  String get statementCheckBalanced => 'الأرقام متطابقة مع رصيد الكشف';

  @override
  String get statementCheckMismatch =>
      'في أرقام مش متطابقة مع رصيد الكشف — الصفوف دي مش متعلّمة، راجعها';

  @override
  String get statementCheckUnknown =>
      'الكشف مفيهوش رصيد أراجع عليه — راجع كل صف قبل الاستيراد';

  @override
  String statementDropped(String text, int n) {
    return '$text. وفي $n صف ماقدرتش أقراه.';
  }

  @override
  String placesWorldEyebrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خروجة',
      few: '$count خروجات',
      two: 'خروجتين',
      one: 'خروجة واحدة',
      zero: 'لسه مفيش خروجات',
    );
    return '$_temp0';
  }

  @override
  String placesWorldState(int count, String alerts) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مكان',
      few: '$count أماكن',
      two: 'مكانين',
      one: 'مكان واحد',
      zero: 'مفيش أماكن',
    );
    String _temp1 = intl.Intl.selectLogic(alerts, {
      'on': 'تنبيهات الشارع شغالة',
      'other': 'تنبيهات الشارع مقفولة',
    });
    return '$_temp0 · $_temp1';
  }

  @override
  String docsEyebrowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مستند',
      few: '$count مستندات',
      two: 'مستندين',
      one: 'مستند واحد',
    );
    return '$_temp0';
  }

  @override
  String get docsStateEmpty => 'الدرج فاضي — ضيف أول مستند';

  @override
  String docsStateNearest(String name, String status) {
    return 'الأقرب: $name — $status';
  }

  @override
  String get docsPrivacy =>
      'زاد بيحفظ نوع المستند وتاريخ انتهائه بس — من غير رقم ولا صورة — ويفكّرك قبلها.';

  @override
  String get docsDueOne => 'مستند واحد محتاج تجديد قريب';

  @override
  String docsDueMany(int count) {
    return '$count مستندات محتاجة تجديد قريب';
  }

  @override
  String get docsEmptyTitle => 'مفيش مستندات متسجلة';

  @override
  String get docsEmptyMessage =>
      'ضيف الجواز أو البطاقة أو الرخصة بتاريخ انتهائها، وزاد يفكّرك قبلها بوقت كفاية للتجديد. أو قول لزاد في الشات: «جوازي بينتهي ١٥ مارس ٢٠٢٧».';

  @override
  String get docsAdd => 'إضافة مستند';

  @override
  String get docsDelete => 'حذف';

  @override
  String docsExpires(String date) {
    return 'بينتهي $date';
  }

  @override
  String get docsSaveFailedEdit =>
      'ماتحفظش — يمكن فيه مستند بنفس النوع والاسم، أو النت مقطوع.';

  @override
  String get docsSaveFailedAdd => 'ماتحفظش — اتأكد من النت.';

  @override
  String get docsDeleteFailed => 'ماتشالش — اتأكد من النت.';

  @override
  String maintEyebrowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جهاز',
      few: '$count أجهزة',
      two: 'جهازين',
      one: 'جهاز واحد',
    );
    return '$_temp0';
  }

  @override
  String get maintStateNone => 'مفيش جهاز متسجل لسه';

  @override
  String get maintStateNoSchedule => 'سجّل دورة الصيانة وزاد يفكّرك';

  @override
  String maintStateNext(String name, String status) {
    return 'الجاي: $name — $status';
  }

  @override
  String maintStateOverdue(String name, int days) {
    return '$name متأخر $days يوم';
  }

  @override
  String maintServiceOverdue(int days) {
    return 'متأخر $days يوم';
  }

  @override
  String maintServiceIn(int days) {
    return 'الصيانة خلال $days يوم';
  }

  @override
  String get maintServiceSoon => 'صيانة قريبة';

  @override
  String get maintWarrantyEnded => 'الضمان منتهي';

  @override
  String maintWarrantyIn(int days) {
    return 'الضمان ينتهي خلال $days يوم';
  }

  @override
  String get maintStatDevices => 'الأجهزة';

  @override
  String get maintStatSoon => 'صيانة قريبة';

  @override
  String get maintStatWarranty => 'ضمان قارب';

  @override
  String maintOverdueBanner(int count) {
    return '$count جهاز متأخر عن موعد الصيانة';
  }

  @override
  String get maintEmptyTitle => 'لا توجد أجهزة مسجلة بعد';

  @override
  String get maintEmptyMessage =>
      'سجّل التكييف أو السخان أو العربية، وزاد يفكّرك بميعاد صيانتها وضمانها.';

  @override
  String get maintAdd => 'إضافة جهاز';

  @override
  String get maintServicedToday => 'تمت الصيانة اليوم';

  @override
  String get maintDelete => 'حذف';

  @override
  String get maintTechnicians => 'فنيين بثق فيهم';

  @override
  String get maintTechniciansHint => 'اتصل أو ابعت واتساب لفني اتجرّبته';

  @override
  String get maintAddFailed => 'ماتسجلش الجهاز — اتأكد من النت.';

  @override
  String get notifMarkAllRead => 'علّم الكل مقروء';

  @override
  String get notifAllRead => 'كله مقروء';

  @override
  String achWorldState(int done, int total) {
    return '$done من $total إنجاز';
  }

  @override
  String achLevel(int level) {
    return 'المستوى $level';
  }

  @override
  String achLevelPoints(int points, int next) {
    return '$points من $next نقطة';
  }

  @override
  String get achOnTrack => 'أنت على الطريق الصحيح!';

  @override
  String get achContributions => 'المساهمات';

  @override
  String get achStreak => 'التسلسل';

  @override
  String get achShelf => 'الإنجازات';

  @override
  String get achNext => 'الإنجاز التالي';

  @override
  String get achLocked => 'مقفول';

  @override
  String get achLoadFailed => 'مش قادرين نجيب الإنجازات دلوقتي';

  @override
  String get achLoadFailedHint => 'اتأكد من النت وجرّب تاني';

  @override
  String get achRetry => 'جرّب تاني';

  @override
  String get pricesEyebrow => 'لوحة الأسعار';

  @override
  String get pricesWorldNeutral => 'أسعار السوق من بلاغات الناس';

  @override
  String get pricesWorldFlat => 'الأسعار ثابتة النهارده';

  @override
  String pricesWorldUp(String name) {
    return '$name طالع';
  }

  @override
  String pricesWorldDown(String name) {
    return '$name نازل';
  }

  @override
  String pricesWorldUpDown(String up, String down) {
    return '$up طالع، $down نازل';
  }

  @override
  String get pricesMine => 'مساهماتك';

  @override
  String get pricesReportNew => 'سجّل سعر جديد';

  @override
  String get pricesCheapestTitle => 'أرخص سعر حواليك';

  @override
  String get pricesCheapestNote =>
      'من بلاغات مجتمع زاد آخر ١٤ يوم — مش أسعار رسمية';

  @override
  String get pricesCityLabel => 'المدينة أو المنطقة (اختياري)';

  @override
  String get pricesSearch => 'دوّر';

  @override
  String get pricesFetchFailed => 'مقدرناش نجيب الأسعار دلوقتي';

  @override
  String get pricesFetchFailedHint => 'اتأكد من النت وجرّب تاني';

  @override
  String get pricesRetry => 'جرّب تاني';

  @override
  String get pricesNoReportsTitle => 'لسه مفيش بلاغات هنا';

  @override
  String get pricesNoReportsHint => 'كن أول واحد يبلّغ عن سعر — جيرانك هيشكروك';

  @override
  String get pricesFirstReport => 'سجّل أول سعر';

  @override
  String pricesRowMeta(String where, int count) {
    return '$where · $count بلاغ';
  }

  @override
  String get pricesTrendsTitle => 'ترندات سوقك';

  @override
  String pricesTrendsNote(int days) {
    return 'اللي بيوت كتير في بلدك اشترته أو حطّته في قايمة التسوق آخر $days يوم — من غير أسماء ولا محلات';
  }

  @override
  String get pricesTrendsNoMarket => 'اختار بلدك الأول';

  @override
  String get pricesTrendsNoMarketHint => 'الترندات بتتحسب لكل بلد لوحده.';

  @override
  String get pricesTrendsEmpty => 'لسه مفيش ترند في سوقك';

  @override
  String pricesTrendsEmptyHint(int homes) {
    return 'الصنف بيظهر هنا لما $homes بيوت مختلفة على الأقل يشتروه أو يحطّوه في قايمتهم — عشان محدش يتعرف من مشترياته. كل فاتورة بتصوّرها بتقرّب اليوم ده.';
  }

  @override
  String get pricesTrendUp => 'بيزيد';

  @override
  String get pricesTrendDown => 'بيقل';

  @override
  String get pricesTrendFlat => 'ثابت';

  @override
  String get pricesTrendFresh => 'جديد';

  @override
  String pricesHomes(int n) {
    return '$n بيوت';
  }

  @override
  String get pricesTopTitle => 'أكثر المشاركين';

  @override
  String get pricesTopNone => 'لسه مفيش مساهمات';

  @override
  String get pricesTopNoneHint =>
      'سجّل أول سعر شفته في السوق — مساهمتك بتظهر هنا وبتساعد جيرانك يلاقوا أرخص مكان.';

  @override
  String pricesContributor(int rank) {
    return 'المساهم $rank';
  }

  @override
  String pricesContribCount(int n) {
    return '$n مساهمات';
  }

  @override
  String get profileGroupMe => 'أنا وزاد';

  @override
  String get profileGroupAccount => 'الحساب والعيلة';

  @override
  String get profileGroupMoney => 'الفلوس';

  @override
  String get profileGroupPlan => 'رفيق زاد والاشتراك';

  @override
  String get profilePlanFree => 'المجانية';

  @override
  String get profilePlanBasic => 'الأساسية';

  @override
  String get profilePlanPlus => 'المتقدمة';

  @override
  String get profilePlanUltra => 'العيلة';

  @override
  String get profileSettingsTitle => 'الإعدادات';

  @override
  String get profileSettingsSubtitle => 'السقف، الأصوات، الإعلانات والخصوصية';

  @override
  String get settingsWorldTitle => 'الإعدادات';

  @override
  String get settingsGroupMoney => 'الفلوس';

  @override
  String get settingsGroupCompanion => 'رفيق زاد';

  @override
  String get settingsGroupSounds => 'الأصوات واللغة';

  @override
  String get settingsGroupPrivacy => 'الإعلانات والخصوصية';

  @override
  String get settingsGroupAccount => 'الحساب';

  @override
  String get settingsAdsTitle => 'الإعلانات';

  @override
  String get settingsAdsBody => 'مخصّصة ليك؟ تقدر تغيّر اختيارك في أي وقت';

  @override
  String get settingsAdsUnavailable => 'مفيش اختيارات خصوصية متاحة دلوقتي';

  @override
  String get crowdSharingTitle => 'شارك أسعارك في الأسعار المجمّعة';

  @override
  String get crowdSharingBody =>
      'الأسعار اللي بتبلّغ عنها وأصناف قايمة شرايك بتدخل في أرخص الأسعار والترندات. الدوا والصحة مابيدخلوش أبداً. لو قفلته، بياناتك بتختفي من الأرقام المجمّعة من أول تحديث، ومابتتمسحش.';

  @override
  String get crowdSharingSaveFailed =>
      'مقدرناش نحفظ الاختيار ده دلوقتي. جرّب تاني لما يبقى فيه نت.';

  @override
  String get settingsTermsTitle => 'الشروط والأحكام';

  @override
  String get settingsTermsBody => 'سياسة الاستخدام والخصوصية';

  @override
  String get worldLabelHome => 'الرئيسية';

  @override
  String homeGreetDawn(String name) {
    return 'صباح الخير يا $name';
  }

  @override
  String homeGreetMorning(String name) {
    return 'أهلاً يا $name';
  }

  @override
  String homeGreetNoon(String name) {
    return 'نهارك سعيد يا $name';
  }

  @override
  String homeGreetEvening(String name) {
    return 'مساء الخير يا $name';
  }

  @override
  String homeGreetNight(String name) {
    return 'ليلة هادية يا $name';
  }

  @override
  String homeStateMoney(String amount, String currency, String days) {
    return 'متاح $amount $currency · $days';
  }

  @override
  String get homeStateIdle => 'بيتك كله قدامك';

  @override
  String get homeWorldsTitle => 'عوالمك';

  @override
  String get homeWorldsHint => 'كل جزء من بيتك في مكانه';

  @override
  String get homeTodayTitle => 'النهارده في بيتك';

  @override
  String get homeTodayEmpty => 'مفيش نواقص ولا جرعات ولا تجديدات قريبة';

  @override
  String get homeTodayEmptyHint =>
      'اليوم هادي. أي حاجة تحتاج انتباهك هتظهر هنا.';

  @override
  String get homeTodayShortTitle => 'نواقص بتتجاب';

  @override
  String homeTodayShortSub(String name, int count) {
    return '$count صنف · أولهم $name';
  }

  @override
  String get homeGreetDawnAnon => 'صباح الخير';

  @override
  String get homeGreetMorningAnon => 'أهلاً بيك';

  @override
  String get homeGreetNoonAnon => 'نهارك سعيد';

  @override
  String get homeGreetEveningAnon => 'مساء الخير';

  @override
  String get homeGreetNightAnon => 'ليلة هادية';

  @override
  String get tasbihaHomeStart => 'ابدأ بستانك بأول تسبيحة';

  @override
  String tasbihaHomeMature(int score) {
    return 'الشجرة كبرت · $score تسبيحة';
  }

  @override
  String get amazonShopEmoji => 'تسوق من أمازون';

  @override
  String get homeCareTitle => 'اشتراكاتك وأدويتك';

  @override
  String compEyebrow(int level) {
    return 'المستوى $level';
  }

  @override
  String compStateAsleep(String name) {
    return '$name نايم — ربّت عليه يصحى';
  }

  @override
  String compStateMissions(int n) {
    return 'فاضل $n من مهام النهارده';
  }

  @override
  String compStateAllDone(String name) {
    return '$name فرحان — خلّصت مهام النهارده';
  }

  @override
  String get compAsleepLine => 'زززز… ربّت عليّ أصحى.';

  @override
  String compPet(String name) {
    return 'ربّت على $name';
  }

  @override
  String get compUnreachableTitle => 'الرفيق مش قادر يوصل';

  @override
  String get compUnreachableMsg =>
      'اتأكد إنك مسجل دخول وفيه نت، وبعدين ارجع هنا.';

  @override
  String get compRetry => 'جرّب تاني';

  @override
  String compLevel(int level) {
    return 'لفل $level';
  }

  @override
  String compXpOf(int xp, int need) {
    return '$xp / $need';
  }

  @override
  String get compStatStreak => 'يوم ورا بعض';

  @override
  String get compStatSeeds => 'بذرة';

  @override
  String get compStatToday => 'نقاط النهارده';

  @override
  String get compMissionsTitle => 'مهام النهارده';

  @override
  String get compMissionLog => 'سجّل مصروف أو دخل';

  @override
  String get compMissionHome => 'حدّث المخزن أو قائمة التسوق';

  @override
  String get compMissionScan => 'صوّر فاتورة';

  @override
  String compXpGain(int n) {
    return '+$n';
  }

  @override
  String compMissionsAllDone(int n) {
    return 'خلّصت التلاتة! خدت $n بذرة النهارده.';
  }

  @override
  String compMissionsReward(int n) {
    return 'خلّص التلاتة وخد $n بذرة هدية.';
  }

  @override
  String get compWeekTitle => 'تحدي الأسبوع';

  @override
  String compWeekDone(int days) {
    return 'خلّصته! سجّلت $days أيام الأسبوع ده';
  }

  @override
  String compWeekLeft(int goal, int left) {
    return 'سجّل مصروف في $goal أيام من ٧ — فاضلك $left.';
  }

  @override
  String compJourney(String name) {
    return 'رحلة $name';
  }

  @override
  String compMaxStage(String name) {
    return '$name وصل لأعلى مرحلة: حكيم البيت.';
  }

  @override
  String compSoon(String next) {
    return 'هيكبر ويبقى $next قريب جداً!';
  }

  @override
  String compNeeds(String next, String what) {
    return 'عشان يبقى $next: $what.';
  }

  @override
  String compNeedLevel(int n) {
    return 'لفل $n';
  }

  @override
  String compNeedAge(int n, int left) {
    return 'عمره $n يوم (فاضل $left)';
  }

  @override
  String get compNeedJoin => ' و';

  @override
  String get compWardrobe => 'الدولاب';

  @override
  String get compTabPersona => 'الشخصيات';

  @override
  String get compTabOutfit => 'اللبس';

  @override
  String get compTabBackground => 'الخلفيات';

  @override
  String compTakeOff(String outfit) {
    return 'اقلع $outfit';
  }

  @override
  String get compWorn => 'لابسه';

  @override
  String get compWear => 'البسه';

  @override
  String get compLocked => 'مقفول';

  @override
  String compOrUsd(String price) {
    return 'أو $price';
  }

  @override
  String compBuyTitle(String name) {
    return 'تاخد $name؟';
  }

  @override
  String compBuyBody(int price) {
    return 'هيتخصم $price بذرة من بذورك، ويفضل معاك على طول.';
  }

  @override
  String get compBuyNo => 'مش دلوقتي';

  @override
  String get compBuyYes => 'خده';

  @override
  String compBought(String name) {
    return 'مبروك! $name بقى بتاعك';
  }

  @override
  String compMissing(String n) {
    return 'ناقصك $n بذرة — كمّل مهام اليوم وهتوصل.';
  }

  @override
  String get compCodeTitle => 'كود صاحبك';

  @override
  String get compCancel => 'إلغاء';

  @override
  String get compConfirm => 'تأكيد';

  @override
  String get compEnterCode => 'عندك كود صاحبك؟ اكتبه هنا';

  @override
  String get compCodeOk => 'تمام! سجّل أول مصروف وانت وصاحبك هتاخدوا بذور';

  @override
  String get compReasonNotOwned => 'لسه مش معاك — افتحه الأول.';

  @override
  String get compReasonOwned => 'ده معاك بالفعل.';

  @override
  String get compReasonSeason => 'ده بيظهر في موسمه بس.';

  @override
  String get compReasonNotForSeeds => 'ده مش للبيع بالبذور.';

  @override
  String get compReasonWrongCode => 'الكود ده مش مظبوط، راجعه تاني.';

  @override
  String get compReasonClaimed => 'انت كتبت كود صاحب قبل كده.';

  @override
  String get compReasonTooLate => 'كود الصاحب بيتكتب في أول ١٤ يوم بس.';

  @override
  String get compReasonTooMany => 'محاولات كتير — جرّب بعد ساعة.';

  @override
  String get compReasonOffline => 'مفيش اتصال دلوقتي — جرّب تاني.';

  @override
  String get compPlayUnavailable => 'Google Play مش متاح على الموبايل ده.';

  @override
  String get compPlayNotOnPlay =>
      'ده لسه مش متاح على Google Play — جرّب بالبذور.';

  @override
  String get compPlayFailed => 'الشراء ماتمّش — جرّب تاني.';

  @override
  String get compSeedShopTitle => 'مستعجل؟ اشحن بذور';

  @override
  String get compSeedShopBody =>
      'البذور بتتجمع ببلاش من عاداتك، وده للي مش عايز يستنى.';

  @override
  String compAllCharacters(String price) {
    return 'كل الشخصيات مرة واحدة · $price';
  }

  @override
  String get compInviteTitle => 'ادعي صحابك';

  @override
  String get compInviteBody =>
      'كل صاحب يسجّل أول مصروف = ٢٠٠ بذرة ليك و١٠٠ ليه. صاحب واحد يفتح «فلة»، وتلاتة يفتحوا طاقية التخرج وخلفية «الشلة».';

  @override
  String get compInviteCopy => 'انسخ الكود';

  @override
  String get compInviteCopied => 'اتنسخ الكود';

  @override
  String get compInviteSend => 'ابعته';

  @override
  String get compInviteSubject => 'جرّب زاد';

  @override
  String compInviteCount(int n) {
    return 'سجّلوا: $n';
  }

  @override
  String compInvitePending(int n) {
    return 'مستنيين أول مصروف: $n';
  }

  @override
  String get compHowTitle => 'الرفيق بيكبر إزاي؟';

  @override
  String get compHowXp =>
      'النقاط بتيجي من عاداتك بس: مصروف +١٠، فاتورة +٢٠، المخزن أو القائمة +٥، يوم في السلسلة +٢٥، فرد عيلة جديد +٢٠٠.';

  @override
  String get compHowSeeds =>
      'البذور: كل لفل جديد +٥٠، مهام اليوم التلاتة +٣٠، ٧ أيام ورا بعض +١٠٠، و٣٠ يوم +٣٠٠.';

  @override
  String get compHowAi =>
      'البذور للدولاب بس — مش بتتحول لمحاولات ذكاء اصطناعي.';

  @override
  String get compHowSleep =>
      'لو غبت يومين بينام. ارجع وهيصحى فرحان ومعاه هدية.';

  @override
  String get compHowKind => 'عمره ما يزعل منك ولا ينزل لفل.';

  @override
  String get gamesWorldEmpty => 'لسه ما لعبتش النهارده';

  @override
  String get gamesWorldEmptyHint =>
      'ابدأ بأي لعبة — أول جولة بتبدأ سلسلتك وبتكسب بذور.';

  @override
  String offersEyebrowMine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count من إشعاراتك',
      few: '$count من إشعاراتك',
      two: 'اتنين من إشعاراتك',
      one: 'واحد من إشعاراتك',
    );
    return '$_temp0';
  }

  @override
  String offersStateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عرض شغال',
      few: '$count عروض شغالة',
      two: 'عرضين شغالين',
      one: 'عرض واحد شغال',
    );
    return '$_temp0';
  }

  @override
  String get offersStateEmpty => 'مفيش عروض شغالة دلوقتي';

  @override
  String get offersMineTitle => 'من إشعاراتك';

  @override
  String get offersPartnerTitle => 'كوبونات لبلدك';

  @override
  String get offersCopy => 'انسخ';

  @override
  String offersCopied(String code) {
    return 'اتنسخ الكود $code';
  }

  @override
  String get offersNoCode => 'من غير كود';

  @override
  String get offersExpiresToday => 'بينتهي النهارده';

  @override
  String offersExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بينتهي بعد $count يوم',
      few: 'بينتهي بعد $count أيام',
      two: 'بينتهي بعد يومين',
      one: 'بينتهي بكرة',
    );
    return '$_temp0';
  }

  @override
  String offersPercentOff(String percent) {
    return 'خصم $percent٪';
  }

  @override
  String offersAmountOff(String amount, String currency) {
    return 'خصم $amount $currency';
  }

  @override
  String get offersFallbackTitle => 'عرض خاص';

  @override
  String get offersEmptyTitle => 'مفيش عروض شغالة';

  @override
  String get offersEmptyMessage =>
      'أول ما يظهر كوبون لبلدك أو يوصلك إشعار بخصم من تطبيق تسوق، هتلاقيه هنا. اسحب لتحت عشان تحدّث.';

  @override
  String get offersOpenFailed => 'ماقدرناش نفتح العرض';

  @override
  String get worldLabelFamily => 'العيلة';

  @override
  String get familyWorldNone => 'لسه معندكش عيلة';

  @override
  String familyWorldChores(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهمة قدامكم',
      few: '$count مهام قدامكم',
      two: 'مهمتين قدامكم',
      one: 'مهمة واحدة قدامكم',
    );
    return '$_temp0';
  }

  @override
  String familyWorldRequests(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طلب مصروف مستني قرارك',
      few: '$count طلبات مصروف مستنية قرارك',
      two: 'طلبين مصروف مستنيين قرارك',
      one: 'طلب مصروف مستني قرارك',
    );
    return '$_temp0';
  }

  @override
  String get familyLoadingTitle => 'بنشوف عيلتك';

  @override
  String get familyLoadingMessage => 'أول مرة محتاجة نت. اسحب لتحت لو طوّلت.';

  @override
  String get familyRetry => 'جرّب تاني';

  @override
  String get familyWelcomeTitle => 'أهلاً بك في عائلة زاد';

  @override
  String get familyWelcomeBody =>
      'يمكنك إنشاء عائلة جديدة لتكون أنت المدير، أو الانضمام لعائلة موجودة عبر كود الدعوة.';

  @override
  String get familyCreateButton => 'إنشاء عائلة جديدة كمدير (Admin)';

  @override
  String get familyJoinButton => 'الانضمام للعائلة';

  @override
  String get familyAliasCardTitle => 'اسمك في العيلة';

  @override
  String get familyAliasLabel => 'اسمك في العيلة (اختياري)';

  @override
  String get familyAliasHint => 'مثال: الابن أحمد';

  @override
  String get familyJoinCardTitle => 'عندك كود دعوة؟';

  @override
  String get familyCodeLabel => 'كود الدعوة';

  @override
  String get familyCodeHint => 'مثال: ZAD-1234';

  @override
  String get familyJoinPasteLink => 'عندك رابط دعوة؟ افتح نافذة الانضمام';

  @override
  String get familyChatCardTitle => 'شات العيلة';

  @override
  String get familyChatCardEmpty => 'ابدأ أول رسالة لعيلتك';

  @override
  String get familyChatCardYou => 'إنت';

  @override
  String get familyChatCardMedia => 'مرفق';

  @override
  String familyChatCardTyping(String name) {
    return '$name بيكتب…';
  }

  @override
  String familyChatOnlineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count متصلين دلوقتي',
      one: 'واحد متصل دلوقتي',
    );
    return '$_temp0';
  }

  @override
  String get familyAddTitle => 'ضيف حد للعيلة';

  @override
  String get familyAddLabel => 'إضافة';

  @override
  String get familySectionsTitle => 'أقسام العيلة';

  @override
  String get familyTabTasks => 'المهام';

  @override
  String get familyTabMembers => 'الأعضاء';

  @override
  String get familyTabGroceries => 'البقالة';

  @override
  String get familyTabKids => 'الأبناء';

  @override
  String get familyTabGoals => 'الأهداف';

  @override
  String get familyToolSavings => 'صناديق التجميع';

  @override
  String get familyToolAchievements => 'الإنجازات والرتب';

  @override
  String get familyToolTasbiha => 'تسبيحة';

  @override
  String get familyFollowStarted => 'بدأت المتابعة.';

  @override
  String get choreSaved => 'اتحفظ.';

  @override
  String get chorePrefNotSaved =>
      'ماتحفظش. تفضيلات حد تاني بيغيّرها المسؤول بس.';

  @override
  String get chorePlanFailed => 'مقدرتش أوزّع المهام دلوقتي.';

  @override
  String get choreServerUnreachable => 'مقدرتش أوصل للسيرفر. جرّب تاني.';

  @override
  String get choreAdminsOnly => 'توزيع المهام للمسؤول بس.';

  @override
  String get choreNotOpen => 'مهمة اتعملت أو اتشالت من ساعتها. وزّع تاني.';

  @override
  String get chorePlanNotApplied => 'التوزيع ماتطبّقش.';

  @override
  String choreAssignedCount(int count) {
    return 'اتوزعت $count مهمة.';
  }

  @override
  String get choreMinutesLabel => 'المدة بالدقايق (اختياري)';

  @override
  String get choreMinutesHint => 'مثال: ٢٠';

  @override
  String get chorePrefsButton => 'الوقت والتفضيلات';

  @override
  String get choreDistributeButton => 'وزّع المهام';

  @override
  String get chorePlanTitle => 'توزيع المهام';

  @override
  String get chorePlanSubtitle => 'على مدة كل مهمة ووقت كل فرد واللي بيحبه.';

  @override
  String get chorePlanEmptyTitle => 'مفيش مهام مفتوحة تتوزع';

  @override
  String get chorePlanEmptyMessage => 'ضيف مهام الأول، أو زوّد وقت الأفراد.';

  @override
  String choreMinutesValue(int minutes) {
    return '$minutes دقيقة';
  }

  @override
  String choreNoTimeFor(String titles) {
    return 'مافيش وقت ليها عند حد: $titles';
  }

  @override
  String choreLoadLine(String name, int minutes, int week) {
    return '$name: $minutes من $week دقيقة في الأسبوع';
  }

  @override
  String get choreApplyPlan => 'طبّق التوزيع';

  @override
  String get chorePrefsTitle => 'الوقت والتفضيلات';

  @override
  String get chorePrefsMember => 'الفرد';

  @override
  String get chorePrefsMinutes => 'دقايق متاحة للمهام في الأسبوع';

  @override
  String get chorePrefsMinutesHelper => 'من ٠ لـ ٢٠٠٠';

  @override
  String get chorePrefsLikes => 'مهام بيحبها (افصل بفاصلة)';

  @override
  String get chorePrefsLikesHint => 'كنس الصالة، الطبخ';

  @override
  String get chorePrefsDislikes => 'مهام مابيحبهاش (افصل بفاصلة)';

  @override
  String get chorePrefsDislikesHint => 'غسيل المواعين';

  @override
  String get choreCancel => 'إلغاء';

  @override
  String get choreSave => 'حفظ';

  @override
  String get guardEventsTitle => 'صحة العقل';

  @override
  String get guardEventsEmptyTitle => 'زاد مارفضش حاجة لحد دلوقتي';

  @override
  String get guardEventsEmptyBody =>
      'لما زاد يرفض يكتب حاجة (مبلغ غلط، صنف مش موجود…) السبب هيظهر هنا.';

  @override
  String get guardEventsLast7Days => 'آخر ٧ أيام';

  @override
  String get guardEventsNone7Days => 'مفيش رفض في آخر ٧ أيام';

  @override
  String get guardEventsRecent => 'آخر الرفوض';

  @override
  String get guardEventsErrorTitle => 'مقدرتش أجيب الرفوض';

  @override
  String get guardEventsErrorBody => 'اسحب لتحت نجرب تاني.';

  @override
  String get settingsGuardEventsSubtitle => 'اللي زاد رفض يكتبه، وأسباب الرفض';

  @override
  String get guardReason_item_not_found => 'السجل ده مش موجود عندك';

  @override
  String get guardReason_member_not_found => 'مفيش فرد بالاسم ده في البيت';

  @override
  String get guardReason_name_invalid => 'اسم الصنف لازم يكون من ٢ لـ١٢٠ حرف';

  @override
  String get guardReason_qty_not_positive => 'الكمية لازم تكون أكبر من صفر';

  @override
  String get guardReason_qty_too_large =>
      'الكمية كبيرة بشكل مش منطقي — اتأكد من العميل';

  @override
  String get guardReason_qty_negative => 'الكمية مينفعش تبقى بالسالب';

  @override
  String get guardReason_category_unknown => 'الفئة مش من الفئات المعروفة';

  @override
  String get guardReason_expiry_bad_format => 'الصلاحية لازم تكون YYYY-MM-DD';

  @override
  String get guardReason_expiry_before_purchase =>
      'تاريخ الصلاحية قبل النهارده — اتأكد من العميل';

  @override
  String get guardReason_amount_invalid =>
      'الكمية المستعملة لازم تكون أكبر من صفر';

  @override
  String get guardReason_amount_too_large =>
      'الكمية المستعملة كبيرة بشكل مش منطقي';

  @override
  String get guardReason_restock_mode_unknown =>
      'النوع يا staple يا occasional';

  @override
  String get guardReason_already_purchased =>
      'السطر ده اتشطب من القايمة قبل كده';

  @override
  String get guardReason_member_not_granted =>
      'الفرد ده مش في العيلة أو مش موافق إنك تتابع أدويته';

  @override
  String get guardReason_patch_empty => 'مفيش حاجة تتعدل';

  @override
  String get guardReason_patch_field_unknown => 'الحقل ده مايتعدلش من هنا';

  @override
  String get guardReason_dose_times_invalid =>
      'مواعيد الجرعات لازم تكون HH:MM مفصولة بفاصلة';

  @override
  String get guardReason_dose_count_invalid => 'عدد الجرعات في اليوم من ١ لـ٢٤';

  @override
  String get guardReason_qty_invalid =>
      'الكمية لازم تكون رقم صحيح من ٠ لـ١٠٠٠٠';

  @override
  String get guardReason_dosage_too_long => 'الجرعة مكتوبة طويلة أوي';

  @override
  String get guardReason_dose_already_logged =>
      'الجرعة دي متسجلة قبل كده — الكمية ماتخصمتش تاني';

  @override
  String get guardReason_amount_not_positive => 'المبلغ لازم يكون رقم موجب';

  @override
  String get guardReason_amount_over_cap =>
      'المبلغ ده كبير بشكل غير منطقي — تأكد منه';

  @override
  String get guardReason_title_invalid => 'اكتب وصف قصير للمعاملة (لحد ٨٠ حرف)';

  @override
  String get guardReason_title_guessed =>
      'الوصف ده تخمين — اسأل العميل الفلوس دي راحت على إيه قبل ما تسجلها';

  @override
  String get guardReason_txn_kind_unknown => 'النوع يا expense يا income';

  @override
  String get guardReason_wallet_unknown => 'المحفظة يا cash يا card يا bank';

  @override
  String get guardReason_transfer_to_missing => 'التحويل لازم يقول رايح فين';

  @override
  String get guardReason_transfer_change_unsupported =>
      'التحويل مايتعملش بالتعديل — سجّله معاملة جديدة';

  @override
  String get guardReason_text_too_long => 'الفئة أو اسم المحل طويل أوي';

  @override
  String get guardReason_for_person_invalid => '«لمين» لازم يكون من ١ لـ٤٠ حرف';

  @override
  String get guardReason_date_invalid =>
      'تاريخ العملية مش مفهوم أو في المستقبل أو أقدم من سنة';

  @override
  String get guardReason_category_invalid =>
      'اسم الفئة لازم يكون من ٢ لـ٤٠ حرف';

  @override
  String get guardReason_no_category_budget => 'مفيش سقف على الفئة دي أصلاً';

  @override
  String get guardReason_subscription_title_invalid =>
      'اسم الاشتراك لازم يكون من ٢ لـ١٢٠ حرف';

  @override
  String get guardReason_renewal_date_invalid =>
      'تاريخ التجديد لازم يكون تاريخ حقيقي بصيغة YYYY-MM-DD';

  @override
  String get guardReason_billing_cycle_invalid =>
      'دورة الدفع يا MONTHLY يا YEARLY';

  @override
  String get guardReason_due_day_invalid => 'يوم الاستحقاق لازم يكون من ١ لـ٣١';

  @override
  String get guardReason_is_active_invalid => 'التفعيل لازم يكون true أو false';

  @override
  String get guardReason_debt_name_invalid =>
      'اسم الدين لازم يكون من ٢ لـ١٢٠ حرف';

  @override
  String get guardReason_minimum_invalid =>
      'الحد الأدنى الشهري لازم يكون رقم مش سالب';

  @override
  String get guardReason_interest_invalid =>
      'نسبة الفايدة لازم تكون من ٠ لـ١٠٠٠';

  @override
  String get guardReason_balance_negative =>
      'الرصيد المتبقي مينفعش يبقى بالسالب';

  @override
  String get guardReason_obligation_title_invalid =>
      'اسم الالتزام لازم يكون من ٢ لـ١٢٠ حرف';

  @override
  String get guardReason_obligation_kind_invalid =>
      'نوع الالتزام يا rent يا installment يا tuition يا utility يا other';

  @override
  String get guardReason_recurrence_invalid =>
      'التكرار يا monthly يا quarterly يا yearly يا once';

  @override
  String get guardReason_installments_invalid =>
      'عدد الأقساط لازم يكون رقم صحيح من ١ لـ٦٠٠';

  @override
  String get guardReason_already_inactive => 'الالتزام ده اتلغى قبل كده';

  @override
  String get guardReason_device_name_invalid =>
      'اسم الجهاز لازم يكون من ٢ لـ١٢٠ حرف';

  @override
  String get guardReason_device_category_invalid =>
      'فئة الجهاز طويلة أوي (٦٠ حرف بالكتير)';

  @override
  String get guardReason_day_invalid =>
      'التاريخ لازم يوم حقيقي بصيغة YYYY-MM-DD';

  @override
  String get guardReason_interval_invalid =>
      'الفاصل بين الصيانات لازم عدد أيام صحيح موجب';

  @override
  String get guardReason_cost_invalid =>
      'التكلفة لازم رقم موجب في الحدود المنطقية';

  @override
  String get guardReason_kind_invalid => 'النوع مش من الأنواع المعروفة';

  @override
  String get guardReason_holder_invalid =>
      'اسم صاحب المستند لازم يكون من غير مسافات زيادة ولحد ٤٠ حرف';

  @override
  String get guardReason_label_invalid =>
      'اسم المستند لازم يكون من غير مسافات زيادة ولحد ٤٠ حرف';

  @override
  String get guardReason_label_required => 'مستند «other» محتاج اسم';

  @override
  String get guardReason_date_out_of_range =>
      'تاريخ الانتهاء مش معقول (بين ٢٠٠٠ و٢١٠٠)';

  @override
  String get guardReason_appt_title_invalid =>
      'اسم الميعاد لازم من ٢ لـ١٦٠ حرف';

  @override
  String get guardReason_starts_at_invalid => 'وقت الميعاد مش مفهوم';

  @override
  String get guardReason_appt_recurrence_invalid =>
      'التكرار لازم once أو hourly أو daily أو weekly أو monthly';

  @override
  String get guardReason_source_invalid => 'مصدر الميعاد مش معروف';

  @override
  String get guardReason_remind_invalid =>
      'التذكير قبلها لازم دقايق صحيحة من ٠ لـ١٠٠٨٠';

  @override
  String get guardReason_place_too_long =>
      'اسم المكان طويل أوي (١٢٠ حرف بالكتير)';

  @override
  String get guardReason_status_invalid =>
      'الحالة لازم upcoming أو done أو cancelled';

  @override
  String get guardReason_user_not_found => 'حساب العميل مش موجود';

  @override
  String get guardReason_cycle_day_invalid =>
      'يوم بداية الدورة رقم صحيح من ١ لـ٣١';

  @override
  String get guardReason_currency_invalid =>
      'العملة كود ISO من ٣ حروف كابيتال (مثل EGP) — والتحدي عملته لحد ١٠ حروف';

  @override
  String get guardReason_country_invalid =>
      'البلد كود ISO من حرفين كابيتال (مثل EG)';

  @override
  String get guardReason_balance_invalid => 'الرصيد لازم يكون رقم غير سالب';

  @override
  String get guardReason_sleep_time_invalid => 'المواعيد بصيغة HH:MM (٢٤ ساعة)';

  @override
  String get guardReason_sleep_bed_out_of_range =>
      'النوم من ٢٠:٠٠ لـ٠٣:٠٠ — شغل ليلي؟ اسأله وماتحفظش';

  @override
  String get guardReason_sleep_wake_out_of_range => 'الصحيان من ٠٤:٠٠ لـ١٢:٠٠';

  @override
  String get guardReason_setting_unknown =>
      'الإعداد ده يا pet_calls يا food_pattern';

  @override
  String get guardReason_goal_title_invalid => 'عنوان الهدف من ٤ لـ٢٠٠ حرف';

  @override
  String get guardReason_metric_too_long => 'وصف المقياس طويل أوي';

  @override
  String get guardReason_target_invalid =>
      'المبلغ المستهدف لازم رقم موجب منطقي';

  @override
  String get guardReason_deadline_invalid => 'تاريخ الهدف مش مفهوم';

  @override
  String get guardReason_unit_invalid => 'unit يا money يا count';

  @override
  String get guardReason_goal_not_found => 'مفيش هدف بالاسم ده عند العميل';

  @override
  String get guardReason_goal_amount_invalid =>
      'المبلغ لازم رقم مش صفر وبحدود المنطق';

  @override
  String get guardReason_goal_not_amount =>
      'الهدف ده بيتعد بالمهام مش بالفلوس — تقدمه بيتحسب لوحده.';

  @override
  String get guardReason_challenge_already_active =>
      'عنده تحدي شغال بالفعل — شجّعه يكمّله أو اسأله لو عايز يقفله الأول (stop_savings_challenge).';

  @override
  String get guardReason_no_active_challenge => 'مفيش تحدي شغال أصلاً';

  @override
  String get guardReason_challenge_cap_invalid =>
      'السقف اليومي لازم رقم موجب منطقي';

  @override
  String get guardReason_challenge_length_invalid => 'مدة التحدي من ٧ لـ٩٠ يوم';

  @override
  String get guardReason_challenge_date_invalid =>
      'تاريخ بداية التحدي مش مفهوم';

  @override
  String get guardReason_dose_slot_invalid => 'ميعاد الجرعة مش تاريخ مفهوم';

  @override
  String get guardReason_snooze_minutes_invalid => 'التأجيل من ٥ لـ٢٤٠ دقيقة';

  @override
  String get guardReason_fallback => 'الكتابة اترفضت';

  @override
  String get pantryWhoseField => 'لمين؟';

  @override
  String get pantryWhoseMe => 'أنا';

  @override
  String pantryRateEstimate(String days) {
    return 'تقديرنا إنه يكفي حوالي $days يوم';
  }

  @override
  String get pantryRateFaster => 'بيخلص أسرع';

  @override
  String get pantryRateSlower => 'بيخلص أبطأ';

  @override
  String get pantryRateSaved => 'سجّلنا تصحيحك';

  @override
  String get permSheetTitle => 'خلّي زاد يشتغل لبيتك من أول يوم';

  @override
  String get permSheetBody =>
      'عشان زاد ينبّهك ويتابع بيتك من غير ما تفتح التطبيق، محتاج الإذون دي. كل واحد منها اختياري، وتقدر تغيّره من إعدادات الموبايل في أي وقت.';

  @override
  String get permNotificationsTitle => 'الإشعارات';

  @override
  String get permNotificationsWhy =>
      'تنبيهات الجرعات والمواعيد والفواتير وموجز الصبح.';

  @override
  String get permBankTitle => 'قراءة إشعارات البنك';

  @override
  String get permBankWhy =>
      'زاد بيقرا إشعارات البنك والدفع عشان يسجّل المشتريات عنك. قبل ما تفعّله هتشوف بالظبط إيه اللي بيتقرا ومين بيوصله.';

  @override
  String get permBatteryTitle => 'الشغل في الخلفية';

  @override
  String get permBatteryWhy =>
      'عشان قراءة الإشعارات والتذكيرات ماتتقفلش لما الموبايل يوفّر البطارية.';

  @override
  String get permLocationAlwaysTitle => 'الموقع طول الوقت';

  @override
  String get permLocationAlwaysWhy =>
      'عشان تنبيهات الشارع ومناطق الأولاد تشتغل والتطبيق مقفول.';

  @override
  String get permEnable => 'فعّل';

  @override
  String get permLater => 'مش دلوقتي';

  @override
  String get permDone => 'تمام';

  @override
  String get permPrivacy =>
      'بياناتك عندنا بتتعامل حسب سياسة الخصوصية المنشورة، وزاد مابيوعدش بأكتر منها.';

  @override
  String get permCardBody => 'فعّلها بضغطة عشان تنبيهات زاد توصلك.';

  @override
  String permCardTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count إذون ناقصة',
      one: 'إذن ناقص',
    );
    return '$_temp0';
  }

  @override
  String tripTitle(String country) {
    return 'رحلتك في $country';
  }

  @override
  String tripSpent(String amount, String currency) {
    return 'صرفت تقريباً $amount $currency من أول الرحلة';
  }

  @override
  String tripLeft(String amount, String currency) {
    return 'فاضل $amount $currency من ميزانية الرحلة';
  }

  @override
  String tripOver(String amount, String currency) {
    return 'عدّيت ميزانية الرحلة بـ $amount $currency';
  }

  @override
  String get tripSetBudget => 'حدّد ميزانية الرحلة';

  @override
  String tripBudgetHint(String currency) {
    return 'الميزانية بـ$currency';
  }

  @override
  String get tripBudgetSave => 'حفظ';

  @override
  String get notifReadsSwitchesTitle => 'قراءة الإشعارات';

  @override
  String get notifReadsPrivacy =>
      'كل واحد مقفول لحد ما تفتحه بنفسك. وتقدر تقفله في أي وقت.';

  @override
  String get notifReadsAppointment => 'حجوزات الدكتور';

  @override
  String get notifReadsTrip => 'الطيران';

  @override
  String get notifReadsDocument => 'أبشر والخدمات';

  @override
  String get notifReadsExplain =>
      'بنقرا الإشعار ونطلّع التاريخ والمكان بس، والنص بيتمسح.';

  @override
  String get notifReadsSaveFailed => 'ماقدرناش نحفظ التغيير، جرّب تاني';

  @override
  String get notifReadsTodayTitle => 'زاد قرا إيه النهارده';

  @override
  String get notifReadsEmptyTitle => 'لسه مفيش حاجة اتقرت النهارده';

  @override
  String get notifReadsEmptyBody =>
      'أول ما يوصلك إشعار من نوع مفتوح، هتلاقي هنا التاريخ والمكان اللي طلّعناهم منه.';

  @override
  String get notifReadsLoadFailed => 'ماقدرناش نحمّل، اضغط للمحاولة تاني';

  @override
  String get notifReadsDate => 'التاريخ';

  @override
  String get notifReadsTime => 'الوقت';

  @override
  String get notifReadsPlace => 'المكان';

  @override
  String get stuckNotificationRecord => 'سجّله';

  @override
  String get wsLowStock => 'قربت تخلص';

  @override
  String get wsOutOfStock => 'خلص';

  @override
  String wsExpiring7d(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حاجة قربت صلاحيتها الأسبوع ده',
      few: '$count حاجات قربت صلاحيتها الأسبوع ده',
      two: 'حاجتين قربت صلاحيتهم الأسبوع ده',
      one: 'حاجة قربت صلاحيتها الأسبوع ده',
    );
    return '$_temp0';
  }

  @override
  String wsRunsOut48h(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حاجة هتخلص خلال ٤٨ ساعة',
      few: '$count حاجات هتخلص خلال ٤٨ ساعة',
      two: 'حاجتين هيخلصوا خلال ٤٨ ساعة',
      one: 'حاجة هتخلص خلال ٤٨ ساعة',
    );
    return '$_temp0';
  }

  @override
  String wsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم',
      few: '$days أيام',
      two: 'يومين',
      one: 'يوم',
      zero: 'أقل من يوم',
    );
    return 'باقي $_temp0';
  }

  @override
  String get wsMedicines => 'أدوية فعّالة';

  @override
  String wsMissed7d(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جرعة فاتت آخر ٧ أيام',
      few: '$count جرعات فاتت آخر ٧ أيام',
      two: 'جرعتين فاتوا آخر ٧ أيام',
      one: 'جرعة فاتت آخر ٧ أيام',
    );
    return '$_temp0';
  }

  @override
  String wsNextAppointment(String title) {
    return 'الجاي: $title';
  }

  @override
  String wsNextDose(String name) {
    return 'الجرعة الجاية: $name';
  }

  @override
  String get wsAvailable => 'المتاح';

  @override
  String wsPerDay(String amount) {
    return '$amount في اليوم';
  }

  @override
  String wsDebtsRow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دين مفتوح',
      few: '$count ديون مفتوحة',
      two: 'دينين مفتوحين',
      one: 'دين مفتوح',
    );
    return '$_temp0';
  }

  @override
  String wsSubsRow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count اشتراك',
      few: '$count اشتراكات',
      two: 'اشتراكين',
      one: 'اشتراك',
    );
    return '$_temp0';
  }

  @override
  String get wsFamilyMembers => 'أفراد العائلة';

  @override
  String wsMemberMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count جرعة فاتت',
      few: '$count جرعات فاتت',
      two: 'جرعتين فاتوا',
      one: 'جرعة فاتت',
    );
    return '$_temp0';
  }

  @override
  String wsMemberTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهمة مفتوحة',
      few: '$count مهام مفتوحة',
      two: 'مهمتين مفتوحتين',
      one: 'مهمة مفتوحة',
      zero: 'مفيش مهام مفتوحة',
    );
    return '$_temp0';
  }

  @override
  String get wsOnlineNow => 'متصل دلوقتي';

  @override
  String get wsLastSeenNever => 'لسه ماظهرش';

  @override
  String wsLastSeen(String when) {
    return 'آخر ظهور $when';
  }

  @override
  String wsAgoMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'من $count دقيقة',
      few: 'من $count دقايق',
      two: 'من دقيقتين',
      one: 'من دقيقة',
    );
    return '$_temp0';
  }

  @override
  String wsAgoHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'من $count ساعة',
      few: 'من $count ساعات',
      two: 'من ساعتين',
      one: 'من ساعة',
    );
    return '$_temp0';
  }

  @override
  String wsAgoDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'من $count يوم',
      few: 'من $count أيام',
      two: 'من يومين',
      one: 'من يوم',
    );
    return '$_temp0';
  }

  @override
  String get wsRoleAdmin => 'مدير';

  @override
  String get wsRoleChild => 'ابن/ابنة';

  @override
  String get wsRoleMember => 'عضو';

  @override
  String get wsNumSpent30d => 'مصروفه آخر ٣٠ يوم';

  @override
  String get wsNumAppts7d => 'مواعيد الأسبوع';

  @override
  String get wsNumGoals => 'أهداف شغالة';

  @override
  String get wsNumInventory => 'أصناف في المخزون';

  @override
  String get wsMemberDetails => 'تفاصيل من زاد';

  @override
  String get storeTitle => 'متجري';

  @override
  String get storeSubtitle =>
      'اختار قسم واتفرج على منتجاته في متجرك على أمازون';

  @override
  String get storeDisclosure =>
      'روابط تابعة: زاد ممكن ياخد عمولة صغيرة من مشترياتك من غير ما تدفع أكتر';

  @override
  String get storeOpenError => 'مقدرناش نفتح المتجر دلوقتي، جرّب بعد شوية';

  @override
  String get storeChipClothes => 'ملابس';

  @override
  String get storeChipHome => 'أدوات بيت';

  @override
  String get storeChipKitchen => 'مطبخ';

  @override
  String get storeChipElectronics => 'إلكترونيات';

  @override
  String get storeChipBeauty => 'عناية وجمال';

  @override
  String get storeChipKids => 'أطفال';

  @override
  String get storeChipGrocery => 'بقالة';

  @override
  String storeChipLabel(String category) {
    return 'تسوق $category من متجرك';
  }

  @override
  String get kidsPlayWithZado => 'العب مع زادو';

  @override
  String get kidsChoreDone => 'خلّصتها';

  @override
  String get kidsSchoolToday => 'جدول المدرسة النهارده';

  @override
  String get familyChatAttachTooBig => 'الملف أكبر من ١٠ ميجا';

  @override
  String get familyChatAttachFailed =>
      'المرفق ماتبعتش — اتأكد من النت وجرب تاني.';

  @override
  String get familyChatPhoto => 'صورة';

  @override
  String get familyChatFile => 'ملف';

  @override
  String familyChatTypingOne(String name) {
    return '$name بيكتب…';
  }

  @override
  String familyChatTypingMany(int count) {
    return '$count بيكتبوا…';
  }

  @override
  String get familyChatTickSent => 'اتبعتت';

  @override
  String get familyChatTickDelivered => 'وصلت';

  @override
  String get familyChatTickRead => 'اتقرت';

  @override
  String get familyChatReceiptsTitle => 'تفاصيل الرسالة';

  @override
  String get familyChatReceiptRead => 'قرأها';

  @override
  String get familyChatReceiptDelivered => 'وصلت لـ';

  @override
  String get familyChatReceiptNobody => 'لسه محدش استلمها';

  @override
  String get familyChatImageFailed => 'الصورة ماتحمّلتش';

  @override
  String get familyChatOpenFile => 'فتح الملف';

  @override
  String get schoolTimetableTitle => 'جدول المدرسة';

  @override
  String get schoolTimetableEmpty => 'لسه مفيش حصص';

  @override
  String get schoolTimetableAdd => 'إضافة حصة';

  @override
  String get schoolSubjectLabel => 'المادة';

  @override
  String get schoolRoomLabel => 'الفصل (اختياري)';

  @override
  String get schoolSlotFailed => 'ماحفظتش الحصة، جرّب تاني';

  @override
  String get schoolDayLabel => 'اليوم';

  @override
  String get picksBarTitle => 'ترشيحات زاد';

  @override
  String get sheinBarTitle => 'تسوق من SHEIN';

  @override
  String get sheinBarSub => 'الرائج الآن وما يحتاجه بيتك';

  @override
  String get sheinBarTrending => 'رائج';

  @override
  String get sheinBarNeeded => 'تحتاجه';

  @override
  String get sheinBarOpen => 'عرض المنتج';

  @override
  String get homeSeeMore => 'شوف أكتر';

  @override
  String get homeSeeLess => 'اقفل';

  @override
  String get homeFamilyStripTitle => 'العيلة دلوقتي';

  @override
  String get homeCriticalTitle => 'نواقص ضرورية';

  @override
  String homeCriticalPantry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count حاجة خلصت أو باظت في المخزن',
      few: '$count حاجات خلصت أو باظت في المخزن',
      two: 'حاجتين خلصوا أو باظوا في المخزن',
      one: 'حاجة خلصت أو باظت في المخزن',
    );
    return '$_temp0';
  }

  @override
  String homeCriticalMeds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دوا خلص أو على وشك الخلاص أو منتهي',
      few: '$count أدوية خلصت أو على وشك الخلاص أو منتهية',
      two: 'دوائين خلصوا أو على وشك الخلاص أو منتهيين',
      one: 'دوا خلص أو على وشك الخلاص أو منتهي',
    );
    return '$_temp0';
  }

  @override
  String get fourthWallRepeatedPetTap1 =>
      'كفاية دغدغة، أنا شخصية في تطبيق مش لعبة ضغط.';

  @override
  String get fourthWallRepeatedPetTap2 =>
      'لو فضلت تضغط كده هتلاقي الجزرة زعلانة.';

  @override
  String get fourthWallRepeatedPetTap3 => 'أنا حاسس بيك من ورا الشاشة.';

  @override
  String get fourthWallLongIdle1 => 'ساكت من بدري، محتاج حاجة؟';

  @override
  String get fourthWallLongIdle2 => 'أنا هنا، في الشاشة اللي قدامك.';

  @override
  String get fourthWallLongIdle3 =>
      'لو مش عارف تبدأ منين، اضغط على المايك وقول أي حاجة.';

  @override
  String get fourthWallPointAtAction1 => 'الزرار اللي بتدور عليه هنا.';

  @override
  String get fourthWallPointAtAction2 => 'ده المكان الصح.';

  @override
  String get fourthWallPointAtAction3 => 'اضغط هنا وأنا أكمّل معاك.';

  @override
  String get fourthWallReturnAfterAbsence1 => 'وحشتني، كنت فين؟';

  @override
  String get fourthWallReturnAfterAbsence2 => 'أهلاً من تاني، البيت مستنيك.';

  @override
  String get fourthWallReturnAfterAbsence3 => 'رجعت، وأنا لسه هنا.';

  @override
  String fourthWallAwayHours1(int hours) {
    return 'غبت $hours ساعة، ومش إنك وحشتني ولا حاجة.';
  }

  @override
  String fourthWallAwayHours2(int hours) {
    return 'رجعت! $hours ساعة وأنا باصص على الباب.';
  }

  @override
  String fourthWallAwayHours3(int hours) {
    return '$hours ساعة؟ كنت بعدّ البلاط.';
  }

  @override
  String get fourthWallAwayDay1 => 'بقالك يوم كامل مش هنا، فكرتك نسيتني.';

  @override
  String get fourthWallAwayDay2 => 'يوم بحاله؟ كنت قاعد أعدّ البلاط.';

  @override
  String get fourthWallAwayDay3 => 'يوم كامل من غيرك، البيت كان هادي أوي.';

  @override
  String fourthWallSmallHours1(int hour) {
    return 'الساعة $hour بالليل! بتعمل إيه صاحي؟';
  }

  @override
  String fourthWallSmallHours2(int hour) {
    return 'إحنا الاتنين صاحيين الساعة $hour، سرّنا.';
  }

  @override
  String fourthWallSmallHours3(int hour) {
    return 'الساعة $hour والدنيا ساكتة، محتاج حاجة؟';
  }

  @override
  String get fourthWallDawn1 => 'صاحي بدري، ولا لسه مانمتش؟';

  @override
  String get fourthWallDawn2 => 'الفجر لسه طالع وإنت هنا؟ برافو.';

  @override
  String get fourthWallDawn3 => 'صباح بدري، أنا جاهز لو إنت جاهز.';

  @override
  String get fourthWallPeek1 => 'بخ! كنت مستخبي ورا حافة الشاشة.';

  @override
  String get fourthWallPeek2 => 'دورت عليا؟ أنا هنا أهو.';

  @override
  String get fourthWallPeek3 => 'طلعت من ورا الشاشة، لقيتك لسه قاعد.';

  @override
  String get fourthWallPetMoved1 => 'هنا؟ ماشي، المنظر من هنا أحلى.';

  @override
  String get fourthWallPetMoved2 => 'بتنقلني؟ طيب قولّي الأول.';

  @override
  String get fourthWallPetMoved3 => 'تمام، هقعد هنا وأتفرج عليك.';

  @override
  String get fourthWallSpendLogged1 => 'شفتك وإنت بتسجل، كده الحساب مظبوط.';

  @override
  String get fourthWallSpendLogged2 => 'اتسجلت قدامي، برافو عليك.';

  @override
  String get fourthWallSpendLogged3 => 'كل ما تسجل بفهم بيتك أكتر.';

  @override
  String get fourthWallGameInvite1 => 'تيجي نلعب دور سوا؟ دوس هنا.';

  @override
  String get fourthWallGameInvite2 => 'أنا فاضي ومستنيك في لعبة، دوس هنا.';

  @override
  String get fourthWallGameInvite3 => 'عندي لعبة حلوة، تلعب معايا؟ دوس هنا.';

  @override
  String fourthWallPaywall1(String name) {
    return 'أنا شايفك بتبص على الأسعار، خد وقتك.';
  }

  @override
  String fourthWallPaywall2(String name) {
    return 'مش هضغط عليك، بس $name هيفرح أوي.';
  }

  @override
  String fourthWallPaywall3(String name) {
    return 'متقلقش، أنا معاك في الحالتين.';
  }

  @override
  String get gameNameQuest => 'مغامرة زادو';

  @override
  String get gameBlurbQuest =>
      'اجري وانط فوق الفجوات والشوك، وادوس على الأعداء وخد البذور';

  @override
  String questTitle(String name) {
    return 'مغامرة $name';
  }

  @override
  String questHint(String name) {
    return 'المس الشاشة عشان $name ينط، وكمّل لمس عشان ينط أعلى';
  }

  @override
  String questOver(String name) {
    return '$name خلّص قلوبه';
  }

  @override
  String questLevel(int level) {
    return 'المرحلة $level';
  }

  @override
  String questLivesSemantics(int count) {
    return 'قلوب $count';
  }

  @override
  String get questMoveLeft => 'أبطأ';

  @override
  String get questMoveRight => 'أسرع';

  @override
  String get petPlayButton => 'العب معاه';

  @override
  String petPlayedLine(int score) {
    return 'لعبنا وجبت $score!';
  }

  @override
  String ballGameTitle(String name) {
    return 'العب مع $name';
  }

  @override
  String get ballGameHint => 'اصطاد الكورة قبل ما تهرب!';

  @override
  String ballGameClock(int n) {
    return '$n ثانية';
  }

  @override
  String ballVerdict0(String name) {
    return '$name مستني تلعب معاه تاني';
  }

  @override
  String ballVerdict1(String name) {
    return 'حلو! $name اتبسط';
  }

  @override
  String ballVerdict2(String name) {
    return 'برافو! $name طاير من الفرحة';
  }

  @override
  String ballVerdict3(String name) {
    return 'أسطورة! $name طار من الفرحة';
  }

  @override
  String get savingsSceneWaiting => 'بجمّع صناديقك لحظة…';

  @override
  String get savingsSceneEmpty =>
      'لسه مفيش صندوق. افتح أول صندوق وأنا أعدّ معاك.';

  @override
  String savingsSceneProgress(int done, int total) {
    return 'خلّصنا $done من $total صناديق، كمّل.';
  }

  @override
  String get savingsSceneAllDone => 'كل صناديقك اكتملت. برافو عليكم!';

  @override
  String get aiSceneWaiting => 'بحلّل حركاتك وبكتبلك التقرير، لحظة…';

  @override
  String aiSceneEmpty(int count) {
    return 'سجّلت $count من 3 مصاريف. كمّل وأنا أحلّلهم معاك.';
  }

  @override
  String get aiSceneResult => 'التقرير جاهز. ده أهم اللي لقيته.';

  @override
  String get nearbySceneWaiting => 'بدوّر على اللي جنبك لحظة…';

  @override
  String get nearbySceneEmpty =>
      'مفيش حاجة قريبة منك دلوقتي. حدّد مكانك وأنا أدوّر.';

  @override
  String nearbySceneResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لقيت $count محل جنبك.',
      few: 'لقيت $count محلات جنبك.',
      two: 'لقيت محلين جنبك.',
      one: 'لقيت محل واحد جنبك.',
    );
    return '$_temp0';
  }

  @override
  String get scanSceneWaiting => 'بقرا الفاتورة لحظة…';

  @override
  String get scanSceneEmpty => 'الورقة مش واضحة عندي. صوّرها تاني وأنا معاك.';

  @override
  String get scanSceneResult => 'قريتها. راجع المبلغ والفئة وأنا معاك.';

  @override
  String get supportSceneWaiting => 'اسألني عن أي حاجة في زاد وأنا معاك.';

  @override
  String get supportSceneChatting =>
      'كمّل معايا. ولو ماوصلناش لحل، كلّم فريق الدعم.';

  @override
  String get supportSceneTicketSent =>
      'رسالتك وصلت لفريق الدعم. هيردوا عليك على إيميلك.';

  @override
  String get marketScenePicking => 'اختار بلدك وأنا أظبط اللهجة والعملة.';

  @override
  String get marketScenePicked => 'تمام. دوس متابعة وكمّل معايا.';

  @override
  String get bankSceneNotGranted =>
      'اسمح لي أقرا إشعارات البنك وأنا أسجّل مصروفك.';

  @override
  String get bankSceneSilent => 'مفعّل • في انتظار أول إشعار.';

  @override
  String get bankSceneStalled =>
      'وقفت أشوف رسايل البنك. اقفل الإذن وافتحه تاني.';

  @override
  String get bankSceneFlowing => 'رسايل البنك واصلة وأنا بسجّل معاك.';

  @override
  String get bankSceneGuideStep =>
      'خطوة خطوة وأنا معاك. الإذن بيتفعّل مرة واحدة بس.';

  @override
  String get budgetSuggestionSceneIdle =>
      'حسبتلك ميزانية أقرب لمصروفك الفعلي. تحب تطبّقها؟';

  @override
  String get budgetSuggestionSceneApplied => 'اتطبّقت. الميزانية اتحدّثت.';

  @override
  String get budgetSuggestionSceneDismissed => 'تمام، سيبناها زي ما هي.';

  @override
  String get affiliateSuggestionSceneConsent =>
      'أقدر أقترح عليك بدايل للحاجات اللي خلصت. القرار ليك.';

  @override
  String get affiliateSuggestionSceneBrowsing =>
      'دي بدايل للي خلّصته. اختار اللي يناسبك.';

  @override
  String get chefSceneToss => 'هوب! قلبتها في الهوا';

  @override
  String get chefSceneTaste => 'ممم… محتاجة رشة ملح';

  @override
  String get chefScenePot => 'الحلة بتغلي… والريحة تجنن';

  @override
  String get chefSceneZadoLabel => 'زادو الشيف';

  @override
  String get chefScenePotLabel => 'حلة الشيف';

  @override
  String get chefCookStart => 'ابدأ الطبخ مع زاد';

  @override
  String get chefCookNext => 'التالي';

  @override
  String get chefCookBack => 'السابق';

  @override
  String get chefCookFinish => 'خلصنا الطبخ';

  @override
  String get chefCookExit => 'خروج من الطبخ';

  @override
  String get chefCookIngredients => 'جهّز المقادير';

  @override
  String get chefCookTimerStart => 'شغّل المؤقت';

  @override
  String get chefCookTimerStop => 'وقّف المؤقت';

  @override
  String get chefCookTimerDone => 'الوقت خلص';

  @override
  String chefCookTimerLeft(String time) {
    return 'فاضل $time';
  }

  @override
  String chefCookPotLabel(int n, int total) {
    return 'القدر: نزل $n من $total من المقادير';
  }

  @override
  String get chefCookStarsLabel => '٣ نجوم للطباخ الشاطر';

  @override
  String chefCookStepOf(int n, int total) {
    return 'الخطوة $n من $total';
  }

  @override
  String get chefPicksTitle => 'اختيارات الشيف';

  @override
  String get chefPicksSub => 'من مخزنك وذوقك وترند النهارده';

  @override
  String chefPicksFamily(int n) {
    return 'على مقاس عيلة من $n';
  }

  @override
  String chefPickExpiring(String items) {
    return '$items هيبوظ قريب، الحقه';
  }

  @override
  String chefPickPantry(String items) {
    return 'عندك $items';
  }

  @override
  String get chefPickTrend => 'ترند النهارده';

  @override
  String chefPickTrendItem(String item) {
    return 'الناس بتشتري $item النهارده';
  }

  @override
  String get chefPickLiked => 'عجبتك قبل كده';

  @override
  String get chefPickDefault => 'اقتراح الشيف النهارده';

  @override
  String chefPickMissing(String items) {
    return 'ناقص: $items';
  }

  @override
  String chefChipAdd(String name) {
    return 'ضيف $name لقايمة التسوق';
  }

  @override
  String chefChipAdded(String name) {
    return '$name على القايمة';
  }

  @override
  String get chefSecretLocked => 'اضغط وافتح سر الشيف';

  @override
  String get chefSecretOpened => 'سر الشيف اتفتح';

  @override
  String get chefStuckButton => 'واقف في حاجة؟';

  @override
  String get chefStuckField => 'اكتب سؤالك عن الخطوة دي';

  @override
  String get chefStuckSend => 'اسأل زادو';

  @override
  String get chefStuckCancel => 'إلغاء';

  @override
  String get chefStuckClose => 'قفل';

  @override
  String get chefStuckRetry => 'جرّب تاني';

  @override
  String get chefStuckFailed => 'زادو مردّش المرة دي، جرّب تاني.';

  @override
  String get chefStuckBusy => 'زادو لسه بيرد على سؤال تاني، استنى ثانية.';

  @override
  String get chefStuckLocked => 'وصلت لحد الأسئلة النهارده، نكمّل بكرة.';

  @override
  String get chefStuckWait1 => 'زادو بيقلّب الحلة وبيفكر…';

  @override
  String get chefStuckWait2 => 'بيدوّر في كراسة الشيف…';

  @override
  String get chefStuckWait3 => 'ثواني والرد جاي، متسيبش الطبخة.';

  @override
  String get chefStuckWait4 => 'بيدوق ويظبط الملح…';

  @override
  String get chefStuckSaid => 'زادو بيقول';

  @override
  String get tasbihaHomeNudge => 'لسه ماسبّحتش النهارده، تعالى نسبّح سوا';

  @override
  String get shopTitle => 'اشتري اللي ناقصك';

  @override
  String get shopSub => 'من أمازون وماركتات جنبك، بضغطة';

  @override
  String get shopOrder => 'اطلبه';

  @override
  String get shopNearbyTitle => 'جنبك';

  @override
  String get shopKindMarket => 'ماركت';

  @override
  String get shopKindPharmacy => 'صيدلية';

  @override
  String get parentReportTitle => 'تقرير الأسبوع';

  @override
  String get parentReportSubtitle =>
      'ملخص مجمّع لكل ابن، من غير تفاصيل كل عملية.';

  @override
  String get parentReportSceneWaiting => 'بجيب تقارير الأسبوع…';

  @override
  String get parentReportSceneEmpty => 'لسه مفيش تقرير. بيطلع مرة كل أسبوع.';

  @override
  String get parentReportSceneReady => 'تقارير الأسبوع جاهزة.';

  @override
  String get parentReportChildFallback => 'الابن';

  @override
  String parentReportSpent(String amount) {
    return 'صرف $amount';
  }

  @override
  String parentReportTxCount(int count) {
    return '$count عملية';
  }

  @override
  String parentReportTopCategory(String name) {
    return 'أعلى فئة: $name';
  }

  @override
  String parentReportDeltaUp(String pct) {
    return 'أكتر بـ$pct٪ من الأسبوع اللي فات';
  }

  @override
  String parentReportDeltaDown(String pct) {
    return 'أقل بـ$pct٪ من الأسبوع اللي فات';
  }

  @override
  String get parentReportDeltaFlat => 'زي الأسبوع اللي فات';

  @override
  String get parentReportDeltaNone => 'مفيش أسبوع قبله للمقارنة';

  @override
  String parentReportLimitExceeded(int count) {
    return 'تعدّى الحد اليومي $count يوم';
  }

  @override
  String parentReportWeekOf(String date) {
    return 'أسبوع $date';
  }

  @override
  String get parentReportEarlier => 'أسابيع سابقة';

  @override
  String get txHeroExpense => 'اكتب صرفت إيه، والرصيد يتحدّث لوحده';

  @override
  String get txHeroIncome => 'دخل جديد؟ سجّله والرصيد يزيد';

  @override
  String get txHeroEdit => 'صحّح اللي محتاج تصحيح';

  @override
  String get groceryHeroLine => 'اختار اللي اشتريته يدخل المخزن';

  @override
  String get proposalsHeroLine => 'ولا قرش بيتحسب قبل ما تقرر';

  @override
  String get proposalsLoading => 'بشوف الطلبات';

  @override
  String get proposalsLoadingHint => 'لحظة واحدة.';

  @override
  String get oblHeroLine => 'سجّله مرة وزاد يفكّرك بميعاده';

  @override
  String get familyLoading => 'بنجيب بيانات العيلة…';

  @override
  String get morningDigestTitle => 'موجز الصبح';

  @override
  String get morningDigestToday => 'النهارده';

  @override
  String get morningDigestYesterday => 'امبارح';

  @override
  String get adOrPremiumSubscribe => 'اشترك بريميوم';

  @override
  String get familyLoungeTitle => 'صالة البيت';

  @override
  String get familyLoungeInventory => 'أصناف في المخزن';

  @override
  String get familyLoungeMedicines => 'أدوية ظاهرة ليك';

  @override
  String get familyLoungeChores => 'مهام مفتوحة';

  @override
  String get familyLoungeAdults => 'الكبار في البيت';

  @override
  String get familyLoungeBudget => 'إجمالي ميزانية العيلة';

  @override
  String get memberScoreLabel => 'الإنجاز';

  @override
  String get memberTasksLabel => 'المهام';

  @override
  String get memberTreesLabel => 'الأشجار';

  @override
  String get memberRoleAdmin => 'مدير العائلة';

  @override
  String get memberRoleChild => 'ابن/ابنة';

  @override
  String get memberRoleMember => 'عضو';

  @override
  String get familyReportTile => 'تقرير العائلة';

  @override
  String get familyAddWho => 'مين هتضيف؟';

  @override
  String get familyAddKindDad => 'أب';

  @override
  String get familyAddKindMom => 'أم';

  @override
  String get familyAddKindSon => 'ابن';

  @override
  String get familyAddKindDaughter => 'بنت';

  @override
  String get familyAddKindElder => 'جد أو جدة';

  @override
  String get choreAssignMinor => 'القاصر مايكلّفش حد بمهمة.';

  @override
  String get choreAssignNotAllowed =>
      'التكليف لمسؤول العيلة أو اللي دعا الفرد بس.';

  @override
  String get choreAssignInvalidTitle => 'اكتب اسم المهمة (لحد ١٢٠ حرف).';

  @override
  String get choreAssignFailed => 'المهمة ماتكلّفتش. جرّب تاني.';

  @override
  String choreAssignMessage(String assigner, String assignee, String title) {
    return '$assigner كلّف $assignee بمهمة: $title';
  }

  @override
  String get choreRespondNotYours => 'دي مهمة حد تاني.';

  @override
  String get choreRespondNotPending => 'المهمة دي اتردّ عليها قبل كده.';

  @override
  String get choreRespondFailed => 'ماقدرتش أسجّل ردّك. جرّب تاني.';

  @override
  String get choreSuggestFailed => 'مقدرتش أجيب اقتراح زاد دلوقتي.';

  @override
  String get memberTraitsNotAllowed => 'تعديل البيانات دي للمسؤول بس.';

  @override
  String get memberTraitsFailed => 'البيانات ماتحفظتش. جرّب تاني.';

  @override
  String get memberTraitsSaved => 'اتحفظت بيانات الفرد.';

  @override
  String choreCardAssignee(String name) {
    return 'المكلّف: $name';
  }

  @override
  String choreCardMinutes(String minutes) {
    return '$minutes دقيقة';
  }

  @override
  String get choreStatusPending => 'مستني الرد';

  @override
  String get choreStatusAccepted => 'اتقبلت';

  @override
  String get choreStatusRejected => 'اترفضت';

  @override
  String get choreStatusDone => 'خلصت';

  @override
  String get choreCardGone => 'المهمة دي اتلغت.';

  @override
  String choreCardReason(String reason) {
    return 'السبب: $reason';
  }

  @override
  String get choreAccept => 'أقبل';

  @override
  String get choreReject => 'أرفض';

  @override
  String get choreRejectReasonLabel => 'سبب الرفض (اختياري)';

  @override
  String get choreRejectConfirm => 'ارفض المهمة';

  @override
  String get choreUndoAssign => 'ارجع في التكليف';

  @override
  String memberAssignAction(String name) {
    return 'كلّف $name بمهمة';
  }

  @override
  String get memberAssignSheetTitle => 'تكليف بمهمة';

  @override
  String get memberAssignTitleLabel => 'اسم المهمة';

  @override
  String get memberAssignSuggest => 'اقتراح زاد';

  @override
  String get memberAssignSuggestHint =>
      'زاد بيرتّب الأفراد حسب الحِمل والتفضيلات، والقرار ليك.';

  @override
  String get memberAssignNoMembers => 'مفيش أفراد نرتّبهم.';

  @override
  String get memberAssignWho => 'المكلّف';

  @override
  String get memberAssignSend => 'كلّفه';

  @override
  String get memberAssignTitleFirst => 'اكتب اسم المهمة الأول.';

  @override
  String get memberTraitsAction => 'بيانات الفرد';

  @override
  String get memberTraitsKindLabel => 'صلة القرابة';

  @override
  String get memberTraitsBirthYear => 'سنة الميلاد (اختياري)';

  @override
  String get memberTraitsSave => 'حفظ';

  @override
  String get memberKindNone => 'غير محدد';

  @override
  String get memberKindParent => 'أب أو أم';

  @override
  String get memberKindSpouse => 'زوج أو زوجة';

  @override
  String get memberKindChild => 'ابن أو بنت';

  @override
  String get memberKindElder => 'جد أو جدة';

  @override
  String get memberKindRelative => 'قريب';

  @override
  String get memberKindOther => 'آخر';

  @override
  String get choreUndoAnswered =>
      'التكليف ده اتردّ عليه أو خلص، فمينفعش ترجع فيه.';

  @override
  String get choreUndoFailed => 'ماقدرتش أرجع في التكليف. جرّب تاني.';

  @override
  String get profileTabTasks => 'المهام';

  @override
  String get profileTabTrees => 'الأشجار';

  @override
  String get profileTabAbout => 'عن الفرد';

  @override
  String profileDoneTitle(String count) {
    return 'المهام المنجزة ($count)';
  }

  @override
  String profileUpcomingTitle(String count) {
    return 'المهام القادمة ($count)';
  }

  @override
  String get profileDoneEmpty => 'لسه مفيش مهمة اتنجزت.';

  @override
  String get profileUpcomingEmpty => 'مفيش مهام جاية.';

  @override
  String get profileTreesEmpty => 'لسه مفيش شجرة تسبيح. أول تسبيحة بتزرع شجرة.';

  @override
  String profileResponsibleBy(String name) {
    return 'مسؤوله: $name';
  }

  @override
  String profileAge(String age) {
    return '$age سنة';
  }

  @override
  String get profileScoreHint =>
      'الإنجاز = المهام والالتزامات، وهدف الادخار للكبار، والتسبيح. مش مقارنة بالفلوس.';

  @override
  String get profileScoreNone => 'لسه مفيش حاجة تتحسب. أول مهمة بتبدأ الإنجاز.';

  @override
  String profileReward(String amount) {
    return 'مكافأة: $amount';
  }

  @override
  String get profileSpendLimit => 'حد الإنفاق';

  @override
  String get profileEdit => 'تعديل';

  @override
  String get profileDaily => 'اليومي';

  @override
  String get profileWeekly => 'الأسبوعي';

  @override
  String get profileRoleTitle => 'الدور في العيلة';

  @override
  String get profileRemove => 'شيله من العيلة';

  @override
  String profileRemoveAsk(String name) {
    return 'تشيل $name من العيلة؟';
  }

  @override
  String get profileRemoveYes => 'شيله';

  @override
  String get profileReportAction => 'تقرير العائلة PDF';

  @override
  String get profileRetry => 'حاول تاني';

  @override
  String get familyAddBirthYear => 'سنة الميلاد (اختياري)';

  @override
  String get familyAddResponsible =>
      'لما يدخل بالكود، بتتسجّل إنت اللي دعيته وتبقى مسؤول عنه، ونوعه وسنه بيتسجلوا معاه تلقائي.';

  @override
  String get familyAddChildNote =>
      'الأطفال بيدخلوا من غير أي بند مالي، وإنت اللي بتتابع.';

  @override
  String profilePercent(String value) {
    return '$value٪';
  }

  @override
  String get familyAddBirthYearBad =>
      'السنة دي مش مظبوطة. اكتب أربع أرقام زي 2012.';

  @override
  String get undoChoreAnswered =>
      'المهمة دي اتردّ عليها أو خلصت، فمينفعش ترجع فيها';

  @override
  String get undoChoreFinal => 'قبول المهمة أو رفضها نهائي، فمينفعش ترجع فيه';

  @override
  String get familyAddPrepareFailed =>
      'الدعوة اتبعتت، بس النوع والسنة ماتسجّلوش. تقدر تضيفهم من بروفايله بعد ما يدخل.';

  @override
  String get brainWeekTitle => 'اتعلّمت الأسبوع ده';

  @override
  String get brainWeekSubtitle =>
      'اللي زاد عرفه عنك في آخر ٧ أيام. أي حاجة غلط، ارجع فيها.';

  @override
  String get brainWeekEmptyTitle => 'لسه ماتعلّمتش حاجة جديدة';

  @override
  String get brainWeekEmptyBody =>
      'كل ما تكلّم زاد أو تحكيله عن بيتك، هتلاقي اللي فهمه هنا.';

  @override
  String get brainDecisionsTitle => 'قرارات تقدر ترجع فيها';

  @override
  String get brainDecisionsSubtitle =>
      'اللي زاد سجّله أو عدّله في آخر ٧ أيام. الرجوع بيرجّع الحاجة زي ما كانت.';

  @override
  String get brainDecisionsEmptyTitle => 'مفيش قرارات الأسبوع ده';

  @override
  String get brainDecisionsEmptyBody =>
      'أي حاجة زاد يسجّلها أو يعدّلها لك هتظهر هنا، وتقدر ترجع فيها.';

  @override
  String get brainWeekFailedTitle => 'مقدرتش أجيب أسبوع زاد';

  @override
  String get brainWeekFailedBody => 'اتأكد من النت وجرّب تاني.';

  @override
  String get brainWeekRetry => 'جرّب تاني';

  @override
  String get brainWeekUndo => 'ارجع فيها';

  @override
  String get brainWeekUndone => 'اترجع فيها';

  @override
  String get brainWeekNotUndoable => 'ماتتراجعش';

  @override
  String brainWeekUndoConfirmTitle(String label) {
    return 'ترجع في «$label»؟';
  }

  @override
  String get brainWeekUndoConfirmBody =>
      'زاد هيرجّع الحاجة زي ما كانت قبل التعديل. مش هتقدر ترجع في الرجوع ده بعدين.';

  @override
  String get brainWeekUndoKeep => 'استنى';

  @override
  String brainWeekUndoDone(String label) {
    return 'رجعت في «$label»';
  }

  @override
  String brainWeekShowAll(int count) {
    return 'اعرض الكل ($count)';
  }

  @override
  String get brainWeekShowLess => 'اعرض أقل';

  @override
  String get brainLabCardTitle => 'معمل زاد';

  @override
  String get brainLabCardBody =>
      'جرّب قبل ما تقرر: بيتك يستحمل؟ أرخص سلة؟ مين يعمل إيه؟';

  @override
  String get brainLabEyebrow => 'تجارب من بياناتك الحقيقية';

  @override
  String get brainLabState => 'حسابات بس، ومفيش حاجة بتتغير';

  @override
  String get brainLabNotAllowedTitle => 'المعمل للكبار بس';

  @override
  String get brainLabNotAllowedBody => 'الأرقام دي بتخص الكبار في البيت.';

  @override
  String get brainLabFailedTitle => 'الحساب ماتمش';

  @override
  String get brainLabFailedBody => 'اتأكد من النت وجرّب تاني بعد شوية.';

  @override
  String get brainLabResTitle => 'بيتك يستحمل؟';

  @override
  String get brainLabResBody =>
      'اكتب مبلغ هتدفعه مرة واحدة أو كل شهر، وزاد يحسبها على ٦ شهور من تاريخ بيتك الفعلي.';

  @override
  String get brainLabResOneTime => 'مبلغ مرة واحدة';

  @override
  String get brainLabResMonthly => 'مبلغ كل شهر';

  @override
  String get brainLabResRun => 'احسب';

  @override
  String get brainLabResNeedAmount => 'اكتب مبلغ الأول';

  @override
  String get brainLabResNoHistoryTitle => 'لسه مفيش حركات كفاية';

  @override
  String get brainLabResNoHistoryBody =>
      'سجّل دخل ومصاريف الأول، وزاد يحسبها لك.';

  @override
  String get brainLabVerdictAffordable => 'تستحمله براحة';

  @override
  String get brainLabVerdictTight => 'هيضيّق عليك، بس مش هتقع';

  @override
  String get brainLabVerdictNot => 'مش هتستحمله: الرصيد هينزل تحت الصفر';

  @override
  String brainLabResFirstNegative(String month) {
    return 'الرصيد يبدأ ينزل تحت الصفر في $month';
  }

  @override
  String brainLabResLowest(String amount, String month) {
    return 'أقل رصيد: $amount في $month';
  }

  @override
  String brainLabResPayback(int months) {
    return 'الفايض الشهري يرجّعها في $months شهر';
  }

  @override
  String brainLabResDailyCut(String amount) {
    return 'محتاج توفّر $amount في اليوم عشان تتعادل';
  }

  @override
  String get brainLabResLowHistory => 'التاريخ أقل من شهرين، فالتوقع تقريبي';

  @override
  String get brainLabResFits => 'على الدورة الحالية: يتحمّل من غير ما تحس';

  @override
  String get brainLabResNoticeable => 'على الدورة الحالية: هتحس بيه شوية';

  @override
  String get brainLabResHeavy => 'على الدورة الحالية: تقيل على باقي الدورة';

  @override
  String get brainLabResOver => 'على الدورة الحالية: أكبر من المتاح';

  @override
  String get brainLabBasketTitle => 'أرخص سلة';

  @override
  String get brainLabBasketBody =>
      'زاد يوزّع قايمة مشترياتك على المحلات بأقل إجمالي من الأسعار اللي بلّغ عنها الناس.';

  @override
  String get brainLabBasketRun => 'احسب من قايمتي';

  @override
  String get brainLabBasketEmptyTitle => 'قايمة المشتريات فاضية';

  @override
  String get brainLabBasketEmptyBody => 'ضيف حاجات للقايمة وارجع جرّب.';

  @override
  String get brainLabBasketNoPricesTitle => 'مفيش أسعار موثوقة كفاية';

  @override
  String get brainLabBasketNoPricesBody =>
      'زاد مابيقولش سعر إلا لما تلات بيوت على الأقل يبلّغوا عنه.';

  @override
  String brainLabBasketTotal(String amount) {
    return 'الإجمالي: $amount';
  }

  @override
  String brainLabBasketLine(String item, int qty, String amount) {
    return '$item × $qty: $amount';
  }

  @override
  String brainLabBasketUnavailable(String items) {
    return 'مالقيناش سعر موثوق لـ$items';
  }

  @override
  String get brainLabBasketThin => 'الأسعار المتاحة قليلة، فالمقارنة تقريبية';

  @override
  String get brainLabChoreTitle => 'مين يعمل إيه';

  @override
  String get brainLabChoreBody =>
      'زاد يقترح توزيع المهام المفتوحة حسب وقت كل فرد وذوقه. إنت اللي بتقرر.';

  @override
  String get brainLabChoreRun => 'اقترح توزيع';

  @override
  String get brainLabChoreApply => 'طبّق التوزيع';

  @override
  String get brainLabChoreApplied =>
      'اتطبّق. لو غيّرت رأيك هتلاقيه في «قرارات تقدر ترجع فيها» فوق.';

  @override
  String get brainLabChoreNoFamily =>
      'التوزيع للعيلة. ضيف أفراد الأول من عيلتي.';

  @override
  String get agentToolFamilyChorePlanApply => 'توزيع مهام العيلة';

  @override
  String get balanceCardOwnLabel => 'رصيدك الحالي';

  @override
  String balanceCardFreeLine(String free, String currency) {
    return 'المتاح للصرف الحر $free $currency';
  }

  @override
  String monthlyLimitSpentCounted(String amount) {
    return 'المصروف المحسوب في الرصيد · $amount';
  }

  @override
  String get monthlyLimitCycleTransactions => 'معاملات الدورة';

  @override
  String balanceCardSemantics(
    String balance,
    String free,
    String currency,
    int days,
  ) {
    return 'رصيدك $balance $currency، المتاح للصرف الحر $free $currency، باقي $days يوم';
  }

  @override
  String get stockSignalsCardTitle => 'أرقام بيتك';

  @override
  String get trackRecordCardTitle => 'سجل زاد';

  @override
  String get trackRecordCardBody =>
      'دقة اللي فاكره، وإيه اللي حصل بعد تنبيهاته، والمنتشر في بلدك.';

  @override
  String get trackRecordEyebrow => 'بالأرقام';

  @override
  String get trackRecordTitle => 'سجل زاد';

  @override
  String get trackRecordState => 'أرقام محسوبة من اللي حصل فعلاً';

  @override
  String get trackAccuracyTitle => 'دقة اللي زاد فاكره (آخر ٩٠ يوم)';

  @override
  String get trackAccuracyNone => 'زاد لسه ماسألكش عن حاجة من اللي فاكرها.';

  @override
  String trackAccuracyFew(int answered, int asked) {
    return 'جاوبت على $answered من $asked سؤال. لسه قليل على نسبة.';
  }

  @override
  String trackAccuracyScore(int pct, int yes, int answered) {
    return '$pct٪ صح ($yes من $answered إجابة)';
  }

  @override
  String get trackOutcomesTitle => 'إيه اللي حصل بعد تنبيهات زاد (آخر ٦٠ يوم)';

  @override
  String get trackOutcomesNone => 'مفيش تنبيهات اتحسبت نتيجتها لسه.';

  @override
  String trackOutcomeCounts(int sent, int replied, int acted, int dismissed) {
    return 'اتبعت $sent · رديت خلال يوم $replied · اتعمل بيه $acted · رفضت $dismissed';
  }

  @override
  String trackKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'bill_reminder': 'تذكير فاتورة',
      'car_reminder': 'تذكير العربية',
      'goal_review': 'مراجعة هدف',
      'habit_budget': 'ميزانية عادة',
      'habit_trial': 'تجربة عادة',
      'habit_trial_result': 'نتيجة تجربة عادة',
      'home_weekly_digest': 'ملخص الأسبوع',
      'listener_gap_alert': 'قراية إشعارات البنك واقفة',
      'med_followup': 'متابعة دوا',
      'memory_check': 'مراجعة اللي زاد فاكره',
      'pet_call': 'نداء رفيق زاد',
      'predicted_shortage': 'حاجة قربت تخلص',
      'restock_link': 'لينك شرا ناقص',
      'spend_forecast': 'توقع المصروف',
      'spending_ahead': 'الصرف سابق الشهر',
      'warranty_reminder': 'تذكير ضمان',
      'other': 'رسايل تانية',
    });
    return '$_temp0';
  }

  @override
  String get trackTrendsTitle => 'المنتشر في بلدك';

  @override
  String get trackTrendsNone => 'مفيش فيديوهات منتشرة متأكدين منها دلوقتي.';

  @override
  String trackTrendSource(String platform) {
    return 'فيديو على $platform';
  }

  @override
  String get trackTrendOpenFailed => 'مقدرتش أفتح اللينك.';

  @override
  String get trackLoadFailed => 'مقدرتش أجيبها من السيرفر دلوقتي.';

  @override
  String get stockSignalsCardBody =>
      'المخزن والدوا والأسعار والفواتير، وكل رقم معاه مصدره.';

  @override
  String get stockSignalsEyebrow => 'أرقام من السيرفر ومعاها مصدرها';

  @override
  String get stockSignalsState =>
      'حسابات بس. مفيش حاجة بتتغير غير اللي تضغط عليه';

  @override
  String get stockSignalsNotAllowedTitle => 'الأرقام دي للكبار بس';

  @override
  String get stockSignalsNotAllowedBody =>
      'دي أرقام المخزن والفلوس للكبار في البيت.';

  @override
  String get stockSignalsFailedTitle => 'الأرقام ماجتش';

  @override
  String get stockSignalsFailedBody => 'اتأكد من النت وجرّب تاني بعد شوية.';

  @override
  String get stockSignalsRetry => 'جرّب تاني';

  @override
  String get stockSignalsChannelFailed =>
      'القسم ده ماتقراش دلوقتي، وده مش معناه إن مفيش حاجة. جرّب تاني بعد شوية.';

  @override
  String get stockSignalsSugTitle => 'اقتراحات النهارده';

  @override
  String stockSignalsSugBody(int count) {
    return 'زاد بيعرض $count اقتراحات في اليوم بالكتير عشان ما يزعجكش. الدوا الخالص بيظهر دايماً.';
  }

  @override
  String get stockSignalsSugEmpty => 'مفيش اقتراح النهارده: مفيش حاجة ناقصة.';

  @override
  String stockSignalsSugHeld(int count) {
    return '$count اقتراح مستني لبعدين عشان ما نزعجكش';
  }

  @override
  String get stockSignalsSugAdd => 'ضيفه للقايمة';

  @override
  String get stockSignalsOnList => 'على القايمة';

  @override
  String stockSignalsAdded(String name) {
    return 'ضفت $name للقايمة';
  }

  @override
  String stockSignalsAlready(String name) {
    return '$name على القايمة أصلاً';
  }

  @override
  String get stockSignalsUndo => 'تراجع';

  @override
  String stockSignalsUndone(String name) {
    return 'شلت $name من القايمة';
  }

  @override
  String get stockSignalsAddFailed => 'ماقدرتش أضيفه. جرّب تاني.';

  @override
  String get stockSignalsOut => 'خلص';

  @override
  String get stockSignalsSoon => 'قرب يخلص';

  @override
  String get stockSignalsMedOut => 'الدوا خلص';

  @override
  String get stockSignalsMedSoon => 'الدوا قرب يخلص';

  @override
  String get stockSignalsEssential => 'ضروري';

  @override
  String get stockSignalsRegular => 'عادي';

  @override
  String get stockSignalsStockTitle => 'المخزن: خلص أو قرب يخلص';

  @override
  String get stockSignalsStockBody =>
      'الحكم من دورة شرا بيتك مش من تخمين. «ضروري» يعني بيتجاب كتير أو انت قلت إنه أساسي، والباقي بيتجاب لما يخطر.';

  @override
  String get stockSignalsStockEmpty =>
      'كل أصناف المخزن موجودة. مفيش حاجة قربت تخلص.';

  @override
  String get stockSignalsMedTitle => 'الدوا: بالجرعة والمدة';

  @override
  String get stockSignalsMedBody =>
      'الرصيد ÷ جرعات اليوم × وحدات الجرعة، مش معدل استهلاك عام.';

  @override
  String get stockSignalsMedEmpty => 'رصيد كل أدويتك يكفي أكتر من أسبوع.';

  @override
  String stockSignalsMedDays(int days) {
    return 'يكفي $days يوم';
  }

  @override
  String get stockSignalsMedNoForecast => 'من غير توقع';

  @override
  String get stockSignalsMedAsNeeded =>
      'عند الطلب ومن غير جدول جرعات، فمابنتوقعش وقت خلاصه.';

  @override
  String get stockSignalsTrendsTitle => 'اللي البيوت بتشتريه النهارده';

  @override
  String get stockSignalsTrendsBody =>
      'أرقام مجمّعة من ٥ بيوت أو أكتر، وصف مش نصيحة شرا.';

  @override
  String get stockSignalsTrendsEmpty => 'مفيش قفزة في الشرا النهارده.';

  @override
  String stockSignalsTrendLine(String item, int count) {
    return '$item: $count مرة النهارده';
  }

  @override
  String get stockSignalsAudTitle => 'الناقص ده موجود فين؟';

  @override
  String get stockSignalsAudBody =>
      'احتمال إن الصنف موجود في المحل، من ملاحظات الناس آخر ٩٠ يوم.';

  @override
  String get stockSignalsAudEmpty =>
      'لسه مفيش ملاحظات كفاية عن الأصناف الناقصة عندك.';

  @override
  String stockSignalsAudLine(String item, String store, int pct) {
    return '$item: $store بنسبة $pct٪';
  }

  @override
  String get stockSignalsPriceTitle => 'أسعار طلعت';

  @override
  String get stockSignalsPriceBody =>
      'وسيط آخر ١٤ يوم مقابل وسيط ١٥ لـ٦٠ يوم قبلها.';

  @override
  String get stockSignalsPriceEmpty => 'مفيش صنف سعره طلع بوضوح.';

  @override
  String stockSignalsPriceLine(
    String item,
    int pct,
    String before,
    String recent,
  ) {
    return '$item: +$pct٪ ($before ← $recent)';
  }

  @override
  String stockSignalsPriceSource(int recent, int before) {
    String _temp0 = intl.Intl.pluralLogic(
      recent,
      locale: localeName,
      other: 'من $recent ملاحظة حديثة',
      few: 'من $recent ملاحظات حديثة',
    );
    return '$_temp0 و$before قبلها (٣ على الأقل في كل جهة)';
  }

  @override
  String get stockSignalsBillTitle => 'الفواتير مقابل السنة اللي فاتت';

  @override
  String get stockSignalsBillBody =>
      'نفس الشهر السنة اللي فاتت، بأرقام فعلية. التوقع الموسمي لسه مقفول لحد ما يتقاس.';

  @override
  String get stockSignalsBillEmpty => 'مفيش فاتورة مرفق الشهر ده أو اللي فات.';

  @override
  String stockSignalsBillLine(String label, String month, String amount) {
    return '$label $month: $amount';
  }

  @override
  String stockSignalsBillVs(String last, int pct) {
    return 'نفس الشهر السنة اللي فاتت $last: $pct٪';
  }

  @override
  String get stockSignalsBillNoLastYear =>
      'مفيش فاتورة من نفس الشهر السنة اللي فاتت نقارن بيها.';

  @override
  String get agentToolStockSuggestionAdd => 'إضافة اقتراح للقايمة';

  @override
  String get chefJourneyStock => 'المخزن';

  @override
  String get chefJourneyAsk => 'الاقتراحات';

  @override
  String get chefJourneyCook => 'الطبخ';

  @override
  String chefJourneyStepLabel(int n, String name) {
    return 'المرحلة $n من ٣: $name';
  }

  @override
  String chefCookNowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طبقاً جاهزاً من مخزنك',
      few: '$count أطباق جاهزة من مخزنك',
      two: 'طبقان جاهزان من مخزنك',
      one: 'طبق واحد جاهز من مخزنك',
    );
    return '$_temp0';
  }

  @override
  String get familyStockTitle => 'مخزن البيت';

  @override
  String get familyStockItems => 'أصناف في المخزن';

  @override
  String get familyStockLow => 'قربت تخلص';

  @override
  String get familyStockOut => 'خلصت';

  @override
  String get familyStockExpiring => 'تنتهي خلال أسبوع';

  @override
  String get familyStockLowListTitle => 'الأقرب للخلاص';

  @override
  String get familyStockEmpty =>
      'المخزن لسه فاضي. أول ما حد في البيت يضيف صنف هتلاقيه هنا.';

  @override
  String get remoteMemberTitle => 'من بعيد';

  @override
  String get remoteBadge => 'بعيد';

  @override
  String get remoteAskAction => 'اطلب الإذن';

  @override
  String get remoteAskPending => 'الطلب اتبعت. مستني رده.';

  @override
  String get remoteAskSent => 'بعتنا طلبك. هيوصله إشعار.';

  @override
  String get remoteAskFailed => 'مقدرتش أبعت الطلب. جرّب تاني.';

  @override
  String get remoteStockTitle => 'مخزنه';

  @override
  String get remoteStockEmpty => 'مفيش أصناف مسجلة عنده لسه.';

  @override
  String get remoteMedicinesTitle => 'أدويته';

  @override
  String get remoteSpendingTitle => 'صرفه آخر ٣٠ يوم';

  @override
  String get remoteLockedMedicines => 'أدويته محتاجة موافقته قبل ما تظهر ليك.';

  @override
  String get remoteLockedSpending => 'صرفه محتاج موافقته قبل ما يظهر ليك.';

  @override
  String familyStockLowItem(String name, int qty) {
    return '$name: باقي $qty';
  }

  @override
  String remoteMedicinesLine(int active, int missed) {
    return '$active دوا شغّال، $missed جرعة فاتت الأسبوع ده';
  }

  @override
  String remoteMedicinesLowLine(int count) {
    return '$count دوا قارب على الخلاص';
  }

  @override
  String remoteStockLine(int items, int low) {
    return '$items صنف، منها $low قربت تخلص';
  }

  @override
  String medTaskForPerson(String person) {
    return 'لـ$person';
  }

  @override
  String medTaskDaysLeft(int count) {
    return 'الباقي يكفي $count يوم';
  }

  @override
  String get medTaskNotEnoughToday => 'الباقي مايكفيش جرعات النهارده';

  @override
  String get medTaskPharmacyStep => 'الخطوة اللي بعدها: الصيدلية';

  @override
  String medTaskNearest(String name, int meters) {
    return '$name، على بعد $meters متر';
  }

  @override
  String get medTaskNoPharmacy => 'مفيش موقع حديث ليك، فماقترحتش صيدلية.';

  @override
  String get medTaskDoneButton => 'سجّل التوريد';

  @override
  String get medTaskQtyTitle => 'الكمية اللي جبتها';

  @override
  String get medTaskQtyLabel => 'الكمية';

  @override
  String get medTaskQtyInvalid => 'اكتب رقم من ١ لـ١٠٠٠٠.';

  @override
  String get medTaskQtyConfirm => 'سجّل';

  @override
  String get medTaskQueued => 'اتسجّل على جهازك وهيتبعت أول ما النت يرجع.';

  @override
  String get medTaskRecorded => 'اتسجّل التوريد وزاد الدوا في المخزن.';

  @override
  String get medTaskDoneFailed => 'ماقدرتش أسجّل التوريد. جرّب تاني.';

  @override
  String get medTaskUndo => 'ارجع في التوريد';

  @override
  String get medTaskUndone => 'اترجع التوريد.';

  @override
  String get medTaskUndoFailed => 'ماقدرتش أرجّع التوريد.';

  @override
  String get medTaskStripTitle => 'دوا محتاج تجيبه';

  @override
  String get medTaskStripEmpty => 'مفيش دوا محتاج توريد دلوقتي.';

  @override
  String get medTaskUseCard =>
      'سجّل التوريد من كارت الدوا عشان الكمية تتضاف للمخزن.';

  @override
  String get settingsSeasonTitle => 'شكل المواسم';

  @override
  String get eidDateApprox =>
      'تاريخ العيد تقريبي، ويتأكد برؤية الهلال الرسمية.';

  @override
  String widgetSeasonApprox(String line) {
    return '$line (تقريباً، حسب رؤية الهلال)';
  }

  @override
  String get settingsSeasonCountry => 'مناسبات البلد اللي إنت فيها';

  @override
  String get settingsSeasonBody =>
      'ألوان هادية من نفسها: من ٢٥ ديسمبر لـ٧ يناير للكريسماس ورأس السنة، وفي أيام مناسبات البلد اللي إنت فيها. اقفله لو مش عايزه.';

  @override
  String get settingsSeasonChristmas => 'الكريسماس';

  @override
  String get settingsSeasonNewYear => 'رأس السنة';

  @override
  String purchaseRatingTitle(String item) {
    return 'كانت إزاي «$item»؟';
  }

  @override
  String get purchaseRatingNecessary => 'ضروري';

  @override
  String get purchaseRatingImpulse => 'شهوة أو اشتريته صدفة';

  @override
  String get purchaseRatingDisliked => 'ما عجبنيش';

  @override
  String get purchaseRatingDismiss => 'مش دلوقتي';

  @override
  String get purchaseRatingFailed => 'ماتسجلش — اتأكد من النت.';

  @override
  String get purchaseRatingSaved => 'اتسجل، شكراً.';

  @override
  String get rescuePlanTitle => 'خطة إنقاذ لحد القبض';

  @override
  String get rescuePlanHint =>
      'اقتراح بس. دوس على البند تفتحه وتقرر؛ مفيش حاجة هتتدفع أو تتأجل من نفسها.';

  @override
  String get rescuePlanPayNow => 'ادفع دول الأول';

  @override
  String get rescuePlanDefer => 'ممكن تتأجل';

  @override
  String get rescuePlanUncovered => 'محتاجة قرار منك';

  @override
  String rescuePlanShortfall(String amount) {
    return 'الناقص: $amount';
  }

  @override
  String get apptWentYes => 'أيوه رحت';

  @override
  String get apptWentTitle => 'مواعيدي';

  @override
  String get apptWentDone => 'تمام، سجلت إن الميعاد تم.';

  @override
  String get apptWentGone => 'الميعاد ده اتلغى أو مش موجود، فماغيرتش حاجة.';

  @override
  String get apptWentFailed => 'معلش، ماقدرتش أسجّل ده — دوس «تم» من مواعيدي.';

  @override
  String get apptWentChildYes => 'أيوه راح';

  @override
  String get apptWentChildDone => 'تمام، سجلت إنه راح الموعد.';

  @override
  String get apptWentChildFailed =>
      'معلش، ماقدرتش أسجّل ده — دوس الزرار تاني بعد شوية.';

  @override
  String get familyChatSosAck => 'أنا شفت النداء وهتابع';

  @override
  String familyChatSosAcked(String name) {
    return '$name أكد إنه شاف النداء';
  }

  @override
  String get familyChatSosAckFailed => 'مقدرتش أسجّل التأكيد. جرّب تاني.';

  @override
  String get familyLinksTitle => 'بيوت مربوطة';

  @override
  String get familyLinksNote =>
      'الربط لوحده مابيفتحش أي بيانات. أدويتك مايشوفهاش غير اللي تختاره باسمه.';

  @override
  String get familyLinksCreate => 'اعمل كود ربط';

  @override
  String get familyLinksEnter => 'عندي كود ربط';

  @override
  String get familyLinksCodeLabel => 'كود الربط';

  @override
  String get familyLinksLink => 'اربط البيتين';

  @override
  String get familyLinksOtherHome => 'بيت مربوط';

  @override
  String familyLinksWithName(String name) {
    return 'بيت $name';
  }

  @override
  String get familyLinksWaiting =>
      'مستني البيت التاني — الكود صالح ٧ أيام ولمرة واحدة';

  @override
  String get familyLinksCopy => 'انسخ الكود';

  @override
  String get familyLinksCopied => 'الكود اتنسخ';

  @override
  String get familyLinksUnlink => 'فك الربط';

  @override
  String get familyLinksDropCode => 'الغي الكود';

  @override
  String get familyLinksUnlinkAsk => 'تفك الربط مع البيت ده؟';

  @override
  String get familyLinksInvalidCode => 'الكود ده مش صحيح.';

  @override
  String get familyLinksUsedCode =>
      'الكود ده اتستعمل أو اتلغى. اطلبوا كود جديد.';

  @override
  String get familyLinksExpiredCode => 'الكود ده انتهى. اطلبوا كود جديد.';

  @override
  String get familyLinksSelf => 'ده كود بيتكم. ابعتوه للبيت التاني.';

  @override
  String get familyLinksAlready => 'البيتين مربوطين خلاص.';

  @override
  String get familyLinksTooMany => 'محاولات كتير. جربوا بعد شوية.';

  @override
  String get familyLinksTooManyCodes =>
      'فيه أكواد كتير مستنية. الغوا واحد الأول.';

  @override
  String get familyLinksFailed => 'ماتمتش. جرّبوا تاني.';

  @override
  String get bankDiscloseTitle => 'زاد محتاج يقرا إشعاراتك';

  @override
  String get bankDiscloseBody =>
      'إذن «قراءة الإشعارات» بيخلي زاد يشوف إشعارات موبايلك كلها، حتى والتطبيق مقفول. زاد بياخد على الموبايل نص إشعارات تطبيق الرسايل SMS والبنوك اللي يعرفها والتطبيقات اللي تختارها إنت بس، عشان يسجّل مصروفك ويفكّرك باللي يخصك. تطبيقات الشات والتطبيقات اللي ماخترتهاش مابياخدش نصها، وحساب الطفل مابيتقريلوش حاجة.\n\nاللي بيتبعت لسيرفر زاد (العنوان والنص): من اللي بيتقرا ده بس: إشعارات البنك والمحفظة، وأي إشعار فيه مبلغ حتى لو من تطبيق رسايل، وعروض تطبيقات التسوق والتوصيل، وإشعارات المواعيد والمصالح الحكومية والنتايج (ومنها نتايج التحاليل) والشحنات. وبتتحفظ منه نسخة متغطي فيها أرقام الحسابات والكروت لحد ما تمسح حسابك.\n\nمين بيوصله: سيرفر زاد، والمساعد الذكي (Google Gemini أو Groq) عشان يفهمه، وتيليجرام لو رابطه. مش بنبيعه ولا بنستخدمه في الإعلانات. أكواد التأكيد (OTP) بيتجاهلها.\n\nتقدر تقفل الإذن من إعدادات الموبايل في أي وقت.';

  @override
  String get pharmacyNotMedical =>
      'زاد منظّم للبيت، مش جهاز طبي: ما بيشخّصش ولا بيعالج ولا بيمنع أي مرض. اسأل الدكتور أو الصيدلي قبل أي قرار يخص الدوا.';

  @override
  String get locationDiscloseTitle => 'زاد محتاج يعرف مكانك';

  @override
  String get locationDiscloseBody =>
      'زاد بياخد مكان موبايلك لما تفتح «حواليك» أو تدوس على زرار محتاج المكان، عشان يعرض المحلات والصيدليات القريبة، ويشغّل تنبيهات الشارع، ويحفظ مكان تحدده لأولادك.\n\nمين بيوصله: نقطة تقريبية (حوالي ١٠٠ متر) بتروح لسيرفر زاد وبتتحفظ كآخر مكان ليك، ولخدمات الخرايط (Google Places وLocationIQ وOpenStreetMap)، وللطقس (Open-Meteo). المساعد الذكي (Google Gemini أو Groq) ممكن يوصله اسم مدينتك وأسامي المحلات القريبة. ولو حفظت مكانك كمكان لابنك، النقطة بتتحفظ بدقتها وبتوصل لموبايله.\n\nالإذن ده وانت فاتح التطبيق بس. الخلفية ليها إذن تاني لوحده.';

  @override
  String get locationDiscloseBackgroundTitle =>
      'الموقع طول الوقت، حتى والتطبيق مقفول';

  @override
  String get locationDiscloseBackgroundBody =>
      'زاد بيستخدم مكان موبايلك في الخلفية، حتى والتطبيق مقفول أو مش بتستخدمه، عشان:\n• تنبيهات الشارع: يفكّرك بنواقصك وانت جنب ماركت أو صيدلية، ويعرف إمتى خرجت ورجعت البيت.\n• رادار الصيدليات: لو فعّلت «أساعد غيري يلاقي الدوا»، وصولك لصيدلية بيتشارك كإشارة مجهولة إن حد كان عندها.\n• أماكن الأولاد: لو وافقت على المتابعة، اللي بيتابعك بيعرف إنك دخلت أو خرجت من مكان حدده.\n\nمين بيوصله: سيرفر زاد بياخد اسم ومكان المحل اللي بتعدّي عليه، ووقت خروجك ورجوعك، ونقطة تقريبية (حوالي ١٠٠ متر) لما يدوّر على محلات. خدمات الخرايط (Google Places وLocationIQ وOpenStreetMap) بتاخد النقطة التقريبية، والمساعد الذكي (Google Gemini أو Groq) ممكن يشوف خروجاتك وأسامي المحلات. اللي بيتابعك بيوصله الدخول والخروج بس.\n\nتقدر توقفه من زاد أو من إعدادات الموبايل في أي وقت. في الخطوة الجاية اختار «السماح طول الوقت».';

  @override
  String get locationDiscloseAccept => 'موافق';

  @override
  String get locationDiscloseDecline => 'مش موافق';

  @override
  String get staplesTitle => 'عادات شرا لاحظها زاد';

  @override
  String get staplesBody => 'من أيام شراك بس، والثقة بتقل لو العادة وقفت.';

  @override
  String get staplesEmpty =>
      'لسه مفيش: محتاج ٣ أيام شرا على الأقل لنفس الصنف وبمسافات متقاربة.';

  @override
  String get staplesFailed => 'ماقدرتش أقرا العادات دلوقتي.';

  @override
  String staplesLine(String item, int days) {
    return 'بتشتري $item كل $days يوم تقريباً';
  }

  @override
  String staplesWhy(int count, int window, String date, int confidence) {
    return 'ليه: $count أيام شرا مختلفة في آخر $window يوم، وآخر مرة $date. ثقة زاد $confidence٪';
  }

  @override
  String get staplesRight => 'صح';

  @override
  String get staplesWrong => 'غلط';

  @override
  String get staplesConfirmed => 'قلت إنها صح';

  @override
  String get staplesRightSaid => 'تمام، سجلتها';

  @override
  String get staplesWrongTitle => 'العادة دي غلط؟';

  @override
  String staplesWrongBody(String item) {
    return 'هنخبّيها ٣٠ يوم ومش هنقترح $item. بعدها ممكن تظهر تاني، وتقدر ترجّعها في أي وقت.';
  }

  @override
  String get staplesWrongYes => 'أيوه، غلط';

  @override
  String get staplesWrongSaid => 'تمام، خبّيتها ٣٠ يوم';

  @override
  String get staplesUndo => 'تراجع';

  @override
  String get staplesMutedTitle => 'متخبّية مؤقتاً';

  @override
  String staplesMutedLine(String item, String date) {
    return '$item: ممكن ترجع تظهر من $date';
  }

  @override
  String get staplesRestore => 'رجّعها';

  @override
  String get staplesRestored => 'رجّعتها';

  @override
  String get staplesNotSaved => 'ماتسجلتش. جرّب تاني.';

  @override
  String get twinTitle => 'حاجات تانية لاحظها زاد';

  @override
  String get twinBody =>
      'من اللي متسجل عندك بس، والثقة بتقل لو العادة اتغيّرت.';

  @override
  String get twinEmpty => 'لسه مفيش دليل كفاية.';

  @override
  String twinConsumption(String item, String amount) {
    return '$item: بيخلص منه حوالي $amount في الأسبوع';
  }

  @override
  String twinWeekly(String day) {
    return 'شرا البيت بيتكرر يوم $day';
  }

  @override
  String twinSeason(String season, int percent) {
    String _temp0 = intl.Intl.selectLogic(season, {
      'winter': 'الشتا',
      'spring': 'الربيع',
      'summer': 'الصيف',
      'other': 'الخريف',
    });
    return 'صرف البقالة بيزيد حوالي $percent٪ في $_temp0';
  }

  @override
  String twinCommitment(String name, String amount) {
    return 'دفعة شهرية متكررة: $name، حوالي $amount';
  }

  @override
  String twinTransport(String mode, int count) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'fuel': 'بتدفع بنزين',
      'ride': 'بتدفع لتاكسي أو تطبيق عربيات',
      'other': 'بتدفع مواصلات عامة',
    });
    return '$_temp0 (حوالي $count في الشهر)';
  }

  @override
  String twinWhy(String evidence, int window, String date, int confidence) {
    return 'ليه: $evidence في آخر $window يوم، وآخر مرة $date. ثقة زاد $confidence٪';
  }

  @override
  String twinEvidenceUse(int count) {
    return '$count مرات الكمية قلّت في المخزن';
  }

  @override
  String twinEvidenceRepurchase(int count) {
    return 'تقدير من $count مرات شرا ورا بعض';
  }

  @override
  String twinEvidenceWeekly(int count, int total) {
    return '$count من $total أيام شرا كانت في اليوم ده';
  }

  @override
  String twinEvidenceSeason(int count) {
    return '$count سنين الموسم ده كان أعلى من المعتاد';
  }

  @override
  String twinEvidenceCommitment(int count) {
    return '$count دفعات بينها شهر تقريباً';
  }

  @override
  String twinEvidenceTransport(int count) {
    return '$count أيام اتسجل فيها الصرف ده';
  }

  @override
  String get twinWrongBody =>
      'هنخبّيها ٣٠ يوم. بعدها ممكن تظهر تاني، وتقدر ترجّعها في أي وقت.';

  @override
  String get sleepDiscloseTitle => 'زاد يتعلّم مواعيد نومك؟';

  @override
  String get sleepDiscloseBody =>
      'لو وافقت، موبايلك هيسجّل أوقات قفل وفتح الشاشة بالليل، وهو مقفول كمان، عشان زاد مايبعتش تنبيهات وإنت نايم. اللحظات دي بتفضل على موبايلك؛ اللي بيروح لسيرفر زاد ساعة النوم وساعة الصحيان وعدد الليالي بس. تقدر تقفله في أي وقت وساعتها بيتمسح اللي اتعلّمه.';

  @override
  String get adSheetWatch => 'شاهد إعلان وكمّل';

  @override
  String get adSheetBody => 'إعلان واحد، وطلبك يتبعت لوحده من غير ما تعيده.';

  @override
  String get adSheetConfirming => 'بنأكد المكافأة، وبعدها نبعت طلبك…';

  @override
  String get adSheetLate => 'المكافأة لسه ما وصلتش لرصيدك.';

  @override
  String get adSheetCheckAgain => 'اتأكد تاني';

  @override
  String get adCardTitle => 'شاهد إعلان وخد محاولات';

  @override
  String adCardGives(String reward) {
    return 'الإعلان ده بيدّيك $reward';
  }

  @override
  String get adCardMore => 'شاهد أكتر، خد أكتر';

  @override
  String pricesPrivateRefused(String item) {
    return 'سعر «$item» مااتشاركش: أسعار الأدوية ومنتجات الصحة خاصة، ومابتتعرضش لحد.';
  }

  @override
  String get familyLinksMeds => 'مين يشوف أدويتي';

  @override
  String get familyLinksMedsNote =>
      'محدش هيشوف غير اللي تفتحله بإيدك. بيشوف الاسم والجرعة والمواعيد بس، ولا مخزونك ولا صرفك. والدوا الخاص بيفضل خاص.';

  @override
  String get familyLinksMedsShared => 'أدوية اتفتحتلك';

  @override
  String familyLinksMedsFrom(String name) {
    return 'من $name';
  }

  @override
  String get familyLinksMedsNone => 'مفيش أدوية تتعرض لسه.';

  @override
  String familyLinksMedsFor(String name) {
    return 'لـ$name';
  }

  @override
  String get familyLinksSomeone => 'حد من البيت التاني';

  @override
  String get urgentRelayTitle => 'لو نايم، بلّغ حد صاحي كمان بالعاجل';

  @override
  String get urgentRelayNote =>
      'العاجل بس (جرعة أو ميعاد من غير تأكيد، ونداء طوارئ). بيوصلك زي ما هو، ونسخة لفرد صاحي من العيلة مسموح له يعرف.';

  @override
  String get urgentRelayFailed => 'ماتحفظش. جرّب تاني.';

  @override
  String get carsTitle => 'العربيات';

  @override
  String get carsHint =>
      'زيت وكاوتش وبطارية وتأمين ورخصة، بالتاريخ وبالكيلومتر';

  @override
  String carsStateCount(int count) {
    return 'عربيات متسجلة: $count';
  }

  @override
  String get carAdd => 'إضافة عربية';

  @override
  String get carName => 'اسم العربية';

  @override
  String get carOdometer => 'قراءة العداد دلوقتي (كم)، اختياري';

  @override
  String carReading(int km, String date) {
    return 'العداد: $km كم (يوم $date)';
  }

  @override
  String carReadingNoDate(int km) {
    return 'العداد: $km كم';
  }

  @override
  String get carReadingUnknown => 'العداد مش متسجل';

  @override
  String get carUpdateReading => 'تحديث العداد';

  @override
  String get carDelete => 'حذف العربية';

  @override
  String carDeleteConfirm(String name) {
    return 'هتتمسح «$name» وكل بنودها.';
  }

  @override
  String get carAddTask => 'إضافة بند';

  @override
  String get carTaskOil => 'زيت المحرك';

  @override
  String get carTaskTyres => 'الكاوتش';

  @override
  String get carTaskBattery => 'البطارية';

  @override
  String get carTaskInsurance => 'التأمين';

  @override
  String get carTaskLicence => 'الرخصة';

  @override
  String get carIntervalDays => 'كل كام يوم، اختياري';

  @override
  String get carIntervalKm => 'كل كام كيلو، اختياري';

  @override
  String get carLastDate => 'تاريخ آخر مرة (YYYY-MM-DD)، اختياري';

  @override
  String get carLastKm => 'العداد وقت آخر مرة (كم)، اختياري';

  @override
  String get carDueDate => 'تاريخ الانتهاء (YYYY-MM-DD)';

  @override
  String get carDoneToday => 'اتعملت النهاردة';

  @override
  String get carDoneKm => 'العداد دلوقتي (كم)، من غيره مفيش تنبيه كيلومتر';

  @override
  String get carEdit => 'تعديل';

  @override
  String get carSave => 'حفظ';

  @override
  String get carCancel => 'إلغاء';

  @override
  String carExpiresOn(String date) {
    return 'ينتهي يوم $date';
  }

  @override
  String carExpiredOn(String date) {
    return 'انتهى يوم $date';
  }

  @override
  String carDueOn(String date) {
    return 'الميعاد يوم $date';
  }

  @override
  String carWasDueOn(String date) {
    return 'فات ميعاده يوم $date';
  }

  @override
  String carKmLeft(int left, int due, int reading) {
    return 'فاضل $left كم على $due كم، حسب آخر قراءة سجلتها ($reading كم)';
  }

  @override
  String carKmOver(int due, int reading) {
    return 'عدّى ميعاده ($due كم)، حسب آخر قراءة سجلتها ($reading كم)';
  }

  @override
  String get carKmNeeds => 'تنبيه الكيلومتر محتاج العداد دلوقتي وعداد آخر مرة';

  @override
  String get carUnknown => 'لسه مش معروف، سجّل بياناته';

  @override
  String get carSaveFailed => 'ماتحفظش، اتأكد من النت.';

  @override
  String get guardReason_car_task_invalid => 'بند العربية مش معروف';

  @override
  String get guardReason_car_not_found => 'العربية دي مش متسجلة عندك';

  @override
  String get guardReason_car_task_exists => 'البند ده متسجل للعربية قبل كده';

  @override
  String get guardReason_car_field_invalid => 'الحقل ده مش بتاع البند ده';

  @override
  String get guardReason_km_invalid =>
      'العداد أو المسافة لازم رقم كيلومترات صحيح';

  @override
  String get pantryMergeAction => 'ده نفس صنف تاني؟ ادمجهم';

  @override
  String pantryMergeTitle(String item) {
    return '«$item» هو نفس إيه؟';
  }

  @override
  String get pantryMergeKeepTitle => 'تسمّيهم إيه؟';

  @override
  String pantryMergeKeepBody(String a, String b) {
    return '«$a» و«$b» هيبقوا صنف واحد في المخزن وقايمة الشرا، والكميات هتتجمع. مفيش رجوع بعد الدمج.';
  }

  @override
  String pantryMergeDone(String item) {
    return 'اتدمجوا في «$item»';
  }

  @override
  String get pantryMergeFailed => 'الدمج مااتعملش. اتأكد من النت وجرّب تاني.';

  @override
  String get pantryMergeNotSame => 'مش نفس المنتج';

  @override
  String get pantryMergeNotSameDone => 'تمام، مش هنسألك عنهم تاني';

  @override
  String get pantryMergeNotSameFailed =>
      'الإجابة مااتسجلتش. اتأكد من النت وجرّب تاني.';

  @override
  String get notifShareTitle => 'مشاركة اللي اتعلّمته من إشعاراتك';

  @override
  String get notifShareNote =>
      'العناوين والمواعيد والعروض بس: من غير نص الإشعار ولا مبالغ ولا أكواد. من غير موافقتك محدش بيشوف حاجة.';

  @override
  String notifShareAsk(String name) {
    return 'تسمح لـ$name يشوفها؟';
  }

  @override
  String get notifShareYes => 'اسمح';

  @override
  String get notifShareNo => 'لأ';

  @override
  String notifShareAllowed(String name) {
    return '$name بيشوفها';
  }

  @override
  String get notifShareStop => 'إلغاء';

  @override
  String get notifShareSaved => 'اتحفظ اختيارك.';

  @override
  String get notifShareFailed => 'ماتحفظش. جرّب تاني.';

  @override
  String get notifShareItemsTitle => 'من إشعاراته (شاركها معاك)';

  @override
  String get notifShareSomeone => 'حد من العيلة';

  @override
  String get familyPantryAlertHint =>
      'لما زاد ينبّهه إن حاجة ناقصة، هيوصلك سطر بالأصناف في الإشعارات.';

  @override
  String get familyPantryOpenNotifications => 'افتح الإشعارات';

  @override
  String get familyReportPantry => 'نواقص المخزون: بتوصلك في الإشعارات';

  @override
  String get familySharePantry => 'المخزون';

  @override
  String familyShareAskPantry(String name) {
    return '$name عايز يعرف مخزون بيتك (موجود ولا ناقص) ويوصله تنبيه لما حاجة تنقص';
  }

  @override
  String weekdayShort(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'd1': 'اتنين',
      'd2': 'تلات',
      'd3': 'أربع',
      'd4': 'خميس',
      'd5': 'جمعة',
      'd6': 'سبت',
      'd7': 'حد',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get schoolLoadFailed => 'ماقدرتش أحمّل جدول المدرسة';

  @override
  String get commonRetry => 'جرّب تاني';

  @override
  String get loadFailedTitle => 'ماقدرتش أحمّل';

  @override
  String get loadFailedBody => 'اتأكد من النت وجرّب تاني.';

  @override
  String get traitPromptTitle => 'تحب مسؤول العيلة يشوف سماتك؟';

  @override
  String get traitPromptBody =>
      'زاد بيستنتج حاجات من بياناتك إنت، ومحدش غيرك شايفها. تقدر توافق إن مسؤول العيلة يشوفها، أو تسيبها خاصة. وتغيّر رأيك من صفحتك في العيلة.';

  @override
  String get traitPromptKeep => 'خليها خاصة';

  @override
  String get traitCardTitle => 'السمات';

  @override
  String get traitCardPrivate =>
      'محسوبة من بياناتك إنت، ومحدش غيرك شايف المستنتج منها غير لو وافقت.';

  @override
  String get traitCardShared => 'إنت وافقت إن مسؤول العيلة يشوف اللي تحت.';

  @override
  String get traitCardSharedWithYou =>
      'اللي تحت وافق إنك تشوف المستنتج من بياناته.';

  @override
  String get traitCardMinor =>
      'مفيش أي استنتاج للأطفال. اللي هنا هو اللي اتكتب بالإيد بس.';

  @override
  String get traitCardNoAccount =>
      'مالوش حساب، فمفيش استنتاج. اللي هنا هو اللي اتكتب بس.';

  @override
  String get traitCardStopped => 'وقفت الاستنتاج عنك.';

  @override
  String get traitCardNotApproved =>
      'مفيش حاجة مستنتجة هتظهر لك غير لو وافق من حسابه.';

  @override
  String get traitCardEmpty => 'لسه مفيش حاجة.';

  @override
  String get traitCardAdd => 'ضيف معلومة';

  @override
  String get traitCardAddHint => 'مثلاً: بيحب الأكل من غير شطة';

  @override
  String get traitCardSave => 'حفظ';

  @override
  String get traitCardDelete => 'امسح المعلومة';

  @override
  String get traitCardApprove => 'خلّي مسؤول العيلة يشوفها';

  @override
  String get traitCardUnshare => 'بطّل المشاركة';

  @override
  String get traitCardStop => 'وقّف الاستنتاج';

  @override
  String get traitCardResume => 'شغّل الاستنتاج تاني';

  @override
  String traitCardSpending(String category, int share) {
    return 'صرف متكرر على «$category» ($share٪ من المرات)';
  }

  @override
  String traitCardInterest(String name) {
    return 'بيتكرر على «$name»';
  }

  @override
  String traitCardCommitment(String title, String recurrence) {
    String _temp0 = intl.Intl.selectLogic(recurrence, {
      'monthly': 'شهري',
      'quarterly': 'كل ٣ شهور',
      'yearly': 'سنوي',
      'other': 'متكرر',
    });
    return 'التزام متكرر: $title ($_temp0)';
  }

  @override
  String traitCardSubscription(String title) {
    return 'مشترك في $title';
  }

  @override
  String traitCardAppointment(String title, String recurrence) {
    String _temp0 = intl.Intl.selectLogic(recurrence, {
      'daily': 'يومي',
      'weekly': 'أسبوعي',
      'monthly': 'شهري',
      'other': 'متكرر',
    });
    return 'ميعاد متكرر: $title ($_temp0)';
  }

  @override
  String traitCardSource(String source) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'you': 'إنت كتبتها',
      'member': 'كتبها بنفسه',
      'holder': 'من مسؤول العيلة',
      'said': 'قلتها لزاد في الشات',
      'transactions': 'من المصاريف',
      'obligations': 'من الالتزامات',
      'subscriptions': 'من الاشتراكات',
      'appointments': 'من المواعيد',
      'other': 'مصدر تاني',
    });
    return '$_temp0';
  }

  @override
  String traitCardFrom(String source, String date) {
    return '$source · $date';
  }

  @override
  String get navMenu => 'القائمة';

  @override
  String supportAgentLine(String body) {
    return 'موظف الدعم: $body';
  }

  @override
  String get supportLiveStarted =>
      'حوّلتك لموظف دعم. اكتب رسالتك هنا وهتوصله، ورده هيظهر هنا.';

  @override
  String get supportLiveFailed => 'مقدرتش أحولك دلوقتي — جرّب تاني كمان شوية.';

  @override
  String get supportLiveSendFailed => 'رسالتك ماوصلتش — ابعتها تاني.';

  @override
  String get supportLiveNow => 'بتتكلم دلوقتي مع موظف دعم';

  @override
  String get supportLiveEnd => 'إنهاء المحادثة';

  @override
  String get supportLiveAsk => 'موظف دلوقتي';

  @override
  String get custodyTitle => 'جدول الإقامة';

  @override
  String get custodyNote =>
      'البيت التاني لازم يوافق قبل ما الجدول يشتغل. وأي بيت يقدر يوقفه.';

  @override
  String get custodyPropose => 'اقترح جدول';

  @override
  String get custodyEdit => 'اقترح تعديل';

  @override
  String get custodyOtherHome => 'البيت التاني';

  @override
  String custodyTodayOurs(String child) {
    return '$child النهارده في بيتنا';
  }

  @override
  String custodyTodayAt(String child, String home) {
    return '$child النهارده عند $home';
  }

  @override
  String custodyNextOurs(String when) {
    return 'التسليم الجاي لبيتنا: $when';
  }

  @override
  String custodyNextTheirs(String when) {
    return 'التسليم الجاي للبيت التاني: $when';
  }

  @override
  String custodyZone(String zone) {
    return 'بتوقيت $zone';
  }

  @override
  String get custodyWaitingMine => 'مستني موافقة البيت التاني';

  @override
  String custodyWaitingTheirs(String child) {
    return 'البيت التاني اقترح جدول لـ$child';
  }

  @override
  String get custodyOldStays =>
      'الجدول المعتمد شغال لحد ما التعديل يتوافق عليه.';

  @override
  String get custodyApprove => 'موافق';

  @override
  String get custodyDecline => 'ارفض';

  @override
  String get custodyStop => 'وقّف الجدول';

  @override
  String custodyStopAsk(String child) {
    return 'توقف جدول $child؟ هيقف للبيتين.';
  }

  @override
  String get custodyWhichHome => 'مع أنهي بيت؟';

  @override
  String get custodyChild => 'الطفل';

  @override
  String get custodyChildTyped => 'هكتب الاسم';

  @override
  String get custodyChildName => 'اسم الطفل';

  @override
  String get custodyWeek => 'أسبوع';

  @override
  String get custodyTwoWeeks => 'أسبوعين';

  @override
  String get custodyDaysHint =>
      'دوس على اليوم عشان تبدّله. لازم يوم على الأقل لكل بيت.';

  @override
  String custodyWeekOf(String date) {
    return 'أسبوع $date';
  }

  @override
  String custodyDayOurs(String day) {
    return '$day · عندنا';
  }

  @override
  String custodyDayTheirs(String day) {
    return '$day · عندهم';
  }

  @override
  String custodyHandover(String time) {
    return 'ميعاد التسليم: $time';
  }

  @override
  String get custodyTimezone => 'المنطقة الزمنية';

  @override
  String get custodySend => 'ابعت الاقتراح';

  @override
  String get custodyStale => 'الاقتراح اتغيّر. شوف آخر نسخة.';

  @override
  String get custodyChildExists => 'الطفل ده عنده جدول بالفعل.';

  @override
  String get custodyFailed => 'ماتمّتش. جرّبوا تاني.';

  @override
  String get custodyDelegate => 'فوّض البيت التاني مؤقتاً';

  @override
  String get custodyDelegateUntil => 'التفويض لآخر أنهي يوم؟';

  @override
  String custodyDelegatedOurs(String date) {
    return 'المسؤولية متفوّضة لبيتنا لآخر $date';
  }

  @override
  String custodyDelegatedTheirs(String date) {
    return 'المسؤولية متفوّضة للبيت التاني لآخر $date';
  }

  @override
  String custodyDelegationWaiting(String date) {
    return 'مستني البيت التاني يقبل التفويض لآخر $date';
  }

  @override
  String custodyDelegationAsk(String child, String date) {
    return 'البيت التاني عايز يفوّضكم بمسؤولية $child لآخر $date';
  }

  @override
  String get custodyDelegationAccept => 'أقبل التفويض';

  @override
  String get custodyDelegationDecline => 'أرفض التفويض';

  @override
  String get custodyDelegationEnd => 'أنهِ التفويض';

  @override
  String get custodyDelegationWithdraw => 'اسحب التفويض';

  @override
  String get custodyDelegateNotYours => 'التفويض من البيت المسؤول دلوقتي بس.';

  @override
  String get introCarQuestion => 'عندكم عربية؟';

  @override
  String get introCarYes => 'أيوه';

  @override
  String get introCarNo => 'لأ';

  @override
  String scanBankDayQuestion(String amount, String merchant, String day) {
    return '$amount من $merchant يوم $day: الفاتورة دي هي خصم البنك ده؟';
  }

  @override
  String get scanStockOnlySame => 'المخزن بس (نفس الدفعة)';

  @override
  String get scanStockAndExpense => 'المخزن + مصروف';

  @override
  String cashLeftRecorded(String amount) {
    return 'اتسجّل، فاضل معاك $amount كاش';
  }

  @override
  String get discPrivacyTitle => 'أمان وخصوصية بيتك';

  @override
  String get discPrivacySubtitle => 'بيتك أمانة: إزاي بياناتك محمية';

  @override
  String get discPrivacyIsolated => 'بياناتك معزولة عن أي بيت تاني.';

  @override
  String get discPrivacyTransit => 'مشفّرة وهي في الطريق بين موبايلك والسيرفر.';

  @override
  String get discPrivacySharing => 'أي مشاركة مقفولة لحد ما إنت تفتحها.';

  @override
  String get discPrivacyNoSale => 'مابنبيعش بياناتك لحد.';

  @override
  String get discPrivacyControl => 'تنزّلها أو تمسحها وقت ما تحب.';

  @override
  String get discPrivacyWhere => 'التنزيل ومسح الحساب موجودين في «حسابي».';

  @override
  String get discPrivacyFull => 'سياسة الخصوصية كاملة';

  @override
  String get discTry => 'جرّب';

  @override
  String get discTourTitle => 'جولة سريعة في زاد';

  @override
  String get discTourSubtitle => 'أهم ٤ حاجات في دقيقة';

  @override
  String get discTourChat => 'ابعت أي حاجة';

  @override
  String get discTourChatBody =>
      'صورة فاتورة، رسالة بنك، فويس أو سؤال، من نفس الخانة.';

  @override
  String get discTourHome => 'مصاريف ومخزون البيت';

  @override
  String get discTourHomeBody => 'تعرف عندك إيه، وإيه قرب يخلص، وصرفت كام.';

  @override
  String get discTourHealth => 'صحة ودوا العيلة';

  @override
  String get discTourHealthBody => 'مواعيد الجرعات وتنبيه قبل ما الدوا يخلص.';

  @override
  String get discTourOffers => 'عروض وتوفير';

  @override
  String get discTourOffersBody => 'عروض على اللي بيتك محتاجه.';

  @override
  String get discWhatCanI => 'أقدر أعمل إيه؟';

  @override
  String get discSendAnything =>
      'ابعت أي حاجة هنا (صورة، فويس، رسالة بنك، أو سؤال) وأنا أرتبها في مكانها.';

  @override
  String get discWelcomeSafety =>
      '🔒 بياناتك معزولة عن أي بيت تاني، وأي مشاركة مقفولة لحد ما تفتحها.';

  @override
  String get discButtonExpense => 'جرّب تسجّل مصروف';

  @override
  String get discButtonTour => 'جولة سريعة';

  @override
  String get discExampleExpense => 'صرفت ٥٠ على المواصلات';

  @override
  String get discExampleShopping => 'ضيف لبن وعيش لقايمة التسوق';

  @override
  String get discExampleMedicine => 'فكّرني بدوا الضغط كل يوم ٩ الصبح';

  @override
  String get discExampleMeal => 'أطبخ إيه من اللي عندي؟';

  @override
  String get discExampleAppointment => 'عندي ميعاد دكتور الخميس ٦ المغرب';

  @override
  String get discExampleMonth => 'صرفت كام الشهر ده؟';

  @override
  String get heldReasonLowValue => 'ماكنتش متأكد إنها تستاهل أقاطعك';

  @override
  String get heldReasonFasting => 'استنيت لحد المغرب وإنت صايم';

  @override
  String twinSpendStore(String name, int percent) {
    return 'أغلب مشتريات البقالة من $name ($percent٪ من أيام الشرا)';
  }

  @override
  String twinSpendSmall(String name, String amount) {
    return 'مبالغ صغيرة بتتكرر عند $name: حوالي $amount في الشهر';
  }

  @override
  String twinSpendDay(String day, int percent) {
    return 'الصرف بيعلى يوم $day: $percent٪ من المصاريف اليومية';
  }

  @override
  String twinEvidenceSpend(int count) {
    return 'اتسجل صرف في $count أيام';
  }

  @override
  String get tasteTitle => 'الأكل: بيحب ومابيحبش';

  @override
  String get tasteBody =>
      'بتتراعى في اقتراحات الأكل بس، من غير أسماء. مفيش أكل ممنوع.';

  @override
  String get tasteEmpty => 'لسه مفيش حاجة متسجلة.';

  @override
  String get tasteFailed => 'ماقدرتش أقرا الأذواق دلوقتي.';

  @override
  String tasteLikes(String item) {
    return 'بيحب: $item';
  }

  @override
  String tasteDislikes(String item) {
    return 'مش على ذوقه: $item';
  }

  @override
  String get tasteAddLike => 'ضيف أكلة محبوبة';

  @override
  String get tasteAddDislike => 'ضيف أكلة مش على الذوق';

  @override
  String get tasteHint => 'مثلاً: ملوخية';

  @override
  String get glTitle => 'السكر والأنسولين';

  @override
  String get glNotMedical => 'زاد مش جهاز طبي ومش بديل عن الدكتور أو الطوارئ.';

  @override
  String get glIntro =>
      'سجّل قياساتك وجرعاتك، وزاد يراقب معاك وينبهك على الحدود اللي دكتورك قالها، ويجهز البيانات للدكتور. زاد مابيشخّصش ومابيقترحش جرعة.';

  @override
  String get glTurnOn => 'شغّل المتابعة';

  @override
  String get glTurnOff => 'اقفل المتابعة';

  @override
  String get glTurnOffAsk =>
      'تقفل المتابعة؟ اللي سجلته بيفضل، ومحدش هيشوفه غيرك.';

  @override
  String get glGuardianOnly => 'ولي أمرك هو اللي يشغّل المتابعة ويظبطها.';

  @override
  String get glChooseUnit =>
      'اختار وحدة جهازك (mg/dL أو mmol/L) من الإعدادات الأول.';

  @override
  String get glAlertOff =>
      'تنبيه الخطر مش شغال. دخّل حد الواطي وحد العالي زي ما دكتورك قال.';

  @override
  String get glAddReading => 'سجّل قياس';

  @override
  String get glAddDose => 'سجّل جرعة';

  @override
  String get glAte => 'أكلت';

  @override
  String get glReadings => 'القياسات';

  @override
  String get glDoses => 'الجرعات';

  @override
  String get glNoReadings => 'لسه مفيش قياسات.';

  @override
  String get glNoDoses => 'لسه مفيش جرعات.';

  @override
  String get glRegimen => 'الأنسولين من الروشتة';

  @override
  String get glAddRegimen => 'ضيف أنسولين من الروشتة';

  @override
  String get glFromPrescription =>
      'اكتب اللي في روشتتك زي ما هو. زاد مابيحسبش ولا بيغيّر أي رقم.';

  @override
  String get glKindMeal => 'قبل الأكل';

  @override
  String get glKindLong => 'طويل المفعول';

  @override
  String get glInsulinName => 'اسم الأنسولين';

  @override
  String get glPrescribedUnits => 'الوحدات في الروشتة';

  @override
  String get glAddTime => 'ضيف ميعاد';

  @override
  String get glPenOpened => 'القلم أو الفيال اتفتح يوم';

  @override
  String get glPenValidDays => 'صلاحيته بعد الفتح بالأيام (من النشرة)';

  @override
  String glPenExpired(String name) {
    return '$name: عدّت المدة اللي كتبتها بعد فتح القلم. راجع النشرة أو الصيدلي.';
  }

  @override
  String glPenUntil(String date) {
    return 'القلم لحد $date';
  }

  @override
  String get glUnitsTaken => 'الوحدات اللي أخدتها فعلاً';

  @override
  String glUnitsCount(String units) {
    return '$units وحدة';
  }

  @override
  String get glUnitsInvalid => 'اكتب عدد الوحدات.';

  @override
  String get glSite => 'مكان الحقن';

  @override
  String glLastSite(String site) {
    return 'آخر مكان سجلته: $site';
  }

  @override
  String get glSiteAbdomenLeft => 'البطن شمال';

  @override
  String get glSiteAbdomenRight => 'البطن يمين';

  @override
  String get glSiteThighLeft => 'الفخذ الشمال';

  @override
  String get glSiteThighRight => 'الفخذ اليمين';

  @override
  String get glSiteArmLeft => 'الدراع الشمال';

  @override
  String get glSiteArmRight => 'الدراع اليمين';

  @override
  String get glSiteButtockLeft => 'الأرداف شمال';

  @override
  String get glSiteButtockRight => 'الأرداف يمين';

  @override
  String glDuplicate(int minutes) {
    return 'سجّلت جرعة من $minutes دقيقة، متأكد؟';
  }

  @override
  String get glValue => 'الرقم';

  @override
  String get glValueInvalid => 'اكتب الرقم زي ما هو على الجهاز.';

  @override
  String glUnusual(String value, String unit) {
    return '$value $unit رقم بره المعتاد. هو ده اللي على الجهاز؟';
  }

  @override
  String get glCtxFasting => 'صايم';

  @override
  String get glCtxBeforeMeal => 'قبل الأكل';

  @override
  String get glCtxAfterMeal => 'بعد الأكل';

  @override
  String get glCtxBedtime => 'قبل النوم';

  @override
  String get glCtxOther => 'وقت تاني';

  @override
  String get glConfirmPhotoTitle => 'أكّد القراءة';

  @override
  String get glConfirmPhotoBody =>
      'راجع الرقم والوحدة والوقت على الجهاز. مش هيتحفظ غير لما تأكد.';

  @override
  String get glConfirmSave => 'أيوه، احفظ';

  @override
  String get glSave => 'حفظ';

  @override
  String get glCancel => 'إلغاء';

  @override
  String get glYes => 'أيوه';

  @override
  String get glNo => 'لأ';

  @override
  String get glRemove => 'امسح';

  @override
  String get glRemoveAsk => 'تمسح التسجيل ده؟';

  @override
  String get glClear => 'شيل التاريخ';

  @override
  String get glNotSet => 'مش محدد';

  @override
  String get glSaveFailed => 'ماتحفظش. اتأكد من النت وجرّب تاني.';

  @override
  String get glLoadFailed => 'ماقدرتش أقرا البيانات دلوقتي.';

  @override
  String get glOfflineCopy => 'دي النسخة اللي على الموبايل.';

  @override
  String get glSettings => 'إعدادات المتابعة';

  @override
  String get glUnit => 'وحدة الجهاز';

  @override
  String get glLimitsFromDoctor =>
      'الحدود تتاخد من دكتورك. زاد مابيحطش أرقام من عنده.';

  @override
  String get glLowLimit => 'حد الهبوط الخطر';

  @override
  String get glHighLimit => 'حد الارتفاع الخطر';

  @override
  String get glDoctorInstructions => 'تعليمات دكتوري وقت الهبوط أو الارتفاع';

  @override
  String get glDoctorPhone => 'رقم الدكتور';

  @override
  String get glEmergencyPhone => 'رقم الطوارئ';

  @override
  String get glContactPhone => 'رقمي (يتصل بيه المرافق)';

  @override
  String get glMealCheckMinutes =>
      'اسألني «أكلت؟» بعد جرعة الأكل بكام دقيقة (فاضي = لأ)';

  @override
  String get glHba1cEvery => 'التحليل التراكمي كل كام شهر';

  @override
  String get glLastHba1c => 'آخر تحليل تراكمي';

  @override
  String get glNextCheckup => 'ميعاد الكشف الجاي';

  @override
  String get glSleepOptIn => 'قارن القياسات بمواعيد نومي';

  @override
  String get glLimitsInvalid =>
      'راجع الوحدة والحدود: العالي لازم يكون أكبر من الواطي.';

  @override
  String get glRemindersInvalid => 'الدقايق من ١٥ لـ٣٦٠، والشهور من ١ لـ١٢.';

  @override
  String get glSharing => 'مين يشوف';

  @override
  String get glSharingBody =>
      'مقفول لحد ما تختار بالاسم، وتقدر تلغي في أي وقت. مابيظهرش في جروب العيلة ولا تليجرام الجماعي.';

  @override
  String get glAlertNeedsInternet =>
      'تنبيه الخطر على موبايلك شغال من غير نت، لكن إشعار المرافق محتاج نت.';

  @override
  String get glNoOneToChoose => 'مفيش حد بالغ في عيلتك له حساب لسه.';

  @override
  String get glUnnamed => 'فرد من العيلة';

  @override
  String get glCanSee => 'يشوف قياساتي وجرعاتي';

  @override
  String get glGetsAlerts => 'ويجيله إشعار لو قياسي عدّى الحد';

  @override
  String get glChannelAlerts => 'تنبيهات السكر';

  @override
  String glDangerTitle(String value) {
    return 'قياسك $value';
  }

  @override
  String get glDoctorSays => 'تعليمات دكتورك:';

  @override
  String get glMeasureAgainHint =>
      'قيس تاني، ولو محتاج كلّم دكتورك أو الطوارئ.';

  @override
  String get glPastLow => 'القياس وصل لحد الهبوط اللي دكتورك قاله. خليك هادي.';

  @override
  String get glPastHigh =>
      'القياس وصل لحد الارتفاع اللي دكتورك قاله. خليك هادي.';

  @override
  String get glCallDoctor => 'اتصل بالدكتور';

  @override
  String get glCallEmergency => 'اتصل بالطوارئ';

  @override
  String get glMeasureAgain => 'قيس تاني';

  @override
  String get glCareTitle => 'اللي بطمّن عليهم';

  @override
  String glNeedsCheck(String name) {
    return '$name محتاج تتأكد منه';
  }

  @override
  String get glCall => 'اتصل بيه';

  @override
  String get glCheckedOnThem => 'اطمنت عليه';

  @override
  String get glNoOneSharedWithMe => 'محدش شاركك قياساته.';

  @override
  String get glChildTracking => 'متابعة السكر لابني';

  @override
  String get glAteQuestion => 'أكلت؟';

  @override
  String get glAteQuestionBody =>
      'سجّلت جرعة قبل الأكل ومفيش أكل متسجل بعدها. من غير أكل ممكن السكر يهبط. لو أكلت دوس «أكلت».';

  @override
  String get glChannelChecks => 'تذكيرات متابعة السكر';

  @override
  String get glPhoto => 'صوّر الجهاز';

  @override
  String get glPhotoPrivacy =>
      'صورة الجهاز بتتقري بخدمة مدفوعة بس ومابتتحفظش، ومفيش حاجة بتتسجل غير لما تأكد.';

  @override
  String get glUnclear => 'الصورة مش واضحة. اكتب الرقم بإيدك.';

  @override
  String get glOtherUnit =>
      'الوحدة في الصورة غير اللي مختارها. راجع الجهاز واكتب الرقم بإيدك.';

  @override
  String get prayerTitle => 'الصلاة ورمضان';

  @override
  String get prayerFajr => 'الفجر (والإمساك)';

  @override
  String get prayerSunrise => 'الشروق';

  @override
  String get prayerDhuhr => 'الظهر';

  @override
  String get prayerAsr => 'العصر';

  @override
  String get prayerMaghrib => 'المغرب (الفطار)';

  @override
  String get prayerIsha => 'العشا';

  @override
  String get prayerFromPhone =>
      'محسوبة على موبايلك من مكانه. المكان مابيتبعتش.';

  @override
  String get prayerFromCapital =>
      'دي مواقيت عاصمة بلدك. فعّل المكان من «أماكني» عشان تبقى لمكانك.';

  @override
  String get prayerCheck =>
      'الحساب تقريبي بالدقيقة. قارنه بأذان مسجدك وظبطه بالزايد والناقص.';

  @override
  String get prayerHanafi => 'العصر على المذهب الحنفي';

  @override
  String get prayerIftarAlert => 'نبّهني على المغرب';

  @override
  String get prayerSuhoorAlert =>
      'نبّهني على السحور (ميعاد البيت، أو قبل الفجر بـ٤٥ دقيقة)';

  @override
  String get prayerThirstTitle => 'عشان العطش في الصيام';

  @override
  String get prayerThirstBody =>
      'في السحور خفّف المالح والمخلل والكافيين والحلو التقيل. المية والزبادي والخيار والفاكهة بيساعدوا. ووزّع المية على فترات من المغرب للفجر. لو عندك مرض مزمن أو دوا أو حمل، اسأل دكتورك عن الصيام ومواعيد الدوا.';

  @override
  String get prayerChannel => 'زاد — الفطار والسحور';

  @override
  String get prayerIftarTitle => 'المغرب أذّن';

  @override
  String get prayerIftarBody => 'ابدأ بمية وتمر على مهلك';

  @override
  String get prayerSuhoorTitle => 'وقت السحور';

  @override
  String get prayerSuhoorBody => 'كُل قبل ما الفجر يأذّن';

  @override
  String get glPatterns => 'ملاحظات الشهر';

  @override
  String glPatternsNotEnough(int min, int count) {
    return 'لسه مفيش كفاية. محتاج $min قياس على الأقل في آخر شهر، وعندك $count.';
  }

  @override
  String get glPatternsNone => 'مفيش حاجة متكررة ظاهرة في قياسات الشهر ده.';

  @override
  String get glSlotNight => 'آخر الليل';

  @override
  String get glSlotMorning => 'الصبح';

  @override
  String get glSlotMidday => 'الضهر';

  @override
  String get glSlotEvening => 'المغرب والليل';

  @override
  String glNoteAverage(String slot, String average, int count) {
    return 'ملاحظة ($slot): متوسط قياساتك $average من $count قياس.';
  }

  @override
  String glNoteHigh(String slot, int high, int count) {
    return 'ملاحظة ($slot): $high من $count قياس كانوا عند حد العالي أو فوقه.';
  }

  @override
  String glNoteLow(String slot, int low, int count) {
    return 'ملاحظة ($slot): $low من $count قياس كانوا عند حد الواطي أو تحته.';
  }

  @override
  String glNoteSleep(int inSleep, int total) {
    return 'ملاحظة: $inSleep من $total قياس بره حدودك كانوا في وقت نومك المعتاد.';
  }

  @override
  String get glRegularityTitle => 'الجرعات المتسجلة في آخر شهر';

  @override
  String glRegularity(String name, int doses, int days, int perDay) {
    return '$name: $doses جرعة متسجلة في $days يوم (الوصفة: $perDay في اليوم).';
  }

  @override
  String glRegularityNoTimes(String name, int doses, int days) {
    return '$name: $doses جرعة متسجلة في $days يوم.';
  }

  @override
  String get glHba1cReminder => 'ميعاد تحليل السكر التراكمي';

  @override
  String get glCheckupReminder => 'ميعاد الكشف عند الدكتور';

  @override
  String glCareReminderBody(String day) {
    return 'يوم $day.';
  }

  @override
  String glHba1cNext(String day) {
    return 'التحليل التراكمي الجاي: $day';
  }

  @override
  String glHba1cOverdue(String day) {
    return 'ميعاد التحليل التراكمي كان $day. لو عملته، سجّل تاريخه في الإعدادات.';
  }

  @override
  String glCheckupOn(String day) {
    return 'ميعاد الكشف: $day';
  }

  @override
  String get glReportShare => 'شارك تقرير الشهر (PDF)';

  @override
  String get glReportPrivacy =>
      'التقرير بيتعمل على موبايلك، ومحدش بياخده غير لو إنت شاركته.';

  @override
  String get glReportTitle => 'تقرير السكر والأنسولين';

  @override
  String glReportPeriod(String from, String to) {
    return 'من $from لحد $to';
  }

  @override
  String get glReportFailed => 'التقرير ماتعملش. جرّب تاني.';

  @override
  String get hcTitle => 'حالتي الصحية';

  @override
  String get hcIntro =>
      'بيأثر على ترتيب اقتراحات الأكل بس، من غير ما يمنع حاجة. اللي بيروح للذكاء الاصطناعي تفضيل مختصر من غير اسمك ولا تشخيص ولا تاريخ.';

  @override
  String get hcDiabetes => 'عندي سكر';

  @override
  String get hcHypertension => 'عندي ضغط';

  @override
  String get hcAllergy => 'عندي حساسية من أكل';

  @override
  String get hcPregnancy => 'حمل';

  @override
  String get hcAllergens => 'من إيه؟';

  @override
  String get hcAllergenMilk => 'لبن';

  @override
  String get hcAllergenEggs => 'بيض';

  @override
  String get hcAllergenPeanuts => 'فول سوداني';

  @override
  String get hcAllergenNuts => 'مكسرات';

  @override
  String get hcAllergenWheat => 'قمح وجلوتين';

  @override
  String get hcAllergenFish => 'سمك';

  @override
  String get hcAllergenShellfish => 'جمبري ومأكولات بحرية';

  @override
  String get hcAllergenSesame => 'سمسم';

  @override
  String get hcAllergenSoy => 'صويا';

  @override
  String get hcAllergyWarning =>
      'الاقتراحات مش ضمان: راجع المكونات بنفسك دايماً.';

  @override
  String get hcSaveFailed => 'ماتحفظش. الخانة دي للكبار بس، ومحتاجة نت.';

  @override
  String get rmFasting => 'أنا صايم';

  @override
  String get rmWaterAlert => 'فكّرني أشرب مية من المغرب للفجر';

  @override
  String get rmWaterHint => 'بتشتغل في رمضان، أو لما «أنا صايم» تبقى مفتوحة';

  @override
  String get rmWaterTitle => 'اشرب مية';

  @override
  String get rmWaterBody => 'كوباية على مهلك قبل الفجر';

  @override
  String rmEasyOn(String items) {
    return 'من مخزنكم، خففوا منه في السحور: $items';
  }

  @override
  String rmPrefer(String items) {
    return 'ومن مخزنكم، ينفعوا في السحور: $items';
  }

  @override
  String get rmMedsTitle => 'عندك مواعيد دوا في وقت الصيام';

  @override
  String get rmMedsBody =>
      'اسأل دكتورك عنها، وماتغيّرش ميعاد من نفسك. تذكيرات الدوا زي ما هي.';

  @override
  String get rmOpenPharmacy => 'افتح الصيدلية';

  @override
  String get rmFamilyTitle => 'سحور البيت';

  @override
  String get rmFamilyNone => 'لسه الميعاد ما اتحددش';

  @override
  String rmFamilyTime(String time) {
    return 'الميعاد: $time';
  }

  @override
  String rmFamilySuggest(String time) {
    return 'اقتراح يناسب أكتر ناس: $time';
  }

  @override
  String get rmFamilySet => 'حدد الميعاد';

  @override
  String get rmFamilyUse => 'اعتمد الاقتراح';

  @override
  String rmNotSuit(String names) {
    return 'الميعاد ده ما يناسبش $names';
  }

  @override
  String rmUnknown(int count) {
    return 'أفراد لسه ما قالوش بينامو إمتى: $count. اسألوهم.';
  }

  @override
  String get rmBeforeFajr => 'السحور لازم يبقى قبل الفجر';

  @override
  String get rmSaveFailed => 'ماتحفظش. محتاج نت.';

  @override
  String get rmPlanTitle => 'نومك حوالين السحور';

  @override
  String get rmPlanAsk =>
      'قول لزاد بتنام وتصحى إمتى في العادي. من غير كده مش هنخمّن.';

  @override
  String get rmPlanSet => 'حدد مواعيد نومي';

  @override
  String get rmPlanBed => 'بتنام في العادي إمتى؟';

  @override
  String get rmPlanWake => 'وبتصحى إمتى؟';

  @override
  String rmPlanFirst(String from, String to) {
    return 'نام من $from لحد $to';
  }

  @override
  String rmPlanSecond(String from, String to) {
    return 'وبعد الفجر من $from لحد $to';
  }

  @override
  String rmPlanNap(int minutes) {
    return 'وقيلولة حوالي $minutes دقيقة بعد الضهر';
  }

  @override
  String rmPlanBusy(String time) {
    return 'أول ميعاد عليك الصبح: $time';
  }

  @override
  String get rmSleepRange =>
      'النوم من ٨ بالليل لـ٣ الفجر، والصحيان من ٤ لـ١٢ الضهر';

  @override
  String get rxTitle => 'رادار الصيدليات';

  @override
  String get rxIntro => 'أقرب الصيدليات المفتوحة حواليك، حتى وانت مسافر.';

  @override
  String get rxTravel =>
      'مسافر؟ خد معاك دوا يكفّي السفرية وزيادة، ومعاك الروشتة. لو بتاخد إنسولين وفيه فرق توقيت، اسأل دكتورك على المواعيد.';

  @override
  String get rxMedicine => 'اسم الدوا (اختياري)';

  @override
  String get rxFind => 'دوّر حواليا';

  @override
  String get rxWebToo => 'ودوّر في صفحات الويب عن الدوا';

  @override
  String get rxNoLocation => 'محتاج مكانك عشان أعرف أقرب صيدلية.';

  @override
  String get rxFailed => 'مقدرتش أدوّر دلوقتي. جرّب تاني.';

  @override
  String get rxNone => 'ملقيتش صيدليات حواليك.';

  @override
  String get rxOpen24 => 'مفتوحة ٢٤ ساعة';

  @override
  String get rxOpenNow => 'مفتوحة دلوقتي';

  @override
  String get rxClosedNow => 'مقفولة دلوقتي';

  @override
  String get rxUnknownHours => 'المواعيد غير محددة — اتصل للتأكد قبل المشوار';

  @override
  String rxToday(String hours) {
    return 'النهارده: $hours';
  }

  @override
  String get rxSourceOfficial => 'المواعيد من موقع الصيدلية';

  @override
  String get rxSourceOsm => 'المواعيد من OpenStreetMap';

  @override
  String get rxSourceGoogle => 'المواعيد من Google';

  @override
  String get rxAttribution =>
      'بيانات الأماكن: © مساهمي OpenStreetMap، وبعضها من Google.';

  @override
  String rxSold(String week) {
    return 'إشارة: اتباع هنا، أسبوع $week (من فاتورة عميل)';
  }

  @override
  String rxFound(String week) {
    return 'إشارة: حد لقى الدوا هنا، أسبوع $week';
  }

  @override
  String rxSeenOpen(String week) {
    return 'إشارة: حد لقاها مفتوحة، أسبوع $week';
  }

  @override
  String rxVisited(String week) {
    return 'إشارة: حد كان عندها، أسبوع $week';
  }

  @override
  String get rxCallFirst => 'اتصل للتأكد قبل المشوار.';

  @override
  String get rxSightings => 'الدوا ده اتشاف في مدينتك';

  @override
  String get rxWeb => 'من البحث، مش تأكيد';

  @override
  String get rxNeverAvailable =>
      'زاد مايقدرش يضمن إن الدوا موجود، ومابيقترحش دوا غيره. المادة الفعالة تتسأل للصيدلي بس.';

  @override
  String get rxCall => 'اتصل';

  @override
  String get rxMap => 'الخريطة';

  @override
  String get rxFoundOpen => 'لقيتها مفتوحة';

  @override
  String get rxFoundIt => 'لقيت الدوا';

  @override
  String get rxShareTitle => 'أساعد غيري يلاقي الدوا';

  @override
  String get rxShareBody =>
      'مقفولة لحد ما تفتحها. بيتشارك: اسم الدوا من فاتورة الصيدلية، واسم الصيدلية، والمدينة، والأسبوع. ولما تقرب من صيدلية وتنبيهات الشارع شغالة: إن حد كان عندها. من غير اسمك ولا سعر ولا صورة ولا ساعة، وبتظهر بعد كام يوم. الأدوية النفسية وأدوية الإدمان والأمراض المنقولة والخصوبة والإجهاض مابتتشاركش. تقدر تقفلها في أي وقت، واللي اتشارك قبلها مجهول ومابيرجعلكش.';

  @override
  String get rxShareFirst => 'افتح «أساعد غيري يلاقي الدوا» الأول.';

  @override
  String get rxShareFailed => 'ماتحفظش. محتاج نت.';

  @override
  String get rxThanks => 'شكراً. هتظهر لغيرك بعد كام يوم.';

  @override
  String get rxSensitive => 'الدوا ده من الأدوية اللي مابتتشاركش.';

  @override
  String get rxNotSaved => 'ماقدرتش أسجلها دلوقتي.';

  @override
  String get psTitle => 'حاجتي أنا';

  @override
  String get psMenuSubtitle => 'ملاحظات وحاجات ومصاريف ليك إنت بس، متشفرة';

  @override
  String get psOnlyYou => 'اللي هنا ليك إنت بس، حتى إحنا مانقدرش نشوفه';

  @override
  String get psIntro =>
      'ملاحظات خاصة، حاجاتك، مصاريفك، ومتابعة الدورة. كله بيتشفر على موبايلك قبل ما يتحفظ.';

  @override
  String get psNotInBudget => 'المصاريف اللي هنا مابتدخلش ميزانية البيت.';

  @override
  String get psStart => 'فعّل المساحة';

  @override
  String get psRecoveryTitle => 'مفتاح الاسترجاع';

  @override
  String get psRecoveryExplain =>
      'ده المفتاح الوحيد اللي يرجّع بياناتك على موبايل جديد. انسخه واحفظه في مكان أمان برّه الموبايل.';

  @override
  String get psRecoveryWarning =>
      'لو ضاع المفتاح ومعاه الموبايل، البيانات دي راحت للأبد. إحنا مانقدرش نرجّعها.';

  @override
  String get psCopy => 'انسخ المفتاح';

  @override
  String get psCopied => 'اتنسخ';

  @override
  String get psSavedConfirm => 'حفظت المفتاح في مكان أمان';

  @override
  String get psPin => 'رقم سري (٤ إلى ٨ أرقام)';

  @override
  String get psPinAgain => 'الرقم السري تاني';

  @override
  String get psActivate => 'تفعيل';

  @override
  String get psRestoreExplain =>
      'المساحة دي متفعلة على حسابك. اكتب مفتاح الاسترجاع وحط رقم سري للموبايل ده.';

  @override
  String get psRestore => 'استرجاع';

  @override
  String get psMistyped => 'المفتاح ناقص أو فيه حرف غلط';

  @override
  String get psWrongKey => 'ده مش مفتاح المساحة دي';

  @override
  String get psFailed => 'ماقدرناش نوصل. اتأكد من النت وجرّب تاني.';

  @override
  String get psRetry => 'جرّب تاني';

  @override
  String get psUnlock => 'افتح';

  @override
  String get psWrongPin => 'الرقم غلط';

  @override
  String psPinWait(int seconds) {
    return 'استنى $seconds ثانية وجرّب تاني';
  }

  @override
  String get psForgotPin => 'نسيت الرقم السري';

  @override
  String get psStartOver => 'مفتاحي ضاع: امسح المساحة وابدأ من جديد';

  @override
  String get psDeleteSpace => 'امسح المساحة كلها';

  @override
  String get psDeleteSpaceConfirm =>
      'كل اللي في المساحة هيتمسح نهائياً من السيرفر ومن الموبايل ده. تكمّل؟';

  @override
  String get psShowKey => 'اعرض مفتاح الاسترجاع';

  @override
  String get psLock => 'اقفل';

  @override
  String get psTabNotes => 'ملاحظات';

  @override
  String get psTabItems => 'حاجاتي';

  @override
  String get psTabExpenses => 'مصاريفي';

  @override
  String get psTabCycle => 'الدورة';

  @override
  String get psEmptyNotes => 'مفيش ملاحظات';

  @override
  String get psEmptyItems => 'مفيش حاجات متسجلة';

  @override
  String get psEmptyExpenses => 'مفيش مصاريف متسجلة';

  @override
  String get psEmptyCycle => 'مفيش دورات متسجلة';

  @override
  String get psEmptyHint => 'دوس + للإضافة';

  @override
  String get psAdd => 'إضافة';

  @override
  String get psSave => 'حفظ';

  @override
  String get psCancel => 'إلغاء';

  @override
  String get psDelete => 'مسح';

  @override
  String get psDeleteConfirm => 'تمسح السطر ده؟';

  @override
  String get psNote => 'ملاحظة';

  @override
  String get psItemName => 'اسم الحاجة';

  @override
  String get psAmount => 'المبلغ';

  @override
  String get psExpenseWhat => 'في إيه';

  @override
  String psTotal(String total) {
    return 'المجموع الشهر ده: $total';
  }

  @override
  String psPeriodStart(String day) {
    return 'البداية: $day';
  }

  @override
  String psPeriodEnd(String day) {
    return 'النهاية: $day';
  }

  @override
  String get psPeriodEndOpen => 'النهاية: لسه';

  @override
  String get psSevere => 'الأعراض شديدة';

  @override
  String get psSymCramps => 'مغص';

  @override
  String get psSymHeadache => 'صداع';

  @override
  String get psSymBack => 'ألم ضهر';

  @override
  String get psSymFatigue => 'تعب';

  @override
  String get psSymMood => 'تغير المزاج';

  @override
  String get psSymBloating => 'انتفاخ';

  @override
  String get psSymNausea => 'غثيان';

  @override
  String get psSymDizzy => 'دوخة';

  @override
  String get psSymHeavy => 'نزيف غزير';

  @override
  String psEstimate(String day) {
    return 'الجاية (تقديري): حوالي $day';
  }

  @override
  String psEstimateRange(String from, String to) {
    return 'المدى المتوقع: من $from إلى $to';
  }

  @override
  String get psEstimateNeeds => 'سجلي بدايتين على الأقل عشان يظهر تقدير';

  @override
  String get psEstimateNote =>
      'ده تقدير بس: مش وسيلة منع حمل ولا تخطيط خصوبة ولا تشخيص.';

  @override
  String get psSeeDoctor => 'يستحسن تسألي دكتورة';

  @override
  String get psSupply => 'فكّرني بالمستلزمات قبل الميعاد';

  @override
  String get psSupplyHint => 'تذكير على الموبايل من غير أي تفاصيل على الشاشة';

  @override
  String get psReminderText => 'تذكير من زاد';

  @override
  String homeDealsCheaperBy(String amount) {
    return 'أرخص من آخر مرة بـ$amount';
  }

  @override
  String homeDealsPaid(String price, String name) {
    return 'دفعت $price في $name';
  }

  @override
  String get brainCardAnalysisTitle => 'تحليل زاد';

  @override
  String get brainCardAnalysisBody =>
      'مصاريفك رايحة فين وإيه اللي اتغير، بالأرقام';

  @override
  String get brainCardFamilyBody =>
      'مواعيد البيت ومهامه ودوا العيلة، في صفحة لوحدها';

  @override
  String get periodReportTitle => 'تقرير عن مدة';

  @override
  String get periodReportBody => 'أسبوع أو شهر أو ٣ شهور، للبيت أو لفرد';

  @override
  String get periodReportWeek => 'أسبوع';

  @override
  String get periodReportMonth => 'شهر';

  @override
  String get periodReportQuarter => '٣ شهور';

  @override
  String get periodReportEveryone => 'الكل';

  @override
  String get periodReportTotal => 'المصروف';

  @override
  String periodReportCount(int count) {
    return 'عدد العمليات: $count';
  }

  @override
  String periodReportRange(String from, String to) {
    return 'من $from لحد $to';
  }

  @override
  String periodReportChange(String pct) {
    return '$pct٪ عن المدة اللي قبلها';
  }

  @override
  String get periodReportTooFew =>
      'العمليات قليلة على إني أطلّع منها نسب أو مقارنة.';

  @override
  String get periodReportByCategory => 'حسب البند';

  @override
  String get periodReportByDay => 'يوم بيوم';

  @override
  String get periodReportShare => 'تنزيل أو مشاركة PDF';

  @override
  String get periodReportFailed => 'ماقدرتش أعمل الملف، جرّب تاني.';

  @override
  String get chefSceneWash => 'زاد بيغسل';

  @override
  String get chefSceneChop => 'زاد بيقطّع';

  @override
  String get chefSceneKnead => 'زاد بيعجن';

  @override
  String get chefSceneStir => 'زاد بيقلّب';

  @override
  String get chefScenePour => 'زاد بيضيف';

  @override
  String get chefSceneFry => 'زاد بيقلي';

  @override
  String get chefSceneBoil => 'على النار';

  @override
  String get chefSceneBake => 'في الفرن';

  @override
  String get chefSceneRest => 'سيبها ترتاح';

  @override
  String get chefSceneServe => 'وقت التقديم';

  @override
  String get chefSceneOther => 'زاد معاك';

  @override
  String get zadStatusNotOn => 'مش مفعّلة';

  @override
  String get zadStatusStreets => 'تنبيهات قرب المحلات';

  @override
  String get zadStatusSleep => 'تعلّم مواعيد النوم';

  @override
  String get zadStatusBankIdle =>
      'زاد مابيقراش إشعارات البنك. لو شغّلتها مشترياتك تتسجل لوحدها.';

  @override
  String get zadStatusStreetsIdle =>
      'تذكير بنواقص البيت وانت معدّي جنب ماركت أو صيدلية.';

  @override
  String get zadStatusStreetsNoLocation =>
      'الموقع مقفول أو مرفوض، فتنبيهات المحلات واقفة.';

  @override
  String get zadStatusSleepOk =>
      'من أوقات قفل الشاشة بالليل، عشان زاد مايبعتش وإنت نايم.';

  @override
  String get zadStatusSleepIdle =>
      'من أوقات قفل الشاشة بالليل. محتاج إذن قراءة الإشعارات.';

  @override
  String get zadStatusSleepNoAccess =>
      'مفعّل، بس مابيسجلش حاجة من غير إذن قراءة الإشعارات.';

  @override
  String get zadStatusTurnOn => 'شغّلها';

  @override
  String get zadStatusTurnOff => 'اقفلها';

  @override
  String get zadStatusTurnOffSettings => 'اقفلها من الإعدادات';

  @override
  String get zadStatusYourCall => 'إنت اللي بتشغّل وبتقفل، في أي وقت.';

  @override
  String get activationStreetsFailed =>
      'ماقدرتش أشغّلها دلوقتي. جرّب تاني من «أماكني».';

  @override
  String activationReminderTitle(String what) {
    return 'افتح $what';
  }

  @override
  String get activationReminderBody =>
      'كانت شغالة ووقفت. افتح زاد لو عاوزها ترجع.';

  @override
  String get zadStatusApps => 'قراءة تطبيقاتك';

  @override
  String get zadStatusAppsOk => 'زاد بيقرا من التطبيقات اللي اخترتها.';

  @override
  String get zadStatusAppsIdle =>
      'ولا تطبيق متختار. البنك ورسايل SMS ليهم صفهم فوق.';

  @override
  String get zadStatusChoose => 'اختار';

  @override
  String get appChoiceTitle => 'زاد يقرا من إيه؟';

  @override
  String get appChoiceAskBody =>
      'زاد دلوقتي بيقرا إشعارات تطبيق الرسايل والبنوك اللي يعرفها بس. أي تطبيق تاني (توصيل، متاجر، أبشر، أو بنك مش من اللي يعرفهم) مابيتقريش غير لو اخترته.';

  @override
  String get appChoiceAlways =>
      'تطبيق الرسايل SMS والبنوك اللي زاد يعرفها بتتقري طول ما الإذن مفتوح. لو بنكك تطبيقه مابيسجلش، اختاره من تحت.';

  @override
  String get appChoiceOffByDefault =>
      'أي تطبيق تاني مقفول لحد ما تفتحه. اسمه بس بيتحفظ على موبايلك عشان يتعرض لك هنا.';

  @override
  String get appChoiceNeverChat =>
      'تطبيقات الشات زي واتساب وتليجرام مابتتقريش خالص، وأكواد التأكيد (OTP) مابتتبعتش.';

  @override
  String get appChoiceWhatIsSent =>
      'الفرز على الموبايل: اللي فيه مبلغ أو عملية مرفوضة أو معلقة أو عرض أو موعد أو نتيجة أو شحنة أو ورقة حكومية، وأي رسالة من تطبيق بنك معروف حتى من غير مبلغ، بيتبعت لسيرفر زاد والمساعد الذكي (Google Gemini أو Groq)، وبتتحفظ منه نسخة متغطية الأرقام لحد ما تمسح حسابك.';

  @override
  String get appChoiceAbsher =>
      'من تطبيق أبشر: النوع والتاريخ بس، من غير أرقام هوية أو لوحة أو كود.';

  @override
  String get appChoiceChildNothing => 'حساب الطفل مابيتقريلوش أي إشعار.';

  @override
  String get appChoiceChild => 'حساب الطفل مابيتقريلوش أي إشعار.';

  @override
  String get appChoiceNeedsAccess =>
      'محتاج إذن قراءة الإشعارات عشان أي اختيار يشتغل.';

  @override
  String get appChoiceSuggested => 'مقترح من اللي عندك';

  @override
  String get appChoiceOthers => 'تطبيقات بعتتلك إشعارات';

  @override
  String get appChoiceEmpty =>
      'لسه مفيش تطبيقات تتعرض. أي تطبيق يبعت إشعار هيظهر هنا.';

  @override
  String get bankDiscloseReads =>
      'بيتقري، حتى والتطبيق مقفول: إشعارات تطبيق الرسايل SMS، والبنوك اللي زاد يعرفها، والتطبيقات اللي تختارها بس.';

  @override
  String get bankDiscloseSends =>
      'اللي يخصك منها (مبلغ، عملية، عرض، موعد، شحنة) عنوانه ونصه بيتبعتوا لسيرفر زاد، والمساعد الذكي (Google Gemini أو Groq)، وتيليجرام لو رابطه.';

  @override
  String get bankDiscloseWhy =>
      'ليه: عشان يسجّل مصروفك ويفكّرك باللي يخصك. مابنبيعوش ولا بنستخدمه في الإعلانات.';

  @override
  String get bankDiscloseOtp => 'أكواد التأكيد (OTP) بيتجاهلها.';

  @override
  String get bankDiscloseOff => 'تقدر تقفله في أي وقت من إعدادات الموبايل.';

  @override
  String get bankDiscloseMore => 'التفاصيل كاملة';

  @override
  String get bankWaitingFirst => 'مفعّل • في انتظار أول إشعار';

  @override
  String get presenceTitle => 'مين في البيت';

  @override
  String get presenceShare => 'شارك حالتي مع العيلة';

  @override
  String get presenceShareNote => 'في البيت ولا برا بس. موقعك مابيتبعتش لحد.';

  @override
  String get presenceHome => 'في البيت 🏠';

  @override
  String get presenceAway => 'برا البيت 🚗';

  @override
  String get presenceAsleep => 'في البيت — نايم 😴';

  @override
  String get presenceUnknown => 'مش معروف';

  @override
  String get presenceSomeone => 'حد من العيلة';

  @override
  String get presenceSaveWifi => 'احفظ واي فاي البيت';

  @override
  String get presenceUpdateWifi => 'حدّث واي فاي البيت';

  @override
  String get presenceWifiSaved => 'اتحفظ واي فاي البيت';

  @override
  String get presenceNoWifi => 'اتوصّل بواي فاي البيت وشغّل الموقع وجرّب تاني';

  @override
  String get presenceLocationWhy =>
      'عشان زاد يعرف إنك في البيت، أندرويد محتاج إذن الموقع أثناء استخدام التطبيق: يقرا واي فاي البيت، ويقارن مكانك على موبايلك بس. مكانك مابيتبعتش.';

  @override
  String get presenceContinue => 'كمّل';

  @override
  String get presenceFailed => 'معرفتش أعمل ده، جرّب تاني';

  @override
  String get bankDiscloseTls =>
      'بياناتك مشفّرة وهي في الطريق بمعيار الأمان العالمي (TLS).';

  @override
  String get brainStatusTitle => 'حالة زاد';

  @override
  String get brainStatusConnected => 'الاتصال شغال';

  @override
  String get brainStatusOffline => 'مش قادر أوصل لزاد دلوقتي';

  @override
  String get brainStatusChecking => 'بشوف الحالة…';

  @override
  String get brainStatusNotifications => 'الإشعارات';

  @override
  String get brainStatusBank => 'قراية رسايل البنك';

  @override
  String get brainStatusAllowed => 'مسموح';

  @override
  String get brainStatusAllow => 'اسمح';

  @override
  String brainStatusQuota(int percent) {
    return 'استخدمت $percent٪ من رصيد النهارده';
  }

  @override
  String get brainMapTabSections => 'الأقسام';

  @override
  String get brainMapTabNetwork => 'الناس والأماكن';

  @override
  String brainNotesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملاحظة',
      many: '$count ملاحظة',
      few: '$count ملاحظات',
      two: 'ملاحظتين',
      one: 'ملاحظة واحدة',
      zero: 'مفيش ملاحظات',
    );
    return '$_temp0';
  }

  @override
  String get hcBadgeDiabetes => 'سكر';

  @override
  String get hcBadgeHypertension => 'ضغط';

  @override
  String get hcBadgeAllergy => 'حساسية أكل';

  @override
  String get hcBadgePregnancy => 'حمل';

  @override
  String get hcMenuSubtitle => 'اللي زاد ياخده في حسابه في الأكل';
}

/// The translations for Arabic, as used in Saudi Arabia (`ar_SA`).
class ZadL10nArSa extends ZadL10nAr {
  ZadL10nArSa() : super('ar_SA');

  @override
  String get splashSlogan => 'تدبير ذكي لبيت هادئ';

  @override
  String get splashPrivacy => 'خصوصية بياناتك أولوية، دائماً';

  @override
  String get languageEnglishPreview =>
      'الإنجليزي للحين ينترجم — شاشات كثير بتظل عربي لين يخلص.';

  @override
  String get languageTurkishPreview =>
      'التركي للحين جديد — شاشات كثير بتظل عربي لين يخلص.';

  @override
  String get authSignOutBody => 'بنحتاجك تدخل مرة ثانية عشان توصل لحساباتك.';

  @override
  String get commonWait => 'لحظة';

  @override
  String get authErrorInvalidCredentials => 'الإيميل أو كلمة السر مو صحيحة.';

  @override
  String get authErrorEmailTaken =>
      'الإيميل هذا مسجّل من قبل. جرّب تدخل فيه، أو غيّر كلمة السر.';

  @override
  String get authErrorInvalidEmail => 'الإيميل هذا شكله مو صحيح.';

  @override
  String get authErrorEmailNotConfirmed =>
      'للحين تحتاج تأكّد الإيميل. شوف رسائلك على الرابط اللي أرسلناه.';

  @override
  String get authErrorRateLimited =>
      'جرّبت مرات كثير في وقت قصير. انتظر شوي وحاول مرة ثانية.';

  @override
  String get authErrorSignupDisabled => 'التسجيل مقفل الحين.';

  @override
  String get authErrorUserBanned => 'الحساب هذا موقوف.';

  @override
  String get authErrorOffline => 'ما فيه اتصال بالنت — الدخول يحتاج نت.';

  @override
  String get authErrorServer => 'الخدمة ما ترد الحين. حاول مرة ثانية بعد شوي.';

  @override
  String get authErrorUnknown => 'صار خطأ ما توقعناه. حاول مرة ثانية.';

  @override
  String authSignOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'فيه $count عمليات للحين ما انرسلت للسيرفر. لو طلعت الحين ما بتنرسل. الأفضل تنتظر لين يرجع النت.',
      one:
          'فيه $count عملية للحين ما انرسلت للسيرفر. لو طلعت الحين ما بتنرسل. الأفضل تنتظر لين يرجع النت.',
    );
    return '$_temp0';
  }

  @override
  String get paywallBasicPerkNoAds => 'بدون إعلانات أبد';

  @override
  String get paywallNoPlayTitle => 'Google Play مو متاح';

  @override
  String get paywallNoPlayBody =>
      'الاشتراك يتم من Google Play. لو زاد مثبّت من ملف مو من المتجر، نزّله من Google Play وبعدها اشترك من هنا.';

  @override
  String get paywallNotOnPlayTitle => 'الباقة للحين مو على المتجر';

  @override
  String get paywallNotOnPlayBody =>
      'الباقة هذي للحين ما تفعّلت على Google Play. جرّب مرة ثانية قريب.';

  @override
  String paywallStatePlan(String plan) {
    return 'خطتك الحين: $plan';
  }

  @override
  String get paywallStateInvite => 'اختر الباقة اللي تناسب بيتك';

  @override
  String get navMyFamily => 'عائلتي';

  @override
  String get pulseOneSaved => 'شي واحد محفوظ';

  @override
  String get pulseTwoSaved => 'شيئين محفوظين';

  @override
  String pulseFewSaved(int n) {
    return '$n أشياء محفوظة';
  }

  @override
  String pulseManySaved(int n) {
    return '$n شي محفوظ';
  }

  @override
  String pulseOffline(String what) {
    return 'ما فيه نت — $what وبتنرسل أول ما يرجع النت';
  }

  @override
  String get pulseThinking => 'زاد يفكّر…';

  @override
  String get pulseSyncing => 'نزامن…';

  @override
  String get authPreparingAccount => 'نجهّز حسابك…';

  @override
  String get shareTooLarge =>
      'الملف أكبر من إن زاد يقراه مرة وحدة — أرسله أصغر';

  @override
  String get shareUnsupported => 'زاد يقرا الكلام والصور وملفات PDF وCSV بس';

  @override
  String get shareUnreadable =>
      'ما قدرت أفتح اللي انشارك — جرّب ترسله مرة ثانية';

  @override
  String get shareWhatImage => 'وش هذي الصورة؟';

  @override
  String get shareWhatImageHint =>
      'زاد بيقراها ويوريك وش لقى قبل ما يسجل أي شي';

  @override
  String get shareReceipt => 'فاتورة شراء';

  @override
  String get drawerGroupHome => 'البيت والعائلة';

  @override
  String get placesOrbitCaption =>
      'الأقرب للبيت هو اللي تروح له أكثر، مو المسافة الحقيقية.';

  @override
  String get drawerGroupMore => 'أكثر';

  @override
  String get homeBankListening => 'أتابع رسائل البنك وأحدّث رصيدك تلقائياً';

  @override
  String get homeBankStopped => 'قراءة رسائل البنك وقفت — اضغط للإصلاح';

  @override
  String get homeBirthday => 'كل عام وأنت بخير!';

  @override
  String homeBirthdayName(String who) {
    return 'كل عام وأنت بخير يا $who!';
  }

  @override
  String get homeBirthdayWish => 'زاد يتمنى لك سنة حلوة مليانة خير وراحة بال.';

  @override
  String get homeCloseDay => 'سكّر يومك';

  @override
  String get homeCloseDayHint => 'عشر ثواني: صرفت شي كاش اليوم؟ ورفيقك يتعشى';

  @override
  String get coverageBlind => 'للحين ما أشوف أي مصروف هالدورة';

  @override
  String get coverageBlindHint => 'سكّر يومك أو اربط البنك عشان أشوف';

  @override
  String get coverageFullHint => 'كمّل كذا، الأرقام اللي فوق حقيقية';

  @override
  String get coveragePartialHint => 'سكّر يومك أو اربط البنك عشان أشوف أكثر';

  @override
  String get briefTitle => 'موجز زاد اليوم';

  @override
  String get briefAllGood => 'كل شي تمام — ما فيه شي مستعجل اليوم.';

  @override
  String get briefAskZad => 'اسأل زاد عن أي شي';

  @override
  String get glanceStockEmpty => 'المخزون للحين فاضي';

  @override
  String get glanceStockEmptyHint =>
      'صوّر فاتورة السوبرماركت أو أضف أصنافك، وزاد يقولك وش قرّب يخلص قبل ما تحتاجه';

  @override
  String get glancePharmacyEmptyLabel => 'ما فيه أدوية مسجّلة';

  @override
  String glanceActiveMedicines(int count) {
    return '$count دواء نشط • للحين نجمع بيانات الالتزام';
  }

  @override
  String get glancePharmacyEmptyHint =>
      'صوّر شريط الدواء أو أضفه يدوي، وزاد بيذكّرك بمواعيد الجرعات وينبّهك قبل ما يخلص';

  @override
  String get glanceTookDose => 'أخذت الجرعة';

  @override
  String get glanceSubsNone => 'ما فيه اشتراكات مسجّلة';

  @override
  String get glanceSubsEmpty => 'ما فيه اشتراكات للحين';

  @override
  String get glanceSubsEmptyHint =>
      'أضف اشتراكاتك الشهرية عشان زاد يحسبها في المتاح ويذكّرك بمواعيد التجديد';

  @override
  String groceryWhatToAdd(String shop, String amount) {
    return 'اشتريت من $shop بـ $amount — وش أضيف للمخزون؟';
  }

  @override
  String get groceryOtherItem => 'اسم منتج ثاني…';

  @override
  String get activationGoalHint => 'زاد بيتابعه معك كل أسبوع';

  @override
  String get activationAllSet =>
      'كل شي جاهز! جرّب تقول لزاد \"صرفت ٥٠ بقالة\" بالصوت أو من بوت تليجرام — بيطلب منك تأكيد ويسجلها.';

  @override
  String get amazonOnList => 'في قائمة التسوق';

  @override
  String get amazonUpdatedToday => 'تحدّث اليوم';

  @override
  String get amazonDisclosure =>
      'رابط شراء بالعمولة — زاد ياخذ عمولة بدون أي زيادة عليك';

  @override
  String get amazonNoNeeds => 'أضف اللي ناقصك، أو شوف عروض اليوم';

  @override
  String amazonManyNeeds(int count) {
    return 'ناقصك $count أغراض — اطلب كل واحد بضغطة';
  }

  @override
  String get homeOffline => 'ما فيه اتصال بالإنترنت';

  @override
  String get homeOfflineHint =>
      'بياناتك تنحفظ على الجوال وبتتزامن أول ما يرجع النت';

  @override
  String get homeServerDown => 'ما قدرت أوصل للسيرفر';

  @override
  String get homePreparing => 'نجهّز ميزانيتك';

  @override
  String get homeServerDownHint =>
      'بنحاول مرة ثانية من نفسنا. تقدر تسحب الشاشة لتحت الحين.';

  @override
  String get homePreparingHint => 'ثانية وحدة وبتلقى كل شي هنا.';

  @override
  String get checkInNotYet => 'للحين لا';

  @override
  String get metricsToMonthEnd => 'لين آخر الشهر';

  @override
  String get metricsToPayday => 'لين الراتب';

  @override
  String metricsDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days يوم',
      few: '$days أيام',
      two: 'يومين',
      one: 'يوم',
    );
    return '$_temp0';
  }

  @override
  String get commonNotNow => 'مو الحين';

  @override
  String get quietRestoreFailed => 'ما قدرت أرجّع التنبيهات. جرّب مرة ثانية.';

  @override
  String recipeStagnant(String names) {
    return 'عندك $names من فترة وما استخدمتها';
  }

  @override
  String recipeRunningOut(String names) {
    return 'عندك $names بيخلص قريب';
  }

  @override
  String get recipeRunningOutHint => 'وصفات مقترحة فيه قبل ما يروح عليك';

  @override
  String get recipeOpenChat => 'اضغط للمزيد في محادثة زاد ←';

  @override
  String get profileSaveFailed => 'ما قدرنا نحفظ الملف — جرّب مرة ثانية';

  @override
  String get whoBody =>
      'اسمك، وتحب أكلمك بصيغة المذكّر ولا المؤنّث، وشغلك وموعد راتبك — عشان أكلمك صح وأتذكرك.';

  @override
  String get whoGo => 'يلّا نتعرّف';

  @override
  String get chatVoiceUnavailable => 'الصوت مو متاح الحين — الرد مكتوب قدامك';

  @override
  String get chatNewBody =>
      'الكلام اللي فات بينمسح من هالجوال. واللي تعلّمه زاد عنك بيظل مثل ما هو.';

  @override
  String get chatWelcome =>
      'هلا والله! أنا زاد، مساعدك العائلي الذكي. كيف أقدر أساعدك اليوم؟\nاسألني عن الوصفات، أو راجع ثلاجتك، أو أضف النواقص لقائمة التسوق!';

  @override
  String get chatBusy =>
      'الذكاء الاصطناعي مشغول شوي الحين جرّب مرة ثانية بعد لحظات.';

  @override
  String get chatResend => 'ما وصلت — أرسلها مرة ثانية';

  @override
  String get chatUndo => 'تراجع عنه';

  @override
  String get chatUndone => 'تراجعت عنه';

  @override
  String get chatUndoFailed => 'ما قدرت أرجّعه، وما تغيّر شي';

  @override
  String get chatReportTitle => 'وش المشكلة في هذا الرد؟';

  @override
  String get chatReportHarmful => 'نصيحة ممكن تضر';

  @override
  String get chatReportOther => 'شي ثاني';

  @override
  String get chatReportSent => 'وصل بلاغك، شكراً. بنراجع هذا الرد.';

  @override
  String get chatReportFailed => 'ما وصل البلاغ — حاول مرة ثانية';

  @override
  String get chatWorldEyebrow => 'اسألني أي شيء';

  @override
  String get chatStateThinking => 'يفكّر…';

  @override
  String get chatStateListening => 'يسمعك…';

  @override
  String get chatStateSpeaking => 'يتكلم…';

  @override
  String get chatStateEmpty => 'أنا أسمعك';

  @override
  String chatStateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count رسالة',
      few: '$count رسائل',
      two: 'رسالتان',
      one: 'رسالة واحدة',
    );
    return '$_temp0';
  }

  @override
  String get chatThinking => 'أفكّر…';

  @override
  String get chatChecking => 'جاري التحقق…';

  @override
  String get refillBack => 'رصيدك رجع — أرسل رسالتك مرة ثانية';

  @override
  String refillDays(int days) {
    return 'رصيدك يتجدد بعد $days أيام';
  }

  @override
  String refillIn(String span) {
    return 'رصيدك يتجدد بعد $span';
  }

  @override
  String get chatSubscribeFeature => 'اشترك وفعّل هالميزة';

  @override
  String get chatSubscribeMore => 'اشترك وخذ محاولات أكثر';

  @override
  String get chatNotDone => 'للحين ما تنفّذ.';

  @override
  String get chatDoIt => 'سوّها';

  @override
  String get chatTranscribing => 'أحوّل الكلام…';

  @override
  String get chatSend => 'أرسل';

  @override
  String get voiceTooShort =>
      'ضغطت الزر بسرعة — اضغط وابدأ تكلّم، وبعدين وقّف.';

  @override
  String get voiceDenied =>
      'أحتاج إذن المايك. افتح إعدادات التطبيق واسمح بالتسجيل.';

  @override
  String get voiceFailed => 'ما قدرت أحوّل الكلام. جرّب مرة ثانية.';

  @override
  String get subscribePulseTitle => 'اشترك وزاد يكون معك على طول';

  @override
  String get subscribePulseClose => 'سكّر';

  @override
  String get voiceOutToday =>
      'خلصت أسئلتك الصوتية (٣ كل ساعتين) — ترجع من نفسها، أو شاهد إعلان وخذ سؤال زيادة. اكتب سؤالك، أو اشترك وكلّم زاد بدون حد.';

  @override
  String chatEmergency(String trade) {
    return 'طوارئ في البيت؟ الـ$trade حقّك قدامك بضغطة.';
  }

  @override
  String get chatTechnicians => 'الفنيين حقّي';

  @override
  String get intChatSubtitle => 'اسأل عن مصاريفك، مخزونك، أو أي شي';

  @override
  String get intChatClearBody =>
      'بنمسح كل رسائل المحادثة مع عقل زاد. البيانات المالية والمخزون ما بتتأثر.';

  @override
  String intChatMemoryUsed(int count) {
    return 'مبني على $count شي زاد يتذكره عنك';
  }

  @override
  String get meshThinking => 'الشبكة العصبية تشتغل...';

  @override
  String get voiceSheetBrainDown => 'ما قدرت أوصل لعقل زاد الحين';

  @override
  String get financesNoCategories =>
      'للحين ما حددت ميزانية لأي فئة. اضغط \"تحديد فئة\" عشان زاد يتابع لك كل فئة لحالها.';

  @override
  String get financesNoBudget => 'للحين ما حددت ميزانيتك';

  @override
  String get financesInsightEmpty =>
      'ما فيه بيانات كافية لتحليل هالفئة حالياً.';

  @override
  String get gateTitle => 'قبل ما نبدأ، كم معك هالشهر؟';

  @override
  String get gateBody =>
      'زاد ما يخترع أرقام. من هالرقم نحسب «المتاح» و«المتبقي» كل يوم، وتقدر تعدّله في أي وقت.';

  @override
  String get gateCeiling => 'رصيدك لهالشهر';

  @override
  String get gateStart => 'يلّا نبدأ';

  @override
  String eventToday(String title) {
    return 'زوّدناه عشان «$title» اليوم';
  }

  @override
  String get txForPerson => 'لمين؟ (خلّها فاضية إذا لك أو للبيت كله)';

  @override
  String get habitTrialStarted =>
      'يلا. التجربة بدأت اليوم لمدة أسبوعين، وبعدها أقولك النتيجة بالأرقام.';

  @override
  String get habitTrialDeclined => 'تمام، ما راح أقترحها مرة ثانية هالفترة.';

  @override
  String get habitTrialKept => 'تمام، ثبّتناها — بتذكرها وأبني عليها.';

  @override
  String get habitTrialAlready => 'تمام، ردك انسجّل من قبل.';

  @override
  String get habitTrialGone => 'التجربة هذي ما عادت موجودة.';

  @override
  String get habitTrialFailed =>
      'المعذرة، ما قدرت أسجّل ردك الحين — جرّب مرة ثانية بعد شوي.';

  @override
  String get learningWrong => 'مو صح';

  @override
  String get learningKept => 'تمام، بتذكرها.';

  @override
  String get learningCorrected =>
      'تمام، مشكور إنك صحّحت لي — ما راح أقولها مرة ثانية.';

  @override
  String get learningAlready => 'تمام، ردك انسجّل من قبل.';

  @override
  String get learningGone => 'الملاحظة هذي ما عادت موجودة.';

  @override
  String get learningFailed =>
      'المعذرة، ما قدرت أسجّل ردك الحين — جرّب مرة ثانية بعد شوي.';

  @override
  String get txNoneHere => 'ما فيه معاملات هنا';

  @override
  String get txTryFilter => 'جرّب فلتر ثاني.';

  @override
  String get txPendingOne => 'محفوظة للحين';

  @override
  String txPendingCount(int count) {
    return '$count محفوظة للحين';
  }

  @override
  String get txLoadFailed => 'ما قدرت أجيب المعاملات';

  @override
  String get txNonePeriod => 'ما فيه معاملات في هالفترة';

  @override
  String get txPullToRetry => 'اسحب الشاشة لتحت عشان نحاول مرة ثانية.';

  @override
  String get txNoneHint =>
      'أول ما تسجّل مصروف — أو توصلك رسالة من البنك — بتلقاها هنا.';

  @override
  String get subsBnpl => 'اشترِ الحين وادفع بعدين';

  @override
  String get subsWorldNone => 'ما فيه اشتراكات للحين';

  @override
  String subsWorldTotal(String amount) {
    return '$amount في الشهر';
  }

  @override
  String subsWorldNextToday(String amount, String title) {
    return '$amount في الشهر · $title يتجدد اليوم';
  }

  @override
  String subsWorldNext(String amount, String title, int days) {
    return '$amount في الشهر · $title بعد $days يوم';
  }

  @override
  String get subsEmptyHint => 'اضغط «إضافة» وزاد يحسب لك التجديد الجاي.';

  @override
  String get oblNoneHint => 'الأقساط والفواتير الثابتة بتطلع هنا أول ما تنسجل';

  @override
  String dealCached(String when) {
    return 'البحث مشغول الحين — هذي آخر عروض لقيناها$when';
  }

  @override
  String get dealFailed => 'تعذّر البحث الحين — جرّب تحدّث مرة ثانية بعد شوي';

  @override
  String get dealFailedHint =>
      'خدمة البحث مشغولة الحين. اضغط تحديث مرة ثانية بعد شوي — ولو تكررت شيّك على النت.';

  @override
  String get goalTitle => 'وش أهم هدف لبيتك الحين؟';

  @override
  String get goalBody =>
      'اختر واحد — زاد بيتابعه معك كل أسبوع لمدة ٣ شهور، وتقدر تلغيه في أي وقت.';

  @override
  String get heldNone =>
      'هالأسبوع ما سكتّ عن أي شي — كل اللي يستاهل ينقال انقال.';

  @override
  String get heldFailed => 'ما أقدر أقرا اللي سكتّ عنه الحين.';

  @override
  String get heldAskHint =>
      'تقدر تسألني «وش اللي ما قلته لي؟» في الشات وأقولك بالتفصيل.';

  @override
  String get heldActionWaiting => 'للحين أنتظر';

  @override
  String get heldReasonMuted => 'أنت قلت لي أوقف هالنوع فترة';

  @override
  String get heldReasonLearnedQuiet =>
      'لاحظت إنك غالباً ما تتعامل مع هالنوع، فقللت منه';

  @override
  String get heldReasonPacing => 'كان واصلك شي قبل شوي';

  @override
  String get heldReasonDailyCap => 'وصلت لعدد رسائل اليوم';

  @override
  String get heldKindSalary => '«هذا الراتب؟»';

  @override
  String get heldKindShortage => 'أشياء بتخلص قريب';

  @override
  String get diagMenuSubtitle => 'إشعارات البنك ورسائل زاد — واقفة وين بالضبط';

  @override
  String get diagBankNote =>
      'آخر ١٤ يوم: كل إشعار أرسله الجوال، ووش سوّى فيه زاد وليش.';

  @override
  String get diagBankEmptyTitle => 'ما وصل السيرفر أي إشعار';

  @override
  String get diagBankNothing =>
      'الجوال شغّال بس ما وصل السيرفر أي إشعار بنك. لو دفعت بالبطاقة، فالبنك يرسل الرسالة من تطبيق مو متابَع — أرسل لنا اسمه.';

  @override
  String get diagUnknown => 'ما أدري';

  @override
  String get diagNotLinked => 'مو مربوط';

  @override
  String get diagPushOff => 'الجوال مو مسجّل يستقبل إشعارات زاد';

  @override
  String get diagProNoChannel =>
      'زاد ما لقى طريق يوصلك: لا تليجرام مربوط ولا الجوال مسجّل للإشعارات. اربط تليجرام من الإعدادات، أو افتح التطبيق واسمح بالإشعارات.';

  @override
  String get diagProNothing =>
      'السيرفر ما أرسل شي آخر ١٤ يوم. هذا مو طبيعي — أرسل لنا لقطة الشاشة هذي.';

  @override
  String get diagIngestPromo => 'العقل شافها إعلان أو عرض، مو فلوس تحركت';

  @override
  String get diagIngestUnavailable => 'العقل ما رد وقتها والمصدر مو معروف';

  @override
  String get diagIngestFailedTxn => 'عملية فشلت أو للحين معلّقة';

  @override
  String get diagIngestServerError => 'خطأ في السيرفر — بنجربها مرة ثانية';

  @override
  String get diagMomentNoChannel =>
      'ما فيه طريق يوصلك: لا تليجرام ولا إشعارات التطبيق';

  @override
  String get diagMomentSkipped => 'تأجلت أو انشالت (هدوء أو حد اليوم)';

  @override
  String get appointmentGuardAsk => 'تسجّله كذا ولا تغيّر الوقت؟';

  @override
  String get scanPantryWithMedicines =>
      'الموجود بتزيد كميته، واللي في قائمة المشتريات بينشال منها، والأدوية بتروح للصيدلية.';

  @override
  String scanBankQuestion(String amount, String merchant) {
    return 'البنك سجّل $amount من $merchant قبل. هل هذه الفاتورة هي نفس الدفعة؟';
  }

  @override
  String get scanBankSame => 'نفس الدفعة (بدون خصم ثاني)';

  @override
  String get scanBankCash => 'دفعتها كاش';

  @override
  String get scanBankOther => 'شي ثاني (سجّل الاثنين)';

  @override
  String get scanBankCashHint =>
      'حركة البنك هذي بتنحسب سحب كاش، والفاتورة بتنخصم من الكاش.';

  @override
  String get scanDeductYes => 'المخزون + مصروف';

  @override
  String get scanDeductLinesOnly => 'المخزون بس';

  @override
  String dealsUntil(String date) {
    return 'لين $date';
  }

  @override
  String get recipesOnDeal => 'عليه عرض الحين';

  @override
  String get recipesTrendingGroup => 'ترند الحين';

  @override
  String get chefStateEmpty => 'المخزن فاضي — أضف أكلك وأنا أقترح';

  @override
  String get chefStateReady => 'جاهزة أقترح عليك أكلة من مخزنك';

  @override
  String get chefStateThinking => 'أفكر في أكلة من مخزنك…';

  @override
  String get chefError => 'ما قدرت أوصل لشيف زاد. جرّب مرة ثانية بعد شوي.';

  @override
  String get chefStale => 'مخزنك تغيّر من آخر اقتراحات — اطلب جديدة إذا تبغى.';

  @override
  String get chefReadyBody =>
      'اضغط «وصفات من مخزني» وتقول لك وش تطبخ من اللي عندك، واللي ناقصه شي بسيط.';

  @override
  String get chefEmptyBody =>
      'أضف اللي عندك في المخزن، وشيف زاد تقترح لك أكلات منه.';

  @override
  String get chefAsking => 'شيف زاد تفكّر…';

  @override
  String get chefGroupMore => 'وجبات ثانية';

  @override
  String get chefStepByStep => 'الوصفة كاملة خطوة خطوة';

  @override
  String chefAddMissing(int count) {
    return 'أضف الناقص لقائمة التسوق ($count)';
  }

  @override
  String get chefAddedOne => 'أضفت صنف لقائمة التسوق.';

  @override
  String chefAddedMany(int count) {
    return 'أضفت $count أصناف لقائمة التسوق.';
  }

  @override
  String get chefNothingToAdd => 'الناقص كله في قائمة التسوق أو المخزن.';

  @override
  String get chefRatePrompt => 'عجبتك؟ شيف زاد تتذكّر.';

  @override
  String get chefDislike => 'مو على ذوقي';

  @override
  String get chefDetailLoading => 'شيف زاد يجهّز لك الوصفة…';

  @override
  String get chefDetailEmpty => 'شيف زاد ما رجّع الوصفة — جرّب مرة ثانية';

  @override
  String get chefDetailSlow => 'شيف زاد تأخر في الرد — جرّب مرة ثانية';

  @override
  String get chefDetailFailed => 'عذراً، صار خطأ أثناء تحميل الوصفة';

  @override
  String get chefHomeAllDepleted =>
      'مخزونك كله خلص — نزّل النواقص في التسوق وأنا أقترح لك أكل.';

  @override
  String get chefHomePantryEmpty =>
      'أضف أصناف لمخزونك عشان شيف زاد يقترح لك طبق اليوم.';

  @override
  String get chefHomeAddMissing => 'أضفهم لقائمة التسوق';

  @override
  String get patternLearningTitle => 'للحين أتعلّم';

  @override
  String get patternReadFailed =>
      'ما قدرت أقرا نمطك الحين. اسحب لتحت وجرّب مرة ثانية.';

  @override
  String get patternWhen => 'متى تشتري';

  @override
  String get patternWhenUnknown =>
      'أحتاج ٤ مشاوير شراء على الأقل عشان أعرف متى تشتري';

  @override
  String get patternItemsHint => 'اضغط على صنف عشان تقول لزاد كل قد إيش تشتريه';

  @override
  String get patternSourceCustomer => 'أنت اللي حددتها';

  @override
  String get patternEditNotInPantry => 'الصنف هذا مو في مخزونك الحين';

  @override
  String patternEditSaved(String item) {
    return 'انحفظ — زاد بيحسب $item على كذا';
  }

  @override
  String get homeBankStalledHint =>
      'إذا كانت مفعّلة: طفّها وشغّلها مرة ثانية من الصفحة اللي بتفتح.';

  @override
  String get homeLocationOffBanner =>
      'موقعك مو مفعّل.. فعّل الموقع عشان زاد يربط عروض السوبرماركت والمحلات القريبة منك ويسوّي شغله صح';

  @override
  String get homeLocationLater => 'مو الحين';

  @override
  String get channelCardTitle => 'ما فيه طريقة أوصلك فيها';

  @override
  String get channelCardBody =>
      'الإشعارات مقفلة وتليجرام مو مربوط، فمواعيد الدوا والفواتير وتنبيه الميزانية ما بتوصلك. وحدة منهم تكفي.';

  @override
  String briefWhyMissed(String count) {
    return 'جرعات اليوم اللي فات وقتها وما انسجلت: $count.';
  }

  @override
  String get briefWhyOverspent =>
      'المتاح لهالدورة تحت الصفر: رصيد أول الدورة ناقص اللي انصرف والالتزامات الثابتة.';

  @override
  String briefWhyRunningOutApprox(String name, String left, String perDay) {
    return '$name: باقي $left، واستهلاكك للحين ينقاس — تقريباً $perDay في اليوم، فهذا تقدير.';
  }

  @override
  String briefMedicineLow(String name, String days) {
    return '$name بيخلص بعد $days يوم';
  }

  @override
  String get briefBudgetDangerDetail => 'شوف فلوسي — للحين فيه وقت تلحق';

  @override
  String briefWhyBudgetDanger(String available, String days, String daily) {
    return 'المتاح $available على $days يوم = $daily في اليوم، ومعدل صرفك لين الحين يقول إنه ما بيكفي.';
  }

  @override
  String accountRestoreBody(int days) {
    return 'طلبت حذف حسابك، وبينحذف هو وكل بياناته نهائياً بعد $days يوم. تبغى ترجّعه؟';
  }

  @override
  String get accountRestoreFailed =>
      'تعذّر استرجاع الحساب الحين. افتح التطبيق مرة ثانية وجرّب.';

  @override
  String get settingsFoodPatternBody =>
      'مرة في الشهر بالكثير، زاد يوصف أكل البيت من المشتريات المسجلة ويقترح إضافات. وصف مشتريات مو نصيحة طبية.';

  @override
  String get commuteConsentBody =>
      'زاد بيحسب متى تطلع من البيت وترجع، من طلعتك ورجعتك للبيت. عشان يضبط تنبيهاتك على يومك ويكلمك في الوقت المناسب.\n\nينحسب على جوالك، وللسيرفر يروح ملخص المواعيد والأيام بس، بدون أي إحداثيات أو أماكن شغل أو خط سير. ما أحد من العائلة يشوفه. ولو قفلت المفتاح، ينمسح من الجوال والسيرفر.';

  @override
  String get commuteConsentDecline => 'لا، مو الحين';

  @override
  String get settingsPetCallsBody =>
      'زادو يرسل لك لما يجوع أو يعطش، على تليجرام والإشعارات. قفلها ما يوقف تحية الصبح ولا العروض.';

  @override
  String get homeWidgetSubsEmpty => 'أضف اشتراك';

  @override
  String get homeWidgetSubsToday => 'اليوم';

  @override
  String get homeWidgetPantryEmpty => 'أضف أصناف';

  @override
  String get homeWidgetPharmacyNone => 'ما فيه جرعات';

  @override
  String homeWidgetPharmacyActive(Object count) {
    return '$count دواء';
  }

  @override
  String get homeWidgetPharmacyEmpty => 'أضف دواء';

  @override
  String homeWidgetShortagesCount(int count) {
    return '$count تنجاب';
  }

  @override
  String get homeWidgetShortagesEmpty => 'ما فيه نواقص';

  @override
  String get placesOffersTitle => 'أماكني وعروضي';

  @override
  String get placesOutingsWaiting =>
      'شغّال. أول ما تطلع وترجع البيت، طلعتك بتظهر هنا.';

  @override
  String get chefAsk => 'اسأل الشيف عن هالوصفة';

  @override
  String get tourDone => 'يلّا نبدأ';

  @override
  String get tourWelcomeBody => 'في نص دقيقة بنوريك وين كل شي.';

  @override
  String get tourHomeBody => 'فلوسك المتاحة، وأهم شي لازم يتسوّى اليوم.';

  @override
  String get tourMoneyBody =>
      'ميزانيتك ومصاريفك والتزاماتك الشهرية، من هذي القائمة.';

  @override
  String get tourMicBody =>
      'قل «سجّل ٥٠ ريال قهوة» أو اسأل أي سؤال، وزاد يرد عليك.';

  @override
  String get tourCameraBody =>
      'صوّر الفاتورة، وزاد يسجلها في مصاريفك ويضيف الأغراض للمخزون.';

  @override
  String get tourMoreBody => 'عقل زاد وحسابك وكل المزايا.';

  @override
  String get shoppingBasketEmpty => 'السلة فاضية — أضف اللي ناقصك';

  @override
  String get tickerError =>
      'ما قدرنا نجيب الأسعار الحية الحين — جرّب مرة ثانية';

  @override
  String get tickerEmpty => 'للحين ما فيه أسعار حية لبلدك — اضغط للتحديث';

  @override
  String get householdFamily => 'العائلة';

  @override
  String get householdPantry => 'المخزون';

  @override
  String get householdShopping => 'المقاضي';

  @override
  String get notifEmptyBody => 'بنعلمك أول ما يصير شي يستاهل انتباهك';

  @override
  String get notifNotImportant => 'مو مهم';

  @override
  String notifBellUnread(int count) {
    return 'التنبيهات — $count مو مقروءة';
  }

  @override
  String get shopNoReach => 'ما قدرت أوصل لزاد الحين. جرّب مرة ثانية.';

  @override
  String get shopAddHint => 'وش تحتاج تشتري؟';

  @override
  String get shopAddTooltip => 'أضف';

  @override
  String get shopEmptyTitle => 'لا ينقصك شيء الآن';

  @override
  String get shopEmptyBody => 'أضف ما ينقصك إلى قائمة التسوق وسيظهر هنا بصورته';

  @override
  String get shopFilterEmptyBody => 'جرّب أولوية ثانية.';

  @override
  String get shopBought => 'تم الشراء';

  @override
  String shopStockEnough(String qty) {
    return 'في البيت $qty — مو ناقص';
  }

  @override
  String shopRunsOutIn(int days) {
    return 'يخلص بعد $days أيام';
  }

  @override
  String shopBoughtItem(String name) {
    return 'اشتريت $name';
  }

  @override
  String shopRemoveGroupBody(int count) {
    return 'بنشيل $count سطور مع بعض.';
  }

  @override
  String get shopHideKinds => 'أخفِ الأنواع';

  @override
  String get shopShowKinds => 'ورني الأنواع';

  @override
  String get pantryAllOutTitle => 'كل اللي خلص في قائمة المقاضي';

  @override
  String get pantryAllOutBody => 'اشطبه هناك إذا اشتريته ويرجع هنا';

  @override
  String get pantryToShopping => 'نزّلها في المقاضي';

  @override
  String get pantryIncreaseOne => 'زِد واحدة';

  @override
  String get pantryOccasional => 'أشتريها على فترات';

  @override
  String get pantryOccasionalBody =>
      'ما راح تنحسب ناقصة إذا خلصت، وما راح أذكّرك فيها';

  @override
  String get pantryExpiryPick => 'اختر التاريخ';

  @override
  String get pantryExpiryEstimateNote =>
      'إذا تركته كذا بحفظ التاريخ التقديري، غيّره إذا تعرف التاريخ الصحيح';

  @override
  String get notifNoneNew => 'ما فيه تنبيهات جديدة';

  @override
  String get pantryStarterTitle => 'أضف أساسيات بيتك بلمسة';

  @override
  String get pantryStarterBody =>
      'حدد اللي عندك الحين، وزاد يتابعه ويقولك قبل لا يخلص.';

  @override
  String pantryStarterAdd(int count) {
    return 'أضف $count';
  }

  @override
  String get pantryStarterReceipt => 'أو صوّر فاتورة المشتريات';

  @override
  String get introTitle => 'عرّفني عليك';

  @override
  String get introLead =>
      'خمسة أسئلة وسؤال اختياري، عشان أكلمك صح وأنتبه للي في رعايتك.';

  @override
  String get introNameQuestion => 'وش أناديك؟';

  @override
  String get introNameHint => 'اسمك أو اللقب اللي تحبه';

  @override
  String get introGenderQuestion => 'أكلمك بأي صيغة؟';

  @override
  String get introGenderMale => 'رجّال';

  @override
  String get introGenderFemale => 'امرأة';

  @override
  String get introRoleQuestion => 'وش دورك في البيت؟';

  @override
  String get introRoleSingle => 'ساكن لحالي';

  @override
  String get introRoleOther => 'غير كذا';

  @override
  String get introCaresHint => 'اختر كل اللي ينطبق.';

  @override
  String get introCaresChildren => 'عيالي';

  @override
  String get introCaresParents => 'أبوي أو أمي';

  @override
  String get introCaresSiblings => 'إخواني';

  @override
  String get introCaresNobody => 'ما أحد — مسؤول عن نفسي بس';

  @override
  String get introHouseholdQuestion => 'كم شخص ساكن في البيت؟';

  @override
  String get introHouseholdHint => 'معك أنت. عشان أحسب استهلاك البيت صح.';

  @override
  String get introHouseholdMany => '7 أو أكثر';

  @override
  String get introTraitsQuestion => 'وش يوصف بيتك؟';

  @override
  String get introTraitsHint => 'اختياري. اختر اللي ينطبق، أو تجاوزه.';

  @override
  String get introTraitNewlywed => 'عرسان جدد';

  @override
  String get introTraitStudentAbroad => 'أدرس برا بلدي';

  @override
  String get introTraitSingleParent => 'أربي عيالي لحالي';

  @override
  String get introTraitAlone => 'ما معي أحد في البيت';

  @override
  String get introPayDayQuestion => 'متى ينزل راتبك في الشهر؟';

  @override
  String get introPayDayHint => 'اختياري — عشان أحسب شهرك من يوم الراتب.';

  @override
  String get introPayDayNone => 'مو ثابت / ما أبي أقول';

  @override
  String get introSave => 'يلّا نبدأ';

  @override
  String get introSaveFailed => 'ما قدرت أحفظ — تأكد من النت وجرّب مرة ثانية.';

  @override
  String get firstStepsLead =>
      'ثلاث خطوات في دقيقتين، وزاد يبدأ يشتغل معك من اليوم.';

  @override
  String get firstStepsSpendBody =>
      'أي شي صرفته اليوم — قهوة، مواصلات، خبز. من هنا زاد يبدأ يفهم شهرك.';

  @override
  String get firstStepsSpendDone => 'انسجل ✓';

  @override
  String get firstStepsAlertsBody =>
      'عشان أقولك إذا الميزانية قربت تخلص، وتوصلك مواعيد الدواء والفواتير في وقتها.';

  @override
  String get firstStepsAlertsDone => 'مفعّلة ✓';

  @override
  String get firstStepsTelegramBody =>
      'بدونه التذكيرات وسؤال «اقفل يومك» ما راح توصلك وأنت برّا التطبيق.';

  @override
  String get firstStepsGo => 'يلّا على زاد';

  @override
  String get petLinesHungry =>
      'بطني تقرقر… تأكّلني؟\nجوعان مرة. شي صغير بس\nشامّ ريحة أكل؟ لا هذا أنا الجوعان';

  @override
  String get petLinesThirsty =>
      'عطشان… شوي موية؟\nريقي ناشف. اسقني\nكاسة موية وحدة وأصير تمام';

  @override
  String get petLinesSleepy =>
      'نعسان… تصبح على خير\nهاااه. نكمّل بكرة؟\nعيوني تسكّر لحالها…';

  @override
  String petLinesSad(String name) {
    return 'اشتقت لك… ونسيت أكلي وموياتي\n$name زعلان شوي… تعال نقعد سوا';
  }

  @override
  String get petLinesHappy => 'أنا مبسوط معك\nشكراً إنك ذاكرني\nأنت أحلى صاحب';

  @override
  String get petFirstMicHint =>
      'جرّب تقول لي: «أضف مصروف ٥٠ ريال»\nاضغط هنا وكلّمني';

  @override
  String get petLinesIdleLogged =>
      'وش أخبار يومك؟\nأنا هنا لو احتجتني\nسجّلت اليوم — كفو عليك';

  @override
  String get petLinesIdleNotLogged =>
      'سجّلت مصاريفك اليوم؟\nمصروف واحد بس وأفرح فيك';

  @override
  String get petLinesFed => 'يمّ يمّ!\nتسلم يدك\nأحلى أكلة';

  @override
  String get petLinesFull => 'شبعان خلاص\nما أقدر آكل زيادة';

  @override
  String get petLinesWatered => 'آآه انتعشت!\nكذا أحسن بكثير';

  @override
  String get petLinesNotThirsty => 'ما أبي موية الحين\nشربت كفاية';

  @override
  String get petLinesPetted => 'هيهي تدغدغني\nبعد! بعد!\nأحبك';

  @override
  String get cookDone => 'طبختها';

  @override
  String get cookSheetTitle => 'أخصم اللي استخدمته من البيت';

  @override
  String get cookSheetHint =>
      'هذي الكميات اللي أتوقعها — عدّلها إذا استخدمت أكثر أو أقل.';

  @override
  String cookConfirm(int count) {
    return 'أخصم $count';
  }

  @override
  String get cookNothing => 'ما لقيت مكونات هالوصفة في بيتك.';

  @override
  String cookDoneSnack(int count) {
    return 'خصمت $count من البيت';
  }

  @override
  String get cookMore => 'أكثر';

  @override
  String get rewardsCardTitle => 'مكافآت زاد';

  @override
  String get rewardsCardBody =>
      'شف إعلان وخذ رسائل زيادة، أو اشترك وارتاح من الإعلانات.';

  @override
  String get rewardsSubscribe => 'اشترك في زاد بريميوم';

  @override
  String get rewardsTelegram => 'بوت زاد على تليجرام';

  @override
  String get profileTelegramSubtitle => 'اربط حسابك وخلّ التذكيرات توصلك';

  @override
  String get homeCareRenewsToday => 'يتجدد اليوم';

  @override
  String get homeCareRenewsTomorrow => 'يتجدد بكرة';

  @override
  String homeCareRenewsInDays(Object days) {
    return 'يتجدد بعد $days يوم';
  }

  @override
  String get homeCareDoseNow => 'جرعتها الحين';

  @override
  String get introSayPantry => 'الثلاجة هذي حقتي!';

  @override
  String get authZadoNotLooking => 'ما أشوف، والله';

  @override
  String get consentTitle => 'قبل ما نبدأ، هذا اتفاقنا';

  @override
  String get consentPoint3Lead => 'ما نبيع بياناتك لأحد.';

  @override
  String get consentPointAiLead => 'كلامك يُرسل لذكاء اصطناعي من شركات ثانية.';

  @override
  String get consentPointAiBody =>
      'عشان زاد يفهمك ويرد عليك، اللي تكتبه أو تقوله ورسائل البنك وفواتيرك تُرسل لمزودي ذكاء اصطناعي خارجيين (مثل Google و Groq) يعالجونها، وبس.';

  @override
  String get consentPoint4Body =>
      'راجع الأرقام قبل أي قرار؛ زاد مو بنك ولا مستشار مالي.';

  @override
  String get worldLabelPrices => 'أسعار اليوم';

  @override
  String get worldLinksHint => 'اللي يصير هنا يأثر في:';

  @override
  String pantryWorldEyebrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count صنف',
      few: '$count أصناف',
      two: 'صنفين',
      one: 'صنف واحد',
      zero: 'للحين ما فيه أصناف',
    );
    return '$_temp0';
  }

  @override
  String pantryWorldState(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شي قرّب يخلص',
      few: '$count أشياء قرّبت تخلص',
      two: 'شيئين قرّبوا يخلصون',
      one: 'شي واحد قرّب يخلص',
      zero: 'ما فيه شي قرّب يخلص',
    );
    return '$_temp0';
  }

  @override
  String brainWorldEyebrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عنصر متصل',
      zero: 'للحين ما فيه عناصر',
    );
    return '$_temp0';
  }

  @override
  String get brainNetworkEmptyTitle => 'زاد للحين يتعلم عنك';

  @override
  String get brainNetworkEmptyMessage =>
      'سجّل مصاريفك أو أضف مخزون وأدوية، وبتلقى الشبكة تكبر هنا.';

  @override
  String get brainCardStaffBody =>
      'اللي لاحظه الموظفين في جولة الصباح على بيتك وفلوسك وعيلتك';

  @override
  String get brainCardMemoryTitle => 'وش يعرف زاد عني';

  @override
  String get brainCardMemoryBody =>
      'اللي يتذكره زاد عنك ويكلمك على أساسه — صحّحه أو خله ينساه';

  @override
  String get brainCardGraphBody =>
      'الناس والأماكن والأشياء اللي يعرفها زاد وكيف تترابط — وصدّرها لأوبسيديان';

  @override
  String get brainCardMapBody =>
      'كيف ميزانيتك واشتراكاتك وبيتك مرتبطين ببعض — بملء الشاشة';

  @override
  String get brainCardLogBody =>
      'كل شي سجّله زاد أو عدّله لك، وتتراجع عنه لو غلط';

  @override
  String get brainCardHealthBody =>
      'زاد شغال في الخلفية ولا واقف — ولو واقف، ليش';

  @override
  String get brainTelemetryDecisions => 'قرارات اليوم';

  @override
  String get zadStatusTitle => 'حالة زاد';

  @override
  String get zadStatusAllGood => 'زاد شغّال ويتابع';

  @override
  String get zadStatusNeedsFix => 'فيه شي واقف ويحتاج منك خطوة';

  @override
  String zadStatusAllButOne(String what) {
    return 'كله شغّال ما عدا: $what';
  }

  @override
  String get zadStatusWorking => 'شغال';

  @override
  String get zadStatusStopped => 'واقف';

  @override
  String get zadStatusMaybe => 'ممكن يقف';

  @override
  String get zadStatusBank => 'قراءة رسائل البنك';

  @override
  String get zadStatusBankOk => 'زاد بيقرا رسائل البنك ويسجّلها.';

  @override
  String get zadStatusBankOff =>
      'قراءة رسائل البنك متوقفة. شغّلها عشان رصيدك ومصاريفك تتحدّث لحالها.';

  @override
  String get zadStatusBankStalled =>
      'الخدمة ما عادت تشوف إشعارات من فترة. إذا كانت مفعّلة: طفّها وشغّلها مرة ثانية من الصفحة اللي بتفتح.';

  @override
  String get zadStatusBankSilent =>
      'مفعّلة، بس للحين ما وصلت ولا رسالة. إذا تنتظر رسالة من البنك وما وصلت: طفّها وشغّلها مرة ثانية.';

  @override
  String get zadStatusNotifications => 'الإشعارات';

  @override
  String get zadStatusNotificationsOk =>
      'تنبيهات الجرعات والفواتير والميزانية بتوصلك.';

  @override
  String get zadStatusNotificationsOff =>
      'الإشعارات مقفولة، فتنبيهات الجرعات والفواتير ما بتوصلك.';

  @override
  String get zadStatusLocation => 'الموقع';

  @override
  String get zadStatusLocationOk =>
      'الموقع شغّال، والعروض والمحلات القريبة تنحسب من مكانك.';

  @override
  String get zadStatusLocationServiceOff =>
      'الموقع مقفول في الجوال، فالقراءات ما بتكون من مكانك الحقيقي.';

  @override
  String get zadStatusLocationDenied =>
      'زاد ما هو مسموح له يعرف مكانك، فالعروض والمحلات القريبة ما بتشتغل.';

  @override
  String get zadStatusBackground => 'الموقع طول الوقت';

  @override
  String get zadStatusBackgroundOk =>
      'تنبيهات الطريق شغالة حتى والتطبيق مقفول.';

  @override
  String get zadStatusBackgroundOff =>
      'بدون «طوال الوقت» تنبيهات الطريق ما بتشتغل والتطبيق مقفول.';

  @override
  String get zadStatusBattery => 'توفير البطارية';

  @override
  String get zadStatusBatteryOk => 'الجوال ما يقيّد زاد في الخلفية.';

  @override
  String get zadStatusBatteryWarn =>
      'الجوال ممكن يوقف زاد في الخلفية. اختر «بدون قيود» عشان القراءة ما تنقطع.';

  @override
  String get zadStatusFixOpenSettings => 'افتح الإعدادات';

  @override
  String get zadStatusFixAllow => 'اسمح';

  @override
  String get zadStatusFixLocationOn => 'شغّل الموقع';

  @override
  String get zadStatusFixBattery => 'فكّ القيود';

  @override
  String get zadStatusFixPaste => 'شارك الرسالة أو الصقها هنا';

  @override
  String get pasteMessageTitle => 'الصق رسالة البنك';

  @override
  String get pasteMessageBody =>
      'انسخ رسالة البنك أو الفاتورة والصقها هنا، أو شاركها لزاد من الرسايل. زاد بيسألك قبل ما يسجل أي شي.';

  @override
  String get pasteMessageHint => 'الصق الرسالة هنا';

  @override
  String get pasteMessageSend => 'أرسل لزاد';

  @override
  String get pasteMessageSent => 'وصلت لزاد — بيسألك قبل ما يسجل أي شي';

  @override
  String get pasteMessageFailed => 'ما انرسلت — جرّب مرة ثانية';

  @override
  String get rescueBankBody =>
      'الجوال قفل زاد في الخلفية، فالدفعات الجديدة ما تتسجل. فعّل الوصول للإشعارات وفكّ قيود البطارية.';

  @override
  String get rescueLocationTitle => 'الموقع انقفل عن زاد';

  @override
  String get rescueLocationBody =>
      'بدون الموقع تنبيهات المحلات والمناطق ما تشتغل. اسمح فيه مرة ثانية.';

  @override
  String get gamesHubIntro => 'العب، كمّل السلسلة، واكسب بذور';

  @override
  String gamesHubToday(int target, String game) {
    return 'تحدي اليوم: $target نقطة في «$game»';
  }

  @override
  String gamesHubStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count أيام ورا بعض',
      one: 'يوم واحد',
      zero: 'ابدأ سلسلتك اليوم',
    );
    return '$_temp0';
  }

  @override
  String get gamesHubNotPlayed => 'ما لعبت للحين';

  @override
  String get gamesHubChallengeDone => 'تحدي اليوم خلص';

  @override
  String gameChallenge(int target) {
    return 'تحدي اليوم: وصّل $target نقطة';
  }

  @override
  String get gameChallengeDone => 'خلصت التحدي اليوم، برافو!';

  @override
  String gameSeedsLeft(int count) {
    return 'باقي $count بذور اليوم';
  }

  @override
  String get gameAdUnavailable => 'ما فيه إعلان متاح الحين';

  @override
  String get gameAdFailed => 'الإعلان ما انحمّل. جرّب بعد شوي';

  @override
  String gameLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count محاولات',
      one: 'محاولة واحدة',
      zero: 'ما فيه محاولات',
    );
    return '$_temp0';
  }

  @override
  String runGameHint(String name) {
    return 'المس الشاشة عشان $name يقفز';
  }

  @override
  String get sortGameDaily => 'لغز اليوم';

  @override
  String get sortGameStuck => 'ما فيه حركات ثانية';

  @override
  String sortGameStage(int stage) {
    return 'مرحلة $stage';
  }

  @override
  String shopWorldEyebrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count شي ناقص',
      few: '$count أشياء ناقصة',
      two: 'شيئين ناقصين',
      one: 'شي واحد ناقص',
      zero: 'ما فيه شي ناقص',
    );
    return '$_temp0';
  }

  @override
  String shopWorldStores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'من $count محل',
      few: 'من $count محلات',
      two: 'من محلين',
      one: 'من محل واحد',
    );
    return '$_temp0';
  }

  @override
  String get shopWorldAnyStore => 'من أي محل';

  @override
  String get shopWorldDone => 'القائمة فاضية';

  @override
  String get shopGroupAnyStore => 'أي محل';

  @override
  String shopPantryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'في المخزن $count صنف',
      few: 'في المخزن $count أصناف',
      two: 'في المخزن صنفين',
      one: 'في المخزن صنف واحد',
      zero: 'المخزن فاضي',
    );
    return '$_temp0';
  }

  @override
  String apptWorldToday(String weekday) {
    return 'اليوم $weekday';
  }

  @override
  String apptWorldNext(String title, String when) {
    return '$title $when';
  }

  @override
  String get apptWorldNone => 'ما فيه مواعيد جاية';

  @override
  String get apptNextLabel => 'الموعد القادم';

  @override
  String get apptInNow => 'الحين';

  @override
  String apptInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بعد $count دقيقة',
      few: 'بعد $count دقائق',
      two: 'بعد دقيقتين',
      one: 'بعد دقيقة',
    );
    return '$_temp0';
  }

  @override
  String apptInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بعد $count ساعة',
      few: 'بعد $count ساعات',
      two: 'بعد ساعتين',
      one: 'بعد ساعة',
    );
    return '$_temp0';
  }

  @override
  String apptInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'بعد $count يوم',
      few: 'بعد $count أيام',
      two: 'بعد يومين',
      one: 'بعد يوم',
    );
    return '$_temp0';
  }

  @override
  String phEyebrowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دواء',
      few: '$count أدوية',
      two: 'دواءين',
      one: 'دواء واحد',
    );
    return '$_temp0';
  }

  @override
  String get phFamilyEyebrow => 'صيدلية العائلة';

  @override
  String phMemberState(String name) {
    return 'جدول $name';
  }

  @override
  String get phNoDosesToday => 'ما فيه جرعات اليوم';

  @override
  String phDoseDueNow(String name) {
    return 'جرعة $name وقتها الحين';
  }

  @override
  String phNextDose(String when) {
    return 'الجرعة القادمة $when';
  }

  @override
  String phDoseMissedLine(String name) {
    return 'فاتتك جرعة $name';
  }

  @override
  String get phDosesDone => 'خلصت جرعات اليوم';

  @override
  String get phPeriodMorning => 'الصباح';

  @override
  String get phPeriodNoon => 'الظهر';

  @override
  String get phPeriodAfternoon => 'العصر';

  @override
  String get phPeriodNight => 'بالليل';

  @override
  String phClockWords(String hour, String minutes, String period) {
    return '$hour$minutes $period';
  }

  @override
  String get phDoseTaken => 'انأخذت';

  @override
  String get phDoseDue => 'وقتها الحين';

  @override
  String get phDoseMissed => 'فاتت';

  @override
  String get phDoseUpcoming => 'قادمة';

  @override
  String get phDoseSnoozed => 'تأجلت شوي';

  @override
  String get phDosePassed => 'عدّى وقتها';

  @override
  String get phSnooze => 'بعدين';

  @override
  String get phTake => 'أخذته';

  @override
  String get phTakeFor => 'أخذتها';

  @override
  String phForPerson(String name) {
    return 'لـ$name';
  }

  @override
  String get phCourseDone => 'انتهى الكورس';

  @override
  String phExpiredAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'منتهي من $count يوم',
      few: 'منتهي من $count أيام',
      two: 'منتهي من يومين',
      one: 'منتهي من يوم',
    );
    return '$_temp0';
  }

  @override
  String phExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'تنتهي خلال $count يوم',
      few: 'تنتهي خلال $count أيام',
      two: 'تنتهي خلال يومين',
      one: 'تنتهي خلال يوم',
    );
    return '$_temp0';
  }

  @override
  String phRemaining(int count, String unit) {
    return 'متبقي $count $unit';
  }

  @override
  String phSupplyDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'يكفي $count يوم',
      few: 'يكفي $count أيام',
      two: 'يكفي يومين',
      one: 'يكفي يوم',
      zero: 'يكفي أقل من يوم',
    );
    return '$_temp0';
  }

  @override
  String get phDelete => 'حذف';

  @override
  String get phBadDoseTime => 'وقت جرعة غير مفهوم — عدّله';

  @override
  String get phNoSchedule => 'ما له مواعيد — ما راح أذكّرك فيه';

  @override
  String get phSetTimes => 'حدد مواعيده';

  @override
  String get phConfirmQtyBadge => 'الكمية تحتاج تأكيد';

  @override
  String get phTakeDose => 'تناول جرعة';

  @override
  String get phRefill => 'تجديد الطلب';

  @override
  String get phToShopping => 'أضفه للتسوق';

  @override
  String get phHowMuchLeft => 'كم باقي فعلاً؟';

  @override
  String phAddedToShopping(String name) {
    return 'أضفت $name لقائمة التسوق';
  }

  @override
  String get phDosesToday => 'جرعات اليوم';

  @override
  String get phNoDosesLeft => 'ما فيه جرعات باقية اليوم.';

  @override
  String get phNoTimesYet =>
      'ما فيه دواء له مواعيد للحين — حدد مواعيد أي دواء تحت عشان أذكّرك فيه.';

  @override
  String get phLoadFailed => 'ما قدرت أجيب الأدوية';

  @override
  String get phEmptyTitle => 'لا توجد أدوية مسجلة بعد';

  @override
  String get phPullRetry => 'اسحب لتحت ونجرب مرة ثانية.';

  @override
  String get phEmptyGuide =>
      'أضفه بالزر، أو صوّر العلبة، أو قل لزاد: \"آخذ كونكور قرص الصباح والليل\" وهو يسجّله بمواعيده.';

  @override
  String get phMedicines => 'الأدوية';

  @override
  String phTimesTitle(String name) {
    return 'مواعيد $name';
  }

  @override
  String get phTimesHint => 'بذكّرك في كل ميعاد، وتقدر تسجّل الجرعة بضغطة.';

  @override
  String get phSaveTimes => 'احفظ المواعيد';

  @override
  String get phAdherence => 'الالتزام بالجرعات';

  @override
  String get phAdherenceWaiting => 'في انتظار أول جرعة';

  @override
  String get phCountTotal => 'إجمالي الأدوية';

  @override
  String get phCountExpiring => 'قريبة الانتهاء';

  @override
  String get phCountLow => 'مخزون منخفض';

  @override
  String phExpiredBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count دواء منتهي الصلاحية — تخلص منه بأمان',
      few: '$count أدوية منتهية الصلاحية — تخلص منها بأمان',
      two: 'دواءين منتهيين الصلاحية — تخلص منهم بأمان',
      one: 'دواء منتهي الصلاحية — تخلص منه بأمان',
    );
    return '$_temp0';
  }

  @override
  String get phExpiringHeading => 'قريبة الانتهاء — تخلص منها بأمان';

  @override
  String get phCostSpending => 'صرف الصحة هذا الشهر';

  @override
  String get phCostBoxes => 'أسعار علب الأدوية';

  @override
  String get phTabMe => 'أنا';

  @override
  String get phTabMember => 'عضو';

  @override
  String get phMemberFallback => 'العضو';

  @override
  String phHeadNote(String name) {
    return 'أنت رب الأسرة — تشوف جدول $name وتعدّل عليه وتعلّم الجرعة لو ساعدته';
  }

  @override
  String phReadOnlyNote(String name) {
    return 'جدول $name للمتابعة فقط — رب الأسرة هو اللي يعدّل';
  }

  @override
  String phAddFor(String name) {
    return 'دواء لـ$name';
  }

  @override
  String phMemberLoadFailed(String name) {
    return 'ما قدرت أجيب أدوية $name';
  }

  @override
  String get phMemberEmptyTitle => 'للحين ما فيه أدوية تقدر تشوفها';

  @override
  String get phMemberEmptyGuide =>
      'أدوية كل فرد تظهر هنا بعد ما يوافق — اطلب المتابعة من صفحته في «عيلتي»';

  @override
  String phMemberDoses(String name) {
    return 'جرعات $name اليوم';
  }

  @override
  String get phEdit => 'تعديل';

  @override
  String phEditTitle(String name) {
    return 'تعديل $name';
  }

  @override
  String get phPhoto => 'صوّر الدواء';

  @override
  String get phAdd => 'إضافة';

  @override
  String get phScanUnclear =>
      'تعذر قراءة العلبة بدقة، يرجى المحاولة بزاوية أوضح';

  @override
  String get phScanOk => 'تم استخراج بيانات الدواء بنجاح';

  @override
  String get phScanReading => 'جاري قراءة علبة الدواء بالذكاء الاصطناعي...';

  @override
  String get phScanBtn => 'مسح العبوة بالكاميرا';

  @override
  String get phAddTitle => 'إضافة دواء';

  @override
  String get phReviewTitle => 'راجع الدواء';

  @override
  String get phReadFromBox =>
      'قرأت هذا من العلبة — عدّل أي شي غلط قبل ما تحفظ.';

  @override
  String get phFieldName => 'اسم الدواء';

  @override
  String get phCareTitle => 'مين المسؤول عن التذكير؟';

  @override
  String get phCareHint =>
      'تذكير الجرعة والجرعة الفايتة يروحون للمسؤول، ومكتوب فيهم دواء مين. بدون اختيار يبقون عندك.';

  @override
  String phCareFor(String person) {
    return 'أدوية $person';
  }

  @override
  String get phCarePending => 'ننتظر موافقته — التذكير عندك لين يوافق';

  @override
  String get phCareAccepted => 'وافق — التذكير يروح له';

  @override
  String get phCareDeclined => 'رفض — التذكير عندك';

  @override
  String phCareRequest(String owner, String person) {
    return '$owner طلب إنك تكون المسؤول عن تذكيرات أدوية $person';
  }

  @override
  String phCareMine(String person) {
    return 'أنت المسؤول عن تذكيرات أدوية $person';
  }

  @override
  String get phCareOwner => 'رب الأسرة';

  @override
  String get phCareAccept => 'أوافق';

  @override
  String get phCareReject => 'ما أقدر';

  @override
  String get phCareStop => 'ما أقدر أكمل';

  @override
  String get phCareFailed => 'ما انحفظ — تأكد من النت وجرب مرة ثانية';

  @override
  String get phFieldForWhom => 'لمن؟ (خلها فاضية لو لك)';

  @override
  String get phHintPeople => 'ماما، بابا، يوسف…';

  @override
  String get phFieldDosageNote => 'الجرعة (مثال: بعد الأكل)';

  @override
  String get phFieldTimesOptional => 'مواعيد الجرعة (اختياري)';

  @override
  String get phTimesNone => 'بدون مواعيد ما راح أذكّرك — اختر المواعيد بنفسك.';

  @override
  String get phFieldAmount => 'المبلغ';

  @override
  String phFieldAmountCur(String currency) {
    return 'المبلغ ($currency)';
  }

  @override
  String get phMoreDetails => 'تفاصيل إضافية (اختياري)';

  @override
  String get phSave => 'حفظ';

  @override
  String get phCancel => 'إلغاء';

  @override
  String get phConfirm => 'تأكيد';

  @override
  String get phPickTime => 'اختر ميعاد الجرعة';

  @override
  String get phAddTime => 'إضافة ميعاد';

  @override
  String get phPickExpiry => 'تاريخ الانتهاء — اضغط لاختيار التاريخ';

  @override
  String get phFieldQty => 'الكمية المتبقية';

  @override
  String get phFieldUnit => 'الوحدة';

  @override
  String get phFieldDailyCount => 'جرعات اليوم';

  @override
  String phFieldPerDose(String unit) {
    return 'كم $unit في الجرعة الواحدة؟';
  }

  @override
  String get phPresetMorning => 'صباحاً';

  @override
  String get phPresetNoon => 'ظهراً';

  @override
  String get phPresetEvening => 'مساءً';

  @override
  String get phPresetBed => 'قبل النوم';

  @override
  String get phFieldIngredient => 'المادة الفعالة';

  @override
  String get phFieldDosageFreq => 'الجرعة (مثال: قرص كل 8 ساعات)';

  @override
  String get phChronic => 'دواء مزمن / روشتة متجددة شهرياً';

  @override
  String get phForFamilyMember => 'لمن في العائلة';

  @override
  String get phNone => 'بدون';

  @override
  String phDeleteBody(String name) {
    return 'حذف «$name» من الصيدلية؟';
  }

  @override
  String phQtyCurrent(String name, int count, String unit) {
    return '$name — الكمية الحالية المسجلة: $count $unit';
  }

  @override
  String get phPerDoseHelp =>
      'من غير هذا الرقم ما أقدر أحسب المخزون يكفي كم يوم';

  @override
  String phRefillTitle(String name) {
    return 'تجديد طلب $name';
  }

  @override
  String phAddedQty(String unit) {
    return 'الكمية المضافة ($unit)';
  }

  @override
  String get phPrice => 'السعر';

  @override
  String get phExpiryDate => 'تاريخ الانتهاء';

  @override
  String get phAlarmHint =>
      'فعّل \"المنبهات الدقيقة\" من الإعدادات عشان تشتغل تنبيهات مواعيد الدواء بدقة';

  @override
  String get phErrNotHead => 'فقط رب الأسرة يقدر يعدّل أدوية أحد من العائلة.';

  @override
  String get phErrOffline =>
      'ما فيه نت الحين — ما انحفظ شي. جرّب مرة ثانية لما يرجع.';

  @override
  String get phErrNotFound =>
      'هذا الدواء مو موجود عند العضو الحين — حدّث الصفحة.';

  @override
  String get phErrDuplicate => 'العضو عنده دواء بنفس هذا الاسم.';

  @override
  String get phErrRejected => 'السيرفر رفض الحفظ. جرّب مرة ثانية.';

  @override
  String get tasStateEmpty => 'ابدأ أول تسبيحة والورد بيتفتح';

  @override
  String get tasTabFamily => 'أشجار العائلة';

  @override
  String get tasStatSession => 'في هذي الجلسة';

  @override
  String tasStreakDays(int days) {
    return '$days يوم متتالي';
  }

  @override
  String get tasBloom => 'تفتّحت وردة جديدة!';

  @override
  String get tasNoTreeTitle => 'للحين ما فيه شجرة';

  @override
  String get tasNoTreesMsg => 'أول ما أحد من العائلة يسبّح تظهر شجرته هنا.';

  @override
  String get tasChallengesTitle => 'التحديات العائلية';

  @override
  String get tasNoChallengesAdmin => 'اضغط + وابدأ أول تحدي للعائلة.';

  @override
  String get tasNoChallengesMember => 'اطلب من المدير ينشئ تحدي جديد!';

  @override
  String txWorldEyebrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count معاملة',
      few: '$count معاملات',
      two: 'معاملتين',
      one: 'معاملة وحدة',
      zero: 'للحين ما فيه معاملات',
    );
    return '$_temp0';
  }

  @override
  String txWorldState(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count تسجّلوا بنفسهم اليوم',
      few: '$count تسجّلوا بنفسهم اليوم',
      two: 'ثنتين تسجّلوا بنفسهم اليوم',
      one: 'وحدة تسجّلت بنفسها اليوم',
      zero: 'للحين ما فيه شي تسجّل بنفسه اليوم',
    );
    return '$_temp0';
  }

  @override
  String get txSourceBank => 'رسالة من البنك';

  @override
  String txSourceBankNamed(String bank) {
    return '$bank · رسالة';
  }

  @override
  String get txSourceReceipt => 'فاتورة مصوّرة';

  @override
  String get txSourceVoice => 'قلتها بصوتك';

  @override
  String get txSourceStatement => 'من كشف الحساب';

  @override
  String get txSourcePharmacy => 'تعبئة الصيدلية';

  @override
  String get txSourceManual => 'كتبتها بيدك';

  @override
  String budgetWorldUntil(int day) {
    return 'لين يوم $day';
  }

  @override
  String budgetWorldDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'باقي $count يوم',
      few: 'باقي $count أيام',
      two: 'باقي يومين',
      one: 'باقي يوم واحد',
      zero: 'آخر يوم',
    );
    return '$_temp0';
  }

  @override
  String budgetWorldState(String amount, String perDay) {
    return 'متاح $amount · $perDay في اليوم';
  }

  @override
  String budgetWorldAvailable(String amount) {
    return 'متاح $amount';
  }

  @override
  String statementWorldStateLess(int pct) {
    return 'صرفت $pct٪ أقل من نفس الفترة الشهر اللي فات';
  }

  @override
  String statementWorldStateMore(int pct) {
    return 'صرفت $pct٪ أكثر من نفس الفترة الشهر اللي فات';
  }

  @override
  String get statementWorldStateSame => 'صرفك مثل الشهر اللي فات';

  @override
  String get statementWorldStateNone => 'استورد كشفك وشف فلوسك وين راحت';

  @override
  String get statementWorldBreakdownTitle => 'فلوسك من وين تدخل وين تطلع';

  @override
  String get statementWorldIn => 'الدخل';

  @override
  String get statementWorldEmptyTitle => 'ما فيه حركات هذا الشهر للحين';

  @override
  String get statementWorldEmptyBody =>
      'استورد كشفك أو سجّل معاملة، وتلقى هنا الدخل والمصروف حسب الفئة.';

  @override
  String get statementPickBody =>
      'اختر كشف حسابك: PDF من تطبيق البنك، أو صورة، أو ملف CSV. زاد يقرا الحركات ويراجعها على رصيد الكشف، وما يتسجل شي إلا بعد ما تراجعها.';

  @override
  String get statementReading => 'أقرا الكشف… الكشف الطويل ياخذ دقيقة';

  @override
  String get statementPickButton => 'اختيار الكشف';

  @override
  String get statementMapIntro =>
      'حدد أي عمود من الملف يمثل كل بيان — الملف يختلف من بنك لبنك';

  @override
  String get statementMapDate => 'عمود التاريخ';

  @override
  String get statementMapTitle => 'عمود الوصف/العنوان';

  @override
  String get statementMapAmount => 'عمود المبلغ';

  @override
  String get statementMapCategory => 'عمود التصنيف (اختياري)';

  @override
  String get statementMapInvert =>
      'اعكس إشارة المبلغ (لو السالب هنا يعني دخل مو مصروف)';

  @override
  String get statementMapContinue => 'متابعة للمراجعة';

  @override
  String get statementMapNone => 'بدون';

  @override
  String statementMapColumnN(int n) {
    return 'عمود $n';
  }

  @override
  String statementPreviewCount(int rows, int checked) {
    return '$rows صف — $checked محدد للاستيراد';
  }

  @override
  String get statementPreviewEmptyTitle => 'ما لقيت أي معاملة في الملف';

  @override
  String get statementPreviewEmptyBody =>
      'الملف انقرا بس ما فيه صفوف أقدر أستوردها — تأكد إنه كشف حساب وإن صيغته CSV أو PDF مقروء.';

  @override
  String get statementRowUnreadable =>
      'تعذّرت قراءة التاريخ أو المبلغ في هذا الصف';

  @override
  String get statementRowBalance =>
      'الرصيد في الكشف مو متطابق مع هذا الصف — راجع المبلغ';

  @override
  String get statementCheckBalanced => 'الأرقام متطابقة مع رصيد الكشف';

  @override
  String get statementCheckMismatch =>
      'فيه أرقام مو متطابقة مع رصيد الكشف — الصفوف هذي غير معلّمة، راجعها';

  @override
  String get statementCheckUnknown =>
      'الكشف ما فيه رصيد أراجع عليه — راجع كل صف قبل الاستيراد';

  @override
  String statementDropped(String text, int n) {
    return '$text. وفيه $n صف ما قدرت أقراه.';
  }

  @override
  String placesWorldEyebrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count خروجة',
      few: '$count خروجات',
      two: 'خروجتين',
      one: 'خروجة وحدة',
      zero: 'ما فيه خروجات للحين',
    );
    return '$_temp0';
  }

  @override
  String placesWorldState(int count, String alerts) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مكان',
      few: '$count أماكن',
      two: 'مكانين',
      one: 'مكان واحد',
      zero: 'ما فيه أماكن',
    );
    String _temp1 = intl.Intl.selectLogic(alerts, {
      'on': 'تنبيهات الشارع شغّالة',
      'other': 'تنبيهات الشارع مقفّلة',
    });
    return '$_temp0 · $_temp1';
  }

  @override
  String get docsPrivacy =>
      'زاد يحفظ نوع المستند وتاريخ انتهائه بس — بدون رقم ولا صورة — ويذكّرك قبلها.';

  @override
  String get docsEmptyTitle => 'ما فيه مستندات مسجّلة';

  @override
  String get docsSaveFailedEdit =>
      'ما انحفظ — يمكن فيه مستند بنفس النوع والاسم، أو ما فيه نت.';

  @override
  String get docsSaveFailedAdd => 'ما انحفظ — تأكد من النت.';

  @override
  String get docsDeleteFailed => 'ما انحذف — تأكد من النت.';

  @override
  String get maintStateNone => 'ما فيه جهاز مسجّل للحين';

  @override
  String get maintEmptyTitle => 'ما فيه أجهزة مسجّلة للحين';

  @override
  String get maintEmptyMessage =>
      'سجّل المكيف أو السخان أو السيارة، وزاد يذكّرك بموعد صيانتها وضمانها.';

  @override
  String get maintTechnicians => 'فنيين أثق فيهم';

  @override
  String get maintTechniciansHint => 'اتصل أو أرسل واتساب لفني جرّبته';

  @override
  String get maintAddFailed => 'ما انسجّل الجهاز — تأكد من النت.';

  @override
  String get notifMarkAllRead => 'علّم الكل كمقروء';

  @override
  String get notifAllRead => 'الكل مقروء';

  @override
  String achWorldState(int done, int total) {
    return '$done من $total إنجاز';
  }

  @override
  String achLevel(int level) {
    return 'المستوى $level';
  }

  @override
  String achLevelPoints(int points, int next) {
    return '$points من $next نقطة';
  }

  @override
  String get achOnTrack => 'أنت على الطريق الصحيح!';

  @override
  String get achContributions => 'المساهمات';

  @override
  String get achStreak => 'التسلسل';

  @override
  String get achShelf => 'الإنجازات';

  @override
  String get achNext => 'الإنجاز التالي';

  @override
  String get achLocked => 'مقفول';

  @override
  String get achLoadFailed => 'ما قدرنا نجيب الإنجازات الحين';

  @override
  String get achLoadFailedHint => 'تأكد من الاتصال وحاول مرة ثانية';

  @override
  String get achRetry => 'حاول مرة ثانية';

  @override
  String get pricesEyebrow => 'لوحة الأسعار';

  @override
  String get pricesWorldNeutral => 'أسعار السوق من بلاغات الناس';

  @override
  String get pricesWorldFlat => 'الأسعار ثابتة اليوم';

  @override
  String pricesWorldUp(String name) {
    return '$name طالع';
  }

  @override
  String pricesWorldDown(String name) {
    return '$name نازل';
  }

  @override
  String pricesWorldUpDown(String up, String down) {
    return '$up طالع، $down نازل';
  }

  @override
  String get pricesMine => 'مساهماتك';

  @override
  String get pricesReportNew => 'سجّل سعراً جديداً';

  @override
  String get pricesCheapestTitle => 'أرخص سعر حولك';

  @override
  String get pricesCheapestNote =>
      'من بلاغات مجتمع زاد آخر ١٤ يوماً — وليست أسعاراً رسمية';

  @override
  String get pricesCityLabel => 'المدينة أو المنطقة (اختياري)';

  @override
  String get pricesSearch => 'ابحث';

  @override
  String get pricesFetchFailed => 'ما قدرنا نجيب الأسعار الحين';

  @override
  String get pricesFetchFailedHint => 'تأكد من الإنترنت وحاول مرة ثانية';

  @override
  String get pricesRetry => 'حاول مرة ثانية';

  @override
  String get pricesNoReportsTitle => 'ما فيه بلاغات هنا للحين';

  @override
  String get pricesNoReportsHint => 'كن أول من يبلّغ عن سعر — جيرانك بيشكرونك';

  @override
  String get pricesFirstReport => 'سجّل أول سعر';

  @override
  String pricesRowMeta(String where, int count) {
    return '$where · $count بلاغ';
  }

  @override
  String get pricesTrendsTitle => 'ترندات سوقك';

  @override
  String pricesTrendsNote(int days) {
    return 'ما اشترته أو أضافته بيوت كثيرة في بلدك لقائمة التسوق آخر $days يوم — بدون أسماء ولا محلات';
  }

  @override
  String get pricesTrendsNoMarket => 'اختر بلدك أولاً';

  @override
  String get pricesTrendsNoMarketHint => 'الترندات تُحسب لكل بلد على حدة.';

  @override
  String get pricesTrendsEmpty => 'ما فيه ترند في سوقك للحين';

  @override
  String pricesTrendsEmptyHint(int homes) {
    return 'يظهر الصنف هنا لما يشتريه أو يضيفه $homes بيوت مختلفة على الأقل — حتى لا يُعرف أحد من مشترياته. كل فاتورة تصوّرها تقرّب هذا اليوم.';
  }

  @override
  String get pricesTrendUp => 'يزيد';

  @override
  String get pricesTrendDown => 'يقل';

  @override
  String get pricesTrendFlat => 'ثابت';

  @override
  String get pricesTrendFresh => 'جديد';

  @override
  String pricesHomes(int n) {
    return '$n بيوت';
  }

  @override
  String get pricesTopTitle => 'أكثر المشاركين';

  @override
  String get pricesTopNone => 'ما فيه مساهمات للحين';

  @override
  String get pricesTopNoneHint =>
      'سجّل أول سعر رأيته في السوق — تظهر مساهمتك هنا وتساعد جيرانك يلقون أرخص مكان.';

  @override
  String pricesContributor(int rank) {
    return 'المساهم $rank';
  }

  @override
  String pricesContribCount(int n) {
    return '$n مساهمات';
  }

  @override
  String get settingsAdsUnavailable => 'ما فيه اختيارات خصوصية متاحة الحين';

  @override
  String get crowdSharingTitle => 'شارك أسعارك في الأسعار المجمّعة';

  @override
  String get crowdSharingBody =>
      'الأسعار اللي تبلّغ عنها وأصناف قايمة تسوقك تدخل في أرخص الأسعار والترندات. الأدوية والصحة ما تدخل أبداً. إذا أوقفته، بياناتك تختفي من الأرقام المجمّعة من أول تحديث، وما تنحذف.';

  @override
  String get crowdSharingSaveFailed =>
      'ما قدرنا نحفظ الاختيار هذا الحين. جرّب مرة ثانية لما يكون فيه نت.';

  @override
  String get homeTodayTitle => 'اليوم في بيتك';

  @override
  String get homeTodayEmpty => 'ما فيه نواقص ولا جرعات ولا تجديدات قريبة';

  @override
  String get homeTodayEmptyHint => 'اليوم هادي. أي شي يحتاج انتباهك بيظهر هنا.';

  @override
  String get homeTodayShortTitle => 'نواقص تنشرى';

  @override
  String get homeGreetDawnAnon => 'صباح الخير';

  @override
  String get homeGreetMorningAnon => 'أهلاً فيك';

  @override
  String get homeGreetNoonAnon => 'نهارك سعيد';

  @override
  String get homeGreetEveningAnon => 'مساء الخير';

  @override
  String get homeGreetNightAnon => 'ليلة هادية';

  @override
  String get tasbihaHomeStart => 'ابدأ بستانك بأول تسبيحة';

  @override
  String tasbihaHomeMature(int score) {
    return 'الشجرة كبرت · $score تسبيحة';
  }

  @override
  String compStateMissions(int n) {
    return 'باقي $n من مهام اليوم';
  }

  @override
  String compStateAllDone(String name) {
    return '$name مبسوط — خلّصت مهام اليوم';
  }

  @override
  String get compUnreachableTitle => 'ما قدرنا نوصل للرفيق';

  @override
  String get compStatToday => 'نقاط اليوم';

  @override
  String get compMissionsTitle => 'مهام اليوم';

  @override
  String compMissionsAllDone(int n) {
    return 'خلّصت الثلاث! أخذت $n بذرة اليوم.';
  }

  @override
  String compWeekDone(int days) {
    return 'خلّصته! سجّلت $days أيام هذا الأسبوع';
  }

  @override
  String get compBuyNo => 'مو الحين';

  @override
  String compBought(String name) {
    return 'مبروك! $name صار لك';
  }

  @override
  String get compReasonNotOwned => 'للحين ما عندك — افتحه أول.';

  @override
  String get compReasonOwned => 'هذا عندك من قبل.';

  @override
  String get compReasonSeason => 'هذا يطلع في موسمه بس.';

  @override
  String get compReasonNotForSeeds => 'هذا ما يُباع بالبذور.';

  @override
  String get compReasonWrongCode => 'الكود هذا مو صحيح، راجعه مرة ثانية.';

  @override
  String get compReasonClaimed => 'أنت كتبت كود صديق من قبل.';

  @override
  String get compReasonOffline => 'ما فيه اتصال الحين — حاول مرة ثانية.';

  @override
  String get compPlayUnavailable => 'Google Play غير متاح على هذا الجوال.';

  @override
  String get compPlayNotOnPlay =>
      'هذا للحين مو متاح على Google Play — جرّب بالبذور.';

  @override
  String get compSeedShopBody =>
      'البذور تتجمع مجاناً من عاداتك، وهذا لمن ما يبي ينتظر.';

  @override
  String get compHowAi => 'البذور للدولاب بس — ما تتحول لمحاولات ذكاء اصطناعي.';

  @override
  String get gamesWorldEmpty => 'للحين ما لعبت اليوم';

  @override
  String offersEyebrowMine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count من إشعاراتك',
      few: '$count من إشعاراتك',
      two: 'اثنين من إشعاراتك',
      one: 'واحد من إشعاراتك',
    );
    return '$_temp0';
  }

  @override
  String offersStateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count عرض شغال',
      few: '$count عروض شغالة',
      two: 'عرضين شغالين',
      one: 'عرض واحد شغال',
    );
    return '$_temp0';
  }

  @override
  String get offersStateEmpty => 'ما فيه عروض شغالة الحين';

  @override
  String get offersMineTitle => 'من إشعاراتك';

  @override
  String get offersPartnerTitle => 'كوبونات لبلدك';

  @override
  String get offersCopy => 'انسخ';

  @override
  String offersCopied(String code) {
    return 'اننسخ الكود $code';
  }

  @override
  String get offersNoCode => 'بدون كود';

  @override
  String get offersExpiresToday => 'ينتهي اليوم';

  @override
  String offersExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'ينتهي بعد $count يوم',
      few: 'ينتهي بعد $count أيام',
      two: 'ينتهي بعد يومين',
      one: 'ينتهي بكرة',
    );
    return '$_temp0';
  }

  @override
  String offersPercentOff(String percent) {
    return 'خصم $percent٪';
  }

  @override
  String offersAmountOff(String amount, String currency) {
    return 'خصم $amount $currency';
  }

  @override
  String get offersFallbackTitle => 'عرض خاص';

  @override
  String get offersEmptyTitle => 'ما فيه عروض شغالة';

  @override
  String get offersEmptyMessage =>
      'أول ما يظهر كوبون لبلدك أو يوصلك إشعار بخصم من تطبيق تسوق، تلقاه هنا. اسحب لتحت للتحديث.';

  @override
  String get offersOpenFailed => 'ما قدرنا نفتح العرض';

  @override
  String get familyWorldNone => 'ما عندك عيلة للحين';

  @override
  String familyWorldChores(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهمة قدامكم',
      few: '$count مهام قدامكم',
      two: 'مهمتين قدامكم',
      one: 'مهمة وحدة قدامكم',
    );
    return '$_temp0';
  }

  @override
  String familyWorldRequests(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count طلب مصروف ينتظر قرارك',
      few: '$count طلبات مصروف تنتظر قرارك',
      two: 'طلبين مصروف ينتظرون قرارك',
      one: 'طلب مصروف ينتظر قرارك',
    );
    return '$_temp0';
  }

  @override
  String get familyLoadingMessage =>
      'أول مرة تحتاج إنترنت. اسحب لتحت إذا تأخر.';

  @override
  String get familyRetry => 'جرّب مرة ثانية';

  @override
  String get familyCodeHint => 'مثال: ZAD-1234';

  @override
  String get familyJoinPasteLink => 'عندك رابط دعوة؟ افتح نافذة الانضمام';

  @override
  String get familyChatCardYou => 'أنت';

  @override
  String familyChatOnlineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count متصلين الحين',
      one: 'واحد متصل الحين',
    );
    return '$_temp0';
  }

  @override
  String get familyFollowStarted => 'بدأت المتابعة.';

  @override
  String get chorePlanFailed => 'ما قدرت أوزّع المهام الحين.';

  @override
  String get chorePlanEmptyTitle => 'ما فيه مهام مفتوحة تتوزع';

  @override
  String get guardEventsTitle => 'صحة العقل';

  @override
  String get guardEventsEmptyTitle => 'زاد ما رفض شي لين الحين';

  @override
  String get guardEventsEmptyBody =>
      'لما زاد يرفض يكتب شي (مبلغ غلط، صنف مو موجود…) يظهر السبب هنا.';

  @override
  String get guardEventsLast7Days => 'آخر ٧ أيام';

  @override
  String get guardEventsNone7Days => 'ما فيه رفض في آخر ٧ أيام';

  @override
  String get guardEventsRecent => 'آخر الرفوض';

  @override
  String get guardEventsErrorTitle => 'ما قدرت أجيب الرفوض';

  @override
  String get guardEventsErrorBody => 'اسحب لتحت نجرب مرة ثانية.';

  @override
  String get settingsGuardEventsSubtitle => 'اللي رفض زاد يكتبه، وأسباب الرفض';

  @override
  String get guardReason_item_not_found => 'السجل هذا مو موجود عندك';

  @override
  String get guardReason_member_not_found => 'ما فيه فرد بهذا الاسم في البيت';

  @override
  String get guardReason_name_invalid => 'اسم الصنف لازم يكون من ٢ لـ١٢٠ حرف';

  @override
  String get guardReason_qty_not_positive => 'الكمية لازم تكون أكبر من صفر';

  @override
  String get guardReason_qty_too_large =>
      'الكمية كبيرة بشكل مو منطقي — تأكد من العميل';

  @override
  String get guardReason_qty_negative => 'الكمية ما تقدر تكون بالسالب';

  @override
  String get guardReason_category_unknown => 'الفئة مو من الفئات المعروفة';

  @override
  String get guardReason_expiry_bad_format =>
      'تاريخ الصلاحية لازم يكون YYYY-MM-DD';

  @override
  String get guardReason_expiry_before_purchase =>
      'تاريخ الصلاحية قبل اليوم — تأكد من العميل';

  @override
  String get guardReason_amount_invalid =>
      'الكمية المستخدمة لازم تكون أكبر من صفر';

  @override
  String get guardReason_amount_too_large =>
      'الكمية المستخدمة كبيرة بشكل مو منطقي';

  @override
  String get guardReason_restock_mode_unknown =>
      'النوع إما staple أو occasional';

  @override
  String get guardReason_already_purchased =>
      'هذا السطر انشطب من القائمة من قبل';

  @override
  String get guardReason_member_not_granted =>
      'هذا الفرد مو في العائلة أو ما وافق إنك تتابع أدويته';

  @override
  String get guardReason_patch_empty => 'ما فيه شي يتعدل';

  @override
  String get guardReason_patch_field_unknown => 'هذا الحقل ما يتعدل من هنا';

  @override
  String get guardReason_dose_times_invalid =>
      'مواعيد الجرعات لازم تكون HH:MM مفصولة بفاصلة';

  @override
  String get guardReason_dose_count_invalid => 'عدد الجرعات في اليوم من ١ لـ٢٤';

  @override
  String get guardReason_qty_invalid =>
      'الكمية لازم تكون رقم صحيح من ٠ لـ١٠٠٠٠';

  @override
  String get guardReason_dosage_too_long => 'الجرعة مكتوبة طويلة زيادة';

  @override
  String get guardReason_dose_already_logged =>
      'هذي الجرعة مسجلة من قبل — الكمية ما انخصمت مرة ثانية';

  @override
  String get guardReason_amount_not_positive => 'المبلغ لازم يكون رقم موجب';

  @override
  String get guardReason_amount_over_cap =>
      'هذا المبلغ كبير بشكل غير منطقي — تأكد منه';

  @override
  String get guardReason_title_invalid => 'اكتب وصف قصير للمعاملة (لين ٨٠ حرف)';

  @override
  String get guardReason_title_guessed =>
      'هذا الوصف تخمين — اسأل العميل الفلوس هذي راحت على إيش قبل ما تسجلها';

  @override
  String get guardReason_txn_kind_unknown => 'النوع إما expense أو income';

  @override
  String get guardReason_wallet_unknown => 'المحفظة إما cash أو card أو bank';

  @override
  String get guardReason_transfer_to_missing => 'التحويل لازم يقول رايح وين';

  @override
  String get guardReason_transfer_change_unsupported =>
      'التحويل ما يتسوي بالتعديل — سجله معاملة جديدة';

  @override
  String get guardReason_text_too_long => 'الفئة أو اسم المحل طويل زيادة';

  @override
  String get guardReason_for_person_invalid => '«لمين» لازم يكون من ١ لـ٤٠ حرف';

  @override
  String get guardReason_date_invalid =>
      'تاريخ العملية مو واضح أو في المستقبل أو أقدم من سنة';

  @override
  String get guardReason_category_invalid =>
      'اسم الفئة لازم يكون من ٢ لـ٤٠ حرف';

  @override
  String get guardReason_no_category_budget => 'ما فيه سقف على هذي الفئة أصلاً';

  @override
  String get guardReason_subscription_title_invalid =>
      'اسم الاشتراك لازم يكون من ٢ لـ١٢٠ حرف';

  @override
  String get guardReason_renewal_date_invalid =>
      'تاريخ التجديد لازم يكون تاريخ صحيح بصيغة YYYY-MM-DD';

  @override
  String get guardReason_billing_cycle_invalid =>
      'دورة الدفع إما MONTHLY أو YEARLY';

  @override
  String get guardReason_due_day_invalid => 'يوم الاستحقاق لازم يكون من ١ لـ٣١';

  @override
  String get guardReason_is_active_invalid => 'التفعيل لازم يكون true أو false';

  @override
  String get guardReason_debt_name_invalid =>
      'اسم الدين لازم يكون من ٢ لـ١٢٠ حرف';

  @override
  String get guardReason_minimum_invalid =>
      'الحد الأدنى الشهري لازم يكون رقم مو سالب';

  @override
  String get guardReason_interest_invalid =>
      'نسبة الفائدة لازم تكون من ٠ لـ١٠٠٠';

  @override
  String get guardReason_balance_negative =>
      'الرصيد المتبقي ما يقدر يكون بالسالب';

  @override
  String get guardReason_obligation_title_invalid =>
      'اسم الالتزام لازم يكون من ٢ لـ١٢٠ حرف';

  @override
  String get guardReason_obligation_kind_invalid =>
      'نوع الالتزام إما rent أو installment أو tuition أو utility أو other';

  @override
  String get guardReason_recurrence_invalid =>
      'التكرار إما monthly أو quarterly أو yearly أو once';

  @override
  String get guardReason_installments_invalid =>
      'عدد الأقساط لازم يكون رقم صحيح من ١ لـ٦٠٠';

  @override
  String get guardReason_already_inactive => 'هذا الالتزام انلغى من قبل';

  @override
  String get guardReason_device_name_invalid =>
      'اسم الجهاز لازم يكون من ٢ لـ١٢٠ حرف';

  @override
  String get guardReason_device_category_invalid =>
      'فئة الجهاز طويلة زيادة (٦٠ حرف بالكثير)';

  @override
  String get guardReason_day_invalid =>
      'التاريخ لازم يكون يوم صحيح بصيغة YYYY-MM-DD';

  @override
  String get guardReason_interval_invalid =>
      'الفاصل بين الصيانات لازم يكون عدد أيام صحيح وموجب';

  @override
  String get guardReason_cost_invalid =>
      'التكلفة لازم تكون رقم موجب في الحدود المنطقية';

  @override
  String get guardReason_kind_invalid => 'النوع مو من الأنواع المعروفة';

  @override
  String get guardReason_holder_invalid =>
      'اسم صاحب المستند لازم يكون بدون مسافات زيادة ولين ٤٠ حرف';

  @override
  String get guardReason_label_invalid =>
      'اسم المستند لازم يكون بدون مسافات زيادة ولين ٤٠ حرف';

  @override
  String get guardReason_label_required => 'مستند «other» يحتاج اسم';

  @override
  String get guardReason_date_out_of_range =>
      'تاريخ الانتهاء مو معقول (بين ٢٠٠٠ و٢١٠٠)';

  @override
  String get guardReason_appt_title_invalid =>
      'اسم الموعد لازم يكون من ٢ لـ١٦٠ حرف';

  @override
  String get guardReason_starts_at_invalid => 'وقت الموعد مو واضح';

  @override
  String get guardReason_appt_recurrence_invalid =>
      'التكرار لازم يكون once أو hourly أو daily أو weekly أو monthly';

  @override
  String get guardReason_source_invalid => 'مصدر الموعد مو معروف';

  @override
  String get guardReason_remind_invalid =>
      'التذكير قبله لازم يكون دقايق صحيحة من ٠ لـ١٠٠٨٠';

  @override
  String get guardReason_place_too_long =>
      'اسم المكان طويل زيادة (١٢٠ حرف بالكثير)';

  @override
  String get guardReason_status_invalid =>
      'الحالة لازم تكون upcoming أو done أو cancelled';

  @override
  String get guardReason_user_not_found => 'حساب العميل مو موجود';

  @override
  String get guardReason_cycle_day_invalid =>
      'يوم بداية الدورة رقم صحيح من ١ لـ٣١';

  @override
  String get guardReason_currency_invalid =>
      'العملة كود ISO من ٣ حروف كابيتال (مثل EGP)';

  @override
  String get guardReason_country_invalid =>
      'البلد كود ISO من حرفين كابيتال (مثل EG)';

  @override
  String get guardReason_balance_invalid => 'الرصيد لازم يكون رقم مو سالب';

  @override
  String get guardReason_sleep_time_invalid => 'المواعيد بصيغة HH:MM (٢٤ ساعة)';

  @override
  String get guardReason_sleep_bed_out_of_range =>
      'النوم من ٢٠:٠٠ لـ٠٣:٠٠ — شغل ليلي؟ اسأله وما تحفظش';

  @override
  String get guardReason_sleep_wake_out_of_range => 'الصحيان من ٠٤:٠٠ لـ١٢:٠٠';

  @override
  String get guardReason_setting_unknown =>
      'هذا الإعداد إما pet_calls أو food_pattern';

  @override
  String get guardReason_goal_title_invalid => 'عنوان الهدف من ٤ لـ٢٠٠ حرف';

  @override
  String get guardReason_metric_too_long => 'وصف المقياس طويل زيادة';

  @override
  String get guardReason_target_invalid =>
      'المبلغ المستهدف لازم يكون رقم موجب ومنطقي';

  @override
  String get guardReason_deadline_invalid => 'تاريخ الهدف مو واضح';

  @override
  String get guardReason_unit_invalid => 'الوحدة إما money أو count';

  @override
  String get guardReason_goal_not_found => 'ما فيه هدف بهذا الاسم عند العميل';

  @override
  String get guardReason_goal_amount_invalid =>
      'المبلغ لازم يكون رقم مو صفر وفي حدود المنطق';

  @override
  String get guardReason_goal_not_amount =>
      'هذا الهدف يتعد بالمهام مو بالفلوس — تقدمه يتحسب لحاله.';

  @override
  String get guardReason_challenge_already_active =>
      'عنده تحدي شغال من قبل — شجعه يكمله أو اسأله إذا يبي يقفله أول (stop_savings_challenge).';

  @override
  String get guardReason_no_active_challenge => 'ما فيه تحدي شغال أصلاً';

  @override
  String get guardReason_challenge_cap_invalid =>
      'السقف اليومي لازم يكون رقم موجب ومنطقي';

  @override
  String get guardReason_challenge_length_invalid => 'مدة التحدي من ٧ لـ٩٠ يوم';

  @override
  String get guardReason_challenge_date_invalid => 'تاريخ بداية التحدي مو واضح';

  @override
  String get guardReason_dose_slot_invalid => 'موعد الجرعة مو تاريخ واضح';

  @override
  String get guardReason_snooze_minutes_invalid => 'التأجيل من ٥ لـ٢٤٠ دقيقة';

  @override
  String get guardReason_fallback => 'انرفضت الكتابة';

  @override
  String get pantryWhoseField => 'لمن؟';

  @override
  String get pantryWhoseMe => 'أنا';

  @override
  String pantryRateEstimate(String days) {
    return 'تقديرنا إنه يكفي قرابة $days يوم';
  }

  @override
  String get pantryRateFaster => 'يخلص أسرع';

  @override
  String get pantryRateSlower => 'يخلص أبطأ';

  @override
  String get pantryRateSaved => 'سجّلنا تصحيحك';

  @override
  String get permSheetBody =>
      'عشان زاد ينبّهك ويتابع بيتك من دون ما تفتح التطبيق، نحتاج هذي الأذونات. كل واحد منها اختياري، وتقدر تغيّره من إعدادات الجوال في أي وقت.';

  @override
  String get permBankWhy =>
      'زاد يقرأ إشعارات البنك والدفع عشان يسجّل المشتريات عنك. قبل ما تفعّله بتشوف بالضبط وش ينقرأ ومين يوصله.';

  @override
  String get permLater => 'مو الحين';

  @override
  String get notifReadsSwitchesTitle => 'قراءة الإشعارات';

  @override
  String get notifReadsPrivacy =>
      'كل خيار مقفل لين تفتحه بنفسك. وتقدر تقفله في أي وقت.';

  @override
  String get notifReadsAppointment => 'حجوزات الدكتور';

  @override
  String get notifReadsTrip => 'الطيران';

  @override
  String get notifReadsDocument => 'أبشر والخدمات';

  @override
  String get notifReadsExplain =>
      'نقرا الإشعار ونطلّع التاريخ والمكان بس، والنص ينمسح.';

  @override
  String get notifReadsSaveFailed => 'ما قدرنا نحفظ التغيير، حاول مرة ثانية';

  @override
  String get notifReadsTodayTitle => 'وش قرا زاد اليوم';

  @override
  String get notifReadsEmptyTitle => 'للحين ما انقرا شي اليوم';

  @override
  String get notifReadsEmptyBody =>
      'أول ما يوصلك إشعار من نوع مفتوح، بتلقى هنا التاريخ والمكان اللي طلعناهم منه.';

  @override
  String get notifReadsLoadFailed => 'ما قدرنا نحمّل، اضغط للمحاولة مرة ثانية';

  @override
  String get notifReadsDate => 'التاريخ';

  @override
  String get notifReadsTime => 'الوقت';

  @override
  String get notifReadsPlace => 'المكان';

  @override
  String get stuckNotificationRecord => 'سجّله';

  @override
  String wsExpiring7d(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count غرض قرّبت صلاحيته هالأسبوع',
      few: '$count أغراض قرّبت صلاحيتها هالأسبوع',
      two: 'غرضين قرّبت صلاحيتهم هالأسبوع',
      one: 'غرض قرّبت صلاحيته هالأسبوع',
    );
    return '$_temp0';
  }

  @override
  String wsMemberTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count مهمة مفتوحة',
      few: '$count مهام مفتوحة',
      two: 'مهمتين مفتوحتين',
      one: 'مهمة مفتوحة',
      zero: 'ما فيه مهام مفتوحة',
    );
    return '$_temp0';
  }

  @override
  String get wsOnlineNow => 'متصل الحين';

  @override
  String get wsLastSeenNever => 'للحين ما ظهر';

  @override
  String get storeOpenError => 'ما قدرنا نفتح المتجر الحين، جرّب بعد شوي';

  @override
  String get kidsSchoolToday => 'جدول المدرسة اليوم';

  @override
  String get familyChatReceiptNobody => 'للحين ما استلمها أحد';

  @override
  String get schoolTimetableEmpty => 'للحين ما فيه حصص';

  @override
  String get picksBarTitle => 'ترشيحات زاد';

  @override
  String get sheinBarTitle => 'تسوق من SHEIN';

  @override
  String get sheinBarSub => 'الرائج الآن وما يحتاجه بيتك';

  @override
  String get sheinBarTrending => 'رائج';

  @override
  String get sheinBarNeeded => 'تحتاجه';

  @override
  String get sheinBarOpen => 'عرض المنتج';

  @override
  String get homeSeeMore => 'شوف أكثر';

  @override
  String get homeFamilyStripTitle => 'العائلة الحين';

  @override
  String homeCriticalPantry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count غرض خلص أو خرب في المخزن',
      few: '$count أغراض خلصت أو خربت في المخزن',
      two: 'غرضين خلصوا أو خربوا في المخزن',
      one: 'غرض خلص أو خرب في المخزن',
    );
    return '$_temp0';
  }

  @override
  String get fourthWallRepeatedPetTap1 =>
      'كفاية دغدغة، أنا شخصية في تطبيق مو لعبة ضغط.';

  @override
  String get fourthWallRepeatedPetTap2 =>
      'لو كملت تضغط كذا بتلقى الجزرة زعلانة.';

  @override
  String get fourthWallRepeatedPetTap3 => 'أنا حاس فيك من ورا الشاشة.';

  @override
  String get fourthWallLongIdle1 => 'ساكت من زمان، تحتاج شي؟';

  @override
  String get fourthWallLongIdle2 => 'أنا هنا، في الشاشة اللي قدامك.';

  @override
  String get fourthWallLongIdle3 =>
      'لو ما تدري من وين تبدأ، اضغط على المايك وقل أي شي.';

  @override
  String get fourthWallPointAtAction1 => 'الزر اللي تدور عليه هنا.';

  @override
  String get fourthWallPointAtAction2 => 'هذا المكان الصح.';

  @override
  String get fourthWallPointAtAction3 => 'اضغط هنا وأنا أكمّل معاك.';

  @override
  String get fourthWallReturnAfterAbsence1 => 'اشتقت لك، وين كنت؟';

  @override
  String get fourthWallReturnAfterAbsence2 => 'أهلاً من جديد، البيت ينتظرك.';

  @override
  String get fourthWallReturnAfterAbsence3 => 'رجعت، وأنا للحين هنا.';

  @override
  String fourthWallAwayHours1(int hours) {
    return 'غبت $hours ساعة، مو إنك وحشتني ولا شي.';
  }

  @override
  String fourthWallAwayHours2(int hours) {
    return 'رجعت! $hours ساعة وأنا أطالع الباب.';
  }

  @override
  String fourthWallAwayHours3(int hours) {
    return '$hours ساعة؟ كنت أعدّ البلاط.';
  }

  @override
  String get fourthWallAwayDay1 => 'صار لك يوم كامل ما جيت، ظنيتك نسيتني.';

  @override
  String get fourthWallAwayDay2 => 'يوم بحاله؟ كنت أعدّ البلاط.';

  @override
  String get fourthWallAwayDay3 => 'يوم كامل بدونك، البيت كان هادي مرة.';

  @override
  String fourthWallSmallHours1(int hour) {
    return 'الساعة $hour بالليل! وش تسوي صاحي؟';
  }

  @override
  String fourthWallSmallHours2(int hour) {
    return 'احنا الاثنين صاحيين الساعة $hour، سرّنا.';
  }

  @override
  String fourthWallSmallHours3(int hour) {
    return 'الساعة $hour والدنيا ساكتة، تحتاج شي؟';
  }

  @override
  String get fourthWallDawn1 => 'صاحي بدري، ولا للحين ما نمت؟';

  @override
  String get fourthWallDawn2 => 'الفجر توه طالع وأنت هنا؟ برافو.';

  @override
  String get fourthWallDawn3 => 'صباح بدري، أنا جاهز لو أنت جاهز.';

  @override
  String get fourthWallPeek1 => 'بخ! كنت مخبي ورا طرف الشاشة.';

  @override
  String get fourthWallPeek2 => 'تدور علي؟ هذا أنا هنا.';

  @override
  String get fourthWallPeek3 => 'طلعت من ورا الشاشة، ولقيتك للحين هنا.';

  @override
  String get fourthWallPetMoved1 => 'هنا؟ تمام، المنظر من هنا أحلى.';

  @override
  String get fourthWallPetMoved2 => 'تنقلني؟ طيب قل لي أول.';

  @override
  String get fourthWallPetMoved3 => 'تمام، بجلس هنا وأتفرج عليك.';

  @override
  String get fourthWallSpendLogged1 => 'شفتك وأنت تسجل، كذا الحساب مضبوط.';

  @override
  String get fourthWallSpendLogged2 => 'انسجلت قدامي، كفو.';

  @override
  String get fourthWallSpendLogged3 => 'كل ما تسجل أفهم بيتك أكثر.';

  @override
  String get fourthWallGameInvite1 => 'تجي نلعب سوا؟ اضغط هنا.';

  @override
  String get fourthWallGameInvite2 => 'أنا فاضي وأنتظرك في لعبة، اضغط هنا.';

  @override
  String get fourthWallGameInvite3 => 'عندي لعبة حلوة، تلعب معي؟ اضغط هنا.';

  @override
  String fourthWallPaywall1(String name) {
    return 'أشوفك تطالع الأسعار، خذ وقتك.';
  }

  @override
  String fourthWallPaywall2(String name) {
    return 'ما بضغط عليك، بس $name بيفرح مرة.';
  }

  @override
  String fourthWallPaywall3(String name) {
    return 'لا تشيل هم، أنا معاك في الحالتين.';
  }

  @override
  String questHint(String name) {
    return 'المس الشاشة عشان $name يقفز، وكمّل لمس عشان يقفز أعلى';
  }

  @override
  String get savingsSceneEmpty =>
      'ما فيه صندوق للحين. افتح أول صندوق وأنا أعدّ معك.';

  @override
  String get aiSceneWaiting => 'أحلل حركاتك وأكتب لك التقرير، لحظة…';

  @override
  String aiSceneEmpty(int count) {
    return 'سجلت $count من 3 مصاريف. كمّل وأنا أحللها معك.';
  }

  @override
  String get aiSceneResult => 'التقرير جاهز. هذا أهم ما لقيته.';

  @override
  String get nearbySceneEmpty =>
      'ما فيه شي قريب منك الحين. حدّد موقعك وأنا أدوّر.';

  @override
  String nearbySceneResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'لقيت $count محل قريب منك.',
      few: 'لقيت $count محلات قريبة منك.',
      two: 'لقيت محلين قريبين منك.',
      one: 'لقيت محل واحد قريب منك.',
    );
    return '$_temp0';
  }

  @override
  String get scanSceneWaiting => 'أقرأ الفاتورة، لحظة…';

  @override
  String get scanSceneEmpty =>
      'الورقة مو واضحة عندي. صوّرها مرة ثانية وأنا معك.';

  @override
  String get scanSceneResult => 'قرأتها. راجع المبلغ والفئة وأنا معك.';

  @override
  String get supportSceneWaiting => 'اسألني عن أي شي في زاد وأنا معك.';

  @override
  String get supportSceneChatting =>
      'كمّل معي. ولو ما وصلنا لحل، كلّم فريق الدعم.';

  @override
  String get supportSceneTicketSent =>
      'رسالتك وصلت لفريق الدعم. بيردون عليك على إيميلك.';

  @override
  String get marketScenePicking => 'اختر بلدك وأنا أضبط اللهجة والعملة.';

  @override
  String get marketScenePicked => 'تمام. اضغط متابعة وكمّل معي.';

  @override
  String get bankSceneNotGranted =>
      'اسمح لي أقرأ إشعارات البنك وأنا أسجّل مصروفك.';

  @override
  String get bankSceneSilent => 'مفعّل • في انتظار أول إشعار.';

  @override
  String get bankSceneStalled =>
      'وقفت أشوف رسايل البنك. اقفل الإذن وافتحه مرة ثانية.';

  @override
  String get bankSceneFlowing => 'رسايل البنك واصلة وأنا أسجّل معك.';

  @override
  String get bankSceneGuideStep =>
      'خطوة خطوة وأنا معك. الإذن يتفعّل مرة وحدة بس.';

  @override
  String get budgetSuggestionSceneIdle =>
      'حسبت لك ميزانية أقرب لمصروفك الفعلي. تبي تطبّقها؟';

  @override
  String get budgetSuggestionSceneApplied => 'انطبقت. الميزانية تحدّثت.';

  @override
  String get budgetSuggestionSceneDismissed => 'تمام، خليناها زي ما هي.';

  @override
  String get affiliateSuggestionSceneConsent =>
      'أقدر أقترح عليك بدائل للأشياء اللي خلصت. القرار لك.';

  @override
  String get affiliateSuggestionSceneBrowsing =>
      'هذي بدائل للي خلّصته. اختر اللي يناسبك.';

  @override
  String get chefSceneToss => 'هوب! قلبتها في الهوا';

  @override
  String get chefSceneTaste => 'ممم… تبي رشة ملح';

  @override
  String get chefScenePot => 'القدر يغلي… والريحة تجنن';

  @override
  String get chefSceneZadoLabel => 'زادو الشيف';

  @override
  String get chefScenePotLabel => 'قدر الشيف';

  @override
  String get chefCookStart => 'ابدأ الطبخ مع زاد';

  @override
  String get chefCookNext => 'التالي';

  @override
  String get chefCookBack => 'السابق';

  @override
  String get chefCookFinish => 'خلصنا الطبخ';

  @override
  String get chefCookExit => 'اطلع من الطبخ';

  @override
  String get chefCookIngredients => 'جهّز المقادير';

  @override
  String get chefCookTimerStart => 'شغّل المؤقت';

  @override
  String get chefCookTimerStop => 'وقّف المؤقت';

  @override
  String get chefCookTimerDone => 'الوقت خلص';

  @override
  String chefCookTimerLeft(String time) {
    return 'فاضل $time';
  }

  @override
  String chefCookPotLabel(int n, int total) {
    return 'القدر: نزل $n من $total من المقادير';
  }

  @override
  String get chefCookStarsLabel => '٣ نجوم للطباخ الشاطر';

  @override
  String chefCookStepOf(int n, int total) {
    return 'الخطوة $n من $total';
  }

  @override
  String get chefPicksTitle => 'اختيارات الشيف';

  @override
  String get chefPicksSub => 'من مخزنك وذوقك وترند اليوم';

  @override
  String chefPicksFamily(int n) {
    return 'على مقاس عيلة من $n';
  }

  @override
  String chefPickExpiring(String items) {
    return '$items بيخرب قريب، استعمله';
  }

  @override
  String chefPickPantry(String items) {
    return 'عندك $items';
  }

  @override
  String get chefPickTrend => 'ترند اليوم';

  @override
  String chefPickTrendItem(String item) {
    return 'الناس تشتري $item اليوم';
  }

  @override
  String get chefPickLiked => 'عجبتك قبل';

  @override
  String get chefPickDefault => 'اقتراح الشيف اليوم';

  @override
  String chefPickMissing(String items) {
    return 'ناقص: $items';
  }

  @override
  String chefChipAdd(String name) {
    return 'ضيف $name لقايمة التسوق';
  }

  @override
  String chefChipAdded(String name) {
    return '$name على القايمة';
  }

  @override
  String get chefSecretLocked => 'اضغط وافتح سر الشيف';

  @override
  String get chefSecretOpened => 'سر الشيف اتفتح';

  @override
  String get chefStuckButton => 'واقف في حاجة؟';

  @override
  String get chefStuckField => 'اكتب سؤالك عن هذه الخطوة';

  @override
  String get chefStuckSend => 'اسأل زادو';

  @override
  String get chefStuckCancel => 'إلغاء';

  @override
  String get chefStuckClose => 'قفل';

  @override
  String get chefStuckRetry => 'جرّب مرة ثانية';

  @override
  String get chefStuckFailed => 'زادو ما رد هالمرة، جرّب مرة ثانية.';

  @override
  String get chefStuckBusy => 'زادو للحين يرد على سؤال ثاني، انتظر ثانية.';

  @override
  String get chefStuckLocked => 'وصلت حد الأسئلة اليوم، نكمّل بكرة.';

  @override
  String get chefStuckWait1 => 'زادو بيقلّب الحلة وبيفكر…';

  @override
  String get chefStuckWait2 => 'بيدوّر في كراسة الشيف…';

  @override
  String get chefStuckWait3 => 'ثواني والرد جاي، متسيبش الطبخة.';

  @override
  String get chefStuckWait4 => 'بيدوق ويظبط الملح…';

  @override
  String get chefStuckSaid => 'زادو بيقول';

  @override
  String get tasbihaHomeNudge => 'ما سبّحت اليوم بعد، تعال نسبّح معًا';

  @override
  String get shopTitle => 'اشترِ ما ينقصك';

  @override
  String get shopSub => 'من أمازون ومتاجر قريبة منك، بلمسة';

  @override
  String get shopOrder => 'اطلبه';

  @override
  String get shopNearbyTitle => 'قربك';

  @override
  String get shopKindMarket => 'سوبرماركت';

  @override
  String get shopKindPharmacy => 'صيدلية';

  @override
  String get parentReportSubtitle =>
      'ملخص مجمّع لكل ابن، بدون تفاصيل كل عملية.';

  @override
  String get parentReportSceneWaiting => 'أجيب تقارير الأسبوع…';

  @override
  String get parentReportSceneEmpty => 'ما فيه تقرير للحين. يطلع مرة كل أسبوع.';

  @override
  String parentReportDeltaUp(String pct) {
    return 'أكثر بـ$pct٪ من الأسبوع اللي فات';
  }

  @override
  String get parentReportDeltaFlat => 'مثل الأسبوع اللي فات';

  @override
  String get parentReportDeltaNone => 'ما فيه أسبوع قبله للمقارنة';

  @override
  String parentReportLimitExceeded(int count) {
    return 'تجاوز الحد اليومي $count يوم';
  }

  @override
  String get txHeroExpense => 'اكتب وش صرفت، والرصيد يتحدّث لحاله';

  @override
  String get txHeroIncome => 'دخل جديد؟ سجّله ويزيد رصيدك';

  @override
  String get txHeroEdit => 'عدّل اللي يحتاج تعديل';

  @override
  String get groceryHeroLine => 'اختر اللي اشتريته ويدخل المخزن';

  @override
  String get proposalsHeroLine => 'ما ينحسب شي قبل قرارك';

  @override
  String get proposalsLoading => 'أشيّك على الطلبات';

  @override
  String get proposalsLoadingHint => 'لحظة وحدة.';

  @override
  String get oblHeroLine => 'سجّله مرة وزاد يذكّرك بموعده';

  @override
  String get familyLoading => 'نجيب بيانات العيلة…';

  @override
  String get morningDigestTitle => 'موجز الصباح';

  @override
  String get morningDigestToday => 'اليوم';

  @override
  String get morningDigestYesterday => 'أمس';

  @override
  String get adOrPremiumSubscribe => 'اشترك بريميوم';

  @override
  String get familyLoungeTitle => 'صالة البيت';

  @override
  String get familyLoungeInventory => 'أصناف في المخزون';

  @override
  String get familyLoungeMedicines => 'أدوية ظاهرة لك';

  @override
  String get familyLoungeChores => 'مهام مفتوحة';

  @override
  String get familyLoungeAdults => 'الكبار في البيت';

  @override
  String get familyLoungeBudget => 'إجمالي ميزانية العائلة';

  @override
  String get choreAssignInvalidTitle => 'اكتب اسم المهمة (حتى ١٢٠ حرف).';

  @override
  String get choreRespondNotYours => 'هذي مهمة شخص ثاني.';

  @override
  String get choreRespondNotPending => 'هذي المهمة تم الرد عليها من قبل.';

  @override
  String get choreSuggestFailed => 'ما قدرت أجيب اقتراح زاد الحين.';

  @override
  String get memberTraitsNotAllowed => 'تعديل هذي البيانات للمسؤول فقط.';

  @override
  String get choreCardGone => 'هذي المهمة انلغت.';

  @override
  String get memberAssignSuggestHint =>
      'زاد يرتّب الأفراد حسب الحِمل والتفضيلات، والقرار لك.';

  @override
  String get memberAssignNoMembers => 'ما فيه أفراد نرتّبهم.';

  @override
  String get choreUndoAnswered =>
      'هذا التكليف تم الرد عليه أو انتهى، فما ينفع ترجع فيه.';

  @override
  String get profileDoneEmpty => 'ما فيه مهمة انتهت للحين.';

  @override
  String get profileUpcomingEmpty => 'ما فيه مهام جاية.';

  @override
  String get profileTreesEmpty =>
      'ما فيه شجرة تسبيح للحين. أول تسبيحة تزرع شجرة.';

  @override
  String get profileScoreHint =>
      'الإنجاز = المهام والالتزامات، وهدف الادخار للكبار، والتسبيح. ما يتقارن بالفلوس أبداً.';

  @override
  String get profileScoreNone =>
      'ما فيه شي يتحسب للحين. أول مهمة تبدأ الإنجاز.';

  @override
  String get familyAddResponsible =>
      'لما يدخل بالكود، بتتسجّل أنت اللي دعيته وتصير مسؤول عنه، ونوعه وعمره بينحفظون معاه تلقائي.';

  @override
  String get familyAddBirthYearBad =>
      'السنة هذي مو صحيحة. اكتب أربع أرقام مثل 2012.';

  @override
  String get undoChoreAnswered =>
      'المهمة هذي تم الرد عليها أو انتهت، فما تنفع ترجع فيها.';

  @override
  String get brainWeekTitle => 'تعلّمت هالأسبوع';

  @override
  String get brainWeekEmptyTitle => 'للحين ما تعلّمت شي جديد';

  @override
  String get brainDecisionsEmptyTitle => 'ما فيه قرارات هالأسبوع';

  @override
  String get brainWeekUndoConfirmBody =>
      'زاد بيرجّع الشي زي ما كان قبل التعديل. ما راح تقدر ترجع في هالرجوع بعدين.';

  @override
  String get brainLabNotAllowedBody => 'هالأرقام تخص الكبار في البيت.';

  @override
  String get brainLabFailedBody => 'تأكد من الاتصال وحاول مرة ثانية بعد شوي.';

  @override
  String get brainLabResNoHistoryTitle => 'للحين ما فيه حركات كافية';

  @override
  String get brainLabVerdictTight => 'بيضيّق عليك، بس ما راح تقع';

  @override
  String get brainLabVerdictNot => 'ما راح تتحمله: الرصيد بينزل تحت الصفر';

  @override
  String get brainLabResNoticeable => 'على الدورة الحالية: بتحس فيه شوي';

  @override
  String get brainLabBasketNoPricesTitle => 'ما فيه أسعار موثوقة كافية';

  @override
  String get brainLabBasketNoPricesBody =>
      'زاد ما يقول سعر إلا لما ثلاثة بيوت على الأقل يبلّغون عنه.';

  @override
  String get brainLabChoreTitle => 'من يسوي وش';

  @override
  String get brainLabChoreBody =>
      'زاد يقترح توزيع المهام المفتوحة حسب وقت كل فرد وذوقه. أنت اللي تقرر.';

  @override
  String get balanceCardOwnLabel => 'رصيدك الحالي';

  @override
  String balanceCardFreeLine(String free, String currency) {
    return 'المتاح للصرف الحر $free $currency';
  }

  @override
  String monthlyLimitSpentCounted(String amount) {
    return 'المصروف المحسوب في الرصيد · $amount';
  }

  @override
  String get monthlyLimitCycleTransactions => 'معاملات الدورة';

  @override
  String balanceCardSemantics(
    String balance,
    String free,
    String currency,
    int days,
  ) {
    return 'رصيدك $balance $currency، المتاح للصرف الحر $free $currency، باقي $days يوم';
  }

  @override
  String get trackRecordCardTitle => 'سجل زاد';

  @override
  String get trackRecordCardBody =>
      'دقة اللي يتذكره، ووش صار بعد تنبيهاته، والمنتشر في بلدك.';

  @override
  String get trackRecordEyebrow => 'بالأرقام';

  @override
  String get trackRecordTitle => 'سجل زاد';

  @override
  String get trackRecordState => 'أرقام محسوبة من اللي صار فعلاً';

  @override
  String get trackAccuracyTitle => 'دقة اللي يتذكره زاد (آخر ٩٠ يوم)';

  @override
  String get trackAccuracyNone => 'زاد ما سألك للحين عن شي من اللي يتذكره.';

  @override
  String trackAccuracyFew(int answered, int asked) {
    return 'جاوبت على $answered من $asked سؤال. قليلة للحين على نسبة.';
  }

  @override
  String trackAccuracyScore(int pct, int yes, int answered) {
    return '$pct٪ صح ($yes من $answered إجابة)';
  }

  @override
  String get trackOutcomesTitle => 'وش صار بعد تنبيهات زاد (آخر ٦٠ يوم)';

  @override
  String get trackOutcomesNone => 'ما فيه تنبيهات انحسبت نتيجتها للحين.';

  @override
  String trackOutcomeCounts(int sent, int replied, int acted, int dismissed) {
    return 'انرسل $sent · رديت خلال يوم $replied · انعمل به $acted · رفضت $dismissed';
  }

  @override
  String trackKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'bill_reminder': 'تذكير فاتورة',
      'car_reminder': 'تذكير السيارة',
      'goal_review': 'مراجعة هدف',
      'habit_budget': 'ميزانية عادة',
      'habit_trial': 'تجربة عادة',
      'habit_trial_result': 'نتيجة تجربة عادة',
      'home_weekly_digest': 'ملخص الأسبوع',
      'listener_gap_alert': 'قراءة إشعارات البنك متوقفة',
      'med_followup': 'متابعة دوا',
      'memory_check': 'مراجعة اللي زاد فاكره',
      'pet_call': 'نداء رفيق زاد',
      'predicted_shortage': 'حاجة قربت تخلص',
      'restock_link': 'لينك شرا ناقص',
      'spend_forecast': 'توقع المصروف',
      'spending_ahead': 'الصرف سابق الشهر',
      'warranty_reminder': 'تذكير ضمان',
      'other': 'رسائل ثانية',
    });
    return '$_temp0';
  }

  @override
  String get trackTrendsTitle => 'المنتشر في بلدك';

  @override
  String get trackTrendsNone => 'ما فيه مقاطع منتشرة متأكدين منها الحين.';

  @override
  String trackTrendSource(String platform) {
    return 'مقطع على $platform';
  }

  @override
  String get trackTrendOpenFailed => 'ما قدرت أفتح الرابط.';

  @override
  String get trackLoadFailed => 'ما قدرت أجيبها من السيرفر الحين.';

  @override
  String get stockSignalsState =>
      'حسابات بس. ما فيه شي يتغير إلا اللي تضغط عليه';

  @override
  String get stockSignalsNotAllowedTitle => 'الأرقام هذي للكبار بس';

  @override
  String get stockSignalsNotAllowedBody =>
      'هذي أرقام المخزن والفلوس للكبار في البيت.';

  @override
  String get stockSignalsFailedBody =>
      'تأكد من الاتصال وحاول مرة ثانية بعد شوي.';

  @override
  String get stockSignalsChannelFailed =>
      'هذا القسم ما انقرا الحين، وهذا ما يعني إن ما فيه شي. حاول مرة ثانية بعد شوي.';

  @override
  String get stockSignalsSugTitle => 'اقتراحات اليوم';

  @override
  String get stockSignalsSugEmpty => 'ما فيه اقتراح اليوم: ما فيه شي ناقص.';

  @override
  String stockSignalsSugHeld(int count) {
    return '$count اقتراح مؤجل لوقت ثاني عشان ما نزعجك';
  }

  @override
  String get stockSignalsSugAdd => 'ضيفه للقائمة';

  @override
  String get stockSignalsOnList => 'على القائمة';

  @override
  String stockSignalsAdded(String name) {
    return 'ضفت $name للقائمة';
  }

  @override
  String stockSignalsAlready(String name) {
    return '$name على القائمة من قبل';
  }

  @override
  String stockSignalsUndone(String name) {
    return 'شلت $name من القائمة';
  }

  @override
  String get stockSignalsAddFailed => 'ما قدرت أضيفه. حاول مرة ثانية.';

  @override
  String get stockSignalsStockBody =>
      'الحكم من دورة شراء بيتك مو من تخمين. «ضروري» يعني يتجاب كثير أو أنت قلت إنه أساسي، والباقي يتجاب لما يخطر.';

  @override
  String get stockSignalsStockEmpty =>
      'كل أصناف المخزن موجودة. ما فيه شي قرب يخلص.';

  @override
  String get stockSignalsMedBody =>
      'الرصيد ÷ جرعات اليوم × وحدات الجرعة، مو معدل استهلاك عام.';

  @override
  String get stockSignalsMedEmpty => 'رصيد كل أدويتك يكفي أكثر من أسبوع.';

  @override
  String get stockSignalsMedAsNeeded =>
      'عند الحاجة وبدون جدول جرعات، فما نتوقع وقت خلاصه.';

  @override
  String get stockSignalsTrendsTitle => 'اللي البيوت تشتريه اليوم';

  @override
  String get stockSignalsTrendsBody =>
      'أرقام مجمّعة من ٥ بيوت أو أكثر، وصف مو نصيحة شراء.';

  @override
  String get stockSignalsTrendsEmpty => 'ما فيه قفزة في الشراء اليوم.';

  @override
  String stockSignalsTrendLine(String item, int count) {
    return '$item: $count مرة اليوم';
  }

  @override
  String get stockSignalsAudTitle => 'الناقص هذا وين موجود؟';

  @override
  String get stockSignalsAudEmpty =>
      'للحين ما فيه ملاحظات كافية عن الأصناف الناقصة عندك.';

  @override
  String get stockSignalsPriceEmpty => 'ما فيه صنف سعره ارتفع بوضوح.';

  @override
  String stockSignalsPriceSource(int recent, int before) {
    String _temp0 = intl.Intl.pluralLogic(
      recent,
      locale: localeName,
      other: 'من $recent ملاحظة حديثة',
      few: 'من $recent ملاحظات حديثة',
    );
    return '$_temp0 و$before قبلها (٣ على الأقل في كل جهة)';
  }

  @override
  String get stockSignalsBillBody =>
      'نفس الشهر السنة الماضية، بأرقام فعلية. التوقع الموسمي للحين مقفول لين يتقاس.';

  @override
  String get stockSignalsBillEmpty => 'ما فيه فاتورة خدمة هذا الشهر أو الماضي.';

  @override
  String stockSignalsBillVs(String last, int pct) {
    return 'نفس الشهر السنة الماضية $last: $pct٪';
  }

  @override
  String get stockSignalsBillNoLastYear =>
      'ما فيه فاتورة من نفس الشهر السنة الماضية نقارن فيها.';

  @override
  String get familyStockTitle => 'مخزن البيت';

  @override
  String get familyStockItems => 'أصناف في المخزون';

  @override
  String get familyStockLow => 'قاربت تخلص';

  @override
  String get familyStockOut => 'خلصت';

  @override
  String get familyStockExpiring => 'تنتهي خلال أسبوع';

  @override
  String get familyStockLowListTitle => 'الأقرب للخلاص';

  @override
  String get familyStockEmpty =>
      'المخزون فاضي حالياً. أول ما أحد في البيت يضيف صنفاً بتلقاه هنا.';

  @override
  String get remoteMemberTitle => 'من بعيد';

  @override
  String get remoteBadge => 'بعيد';

  @override
  String get remoteAskAction => 'اطلب الإذن';

  @override
  String get remoteAskPending => 'الطلب انرسل. بانتظار رده.';

  @override
  String get remoteAskSent => 'أرسلنا طلبك. بيوصله إشعار.';

  @override
  String get remoteAskFailed => 'ما قدرت أرسل الطلب. جرّب مرة ثانية.';

  @override
  String get remoteStockTitle => 'مخزنه';

  @override
  String get remoteStockEmpty => 'ما فيه أصناف مسجلة عنده للحين.';

  @override
  String get remoteMedicinesTitle => 'أدويته';

  @override
  String get remoteSpendingTitle => 'صرفه آخر ٣٠ يوم';

  @override
  String get remoteLockedMedicines => 'أدويته تحتاج موافقته قبل ما تظهر لك.';

  @override
  String get remoteLockedSpending => 'صرفه يحتاج موافقته قبل ما يظهر لك.';

  @override
  String familyStockLowItem(String name, int qty) {
    return '$name: باقي $qty';
  }

  @override
  String remoteMedicinesLine(int active, int missed) {
    return '$active دوا شغّال، $missed جرعة فاتت هذا الأسبوع';
  }

  @override
  String remoteMedicinesLowLine(int count) {
    return '$count دوا قارب على الخلاص';
  }

  @override
  String remoteStockLine(int items, int low) {
    return '$items صنف، منها $low قاربت تخلص';
  }

  @override
  String medTaskForPerson(String person) {
    return 'لـ$person';
  }

  @override
  String medTaskDaysLeft(int count) {
    return 'اللي باقي يكفي $count يوم';
  }

  @override
  String get medTaskNotEnoughToday => 'اللي باقي ما يكفي جرعات اليوم';

  @override
  String get medTaskPharmacyStep => 'الخطوة اللي بعدها: الصيدلية';

  @override
  String medTaskNearest(String name, int meters) {
    return '$name، على بعد $meters متر';
  }

  @override
  String get medTaskNoPharmacy => 'ما عندي موقع حديث لك، فما اقترحت صيدلية.';

  @override
  String get medTaskDoneButton => 'سجّل التوريد';

  @override
  String get medTaskQtyTitle => 'الكمية اللي جبتها';

  @override
  String get medTaskQtyLabel => 'الكمية';

  @override
  String get medTaskQtyInvalid => 'اكتب رقم من ١ إلى ١٠٠٠٠.';

  @override
  String get medTaskQtyConfirm => 'سجّل';

  @override
  String get medTaskQueued => 'انحفظ على جوالك وبينرسل أول ما يرجع النت.';

  @override
  String get medTaskRecorded => 'انسجل التوريد وزاد الدواء في المخزون.';

  @override
  String get medTaskDoneFailed => 'ما قدرت أسجل التوريد. حاول مرة ثانية.';

  @override
  String get medTaskUndo => 'ارجع عن التوريد';

  @override
  String get medTaskUndone => 'انرجع التوريد.';

  @override
  String get medTaskUndoFailed => 'ما قدرت أرجّع التوريد.';

  @override
  String get medTaskStripTitle => 'دواء لازم تجيبه';

  @override
  String get medTaskStripEmpty => 'ما فيه دواء يحتاج توريد الحين.';

  @override
  String get medTaskUseCard =>
      'سجّل التوريد من كارت الدواء عشان تنضاف الكمية للمخزون.';

  @override
  String get eidDateApprox =>
      'تاريخ العيد تقريبي، ويتأكد برؤية الهلال الرسمية.';

  @override
  String widgetSeasonApprox(String line) {
    return '$line (تقريباً، حسب رؤية الهلال)';
  }

  @override
  String get settingsSeasonCountry => 'مناسبات البلد اللي أنت فيه';

  @override
  String get settingsSeasonBody =>
      'ألوان هادية من نفسها: من ٢٥ ديسمبر إلى ٧ يناير للكريسماس ورأس السنة، وفي أيام مناسبات البلد اللي أنت فيه. اقفله لو ما تبيه.';

  @override
  String purchaseRatingTitle(String item) {
    return 'كيف كانت «$item»؟';
  }

  @override
  String get purchaseRatingDismiss => 'مو الحين';

  @override
  String get rescuePlanTitle => 'خطة إنقاذ لين الراتب';

  @override
  String get rescuePlanHint =>
      'اقتراح بس. اضغط على البند تفتحه وتقرر؛ ما راح يندفع أو يتأجل شي من نفسه.';

  @override
  String get rescuePlanPayNow => 'ادفع هذي أول';

  @override
  String get rescuePlanDefer => 'ممكن تتأجل';

  @override
  String get rescuePlanUncovered => 'تحتاج قرار منك';

  @override
  String rescuePlanShortfall(String amount) {
    return 'الناقص: $amount';
  }

  @override
  String get apptWentGone => 'الموعد هذا انلغى أو ما هو موجود، فما غيّرت شي.';

  @override
  String get apptWentFailed => 'المعذرة، ما قدرت أسجّل — اضغط «تم» من مواعيدي.';

  @override
  String get apptWentChildYes => 'نعم، راح';

  @override
  String get apptWentChildDone => 'تمام، سجلت إنه راح الموعد.';

  @override
  String get apptWentChildFailed =>
      'المعذرة، ما قدرت أسجّل — اضغط الزر مرة ثانية بعد شوي.';

  @override
  String get familyChatSosAck => 'شفت النداء وبتابع';

  @override
  String familyChatSosAcked(String name) {
    return '$name أكد إنه شاف النداء';
  }

  @override
  String get familyChatSosAckFailed => 'ما قدرت أسجّل التأكيد. جرّب مرة ثانية.';

  @override
  String get familyLinksNote =>
      'الربط لحاله ما يفتح أي بيانات. أدويتك ما يشوفها إلا اللي تختاره باسمه.';

  @override
  String get familyLinksCreate => 'سوّ كود ربط';

  @override
  String get familyLinksWaiting =>
      'بانتظار البيت الثاني — الكود صالح ٧ أيام ولمرة وحدة';

  @override
  String get familyLinksDropCode => 'ألغِ الكود';

  @override
  String get familyLinksUnlinkAsk => 'تبي تفك الربط مع هذا البيت؟';

  @override
  String get familyLinksInvalidCode => 'الكود هذا مو صحيح.';

  @override
  String get familyLinksUsedCode =>
      'الكود هذا انستخدم أو انلغى. اطلبوا كود جديد.';

  @override
  String get familyLinksExpiredCode => 'الكود هذا انتهى. اطلبوا كود جديد.';

  @override
  String get familyLinksSelf => 'هذا كود بيتكم. أرسلوه للبيت الثاني.';

  @override
  String get familyLinksAlready => 'البيتين مربوطين من قبل.';

  @override
  String get familyLinksTooMany => 'محاولات كثيرة. جربوا بعد شوي.';

  @override
  String get familyLinksTooManyCodes =>
      'فيه أكواد كثيرة تنتظر. ألغوا واحد أول.';

  @override
  String get familyLinksFailed => 'ما تمت. جربوا مرة ثانية.';

  @override
  String get bankDiscloseTitle => 'زاد يحتاج يقرأ إشعاراتك';

  @override
  String get bankDiscloseBody =>
      'إذن «قراءة الإشعارات» يخلي زاد يشوف كل إشعارات جوالك، حتى والتطبيق مقفل. زاد ياخذ في الجوال نص إشعارات تطبيق رسائل SMS والبنوك اللي يعرفها والتطبيقات اللي تختارها أنت فقط، عشان يسجّل مصروفك ويذكّرك باللي يخصك. تطبيقات المحادثة والتطبيقات اللي ما اخترتها ما ياخذ نصها، وحساب الطفل ما ينقرأ له شي.\n\nاللي ينرسل لسيرفر زاد (العنوان والنص): من اللي ينقرأ هذا فقط: إشعارات البنك والمحفظة، وأي إشعار فيه مبلغ حتى لو من تطبيق رسائل، وعروض تطبيقات التسوق والتوصيل، وإشعارات المواعيد والجهات الحكومية والنتائج (ومنها نتائج التحاليل) والشحنات. ونحفظ منها نسخة مغطّاة فيها أرقام الحسابات والبطاقات لين تحذف حسابك.\n\nمين يوصله: سيرفر زاد، والمساعد الذكي (Google Gemini أو Groq) عشان يفهمه، وتيليجرام لو رابطه. ما نبيعه ولا نستخدمه في الإعلانات. رموز التحقق (OTP) يتجاهلها.\n\nتقدر توقف الإذن من إعدادات الجوال في أي وقت.';

  @override
  String get pharmacyNotMedical =>
      'زاد منظّم للبيت، مو جهاز طبي: ما يشخّص ولا يعالج ولا يمنع أي مرض. اسأل الطبيب أو الصيدلي قبل أي قرار يخص الدواء.';

  @override
  String get locationDiscloseTitle => 'زاد يحتاج يعرف موقعك';

  @override
  String get locationDiscloseBody =>
      'زاد ياخذ موقع جوالك لما تفتح «حواليك» أو تضغط زر يحتاج الموقع، عشان يعرض المحلات والصيدليات القريبة، ويشغّل تنبيهات الشارع، ويحفظ مكان تحدده لعيالك.\n\nمين يوصله: نقطة تقريبية (حوالي ١٠٠ متر) تروح لسيرفر زاد وتنحفظ كآخر موقع لك، ولخدمات الخرائط (Google Places وLocationIQ وOpenStreetMap)، وللطقس (Open-Meteo). المساعد الذكي (Google Gemini أو Groq) ممكن يوصله اسم مدينتك وأسماء المحلات القريبة. ولو حفظت موقعك كمكان لولدك، النقطة تنحفظ بدقتها وتوصل لجواله.\n\nهذا الإذن وأنت فاتح التطبيق بس. الخلفية لها إذن ثاني لحاله.';

  @override
  String get locationDiscloseBackgroundTitle =>
      'الموقع طول الوقت، حتى والتطبيق مقفل';

  @override
  String get locationDiscloseBackgroundBody =>
      'زاد يستخدم موقع جوالك في الخلفية، حتى والتطبيق مقفل أو ما تستخدمه، عشان:\n• تنبيهات الشارع: يذكّرك بنواقصك وأنت قريب من سوبرماركت أو صيدلية، ويعرف متى طلعت ورجعت البيت.\n• رادار الصيدليات: لو فعّلت «أساعد غيري يلاقي الدوا»، وصولك لصيدلية ينشارك كإشارة مجهولة إن أحد كان عندها.\n• أماكن العيال: لو وافقت على المتابعة، اللي يتابعك يعرف إنك دخلت أو طلعت من مكان حدده.\n\nمين يوصله: سيرفر زاد ياخذ اسم وموقع المحل اللي تمر عليه، ووقت طلعتك ورجعتك، ونقطة تقريبية (حوالي ١٠٠ متر) لما يدوّر على محلات. خدمات الخرائط (Google Places وLocationIQ وOpenStreetMap) تاخذ النقطة التقريبية، والمساعد الذكي (Google Gemini أو Groq) ممكن يشوف طلعاتك وأسماء المحلات. اللي يتابعك يوصله الدخول والخروج بس.\n\nتقدر توقفه من زاد أو من إعدادات الجوال في أي وقت. في الخطوة الجاية اختر «السماح طول الوقت».';

  @override
  String get locationDiscloseAccept => 'موافق';

  @override
  String get locationDiscloseDecline => 'مو موافق';

  @override
  String get staplesBody => 'من أيام شرائك فقط، والثقة تقل إذا وقفت العادة.';

  @override
  String get staplesEmpty =>
      'للحين ما فيه: يحتاج ٣ أيام شراء على الأقل لنفس الصنف وبمسافات متقاربة.';

  @override
  String get staplesFailed => 'ما قدرت أقرأ العادات الحين.';

  @override
  String get staplesWrongTitle => 'هذي العادة غلط؟';

  @override
  String staplesWrongBody(String item) {
    return 'بنخفيها ٣٠ يوم وما راح نقترح $item. بعدها ممكن تظهر مرة ثانية، وتقدر ترجعها في أي وقت.';
  }

  @override
  String get staplesWrongSaid => 'تمام، أخفيتها ٣٠ يوم';

  @override
  String get staplesUndo => 'تراجع';

  @override
  String get staplesMutedTitle => 'مخفية مؤقتاً';

  @override
  String staplesMutedLine(String item, String date) {
    return '$item: ممكن ترجع تظهر من $date';
  }

  @override
  String get staplesRestore => 'رجعها';

  @override
  String get staplesRestored => 'رجعتها';

  @override
  String get twinTitle => 'أشياء ثانية لاحظها زاد';

  @override
  String get twinBody => 'من اللي مسجل عندك بس، والثقة تقل إذا تغيرت العادة.';

  @override
  String get twinEmpty => 'للحين ما فيه دليل كافي.';

  @override
  String twinConsumption(String item, String amount) {
    return '$item: يخلص منه تقريباً $amount في الأسبوع';
  }

  @override
  String twinWeekly(String day) {
    return 'شراء البيت يتكرر يوم $day';
  }

  @override
  String twinSeason(String season, int percent) {
    String _temp0 = intl.Intl.selectLogic(season, {
      'winter': 'الشتاء',
      'spring': 'الربيع',
      'summer': 'الصيف',
      'other': 'الخريف',
    });
    return 'مصروف البقالة يزيد تقريباً $percent٪ في $_temp0';
  }

  @override
  String twinTransport(String mode, int count) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'fuel': 'تدفع بنزين',
      'ride': 'تدفع لتاكسي أو تطبيق توصيل ركاب',
      'other': 'تدفع مواصلات عامة',
    });
    return '$_temp0 (تقريباً $count في الشهر)';
  }

  @override
  String twinEvidenceUse(int count) {
    return '$count مرات نقصت فيها الكمية بالمخزون';
  }

  @override
  String twinEvidenceWeekly(int count, int total) {
    return '$count من $total أيام تسوّق كانت بهاليوم';
  }

  @override
  String twinEvidenceSeason(int count) {
    return '$count سنين كان هالموسم فيها أعلى من المعتاد';
  }

  @override
  String twinEvidenceTransport(int count) {
    return '$count أيام تسجّل فيها هالمصروف';
  }

  @override
  String get twinWrongBody =>
      'بنخفيها ٣٠ يوم. بعدها ممكن تظهر مرة ثانية، وتقدر ترجعها في أي وقت.';

  @override
  String get sleepDiscloseTitle => 'زاد يتعلّم مواعيد نومك؟';

  @override
  String get sleepDiscloseBody =>
      'إذا وافقت، جوالك بيسجّل أوقات قفل وفتح الشاشة بالليل، حتى والتطبيق مقفل، عشان زاد ما يرسل تنبيهات وإنت نايم. هذي اللحظات تبقى في جوالك؛ اللي يروح لسيرفر زاد ساعة النوم وساعة الصحيان وعدد الليالي بس. تقدر توقفه أي وقت وينمسح اللي تعلّمه.';

  @override
  String get adSheetBody => 'إعلان واحد، وطلبك يترسل لحاله بدون ما تعيده.';

  @override
  String get adSheetConfirming => 'نتأكد من المكافأة، وبعدها نرسل طلبك…';

  @override
  String get adSheetLate => 'المكافأة للحين ما وصلت لرصيدك.';

  @override
  String get adSheetCheckAgain => 'تأكد مرة ثانية';

  @override
  String get adCardTitle => 'شف إعلان وخذ محاولات';

  @override
  String adCardGives(String reward) {
    return 'هالإعلان يعطيك $reward';
  }

  @override
  String get adCardMore => 'شاهد أكثر، خذ أكثر';

  @override
  String pricesPrivateRefused(String item) {
    return 'سعر «$item» ما انشارك: أسعار الأدوية ومنتجات الصحة خاصة، وما تنعرض لأحد.';
  }

  @override
  String get familyLinksMeds => 'مين يشوف أدويتي';

  @override
  String get familyLinksMedsNote =>
      'ما يشوف أحد إلا اللي تفتح له بنفسك. يشوف الاسم والجرعة والمواعيد بس، لا مخزونك ولا صرفك. والدواء الخاص يبقى خاص.';

  @override
  String get familyLinksMedsShared => 'أدوية انفتحت لك';

  @override
  String familyLinksMedsFrom(String name) {
    return 'من $name';
  }

  @override
  String get familyLinksMedsNone => 'ما فيه أدوية للعرض للحين.';

  @override
  String familyLinksMedsFor(String name) {
    return 'لـ$name';
  }

  @override
  String get familyLinksSomeone => 'أحد من البيت الثاني';

  @override
  String get urgentRelayTitle => 'إذا كنت نايم، بلّغ أحد صاحي بالعاجل بعد';

  @override
  String get urgentRelayNote =>
      'العاجل بس (جرعة أو موعد بدون تأكيد، ونداء طوارئ). يوصلك زي ما هو، ونسخة لفرد صاحي من العائلة مسموح له يعرف.';

  @override
  String get urgentRelayFailed => 'ما انحفظ. جرّب مرة ثانية.';

  @override
  String get carsTitle => 'السيارات';

  @override
  String get carsHint =>
      'زيت وكفرات وبطارية وتأمين واستمارة، بالتاريخ وبالكيلومتر';

  @override
  String carsStateCount(int count) {
    return 'سيارات مسجّلة: $count';
  }

  @override
  String get carAdd => 'إضافة سيارة';

  @override
  String get carName => 'اسم السيارة';

  @override
  String get carOdometer => 'قراءة العداد الحين (كم)، اختياري';

  @override
  String get carReadingUnknown => 'العداد غير مسجّل';

  @override
  String get carDelete => 'حذف السيارة';

  @override
  String carDeleteConfirm(String name) {
    return 'بتنحذف «$name» وكل بنودها.';
  }

  @override
  String get carTaskOil => 'زيت المكينة';

  @override
  String get carTaskTyres => 'الكفرات';

  @override
  String get carTaskLicence => 'الاستمارة';

  @override
  String get carIntervalDays => 'كل كم يوم، اختياري';

  @override
  String get carIntervalKm => 'كل كم كيلو، اختياري';

  @override
  String get carDoneToday => 'تمت اليوم';

  @override
  String get carDoneKm => 'العداد الحين (كم)، بدونه ما فيه تنبيه كيلومتر';

  @override
  String carDueOn(String date) {
    return 'الموعد يوم $date';
  }

  @override
  String carWasDueOn(String date) {
    return 'فات موعده يوم $date';
  }

  @override
  String carKmLeft(int left, int due, int reading) {
    return 'باقي $left كم على $due كم، حسب آخر قراءة سجّلتها ($reading كم)';
  }

  @override
  String carKmOver(int due, int reading) {
    return 'تعدّى موعده ($due كم)، حسب آخر قراءة سجّلتها ($reading كم)';
  }

  @override
  String get carKmNeeds => 'تنبيه الكيلومتر يحتاج العداد الحالي وعداد آخر مرة';

  @override
  String get carUnknown => 'غير معروف للحين، سجّل بياناته';

  @override
  String get carSaveFailed => 'ما انحفظ، تأكد من النت.';

  @override
  String get guardReason_car_task_invalid => 'بند السيارة غير معروف';

  @override
  String get guardReason_car_not_found => 'هالسيارة غير مسجّلة عندك';

  @override
  String get guardReason_car_task_exists => 'هالبند مسجّل للسيارة من قبل';

  @override
  String get guardReason_car_field_invalid => 'هالحقل ما يخص هالبند';

  @override
  String get guardReason_km_invalid =>
      'العداد أو المسافة لازم رقم كيلومترات صحيح';

  @override
  String get pantryMergeAction => 'هذا نفس صنف ثاني؟ ادمجهم';

  @override
  String pantryMergeTitle(String item) {
    return '«$item» هو نفس إيش؟';
  }

  @override
  String get pantryMergeKeepTitle => 'وش تسمّيهم؟';

  @override
  String pantryMergeKeepBody(String a, String b) {
    return '«$a» و«$b» بيصيرون صنف واحد في المخزون وقائمة المشتريات، والكميات تنجمع. ما فيه تراجع بعد الدمج.';
  }

  @override
  String pantryMergeDone(String item) {
    return 'اندمجوا في «$item»';
  }

  @override
  String get pantryMergeFailed => 'ما تم الدمج. تأكد من النت وحاول مرة ثانية.';

  @override
  String get pantryMergeNotSame => 'مو نفس المنتج';

  @override
  String get pantryMergeNotSameDone => 'تمام، ما راح أسألك عنهم ثاني';

  @override
  String get pantryMergeNotSameFailed =>
      'ما تسجلت الإجابة. تأكد من النت وحاول مرة ثانية.';

  @override
  String get notifShareTitle => 'مشاركة اللي تعلّمته من إشعاراتك';

  @override
  String get notifShareNote =>
      'العناوين والمواعيد والعروض بس: بدون نص الإشعار ولا مبالغ ولا أكواد. بدون موافقتك ما أحد يشوف شي.';

  @override
  String notifShareAsk(String name) {
    return 'تسمح لـ$name يشوفها؟';
  }

  @override
  String get notifShareYes => 'اسمح';

  @override
  String get notifShareNo => 'لا';

  @override
  String notifShareAllowed(String name) {
    return '$name يشوفها';
  }

  @override
  String get notifShareStop => 'إلغاء';

  @override
  String get notifShareSaved => 'انحفظ اختيارك.';

  @override
  String get notifShareFailed => 'ما انحفظ. حاول مرة ثانية.';

  @override
  String get notifShareItemsTitle => 'من إشعاراته (شاركها معك)';

  @override
  String get notifShareSomeone => 'أحد من العائلة';

  @override
  String get familyPantryAlertHint =>
      'لما زاد ينبهه إن شي ناقص، بيوصلك سطر بالأصناف في الإشعارات.';

  @override
  String get familyPantryOpenNotifications => 'افتح الإشعارات';

  @override
  String get familyReportPantry => 'نواقص المخزون: توصلك في الإشعارات';

  @override
  String get familySharePantry => 'المخزون';

  @override
  String familyShareAskPantry(String name) {
    return '$name يبي يعرف مخزون بيتك (موجود ولا ناقص) ويوصله تنبيه إذا نقص شي';
  }

  @override
  String weekdayShort(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'd1': 'اثنين',
      'd2': 'ثلاثاء',
      'd3': 'أربعاء',
      'd4': 'خميس',
      'd5': 'جمعة',
      'd6': 'سبت',
      'd7': 'أحد',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get schoolLoadFailed => 'ما قدرت أحمّل جدول المدرسة';

  @override
  String get commonRetry => 'جرّب مرة ثانية';

  @override
  String get loadFailedTitle => 'ما قدرت أحمّل';

  @override
  String get loadFailedBody => 'تأكد من النت وجرّب مرة ثانية.';

  @override
  String get traitPromptTitle => 'تبي مسؤول العيلة يشوف سماتك؟';

  @override
  String get traitPromptBody =>
      'زاد يستنتج أشياء من بياناتك أنت، وما أحد غيرك يشوفها. تقدر توافق إن مسؤول العيلة يشوفها، أو تخليها خاصة. وتغيّر رأيك من صفحتك في العيلة.';

  @override
  String get traitPromptKeep => 'خلها خاصة';

  @override
  String get traitCardPrivate =>
      'محسوبة من بياناتك أنت، وما أحد غيرك يشوف المستنتج منها إلا إذا وافقت.';

  @override
  String get traitCardShared => 'أنت وافقت إن مسؤول العيلة يشوف اللي تحت.';

  @override
  String get traitCardMinor =>
      'ما فيه أي استنتاج للأطفال. اللي هنا هو اللي انكتب باليد بس.';

  @override
  String get traitCardStopped => 'وقفت الاستنتاج عنك.';

  @override
  String get traitCardNotApproved =>
      'ما يظهر لك شي مستنتج إلا إذا وافق من حسابه.';

  @override
  String get traitCardEmpty => 'للحين ما فيه شي.';

  @override
  String traitCardSource(String source) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'you': 'أنت كتبتها',
      'member': 'كتبها بنفسه',
      'holder': 'من مسؤول العيلة',
      'said': 'قلتها لزاد في الشات',
      'transactions': 'من المصاريف',
      'obligations': 'من الالتزامات',
      'subscriptions': 'من الاشتراكات',
      'appointments': 'من المواعيد',
      'other': 'مصدر ثاني',
    });
    return '$_temp0';
  }

  @override
  String supportAgentLine(String body) {
    return 'موظف الدعم: $body';
  }

  @override
  String get supportLiveStarted =>
      'حوّلتك لموظف دعم. اكتب رسالتك هنا وبتوصله، ورده بيظهر هنا.';

  @override
  String get supportLiveFailed =>
      'ما قدرت أحولك الحين — جرّب مرة ثانية بعد شوي.';

  @override
  String get supportLiveSendFailed => 'رسالتك ما وصلت — أرسلها مرة ثانية.';

  @override
  String get supportLiveNow => 'تتكلم الحين مع موظف دعم';

  @override
  String get supportLiveEnd => 'إنهاء المحادثة';

  @override
  String get supportLiveAsk => 'موظف الحين';

  @override
  String get custodyTitle => 'جدول الإقامة';

  @override
  String get custodyNote =>
      'البيت الثاني لازم يوافق قبل ما يشتغل الجدول. وأي بيت يقدر يوقفه.';

  @override
  String get custodyPropose => 'اقترح جدول';

  @override
  String get custodyEdit => 'اقترح تعديل';

  @override
  String get custodyOtherHome => 'البيت الثاني';

  @override
  String custodyTodayOurs(String child) {
    return '$child اليوم في بيتنا';
  }

  @override
  String custodyTodayAt(String child, String home) {
    return '$child اليوم عند $home';
  }

  @override
  String custodyNextOurs(String when) {
    return 'التسليم الجاي لبيتنا: $when';
  }

  @override
  String custodyNextTheirs(String when) {
    return 'التسليم الجاي للبيت الثاني: $when';
  }

  @override
  String custodyZone(String zone) {
    return 'بتوقيت $zone';
  }

  @override
  String get custodyWaitingMine => 'بانتظار موافقة البيت الثاني';

  @override
  String custodyWaitingTheirs(String child) {
    return 'البيت الثاني اقترح جدول لـ$child';
  }

  @override
  String get custodyOldStays =>
      'الجدول المعتمد شغال لين تتم الموافقة على التعديل.';

  @override
  String get custodyApprove => 'موافق';

  @override
  String get custodyDecline => 'ارفض';

  @override
  String get custodyStop => 'وقّف الجدول';

  @override
  String custodyStopAsk(String child) {
    return 'تبي توقف جدول $child؟ بيوقف للبيتين.';
  }

  @override
  String get custodyWhichHome => 'مع أي بيت؟';

  @override
  String get custodyChild => 'الطفل';

  @override
  String get custodyChildTyped => 'بكتب الاسم';

  @override
  String get custodyChildName => 'اسم الطفل';

  @override
  String get custodyWeek => 'أسبوع';

  @override
  String get custodyTwoWeeks => 'أسبوعين';

  @override
  String get custodyDaysHint =>
      'اضغط على اليوم عشان تبدّله. لازم يوم على الأقل لكل بيت.';

  @override
  String custodyWeekOf(String date) {
    return 'أسبوع $date';
  }

  @override
  String custodyDayOurs(String day) {
    return '$day · عندنا';
  }

  @override
  String custodyDayTheirs(String day) {
    return '$day · عندهم';
  }

  @override
  String custodyHandover(String time) {
    return 'ميعاد التسليم: $time';
  }

  @override
  String get custodyTimezone => 'المنطقة الزمنية';

  @override
  String get custodySend => 'أرسل الاقتراح';

  @override
  String get custodyStale => 'الاقتراح تغيّر. شوف آخر نسخة.';

  @override
  String get custodyChildExists => 'الطفل هذا له جدول من قبل.';

  @override
  String get custodyFailed => 'ما تمت. جربوا مرة ثانية.';

  @override
  String get custodyDelegate => 'فوّض البيت الثاني مؤقتاً';

  @override
  String get custodyDelegateUntil => 'التفويض لآخر أي يوم؟';

  @override
  String custodyDelegatedOurs(String date) {
    return 'المسؤولية مفوّضة لبيتنا لآخر $date';
  }

  @override
  String custodyDelegatedTheirs(String date) {
    return 'المسؤولية مفوّضة للبيت الثاني لآخر $date';
  }

  @override
  String custodyDelegationWaiting(String date) {
    return 'بانتظار قبول البيت الثاني للتفويض لآخر $date';
  }

  @override
  String custodyDelegationAsk(String child, String date) {
    return 'البيت الثاني يبي يفوّضكم بمسؤولية $child لآخر $date';
  }

  @override
  String get custodyDelegationAccept => 'أقبل التفويض';

  @override
  String get custodyDelegationDecline => 'أرفض التفويض';

  @override
  String get custodyDelegationEnd => 'أنهِ التفويض';

  @override
  String get custodyDelegationWithdraw => 'اسحب التفويض';

  @override
  String get custodyDelegateNotYours => 'التفويض من البيت المسؤول الحين بس.';

  @override
  String get introCarYes => 'نعم';

  @override
  String get introCarNo => 'لا';

  @override
  String scanBankDayQuestion(String amount, String merchant, String day) {
    return '$amount من $merchant يوم $day: هل هذه الفاتورة هي خصم البنك هذا؟';
  }

  @override
  String get scanStockOnlySame => 'المخزون بس (نفس الدفعة)';

  @override
  String get scanStockAndExpense => 'المخزون + مصروف';

  @override
  String cashLeftRecorded(String amount) {
    return 'انحفظ، باقي معك $amount كاش';
  }

  @override
  String get discPrivacyTitle => 'أمان وخصوصية بيتك';

  @override
  String get discPrivacySubtitle => 'بيتك أمانة: كيف بياناتك محمية';

  @override
  String get discPrivacyIsolated => 'بياناتك معزولة عن أي بيت ثاني.';

  @override
  String get discPrivacyTransit => 'مشفّرة وهي في الطريق بين جوالك والخادم.';

  @override
  String get discPrivacySharing => 'أي مشاركة مقفلة لين تفتحها أنت.';

  @override
  String get discPrivacyNoSale => 'ما نبيع بياناتك لأحد.';

  @override
  String get discPrivacyControl => 'تنزّلها أو تمسحها متى ما تبي.';

  @override
  String get discPrivacyWhere => 'التنزيل ومسح الحساب موجودين في «حسابي».';

  @override
  String get discPrivacyFull => 'سياسة الخصوصية كاملة';

  @override
  String get discTry => 'جرّب';

  @override
  String get discTourTitle => 'جولة سريعة في زاد';

  @override
  String get discTourSubtitle => 'أهم ٤ أشياء في دقيقة';

  @override
  String get discTourChat => 'أرسل أي شي';

  @override
  String get discTourChatBody =>
      'صورة فاتورة، رسالة بنك، مقطع صوتي أو سؤال، من نفس الخانة.';

  @override
  String get discTourHome => 'مصاريف ومخزون البيت';

  @override
  String get discTourHomeBody => 'تعرف وش عندك، ووش قرب يخلص، وكم صرفت.';

  @override
  String get discTourHealth => 'صحة وأدوية العائلة';

  @override
  String get discTourHealthBody => 'مواعيد الجرعات وتنبيه قبل ما يخلص الدوا.';

  @override
  String get discTourOffers => 'عروض وتوفير';

  @override
  String get discTourOffersBody => 'عروض على اللي يحتاجه بيتك.';

  @override
  String get discWhatCanI => 'وش أقدر أسوي؟';

  @override
  String get discSendAnything =>
      'أرسل أي شي هنا (صورة، صوت، رسالة بنك، أو سؤال) وأرتبه في مكانه.';

  @override
  String get discWelcomeSafety =>
      '🔒 بياناتك معزولة عن أي بيت ثاني، وأي مشاركة مقفلة لين تفتحها.';

  @override
  String get discButtonExpense => 'جرّب تسجّل مصروف';

  @override
  String get discButtonTour => 'جولة سريعة';

  @override
  String get discExampleExpense => 'صرفت ٥٠ على المواصلات';

  @override
  String get discExampleShopping => 'أضف حليب وخبز لقائمة المقاضي';

  @override
  String get discExampleMedicine => 'ذكّرني بدواء الضغط كل يوم ٩ الصبح';

  @override
  String get discExampleMeal => 'وش أطبخ من اللي عندي؟';

  @override
  String get discExampleAppointment => 'عندي موعد دكتور الخميس ٦ المغرب';

  @override
  String get discExampleMonth => 'كم صرفت هالشهر؟';

  @override
  String get heldReasonLowValue => 'ما كنت متأكد إنها تستاهل أقاطعك';

  @override
  String get heldReasonFasting => 'انتظرت لين المغرب وأنت صايم';

  @override
  String twinSpendStore(String name, int percent) {
    return 'أغلب مشتريات البقالة من $name ($percent٪ من أيام الشرا)';
  }

  @override
  String twinSpendSmall(String name, String amount) {
    return 'مبالغ صغيرة تتكرر عند $name: تقريباً $amount بالشهر';
  }

  @override
  String twinSpendDay(String day, int percent) {
    return 'الصرف يزيد يوم $day: $percent٪ من المصاريف اليومية';
  }

  @override
  String twinEvidenceSpend(int count) {
    return 'انسجل صرف في $count أيام';
  }

  @override
  String get tasteTitle => 'الأكل: يحب وما يحب';

  @override
  String get tasteBody =>
      'تنراعى في اقتراحات الأكل بس، بدون أسماء. ما فيه أكل ممنوع.';

  @override
  String get tasteEmpty => 'للحين ما فيه شي مسجل.';

  @override
  String get tasteFailed => 'ما قدرت أقرأ الأذواق الحين.';

  @override
  String tasteLikes(String item) {
    return 'يحب: $item';
  }

  @override
  String tasteDislikes(String item) {
    return 'مو على ذوقه: $item';
  }

  @override
  String get tasteAddLike => 'أضف أكلة محبوبة';

  @override
  String get tasteAddDislike => 'أضف أكلة مو على الذوق';

  @override
  String get tasteHint => 'مثلاً: ملوخية';

  @override
  String get glNotMedical => 'زاد مو جهاز طبي وما يغني عن الدكتور أو الطوارئ.';

  @override
  String get glIntro =>
      'سجّل قياساتك وجرعاتك، وزاد يتابع معك وينبهك على الحدود اللي قالها دكتورك، ويجهز البيانات للدكتور. زاد ما يشخّص وما يقترح جرعة.';

  @override
  String get glAlertOff =>
      'تنبيه الخطر مو شغال. دخّل حد الواطي وحد العالي مثل ما قال دكتورك.';

  @override
  String get glNoReadings => 'ما فيه قياسات للحين.';

  @override
  String get glNoDoses => 'ما فيه جرعات للحين.';

  @override
  String get glFromPrescription =>
      'اكتب اللي في وصفتك مثل ما هو. زاد ما يحسب ولا يغيّر أي رقم.';

  @override
  String glPenUntil(String date) {
    return 'القلم لين $date';
  }

  @override
  String glUnusual(String value, String unit) {
    return '$value $unit رقم برا المعتاد. هذا اللي على الجهاز؟';
  }

  @override
  String get glConfirmPhotoBody =>
      'راجع الرقم والوحدة والوقت على الجهاز. ما ينحفظ إلا بعد ما تأكد.';

  @override
  String get glNotSet => 'مو محدد';

  @override
  String get glLoadFailed => 'ما قدرت أقرا البيانات الحين.';

  @override
  String get glOfflineCopy => 'هذي النسخة اللي على الجوال.';

  @override
  String get glSharingBody =>
      'مقفل لين تختار بالاسم، وتقدر تلغي أي وقت. ما يظهر في قروب العائلة ولا تيليجرام الجماعي.';

  @override
  String get glNoOneToChoose => 'ما فيه أحد بالغ في عائلتك له حساب للحين.';

  @override
  String get glMeasureAgainHint =>
      'قس مرة ثانية، وإذا احتجت كلّم دكتورك أو الطوارئ.';

  @override
  String get glPastLow => 'القياس وصل حد الهبوط اللي قاله دكتورك. خلك هادي.';

  @override
  String get glPastHigh => 'القياس وصل حد الارتفاع اللي قاله دكتورك. خلك هادي.';

  @override
  String get glMeasureAgain => 'قس مرة ثانية';

  @override
  String get glAteQuestionBody =>
      'سجّلت جرعة قبل الأكل وما فيه أكل مسجل بعدها. بدون أكل ممكن ينزل السكر. إذا أكلت اضغط «أكلت».';

  @override
  String get glPhotoPrivacy =>
      'صورة الجهاز تنقرا بخدمة مدفوعة بس وما تنحفظ، وما يتسجل شي لين تأكد.';

  @override
  String get glUnclear => 'الصورة مو واضحة. اكتب الرقم بيدك.';

  @override
  String get prayerTitle => 'الصلاة ورمضان';

  @override
  String get prayerIsha => 'العشاء';

  @override
  String get prayerFromPhone => 'محسوبة على جوالك من موقعه. الموقع ما ينرسل.';

  @override
  String get prayerFromCapital =>
      'هذي مواقيت عاصمة بلدك. فعّل الموقع من «أماكني» عشان تصير لموقعك.';

  @override
  String get prayerCheck =>
      'الحساب تقريبي بالدقيقة. قارنه بأذان مسجدك وعدّله بالزايد والناقص.';

  @override
  String get prayerThirstBody =>
      'في السحور خفف المالح والمخلل والكافيين والحلا الثقيل. الموية والزبادي والخيار والفواكه تساعد. ووزع الموية على فترات من المغرب للفجر. إذا عندك مرض مزمن أو دواء أو حمل، اسأل دكتورك عن الصيام ومواعيد الدواء.';

  @override
  String get prayerChannel => 'زاد — الفطور والسحور';

  @override
  String get prayerIftarTitle => 'المغرب أذن';

  @override
  String get prayerIftarBody => 'ابدأ بموية وتمر على مهلك';

  @override
  String get prayerSuhoorBody => 'كُل قبل أذان الفجر';

  @override
  String glPatternsNotEnough(int min, int count) {
    return 'ما فيه قياسات كافية للحين. نحتاج $min قياس على الأقل في آخر شهر، وعندك $count.';
  }

  @override
  String get glPatternsNone => 'ما فيه شي متكرر ظاهر في قياسات هذا الشهر.';

  @override
  String get glSlotMorning => 'الصباح';

  @override
  String get glSlotMidday => 'الظهر';

  @override
  String glNoteHigh(String slot, int high, int count) {
    return 'ملاحظة ($slot): $high من $count قياس كانت عند حد العالي أو فوقه.';
  }

  @override
  String glNoteLow(String slot, int low, int count) {
    return 'ملاحظة ($slot): $low من $count قياس كانت عند حد الواطي أو تحته.';
  }

  @override
  String glNoteSleep(int inSleep, int total) {
    return 'ملاحظة: $inSleep من $total قياس خارج حدودك كانت في وقت نومك المعتاد.';
  }

  @override
  String get glRegularityTitle => 'الجرعات المسجلة في آخر شهر';

  @override
  String glRegularity(String name, int doses, int days, int perDay) {
    return '$name: $doses جرعة مسجلة في $days يوم (الوصفة: $perDay في اليوم).';
  }

  @override
  String glRegularityNoTimes(String name, int doses, int days) {
    return '$name: $doses جرعة مسجلة في $days يوم.';
  }

  @override
  String get glHba1cReminder => 'موعد تحليل السكر التراكمي';

  @override
  String get glCheckupReminder => 'موعد الكشف عند الدكتور';

  @override
  String glHba1cNext(String day) {
    return 'التحليل التراكمي القادم: $day';
  }

  @override
  String glHba1cOverdue(String day) {
    return 'موعد التحليل التراكمي كان $day. إذا سويته، سجّل تاريخه في الإعدادات.';
  }

  @override
  String glCheckupOn(String day) {
    return 'موعد الكشف: $day';
  }

  @override
  String get glReportPrivacy =>
      'التقرير ينعمل على جوالك، وما يوصل لأحد إلا إذا أنت شاركته.';

  @override
  String glReportPeriod(String from, String to) {
    return 'من $from إلى $to';
  }

  @override
  String get glReportFailed => 'ما انعمل التقرير. جرّب مرة ثانية.';

  @override
  String get hcIntro =>
      'يأثر على ترتيب اقتراحات الأكل بس، بدون ما يمنع شي. اللي يروح للذكاء الاصطناعي تفضيل مختصر بدون اسمك ولا تشخيص ولا تاريخ.';

  @override
  String get hcDiabetes => 'عندي سكري';

  @override
  String get hcHypertension => 'عندي ضغط';

  @override
  String get hcAllergens => 'من وش؟';

  @override
  String get hcAllergenMilk => 'حليب';

  @override
  String get hcAllergenShellfish => 'روبيان ومأكولات بحرية';

  @override
  String get hcAllergyWarning =>
      'الاقتراحات مو ضمان: راجع المكونات بنفسك دايم.';

  @override
  String get hcSaveFailed => 'ما انحفظ. هذي الخانة للكبار فقط، وتحتاج إنترنت.';

  @override
  String get rmWaterAlert => 'ذكّرني أشرب موية من المغرب للفجر';

  @override
  String get rmWaterHint => 'تشتغل في رمضان، أو إذا فعّلت «أنا صايم»';

  @override
  String get rmWaterTitle => 'اشرب موية';

  @override
  String get rmWaterBody => 'كاسة على مهلك قبل الفجر';

  @override
  String rmPrefer(String items) {
    return 'ومن مخزنكم، تنفع في السحور: $items';
  }

  @override
  String get rmMedsTitle => 'عندك مواعيد دواء في وقت الصيام';

  @override
  String get rmMedsBody =>
      'اسأل دكتورك عنها، ولا تغيّر موعد من نفسك. تذكيرات الدواء مثل ما هي.';

  @override
  String get rmFamilyNone => 'الموعد ما تحدد للحين';

  @override
  String rmFamilyTime(String time) {
    return 'الموعد: $time';
  }

  @override
  String rmFamilySuggest(String time) {
    return 'اقتراح يناسب أكثر الأشخاص: $time';
  }

  @override
  String get rmFamilySet => 'حدد الموعد';

  @override
  String rmNotSuit(String names) {
    return 'هذا الموعد ما يناسب $names';
  }

  @override
  String rmUnknown(int count) {
    return 'أفراد ما قالوا للحين متى ينامون: $count. اسألوهم.';
  }

  @override
  String get rmBeforeFajr => 'السحور لازم يكون قبل الفجر';

  @override
  String get rmSaveFailed => 'ما انحفظ. تحتاج إنترنت.';

  @override
  String get rmPlanTitle => 'نومك حول السحور';

  @override
  String get rmPlanAsk => 'قل لزاد متى تنام وتصحى عادةً. بدون كذا ما نخمّن.';

  @override
  String get rmPlanSet => 'حدد أوقات نومي';

  @override
  String get rmPlanBed => 'متى تنام عادةً؟';

  @override
  String get rmPlanWake => 'ومتى تصحى؟';

  @override
  String rmPlanFirst(String from, String to) {
    return 'نم من $from إلى $to';
  }

  @override
  String rmPlanSecond(String from, String to) {
    return 'وبعد الفجر من $from إلى $to';
  }

  @override
  String rmPlanNap(int minutes) {
    return 'وقيلولة تقريباً $minutes دقيقة بعد الظهر';
  }

  @override
  String rmPlanBusy(String time) {
    return 'أول موعد عليك الصباح: $time';
  }

  @override
  String get rmSleepRange =>
      'النوم من ٨ الليل إلى ٣ الفجر، والصحيان من ٤ إلى ١٢ الظهر';

  @override
  String get rxFailed => 'ما قدرت أبحث الحين. جرّب مرة ثانية.';

  @override
  String get rxOpenNow => 'فاتحة الحين';

  @override
  String get rxClosedNow => 'مقفلة الحين';

  @override
  String rxToday(String hours) {
    return 'اليوم: $hours';
  }

  @override
  String get rxSightings => 'هذا الدوا انشاف في مدينتك';

  @override
  String get rxWeb => 'من البحث، موب تأكيد';

  @override
  String get rxShareBody =>
      'مقفلة لين تفتحها. اللي ينشارك: اسم الدوا من فاتورة الصيدلية، واسم الصيدلية، والمدينة، والأسبوع. ولما تقرب من صيدلية وتنبيهات الشارع شغالة: إن أحد كان عندها. بدون اسمك ولا سعر ولا صورة ولا ساعة، وتظهر بعد كم يوم. الأدوية النفسية وأدوية الإدمان والأمراض المنقولة والخصوبة والإجهاض ما تنشارك. تقدر تقفلها أي وقت، واللي انشارك قبلها مجهول وما يرجع لك.';

  @override
  String get rxSensitive => 'هذا الدوا من الأدوية اللي ما تنشارك.';

  @override
  String get rxNotSaved => 'ما قدرت أسجلها الحين.';

  @override
  String get psMenuSubtitle => 'ملاحظات وأغراض ومصاريف لك أنت بس، مشفّرة';

  @override
  String get psOnlyYou => 'اللي هنا لك أنت بس، حتى إحنا ما نقدر نشوفه';

  @override
  String get psIntro =>
      'ملاحظات خاصة وأغراضك ومصاريفك ومتابعة الدورة. كله يتشفّر على جوالك قبل ما ينحفظ.';

  @override
  String get psNotInBudget => 'المصاريف اللي هنا ما تدخل ميزانية البيت.';

  @override
  String get psRecoveryExplain =>
      'هذا المفتاح الوحيد اللي يرجّع بياناتك على جوال جديد. انسخه واحفظه في مكان آمن برّا الجوال.';

  @override
  String get psRecoveryWarning =>
      'لو ضاع المفتاح ومعه الجوال، راحت هذي البيانات للأبد. ما نقدر نرجّعها.';

  @override
  String get psCopied => 'انتسخ';

  @override
  String get psPinAgain => 'الرقم السري مرة ثانية';

  @override
  String get psRestoreExplain =>
      'هذي المساحة مفعّلة على حسابك. اكتب مفتاح الاسترجاع وحط رقم سري لهذا الجوال.';

  @override
  String get psWrongKey => 'هذا مو مفتاح هذي المساحة';

  @override
  String get psFailed => 'ما قدرنا نوصل. تأكد من النت وجرّب مرة ثانية.';

  @override
  String get psRetry => 'جرّب مرة ثانية';

  @override
  String psPinWait(int seconds) {
    return 'انتظر $seconds ثانية وجرّب مرة ثانية';
  }

  @override
  String get psStartOver => 'ضاع مفتاحي: امسح المساحة وابدأ من جديد';

  @override
  String get psDeleteSpaceConfirm =>
      'كل اللي في المساحة بينمسح نهائياً من السيرفر ومن هذا الجوال. تكمّل؟';

  @override
  String get psTabItems => 'أغراضي';

  @override
  String get psEmptyNotes => 'ما فيه ملاحظات';

  @override
  String get psEmptyItems => 'ما فيه أغراض مسجلة';

  @override
  String get psEmptyExpenses => 'ما فيه مصاريف مسجلة';

  @override
  String get psEmptyCycle => 'ما فيه دورات مسجلة';

  @override
  String get psEmptyHint => 'اضغط + للإضافة';

  @override
  String get psDeleteConfirm => 'تمسح هذا السطر؟';

  @override
  String get psItemName => 'اسم الغرض';

  @override
  String get psExpenseWhat => 'في ويش';

  @override
  String psTotal(String total) {
    return 'مجموع هذا الشهر: $total';
  }

  @override
  String get psPeriodEndOpen => 'النهاية: للحين';

  @override
  String get psSymBack => 'ألم ظهر';

  @override
  String psEstimate(String day) {
    return 'الجاية (تقديري): تقريباً $day';
  }

  @override
  String get psEstimateNeeds => 'سجلي بدايتين على الأقل عشان يطلع تقدير';

  @override
  String get psEstimateNote =>
      'هذا تقدير بس: مو وسيلة منع حمل ولا تخطيط خصوبة ولا تشخيص.';

  @override
  String get psSeeDoctor => 'يستحسن تسألين دكتورة';

  @override
  String get psSupply => 'ذكّرني بالمستلزمات قبل الموعد';

  @override
  String get psSupplyHint => 'تذكير على الجوال بدون أي تفاصيل على الشاشة';

  @override
  String homeDealsCheaperBy(String amount) {
    return 'أرخص من آخر مرة بـ$amount';
  }

  @override
  String homeDealsPaid(String price, String name) {
    return 'دفعت $price في $name';
  }

  @override
  String get brainCardAnalysisBody =>
      'مصاريفك وين تروح ووش اللي تغيّر، بالأرقام';

  @override
  String periodReportRange(String from, String to) {
    return 'من $from إلى $to';
  }

  @override
  String get chefSceneWash => 'زاد يغسل';

  @override
  String get chefSceneChop => 'زاد يقطّع';

  @override
  String get chefSceneKnead => 'زاد يعجن';

  @override
  String get chefSceneStir => 'زاد يقلّب';

  @override
  String get chefScenePour => 'زاد يضيف';

  @override
  String get chefSceneFry => 'زاد يقلي';

  @override
  String get chefSceneBoil => 'على النار';

  @override
  String get chefSceneBake => 'في الفرن';

  @override
  String get chefSceneRest => 'خلّها ترتاح';

  @override
  String get chefSceneServe => 'وقت التقديم';

  @override
  String get chefSceneOther => 'زاد معك';

  @override
  String get zadStatusNotOn => 'غير مفعّلة';

  @override
  String get zadStatusBankIdle =>
      'زاد ما يقرأ إشعارات البنك. إذا شغّلتها تتسجل مشترياتك لحالها.';

  @override
  String get zadStatusStreetsIdle =>
      'تذكير بنواقص البيت وأنت مارّ جنب ماركت أو صيدلية.';

  @override
  String get zadStatusStreetsNoLocation =>
      'الموقع مقفول أو مرفوض، فتنبيهات المحلات متوقفة.';

  @override
  String get zadStatusSleepOk =>
      'من أوقات قفل الشاشة بالليل، عشان زاد ما يرسل وأنت نايم.';

  @override
  String get zadStatusSleepIdle =>
      'من أوقات قفل الشاشة بالليل. يحتاج إذن قراءة الإشعارات.';

  @override
  String get zadStatusSleepNoAccess =>
      'مفعّل، بس ما يسجّل شي بدون إذن قراءة الإشعارات.';

  @override
  String get zadStatusTurnOff => 'طفّها';

  @override
  String get zadStatusTurnOffSettings => 'طفّها من الإعدادات';

  @override
  String get zadStatusYourCall => 'أنت اللي تشغّل وتطفّي، في أي وقت.';

  @override
  String get activationStreetsFailed =>
      'ما قدرت أشغّلها الحين. جرّب مرة ثانية من «أماكني».';

  @override
  String activationReminderTitle(String what) {
    return 'شغّل $what';
  }

  @override
  String get activationReminderBody =>
      'كانت شغّالة وتوقفت. افتح زاد إذا تبغاها ترجع.';

  @override
  String get zadStatusApps => 'قراءة تطبيقاتك';

  @override
  String get zadStatusAppsOk => 'زاد يقرأ من التطبيقات اللي اخترتها.';

  @override
  String get zadStatusAppsIdle =>
      'ما اخترت أي تطبيق. البنك ورسائل SMS لها صفها الخاص.';

  @override
  String get zadStatusChoose => 'اختر';

  @override
  String get appChoiceTitle => 'زاد يقرأ من وين؟';

  @override
  String get appChoiceAskBody =>
      'زاد الحين يقرأ إشعارات تطبيق الرسائل والبنوك اللي يعرفها فقط. أي تطبيق ثاني (توصيل، متاجر، أبشر، أو بنك ما يعرفه) ما ينقرأ إلا إذا اخترته.';

  @override
  String get appChoiceAlways =>
      'تطبيق رسائل SMS والبنوك اللي يعرفها زاد تنقرأ طالما الإذن مفعّل. إذا تطبيق بنكك ما يسجّل، اختره من تحت.';

  @override
  String get appChoiceOffByDefault =>
      'أي تطبيق ثاني مقفل لين تفتحه. اسمه فقط ينحفظ في جوالك عشان يظهر لك هنا.';

  @override
  String get appChoiceNeverChat =>
      'تطبيقات المحادثة مثل واتساب وتيليجرام ما تنقرأ أبداً، ورموز التحقق (OTP) ما تنرسل.';

  @override
  String get appChoiceWhatIsSent =>
      'الفرز يتم في الجوال: اللي فيه مبلغ أو عملية مرفوضة أو معلّقة أو عرض أو موعد أو نتيجة أو شحنة أو معاملة حكومية، وأي رسالة من تطبيق بنك معروف حتى بدون مبلغ، ينرسل لسيرفر زاد والمساعد الذكي (Google Gemini أو Groq)، وتنحفظ منه نسخة مغطّاة الأرقام لين تحذف حسابك.';

  @override
  String get appChoiceAbsher =>
      'من تطبيق أبشر: النوع والتاريخ فقط، بدون أرقام هوية أو لوحة أو رمز.';

  @override
  String get appChoiceChildNothing => 'حساب الطفل ما ينقرأ له أي إشعار.';

  @override
  String get appChoiceChild => 'حساب الطفل ما ينقرأ له أي إشعار.';

  @override
  String get appChoiceNeedsAccess =>
      'يحتاج إذن قراءة الإشعارات عشان يشتغل أي اختيار.';

  @override
  String get appChoiceSuggested => 'مقترح من اللي عندك';

  @override
  String get appChoiceOthers => 'تطبيقات أرسلت لك إشعارات';

  @override
  String get appChoiceEmpty =>
      'للحين ما فيه تطبيقات. أي تطبيق يرسل إشعار بيظهر هنا.';

  @override
  String get bankDiscloseReads =>
      'ينقرأ، حتى والتطبيق مقفل: إشعارات تطبيق رسائل SMS، والبنوك اللي يعرفها زاد، والتطبيقات اللي تختارها فقط.';

  @override
  String get bankDiscloseSends =>
      'اللي يخصك منها (مبلغ، عملية، عرض، موعد، شحنة) ينرسل عنوانه ونصه لسيرفر زاد، والمساعد الذكي (Google Gemini أو Groq)، وتيليجرام لو رابطه.';

  @override
  String get bankDiscloseWhy =>
      'ليش: عشان يسجّل مصروفك ويذكّرك باللي يخصك. ما نبيعه ولا نستخدمه في الإعلانات.';

  @override
  String get bankDiscloseOtp => 'رموز التحقق (OTP) يتجاهلها.';

  @override
  String get bankDiscloseOff => 'تقدر توقفه في أي وقت من إعدادات الجوال.';

  @override
  String get bankDiscloseMore => 'التفاصيل كاملة';

  @override
  String get bankWaitingFirst => 'مفعّل • في انتظار أول إشعار';

  @override
  String get presenceTitle => 'مين في البيت';

  @override
  String get presenceShare => 'شارك حالتي مع العايلة';

  @override
  String get presenceShareNote => 'في البيت أو برا بس. موقعك ما ينرسل لأحد.';

  @override
  String get presenceHome => 'في البيت 🏠';

  @override
  String get presenceAway => 'برا البيت 🚗';

  @override
  String get presenceAsleep => 'في البيت — نايم 😴';

  @override
  String get presenceUnknown => 'غير معروف';

  @override
  String get presenceSomeone => 'أحد من العايلة';

  @override
  String get presenceSaveWifi => 'احفظ واي فاي البيت';

  @override
  String get presenceUpdateWifi => 'حدّث واي فاي البيت';

  @override
  String get presenceWifiSaved => 'انحفظ واي فاي البيت';

  @override
  String get presenceNoWifi =>
      'اتصل بواي فاي البيت وشغّل الموقع وجرّب مرة ثانية';

  @override
  String get presenceLocationWhy =>
      'عشان زاد يعرف إنك في البيت، أندرويد يحتاج إذن الموقع أثناء استخدام التطبيق: يقرأ واي فاي البيت، ويقارن مكانك على جوالك بس. مكانك ما ينرسل.';

  @override
  String get presenceContinue => 'كمّل';

  @override
  String get presenceFailed => 'ما قدرت أسويها، جرّب مرة ثانية';

  @override
  String get bankDiscloseTls =>
      'بياناتك مشفّرة وهي في الطريق بمعيار الأمان العالمي (TLS).';

  @override
  String get brainStatusTitle => 'حالة زاد';

  @override
  String get brainStatusConnected => 'الاتصال شغال';

  @override
  String get brainStatusOffline => 'ما أقدر أوصل لزاد الحين';

  @override
  String get brainStatusChecking => 'أشيّك على الحالة…';

  @override
  String get brainStatusNotifications => 'الإشعارات';

  @override
  String get brainStatusBank => 'قراءة رسائل البنك';

  @override
  String get brainStatusAllowed => 'مسموح';

  @override
  String get brainStatusAllow => 'اسمح';

  @override
  String brainStatusQuota(int percent) {
    return 'استخدمت $percent٪ من رصيد اليوم';
  }

  @override
  String get brainMapTabSections => 'الأقسام';

  @override
  String get brainMapTabNetwork => 'الناس والأماكن';

  @override
  String brainNotesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ملاحظة',
      many: '$count ملاحظة',
      few: '$count ملاحظات',
      two: 'ملاحظتين',
      one: 'ملاحظة وحدة',
      zero: 'ما فيه ملاحظات',
    );
    return '$_temp0';
  }

  @override
  String get hcBadgeDiabetes => 'سكر';

  @override
  String get hcBadgeHypertension => 'ضغط';

  @override
  String get hcBadgeAllergy => 'حساسية أكل';

  @override
  String get hcBadgePregnancy => 'حمل';

  @override
  String get hcMenuSubtitle => 'اللي ياخذه زاد في حسابه بالأكل';
}
