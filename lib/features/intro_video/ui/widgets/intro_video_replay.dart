import 'package:flutter/widgets.dart' hide Text;
import 'package:lp_phosphor/lp_phosphor.dart';
import 'package:mazilon/design_system/tokens/color_tokens.dart';
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/design_system/widgets/lp_button.dart';
import 'package:mazilon/design_system/widgets/text.dart';
import 'package:mazilon/features/intro_video/ui/intro_video_view_model.dart';
import 'package:mazilon/features/intro_video/ui/widgets/intro_video_view.dart';
import 'package:mazilon/l10n/app_localizations.dart';

/// The full-screen player in About, with a message when it can't play.
class IntroVideoReplay extends StatefulWidget {
  const IntroVideoReplay({
    required this.videoId,
    required this.onClose,
    super.key,
  });

  final String videoId;
  final VoidCallback onClose;

  @override
  State<IntroVideoReplay> createState() => _IntroVideoReplayState();
}

class _IntroVideoReplayState extends State<IntroVideoReplay> {
  GlobalKey<IntroVideoViewState> _viewing = GlobalKey();
  bool _failed = false;

  void _onOver(IntroVideoPhase phase) {
    // YouTube fills an ended video with suggestions, so return to About.
    if (phase == IntroVideoPhase.completed) return widget.onClose();
    setState(() => _failed = true);
  }

  /// Each try is its own viewing, so a started one that broke ends here.
  void _retry() {
    _viewing.currentState?.leave();
    setState(() {
      _failed = false;
      _viewing = GlobalKey();
    });
  }

  /// Close, Android Back and the SOS button all remove this widget.
  @override
  void deactivate() {
    _viewing.currentState?.leave();
    super.deactivate();
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final close = LpButton.icon(
      icon: PhosphorIcons.x,
      semanticLabel: strings.introVideoClose,
      onPressed: widget.onClose,
    );
    return ColoredBox(
      color: context.colors.surfaceCanvas,
      child: Stack(
        children: [
          // Stays mounted behind the message: leaving after a failure still
          // counts as leaving a started video.
          Offstage(
            offstage: _failed,
            child: IntroVideoView(
              key: _viewing,
              videoId: widget.videoId,
              placement: IntroVideoPlacement.about,
              onOver: _onOver,
              leading: close,
            ),
          ),
          if (_failed)
            _FailureMessage(onRetry: _retry, onClose: widget.onClose),
        ],
      ),
    );
  }
}

class _FailureMessage extends StatelessWidget {
  const _FailureMessage({required this.onRetry, required this.onClose});

  final VoidCallback onRetry;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: AppSpacing.lg,
          children: [
            Semantics(
              liveRegion: true,
              child: Text(
                strings.introVideoFailed,
                color: context.colors.contentPrimary,
                textAlign: TextAlign.center,
              ),
            ),
            LpButton(
              label: strings.introVideoRetry,
              variant: LpButtonVariant.emphasis,
              onPressed: onRetry,
            ),
            LpButton(
              label: strings.introVideoClose,
              variant: LpButtonVariant.secondary,
              onPressed: onClose,
            ),
          ],
        ),
      ),
    );
  }
}
