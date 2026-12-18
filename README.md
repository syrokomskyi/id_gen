[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/id_gen/master/images/warpgogol-mark.png) open engineering

Generators for identifiers in Dart: random UUIDs, human-readable slugs transliterated from Cyrillic, process-local monotonic time integers, and incremental or decremental transit integers.


API fingerprint:

```dart
final uuid = genUuid;
final slug = HumanIdGen(options: HumanIdGenOptions(lowerCase: true)).get('Тема статті');
final timeId = genTimeId;
```

[![Pub version](https://img.shields.io/pub/v/id_gen.svg)](https://pub.dev/packages/id_gen)
[![CI](https://github.com/syrokomskyi/id_gen/actions/workflows/dart-ci.yml/badge.svg)](https://github.com/syrokomskyi/id_gen/actions/workflows/dart-ci.yml)
[![Pub points](https://img.shields.io/pub/points/id_gen)](https://pub.dev/packages/id_gen/score)

[pub.dev](https://pub.dev/packages/id_gen) | [API reference](https://pub.dev/documentation/id_gen/latest/) | [Repository](https://github.com/syrokomskyi/id_gen) | [License](https://github.com/syrokomskyi/id_gen/blob/master/LICENSE)

## Quick start

### For coding agents

Copy a task into your coding agent.

**Integrate the package:**

```text
Add the Dart package `id_gen` to this project.

Inspect the installed package version and public API. Use `package:id_gen/id_gen.dart` and `package:id_gen/id_gen_helpers.dart` and the package's generators instead of handwritten identifier glue while preserving existing behavior. Handle relevant failures and resource ownership. Add a minimal working example and relevant tests.

Run static analysis and tests. Report the package version, changed files, and verification results.
```

**Generate human-readable slugs from article titles:**

```text
Generate URL slugs from Cyrillic article titles in a Dart application with `id_gen`.

Transliterate each title with `HumanIdGen` using lowercase options and print the original titles next to their slugs.

Inspect the installed package version and public API before changing code. Preserve existing behavior, handle relevant failures and resource ownership, and make any required project changes. Keep the implementation self-contained, add or update a minimal working example and relevant tests, then run static analysis and tests. Report the package version, changed files, and verification results.
```

### Deterministic setup

Install the package:

```sh
dart pub add id_gen
```

Import it:

```dart
import 'package:id_gen/id_gen.dart';
import 'package:id_gen/id_gen_helpers.dart';
```

Generate a random UUID and a human-readable slug:

```dart
print(genUuid);

final gen = HumanIdGen(options: HumanIdGenOptions(lowerCase: true));
print(gen.get('Тема статті чи назва курсу'));
```

```text
4c48329b-2c1b-4534-b649-1a462626bcd4
tema-stati-chy-nazva-kursu
```

## Capability map

The main library `package:id_gen/id_gen.dart` exports the generator classes and the mixin. Shared-instance convenience getters live in the separate `package:id_gen/id_gen_helpers.dart` library, and test matchers in `package:id_gen/id_gen_tests.dart`.

| Member | Kind | Description |
| --- | --- | --- |
| `UuidV4Gen` | class | UUID v4 generator; `next` and `get` return a random UUID string. `UuidGen` is a typedef for it. |
| `HumanIdGen` | class | Converts source text to a Latin slug through `get(source)`; `next` is unsupported because source text is required. `HidGen` is the short typedef. Configured through `HumanIdGenOptions`. |
| `TimeIdGen` | class | Always-increasing integer IDs derived from system time, in milliseconds or microseconds. |
| `TransitIdGen` | class | Integer IDs stepping by a fixed delta from a start value, in either direction. |
| `HasStringIdMix` | mixin | Adds `hid`, `uid`, and a auto-selecting `id` to any class. |
| `genUuid` | getter | Random UUID from a shared generator. Helpers library. |
| `genTimeId` | getter | Millisecond time ID from a shared generator. Helpers library. |
| `genTimeIdMicro` | getter | Microsecond time ID from a shared generator. Helpers library. |
| `genTransitId` | getter | Incrementing integer from a shared generator. Helpers library. |

## Usage

The examples assume the imports:

```dart
import 'package:id_gen/id_gen.dart';
import 'package:id_gen/id_gen_helpers.dart';
```

### Random UUIDs

```dart
print([for (var i = 0; i < 2; ++i) genUuid]);
```

```text
[4c48329b-2c1b-4534-b649-1a462626bcd4, a1afafe2-d57a-46ae-9f27-7e42dc936475]
```

### Human-readable slugs

```dart
final gen = HumanIdGen(options: HumanIdGenOptions(lowerCase: true));
print(gen.get('Тема статті чи назва курсу'));
```

```text
tema-stati-chy-nazva-kursu
```

The default replacement tables transliterate Belarusian, Russian, and Ukrainian Cyrillic letters to Latin; spaces and underscores become the separator, non-word characters collapse into it, and repeated characters are squeezed. `HumanIdGenOptions` controls the separator (empty or one character), casing, trimming, and custom replacement or removal tables. `HumanIdGen.next` is unsupported: a human-readable identifier is derived from source text, so call `get(source)` explicitly. Missing or non-string source values are rejected with `ArgumentError`.

### Incremental and decremental integers

```dart
final up = TransitIdGen();
print([for (var i = 0; i < 4; ++i) up.next]);

final down = TransitIdGen(1050, -50);
print([for (var i = 0; i < 4; ++i) down.next]);
```

```text
[1, 2, 3, 4]
[1000, 950, 900, 850]
```

### Time-based integers

```dart
print(genTimeId);       // milliseconds
print(genTimeIdMicro);  // microseconds
```

```text
1705954581187
1705954581188687
```

Each call is guaranteed to return a value greater than the previous one within the process; the generator remembers the last emitted value even if the wall clock moves backwards.

### Add `hid` and `uid` to any class

```dart
class Quant with HasStringIdMix {
  Quant({String? hid, String? uid}) {
    this.hid = hid;
    this.uid = uid;
  }
}

print(Quant().id);
print(Quant(hid: 'aerwyna').id);
```

```text
92e6ee3e-537a-4dd3-b4e9-06b8fd366469
aerwyna
```

Use the capability map for the complete API surface. Generated API documentation gives member-level signatures.

## Contracts and limitations

The package is pure Dart and runs wherever the Dart SDK runs.

Microsecond time IDs exceed 53 bits, so they cannot be represented exactly in a JavaScript number; prefer millisecond IDs when compiling to JavaScript. Time IDs are monotonic within one process, not across machines, isolates, or restarts.

Transliteration tables cover Belarusian, Russian, and Ukrainian Cyrillic; other scripts need custom replacement tables through `HumanIdGenOptions`. `HumanIdGen` is a transformation rather than a source-less generator: it does not invent text, so `next` throws `UnsupportedError` and `get` requires a string source.

## Verification

CI runs on Dart stable on Ubuntu. The workflow checks formatting, runs static analysis, and executes unit tests.

The workflow does not measure coverage, test the lower Dart SDK bound, or run matrix builds across operating systems.

See [Dart CI](https://github.com/syrokomskyi/id_gen/actions/workflows/dart-ci.yml) and the [test suite](https://github.com/syrokomskyi/id_gen/tree/master/test).

## Contributing

Read [CONTRIBUTING.md](https://github.com/syrokomskyi/id_gen/blob/master/CONTRIBUTING.md) before opening a pull request. Use [GitHub issues](https://github.com/syrokomskyi/id_gen/issues) for bug reports and feature proposals.

## Acknowledgements

No additional acknowledgements are recorded for this package.

## License and attribution

This package is distributed under the [MIT License](https://github.com/syrokomskyi/id_gen/blob/master/LICENSE).

Originally created by Andrii Syrokomskyi.
Maintained by Warpgogol as part of Warpgogol Open Engineering.

Maintained using [fresher](https://github.com/syrokomskyi/fresher).

**Small tools. Serious engineering.**

Read the source. Run the tests. Decide for yourself.

[warpgogol®](https://warpgogol.com) ![](https://raw.githubusercontent.com/syrokomskyi/id_gen/master/images/warpgogol-mark.png) open engineering
