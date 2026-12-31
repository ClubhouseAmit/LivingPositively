import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_insights.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_nudge_rules.dart';

/// What a person's whole history says about their better days.
///
/// The exported report has its own comparison, over the selected period. Don't
/// merge the two: their thresholds and ranges differ on purpose (#473, #474).
final class MoodMedicinePersonalInsights {
  const MoodMedicinePersonalInsights._({
    required this.hasEnoughData,
    required this.activityLabels,
  });

  /// Compares days with and without each activity across all check-ins.
  ///
  /// [defaultLabels] names the built-in activities in the current language.
  factory MoodMedicinePersonalInsights.from(
    MoodMedicineSnapshot snapshot, {
    required Map<String, String> defaultLabels,
  }) {
    final List<MoodMedicineDailySummary> days =
        MoodMedicineInsights.dailySummaries(snapshot.entries);
    final List<MoodMedicineAssociation> comparisons = days.length < _minimumDays
        ? const <MoodMedicineAssociation>[]
        : MoodMedicineInsights.associations(days);
    final List<MoodMedicineAssociation> better = comparisons
        .where(
          (MoodMedicineAssociation item) =>
              item.averageMoodDifference >= _minimumDifference - _rounding,
        )
        .toList(growable: false);
    return MoodMedicinePersonalInsights._(
      hasEnoughData: comparisons.isNotEmpty,
      activityLabels: List<String>.unmodifiable(
        better
            .map(
              (MoodMedicineAssociation item) =>
                  _labelFor(snapshot, item.activityId, defaultLabels),
            )
            .nonNulls
            // A deleted and re-created activity has two IDs and one name.
            .toSet()
            .take(_maximumInsights),
      ),
    );
  }

  static const int _minimumDays = 14;
  static const double _minimumDifference = 0.5;
  static const int _maximumInsights = 3;

  /// Averages are floating point, so an exact 0.5 can come out a hair under.
  static const double _rounding = 1e-9;

  /// Whether there were enough days to compare at least one activity.
  final bool hasEnoughData;

  /// Activities that go with clearly better days, largest difference first.
  final List<String> activityLabels;

  /// The latest name saved with a check-in, so a deleted activity keeps its
  /// name. Null, never the internal ID, if no name is known.
  static String? _labelFor(
    MoodMedicineSnapshot snapshot,
    String activityId,
    Map<String, String> defaultLabels,
  ) {
    MoodMedicineEntry? latest;
    for (final MoodMedicineEntry entry in snapshot.entries) {
      if (entry.customActivityLabelSnapshots.containsKey(activityId) &&
          (latest == null ||
              entry.occurredAtUtc.isAfter(latest.occurredAtUtc))) {
        latest = entry;
      }
    }
    return latest?.customActivityLabelSnapshots[activityId] ??
        snapshot.customActivityForId(activityId)?.label ??
        defaultLabels[activityId];
  }
}

/// The first activity in [orderedActivityIds] that is visible and wasn't
/// logged in the 30 days up to [today], or null if there is none.
String? moodMedicineActivityToTry(
  MoodMedicineSnapshot snapshot, {
  required Iterable<String> orderedActivityIds,
  required String today,
}) {
  const int recentDays = 30;
  final Set<String> unavailable = <String>{
    ...snapshot.hiddenDefaultActivityIds,
    for (final MoodMedicineEntry entry in snapshot.entries)
      if (MoodMedicineNudgeRules.daysBetween(entry.localDayKey, today) <
          recentDays)
        ...entry.activityIds,
  };
  return orderedActivityIds
      .where((String id) => !unavailable.contains(id))
      .firstOrNull;
}
