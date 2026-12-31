import 'package:flutter/widgets.dart';
import 'package:mazilon/design_system/tokens/color_tokens.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/l10n/app_localizations.dart';

/// Colors and names of the choices for a personal activity.
///
/// The `plan*` tokens are reused for their color only, not for their meaning.
/// Grey has no color of its own: each surface keeps its existing default.
extension MoodMedicineActivityLook on MoodMedicineActivityColor {
  /// Background behind the activity's name, or null for grey.
  Color? background(BuildContext context) => switch (this) {
    MoodMedicineActivityColor.grey => null,
    MoodMedicineActivityColor.purple => context.colors.planWellnessContainer,
    MoodMedicineActivityColor.blue => context.colors.planProfessionalContainer,
    MoodMedicineActivityColor.green => context.colors.planSupportContainer,
    MoodMedicineActivityColor.orange => context.colors.planWarningContainer,
    MoodMedicineActivityColor.red => context.colors.planTriggerContainer,
  };

  /// Marker in the mood graph and its legend, or null for grey.
  Color? marker(BuildContext context) => switch (this) {
    MoodMedicineActivityColor.grey => null,
    MoodMedicineActivityColor.purple => context.colors.planWellness,
    MoodMedicineActivityColor.blue => context.colors.planProfessional,
    MoodMedicineActivityColor.green => context.colors.planSupport,
    MoodMedicineActivityColor.orange => context.colors.planWarning,
    MoodMedicineActivityColor.red => context.colors.planTrigger,
  };

  /// Localized color name.
  String label(AppLocalizations l10n) => switch (this) {
    MoodMedicineActivityColor.grey => l10n.moodMedicineColorGrey,
    MoodMedicineActivityColor.purple => l10n.moodMedicineColorPurple,
    MoodMedicineActivityColor.blue => l10n.moodMedicineColorBlue,
    MoodMedicineActivityColor.green => l10n.moodMedicineColorGreen,
    MoodMedicineActivityColor.orange => l10n.moodMedicineColorOrange,
    MoodMedicineActivityColor.red => l10n.moodMedicineColorRed,
  };
}
