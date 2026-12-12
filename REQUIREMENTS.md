# Remote Ward — User Feedback Collection

Working spec taken from the brief. This is the checklist the app is built against.

## Objective

A Flutter app a **device owner** uses in the field to collect structured feedback (who reported it, what broke, and photos or video), keep it on the device, and export it as a CSV. Only the signed-in owner can collect or export.

## Functional requirements

### 1. UI / UX

- Clean, professional, animated interface. Inspiration: current product-design patterns on [Mobbin](https://mobbin.com/) — quiet surfaces, clear type, one primary action per screen, motion that explains the step change.
- Intuitive and minimal. Smooth navigation and transitions between the five screens.

### 2. Authentication

- Google Sign-In through **Firebase Authentication**.
- Only the authenticated device owner can collect feedback.
- Firebase is wired so the Android app id can be registered first. `google-services.json` is dropped in afterwards (provided separately). Until that file is the real one from Firebase Console, sign-in cannot succeed.

### 3. State management

- **BLoC** via `flutter_bloc`.
- UI reacts to BLoC events and state. Screens do not own business rules.
- Blocs:
  - `AuthBloc` — session start, Google sign-in, sign-out.
  - `FeedbackBloc` — the collection draft, validation, submit, reset.
  - `ExportBloc` — biometric gate, CSV generation, save result.

### 4. Data persistence

- Local SQL with **Drift** (sqflite-compatible SQLite).
- A dedicated **database service** is the only layer that talks to the database.
- **get_it** constructs and shares services (auth, database, media storage, export, biometrics, device info).

### 5. Scoped storage

- Photos, videos, and the exported CSV are saved on device with the platform store.
- Android 10 and newer: **MediaStore**, Downloads (`Downloads/RemoteWard/` for the CSV, `Downloads/RemoteWard/media/` for attachments).
- The database stores those locations so the CSV can point at them.

## Screens (this order)

1. **Google Login** — owner signs in with Google.
2. **User Details** — name, email, and contact of the person giving feedback.
3. **Bug Description** — short issue title plus a detailed description.
4. **Media Collection** — screenshots, images, or video related to the issue, then submit.
5. **Thank You** — confirmation after a successful save, then an automatic return to User Details for the next entry.

Export is not a sixth screen. It is an action on the signed-in flow (User Details). It is still gated and saved as specified below.

## Data export

CSV columns, in this order:

| Device Owner | User Details | Bug/Issue | User Device | Description and Media Links |
| --- | --- | --- | --- | --- |

- **Device Owner** — signed-in Google account (name and email).
- **User Details** — name, email, and contact collected on screen 2.
- **Bug/Issue** — issue title (and category when one was chosen).
- **User Device** — the device the app is running on (model and OS), captured at submit time.
- **Description and Media Links** — the written description plus the stored file locations.

Before the file is written, the owner must pass **biometric or device-credential** authentication (fingerprint, face, or PIN/password). If the device has neither, export does not proceed.

The CSV is written to the device Downloads folder through scoped storage.

## What is stored per entry

- Owner uid, name, email (from the Google session).
- Feedback user name, email, contact.
- Issue title, optional category, description.
- Device description string.
- Media locations after they are copied into scoped storage.
- Created time.

## Android application id

Register this exact id in Firebase as an Android app, then replace `android/app/google-services.json` with the file Firebase gives you:

```
com.remoteward.remote_ward
```

After the real file is in place, add the debug SHA-1 (and release SHA-1 when you ship) under the Android app in Firebase so Google Sign-In receives an OAuth client. Then download `google-services.json` again.

## Out of scope for this pass

- A cloud database of feedback (Firebase here is authentication only).
- iOS GoogleService-Info.plist until an iOS app is added in Firebase.
- Editing or deleting a saved entry from a history screen. The owner exports the full set.
