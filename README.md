# Ship From Phone

**Build, sign and release Android apps using only your phone.** No laptop, no Android Studio.

You write code in Termux (or AndroidIDE), run one command, and GitHub Actions builds your APK in the cloud. The finished APK lands in your phone's Downloads folder, and on Telegram if you want.

I built and shipped my own Play Store apps this way. This template is that setup, cleaned up so anyone can use it.

## What you get

- **One command to ship:** `bash scripts/ship.sh "fixed login bug"` commits, pushes, waits for the build and downloads the APK.
- **Automatic version numbers:** every build gets a new `versionCode`, so you never edit it by hand.
- **Signed release APK and AAB:** add your keystore once as a GitHub secret, and every build is Play Store ready.
- **GitHub Releases:** push a tag like `v1.2.0` and the APK and AAB are attached to a release.
- **APK on Telegram (optional):** a bot sends each new APK to your chat.
- **Low storage use:** build files are kept for 3 days only, so you stay inside GitHub's free quota.

## Quick start (about 10 minutes)

1. On GitHub, press **Use this template** and create your repo.
2. In Termux:
   ```bash
   pkg install -y git gh
   gh repo clone YOUR-NAME/YOUR-REPO && cd YOUR-REPO
   bash scripts/setup-termux.sh
   ```
3. Ship your first build:
   ```bash
   bash scripts/ship.sh "first build"
   ```
   The APK is saved in `Downloads/ship-from-phone/`. Tap it to install.

## Signed builds for the Play Store

```bash
bash scripts/make-keystore.sh
```

This makes a keystore and saves it as repo secrets (`KEYSTORE_BASE64`, `KEYSTORE_PASSWORD`, `KEY_ALIAS`, `KEY_PASSWORD`). From the next build on, you also get `app-release-*.apk` and `app-release-*.aab`.

Back up the `.jks` file somewhere safe. If you lose it, you can't update your app on the Play Store.

## Releases

```bash
bash scripts/ship.sh "new home screen" v1.2.0
```

The tag becomes the `versionName`, and a GitHub Release is created with the files attached.

## Get the APK on Telegram

```bash
bash scripts/telegram.sh
```

Make a bot with @BotFather, send it any message, then run the script. It saves `TELEGRAM_BOT_TOKEN` and `TELEGRAM_CHAT_ID` as secrets.

## Use it with your own app

Copy `.github/workflows/build.yml` and the `scripts/` folder into your project. Then, in your `app/build.gradle.kts`, read the version and signing values from environment variables the way [this template's app/build.gradle.kts](app/build.gradle.kts) does.

The workflow runs `gradle` directly, so your project doesn't need the Gradle wrapper jar. If your project has a wrapper, change `gradle` to `./gradlew` in the workflow.

## How it works

```
Termux (your phone)                GitHub Actions (cloud)
-------------------                ----------------------
edit code
bash scripts/ship.sh  --push-->    JDK 17 + Gradle
                                   assembleDebug
                                   assembleRelease (if keystore)
gh run watch          <--status--  upload APK
APK in Downloads      <--download- (and Telegram, Release)
```

## Requirements

- Android phone with [Termux](https://github.com/termux/termux-app) (install from F-Droid or GitHub, not the Play Store version)
- A free GitHub account

## Contributing

Issues and pull requests are welcome. Please read [CONTRIBUTING.md](CONTRIBUTING.md) first. If this helped you ship an app, a star helps other phone-only developers find it.

## License

MIT. Made by [Ishan Nayak](https://github.com/ISHANX007).
