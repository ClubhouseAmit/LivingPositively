import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:mazilon/features/intro_video/ui/intro_video_player.dart';
import 'package:mazilon/features/intro_video/ui/intro_video_view_model.dart';

import '../../helpers/fake_intro_video_player.dart';
import '../../helpers/widget_test_scaffold.dart';

void main() {
  late FakeIntroVideoPlayer player;
  late NoopAnalyticsService analytics;

  setUp(() {
    player = FakeIntroVideoPlayer();
    analytics = NoopAnalyticsService();
  });

  IntroVideoViewModel open(IntroVideoPlacement placement) {
    final model = IntroVideoViewModel(
      placement: placement,
      player: player,
      analytics: analytics,
    );
    addTearDown(model.dispose);
    return model;
  }

  List<String> names() => [for (final event in analytics.events) event.key];

  // testWidgets supplies the fake clock that drives the time limits.
  testWidgets('onboarding gives up 3 seconds after it appears', (
    tester,
  ) async {
    final model = open(IntroVideoPlacement.onboarding);
    // Buffering before playback isn't playback.
    player.send(IntroVideoSignal.buffering);
    await tester.pump(const Duration(milliseconds: 2900));
    expect(model.phase, IntroVideoPhase.loading);

    await tester.pump(const Duration(milliseconds: 100));
    expect(model.phase, IntroVideoPhase.failed);
    model.leave();
    expect(analytics.events, isEmpty);
  });

  testWidgets('onboarding gives up after 5 seconds of buffering in a row', (
    tester,
  ) async {
    final model = open(IntroVideoPlacement.onboarding);
    player
      ..send(IntroVideoSignal.playing)
      ..send(IntroVideoSignal.buffering);
    await tester.pump(const Duration(seconds: 4));
    player
      ..send(IntroVideoSignal.playing)
      ..send(IntroVideoSignal.buffering);
    await tester.pump(const Duration(milliseconds: 4900));
    expect(model.isOver, isFalse);

    await tester.pump(const Duration(milliseconds: 100));
    expect(model.phase, IntroVideoPhase.failed);
    model.leave();
    expect(names(), ['Intro Video Started']);
  });

  testWidgets('About waits longer to start and has no buffering limit', (
    tester,
  ) async {
    final model = open(IntroVideoPlacement.about);
    await tester.pump(const Duration(milliseconds: 9900));
    expect(model.phase, IntroVideoPhase.loading);
    player
      ..send(IntroVideoSignal.playing)
      ..send(IntroVideoSignal.buffering);
    await tester.pump(const Duration(seconds: 30));
    expect(model.isOver, isFalse);
  });

  testWidgets('About gives up when playback never starts', (tester) async {
    final model = open(IntroVideoPlacement.about);
    await tester.pump(const Duration(seconds: 10));
    expect(model.phase, IntroVideoPhase.failed);
    model.leave();
    expect(analytics.events, isEmpty);
  });

  testWidgets('a completed video sends Started and Completed once', (
    tester,
  ) async {
    final model = open(IntroVideoPlacement.onboarding);
    player
      ..send(IntroVideoSignal.playing)
      ..send(IntroVideoSignal.paused)
      ..send(IntroVideoSignal.playing)
      ..send(IntroVideoSignal.ended)
      ..send(IntroVideoSignal.ended);
    model.leave();
    expect(names(), ['Intro Video Started', 'Intro Video Completed']);
    expect(analytics.events.first.value, {'placement': 'onboarding'});
    expect(analytics.events.last.value, {'placement': 'onboarding'});
  });

  testWidgets('leaving sends one Skipped with the position', (tester) async {
    for (final placement in IntroVideoPlacement.values) {
      analytics.events.clear();
      player = FakeIntroVideoPlayer();
      final model = open(placement);
      player
        ..send(IntroVideoSignal.playing)
        ..position = const Duration(milliseconds: 12900);
      model
        ..leave()
        ..leave();
      expect(names(), ['Intro Video Started', 'Intro Video Skipped']);
      expect(analytics.events.last.value, {
        'placement': placement.name,
        'playback_position_seconds': 12,
      });
    }
  });

  testWidgets('leaving before playback counts only in onboarding', (
    tester,
  ) async {
    open(IntroVideoPlacement.about).leave();
    expect(analytics.events, isEmpty);

    player = FakeIntroVideoPlayer();
    open(IntroVideoPlacement.onboarding).leave();
    expect(names(), ['Intro Video Skipped']);
    expect(analytics.events.single.value!['playback_position_seconds'], 0);
  });

  testWidgets('leaving About after playback broke still counts', (
    tester,
  ) async {
    final model = open(IntroVideoPlacement.about);
    player
      ..send(IntroVideoSignal.playing)
      ..send(IntroVideoSignal.failed);
    model.leave();
    expect(names(), ['Intro Video Started', 'Intro Video Skipped']);
  });

  testWidgets('the background pauses the video and the start limit', (
    tester,
  ) async {
    final model = open(IntroVideoPlacement.onboarding);
    await tester.pump(const Duration(seconds: 2));
    model
      ..enterBackground()
      ..enterBackground();
    await tester.pump(const Duration(seconds: 10));
    expect(model.isOver, isFalse);

    // A video that finishes loading there must not play.
    player.send(IntroVideoSignal.playing);
    expect(player.commands, ['pause', 'pause']);
    expect(analytics.events, isEmpty);

    model.returnToForeground();
    expect(player.commands.last, 'play');
    await tester.pump(const Duration(milliseconds: 900));
    expect(model.isOver, isFalse);
    await tester.pump(const Duration(milliseconds: 100));
    expect(model.phase, IntroVideoPhase.failed);
  });

  testWidgets('the background pauses the buffering limit', (tester) async {
    final model = open(IntroVideoPlacement.onboarding);
    player
      ..send(IntroVideoSignal.playing)
      ..send(IntroVideoSignal.buffering);
    await tester.pump(const Duration(seconds: 4));
    model.enterBackground();
    player.send(IntroVideoSignal.paused);
    await tester.pump(const Duration(seconds: 10));
    model.returnToForeground();
    await tester.pump(const Duration(milliseconds: 900));
    expect(model.isOver, isFalse);
    await tester.pump(const Duration(milliseconds: 100));
    expect(model.phase, IntroVideoPhase.failed);
  });

  testWidgets('an ending missed in the background counts on return', (
    tester,
  ) async {
    for (final (signal, phase, last) in [
      (
        IntroVideoSignal.ended,
        IntroVideoPhase.completed,
        'Intro Video Completed',
      ),
      (IntroVideoSignal.failed, IntroVideoPhase.failed, 'Intro Video Started'),
    ]) {
      player = FakeIntroVideoPlayer();
      final model = open(IntroVideoPlacement.onboarding);
      player.send(IntroVideoSignal.playing);
      model.enterBackground();
      player.send(signal);
      expect(model.isOver, isFalse);
      model.returnToForeground();
      expect(model.phase, phase);
      expect(names().last, last);
      expect(player.commands, isNot(contains('play')));
    }
  });

  testWidgets('a video that loads after the failure is stopped', (
    tester,
  ) async {
    final model = open(IntroVideoPlacement.about);
    await tester.pump(const Duration(seconds: 10));
    player.commands.clear();
    player.send(IntroVideoSignal.playing);
    expect(player.commands, ['pause']);
    expect(model.phase, IntroVideoPhase.failed);
    expect(analytics.events, isEmpty);
  });

  test('a busy UI thread does not stretch the time limit', () async {
    final model = open(IntroVideoPlacement.onboarding);
    await Future<void>.delayed(const Duration(milliseconds: 500));
    sleep(const Duration(seconds: 2));
    await Future<void>.delayed(const Duration(milliseconds: 750));
    expect(model.phase, IntroVideoPhase.failed);
  });

  testWidgets('a video the person paused stays paused on return', (
    tester,
  ) async {
    final model = open(IntroVideoPlacement.onboarding);
    player.send(IntroVideoSignal.playing);
    model.togglePlaying();
    player.send(IntroVideoSignal.paused);
    expect(model.phase, IntroVideoPhase.paused);
    model
      ..enterBackground()
      ..returnToForeground();
    expect(player.commands, isNot(contains('play')));

    model.togglePlaying();
    expect(player.commands.last, 'play');
    expect(names(), ['Intro Video Started']);
  });

  testWidgets('sound starts off in onboarding and on in About', (
    tester,
  ) async {
    final about = open(IntroVideoPlacement.about)..leave();
    expect(about.muted, isFalse);
    player = FakeIntroVideoPlayer(muted: true);
    final model = open(IntroVideoPlacement.onboarding);
    expect(model.muted, isTrue);
    model
      ..toggleMuted()
      ..leave();
    expect(player.muted, isFalse);
  });
}
