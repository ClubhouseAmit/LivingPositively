import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';

/// A synthetic noon check-in on [day], such as `2026-12-01`.
///
/// [order] separates check-ins on the same day.
MoodMedicineEntry entryOn(
  String day,
  int mood, {
  Iterable<String> activityIds = const <String>[],
  Map<String, String> customLabels = const <String, String>{},
  int order = 0,
}) => MoodMedicineEntry(
  id: '$day-$mood-$order',
  occurredAtUtc: DateTime.parse(
    '${day}T12:00:00',
  ).add(Duration(minutes: order)).toUtc(),
  localDayKey: day,
  mood: mood,
  activityIds: activityIds,
  customActivityLabelSnapshots: customLabels,
);

/// [count] days in a row from [firstDay], each with one check-in.
List<MoodMedicineEntry> dailyEntries(
  String firstDay,
  int count,
  int mood, {
  Iterable<String> activityIds = const <String>[],
  Map<String, String> customLabels = const <String, String>{},
}) {
  final DateTime first = DateTime.parse(firstDay);
  return <MoodMedicineEntry>[
    for (var index = 0; index < count; index++)
      entryOn(
        moodMedicineLocalDayKey(
          DateTime(first.year, first.month, first.day + index),
        ),
        mood,
        activityIds: activityIds,
        customLabels: customLabels,
      ),
  ];
}
