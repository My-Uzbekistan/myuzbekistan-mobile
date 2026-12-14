import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ru.dart';
import 'app_localizations_uz.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of FeatureMoreLocalizations
/// returned by `FeatureMoreLocalizations.of(context)`.
///
/// Applications need to include `FeatureMoreLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'locales/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: FeatureMoreLocalizations.localizationsDelegates,
///   supportedLocales: FeatureMoreLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the FeatureMoreLocalizations.supportedLocales
/// property.
abstract class FeatureMoreLocalizations {
  FeatureMoreLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static FeatureMoreLocalizations? of(BuildContext context) {
    return Localizations.of<FeatureMoreLocalizations>(
      context,
      FeatureMoreLocalizations,
    );
  }

  static const LocalizationsDelegate<FeatureMoreLocalizations> delegate =
      _FeatureMoreLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ru'),
    Locale('uz'),
  ];

  /// No description provided for @language.
  ///
  /// In ru, this message translates to:
  /// **'Язык приложения'**
  String get language;

  /// No description provided for @theme.
  ///
  /// In ru, this message translates to:
  /// **'Тема приложения'**
  String get theme;

  /// No description provided for @lanItem.
  ///
  /// In ru, this message translates to:
  /// **'{lang, select, en{Английский} ru{Русский} uz{Узбекский} other{} }'**
  String lanItem(String lang);

  /// No description provided for @langItemDefault.
  ///
  /// In ru, this message translates to:
  /// **'{lang, select, en{English} ru{Русский} uz{O\'zbekcha} other{} }'**
  String langItemDefault(String lang);

  /// No description provided for @selectLanguageTitle.
  ///
  /// In ru, this message translates to:
  /// **'Выберите язык интерфейса'**
  String get selectLanguageTitle;

  /// No description provided for @welcomeTitle.
  ///
  /// In ru, this message translates to:
  /// **'Добро пожаловать'**
  String get welcomeTitle;

  /// No description provided for @themeModes.
  ///
  /// In ru, this message translates to:
  /// **'{theme, select, system{Системная} light{Светлая} dark{Тёмная} other{}}'**
  String themeModes(String theme);

  /// Текст для гостевого пользователя
  ///
  /// In ru, this message translates to:
  /// **'Гость'**
  String get guest;

  /// No description provided for @action_all.
  ///
  /// In ru, this message translates to:
  /// **'Все'**
  String get action_all;

  /// No description provided for @currency_uzs.
  ///
  /// In ru, this message translates to:
  /// **'{value} сум'**
  String currency_uzs(Object value);

  /// No description provided for @nPhotos.
  ///
  /// In ru, this message translates to:
  /// **'{n} фото'**
  String nPhotos(Object n);

  /// No description provided for @getStarted.
  ///
  /// In ru, this message translates to:
  /// **'Начать'**
  String get getStarted;

  /// No description provided for @getStartedDescription.
  ///
  /// In ru, this message translates to:
  /// **'Получите полный доступ к возможностям, а также сохраняйте свои любимые вещи'**
  String get getStartedDescription;

  /// No description provided for @continueWithGoogle.
  ///
  /// In ru, this message translates to:
  /// **'Продолжить с Google'**
  String get continueWithGoogle;

  /// No description provided for @continueWithApple.
  ///
  /// In ru, this message translates to:
  /// **'Продолжить с Apple'**
  String get continueWithApple;

  /// No description provided for @averageCheck.
  ///
  /// In ru, this message translates to:
  /// **'Средний рейтинг'**
  String get averageCheck;

  /// No description provided for @search.
  ///
  /// In ru, this message translates to:
  /// **'Поиск'**
  String get search;

  /// No description provided for @rating.
  ///
  /// In ru, this message translates to:
  /// **'Рейтинг'**
  String get rating;

  /// No description provided for @favorites.
  ///
  /// In ru, this message translates to:
  /// **'Избранное'**
  String get favorites;

  /// No description provided for @n_items.
  ///
  /// In ru, this message translates to:
  /// **'{n} элементов'**
  String n_items(Object n);

  /// No description provided for @select_location.
  ///
  /// In ru, this message translates to:
  /// **'Выберите местоположение'**
  String get select_location;

  /// No description provided for @about.
  ///
  /// In ru, this message translates to:
  /// **'О нас'**
  String get about;

  /// No description provided for @uzbekistan.
  ///
  /// In ru, this message translates to:
  /// **'Узбекистан'**
  String get uzbekistan;

  /// No description provided for @loading_data.
  ///
  /// In ru, this message translates to:
  /// **'Загрузка данных'**
  String get loading_data;

  /// No description provided for @coming_soon.
  ///
  /// In ru, this message translates to:
  /// **'Вскоре!'**
  String get coming_soon;

  /// No description provided for @coming_soon_message.
  ///
  /// In ru, this message translates to:
  /// **'Мы работаем над чем-то великим.'**
  String get coming_soon_message;

  /// No description provided for @nothing_found.
  ///
  /// In ru, this message translates to:
  /// **'Ничего не найдено'**
  String get nothing_found;

  /// No description provided for @nothing_found_message.
  ///
  /// In ru, this message translates to:
  /// **'Ничего не найдено. Попробуйте снова!'**
  String get nothing_found_message;

  /// No description provided for @refresh.
  ///
  /// In ru, this message translates to:
  /// **'Обновить'**
  String get refresh;

  /// No description provided for @pageFailedToLoad.
  ///
  /// In ru, this message translates to:
  /// **'Страница не загрузилась'**
  String get pageFailedToLoad;

  /// No description provided for @something_went_wrong.
  ///
  /// In ru, this message translates to:
  /// **'Что-то пошло не так. Пожалуйста, попробуйте еще раз.'**
  String get something_went_wrong;

  /// No description provided for @generalEmergency.
  ///
  /// In ru, this message translates to:
  /// **'Аварийная служба'**
  String get generalEmergency;

  /// No description provided for @touristPolice.
  ///
  /// In ru, this message translates to:
  /// **'Туристическая полиция'**
  String get touristPolice;

  /// No description provided for @fire.
  ///
  /// In ru, this message translates to:
  /// **'Пожарная служба'**
  String get fire;

  /// No description provided for @police.
  ///
  /// In ru, this message translates to:
  /// **'Полиция'**
  String get police;

  /// No description provided for @medical.
  ///
  /// In ru, this message translates to:
  /// **'Скорая помощь'**
  String get medical;

  /// No description provided for @gasEmergency.
  ///
  /// In ru, this message translates to:
  /// **'Газовая аварийная служба'**
  String get gasEmergency;

  /// No description provided for @emergencyContacts.
  ///
  /// In ru, this message translates to:
  /// **'Номера экстренных служб'**
  String get emergencyContacts;

  /// No description provided for @usefulTips.
  ///
  /// In ru, this message translates to:
  /// **'Полезные советы'**
  String get usefulTips;

  /// No description provided for @logout.
  ///
  /// In ru, this message translates to:
  /// **'Выйти из приложения'**
  String get logout;

  /// No description provided for @logout_confirm_title.
  ///
  /// In ru, this message translates to:
  /// **'Выйти из приложения?'**
  String get logout_confirm_title;

  /// No description provided for @exit.
  ///
  /// In ru, this message translates to:
  /// **'Выйти'**
  String get exit;

  /// No description provided for @logoutConfirmation.
  ///
  /// In ru, this message translates to:
  /// **'Вы собираетесь выйти из приложения'**
  String get logoutConfirmation;

  /// No description provided for @deleteAccountConfirmation.
  ///
  /// In ru, this message translates to:
  /// **'Ваша учетная запись и все данные, такие как, сохраненные места и банковские карты будут удалены'**
  String get deleteAccountConfirmation;

  /// No description provided for @delete_account_confirm_title.
  ///
  /// In ru, this message translates to:
  /// **'Удалить учетную запись?'**
  String get delete_account_confirm_title;

  /// No description provided for @deleteAccount.
  ///
  /// In ru, this message translates to:
  /// **'Удалить учетную запись'**
  String get deleteAccount;

  /// No description provided for @cancel.
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get cancel;

  /// No description provided for @delete.
  ///
  /// In ru, this message translates to:
  /// **'Удалить'**
  String get delete;

  /// No description provided for @warning.
  ///
  /// In ru, this message translates to:
  /// **'Предупреждение'**
  String get warning;

  /// No description provided for @guest_chose.
  ///
  /// In ru, this message translates to:
  /// **'Выбор гостей'**
  String get guest_chose;

  /// No description provided for @distanceKm.
  ///
  /// In ru, this message translates to:
  /// **'км'**
  String get distanceKm;

  /// No description provided for @distanceM.
  ///
  /// In ru, this message translates to:
  /// **'м'**
  String get distanceM;

  /// No description provided for @continueAsGuest.
  ///
  /// In ru, this message translates to:
  /// **'Продолжить как гость'**
  String get continueAsGuest;

  /// No description provided for @notification.
  ///
  /// In ru, this message translates to:
  /// **'Уведомления'**
  String get notification;

  /// No description provided for @pin_code.
  ///
  /// In ru, this message translates to:
  /// **'PIN-код'**
  String get pin_code;

  /// No description provided for @biometric_auth.
  ///
  /// In ru, this message translates to:
  /// **'Вход со сканером'**
  String get biometric_auth;

  /// No description provided for @prayer_time_widget.
  ///
  /// In ru, this message translates to:
  /// **'Виджет намаза'**
  String get prayer_time_widget;

  /// No description provided for @iq_air_widget.
  ///
  /// In ru, this message translates to:
  /// **'Виджет IQAir'**
  String get iq_air_widget;

  /// No description provided for @about_app.
  ///
  /// In ru, this message translates to:
  /// **'О приложении'**
  String get about_app;

  /// No description provided for @log_in.
  ///
  /// In ru, this message translates to:
  /// **'Авторизоваться'**
  String get log_in;

  /// No description provided for @version.
  ///
  /// In ru, this message translates to:
  /// **'Версия'**
  String get version;

  /// No description provided for @privacy_policy.
  ///
  /// In ru, this message translates to:
  /// **'Политика конфиденциальности'**
  String get privacy_policy;

  /// No description provided for @licenses.
  ///
  /// In ru, this message translates to:
  /// **'Лицензии'**
  String get licenses;

  /// No description provided for @pin_code_create_title.
  ///
  /// In ru, this message translates to:
  /// **'Придумайте код доступа'**
  String get pin_code_create_title;

  /// No description provided for @pin_code_repeat.
  ///
  /// In ru, this message translates to:
  /// **'Повторите'**
  String get pin_code_repeat;

  /// No description provided for @pinMismatch.
  ///
  /// In ru, this message translates to:
  /// **'Код не совпадает'**
  String get pinMismatch;

  /// No description provided for @resetPinTitle.
  ///
  /// In ru, this message translates to:
  /// **'Сбросить PIN-код'**
  String get resetPinTitle;

  /// No description provided for @resetPinMessage.
  ///
  /// In ru, this message translates to:
  /// **'Все данные будут удалены без возможности восстановления. Потребуется новая регистрация.'**
  String get resetPinMessage;

  /// No description provided for @resetPinAction.
  ///
  /// In ru, this message translates to:
  /// **'Сбросить\nкод'**
  String get resetPinAction;

  /// No description provided for @changePinTitle.
  ///
  /// In ru, this message translates to:
  /// **'Изменить PIN-код'**
  String get changePinTitle;

  /// No description provided for @enter_new_code.
  ///
  /// In ru, this message translates to:
  /// **'Введите новый код'**
  String get enter_new_code;

  /// No description provided for @delete_code.
  ///
  /// In ru, this message translates to:
  /// **'Удалить код'**
  String get delete_code;

  /// No description provided for @delete_pin_title.
  ///
  /// In ru, this message translates to:
  /// **'Удалить PIN-код'**
  String get delete_pin_title;

  /// No description provided for @delete_pin_message.
  ///
  /// In ru, this message translates to:
  /// **'Вход по PIN будет отключён. Вы сможете создать новый PIN в любой момент'**
  String get delete_pin_message;

  /// No description provided for @pincode_created.
  ///
  /// In ru, this message translates to:
  /// **'PIN-код успешно создан'**
  String get pincode_created;

  /// No description provided for @pincode_deleted.
  ///
  /// In ru, this message translates to:
  /// **'PIN-код удалён'**
  String get pincode_deleted;

  /// No description provided for @pinUpdated.
  ///
  /// In ru, this message translates to:
  /// **'PIN-код успешно обновлён.'**
  String get pinUpdated;

  /// No description provided for @enter_code.
  ///
  /// In ru, this message translates to:
  /// **'Введите код'**
  String get enter_code;

  /// No description provided for @authPrompt.
  ///
  /// In ru, this message translates to:
  /// **'Пройдите аутентификацию для доступа к приложению'**
  String get authPrompt;

  /// No description provided for @auth_phone_page_title.
  ///
  /// In ru, this message translates to:
  /// **'Введите ваш номер'**
  String get auth_phone_page_title;

  /// No description provided for @auth_phone_page_hint.
  ///
  /// In ru, this message translates to:
  /// **'Номер телефона'**
  String get auth_phone_page_hint;

  /// No description provided for @auth_phone_sms_hint.
  ///
  /// In ru, this message translates to:
  /// **'Мы вышлем вам SMS-код'**
  String get auth_phone_sms_hint;

  /// No description provided for @auth_phone_invalid_format.
  ///
  /// In ru, this message translates to:
  /// **'Неверный формат номера'**
  String get auth_phone_invalid_format;

  /// No description provided for @action_continue.
  ///
  /// In ru, this message translates to:
  /// **'Продолжить'**
  String get action_continue;

  /// No description provided for @accept_terms.
  ///
  /// In ru, this message translates to:
  /// **'Нажимая на кнопку, вы принимаете terms'**
  String get accept_terms;

  /// No description provided for @terms.
  ///
  /// In ru, this message translates to:
  /// **'условия пользовательского соглашения'**
  String get terms;

  /// No description provided for @auth_page_action_phone.
  ///
  /// In ru, this message translates to:
  /// **'Войти по номеру телефона'**
  String get auth_page_action_phone;

  /// No description provided for @premium.
  ///
  /// In ru, this message translates to:
  /// **'Premium'**
  String get premium;

  /// No description provided for @premiumActiveSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Premium подписка активна'**
  String get premiumActiveSubtitle;

  /// No description provided for @changePhotoTitle.
  ///
  /// In ru, this message translates to:
  /// **'Фото профиля'**
  String get changePhotoTitle;

  /// No description provided for @takePhotoFromCamera.
  ///
  /// In ru, this message translates to:
  /// **'Сделать фото'**
  String get takePhotoFromCamera;

  /// No description provided for @chooseFromGallery.
  ///
  /// In ru, this message translates to:
  /// **'Выбрать из галереи'**
  String get chooseFromGallery;

  /// No description provided for @photoUpdated.
  ///
  /// In ru, this message translates to:
  /// **'Фото профиля обновлено'**
  String get photoUpdated;

  /// No description provided for @photoUploadError.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось загрузить фото. Повторите попытку'**
  String get photoUploadError;

  /// No description provided for @premiumRequiredForPhoto.
  ///
  /// In ru, this message translates to:
  /// **'Эта функция доступна только для Premium'**
  String get premiumRequiredForPhoto;

  /// No description provided for @upgrade.
  ///
  /// In ru, this message translates to:
  /// **'Улучшить'**
  String get upgrade;

  /// No description provided for @edit.
  ///
  /// In ru, this message translates to:
  /// **'Редактировать'**
  String get edit;

  /// No description provided for @security.
  ///
  /// In ru, this message translates to:
  /// **'Безопасность'**
  String get security;

  /// No description provided for @contactUs.
  ///
  /// In ru, this message translates to:
  /// **'Связаться с нами'**
  String get contactUs;

  /// No description provided for @save.
  ///
  /// In ru, this message translates to:
  /// **'Сохранить'**
  String get save;

  /// No description provided for @firstName.
  ///
  /// In ru, this message translates to:
  /// **'Имя'**
  String get firstName;

  /// No description provided for @lastName.
  ///
  /// In ru, this message translates to:
  /// **'Фамилия'**
  String get lastName;

  /// No description provided for @phoneNumber.
  ///
  /// In ru, this message translates to:
  /// **'Номер телефона'**
  String get phoneNumber;

  /// No description provided for @registrationMethod.
  ///
  /// In ru, this message translates to:
  /// **'Способ регистрации:'**
  String get registrationMethod;

  /// No description provided for @viaGoogle.
  ///
  /// In ru, this message translates to:
  /// **'Через Google'**
  String get viaGoogle;

  /// No description provided for @scannerLogin.
  ///
  /// In ru, this message translates to:
  /// **'Вход со сканером'**
  String get scannerLogin;

  /// No description provided for @scannerLoginPrompt.
  ///
  /// In ru, this message translates to:
  /// **'Подтвердите, чтобы включить вход со сканером'**
  String get scannerLoginPrompt;

  /// No description provided for @biometricNotAvailable.
  ///
  /// In ru, this message translates to:
  /// **'Вход со сканером недоступен на вашем устройстве'**
  String get biometricNotAvailable;

  /// No description provided for @devices.
  ///
  /// In ru, this message translates to:
  /// **'Устройства'**
  String get devices;

  /// No description provided for @thisDevice.
  ///
  /// In ru, this message translates to:
  /// **'Это устройство'**
  String get thisDevice;

  /// No description provided for @activeSessions.
  ///
  /// In ru, this message translates to:
  /// **'Активные сеансы'**
  String get activeSessions;

  /// No description provided for @terminateOtherSessions.
  ///
  /// In ru, this message translates to:
  /// **'Завершить все остальные сеансы'**
  String get terminateOtherSessions;

  /// No description provided for @terminateConfirmTitle.
  ///
  /// In ru, this message translates to:
  /// **'Вы уверены, что хотите это завершить?'**
  String get terminateConfirmTitle;

  /// No description provided for @terminateOtherSessionsMessage.
  ///
  /// In ru, this message translates to:
  /// **'Это действие завершит работу всех остальных устройств'**
  String get terminateOtherSessionsMessage;

  /// No description provided for @terminateSessionMessage.
  ///
  /// In ru, this message translates to:
  /// **'Это устройство выйдет из приложения'**
  String get terminateSessionMessage;

  /// No description provided for @terminate.
  ///
  /// In ru, this message translates to:
  /// **'Завершить'**
  String get terminate;

  /// No description provided for @deviceOnline.
  ///
  /// In ru, this message translates to:
  /// **'online'**
  String get deviceOnline;

  /// No description provided for @unknownDevice.
  ///
  /// In ru, this message translates to:
  /// **'Неизвестное устройство'**
  String get unknownDevice;

  /// No description provided for @deviceOffline.
  ///
  /// In ru, this message translates to:
  /// **'Не в сети'**
  String get deviceOffline;

  /// No description provided for @deviceIpAddress.
  ///
  /// In ru, this message translates to:
  /// **'IP-адрес'**
  String get deviceIpAddress;

  /// No description provided for @deviceLocation.
  ///
  /// In ru, this message translates to:
  /// **'Геопозиция'**
  String get deviceLocation;

  /// No description provided for @signOutFromDevice.
  ///
  /// In ru, this message translates to:
  /// **'Выйти из устройства'**
  String get signOutFromDevice;

  /// No description provided for @noActiveSessions.
  ///
  /// In ru, this message translates to:
  /// **'Других активных сеансов нет'**
  String get noActiveSessions;

  /// No description provided for @premiumActiveUntil.
  ///
  /// In ru, this message translates to:
  /// **'Активен до {date}'**
  String premiumActiveUntil(String date);

  /// No description provided for @premiumBuySubscription.
  ///
  /// In ru, this message translates to:
  /// **'Приобретите подписку'**
  String get premiumBuySubscription;

  /// No description provided for @webViewExitTitle.
  ///
  /// In ru, this message translates to:
  /// **'Вы действительно хотите выйти?'**
  String get webViewExitTitle;

  /// No description provided for @webViewExitMessage.
  ///
  /// In ru, this message translates to:
  /// **'Страница закроется, введённые данные не сохранятся.'**
  String get webViewExitMessage;

  /// No description provided for @yes.
  ///
  /// In ru, this message translates to:
  /// **'Да'**
  String get yes;

  /// No description provided for @nearbyPlaces.
  ///
  /// In ru, this message translates to:
  /// **'Уведомления о местах рядом'**
  String get nearbyPlaces;

  /// No description provided for @nearbyPlacesDisclosureTitle.
  ///
  /// In ru, this message translates to:
  /// **'Интересные места рядом'**
  String get nearbyPlacesDisclosureTitle;

  /// No description provided for @nearbyPlacesDisclosureBody.
  ///
  /// In ru, this message translates to:
  /// **'Подскажем, когда вы проходите рядом с музеем, рестораном или достопримечательностью. Для этого MyUzbekistan использует ваше местоположение, даже когда приложение закрыто или не используется.'**
  String get nearbyPlacesDisclosureBody;

  /// No description provided for @nearbyPlacesDisclosureDistance.
  ///
  /// In ru, this message translates to:
  /// **'Местоположение используется только для поиска мест рядом с вами'**
  String get nearbyPlacesDisclosureDistance;

  /// No description provided for @nearbyPlacesDisclosureLimit.
  ///
  /// In ru, this message translates to:
  /// **'Не больше 2 уведомлений в день, ночью не беспокоим'**
  String get nearbyPlacesDisclosureLimit;

  /// No description provided for @nearbyPlacesDisclosureTurnOff.
  ///
  /// In ru, this message translates to:
  /// **'Отключить можно в любой момент в разделе «Еще»'**
  String get nearbyPlacesDisclosureTurnOff;

  /// No description provided for @nearbyPlacesDisclosureHint.
  ///
  /// In ru, this message translates to:
  /// **'Чтобы функция работала, когда приложение закрыто, нужен доступ к геопозиции «Всегда».'**
  String get nearbyPlacesDisclosureHint;

  /// No description provided for @nearbyPlacesDisclosureContinue.
  ///
  /// In ru, this message translates to:
  /// **'Продолжить'**
  String get nearbyPlacesDisclosureContinue;

  /// No description provided for @nearbyPlacesDisclosureLater.
  ///
  /// In ru, this message translates to:
  /// **'Не сейчас'**
  String get nearbyPlacesDisclosureLater;

  /// No description provided for @nearbyPlacesPermissionDenied.
  ///
  /// In ru, this message translates to:
  /// **'Чтобы функция работала, в настройках телефона откройте MyUzbekistan → Геопозиция и выберите «Всегда».'**
  String get nearbyPlacesPermissionDenied;

  /// No description provided for @nearbyPlacesTrackingTitle.
  ///
  /// In ru, this message translates to:
  /// **'Интересные места рядом'**
  String get nearbyPlacesTrackingTitle;

  /// No description provided for @nearbyPlacesTrackingText.
  ///
  /// In ru, this message translates to:
  /// **'Подскажем об интересных местах рядом с вами'**
  String get nearbyPlacesTrackingText;

  /// No description provided for @pin_invalid.
  ///
  /// In ru, this message translates to:
  /// **'Неверный PIN-код'**
  String get pin_invalid;

  /// No description provided for @coinBalance.
  ///
  /// In ru, this message translates to:
  /// **'Баланс коинов'**
  String get coinBalance;

  /// No description provided for @coinMarketTitle.
  ///
  /// In ru, this message translates to:
  /// **'Coin Market'**
  String get coinMarketTitle;

  /// No description provided for @coinMarketCardSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Обменивайте коины на подарки, промокоды и Premium'**
  String get coinMarketCardSubtitle;

  /// No description provided for @coinYourBalance.
  ///
  /// In ru, this message translates to:
  /// **'Ваш баланс'**
  String get coinYourBalance;

  /// No description provided for @coinHowToEarn.
  ///
  /// In ru, this message translates to:
  /// **'Оплачивайте у партнёров — коины начислятся автоматически'**
  String get coinHowToEarn;

  /// No description provided for @coinTotalEarned.
  ///
  /// In ru, this message translates to:
  /// **'Начислено'**
  String get coinTotalEarned;

  /// No description provided for @coinTotalSpent.
  ///
  /// In ru, this message translates to:
  /// **'Потрачено'**
  String get coinTotalSpent;

  /// No description provided for @coinMyGifts.
  ///
  /// In ru, this message translates to:
  /// **'Мои подарки'**
  String get coinMyGifts;

  /// No description provided for @coinHistory.
  ///
  /// In ru, this message translates to:
  /// **'История'**
  String get coinHistory;

  /// No description provided for @coinHistoryTitle.
  ///
  /// In ru, this message translates to:
  /// **'История коинов'**
  String get coinHistoryTitle;

  /// No description provided for @coinHistoryEmptyTitle.
  ///
  /// In ru, this message translates to:
  /// **'Пока нет операций'**
  String get coinHistoryEmptyTitle;

  /// No description provided for @coinHistoryEmptyMessage.
  ///
  /// In ru, this message translates to:
  /// **'Здесь появятся коины за оплату у партнёров'**
  String get coinHistoryEmptyMessage;

  /// No description provided for @coinToday.
  ///
  /// In ru, this message translates to:
  /// **'Сегодня'**
  String get coinToday;

  /// No description provided for @coinYesterday.
  ///
  /// In ru, this message translates to:
  /// **'Вчера'**
  String get coinYesterday;

  /// No description provided for @coinPartnersTitle.
  ///
  /// In ru, this message translates to:
  /// **'Где копить'**
  String get coinPartnersTitle;

  /// No description provided for @coinPartnersAll.
  ///
  /// In ru, this message translates to:
  /// **'Все'**
  String get coinPartnersAll;

  /// No description provided for @coinPartnerMinAmount.
  ///
  /// In ru, this message translates to:
  /// **'от {amount} сум'**
  String coinPartnerMinAmount(Object amount);

  /// No description provided for @coinGiftsTitle.
  ///
  /// In ru, this message translates to:
  /// **'Подарки'**
  String get coinGiftsTitle;

  /// No description provided for @coinProductsEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Подарков пока нет'**
  String get coinProductsEmpty;

  /// No description provided for @coinOutOfStock.
  ///
  /// In ru, this message translates to:
  /// **'Закончился'**
  String get coinOutOfStock;

  /// No description provided for @coinLimitReached.
  ///
  /// In ru, this message translates to:
  /// **'Лимит исчерпан'**
  String get coinLimitReached;

  /// No description provided for @coinAboutProduct.
  ///
  /// In ru, this message translates to:
  /// **'О подарке'**
  String get coinAboutProduct;

  /// No description provided for @coinProductType.
  ///
  /// In ru, this message translates to:
  /// **'{type, select, coupon{Купон} code{Промокод} premium{Premium} other{Подарок}}'**
  String coinProductType(String type);

  /// No description provided for @coinCouponValidity.
  ///
  /// In ru, this message translates to:
  /// **'Действует {days} дн. после получения'**
  String coinCouponValidity(Object days);

  /// No description provided for @coinCouponNoExpiry.
  ///
  /// In ru, this message translates to:
  /// **'Бессрочно'**
  String get coinCouponNoExpiry;

  /// No description provided for @coinPremiumDays.
  ///
  /// In ru, this message translates to:
  /// **'Premium на {days} дн.'**
  String coinPremiumDays(Object days);

  /// No description provided for @coinGet.
  ///
  /// In ru, this message translates to:
  /// **'Получить'**
  String get coinGet;

  /// No description provided for @coinNotEnough.
  ///
  /// In ru, this message translates to:
  /// **'Не хватает {amount} коинов'**
  String coinNotEnough(Object amount);

  /// No description provided for @coinPurchaseConfirmTitle.
  ///
  /// In ru, this message translates to:
  /// **'Подтвердите'**
  String get coinPurchaseConfirmTitle;

  /// No description provided for @coinPurchaseConfirmMessage.
  ///
  /// In ru, this message translates to:
  /// **'За «{title}» с баланса спишется {price} коинов'**
  String coinPurchaseConfirmMessage(Object price, Object title);

  /// No description provided for @coinConfirm.
  ///
  /// In ru, this message translates to:
  /// **'Подтвердить'**
  String get coinConfirm;

  /// No description provided for @coinPurchaseSuccessTitle.
  ///
  /// In ru, this message translates to:
  /// **'Подарок ваш!'**
  String get coinPurchaseSuccessTitle;

  /// No description provided for @coinPurchaseSuccessCode.
  ///
  /// In ru, this message translates to:
  /// **'Код также сохранён в разделе «Мои подарки»'**
  String get coinPurchaseSuccessCode;

  /// No description provided for @coinPurchaseSuccessPremium.
  ///
  /// In ru, this message translates to:
  /// **'Premium активирован до {date}'**
  String coinPurchaseSuccessPremium(Object date);

  /// No description provided for @coinDone.
  ///
  /// In ru, this message translates to:
  /// **'Готово'**
  String get coinDone;

  /// No description provided for @coinGiftsEmptyTitle.
  ///
  /// In ru, this message translates to:
  /// **'Подарков нет'**
  String get coinGiftsEmptyTitle;

  /// No description provided for @coinGiftsEmptyMessage.
  ///
  /// In ru, this message translates to:
  /// **'Обменяйте коины на подарки в Coin Market'**
  String get coinGiftsEmptyMessage;

  /// No description provided for @coinGoToMarket.
  ///
  /// In ru, this message translates to:
  /// **'Перейти в Coin Market'**
  String get coinGoToMarket;

  /// No description provided for @coinOrderStatus.
  ///
  /// In ru, this message translates to:
  /// **'{status, select, active{Активен} used{Использован} expired{Истёк} cancelled{Отменён} other{}}'**
  String coinOrderStatus(String status);

  /// No description provided for @coinOrderCancelledNote.
  ///
  /// In ru, this message translates to:
  /// **'Подарок отменён, коины возвращены на баланс'**
  String get coinOrderCancelledNote;

  /// No description provided for @coinValidUntil.
  ///
  /// In ru, this message translates to:
  /// **'Действует до {date}'**
  String coinValidUntil(Object date);

  /// No description provided for @coinPremiumUntil.
  ///
  /// In ru, this message translates to:
  /// **'Premium до {date}'**
  String coinPremiumUntil(Object date);

  /// No description provided for @coinPromoCode.
  ///
  /// In ru, this message translates to:
  /// **'Код'**
  String get coinPromoCode;

  /// No description provided for @coinCopy.
  ///
  /// In ru, this message translates to:
  /// **'Копировать'**
  String get coinCopy;

  /// No description provided for @coinCopied.
  ///
  /// In ru, this message translates to:
  /// **'Код скопирован'**
  String get coinCopied;

  /// No description provided for @coinPurchasedAt.
  ///
  /// In ru, this message translates to:
  /// **'Дата получения'**
  String get coinPurchasedAt;

  /// No description provided for @coinPrice.
  ///
  /// In ru, this message translates to:
  /// **'Цена'**
  String get coinPrice;

  /// No description provided for @coinNotFound.
  ///
  /// In ru, this message translates to:
  /// **'Подарок не найден'**
  String get coinNotFound;

  /// No description provided for @coinGenericError.
  ///
  /// In ru, this message translates to:
  /// **'Произошла ошибка. Попробуйте ещё раз'**
  String get coinGenericError;

  /// No description provided for @coinRetry.
  ///
  /// In ru, this message translates to:
  /// **'Повторить'**
  String get coinRetry;
}

class _FeatureMoreLocalizationsDelegate
    extends LocalizationsDelegate<FeatureMoreLocalizations> {
  const _FeatureMoreLocalizationsDelegate();

  @override
  Future<FeatureMoreLocalizations> load(Locale locale) {
    return SynchronousFuture<FeatureMoreLocalizations>(
      lookupFeatureMoreLocalizations(locale),
    );
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ru', 'uz'].contains(locale.languageCode);

  @override
  bool shouldReload(_FeatureMoreLocalizationsDelegate old) => false;
}

FeatureMoreLocalizations lookupFeatureMoreLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return FeatureMoreLocalizationsEn();
    case 'ru':
      return FeatureMoreLocalizationsRu();
    case 'uz':
      return FeatureMoreLocalizationsUz();
  }

  throw FlutterError(
    'FeatureMoreLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
