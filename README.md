# Remote Ward

A Flutter app a device owner uses to collect structured feedback and export it as CSV.

The working spec is in [REQUIREMENTS.md](REQUIREMENTS.md).

## Android application id

Register this id as an Android app in Firebase:

```
com.remoteward.remote_ward
```

`android/app/google-services.json` is included in the repo for Firebase Auth. If Google Sign-In fails on another machine, add that machine’s debug SHA-1 under the Android app in Firebase, then download the file again if Firebase updates OAuth clients.

Enable the **Google** provider under Authentication.

## Run

```bash
flutter pub get
flutter run
```

Flow: Google sign-in, then person details, issue, media, thank-you (returns to the next person). Export is the share icon. It asks for a fingerprint, face, or device passcode, then writes the CSV to `Downloads/RemoteWard/`. Photos and videos go to `Downloads/RemoteWard/media/`.
