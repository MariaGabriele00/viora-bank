$ErrorActionPreference = 'Stop'
flutter create . --platforms=android,ios --project-name=viora_bank --org=dev.viorabank
flutter pub get
dart format lib test integration_test
flutter analyze
flutter test
