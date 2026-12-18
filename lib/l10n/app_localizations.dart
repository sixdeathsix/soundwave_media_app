import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ru.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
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
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('ru')];

  /// No description provided for @appTitle.
  ///
  /// In ru, this message translates to:
  /// **'Soundwavemedia'**
  String get appTitle;

  /// No description provided for @appSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Кабинет музыкального дистрибьютора'**
  String get appSubtitle;

  /// No description provided for @navDashboard.
  ///
  /// In ru, this message translates to:
  /// **'Главная'**
  String get navDashboard;

  /// No description provided for @navReleases.
  ///
  /// In ru, this message translates to:
  /// **'Мои релизы'**
  String get navReleases;

  /// No description provided for @loginTitle.
  ///
  /// In ru, this message translates to:
  /// **'Вход в аккаунт'**
  String get loginTitle;

  /// No description provided for @loginDescription.
  ///
  /// In ru, this message translates to:
  /// **'Управляйте релизами, статистикой прослушиваний и роялти в одном месте.'**
  String get loginDescription;

  /// No description provided for @emailLabel.
  ///
  /// In ru, this message translates to:
  /// **'Email'**
  String get emailLabel;

  /// No description provided for @emailHint.
  ///
  /// In ru, this message translates to:
  /// **'artist@soundwave.media'**
  String get emailHint;

  /// No description provided for @passwordLabel.
  ///
  /// In ru, this message translates to:
  /// **'Пароль'**
  String get passwordLabel;

  /// No description provided for @passwordHint.
  ///
  /// In ru, this message translates to:
  /// **'Введите пароль'**
  String get passwordHint;

  /// No description provided for @showPasswordTooltip.
  ///
  /// In ru, this message translates to:
  /// **'Показать пароль'**
  String get showPasswordTooltip;

  /// No description provided for @hidePasswordTooltip.
  ///
  /// In ru, this message translates to:
  /// **'Скрыть пароль'**
  String get hidePasswordTooltip;

  /// No description provided for @loginButton.
  ///
  /// In ru, this message translates to:
  /// **'Войти'**
  String get loginButton;

  /// No description provided for @loggingIn.
  ///
  /// In ru, this message translates to:
  /// **'Вход...'**
  String get loggingIn;

  /// No description provided for @demoCredentialsTitle.
  ///
  /// In ru, this message translates to:
  /// **'Демо-доступ'**
  String get demoCredentialsTitle;

  /// No description provided for @demoCredentialsBody.
  ///
  /// In ru, this message translates to:
  /// **'Email: artist@soundwave.media\nПароль: 123456'**
  String get demoCredentialsBody;

  /// No description provided for @demoAutofillButton.
  ///
  /// In ru, this message translates to:
  /// **'Заполнить демо-данные'**
  String get demoAutofillButton;

  /// No description provided for @validationEmailEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Введите email'**
  String get validationEmailEmpty;

  /// No description provided for @validationEmailInvalid.
  ///
  /// In ru, this message translates to:
  /// **'Введите корректный email'**
  String get validationEmailInvalid;

  /// No description provided for @validationPasswordEmpty.
  ///
  /// In ru, this message translates to:
  /// **'Введите пароль'**
  String get validationPasswordEmpty;

  /// No description provided for @validationPasswordMinLength.
  ///
  /// In ru, this message translates to:
  /// **'Пароль должен содержать минимум 6 символов'**
  String get validationPasswordMinLength;

  /// No description provided for @logoutTooltip.
  ///
  /// In ru, this message translates to:
  /// **'Выйти из аккаунта'**
  String get logoutTooltip;

  /// No description provided for @logoutDialogTitle.
  ///
  /// In ru, this message translates to:
  /// **'Выход из аккаунта'**
  String get logoutDialogTitle;

  /// No description provided for @logoutDialogMessage.
  ///
  /// In ru, this message translates to:
  /// **'Вы уверены, что хотите завершить текущую сессию?'**
  String get logoutDialogMessage;

  /// No description provided for @logoutCancel.
  ///
  /// In ru, this message translates to:
  /// **'Отмена'**
  String get logoutCancel;

  /// No description provided for @logoutConfirm.
  ///
  /// In ru, this message translates to:
  /// **'Выйти'**
  String get logoutConfirm;

  /// No description provided for @dashboardGreeting.
  ///
  /// In ru, this message translates to:
  /// **'Привет, {name}!'**
  String dashboardGreeting(String name);

  /// No description provided for @dashboardOverviewSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Сводка по вашему каталогу и начислениям'**
  String get dashboardOverviewSubtitle;

  /// No description provided for @metricReleases.
  ///
  /// In ru, this message translates to:
  /// **'Релизы'**
  String get metricReleases;

  /// No description provided for @metricStreams.
  ///
  /// In ru, this message translates to:
  /// **'Прослушивания'**
  String get metricStreams;

  /// No description provided for @metricBalance.
  ///
  /// In ru, this message translates to:
  /// **'Текущий баланс'**
  String get metricBalance;

  /// No description provided for @recentUpdatesTitle.
  ///
  /// In ru, this message translates to:
  /// **'Последние обновления'**
  String get recentUpdatesTitle;

  /// No description provided for @noUpdatesTitle.
  ///
  /// In ru, this message translates to:
  /// **'Обновлений пока нет'**
  String get noUpdatesTitle;

  /// No description provided for @noUpdatesSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Здесь появятся уведомления о модерации и начислениях роялти.'**
  String get noUpdatesSubtitle;

  /// No description provided for @releasesTitle.
  ///
  /// In ru, this message translates to:
  /// **'Мои релизы'**
  String get releasesTitle;

  /// No description provided for @filterAll.
  ///
  /// In ru, this message translates to:
  /// **'Все'**
  String get filterAll;

  /// No description provided for @statusModeration.
  ///
  /// In ru, this message translates to:
  /// **'На модерации'**
  String get statusModeration;

  /// No description provided for @statusPublished.
  ///
  /// In ru, this message translates to:
  /// **'Опубликован'**
  String get statusPublished;

  /// No description provided for @statusRejected.
  ///
  /// In ru, this message translates to:
  /// **'Отклонён'**
  String get statusRejected;

  /// No description provided for @releaseDateLabel.
  ///
  /// In ru, this message translates to:
  /// **'Дата релиза: {date}'**
  String releaseDateLabel(String date);

  /// No description provided for @emptyReleasesTitle.
  ///
  /// In ru, this message translates to:
  /// **'Релизы не найдены'**
  String get emptyReleasesTitle;

  /// No description provided for @emptyReleasesSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'В выбранной категории пока нет релизов.'**
  String get emptyReleasesSubtitle;

  /// No description provided for @emptyAllReleasesSubtitle.
  ///
  /// In ru, this message translates to:
  /// **'Загрузите первый релиз, чтобы отслеживать его статус.'**
  String get emptyAllReleasesSubtitle;

  /// No description provided for @errorTitle.
  ///
  /// In ru, this message translates to:
  /// **'Произошла ошибка'**
  String get errorTitle;

  /// No description provided for @retryButton.
  ///
  /// In ru, this message translates to:
  /// **'Повторить'**
  String get retryButton;

  /// No description provided for @errorNetwork.
  ///
  /// In ru, this message translates to:
  /// **'Нет подключения к сети. Проверьте интернет и повторите попытку.'**
  String get errorNetwork;

  /// No description provided for @errorUnauthorized.
  ///
  /// In ru, this message translates to:
  /// **'Сессия истекла или неверные учётные данные.'**
  String get errorUnauthorized;

  /// No description provided for @errorServer.
  ///
  /// In ru, this message translates to:
  /// **'Ошибка сервера. Попробуйте позже.'**
  String get errorServer;

  /// No description provided for @errorValidation.
  ///
  /// In ru, this message translates to:
  /// **'Проверьте корректность введённых данных.'**
  String get errorValidation;

  /// No description provided for @errorUnknown.
  ///
  /// In ru, this message translates to:
  /// **'Не удалось выполнить запрос. Попробуйте ещё раз.'**
  String get errorUnknown;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ru'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ru':
      return AppLocalizationsRu();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
