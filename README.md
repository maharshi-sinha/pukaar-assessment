# Daily Habit Tracker 🏃‍♂️💧🔥

A modern, production-grade Flutter application built for daily habit tracking. Users can monitor their daily goals for steps taken, water intake, and calories consumed.

## Features
* **Authentication**: Seamless mock login system.
* **Daily Summary**: Clean, card-based dashboard highlighting today's stats compared to goals.
* **Activity Tracking**: Quick and validated log entry forms to feed your statistics.
* **Smart Calories Estimation**: *Bonus Feature* that estimates calorie intake based on entered food strings using a mock network delay.
* **Persistent Sessions**: State and entries persist gracefully across app restarts using `GetStorage`.
* **Historical Data**: Chronological feed of previously logged days.

## Architecture & Stack
This project follows a strict **Feature-Based Modular Architecture** driven by the `GetX` ecosystem. 
This structural choice is standard for scaling apps in enterprise environments because it strictly isolates state management, routing, and UI rendering.

### Tech Stack
* **State Management**: `GetX` (`GetxController`, `Obx`)
* **Routing**: `GetX` Named Routes configuration
* **Dependency Injection**: `Get` Bindings & Service Locators (`Get.find`)
* **Persistence**: `GetStorage` (fast, lightweight, synchronous Key/Value memory box)
* **Custom Fonts**: `google_fonts` (Inter)

### Folder Breakdown
```
lib/
├── app/
│   ├── core/      # Reusable UI configurations (colors, global widgets, theme rules, validators)
│   ├── data/      # Services (Storage, API) and Models (DailyLogModel)
│   ├── modules/   # Feature-specific isolation (login, dashboard, root, tracking, history)
│   └── routes/    # Global routing trees (AppPages, AppRoutes)
├── main.dart      # Bootstraps async services and initializes GetMaterialApp
```

## Testing & Validation
Unit tests have been provided to assert core logic. `dart format` and strict `flutter analyze` lints are respected across the board with no deviations.
To run tests:
```bash
flutter test
```

## UI/UX Philosophy
The default Material aesthetics have been thoroughly customized to feel modern and "SaaS-like":
* **Themes**: Replaced standard Roboto font with `Inter` for cleaner, web-modern typography.
* **Visuals**: Deep padding (`24.0`), soft borders (`20px` card radiuses), faint opacity shadows.
* **Color Psychology**: Dynamic assignment based on features (e.g. Emerald Green for success accents, Ocean blue for Water, Flame Red for Calories).

## Getting Started
1. Run `flutter pub get` inside the project root.
2. Launch via `flutter run`. (Supports iOS, Android, and MacOS).
