#!/usr/bin/env bash
set -euo pipefail
flutter create . --platforms=android,ios --project-name=viora_bank --org=dev.viorabank
flutter pub get
dart format lib test integration_test
flutter analyze
flutter test
