import 'dart:async';
import 'dart:io';

import 'package:flutter/widgets.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

/// What the intro video needs to know from a player.
enum IntroVideoSignal { playing, buffering, paused, ended, failed }

/// The seam between the intro video and the native player, which can't run in
/// widget tests.
abstract interface class IntroVideoPlayer {
  Stream<IntroVideoSignal> get signals;
  Duration get position;
  void play();
  void pause();
  void setMuted({required bool muted});
  Future<void> close();
  Widget buildView();
}

typedef IntroVideoPlayerFactory = IntroVideoPlayer Function({
  required String videoId,
  required bool muted,
  required String languageCode,
});

/// Plays a 9:16 video from youtube-nocookie.com.
///
/// Separate from the Wellness Tools player, which turns captions on and sends
/// its own pause events.
class YoutubeIntroVideoPlayer implements IntroVideoPlayer {
  YoutubeIntroVideoPlayer({
    required String videoId,
    required bool muted,
    required String languageCode,
  }) {
    // No `key`: with one, the package shows a cropped 16:9 preview image.
    _controller = YoutubePlayerController(
      params: YoutubePlayerParams(
        mute: muted,
        // Both videos have burned-in captions.
        enableCaption: false,
        interfaceLanguage: languageCode,
        strictRelatedVideos: true,
      ),
      onWebResourceError: _onResourceError,
    );
    _valueSubscription = _controller.stream.listen(_onValue);
    _positionSubscription = _controller.videoStateStream.listen(
      (state) => _position = state.position,
    );
    unawaited(_run(_controller.loadVideoById(videoId: videoId)));
    unawaited(_failWhenOffline());
  }

  static const double aspectRatio = 9 / 16;

  late final YoutubePlayerController _controller;
  late final StreamSubscription<YoutubePlayerValue> _valueSubscription;
  late final StreamSubscription<YoutubeVideoState> _positionSubscription;
  final _signals = StreamController<IntroVideoSignal>.broadcast();
  Duration _position = Duration.zero;
  bool _started = false;

  @override
  Stream<IntroVideoSignal> get signals => _signals.stream;

  @override
  Duration get position => _position;

  void _emit(IntroVideoSignal signal) {
    if (!_signals.isClosed) _signals.add(signal);
  }

  void _onValue(YoutubePlayerValue value) {
    if (value.hasError) return _emit(IntroVideoSignal.failed);
    final signal = switch (value.playerState) {
      PlayerState.playing => IntroVideoSignal.playing,
      PlayerState.buffering => IntroVideoSignal.buffering,
      PlayerState.paused => IntroVideoSignal.paused,
      PlayerState.ended => IntroVideoSignal.ended,
      _ => null,
    };
    if (signal == null) return;
    _started = _started || signal == IntroVideoSignal.playing;
    _emit(signal);
  }

  /// Blocked trackers also report errors here; only a missing player script
  /// means that nothing can play.
  void _onResourceError(YoutubeWebResourceError error) {
    if (error.url?.contains('youtube.com/iframe_api') ?? false) {
      _emit(IntroVideoSignal.failed);
    }
  }

  /// The WebView stays silent when there is no network, so ask the resolver.
  Future<void> _failWhenOffline() async {
    try {
      await InternetAddress.lookup(Uri.parse(_controller.params.host).host);
    } on SocketException {
      if (!_started) _emit(IntroVideoSignal.failed);
    }
  }

  Future<void> _run(Future<void> command) async {
    try {
      await command;
    } on Object {
      // The player never became ready, or closed while the command waited.
      if (!_started) _emit(IntroVideoSignal.failed);
    }
  }

  @override
  void play() => unawaited(_run(_controller.playVideo()));

  @override
  void pause() => unawaited(_run(_controller.pauseVideo()));

  @override
  void setMuted({required bool muted}) =>
      unawaited(_run(muted ? _controller.mute() : _controller.unMute()));

  @override
  Future<void> close() async {
    await _valueSubscription.cancel();
    await _positionSubscription.cancel();
    await _signals.close();
    await _controller.close();
  }

  /// The package draws the video in the nearest [Overlay]. A local one keeps it
  /// below the Skip and SOS buttons instead of above the whole app.
  @override
  Widget buildView() => Overlay.wrap(
    child: YoutubePlayer(
      controller: _controller,
      aspectRatio: aspectRatio,
      backgroundColor: const Color(0xFF000000),
      autoFullScreen: false,
      enableFullScreenOnVerticalDrag: false,
      builder: (_, player, _) => player,
    ),
  );
}
