# FitTrack 🏃‍♂️✨

**FitTrack** is a modern, futuristic fitness tracking application built with Flutter. Designed with a sleek glassmorphic UI, it helps users track their daily activities, monitor progress, and stay motivated with personalized goals.

> **Repository Name Suggestion:** `FitTrack-Flutter`
> **Short Description:** A modern, privacy-focused fitness tracker app featuring a glassmorphic UI, theme switching, and local data persistence.

---

## 📸 Features

* **📊 Real-time Dashboard**: Track your Steps, Calories Burned, and Active Minutes at a glance.
* **🌓 Dynamic Theming**: Seamlessly switch between **Dark Mode** (Neon/Space theme) and **Light Mode** (Clean/Minimalist theme).
* **📅 Weekly Insights**: Visual bar chart to monitor your activity trends over the last 7 days.
* **📝 Activity Logging**: Log various activities like *Running*, *Walking*, *Cycling*, *Swimming*, and *Yoga*.
  * *Smart Calculation*: Automatically estimates steps and calories based on duration and intensity.
* **🎯 Goal Setting**: Set and update your daily step goals. Get notified when you reach them!
* **👤 User Profile**: Personalize your experience by editing your name.
* **💾 Local Persistence**: All data is saved locally on your device using `shared_preferences`. No internet required!
* **🚀 Native Splash Screen**: Smooth startup experience with a branded splash screen.

---

## 🛠️ Tech Stack

* **Framework**: [Flutter](https://flutter.dev/) (Dart)
* **State Management**: `ChangeNotifier` + `AnimatedBuilder`
* **Local Storage**: [`shared_preferences`](https://pub.dev/packages/shared_preferences)
* **UI Design**: Custom Painters, Glassmorphism, Gradient Themes

---

## 📂 Project Structure

The project follows a clean, modular architecture for scalability and maintainability.

```
lib/
├── main.dart                 # Application entry point & Theme setup
├── models/                   # Data models
│   ├── activity.dart         # Activity data model
│   └── user_stats.dart       # User statistics & persistence logic
├── screens/                  # Application screens
│   ├── home_screen.dart      # Main dashboard & logic
│   ├── settings_screen.dart  # Settings (Theme, Notifications, Reset)
│   └── splash_screen.dart    # Animated splash screen
├── services/                 # Business logic services
│   └── theme_service.dart    # Theme state management
├── theme/                    # Design system
│   ├── app_colors.dart       # Color palette (Light/Dark)
│   └── app_text_styles.dart  # Dynamic text styles
└── widgets/                  # Reusable UI components
    ├── activity_chart.dart       # Weekly progress bar chart
    ├── activity_logger_modal.dart # Bottom sheet for logging
    ├── logo_painter.dart         # Custom drawn app logo
    ├── profile_drawer.dart       # Side menu (Profile, Logout)
    ├── progress_painter.dart     # Circular progress indicators
    └── stats_card.dart           # Dashboard metric cards
```

---

## 🚀 Getting Started

Follow these steps to run the project locally.

### Prerequisites

* [Flutter SDK](https://docs.flutter.dev/get-started/install) installed.
* An Android/iOS Emulator or Physical Device.

### Installation

1. **Clone the repository**

    ```bash
    git clone https://github.com/your-username/FitTrack-Flutter.git
    cd FitTrack-Flutter
    ```

2. **Install dependencies**

    ```bash
    flutter pub get
    ```

3. **Run the app**

    ```bash
    flutter run
    ```

---

## 🎨 Customization

### Changing the App Name

Update the `name` in `pubspec.yaml` and the `android:label` in `android/app/src/main/AndroidManifest.xml`.

### Generating Icons

Place your icon file at `assets/icon/icon.png` and run:

```bash
dart run flutter_launcher_icons
```

---

## 🤝 Contributing

Contributions are welcome! Feel free to open an issue or submit a pull request if you have any ideas for improvements.

---

Made with ❤️ by Akila Shashimantha
