# OurMMessenger для iOS (простая WKWebView-обёртка)

Нативное приложение-обёртка на SwiftUI, которое открывает сайт
`https://our-m.work.gd/` в `WKWebView`.

Важно: собрать `.ipa` на Windows нельзя. Для сборки нужен **Mac с Xcode**
(или macOS в облаке). Исходники проекта можно переносить на Mac как есть.

## Что работает, пока приложение открыто

- вход и регистрация;
- чаты, группы, каналы, истории, стикеры, награды;
- аудио- и видеозвонки, групповые звонки (WebRTC), микрофон и камера;
- реакции, история звонков;
- поддержка с AI и модераторами;
- отправка фото и файлов;
- внешние ссылки открываются в Safari, `mailto:`/`tel:` — системными приложениями.

## Чего в этой версии нет

- **Звонки при свёрнутом или закрытом приложении.** iOS приостанавливает
  веб-страницу в фоне; для фоновых звонков нужны `CallKit` + `PushKit` + APNs
  и нативный WebRTC (это отдельный крупный проект).
- **Push-уведомления при закрытом приложении.** WKWebView не поддерживает Web Push.
  Для уведомлений нужен APNs и серверная отправка. Альтернатива без Mac —
  PWA в Safari (iOS 16.4+): добавление сайта на экран «Домой» и разрешение
  уведомлений.
- **Демонстрация экрана.** `getDisplayMedia` в WKWebView на iOS не поддерживается.
- **Фоновый микрофон во время звонка.** Без CallKit iOS его отберёт.

## Структура

```
mobile-ios/
  project.yml                    # спецификация для XcodeGen
  OurMMessenger/
    OurMMessengerApp.swift       # точка входа SwiftUI
    WebView.swift                # WKWebView + разрешения + навигация
    Info.plist                   # разрешения камеры/микрофона/фото
    Assets.xcassets/
      AppIcon.appiconset/        # иконки из Android-версии
      AccentColor.colorset/
  README.md
```

## Быстрая сборка (XcodeGen)

Требования: macOS, Xcode 15+, iPhone (или симулятор), Apple ID.

```bash
brew install xcodegen
cd mobile-ios
xcodegen generate
open OurMMessenger.xcodeproj
```

В Xcode:

1. Выберите target **OurMMessenger** → **Signing & Capabilities**.
2. В **Team** выберите свой Apple ID (бесплатный или платный).
3. При необходимости поменяйте **Bundle Identifier**:
   `ru.ourmmessenger.ios` (он должен быть уникальным).
4. Подключите iPhone, выберите его вверху Xcode и нажмите **Run**.
5. На iPhone при первом запуске: **Настройки → Основные → VPN и управление
   устройством → Developer App → Доверять**.

На iOS 16+ нужно включить **Режим разработчика**:
**Настройки → Конфиденциальность и безопасность → Режим разработчика**.

Бесплатный Apple ID: приложение работает **7 дней**, затем его нужно
переустановить из Xcode. Платный Apple Developer Program ($99/год) даёт
TestFlight и публикацию в App Store.

## Сборка без XcodeGen (вручную)

Если не хотите ставить XcodeGen:

1. Xcode → **File → New → Project → iOS → App**.
2. Product Name: `OurMMessenger`, Interface: **SwiftUI**, Language: **Swift**.
3. Удалите созданные `ContentView.swift`/`<Name>App.swift` и добавьте файлы из
   папки `OurMMessenger/` этого проекта.
4. В настройках target укажите `Info.plist` (или добавьте в существующий
   `NSCameraUsageDescription`, `NSMicrophoneUsageDescription`,
   `NSPhotoLibraryUsageDescription`, `NSPhotoLibraryAddUsageDescription`).
5. Добавьте `Assets.xcassets` в проект и выберите AppIcon.
6. Выберите Team и запустите на iPhone.

## Проверка

- Откройте чат и убедитесь, что сайт загрузился.
- Позвоните себе/другу: Android → iOS или iOS → Android.
- Разрешите камеру и микрофон при первом звонке.
- Проверьте загрузку фото в чат.
- Проверьте, что внешние ссылки открываются в Safari.

## Бесплатная сборка без Mac (GitHub Actions + Sideloadly)

Если нет Mac и Apple Developer Program:

1. Создайте **публичный** репозиторий на GitHub (например, `ourmessenger-ios`).
2. Загрузите в корень репозитория содержимое папки `mobile-ios/`:
   `project.yml`, папку `OurMMessenger`, `.github` и `README.md`.
   Важно: сначала распакуйте архив, чтобы `.github/workflows/ios.yml` оказался
   в корне репозитория.
3. Откройте вкладку **Actions** → **Build unsigned iOS IPA** → **Run workflow**.
4. Через несколько минут скачайте артефакт `OurMMessenger-unsigned-ipa`.
   Внутри — `OurMMessenger-unsigned.ipa` (неподписанный).
5. На Windows установите [Sideloadly](https://sideloadly.io/) (бесплатно).
6. Подключите iPhone, доверьте компьютеру, перетащите IPA в Sideloadly,
   введите свой **бесплатный Apple ID** и нажмите Start.
7. На iPhone включите **Режим разработчика** и доверьтесь профилю разработчика:
   **Настройки → Основные → VPN и управление устройством**.
8. Приложение будет работать **7 дней**. По истечении срока переподпишите тот же
   IPA в Sideloadly.

Бесплатный Apple ID не даёт TestFlight и App Store, а также ограничивает срок
подписи. Для публичного GitHub-репозитория macOS-раннеры GitHub Actions
бесплатны; для приватного расходуются бесплатные минуты аккаунта.

Для работы этого способа нужны Windows-ПК, iPhone, бесплатный Apple ID и
GitHub-аккаунт. Сборка на Windows невозможна — iPhone-приложение компилируется
на macOS-раннере в облаке.

## Ограничение App Store

Простая WebView-обёртка может быть отклонена по правилу 4.2 (minimum
functionality). Для личной установки, своих устройств или TestFlight это не
мешает. Если нужна публикация в App Store, приложение стоит дополнить
нативной функциональностью.

## Если позже понадобятся фоновые звонки

Это отдельный этап: CallKit, PushKit, APNs VoIP-пуши, нативный WebRTC и
изменения на сервере. Только для Android-APK фоновый звонок уже работает
через foreground-сервис.
