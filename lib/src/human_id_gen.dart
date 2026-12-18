import 'chars_to_latin_maps/all.dart' as chars_to_latin_maps_all;
import 'extensions/string_ext.dart';
import 'id_gen_base.dart';

/// Short name for [HumanIdGen].
typedef HidGen = HumanIdGen;

/// Human ID generator.
class HumanIdGen extends IdGenBase<String> {
  HumanIdGen({HumanIdGenOptions? options})
    : options = options ?? HumanIdGenOptions();

  final HumanIdGenOptions options;

  @override
  String get([dynamic source]) {
    if (source is! String) {
      throw ArgumentError.value(
        source,
        'source',
        'HumanIdGen requires source text.',
      );
    }
    var r = source;

    if (options.trimSpacesInSource) {
      r = r.trim();
    }

    final replaces = options.replaces;
    for (final entry in replaces.entries) {
      r = r.replaceAll(entry.key, entry.value);
    }

    final removes = options.removes;
    for (final ch in removes) {
      r = r.replaceAll(ch, '');
    }

    // replace others non-word chars with separator
    final separator = options.separator;
    r = r.replaceAll(RegExp(r'[\W]+'), separator);

    if (options.squeezeRepeated) {
      r = r.removedDoubleChars;
    }

    if (separator.isNotEmpty) {
      final separatorPattern = RegExp.escape(separator);

      if (options.trimSeparatorsInSource) {
        r = r.replaceFirst(RegExp('^(?:$separatorPattern)+'), '');
        r = r.replaceFirst(RegExp('(?:$separatorPattern)+\$'), '');
      }
    }

    if (options.lowerCase) {
      r = r.toLowerCase();
    } else if (options.upperCase) {
      r = r.toUpperCase();
    }

    return r;
  }

  /// Always unsupported because a human-readable ID is derived from source
  /// text. Call [get] with the text to convert.
  @override
  String get next => throw UnsupportedError(
    'HumanIdGen requires source text; call get(source) instead.',
  );
}

/// Short name for [HumanIdGenOptions].
typedef HidGenOptions = HumanIdGenOptions;

/// Options for [HumanIdGen].
class HumanIdGenOptions {
  HumanIdGenOptions({
    this.separator = defaultSeparator,
    Map<String, String>? replaces,
    List<String>? removes,
    this.squeezeRepeated = true,
    this.trimSpacesInSource = true,
    this.trimSeparatorsInSource = true,
    this.lowerCase = false,
    this.upperCase = false,
  }) : replaces = replaces ?? defaultReplaces,
       removes = removes ?? defaultRemoves {
    if (separator.length > 1) {
      throw ArgumentError.value(
        separator,
        'separator',
        'Must be empty or a single character.',
      );
    }
    if (lowerCase && upperCase) {
      throw ArgumentError('Should be set one to `true` or both to `false`.');
    }
  }

  static const defaultSeparator = '-';

  /// Replaces for all supported languages.
  static final defaultLangReplaces = chars_to_latin_maps_all.map;

  /// Case sensitivity.
  static const Map<String, String> defaultConstReplaces = <String, String>{
    ' ': defaultSeparator,
    '_': defaultSeparator,
  };

  /// Case sensitivity.
  static final Map<String, String> defaultReplaces = {
    ...defaultLangReplaces,
    ...defaultConstReplaces,
  };

  /// Case sensitivity.
  static const defaultConstRemoves = <String>['"', '`', '”', '“', '\''];

  /// Case sensitivity.
  static const List<String> defaultRemoves = [...defaultConstRemoves];

  /// Separator for non-word character runs. Must be empty or one character.
  final String separator;

  /// These strings will be replaces.
  /// Doing it before processed [removes].
  /// Case sensitivity.
  late final Map<String, String> replaces;

  /// These strings will be removed.
  /// Doing it after processed [replaces].
  /// Case sensitivity.
  late final List<String> removes;

  /// Will replace a sequence of repeated characters with a single character.
  /// Do it after processed [replaces] and [removes].
  final bool squeezeRepeated;

  /// After processing the source will be trimmed.
  final bool trimSpacesInSource;

  /// After processing the source will be trimmed.
  final bool trimSeparatorsInSource;

  /// After processing the source will be transform to lowercase.
  final bool lowerCase;

  /// After processing the source will be transform to lowercase.
  final bool upperCase;
}
