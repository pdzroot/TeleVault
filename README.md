# TeleVault

Modern Telegram-based Cloud Storage (**TgDrive**) app built with **Flutter (Dart)**.

- **App Name:** TeleVault
- **Package Name:** `com.televault.android`
- **UI:** 2026 Dark-mode slate/navy theme with electric blue & cyan accents

## Automated APK Build (GitHub Actions)
Every push to `main` automatically builds a release APK via GitHub Actions.
1. Open the **Actions** tab in this repository.
2. Click the latest **Build TeleVault APK** run.
3. Download **`TeleVault-release-apk`** from **Artifacts**.

## Local Development
```bash
flutter create --platforms=android --org com.televault --project-name televault .
flutter pub get
flutter run
```

## Setup Telegram MTProto / Private Channel
1. Get `api_id` and `api_hash` from [my.telegram.org](https://my.telegram.org).
2. Create a **Private Channel** in Telegram.
3. Enter your credentials in **Settings** inside the TeleVault app.
