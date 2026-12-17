# 🏈 AmFoot AI Coach

An AI-powered American football training assistant built with Flutter. Generate position-specific training drills and save them to a personal playbook for offline access.

As an American football cornerback and Flutter developer, I built this project to combine my interest in sports with mobile application development.

## Features

- AI-generated training drills using OpenRouter API
- Four training focus areas: Footwork, Man Coverage, Film Study, Route Recognition
- Offline playbook with save and delete functionality
- Network error handling and manual retry
- Material 3 dark theme
- Unit tests for drill generation and error recovery

## Tech Stack

| Technology             | Purpose                        |
| ---------------------- | ------------------------------ |
| Flutter & Dart         | Cross-platform development     |
| flutter_bloc           | State management with Cubit    |
| Clean Architecture     | Separation of responsibilities |
| get_it                 | Dependency resolution          |
| Dio                    | REST API integration           |
| SharedPreferencesAsync | Local persistence              |
| Equatable              | Value-based equality           |
| UUID                   | Unique drill identifiers       |
| bloc_test & mocktail   | Unit testing                   |

## Architecture

The project follows feature-first Clean Architecture with three main layers:

- **Presentation:** UI, Cubits and immutable sealed states.
- **Domain:** Entities, repository contracts and use cases.
- **Data:** REST API integration, JSON serialization, local storage and repository implementation.

Dependencies are provided through constructor injection and configured centrally using GetIt.

### Project Structure

```
lib/
├── main.dart
├── app.dart
├── core/
│   ├── config/
│   ├── di/
│   ├── error/
│   └── theme/
└── features/
    └── coach/
        ├── data/
        │   ├── datasources/
        │   ├── models/
        │   └── repositories/
        ├── domain/
        │   ├── entities/
        │   ├── repositories/
        │   └── usecases/
        └── presentation/
            ├── cubit/
            ├── pages/
            └── widgets/
```

### Key Architectural Decisions

- Cubit instead of Bloc for straightforward user interactions.
- Sealed states for exhaustive state handling.
- Repository abstractions to decouple business logic from external services.
- Typed application failures to keep networking exceptions outside the presentation layer.
- SharedPreferencesAsync for lightweight offline persistence.
- Separate Cubits for drill generation and playbook management.
- Constructor injection to simplify isolated testing.

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK included with Flutter
- Android emulator, iOS simulator or physical device
- OpenRouter API key

### Installation

1. Clone the repository.
2. Install dependencies:

```bash
flutter pub get
```

3. Copy `secrets.example.json` to `secrets.json` and configure your OpenRouter credentials.

4. Run the application:

```bash
flutter run --dart-define-from-file=secrets.json
```

## Testing

Run the unit tests:

```bash
flutter test
```

The DrillCubit tests cover:

- Successful drill generation
- Network failure handling
- Successful retry after a failed request

The tests use a mocked repository and do not require internet access or API credentials.

## Security and Limitations

This application is a portfolio MVP.

API credentials are supplied through Dart environment declarations and excluded from version control. However, compile-time environment variables do not provide secure secret storage in a distributed mobile application.

A production version would use a backend proxy to protect provider credentials.

The saved playbook supports local offline persistence, not cloud synchronization.

AI-generated training recommendations should be reviewed before use.

## Author

Flutter developer, BSU Mechanics and Mathematics graduate, and American football cornerback.
