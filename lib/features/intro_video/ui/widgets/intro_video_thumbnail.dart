import 'package:flutter/widgets.dart';
import 'package:lp_phosphor/lp_phosphor.dart';
import 'package:mazilon/design_system/tokens/colors.dart';
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/features/intro_video/ui/intro_video_player.dart';
import 'package:mazilon/l10n/app_localizations.dart';

/// The bundled still that opens the intro video from About. Nothing is loaded
/// from YouTube until it is tapped.
class IntroVideoThumbnail extends StatelessWidget {
  const IntroVideoThumbnail({required this.onPressed, super.key});

  final VoidCallback onPressed;

  static const _width = 180.0;
  static const _playIcon = 40.0;

  @override
  Widget build(BuildContext context) {
    final hebrew = Localizations.localeOf(context).languageCode == 'he';
    return Semantics(
      button: true,
      label: AppLocalizations.of(context)!.introVideoOpen,
      onTap: onPressed,
      excludeSemantics: true,
      child: GestureDetector(
        onTap: onPressed,
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadii.card),
          child: SizedBox(
            width: _width,
            height: _width / YoutubeIntroVideoPlayer.aspectRatio,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  'assets/images/intro_video_${hebrew ? 'he' : 'en'}.jpg',
                  fit: BoxFit.cover,
                ),
                const Center(
                  // The still looks the same in both modes, and so does this.
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: AppColors.surfaceFeatured,
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(AppSpacing.md),
                      child: Icon(
                        PhosphorIconsFill.play,
                        size: _playIcon,
                        color: AppColors.surfaceWhite,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
