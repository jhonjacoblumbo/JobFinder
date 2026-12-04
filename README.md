# JobFinder

## Faster Android installs

Use the optimized release APK for the device's CPU architecture instead of
installing the 77 MB debug APK. Release builds tree-shake unused icons, and
ABI splitting avoids shipping native binaries for other device types.

```powershell
flutter build apk --release --split-per-abi
```

Install the matching APK (most current Android phones use `arm64-v8a`):

```powershell
adb install -r build\app\outputs\flutter-apk\app-arm64-v8a-release.apk
```

For Google Play, build an Android App Bundle; Play delivers only the device's
required ABI and resources:

```powershell
flutter build appbundle --release
```

The local release APKs are signed with Flutter's debug key. Configure a
production signing key before publishing or distributing release builds.

## Applicant profile

After creating an applicant profile, users can complete their resume and
preferred location immediately or skip setup and return to it from Profile.
Resume, location, saved-job, application-tracking, and notification settings
are stored on the device using shared preferences. A complete resume and
location are required before submitting an application.

This workspace does not yet have Firebase project configuration. These
features are local to the device and are not authenticated or synchronized
with an online account.