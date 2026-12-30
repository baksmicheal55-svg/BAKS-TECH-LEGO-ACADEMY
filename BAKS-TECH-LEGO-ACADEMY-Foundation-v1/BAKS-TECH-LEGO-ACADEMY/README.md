# BAKS TECH LEGO Robotics Academy — Foundation v1.0

An offline-first Flutter Android learning app foundation for LEGO MINDSTORMS EV3.

## Included in this foundation

- Student registration and sign-in (local device database).
- Local administrator account.
- In-app administrator dashboard with registered learner list.
- Course library with beginner, intermediate and advanced learning material.
- EV3 foundations, programming, mechanical design and advanced robotics logic.
- Lesson completion tracking stored locally.
- BAKS TECH navy, green and white interface.

## Important administrator setup

The first run seeds a local administrator account:

- Username: `admin`
- Temporary password: `ChangeMe123!`

Change this temporary credential before distributing the app. This starter uses local-only authentication and is intended for development/testing. It is not a secure multi-user production identity system. The administrator account and student accounts exist only in the app database on that device.

## Requirements

- Flutter SDK (stable channel)
- Android SDK / Android Studio
- A computer with Flutter configured

Check your setup:

```bash
flutter doctor
```

## Run the app

From this project directory:

```bash
flutter pub get
flutter run
```

## Build the APK

For a debug APK:

```bash
flutter build apk --debug
```

For a release APK:

```bash
flutter build apk --release
```

The APK is normally created at:

`build/app/outputs/flutter-apk/app-release.apk`

A release build should be tested on real Android devices before distribution.

## Project structure

```text
lib/
  main.dart
  models/
  screens/
  services/
assets/
  images/
```

## Current limitations / next development phase

1. Online backend and account synchronisation are not implemented yet.
2. The admin dashboard manages accounts on the current device only.
3. Course content is starter material, not a complete robotics curriculum.
4. Lesson illustrations are placeholders; add properly licensed or original EV3 diagrams.
5. Quiz engine, certificates, downloadable lesson packs and content management are planned.
6. Direct connection to a physical EV3 brick is not implemented. Android-to-brick communication requires separate hardware, firmware and protocol testing.

## Security note

This foundation hashes local passwords with salted SHA-256 to avoid storing plain-text passwords. For production online accounts, use server-side password hashing designed for passwords (such as Argon2id or bcrypt), HTTPS, authorization checks, rate limiting and secure session handling. Never use the local starter admin password in a public release.
