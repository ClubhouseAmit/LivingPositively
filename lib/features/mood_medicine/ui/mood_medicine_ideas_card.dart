import 'package:flutter/material.dart' hide Text;
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/design_system/widgets/button.dart';
import 'package:mazilon/design_system/widgets/text.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_content.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_personal_insights.dart';
import 'package:mazilon/l10n/app_localizations.dart';
import 'package:mazilon/util/userInformation.dart';
import 'package:provider/provider.dart';

/// The content of the "Ideas for you" card.
///
/// The only plan section it may read is "Personal medications"
/// ([UserInformation.feelBetter]). The others hold warning signs, contacts and
/// private text, and must not be offered as ideas. Nothing here is tracked.
class MoodMedicineIdeasCard extends StatelessWidget {
  /// Creates the card.
  const MoodMedicineIdeasCard({
    super.key,
    required this.snapshot,
    required this.today,
    required this.onOpenActivity,
    required this.onOpenWellnessTools,
  });

  static const int _maxPlanEntries = 2;

  /// All saved check-ins and hidden activities.
  final MoodMedicineSnapshot snapshot;

  /// The current local calendar day.
  final String today;

  /// Opens an activity's information sheet.
  final ValueChanged<MoodMedicineActivityContent> onOpenActivity;

  /// Opens the Wellness Tools page. Null disables the link.
  final VoidCallback? onOpenWellnessTools;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    // Nullable, because the page is also composed without a plan.
    final List<String> planEntries =
        (Provider.of<UserInformation?>(context)?.feelBetter ?? const <String>[])
            .where((String entry) => entry.trim().isNotEmpty)
            .take(_maxPlanEntries)
            .toList(growable: false);
    final String? activityId = moodMedicineActivityToTry(
      snapshot,
      orderedActivityIds: MoodMedicineContent.defaultActivityIds,
      today: today,
    );
    final MoodMedicineActivityContent? activity = activityId == null
        ? null
        : MoodMedicineContent.activityFor(l10n, activityId);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(l10n.moodMedicineIdeasTitle, style: AppTextStyle.titleSmall),
        const SizedBox(height: AppSpacing.md),
        if (planEntries.isNotEmpty) ...<Widget>[
          Text(l10n.moodMedicineIdeasFromPlan, style: AppTextStyle.bodySmall),
          for (final String entry in planEntries) ...<Widget>[
            const SizedBox(height: AppSpacing.xs),
            Text(entry),
          ],
          const SizedBox(height: AppSpacing.md),
        ],
        if (activity != null) ...<Widget>[
          Text(l10n.moodMedicineIdeasActivity, style: AppTextStyle.bodySmall),
          const SizedBox(height: AppSpacing.xs),
          Button(
            key: const Key('moodMedicineIdeaActivity'),
            label: activity.label,
            variant: ButtonVariant.secondary,
            onPressed: () => onOpenActivity(activity),
          ),
          const SizedBox(height: AppSpacing.md),
        ],
        Button(
          key: const Key('moodMedicineIdeasWellnessTools'),
          label: l10n.moodMedicineIdeasMoreTools,
          variant: ButtonVariant.secondary,
          onPressed: onOpenWellnessTools,
        ),
      ],
    );
  }
}
