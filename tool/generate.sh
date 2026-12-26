#!/bin/sh -e
# Writes the Dart side again after a change in rust/src/api.
cd "$(dirname "$0")/.."
# It reports success even when it fails.
flutter_rust_bridge_codegen generate 2>&1 | tee /dev/stderr | grep -q "^Error" && exit 1
dart tool/names.dart
dart tool/docs.dart
dart format lib/src/rust/api >/dev/null
# Copies the added documentation to the generated getters.
dart run build_runner build >/dev/null
dart format -l 160 lib/src/names.dart >/dev/null
