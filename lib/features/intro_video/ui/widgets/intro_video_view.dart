import 'package:flutter/widgets.dart';
import 'package:get_it/get_it.dart';
import 'package:lp_phosphor/lp_phosphor.dart';
import 'package:mazilon/design_system/tokens/button_sizes.dart';
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/design_system/widgets/lp_button.dart';
import 'package:mazilon/features/intro_video/ui/intro_video_player.dart';
import 'package:mazilon/features/intro_video/ui/intro_video_view_model.dart';
import 'package:mazilon/l10n/app_localizations.dart';
import 'package:mazilon/util/async/analytics_service.dart';

/// Plays the intro once. [leading] and [trailing] share a row with the sound
/// and pause buttons, above the video, so nothing covers it.
class IntroVideoView extends StatefulWidget {
  const IntroVideoView({
    required this.videoId,
    required this.placement,
    required this.onOver,
    this.leading,
    this.trailing,
    super.key,
  });

  final String videoId;
  final IntroVideoPlacement placement;

  /// Playback completed or failed by itself.
  final ValueChanged<IntroVideoPhase> onOver;
  final Widget? leading;
  final Widget? trailing;

  @override
  State<IntroVideoView> createState() => IntroVideoViewState();
}

class IntroVideoViewState extends State<IntroVideoView> {
  late final IntroVideoPlayer _player;
  late final IntroVideoViewModel _model;
  late final AppLifecycleListener _lifecycle;
  bool _created = false;
  bool _reported = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_created) return;
    _created = true;
    _player = GetIt.instance<IntroVideoPlayerFactory>()(
      videoId: widget.videoId,
      muted: widget.placement == IntroVideoPlacement.onboarding,
      languageCode: Localizations.localeOf(context).languageCode,
    );
    _model = IntroVideoViewModel(
      placement: widget.placement,
      player: _player,
      analytics: GetIt.instance<AnalyticsService>(),
    )..addListener(_onModelChanged);
    _lifecycle = AppLifecycleListener(
      onHide: _model.enterBackground,
      onShow: _model.returnToForeground,
    );
  }

  /// Sends "Skipped" when it applies. Call it when the person leaves.
  void leave() => _model.leave();

  void _onModelChanged() {
    if (!_model.isOver) return setState(() {});
    if (_reported) return;
    _reported = true;
    widget.onOver(_model.phase);
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    _model
      ..removeListener(_onModelChanged)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(AppSpacing.sm),
          child: Row(
            children: [
              ?widget.leading,
              _controls(strings),
              Expanded(
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: widget.trailing,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Center(
            child: AspectRatio(
              aspectRatio: YoutubeIntroVideoPlayer.aspectRatio,
              child: Semantics(
                image: true,
                label: strings.introVideoLabel,
                child: ExcludeSemantics(child: _player.buildView()),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _controls(AppLocalizations strings) {
    final paused = _model.phase == IntroVideoPhase.paused;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        LpButton.icon(
          icon: _model.muted
              ? PhosphorIcons.speakerSlash
              : PhosphorIcons.speakerHigh,
          semanticLabel: _model.muted
              ? strings.introVideoUnmute
              : strings.introVideoMute,
          onPressed: _model.toggleMuted,
        ),
        // Holds its place, so the row doesn't shift when playback starts.
        if (_model.canPause)
          LpButton.icon(
            icon: paused ? PhosphorIcons.play : PhosphorIcons.pause,
            semanticLabel: paused
                ? strings.introVideoPlay
                : strings.introVideoPause,
            onPressed: _model.togglePlaying,
          )
        else
          const SizedBox.square(dimension: LpButtonSizes.minTapTarget),
      ],
    );
  }
}
