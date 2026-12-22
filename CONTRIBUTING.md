# Contributing to Ship From Phone

Thanks for helping! Bug reports, docs fixes and code are all welcome.

If you made your own repo from this template, you can delete this file.

## Ground rules

- **Phone first.** Every step must work from Termux or a phone browser. No step may need a laptop or Android Studio.
- **Never commit secrets.** Keystores, passwords and bot tokens go in GitHub secrets only.
- **Stay inside the free quota.** Keep build files short-lived and builds fast.

## Testing a change

1. Make your own repo from this template.
2. Run `bash scripts/ship.sh "test"` and check that the APK builds and installs.
3. If you changed signing or releases, also test `bash scripts/make-keystore.sh` and a tag build.

## Pull requests

1. Fork and create a branch.
2. Describe what changed and how you tested it, with the phone and setup you used.
3. Keep one change per pull request.

By contributing you agree that your work is released under the MIT license.
