# 💬 BuddyTalk

A chat app interface built with Flutter, with a phone sign-in flow, profile setup, and light and dark themes.

> **Status:** UI prototype. The screens work, but OTP checks are skipped in this version and the chat list shows sample data. Real messaging is not connected yet.

## 📱 Screens

| Screen | What it does |
|---|---|
| Login | Enter a 10-digit phone number and pick a country code |
| OTP | Enter the code to continue |
| Profile setup | Add a photo from the gallery, your details and your location |
| Home | Chat list, with a light and dark mode switch |

## 🛠️ Built with

- **Flutter** and **Dart**
- `country_code_picker` for phone codes
- `image_picker` for profile photos
- `geolocator` and `geocoding` for location

## 🚀 Run it

You need the [Flutter SDK](https://docs.flutter.dev/get-started/install) with Dart 3.9.2 or newer.

```bash
git clone https://github.com/amittiwari08/buddytalk.git
cd buddytalk
flutter pub get
flutter run
```

## 📁 Structure

```
lib/
├── main.dart                     App and theme
└── screens/
    ├── login_screen.dart
    ├── otp_screen.dart
    ├── user_info_screen.dart
    └── home_screen.dart
```

## 🗺️ Next steps

- Real OTP verification
- A backend for messages and user accounts
- Chat screen with live messages
