import 'package:meta/meta.dart';

import 'id_gen_base.dart';

/// This generator always incrementing IDs given the current system time.
/// Get a guarantee an unique ID after each call [next] or [get].
///
/// This ID is independent of the time zone.
class TimeIdGen extends IdGenBase<int> {
  /// See notes for [TimeIdType].
  const TimeIdGen([this.type = TimeIdType.milliseconds]) : _clock = null;

  /// Creates a generator with a deterministic clock.
  ///
  /// This constructor is intended for tests and deterministic simulations.
  @visibleForTesting
  const TimeIdGen.withClock({
    this.type = TimeIdType.milliseconds,
    required DateTime Function() clock,
  }) : _clock = clock;

  /// Each call generate a new ID greater than previous.
  @override
  int get([dynamic source]) => next;

  @override
  int get next {
    final now = (_clock ?? DateTime.now).call();
    final generated = type == TimeIdType.milliseconds
        ? now.millisecondsSinceEpoch
        : now.microsecondsSinceEpoch;

    if (type == TimeIdType.milliseconds) {
      final next = generated > _lastMilliseconds
          ? generated
          : _lastMilliseconds + 1;
      _lastMilliseconds = next;
      return next;
    }

    final next = generated > _lastMicroseconds
        ? generated
        : _lastMicroseconds + 1;
    _lastMicroseconds = next;
    return next;
  }

  final TimeIdType type;

  final DateTime Function()? _clock;

  static int _lastMilliseconds = 0;
  static int _lastMicroseconds = 0;
}

enum TimeIdType {
  /// ID <= 8640000000000000
  milliseconds,

  /// ID <= 8640000000000000000
  /// ! This value does not fit into 53 bits (the size of a IEEE double).
  /// ! A JavaScript number is not able to hold this value.
  microseconds,
}
