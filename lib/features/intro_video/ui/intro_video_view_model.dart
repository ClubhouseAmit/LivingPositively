import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:mazilon/features/intro_video/ui/intro_video_player.dart';
import 'package:mazilon/util/async/analytics_service.dart';

/// Where the intro plays. The names are the analytics `placement` values.
enum IntroVideoPlacement { onboarding, about }

enum IntroVideoPhase { loading, playing, paused, completed, failed }

/// One viewing of the intro video: its time limits, its background pause and
/// its three analytics events.
class IntroVideoViewModel extends ChangeNotifier {
  IntroVideoViewModel({
    required this.placement,
    required IntroVideoPlayer player,
    required this._analytics,
  }) : _player = player,
       _muted = placement == IntroVideoPlacement.onboarding {
    _signals = player.signals.listen(_onSignal);
    _startLimit = _Countdown(
      placement == IntroVideoPlacement.onboarding
          ? onboardingStartLimit
          : aboutStartLimit,
      _fail,
    )..start();
    _bufferingLimit = _Countdown(onboardingBufferingLimit, _fail);
  }

  /// Counted from when the step appears.
  static const onboardingStartLimit = Duration(seconds: 3);

  /// Continuous buffering after playback started.
  static const onboardingBufferingLimit = Duration(seconds: 5);

  /// About was asked for by the person, so it waits longer than onboarding.
  static const aboutStartLimit = Duration(seconds: 10);

  final IntroVideoPlacement placement;
  final IntroVideoPlayer _player;
  final AnalyticsService _analytics;
  late final StreamSubscription<IntroVideoSignal> _signals;
  late final _Countdown _startLimit;
  late final _Countdown _bufferingLimit;

  IntroVideoPhase _phase = IntroVideoPhase.loading;
  bool _muted;
  bool _started = false;
  bool _left = false;
  bool _inBackground = false;
  bool _resumeOnReturn = false;

  /// How the video finished while the app was in the background.
  IntroVideoSignal? _missedEnding;

  IntroVideoPhase get phase => _phase;
  bool get muted => _muted;
  bool get canPause => _started && !isOver;
  bool get isOver =>
      _phase == IntroVideoPhase.completed || _phase == IntroVideoPhase.failed;

  void toggleMuted() {
    _muted = !_muted;
    _player.setMuted(muted: _muted);
    notifyListeners();
  }

  void togglePlaying() =>
      _phase == IntroVideoPhase.paused ? _player.play() : _player.pause();

  /// The person left: Skip, Close, Back or SOS. Safe to call more than once.
  void leave() {
    if (_left || _phase == IntroVideoPhase.completed) return;
    _left = true;
    _stopLimits();
    final onboarding = placement == IntroVideoPlacement.onboarding;
    // Onboarding moves on by itself after a failure; nobody skipped it.
    if (onboarding ? _phase == IntroVideoPhase.failed : !_started) return;
    _track('Intro Video Skipped', {
      'playback_position_seconds': _started ? _player.position.inSeconds : 0,
    });
  }

  void enterBackground() {
    if (_inBackground || isOver) return;
    _inBackground = true;
    _resumeOnReturn = _phase != IntroVideoPhase.paused;
    _startLimit.pause();
    _bufferingLimit.pause();
    _player.pause();
  }

  void returnToForeground() {
    if (!_inBackground) return;
    _inBackground = false;
    if (isOver || _left) return;
    final missedEnding = _missedEnding;
    if (missedEnding != null) return _onSignal(missedEnding);
    _startLimit.resume();
    _bufferingLimit.resume();
    if (_resumeOnReturn) _player.play();
  }

  void _onSignal(IntroVideoSignal signal) {
    if (isOver || _left || _inBackground) return _onLateSignal(signal);
    switch (signal) {
      case IntroVideoSignal.playing:
        _onPlaying();
      case IntroVideoSignal.buffering:
        if (_started && placement == IntroVideoPlacement.onboarding) {
          _bufferingLimit.start();
        }
      case IntroVideoSignal.paused:
        _bufferingLimit.stop();
        if (_started) _setPhase(IntroVideoPhase.paused);
      case IntroVideoSignal.ended:
        _stopLimits();
        _track('Intro Video Completed');
        _setPhase(IntroVideoPhase.completed);
      case IntroVideoSignal.failed:
        _fail();
    }
  }

  /// The video can finish loading, or end, when nobody should see it any more.
  void _onLateSignal(IntroVideoSignal signal) {
    if (signal == IntroVideoSignal.playing) _player.pause();
    if (signal == IntroVideoSignal.ended || signal == IntroVideoSignal.failed) {
      _missedEnding = signal;
    }
  }

  void _onPlaying() {
    _stopLimits();
    if (!_started) {
      _started = true;
      _track('Intro Video Started');
    }
    _setPhase(IntroVideoPhase.playing);
  }

  void _fail() {
    _stopLimits();
    _player.pause();
    _setPhase(IntroVideoPhase.failed);
  }

  void _stopLimits() {
    _startLimit.stop();
    _bufferingLimit.stop();
  }

  void _setPhase(IntroVideoPhase phase) {
    if (_phase == phase) return;
    _phase = phase;
    notifyListeners();
  }

  void _track(String event, [Map<String, Object> properties = const {}]) {
    unawaited(
      _analytics.trackEvent(event, {
        'placement': placement.name,
        ...properties,
      }),
    );
  }

  @override
  void dispose() {
    _stopLimits();
    unawaited(_signals.cancel());
    unawaited(_player.close());
    super.dispose();
  }
}

/// A timer that keeps its remaining time while the app is in the background.
class _Countdown {
  _Countdown(this._length, this._onElapsed);

  static const _tick = Duration(milliseconds: 100);

  final Duration _length;
  final VoidCallback _onElapsed;
  Duration _elapsed = Duration.zero;
  Duration _elapsedBeforePause = Duration.zero;
  bool _running = false;
  Timer? _timer;

  /// Keeps counting when it already runs.
  void start() {
    if (_running) return;
    _running = true;
    _elapsed = Duration.zero;
    resume();
  }

  void stop() {
    _running = false;
    pause();
  }

  void pause() {
    _timer?.cancel();
    _timer = null;
  }

  void resume() {
    if (!_running || _timer != null) return;
    _elapsedBeforePause = _elapsed;
    _timer = Timer.periodic(_tick, _onTick);
  }

  /// `tick` also counts the ticks that a busy UI thread missed.
  void _onTick(Timer timer) {
    _elapsed = _elapsedBeforePause + _tick * timer.tick;
    if (_elapsed < _length) return;
    stop();
    _onElapsed();
  }
}
