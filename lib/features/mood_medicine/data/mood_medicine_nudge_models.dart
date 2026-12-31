import 'dart:convert';

import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';

/// The gentle Personal Medicine cards shown after a saved check-in.
enum MoodMedicineNudge {
  /// The last few check-ins were low or falling.
  recentLow,

  /// Low check-ins continued for more than two weeks.
  prolongedLow,
}

/// The local calendar day on which each nudge was last shown.
///
/// These days reveal that someone had a low period. They stay on the device
/// and must never reach a log, an event, or a report.
final class MoodMedicineNudgeDays {
  /// Creates an immutable copy of [shownDays].
  MoodMedicineNudgeDays(Map<MoodMedicineNudge, String> shownDays)
    : _shownDays = Map<MoodMedicineNudge, String>.unmodifiable(shownDays);

  /// Decodes stored text. Anything unreadable counts as never shown: losing a
  /// date can only repeat a card early, never block the check-ins.
  factory MoodMedicineNudgeDays.decode(String raw) {
    Object? decoded;
    try {
      decoded = jsonDecode(raw);
    } on FormatException {
      decoded = null;
    }
    final Map<Object?, Object?> values = decoded is Map
        ? decoded
        : const <Object?, Object?>{};
    return MoodMedicineNudgeDays(<MoodMedicineNudge, String>{
      for (final MoodMedicineNudge nudge in MoodMedicineNudge.values)
        if (values[nudge.name] case final String day
            when isMoodMedicineLocalDayKey(day))
          nudge: day,
    });
  }

  final Map<MoodMedicineNudge, String> _shownDays;

  /// The day [nudge] was last shown, or null if it never was.
  String? shownOn(MoodMedicineNudge nudge) => _shownDays[nudge];

  /// Returns a copy in which [nudge] was last shown on [dayKey].
  MoodMedicineNudgeDays withShown(MoodMedicineNudge nudge, String dayKey) =>
      MoodMedicineNudgeDays(<MoodMedicineNudge, String>{
        ..._shownDays,
        nudge: dayKey,
      });

  /// Encodes the days for device-local storage.
  String encode() => jsonEncode(<String, String>{
    for (final MapEntry<MoodMedicineNudge, String> entry in _shownDays.entries)
      entry.key.name: entry.value,
  });
}
