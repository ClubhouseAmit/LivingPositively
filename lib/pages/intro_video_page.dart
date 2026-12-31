import 'package:flutter/material.dart';
import 'package:mazilon/design_system/tokens/color_tokens.dart';
import 'package:mazilon/design_system/widgets/lp_button.dart';
import 'package:mazilon/features/intro_video/ui/intro_video_view_model.dart';
import 'package:mazilon/features/intro_video/ui/widgets/intro_video_view.dart';
import 'package:mazilon/l10n/app_localizations.dart';
import 'package:mazilon/util/appInformation.dart';
import 'package:provider/provider.dart';

/// The onboarding step between the login screen and the questionnaires.
class IntroVideoPage extends StatefulWidget {
  const IntroVideoPage({required this.onFinished, super.key});

  /// Opens the questionnaires. Called once.
  final VoidCallback onFinished;

  @override
  State<IntroVideoPage> createState() => _IntroVideoPageState();
}

class _IntroVideoPageState extends State<IntroVideoPage> {
  final _viewing = GlobalKey<IntroVideoViewState>();
  bool _finished = false;

  void _finish() {
    if (_finished) return;
    _finished = true;
    widget.onFinished();
  }

  void _skip() {
    if (!_finished) _viewing.currentState?.leave();
    _finish();
  }

  @override
  Widget build(BuildContext context) {
    final config = context.read<AppInformation>().introVideo;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) => didPop ? null : _skip(),
      child: Scaffold(
        backgroundColor: context.colors.surfaceCanvas,
        body: SafeArea(
          child: IntroVideoView(
            key: _viewing,
            videoId: config.videoIdFor(
              Localizations.localeOf(context).languageCode,
            ),
            placement: IntroVideoPlacement.onboarding,
            onOver: (_) => _finish(),
            trailing: LpButton(
              label: AppLocalizations.of(context)!.introVideoSkip,
              variant: LpButtonVariant.text,
              onPressed: _skip,
            ),
          ),
        ),
      ),
    );
  }
}
