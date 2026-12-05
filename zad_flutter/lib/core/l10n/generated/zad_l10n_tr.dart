// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'zad_l10n.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class ZadL10nTr extends ZadL10n {
  ZadL10nTr([String locale = 'tr']) : super(locale);

  @override
  String get appTitle => 'Zad';

  @override
  String get splashSlogan => 'Huzurlu bir ev için akıllı planlama';

  @override
  String get splashPrivacy => 'Veri gizliliğin her zaman önce gelir';

  @override
  String get settingsLanguageSection => 'Dil';

  @override
  String get languageSystem => 'Telefonla aynı';

  @override
  String get languageArabic => 'العربية';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageEnglishPreview =>
      'İngilizce çevirisi sürüyor — tamamlanana kadar birçok ekran Arapça kalacak.';

  @override
  String get languageTurkish => 'Türkçe';

  @override
  String get languageTurkishPreview =>
      'Türkçe çevirisi henüz yeni — tamamlanana kadar birçok ekran Arapça kalacak.';

  @override
  String get authTagline => 'Huzurlu bir ev için akıllı yönetim';

  @override
  String get authSignInTitle => 'Giriş yap';

  @override
  String get authSignInSubtitle => 'E-postanı ve şifreni gir';

  @override
  String get authEmail => 'E-posta';

  @override
  String get authPassword => 'Şifre';

  @override
  String get authTogglePassword => 'Şifreyi göster veya gizle';

  @override
  String get authForgotPassword => 'Şifreni mi unuttun?';

  @override
  String get authSignInButton => 'Giriş yap';

  @override
  String get authNoAccount => 'Hesabın yok mu? ';

  @override
  String get authSignUpNow => 'Hemen kaydol';

  @override
  String get authResetTitle => 'Şifreyi sıfırla';

  @override
  String get authResetBody =>
      'E-postanı gir. Şifreni sıfırlaman için sana bir bağlantı gönderelim.';

  @override
  String get authResetSent => 'Bağlantı gönderildi!';

  @override
  String get authNewPasswordTitle => 'Yeni şifre';

  @override
  String get authNewPasswordBody => 'Hesabın için yeni şifreyi yaz.';

  @override
  String get authNewPasswordSave => 'Kaydet';

  @override
  String get authNewPasswordDone => 'Şifren değiştirildi.';

  @override
  String get commonClose => 'Kapat';

  @override
  String get commonSend => 'Gönder';

  @override
  String get authTermsDecline => 'Reddet';

  @override
  String get authTermsAccept => 'Kabul et ve devam et';

  @override
  String get authCountry => 'Ülke';

  @override
  String get authPickCountry => 'Ülkeni seç';

  @override
  String get authSignUpTitle => 'Hesap oluştur';

  @override
  String get authSignUpSubtitle => 'Devam etmek için bilgilerini gir';

  @override
  String get authName => 'Adın';

  @override
  String get authNameHint => 'Ayşe Yılmaz';

  @override
  String get authAgreeTo => 'Kabul ediyorum: ';

  @override
  String get authTermsLink => 'koşullar ve gizlilik politikası';

  @override
  String get authSignUpDone => 'Kaydın tamam! İçeri alınıyorsun…';

  @override
  String get authHaveAccount => 'Zaten hesabın var mı? ';

  @override
  String get authSignOut => 'Çıkış yap';

  @override
  String get authSignOutTitle => 'Çıkış yapılsın mı?';

  @override
  String get authSignOutBody =>
      'Hesaplarına ulaşmak için yeniden giriş yapman gerekecek.';

  @override
  String get commonWait => 'Bekle';

  @override
  String get adInlineLabel => 'Reklam';

  @override
  String get authSignOutConfirm => 'Çıkış yap';

  @override
  String get authErrorInvalidCredentials => 'E-posta veya şifre yanlış.';

  @override
  String get authErrorEmailTaken =>
      'Bu e-postayla zaten bir hesap var. Onunla giriş yapmayı dene ya da şifreni sıfırla.';

  @override
  String get authErrorWeakPassword =>
      'Şifre çok kısa — en az 6 karakter kullan.';

  @override
  String get authErrorInvalidEmail => 'Bu e-posta doğru görünmüyor.';

  @override
  String get authErrorEmailNotConfirmed =>
      'Önce e-postanı onaylaman gerekiyor. Gönderdiğimiz bağlantı için gelen kutuna bak.';

  @override
  String get authErrorRateLimited =>
      'Kısa sürede çok fazla deneme yapıldı. Biraz bekleyip tekrar dene.';

  @override
  String get authErrorSignupDisabled => 'Kayıt şu anda kapalı.';

  @override
  String get authErrorUserBanned => 'Bu hesap askıya alınmış.';

  @override
  String get authErrorOffline =>
      'İnternet bağlantısı yok — giriş yapmak için gerekli.';

  @override
  String get authErrorServer =>
      'Hizmet şu anda yanıt vermiyor. Birazdan tekrar dene.';

  @override
  String get authErrorUnknown => 'Beklenmedik bir sorun oluştu. Tekrar dene.';

  @override
  String authSignOutPending(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count değişiklik henüz sunucuya ulaşmadı. Şimdi çıkış yaparsan gönderilmeyecek. Tekrar çevrimiçi olana kadar beklemen daha iyi.',
      one: 'Bir değişiklik henüz sunucuya ulaşmadı. Şimdi çıkış yaparsan gönderilmeyecek. Tekrar çevrimiçi olana kadar beklemen daha iyi.',
    );
    return '$_temp0';
  }

  @override
  String get paywallBasicTitle => 'Temel';

  @override
  String get paywallBasicBadge => 'En avantajlı';

  @override
  String get paywallBasicPerkNoAds => 'Hiç reklam yok';

  @override
  String get paywallBasicPerkAttempts => 'Ayda 300 hak (günde yaklaşık 10)';

  @override
  String get paywallBasicPerkPriority =>
      'Yoğun zamanlarda yerin korunur ve Zad sohbetlerini daha uzun hatırlar';

  @override
  String get paywallBasicPerkTelegram =>
      'Telegram botunda fotoğraf ve sesli mesaj';

  @override
  String get paywallPlusTitle => 'Plus';

  @override
  String get paywallPlusBadge => 'En popüler';

  @override
  String get paywallAllBasicPerks => 'Temel\'deki her şey';

  @override
  String get paywallPlusPerkAttempts => 'Ayda 1.000 hak (günde yaklaşık 33)';

  @override
  String get paywallPlusPerkDaily =>
      'Her gün fiş taraması ve derin bir analiz için yeterli';

  @override
  String get paywallFamilyTitle => 'Aile';

  @override
  String get paywallFamilyBadge => 'En geniş kota';

  @override
  String get paywallFamilyPerkAttempts => 'Ayda 2.500 hak (günde yaklaşık 83)';

  @override
  String get paywallFamilyPerkHeavy => 'Evde Zad\'a en çok başvuran kişi için';

  @override
  String get paywallNoPlayTitle => 'Google Play kullanılamıyor';

  @override
  String get paywallNoPlayBody =>
      'Abonelikler Google Play üzerinden yapılır. Zad mağazadan değil bir dosyadan kurulduysa, Google Play\'den kurup buradan abone ol.';

  @override
  String get paywallNotOnPlayTitle => 'Bu plan henüz mağazada yok';

  @override
  String get paywallNotOnPlayBody =>
      'Bu plan henüz Google Play\'de yayında değil. Yakında tekrar dene.';

  @override
  String get paywallFailedTitle => 'Google Play açılamadı';

  @override
  String get paywallFailedBody =>
      'Ödeme açılırken bir sorun oluştu. Bağlantını kontrol edip tekrar dene.';

  @override
  String get commonOk => 'Tamam';

  @override
  String get paywallTitle => 'Zad Premium (Zad VIP)';

  @override
  String get paywallHeadline => 'Ailene uyan Zad planını seç';

  @override
  String get paywallSubhead =>
      'Reklamsız, daha çok hak, yoğun zamanlarda korunan yer — ödeme resmi Google Play mağazasından yapılır.';

  @override
  String get paywallSafePayment => 'Güvenli ödeme';

  @override
  String get paywallBillingNote =>
      'Ödeme ve yenileme güvenle Google Play hesabından yapılır; istediğin zaman mağazadan iptal edebilirsin.';

  @override
  String get paywallStayFree => 'Ya da ücretsiz planda kal';

  @override
  String get paywallFreeTerms =>
      'Her 2 saatte: 20 mesaj, 3 sesli soru ve 2 görsel; harcama kaydetmek her zaman ücretsiz. Derin analiz 3 mesaj sayılır.';

  @override
  String get paywallFromPlay => 'Google Play\'den';

  @override
  String get paywallAutoRenew => 'Aylık, otomatik yenilenir';

  @override
  String paywallSubscribeTo(String plan) {
    return 'Google Play\'de $plan planına abone ol';
  }

  @override
  String paywallAttemptsPerMonth(int count) {
    return 'Ayda $count hak';
  }

  @override
  String get paywallPeriodMonthly => 'Aylık';

  @override
  String get paywallPeriodYearly => 'Yıllık';

  @override
  String get paywallAutoRenewYearly => 'Yıllık, otomatik yenilenir';

  @override
  String paywallPricePerYear(String price) {
    return 'Yılda $price';
  }

  @override
  String paywallPricePerMonth(String price) {
    return 'Ayda $price';
  }

  @override
  String paywallStatePlan(String plan) {
    return 'Şu anki planın: $plan';
  }

  @override
  String get paywallStateInvite => 'Evine uyan planı seç';

  @override
  String get navHome => 'Ana sayfa';

  @override
  String get navMoney => 'Param';

  @override
  String get navHomeStock => 'Evim';

  @override
  String get navMore => 'Daha fazla';

  @override
  String get navFamily => 'Aile';

  @override
  String get navMyFamily => 'Ailem';

  @override
  String get navVoiceAssistant => 'Zad — sesli asistan';

  @override
  String get navCamera => 'Fiş ve ürün fotoğrafı çek';

  @override
  String get pulseOneSaved => 'bir şey kaydedildi';

  @override
  String get pulseTwoSaved => 'iki şey kaydedildi';

  @override
  String pulseFewSaved(int n) {
    return '$n şey kaydedildi';
  }

  @override
  String pulseManySaved(int n) {
    return '$n şey kaydedildi';
  }

  @override
  String pulseOffline(String what) {
    return 'İnternet yok — $what, çevrimiçi olunca gönderilecek';
  }

  @override
  String get pulseThinking => 'Zad düşünüyor…';

  @override
  String get pulseSyncing => 'Eşitleniyor…';

  @override
  String get authPreparingAccount => 'Hesabın hazırlanıyor…';

  @override
  String get shareTooLarge =>
      'Dosya Zad\'ın tek seferde okuyamayacağı kadar büyük — daha küçüğünü gönder';

  @override
  String get shareUnsupported =>
      'Zad yalnızca metin, resim, PDF ve CSV dosyalarını okur';

  @override
  String get shareUnreadable =>
      'Paylaşılan şeyi açamadım — tekrar göndermeyi dene';

  @override
  String get shareWhatImage => 'Bu resim ne?';

  @override
  String get shareWhatImageHint =>
      'Zad okuyacak ve bir şey kaydetmeden önce ne bulduğunu gösterecek';

  @override
  String get shareReceipt => 'Alışveriş fişi';

  @override
  String get shareStatement => 'Banka ekstresi';

  @override
  String get drawerCompanion => 'Zad yol arkadaşı';

  @override
  String get drawerBrain => 'Zad\'ın beyni';

  @override
  String get drawerAppointments => 'Randevularım';

  @override
  String get drawerPlaces => 'Mekanlarım';

  @override
  String get drawerObligations => 'Yükümlülüklerim';

  @override
  String get drawerPlans => 'Zad\'ın aylık planları';

  @override
  String get drawerShopping => 'Alışveriş listesi';

  @override
  String get drawerPharmacy => 'Aile eczanesi';

  @override
  String get drawerMaintenance => 'Ev bakımı';

  @override
  String get drawerDocuments => 'Belgelerim';

  @override
  String get drawerNearby => 'Yakındaki fırsatlar ve dükkanlar';

  @override
  String get drawerTips => 'Zad\'ın ipuçları';

  @override
  String get drawerTasbiha => 'Tesbih';

  @override
  String get drawerNotifications => 'Bildirimler';

  @override
  String get drawerAccount => 'Hesabım';

  @override
  String get drawerGroupZad => 'Zad';

  @override
  String get drawerGroupMoney => 'Para';

  @override
  String get drawerGroupHome => 'Ev ve aile';

  @override
  String get drawerAllFeatures => 'Tüm özellikler';

  @override
  String get placesOrbitHome => 'Ev';

  @override
  String get placesOrbitCaption =>
      'Eve en yakın olan en sık gittiğin yerdir, gerçek mesafe değil.';

  @override
  String placesHabitVisits(int count) {
    return '$count ziyaret';
  }

  @override
  String placesHabitVisitsOn(int count, String day) {
    return '$count ziyaret · genellikle $day';
  }

  @override
  String placesOrbitNode(String name, int count) {
    return '$name, $count ziyaret';
  }

  @override
  String get memoryGraphResetView => 'Grafiği eski haline getir';

  @override
  String get drawerGroupMore => 'Daha fazla';

  @override
  String get drawerKidsMode => 'Çocuk modu';

  @override
  String get drawerFullMode => 'Tam mod';

  @override
  String get shellOpenProfile => 'Profilini görmek için dokun';

  @override
  String get shellZadUser => 'Zad kullanıcısı';

  @override
  String get shellHello => 'Hoş geldin';

  @override
  String shellHelloName(String name) {
    return 'Merhaba, $name';
  }

  @override
  String shellCompanionTag(String name, int level) {
    return '$name · seviye $level';
  }

  @override
  String widgetSeasonTomorrow(String name) {
    return '$name yarın';
  }

  @override
  String widgetSeasonTwoDays(String name) {
    return '$name için iki gün kaldı';
  }

  @override
  String widgetSeasonDays(int n, String name) {
    return '$name için $n gün kaldı';
  }

  @override
  String homeFxExcluded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count işlem toplama katılmadı — para birimlerinin döviz kuru yok',
      one: 'Bir işlem toplama katılmadı — para biriminin döviz kuru yok',
    );
    return '$_temp0';
  }

  @override
  String get homeBankListening =>
      'Banka mesajları dinleniyor ve bakiyen güncelleniyor';

  @override
  String get homeBankStopped =>
      'Banka mesajlarını dinleme durdu — düzeltmek için dokun';

  @override
  String get homeBirthday => 'Doğum günün kutlu olsun!';

  @override
  String homeBirthdayName(String who) {
    return 'Doğum günün kutlu olsun, $who!';
  }

  @override
  String get homeBirthdayWish =>
      'Zad sana güzelliklerle ve huzurla dolu bir yıl diler.';

  @override
  String get homeBirthdayThanks => 'Teşekkürler Zad';

  @override
  String get commonHide => 'Gizle';

  @override
  String homeStoriesLabel(String name) {
    return 'Zad\'ın hikayeleri: $name';
  }

  @override
  String get homeStories => 'Zad\'ın hikayeleri';

  @override
  String get homeCloseDay => 'Gününü kapat';

  @override
  String get homeCloseDayHint =>
      'On saniye: bugün nakit bir şey ödedin mi? Yol arkadaşın da akşam yemeğini yer';

  @override
  String get coverageBlind => 'Bu dönemde henüz hiçbir harcama göremiyorum';

  @override
  String get coverageBlindHint =>
      'Görebilmem için gününü kapat ya da bankanı bağla';

  @override
  String get coverageFull => 'Harcamalarının neredeyse tamamını görüyorum';

  @override
  String get coverageFullHint => 'Böyle devam et — yukarıdaki rakamlar gerçek';

  @override
  String coveragePartial(String share) {
    return 'Harcamalarının yaklaşık $share kadarını görüyorum';
  }

  @override
  String get coveragePartialHint =>
      'Daha fazlasını görebilmem için gününü kapat ya da bankanı bağla';

  @override
  String get briefTitle => 'Zad\'ın bugünkü özeti';

  @override
  String get briefAllGood => 'Her şey yolunda — bugün acil bir şey yok.';

  @override
  String get briefAskZad => 'Zad\'a her şeyi sor';

  @override
  String get glanceStockTitle => 'Stok durumu ve eksikler';

  @override
  String get glanceStockSubtitle =>
      'Bozulmayı ve gerçekten neye ihtiyacın olduğunu izliyoruz';

  @override
  String get glanceOpenStock => 'Kileri aç →';

  @override
  String get glanceStockHealth => 'Kiler durumu';

  @override
  String glanceStockPercent(int percent) {
    return 'Stok %$percent dolu';
  }

  @override
  String get glanceStockEmpty => 'Kiler boş';

  @override
  String get glanceStockEmptyHint =>
      'Bir market fişinin fotoğrafını çek ya da ürünlerini ekle; Zad neyin biteceğini ihtiyaç duymadan önce söylesin';

  @override
  String glanceLowCount(int count) {
    return '$count ürün azalıyor';
  }

  @override
  String get glanceExpired => 'Tarihi geçmiş';

  @override
  String glanceDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days gün kaldı',
      one: '1 gün kaldı',
    );
    return '$_temp0';
  }

  @override
  String glanceQtyLeft(String qty) {
    return '$qty kaldı';
  }

  @override
  String get glanceRunningOut => 'Bitiyor';

  @override
  String get glanceAddToCart => 'Listeye ekle';

  @override
  String get glancePharmacyEmptyLabel => 'Henüz ilaç yok';

  @override
  String glanceAdherence(int percent, String verdict) {
    return 'Alınan dozlar: %$percent • $verdict';
  }

  @override
  String get glanceAdherenceGood => 'yolunda';

  @override
  String get glanceAdherenceLow => 'dikkat gerekiyor';

  @override
  String glanceActiveMedicines(int count) {
    return '$count aktif ilaç • dozların gidişatı hâlâ toplanıyor';
  }

  @override
  String get glancePharmacyTitle => 'Aile eczanesi ve dozlar';

  @override
  String get glanceOpenPharmacy => 'Eczaneyi aç →';

  @override
  String get glancePharmacyEmpty => 'Eczane boş';

  @override
  String get glancePharmacyEmptyHint =>
      'Bir ilaç kutusunun fotoğrafını çek ya da elle ekle; Zad dozları hatırlatsın ve bitmeden uyarsın';

  @override
  String get glanceNextDose => 'Sıradaki doz';

  @override
  String get glanceTookDose => 'Aldım';

  @override
  String glanceDosesPerDay(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Günde $count doz',
      one: 'Günde 1 doz',
    );
    return '$_temp0';
  }

  @override
  String get glanceSubsTitle => 'Aylık abonelikler';

  @override
  String get glanceSubsNone => 'Henüz abonelik yok';

  @override
  String glanceSubsTotal(String amount) {
    return 'Aylık toplam: $amount';
  }

  @override
  String get glanceSeeAll => 'Tümünü gör →';

  @override
  String get glanceSubsEmpty => 'Henüz abonelik yok';

  @override
  String get glanceSubsEmptyHint =>
      'Aylık aboneliklerini ekle; Zad onları kullanılabilir tutarda hesaba katsın ve yenilemeleri hatırlatsın';

  @override
  String glanceNextRenewal(String title) {
    return 'Sıradaki yenileme: $title';
  }

  @override
  String glanceInstalment(String amount) {
    return 'Ödeme: $amount';
  }

  @override
  String groceryWhatToAdd(String shop, String amount) {
    return '$shop mağazasından $amount tutarında alışveriş yaptın — kilere ne eklensin?';
  }

  @override
  String get groceryOtherItem => 'Başka bir ürünün adı…';

  @override
  String get commonAdd => 'Ekle';

  @override
  String groceryAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ürün eklendi',
      one: '1 ürün eklendi',
    );
    return '$_temp0';
  }

  @override
  String get commonDone => 'Tamam';

  @override
  String get activationTitle => 'Zad\'ı evine göre ayarla';

  @override
  String get activationSubtitle =>
      'Bakiye, uyarılar ve tahminlerin ilk günden işe yaraması için dört adım';

  @override
  String activationProgress(int done, int total) {
    return '$done/$total';
  }

  @override
  String get activationBalance => 'Başlangıç bakiyeni belirle';

  @override
  String get activationBalanceHint =>
      'Şu an elinde ne olduğunu gir; Zad giren ve çıkan parayı doğru takip etsin';

  @override
  String get activationBank => 'Banka bildirimlerini okumayı aç';

  @override
  String get activationBankHint =>
      'Zad işlemleri yakalasın ve onaylaman için göstersin';

  @override
  String get activationFirstItem => 'İlk ev ürününü ekle';

  @override
  String get activationFirstItemHint =>
      'Sık aldığın bir şeyle başla; Zad ne kadar hızlı tükettiğini öğrensin';

  @override
  String get activationGoal => 'Evinin ilk hedefini belirle';

  @override
  String get activationGoalHint => 'Zad her hafta seninle takip eder';

  @override
  String get activationAllSet =>
      'Her şey hazır! Zad\'a sesle ya da Telegram botunda \"markete 50 harcadım\" demeyi dene — onayını isteyip kaydeder.';

  @override
  String get commonOpen => 'Aç';

  @override
  String get amazonOutOfStock => 'Kilerde bitti';

  @override
  String get amazonRunningLow => 'Azalıyor';

  @override
  String get amazonOnList => 'Alışveriş listende';

  @override
  String get amazonSuggestion => 'Evin için bir öneri';

  @override
  String get amazonShop => 'Amazon\'dan al';

  @override
  String get amazonApproxPrice => 'Yaklaşık fiyat';

  @override
  String get amazonUpdatedToday => 'Bugün güncellendi';

  @override
  String amazonPriceAge(int days) {
    return '$days gün önceki fiyat';
  }

  @override
  String get amazonName => 'Amazon';

  @override
  String get amazonDisclosure =>
      'Ortaklık bağlantısı — sana ek maliyet olmadan Zad komisyon kazanır';

  @override
  String get amazonOut => 'Bitti';

  @override
  String get amazonLow => 'Azalıyor';

  @override
  String get amazonNoNeeds => 'Eksiğini ekle ya da bugünün fırsatlarına bak';

  @override
  String amazonOneNeed(String name) {
    return '$name bitti — Amazon\'dan sipariş et';
  }

  @override
  String amazonManyNeeds(int count) {
    return '$count şeyin eksik — her birini tek dokunuşla sipariş et';
  }

  @override
  String get amazonSuggest => 'Öneri';

  @override
  String get amazonDeals => 'Fırsatlar';

  @override
  String get amazonOrder => 'Sipariş et';

  @override
  String get amazonBuyChip => 'Amazon\'dan';

  @override
  String amazonBuyChipLabel(String name) {
    return '$name ürününü Amazon\'dan sipariş et';
  }

  @override
  String get amazonChipsNote =>
      'Amazon bağlantıları · Zad komisyon kazanabilir';

  @override
  String get homeOffline => 'İnternet bağlantısı yok';

  @override
  String get homeOfflineHint =>
      'Verilerin telefonda kayıtlı; çevrimiçi olunca eşitlenecek';

  @override
  String get homeTalkToZad => 'Zad ile konuş';

  @override
  String homeHello(String name) {
    return 'Merhaba, $name!';
  }

  @override
  String get homeBrainActive => 'Zad\'ın beyni açık';

  @override
  String get homeScanPantry => 'Kileri tara';

  @override
  String get homeRecent => 'Son işlemler';

  @override
  String get commonSeeAll => 'Tümünü gör';

  @override
  String get homeRecentEmpty => 'Banka işlemlerin burada görünecek';

  @override
  String get homeAllTransactions => 'Tüm işlemler';

  @override
  String get dayToday => 'Bugün';

  @override
  String get dayYesterday => 'Dün';

  @override
  String dayAgo(int days) {
    return '$days gün önce';
  }

  @override
  String get homeServerDown => 'Sunucuya ulaşamadım';

  @override
  String get homePreparing => 'Bütçen hazırlanıyor';

  @override
  String get homeServerDownHint =>
      'Kendiliğimizden tekrar deneyeceğiz. Şimdi ekranı aşağı çekebilirsin.';

  @override
  String get homePreparingHint => 'Bir saniye, her şey burada olacak.';

  @override
  String checkInFinished(String item) {
    return '$item bitti mi?';
  }

  @override
  String get checkInHint => 'Tüketim hızına göre neredeyse bitmiş olmalı';

  @override
  String get checkInDone => 'Bitti';

  @override
  String get checkInNotYet => 'Henüz değil';

  @override
  String get metricsSafeDaily => 'Güvenli günlük harcama';

  @override
  String get metricsToMonthEnd => 'Ay sonuna kadar';

  @override
  String get metricsToPayday => 'Maaş gününe kadar';

  @override
  String metricsDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days gün',
      one: '1 gün',
    );
    return '$_temp0';
  }

  @override
  String get commonNotNow => 'Şimdi değil';

  @override
  String get quietRestoreFailed => 'Uyarıları geri getiremedim. Tekrar dene.';

  @override
  String get quietRestore => 'Uyarıları geri getir';

  @override
  String metricsPaydayOn(int day, String month) {
    return '$day $month';
  }

  @override
  String get sectionPantry => 'Kiler';

  @override
  String get sectionBudget => 'Bütçe';

  @override
  String get sectionSubscriptions => 'Abonelikler';

  @override
  String get sectionStatement => 'Ekstre içe aktar';

  @override
  String get sectionPlans => 'Zad\'ın akıllı aylık planları';

  @override
  String sectionWithBadge(String name, int count) {
    return '$name, $count';
  }

  @override
  String get sectionsFewer => 'Daha az bölüm';

  @override
  String sectionsAll(int count) {
    return 'Tüm bölümler ($count)';
  }

  @override
  String get tasbihaGarden => 'Tesbih bahçesi';

  @override
  String tasbihaProgress(int clicks, int target) {
    return '$clicks/$target tesbih';
  }

  @override
  String travelSwitch(String country, String currency) {
    return 'Görünüşe göre $country ülkesindesin — $currency para birimine geçilsin mi?';
  }

  @override
  String get travelSwitchButton => 'Geç';

  @override
  String get commonDismiss => 'Kapat';

  @override
  String recipeAskSpoil(String items) {
    return '$items bozulmadan yapılacak tarifler öner';
  }

  @override
  String recipeAskRunOut(String items) {
    return '$items bitmeden yapılacak tarifler öner';
  }

  @override
  String get listSeparator => ', ';

  @override
  String recipeStagnant(String names) {
    return '$names bir süredir duruyor ve kullanmadın';
  }

  @override
  String recipeRunningOut(String names) {
    return '$names yakında bitecek';
  }

  @override
  String get recipeStagnantHint => 'Bozulmadan kullanmak için tarifler';

  @override
  String get recipeRunningOutHint => 'Ziyan olmadan yapılacak tarifler';

  @override
  String get recipeOpenChat => 'Zad sohbetinde devamı için dokun →';

  @override
  String get profileSaveFailed => 'Profilini kaydedemedik — tekrar dene';

  @override
  String get whoTitle => 'Kendini tanıt';

  @override
  String get whoBody =>
      'Adın, sana nasıl hitap edileceği, işin ve maaş günün — seninle doğru konuşup seni hatırlayabilmem için.';

  @override
  String get whoGo => 'Tanışalım';

  @override
  String get commonLater => 'Sonra';

  @override
  String monthName(String month) {
    String _temp0 = intl.Intl.selectLogic(month, {
      'm1': 'Ocak',
      'm2': 'Şubat',
      'm3': 'Mart',
      'm4': 'Nisan',
      'm5': 'Mayıs',
      'm6': 'Haziran',
      'm7': 'Temmuz',
      'm8': 'Ağustos',
      'm9': 'Eylül',
      'm10': 'Ekim',
      'm11': 'Kasım',
      'm12': 'Aralık',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get chatVoiceUnavailable =>
      'Ses şu anda kullanılamıyor — yanıt önünde yazılı';

  @override
  String get chatNewTooltip => 'Yeni bir sohbet başlat';

  @override
  String get chatNewTitle => 'Yeni sohbet başlatılsın mı?';

  @override
  String get chatNewBody =>
      'Şimdiye kadarki sohbet bu telefondan silinir. Zad\'ın senin hakkında öğrendikleri olduğu gibi kalır.';

  @override
  String get chatClear => 'Temizle';

  @override
  String get chatWelcome =>
      'Hoş geldin! Ben Zad, akıllı aile asistanın. Bugün sana nasıl yardımcı olabilirim?\nTarif sor, buzdolabına bak ya da eksikleri alışveriş listesine ekle!';

  @override
  String get chatBusy =>
      'Yapay zeka şu anda biraz yoğun. Birazdan tekrar dene.';

  @override
  String get chatUnexpected => 'Beklenmedik bir sorun oluştu.';

  @override
  String get chatResend => 'Ulaşmadı — tekrar gönder';

  @override
  String get chatUndo => 'Geri al';

  @override
  String get chatUndone => 'Geri alındı';

  @override
  String get chatUndoFailed => 'Geri alınamadı, hiçbir şey değişmedi';

  @override
  String get chatStopVoice => 'Sesi durdur';

  @override
  String get chatListen => 'Yanıtı dinle';

  @override
  String get chatReport => 'Bu yanıtı bildir';

  @override
  String get chatReportTitle => 'Bu yanıtta sorun ne?';

  @override
  String get chatReportOffensive => 'Saldırgan veya uygunsuz';

  @override
  String get chatReportWrong => 'Yanlış veya yanıltıcı';

  @override
  String get chatReportHarmful => 'Zarara yol açabilecek tavsiye';

  @override
  String get chatReportOther => 'Başka bir şey';

  @override
  String get chatReportSent =>
      'Teşekkürler — bildirimin ulaştı, bu yanıtı inceleyeceğiz.';

  @override
  String get chatReportFailed => 'Bildirim gönderilemedi — tekrar dene';

  @override
  String get chatWorldEyebrow => 'Her şeyi sor';

  @override
  String get chatStateThinking => 'Düşünüyor…';

  @override
  String get chatStateListening => 'Dinliyor…';

  @override
  String get chatStateSpeaking => 'Konuşuyor…';

  @override
  String get chatStateEmpty => 'Dinliyorum';

  @override
  String chatStateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mesaj',
      one: '1 mesaj',
    );
    return '$_temp0';
  }

  @override
  String get chatThinking => 'Düşünüyor…';

  @override
  String get chatChecking => 'Kontrol ediliyor…';

  @override
  String get refillBack => 'Hakların geri geldi — mesajını tekrar gönder';

  @override
  String refillDays(int days) {
    return 'Hakların $days gün sonra yenilenir';
  }

  @override
  String get refillHour => 'bir saat';

  @override
  String get refillTwoHours => 'iki saat';

  @override
  String refillFewHours(int h) {
    return '$h saat';
  }

  @override
  String refillManyHours(int h) {
    return '$h saat';
  }

  @override
  String refillMinutes(int m) {
    return '$m dakika';
  }

  @override
  String get refillAnd => ' ve ';

  @override
  String refillIn(String span) {
    return 'Hakların $span sonra yenilenir';
  }

  @override
  String get chatSubscribeFeature => 'Bunu açmak için abone ol';

  @override
  String get chatSubscribeMore => 'Daha çok hak için abone ol';

  @override
  String get chatNotDone => 'Henüz yapılmadı.';

  @override
  String get chatDoIt => 'Yap';

  @override
  String get chatTranscribing => 'Konuşma yazıya çevriliyor…';

  @override
  String get chatHint => 'Zad\'a yaz…';

  @override
  String get chatSend => 'Gönder';

  @override
  String get voiceTooShort =>
      'Çok kısa dokundun — bas, konuşmaya başla, sonra durdur.';

  @override
  String get voiceDenied =>
      'Mikrofon iznine ihtiyacım var. Uygulama ayarlarını açıp kayda izin ver.';

  @override
  String get voiceFailed => 'Konuşmayı yazıya çeviremedim. Tekrar dene.';

  @override
  String get subscribePulseTitle => 'Abone ol, Zad hep yanında olsun';

  @override
  String get subscribePulseBody => 'Reklamsız, daha çok hak ve sınırsız ses.';

  @override
  String get subscribePulseClose => 'Kapat';

  @override
  String get voiceOutToday =>
      'Sesli soru hakkın bitti (her 2 saatte 3) — kendiliğinden geri gelir ya da bir reklam izleyip bir tane daha kazan. Sorunu yaz ya da Zad ile sınırsız konuşmak için abone ol.';

  @override
  String get voiceRecord => 'Ses kaydet';

  @override
  String get commonCancel => 'Vazgeç';

  @override
  String get voiceDone => 'Tamam';

  @override
  String chatEmergency(String trade) {
    return 'Evde acil durum mu? $trade ustan bir dokunuş uzağında.';
  }

  @override
  String get chatTechnicians => 'Ustalarım';

  @override
  String get intChatTitle => 'Zad ile sohbet';

  @override
  String get intChatSubtitle =>
      'Harcamalarını, kilerini ya da aklındaki her şeyi sor';

  @override
  String get intChatHide => 'Sohbeti gizle';

  @override
  String get intChatOpen => 'Sohbeti aç';

  @override
  String get intPromptRecipe => 'Buzdolabından bir tarif öner';

  @override
  String get intPromptSpending => 'Bu ayki harcamalarımı analiz et';

  @override
  String get intPromptShopping => 'Alışverişte neyim eksik?';

  @override
  String get intPromptSave => 'Bu ay nasıl daha çok biriktiririm?';

  @override
  String get intPromptSubs => 'Aboneliklerimi bul';

  @override
  String get intPromptHealthy => 'Hızlı ve sağlıklı bir yemek';

  @override
  String get intChatClear => 'Sohbeti temizle';

  @override
  String get intChatClearBody =>
      'Zad\'ın beyniyle olan sohbetteki tüm mesajlar silinecek. Para verilerin ve kilerin etkilenmez.';

  @override
  String get intChatEmpty => 'Zad\'a her şeyi sor';

  @override
  String get intChatInputHint => 'Zad\'a buzdolabını ya da bütçeni sor...';

  @override
  String get intChatListen => 'Dinle';

  @override
  String intChatMemoryUsed(int count) {
    return 'Zad\'ın senin hakkında hatırladığı $count şeye dayanıyor';
  }

  @override
  String get meshThinking => 'Sinir ağı çalışıyor...';

  @override
  String get meshFinance => 'Para temsilcisi bağlandı';

  @override
  String get meshPantry => 'Mutfak ve kiler temsilcisi bağlandı';

  @override
  String get meshPharmacy => 'Eczane temsilcisi bağlandı';

  @override
  String get meshFamily => 'Aile temsilcisi bağlandı';

  @override
  String get meshDefault => 'Zad\'ın temsilci ağı';

  @override
  String get voiceChipSpending => 'Harcamalarımı analiz et';

  @override
  String get voiceChipMeal => 'Bir yemek öner';

  @override
  String get voiceChipLeft => 'Bütçede ne kaldı?';

  @override
  String get voiceChipCoffee => 'Kahveye 50 harcadım';

  @override
  String get voiceSheetDenied => 'Uygulamaya mikrofon izni ver';

  @override
  String get voiceSheetFailed => 'Sesin tanınırken bir sorun oluştu';

  @override
  String get voiceSheetOutToday =>
      'Sesli soru hakkın bitti — her 2 saatte 3, kendiliğinden geri gelir';

  @override
  String get voiceOutOfAttempts =>
      'Hakkın kalmadı — bir reklam izle, kaydını sana tekrarlatmadan yazıya çevireyim.';

  @override
  String get voiceSheetOutOfAttempts =>
      'Hakkın kalmadı — bir reklam izle, devam edeyim';

  @override
  String get voiceSheetTooShort => 'Net bir şey duyamadım — tekrar dene';

  @override
  String get voiceSheetBrainDown => 'Şu anda Zad\'ın beynine ulaşamadım';

  @override
  String get voiceSpeaking => 'Zad konuşuyor…';

  @override
  String get voiceWriting => 'Söylediklerin yazılıyor…';

  @override
  String get voiceThinking => 'Düşünüyor…';

  @override
  String get voicePreparing => 'Ses hazırlanıyor…';

  @override
  String get voiceTitle => 'Zad sesli asistan';

  @override
  String voiceErrorRetry(String error) {
    return '$error\nMikrofona dokunup tekrar dene';
  }

  @override
  String get voiceInterruptHint =>
      'Zad konuşuyor… sözünü kesmek için istediğin an konuş';

  @override
  String get voiceWorking => 'Zad\'ın beyni düşünüyor ve istediğini yapıyor…';

  @override
  String get voiceListening => 'Zad dinliyor — acele etme';

  @override
  String get voiceTapMic => 'Mikrofona dokun ve Zad ile konuş';

  @override
  String get voiceHoldToTalk => 'Konuşmak için basılı tut';

  @override
  String get voiceReleaseToReply => 'Dinliyorum… yanıt verebilmem için bırak';

  @override
  String get voicePressToInterrupt => 'Sözümü kesmek için bas ve konuş';

  @override
  String get voiceOrPick => 'Ya da hazır bir soru seç:';

  @override
  String budgetSuggest(String amount) {
    return 'Zad, son iki ayın ortalamasına göre bütçeni $amount yapmanı öneriyor';
  }

  @override
  String get commonApply => 'Uygula';

  @override
  String get txFilterAll => 'Tümü';

  @override
  String get txFilterExpenses => 'Giderler';

  @override
  String get txFilterIncome => 'Gelir';

  @override
  String get txFilterBank => 'Banka';

  @override
  String get budgetThisMonth => 'Bu ay';

  @override
  String get budgetNoTransactions => 'Henüz işlem yok.';

  @override
  String get budgetNoTransactionsHint =>
      'Harcamaları otomatik takip için bir işlem ekle ya da bankanı bağla';

  @override
  String get txEdit => 'İşlemi düzenle';

  @override
  String get txDelete => 'İşlemi sil';

  @override
  String get financesTitle => 'Bütçe ve yükümlülükler';

  @override
  String get financesTabMoves => 'Hareketler ve bütçe';

  @override
  String get financesAddTx => 'İşlem';

  @override
  String get financesCategoryBudgets => 'Kategori bütçeleri';

  @override
  String get financesSetCategory => 'Kategori belirle';

  @override
  String get financesNoCategories =>
      'Henüz hiçbir kategori için bütçe belirlemedin. \"Kategori belirle\"ye dokun; Zad her birini ayrı takip etsin.';

  @override
  String get financesAvailable => 'Kullanılabilir';

  @override
  String get financesEditBalance => 'Bakiyeyi düzenle';

  @override
  String get financesNoBudget => 'Henüz bütçeni belirlemedin';

  @override
  String financesRemainingCommitted(String remaining, String committed) {
    return '$remaining kaldı · $committed ayrıldı';
  }

  @override
  String financesNoLimit(String amount) {
    return '$amount — limit yok';
  }

  @override
  String get financesSmartAnalysis => 'Akıllı analiz';

  @override
  String get financesSetCategoryBudget => 'Kategori bütçesi belirle';

  @override
  String financesEditCategoryBudget(String category) {
    return '$category bütçesini düzenle';
  }

  @override
  String get financesCategory => 'Kategori';

  @override
  String get financesMonthlyBudget => 'Aylık bütçe';

  @override
  String get commonSave => 'Kaydet';

  @override
  String financesInsightTitle(String category) {
    return 'Akıllı analiz: $category';
  }

  @override
  String get financesAnalysing => 'Analiz ediliyor...';

  @override
  String get financesInsightEmpty =>
      'Bu kategoriyi analiz etmek için henüz yeterli veri yok.';

  @override
  String financesPredictedNext(String amount) {
    return 'Gelecek ay beklenen: $amount';
  }

  @override
  String get gateTitle => 'Başlamadan önce, bu ay ne kadar paran var?';

  @override
  String get gateBody =>
      'Zad rakam uydurmaz. Her gün \"kullanılabilir\" ve \"kalan\" buradan hesaplanır; istediğin zaman değiştirebilirsin.';

  @override
  String get gateMarket => 'Ülke ve para birimi';

  @override
  String get commonChange => 'Değiştir';

  @override
  String get gateCeiling => 'Bu ayki bakiyen';

  @override
  String get gateStart => 'Başlayalım';

  @override
  String get budgetOver => 'Bütçe aşıldı! Kısmaya çalış';

  @override
  String budgetNear(int pct) {
    return 'Bütçenin %$pct kadarına ulaştın. Dikkatli ol';
  }

  @override
  String budgetFine(int pct) {
    return 'Bütçenin %$pct kadarını harcadın. İyi gidiyorsun';
  }

  @override
  String budgetGreat(int pct) {
    return 'Harika! Yolundasın — yalnızca %$pct harcandı';
  }

  @override
  String get trendUp => 'Yükseliyor';

  @override
  String get trendDown => 'Düşüyor';

  @override
  String get trendFlat => 'Sabit';

  @override
  String eventToday(String title) {
    return 'Bugünkü «$title» için artırıldı';
  }

  @override
  String eventAhead(String title, String when) {
    return '$when olan «$title» için biraz ayırıyorum';
  }

  @override
  String get eventTomorrow => 'yarın';

  @override
  String eventOnDay(String day) {
    return '$day günü';
  }

  @override
  String weekdayName(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'd1': 'Pazartesi',
      'd2': 'Salı',
      'd3': 'Çarşamba',
      'd4': 'Perşembe',
      'd5': 'Cuma',
      'd6': 'Cumartesi',
      'd7': 'Pazar',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get eventOuting => 'bir gezme';

  @override
  String get txNoTitle => 'Açıklama yok';

  @override
  String get txAddExpense => 'Gider ekle';

  @override
  String get txAddIncome => 'Gelir veya maaş ekle';

  @override
  String get txKindExpense => 'Borç (gider)';

  @override
  String get txKindIncome => 'Alacak (maaş)';

  @override
  String get txDescriptionExample => 'Açıklama (ör. maaş, kira)';

  @override
  String get txAmount => 'Tutar';

  @override
  String get txDebit => 'Tutarı düş';

  @override
  String get txCredit => 'Tutarı ekle';

  @override
  String get commonDelete => 'Sil';

  @override
  String txDeleteConfirm(String title) {
    return '\"$title\" silinsin mi?';
  }

  @override
  String get txDescription => 'Açıklama';

  @override
  String get txForPerson => 'Kimin için? (senin ya da tüm ev içinse boş bırak)';

  @override
  String get txForPersonHint => 'Anne, Baba, Yusuf…';

  @override
  String txForPersonTag(String person) {
    return '$person için';
  }

  @override
  String get habitTrialTitle => 'İki haftalık deneme';

  @override
  String get habitTrialTry => 'İki hafta dene';

  @override
  String get habitTrialNo => 'Hayır, teşekkürler';

  @override
  String get habitTrialKeep => 'Devam etsin';

  @override
  String get habitTrialDrop => 'Bırak';

  @override
  String get habitTrialStarted =>
      'Haydi. Deneme bugün başlıyor, iki hafta sürecek; sonra nasıl gittiğini rakamlarla anlatacağım.';

  @override
  String get habitTrialDeclined => 'Tamam, bir süre tekrar önermeyeceğim.';

  @override
  String get habitTrialKept =>
      'Oldu. Devam ediyor — hatırlayıp üzerine kuracağım.';

  @override
  String get habitTrialDropped =>
      'Tamam, bırakıldı. Denediğin için teşekkürler.';

  @override
  String get habitTrialAlready => 'Tamam, yanıtın zaten kaydedilmişti.';

  @override
  String get habitTrialGone => 'Bu deneme artık yok.';

  @override
  String get habitTrialFailed =>
      'Üzgünüm, yanıtını şu anda kaydedemedim — birazdan tekrar dene.';

  @override
  String get learningTitle => 'Öğrendim ki';

  @override
  String get learningRight => 'Doğru';

  @override
  String get learningWrong => 'Doğru değil';

  @override
  String get openOfferSource => 'Teklifi aç';

  @override
  String get learningKept => 'Anladım. Bunu hatırlayacağım.';

  @override
  String get learningCorrected =>
      'Tamam, düzelttiğin için teşekkürler — bir daha söylemeyeceğim.';

  @override
  String get learningAlready => 'Tamam, yanıtın zaten kaydedilmişti.';

  @override
  String get learningGone => 'Bu not artık yok.';

  @override
  String get learningFailed =>
      'Üzgünüm, yanıtını şu anda kaydedemedim — birazdan tekrar dene.';

  @override
  String get txType => 'Tür';

  @override
  String get txExpense => 'Gider';

  @override
  String get txIncome => 'Gelir';

  @override
  String get quickCash => 'Nakit gider';

  @override
  String get quickExpense => 'Hızlı gider';

  @override
  String get quickSubtitle => 'Giderini saniyeler içinde kaydet';

  @override
  String get quickName => 'Ad';

  @override
  String get quickNameHint => 'ör. saç tıraşı, market';

  @override
  String get quickCategory => 'Kategori';

  @override
  String get txScanReceipt => 'Fiş fotoğrafı çek';

  @override
  String get txLog => 'İşlem kaydet';

  @override
  String get txTitle => 'İşlemler';

  @override
  String get txNoneHere => 'Burada işlem yok';

  @override
  String get txTryFilter => 'Başka bir filtre dene.';

  @override
  String get commonEdit => 'Düzenle';

  @override
  String get walletCash => 'Nakit';

  @override
  String get walletCard => 'Kart';

  @override
  String get walletBank => 'Banka';

  @override
  String get txPendingOne => 'Hâlâ burada kayıtlı';

  @override
  String txPendingCount(int count) {
    return '$count tanesi hâlâ burada kayıtlı';
  }

  @override
  String get txLoadFailed => 'İşlemleri yükleyemedim';

  @override
  String get txNonePeriod => 'Bu dönemde işlem yok';

  @override
  String get txPullToRetry => 'Tekrar denemek için ekranı aşağı çek.';

  @override
  String get txNoneHint =>
      'Bir gider kaydettiğin ya da bir banka mesajı geldiği an burada göreceksin.';

  @override
  String get dateDayHeader => 'd MMMM EEEE';

  @override
  String get cycleYearly => 'Yıllık';

  @override
  String get cycleWeekly => 'Haftalık';

  @override
  String get cycleMonthly => 'Aylık';

  @override
  String get subsTabAll => 'Tümü';

  @override
  String get subsTabSubs => 'Abonelikler';

  @override
  String get subsTabBills => 'Faturalar';

  @override
  String get subsTabInstalments => 'Taksitler';

  @override
  String get subsTabLoans => 'Krediler';

  @override
  String get subsNone => 'Abonelik yok';

  @override
  String get subsNoneInTab => 'Bu kategoride bir şey yok';

  @override
  String get subsActive => 'Aktif';

  @override
  String get subsMonthlyTotal => 'Aylık abonelik toplamı';

  @override
  String get subsActiveCount => 'Aktif abonelikler';

  @override
  String subsDetected(int count) {
    return '$count tane otomatik bulundu';
  }

  @override
  String get subsClearAll => 'Tümünü temizle';

  @override
  String get subsBnpl => 'Şimdi al, sonra öde';

  @override
  String get subsLoans => 'Taksitler, krediler ve kira';

  @override
  String subsPaid(String title) {
    return '$title ödemesi kaydedildi ve tarih gelecek aya alındı';
  }

  @override
  String get subsFixed => 'Sabit yükümlülükler';

  @override
  String get subsTitle => 'Abonelikler ve faturalar';

  @override
  String get subsWorldNone => 'Henüz abonelik yok';

  @override
  String subsWorldTotal(String amount) {
    return 'Ayda $amount';
  }

  @override
  String subsWorldNextToday(String amount, String title) {
    return 'Ayda $amount · $title bugün yenileniyor';
  }

  @override
  String subsWorldNext(String amount, String title, int days) {
    return 'Ayda $amount · $title $days gün sonra';
  }

  @override
  String get subsEmptyHint =>
      'Ekle\'ye dokun; Zad sıradaki yenilemeyi takip etsin.';

  @override
  String subsBnplTag(String name) {
    return 'Şimdi al sonra öde · $name';
  }

  @override
  String get subsRenewsToday => 'Bugün yenileniyor';

  @override
  String subsExpiredAgo(int days) {
    return '$days gün önce bitti';
  }

  @override
  String subsRenewsIn(int days) {
    return '$days gün sonra yenileniyor';
  }

  @override
  String subsPerYear(String amount) {
    return '≈ yılda $amount';
  }

  @override
  String get subsPaidMark => 'Ödendi';

  @override
  String get subsToggleAuto => 'Otomatik ödemeyi aç veya kapat';

  @override
  String get subsDisable => 'Devre dışı bırak';

  @override
  String get subsEnable => 'Etkinleştir';

  @override
  String get subsAdd => 'Yeni abonelik ekle';

  @override
  String get subsEdit => 'Aboneliği düzenle';

  @override
  String get commonConfirm => 'Onayla';

  @override
  String get subsSuggested => 'Önerilen hizmetler ve abonelikler:';

  @override
  String get subsKind => 'Yükümlülük türü:';

  @override
  String get subsKindSub => 'Aylık abonelik';

  @override
  String get subsKindInstalment => 'Taksit';

  @override
  String get subsKindBill => 'Fatura';

  @override
  String get subsKindRent => 'Yükümlülük';

  @override
  String get subsTotalAmount => 'Toplam tutar';

  @override
  String get subsRemaining => 'Kalan taksit';

  @override
  String get subsNameHint => 'Abonelik adı (ör. Netflix)';

  @override
  String subsAmount(String symbol) {
    return 'Tutar ($symbol)';
  }

  @override
  String get subsProvider => 'Sağlayıcı';

  @override
  String get subsRenewalDate => 'Yenileme tarihi (YYYY-AA-GG)';

  @override
  String get commonPickDate => 'Tarih seç';

  @override
  String get subsCycle => 'Faturalama dönemi';

  @override
  String subsSuggestedCategory(String category) {
    return 'Önerilen kategori: $category';
  }

  @override
  String get oblKindRent => 'Kira';

  @override
  String get oblKindInstallment => 'Taksit';

  @override
  String get oblKindDebt => 'Borç';

  @override
  String get oblKindTuition => 'Okul ücreti';

  @override
  String get oblKindUtility => 'Fatura (elektrik, su vb.)';

  @override
  String get oblKindOther => 'Diğer';

  @override
  String get recurMonthly => 'Aylık';

  @override
  String get recurQuarterly => 'Üç aylık';

  @override
  String get recurYearly => 'Yıllık';

  @override
  String get recurOnce => 'Bir kez';

  @override
  String get oblStatusPaid => 'Ödendi';

  @override
  String get oblStatusPending => 'Ödenecek';

  @override
  String get oblStatusScheduled => 'Planlandı';

  @override
  String oblInDays(int days) {
    return '$days gün sonra';
  }

  @override
  String get oblTotal => 'Toplam yükümlülük';

  @override
  String get oblAdd => 'Yükümlülük ekle';

  @override
  String get oblNone => 'Yükümlülük yok';

  @override
  String get oblNoneHint =>
      'Sabit taksitler ve faturalar kaydedildikçe burada görünür';

  @override
  String oblDeleteConfirm(String title) {
    return '«$title» yükümlülüklerinden kaldırılsın mı?';
  }

  @override
  String get oblAddNew => 'Yeni yükümlülük ekle';

  @override
  String get oblEdit => 'Yükümlülüğü düzenle';

  @override
  String get oblNameHint => 'Yükümlülük adı (kira, elektrik...)';

  @override
  String oblAmountIn(String currency) {
    return 'Tutar ($currency)';
  }

  @override
  String get oblDueDay => 'Aylık son ödeme günü (1-31)';

  @override
  String get oblDayRange => '1 ile 31 arasında';

  @override
  String get oblRecurrence => 'Tekrar';

  @override
  String get debtSaveFailed => 'Kaydedilmedi — bağlantını kontrol et.';

  @override
  String debtPaymentOn(String name) {
    return '$name için bir ödeme';
  }

  @override
  String debtRemaining(String amount) {
    return 'Kalan: $amount';
  }

  @override
  String get debtPaidAmount => 'Ödenen tutar';

  @override
  String get debtDelete => 'Borcu sil';

  @override
  String debtDeleteConfirm(String name) {
    return '«$name» borçlarından kaldırılsın mı?';
  }

  @override
  String get debtPlanner => 'Borç ödeme planlayıcı';

  @override
  String get debtAdd => 'Borç ekle';

  @override
  String get debtPickStrategy => 'Sana uyan ödeme stratejisini seç';

  @override
  String get debtNone => 'Kayıtlı borç yok';

  @override
  String get debtNoneHint =>
      'Borçlarını ekle, ödemeyi planlamana yardım edelim';

  @override
  String get debtSnowball => 'Kartopu (önce en küçüğü)';

  @override
  String get debtAvalanche => 'Çığ (önce en yüksek faizli)';

  @override
  String debtMonths(int months) {
    return '$months ay';
  }

  @override
  String get debtLogPayment => 'Ödeme kaydet';

  @override
  String debtMonthsToPayoff(int months) {
    return 'Tamamını ödemek $months ay';
  }

  @override
  String debtTotalInterest(String amount) {
    return 'Toplam faiz: $amount';
  }

  @override
  String get debtAnalysing => 'Zad analiz ediyor...';

  @override
  String get debtExplain => 'Yapay zeka ile açıkla';

  @override
  String get debtName => 'Borcun adı';

  @override
  String get debtLeft => 'Kalan tutar';

  @override
  String get debtRate => 'Yıllık faiz oranı %';

  @override
  String get debtMinimum => 'Aylık asgari ödeme';

  @override
  String dealDiscount(String pct) {
    return '%$pct indirim';
  }

  @override
  String dealAt(String price, String store) {
    return '$store: $price';
  }

  @override
  String dealCached(String when) {
    return 'Arama şu an yoğun — bunlar bulduğumuz son fırsatlar$when';
  }

  @override
  String get dealTitle => 'Eksiklerin için fırsatlar';

  @override
  String get dealLive => 'Canlı arama sonucu';

  @override
  String get dealSubtitle => 'Eksiğin olan ürünlerde gerçek fırsatlar';

  @override
  String get dealTapRefresh => 'Sonuçları internetten yenilemek için dokun';

  @override
  String get dealSearching => 'İnternette aranıyor...';

  @override
  String get dealFailed =>
      'Şu anda arama yapılamadı — birazdan yenilemeyi dene';

  @override
  String get dealFailedHint =>
      'Arama hizmeti yoğun. Birazdan tekrar yenileye dokun; sürerse bağlantını kontrol et.';

  @override
  String get dealNone => 'Şu anda belirli bir sonuç yok';

  @override
  String get dealRefresh => 'İnternetten yenile';

  @override
  String get goalTitle => 'Evinin şu anki en önemli hedefi ne?';

  @override
  String get goalBody =>
      'Birini seç — Zad 3 ay boyunca her hafta seninle takip eder; istediğin zaman iptal edebilirsin.';

  @override
  String get goalSave => 'Her ay bir miktar biriktirmek';

  @override
  String get goalSaveHint =>
      'Miktarı belirle; ulaşman için Zad harcamanı izler';

  @override
  String get goalMonthly => 'Aylık miktar';

  @override
  String get goalBudget => 'Ayın bütçesinde kalmak';

  @override
  String get goalBudgetHint => 'Harcama bütçeyi aşmadan Zad seni uyarır';

  @override
  String get goalDebts => 'Borçlarımı ödemek';

  @override
  String get goalDebtsHint =>
      'Zad kalanı ve sıradaki taksiti seninle takip eder';

  @override
  String get goalWaste => 'Daha az yiyecek israfı';

  @override
  String get goalWasteHint => 'Zad ürünleri bozulmadan hatırlatır';

  @override
  String get goalOwn => 'Kendi sözlerimle başka bir hedef';

  @override
  String get goalOwnHint => 'Nasıl söylüyorsan öyle yaz';

  @override
  String get goalWrite => 'Hedefini yaz';

  @override
  String get goalTooMany =>
      'Devam eden 5 hedefin var — önce birini bitir ya da iptal et';

  @override
  String get goalSaveFailed => 'Hedefi kaydedemedim — tekrar dene';

  @override
  String get goalStart => 'Hedefi başlat';

  @override
  String get heldTitle => 'Neyi neden beklettim';

  @override
  String get heldNone =>
      'Bu hafta bir şey bekletilmedi — söylemeye değer her şey söylendi.';

  @override
  String get heldFailed => 'Şu anda beklettiklerimi okuyamıyorum.';

  @override
  String get heldLoading => 'Okunuyor…';

  @override
  String get heldAskHint =>
      'Ayrıntılar için sohbette «bana neyi söylemedin?» diye sorabilirsin.';

  @override
  String heldTimes(int count) {
    return '$count kez';
  }

  @override
  String get heldActionDropped => 'gönderilmedi';

  @override
  String get heldActionWaiting => 'hâlâ bekliyor';

  @override
  String get heldActionPostponed => 'sonra gönderildi';

  @override
  String get heldReasonMuted => 'bu türü bir süre durdurmamı istemiştin';

  @override
  String get heldReasonLearnedQuiet =>
      'bu türe nadiren karşılık verdiğini fark ettim, o yüzden daha az gönderiyorum';

  @override
  String get heldReasonQuietHours => 'uyku saatindi';

  @override
  String get heldReasonReplyHour => 'genelde yanıt verdiğin saati bekledim';

  @override
  String get heldReasonPacing => 'sana yeni bir şey ulaşmıştı';

  @override
  String get heldReasonDailyCap => 'günlük mesaj hakkı dolmuştu';

  @override
  String get heldReasonBusyDay => 'günün randevularla doluydu';

  @override
  String get heldReasonCircumstance => 'sana biraz alan bırakıyordum';

  @override
  String get heldReasonDuplicate => 'biraz önce söylemiştim';

  @override
  String get heldReasonExpired => 'uygun an gelmeden güncelliğini yitirdi';

  @override
  String get heldReasonNotRelevant =>
      'artık önemi kalmadı (yapıldı ya da değişti)';

  @override
  String get heldReasonNothingNew => 'söyleyecek yeni bir şey yoktu';

  @override
  String get heldReasonOther => 'başka bir neden';

  @override
  String get heldKindGoodNight => 'İyi geceler';

  @override
  String get heldKindCloseDay => '«Gününü kapat»';

  @override
  String get heldKindMorning => 'Günaydın';

  @override
  String get heldKindWeeklyStory => 'Haftanın para hikayesi';

  @override
  String get heldKindNewcomer => 'Tanışma sorusu';

  @override
  String get heldKindSalary => '«Bu maaş mı?»';

  @override
  String get heldKindVoice => 'Sesli mesaj';

  @override
  String get heldKindDigest => 'Ev özeti';

  @override
  String get heldKindForecast => 'Haftalık harcama tahmini';

  @override
  String get heldKindSpendingAhead => 'Bütçenin önünde giden harcama';

  @override
  String get heldKindBill => 'Fatura hatırlatması';

  @override
  String get heldKindWarranty => 'Bitmek üzere olan garanti';

  @override
  String get heldKindGoal => 'Hedef takibin';

  @override
  String get heldKindHabit => 'Tekrarlayan bir alışkanlık';

  @override
  String get heldKindShortage => 'Yakında bitecekler';

  @override
  String get heldKindRestock => 'Temel bir ürün bitti';

  @override
  String get heldKindPet => 'Yol arkadaşının çağrısı';

  @override
  String get heldKindNote => 'Zad\'dan bir not';

  @override
  String get exampleCityEg => 'ör. İstanbul, Ankara';

  @override
  String get exampleCitySa => 'ör. Riyad, Cidde';

  @override
  String get exampleCityOther => 'ör. şehrin';

  @override
  String get exampleStoreEg => 'ör. Carrefour, Spinneys';

  @override
  String get exampleStoreSa => 'ör. Panda, Othaim';

  @override
  String get exampleStoreOther => 'ör. marketin adı';

  @override
  String get walletBankEg => 'Cüzdan / InstaPay';

  @override
  String get walletBankSa => 'Cüzdan / STC Pay';

  @override
  String get walletBankOther => 'Cüzdan / havale';

  @override
  String get keepAliveAllow => 'Zad çalışmaya devam etsin';

  @override
  String get diagTitle => 'Otomasyon kontrolü';

  @override
  String get diagMenuSubtitle =>
      'Banka bildirimleri ve Zad\'ın mesajları — tam olarak nerede takılıyorlar';

  @override
  String get diagRefresh => 'Yenile';

  @override
  String get diagBankTitle => 'Banka bildirimlerinden sunucuya ulaşanlar';

  @override
  String get diagBankNote =>
      'Son 14 gün: telefonun gönderdiği her bildirim, Zad\'ın onunla ne yaptığı ve nedeni.';

  @override
  String get diagReadFailedTitle => 'Sunucudan okunamadı';

  @override
  String get diagReadFailedBody =>
      'Bağlantını kontrol et ve yenilemek için aşağı çek.';

  @override
  String get diagBankEmptyTitle => 'Sunucuya hiç bildirim ulaşmadı';

  @override
  String get diagBankEmptyBody =>
      'Son zamanlarda kartla ödeme yaptıysan kopukluk telefonda — yukarıdaki bölüme bak.';

  @override
  String get diagNotification => 'Bildirim';

  @override
  String get diagBankNoAccess =>
      'İlk adımda takıldı: bildirim erişimi kapalı. Yukarıdaki bölümden aç.';

  @override
  String get diagBankNotBound =>
      'Erişim açık ama okuma hizmeti hiç bağlanmadı. Erişimi kapatıp tekrar aç.';

  @override
  String get diagBankSilent =>
      'Okuma hizmeti iki gündür bir şey görmedi — Android durdurdu. Erişimi kapatıp aç ve Zad\'ı pil tasarrufundan çıkar.';

  @override
  String get diagBankStuck =>
      'Bazı bildirimler telefonda okundu ama henüz gönderilmedi. Çevrimiçi ol ve Zad\'ı bir dakika açık tut.';

  @override
  String get diagBankNothing =>
      'Telefon çalışıyor ama sunucuya banka bildirimi ulaşmadı. Kartla ödediysen bankan takip etmediğimiz bir uygulamadan gönderiyor — adını bize söyle.';

  @override
  String get diagBankSetAside =>
      'Bildirimler sunucuya ulaştı ama hepsi bir kenara ayrıldı — nedeni her birinin altında yazıyor.';

  @override
  String get diagBankWaiting =>
      'Bazı işlemler seni bekliyor. Kaydedilmeleri için bildirimden ya da ana ekrandan onayla.';

  @override
  String get diagBankOk => 'Çalışıyor: bildirimler geliyor ve kaydediliyor.';

  @override
  String get diagProTitle => 'Zad\'ın başlattığı mesajlar';

  @override
  String get diagProNote =>
      'Günaydın, dozlar, randevular, «gününü kapat» — ulaşıp ulaşmadıkları ve nedeni.';

  @override
  String get diagTelegram => 'Telegram';

  @override
  String get diagPush => 'Uygulama bildirimleri';

  @override
  String get diagUnknown => 'Bilinmiyor';

  @override
  String get diagLinked => 'Bağlı';

  @override
  String get diagNotLinked => 'Bağlı değil';

  @override
  String get diagPushOff =>
      'Bu telefon Zad\'ın bildirimleri için kayıtlı değil';

  @override
  String get diagProEmptyTitle => 'Zad son 14 günde hiç mesaj başlatmadı';

  @override
  String get diagProEmptyBody =>
      'Sana ulaşmanın bir yolu varsa ilk günaydın ertesi sabah gelir.';

  @override
  String get diagProNoChannel =>
      'Zad\'ın sana ulaşma yolu yok: Telegram bağlı değil ve bu telefon bildirimlere kayıtlı değil. Ayarlardan Telegram\'ı bağla ya da uygulamayı açıp bildirimlere izin ver.';

  @override
  String get diagProNothing =>
      'Sunucu 14 günde hiçbir şey göndermedi. Bu normal değil — bunun ekran görüntüsünü bize gönder.';

  @override
  String get diagProFailing =>
      'Mesajların çoğu başarısız oldu — nedeni her birinin altında yazıyor.';

  @override
  String get diagProOk => 'Çalışıyor: Zad mesaj başlatıyor ve sana ulaşıyor.';

  @override
  String get diagMomentMorning => 'Günaydın';

  @override
  String get diagMomentNight => 'İyi geceler';

  @override
  String get diagMomentCloseDay => 'Gününü kapat';

  @override
  String get diagMomentDoseDue => 'Doz zamanı';

  @override
  String get diagMomentDoseMissed => 'Kaçırılan doz';

  @override
  String get diagMomentDoseNudge => 'Doz hatırlatması';

  @override
  String get diagMomentAppointment => 'Yaklaşan randevu';

  @override
  String get diagMomentWeekly => 'Haftalık özet';

  @override
  String get diagMomentMonthly => 'Aylık hikaye';

  @override
  String get diagIngestRecorded => 'Gider olarak kaydedildi';

  @override
  String get diagIngestWaiting => 'Onayını bekliyor';

  @override
  String get diagIngestPromo => 'Para hareketi değil, reklam sayıldı';

  @override
  String get diagIngestOtp => 'Doğrulama kodu veya güvenlik uyarısı';

  @override
  String get diagIngestOrder => 'Sipariş veya teslimat durumu';

  @override
  String get diagIngestPersonal => 'Kişisel mesaj';

  @override
  String get diagIngestNonFinancial => 'Parayla ilgili değil';

  @override
  String get diagIngestUnavailable =>
      'Beyin yanıt vermedi ve gönderen bilinmiyor';

  @override
  String get diagIngestInfo => 'Bilgi mesajı (bakiye veya uyarı)';

  @override
  String get diagIngestFailedTxn => 'Başarısız veya beklemedeki işlem';

  @override
  String get diagIngestMerged =>
      'Aynı işlem başka yerden de geldi ve birleştirildi';

  @override
  String get diagIngestServerError => 'Sunucu hatası — tekrar denenecek';

  @override
  String get diagIngestReviewing => 'Ulaştı, hâlâ inceleniyor';

  @override
  String get diagMomentNoChannel =>
      'Ulaşma yolu yok: Telegram ve uygulama bildirimi yok';

  @override
  String get diagMomentSkipped =>
      'Ertelendi veya bırakıldı (sessiz saatler veya günlük sınır)';

  @override
  String get diagMomentSent => 'Teslim edildi';

  @override
  String get diagMomentPending => 'Zamanını bekliyor';

  @override
  String diagPushOn(int count) {
    return 'Bu telefon kayıtlı ($count)';
  }

  @override
  String diagIngestKind(String kind) {
    return '$kind olarak sınıflandırıldı';
  }

  @override
  String get introTagline => 'Huzurlu bir ev için akıllı özen';

  @override
  String get introPantryTitle => 'Kilerin';

  @override
  String get introPantryBody => 'Mutfağındaki ve evindeki her şeyi takip et';

  @override
  String get introFamilyTitle => 'Tüm aile';

  @override
  String get introFamilyBody => 'Bütçeyi ve ev işlerini ailenle paylaş';

  @override
  String get introAssistantTitle => 'Akıllı bir asistan';

  @override
  String get introAssistantBody =>
      'Neye ihtiyacın olduğunu gören ve senden öğrenen yapay zeka';

  @override
  String get introBudgetTitle => 'Daha akıllı bir bütçe';

  @override
  String get introBudgetBody =>
      'Paranın nereye gittiğini gör ve daha çok biriktir';

  @override
  String get introNext => 'İleri';

  @override
  String get introStart => 'Zad ile başla';

  @override
  String get introSkip => 'Atla';

  @override
  String get introSignUp => 'Hesabın yok mu? Oluştur';

  @override
  String get introLogoLabel => 'Zad logosu';

  @override
  String get appointmentGuardTitle => 'Kaydetmeden önce:';

  @override
  String get appointmentGuardAsk =>
      'Böyle mi kaydedelim, yoksa saati değiştirelim mi?';

  @override
  String get appointmentGuardKeep => 'Yine de kaydet';

  @override
  String get qtyLeftLittle => 'Az kaldı';

  @override
  String get qtyLeftHalf => 'Yaklaşık yarısı kaldı';

  @override
  String get qtyLeftMost => 'Çoğu duruyor';

  @override
  String get scanLineToPharmacy => 'Eczaneye';

  @override
  String get scanPantryWithMedicines =>
      'Elindekiler artar, alışveriş listesindekiler düşer, ilaçlar da eczaneye gider.';

  @override
  String scanBankQuestion(String amount, String merchant) {
    return 'Banka $merchant için $amount tutarını zaten kaydetti. Bu fiş aynı ödeme mi?';
  }

  @override
  String get scanBankSame => 'Aynı ödeme (ikinci kez düşülmez)';

  @override
  String get scanBankCash => 'Nakit ödedim';

  @override
  String get scanBankOther => 'Başka bir şey (ikisini de kaydet)';

  @override
  String get scanBankCashHint =>
      'O banka kaydı nakit çekim sayılır ve bu fiş nakdinden düşülür.';

  @override
  String scanDeductQuestion(String amount) {
    return '$amount bakiyeden düşülüp fiş kaydedilsin mi, yoksa hiçbir şey düşülmeden yalnızca ürünler kilere/kayda mı eklensin?';
  }

  @override
  String get scanDeductYes => 'Stok + gider';

  @override
  String get scanDeductLinesOnly => 'Yalnızca stok';

  @override
  String get dealsTabNearby => 'Yakındaki dükkanlar';

  @override
  String get dealsFailedTitle => 'Fırsatlar yüklenemedi';

  @override
  String get dealsFailedBody =>
      'Bağlantını kontrol et ve tekrar denemek için aşağı çek.';

  @override
  String get dealsCodesHeader => 'İndirim kodları';

  @override
  String get dealsStoresHeader => 'Mağaza fırsatları';

  @override
  String get dealsFootnote =>
      'Fırsatlar kaynaklarından tarihleriyle gelir — bir fırsat bitmiş olabilir. Amazon düğmesi ülkenin mağazasında arama açar ve Zad bundan küçük bir komisyon kazanır.';

  @override
  String get dealsOnAmazon => 'Amazon\'da';

  @override
  String dealsCopied(String code) {
    return '$code kopyalandı';
  }

  @override
  String dealsCodeTitle(String store, String off) {
    return '$store — $off indirim';
  }

  @override
  String dealsPercent(String n) {
    return '%$n';
  }

  @override
  String dealsPrice(String store, String price, String currency) {
    return '$store · $price $currency';
  }

  @override
  String dealsWasPrice(String price) {
    return '$price yerine';
  }

  @override
  String dealsMinOrder(String amount) {
    return '$amount ve üzeri siparişlerde';
  }

  @override
  String dealsUntil(String date) {
    return '$date tarihine kadar';
  }

  @override
  String get dealsSourceVideo => 'Mağazanın videosu';

  @override
  String get dealsSourcePost => 'Mağazanın paylaşımı';

  @override
  String get dealsSourcePage => 'Mağazanın sayfası';

  @override
  String get dealsSourceFlyer => 'Mağazanın broşürü';

  @override
  String get dealsSourceReceipts => 'Yakınındaki evlerin fişleri';

  @override
  String get dealsSourcePartner => 'Ortak bağlantısı';

  @override
  String get dealsSourceOther => 'Kaynak';

  @override
  String get homeDealsTitle => 'Bitenlerin için fırsatlar';

  @override
  String get recipesWeekGroup => 'Bu haftanın planı';

  @override
  String get recipesWeekAction => 'Haftalık plan';

  @override
  String get recipesAddToPantry => 'Kilere ekle';

  @override
  String recipesWeekDay(int day) {
    return '$day. gün';
  }

  @override
  String get recipesChefSecret => 'Şefin sırrı';

  @override
  String get recipesOnDeal => 'Şu anda indirimde';

  @override
  String recipesFromCreator(String handle) {
    return '@$handle adlı kişinin videosundan';
  }

  @override
  String get recipesTrendingGroup => 'Şu an gündemde';

  @override
  String chefWorldState(int total, int ready) {
    String _temp0 = intl.Intl.pluralLogic(
      total,
      locale: localeName,
      other: '$total tarif',
      one: '1 tarif',
    );
    return '$_temp0 · $ready tanesi tam';
  }

  @override
  String get chefStateEmpty => 'Kiler boş — yiyecek ekle, öneride bulunayım';

  @override
  String get chefStateReady => 'Kilerinden bir yemek önermeye hazır';

  @override
  String get chefStateThinking => 'Kilerinden bir yemek düşünülüyor…';

  @override
  String get chefError => 'Şef Zad\'a ulaşamadım. Birazdan tekrar dene.';

  @override
  String get chefStale =>
      'Son önerilerden bu yana kilerin değişti — istersen yenilerini iste.';

  @override
  String get chefReadyTitle => 'Şef Zad hazır';

  @override
  String get chefReadyBody =>
      '\"Kilerimden tarifler\"e dokun; Şef Zad elindekilerden ne pişirebileceğini ve yalnızca azıcık eksiği olanları söylesin.';

  @override
  String get chefEmptyTitle => 'Kiler boş';

  @override
  String get chefEmptyBody =>
      'Elindekileri kilere ekle, Şef Zad onlardan yemek önersin.';

  @override
  String get chefAskCta => 'Kilerimden tarifler';

  @override
  String get chefAsking => 'Şef Zad düşünüyor…';

  @override
  String get chefAskAgain => 'Yeni öneriler';

  @override
  String get chefGroupPantry => 'Kilerinden';

  @override
  String get chefGroupMore => 'Diğer yemekler';

  @override
  String get chefComplete => 'Tam';

  @override
  String chefMissingCount(int count) {
    return '$count eksik';
  }

  @override
  String chefMinutes(int count) {
    return '$count dk';
  }

  @override
  String get chefHaveHeading => 'Elinde var';

  @override
  String get chefMissingHeading => 'Eksik';

  @override
  String get chefMethodHeading => 'Yapılışı';

  @override
  String get chefStepByStep => 'Tam tarif, adım adım';

  @override
  String chefAddMissing(int count) {
    return 'Eksikleri alışveriş listesine ekle ($count)';
  }

  @override
  String get chefAddedOne => 'Alışveriş listesine 1 ürün eklendi.';

  @override
  String chefAddedMany(int count) {
    return 'Alışveriş listesine $count ürün eklendi.';
  }

  @override
  String get chefNothingToAdd =>
      'Eksiklerin hepsi zaten listede ya da kilerde.';

  @override
  String get chefRatePrompt => 'Beğendin mi? Şef Zad hatırlar.';

  @override
  String get chefLike => 'Beğendim';

  @override
  String get chefDislike => 'Bana göre değil';

  @override
  String get chefDetailIngredients => 'Malzemeler';

  @override
  String get chefDetailSteps => 'Yapılışı';

  @override
  String get chefDetailAddToShopping => 'Eksikleri listeye ekle';

  @override
  String get chefDetailClose => 'Kapat';

  @override
  String get chefDetailRetry => 'Tekrar dene';

  @override
  String get chefDetailLoading => 'Şef Zad tarifi hazırlıyor…';

  @override
  String get chefDetailEmpty => 'Şef Zad bu tarifi göndermedi — tekrar dene';

  @override
  String get chefDetailSlow => 'Şef Zad yanıt vermekte gecikiyor — tekrar dene';

  @override
  String get chefDetailFailed => 'Üzgünüm, tarif yüklenirken bir sorun oluştu';

  @override
  String get chefHomeTitle => 'Şef Zad (akıllı öneriler)';

  @override
  String get chefHomeAllDepleted =>
      'Kilerin tamamen tükendi — eksikleri alışveriş listesine koy, yemek önereyim.';

  @override
  String get chefHomePantryEmpty =>
      'Şef Zad günün yemeğini önerebilsin diye kilerine ürün ekle.';

  @override
  String get chefHomeComplete => 'Kilerindekilerle tam';

  @override
  String chefHomeMinutes(int count) {
    return '$count dk';
  }

  @override
  String chefHomeMissingList(String items) {
    return 'Eksik: $items';
  }

  @override
  String get chefHomeAddMissing => 'Alışveriş listesine ekle';

  @override
  String get chefHomeTapSteps => 'Adımlar için dokun';

  @override
  String get homeDealsSeeAll => 'Tüm fırsatlar';

  @override
  String get homeDealsSearching =>
      'Mağazalarında fırsat aranıyor — bulduklarımızı görmek için dokun';

  @override
  String get sheinShop => 'SHEIN\'den al';

  @override
  String get sheinDisclosure =>
      'Bu bağlantılardan yapılan alışverişlerden Zad, sana ek maliyet olmadan SHEIN\'den komisyon kazanır.';

  @override
  String get homeNearbyTitle => 'Yakınındaki dükkanlar';

  @override
  String get homeNearbySeeAll => 'Mekanlarım';

  @override
  String get homeNearbyFind =>
      'Yakınındaki marketleri ve eczaneleri gör — konumunu ayarlamak için dokun';

  @override
  String get homeDealsOrderOnAmazon =>
      'Amazon\'dan sipariş et — hızlı teslimat';

  @override
  String get amazonAssociatesDisclosure =>
      'Amazon Associate olarak Zad, uygun alışverişlerden gelir elde eder — sana ek bir maliyeti yoktur.';

  @override
  String get homeDealsWhyNeed => 'Sende bitti';

  @override
  String get homeDealsWhyFavorite => 'Senin mağazan';

  @override
  String get homeDealsWhyFire => 'Büyük indirim';

  @override
  String get homeDealsWhyWant => 'Sormuştun';

  @override
  String get homeDealsWhySeason => 'Sezondan önce';

  @override
  String get homeDealsWhyTop => 'En yüksek indirim';

  @override
  String homeDealsCode(String code) {
    return 'Kod: $code';
  }

  @override
  String get bankTestLifeEvent => 'Bir randevu veya etkinlik';

  @override
  String get outOfAttemptsTitle => 'Hakkın kalmadı';

  @override
  String get lowAttemptsTitle => 'Hakkın bitmek üzere';

  @override
  String get outOfAttemptsBody =>
      '5 mesaj için bir reklam izle ya da abone ol.';

  @override
  String get outOfAttemptsPlans => 'Planlara bak';

  @override
  String get patternTitle => 'Alışveriş düzenin';

  @override
  String get patternMenuSubtitle =>
      'Mağazaların, ne zaman alışveriş yaptığın ve her ürünün döngüsü';

  @override
  String get patternLearningTitle => 'Hâlâ öğreniyor';

  @override
  String get patternLearningMessage =>
      'Zad düzenini her gece fişlerinden ve harcamalarından çıkarır. Bir fiş tara ya da bir alışveriş kaydet, yarın tekrar bak.';

  @override
  String get patternReadFailed =>
      'Düzenin şu anda okunamadı. Tekrar denemek için aşağı çek.';

  @override
  String get patternWeekly => 'Haftalık ortalama harcaman';

  @override
  String get patternStores => 'Mağazaların';

  @override
  String patternStoreLine(String visits, String share) {
    return '$visits ziyaret · mağaza harcamanın %$share kadarı';
  }

  @override
  String get patternWhen => 'Ne zaman alışveriş yapıyorsun';

  @override
  String patternWhenLine(String day, String part) {
    return 'Genellikle $day günü, $part';
  }

  @override
  String patternEvery(String days) {
    return 'Yaklaşık $days günde bir alışveriş';
  }

  @override
  String get patternWhenUnknown =>
      'Ne zaman alışveriş yaptığını bilmem için en az 4 alışveriş gerekiyor';

  @override
  String get patternPartMorning => 'sabah';

  @override
  String get patternPartNoon => 'öğlen';

  @override
  String get patternPartEvening => 'akşam';

  @override
  String get patternPartNight => 'gece';

  @override
  String get patternItems => 'Her ürünün döngüsü';

  @override
  String get patternItemsHint =>
      'Ne sıklıkla aldığını Zad\'a söylemek için bir ürüne dokun';

  @override
  String patternItemEvery(String days) {
    return '$days günde bir';
  }

  @override
  String get patternSourceCustomer => 'Sen belirledin';

  @override
  String get patternSourceLearned => 'Alışverişlerinden';

  @override
  String get patternSourceEstimate => 'İlk tahmin';

  @override
  String get patternDueNow => 'Alma zamanı';

  @override
  String patternDueIn(String days) {
    return 'Sıradaki alım $days gün sonra';
  }

  @override
  String patternEditTitle(String item) {
    return '$item ürününü ne sıklıkla alıyorsun?';
  }

  @override
  String get patternEditField => 'Gün';

  @override
  String get patternEditInvalid => '1 ile 365 arasında bir sayı gir';

  @override
  String get patternEditSave => 'Kaydet';

  @override
  String get patternEditReset => 'Zad karar versin';

  @override
  String get patternEditNotInPantry => 'Bu ürün şu anda kilerinde değil';

  @override
  String patternEditSaved(String item) {
    return 'Kaydedildi — Zad $item için buna göre plan yapacak';
  }

  @override
  String get homeBankOffBanner =>
      'Banka mesajlarını okuma durdu. Bakiyen ve harcamaların kendiliğinden güncellensin diye tekrar açmak için buraya dokun.';

  @override
  String get homeBankStalledHint =>
      'Zaten açıksa: açılan ekranda kapatıp tekrar aç.';

  @override
  String get homeLocationOffBanner =>
      'Konumun kapalı. Zad market fırsatlarını ve yakındaki dükkanları eşleştirip işini düzgün yapabilsin diye aç.';

  @override
  String get homeLocationLater => 'Şimdi değil';

  @override
  String get channelCardTitle => 'Zad\'ın sana ulaşma yolu yok';

  @override
  String get channelCardBody =>
      'Bildirimler kapalı ve Telegram bağlı değil; ilaç saatleri, faturalar ve bütçe uyarıları sana ulaşmaz. İkisinden biri yeterli.';

  @override
  String get channelCardNotifications => 'Bildirimleri aç';

  @override
  String get channelCardTelegram => 'Telegram\'ı bağla';

  @override
  String get briefWhy => 'Neden?';

  @override
  String briefWhyDose(String name, String time) {
    return '$name programından: $time dozu, henüz bir şey kaydedilmedi.';
  }

  @override
  String briefWhyMissed(String count) {
    return 'Bugün saati geçmiş ve kaydı olmayan doz sayısı: $count.';
  }

  @override
  String get briefWhyOverspent =>
      'Bu dönemin kullanılabilir parası sıfırın altında: açılış bakiyesinden harcananlar ve sabit yükümlülükler çıkınca.';

  @override
  String briefWhyRenewal(String name) {
    return '«$name» aboneliklerinde ve bu onun sıradaki yenilemesi.';
  }

  @override
  String briefWhyShortage(String name, String left, String threshold) {
    return '$name: $left kaldı; bu, az sayıldığı seviye ($threshold).';
  }

  @override
  String briefWhyRunningOut(String name, String left, String perDay) {
    return '$name: $left kaldı ve günde yaklaşık $perDay kullanıyorsun.';
  }

  @override
  String briefWhyRunningOutApprox(String name, String left, String perDay) {
    return '$name: $left kaldı; tüketimin hâlâ ölçülüyor — günde yaklaşık $perDay, yani bu bir tahmin.';
  }

  @override
  String get briefWhyFamily =>
      'Aile sohbetinde biri bunun gerektiğini söyledi; Zad sohbeti incelerken fark etti.';

  @override
  String briefMedicineLow(String name, String days) {
    return '$name $days gün içinde bitiyor';
  }

  @override
  String get briefMedicineLowDetail => 'Bitmeden yeni bir kutu al';

  @override
  String briefBudgetDanger(String daily, String days) {
    return 'Bütçe riskte: $days gün boyunca günde $daily kaldı';
  }

  @override
  String get briefBudgetDangerDetail =>
      'Para bölümünü aç — hâlâ toparlamak için zaman var';

  @override
  String briefSeasonRamadan(String days) {
    return 'Ramazan\'a $days gün';
  }

  @override
  String briefSeasonHijjah(String days) {
    return 'Zilhicce\'nin ilk on gününe $days gün';
  }

  @override
  String get briefSeasonDetail => 'Fiyatlar artmadan temel ihtiyaçları al';

  @override
  String briefWhyMedicineLow(String name, String days) {
    return '$name: kalan hap ÷ günlük doz = $days gün.';
  }

  @override
  String briefWhyBudgetDanger(String available, String days, String daily) {
    return '$days güne $available kullanılabilir = günde $daily; şu ana kadarki harcaman yetmeyeceğini gösteriyor.';
  }

  @override
  String get briefWhySeason =>
      'Ülkenin saatine göre Ümmü\'l-Kura takviminden — sezondan önce fiyatlar yükselir.';

  @override
  String get accountRestoreTitle => 'Hesabın silinmek üzere';

  @override
  String accountRestoreBody(int days) {
    return 'Hesabının silinmesini istedin. Hesap ve tüm verileri $days gün içinde silinecek. Geri yüklensin mi?';
  }

  @override
  String get accountRestoreLeave => 'Çıkış yap';

  @override
  String get accountRestoreYes => 'Hesabımı geri yükle';

  @override
  String get accountRestoreFailed =>
      'Hesap şu anda geri yüklenemedi. Uygulamayı yeniden açıp tekrar dene.';

  @override
  String get settingsCompanionSection => 'Yol arkadaşın';

  @override
  String get settingsFoodPatternTitle => 'Evinin yemek tablosu';

  @override
  String get settingsFoodPatternBody =>
      'Zad ayda en fazla bir kez, kayıtlı alışverişlerden evinin beslenmesini anlatır ve eklemeler önerir. Bu bir alışveriş tanımıdır, tıbbi tavsiye değildir.';

  @override
  String get commuteTitle => 'Ne zaman çıkıp döndüğümü öğren';

  @override
  String get commuteBody =>
      'İsteğe bağlı. Yalnızca saatler; yer veya rota yok.';

  @override
  String get commuteConsentTitle => 'Zad günlük saatlerini öğrensin mi?';

  @override
  String get commuteConsentBody =>
      'Zad, evden çıkışlarından ve eve dönüşlerinden genellikle ne zaman çıkıp döndüğünü bulur; böylece hatırlatmaları gününe uydurup sana doğru zamanda ulaşabilir.\n\nBu hesap telefonunda yapılır. Sunucuya yalnızca saatlerin ve hafta günlerinin özeti gider: koordinat, iş yeri veya rota gitmez. Ailenden hiç kimse görmez. Kapatırsan telefondan ve sunucudan silinir.';

  @override
  String get commuteConsentAgree => 'Kabul ediyorum';

  @override
  String get commuteConsentDecline => 'Şimdi değil';

  @override
  String get settingsPetCallsTitle => 'Zado\'nun seslenmeleri';

  @override
  String get settingsPetCallsBody =>
      'Zado acıkınca ya da susayınca Telegram\'dan ve bildirimle sana yazar. Bunu kapatmak günaydın mesajını veya fırsatları durdurmaz.';

  @override
  String get settingsFourthWallTitle => 'Zado\'nun gevezeliği';

  @override
  String get settingsFourthWallBody =>
      'Zado bazen dokunuşlarına ya da yokluğuna yorum yapar. Kapatırsan sessiz kalır; diğer her şey eskisi gibi çalışır.';

  @override
  String get homeWidgetSubs => 'Abonelikler';

  @override
  String get homeWidgetSubsEmpty => 'Bir tane ekle';

  @override
  String get homeWidgetSubsToday => 'Bugün';

  @override
  String get homeWidgetSubsTomorrow => 'Yarın';

  @override
  String homeWidgetSubsInDays(Object days) {
    return '$days gün sonra';
  }

  @override
  String get homeWidgetPantry => 'Kiler';

  @override
  String homeWidgetPantryShort(Object count) {
    return '$count ürün az';
  }

  @override
  String get homeWidgetPantryFine => 'Her şey yolunda';

  @override
  String homeWidgetPantryCount(Object count) {
    return '$count ürün';
  }

  @override
  String get homeWidgetPantryEmpty => 'Ürün ekle';

  @override
  String get homeWidgetPharmacy => 'Eczane';

  @override
  String get homeWidgetPharmacyNone => 'Doz kalmadı';

  @override
  String homeWidgetPharmacyActive(Object count) {
    return '$count ilaç';
  }

  @override
  String get homeWidgetPharmacyEmpty => 'Bir tane ekle';

  @override
  String get homeWidgetShortages => 'Alınacaklar';

  @override
  String homeWidgetShortagesCount(int count) {
    return '$count alınacak';
  }

  @override
  String get homeWidgetShortagesEmpty => 'Eksik yok';

  @override
  String get placesOffersTitle => 'Mekanlarım ve fırsatlar';

  @override
  String get placesTabMine => 'Mekanlarım';

  @override
  String get placesOutingsTurnOn => 'Çıkışlarımı kaydetmeye başla';

  @override
  String get placesOutingsWaiting =>
      'Açık. Bir sonraki gidiş dönüşün burada görünecek.';

  @override
  String get familyHeaderTitle => 'Ailem';

  @override
  String get shellLanguageShort => 'TR';

  @override
  String get chefHomeTapHint => 'Dokun, kilerinden bir yemek önereyim.';

  @override
  String get chefFullRecipe => 'Tam tarif ve şefin sırları';

  @override
  String get chefSecrets => 'Şefin sırları';

  @override
  String get chefSourceLink => 'Tarifi kaynağında gör';

  @override
  String chefSourceHandle(Object handle) {
    return '@$handle sayfasında gör';
  }

  @override
  String get chefAsk => 'Bu yemeği şefe sor';

  @override
  String chefAskPrefill(Object name) {
    return 'Şef, $name hakkında: ';
  }

  @override
  String familyTitleOf(Object name) {
    return '$name ailesi';
  }

  @override
  String familyMembersCount(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count üye',
      one: '1 üye',
    );
    return '$_temp0';
  }

  @override
  String get familyActionInvite => 'Davet et';

  @override
  String get familyActionShare => 'Paylaş';

  @override
  String get familyActionSos => 'SOS';

  @override
  String get familyChatTools => 'Sohbet araçları';

  @override
  String get familyChatQuickReplies => 'Hızlı yanıtlar';

  @override
  String get familyChatRequest => 'Para isteği';

  @override
  String get familyChatPoll => 'Anket';

  @override
  String get familyChatTask => 'Yeni görev';

  @override
  String get familyChatGrocery => 'Market isteği';

  @override
  String get familyChatSos => 'Acil çağrı';

  @override
  String get pulseTitle => 'Paranın nabzı';

  @override
  String pulseLastDays(num days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: 'Son $days gün',
    );
    return '$_temp0';
  }

  @override
  String pulseLess(Object pct) {
    return 'Önceki döneme göre %$pct daha az';
  }

  @override
  String pulseMore(Object pct) {
    return 'Önceki döneme göre %$pct daha fazla';
  }

  @override
  String get pulseDaily => 'Günlük ortalama';

  @override
  String get pulsePeak => 'En yüksek gün';

  @override
  String get pulseTop => 'En büyük kategori';

  @override
  String pulseAskPrompt(Object category) {
    return '$category harcamamı analiz et';
  }

  @override
  String get brainReportWaits =>
      '3 gider kaydet, Zad\'ın tam raporu hazır olsun';

  @override
  String get profileLanguageSubtitle => 'Arapça, İngilizce veya Türkçe';

  @override
  String get profileCompanionTitle => 'Zad yol arkadaşı';

  @override
  String get profileCompanionSubtitle => 'Zado, kıyafetler, oyunlar ve seviye';

  @override
  String get profilePremiumTitle => 'Zad Premium';

  @override
  String get profilePremiumSubtitle => 'Planın, avantajların ve bakiyen';

  @override
  String get tourOpen => 'Zad turu';

  @override
  String get profileTourSubtitle =>
      'Uygulamanın her bölümünde hızlı bir gezinti';

  @override
  String get tourNext => 'İleri';

  @override
  String get tourSkip => 'Atla';

  @override
  String get tourDone => 'Başlayalım';

  @override
  String tourStepOf(Object step, Object total) {
    return '$step/$total';
  }

  @override
  String get tourWelcomeTitle => 'Zad\'a hoş geldin';

  @override
  String get tourWelcomeBody => 'Yarım dakikada her şeyin yerini öğreneceksin.';

  @override
  String get tourHomeTitle => 'Ana sayfa';

  @override
  String get tourHomeBody => 'Kullanılabilir paran ve bugün en önemli olan.';

  @override
  String get tourMoneyTitle => 'Param';

  @override
  String get tourMoneyBody =>
      'Bütçen, harcamaların ve aylık yükümlülüklerin bu menüde.';

  @override
  String get tourMicTitle => 'Zad ile konuş';

  @override
  String get tourMicBody =>
      '\"Kahveye 50 kaydet\" de ya da bir şey sor, Zad yanıtlasın.';

  @override
  String get tourCameraTitle => 'Fiş tara';

  @override
  String get tourCameraBody =>
      'Bir fişin fotoğrafını çek; Zad harcamayı kaydedip kileri doldursun.';

  @override
  String get tourHouseTitle => 'Evim';

  @override
  String get tourHouseBody =>
      'Kiler, alışveriş listesi, eczane ve şefin tarifleri.';

  @override
  String get tourMoreTitle => 'Daha fazla';

  @override
  String get tourMoreBody => 'Zad\'ın beyni, hesabın ve tüm özellikler.';

  @override
  String get tourFamilyTitle => 'Ailem';

  @override
  String get tourFamilyBody =>
      'Aile üyeleri, ortak harcamalar ve görevler tek yerde.';

  @override
  String get homeQuickRecipes => 'Ne pişirsem?';

  @override
  String get homeQuickOffers => 'Bugünün fırsatları';

  @override
  String get tourBellTitle => 'Bildirimler';

  @override
  String get tourBellBody =>
      'Zad\'ın tüm uyarıları ve hatırlatmaları tek yerde.';

  @override
  String get shoppingBasketEmpty => 'Sepet boş — ihtiyacın olanı ekle';

  @override
  String get rewardVoiceOne => 'bir sesli soru';

  @override
  String rewardVoiceMany(String n) {
    return '$n sesli soru';
  }

  @override
  String get rewardImageOne => 'bir görsel';

  @override
  String rewardImageMany(String n) {
    return '$n görsel';
  }

  @override
  String get messagesOne => '1 mesaj';

  @override
  String get messagesTwo => '2 mesaj';

  @override
  String messagesFew(String n) {
    return '$n mesaj';
  }

  @override
  String messagesMany(String n) {
    return '$n mesaj';
  }

  @override
  String get quotaKindMessages => 'Mesajlar';

  @override
  String get quotaKindVoice => 'Sesli sorular';

  @override
  String get quotaKindImages => 'Görseller';

  @override
  String quotaOfTotal(String left, String total) {
    return '$left/$total';
  }

  @override
  String get quotaScanFromImages => 'Görsel hakkından 1 görsel';

  @override
  String get tickerLoading => 'Fiyatlar alınıyor...';

  @override
  String get tickerError => 'Canlı fiyatlar şu anda alınamadı — tekrar dene';

  @override
  String get tickerEmpty =>
      'Ülken için henüz canlı fiyat yok — yenilemek için dokun';

  @override
  String get tickerRefresh => 'Fiyatları yenile';

  @override
  String get tickerContribute => 'Fiyat ekle';

  @override
  String get householdTitle => 'Ev';

  @override
  String get householdPrices => 'Fiyatlar';

  @override
  String get householdFamily => 'Aile';

  @override
  String get householdPantry => 'Kiler';

  @override
  String get householdShopping => 'Alışveriş';

  @override
  String get householdPharmacy => 'Eczane';

  @override
  String get householdRecipes => 'Tarifler';

  @override
  String get notifTitle => 'Bildirimler';

  @override
  String notifUnread(int count) {
    return '$count okunmamış';
  }

  @override
  String get notifReadAloud => 'Bildirimleri sesli oku';

  @override
  String get notifEmptyTitle => 'Şu anda bildirim yok.';

  @override
  String get notifEmptyBody =>
      'Bir şey ilgini gerektirir gerektirmez haber veririz';

  @override
  String get notifBankSection => 'Seni bekleyen banka işlemleri';

  @override
  String get notifInsightsSection => 'Zad\'ın içgörüleri';

  @override
  String get notifBrainSection => 'Zad\'ın beyninden uyarılar';

  @override
  String get notifAppSection => 'Uygulama bildirimleri';

  @override
  String get notifNotImportant => 'Önemli değil';

  @override
  String get notifWrongNumber => 'Rakam yanlış';

  @override
  String get notifAlreadyKnew => 'Zaten biliyordum';

  @override
  String notifOnAmazon(String name) {
    return 'Amazon\'da $name';
  }

  @override
  String get notifBell => 'Bildirimler';

  @override
  String notifBellUnread(int count) {
    return 'Bildirimler — $count okunmamış';
  }

  @override
  String get shopNoReach => 'Zad\'a şu anda ulaşılamadı. Tekrar dene.';

  @override
  String get shopAddHint => 'Ne alman gerekiyor?';

  @override
  String get shopAddTooltip => 'Ekle';

  @override
  String get shopAddProduct => 'Listeye ürün ekle';

  @override
  String get shopSmartFill => 'Akıllı doldurma';

  @override
  String get shopWhatsApp => 'WhatsApp';

  @override
  String get shopPriorityHigh => 'Acil';

  @override
  String get shopPriorityMedium => 'Orta';

  @override
  String get shopPriorityLow => 'Düşük';

  @override
  String get shopEmptyTitle => 'Şu anda eksik yok';

  @override
  String get shopEmptyBody =>
      'İhtiyacın olanı alışveriş listesine ekle, resmiyle burada görünsün';

  @override
  String get shopFilterEmptyTitle => 'Bu öncelikte bir şey yok';

  @override
  String get shopFilterEmptyBody => 'Başka bir öncelik dene.';

  @override
  String get shopBought => 'Alındı';

  @override
  String get shopBasketTitle => 'Zad\'ın akıllı sepeti';

  @override
  String shopBasketPartial(int priced, int lines) {
    return '$lines ürünün $priced tanesi için tahmin — kalanı «Akıllı doldurma» tahmin eder';
  }

  @override
  String get shopBudgetLeftUnknown => 'Kalan bütçe: —';

  @override
  String shopBudgetLeft(String amount) {
    return 'Kalan bütçe: $amount';
  }

  @override
  String shopBudgetPct(int pct) {
    return 'Bütçenin %$pct kadarı';
  }

  @override
  String get shopOverBudget => 'Bu liste kalan bütçeni aşıyor!';

  @override
  String get shopMayNeed => 'Bunlara da ihtiyacın olabilir';

  @override
  String get shopAddToList => 'Listeye ekle';

  @override
  String shopStockLow(String qty) {
    return 'Evde yalnızca $qty var';
  }

  @override
  String shopStockEnough(String qty) {
    return 'Evde $qty var — eksik değil';
  }

  @override
  String shopRunsOutIn(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days gün içinde bitiyor',
      one: '1 gün içinde bitiyor',
    );
    return '$_temp0';
  }

  @override
  String shopBoughtItem(String name) {
    return '$name alındı';
  }

  @override
  String shopRemoveGroupTitle(String name) {
    return '$name listeden kaldırılsın mı?';
  }

  @override
  String shopRemoveGroupBody(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count satır birlikte kaldırılacak.',
      one: '1 satır kaldırılacak.',
    );
    return '$_temp0';
  }

  @override
  String get shopRemoveThem => 'Kaldır';

  @override
  String shopGroupKinds(String name, int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$name · $count çeşit',
      one: '$name · 1 çeşit',
    );
    return '$_temp0';
  }

  @override
  String get shopHideKinds => 'Çeşitleri gizle';

  @override
  String get shopShowKinds => 'Çeşitleri göster';

  @override
  String get shopFieldName => 'Ürün adı';

  @override
  String get shopFieldQty => 'Miktar';

  @override
  String get shopFieldPrice => 'Tahmini fiyat';

  @override
  String get shopFieldStore => 'Mağaza (isteğe bağlı)';

  @override
  String get pantryEmptyTitle => 'Kilerin boş';

  @override
  String get pantryEmptyBody =>
      'Evinin kilerini düzenlemek için ürün eklemeye başla';

  @override
  String get pantryScan => 'Tara';

  @override
  String get pantrySearchEmptyTitle => 'Sonuç yok';

  @override
  String get pantrySearchEmptyBody => 'Başka bir kelime dene';

  @override
  String get pantryAllOutTitle => 'Biten her şey alışveriş listende';

  @override
  String get pantryAllOutBody => 'Aldığında orada işaretle, buraya geri gelsin';

  @override
  String get pantryScanTooltip => 'Kileri tara';

  @override
  String get pantryAddManual => 'Elle ekle';

  @override
  String pantryLowBanner(int count) {
    return 'Azalıyor ($count)';
  }

  @override
  String get pantryUnspecified => ' (belirtilmemiş)';

  @override
  String get pantryToShopping => 'Alışverişe ekle';

  @override
  String get pantryExpiringSoon => 'Tarihi yaklaşıyor';

  @override
  String get pantrySuggestRecipe => 'Tarif öner';

  @override
  String get pantryExpired => 'Tarihi geçmiş';

  @override
  String pantryDaysLeft(String days) {
    return '$days gün kaldı';
  }

  @override
  String get pantryLow => 'Az';

  @override
  String get pantryExpiredShort => 'Tarihi geçti';

  @override
  String pantryDays(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days gün',
      one: '1 gün',
    );
    return '$_temp0';
  }

  @override
  String get pantryUseOne => 'Bir tane kullan';

  @override
  String get pantryAddOne => 'Bir tane ekle';

  @override
  String get pantryEditItem => 'Ürünü düzenle';

  @override
  String get pantryOut => 'Bitti';

  @override
  String pantryKinds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count çeşit',
      one: '1 çeşit',
    );
    return '$_temp0';
  }

  @override
  String get pantryShowKinds => 'Çeşitleri göster';

  @override
  String get pantryUsedOne => 'Bir tane kullanıldı';

  @override
  String get pantryIncreaseOne => 'Bir tane ekle';

  @override
  String pantryQty(String qty) {
    return 'Miktar: $qty';
  }

  @override
  String get pantryAdded => 'Eklendi';

  @override
  String get pantryAddTitle => 'Yeni ürün ekle';

  @override
  String get pantryClose => 'Kapat';

  @override
  String get pantryNameHint => 'ör. süt';

  @override
  String get pantryUnit => 'Birim';

  @override
  String get pantryCategory => 'Bölüm';

  @override
  String get pantryExpiryField => 'Son kullanma tarihi (isteğe bağlı)';

  @override
  String get pantryOccasional => 'Ara sıra alıyorum';

  @override
  String get pantryOccasionalBody =>
      'Bittiğinde eksik sayılmaz ve sana hatırlatmam';

  @override
  String get pantryExpiryPick => 'Tarih seç';

  @override
  String pantryExpiryEstimate(String date) {
    return 'Tahmini: $date';
  }

  @override
  String get pantryExpiryEstimateNote =>
      'Bırakırsan bu tahmini kaydederim; gerçek tarihi biliyorsan değiştir';

  @override
  String get pantryExpiryIn3Days => '3 gün';

  @override
  String get pantryExpiryInWeek => 'Bir hafta';

  @override
  String get pantryExpiryInMonth => 'Bir ay';

  @override
  String get pantryExpiryClear => 'Tarihi temizle';

  @override
  String get notifNoneNew => 'Yeni bildirim yok';

  @override
  String get pantryFinish => 'Tükendi';

  @override
  String pantryFinishedSnack(String name) {
    return '$name tükendi';
  }

  @override
  String get pantryUndo => 'Geri al';

  @override
  String get pantryDeleteItem => 'Ürünü sil';

  @override
  String get pantryStarterTitle => 'Evinin temel ürünlerini tek dokunuşla ekle';

  @override
  String get pantryStarterBody =>
      'Şu an elinde olanları işaretle; Zad takip eder ve bitmeden haber verir.';

  @override
  String pantryStarterAdd(int count) {
    return '$count ürün ekle';
  }

  @override
  String get pantryStarterReceipt => 'Ya da bir fişin fotoğrafını çek';

  @override
  String get introTitle => 'Bana kendinden bahset';

  @override
  String get introLead =>
      'Seninle doğru konuşabilmem ve önemsediklerini gözetebilmem için beş soru ve bir isteğe bağlı soru.';

  @override
  String get introNameQuestion => 'Sana nasıl sesleneyim?';

  @override
  String get introNameHint => 'Adın veya takma adın';

  @override
  String get introGenderQuestion => 'Sana nasıl hitap edeyim?';

  @override
  String get introGenderMale => 'Erkek';

  @override
  String get introGenderFemale => 'Kadın';

  @override
  String get introRoleQuestion => 'Evde kimsin?';

  @override
  String get introRoleFather => 'Baba';

  @override
  String get introRoleMother => 'Anne';

  @override
  String get introRoleHusband => 'Koca';

  @override
  String get introRoleWife => 'Karı';

  @override
  String get introRoleSon => 'Oğul';

  @override
  String get introRoleDaughter => 'Kız çocuk';

  @override
  String get introRoleSingle => 'Yalnız yaşıyorum';

  @override
  String get introRoleStudent => 'Öğrenci';

  @override
  String get introRoleGrandparent => 'Büyükanne/büyükbaba';

  @override
  String get introRoleOther => 'Başka bir şey';

  @override
  String get introCaresQuestion => 'Kime bakıyorsun?';

  @override
  String get introCaresHint => 'Uyanların hepsini seç.';

  @override
  String get introCaresChildren => 'Çocuklarım';

  @override
  String get introCaresParents => 'Anne babam';

  @override
  String get introCaresSpouse => 'Eşim';

  @override
  String get introCaresSiblings => 'Kardeşlerim';

  @override
  String get introCaresGrandparents => 'Büyükanne ve büyükbabam';

  @override
  String get introCaresNobody => 'Kimse — yalnızca kendim';

  @override
  String get introHouseholdQuestion => 'Evde kaç kişi yaşıyor?';

  @override
  String get introHouseholdHint =>
      'Sen dahil. Evin tüketimini hesaplayabileyim diye.';

  @override
  String get introHouseholdMany => '7 veya daha fazla';

  @override
  String get introTraitsQuestion => 'Evini ne tanımlar?';

  @override
  String get introTraitsHint => 'İsteğe bağlı. Uyanı seç ya da atla.';

  @override
  String get introTraitNewlywed => 'Yeni evli';

  @override
  String get introTraitStudentAbroad => 'Yurt dışında okuyorum';

  @override
  String get introTraitSingleParent => 'Tek ebeveyn';

  @override
  String get introTraitAlone => 'Evde yalnızım';

  @override
  String get introPayDayQuestion => 'Maaşını ayın hangi günü alıyorsun?';

  @override
  String get introPayDayHint =>
      'İsteğe bağlı — ayını maaş gününden başlatayım diye.';

  @override
  String get introPayDayNone => 'Değişiyor / söylemek istemiyorum';

  @override
  String introPayDay(int day) {
    return '$day. gün';
  }

  @override
  String get introSave => 'Haydi';

  @override
  String get introSaveFailed =>
      'Kaydedemedim — bağlantını kontrol edip tekrar dene.';

  @override
  String get firstStepsTitle => 'İlk adımlar';

  @override
  String get firstStepsLead =>
      'İki dakikada üç adım; Zad bugün seninle çalışmaya başlar.';

  @override
  String get firstStepsSpendTitle => 'İlk giderini kaydet';

  @override
  String get firstStepsSpendBody =>
      'Bugün harcadığın herhangi bir şey — kahve, yol, ekmek. Zad ayını buradan anlamaya başlar.';

  @override
  String get firstStepsSpendDone => 'Kaydedildi ✓';

  @override
  String get firstStepsSpendAction => 'Gider kaydet';

  @override
  String get firstStepsAlertsTitle => 'Bildirimleri aç';

  @override
  String get firstStepsAlertsBody =>
      'Bütçe azalınca haber vereyim, ilaç ve faturaları zamanında hatırlatayım diye.';

  @override
  String get firstStepsAlertsDone => 'Açık ✓';

  @override
  String get firstStepsAlertsAction => 'Aç';

  @override
  String get firstStepsTelegramTitle => 'Telegram botunu bağla';

  @override
  String get firstStepsTelegramBody =>
      'O olmadan hatırlatmalar ve «gününü kapat» sorusu uygulama dışında sana ulaşmaz.';

  @override
  String get firstStepsGo => 'Zad\'a geç';

  @override
  String get firstStepsLater => 'Sonra bitir — Zad\'ı aç';

  @override
  String get petLinesHungry =>
      'Karnım gurulduyor… beni besler misin?\nÇok acıktım, azıcık bir şey\nYemek kokusu mu? Yok, bu benim açlığım';

  @override
  String get petLinesThirsty =>
      'Susadım… biraz su?\nAğzım kurudu, su ver\nBir bardak su, her şey tamam';

  @override
  String get petLinesSleepy =>
      'Uykum var… iyi geceler\nHaaaayy, yarın devam edelim mi?\nGözlerim kendiliğinden kapanıyor…';

  @override
  String petLinesSad(String name) {
    return 'Seni özledim… yemeğimi ve suyumu da unuttun\n$name biraz üzgün… gel yanında otur';
  }

  @override
  String get petLinesHappy =>
      'Seninle mutluyum\nBeni hatırladığın için teşekkürler\nSen en iyi arkadaşsın';

  @override
  String get petFirstMicHint =>
      '“50 gider ekle” demeyi dene\nBuraya dokun ve benimle konuş';

  @override
  String get petLinesIdleLogged =>
      'Günün nasıl?\nİhtiyacın olursa buradayım\nBugün kayıt yaptın — aferin';

  @override
  String get petLinesIdleNotLogged =>
      'Bugünkü harcamanı kaydettin mi?\nTek bir gider, seninle gurur duyayım';

  @override
  String get petLinesFed =>
      'Mmm, harika!\nTeşekkürler\nHayatımın en güzel yemeği';

  @override
  String get petLinesFull => 'Doydum\nDaha fazla yiyemem';

  @override
  String get petLinesWatered => 'Oh, ferahladım!\nÇok daha iyi';

  @override
  String get petLinesNotThirsty => 'Şimdi su istemiyorum\nYeterince içtim';

  @override
  String get petLinesPetted =>
      'Hihi, gıdıklanıyorum\nDaha! Daha!\nSeni seviyorum';

  @override
  String get cookDone => 'Pişirdim';

  @override
  String get cookSheetTitle => 'Kullandıklarını kilerden düş';

  @override
  String get cookSheetHint =>
      'Bunlar benim tahminim — daha çok ya da az kullandıysan değiştir.';

  @override
  String cookConfirm(int count) {
    return '$count ürünü düş';
  }

  @override
  String get cookNothing => 'Bu tarifin malzemelerinden hiçbiri kilerinde yok.';

  @override
  String cookDoneSnack(int count) {
    return 'Kilerden $count ürün düşüldü';
  }

  @override
  String get cookLess => 'Azalt';

  @override
  String get cookMore => 'Artır';

  @override
  String get profileRegionTitle => 'Bölgen';

  @override
  String get profileRegionHijazi => 'Hicaz';

  @override
  String get profileRegionNajdi => 'Necd';

  @override
  String get profileRegionEast => 'Doğu';

  @override
  String get profileRegionSouth => 'Güney';

  @override
  String get profileRegionGeneral => 'Genel';

  @override
  String get pantryCatAll => 'Tümü';

  @override
  String get pantryCatGrocery => 'Bakkaliye';

  @override
  String get pantryCatVegetables => 'Sebze';

  @override
  String get pantryCatFruit => 'Meyve';

  @override
  String get pantryCatMeat => 'Et';

  @override
  String get pantryCatDairy => 'Süt ürünleri';

  @override
  String get pantryCatDrinks => 'İçecekler';

  @override
  String get pantryCatCare => 'Kişisel bakım';

  @override
  String get pantryCatOther => 'Diğer';

  @override
  String get pantryUnitPiece => 'Adet';

  @override
  String get pantryUnitKilo => 'kg';

  @override
  String get pantryUnitGram => 'g';

  @override
  String get pantryUnitLitre => 'Litre';

  @override
  String get pantryUnitCan => 'Kutu';

  @override
  String get pantryUnitBag => 'Poşet';

  @override
  String get pantryUnitBottle => 'Şişe';

  @override
  String get pantryUnitCrate => 'Kasa';

  @override
  String get shopShareHeader => 'Zad alışveriş listesi:';

  @override
  String shopShareTotal(String total, String currency) {
    return 'Toplam: $total $currency';
  }

  @override
  String shopShareEstimate(int priced, int all) {
    return '($all ürünün $priced tanesi için tahmin)';
  }

  @override
  String get agentToolSetAppSetting => 'Bir ayarı değiştirdi';

  @override
  String get agentToolDeleteMemory => 'Bir notu unuttu';

  @override
  String get agentToolRestoreDeleted => 'Silinen bir şeyi geri getirdi';

  @override
  String get agentToolMarkSubscriptionPaid => 'Bir abonelik ödedi';

  @override
  String get agentToolAddShortages => 'Eksikleri listeye ekledi';

  @override
  String get agentToolSnoozeDose => 'Bir dozu erteledi';

  @override
  String get agentToolReportPrice => 'Fiyat bildirdi';

  @override
  String get agentToolClearPlaceVisits => 'Ziyaret edilen yerleri temizledi';

  @override
  String get agentToolRateRecipe => 'Bir tarifi puanladı';

  @override
  String get agentToolDismissInsight => 'Bir içgörüyü kapattı';

  @override
  String get rewardsCardTitle => 'Zad ödülleri';

  @override
  String get rewardsCardBody =>
      'Ek mesaj için reklam izle ya da abone olup reklamları geç.';

  @override
  String get rewardsSubscribe => 'Zad Premium\'a geç';

  @override
  String get rewardsTelegram => 'Telegram\'da Zad botu';

  @override
  String get profileTelegramSubtitle =>
      'Hatırlatmalar sana ulaşsın diye hesabını bağla';

  @override
  String get profileExportTitle => 'Verilerimi dışa aktar';

  @override
  String get profileExportSubtitle =>
      'Zad\'ın senin hakkında bildiği her şeyin bir kopyası';

  @override
  String get profileExportFailed => 'Dosya hazırlanamadı, tekrar dene';

  @override
  String get profileExportSubject => 'Zad\'daki verilerim';

  @override
  String get homeCareRenewsToday => 'Bugün yenileniyor';

  @override
  String get homeCareRenewsTomorrow => 'Yarın yenileniyor';

  @override
  String homeCareRenewsInDays(Object days) {
    return '$days gün sonra yenileniyor';
  }

  @override
  String homeCareDoseAt(Object time) {
    return 'Doz saati $time';
  }

  @override
  String get homeCareDoseNow => 'Doz zamanı geldi';

  @override
  String get introSayPantry => 'Bu buzdolabı benim!';

  @override
  String get introSayFamily => 'Tüm ev tek elde';

  @override
  String get introSayAssistant => 'Senden her gün öğreniyorum';

  @override
  String get introSayBudget => 'Ve birlikte biriktiriyoruz';

  @override
  String get authZadoWatching => 'Zado yazdıklarını izliyor… şifre hariç.';

  @override
  String get authZadoNotLooking => 'Bakmıyorum, söz';

  @override
  String authZadoHello(String name) {
    return 'Merhaba $name!';
  }

  @override
  String get consentTitle => 'Başlamadan önce anlaşmamız';

  @override
  String consentVersionLine(String terms, String updated) {
    return 'Koşullar $terms ve Gizlilik Politikası 4.0 · $updated';
  }

  @override
  String get consentPoint1Lead => 'Yalnızca senin girdiklerini saklarız.';

  @override
  String get consentPoint1Body =>
      'Hesabın, paran, kilerin, ilaçların, randevuların ve aile sohbetin; Zad bunlarda sana yardım edebilsin diye.';

  @override
  String get consentPoint2Lead => 'Her izin senin elinde.';

  @override
  String get consentPoint2Body =>
      'Banka bildirimleri, konum, kamera ve mikrofon: her biri o özelliği kullandığında istenir ve istediğin an kapatabilirsin.';

  @override
  String get consentPoint3Lead => 'Verilerini asla satmayız.';

  @override
  String get consentPoint3Body =>
      'Banka şifrelerini, kart numaralarını veya tek kullanımlık kodları da asla okumayız.';

  @override
  String get consentPointAiLead =>
      'Gönderdiklerin dışarıdaki yapay zeka sağlayıcılarına gider.';

  @override
  String get consentPointAiBody =>
      'Seni anlayıp yanıtlamak için yazdıkların veya söylediklerin, banka mesajların ve fişlerin işlenmek üzere üçüncü taraf yapay zeka sağlayıcılarına (Google ve Groq gibi) gönderilir; başka hiçbir amaçla değil.';

  @override
  String get consentPoint4Lead => 'Yapay zeka yardım eder ama yanılabilir.';

  @override
  String get consentPoint4Body =>
      'Herhangi bir karardan önce rakamları kontrol et; Zad bir banka veya finans danışmanı değildir.';

  @override
  String get consentPoint5Lead => 'Ücretsiz planda Google';

  @override
  String get consentPoint5Body =>
      ' reklamları vardır. Çocuk hesaplarında hiç reklam yoktur.';

  @override
  String get consentPoint6Lead => 'Verilerin senindir.';

  @override
  String get consentPoint6Body =>
      'İstediğin zaman dışa aktar ya da hesabını sil; silme 14 gün sonra tamamlanır, bu sürede geri dönebilirsin.';

  @override
  String get consentPoint7Lead => 'Zad 18 yaş ve üzeri yetişkinler içindir.';

  @override
  String get consentPoint7Body =>
      'Çocuklar, velilerinin ailesine üye olarak katılır.';

  @override
  String get consentLegalToggle => 'Tam hukuki metin (İngilizce)';

  @override
  String get consentPrivacyLink => 'Gizlilik Politikası';

  @override
  String get consentTermsLink => 'Kullanım Koşulları';

  @override
  String get consentTermsVersion => '2.2';

  @override
  String get consentTermsUpdated => 'Kasım 2026';

  @override
  String get worldLabelBrain => 'Zad\'ın beyni';

  @override
  String get worldLabelChef => 'Şef Zad';

  @override
  String get worldLabelInv => 'Kiler';

  @override
  String get worldLabelShop => 'Alışveriş';

  @override
  String get worldLabelTx => 'İşlemler';

  @override
  String get worldLabelBudget => 'Bütçe';

  @override
  String get worldLabelStmt => 'Ekstre';

  @override
  String get worldLabelSubs => 'Abonelikler';

  @override
  String get worldLabelPh => 'Eczane';

  @override
  String get worldLabelAppt => 'Randevular';

  @override
  String get worldLabelMaint => 'Bakım';

  @override
  String get worldLabelDocs => 'Belgeler';

  @override
  String get worldLabelPlaces => 'Mekanlarım';

  @override
  String get worldLabelComp => 'Zad\'ın yol arkadaşı';

  @override
  String get worldLabelChat => 'Sohbet';

  @override
  String get worldLabelNotif => 'Bildirimler';

  @override
  String get worldLabelProfile => 'Hesabım';

  @override
  String get worldLabelPrem => 'Premium';

  @override
  String get worldLabelTas => 'Tesbih bahçesi';

  @override
  String get worldLabelGames => 'Zado\'nun oyunları';

  @override
  String get worldLabelPrices => 'Günün fiyatları';

  @override
  String get worldLabelOffers => 'Fırsatlarım';

  @override
  String get worldLabelAch => 'Başarımlar';

  @override
  String get worldLinksTitle => 'Bağlı olduğu yerler';

  @override
  String get worldLinksHint => 'Burada olanlar şunları etkiler:';

  @override
  String get worldBack => 'Geri';

  @override
  String pantryWorldEyebrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ürün',
      one: '1 ürün',
      zero: 'Henüz ürün yok',
    );
    return '$_temp0';
  }

  @override
  String pantryWorldState(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count şey bitiyor',
      one: '1 şey bitiyor',
      zero: 'Bitmek üzere bir şey yok',
    );
    return '$_temp0';
  }

  @override
  String pantryLegendLow(int count) {
    return '$count tanesi bitiyor';
  }

  @override
  String pantryLegendExpiring(int count) {
    return '$count tanesinin tarihi yaklaşıyor';
  }

  @override
  String pantryLegendOk(int count) {
    return '$count tanesi iyi';
  }

  @override
  String get brainWorldState => 'Bağlı ve öğreniyor';

  @override
  String brainWorldEyebrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count öğe bağlı',
      one: '1 öğe bağlı',
      zero: 'Henüz bağlantı yok',
    );
    return '$_temp0';
  }

  @override
  String get brainFilterAll => 'Tümü';

  @override
  String get brainFilterLabel => 'Alan filtreleri';

  @override
  String get brainNetworkEmptyTitle => 'Zad seni hâlâ tanıyor';

  @override
  String get brainNetworkEmptyMessage =>
      'Harcamalarını kaydet ya da kiler ürünleri ve ilaç ekle, bu ağ büyüsün.';

  @override
  String get brainCardsTitle => 'Zad\'ın beyninin içi';

  @override
  String get brainCardStaffTitle => 'Zad\'ın ekibi';

  @override
  String get brainCardStaffBody =>
      'Ekibin sabah turunda evin, paran ve ailen hakkında fark ettikleri';

  @override
  String get brainCardMemoryTitle => 'Zad benim hakkımda ne biliyor';

  @override
  String get brainCardMemoryBody =>
      'Zad\'ın seninle konuşurken dayandığı hatıralar — düzelt ya da unutsun';

  @override
  String get brainCardGraphTitle => 'Zad\'ın ağı';

  @override
  String get brainCardGraphBody =>
      'Zad\'ın bildiği kişiler, yerler ve şeyler ile aralarındaki bağlar — Obsidian\'a aktar';

  @override
  String get brainCardMapTitle => 'Zad\'ın haritası';

  @override
  String get brainCardMapBody =>
      'Bütçen, aboneliklerin ve evin nasıl bağlanıyor — tam ekran';

  @override
  String get brainCardLogTitle => 'Zad\'ın değişiklik günlüğü';

  @override
  String get brainCardLogBody =>
      'Zad\'ın senin için kaydettiği veya değiştirdiği her şey; yanlışsa geri al';

  @override
  String get brainCardHealthTitle => 'Zad\'ın beyin sağlığı';

  @override
  String get brainCardHealthBody =>
      'Zad arka planda çalışıyor mu yoksa durdu mu, ve nedeni';

  @override
  String brainTelemetryLinks(int active, int total) {
    return 'Bağlantılar: $active/$total';
  }

  @override
  String get brainTelemetryDecisions => 'Bugünkü kararlar';

  @override
  String get brainTelemetryGauge => 'Kararlılık';

  @override
  String get brainTelemetryStable => 'Kararlı';

  @override
  String get brainTelemetryAlert => 'Uyarı';

  @override
  String get zadStatusTitle => 'Zad\'ın durumu';

  @override
  String get zadStatusAllGood => 'Zad çalışıyor ve gözlüyor';

  @override
  String get zadStatusNeedsFix => 'Bir şey durdu ve senden bir adım gerekiyor';

  @override
  String zadStatusAllButOne(String what) {
    return 'Şunun dışında her şey çalışıyor: $what';
  }

  @override
  String get zadStatusWorking => 'Çalışıyor';

  @override
  String get zadStatusStopped => 'Durdu';

  @override
  String get zadStatusMaybe => 'Durabilir';

  @override
  String get zadStatusBank => 'Banka mesajlarını okuma';

  @override
  String get zadStatusBankOk => 'Zad banka mesajlarını okuyup kaydediyor.';

  @override
  String get zadStatusBankOff =>
      'Banka mesajlarını okuma kapalı. Bakiyen ve harcamaların kendiliğinden güncellensin diye aç.';

  @override
  String get zadStatusBankStalled =>
      'Hizmet bir süredir bildirim görmedi. Açıksa: açılan ekranda kapatıp tekrar aç.';

  @override
  String get zadStatusBankSilent =>
      'Açık ama henüz mesaj gelmedi. Banka mesajı bekliyor ve gelmediyse: kapatıp tekrar aç.';

  @override
  String get zadStatusNotifications => 'Bildirimler';

  @override
  String get zadStatusNotificationsOk =>
      'Doz, fatura ve bütçe uyarıları sana ulaşıyor.';

  @override
  String get zadStatusNotificationsOff =>
      'Bildirimler kapalı, doz ve fatura uyarıları sana ulaşmayacak.';

  @override
  String get zadStatusLocation => 'Konum';

  @override
  String get zadStatusLocationOk =>
      'Konum açık; fırsatlar ve yakındaki dükkanlar bulunduğun yere göre hesaplanıyor.';

  @override
  String get zadStatusLocationServiceOff =>
      'Telefonda konum kapalı, bu yüzden okumalar gerçekten bulunduğun yerden olmayacak.';

  @override
  String get zadStatusLocationDenied =>
      'Zad\'ın nerede olduğunu bilmesine izin yok, bu yüzden fırsatlar ve yakındaki dükkanlar çalışmayacak.';

  @override
  String get zadStatusBackground => 'Her zaman konum';

  @override
  String get zadStatusBackgroundOk =>
      'Sokak uyarıları uygulama kapalıyken bile çalışır.';

  @override
  String get zadStatusBackgroundOff =>
      '\"Her zaman\" izni olmadan sokak uyarıları uygulama kapalıyken çalışmaz.';

  @override
  String get zadStatusBattery => 'Pil tasarrufu';

  @override
  String get zadStatusBatteryOk => 'Telefon Zad\'ı arka planda kısıtlamıyor.';

  @override
  String get zadStatusBatteryWarn =>
      'Telefon Zad\'ı arka planda durdurabilir. Okuma kesilmesin diye \"Kısıtlanmamış\"ı seç.';

  @override
  String get zadStatusFixOpenSettings => 'Ayarları aç';

  @override
  String get zadStatusFixAllow => 'İzin ver';

  @override
  String get zadStatusFixLocationOn => 'Konumu aç';

  @override
  String get zadStatusFixBattery => 'Kısıtlamaları kaldır';

  @override
  String get zadStatusFixPaste => 'Mesajı buraya paylaş veya yapıştır';

  @override
  String get pasteMessageTitle => 'Banka mesajını yapıştır';

  @override
  String get pasteMessageBody =>
      'Banka veya fatura mesajını kopyalayıp buraya yapıştır ya da mesajlarından Zad ile paylaş. Zad bir şey kaydetmeden önce sorar.';

  @override
  String get pasteMessageHint => 'Mesajı buraya yapıştır';

  @override
  String get pasteMessageSend => 'Zad\'a gönder';

  @override
  String get pasteMessageSent =>
      'Zad aldı — bir şey kaydetmeden önce sana soracak';

  @override
  String get pasteMessageFailed => 'Gönderilmedi — tekrar dene';

  @override
  String get rescueBankTitle => 'Banka mesajlarını okuma durdu';

  @override
  String get rescueBankBody =>
      'Telefon Zad\'ı arka planda kapattı, yeni ödemeler kaydedilmiyor. Bildirim erişimini tekrar aç ve pil kısıtlamalarını kaldır.';

  @override
  String get rescueLocationTitle => 'Zad için konum kapatıldı';

  @override
  String get rescueLocationBody =>
      'Konum olmadan mağaza ve bölge uyarıları çalışmaz. Tekrar izin ver.';

  @override
  String get rescueOpenListener => 'Bildirim erişimi';

  @override
  String get rescueBattery => 'Pil kısıtlamaları';

  @override
  String get rescueAutostart => 'Otomatik başlatma';

  @override
  String get gamesHubButton => 'Zado\'nun oyunları';

  @override
  String get gamesHubTitle => 'Zado\'nun oyunları';

  @override
  String get gamesBackTooltip => 'Geri';

  @override
  String get gamesHubIntro => 'Oyna, seriyi koru, tohum kazan';

  @override
  String gamesHubToday(int target, String game) {
    return 'Günün görevi: \"$game\" oyununda $target puan';
  }

  @override
  String gamesHubWeekly(int days, int goal) {
    return 'Haftalık kutu: $goal günlük serinin $days günü';
  }

  @override
  String gamesHubStreak(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Arka arkaya $count gün',
      one: '1 gün',
      zero: 'Serine bugün başla',
    );
    return '$_temp0';
  }

  @override
  String gamesHubBest(int score) {
    return 'En iyi: $score';
  }

  @override
  String get gamesHubNotPlayed => 'Henüz oynanmadı';

  @override
  String get gamesHubPlay => 'Oyna';

  @override
  String get gamesHubChallengeDone => 'Günün görevi tamam';

  @override
  String get gameNameBall => 'Topu yakala';

  @override
  String get gameNameRun => 'Zado\'nun Zıplaması';

  @override
  String get gameNameSort => 'Zado Sıralıyor';

  @override
  String get gameNameStar => 'Yıldızları Yakala';

  @override
  String get gameBlurbBall => 'Top sürekli kaçıyor: hızlı yakala ve kombo yap';

  @override
  String get gameBlurbRun =>
      'Kasaların üstünden atla, tohum topla, tempo hep artıyor';

  @override
  String get gameBlurbSort => 'Aynı tohumları birleştir, her gün yeni bulmaca';

  @override
  String get gameBlurbStar =>
      'Zado\'yu hareket ettir ve yıldızları düşmeden yakala';

  @override
  String gameBest(int score) {
    return 'En iyi: $score';
  }

  @override
  String get gameNewBest => 'Yeni rekor!';

  @override
  String get gameEndTitle => 'Tur bitti';

  @override
  String gameEndScore(int score) {
    return '$score puan';
  }

  @override
  String gameChallenge(int target) {
    return 'Günün görevi: $target puana ulaş';
  }

  @override
  String gameChallengeProgress(int done, int target) {
    return '$done/$target';
  }

  @override
  String get gameChallengeDone => 'Bugünkü görev tamam, aferin!';

  @override
  String gameSeedsGranted(int count) {
    return '+$count tohum';
  }

  @override
  String gameSeedsLeft(int count) {
    return 'Bugün $count tohum kaldı';
  }

  @override
  String get gameSeedsCapped => 'Günlük tohum sınırına ulaşıldı';

  @override
  String get gameDouble => 'Tohumları ikiye katla';

  @override
  String get gameDoubleHint => 'Kısa bir reklamla';

  @override
  String get gameContinue => 'Buradan devam et';

  @override
  String get gameContinueHint => 'Kısa bir reklamla, her turda bir kez';

  @override
  String get gameAdUnavailable => 'Şu anda reklam yok';

  @override
  String get gameAdDismissed =>
      'Reklam erken kapatıldı. Tohumları ikiye katlamak için sonuna kadar izle';

  @override
  String get gameAdFailed => 'Reklam yüklenmedi. Birazdan tekrar dene';

  @override
  String get gameAgain => 'Tekrar oyna';

  @override
  String get gameDone => 'Tamam';

  @override
  String get gamePaused => 'Oyun duraklatıldı';

  @override
  String get gameResume => 'Devam et';

  @override
  String gameScoreSemantics(int score) {
    return 'Puan $score';
  }

  @override
  String gameCombo(int n) {
    return 'Kombo ×$n';
  }

  @override
  String gameLevel(int n) {
    return 'Seviye $n';
  }

  @override
  String gameLives(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count can',
      one: '1 can',
      zero: 'Can kalmadı',
    );
    return '$_temp0';
  }

  @override
  String runGameTitle(String name) {
    return '$name Zıplıyor';
  }

  @override
  String runGameHint(String name) {
    return '$name zıplasın diye ekrana dokun';
  }

  @override
  String runGameHit(String name) {
    return '$name çarptı!';
  }

  @override
  String runGameSeedsSemantics(int count) {
    return 'Tohum $count';
  }

  @override
  String get sortGameTitle => 'Zado Sıralıyor';

  @override
  String get sortGameHint =>
      'Herhangi bir yöne kaydır ya da okları kullan ve aynı tohumları birleştir';

  @override
  String get sortGameDaily => 'Günün bulmacası';

  @override
  String get sortGameStuck => 'Hamle kalmadı';

  @override
  String get sortGameLeft => 'Sol';

  @override
  String get sortGameRight => 'Sağ';

  @override
  String get sortGameUp => 'Yukarı';

  @override
  String get sortGameDown => 'Aşağı';

  @override
  String sortGameTile(int value) {
    return '$value. seviye tohum';
  }

  @override
  String sortGameStage(int stage) {
    return '$stage. aşama';
  }

  @override
  String get starGameTitle => 'Yıldızları Yakala';

  @override
  String starGameHint(String name) {
    return 'Yıldızları yakalamak için $name karakterini sağa sola sürükle';
  }

  @override
  String get starGameOver => 'Yıldızlar kaçtı';

  @override
  String shopWorldEyebrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count şey eksik',
      one: '1 şey eksik',
      zero: 'Eksik yok',
    );
    return '$_temp0';
  }

  @override
  String shopWorldStores(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dükkandan',
      one: '1 dükkandan',
    );
    return '$_temp0';
  }

  @override
  String get shopWorldAnyStore => 'Herhangi bir dükkandan';

  @override
  String get shopWorldDone => 'Liste boş';

  @override
  String get shopGroupAnyStore => 'Herhangi bir dükkan';

  @override
  String shopPantryCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kilerde $count ürün',
      one: 'Kilerde 1 ürün',
      zero: 'Kiler boş',
    );
    return '$_temp0';
  }

  @override
  String apptWorldToday(String weekday) {
    return 'Bugün $weekday';
  }

  @override
  String apptWorldNext(String title, String when) {
    return '$title $when';
  }

  @override
  String get apptWorldNone => 'Yaklaşan bir şey yok';

  @override
  String get apptNextLabel => 'Sıradaki';

  @override
  String get apptInNow => 'şimdi';

  @override
  String apptInMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dakika sonra',
      one: '1 dakika sonra',
    );
    return '$_temp0';
  }

  @override
  String apptInHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saat sonra',
      one: '1 saat sonra',
    );
    return '$_temp0';
  }

  @override
  String apptInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün sonra',
      one: '1 gün sonra',
    );
    return '$_temp0';
  }

  @override
  String phEyebrowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ilaç',
      one: '1 ilaç',
    );
    return '$_temp0';
  }

  @override
  String get phFamilyEyebrow => 'Aile eczanesi';

  @override
  String phMemberState(String name) {
    return '$name programı';
  }

  @override
  String get phNoDosesToday => 'Bugün doz yok';

  @override
  String phDoseDueNow(String name) {
    return '$name için doz zamanı';
  }

  @override
  String phNextDose(String when) {
    return 'Sıradaki doz $when';
  }

  @override
  String phDoseMissedLine(String name) {
    return '$name dozunu kaçırdın';
  }

  @override
  String get phDosesDone => 'Bugünün dozları tamam';

  @override
  String get phPeriodMorning => 'sabah';

  @override
  String get phPeriodNoon => 'öğlen';

  @override
  String get phPeriodAfternoon => 'öğleden sonra';

  @override
  String get phPeriodNight => 'gece';

  @override
  String phClockWords(String hour, String minutes, String period) {
    return '$period $hour$minutes';
  }

  @override
  String get phDoseTaken => 'Alındı';

  @override
  String get phDoseDue => 'Şimdi alınmalı';

  @override
  String get phDoseMissed => 'Kaçırıldı';

  @override
  String get phDoseUpcoming => 'Yaklaşıyor';

  @override
  String get phDoseSnoozed => 'Ertelendi';

  @override
  String get phDosePassed => 'Saati geçti';

  @override
  String get phSnooze => 'Sonra';

  @override
  String get phTake => 'Al';

  @override
  String get phTakeFor => 'Alındı işaretle';

  @override
  String phForPerson(String name) {
    return '$name için';
  }

  @override
  String get phCourseDone => 'Kür bitti';

  @override
  String phExpiredAgo(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün önce tarihi geçti',
      one: '1 gün önce tarihi geçti',
    );
    return '$_temp0';
  }

  @override
  String phExpiresIn(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün içinde tarihi doluyor',
      one: '1 gün içinde tarihi doluyor',
    );
    return '$_temp0';
  }

  @override
  String phRemaining(int count, String unit) {
    return '$count $unit kaldı';
  }

  @override
  String phSupplyDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün yeter',
      one: '1 gün yeter',
      zero: 'Bir günden az yeter',
    );
    return '$_temp0';
  }

  @override
  String get phDelete => 'Sil';

  @override
  String get phBadDoseTime => 'Bir doz saati anlaşılmıyor — düzelt';

  @override
  String get phNoSchedule => 'Saat yok — hatırlatmayacağım';

  @override
  String get phSetTimes => 'Saatleri ayarla';

  @override
  String get phConfirmQtyBadge => 'Miktar onay bekliyor';

  @override
  String get phTakeDose => 'Doz al';

  @override
  String get phRefill => 'Yeniden al';

  @override
  String get phToShopping => 'Alışverişe ekle';

  @override
  String get phHowMuchLeft => 'Gerçekte ne kadar kaldı?';

  @override
  String phAddedToShopping(String name) {
    return '$name alışveriş listesine eklendi';
  }

  @override
  String get phDosesToday => 'Bugünün dozları';

  @override
  String get phNoDosesLeft => 'Bugün için doz kalmadı.';

  @override
  String get phNoTimesYet =>
      'Henüz hiçbir ilacın saati yok — aşağıdan birine saat belirle, hatırlatayım.';

  @override
  String get phLoadFailed => 'İlaçlar yüklenemedi';

  @override
  String get phEmptyTitle => 'Henüz ilaç yok';

  @override
  String get phPullRetry => 'Tekrar denemek için aşağı çek.';

  @override
  String get phEmptyGuide =>
      'Düğmeyle ekle, kutusunu fotoğrafla ya da Zad\'a \"Sabah akşam birer tablet Concor kullanıyorum\" de; saatleriyle kaydetsin.';

  @override
  String get phMedicines => 'İlaçlar';

  @override
  String phTimesTitle(String name) {
    return '$name saatleri';
  }

  @override
  String get phTimesHint =>
      'Her saatte hatırlatırım ve dozu tek dokunuşla kaydedebilirsin.';

  @override
  String get phSaveTimes => 'Saatleri kaydet';

  @override
  String get phAdherence => 'Doz uyumu';

  @override
  String get phAdherenceWaiting => 'İlk dozu bekliyor';

  @override
  String get phCountTotal => 'İlaçlar';

  @override
  String get phCountExpiring => 'Tarihi yaklaşan';

  @override
  String get phCountLow => 'Stoku az';

  @override
  String phExpiredBanner(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tarihi geçmiş ilaç — güvenle imha et',
      one: '1 tarihi geçmiş ilaç — güvenle imha et',
    );
    return '$_temp0';
  }

  @override
  String get phExpiringHeading => 'Tarihi yaklaşıyor — güvenle imha et';

  @override
  String get phCostSpending => 'Bu ayki sağlık harcaması';

  @override
  String get phCostBoxes => 'İlaç kutusu fiyatları';

  @override
  String get phTabMe => 'Ben';

  @override
  String get phTabMember => 'Üye';

  @override
  String get phMemberFallback => 'üye';

  @override
  String phHeadNote(String name) {
    return 'Aile reisisin — $name programını görür, düzenler ve yardım ettiysen bir dozu işaretlersin';
  }

  @override
  String phReadOnlyNote(String name) {
    return '$name programı yalnızca takip içindir — aile reisi düzenler';
  }

  @override
  String phAddFor(String name) {
    return '$name için ilaç';
  }

  @override
  String phMemberLoadFailed(String name) {
    return '$name ilaçları yüklenemedi';
  }

  @override
  String get phMemberEmptyTitle => 'Henüz görebileceğin ilaç yok';

  @override
  String get phMemberEmptyGuide =>
      'Herkesin ilaçları onay verince burada görünür — Ailem bölümündeki sayfasından takip isteği gönder';

  @override
  String phMemberDoses(String name) {
    return '$name bugünkü dozları';
  }

  @override
  String get phEdit => 'Düzenle';

  @override
  String phEditTitle(String name) {
    return '$name ilacını düzenle';
  }

  @override
  String get phPhoto => 'İlaç fotoğrafla';

  @override
  String get phAdd => 'Ekle';

  @override
  String get phScanUnclear => 'Kutu net okunamadı — daha iyi bir açıyla dene';

  @override
  String get phScanOk => 'İlaç bilgileri okundu';

  @override
  String get phScanReading => 'İlaç kutusu yapay zeka ile okunuyor...';

  @override
  String get phScanBtn => 'Kutuyu kamerayla tara';

  @override
  String get phAddTitle => 'İlaç ekle';

  @override
  String get phReviewTitle => 'İlacı gözden geçir';

  @override
  String get phReadFromBox =>
      'Kutudan okundu — kaydetmeden önce yanlışları düzelt.';

  @override
  String get phFieldName => 'İlaç adı';

  @override
  String get phCareTitle => 'Hatırlatmalar kime gitsin?';

  @override
  String get phCareHint =>
      'Doz ve kaçırılan doz hatırlatmaları o kişiye gider ve ilacın kimin olduğunu söyler. Seçim yapmazsan sende kalır.';

  @override
  String phCareFor(String person) {
    return '$person ilaçları';
  }

  @override
  String get phCarePending =>
      'Onay bekleniyor — o zamana kadar hatırlatmalar sende';

  @override
  String get phCareAccepted => 'Kabul edildi — hatırlatmalar oraya gidiyor';

  @override
  String get phCareDeclined => 'Reddedildi — hatırlatmalar sende kalıyor';

  @override
  String phCareRequest(String owner, String person) {
    return '$owner, $person ilaçlarının hatırlatmalarıyla ilgilenmeni istedi';
  }

  @override
  String phCareMine(String person) {
    return '$person ilaçlarının hatırlatmalarıyla sen ilgileniyorsun';
  }

  @override
  String get phCareOwner => 'Aile reisi';

  @override
  String get phCareAccept => 'Kabul et';

  @override
  String get phCareReject => 'Yapamam';

  @override
  String get phCareStop => 'İlgilenmeyi bırak';

  @override
  String get phCareFailed =>
      'Kaydedilmedi — bağlantını kontrol edip tekrar dene';

  @override
  String get phFieldForWhom => 'Kimin için? (seninse boş bırak)';

  @override
  String get phHintPeople => 'Anne, Baba, Yusuf…';

  @override
  String get phFieldDosageNote => 'Kullanım notu (ör. yemekten sonra)';

  @override
  String get phFieldTimesOptional => 'Doz saatleri (isteğe bağlı)';

  @override
  String get phTimesNone => 'Saat yoksa hatırlatma yok — saatleri kendin seç.';

  @override
  String get phFieldAmount => 'Tutar';

  @override
  String phFieldAmountCur(String currency) {
    return 'Tutar ($currency)';
  }

  @override
  String get phMoreDetails => 'Daha fazla ayrıntı (isteğe bağlı)';

  @override
  String get phSave => 'Kaydet';

  @override
  String get phCancel => 'Vazgeç';

  @override
  String get phConfirm => 'Onayla';

  @override
  String get phPickTime => 'Doz saati seç';

  @override
  String get phAddTime => 'Saat ekle';

  @override
  String get phPickExpiry => 'Son kullanma tarihi — seçmek için dokun';

  @override
  String get phFieldQty => 'Kalan miktar';

  @override
  String get phFieldUnit => 'Birim';

  @override
  String get phFieldDailyCount => 'Günlük doz sayısı';

  @override
  String phFieldPerDose(String unit) {
    return 'Her dozda kaç $unit?';
  }

  @override
  String get phPresetMorning => 'Sabah';

  @override
  String get phPresetNoon => 'Öğlen';

  @override
  String get phPresetEvening => 'Akşam';

  @override
  String get phPresetBed => 'Yatmadan önce';

  @override
  String get phFieldIngredient => 'Etken madde';

  @override
  String get phFieldDosageFreq => 'Dozaj (ör. 8 saatte bir tablet)';

  @override
  String get phChronic => 'Kronik ilaç / aylık tekrarlayan reçete';

  @override
  String get phForFamilyMember => 'Hangi aile üyesi için';

  @override
  String get phNone => 'Yok';

  @override
  String phDeleteBody(String name) {
    return '\"$name\" eczaneden silinsin mi?';
  }

  @override
  String phQtyCurrent(String name, int count, String unit) {
    return '$name — kayıtlı miktar: $count $unit';
  }

  @override
  String get phPerDoseHelp =>
      'Bu olmadan stokun kaç gün yeteceğini hesaplayamam';

  @override
  String phRefillTitle(String name) {
    return '$name yeniden al';
  }

  @override
  String phAddedQty(String unit) {
    return 'Eklenen miktar ($unit)';
  }

  @override
  String get phPrice => 'Fiyat';

  @override
  String get phExpiryDate => 'Son kullanma tarihi';

  @override
  String get phAlarmHint =>
      'Doz hatırlatmaları zamanında çalsın diye Ayarlar\'dan \"Kesin alarmlar\"ı aç';

  @override
  String get phErrNotHead =>
      'Aile üyesinin ilaçlarını yalnızca aile reisi düzenleyebilir.';

  @override
  String get phErrOffline =>
      'Şu anda internet yok — hiçbir şey kaydedilmedi. Gelince tekrar dene.';

  @override
  String get phErrNotFound => 'O ilaç artık yok — sayfayı yenile.';

  @override
  String get phErrDuplicate => 'Bu üyenin zaten aynı adda bir ilacı var.';

  @override
  String get phErrRejected => 'Sunucu kaydetmeyi reddetti. Tekrar dene.';

  @override
  String get tasEyebrow => '33\'te bir çiçek · 99\'da bir ağacın yeni aşaması';

  @override
  String tasStateLine(int count, int flowers) {
    return '$count tesbih · $flowers çiçek';
  }

  @override
  String get tasStateEmpty => 'İlk tesbihini çek, çiçekler açsın';

  @override
  String get tasTabMine => 'Bahçem';

  @override
  String get tasTabFamily => 'Aile ağaçları';

  @override
  String get tasTabChallenges => 'Meydan okumalar';

  @override
  String get tasStage1 => 'Tohum';

  @override
  String get tasStage2 => 'Filiz';

  @override
  String get tasStage3 => 'Fidan';

  @override
  String get tasStage4 => 'Ağaç';

  @override
  String get tasStage5 => 'Meyve veren ağaç';

  @override
  String get tasStatLevel => 'Aşama';

  @override
  String tasStatLevelValue(int level) {
    return '$level/5';
  }

  @override
  String get tasStatTotal => 'Toplam';

  @override
  String get tasStatStreak => 'Seri';

  @override
  String get tasStatFlowers => 'Çiçekler';

  @override
  String get tasStatSession => 'Bu oturum';

  @override
  String tasNext(int score, int next) {
    return 'Sonraki aşama için $score / $next';
  }

  @override
  String get tasComplete => 'Tamamlandı!';

  @override
  String tasStreakDays(int days) {
    return 'Arka arkaya $days gün';
  }

  @override
  String get tasTapLabel => 'Say';

  @override
  String get tasReset => 'Sıfırla';

  @override
  String get tasCycle => 'Tur';

  @override
  String get tasLevelUp => 'Ağacın büyüdü!';

  @override
  String get tasBloom => 'Yeni bir çiçek açtı!';

  @override
  String tasSeedsGranted(int seeds) {
    return '+$seeds tohum';
  }

  @override
  String tasMyTrees(int count) {
    return 'Ağaçlarım ($count)';
  }

  @override
  String get tasNewTree => 'Yeni ağaç';

  @override
  String get tasNoTreeTitle => 'Henüz ağaç yok';

  @override
  String get tasNoTreeMsg => 'İlk ağacını dik ve saymaya başla.';

  @override
  String get tasTreeNameLabel => 'Ağacın adı';

  @override
  String get tasRenameTitle => 'Ağaca ad ver';

  @override
  String get tasNewTreeHint => 'Bahçene yeni bir ağaç ekle!';

  @override
  String get tasTreeNameExample => 'ör. elma ağacı';

  @override
  String get tasCancel => 'Vazgeç';

  @override
  String get tasSave => 'Kaydet';

  @override
  String get tasAdd => 'Ekle';

  @override
  String get tasLeaderboard => 'Sıralama';

  @override
  String get tasShare => 'Sıralamayı paylaş';

  @override
  String get tasNoTreesTitle => 'Henüz ağaç yok';

  @override
  String get tasNoTreesMsg =>
      'Aileden biri saymaya başlar başlamaz ağacı burada görünür.';

  @override
  String tasMemberTrees(int trees, int mature) {
    return '$trees ağaç | $mature meyve veriyor';
  }

  @override
  String get tasUnit => 'tesbih';

  @override
  String get tasChallengesTitle => 'Aile meydan okumaları';

  @override
  String get tasChallengesTagline => 'Aileni saymaya davet et!';

  @override
  String get tasNewChallenge => 'Yeni meydan okuma';

  @override
  String get tasNoChallengesTitle => 'Şu anda meydan okuma yok';

  @override
  String get tasNoChallengesAdmin =>
      'Ailenin ilk meydan okumasını başlatmak için + düğmesine dokun.';

  @override
  String get tasNoChallengesMember =>
      'Yöneticiden yeni bir meydan okuma başlatmasını iste!';

  @override
  String get tasOngoing => 'Devam ediyor';

  @override
  String get tasChallengeTitleLabel => 'Meydan okuma başlığı';

  @override
  String get tasChallengeDescLabel => 'Açıklama (isteğe bağlı)';

  @override
  String get tasChallengeTargetLabel => 'Hedef (tesbih sayısı)';

  @override
  String get tasNightSky => 'Gece bahçesi';

  @override
  String get tasDaySky => 'Gündüz bahçesi';

  @override
  String txWorldEyebrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count işlem',
      one: '1 işlem',
      zero: 'Henüz işlem yok',
    );
    return '$_temp0';
  }

  @override
  String txWorldState(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tanesi kendiliğinden kaydedildi',
      one: '1 tanesi kendiliğinden kaydedildi',
      zero: 'Bugün kendiliğinden bir şey kaydedilmedi',
    );
    return '$_temp0';
  }

  @override
  String get txSourceBank => 'Banka mesajı';

  @override
  String txSourceBankNamed(String bank) {
    return '$bank · mesaj';
  }

  @override
  String get txSourceReceipt => 'Fotoğraflanan fiş';

  @override
  String get txSourceVoice => 'Sen söyledin';

  @override
  String get txSourceStatement => 'Ekstreden';

  @override
  String get txSourcePharmacy => 'Eczaneden yeniden alım';

  @override
  String get txSourceManual => 'Elle yazdın';

  @override
  String budgetWorldUntil(int day) {
    return 'Ayın $day. gününe kadar';
  }

  @override
  String budgetWorldDaysLeft(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün kaldı',
      one: '1 gün kaldı',
      zero: 'Son gün',
    );
    return '$_temp0';
  }

  @override
  String budgetWorldState(String amount, String perDay) {
    return '$amount kullanılabilir · günde $perDay';
  }

  @override
  String budgetWorldAvailable(String amount) {
    return '$amount kullanılabilir';
  }

  @override
  String statementWorldStateLess(int pct) {
    return 'Geçen ayın aynı günlerine göre %$pct daha az harcadın';
  }

  @override
  String statementWorldStateMore(int pct) {
    return 'Geçen ayın aynı günlerine göre %$pct daha çok harcadın';
  }

  @override
  String get statementWorldStateSame => 'Harcaman geçen ayla aynı seviyede';

  @override
  String get statementWorldStateNone =>
      'Paranın nereye gittiğini görmek için bir ekstre içe aktar';

  @override
  String get statementWorldBreakdownTitle =>
      'Paran nereden geliyor, nereye gidiyor';

  @override
  String get statementWorldIn => 'Gelir';

  @override
  String get statementWorldEmptyTitle => 'Bu ay henüz bir şey yok';

  @override
  String get statementWorldEmptyBody =>
      'Bir ekstre içe aktar ya da işlem kaydet; gelir ve harcamaların kategorilere göre burada görünsün.';

  @override
  String get statementPickBody =>
      'Ekstreni seç: banka uygulamandan bir PDF, bir fotoğraf ya da CSV dosyası. Zad kayıtları okur, ekstre bakiyesiyle karşılaştırır ve sen incelemeden hiçbir şey kaydedilmez.';

  @override
  String get statementReading => 'Ekstre okunuyor… uzun olanı bir dakika sürer';

  @override
  String get statementPickButton => 'Ekstre seç';

  @override
  String get statementMapIntro =>
      'Dosyadaki hangi sütunun ne olduğunu belirt — dosyalar bankadan bankaya değişir';

  @override
  String get statementMapDate => 'Tarih sütunu';

  @override
  String get statementMapTitle => 'Açıklama sütunu';

  @override
  String get statementMapAmount => 'Tutar sütunu';

  @override
  String get statementMapCategory => 'Kategori sütunu (isteğe bağlı)';

  @override
  String get statementMapInvert =>
      'Tutarın işaretini ters çevir (burada eksi para girişiyse)';

  @override
  String get statementMapContinue => 'İncelemeye devam et';

  @override
  String get statementMapNone => 'Yok';

  @override
  String statementMapColumnN(int n) {
    return '$n. sütun';
  }

  @override
  String statementPreviewCount(int rows, int checked) {
    return '$rows satır — $checked tanesi içe aktarma için seçili';
  }

  @override
  String get statementPreviewEmptyTitle => 'Dosyada işlem bulunamadı';

  @override
  String get statementPreviewEmptyBody =>
      'Dosya okundu ama içe aktarabileceğim satır yok — CSV ya da okunabilir PDF biçiminde bir ekstre olduğundan emin ol.';

  @override
  String get statementRowUnreadable =>
      'Bu satırın tarihi veya tutarı okunamadı';

  @override
  String get statementRowBalance =>
      'Ekstre bakiyesi bu satırla uyuşmuyor — tutarı kontrol et';

  @override
  String get statementCheckBalanced => 'Rakamlar ekstre bakiyesiyle uyuşuyor';

  @override
  String get statementCheckMismatch =>
      'Bazı rakamlar ekstre bakiyesiyle uyuşmuyor — o satırlar işaretsiz bırakıldı, incele';

  @override
  String get statementCheckUnknown =>
      'Ekstrede karşılaştıracak bakiye yok — içe aktarmadan önce her satırı incele';

  @override
  String statementDropped(String text, int n) {
    return '$text. $n satır okunamadı.';
  }

  @override
  String placesWorldEyebrow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gezi',
      one: '1 gezi',
      zero: 'Henüz gezi yok',
    );
    return '$_temp0';
  }

  @override
  String placesWorldState(int count, String alerts) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count mekan',
      one: '1 mekan',
      zero: 'Mekan yok',
    );
    String _temp1 = intl.Intl.selectLogic(alerts, {
      'on': 'sokak uyarıları açık',
      'other': 'sokak uyarıları kapalı',
    });
    return '$_temp0 · $_temp1';
  }

  @override
  String docsEyebrowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count belge',
      one: '1 belge',
    );
    return '$_temp0';
  }

  @override
  String get docsStateEmpty => 'Çekmece boş — ilk belgeni ekle';

  @override
  String docsStateNearest(String name, String status) {
    return 'En yakın: $name — $status';
  }

  @override
  String get docsPrivacy =>
      'Zad yalnızca belgenin türünü ve son geçerlilik tarihini saklar — numara ve fotoğraf yok — ve önceden hatırlatır.';

  @override
  String get docsDueOne => 'Bir belgenin yakında yenilenmesi gerekiyor';

  @override
  String docsDueMany(int count) {
    return '$count belgenin yakında yenilenmesi gerekiyor';
  }

  @override
  String get docsEmptyTitle => 'Henüz belge yok';

  @override
  String get docsEmptyMessage =>
      'Pasaportunu, kimliğini veya ehliyetini son geçerlilik tarihiyle ekle; Zad yenilemen için zamanında hatırlatsın. Ya da sohbette Zad\'a \"pasaportum 15 Mart 2027\'de bitiyor\" de.';

  @override
  String get docsAdd => 'Belge ekle';

  @override
  String get docsDelete => 'Sil';

  @override
  String docsExpires(String date) {
    return '$date tarihinde bitiyor';
  }

  @override
  String get docsSaveFailedEdit =>
      'Kaydedilmedi — aynı tür ve adda bir belge olabilir ya da çevrimdışısın.';

  @override
  String get docsSaveFailedAdd => 'Kaydedilmedi — bağlantını kontrol et.';

  @override
  String get docsDeleteFailed => 'Kaldırılmadı — bağlantını kontrol et.';

  @override
  String maintEyebrowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count cihaz',
      one: '1 cihaz',
    );
    return '$_temp0';
  }

  @override
  String get maintStateNone => 'Henüz kayıtlı bir şey yok';

  @override
  String get maintStateNoSchedule =>
      'Bir bakım aralığı belirle, Zad hatırlatsın';

  @override
  String maintStateNext(String name, String status) {
    return 'Sıradaki: $name — $status';
  }

  @override
  String maintStateOverdue(String name, int days) {
    return '$name $days gün gecikmiş';
  }

  @override
  String maintServiceOverdue(int days) {
    return '$days gün gecikmiş';
  }

  @override
  String maintServiceIn(int days) {
    return 'Bakıma $days gün';
  }

  @override
  String get maintServiceSoon => 'Bakım yaklaşıyor';

  @override
  String get maintWarrantyEnded => 'Garanti bitti';

  @override
  String maintWarrantyIn(int days) {
    return 'Garanti $days gün sonra bitiyor';
  }

  @override
  String get maintStatDevices => 'Cihazlar';

  @override
  String get maintStatSoon => 'Yaklaşan bakım';

  @override
  String get maintStatWarranty => 'Biten garanti';

  @override
  String maintOverdueBanner(int count) {
    return '$count cihazın bakım tarihi geçti';
  }

  @override
  String get maintEmptyTitle => 'Henüz cihaz yok';

  @override
  String get maintEmptyMessage =>
      'Klimayı, şofbeni veya arabayı ekle; Zad bakım ve garantisini hatırlatsın.';

  @override
  String get maintAdd => 'Cihaz ekle';

  @override
  String get maintServicedToday => 'Bugün bakım yapıldı';

  @override
  String get maintDelete => 'Sil';

  @override
  String get maintTechnicians => 'Güvendiğim ustalar';

  @override
  String get maintTechniciansHint =>
      'Denediğin bir ustayı ara veya WhatsApp\'tan yaz';

  @override
  String get maintAddFailed => 'Cihaz kaydedilmedi — bağlantını kontrol et.';

  @override
  String get notifMarkAllRead => 'Tümünü okundu say';

  @override
  String get notifAllRead => 'Hepsi okundu';

  @override
  String achWorldState(int done, int total) {
    return '$total başarımdan $done tanesi';
  }

  @override
  String achLevel(int level) {
    return 'Seviye $level';
  }

  @override
  String achLevelPoints(int points, int next) {
    return '$points/$next puan';
  }

  @override
  String get achOnTrack => 'Doğru yoldasın!';

  @override
  String get achContributions => 'Katkılar';

  @override
  String get achStreak => 'Seri';

  @override
  String get achShelf => 'Başarımlar';

  @override
  String get achNext => 'Sıradaki başarım';

  @override
  String get achLocked => 'Kilitli';

  @override
  String get achLoadFailed => 'Başarımlar yüklenemedi';

  @override
  String get achLoadFailedHint => 'Bağlantını kontrol edip tekrar dene';

  @override
  String get achRetry => 'Tekrar dene';

  @override
  String get pricesEyebrow => 'Fiyat panosu';

  @override
  String get pricesWorldNeutral => 'İnsanların bildirdiği piyasa fiyatları';

  @override
  String get pricesWorldFlat => 'Bugün fiyatlar sabit';

  @override
  String pricesWorldUp(String name) {
    return '$name yükseliyor';
  }

  @override
  String pricesWorldDown(String name) {
    return '$name düşüyor';
  }

  @override
  String pricesWorldUpDown(String up, String down) {
    return '$up yükseliyor, $down düşüyor';
  }

  @override
  String get pricesMine => 'Bildirimlerin';

  @override
  String get pricesReportNew => 'Fiyat bildir';

  @override
  String get pricesCheapestTitle => 'Yakınında en ucuz';

  @override
  String get pricesCheapestNote =>
      'Son 14 günün Zad topluluk bildirimlerinden — resmi fiyat değil';

  @override
  String get pricesCityLabel => 'Şehir veya bölge (isteğe bağlı)';

  @override
  String get pricesSearch => 'Ara';

  @override
  String get pricesFetchFailed => 'Fiyatlar şu anda alınamadı';

  @override
  String get pricesFetchFailedHint => 'Bağlantını kontrol edip tekrar dene';

  @override
  String get pricesRetry => 'Tekrar dene';

  @override
  String get pricesNoReportsTitle => 'Burada henüz bildirim yok';

  @override
  String get pricesNoReportsHint =>
      'İlk fiyatı sen bildir — komşuların teşekkür edecek';

  @override
  String get pricesFirstReport => 'İlk fiyatı bildir';

  @override
  String pricesRowMeta(String where, int count) {
    return '$where · $count bildirim';
  }

  @override
  String get pricesTrendsTitle => 'Piyasandaki eğilimler';

  @override
  String pricesTrendsNote(int days) {
    return 'Ülkendeki birçok evin son $days günde aldığı veya listelediği şeyler — ad yok, mağaza yok';
  }

  @override
  String get pricesTrendsNoMarket => 'Önce ülkeni seç';

  @override
  String get pricesTrendsNoMarketHint => 'Eğilimler ülke bazında hesaplanır.';

  @override
  String get pricesTrendsEmpty => 'Piyasanda henüz eğilim yok';

  @override
  String pricesTrendsEmptyHint(int homes) {
    return 'Bir ürün, en az $homes farklı ev onu aldığında veya listelediğinde burada görünür — böylece kimse alışverişinden tanınamaz. Taradığın her fiş o günü yaklaştırır.';
  }

  @override
  String get pricesTrendUp => 'Yükseliyor';

  @override
  String get pricesTrendDown => 'Düşüyor';

  @override
  String get pricesTrendFlat => 'Sabit';

  @override
  String get pricesTrendFresh => 'Yeni';

  @override
  String pricesHomes(int n) {
    return '$n ev';
  }

  @override
  String get pricesTopTitle => 'En çok katkı verenler';

  @override
  String get pricesTopNone => 'Henüz katkı yok';

  @override
  String get pricesTopNoneHint =>
      'Piyasada gördüğün ilk fiyatı bildir — bildirimin burada görünür ve komşuların en ucuz yeri bulmasına yardım eder.';

  @override
  String pricesContributor(int rank) {
    return '$rank. katkı veren';
  }

  @override
  String pricesContribCount(int n) {
    return '$n bildirim';
  }

  @override
  String get profileGroupMe => 'Ben ve Zad';

  @override
  String get profileGroupAccount => 'Hesap ve aile';

  @override
  String get profileGroupMoney => 'Para';

  @override
  String get profileGroupPlan => 'Yol arkadaşı ve plan';

  @override
  String get profilePlanFree => 'Ücretsiz';

  @override
  String get profilePlanBasic => 'Temel';

  @override
  String get profilePlanPlus => 'Plus';

  @override
  String get profilePlanUltra => 'Aile';

  @override
  String get profileSettingsTitle => 'Ayarlar';

  @override
  String get profileSettingsSubtitle => 'Limit, sesler, reklamlar ve gizlilik';

  @override
  String get settingsWorldTitle => 'Ayarlar';

  @override
  String get settingsGroupMoney => 'Para';

  @override
  String get settingsGroupCompanion => 'Yol arkadaşın';

  @override
  String get settingsGroupSounds => 'Sesler ve dil';

  @override
  String get settingsGroupPrivacy => 'Reklamlar ve gizlilik';

  @override
  String get settingsGroupAccount => 'Hesap';

  @override
  String get settingsAdsTitle => 'Reklamlar';

  @override
  String get settingsAdsBody =>
      'Sana göre kişiselleştirilsin mi? Seçimini istediğin zaman değiştir';

  @override
  String get settingsAdsUnavailable => 'Şu anda gizlilik seçeneği yok';

  @override
  String get crowdSharingTitle => 'Fiyatlarını toplulukla paylaş';

  @override
  String get crowdSharingBody =>
      'Bildirdiğin fiyatlar ve alışveriş listendeki ürünler en ucuz fiyatları ve eğilimleri besler. İlaç ve sağlık ürünleri asla katılmaz. Kapatırsan verilerin bir sonraki yenilemeden itibaren ortak rakamlardan çıkar. Hiçbir şey silinmez.';

  @override
  String get crowdSharingSaveFailed =>
      'Bu şu anda kaydedilemedi. Çevrimiçiyken tekrar dene.';

  @override
  String get settingsTermsTitle => 'Şartlar ve koşullar';

  @override
  String get settingsTermsBody => 'Kullanım ve gizlilik politikası';

  @override
  String get worldLabelHome => 'Ana sayfa';

  @override
  String homeGreetDawn(String name) {
    return 'Günaydın, $name';
  }

  @override
  String homeGreetMorning(String name) {
    return 'Merhaba, $name';
  }

  @override
  String homeGreetNoon(String name) {
    return 'İyi günler, $name';
  }

  @override
  String homeGreetEvening(String name) {
    return 'İyi akşamlar, $name';
  }

  @override
  String homeGreetNight(String name) {
    return 'Sakin bir gece, $name';
  }

  @override
  String homeStateMoney(String amount, String currency, String days) {
    return '$amount $currency kullanılabilir · $days';
  }

  @override
  String get homeStateIdle => 'Tüm evin tek yerde';

  @override
  String get homeWorldsTitle => 'Dünyaların';

  @override
  String get homeWorldsHint => 'Evinin her parçası yerli yerinde';

  @override
  String get homeTodayTitle => 'Bugün evinde';

  @override
  String get homeTodayEmpty => 'Yaklaşan eksik, doz veya yenileme yok';

  @override
  String get homeTodayEmptyHint =>
      'Sakin bir gün. Seni gerektiren her şey burada görünür.';

  @override
  String get homeTodayShortTitle => 'Azalanlar';

  @override
  String homeTodayShortSub(String name, int count) {
    return '$count ürün · ilki $name';
  }

  @override
  String get homeGreetDawnAnon => 'Günaydın';

  @override
  String get homeGreetMorningAnon => 'Merhaba';

  @override
  String get homeGreetNoonAnon => 'İyi günler';

  @override
  String get homeGreetEveningAnon => 'İyi akşamlar';

  @override
  String get homeGreetNightAnon => 'Sakin bir gece';

  @override
  String get tasbihaHomeStart => 'İlk tesbihinle bahçeni dik';

  @override
  String tasbihaHomeMature(int score) {
    return 'Tamamen büyüdü · $score tesbih';
  }

  @override
  String get amazonShopEmoji => 'Amazon\'dan al';

  @override
  String get homeCareTitle => 'Aboneliklerin ve ilaçların';

  @override
  String compEyebrow(int level) {
    return 'Seviye $level';
  }

  @override
  String compStateAsleep(String name) {
    return '$name uyuyor — uyandırmak için okşa';
  }

  @override
  String compStateMissions(int n) {
    return 'Bugünün $n görevi kaldı';
  }

  @override
  String compStateAllDone(String name) {
    return '$name mutlu — bugünün tüm görevleri tamam';
  }

  @override
  String get compAsleepLine => 'Zzz… uyanmam için okşa.';

  @override
  String compPet(String name) {
    return '$name karakterini okşa';
  }

  @override
  String get compUnreachableTitle => 'Yol arkadaşına ulaşılamıyor';

  @override
  String get compUnreachableMsg =>
      'Giriş yaptığından ve çevrimiçi olduğundan emin olup geri gel.';

  @override
  String get compRetry => 'Tekrar dene';

  @override
  String compLevel(int level) {
    return 'Seviye $level';
  }

  @override
  String compXpOf(int xp, int need) {
    return '$xp/$need';
  }

  @override
  String get compStatStreak => 'gün üst üste';

  @override
  String get compStatSeeds => 'tohum';

  @override
  String get compStatToday => 'bugünkü puan';

  @override
  String get compMissionsTitle => 'Günün görevleri';

  @override
  String get compMissionLog => 'Bir gider veya gelir kaydet';

  @override
  String get compMissionHome => 'Kileri veya alışveriş listesini güncelle';

  @override
  String get compMissionScan => 'Fiş tara';

  @override
  String compXpGain(int n) {
    return '+$n';
  }

  @override
  String compMissionsAllDone(int n) {
    return 'Üçü de tamam! Bugün $n tohum kazandın.';
  }

  @override
  String compMissionsReward(int n) {
    return 'Üçünü bitir, $n tohum al.';
  }

  @override
  String get compWeekTitle => 'Bu haftanın meydan okuması';

  @override
  String compWeekDone(int days) {
    return 'Tamam! Bu hafta $days gün kayıt yaptın';
  }

  @override
  String compWeekLeft(int goal, int left) {
    return '7 günün $goal tanesinde gider kaydet — $left kaldı.';
  }

  @override
  String compJourney(String name) {
    return '$name yolculuğu';
  }

  @override
  String compMaxStage(String name) {
    return '$name en üst aşamaya ulaştı: evin bilgesi.';
  }

  @override
  String compSoon(String next) {
    return 'Yakında $next olacak!';
  }

  @override
  String compNeeds(String next, String what) {
    return '$next olmak için: $what.';
  }

  @override
  String compNeedLevel(int n) {
    return 'seviye $n';
  }

  @override
  String compNeedAge(int n, int left) {
    return '$n günlük olmak ($left kaldı)';
  }

  @override
  String get compNeedJoin => ' ve ';

  @override
  String get compWardrobe => 'Gardırop';

  @override
  String get compTabPersona => 'Karakterler';

  @override
  String get compTabOutfit => 'Kıyafetler';

  @override
  String get compTabBackground => 'Arka planlar';

  @override
  String compTakeOff(String outfit) {
    return '$outfit çıkar';
  }

  @override
  String get compWorn => 'Üzerinde';

  @override
  String get compWear => 'Giy';

  @override
  String get compLocked => 'Kilitli';

  @override
  String compOrUsd(String price) {
    return 'veya $price';
  }

  @override
  String compBuyTitle(String name) {
    return '$name alınsın mı?';
  }

  @override
  String compBuyBody(int price) {
    return '$price tohum harcanacak ve sonsuza dek senin olacak.';
  }

  @override
  String get compBuyNo => 'Şimdi değil';

  @override
  String get compBuyYes => 'Al';

  @override
  String compBought(String name) {
    return 'Tebrikler! $name senin';
  }

  @override
  String compMissing(String n) {
    return '$n tohumun eksik — ulaşmak için bugünün görevlerini bitir.';
  }

  @override
  String get compCodeTitle => 'Arkadaşının kodu';

  @override
  String get compCancel => 'Vazgeç';

  @override
  String get compConfirm => 'Onayla';

  @override
  String get compEnterCode => 'Bir arkadaşının kodu mu var? Buraya gir';

  @override
  String get compCodeOk =>
      'Tamam! İlk giderini kaydet, sen de arkadaşın da tohum alın';

  @override
  String get compReasonNotOwned => 'Henüz senin değil — önce kilidini aç.';

  @override
  String get compReasonOwned => 'Zaten senin.';

  @override
  String get compReasonSeason => 'Yalnızca kendi sezonunda görünür.';

  @override
  String get compReasonNotForSeeds => 'Tohumla satılmıyor.';

  @override
  String get compReasonWrongCode => 'O kod doğru değil — tekrar kontrol et.';

  @override
  String get compReasonClaimed => 'Zaten bir arkadaşının kodunu girdin.';

  @override
  String get compReasonTooLate =>
      'Arkadaş kodu yalnızca ilk 14 günde girilebilir.';

  @override
  String get compReasonTooMany =>
      'Çok fazla deneme — bir saat sonra tekrar dene.';

  @override
  String get compReasonOffline => 'Şu anda bağlantı yok — tekrar dene.';

  @override
  String get compPlayUnavailable => 'Google Play bu telefonda kullanılamıyor.';

  @override
  String get compPlayNotOnPlay => 'Henüz Google Play\'de değil — tohumla dene.';

  @override
  String get compPlayFailed => 'Satın alma tamamlanmadı — tekrar dene.';

  @override
  String get compSeedShopTitle => 'Acelen mi var? Tohum yükle';

  @override
  String get compSeedShopBody =>
      'Tohumlar alışkanlıklarından ücretsiz gelir; bu, beklemek istemeyenler için.';

  @override
  String compAllCharacters(String price) {
    return 'Tüm karakterler birden · $price';
  }

  @override
  String get compInviteTitle => 'Arkadaşlarını davet et';

  @override
  String get compInviteBody =>
      'İlk giderini kaydeden her arkadaş = sana 200, ona 100 tohum. Bir arkadaş Felfool\'u, üç arkadaş mezuniyet kepini ve ekip arka planını açar.';

  @override
  String get compInviteCopy => 'Kodu kopyala';

  @override
  String get compInviteCopied => 'Kod kopyalandı';

  @override
  String get compInviteSend => 'Gönder';

  @override
  String get compInviteSubject => 'Zad\'ı dene';

  @override
  String compInviteCount(int n) {
    return 'Kaydolan: $n';
  }

  @override
  String compInvitePending(int n) {
    return 'İlk gideri bekleyen: $n';
  }

  @override
  String get compHowTitle => 'Yol arkadaşı nasıl büyür?';

  @override
  String get compHowXp =>
      'Puanlar yalnızca alışkanlıklarından gelir: gider +10, fiş +20, kiler veya liste +5, seri günü +25, yeni aile üyesi +200.';

  @override
  String get compHowSeeds =>
      'Tohumlar: her yeni seviye +50, üç günlük görev +30, 7 gün üst üste +100, 30 gün +300.';

  @override
  String get compHowAi =>
      'Tohumlar yalnızca gardırop içindir — yapay zeka hakkına dönüşmez.';

  @override
  String get compHowSleep =>
      'İki gün uzak kalırsan uyur. Geri dön, bir hediyeyle mutlu uyansın.';

  @override
  String get compHowKind => 'Sana asla kızmaz ve asla seviye düşürmez.';

  @override
  String get gamesWorldEmpty => 'Henüz oynamadın';

  @override
  String get gamesWorldEmptyHint =>
      'Herhangi bir oyunla başla — ilk turun serini başlatır ve tohum kazandırır.';

  @override
  String offersEyebrowMine(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Bildirimlerinden $count tane',
      one: 'Bildirimlerinden 1 tane',
    );
    return '$_temp0';
  }

  @override
  String offersStateCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count geçerli teklif',
      one: '1 geçerli teklif',
    );
    return '$_temp0';
  }

  @override
  String get offersStateEmpty => 'Şu anda geçerli teklif yok';

  @override
  String get offersMineTitle => 'Bildirimlerinden';

  @override
  String get offersPartnerTitle => 'Ülken için kuponlar';

  @override
  String get offersCopy => 'Kopyala';

  @override
  String offersCopied(String code) {
    return '$code kodu kopyalandı';
  }

  @override
  String get offersNoCode => 'Kod gerekmez';

  @override
  String get offersExpiresToday => 'Bugün bitiyor';

  @override
  String offersExpiresInDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün sonra bitiyor',
      one: 'Yarın bitiyor',
    );
    return '$_temp0';
  }

  @override
  String offersPercentOff(String percent) {
    return '%$percent indirim';
  }

  @override
  String offersAmountOff(String amount, String currency) {
    return '$amount $currency indirim';
  }

  @override
  String get offersFallbackTitle => 'Özel teklif';

  @override
  String get offersEmptyTitle => 'Geçerli teklif yok';

  @override
  String get offersEmptyMessage =>
      'Ülken için bir kupon çıktığında ya da bir alışveriş uygulaması indirim bildirimi gönderdiğinde buraya düşer. Yenilemek için aşağı çek.';

  @override
  String get offersOpenFailed => 'Teklif açılamadı';

  @override
  String get worldLabelFamily => 'Aile';

  @override
  String get familyWorldNone => 'Henüz aile yok';

  @override
  String familyWorldChores(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Sırada $count görev',
      one: 'Sırada 1 görev',
    );
    return '$_temp0';
  }

  @override
  String familyWorldRequests(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Seni bekleyen $count para isteği',
      one: 'Seni bekleyen 1 para isteği',
    );
    return '$_temp0';
  }

  @override
  String get familyLoadingTitle => 'Ailen aranıyor';

  @override
  String get familyLoadingMessage =>
      'İlk seferde internet gerekir. Uzun sürerse aşağı çek.';

  @override
  String get familyRetry => 'Tekrar dene';

  @override
  String get familyWelcomeTitle => 'Zad ailene hoş geldin';

  @override
  String get familyWelcomeBody =>
      'Yeni bir aile kurup yöneticisi ol ya da davet koduyla var olan birine katıl.';

  @override
  String get familyCreateButton => 'Yönetici olarak yeni aile kur';

  @override
  String get familyJoinButton => 'Aileye katıl';

  @override
  String get familyAliasCardTitle => 'Ailedeki adın';

  @override
  String get familyAliasLabel => 'Ailedeki adın (isteğe bağlı)';

  @override
  String get familyAliasHint => 'Örneğin: Ahmet';

  @override
  String get familyJoinCardTitle => 'Davet kodun mu var?';

  @override
  String get familyCodeLabel => 'Davet kodu';

  @override
  String get familyCodeHint => 'Örneğin: ZAD-1234';

  @override
  String get familyJoinPasteLink =>
      'Davet bağlantın mı var? Katılma penceresini aç';

  @override
  String get familyChatCardTitle => 'Aile sohbeti';

  @override
  String get familyChatCardEmpty => 'Ailenin ilk mesajını başlat';

  @override
  String get familyChatCardYou => 'Sen';

  @override
  String get familyChatCardMedia => 'Ek';

  @override
  String familyChatCardTyping(String name) {
    return '$name yazıyor…';
  }

  @override
  String familyChatOnlineCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kişi çevrimiçi',
      one: '1 kişi çevrimiçi',
    );
    return '$_temp0';
  }

  @override
  String get familyAddTitle => 'Aileye birini ekle';

  @override
  String get familyAddLabel => 'Ekle';

  @override
  String get familySectionsTitle => 'Aile bölümleri';

  @override
  String get familyTabTasks => 'Görevler';

  @override
  String get familyTabMembers => 'Üyeler';

  @override
  String get familyTabGroceries => 'Market';

  @override
  String get familyTabKids => 'Çocuklar';

  @override
  String get familyTabGoals => 'Hedefler';

  @override
  String get familyToolSavings => 'Birikim fonları';

  @override
  String get familyToolAchievements => 'Başarımlar ve sıralama';

  @override
  String get familyToolTasbiha => 'Tesbih';

  @override
  String get familyFollowStarted => 'Takip başladı.';

  @override
  String get choreSaved => 'Kaydedildi.';

  @override
  String get chorePrefNotSaved =>
      'Kaydedilmedi. Başkasının tercihlerini yalnızca yönetici değiştirebilir.';

  @override
  String get chorePlanFailed => 'Görevler şu anda dağıtılamadı.';

  @override
  String get choreServerUnreachable => 'Sunucuya ulaşılamadı. Tekrar dene.';

  @override
  String get choreAdminsOnly => 'Görevleri yalnızca yönetici dağıtabilir.';

  @override
  String get choreNotOpen =>
      'Bu arada bir görev yapıldı ya da kaldırıldı. Yeniden dağıt.';

  @override
  String get chorePlanNotApplied => 'Dağıtım uygulanmadı.';

  @override
  String choreAssignedCount(int count) {
    return '$count görev atandı.';
  }

  @override
  String get choreMinutesLabel => 'Dakika olarak süre (isteğe bağlı)';

  @override
  String get choreMinutesHint => 'ör. 20';

  @override
  String get chorePrefsButton => 'Zaman ve tercihler';

  @override
  String get choreDistributeButton => 'Görevleri dağıt';

  @override
  String get chorePlanTitle => 'Görev dağılımı';

  @override
  String get chorePlanSubtitle =>
      'Her görevin süresine ve her üyenin zamanına ve zevkine göre.';

  @override
  String get chorePlanEmptyTitle => 'Dağıtılacak açık görev yok';

  @override
  String get chorePlanEmptyMessage =>
      'Önce görev ekle ya da üyelere daha çok zaman tanı.';

  @override
  String choreMinutesValue(int minutes) {
    return '$minutes dk';
  }

  @override
  String choreNoTimeFor(String titles) {
    return 'Şunlara kimsenin zamanı yok: $titles';
  }

  @override
  String choreLoadLine(String name, int minutes, int week) {
    return '$name: haftalık $week dakikanın $minutes dakikası';
  }

  @override
  String get choreApplyPlan => 'Uygula';

  @override
  String get chorePrefsTitle => 'Zaman ve tercihler';

  @override
  String get chorePrefsMember => 'Üye';

  @override
  String get chorePrefsMinutes => 'Haftada görevlere ayrılan dakika';

  @override
  String get chorePrefsMinutesHelper => '0 ile 2000 arası';

  @override
  String get chorePrefsLikes => 'Sevdiği görevler (virgülle ayır)';

  @override
  String get chorePrefsLikesHint => 'Süpürme, yemek yapma';

  @override
  String get chorePrefsDislikes => 'Sevmediği görevler (virgülle ayır)';

  @override
  String get chorePrefsDislikesHint => 'Bulaşık';

  @override
  String get choreCancel => 'Vazgeç';

  @override
  String get choreSave => 'Kaydet';

  @override
  String get guardEventsTitle => 'Zihin sağlığı';

  @override
  String get guardEventsEmptyTitle => 'Zad henüz hiçbir şeyi reddetmedi';

  @override
  String get guardEventsEmptyBody =>
      'Zad bir şeyi yazmayı reddettiğinde (yanlış tutar, olmayan bir ürün…) nedeni burada görünür.';

  @override
  String get guardEventsLast7Days => 'Son 7 gün';

  @override
  String get guardEventsNone7Days => 'Son 7 günde ret yok';

  @override
  String get guardEventsRecent => 'Son retler';

  @override
  String get guardEventsErrorTitle => 'Retler yüklenemedi';

  @override
  String get guardEventsErrorBody => 'Tekrar denemek için aşağı çek.';

  @override
  String get settingsGuardEventsSubtitle =>
      'Zad neyi yazmayı reddetti ve neden';

  @override
  String get guardReason_item_not_found => 'Bu kayıt hesabında yok';

  @override
  String get guardReason_member_not_found => 'Bu kişi hanenizde değil';

  @override
  String get guardReason_name_invalid =>
      'Ürün adı 2 ile 120 karakter arasında olmalı';

  @override
  String get guardReason_qty_not_positive => 'Miktar sıfırdan büyük olmalı';

  @override
  String get guardReason_qty_too_large =>
      'Miktar makul olmayacak kadar büyük — müşteriyle teyit et';

  @override
  String get guardReason_qty_negative => 'Miktar negatif olamaz';

  @override
  String get guardReason_category_unknown =>
      'Kategori bilinen kategorilerden biri değil';

  @override
  String get guardReason_expiry_bad_format =>
      'Son kullanma tarihi YYYY-AA-GG biçiminde olmalı';

  @override
  String get guardReason_expiry_before_purchase =>
      'Son kullanma tarihi bugünden önce — müşteriyle teyit et';

  @override
  String get guardReason_amount_invalid =>
      'Kullanılan miktar sıfırdan büyük olmalı';

  @override
  String get guardReason_amount_too_large =>
      'Kullanılan miktar makul olmayacak kadar büyük';

  @override
  String get guardReason_restock_mode_unknown =>
      'Tür temel ya da ara sıra olmalı';

  @override
  String get guardReason_already_purchased => 'Bu satırın üstü zaten çizilmiş';

  @override
  String get guardReason_member_not_granted =>
      'Bu kişi ailede değil ya da ilaçlarını takip etmene henüz onay vermedi';

  @override
  String get guardReason_patch_empty => 'Değiştirilecek bir şey yok';

  @override
  String get guardReason_patch_field_unknown =>
      'Bu alan buradan değiştirilemez';

  @override
  String get guardReason_dose_times_invalid =>
      'Doz saatleri SS:DD biçiminde, virgülle ayrılmış olmalı';

  @override
  String get guardReason_dose_count_invalid =>
      'Günlük doz sayısı 1 ile 24 arasında olmalı';

  @override
  String get guardReason_qty_invalid =>
      'Miktar 0 ile 10.000 arasında bir tam sayı olmalı';

  @override
  String get guardReason_dosage_too_long => 'Dozaj metni çok uzun';

  @override
  String get guardReason_dose_already_logged =>
      'Bu doz zaten kaydedilmiş — miktar tekrar düşülmedi';

  @override
  String get guardReason_amount_not_positive => 'Tutar pozitif bir sayı olmalı';

  @override
  String get guardReason_amount_over_cap =>
      'Bu tutar makul olmayacak kadar büyük — lütfen tekrar kontrol et';

  @override
  String get guardReason_title_invalid =>
      'İşlem için kısa bir açıklama yaz (en çok 80 karakter)';

  @override
  String get guardReason_title_guessed =>
      'Bu açıklama bir tahmin — kaydetmeden önce müşteriye paranın neye harcandığını sor';

  @override
  String get guardReason_txn_kind_unknown => 'Tür gider ya da gelir olmalı';

  @override
  String get guardReason_wallet_unknown =>
      'Cüzdan nakit, kart veya banka olmalı';

  @override
  String get guardReason_transfer_to_missing =>
      'Transferde paranın nereye gittiği belirtilmeli';

  @override
  String get guardReason_transfer_change_unsupported =>
      'Transfer düzenlenemez — yeni bir işlem olarak kaydet';

  @override
  String get guardReason_text_too_long => 'Kategori veya mağaza adı çok uzun';

  @override
  String get guardReason_for_person_invalid =>
      '“Kimin için” 1 ile 40 karakter arasında olmalı';

  @override
  String get guardReason_date_invalid =>
      'İşlem tarihi geçersiz, gelecekte ya da bir yıldan eski';

  @override
  String get guardReason_category_invalid =>
      'Kategori adı 2 ile 40 karakter arasında olmalı';

  @override
  String get guardReason_no_category_budget =>
      'Bu kategorinin zaten bir bütçe limiti yok';

  @override
  String get guardReason_subscription_title_invalid =>
      'Abonelik adı 2 ile 120 karakter arasında olmalı';

  @override
  String get guardReason_renewal_date_invalid =>
      'Yenileme tarihi YYYY-AA-GG biçiminde gerçek bir tarih olmalı';

  @override
  String get guardReason_billing_cycle_invalid =>
      'Faturalama dönemi MONTHLY veya YEARLY olmalı';

  @override
  String get guardReason_due_day_invalid =>
      'Son ödeme günü 1 ile 31 arasında olmalı';

  @override
  String get guardReason_is_active_invalid => 'Aktiflik true veya false olmalı';

  @override
  String get guardReason_debt_name_invalid =>
      'Borç adı 2 ile 120 karakter arasında olmalı';

  @override
  String get guardReason_minimum_invalid =>
      'Aylık asgari ödeme negatif olmayan bir sayı olmalı';

  @override
  String get guardReason_interest_invalid =>
      'Faiz oranı 0 ile 1.000 arasında olmalı';

  @override
  String get guardReason_balance_negative => 'Kalan bakiye negatif olamaz';

  @override
  String get guardReason_obligation_title_invalid =>
      'Yükümlülük adı 2 ile 120 karakter arasında olmalı';

  @override
  String get guardReason_obligation_kind_invalid =>
      'Yükümlülük türü kira, taksit, okul ücreti, fatura veya diğer olmalı';

  @override
  String get guardReason_recurrence_invalid =>
      'Tekrar aylık, üç aylık, yıllık veya bir kez olmalı';

  @override
  String get guardReason_installments_invalid =>
      'Taksit sayısı 1 ile 600 arasında bir tam sayı olmalı';

  @override
  String get guardReason_already_inactive =>
      'Bu yükümlülük zaten iptal edilmiş';

  @override
  String get guardReason_device_name_invalid =>
      'Cihaz adı 2 ile 120 karakter arasında olmalı';

  @override
  String get guardReason_device_category_invalid =>
      'Cihaz kategorisi çok uzun (en çok 60 karakter)';

  @override
  String get guardReason_day_invalid =>
      'Tarih YYYY-AA-GG biçiminde gerçek bir gün olmalı';

  @override
  String get guardReason_interval_invalid =>
      'Bakım aralığı pozitif tam gün sayısı olmalı';

  @override
  String get guardReason_cost_invalid =>
      'Maliyet makul bir aralıkta pozitif bir sayı olmalı';

  @override
  String get guardReason_kind_invalid => 'Tür bilinen türlerden biri değil';

  @override
  String get guardReason_holder_invalid =>
      'Belge sahibinin adında fazladan boşluk olmamalı ve en çok 40 karakter olmalı';

  @override
  String get guardReason_label_invalid =>
      'Belge adında fazladan boşluk olmamalı ve en çok 40 karakter olmalı';

  @override
  String get guardReason_label_required =>
      '“Diğer” olarak işaretlenen belgenin bir adı olmalı';

  @override
  String get guardReason_date_out_of_range =>
      'Son geçerlilik tarihi makul değil (2000 ile 2100 arası)';

  @override
  String get guardReason_appt_title_invalid =>
      'Randevu adı 2 ile 160 karakter arasında olmalı';

  @override
  String get guardReason_starts_at_invalid => 'Randevu saati net değil';

  @override
  String get guardReason_appt_recurrence_invalid =>
      'Tekrar bir kez, saatlik, günlük, haftalık veya aylık olmalı';

  @override
  String get guardReason_source_invalid => 'Randevunun kaynağı bilinmiyor';

  @override
  String get guardReason_remind_invalid =>
      'Öncesindeki hatırlatma 0 ile 10.080 arasında tam dakika sayısı olmalı';

  @override
  String get guardReason_place_too_long =>
      'Yer adı çok uzun (en çok 120 karakter)';

  @override
  String get guardReason_status_invalid =>
      'Durum yaklaşan, tamamlandı veya iptal olmalı';

  @override
  String get guardReason_user_not_found => 'Müşterinin hesabı bulunamadı';

  @override
  String get guardReason_cycle_day_invalid =>
      'Dönem başlangıç günü 1 ile 31 arasında bir tam sayı olmalı';

  @override
  String get guardReason_currency_invalid =>
      'Para birimi 3 büyük harfli ISO kodu olmalı (EGP gibi)';

  @override
  String get guardReason_country_invalid =>
      'Ülke 2 büyük harfli ISO kodu olmalı (EG gibi)';

  @override
  String get guardReason_balance_invalid =>
      'Bakiye negatif olmayan bir sayı olmalı';

  @override
  String get guardReason_sleep_time_invalid =>
      'Saatler SS:DD (24 saat) biçiminde olmalı';

  @override
  String get guardReason_sleep_bed_out_of_range =>
      'Yatış saati 20:00 ile 03:00 arasında olmalı — gece vardiyası mı? Sor, kaydetme';

  @override
  String get guardReason_sleep_wake_out_of_range =>
      'Uyanış 04:00 ile 12:00 arasında olmalı';

  @override
  String get guardReason_setting_unknown =>
      'Ayar pet_calls veya food_pattern olmalı';

  @override
  String get guardReason_goal_title_invalid =>
      'Hedef başlığı 4 ile 200 karakter arasında olmalı';

  @override
  String get guardReason_metric_too_long => 'Ölçü açıklaması çok uzun';

  @override
  String get guardReason_target_invalid =>
      'Hedef tutar makul ve pozitif bir sayı olmalı';

  @override
  String get guardReason_deadline_invalid => 'Hedef tarihi net değil';

  @override
  String get guardReason_unit_invalid => 'Birim para veya adet olmalı';

  @override
  String get guardReason_goal_not_found => 'Müşterinin bu adda bir hedefi yok';

  @override
  String get guardReason_goal_amount_invalid =>
      'Tutar sıfır olmayan ve makul bir sayı olmalı';

  @override
  String get guardReason_goal_not_amount =>
      'Bu hedef parayla değil görevlerle sayılır — ilerlemesi kendiliğinden hesaplanır.';

  @override
  String get guardReason_challenge_already_active =>
      'Zaten devam eden bir meydan okuması var — bitirmesi için teşvik et ya da önce durdurmak istiyor mu diye sor (stop_savings_challenge).';

  @override
  String get guardReason_no_active_challenge =>
      'Zaten devam eden bir meydan okuma yok';

  @override
  String get guardReason_challenge_cap_invalid =>
      'Günlük üst sınır makul ve pozitif bir sayı olmalı';

  @override
  String get guardReason_challenge_length_invalid =>
      'Meydan okuma süresi 7 ile 90 gün arasında olmalı';

  @override
  String get guardReason_challenge_date_invalid =>
      'Meydan okumanın başlangıç tarihi net değil';

  @override
  String get guardReason_dose_slot_invalid => 'Doz saati net bir tarih değil';

  @override
  String get guardReason_snooze_minutes_invalid =>
      'Erteleme 5 ile 240 dakika arasında olmalı';

  @override
  String get guardReason_fallback => 'Yazma reddedildi';

  @override
  String get pantryWhoseField => 'Kimin?';

  @override
  String get pantryWhoseMe => 'Ben';

  @override
  String pantryRateEstimate(String days) {
    return 'Yaklaşık $days gün yeteceğini tahmin ediyoruz';
  }

  @override
  String get pantryRateFaster => 'Daha hızlı bitiyor';

  @override
  String get pantryRateSlower => 'Daha yavaş bitiyor';

  @override
  String get pantryRateSaved => 'Düzeltmen kaydedildi';

  @override
  String get permSheetTitle => 'Zad evin için ilk günden çalışsın';

  @override
  String get permSheetBody =>
      'Zad\'ın uygulamayı açmadan seni uyarıp evini takip edebilmesi için bu izinlere ihtiyacı var. Her biri isteğe bağlı ve istediğin zaman telefon ayarlarından değiştirebilirsin.';

  @override
  String get permNotificationsTitle => 'Bildirimler';

  @override
  String get permNotificationsWhy =>
      'Doz, randevu, fatura uyarıları ve sabah özeti.';

  @override
  String get permBankTitle => 'Banka bildirimlerini okuma';

  @override
  String get permBankWhy =>
      'Zad alışverişlerini senin için kaydetmek üzere banka ve ödeme bildirimlerini okur. Açmadan önce tam olarak neyin okunduğunu ve kimin aldığını göreceksin.';

  @override
  String get permBatteryTitle => 'Arka planda çalışma';

  @override
  String get permBatteryWhy =>
      'Telefon pil tasarrufu yaparken bildirim okuma ve hatırlatmalar durmasın diye.';

  @override
  String get permLocationAlwaysTitle => 'Her zaman konum';

  @override
  String get permLocationAlwaysWhy =>
      'Sokak uyarıları ve çocukların bölgeleri uygulama kapalıyken çalışsın diye.';

  @override
  String get permEnable => 'Etkinleştir';

  @override
  String get permLater => 'Şimdi değil';

  @override
  String get permDone => 'Tamam';

  @override
  String get permPrivacy =>
      'Verilerin yayımlanan gizlilik politikasında yazdığı gibi işlenir; Zad bunun ötesinde bir söz vermez.';

  @override
  String get permCardBody =>
      'Zad\'ın uyarıları sana ulaşsın diye tek dokunuşla aç.';

  @override
  String permCardTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count izin eksik',
      one: 'Bir izin eksik',
    );
    return '$_temp0';
  }

  @override
  String tripTitle(String country) {
    return '$country seyahatin';
  }

  @override
  String tripSpent(String amount, String currency) {
    return 'Seyahat başladığından beri yaklaşık $amount $currency harcadın';
  }

  @override
  String tripLeft(String amount, String currency) {
    return 'Seyahat bütçesinden $amount $currency kaldı';
  }

  @override
  String tripOver(String amount, String currency) {
    return 'Seyahat bütçesi $amount $currency aşıldı';
  }

  @override
  String get tripSetBudget => 'Seyahat bütçesi belirle';

  @override
  String tripBudgetHint(String currency) {
    return '$currency cinsinden bütçe';
  }

  @override
  String get tripBudgetSave => 'Kaydet';

  @override
  String get notifReadsSwitchesTitle => 'Bildirim okuma';

  @override
  String get notifReadsPrivacy =>
      'Sen kendin açana kadar her biri kapalı kalır. İstediğin zaman kapatabilirsin.';

  @override
  String get notifReadsAppointment => 'Doktor randevuları';

  @override
  String get notifReadsTrip => 'Uçuşlar';

  @override
  String get notifReadsDocument => 'Absher ve hizmetler';

  @override
  String get notifReadsExplain =>
      'Bildirimi okur ve yalnızca tarih ile yeri çıkarırız; metin silinir.';

  @override
  String get notifReadsSaveFailed => 'Değişiklik kaydedilemedi, tekrar dene';

  @override
  String get notifReadsTodayTitle => 'Zad bugün ne okudu';

  @override
  String get notifReadsEmptyTitle => 'Bugün henüz bir şey okunmadı';

  @override
  String get notifReadsEmptyBody =>
      'Açtığın türden bir bildirim geldiğinde, ondan çıkardığımız tarih ve yer burada görünür.';

  @override
  String get notifReadsLoadFailed => 'Yüklenemedi, tekrar denemek için dokun';

  @override
  String get notifReadsDate => 'Tarih';

  @override
  String get notifReadsTime => 'Saat';

  @override
  String get notifReadsPlace => 'Yer';

  @override
  String get stuckNotificationRecord => 'Kaydet';

  @override
  String get wsLowStock => 'Azalıyor';

  @override
  String get wsOutOfStock => 'Bitti';

  @override
  String wsExpiring7d(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ürünün tarihi bu hafta doluyor',
      one: '1 ürünün tarihi bu hafta doluyor',
    );
    return '$_temp0';
  }

  @override
  String wsRunsOut48h(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ürün 48 saat içinde bitiyor',
      one: '1 ürün 48 saat içinde bitiyor',
    );
    return '$_temp0';
  }

  @override
  String wsDaysLeft(int days) {
    String _temp0 = intl.Intl.pluralLogic(
      days,
      locale: localeName,
      other: '$days gün kaldı',
      one: '1 gün kaldı',
      zero: 'Bir günden az kaldı',
    );
    return '$_temp0';
  }

  @override
  String get wsMedicines => 'Aktif ilaçlar';

  @override
  String wsMissed7d(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Son 7 günde $count doz kaçırıldı',
      one: 'Son 7 günde 1 doz kaçırıldı',
    );
    return '$_temp0';
  }

  @override
  String wsNextAppointment(String title) {
    return 'Sıradaki: $title';
  }

  @override
  String wsNextDose(String name) {
    return 'Sıradaki doz: $name';
  }

  @override
  String get wsAvailable => 'Kullanılabilir';

  @override
  String wsPerDay(String amount) {
    return 'Günde $amount';
  }

  @override
  String wsDebtsRow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count açık borç',
      one: '1 açık borç',
    );
    return '$_temp0';
  }

  @override
  String wsSubsRow(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count abonelik',
      one: '1 abonelik',
    );
    return '$_temp0';
  }

  @override
  String get wsFamilyMembers => 'Aile üyeleri';

  @override
  String wsMemberMissed(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kaçırılan doz',
      one: '1 kaçırılan doz',
    );
    return '$_temp0';
  }

  @override
  String wsMemberTasks(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count açık görev',
      one: '1 açık görev',
      zero: 'Açık görev yok',
    );
    return '$_temp0';
  }

  @override
  String get wsOnlineNow => 'Şu an çevrimiçi';

  @override
  String get wsLastSeenNever => 'Henüz görülmedi';

  @override
  String wsLastSeen(String when) {
    return 'Son görülme: $when';
  }

  @override
  String wsAgoMinutes(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count dakika önce',
      one: '1 dakika önce',
    );
    return '$_temp0';
  }

  @override
  String wsAgoHours(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count saat önce',
      one: '1 saat önce',
    );
    return '$_temp0';
  }

  @override
  String wsAgoDays(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count gün önce',
      one: '1 gün önce',
    );
    return '$_temp0';
  }

  @override
  String get wsRoleAdmin => 'Yönetici';

  @override
  String get wsRoleChild => 'Çocuk';

  @override
  String get wsRoleMember => 'Üye';

  @override
  String get wsNumSpent30d => 'Son 30 günde harcanan';

  @override
  String get wsNumAppts7d => 'Bu haftaki randevular';

  @override
  String get wsNumGoals => 'Aktif hedefler';

  @override
  String get wsNumInventory => 'Kiler ürünleri';

  @override
  String get wsMemberDetails => 'Zad\'dan';

  @override
  String get storeTitle => 'Mağazam';

  @override
  String get storeSubtitle => 'Bir kategori seç ve Amazon mağazanda gez';

  @override
  String get storeDisclosure =>
      'Ortaklık bağlantıları: Zad sana ek maliyet olmadan küçük bir komisyon kazanabilir';

  @override
  String get storeOpenError => 'Mağaza şu anda açılamadı, birazdan tekrar dene';

  @override
  String get storeChipClothes => 'Giyim';

  @override
  String get storeChipHome => 'Ev eşyaları';

  @override
  String get storeChipKitchen => 'Mutfak';

  @override
  String get storeChipElectronics => 'Elektronik';

  @override
  String get storeChipBeauty => 'Güzellik ve bakım';

  @override
  String get storeChipKids => 'Çocuk';

  @override
  String get storeChipGrocery => 'Bakkaliye';

  @override
  String storeChipLabel(String category) {
    return 'Mağazanda $category alışverişi yap';
  }

  @override
  String get kidsPlayWithZado => 'Zado ile oyna';

  @override
  String get kidsChoreDone => 'Tamam';

  @override
  String get kidsSchoolToday => 'Bugünün ders programı';

  @override
  String get familyChatAttachTooBig => 'Dosya 10 MB\'tan büyük';

  @override
  String get familyChatAttachFailed =>
      'Ek gönderilmedi. Bağlantını kontrol edip tekrar dene.';

  @override
  String get familyChatPhoto => 'Fotoğraf';

  @override
  String get familyChatFile => 'Dosya';

  @override
  String familyChatTypingOne(String name) {
    return '$name yazıyor…';
  }

  @override
  String familyChatTypingMany(int count) {
    return '$count kişi yazıyor…';
  }

  @override
  String get familyChatTickSent => 'Gönderildi';

  @override
  String get familyChatTickDelivered => 'Teslim edildi';

  @override
  String get familyChatTickRead => 'Okundu';

  @override
  String get familyChatReceiptsTitle => 'Mesaj ayrıntıları';

  @override
  String get familyChatReceiptRead => 'Okuyanlar';

  @override
  String get familyChatReceiptDelivered => 'Teslim edilenler';

  @override
  String get familyChatReceiptNobody => 'Henüz kimseye ulaşmadı';

  @override
  String get familyChatImageFailed => 'Resim yüklenmedi';

  @override
  String get familyChatOpenFile => 'Dosyayı aç';

  @override
  String get schoolTimetableTitle => 'Ders programı';

  @override
  String get schoolTimetableEmpty => 'Henüz ders yok';

  @override
  String get schoolTimetableAdd => 'Ders ekle';

  @override
  String get schoolSubjectLabel => 'Konu';

  @override
  String get schoolRoomLabel => 'Derslik (isteğe bağlı)';

  @override
  String get schoolSlotFailed => 'Ders kaydedilmedi, tekrar dene';

  @override
  String get schoolDayLabel => 'Gün';

  @override
  String get picksBarTitle => 'Zad’ın seçtikleri';

  @override
  String get sheinBarTitle => 'SHEIN\'den al';

  @override
  String get sheinBarSub => 'Şu an gündemde olanlar ve evinin ihtiyacı';

  @override
  String get sheinBarTrending => 'Gündemde';

  @override
  String get sheinBarNeeded => 'İhtiyacın var';

  @override
  String get sheinBarOpen => 'Ürünü gör';

  @override
  String get homeSeeMore => 'Daha fazla göster';

  @override
  String get homeSeeLess => 'Daha az göster';

  @override
  String get homeFamilyStripTitle => 'Ailen şu anda';

  @override
  String get homeCriticalTitle => 'Kritik eksikler';

  @override
  String homeCriticalPantry(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count kiler ürünü bitti veya tarihi geçti',
      one: '1 kiler ürünü bitti veya tarihi geçti',
    );
    return '$_temp0';
  }

  @override
  String homeCriticalMeds(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count ilaç bitti, bitiyor veya tarihi geçti',
      one: '1 ilaç bitti, bitiyor veya tarihi geçti',
    );
    return '$_temp0';
  }

  @override
  String get fourthWallRepeatedPetTap1 =>
      'Yeter gıdıklama, ben bir uygulama karakteriyim, dokunma oyunu değil.';

  @override
  String get fourthWallRepeatedPetTap2 =>
      'Böyle dokunmaya devam edersen havuç küsecek.';

  @override
  String get fourthWallRepeatedPetTap3 =>
      'Ekranın arkasından seni hissediyorum.';

  @override
  String get fourthWallLongIdle1 =>
      'Bir süredir sessizsin, bir şeye ihtiyacın var mı?';

  @override
  String get fourthWallLongIdle2 => 'Tam buradayım, karşındaki ekranda.';

  @override
  String get fourthWallLongIdle3 =>
      'Nereden başlayacağını bilmiyorsan mikrofona dokun ve bir şey söyle.';

  @override
  String get fourthWallPointAtAction1 => 'Aradığın düğme burada.';

  @override
  String get fourthWallPointAtAction2 => 'Doğru yer burası.';

  @override
  String get fourthWallPointAtAction3 => 'Buraya dokun, seninle devam edeyim.';

  @override
  String get fourthWallReturnAfterAbsence1 => 'Seni özledim, neredeydin?';

  @override
  String get fourthWallReturnAfterAbsence2 => 'Hoş geldin, ev seni bekliyordu.';

  @override
  String get fourthWallReturnAfterAbsence3 => 'Döndün ve ben hâlâ buradayım.';

  @override
  String fourthWallAwayHours1(int hours) {
    return '$hours saat yoktun; seni özlediğimden değil tabii.';
  }

  @override
  String fourthWallAwayHours2(int hours) {
    return 'Döndün! $hours saattir kapıya bakıyordum.';
  }

  @override
  String fourthWallAwayHours3(int hours) {
    return '$hours saat mi? Fayansları sayıyordum.';
  }

  @override
  String get fourthWallAwayDay1 => 'Sensiz koca bir gün; beni unuttun sandım.';

  @override
  String get fourthWallAwayDay2 =>
      'Tam bir gün mü? Burada oturmuş fayans sayıyordum.';

  @override
  String get fourthWallAwayDay3 => 'Sensiz koca bir gün, ev çok sessizdi.';

  @override
  String fourthWallSmallHours1(int hour) {
    return 'Saat gece $hour! Ne yapıyorsun ayakta?';
  }

  @override
  String fourthWallSmallHours2(int hour) {
    return 'İkimiz de $hour saatinde uyanığız, aramızda kalsın.';
  }

  @override
  String fourthWallSmallHours3(int hour) {
    return 'Saat $hour ve her yer sessiz, bir şeye ihtiyacın var mı?';
  }

  @override
  String get fourthWallDawn1 => 'Erken mi kalktın, yoksa hiç uyumadın mı?';

  @override
  String get fourthWallDawn2 => 'Güneş daha yeni doğdu ve buradasın? Aferin.';

  @override
  String get fourthWallDawn3 => 'Erken bir sabah, sen hazırsan ben hazırım.';

  @override
  String get fourthWallPeek1 => 'Böö! Ekranın kenarına saklanmıştım.';

  @override
  String get fourthWallPeek2 => 'Beni mi arıyorsun? Buradayım.';

  @override
  String get fourthWallPeek3 =>
      'Ekranın arkasından döndüm, sen hâlâ buradasın.';

  @override
  String get fourthWallPetMoved1 =>
      'Buraya mı? Olur, manzara buradan daha güzel.';

  @override
  String get fourthWallPetMoved2 => 'Beni mi taşıyorsun? Önce haber ver.';

  @override
  String get fourthWallPetMoved3 => 'Tamam, burada oturup seni izleyeceğim.';

  @override
  String get fourthWallSpendLogged1 =>
      'Kaydettiğini gördüm, rakamlar yerli yerinde.';

  @override
  String get fourthWallSpendLogged2 => 'Gözümün önünde kaydettin, aferin.';

  @override
  String get fourthWallSpendLogged3 =>
      'Her kayıt evini daha iyi tanımama yardım ediyor.';

  @override
  String get fourthWallGameInvite1 =>
      'Benimle kısa bir oyuna ne dersin? Buraya dokun.';

  @override
  String get fourthWallGameInvite2 => 'Boşum, bir oyun bekliyor, buraya dokun.';

  @override
  String get fourthWallGameInvite3 =>
      'Eğlenceli bir oyunum var, oynar mısın? Buraya dokun.';

  @override
  String fourthWallPaywall1(String name) {
    return 'Fiyatlara baktığını görüyorum, acele etme.';
  }

  @override
  String fourthWallPaywall2(String name) {
    return 'Seni zorlamam ama $name çok mutlu olurdu.';
  }

  @override
  String fourthWallPaywall3(String name) {
    return 'Merak etme, her durumda yanındayım.';
  }

  @override
  String get gameNameQuest => 'Zado\'nun Macerası';

  @override
  String get gameBlurbQuest =>
      'Koş, boşlukların ve dikenlerin üstünden atla, düşmanları ez, tohum topla';

  @override
  String questTitle(String name) {
    return '$name Macerası';
  }

  @override
  String questHint(String name) {
    return '$name zıplasın diye ekrana dokun, daha yükseğe zıplamak için basılı tut';
  }

  @override
  String questOver(String name) {
    return '$name kalbi kalmadı';
  }

  @override
  String questLevel(int level) {
    return 'Bölüm $level';
  }

  @override
  String questLivesSemantics(int count) {
    return 'Kalp $count';
  }

  @override
  String get questMoveLeft => 'Yavaşla';

  @override
  String get questMoveRight => 'Hızlan';

  @override
  String get petPlayButton => 'Onunla oyna';

  @override
  String petPlayedLine(int score) {
    return 'Oynadık, $score yakaladım!';
  }

  @override
  String ballGameTitle(String name) {
    return '$name ile oyna';
  }

  @override
  String get ballGameHint => 'Top kaçmadan yakala!';

  @override
  String ballGameClock(int n) {
    return '$n sn';
  }

  @override
  String ballVerdict0(String name) {
    return '$name tekrar oynamayı bekliyor';
  }

  @override
  String ballVerdict1(String name) {
    return 'Güzel! $name mutlu';
  }

  @override
  String ballVerdict2(String name) {
    return 'Bravo! $name havalara uçtu';
  }

  @override
  String ballVerdict3(String name) {
    return 'Efsane! $name inanamıyor';
  }

  @override
  String get savingsSceneWaiting => 'Fonların toplanıyor, bir saniye…';

  @override
  String get savingsSceneEmpty => 'Henüz fon yok. İlkini aç, seninle sayayım.';

  @override
  String savingsSceneProgress(int done, int total) {
    return '$total fonun $done tanesi tamam, devam et.';
  }

  @override
  String get savingsSceneAllDone => 'Tüm fonlar tamam. Hepinize aferin!';

  @override
  String get aiSceneWaiting =>
      'İşlemlerin okunuyor ve rapor yazılıyor, bir saniye…';

  @override
  String aiSceneEmpty(int count) {
    return '3 giderin $count tanesi kaydedildi. Devam et, seninle analiz edeyim.';
  }

  @override
  String get aiSceneResult => 'Rapor hazır. İşte bulduklarım.';

  @override
  String get nearbySceneWaiting => 'Etrafına bakılıyor, bir saniye…';

  @override
  String get nearbySceneEmpty =>
      'Şu anda yakınında bir şey yok. Konumunu ayarla, bakayım.';

  @override
  String nearbySceneResult(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Yakınında $count dükkan bulundu.',
      one: 'Yakınında 1 dükkan bulundu.',
    );
    return '$_temp0';
  }

  @override
  String get scanSceneWaiting => 'Fişin okunuyor, bir saniye…';

  @override
  String get scanSceneEmpty =>
      'Kağıdı seçemiyorum. Tekrar fotoğrafla, seninleyim.';

  @override
  String get scanSceneResult =>
      'Okudum. Tutarı ve kategoriyi kontrol et, buradayım.';

  @override
  String get supportSceneWaiting => 'Zad hakkında ne istersen sor, seninleyim.';

  @override
  String get supportSceneChatting =>
      'Benimle devam et. Bir yere varamazsak destek ekibiyle konuş.';

  @override
  String get supportSceneTicketSent =>
      'Mesajın destek ekibine ulaştı. E-postayla yanıt verecekler.';

  @override
  String get marketScenePicking =>
      'Ülkeni seç, lehçeyi ve para birimini ayarlayayım.';

  @override
  String get marketScenePicked => 'Tamam. Devam\'a dokun, seninleyim.';

  @override
  String get bankSceneNotGranted =>
      'Banka bildirimlerini okumama izin ver, harcamalarını kaydedeyim.';

  @override
  String get bankSceneSilent => 'Açık • ilk bildirim bekleniyor.';

  @override
  String get bankSceneStalled =>
      'Banka mesajlarını görmeyi bıraktım. Erişimi kapatıp tekrar aç.';

  @override
  String get bankSceneFlowing =>
      'Banka mesajları geliyor, seninle kaydediyorum.';

  @override
  String get bankSceneGuideStep =>
      'Adım adım, seninleyim. Bunu yalnızca bir kez açacaksın.';

  @override
  String get budgetSuggestionSceneIdle =>
      'Gerçekte harcadığına daha yakın bir bütçe hesapladım. Uygulamak ister misin?';

  @override
  String get budgetSuggestionSceneApplied => 'Uygulandı. Bütçen güncellendi.';

  @override
  String get budgetSuggestionSceneDismissed => 'Peki, olduğu gibi bıraktık.';

  @override
  String get affiliateSuggestionSceneConsent =>
      'Bitenler için alternatif önerebilirim. Karar senin.';

  @override
  String get affiliateSuggestionSceneBrowsing =>
      'Bunlar bitirdiklerinin alternatifleri. Sana uyanı seç.';

  @override
  String get chefSceneToss => 'Hop! Havada çevirdim';

  @override
  String get chefSceneTaste => 'Hmm... bir tutam tuz lazım';

  @override
  String get chefScenePot => 'Tencere fokurduyor... harika kokuyor';

  @override
  String get chefSceneZadoLabel => 'Aşçı Zado';

  @override
  String get chefScenePotLabel => 'Şefin tenceresi';

  @override
  String get chefCookStart => 'Zado ile birlikte pişir';

  @override
  String get chefCookNext => 'İleri';

  @override
  String get chefCookBack => 'Geri';

  @override
  String get chefCookFinish => 'Pişirmeyi bitirdik';

  @override
  String get chefCookExit => 'Pişirmeden çık';

  @override
  String get chefCookIngredients => 'Malzemeleri hazırla';

  @override
  String get chefCookTimerStart => 'Zamanlayıcıyı başlat';

  @override
  String get chefCookTimerStop => 'Zamanlayıcıyı durdur';

  @override
  String get chefCookTimerDone => 'Süre doldu';

  @override
  String chefCookTimerLeft(String time) {
    return '$time kaldı';
  }

  @override
  String chefCookPotLabel(int n, int total) {
    return 'Tencere: $total malzemenin $n tanesi içinde';
  }

  @override
  String get chefCookStarsLabel => 'Aşçıya üç yıldız';

  @override
  String chefCookStepOf(int n, int total) {
    return 'Adım $n/$total';
  }

  @override
  String get chefPicksTitle => 'Şefin seçimleri';

  @override
  String get chefPicksSub => 'Kilerinden, zevkinden ve günün gündeminden';

  @override
  String chefPicksFamily(int n) {
    return '$n kişilik bir eve göre';
  }

  @override
  String chefPickExpiring(String items) {
    return '$items yakında bozulacak, kullan';
  }

  @override
  String chefPickPantry(String items) {
    return 'Sende $items var';
  }

  @override
  String get chefPickTrend => 'Bugün gündemde';

  @override
  String chefPickTrendItem(String item) {
    return 'Bugün herkes $item alıyor';
  }

  @override
  String get chefPickLiked => 'Daha önce beğenmiştin';

  @override
  String get chefPickDefault => 'Şefin bugünkü seçimi';

  @override
  String chefPickMissing(String items) {
    return 'Eksik: $items';
  }

  @override
  String chefChipAdd(String name) {
    return '$name ürününü alışveriş listesine ekle';
  }

  @override
  String chefChipAdded(String name) {
    return '$name listede';
  }

  @override
  String get chefSecretLocked => 'Şefin sırrını açmak için dokun';

  @override
  String get chefSecretOpened => 'Şefin sırrı açık';

  @override
  String get chefStuckButton => 'Bir yerde takıldın mı?';

  @override
  String get chefStuckField => 'Bu adım hakkında sor';

  @override
  String get chefStuckSend => 'Zado\'ya sor';

  @override
  String get chefStuckCancel => 'Vazgeç';

  @override
  String get chefStuckClose => 'Kapat';

  @override
  String get chefStuckRetry => 'Tekrar dene';

  @override
  String get chefStuckFailed => 'Zado bu sefer yanıtlayamadı. Tekrar dene.';

  @override
  String get chefStuckBusy =>
      'Zado hâlâ başka bir soruyu yanıtlıyor. Biraz bekle.';

  @override
  String get chefStuckLocked =>
      'Bugünkü soru sınırına ulaştın. Yarın devam ederiz.';

  @override
  String get chefStuckWait1 => 'Zado tencereyi karıştırıp düşünüyor…';

  @override
  String get chefStuckWait2 => 'Şefin defterine bakılıyor…';

  @override
  String get chefStuckWait3 =>
      'Bir saniye, yanıt geliyor. Gözün tencerede olsun.';

  @override
  String get chefStuckWait4 => 'Tadılıyor ve tuzu ayarlanıyor…';

  @override
  String get chefStuckSaid => 'Zado diyor ki';

  @override
  String get tasbihaHomeNudge =>
      'Bugün henüz tesbih yok, birlikte bir tane çekelim';

  @override
  String get shopTitle => 'Eksiklerini al';

  @override
  String get shopSub => 'Amazon\'dan ve yakınındaki dükkanlardan tek dokunuşla';

  @override
  String get shopOrder => 'Sipariş et';

  @override
  String get shopNearbyTitle => 'Yakınında';

  @override
  String get shopKindMarket => 'Market';

  @override
  String get shopKindPharmacy => 'Eczane';

  @override
  String get parentReportTitle => 'Haftalık rapor';

  @override
  String get parentReportSubtitle =>
      'Her alışveriş değil, her çocuk için bir özet.';

  @override
  String get parentReportSceneWaiting => 'Haftalık raporlar getiriliyor…';

  @override
  String get parentReportSceneEmpty =>
      'Henüz rapor yok. Her hafta bir tane gelir.';

  @override
  String get parentReportSceneReady => 'Haftalık raporlar geldi.';

  @override
  String get parentReportChildFallback => 'Çocuk';

  @override
  String parentReportSpent(String amount) {
    return 'Harcanan: $amount';
  }

  @override
  String parentReportTxCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count alışveriş',
      one: '1 alışveriş',
    );
    return '$_temp0';
  }

  @override
  String parentReportTopCategory(String name) {
    return 'En çok harcanan kategori: $name';
  }

  @override
  String parentReportDeltaUp(String pct) {
    return 'Geçen haftadan %$pct fazla';
  }

  @override
  String parentReportDeltaDown(String pct) {
    return 'Geçen haftadan %$pct az';
  }

  @override
  String get parentReportDeltaFlat => 'Geçen haftayla aynı';

  @override
  String get parentReportDeltaNone => 'Karşılaştırılacak önceki hafta yok';

  @override
  String parentReportLimitExceeded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Günlük limit $count gün aşıldı',
      one: 'Günlük limit 1 gün aşıldı',
    );
    return '$_temp0';
  }

  @override
  String parentReportWeekOf(String date) {
    return '$date haftası';
  }

  @override
  String get parentReportEarlier => 'Önceki haftalar';

  @override
  String get txHeroExpense =>
      'Ne harcadığını söyle, bakiye ona göre güncellensin';

  @override
  String get txHeroIncome => 'Yeni gelir mi? Kaydet, bakiye artsın';

  @override
  String get txHeroEdit => 'Düzeltilmesi gerekeni düzelt';

  @override
  String get groceryHeroLine => 'Kileri doldurmak için aldıklarını seç';

  @override
  String get proposalsHeroLine => 'Sen karar vermeden hiçbir şey sayılmaz';

  @override
  String get proposalsLoading => 'İstekler kontrol ediliyor';

  @override
  String get proposalsLoadingHint => 'Bir saniye.';

  @override
  String get oblHeroLine => 'Bir kez ekle, Zad tarihini gözünde tutsun';

  @override
  String get familyLoading => 'Ailenin verileri yükleniyor…';

  @override
  String get morningDigestTitle => 'Sabah özeti';

  @override
  String get morningDigestToday => 'Bugün';

  @override
  String get morningDigestYesterday => 'Dün';

  @override
  String get adOrPremiumSubscribe => 'Premium\'a geç';

  @override
  String get familyLoungeTitle => 'Aile oturma odası';

  @override
  String get familyLoungeInventory => 'Kiler ürünleri';

  @override
  String get familyLoungeMedicines => 'Görebildiğin ilaçlar';

  @override
  String get familyLoungeChores => 'Açık görevler';

  @override
  String get familyLoungeAdults => 'Evdeki yetişkinler';

  @override
  String get familyLoungeBudget => 'Toplam aile bütçesi';

  @override
  String get memberScoreLabel => 'Tamamlanan';

  @override
  String get memberTasksLabel => 'Görevler';

  @override
  String get memberTreesLabel => 'Ağaçlar';

  @override
  String get memberRoleAdmin => 'Aile yöneticisi';

  @override
  String get memberRoleChild => 'Çocuk';

  @override
  String get memberRoleMember => 'Üye';

  @override
  String get familyReportTile => 'Aile raporu';

  @override
  String get familyAddWho => 'Kimi ekliyorsun?';

  @override
  String get familyAddKindDad => 'Baba';

  @override
  String get familyAddKindMom => 'Anne';

  @override
  String get familyAddKindSon => 'Oğul';

  @override
  String get familyAddKindDaughter => 'Kız çocuk';

  @override
  String get familyAddKindElder => 'Büyükanne/büyükbaba';

  @override
  String get choreAssignMinor => '18 yaşından küçükler görev veremez.';

  @override
  String get choreAssignNotAllowed =>
      'Görevi yalnızca aile yöneticisi veya üyeyi davet eden kişi atayabilir.';

  @override
  String get choreAssignInvalidTitle =>
      'Görevin adını yaz (en çok 120 karakter).';

  @override
  String get choreAssignFailed => 'Görev atanmadı. Tekrar dene.';

  @override
  String choreAssignMessage(String assigner, String assignee, String title) {
    return '$assigner, $assignee kişisinden şunu yapmasını istedi: $title';
  }

  @override
  String get choreRespondNotYours => 'Bu görev başkasının.';

  @override
  String get choreRespondNotPending => 'Bu göreve zaten yanıt verilmiş.';

  @override
  String get choreRespondFailed => 'Yanıtın kaydedilemedi. Tekrar dene.';

  @override
  String get choreSuggestFailed => 'Zad\'ın önerisi şu anda alınamadı.';

  @override
  String get memberTraitsNotAllowed =>
      'Bunu yalnızca yönetici veya üyeyi davet eden düzenleyebilir.';

  @override
  String get memberTraitsFailed => 'Kaydedilemedi. Tekrar dene.';

  @override
  String get memberTraitsSaved => 'Üye bilgileri kaydedildi.';

  @override
  String choreCardAssignee(String name) {
    return 'Atanan: $name';
  }

  @override
  String choreCardMinutes(String minutes) {
    return '$minutes dk';
  }

  @override
  String get choreStatusPending => 'Yanıt bekliyor';

  @override
  String get choreStatusAccepted => 'Kabul edildi';

  @override
  String get choreStatusRejected => 'Reddedildi';

  @override
  String get choreStatusDone => 'Tamamlandı';

  @override
  String get choreCardGone => 'Bu görev iptal edildi.';

  @override
  String choreCardReason(String reason) {
    return 'Neden: $reason';
  }

  @override
  String get choreAccept => 'Kabul et';

  @override
  String get choreReject => 'Reddet';

  @override
  String get choreRejectReasonLabel => 'Neden (isteğe bağlı)';

  @override
  String get choreRejectConfirm => 'Görevi reddet';

  @override
  String get choreUndoAssign => 'Atamayı geri al';

  @override
  String memberAssignAction(String name) {
    return '$name kişisine görev ver';
  }

  @override
  String get memberAssignSheetTitle => 'Görev ata';

  @override
  String get memberAssignTitleLabel => 'Görev adı';

  @override
  String get memberAssignSuggest => 'Zad öneriyor';

  @override
  String get memberAssignSuggestHint =>
      'Zad üyeleri yük ve zevke göre sıralar; kararı sen verirsin.';

  @override
  String get memberAssignNoMembers => 'Sıralanacak üye yok.';

  @override
  String get memberAssignWho => 'Atanan';

  @override
  String get memberAssignSend => 'Ata';

  @override
  String get memberAssignTitleFirst => 'Önce görevin adını yaz.';

  @override
  String get memberTraitsAction => 'Üye bilgileri';

  @override
  String get memberTraitsKindLabel => 'Yakınlık';

  @override
  String get memberTraitsBirthYear => 'Doğum yılı (isteğe bağlı)';

  @override
  String get memberTraitsSave => 'Kaydet';

  @override
  String get memberKindNone => 'Belirtilmemiş';

  @override
  String get memberKindParent => 'Anne/baba';

  @override
  String get memberKindSpouse => 'Eş';

  @override
  String get memberKindChild => 'Çocuk';

  @override
  String get memberKindElder => 'Büyükanne/büyükbaba';

  @override
  String get memberKindRelative => 'Akraba';

  @override
  String get memberKindOther => 'Diğer';

  @override
  String get choreUndoAnswered =>
      'Bu atamaya yanıt verildi veya tamamlandı, geri alınamaz.';

  @override
  String get choreUndoFailed => 'Atama geri alınamadı. Tekrar dene.';

  @override
  String get profileTabTasks => 'Görevler';

  @override
  String get profileTabTrees => 'Ağaçlar';

  @override
  String get profileTabAbout => 'Hakkında';

  @override
  String profileDoneTitle(String count) {
    return 'Tamamlanan ($count)';
  }

  @override
  String profileUpcomingTitle(String count) {
    return 'Yaklaşan ($count)';
  }

  @override
  String get profileDoneEmpty => 'Henüz tamamlanan yok.';

  @override
  String get profileUpcomingEmpty => 'Yaklaşan bir şey yok.';

  @override
  String get profileTreesEmpty =>
      'Henüz tesbih ağacı yok. İlk tesbih bir ağaç diker.';

  @override
  String profileResponsibleBy(String name) {
    return '$name ilgileniyor';
  }

  @override
  String profileAge(String age) {
    return '$age yaşında';
  }

  @override
  String get profileScoreHint =>
      'Puan = görevler ve yükümlülükler, yetişkinin birikim hedefi ve tesbih. Asla parayla karşılaştırılmaz.';

  @override
  String get profileScoreNone =>
      'Henüz sayılacak bir şey yok. İlk görev puanı başlatır.';

  @override
  String profileReward(String amount) {
    return 'Ödül: $amount';
  }

  @override
  String get profileSpendLimit => 'Harcama limiti';

  @override
  String get profileEdit => 'Düzenle';

  @override
  String get profileDaily => 'Günlük';

  @override
  String get profileWeekly => 'Haftalık';

  @override
  String get profileRoleTitle => 'Ailedeki rolü';

  @override
  String get profileRemove => 'Aileden çıkar';

  @override
  String profileRemoveAsk(String name) {
    return '$name aileden çıkarılsın mı?';
  }

  @override
  String get profileRemoveYes => 'Çıkar';

  @override
  String get profileReportAction => 'Aile raporu PDF';

  @override
  String get profileRetry => 'Tekrar dene';

  @override
  String get familyAddBirthYear => 'Doğum yılı (isteğe bağlı)';

  @override
  String get familyAddResponsible =>
      'Kodla katıldığında, onu davet eden ve ilgilenen sen olarak kaydedilirsin; türü ve yaşı da onunla birlikte kaydedilir.';

  @override
  String get familyAddChildNote =>
      'Çocuklar para öğeleri olmadan katılır ve onları sen takip edersin.';

  @override
  String profilePercent(String value) {
    return '%$value';
  }

  @override
  String get familyAddBirthYearBad =>
      'Bu yıl geçerli değil. 2012 gibi dört rakam kullan.';

  @override
  String get undoChoreAnswered =>
      'Bu göreve zaten yanıt verilmiş veya görev bitmiş, geri alınamaz.';

  @override
  String get undoChoreFinal =>
      'Bir görevi kabul etmek veya reddetmek kesindir, geri alınamaz.';

  @override
  String get familyAddPrepareFailed =>
      'Davet gönderildi ama tür ve yıl kaydedilmedi. Katıldıktan sonra profilden ekleyebilirsin.';

  @override
  String get brainWeekTitle => 'Bu hafta ne öğrendim';

  @override
  String get brainWeekSubtitle =>
      'Zad\'ın son 7 günde senin hakkında öğrendikleri. Yanlış olanı geri al.';

  @override
  String get brainWeekEmptyTitle => 'Henüz yeni bir şey öğrenilmedi';

  @override
  String get brainWeekEmptyBody =>
      'Zad ile konuştukça ya da evinden bahsettikçe, ne anladığı burada görünür.';

  @override
  String get brainDecisionsTitle => 'Geri alabileceğin kararlar';

  @override
  String get brainDecisionsSubtitle =>
      'Zad\'ın son 7 günde kaydettiği veya değiştirdikleri. Geri almak eski haline döndürür.';

  @override
  String get brainDecisionsEmptyTitle => 'Bu hafta karar yok';

  @override
  String get brainDecisionsEmptyBody =>
      'Zad\'ın senin için kaydettiği veya değiştirdiği her şey burada görünür ve geri alabilirsin.';

  @override
  String get brainWeekFailedTitle => 'Zad\'ın haftası yüklenemedi';

  @override
  String get brainWeekFailedBody => 'Bağlantını kontrol edip tekrar dene.';

  @override
  String get brainWeekRetry => 'Tekrar dene';

  @override
  String get brainWeekUndo => 'Geri al';

  @override
  String get brainWeekUndone => 'Geri alındı';

  @override
  String get brainWeekNotUndoable => 'Geri alınamaz';

  @override
  String brainWeekUndoConfirmTitle(String label) {
    return '\"$label\" geri alınsın mı?';
  }

  @override
  String get brainWeekUndoConfirmBody =>
      'Zad değişiklikten önceki haline döndürecek. Geri almayı geri alamazsın.';

  @override
  String get brainWeekUndoKeep => 'Bekle';

  @override
  String brainWeekUndoDone(String label) {
    return '\"$label\" geri alındı';
  }

  @override
  String brainWeekShowAll(int count) {
    return 'Tümünü göster ($count)';
  }

  @override
  String get brainWeekShowLess => 'Daha az göster';

  @override
  String get brainLabCardTitle => 'Zad\'ın laboratuvarı';

  @override
  String get brainLabCardBody =>
      'Karar vermeden dene: evin bunu kaldırır mı? En ucuz sepet hangisi? Kim ne yapıyor?';

  @override
  String get brainLabEyebrow => 'Gerçek verilerinle deneyler';

  @override
  String get brainLabState => 'Yalnızca hesaplama, hiçbir şey değişmez';

  @override
  String get brainLabNotAllowedTitle => 'Laboratuvar yetişkinler içindir';

  @override
  String get brainLabNotAllowedBody =>
      'Bu rakamlar evin yetişkinlerine aittir.';

  @override
  String get brainLabFailedTitle => 'Hesaplanamadı';

  @override
  String get brainLabFailedBody =>
      'Bağlantını kontrol edip birazdan tekrar dene.';

  @override
  String get brainLabResTitle => 'Evin bunu kaldırır mı?';

  @override
  String get brainLabResBody =>
      'Bir kez ya da her ay ödeyeceğin bir tutar gir; Zad evinin gerçek geçmişinden 6 ay boyunca hesaplasın.';

  @override
  String get brainLabResOneTime => 'Tek seferlik tutar';

  @override
  String get brainLabResMonthly => 'Aylık tutar';

  @override
  String get brainLabResRun => 'Hesapla';

  @override
  String get brainLabResNeedAmount => 'Önce bir tutar gir';

  @override
  String get brainLabResNoHistoryTitle => 'Henüz yeterli hareket yok';

  @override
  String get brainLabResNoHistoryBody =>
      'Önce biraz gelir ve harcama kaydet, Zad hesaplasın.';

  @override
  String get brainLabVerdictAffordable => 'Rahatça karşılayabilirsin';

  @override
  String get brainLabVerdictTight => 'Sıkışık olacak ama eksiye düşmeyeceksin';

  @override
  String get brainLabVerdictNot =>
      'Karşılayamazsın: bakiye sıfırın altına iniyor';

  @override
  String brainLabResFirstNegative(String month) {
    return 'Bakiye ilk kez $month ayında sıfırın altına iniyor';
  }

  @override
  String brainLabResLowest(String amount, String month) {
    return 'En düşük bakiye: $month ayında $amount';
  }

  @override
  String brainLabResPayback(int months) {
    return 'Aylık fazla bunu $months ayda geri öder';
  }

  @override
  String brainLabResDailyCut(String amount) {
    return 'Başa baş olmak için günde $amount biriktirmen gerekir';
  }

  @override
  String get brainLabResLowHistory =>
      'İki aydan az geçmiş var, bu yüzden yaklaşık bir sonuç';

  @override
  String get brainLabResFits => 'Bu dönem: fark etmeden karşılanır';

  @override
  String get brainLabResNoticeable => 'Bu dönem: biraz hissedersin';

  @override
  String get brainLabResHeavy => 'Bu dönem: kalanın üzerinde ağır bir yük';

  @override
  String get brainLabResOver => 'Bu dönem: kullanılabilir olandan fazla';

  @override
  String get brainLabBasketTitle => 'En ucuz sepet';

  @override
  String get brainLabBasketBody =>
      'Zad, insanların bildirdiği fiyatlardan en düşük toplam için alışveriş listeni mağazalara böler.';

  @override
  String get brainLabBasketRun => 'Listemden hesapla';

  @override
  String get brainLabBasketEmptyTitle => 'Alışveriş listen boş';

  @override
  String get brainLabBasketEmptyBody => 'Listeye bir şeyler ekle ve geri gel.';

  @override
  String get brainLabBasketNoPricesTitle => 'Yeterli güvenilir fiyat yok';

  @override
  String get brainLabBasketNoPricesBody =>
      'Zad bir fiyatı yalnızca en az üç ev bildirdiğinde söyler.';

  @override
  String brainLabBasketTotal(String amount) {
    return 'Toplam: $amount';
  }

  @override
  String brainLabBasketLine(String item, int qty, String amount) {
    return '$item x $qty: $amount';
  }

  @override
  String brainLabBasketUnavailable(String items) {
    return '$items için güvenilir fiyat yok';
  }

  @override
  String get brainLabBasketThin =>
      'Az fiyat var, bu yüzden karşılaştırma yaklaşık';

  @override
  String get brainLabChoreTitle => 'Kim ne yapıyor';

  @override
  String get brainLabChoreBody =>
      'Zad açık görevleri herkesin zamanına ve zevkine göre paylaştırmayı önerir. Kararı sen verirsin.';

  @override
  String get brainLabChoreRun => 'Paylaşım öner';

  @override
  String get brainLabChoreApply => 'Paylaşımı uygula';

  @override
  String get brainLabChoreApplied =>
      'Uygulandı. Fikrin değişirse yukarıdaki \"Geri alabileceğin kararlar\" altında bulursun.';

  @override
  String get brainLabChoreNoFamily =>
      'Paylaşım bir aile içindir. Önce Ailem bölümünden üye ekle.';

  @override
  String get agentToolFamilyChorePlanApply => 'Aile görev paylaşımı';

  @override
  String get balanceCardOwnLabel => 'Şu anki bakiyen';

  @override
  String balanceCardFreeLine(String free, String currency) {
    return 'Serbest harcama: $free $currency';
  }

  @override
  String monthlyLimitSpentCounted(String amount) {
    return 'Harcanan, bakiyede sayıldı · $amount';
  }

  @override
  String get monthlyLimitCycleTransactions => 'Bu dönemin işlemleri';

  @override
  String balanceCardSemantics(
    String balance,
    String free,
    String currency,
    int days,
  ) {
    return 'Bakiyen $balance $currency, serbest harcama $free $currency, $days gün kaldı';
  }

  @override
  String get stockSignalsCardTitle => 'Evinin rakamları';

  @override
  String get trackRecordCardTitle => 'Zad\'ın sicili';

  @override
  String get trackRecordCardBody =>
      'Hafızası ne kadar doğru, mesajlarının ardından ne oldu ve gündemde ne var.';

  @override
  String get trackRecordEyebrow => 'Rakamlarla';

  @override
  String get trackRecordTitle => 'Zad\'ın sicili';

  @override
  String get trackRecordState => 'Gerçekte olanlardan sayıldı';

  @override
  String get trackAccuracyTitle => 'Hafıza doğruluğu (son 90 gün)';

  @override
  String get trackAccuracyNone =>
      'Zad henüz hatırladığı bir şeyi kontrol etmeni istemedi.';

  @override
  String trackAccuracyFew(int answered, int asked) {
    return '$asked sorudan $answered tanesini yanıtladın. Yüzde için çok az.';
  }

  @override
  String trackAccuracyScore(int pct, int yes, int answered) {
    return '%$pct doğru ($answered yanıttan $yes tanesi)';
  }

  @override
  String get trackOutcomesTitle =>
      'Zad\'ın mesajlarının ardından olanlar (son 60 gün)';

  @override
  String get trackOutcomesNone => 'Henüz sonucu sayılan bir mesaj yok.';

  @override
  String trackOutcomeCounts(int sent, int replied, int acted, int dismissed) {
    return 'Gönderilen $sent · bir gün içinde yanıtlanan $replied · harekete geçilen $acted · kapatılan $dismissed';
  }

  @override
  String trackKind(String kind) {
    String _temp0 = intl.Intl.selectLogic(kind, {
      'bill_reminder': 'Fatura hatırlatması',
      'car_reminder': 'Araba hatırlatması',
      'goal_review': 'Hedef incelemesi',
      'habit_budget': 'Alışkanlık bütçesi',
      'habit_trial': 'Alışkanlık denemesi',
      'habit_trial_result': 'Alışkanlık denemesi sonucu',
      'home_weekly_digest': 'Haftalık özet',
      'listener_gap_alert': 'Banka bildirimleri durdu',
      'med_followup': 'İlaç takibi',
      'memory_check': 'Hafıza kontrolü',
      'pet_call': 'Yol arkadaşı çağrısı',
      'predicted_shortage': 'Yakında bitecek',
      'restock_link': 'Yeniden alım bağlantısı',
      'spend_forecast': 'Harcama tahmini',
      'spending_ahead': 'Ayın önünde giden harcama',
      'warranty_reminder': 'Garanti hatırlatması',
      'other': 'Diğer mesajlar',
    });
    return '$_temp0';
  }

  @override
  String get trackTrendsTitle => 'Ülkende gündemde';

  @override
  String get trackTrendsNone => 'Şu anda doğrulanmış gündem videosu yok.';

  @override
  String trackTrendSource(String platform) {
    return '$platform üzerinde bir video';
  }

  @override
  String get trackTrendOpenFailed => 'Bağlantı açılamadı.';

  @override
  String get trackLoadFailed => 'Sunucudan yüklenemedi.';

  @override
  String get stockSignalsCardBody =>
      'Kiler, ilaç, fiyatlar ve faturalar; her rakam kaynağıyla.';

  @override
  String get stockSignalsEyebrow => 'Kaynağıyla birlikte sunucudan rakamlar';

  @override
  String get stockSignalsState =>
      'Yalnızca hesaplama. Sen dokunmadan hiçbir şey değişmez';

  @override
  String get stockSignalsNotAllowedTitle => 'Bu rakamlar yetişkinler içindir';

  @override
  String get stockSignalsNotAllowedBody =>
      'Bunlar evdeki yetişkinlerin kiler ve para rakamlarıdır.';

  @override
  String get stockSignalsFailedTitle => 'Rakamlar gelmedi';

  @override
  String get stockSignalsFailedBody =>
      'Bağlantını kontrol edip birazdan tekrar dene.';

  @override
  String get stockSignalsRetry => 'Tekrar dene';

  @override
  String get stockSignalsChannelFailed =>
      'Bu bölüm okunamadı; bu, gösterilecek bir şey olmadığı anlamına gelmez. Birazdan tekrar dene.';

  @override
  String get stockSignalsSugTitle => 'Günün önerileri';

  @override
  String stockSignalsSugBody(int count) {
    return 'Zad seni sıkmamak için günde en çok $count öneri gösterir. Biten ilaç her zaman görünür.';
  }

  @override
  String get stockSignalsSugEmpty => 'Bugün öneri yok: hiçbir şey azalmıyor.';

  @override
  String stockSignalsSugHeld(int count) {
    return 'Seni sıkmamak için $count öneri daha sonraya bekletildi';
  }

  @override
  String get stockSignalsSugAdd => 'Listeye ekle';

  @override
  String get stockSignalsOnList => 'Listede';

  @override
  String stockSignalsAdded(String name) {
    return '$name listeye eklendi';
  }

  @override
  String stockSignalsAlready(String name) {
    return '$name zaten listede';
  }

  @override
  String get stockSignalsUndo => 'Geri al';

  @override
  String stockSignalsUndone(String name) {
    return '$name listeden çıkarıldı';
  }

  @override
  String get stockSignalsAddFailed => 'Eklenemedi. Tekrar dene.';

  @override
  String get stockSignalsOut => 'Bitti';

  @override
  String get stockSignalsSoon => 'Bitiyor';

  @override
  String get stockSignalsMedOut => 'İlaç bitti';

  @override
  String get stockSignalsMedSoon => 'İlaç bitiyor';

  @override
  String get stockSignalsEssential => 'Gerekli';

  @override
  String get stockSignalsRegular => 'Olağan';

  @override
  String get stockSignalsStockTitle => 'Kiler: biten veya bitmek üzere olanlar';

  @override
  String get stockSignalsStockBody =>
      'Tahmine değil, evinin alışveriş döngüsüne göre. Gerekli: sık aldığın ya da temel olarak işaretlediğin; kalanı akla geldikçe alınır.';

  @override
  String get stockSignalsStockEmpty =>
      'Kilerdeki her şey yerinde. Hiçbir şey bitmiyor.';

  @override
  String get stockSignalsMedTitle => 'İlaç: doza ve süreye göre';

  @override
  String get stockSignalsMedBody =>
      'Stok ÷ günlük doz × doz başına birim; genel bir tüketim oranı değil.';

  @override
  String get stockSignalsMedEmpty => 'Her ilacın bir haftadan fazla stoku var.';

  @override
  String stockSignalsMedDays(int days) {
    return '$days gün yeter';
  }

  @override
  String get stockSignalsMedNoForecast => 'Tahmin yok';

  @override
  String get stockSignalsMedAsNeeded =>
      'Doz programı olmayan, gerektikçe kullanılan; bu yüzden ne zaman biteceğini tahmin etmiyoruz.';

  @override
  String get stockSignalsTrendsTitle => 'Evler bugün ne alıyor';

  @override
  String get stockSignalsTrendsBody =>
      '5 veya daha fazla evden toplanmış rakamlar. Bir tanımdır, alışveriş tavsiyesi değil.';

  @override
  String get stockSignalsTrendsEmpty => 'Bugün alışverişte sıçrama yok.';

  @override
  String stockSignalsTrendLine(String item, int count) {
    return '$item: bugün $count alım';
  }

  @override
  String get stockSignalsAudTitle => 'Eksiğin olan nerede?';

  @override
  String get stockSignalsAudBody =>
      'Son 90 günde insanların bildirimlerine göre ürünün mağazada bulunma olasılığı.';

  @override
  String get stockSignalsAudEmpty =>
      'Eksiğin olan ürünler hakkında henüz yeterli bildirim yok.';

  @override
  String stockSignalsAudLine(String item, String store, int pct) {
    return '$item: $store, %$pct';
  }

  @override
  String get stockSignalsPriceTitle => 'Yükselen fiyatlar';

  @override
  String get stockSignalsPriceBody =>
      'Son 14 günün ortancası, önceki 15 ile 60 gün arasının ortancasına karşı.';

  @override
  String get stockSignalsPriceEmpty =>
      'Hiçbir ürünün fiyatı belirgin şekilde yükselmedi.';

  @override
  String stockSignalsPriceLine(
    String item,
    int pct,
    String before,
    String recent,
  ) {
    return '$item: +%$pct ($before → $recent)';
  }

  @override
  String stockSignalsPriceSource(int recent, int before) {
    return '$recent yeni ve $before önceki bildirimden (her tarafta en az 3)';
  }

  @override
  String get stockSignalsBillTitle => 'Geçen yıla göre faturalar';

  @override
  String get stockSignalsBillBody =>
      'Geçen yılın aynı ayı, gerçek rakamlar. Mevsimlik tahmin ölçülene kadar kapalı.';

  @override
  String get stockSignalsBillEmpty =>
      'Bu ay veya geçen ay hizmet faturası yok.';

  @override
  String stockSignalsBillLine(String label, String month, String amount) {
    return '$label $month: $amount';
  }

  @override
  String stockSignalsBillVs(String last, int pct) {
    return 'Geçen yılın aynı ayı $last: %$pct';
  }

  @override
  String get stockSignalsBillNoLastYear =>
      'Karşılaştırılacak geçen yılın aynı ayından fatura yok.';

  @override
  String get agentToolStockSuggestionAdd => 'Listeye bir öneri ekledi';

  @override
  String get chefJourneyStock => 'Kiler';

  @override
  String get chefJourneyAsk => 'Fikirler';

  @override
  String get chefJourneyCook => 'Pişir';

  @override
  String chefJourneyStepLabel(int n, String name) {
    return 'Aşama $n/3: $name';
  }

  @override
  String chefCookNowCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Kilerinden $count yemek hazır',
      one: 'Kilerinden 1 yemek hazır',
    );
    return '$_temp0';
  }

  @override
  String get familyStockTitle => 'Ev stoku';

  @override
  String get familyStockItems => 'Stoktaki ürünler';

  @override
  String get familyStockLow => 'Azalıyor';

  @override
  String get familyStockOut => 'Bitti';

  @override
  String get familyStockExpiring => 'Bir hafta içinde tarihi doluyor';

  @override
  String get familyStockLowListTitle => 'Bitmeye en yakın olanlar';

  @override
  String get familyStockEmpty =>
      'Stok henüz boş. Evde herhangi birinin eklediği ilk ürün burada görünür.';

  @override
  String get remoteMemberTitle => 'Uzaktan';

  @override
  String get remoteBadge => 'Uzakta';

  @override
  String get remoteAskAction => 'İzin iste';

  @override
  String get remoteAskPending => 'İstek gönderildi. Yanıtı bekleniyor.';

  @override
  String get remoteAskSent => 'İsteğin gönderildi. Bildirim alacak.';

  @override
  String get remoteAskFailed => 'İstek gönderilemedi. Tekrar dene.';

  @override
  String get remoteStockTitle => 'Onun stoku';

  @override
  String get remoteStockEmpty => 'Onun tarafında henüz kayıtlı ürün yok.';

  @override
  String get remoteMedicinesTitle => 'Onun ilaçları';

  @override
  String get remoteSpendingTitle => 'Onun son 30 günlük harcaması';

  @override
  String get remoteLockedMedicines =>
      'İlaçlarını görebilmen için önce onayı gerekiyor.';

  @override
  String get remoteLockedSpending =>
      'Harcamasını görebilmen için önce onayı gerekiyor.';

  @override
  String familyStockLowItem(String name, int qty) {
    return '$name: $qty kaldı';
  }

  @override
  String remoteMedicinesLine(int active, int missed) {
    return '$active ilaç kullanımda, bu hafta $missed doz kaçırıldı';
  }

  @override
  String remoteMedicinesLowLine(int count) {
    return '$count ilaç neredeyse bitti';
  }

  @override
  String remoteStockLine(int items, int low) {
    return '$items ürün, $low tanesi azalıyor';
  }

  @override
  String medTaskForPerson(String person) {
    return '$person için';
  }

  @override
  String medTaskDaysLeft(int count) {
    return 'Kalan $count gün yeter';
  }

  @override
  String get medTaskNotEnoughToday => 'Kalan, bugünün dozlarına yetmeyecek';

  @override
  String get medTaskPharmacyStep => 'Sıradaki adım: eczane';

  @override
  String medTaskNearest(String name, int meters) {
    return '$name, $meters m uzakta';
  }

  @override
  String get medTaskNoPharmacy =>
      'Yeni konum yok, bu yüzden eczane önerilmiyor.';

  @override
  String get medTaskDoneButton => 'Yeniden alımı kaydet';

  @override
  String get medTaskQtyTitle => 'Ne kadar aldın';

  @override
  String get medTaskQtyLabel => 'Miktar';

  @override
  String get medTaskQtyInvalid => '1 ile 10000 arasında bir sayı gir.';

  @override
  String get medTaskQtyConfirm => 'Kaydet';

  @override
  String get medTaskQueued =>
      'Telefonuna kaydedildi; çevrimiçi olur olmaz gönderilir.';

  @override
  String get medTaskRecorded => 'Yeniden alım kaydedildi ve stok arttı.';

  @override
  String get medTaskDoneFailed => 'Yeniden alım kaydedilemedi. Tekrar dene.';

  @override
  String get medTaskUndo => 'Yeniden alımı geri al';

  @override
  String get medTaskUndone => 'Yeniden alım geri alındı.';

  @override
  String get medTaskUndoFailed => 'Yeniden alım geri alınamadı.';

  @override
  String get medTaskStripTitle => 'Alınacak ilaç';

  @override
  String get medTaskStripEmpty => 'Şu anda yeniden alınması gereken ilaç yok.';

  @override
  String get medTaskUseCard =>
      'Stok artsın diye yeniden alımı ilaç kartından kaydet.';

  @override
  String get settingsSeasonTitle => 'Mevsimlik görünüm';

  @override
  String get eidDateApprox =>
      'Bayram tarihi yaklaşıktır; resmi hilal gözlemine bağlıdır.';

  @override
  String widgetSeasonApprox(String line) {
    return '$line (yaklaşık, hilal gözlemi bekleniyor)';
  }

  @override
  String get settingsSeasonCountry => 'Bulunduğun ülkenin özel günleri';

  @override
  String get settingsSeasonBody =>
      'Kendiliğinden sakin renkler: 25 Aralık - 7 Ocak arası Noel ve yılbaşı, bulunduğun ülkenin özel günleri. İstemezsen kapat.';

  @override
  String get settingsSeasonChristmas => 'Noel';

  @override
  String get settingsSeasonNewYear => 'Yılbaşı';

  @override
  String purchaseRatingTitle(String item) {
    return '\"$item\" nasıldı?';
  }

  @override
  String get purchaseRatingNecessary => 'İhtiyacım vardı';

  @override
  String get purchaseRatingImpulse => 'Anlık ya da tesadüfen';

  @override
  String get purchaseRatingDisliked => 'Beğenmedim';

  @override
  String get purchaseRatingDismiss => 'Şimdi değil';

  @override
  String get purchaseRatingFailed => 'Kaydedilmedi — bağlantını kontrol et.';

  @override
  String get purchaseRatingSaved => 'Kaydedildi, teşekkürler.';

  @override
  String get rescuePlanTitle => 'Maaş gününe kadar kurtarma planı';

  @override
  String get rescuePlanHint =>
      'Yalnızca bir öneri. Açıp karar vermek için bir kaleme dokun. Hiçbir şey kendiliğinden ödenmez veya ertelenmez.';

  @override
  String get rescuePlanPayNow => 'Önce bunları öde';

  @override
  String get rescuePlanDefer => 'Bekleyebilir';

  @override
  String get rescuePlanUncovered => 'Senin kararını bekliyor';

  @override
  String rescuePlanShortfall(String amount) {
    return '$amount eksik';
  }

  @override
  String get apptWentYes => 'Evet, gittim';

  @override
  String get apptWentTitle => 'Randevularım';

  @override
  String get apptWentDone => 'Tamam, randevu gidildi olarak işaretlendi.';

  @override
  String get apptWentGone =>
      'Bu randevu iptal edilmiş ya da artık yok, hiçbir şey değişmedi.';

  @override
  String get apptWentFailed =>
      'Üzgünüm, kaydedemedim — Randevularım\'da “Tamamlandı”ya bas.';

  @override
  String get apptWentChildYes => 'Evet, gitti';

  @override
  String get apptWentChildDone => 'Tamam, gittiği kaydedildi.';

  @override
  String get apptWentChildFailed =>
      'Üzgünüm, kaydedemedim — birazdan tekrar dene.';

  @override
  String get familyChatSosAck => 'Gördüm, ilgileniyorum';

  @override
  String familyChatSosAcked(String name) {
    return '$name çağrıyı gördüğünü onayladı';
  }

  @override
  String get familyChatSosAckFailed => 'Kaydedilemedi. Tekrar dene.';

  @override
  String get familyLinksTitle => 'Bağlı evler';

  @override
  String get familyLinksNote =>
      'Yalnızca bağlamak hiçbir veriyi açmaz. İlaçlarını yalnızca adıyla seçtiklerin görebilir.';

  @override
  String get familyLinksCreate => 'Bağlantı kodu oluştur';

  @override
  String get familyLinksEnter => 'Bağlantı kodum var';

  @override
  String get familyLinksCodeLabel => 'Bağlantı kodu';

  @override
  String get familyLinksLink => 'İki evi bağla';

  @override
  String get familyLinksOtherHome => 'Bağlı bir ev';

  @override
  String familyLinksWithName(String name) {
    return '$name evi';
  }

  @override
  String get familyLinksWaiting =>
      'Diğer ev bekleniyor. Kod 7 gün boyunca bir kez çalışır.';

  @override
  String get familyLinksCopy => 'Kodu kopyala';

  @override
  String get familyLinksCopied => 'Kod kopyalandı';

  @override
  String get familyLinksUnlink => 'Bağlantıyı kaldır';

  @override
  String get familyLinksDropCode => 'Kodu iptal et';

  @override
  String get familyLinksUnlinkAsk => 'Bu evle bağlantı kaldırılsın mı?';

  @override
  String get familyLinksInvalidCode => 'O kod doğru değil.';

  @override
  String get familyLinksUsedCode =>
      'O kod zaten kullanılmış veya iptal edilmiş. Yenisini iste.';

  @override
  String get familyLinksExpiredCode => 'O kodun süresi dolmuş. Yenisini iste.';

  @override
  String get familyLinksSelf => 'Bu senin evinin kodu. Diğer eve gönder.';

  @override
  String get familyLinksAlready => 'Bu iki ev zaten bağlı.';

  @override
  String get familyLinksTooMany => 'Çok fazla deneme. Sonra tekrar dene.';

  @override
  String get familyLinksTooManyCodes =>
      'Bekleyen çok fazla kod var. Önce birini iptal et.';

  @override
  String get familyLinksFailed => 'İşlem tamamlanmadı. Tekrar dene.';

  @override
  String get bankDiscloseTitle => 'Zad\'ın bildirimlerini okuması gerekiyor';

  @override
  String get bankDiscloseBody =>
      '\"Bildirim erişimi\", uygulama kapalıyken bile Zad\'ın telefonundaki tüm bildirimleri görmesini sağlar. Zad harcamalarını kaydetmek ve seni ilgilendirenleri hatırlatmak için telefonda yalnızca SMS uygulamanın, tanıdığı bankaların ve senin seçtiğin uygulamaların metnini alır. Sohbet uygulamalarının ve seçmediğin uygulamaların metnini almaz; çocuk hesabında hiçbir şey okunmaz.\n\nZad\'ın sunucusuna gönderilenler (başlık ve metin): yalnızca bunlardan: banka ve cüzdan bildirimleri, tutar içeren her bildirim (mesajlaşma uygulamasından bile olsa), alışveriş ve teslimat uygulamalarının teklifleri ve randevular, resmi evrak işleri, sonuçlar (tahlil sonuçları dahil) ve kargolarla ilgili duyurular. Hesap ve kart numaraları maskelenmiş bir kopya, hesabını silene kadar saklanır.\n\nKimler alır: Zad\'ın sunucusu, anlamak için yapay zeka hizmeti (Google Gemini veya Groq) ve bağladıysan Telegram. Satmayız ve reklam için kullanmayız. Tek kullanımlık şifreler (OTP) yok sayılır.\n\nErişimi istediğin zaman telefonunun ayarlarından kapatabilirsin.';

  @override
  String get pharmacyNotMedical =>
      'Zad bir ev düzenleyicisidir, tıbbi cihaz değildir: hiçbir rahatsızlığı teşhis etmez, tedavi etmez, iyileştirmez veya önlemez. İlaçla ilgili her karardan önce doktoruna veya eczacına danış.';

  @override
  String get locationDiscloseTitle => 'Zad\'ın konumuna ihtiyacı var';

  @override
  String get locationDiscloseBody =>
      'Zad, \"Yakınında\" bölümünü açtığında veya konum gerektiren bir düğmeye dokunduğunda telefonunun konumunu okur: yakındaki dükkan ve eczaneleri göstermek, sokak uyarılarını açmak ve çocukların için belirlediğin bir yeri kaydetmek için.\n\nKimler alır: yaklaşık bir nokta (yaklaşık 100 m) Zad\'ın sunucusuna gider ve son konumun olarak saklanır; ayrıca harita hizmetlerine (Google Places, LocationIQ, OpenStreetMap) ve bir hava durumu hizmetine (Open-Meteo) gider. Yapay zeka asistanı (Google Gemini veya Groq) şehrini ve yakındaki dükkanların adlarını alabilir. Bulunduğun yeri çocuğun için bir yer olarak kaydedersen, tam nokta saklanır ve onun telefonuna gönderilir.\n\nBu izin yalnızca uygulama açıkken geçerlidir. Arka planda kullanımın ayrı bir izni vardır.';

  @override
  String get locationDiscloseBackgroundTitle =>
      'Uygulama kapalıyken bile her zaman konum';

  @override
  String get locationDiscloseBackgroundBody =>
      'Zad, uygulama kapalı veya kullanılmıyorken bile telefonunun konumunu arka planda şunlar için kullanır:\n• Sokak uyarıları: bir marketin veya eczanenin yakınında eksiklerini hatırlatmak ve evden çıkıp döndüğünü fark etmek.\n• Eczane radarı: \"Başkalarının ilaç bulmasına yardım et\" açıksa, bir eczaneye ulaşman birinin orada olduğuna dair anonim bir işaret olarak paylaşılır.\n• Çocukların yerleri: takip edilmeyi kabul ettiysen, takip eden kişi onun belirlediği bir yere girdiğini veya oradan çıktığını öğrenir.\n\nKimler alır: Zad\'ın sunucusu yanından geçtiğin bir dükkanın adını ve konumunu, çıkış ve dönüş saatlerini ve dükkan ararken yaklaşık bir noktayı (yaklaşık 100 m) alır. Harita hizmetleri (Google Places, LocationIQ, OpenStreetMap) yaklaşık noktayı alır; yapay zeka asistanı (Google Gemini veya Groq) gezilerini ve dükkan adlarını görebilir. Seni takip eden kişi yalnızca girdi ve çıktı bilgisini alır.\n\nİstediğin zaman Zad\'dan veya Android ayarlarından durdurabilirsin. Sonraki adımda \"Her zaman izin ver\"i seç.';

  @override
  String get locationDiscloseAccept => 'Kabul ediyorum';

  @override
  String get locationDiscloseDecline => 'Hayır, teşekkürler';

  @override
  String get staplesTitle => 'Zad\'ın fark ettiği alışveriş alışkanlıkları';

  @override
  String get staplesBody =>
      'Yalnızca alışveriş günlerinden. Alışkanlık durursa güven azalır.';

  @override
  String get staplesEmpty =>
      'Henüz yok: aynı ürün için eşit aralıklı en az 3 alışveriş günü gerekir.';

  @override
  String get staplesFailed => 'Alışkanlıklar şu anda okunamadı.';

  @override
  String staplesLine(String item, int days) {
    return '$item ürününü yaklaşık $days günde bir alıyorsun';
  }

  @override
  String staplesWhy(int count, int window, String date, int confidence) {
    return 'Neden: son $window günde $count farklı alışveriş günü, sonuncusu $date. Zad %$confidence emin';
  }

  @override
  String get staplesRight => 'Doğru';

  @override
  String get staplesWrong => 'Yanlış';

  @override
  String get staplesConfirmed => 'Bunun doğru olduğunu söyledin';

  @override
  String get staplesRightSaid => 'Not edildi';

  @override
  String get staplesWrongTitle => 'Bu alışkanlık yanlış mı?';

  @override
  String staplesWrongBody(String item) {
    return '30 gün gizlenecek ve $item önerilmeyecek. Sonrasında tekrar görünebilir; istediğin zaman geri getirebilirsin.';
  }

  @override
  String get staplesWrongYes => 'Evet, yanlış';

  @override
  String get staplesWrongSaid => '30 gün gizlendi';

  @override
  String get staplesUndo => 'Geri al';

  @override
  String get staplesMutedTitle => 'Şimdilik gizli';

  @override
  String staplesMutedLine(String item, String date) {
    return '$item: $date tarihinden itibaren tekrar görünebilir';
  }

  @override
  String get staplesRestore => 'Geri getir';

  @override
  String get staplesRestored => 'Geri getirildi';

  @override
  String get staplesNotSaved => 'Kaydedilmedi. Tekrar dene.';

  @override
  String get twinTitle => 'Zad\'ın fark ettiği diğer şeyler';

  @override
  String get twinBody =>
      'Yalnızca kaydettiklerinden. Alışkanlık değişirse güven azalır.';

  @override
  String get twinEmpty => 'Henüz yeterli kanıt yok.';

  @override
  String twinConsumption(String item, String amount) {
    return '$item: haftada yaklaşık $amount kullanılıyor';
  }

  @override
  String twinWeekly(String day) {
    return 'Ev alışverişi $day günleri tekrarlanıyor';
  }

  @override
  String twinSeason(String season, int percent) {
    String _temp0 = intl.Intl.selectLogic(season, {
      'winter': 'Kışın',
      'spring': 'İlkbaharda',
      'summer': 'Yazın',
      'other': 'Sonbaharda',
    });
    return '$_temp0 market harcaması yaklaşık %$percent artıyor';
  }

  @override
  String twinCommitment(String name, String amount) {
    return 'Aylık bir ödeme: $name, yaklaşık $amount';
  }

  @override
  String twinTransport(String mode, int count) {
    String _temp0 = intl.Intl.selectLogic(mode, {
      'fuel': 'Yakıt için ödüyorsun',
      'ride': 'Taksi veya yolculuk uygulamaları için ödüyorsun',
      'other': 'Toplu taşıma için ödüyorsun',
    });
    return '$_temp0 (ayda yaklaşık $count)';
  }

  @override
  String twinWhy(String evidence, int window, String date, int confidence) {
    return 'Neden: son $window günde $evidence, sonuncusu $date. Zad %$confidence emin';
  }

  @override
  String twinEvidenceUse(int count) {
    return 'stok $count kez azaldı';
  }

  @override
  String twinEvidenceRepurchase(int count) {
    return '$count tekrar alımdan bir tahmin';
  }

  @override
  String twinEvidenceWeekly(int count, int total) {
    return '$total alışveriş gününden $count tanesi bu güne denk geldi';
  }

  @override
  String twinEvidenceSeason(int count) {
    return 'bu mevsim $count yılda olağanın üzerindeydi';
  }

  @override
  String twinEvidenceCommitment(int count) {
    return 'yaklaşık bir ay arayla $count ödeme';
  }

  @override
  String twinEvidenceTransport(int count) {
    return 'bu harcama $count günde kaydedildi';
  }

  @override
  String get twinWrongBody =>
      '30 gün gizlenecek. Sonrasında tekrar görünebilir; istediğin zaman geri getirebilirsin.';

  @override
  String get sleepDiscloseTitle => 'Zad uyku saatlerini öğrensin mi?';

  @override
  String get sleepDiscloseBody =>
      'Kabul edersen telefonun, uygulama kapalıyken bile, gece ekranın ne zaman kilitlenip açıldığını kaydeder; böylece sen uyurken Zad sessiz kalır. Bu anlar telefonunda kalır; Zad\'ın sunucusuna yalnızca yatış saatin, kalkış saatin ve gece sayısı gönderilir. İstediğin zaman kapatabilirsin; bu, öğrenileni temizler.';

  @override
  String get adSheetWatch => 'Bir reklam izle ve devam et';

  @override
  String get adSheetBody =>
      'Tek reklam, isteğin kendiliğinden yeniden gönderilir.';

  @override
  String get adSheetConfirming =>
      'Ödül onaylanıyor, ardından isteğin gönderiliyor…';

  @override
  String get adSheetLate => 'Ödül henüz bakiyene ulaşmadı.';

  @override
  String get adSheetCheckAgain => 'Tekrar kontrol et';

  @override
  String get adCardTitle => 'Reklam izle, hak kazan';

  @override
  String adCardGives(String reward) {
    return 'Bu reklam sana $reward verir';
  }

  @override
  String get adCardMore => 'Daha çok izle, daha çok kazan';

  @override
  String pricesPrivateRefused(String item) {
    return '“$item” fiyatı paylaşılmadı: ilaç ve sağlık fiyatları özeldir ve başkalarına asla gösterilmez.';
  }

  @override
  String get familyLinksMeds => 'İlaçlarımı kim görüyor';

  @override
  String get familyLinksMedsNote =>
      'Sen açana kadar hiç kimse. Yalnızca adları, dozları ve saatleri görürler; stokunu veya harcamanı asla. Özel ilaçlar özel kalır.';

  @override
  String get familyLinksMedsShared => 'Sana açılan ilaçlar';

  @override
  String familyLinksMedsFrom(String name) {
    return '$name tarafından';
  }

  @override
  String get familyLinksMedsNone => 'Henüz gösterilecek ilaç yok.';

  @override
  String familyLinksMedsFor(String name) {
    return '$name için';
  }

  @override
  String get familyLinksSomeone => 'Diğer evden biri';

  @override
  String get urgentRelayTitle => 'Uyuyorsam uyanık birine de haber ver';

  @override
  String get urgentRelayNote =>
      'Yalnızca acil durumlar (onaylanmayan bir doz veya randevu, SOS). Sana yine gelir; bir kopyası bilmesine izin verilen uyanık bir aile üyesine gider.';

  @override
  String get urgentRelayFailed => 'Kaydedilmedi. Tekrar dene.';

  @override
  String get carsTitle => 'Arabalar';

  @override
  String get carsHint =>
      'Yağ, lastik, akü, sigorta ve ehliyet; tarihe ve km\'ye göre';

  @override
  String carsStateCount(int count) {
    return 'Kayıtlı araba: $count';
  }

  @override
  String get carAdd => 'Araba ekle';

  @override
  String get carName => 'Araba adı';

  @override
  String get carOdometer => 'Şu anki kilometre (km), isteğe bağlı';

  @override
  String carReading(int km, String date) {
    return 'Kilometre: $km km ($date tarihinde)';
  }

  @override
  String carReadingNoDate(int km) {
    return 'Kilometre: $km km';
  }

  @override
  String get carReadingUnknown => 'Kilometre girilmedi';

  @override
  String get carUpdateReading => 'Kilometreyi güncelle';

  @override
  String get carDelete => 'Arabayı sil';

  @override
  String carDeleteConfirm(String name) {
    return '\"$name\" ve tüm kalemleri silinecek.';
  }

  @override
  String get carAddTask => 'Kalem ekle';

  @override
  String get carTaskOil => 'Motor yağı';

  @override
  String get carTaskTyres => 'Lastikler';

  @override
  String get carTaskBattery => 'Akü';

  @override
  String get carTaskInsurance => 'Sigorta';

  @override
  String get carTaskLicence => 'Ruhsat';

  @override
  String get carIntervalDays => 'Kaç günde bir, isteğe bağlı';

  @override
  String get carIntervalKm => 'Kaç km\'de bir, isteğe bağlı';

  @override
  String get carLastDate => 'Son yapılış (YYYY-AA-GG), isteğe bağlı';

  @override
  String get carLastKm => 'Son seferki kilometre (km), isteğe bağlı';

  @override
  String get carDueDate => 'Bitiş tarihi (YYYY-AA-GG)';

  @override
  String get carDoneToday => 'Bugün yapıldı';

  @override
  String get carDoneKm =>
      'Şu anki kilometre (km); olmadan km hatırlatması olmaz';

  @override
  String get carEdit => 'Düzenle';

  @override
  String get carSave => 'Kaydet';

  @override
  String get carCancel => 'Vazgeç';

  @override
  String carExpiresOn(String date) {
    return '$date tarihinde bitiyor';
  }

  @override
  String carExpiredOn(String date) {
    return '$date tarihinde bitti';
  }

  @override
  String carDueOn(String date) {
    return '$date tarihinde yapılmalı';
  }

  @override
  String carWasDueOn(String date) {
    return '$date tarihinde yapılmalıydı';
  }

  @override
  String carKmLeft(int left, int due, int reading) {
    return 'Son okumana ($reading km) göre $due km\'ye $left km kaldı';
  }

  @override
  String carKmOver(int due, int reading) {
    return 'Son okumana ($reading km) göre süresi geçti ($due km)';
  }

  @override
  String get carKmNeeds =>
      'Km hatırlatması için hem şu anki hem son seferki kilometre gerekir';

  @override
  String get carUnknown => 'Henüz bilinmiyor, ayrıntılarını ekle';

  @override
  String get carSaveFailed => 'Kaydedilmedi, bağlantını kontrol et.';

  @override
  String get guardReason_car_task_invalid => 'Bilinmeyen araba kalemi';

  @override
  String get guardReason_car_not_found => 'O araba hesabında kayıtlı değil';

  @override
  String get guardReason_car_task_exists =>
      'O kalem bu araba için zaten kayıtlı';

  @override
  String get guardReason_car_field_invalid => 'O alan bu kaleme ait değil';

  @override
  String get guardReason_km_invalid =>
      'Kilometre veya mesafe tam km sayısı olmalı';

  @override
  String get pantryMergeAction => 'Başka bir ürünle aynı mı? Birleştir';

  @override
  String pantryMergeTitle(String item) {
    return '“$item” hangi ürünle aynı?';
  }

  @override
  String get pantryMergeKeepTitle => 'Hangi ad kalsın?';

  @override
  String pantryMergeKeepBody(String a, String b) {
    return '“$a” ve “$b” kilerde ve alışveriş listesinde tek ürün olur, miktarları toplanır. Birleştirme geri alınamaz.';
  }

  @override
  String pantryMergeDone(String item) {
    return '“$item” ile birleştirildi';
  }

  @override
  String get pantryMergeFailed =>
      'Hiçbir şey birleştirilmedi. Bağlantını kontrol edip tekrar dene.';

  @override
  String get pantryMergeNotSame => 'Aynı ürün değil';

  @override
  String get pantryMergeNotSameDone =>
      'Anlaşıldı, bu ikisini tekrar sormayacağız';

  @override
  String get pantryMergeNotSameFailed =>
      'Yanıt kaydedilmedi. Bağlantını kontrol edip tekrar dene.';

  @override
  String get notifShareTitle => 'Bildirimlerinden öğrenilenleri paylaşma';

  @override
  String get notifShareNote =>
      'Yalnızca başlıklar, tarihler ve teklifler: bildirim metni, tutar veya kod yok. Sen evet demeden kimse bir şey görmez.';

  @override
  String notifShareAsk(String name) {
    return '$name görebilsin mi?';
  }

  @override
  String get notifShareYes => 'İzin ver';

  @override
  String get notifShareNo => 'Hayır';

  @override
  String notifShareAllowed(String name) {
    return '$name görebilir';
  }

  @override
  String get notifShareStop => 'Durdur';

  @override
  String get notifShareSaved => 'Seçimin kaydedildi.';

  @override
  String get notifShareFailed => 'Kaydedilmedi. Tekrar dene.';

  @override
  String get notifShareItemsTitle =>
      'Onun bildirimlerinden (seninle paylaşılan)';

  @override
  String get notifShareSomeone => 'Bir aile üyesi';

  @override
  String get familyPantryAlertHint =>
      'Zad ona bir şeyin bittiğini söylediğinde, Bildirimler\'de ürünleri içeren bir satır alırsın.';

  @override
  String get familyPantryOpenNotifications => 'Bildirimleri aç';

  @override
  String get familyReportPantry => 'Kiler eksikleri: bildirimlerine gönderildi';

  @override
  String get familySharePantry => 'Kiler';

  @override
  String familyShareAskPantry(String name) {
    return '$name, kilerinde bazı şeylerin olup olmadığını görmek ve bir şey azaldığında haber almak istiyor';
  }

  @override
  String weekdayShort(String day) {
    String _temp0 = intl.Intl.selectLogic(day, {
      'd1': 'Pzt',
      'd2': 'Sal',
      'd3': 'Çar',
      'd4': 'Per',
      'd5': 'Cum',
      'd6': 'Cmt',
      'd7': 'Paz',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get schoolLoadFailed => 'Ders programı yüklenemedi';

  @override
  String get commonRetry => 'Tekrar dene';

  @override
  String get loadFailedTitle => 'Yüklenemedi';

  @override
  String get loadFailedBody => 'Bağlantını kontrol edip tekrar dene.';

  @override
  String get traitPromptTitle => 'Aile yöneticisi özelliklerini görsün mü?';

  @override
  String get traitPromptBody =>
      'Zad bazı şeyleri kendi verilerinden çıkarır ve onları yalnızca sen görürsün. Aile yöneticisinin görmesine izin verebilir ya da gizli tutabilirsin. Bunu Aile bölümündeki kendi sayfandan değiştirebilirsin.';

  @override
  String get traitPromptKeep => 'Gizli tut';

  @override
  String get traitCardTitle => 'Özellikler';

  @override
  String get traitCardPrivate =>
      'Kendi verilerinden çıkarıldı. Sen onaylamadıkça çıkarılanları başka kimse görmez.';

  @override
  String get traitCardShared =>
      'Onayladın: aile yöneticisi aşağıdakileri görebilir.';

  @override
  String get traitCardSharedWithYou =>
      'Bu kişi, verilerinden çıkarılanları görmeni onayladı.';

  @override
  String get traitCardMinor =>
      'Bir çocuk hakkında hiçbir şey çıkarılmaz. Burada yalnızca elle girilenler var.';

  @override
  String get traitCardNoAccount =>
      'Kendi hesabı yok, bu yüzden hiçbir şey çıkarılmaz. Burada yalnızca elle girilenler var.';

  @override
  String get traitCardStopped => 'Hakkında çıkarım yapılmasını durdurdun.';

  @override
  String get traitCardNotApproved =>
      'Kendi hesabından onaylayana kadar çıkarılan hiçbir şey sana gösterilmez.';

  @override
  String get traitCardEmpty => 'Henüz bir şey yok.';

  @override
  String get traitCardAdd => 'Not ekle';

  @override
  String get traitCardAddHint => 'Örneğin: acısız yemek sever';

  @override
  String get traitCardSave => 'Kaydet';

  @override
  String get traitCardDelete => 'Bu notu sil';

  @override
  String get traitCardApprove => 'Aile yöneticisi görsün';

  @override
  String get traitCardUnshare => 'Paylaşmayı durdur';

  @override
  String get traitCardStop => 'Çıkarımı durdur';

  @override
  String get traitCardResume => 'Çıkarımı tekrar aç';

  @override
  String traitCardSpending(String category, int share) {
    return 'Sık sık «$category» için harcıyor (alışverişlerin %$share kadarı)';
  }

  @override
  String traitCardInterest(String name) {
    return 'Sürekli «$name» ile ilgileniyor';
  }

  @override
  String traitCardCommitment(String title, String recurrence) {
    String _temp0 = intl.Intl.selectLogic(recurrence, {
      'monthly': 'aylık',
      'quarterly': 'üç aylık',
      'yearly': 'yıllık',
      'other': 'tekrarlayan',
    });
    return 'Tekrarlayan yükümlülük: $title ($_temp0)';
  }

  @override
  String traitCardSubscription(String title) {
    return '$title abonesi';
  }

  @override
  String traitCardAppointment(String title, String recurrence) {
    String _temp0 = intl.Intl.selectLogic(recurrence, {
      'daily': 'günlük',
      'weekly': 'haftalık',
      'monthly': 'aylık',
      'other': 'tekrarlayan',
    });
    return 'Tekrarlayan randevu: $title ($_temp0)';
  }

  @override
  String traitCardSource(String source) {
    String _temp0 = intl.Intl.selectLogic(source, {
      'you': 'Sen yazdın',
      'member': 'O yazdı',
      'holder': 'Aile yöneticisinden',
      'said': 'Zad\'a sohbette söyledin',
      'transactions': 'Harcamalardan',
      'obligations': 'Yükümlülüklerden',
      'subscriptions': 'Aboneliklerden',
      'appointments': 'Randevulardan',
      'other': 'Başka bir kaynak',
    });
    return '$_temp0';
  }

  @override
  String traitCardFrom(String source, String date) {
    return '$source · $date';
  }

  @override
  String get navMenu => 'Menü';

  @override
  String supportAgentLine(String body) {
    return 'Destek: $body';
  }

  @override
  String get supportLiveStarted =>
      'Şu anda bir destek temsilcisiyle konuşuyorsun. Buraya yaz, ona ulaşır; yanıtı burada görünür.';

  @override
  String get supportLiveFailed =>
      'Şu anda bağlayamadım — birazdan tekrar dene.';

  @override
  String get supportLiveSendFailed => 'Mesajın ulaşmadı — tekrar gönder.';

  @override
  String get supportLiveNow => 'Bir destek temsilcisiyle konuşuyorsun';

  @override
  String get supportLiveEnd => 'Sohbeti bitir';

  @override
  String get supportLiveAsk => 'Canlı sohbet';

  @override
  String get custodyTitle => 'Çocuğun kalacağı ev';

  @override
  String get custodyNote =>
      'Program işlemeden önce diğer ev onaylamalı. İki evden biri programı durdurabilir.';

  @override
  String get custodyPropose => 'Program öner';

  @override
  String get custodyEdit => 'Değişiklik öner';

  @override
  String get custodyOtherHome => 'diğer ev';

  @override
  String custodyTodayOurs(String child) {
    return '$child bugün bizim evde';
  }

  @override
  String custodyTodayAt(String child, String home) {
    return '$child bugün şurada: $home';
  }

  @override
  String custodyNextOurs(String when) {
    return 'Bizim eve sıradaki teslim: $when';
  }

  @override
  String custodyNextTheirs(String when) {
    return 'Diğer eve sıradaki teslim: $when';
  }

  @override
  String custodyZone(String zone) {
    return '$zone saatiyle';
  }

  @override
  String get custodyWaitingMine => 'Diğer evin onayı bekleniyor';

  @override
  String custodyWaitingTheirs(String child) {
    return 'Diğer ev $child için bir program önerdi';
  }

  @override
  String get custodyOldStays =>
      'Değişiklik onaylanana kadar onaylı program geçerli kalır.';

  @override
  String get custodyApprove => 'Onayla';

  @override
  String get custodyDecline => 'Reddet';

  @override
  String get custodyStop => 'Programı durdur';

  @override
  String custodyStopAsk(String child) {
    return '$child için program durdurulsun mu? İki ev için de durur.';
  }

  @override
  String get custodyWhichHome => 'Hangi evle?';

  @override
  String get custodyChild => 'Çocuk';

  @override
  String get custodyChildTyped => 'Adını yazacağım';

  @override
  String get custodyChildName => 'Çocuğun adı';

  @override
  String get custodyWeek => 'Bir hafta';

  @override
  String get custodyTwoWeeks => 'İki hafta';

  @override
  String get custodyDaysHint =>
      'Değiştirmek için güne dokun. Her eve en az bir gün gerekir.';

  @override
  String custodyWeekOf(String date) {
    return '$date haftası';
  }

  @override
  String custodyDayOurs(String day) {
    return '$day · bizde';
  }

  @override
  String custodyDayTheirs(String day) {
    return '$day · onlarda';
  }

  @override
  String custodyHandover(String time) {
    return 'Teslim saati: $time';
  }

  @override
  String get custodyTimezone => 'Saat dilimi';

  @override
  String get custodySend => 'Öneriyi gönder';

  @override
  String get custodyStale => 'Öneri değişti. En son haline bak.';

  @override
  String get custodyChildExists => 'Bu çocuğun zaten bir programı var.';

  @override
  String get custodyFailed => 'İşlem tamamlanmadı. Tekrar dene.';

  @override
  String get custodyDelegate => 'Sorumluluğu diğer eve devret';

  @override
  String get custodyDelegateUntil => 'Hangi günün sonuna kadar?';

  @override
  String custodyDelegatedOurs(String date) {
    return '$date gününün sonuna kadar sorumluluk bizim evde';
  }

  @override
  String custodyDelegatedTheirs(String date) {
    return '$date gününün sonuna kadar sorumluluk diğer evde';
  }

  @override
  String custodyDelegationWaiting(String date) {
    return 'Diğer evin kabulü bekleniyor ($date sonuna kadar)';
  }

  @override
  String custodyDelegationAsk(String child, String date) {
    return 'Diğer ev, $date sonuna kadar $child için sorumluluğu almanızı istiyor';
  }

  @override
  String get custodyDelegationAccept => 'Devralıyorum';

  @override
  String get custodyDelegationDecline => 'Devralmıyorum';

  @override
  String get custodyDelegationEnd => 'Devri bitir';

  @override
  String get custodyDelegationWithdraw => 'Teklifi geri çek';

  @override
  String get custodyDelegateNotYours =>
      'Yalnızca şu an sorumlu olan ev devredebilir.';

  @override
  String get introCarQuestion => 'Arabanız var mı?';

  @override
  String get introCarYes => 'Evet';

  @override
  String get introCarNo => 'Hayır';

  @override
  String scanBankDayQuestion(String amount, String merchant, String day) {
    return '$day tarihinde $merchant için $amount: bu fiş o banka çekimi mi?';
  }

  @override
  String get scanStockOnlySame => 'Yalnızca stok (aynı ödeme)';

  @override
  String get scanStockAndExpense => 'Stok + gider';

  @override
  String cashLeftRecorded(String amount) {
    return 'Kaydedildi, $amount nakit kaldı';
  }

  @override
  String get discPrivacyTitle => 'Evinizin güvenliği ve gizliliği';

  @override
  String get discPrivacySubtitle =>
      'Eviniz bize emanet: verileriniz nasıl korunuyor';

  @override
  String get discPrivacyIsolated =>
      'Verileriniz diğer tüm evlerden ayrı tutulur.';

  @override
  String get discPrivacyTransit =>
      'Telefonunuz ile sunucumuz arasında şifrelenir.';

  @override
  String get discPrivacySharing =>
      'İsteğe bağlı paylaşım, siz açana kadar kapalıdır.';

  @override
  String get discPrivacyNoSale => 'Verilerinizi satmayız.';

  @override
  String get discPrivacyControl => 'İstediğiniz zaman indirin veya silin.';

  @override
  String get discPrivacyWhere => 'İndirme ve hesap silme hesap ekranınızdadır.';

  @override
  String get discPrivacyFull => 'Gizlilik politikasının tamamı';

  @override
  String get discTry => 'Dene';

  @override
  String get discTourTitle => 'Zad’da hızlı tur';

  @override
  String get discTourSubtitle => 'Bir dakikada dört temel özellik';

  @override
  String get discTourChat => 'Her şeyi gönderin';

  @override
  String get discTourChatBody =>
      'Fiş fotoğrafı, banka mesajı, sesli not veya soru, tek kutuda.';

  @override
  String get discTourHome => 'Harcamalar ve kiler';

  @override
  String get discTourHomeBody => 'Evde ne var, ne bitiyor, ne harcadınız.';

  @override
  String get discTourHealth => 'Aile sağlığı ve ilaçlar';

  @override
  String get discTourHealthBody => 'Doz saatleri ve ilaç bitmeden uyarı.';

  @override
  String get discTourOffers => 'Fırsatlar ve tasarruf';

  @override
  String get discTourOffersBody => 'Evinizin ihtiyaçlarında fırsatlar.';

  @override
  String get discWhatCanI => 'Neler yapabilirim?';

  @override
  String get discSendAnything =>
      'Buraya her şeyi gönderin (fotoğraf, ses, banka mesajı veya soru), yerine koyayım.';

  @override
  String get discWelcomeSafety =>
      '🔒 Verileriniz diğer evlerden ayrıdır; paylaşım siz açana kadar kapalıdır.';

  @override
  String get discButtonExpense => 'Bir harcama kaydedin';

  @override
  String get discButtonTour => 'Hızlı tur';

  @override
  String get discExampleExpense => 'Ulaşıma 50 harcadım';

  @override
  String get discExampleShopping => 'Alışveriş listesine süt ve ekmek ekle';

  @override
  String get discExampleMedicine => 'İlacımı her gün 9’da hatırlat';

  @override
  String get discExampleMeal => 'Evdekilerle ne pişirebilirim?';

  @override
  String get discExampleAppointment => 'Perşembe 18:00’de doktor randevum var';

  @override
  String get discExampleMonth => 'Bu ay ne kadar harcadım?';

  @override
  String get heldReasonLowValue =>
      'seni rahatsız etmeye değeceğinden emin değildim';

  @override
  String get heldReasonFasting => 'oruçluyken akşam ezanını bekledim';

  @override
  String twinSpendStore(String name, int percent) {
    return 'Market alışverişinin çoğu $name üzerinden (alışveriş günlerinin %$percent\'i)';
  }

  @override
  String twinSpendSmall(String name, String amount) {
    return '$name için küçük ödemeler birikiyor: ayda yaklaşık $amount';
  }

  @override
  String twinSpendDay(String day, int percent) {
    return '$day günü harcama yükseliyor: günlük harcamaların %$percent\'i';
  }

  @override
  String twinEvidenceSpend(int count) {
    return 'bu harcama $count günde kaydedildi';
  }

  @override
  String get tasteTitle => 'Sevilen ve sevilmeyen yemekler';

  @override
  String get tasteBody =>
      'Yalnızca yemek önerilerinde, isimsiz kullanılır. Hiçbir yemek yasaklanmaz.';

  @override
  String get tasteEmpty => 'Henüz bir şey kaydedilmedi.';

  @override
  String get tasteFailed => 'Yemek tercihleri şu anda okunamadı.';

  @override
  String tasteLikes(String item) {
    return 'Seviyor: $item';
  }

  @override
  String tasteDislikes(String item) {
    return 'Damak tadına uymuyor: $item';
  }

  @override
  String get tasteAddLike => 'Sevilen ekle';

  @override
  String get tasteAddDislike => 'Sevilmeyen ekle';

  @override
  String get tasteHint => 'Örneğin: bamya';

  @override
  String get glTitle => 'Şeker ve insülin';

  @override
  String get glNotMedical =>
      'Zad tıbbi bir cihaz değildir; doktorun veya acil servisin yerini tutmaz.';

  @override
  String get glIntro =>
      'Ölçümlerini ve dozlarını kaydet. Zad seninle takip eder, doktorunun verdiği sınırlarda uyarır ve verileri doktorun için hazırlar. Zad teşhis koymaz, doz önermez.';

  @override
  String get glTurnOn => 'Takibi aç';

  @override
  String get glTurnOff => 'Takibi kapat';

  @override
  String get glTurnOffAsk =>
      'Takip kapatılsın mı? Kayıtların kalır, senden başkası göremez.';

  @override
  String get glGuardianOnly => 'Takibi velin açar ve ayarlar.';

  @override
  String get glChooseUnit =>
      'Önce ayarlardan cihazının birimini seç (mg/dL veya mmol/L).';

  @override
  String get glAlertOff =>
      'Tehlike uyarısı çalışmıyor. Doktorunun verdiği alt ve üst sınırı gir.';

  @override
  String get glAddReading => 'Ölçüm ekle';

  @override
  String get glAddDose => 'Doz ekle';

  @override
  String get glAte => 'Yemek yedim';

  @override
  String get glReadings => 'Ölçümler';

  @override
  String get glDoses => 'Dozlar';

  @override
  String get glNoReadings => 'Henüz ölçüm yok.';

  @override
  String get glNoDoses => 'Henüz doz yok.';

  @override
  String get glRegimen => 'Reçetendeki insülin';

  @override
  String get glAddRegimen => 'Reçeteden insülin ekle';

  @override
  String get glFromPrescription =>
      'Reçetende yazanı aynen gir. Zad hiçbir sayıyı hesaplamaz veya değiştirmez.';

  @override
  String get glKindMeal => 'Öğün öncesi';

  @override
  String get glKindLong => 'Uzun etkili';

  @override
  String get glInsulinName => 'İnsülin adı';

  @override
  String get glPrescribedUnits => 'Reçetedeki ünite';

  @override
  String get glAddTime => 'Saat ekle';

  @override
  String get glPenOpened => 'Kalem veya flakonun açıldığı gün';

  @override
  String get glPenValidDays =>
      'Açıldıktan sonra kaç gün kullanılır (prospektüsten)';

  @override
  String glPenExpired(String name) {
    return '$name: açıldıktan sonraki süre doldu. Prospektüse bak veya eczacıya sor.';
  }

  @override
  String glPenUntil(String date) {
    return 'Kalem $date tarihine kadar';
  }

  @override
  String get glUnitsTaken => 'Gerçekte aldığın ünite';

  @override
  String glUnitsCount(String units) {
    return '$units ünite';
  }

  @override
  String get glUnitsInvalid => 'Ünite sayısını gir.';

  @override
  String get glSite => 'Enjeksiyon yeri';

  @override
  String glLastSite(String site) {
    return 'Son kaydettiğin yer: $site';
  }

  @override
  String get glSiteAbdomenLeft => 'Karın, sol';

  @override
  String get glSiteAbdomenRight => 'Karın, sağ';

  @override
  String get glSiteThighLeft => 'Sol uyluk';

  @override
  String get glSiteThighRight => 'Sağ uyluk';

  @override
  String get glSiteArmLeft => 'Sol kol';

  @override
  String get glSiteArmRight => 'Sağ kol';

  @override
  String get glSiteButtockLeft => 'Kalça, sol';

  @override
  String get glSiteButtockRight => 'Kalça, sağ';

  @override
  String glDuplicate(int minutes) {
    return '$minutes dakika önce bir doz kaydettin. Emin misin?';
  }

  @override
  String get glValue => 'Ölçüm değeri';

  @override
  String get glValueInvalid => 'Sayıyı cihazda göründüğü gibi gir.';

  @override
  String glUnusual(String value, String unit) {
    return '$value $unit alışılmış aralığın dışında. Cihazda bu mu yazıyor?';
  }

  @override
  String get glCtxFasting => 'Açlık';

  @override
  String get glCtxBeforeMeal => 'Yemekten önce';

  @override
  String get glCtxAfterMeal => 'Yemekten sonra';

  @override
  String get glCtxBedtime => 'Yatmadan önce';

  @override
  String get glCtxOther => 'Diğer';

  @override
  String get glConfirmPhotoTitle => 'Ölçümü onayla';

  @override
  String get glConfirmPhotoBody =>
      'Sayıyı, birimi ve saati cihazdan kontrol et. Sen onaylamadan kaydedilmez.';

  @override
  String get glConfirmSave => 'Evet, kaydet';

  @override
  String get glSave => 'Kaydet';

  @override
  String get glCancel => 'İptal';

  @override
  String get glYes => 'Evet';

  @override
  String get glNo => 'Hayır';

  @override
  String get glRemove => 'Sil';

  @override
  String get glRemoveAsk => 'Bu kayıt silinsin mi?';

  @override
  String get glClear => 'Tarihi temizle';

  @override
  String get glNotSet => 'Belirlenmedi';

  @override
  String get glSaveFailed =>
      'Kaydedilemedi. İnternetini kontrol edip tekrar dene.';

  @override
  String get glLoadFailed => 'Veriler şu anda okunamadı.';

  @override
  String get glOfflineCopy => 'Bu, telefonundaki kopya.';

  @override
  String get glSettings => 'Takip ayarları';

  @override
  String get glUnit => 'Cihaz birimi';

  @override
  String get glLimitsFromDoctor =>
      'Sınırları doktorundan al. Zad kendi sayısını koymaz.';

  @override
  String get glLowLimit => 'Tehlikeli alt sınır';

  @override
  String get glHighLimit => 'Tehlikeli üst sınır';

  @override
  String get glDoctorInstructions =>
      'Düşük veya yüksek şeker için doktorumun talimatı';

  @override
  String get glDoctorPhone => 'Doktorun numarası';

  @override
  String get glEmergencyPhone => 'Acil numarası';

  @override
  String get glContactPhone => 'Numaram (yakınımın araması için)';

  @override
  String get glMealCheckMinutes =>
      'Öğün dozundan kaç dakika sonra “yedin mi?” diye sorayım (boş = sorma)';

  @override
  String get glHba1cEvery => 'HbA1c kaç ayda bir';

  @override
  String get glLastHba1c => 'Son HbA1c testi';

  @override
  String get glNextCheckup => 'Sıradaki kontrol';

  @override
  String get glSleepOptIn => 'Ölçümleri uyku saatlerimle karşılaştır';

  @override
  String get glLimitsInvalid =>
      'Birimi ve sınırları kontrol et: üst sınır alt sınırdan büyük olmalı.';

  @override
  String get glRemindersInvalid => 'Dakika 15–360, ay 1–12 olmalı.';

  @override
  String get glSharing => 'Kimler görebilir';

  @override
  String get glSharingBody =>
      'Sen isim seçene kadar kapalıdır, istediğin an kaldırabilirsin. Aile grubunda veya Telegram grubunda görünmez.';

  @override
  String get glAlertNeedsInternet =>
      'Telefonundaki tehlike uyarısı internetsiz çalışır; yakınına bildirim için internet gerekir.';

  @override
  String get glNoOneToChoose => 'Ailende henüz hesabı olan bir yetişkin yok.';

  @override
  String get glUnnamed => 'Aile üyesi';

  @override
  String get glCanSee => 'Ölçüm ve dozlarımı görebilir';

  @override
  String get glGetsAlerts => 'Ölçümüm sınırı aşınca bildirim alsın';

  @override
  String get glChannelAlerts => 'Şeker uyarıları';

  @override
  String glDangerTitle(String value) {
    return 'Ölçümün $value';
  }

  @override
  String get glDoctorSays => 'Doktorunun talimatı:';

  @override
  String get glMeasureAgainHint =>
      'Tekrar ölç, gerekirse doktorunu veya acili ara.';

  @override
  String get glPastLow =>
      'Ölçüm doktorunun verdiği alt sınıra ulaştı. Sakin ol.';

  @override
  String get glPastHigh =>
      'Ölçüm doktorunun verdiği üst sınıra ulaştı. Sakin ol.';

  @override
  String get glCallDoctor => 'Doktoru ara';

  @override
  String get glCallEmergency => 'Acili ara';

  @override
  String get glMeasureAgain => 'Tekrar ölç';

  @override
  String get glCareTitle => 'Takip ettiğim kişiler';

  @override
  String glNeedsCheck(String name) {
    return '$name için bir bakman gerekiyor';
  }

  @override
  String get glCall => 'Ara';

  @override
  String get glCheckedOnThem => 'Durumuna baktım';

  @override
  String get glNoOneSharedWithMe => 'Kimse ölçümlerini seninle paylaşmadı.';

  @override
  String get glChildTracking => 'Çocuğum için şeker takibi';

  @override
  String get glAteQuestion => 'Yemek yedin mi?';

  @override
  String get glAteQuestionBody =>
      'Öğün dozu kaydettin ama sonrasında yemek kaydı yok. Yemek yemezsen şeker düşebilir. Yediysen “Yemek yedim”e dokun.';

  @override
  String get glChannelChecks => 'Şeker takibi hatırlatmaları';

  @override
  String get glPhoto => 'Cihazın fotoğrafını çek';

  @override
  String get glPhotoPrivacy =>
      'Cihaz fotoğrafı yalnızca ücretli hizmetle okunur ve saklanmaz; sen onaylamadan hiçbir şey kaydedilmez.';

  @override
  String get glUnclear => 'Fotoğraf net değil. Sayıyı kendin yaz.';

  @override
  String get glOtherUnit =>
      'Fotoğraftaki birim seçtiğinden farklı. Cihazı kontrol edip sayıyı yaz.';

  @override
  String get prayerTitle => 'Namaz ve Ramazan';

  @override
  String get prayerFajr => 'İmsak (sabah)';

  @override
  String get prayerSunrise => 'Güneş';

  @override
  String get prayerDhuhr => 'Öğle';

  @override
  String get prayerAsr => 'İkindi';

  @override
  String get prayerMaghrib => 'Akşam (iftar)';

  @override
  String get prayerIsha => 'Yatsı';

  @override
  String get prayerFromPhone =>
      'Telefonunda konumuna göre hesaplanır. Konum gönderilmez.';

  @override
  String get prayerFromCapital =>
      'Bunlar başkentin vakitleri. Kendi vakitlerin için Yerlerim\'den konuma izin ver.';

  @override
  String get prayerCheck =>
      'Dakika hassasiyetinde hesap. Camininkiyle karşılaştırıp artı eksiyle düzelt.';

  @override
  String get prayerHanafi => 'Hanefi ikindi';

  @override
  String get prayerIftarAlert => 'Akşam vaktinde uyar';

  @override
  String get prayerSuhoorAlert =>
      'Sahur uyarısı (evin saati veya imsaktan 45 dakika önce)';

  @override
  String get prayerThirstTitle => 'Daha az susamak için';

  @override
  String get prayerThirstBody =>
      'Sahurda tuzlu, turşu, kafein ve ağır tatlıyı azalt. Su, yoğurt, salatalık ve meyve yardımcı olur. Suyu iftarla imsak arasına yay. Kronik hastalık, ilaç ya da gebelik varsa orucu ve ilaç saatlerini doktoruna sor.';

  @override
  String get prayerChannel => 'Zad — iftar ve sahur';

  @override
  String get prayerIftarTitle => 'Akşam vakti';

  @override
  String get prayerIftarBody => 'Su ve hurmayla yavaşça başla';

  @override
  String get prayerSuhoorTitle => 'Sahur vakti';

  @override
  String get prayerSuhoorBody => 'İmsaktan önce ye';

  @override
  String get glPatterns => 'Bu ayın gözlemleri';

  @override
  String glPatternsNotEnough(int min, int count) {
    return 'Henüz yeterli değil. Son bir ayda en az $min ölçüm gerekiyor; sende $count var.';
  }

  @override
  String get glPatternsNone =>
      'Bu ayın ölçümlerinde tekrar eden bir şey görünmüyor.';

  @override
  String get glSlotNight => 'gece';

  @override
  String get glSlotMorning => 'sabah';

  @override
  String get glSlotMidday => 'öğle';

  @override
  String get glSlotEvening => 'akşam';

  @override
  String glNoteAverage(String slot, String average, int count) {
    return 'Gözlem ($slot): $count ölçümde ortalaman $average.';
  }

  @override
  String glNoteHigh(String slot, int high, int count) {
    return 'Gözlem ($slot): $count ölçümün $high tanesi yüksek sınırında veya üstündeydi.';
  }

  @override
  String glNoteLow(String slot, int low, int count) {
    return 'Gözlem ($slot): $count ölçümün $low tanesi düşük sınırında veya altındaydı.';
  }

  @override
  String glNoteSleep(int inSleep, int total) {
    return 'Gözlem: sınırların dışındaki $total ölçümün $inSleep tanesi her zamanki uyku saatlerindeydi.';
  }

  @override
  String get glRegularityTitle => 'Son ayda kaydedilen dozlar';

  @override
  String glRegularity(String name, int doses, int days, int perDay) {
    return '$name: $days günde $doses doz kaydedildi (reçete: günde $perDay).';
  }

  @override
  String glRegularityNoTimes(String name, int doses, int days) {
    return '$name: $days günde $doses doz kaydedildi.';
  }

  @override
  String get glHba1cReminder => 'HbA1c testi zamanı';

  @override
  String get glCheckupReminder => 'Doktor randevusu';

  @override
  String glCareReminderBody(String day) {
    return 'Tarih: $day.';
  }

  @override
  String glHba1cNext(String day) {
    return 'Sonraki HbA1c testi: $day';
  }

  @override
  String glHba1cOverdue(String day) {
    return 'HbA1c testi $day tarihinde yapılacaktı. Yaptırdıysan tarihini ayarlara gir.';
  }

  @override
  String glCheckupOn(String day) {
    return 'Doktor randevusu: $day';
  }

  @override
  String get glReportShare => 'Ayın raporunu paylaş (PDF)';

  @override
  String get glReportPrivacy =>
      'Rapor telefonunda hazırlanır; sen paylaşmadıkça kimse almaz.';

  @override
  String get glReportTitle => 'Şeker ve insülin raporu';

  @override
  String glReportPeriod(String from, String to) {
    return '$from – $to';
  }

  @override
  String get glReportFailed => 'Rapor hazırlanamadı. Tekrar dene.';

  @override
  String get hcTitle => 'Sağlık durumum';

  @override
  String get hcIntro =>
      'Yalnızca yemek önerilerinin sırasını değiştirir, hiçbirini engellemez. Yapay zekâya adın, tanın ya da geçmişin olmadan kısa bir tercih gider.';

  @override
  String get hcDiabetes => 'Diyabetim var';

  @override
  String get hcHypertension => 'Yüksek tansiyonum var';

  @override
  String get hcAllergy => 'Gıda alerjim var';

  @override
  String get hcPregnancy => 'Hamilelik';

  @override
  String get hcAllergens => 'Neye alerjin var?';

  @override
  String get hcAllergenMilk => 'Süt';

  @override
  String get hcAllergenEggs => 'Yumurta';

  @override
  String get hcAllergenPeanuts => 'Yer fıstığı';

  @override
  String get hcAllergenNuts => 'Kuruyemiş';

  @override
  String get hcAllergenWheat => 'Buğday ve gluten';

  @override
  String get hcAllergenFish => 'Balık';

  @override
  String get hcAllergenShellfish => 'Kabuklu deniz ürünleri';

  @override
  String get hcAllergenSesame => 'Susam';

  @override
  String get hcAllergenSoy => 'Soya';

  @override
  String get hcAllergyWarning =>
      'Öneriler garanti değildir: içindekileri her zaman kendin kontrol et.';

  @override
  String get hcSaveFailed =>
      'Kaydedilmedi. Bu yalnızca yetişkinler içindir ve internet gerektirir.';

  @override
  String get rmFasting => 'Oruçluyum';

  @override
  String get rmWaterAlert => 'Akşam ile imsak arasında su içmeyi hatırlat';

  @override
  String get rmWaterHint => 'Ramazan\'da veya “Oruçluyum” açıkken çalışır';

  @override
  String get rmWaterTitle => 'Su vakti';

  @override
  String get rmWaterBody => 'İmsaktan önce yavaşça bir bardak';

  @override
  String rmEasyOn(String items) {
    return 'Kilerinizden sahurda az tüketin: $items';
  }

  @override
  String rmPrefer(String items) {
    return 'Kilerinizden sahura iyi gelenler: $items';
  }

  @override
  String get rmMedsTitle => 'Bazı ilaç saatleri oruç vaktine denk geliyor';

  @override
  String get rmMedsBody =>
      'Doktoruna danış, saati kendin değiştirme. İlaç hatırlatmaları aynen kalır.';

  @override
  String get rmOpenPharmacy => 'Eczaneyi aç';

  @override
  String get rmFamilyTitle => 'Evin sahuru';

  @override
  String get rmFamilyNone => 'Henüz saat belirlenmedi';

  @override
  String rmFamilyTime(String time) {
    return 'Saat: $time';
  }

  @override
  String rmFamilySuggest(String time) {
    return 'Çoğunuza uyan: $time';
  }

  @override
  String get rmFamilySet => 'Saati belirle';

  @override
  String get rmFamilyUse => 'Öneriyi kullan';

  @override
  String rmNotSuit(String names) {
    return 'Bu saat $names için uygun değil';
  }

  @override
  String rmUnknown(int count) {
    return 'Uyku saatini söylemeyen kişi sayısı: $count. Onlara sorun.';
  }

  @override
  String get rmBeforeFajr => 'Sahur imsaktan önce olmalı';

  @override
  String get rmSaveFailed => 'Kaydedilmedi. İnternet gerekiyor.';

  @override
  String get rmPlanTitle => 'Sahur çevresinde uykun';

  @override
  String get rmPlanAsk =>
      'Genelde ne zaman yatıp kalktığını söyle. Söylemeden tahmin yürütmeyiz.';

  @override
  String get rmPlanSet => 'Uyku saatlerimi gir';

  @override
  String get rmPlanBed => 'Genelde kaçta yatarsın?';

  @override
  String get rmPlanWake => 'Kaçta kalkarsın?';

  @override
  String rmPlanFirst(String from, String to) {
    return '$from ile $to arasında uyu';
  }

  @override
  String rmPlanSecond(String from, String to) {
    return 'Sabah namazından sonra $from ile $to arası';
  }

  @override
  String rmPlanNap(int minutes) {
    return 'Öğleden sonra yaklaşık $minutes dakika kestir';
  }

  @override
  String rmPlanBusy(String time) {
    return 'O sabahki ilk işin: $time';
  }

  @override
  String get rmSleepRange =>
      'Yatış 20.00–03.00, kalkış 04.00–12.00 arası olmalı';

  @override
  String get rxTitle => 'Eczane radarı';

  @override
  String get rxIntro =>
      'Seyahatte de olsan çevrendeki en yakın açık eczaneler.';

  @override
  String get rxTravel =>
      'Seyahatte misin? Yolculuğa yetecek ve biraz fazla ilacını reçetenle birlikte yanına al. İnsülin kullanıyorsan ve saat farkı varsa saatleri doktoruna sor.';

  @override
  String get rxMedicine => 'İlaç adı (isteğe bağlı)';

  @override
  String get rxFind => 'Çevremde ara';

  @override
  String get rxWebToo => 'İlacı web sayfalarında da ara';

  @override
  String get rxNoLocation => 'En yakın eczaneyi bulmak için konumun gerekiyor.';

  @override
  String get rxFailed => 'Arama yapılamadı. Tekrar dene.';

  @override
  String get rxNone => 'Çevrende eczane bulunamadı.';

  @override
  String get rxOpen24 => '24 saat açık';

  @override
  String get rxOpenNow => 'Şu an açık';

  @override
  String get rxClosedNow => 'Şu an kapalı';

  @override
  String get rxUnknownHours =>
      'Saatler bilinmiyor: gitmeden önce arayıp doğrula';

  @override
  String rxToday(String hours) {
    return 'Bugün: $hours';
  }

  @override
  String get rxSourceOfficial => 'Saatler eczanenin sitesinden';

  @override
  String get rxSourceOsm => 'Saatler OpenStreetMap\'ten';

  @override
  String get rxSourceGoogle => 'Saatler Google\'dan';

  @override
  String get rxAttribution =>
      'Yer verileri: © OpenStreetMap katkıcıları, bir kısmı Google\'dan.';

  @override
  String rxSold(String week) {
    return 'İşaret: burada satıldı, $week haftası (bir müşteri fişinden)';
  }

  @override
  String rxFound(String week) {
    return 'İşaret: biri ilacı burada buldu, $week haftası';
  }

  @override
  String rxSeenOpen(String week) {
    return 'İşaret: biri açık buldu, $week haftası';
  }

  @override
  String rxVisited(String week) {
    return 'İşaret: biri oradaydı, $week haftası';
  }

  @override
  String get rxCallFirst => 'Gitmeden önce arayıp doğrula.';

  @override
  String get rxSightings => 'Bu ilaç için şehrinde görülenler';

  @override
  String get rxWeb => 'Web aramasından, doğrulama değil';

  @override
  String get rxNeverAvailable =>
      'Zad bir ilacın stokta olduğunu garanti edemez ve başka ilaç önermez. Etken maddeyi yalnızca eczacıya sor.';

  @override
  String get rxCall => 'Ara';

  @override
  String get rxMap => 'Harita';

  @override
  String get rxFoundOpen => 'Açık buldum';

  @override
  String get rxFoundIt => 'İlacı buldum';

  @override
  String get rxShareTitle => 'Başkalarının ilaç bulmasına yardım et';

  @override
  String get rxShareBody =>
      'Sen açana kadar kapalı. Paylaşılan: eczane fişindeki ilaç adı, eczane, şehir ve hafta. Sokak uyarıları açıkken bir eczaneye ulaşırsan: birinin orada olduğu. Ad, fiyat, fotoğraf veya saat yok; günler sonra görünür. Psikiyatri, bağımlılık, cinsel yolla bulaşan hastalık, doğurganlık ve kürtaj ilaçları asla paylaşılmaz. İstediğin zaman kapatabilirsin; önceden paylaşılanlar anonimdir ve sana bağlanamaz.';

  @override
  String get rxShareFirst =>
      'Önce \"Başkalarının ilaç bulmasına yardım et\" seçeneğini aç.';

  @override
  String get rxShareFailed => 'Kaydedilmedi. İnternet gerekiyor.';

  @override
  String get rxThanks => 'Teşekkürler. Birkaç gün içinde başkaları görecek.';

  @override
  String get rxSensitive => 'Bu ilaç asla paylaşılmayanlardan.';

  @override
  String get rxNotSaved => 'Şu an kaydedilemedi.';

  @override
  String get psTitle => 'Bana özel';

  @override
  String get psMenuSubtitle =>
      'Sana ait notlar, eşyalar ve harcamalar, şifreli';

  @override
  String get psOnlyYou => 'Buradakiler yalnızca sana ait. Biz bile göremeyiz';

  @override
  String get psIntro =>
      'Özel notlar, eşyaların, harcamaların ve döngü takibi. Hepsi kaydedilmeden önce telefonunda şifrelenir.';

  @override
  String get psNotInBudget =>
      'Buraya yazılan harcamalar ev bütçesine eklenmez.';

  @override
  String get psStart => 'Alanı aç';

  @override
  String get psRecoveryTitle => 'Kurtarma anahtarı';

  @override
  String get psRecoveryExplain =>
      'Verilerini yeni telefonda geri getiren tek anahtar budur. Kopyala ve bu telefonun dışında güvenli bir yerde sakla.';

  @override
  String get psRecoveryWarning =>
      'Hem bu anahtarı hem telefonunu kaybedersen veriler kalıcı olarak gider. Biz kurtaramayız.';

  @override
  String get psCopy => 'Anahtarı kopyala';

  @override
  String get psCopied => 'Kopyalandı';

  @override
  String get psSavedConfirm => 'Anahtarı güvenli bir yere kaydettim';

  @override
  String get psPin => 'PIN (4-8 rakam)';

  @override
  String get psPinAgain => 'PIN tekrar';

  @override
  String get psActivate => 'Etkinleştir';

  @override
  String get psRestoreExplain =>
      'Bu alan hesabında zaten açık. Kurtarma anahtarını gir ve bu telefon için bir PIN seç.';

  @override
  String get psRestore => 'Geri yükle';

  @override
  String get psMistyped => 'Anahtar eksik veya yanlış yazılmış';

  @override
  String get psWrongKey => 'Bu, bu alanın anahtarı değil';

  @override
  String get psFailed => 'Bağlanılamadı. İnternetini kontrol edip tekrar dene.';

  @override
  String get psRetry => 'Tekrar dene';

  @override
  String get psUnlock => 'Aç';

  @override
  String get psWrongPin => 'PIN yanlış';

  @override
  String psPinWait(int seconds) {
    return '$seconds saniye bekleyip tekrar dene';
  }

  @override
  String get psForgotPin => 'PIN kodumu unuttum';

  @override
  String get psStartOver => 'Anahtarım kayboldu: alanı sil ve baştan başla';

  @override
  String get psDeleteSpace => 'Tüm alanı sil';

  @override
  String get psDeleteSpaceConfirm =>
      'Alandaki her şey sunucudan ve bu telefondan kalıcı olarak silinecek. Devam edilsin mi?';

  @override
  String get psShowKey => 'Kurtarma anahtarını göster';

  @override
  String get psLock => 'Kilitle';

  @override
  String get psTabNotes => 'Notlar';

  @override
  String get psTabItems => 'Eşyalarım';

  @override
  String get psTabExpenses => 'Harcamalarım';

  @override
  String get psTabCycle => 'Döngü';

  @override
  String get psEmptyNotes => 'Henüz not yok';

  @override
  String get psEmptyItems => 'Henüz eşya yok';

  @override
  String get psEmptyExpenses => 'Henüz harcama yok';

  @override
  String get psEmptyCycle => 'Henüz kayıt yok';

  @override
  String get psEmptyHint => 'Eklemek için + tuşuna bas';

  @override
  String get psAdd => 'Ekle';

  @override
  String get psSave => 'Kaydet';

  @override
  String get psCancel => 'Vazgeç';

  @override
  String get psDelete => 'Sil';

  @override
  String get psDeleteConfirm => 'Bu kayıt silinsin mi?';

  @override
  String get psNote => 'Not';

  @override
  String get psItemName => 'Ne olduğu';

  @override
  String get psAmount => 'Tutar';

  @override
  String get psExpenseWhat => 'Ne için';

  @override
  String psTotal(String total) {
    return 'Bu ay: $total';
  }

  @override
  String psPeriodStart(String day) {
    return 'Başlangıç: $day';
  }

  @override
  String psPeriodEnd(String day) {
    return 'Bitiş: $day';
  }

  @override
  String get psPeriodEndOpen => 'Bitiş: henüz değil';

  @override
  String get psSevere => 'Belirtiler şiddetli';

  @override
  String get psSymCramps => 'Kramp';

  @override
  String get psSymHeadache => 'Baş ağrısı';

  @override
  String get psSymBack => 'Bel ağrısı';

  @override
  String get psSymFatigue => 'Yorgunluk';

  @override
  String get psSymMood => 'Ruh hali değişimi';

  @override
  String get psSymBloating => 'Şişkinlik';

  @override
  String get psSymNausea => 'Bulantı';

  @override
  String get psSymDizzy => 'Baş dönmesi';

  @override
  String get psSymHeavy => 'Yoğun kanama';

  @override
  String psEstimate(String day) {
    return 'Sonraki (tahmini): $day civarı';
  }

  @override
  String psEstimateRange(String from, String to) {
    return 'Olası aralık: $from - $to';
  }

  @override
  String get psEstimateNeeds => 'Tahmin için en az iki başlangıç kaydet';

  @override
  String get psEstimateNote =>
      'Bu yalnızca bir tahmindir: doğum kontrolü, doğurganlık planlaması veya teşhis değildir.';

  @override
  String get psSeeDoctor => 'Bir doktora danışman iyi olur';

  @override
  String get psSupply => 'Öncesinde malzemeleri hatırlat';

  @override
  String get psSupplyHint => 'Bu telefonda ayrıntı göstermeyen bir hatırlatma';

  @override
  String get psReminderText => 'Zad\'dan bir hatırlatma';

  @override
  String homeDealsCheaperBy(String amount) {
    return 'Son ödediğinden $amount ucuz';
  }

  @override
  String homeDealsPaid(String price, String name) {
    return '$name için $price ödedin';
  }

  @override
  String get brainCardAnalysisTitle => 'Zad analizi';

  @override
  String get brainCardAnalysisBody =>
      'Paran nereye gidiyor ve ne değişti, rakamlarla';

  @override
  String get brainCardFamilyBody =>
      'Evin randevuları, görevleri ve aile ilaçları, kendi sayfasında';

  @override
  String get periodReportTitle => 'Dönem raporu';

  @override
  String get periodReportBody => 'Bir hafta, ay veya üç ay; ev veya tek kişi';

  @override
  String get periodReportWeek => 'Hafta';

  @override
  String get periodReportMonth => 'Ay';

  @override
  String get periodReportQuarter => '3 ay';

  @override
  String get periodReportEveryone => 'Herkes';

  @override
  String get periodReportTotal => 'Harcanan';

  @override
  String periodReportCount(int count) {
    return 'İşlem sayısı: $count';
  }

  @override
  String periodReportRange(String from, String to) {
    return '$from – $to';
  }

  @override
  String periodReportChange(String pct) {
    return 'Önceki döneme göre %$pct';
  }

  @override
  String get periodReportTooFew =>
      'Oran veya karşılaştırma için işlem sayısı çok az.';

  @override
  String get periodReportByCategory => 'Kategoriye göre';

  @override
  String get periodReportByDay => 'Gün gün';

  @override
  String get periodReportShare => 'PDF indir veya paylaş';

  @override
  String get periodReportFailed => 'Dosya oluşturulamadı, tekrar deneyin.';

  @override
  String get chefSceneWash => 'Zado yıkıyor';

  @override
  String get chefSceneChop => 'Zado doğruyor';

  @override
  String get chefSceneKnead => 'Zado yoğuruyor';

  @override
  String get chefSceneStir => 'Zado karıştırıyor';

  @override
  String get chefScenePour => 'Zado ekliyor';

  @override
  String get chefSceneFry => 'Zado kızartıyor';

  @override
  String get chefSceneBoil => 'Ocakta';

  @override
  String get chefSceneBake => 'Fırında';

  @override
  String get chefSceneRest => 'Dinlenmeye bırak';

  @override
  String get chefSceneServe => 'Servis zamanı';

  @override
  String get chefSceneOther => 'Zado yanında';

  @override
  String get zadStatusNotOn => 'Açık değil';

  @override
  String get zadStatusStreets => 'Mağaza yakını uyarıları';

  @override
  String get zadStatusSleep => 'Uyku saati öğrenme';

  @override
  String get zadStatusBankIdle =>
      'Zad banka bildirimlerini okumuyor. Açarsan harcamaların kendiliğinden kaydedilir.';

  @override
  String get zadStatusStreetsIdle =>
      'Market veya eczane yanından geçerken evin eksiklerini hatırlatır.';

  @override
  String get zadStatusStreetsNoLocation =>
      'Konum kapalı veya reddedilmiş, mağaza uyarıları durdu.';

  @override
  String get zadStatusSleepOk =>
      'Gece ekran kilidi saatlerinden öğrenir; sen uyurken Zad bildirim göndermez.';

  @override
  String get zadStatusSleepIdle =>
      'Gece ekran kilidi saatlerini kullanır. Bildirim erişimi gerekir.';

  @override
  String get zadStatusSleepNoAccess =>
      'Açık, ama bildirim erişimi olmadan hiçbir şey kaydedilmiyor.';

  @override
  String get zadStatusTurnOn => 'Aç';

  @override
  String get zadStatusTurnOff => 'Kapat';

  @override
  String get zadStatusTurnOffSettings => 'Ayarlardan kapat';

  @override
  String get zadStatusYourCall =>
      'Neyin açık olacağına sen karar verirsin; istediğin zaman değiştirebilirsin.';

  @override
  String get activationStreetsFailed =>
      'Şu an açılamadı. «Yerlerim» sayfasından tekrar dene.';

  @override
  String activationReminderTitle(String what) {
    return 'Aç: $what';
  }

  @override
  String get activationReminderBody =>
      'Açıktı ve durdu. Geri açmak istersen Zad\'ı aç.';

  @override
  String get zadStatusApps => 'Uygulamaların';

  @override
  String get zadStatusAppsOk => 'Zad seçtiğin uygulamaları okuyor.';

  @override
  String get zadStatusAppsIdle =>
      'Uygulama seçilmedi. Banka ve SMS, banka okumasına dahil.';

  @override
  String get zadStatusChoose => 'Seç';

  @override
  String get appChoiceTitle => 'Zad neleri okuyor?';

  @override
  String get appChoiceAskBody =>
      'Zad artık yalnızca SMS uygulamanı ve tanıdığı bankaları okuyor. Diğer uygulamalar (teslimat, mağaza, Absher veya tanımadığı bir banka) sen seçmedikçe okunmaz.';

  @override
  String get appChoiceAlways =>
      'SMS uygulaman ve Zad\'ın tanıdığı bankalar, erişim açıkken okunur. Bankanın uygulaması kaydedilmiyorsa aşağıdan seç.';

  @override
  String get appChoiceOffByDefault =>
      'Diğer her uygulama, sen açana kadar kapalıdır. Burada listelemek için telefonunda yalnızca adı tutulur.';

  @override
  String get appChoiceNeverChat =>
      'WhatsApp ve Telegram gibi sohbet uygulamaları asla okunmaz; tek kullanımlık şifreler (OTP) gönderilmez.';

  @override
  String get appChoiceWhatIsSent =>
      'Ayıklama telefonda yapılır: tutar, reddedilen veya bekleyen ödeme, teklif, randevu, sonuç, kargo ya da resmi işlem içerenler ve tanınan bir banka uygulamasının tutarsız mesajları da Zad sunucusuna ve yapay zeka hizmetine (Google Gemini veya Groq) gönderilir; numaraları maskelenmiş bir kopya hesabını silene kadar saklanır.';

  @override
  String get appChoiceAbsher =>
      'Absher uygulamasından yalnızca tür ve tarih alınır; kimlik numarası, plaka veya kod alınmaz.';

  @override
  String get appChoiceChildNothing =>
      'Çocuk hesabında hiçbir bildirim okunmaz.';

  @override
  String get appChoiceChild => 'Çocuk hesabında hiçbir bildirim okunmaz.';

  @override
  String get appChoiceNeedsAccess =>
      'Seçimlerin çalışması için bildirim erişimi gerekir.';

  @override
  String get appChoiceSuggested => 'Telefonundan öneriler';

  @override
  String get appChoiceOthers => 'Bildirim gönderen uygulamalar';

  @override
  String get appChoiceEmpty =>
      'Henüz gösterilecek uygulama yok. Bildirim gönderen her uygulama burada görünür.';

  @override
  String get bankDiscloseReads =>
      'Uygulama kapalıyken bile okunur: SMS uygulamanın, Zad\'ın tanıdığı bankaların ve yalnızca senin seçtiğin uygulamaların bildirimleri.';

  @override
  String get bankDiscloseSends =>
      'Seni ilgilendirenlerin (tutar, ödeme, teklif, randevu, kargo) başlığı ve metni Zad sunucusuna, yapay zeka hizmetine (Google Gemini veya Groq) ve bağladıysan Telegram\'a gönderilir.';

  @override
  String get bankDiscloseWhy =>
      'Neden: harcamalarını kaydetmek ve sana hatırlatmak için. Satmayız, reklam için kullanmayız.';

  @override
  String get bankDiscloseOtp => 'Tek kullanımlık şifreler (OTP) yok sayılır.';

  @override
  String get bankDiscloseOff =>
      'İstediğin zaman telefon ayarlarından kapatabilirsin.';

  @override
  String get bankDiscloseMore => 'Tüm ayrıntılar';

  @override
  String get bankWaitingFirst => 'Açık • ilk bildirim bekleniyor';

  @override
  String get presenceTitle => 'Evde kim var';

  @override
  String get presenceShare => 'Durumumu aileyle paylaş';

  @override
  String get presenceShareNote =>
      'Yalnızca evde ya da dışarıda. Konumun kimseye gönderilmez.';

  @override
  String get presenceHome => 'Evde 🏠';

  @override
  String get presenceAway => 'Dışarıda 🚗';

  @override
  String get presenceAsleep => 'Evde — uyuyor 😴';

  @override
  String get presenceUnknown => 'Bilinmiyor';

  @override
  String get presenceSomeone => 'Aileden biri';

  @override
  String get presenceSaveWifi => 'Ev Wi-Fi ağını kaydet';

  @override
  String get presenceUpdateWifi => 'Ev Wi-Fi ağını güncelle';

  @override
  String get presenceWifiSaved => 'Ev Wi-Fi ağı kaydedildi';

  @override
  String get presenceNoWifi =>
      'Ev Wi-Fi ağına bağlan, konumu aç ve tekrar dene';

  @override
  String get presenceLocationWhy =>
      'Zad evde olduğunu anlayabilsin diye Android, uygulamayı kullanırken konum izni ister: ev Wi-Fi ağını okumak ve bulunduğun yeri yalnızca telefonunda karşılaştırmak için. Konumun gönderilmez.';

  @override
  String get presenceContinue => 'Devam';

  @override
  String get presenceFailed => 'Olmadı, tekrar dene';

  @override
  String get bankDiscloseTls =>
      'Verilerin aktarım sırasında küresel güvenlik standardıyla (TLS) şifrelenir.';

  @override
  String get brainStatusTitle => 'Zad\'ın durumu';

  @override
  String get brainStatusConnected => 'Bağlı';

  @override
  String get brainStatusOffline => 'Şu an Zad’a ulaşılamıyor';

  @override
  String get brainStatusChecking => 'Kontrol ediliyor…';

  @override
  String get brainStatusNotifications => 'Bildirimler';

  @override
  String get brainStatusBank => 'Banka mesajlarını okuma';

  @override
  String get brainStatusAllowed => 'İzinli';

  @override
  String get brainStatusAllow => 'İzin ver';

  @override
  String brainStatusQuota(int percent) {
    return 'Bugünkü hakkının %$percent kadarını kullandın';
  }

  @override
  String get brainMapTabSections => 'Bölümler';

  @override
  String get brainMapTabNetwork => 'Kişiler ve yerler';

  @override
  String brainNotesCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count not',
      zero: 'not yok',
    );
    return '$_temp0';
  }

  @override
  String get hcBadgeDiabetes => 'Şeker';

  @override
  String get hcBadgeHypertension => 'Tansiyon';

  @override
  String get hcBadgeAllergy => 'Gıda alerjisi';

  @override
  String get hcBadgePregnancy => 'Hamilelik';

  @override
  String get hcMenuSubtitle => 'Zad’ın yemekte dikkate aldıkları';
}
