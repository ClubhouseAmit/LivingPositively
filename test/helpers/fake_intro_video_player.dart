import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:mazilon/features/intro_video/ui/intro_video_player.dart';

/// Stands in for the YouTube WebView, which can't run in widget tests.
class FakeIntroVideoPlayer implements IntroVideoPlayer {
  FakeIntroVideoPlayer({
    this.videoId = '',
    this.muted = false,
    this.languageCode = 'en',
  });

  final String videoId;
  final String languageCode;
  bool muted;
  bool closed = false;

  /// Every `play` and `pause` the app asked for.
  final List<String> commands = [];
  final _signals = StreamController<IntroVideoSignal>.broadcast(sync: true);

  @override
  Duration position = Duration.zero;

  @override
  Stream<IntroVideoSignal> get signals => _signals.stream;

  void send(IntroVideoSignal signal) => _signals.add(signal);

  @override
  void play() => commands.add('play');

  @override
  void pause() => commands.add('pause');

  @override
  void setMuted({required bool muted}) => this.muted = muted;

  @override
  Future<void> close() async {
    closed = true;
    await _signals.close();
  }

  @override
  Widget buildView() => const SizedBox.expand(key: Key('fakeIntroVideo'));
}

/// Registers a factory that hands out fakes, and returns every one created.
List<FakeIntroVideoPlayer> registerFakeIntroVideoPlayers() {
  final created = <FakeIntroVideoPlayer>[];
  GetIt.instance.registerSingleton<IntroVideoPlayerFactory>(({
    required videoId,
    required muted,
    required languageCode,
  }) {
    final player = FakeIntroVideoPlayer(
      videoId: videoId,
      muted: muted,
      languageCode: languageCode,
    );
    created.add(player);
    return player;
  });
  return created;
}
