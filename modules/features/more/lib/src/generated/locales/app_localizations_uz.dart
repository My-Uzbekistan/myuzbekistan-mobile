// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Uzbek (`uz`).
class FeatureMoreLocalizationsUz extends FeatureMoreLocalizations {
  FeatureMoreLocalizationsUz([String locale = 'uz']) : super(locale);

  @override
  String get language => 'Ilova tili';

  @override
  String get theme => 'Ilova mavzusi';

  @override
  String lanItem(String lang) {
    String _temp0 = intl.Intl.selectLogic(lang, {
      'en': 'Inglizcha',
      'ru': 'Ruscha',
      'uz': 'O\'zbekcha',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String langItemDefault(String lang) {
    String _temp0 = intl.Intl.selectLogic(lang, {
      'en': 'English',
      'ru': 'Русский',
      'uz': 'O\'zbekcha',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get selectLanguageTitle => 'Interfeys tilini tanlang';

  @override
  String get welcomeTitle => 'Xush kelibsiz';

  @override
  String themeModes(String theme) {
    String _temp0 = intl.Intl.selectLogic(theme, {
      'system': 'Tizimli',
      'light': 'Yorug\'',
      'dark': 'Qorong\'i',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get guest => 'Mehmon';

  @override
  String get action_all => 'Barchasi';

  @override
  String currency_uzs(Object value) {
    return '$value so\'m';
  }

  @override
  String nPhotos(Object n) {
    return '$n ta rasm';
  }

  @override
  String get getStarted => 'Boshlash';

  @override
  String get getStartedDescription =>
      'Imkoniyatlardan to‘liq foydalanish uchun tizimga kiring va oʻzingiz yoqtirgan narsalarni ham saqlab oling';

  @override
  String get continueWithGoogle => 'Google orqali kirish';

  @override
  String get continueWithApple => 'Apple orqali kirish';

  @override
  String get averageCheck => 'O‘rtacha baxo';

  @override
  String get search => 'Qidiruv';

  @override
  String get rating => 'Reyting';

  @override
  String get favorites => 'Tanlanganlar';

  @override
  String n_items(Object n) {
    return '$n ta element';
  }

  @override
  String get select_location => 'Joylashuvni tanlang';

  @override
  String get about => 'Haqida';

  @override
  String get uzbekistan => 'O\'zbekiston';

  @override
  String get loading_data => 'Ma\'lumot yuklanmoqda';

  @override
  String get coming_soon => 'Tez kunlarda!';

  @override
  String get coming_soon_message => 'Biz ajoyib narsa ustida ishlayapmiz.';

  @override
  String get nothing_found => 'Hech narsa topilmadi';

  @override
  String get nothing_found_message => 'Hech narsa topilmadi. Qayta qidiring!';

  @override
  String get refresh => 'Yangilash';

  @override
  String get pageFailedToLoad => 'Sahifa yuklanmadi';

  @override
  String get something_went_wrong =>
      'Nimadir xato ketdi. Iltimos, qayta urinib ko‘ring.';

  @override
  String get generalEmergency => 'Favqulodda yordam';

  @override
  String get touristPolice => 'Turistlar politsiyasi';

  @override
  String get fire => 'Yong‘in xizmati';

  @override
  String get police => 'Politsiya';

  @override
  String get medical => 'Tez yordam';

  @override
  String get gasEmergency => 'Gaz xizmati';

  @override
  String get emergencyContacts => 'Favqulodda vaziyat raqamlari';

  @override
  String get usefulTips => 'Foydali maslahatlar';

  @override
  String get logout => 'Ilovadan chiqish';

  @override
  String get logout_confirm_title => 'Ilovadan chiqish?';

  @override
  String get exit => 'Chiqish';

  @override
  String get logoutConfirmation => 'Ilovadan chiqishni xohlaysizmi';

  @override
  String get deleteAccountConfirmation =>
      'Sizning hisobingiz va barcha ma’lumotlaringiz, jumladan saqlangan joylar va bank kartalari o‘chiriladi.';

  @override
  String get delete_account_confirm_title => 'Hisobni o‘chirish?';

  @override
  String get deleteAccount => 'Accountni o\'chirish';

  @override
  String get cancel => 'Bekor qilish';

  @override
  String get delete => 'O\'chirish';

  @override
  String get warning => 'Ogohlantirish';

  @override
  String get guest_chose => 'Mehmonlar tanlovi';

  @override
  String get distanceKm => 'km';

  @override
  String get distanceM => 'm';

  @override
  String get continueAsGuest => 'Mehmon sifatida davom etish';

  @override
  String get notification => 'Bildirishnomalar';

  @override
  String get pin_code => 'PIN-kod';

  @override
  String get biometric_auth => 'Biometrik kirish';

  @override
  String get prayer_time_widget => 'Namoz vidjeti';

  @override
  String get iq_air_widget => 'IQAir vidjeti';

  @override
  String get about_app => 'Ilova haqida';

  @override
  String get log_in => 'Kirish';

  @override
  String get version => 'Versiya';

  @override
  String get privacy_policy => 'Maxfiylik siyosati';

  @override
  String get licenses => 'Litsenziyalar';

  @override
  String get pin_code_create_title => 'Kirish ko\'didini yaratish';

  @override
  String get pin_code_repeat => 'Kodni takrorlang';

  @override
  String get pinMismatch => 'Kod mos kelmaydi';

  @override
  String get resetPinTitle => 'PIN-kodni tiklash';

  @override
  String get resetPinMessage =>
      'Barcha maʼlumotlar tiklab bo‘lmas darajada oʻchiriladi. Qayta roʻyxatdan oʻtish talab qilinadi.';

  @override
  String get resetPinAction => 'Kodni\ntiklash';

  @override
  String get changePinTitle => 'PIN-kodni o‘zgartirish';

  @override
  String get enter_new_code => 'Yangi kodni kiriting';

  @override
  String get delete_code => 'Kodni o‘chirish';

  @override
  String get delete_pin_title => 'PIN-kodni o‘chirish';

  @override
  String get delete_pin_message =>
      'PIN orqali kirish o‘chirib qo‘yiladi. Siz istalgan vaqtda yangi PIN yaratishingiz mumkin';

  @override
  String get pincode_created => 'PinCode muvaffaqqiyatli yaratildi';

  @override
  String get pincode_deleted => 'PinCode o‘chirildi';

  @override
  String get pinUpdated => 'PIN kodi muvaffaqiyatli yangilandi.';

  @override
  String get enter_code => 'Kodni kiriting';

  @override
  String get authPrompt => 'Ilovaga kirish uchun autentifikatsiyadan o‘ting';

  @override
  String get auth_phone_page_title => 'Raqamingizni kiriting';

  @override
  String get auth_phone_page_hint => 'Telefon raqami';

  @override
  String get auth_phone_sms_hint => 'Sizga SMS-kod yuboramiz';

  @override
  String get auth_phone_invalid_format => 'Raqam formati noto‘g‘ri';

  @override
  String get action_continue => 'Davom etish';

  @override
  String get accept_terms =>
      'Tugmani bosish orqali siz terms  rozilik bildirasiz';

  @override
  String get terms => 'Foydalanuvchi kelishuvi shartlariga';

  @override
  String get auth_page_action_phone => 'Telefon raqami orqali kirish';

  @override
  String get premium => 'Premium';

  @override
  String get premiumActiveSubtitle => 'Premium obuna faol';

  @override
  String get changePhotoTitle => 'Profil rasmi';

  @override
  String get takePhotoFromCamera => 'Kamera orqali suratga olish';

  @override
  String get chooseFromGallery => 'Galereyadan tanlash';

  @override
  String get photoUpdated => 'Profil rasmi yangilandi';

  @override
  String get photoUploadError =>
      'Rasmni yuklab bo\'lmadi. Qayta urinib ko\'ring';

  @override
  String get premiumRequiredForPhoto =>
      'Bu funksiya faqat Premium foydalanuvchilar uchun';

  @override
  String get upgrade => 'Yaxshilash';

  @override
  String get edit => 'Tahrirlash';

  @override
  String get security => 'Xavfsizlik';

  @override
  String get contactUs => 'Biz bilan bog\'lanish';

  @override
  String get save => 'Saqlash';

  @override
  String get firstName => 'Ism';

  @override
  String get lastName => 'Familiya';

  @override
  String get phoneNumber => 'Telefon raqami';

  @override
  String get registrationMethod => 'Ro\'yxatdan o\'tish usuli:';

  @override
  String get viaGoogle => 'Google orqali';

  @override
  String get scannerLogin => 'Skaner orqali kirish';

  @override
  String get scannerLoginPrompt =>
      'Skaner orqali kirishni yoqish uchun tasdiqlang';

  @override
  String get biometricNotAvailable =>
      'Qurilmangizda skaner orqali kirish mavjud emas';

  @override
  String get devices => 'Qurilmalar';

  @override
  String get thisDevice => 'Bu qurilma';

  @override
  String get activeSessions => 'Faol seanslar';

  @override
  String get terminateOtherSessions => 'Barcha boshqa seanslarni tugatish';

  @override
  String get terminateConfirmTitle => 'Buni tugatmoqchimisiz?';

  @override
  String get terminateOtherSessionsMessage =>
      'Bu amal barcha boshqa qurilmalarning ishini tugatadi';

  @override
  String get terminateSessionMessage =>
      'Bu qurilma ilovadan chiqarib yuboriladi';

  @override
  String get terminate => 'Tugatish';

  @override
  String get deviceOnline => 'online';

  @override
  String get unknownDevice => 'Noma\'lum qurilma';

  @override
  String get deviceOffline => 'Tarmoqda emas';

  @override
  String get deviceIpAddress => 'IP-manzil';

  @override
  String get deviceLocation => 'Joylashuv';

  @override
  String get signOutFromDevice => 'Qurilmadan chiqish';

  @override
  String get noActiveSessions => 'Boshqa faol seans yo\'q';

  @override
  String premiumActiveUntil(String date) {
    return '$date gacha faol';
  }

  @override
  String get premiumBuySubscription => 'Obunani xarid qiling';

  @override
  String get webViewExitTitle => 'Rostdan ham chiqib ketmoqchimisiz?';

  @override
  String get webViewExitMessage =>
      'Sahifa yopiladi, kiritilgan ma\'lumotlar saqlanmaydi.';

  @override
  String get yes => 'Ha';

  @override
  String get nearbyPlaces => 'Yaqin atrofdagi joylar haqida xabar';

  @override
  String get nearbyPlacesDisclosureTitle => 'Yaqin atrofdagi qiziqarli joylar';

  @override
  String get nearbyPlacesDisclosureBody =>
      'Shahar bo\'ylab sayr qilganingizda yoningizdagi muzey, restoran va diqqatga sazovor joylar haqida xabar beramiz. Buning uchun ilova yopiq bo\'lganda ham joylashuvingizdan foydalanamiz.';

  @override
  String get nearbyPlacesDisclosureDistance =>
      'Joylashuv faqat yaqin atrofdagi joylarni topish uchun ishlatiladi';

  @override
  String get nearbyPlacesDisclosureLimit =>
      'Kuniga 2 tadan ortiq xabar yubormaymiz, tunda bezovta qilmaymiz';

  @override
  String get nearbyPlacesDisclosureTurnOff =>
      '«Ko‘proq» bo\'limida istalgan vaqtda o\'chirib qo\'yishingiz mumkin';

  @override
  String get nearbyPlacesDisclosureHint =>
      'Ilova yopiq bo\'lganda ham ishlashi uchun joylashuvga «Har doim» ruxsati kerak bo\'ladi.';

  @override
  String get nearbyPlacesDisclosureContinue => 'Davom etish';

  @override
  String get nearbyPlacesDisclosureLater => 'Hozir emas';

  @override
  String get nearbyPlacesPermissionDenied =>
      'Funksiya ishlashi uchun telefon sozlamalarida MyUzbekistan → Joylashuv bo\'limida «Har doim» ni tanlang.';

  @override
  String get nearbyPlacesTrackingTitle => 'Yaqin atrofdagi joylar';

  @override
  String get nearbyPlacesTrackingText =>
      'Yoningizdagi qiziqarli joylar haqida xabar beramiz';

  @override
  String get pin_invalid => 'Noto‘g‘ri PIN-kod';

  @override
  String get coinBalance => 'Coin balansi';

  @override
  String get coinMarketTitle => 'Coin Market';

  @override
  String get coinMarketCardSubtitle =>
      'Coinlarni sovg\'a, promokod va Premium\'ga almashtiring';

  @override
  String get coinYourBalance => 'Sizning balansingiz';

  @override
  String get coinHowToEarn =>
      'Hamkorlarga to\'lov qiling — coin avtomatik yoziladi';

  @override
  String get coinTotalEarned => 'Yig\'ilgan';

  @override
  String get coinTotalSpent => 'Sarflangan';

  @override
  String get coinMyGifts => 'Mening sovg\'alarim';

  @override
  String get coinHistory => 'Tarix';

  @override
  String get coinHistoryTitle => 'Coin tarixi';

  @override
  String get coinHistoryEmptyTitle => 'Hozircha harakatlar yo\'q';

  @override
  String get coinHistoryEmptyMessage =>
      'Hamkorlarga to\'lov qilganingizda coinlar shu yerda ko\'rinadi';

  @override
  String get coinToday => 'Bugun';

  @override
  String get coinYesterday => 'Kecha';

  @override
  String get coinPartnersTitle => 'Qayerda yig\'ish mumkin';

  @override
  String get coinPartnersAll => 'Barchasi';

  @override
  String coinPartnerMinAmount(Object amount) {
    return '$amount so\'mdan boshlab';
  }

  @override
  String get coinGiftsTitle => 'Sovg\'alar';

  @override
  String get coinProductsEmpty => 'Hozircha sovg\'alar yo\'q';

  @override
  String get coinOutOfStock => 'Tugagan';

  @override
  String get coinLimitReached => 'Limit tugagan';

  @override
  String get coinAboutProduct => 'Sovg\'a haqida';

  @override
  String coinProductType(String type) {
    String _temp0 = intl.Intl.selectLogic(type, {
      'coupon': 'Kupon',
      'code': 'Promokod',
      'premium': 'Premium',
      'other': 'Sovg\'a',
    });
    return '$_temp0';
  }

  @override
  String coinCouponValidity(Object days) {
    return 'Xariddan keyin $days kun amal qiladi';
  }

  @override
  String get coinCouponNoExpiry => 'Muddatsiz';

  @override
  String coinPremiumDays(Object days) {
    return '$days kunlik Premium';
  }

  @override
  String get coinGet => 'Olish';

  @override
  String coinNotEnough(Object amount) {
    return 'Yana $amount coin yetishmaydi';
  }

  @override
  String get coinPurchaseConfirmTitle => 'Tasdiqlang';

  @override
  String coinPurchaseConfirmMessage(Object price, Object title) {
    return '«$title» uchun balansdan $price coin yechiladi';
  }

  @override
  String get coinConfirm => 'Tasdiqlash';

  @override
  String get coinPurchaseSuccessTitle => 'Sovg\'a sizniki!';

  @override
  String get coinPurchaseSuccessCode =>
      'Kod «Mening sovg\'alarim» bo\'limida ham saqlandi';

  @override
  String coinPurchaseSuccessPremium(Object date) {
    return 'Premium $date gacha faollashtirildi';
  }

  @override
  String get coinDone => 'Tayyor';

  @override
  String get coinGiftsEmptyTitle => 'Sovg\'alar yo\'q';

  @override
  String get coinGiftsEmptyMessage =>
      'Coinlarni Coin Market\'da sovg\'alarga almashtiring';

  @override
  String get coinGoToMarket => 'Coin Market\'ga o\'tish';

  @override
  String coinOrderStatus(String status) {
    String _temp0 = intl.Intl.selectLogic(status, {
      'active': 'Faol',
      'used': 'Ishlatilgan',
      'expired': 'Muddati o\'tgan',
      'cancelled': 'Bekor qilingan',
      'other': '',
    });
    return '$_temp0';
  }

  @override
  String get coinOrderCancelledNote =>
      'Sovg\'a bekor qilindi, coinlar balansga qaytarildi';

  @override
  String coinValidUntil(Object date) {
    return '$date gacha amal qiladi';
  }

  @override
  String coinPremiumUntil(Object date) {
    return 'Premium $date gacha';
  }

  @override
  String get coinPromoCode => 'Kod';

  @override
  String get coinCopy => 'Nusxalash';

  @override
  String get coinCopied => 'Kod nusxalandi';

  @override
  String get coinPurchasedAt => 'Olingan sana';

  @override
  String get coinPrice => 'Narxi';

  @override
  String get coinNotFound => 'Sovg\'a topilmadi';

  @override
  String get coinGenericError => 'Xatolik yuz berdi. Qayta urinib ko\'ring';

  @override
  String get coinRetry => 'Qayta urinish';
}
