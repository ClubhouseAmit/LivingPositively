import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mazilon/features/intro_video/data/intro_video_models.dart';
import 'package:mazilon/features/intro_video/ui/intro_video_player.dart';
import 'package:mazilon/pages/intro_video_page.dart';
import 'package:mazilon/util/appInformation.dart';

import '../helpers/fake_intro_video_player.dart';
import '../helpers/widget_test_scaffold.dart';

void main() {
  late TestServiceLocators services;
  late List<FakeIntroVideoPlayer> players;
  late int finished;

  setUp(() {
    services = registerTestServices();
    players = registerFakeIntroVideoPlayers();
    finished = 0;
  });
  tearDown(resetTestServices);

  Future<void> open(
    WidgetTester tester, {
    String language = 'en',
    AppInformation? app,
    double textScale = 1,
    Size size = const Size(360, 690),
  }) {
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    return pumpWithProviders(
      tester,
      IntroVideoPage(onFinished: () => finished++),
      appInformation: app,
      locale: Locale(language),
      surfaceSize: size,
      ignoreOverflow: false,
    );
  }

  for (final (language, skip, unmute, id) in [
    ('he', 'דילוג', 'הפעלת קול', 'jAlcO3xol0c'),
    ('en', 'Skip', 'Unmute', 'DudnTRCNONQ'),
    ('ar', 'تخطي', 'تشغيل الصوت', 'DudnTRCNONQ'),
  ]) {
    testWidgets('$language shows its video, Skip and unmute at once', (
      tester,
    ) async {
      final semantics = tester.ensureSemantics();
      await open(tester, language: language);

      expect(players.single.videoId, id);
      expect(players.single.muted, isTrue);
      expect(players.single.languageCode, language);
      expect(find.text(skip).hitTestable(), findsOneWidget);
      expect(find.bySemanticsLabel(skip), findsOneWidget);
      expect(find.bySemanticsLabel(unmute), findsOneWidget);

      await tester.tap(find.text(skip));
      expect(finished, 1);
      expect(
        services.analytics.events.single.value!['playback_position_seconds'],
        0,
      );
      semantics.dispose();
    });

    testWidgets('$language keeps Skip fully visible with very large text', (
      tester,
    ) async {
      await open(
        tester,
        language: language,
        textScale: 3.2,
        size: const Size(320, 568),
      );
      players.single.send(IntroVideoSignal.playing);
      await tester.pump();

      final rect = tester.getRect(find.text(skip));
      expect(rect.left, greaterThanOrEqualTo(0));
      expect(rect.right, lessThanOrEqualTo(320));
      expect(rect.bottom, lessThanOrEqualTo(568));
      expect(find.text(skip).hitTestable(), findsOneWidget);
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('replaced video IDs are used', (tester) async {
    await open(
      tester,
      app: AppInformation()
        ..introVideo = const IntroVideoConfig(defaultVideoId: 'englishVide'),
    );
    expect(players.single.videoId, 'englishVide');
  });

  testWidgets('sound, pause and play can be operated by name', (tester) async {
    final semantics = tester.ensureSemantics();
    await open(tester);
    expect(find.bySemanticsLabel('Pause'), findsNothing);
    final player = players.single..send(IntroVideoSignal.playing);
    await tester.pump();

    await tester.tap(find.bySemanticsLabel('Unmute'));
    await tester.pump();
    expect(player.muted, isFalse);
    expect(find.bySemanticsLabel('Mute'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Pause'));
    player.send(IntroVideoSignal.paused);
    await tester.pump();
    await tester.tap(find.bySemanticsLabel('Play'));
    expect(player.commands, ['pause', 'play']);
    // The Wellness Tools pause events aren't sent for this video.
    expect(services.analytics.events.single.key, 'Intro Video Started');
    semantics.dispose();
  });

  testWidgets('the questionnaires open by themselves at the end', (
    tester,
  ) async {
    await open(tester);
    players.single
      ..send(IntroVideoSignal.playing)
      ..send(IntroVideoSignal.ended);
    expect(finished, 1);
    expect(services.analytics.events.map((event) => event.key), [
      'Intro Video Started',
      'Intro Video Completed',
    ]);
  });

  testWidgets('a player error moves on without a message or event', (
    tester,
  ) async {
    await open(tester);
    players.single.send(IntroVideoSignal.failed);
    await tester.pump();
    expect(finished, 1);
    expect(services.analytics.events, isEmpty);
    expect(find.textContaining('can’t be played'), findsNothing);
  });

  testWidgets('no playback within 3 seconds moves on', (tester) async {
    await open(tester);
    await tester.pump(const Duration(milliseconds: 2900));
    expect(finished, 0);
    await tester.pump(const Duration(milliseconds: 200));
    expect(finished, 1);
  });

  testWidgets('Android Back is the same as Skip', (tester) async {
    await open(tester);
    players.single
      ..send(IntroVideoSignal.playing)
      ..position = const Duration(seconds: 7);
    await tester.binding.handlePopRoute();
    await tester.binding.handlePopRoute();
    expect(finished, 1);
    expect(services.analytics.events.last.key, 'Intro Video Skipped');
    expect(services.analytics.events.last.value, {
      'placement': 'onboarding',
      'playback_position_seconds': 7,
    });
    expect(services.analytics.events, hasLength(2));
  });

  testWidgets('the app lifecycle pauses and resumes the step', (tester) async {
    await open(tester);
    final player = players.single..send(IntroVideoSignal.playing);
    [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ].forEach(tester.binding.handleAppLifecycleStateChanged);
    expect(player.commands, ['pause']);
    await tester.pump(const Duration(seconds: 10));
    [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ].forEach(tester.binding.handleAppLifecycleStateChanged);
    expect(player.commands, ['pause', 'play']);
    expect(finished, 0);
  });

  testWidgets('closing the app mid-video sends nothing more', (tester) async {
    await open(tester);
    final player = players.single..send(IntroVideoSignal.playing);
    await tester.pumpWidget(const SizedBox());
    expect(player.closed, isTrue);
    expect(services.analytics.events.single.key, 'Intro Video Started');
    expect(finished, 0);
  });
}
