# Changelog

All notable changes to this project are documented here. Entries are grouped by type; repetitive documentation, CI, and dependency-only maintenance is summarized.

## Unreleased

## 1.1.3

### Changed

- Made the `HumanIdGen` source contract explicit: missing or non-string `get` sources now throw `ArgumentError`, and source-less `next` now throws a descriptive `UnsupportedError` instead of `UnimplementedError`.

## 1.1.2

### Changed

- Narrowed runtime dependency constraints to explicit current-version caret ranges: `meta` `^1.19.0`.

## 1.1.1

### Changed

- Shortened the pubspec description to the PubDev-compatible length without changing the package API or behavior.

### CI/Infra

- Regenerated the Dart CI workflow from the Fresher template; the format gate now scans tracked Dart files instead of generated or ignored build output.

## 1.1.0

### Changed

- Raised the minimum Dart SDK constraint to `>=3.10.0 <4.0.0` for the current runtime dependency line.
- Updated runtime dependency constraints to the maximum resolvable line: `matcher` `^0.12.20`, `meta` `>=1.19.0 <3.0.0`.
- Updated development dependency constraints: `test` `^1.34.0`.

## 1.0.0

### Changed

- Advanced the package to the 1.x stabilization baseline as part of the fleet-wide major version reset.
- Made the `HumanIdGen` separator contract explicit: it must be empty or one character.
- Replaced assert-only public configuration validation with durable `ArgumentError` validation.
- Moved the full `test` runner to development dependencies; the optional matcher entrypoint now depends directly on the smaller `matcher` package.

### Fixed

- `TimeIdGen` is strictly monotonic within a process even when the wall clock moves backwards, without busy-waiting for the next clock tick.
- Fixed automatic `isNotUuidWithPrefix()` detection.
- Corrected negative UUID matcher type tests so valid UUIDs no longer match negative matchers.
- Regex-special UUID prefixes are treated literally.
- The example now demonstrates `HasStringIdMix` as documented, with regression coverage for generator edge contracts.

## 0.7.8

### Docs

- Added the webduet.de link and refreshed the Fresher badge.

### CI/Infra

- Upgraded dependencies.

## 0.7.7

### Docs

- Updated shields, cover art, and the example README.

### CI/Infra

- Stabilized CI test execution and narrowed analysis exclusions.

## 0.7.6

### Docs

- Iterated on README presentation, examples, badges, and semver metadata.

### CI/Infra

- Upgraded dependencies.

## 0.7.5

### Docs

- Added contribution, quality, platform, and SDK information to README.

## 0.7.4

### Fixed

- Fixed omission of some options during HID generation.

### CI/Infra

- Enhanced tests and improved examples.

## 0.7.3

### Docs

- Added first-time-contributor guidance, supported platforms, and test links.

## 0.7.2

### Docs

- Added README badges.

## 0.7.1

### CI/Infra

- Added GitHub CI and badges.

## 0.7.0

### Added

- Introduced `HasIdMix.same()`.

## 0.6.2

### Docs

- Updated README.

## 0.6.1

### Fixed

- `HumanIdGen` no longer ignores `_` when the configured separator is not `_`.
- Fixed the issue link in CONTRIBUTING.

### CI/Infra

- Added markdown lint configuration.

## 0.6.0

### Added

- Added `separator` to `HumanIdGen`.

## 0.5.0

### Added

- Introduced `stringBittenOfReplacer`, `uuidBittenOfReplacer`, and `uuidPrefixSeparator` extensions.
- Introduced `HasStringIdMix.isCorrectHid`.

### Docs

- Updated license, security, package description, and README.

### CI/Infra

- Upgraded dependencies.

## 0.4.1

### CI/Infra

- Added more `HasStringIdMix` tests.

## 0.4.0

### Added

- Introduced `HasStringIdMix` for adding human-readable and unique IDs to objects.

## 0.3.0

### Added

- Introduced `TimeId` for milli- and microsecond IDs.
- Introduced concise ID helper functions: `genUuid`, `genTransitId`, `genTimeId`, and `genTimeIdMicro`.

### Breaking

- Removed the `TidGen` alias for `TransitIdGen`.

### Docs

- Updated README and examples.

## 0.2.1

### Changed

- Shortened `UuidV4Gen` to the `UuidGen` alias.

## 0.2.0

### Added

- Introduced `TransitId` and `TransitIdGen`.
- Added conduct, contribution, and style documentation.

### Docs

- Updated README and examples.

## 0.1.0

### Added

- Initial release.
