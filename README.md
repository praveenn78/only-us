# ONLY US ❤️ — Android starter

**Tagline:** Only Two Hearts. One Private World.

This is the first Flutter UI scaffold for the Android app.

## Important security status

This starter is a UI prototype only. It does **not** yet create real accounts, pair users, encrypt messages, authenticate devices, or delete remote messages. Do not use it for private conversations or real secrets.

## What is included

- Dark romantic theme
- Welcome screen
- Create-account screen shell
- Pairing-code screen shell
- Clear prototype warnings (no fake security claims)

## Build on a phone

A phone can edit the source, but Flutter Android builds need a Linux/macOS/Windows build environment with the Android SDK. A practical phone-only workflow is:

1. Create/sign in to a GitHub account.
2. Create a new repository named `only-us-android`.
3. Upload the contents of this ZIP to the repository.
4. Use GitHub Actions (workflow included) to build an APK in the cloud.
5. Download the APK from the successful Actions run's artifact.

GitHub account and cloud build quotas/availability are subject to GitHub's current terms and limits. No paid API is required by this starter.

## Local build (computer or cloud shell with Flutter installed)

```bash
flutter pub get
flutter create . --platforms android --org com.onlyus
flutter build apk --release
```

## Next implementation milestone

Before connecting real users:
1. Threat model and server deployment plan.
2. Matrix homeserver configuration.
3. Device verification and key backup/recovery design.
4. Integrate a maintained Matrix E2EE SDK.
5. Test two independent Android devices and verify encryption/decryption.
6. Only then enable account creation and pairing.

Never implement custom cryptography or store plaintext message bodies in the app backend.
