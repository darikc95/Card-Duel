- Flavors для Android: `dev` и `prod`.
- Отдельные entrypoints:
	- `lib/main_dev.dart`
	- `lib/main_prod.dart`
- GitHub Actions pipeline:
	- `flutter pub get`
	- `flutter analyze`
	- `flutter test`
	- `flutter build apk` для `debug` и `release`, для `dev` и `prod`
- Автоматическое увеличение `build number` в release-сборках через `${{ github.run_number }}`.

## Локальный запуск

Dev flavor:

```bash
flutter run --flavor dev -t lib/main_dev.dart
```

Prod flavor:

```bash
flutter run --flavor prod -t lib/main_prod.dart
```

## Локальная сборка APK

Dev debug:

```bash
flutter build apk --flavor dev --debug -t lib/main_dev.dart
```

Prod release:

```bash
flutter build apk --flavor prod --release -t lib/main_prod.dart --build-number 42
```

## CI Workflow

Файл workflow: `.github/workflows/flutter_ci.yml`.

Workflow запускается на `push`, `pull_request` и на тегах `v*`.
В release-сборках `build number` берется из `github.run_number`, что дает автоматический инкремент между релизными запусками.
