# Repository Guidelines

## Project Structure & Module Organization

This is a Flutter store app. Application code lives in `lib/`:

- `core/` contains configuration, database, network, errors, constants, and shared services.
- `data/` implements local, remote, and synchronization data sources.
- `models/` contains data models, grouped by domain.
- `repositories/` coordinates data access.
- `controllers/cubits/` contains Bloc/Cubit state and logic.
- `views/` contains pages and feature-specific widgets; `di/injection.dart` configures dependencies.

Keep new assets under `assets/` and register each asset in `pubspec.yaml`. Platform runners belong in `android/`, `ios/`, `linux/`, `macos/`, and `windows/`; avoid editing generated files in `build/` or `.dart_tool/`.

## Build, Test, and Development Commands

- `flutter pub get` — fetch dependencies after changing `pubspec.yaml`.
- `flutter run` — run the app on a selected device or emulator.
- `flutter analyze` — check Dart code against `flutter_lints` and project analysis options.
- `flutter test` — run the test suite (add tests under `test/`).
- `flutter build apk` — produce a release Android APK when needed.

## Coding Style & Naming Conventions

Use Dart's standard formatter: run `dart format lib test` before submitting changes. Use two-space indentation, trailing commas in multi-line widget trees, and `const` constructors where possible. Files use `snake_case.dart`; types use `PascalCase`; methods, variables, and providers use `camelCase`. Keep feature widgets in `views/<feature>/widgets/` and pair Cubits with `<feature>_cubit.dart` and `<feature>_state.dart`.

## Testing Guidelines

Use `flutter_test` for unit and widget tests. Name files `<subject>_test.dart` and group related expectations with `group()`. Test repository/Cubit behavior and important loading, empty, error, and success UI states. Run `flutter analyze` and `flutter test` before opening a pull request; no coverage threshold is currently configured.

## Commit & Pull Request Guidelines

Git history is not present in this checkout, so use concise Conventional Commit-style messages, for example `feat(cart): add quantity controls` or `fix(sync): handle offline retry`. Keep commits focused. Pull requests should summarize behavior changes, link relevant issues, list validation commands, and include screenshots or recordings for visible UI changes. Do not commit secrets; keep environment-specific credentials out of source control.
