import 'package:flutter/material.dart' hide Text;
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/design_system/widgets/button.dart';
import 'package:mazilon/design_system/widgets/text.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_nudge_models.dart';
import 'package:mazilon/l10n/app_localizations.dart';

/// The content of the gentle card shown at the top of the insights.
///
/// It must send nothing: showing it, closing it, or following it would each
/// tell an outside service that someone's mood is low (#474, AC-PM7.5).
class MoodMedicineNudgeCard extends StatefulWidget {
  /// Creates the card for [nudge].
  const MoodMedicineNudgeCard({
    super.key,
    required this.nudge,
    required this.onOpenPlan,
    required this.onFindSupport,
    required this.onDismiss,
  });

  /// Which card to show.
  final MoodMedicineNudge nudge;

  /// Opens the Personal Plan. Null disables the button.
  final VoidCallback? onOpenPlan;

  /// Opens the SOS page. Null disables the button.
  final VoidCallback? onFindSupport;

  /// Closes the card.
  final VoidCallback onDismiss;

  @override
  State<MoodMedicineNudgeCard> createState() => _MoodMedicineNudgeCardState();
}

class _MoodMedicineNudgeCardState extends State<MoodMedicineNudgeCard> {
  @override
  void initState() {
    super.initState();
    // The card is first in the list, above content that may already be
    // scrolled. Without this it could use up its rare showing out of sight.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        Scrollable.maybeOf(context)?.position.jumpTo(0);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final bool prolonged = widget.nudge == MoodMedicineNudge.prolongedLow;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        // Separate nodes, or a screen reader joins the credit to the text and
        // reads both before the buttons.
        Semantics(
          container: true,
          child: Text(
            prolonged
                ? l10n.moodMedicineNudgeProlongedLow
                : l10n.moodMedicineNudgeRecentLow,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        if (prolonged) ...<Widget>[
          Button(
            key: const Key('moodMedicineNudgeSupport'),
            label: l10n.moodMedicineNudgeFindSupport,
            onPressed: widget.onFindSupport,
          ),
          const SizedBox(height: AppSpacing.sm),
        ],
        Button(
          key: const Key('moodMedicineNudgePlan'),
          label: l10n.moodMedicineNudgeOpenPlan,
          variant: prolonged ? ButtonVariant.secondary : ButtonVariant.primary,
          onPressed: widget.onOpenPlan,
        ),
        const SizedBox(height: AppSpacing.sm),
        Button(
          key: const Key('moodMedicineNudgeDismiss'),
          label: l10n.moodMedicineNudgeNotNow,
          variant: ButtonVariant.secondary,
          onPressed: widget.onDismiss,
        ),
        const SizedBox(height: AppSpacing.md),
        Semantics(
          container: true,
          child: Text(l10n.moodMedicineCredit, style: AppTextStyle.bodySmall),
        ),
      ],
    );
  }
}
