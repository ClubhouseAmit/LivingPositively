import 'package:flutter/material.dart' hide Text;
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/design_system/widgets/text.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_content.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_personal_insights.dart';
import 'package:mazilon/l10n/app_localizations.dart';

/// The content of the card that says what goes with a person's better days.
class MoodMedicinePersonalInsightsCard extends StatelessWidget {
  /// Creates the card from the whole [snapshot], never from one range.
  const MoodMedicinePersonalInsightsCard({super.key, required this.snapshot});

  /// All saved check-ins.
  final MoodMedicineSnapshot snapshot;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    final MoodMedicinePersonalInsights insights =
        MoodMedicinePersonalInsights.from(
          snapshot,
          defaultLabels: <String, String>{
            for (final MoodMedicineActivityContent activity
                in MoodMedicineContent.activities(l10n))
              activity.id: activity.label,
          },
        );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          l10n.moodMedicineBetterDaysTitle,
          style: AppTextStyle.titleSmall,
        ),
        const SizedBox(height: AppSpacing.sm),
        if (!insights.hasEnoughData)
          Text(l10n.moodMedicineBetterDaysMoreEntries)
        else if (insights.activityLabels.isEmpty)
          Text(l10n.moodMedicineBetterDaysNoPattern)
        else ...<Widget>[
          for (final String label in insights.activityLabels) ...<Widget>[
            Text(l10n.moodMedicineBetterDaysInsight(label)),
            const SizedBox(height: AppSpacing.sm),
          ],
          Text(
            l10n.moodMedicineBetterDaysCaveat,
            style: AppTextStyle.bodySmall,
          ),
        ],
        const SizedBox(height: AppSpacing.md),
        Text(l10n.moodMedicineCredit, style: AppTextStyle.bodySmall),
      ],
    );
  }
}
