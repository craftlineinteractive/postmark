# Postmark

Turn photos into collectible stamps, kept in albums on your phone. A Flutter app for Android first.

- 16 stamp templates, an editor with frames, paper, text and photo effects, and albums that open like stamp books
- Everything stays on the phone. A backup to Google Drive is optional
- 20 languages, including Arabic from right to left

## Run it

```
flutter pub get
flutter run
```

## Test it

```
flutter analyze
flutter test
flutter test integration_test -d <device>
```

The last one replaces Postmark on that device and removes it, with its stamps, at the end. Use an emulator.

## Set it up

These settings are in `lib/core/config.dart`. While one is empty, the app says that the feature is not available yet. Only `googleServerClientId` is set so far.

| Setting | Turns on |
| --- | --- |
| `googleServerClientId` | Backup to Google Drive |
| `metaAppId` | Sharing to an Instagram story |
| `privacyPolicyUrl`, `termsUrl` | The privacy and terms pages |
| `supportEmail` | Contact Support |

Premium uses three Google Play subscriptions: `postmark_premium_yearly`, `postmark_premium_monthly` and `postmark_premium_weekly`.

After a change to `lib/l10n/*.arb`, run `flutter gen-l10n`.

## Release it

See [docs/RELEASING.md](docs/RELEASING.md).
