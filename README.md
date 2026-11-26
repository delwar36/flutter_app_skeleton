# Flutter Clean Architecture Skeleton (BLoC + Injectable)

A robust, production-ready Flutter app skeleton built with **Clean Architecture**, **BLoC** state management, and type-safe automated dependency injection using **Injectable** and **GetIt**.

---

## 🚀 Features & Tech Stack

- **Architecture:** Feature-first Clean Architecture (Presentation, Domain, Data, Core, App).
- **State Management:** [flutter_bloc](https://pub.dev/packages/flutter_bloc) with [equatable](https://pub.dev/packages/equatable).
- **Dependency Injection:** [get_it](https://pub.dev/packages/get_it) paired with [injectable](https://pub.dev/packages/injectable) code generation.
- **Routing:** Declarative routing powered by [go_router](https://pub.dev/packages/go_router).
- **Networking:** [dio](https://pub.dev/packages/dio) with custom interceptors for JWT auth and unified error handling.
- **Local Storage:** [shared_preferences](https://pub.dev/packages/shared_preferences) behind an abstract `LocalStorage` interface.
- **Functional Programming & Error Handling:** [dartz](https://pub.dev/packages/dartz) `Either<Failure, T>` result monads.
- **Theming & Utilities:** Custom light/dark themes, responsive extensions, and reusable widgets.

---

## 📁 Project Structure

```text
lib/
├── app/
│   ├── app.dart                   # Root MaterialApp with BlocProviders & router
│   ├── di/                        # Dependency injection configuration
│   │   ├── injection.dart         # Service locator init (@InjectableInit)
│   │   ├── injection.config.dart  # Generated DI graph (via build_runner)
│   │   └── register_module.dart   # Third-party modules (Dio, SharedPreferences)
│   ├── router/                    # GoRouter route declarations & navigation
│   └── theme/                     # App colors, text themes, and ThemeData
├── core/
│   ├── constants/                 # Endpoints, storage keys, and app constants
│   ├── errors/                    # Failures and Exceptions definitions
│   ├── extensions/                # BuildContext and string utility extensions
│   ├── network/                   # DioClient, interceptors, and NetworkInfo
│   ├── storage/                   # LocalStorage abstraction & implementation
│   ├── utils/                     # UseCase base classes and BlocObserver
│   └── widgets/                   # Shared UI components (loading, buttons, inputs)
├── features/
│   ├── authentication/
│   │   ├── data/                  # Data sources, DTO models, repositories
│   │   ├── domain/                # Entities, repository interfaces, use cases
│   │   └── presentation/          # BLoC, login/register pages, widgets
│   └── home/
│       ├── data/                  # Home data sources & models
│       ├── domain/                # Home entities & use cases
│       └── presentation/          # HomeBloc, dashboard pages, widgets
└── main.dart                      # App entry point (initializes DI & BLoC observer)
```

---

## 🛠️ Prerequisites

Ensure you have the following installed:

- **Flutter SDK:** `>= 3.13.0` (Dart SDK `>= 3.13.4`)
- Flutter-supported platform toolchains (Android Studio / Xcode / Chrome / Desktop)

---

## ⚡ Getting Started

### 1. Clone & Install Dependencies

```bash
git clone <repository-url>
cd flutter_app_skeleton
flutter pub get
```

### 2. Generate Dependency Injection Graph

This project uses `injectable` to generate the DI registrations in `lib/app/di/injection.config.dart`.

Run the build generator:

```bash
# One-time code generation
dart run build_runner build --delete-conflicting-outputs

# Or run in watch mode during development
dart run build_runner watch --delete-conflicting-outputs
```

> **Note:** Whenever you add or modify `@injectable`, `@lazySingleton`, or `@module` annotations, run the command above to update the generated code.

---

## 💉 Adding New Dependencies (Injectable Guide)

| Registration Type | Annotation | Use Case |
|---|---|---|
| **Factory / Transient** | `@injectable` | BLoCs, Cubits, short-lived instances |
| **Lazy Singleton** | `@lazySingleton` or `@LazySingleton(as: Interface)` | Repositories, DataSources, UseCases |
| **Eager Singleton** | `@singleton` | Services requiring immediate bootstrap |
| **Third-Party / Async** | `@module` + `@preResolve` | Classes from external packages (`Dio`, `SharedPreferences`) |

### Example: Registering an Implementation to an Interface

```dart
@LazySingleton(as: ProfileRepository)
class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl(this.remoteDataSource);
}
```

### Example: Registering a BLoC

```dart
@injectable
class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final GetProfileUseCase getProfileUseCase;

  ProfileBloc(this.getProfileUseCase) : super(ProfileInitial());
}
```

---

## ▶️ Running the App

Run on your connected device or emulator:

```bash
# Run in debug mode (default)
flutter run

# Run on a specific device
flutter devices
flutter run -d <device_id>

# Run in profile mode
flutter run --profile

# Run in release mode
flutter run --release
```

---

## 📦 Building the App

### Android

```bash
# Build APK
flutter build apk --release

# Build App Bundle (for Google Play)
flutter build appbundle --release
```

### iOS

```bash
# Build iOS bundle (requires macOS & Xcode)
flutter build ios --release

# Build IPA
flutter build ipa --release
```

### Web

```bash
flutter build web --release
```

### Desktop

```bash
# Windows
flutter build windows --release

# macOS
flutter build macos --release

# Linux
flutter build linux --release
```

---

## 🧪 Testing & Code Quality

Run static analysis:

```bash
dart analyze
```

Format code:

```bash
dart format .
```

Run test suite:

```bash
flutter test
```
