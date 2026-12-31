import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/l10n/app_localizations.dart';

/// Why a personal emotion's name can't be saved.
enum MoodMedicineEmotionNameError { empty, duplicate }

/// Localized names and naming rules of the emotions in a check-in.
final class MoodMedicineEmotions {
  MoodMedicineEmotions._();

  /// Longest personal emotion name, in visible characters.
  static const int maxNameLength = 20;

  /// Names of the default and additional emotions by stable id.
  static Map<String, String> labels(AppLocalizations l10n) => <String, String>{
    'calm': l10n.moodMedicineEmotionCalm,
    'sad': l10n.moodMedicineEmotionSad,
    'anxious': l10n.moodMedicineEmotionAnxious,
    'irritated': l10n.moodMedicineEmotionIrritated,
    'tired': l10n.moodMedicineEmotionTired,
    'grateful': l10n.moodMedicineEmotionGrateful,
    'hopeful': l10n.moodMedicineEmotionHopeful,
    'overwhelmed': l10n.moodMedicineEmotionOverwhelmed,
    'lonely': l10n.moodMedicineEmotionLonely,
    'energized': l10n.moodMedicineEmotionEnergized,
    'joyful': l10n.moodMedicineEmotionJoyful,
    'content': l10n.moodMedicineEmotionContent,
    'proud': l10n.moodMedicineEmotionProud,
    'loved': l10n.moodMedicineEmotionLoved,
    'connected': l10n.moodMedicineEmotionConnected,
    'excited': l10n.moodMedicineEmotionExcited,
    'motivated': l10n.moodMedicineEmotionMotivated,
    'relieved': l10n.moodMedicineEmotionRelieved,
    'peaceful': l10n.moodMedicineEmotionPeaceful,
    'curious': l10n.moodMedicineEmotionCurious,
    'inspired': l10n.moodMedicineEmotionInspired,
    'confident': l10n.moodMedicineEmotionConfident,
    'angry': l10n.moodMedicineEmotionAngry,
    'frustrated': l10n.moodMedicineEmotionFrustrated,
    'stressed': l10n.moodMedicineEmotionStressed,
    'disappointed': l10n.moodMedicineEmotionDisappointed,
    'hurt': l10n.moodMedicineEmotionHurt,
    'insecure': l10n.moodMedicineEmotionInsecure,
    'confused': l10n.moodMedicineEmotionConfused,
    'fearful': l10n.moodMedicineEmotionFearful,
    'bored': l10n.moodMedicineEmotionBored,
    'empty': l10n.moodMedicineEmotionEmpty,
    'restless': l10n.moodMedicineEmotionRestless,
    'guilt': l10n.moodMedicineEmotionGuilt,
  };

  /// Name of any emotion in [snapshot], built-in or personal.
  static String labelFor(
    AppLocalizations l10n,
    MoodMedicineSnapshot snapshot,
    String id,
  ) => labels(l10n)[id] ?? snapshot.customEmotionForId(id)?.label ?? id;

  /// Checks [name] against every emotion in the current language, listed or
  /// not. [renamedId] is the emotion being renamed, which can keep its name.
  static MoodMedicineEmotionNameError? validateName(
    String name, {
    required AppLocalizations l10n,
    required MoodMedicineSnapshot snapshot,
    String? renamedId,
  }) {
    final String normalized = name.trim().toLowerCase();
    if (normalized.isEmpty) {
      return MoodMedicineEmotionNameError.empty;
    }
    final Iterable<String> taken = <String>[
      ...labels(l10n).values,
      for (final MoodMedicineCustomEmotion emotion in snapshot.customEmotions)
        if (emotion.id != renamedId) emotion.label,
    ];
    return taken.any((String label) => label.toLowerCase() == normalized)
        ? MoodMedicineEmotionNameError.duplicate
        : null;
  }
}
