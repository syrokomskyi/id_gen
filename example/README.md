# Example

This example demonstrates `id_gen` in a single-file Dart program: random UUIDs, human-readable slugs from Cyrillic, incremental and decremental transit IDs, time-based IDs, and the `HasStringIdMix` mixin.

## Prerequisites

- A Dart SDK matching the package constraint in `pubspec.yaml`.
- Package dependencies installed in the repository root.

## Run

From the package repository root:

```sh
dart pub get
dart run example/main.dart
```

The example source is `example/main.dart`; it resolves the package through the repository root rather than its own `pubspec.yaml`.
