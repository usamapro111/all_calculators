# All Calculators

All Calculators is a Flutter app scaffolded as a fully offline, cross-platform calculator hub with 130 calculator definitions spanning finance, health, math, unit conversion, engineering, construction, education, date/time, cooking, and environment.

## Current Implementation Status

- ✅ Foundation architecture in place (core/data/domain/presentation/shared)
- ✅ Material 3 app shell with light/dark theming
- ✅ Riverpod state management + GoRouter route graph
- ✅ Hive-backed persistence repositories for settings/favorites/history
- ✅ Onboarding flow and core screens (Home, Category, Search, Calculator, Favorites, History, Settings)
- ✅ Calculator registry wired for all 130 catalog IDs
- ✅ Real implementations included for:
  - Simple Interest
  - Compound Interest
  - BMI
- ✅ Generic placeholder engine used for remaining catalog IDs while scaling implementation

## Architecture Overview

```text
lib/
├── main.dart                     # Bootstrap + ProviderScope
├── app.dart                      # App root: theme/router/localization
├── core/
│   ├── bootstrap/                # Hive initialization
│   ├── constants/                # App constants + 130-calculator catalog
│   ├── router/                   # GoRouter configuration
│   ├── theme/                    # Material 3 theme setup
│   └── utils/                    # Shared utility helpers
├── data/
│   ├── models/                   # Calculator/History/Settings models
│   └── repositories/             # Hive-backed repositories
├── domain/
│   └── calculators/
│       ├── calculator_contract.dart
│       ├── calculator_registry.dart
│       └── implementations/      # Real + placeholder calculators
├── presentation/
│   ├── onboarding/
│   ├── home/
│   ├── category/
│   ├── search/
│   ├── calculator/
│   ├── favorites/
│   ├── history/
│   └── settings/
└── shared/
    ├── providers/
    └── widgets/
```

## Setup & Run

1. Ensure Flutter stable SDK is installed.
2. Install packages:
   ```bash
   flutter pub get
   ```
3. Analyze project:
   ```bash
   flutter analyze
   ```
4. Run app:
   ```bash
   flutter run
   ```

## Testing

Run all tests:

```bash
flutter test
```

Included baseline tests:
- `test/widget_test.dart` (app boot + onboarding)
- `test/domain/simple_interest_calculator_test.dart`
- `test/domain/compound_interest_calculator_test.dart`
- `test/domain/bmi_calculator_test.dart`

## How to Add a New Calculator (Real Implementation)

1. Create a domain class in `lib/domain/calculators/implementations/` implementing `CalculatorContract`.
2. Define typed fields via `List<CalculatorInputField> get fields`.
3. Implement `calculate(Map<String, String>)` returning `CalculatorResult`.
4. Register it in `CalculatorRegistry.buildRegistry()` by ID.
5. Ensure calculator ID exists in `core/constants/calculator_catalog.dart`.
6. Add unit tests with at least typical/edge/boundary cases.

## Release Build Commands

### Android APK
```bash
flutter build apk --release
```

### Android App Bundle
```bash
flutter build appbundle --release
```

### iOS (on macOS)
```bash
flutter build ipa --release
```

## Notes

- App is designed for zero network dependency.
- Persistence is local-only through Hive boxes.
- Remaining calculators can be incrementally upgraded from placeholder to full implementations without changing UI routing or state architecture.
