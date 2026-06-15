# Labbaik

A Flutter multi-service super-app (food & grocery, rides, parcel, laundry, home services, and more) built on a feature-first **Clean Architecture** with Riverpod for state and dependency injection.

---

## Tech Stack

| Concern            | Choice                                             |
| ------------------ | -------------------------------------------------- |
| State & DI         | `flutter_riverpod`                                 |
| Navigation         | `go_router` (declarative, redirect-guarded)        |
| Networking         | `dio` + interceptors                               |
| Localization       | `easy_localization` (en, ar, ur, bn)               |
| Responsive UI      | `flutter_screenutil` (360×800 design baseline)     |
| Secure storage     | `flutter_secure_storage` (JWT tokens)              |
| Auth               | Email/password, OTP, Google Sign-In                |
| Min SDK            | Dart `^3.11.3`                                      |

---

## Architecture

The app follows **Clean Architecture** with a strict, one-directional dependency flow. The presentation layer depends on the domain layer; the data layer implements the domain's contracts. The domain layer depends on nothing.

```
┌─────────────────────────────────────────┐
│            Presentation                  │
│   Screens · Widgets · Riverpod Providers │
│   – renders UI, catches exceptions       │
└───────────────────┬──────────────────────┘
                    │ depends on
┌───────────────────▼──────────────────────┐
│              Domain                       │
│   Entities · Repository interfaces        │
│   – pure Dart, framework-agnostic         │
└───────────────────▲──────────────────────┘
                    │ implements
┌───────────────────┴──────────────────────┐
│               Data                        │
│   Models (DTOs) · DataSources · Repo impl │
│   – Dio calls, JSON mapping, throws        │
└──────────────────────────────────────────┘
```

### Layer responsibilities

- **Domain** — `Entity` business objects and abstract `Repository` interfaces. No JSON, no Dio, no Flutter. Fully unit-testable in isolation.
- **Data** — `Model`s extend entities and own JSON (de)serialization; `RemoteDataSource`s make the HTTP calls; `RepositoryImpl`s map models → entities and surface `Exception`s.
- **Presentation** — Riverpod providers expose state to screens and widgets, call repositories, and translate thrown exceptions into UI state.

> See [`ARCHITECTURE.md`](./ARCHITECTURE.md) for the rationale behind key decisions (entity vs. model, centralized error handling, the `ApiResponse` wrapper, and why `Failure` types were intentionally dropped in favor of exceptions).

---

## Project Structure

```
lib/
├── main.dart                  # Bootstrap: localization, ProviderScope, env override
├── app.dart                   # MaterialApp.router + ScreenUtil + theme
│
├── core/                      # Cross-cutting, feature-agnostic foundation
│   ├── config/                # EnvConfig (staging / production)
│   ├── constants/             # API endpoints, storage keys, durations
│   ├── network/               # Dio client, interceptors, ApiResponse, error handling
│   ├── router/                # go_router config, route paths, redirect guards
│   ├── storage/               # Secure storage + token storage
│   ├── theme/                 # Colors, spacing, text styles, ThemeData
│   ├── widgets/               # Shared widgets (buttons, fields, OTP, images)
│   ├── utils/                 # Validators, debouncer, extensions
│   └── settings/              # Responsive helpers + l10n
│
└── features/                  # One folder per business capability
    ├── auth/                  # ── data / domain / presentation
    ├── food_grocery/
    ├── home/  home_service/  laundry/  rides/  parcel/
    ├── pet_care/  marketplace/  offers/  orders/  wishlist/
    └── main/                  # Shell + bottom navigation
```

Each feature follows the same internal contract:

```
features/<feature>/
├── data/
│   ├── datasources/    # *_remote_ds.dart — raw API calls
│   ├── models/         # DTOs extending domain entities
│   └── repositories/   # *_repository_impl.dart
├── domain/
│   ├── entities/       # pure business objects
│   └── repositories/   # abstract contracts
└── presentation/
    ├── providers/      # Riverpod state + notifiers
    ├── screens/
    └── widgets/
```

---

## Networking

A single configured `Dio` instance (`core/network/dio_client.dart`) drives all requests:

- **Base URL** resolved from `EnvConfig` (`core/config/env.dart`).
- **Interceptors** attach auth tokens and check connectivity (`connectivity_interceptor.dart`).
- **`ApiResponse<T>`** wraps the common `{ success, data, message }` backend envelope.
- **`ApiErrorHandler`** converts `DioException`s into typed app exceptions in one place — data sources never duplicate error parsing.

Endpoints are centralized in `core/constants/api_endpoints.dart`.

---

## Navigation

Routing is fully declarative via `go_router` (`core/router/app_router.dart`):

- A central `redirect` guard (`redirect.dart`) gates auth-only routes.
- Nested routes model the `/dashboard → foodandgrocery → restaurant → menu` hierarchy.
- Named route paths live in `route_path.dart`; custom slide/fade/no-transition page builders standardize screen transitions.

---

## Environments

`EnvConfig` defines `staging` and `production` variants (base URL + logging). The active environment is injected at startup through a Riverpod override in `main.dart`:

```dart
ProviderScope(
  overrides: [envConfigProvider.overrideWithValue(EnvConfig.staging)],
  child: ...,
)
```

Switch environments by changing the override (and the `App(env:)` argument).

---

## Getting Started

```bash
# 1. Install dependencies
flutter pub get

# 2. Run (defaults to the staging environment)
flutter run

# 3. Analyze & test
flutter analyze
flutter test
```

**Localization:** translation files live in `assets/translations/` (`en-US`, `ar-AE`, `ur-PK`, `bn-BD`). Add a key to every file to keep locales in sync.

---

## Conventions

- **Feature-first** — new capabilities get their own `features/<name>/` folder with the full data/domain/presentation split.
- **Barrel files** (`*.dart` named after the folder) re-export public members to keep imports tidy.
- **Entities are framework-free** — never import Dio, JSON, or Flutter into `domain/`.
- **Exceptions over failures** — the data layer throws; the presentation layer catches and maps to UI state.
- **No hard-coded styling** — pull from `core/theme/` (colors, spacing, text styles) and size with `flutter_screenutil`.
</content>
</invoke>
