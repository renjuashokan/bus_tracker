# 🚌 Bus Tracker App

A simple Flutter app to quickly access school bus tracking links without searching through messages or browser history.

## ✨ Features

* 📌 Save multiple bus tracking URLs
* 🏷️ Name each route (e.g., "School Route 1")
* 🔽 Switch between routes using dropdown
* 🌐 Open tracking in in-app WebView
* 🔗 Open in external browser (recommended for location tracking)
* 💾 Persistent storage using local device storage

---

## 📱 Screens

* Home screen with WebView
* Route selector dropdown
* Settings page to manage URLs

---

## 🚀 Getting Started

### Prerequisites

* Flutter SDK installed
* Android Studio / Emulator OR physical device

Check setup:

```bash
flutter doctor
```

---

### Run the app

```bash
git clone https://github.com/renjuashokan/bus_tracker.git
cd bus_tracker
flutter pub get
flutter run
```

---

## ⚙️ Build APK

```bash
flutter build apk --release
```

APK will be available at:

```
build/app/outputs/flutter-apk/app-release.apk
```

---

## 🧠 Notes

* Location tracking inside WebView may not work reliably.
* Use **"Open in Browser"** for best experience.
* Default URL fallback is Google if no routes are configured.

---

## 📦 Tech Stack

* Flutter
* webview_flutter
* shared_preferences
* url_launcher

---

## 📌 Future Improvements

* 🔔 Bus arrival notifications
* 🏠 Home screen widget
* 🎨 UI enhancements
* 👨‍👩‍👧 Multi-user support

---

## 👤 Author

Renju Ashokan

---

## 📄 License

This project is for personal use.
