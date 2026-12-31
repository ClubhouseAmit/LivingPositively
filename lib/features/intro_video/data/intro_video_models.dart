/// Remote values for the "Living Positively" intro video.
///
/// Loaded with the rest of the app's Firestore content and cached with it. A
/// missing or malformed value falls back to its default, so content cached by
/// an older version leaves the step on with the published videos.
class IntroVideoConfig {
  const IntroVideoConfig({
    this.onboardingEnabled = true,
    this.hebrewVideoId = _publishedHebrewId,
    this.defaultVideoId = _publishedDefaultId,
  });

  factory IntroVideoConfig.fromMap(Object? source) {
    final map = source is Map ? source : const <Object?, Object?>{};
    return IntroVideoConfig(
      onboardingEnabled: _enabled(map[_enabledField]),
      hebrewVideoId: _videoId(map[_hebrewField]) ?? _publishedHebrewId,
      defaultVideoId: _videoId(map[_defaultField]) ?? _publishedDefaultId,
    );
  }

  static const _publishedHebrewId = 'jAlcO3xol0c';
  static const _publishedDefaultId = 'DudnTRCNONQ';
  static const _enabledField = 'onboardingEnabled';
  static const _hebrewField = 'videoIdHebrew';
  static const _defaultField = 'videoIdDefault';

  /// Turns the onboarding step off. About ignores it.
  final bool onboardingEnabled;
  final String hebrewVideoId;

  /// Every language other than Hebrew, including Arabic.
  final String defaultVideoId;

  String videoIdFor(String languageCode) =>
      languageCode == 'he' ? hebrewVideoId : defaultVideoId;

  Map<String, Object> toJson() => {
    _enabledField: onboardingEnabled,
    _hebrewField: hebrewVideoId,
    _defaultField: defaultVideoId,
  };

  /// The content editor can store a switch as text.
  static bool _enabled(Object? value) =>
      value != false && value.toString().trim().toLowerCase() != 'false';

  /// Accepts a bare ID or a pasted YouTube link.
  static String? _videoId(Object? value) {
    if (value is! String) return null;
    return RegExp(
      r'(?:^|v=|/)([\w-]{11})(?:$|[?&#/])',
    ).firstMatch(value.trim())?.group(1);
  }
}
