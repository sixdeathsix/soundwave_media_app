// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get appTitle => 'Soundwavemedia';

  @override
  String get appSubtitle => 'Кабинет музыкального дистрибьютора';

  @override
  String get navDashboard => 'Главная';

  @override
  String get navReleases => 'Мои релизы';

  @override
  String get loginTitle => 'Вход в аккаунт';

  @override
  String get loginDescription =>
      'Управляйте релизами, статистикой прослушиваний и роялти в одном месте.';

  @override
  String get emailLabel => 'Email';

  @override
  String get emailHint => 'artist@soundwave.media';

  @override
  String get passwordLabel => 'Пароль';

  @override
  String get passwordHint => 'Введите пароль';

  @override
  String get showPasswordTooltip => 'Показать пароль';

  @override
  String get hidePasswordTooltip => 'Скрыть пароль';

  @override
  String get loginButton => 'Войти';

  @override
  String get loggingIn => 'Вход...';

  @override
  String get demoCredentialsTitle => 'Демо-доступ';

  @override
  String get demoCredentialsBody =>
      'Email: artist@soundwave.media\nПароль: 123456';

  @override
  String get demoAutofillButton => 'Заполнить демо-данные';

  @override
  String get validationEmailEmpty => 'Введите email';

  @override
  String get validationEmailInvalid => 'Введите корректный email';

  @override
  String get validationPasswordEmpty => 'Введите пароль';

  @override
  String get validationPasswordMinLength =>
      'Пароль должен содержать минимум 6 символов';

  @override
  String get logoutTooltip => 'Выйти из аккаунта';

  @override
  String get logoutDialogTitle => 'Выход из аккаунта';

  @override
  String get logoutDialogMessage =>
      'Вы уверены, что хотите завершить текущую сессию?';

  @override
  String get logoutCancel => 'Отмена';

  @override
  String get logoutConfirm => 'Выйти';

  @override
  String dashboardGreeting(String name) {
    return 'Привет, $name!';
  }

  @override
  String get dashboardOverviewSubtitle =>
      'Сводка по вашему каталогу и начислениям';

  @override
  String get metricReleases => 'Релизы';

  @override
  String get metricStreams => 'Прослушивания';

  @override
  String get metricBalance => 'Текущий баланс';

  @override
  String get recentUpdatesTitle => 'Последние обновления';

  @override
  String get noUpdatesTitle => 'Обновлений пока нет';

  @override
  String get noUpdatesSubtitle =>
      'Здесь появятся уведомления о модерации и начислениях роялти.';

  @override
  String get releasesTitle => 'Мои релизы';

  @override
  String get filterAll => 'Все';

  @override
  String get statusModeration => 'На модерации';

  @override
  String get statusPublished => 'Опубликован';

  @override
  String get statusRejected => 'Отклонён';

  @override
  String releaseDateLabel(String date) {
    return 'Дата релиза: $date';
  }

  @override
  String get emptyReleasesTitle => 'Релизы не найдены';

  @override
  String get emptyReleasesSubtitle => 'В выбранной категории пока нет релизов.';

  @override
  String get emptyAllReleasesSubtitle =>
      'Загрузите первый релиз, чтобы отслеживать его статус.';

  @override
  String get errorTitle => 'Произошла ошибка';

  @override
  String get retryButton => 'Повторить';

  @override
  String get errorNetwork =>
      'Нет подключения к сети. Проверьте интернет и повторите попытку.';

  @override
  String get errorUnauthorized => 'Сессия истекла или неверные учётные данные.';

  @override
  String get errorServer => 'Ошибка сервера. Попробуйте позже.';

  @override
  String get errorValidation => 'Проверьте корректность введённых данных.';

  @override
  String get errorUnknown => 'Не удалось выполнить запрос. Попробуйте ещё раз.';
}
