# NoStuck

**NoStuck: You are not lazy, you just need one tiny next step**

A Flutter application designed to help users break down goals into manageable steps and track their progress.

## About

NoStuck is a mobile application that helps users overcome procrastination and achieve their goals by focusing on taking one small, achievable next step at a time. The app provides an intuitive interface for managing goals and tracking progress through a step-by-step workflow.

## Features

- **Goal Management** - Create and organize your goals
- **Step-by-Step Workflow** - Break goals into manageable actions
- **Progress Tracking** - Monitor your journey towards achieving goals
- **User Authentication** - Secure login and signup
- **Dashboard** - Quick overview of your goals and progress

## Getting Started

### Prerequisites

- Flutter SDK (latest version)
- Dart SDK
- Android Studio or Xcode (for mobile development)

### Installation

1. Clone the repository
2. Navigate to the project directory
3. Run `flutter pub get` to install dependencies
4. Run `flutter run` to launch the app

## Project Structure
lib/
├── main.dart
├── models/
│ └── goal.dart
├── providers/
│ ├── goals_provider.dart
│ └── user_provider.dart
├── screens/
│ ├── auth_page.dart
│ ├── dashboard_page.dart
│ ├── landing_page.dart
│ └── stuck_flow/
├── theme/
│ ├── app_colors.dart
│ ├── app_text_styles.dart
│ └── app_theme.dart
├── utils/
│ └── fade_slide_route.dart
└── widgets/
├── goal_tile.dart
├── pill_button.dart
├── step_indicator.dart
└── warm_input.dart

## Technology Stack

- **Framework**: Flutter
- **State Management**: Provider
- **Platform**: Android & iOS

## Resources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Flutter Cookbook](https://docs.flutter.dev/cookbook)

## License

This project is open source and available under the MIT License.
