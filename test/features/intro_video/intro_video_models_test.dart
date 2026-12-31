import 'package:flutter_test/flutter_test.dart';
import 'package:mazilon/features/intro_video/data/intro_video_models.dart';

void main() {
  group('IntroVideoConfig', () {
    test('missing content leaves the step on with the published videos', () {
      for (final source in [null, 'broken', <String, Object>{}]) {
        final config = IntroVideoConfig.fromMap(source);
        expect(config.onboardingEnabled, isTrue);
        expect(config.videoIdFor('he'), 'jAlcO3xol0c');
        expect(config.videoIdFor('en'), 'DudnTRCNONQ');
        expect(config.videoIdFor('ar'), 'DudnTRCNONQ');
      }
    });

    test('the switch can be stored as a boolean or as text', () {
      bool enabled(Object? value) =>
          IntroVideoConfig.fromMap({'onboardingEnabled': value})
              .onboardingEnabled;

      expect(enabled(false), isFalse);
      expect(enabled(' FALSE '), isFalse);
      expect(enabled(true), isTrue);
      expect(enabled('true'), isTrue);
      expect(enabled(null), isTrue);
      expect(enabled(''), isTrue);
    });

    test('an ID can be stored alone or as a YouTube link', () {
      String hebrew(Object? value) =>
          IntroVideoConfig.fromMap({'videoIdHebrew': value}).hebrewVideoId;

      expect(hebrew(' abc_DEF-123 '), 'abc_DEF-123');
      expect(hebrew('https://youtube.com/shorts/abc_DEF-123'), 'abc_DEF-123');
      expect(
        hebrew('https://www.youtube.com/watch?v=abc_DEF-123&t=2'),
        'abc_DEF-123',
      );
      expect(hebrew('https://youtu.be/abc_DEF-123?si=x'), 'abc_DEF-123');
    });

    test('an unusable ID falls back to the published video', () {
      for (final value in ['', 'short', 'far too long to be an ID', 7]) {
        final config = IntroVideoConfig.fromMap({
          'videoIdHebrew': value,
          'videoIdDefault': value,
        });
        expect(config.hebrewVideoId, 'jAlcO3xol0c');
        expect(config.defaultVideoId, 'DudnTRCNONQ');
      }
    });

    test('survives the JSON cache', () {
      final config = IntroVideoConfig.fromMap(
        const IntroVideoConfig(
          onboardingEnabled: false,
          hebrewVideoId: 'hebrewVideo',
          defaultVideoId: 'englishVide',
        ).toJson(),
      );
      expect(config.onboardingEnabled, isFalse);
      expect(config.hebrewVideoId, 'hebrewVideo');
      expect(config.defaultVideoId, 'englishVide');
    });
  });
}
