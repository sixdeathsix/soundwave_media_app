# Soundwave Media App

Демонстрационное мобильное приложение (Android / iOS) для музыкального дистрибьютора на Flutter.

## Функциональность

- **Авторизация** — вход по email и паролю с клиентской валидацией, подстановкой последнего email из `SharedPreferences`, сохранением токена в `flutter_secure_storage`, восстановлением сессии при запуске и выходом из аккаунта.
- **Главная панель** — приветствие артиста, сводка ключевых метрик (релизы, прослушивания, текущий баланс с форматированием через `intl`), лента последних обновлений с просмотром полной новости в bottom sheet, pull-to-refresh, скелетоны и экран ошибки с повтором.
- **Мои релизы** — список релизов с кэшированными обложками (`cached_network_image`), датами выпуска, цветовыми бейджами статусов («На модерации», «Опубликован», «Отклонён») и локальной фильтрацией по статусам.

## Стек и архитектура

- **Архитектура**: Feature-first + 3 слоя (`data`, `domain`, `presentation`) и общий `core`-слой.
- **State management & DI**: `flutter_riverpod` (`NotifierProvider`, `AsyncNotifierProvider`, `Provider`).
- **Навигация**: `go_router` (`StatefulShellRoute.indexedStack` + автоматический auth-redirect).
- **Сеть и модели**: `dio`, `freezed`, `json_serializable`.
- **Хранение и UI**: `flutter_secure_storage`, `shared_preferences`, `cached_network_image`, `intl`, `material_ui` (Material 3), русская локализация (`l10n`).

## Запуск проекта

Требуется **Flutter 3.50+** (Dart `^3.12.0`).

1. Установите зависимости, сгенерируйте локализацию и модели Freezed/JSON:

   **Windows (PowerShell):**
   ```powershell
   flutter pub get; flutter gen-l10n; dart run build_runner build --delete-conflicting-outputs
   ```

   **macOS / Linux:**
   ```bash
   flutter pub get && flutter gen-l10n && dart run build_runner build --delete-conflicting-outputs
   ```

2. Запустите приложение:
   ```bash
   flutter run
   ```

## Демо-данные для входа

- **Успешный вход**: `artist@soundwave.media` / `123456`
- **Симуляция ошибки сервера (`500`)**: `error@soundwave.media` / любой пароль от 6 символов
- **Ошибка авторизации (`401`)**: любая другая пара email/пароль

## API и переключение на сервер

По умолчанию запросы перехватывает `FakeBackendInterceptor` (`lib/core/network/fake_backend.dart`) с имитацией задержки 600–900 мс.

Чтобы переключиться на внешний API (например, локальный PHP-сервер `php -S 0.0.0.0:8000 index.php`) из папки mock_api, в `lib/core/network/dio_client.dart` установите `useFakeBackend: false`.
