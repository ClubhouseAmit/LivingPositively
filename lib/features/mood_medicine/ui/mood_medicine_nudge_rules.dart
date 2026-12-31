import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_nudge_models.dart';

/// Decides which nudge a saved check-in calls for.
///
/// Every threshold here needs a mental-health professional's sign-off before
/// release (#474), so keep them named and in this file.
abstract final class MoodMedicineNudgeRules {
  static const int _lowestOkayMood = 3;
  static const int _recentCheckIns = 3;
  static const int _maxLowRunGapDays = 7;
  static const int _prolongedLowDays = 14;
  static const int _recentLowIntervalDays = 7;
  static const int _prolongedLowIntervalDays = 14;

  /// The nudge whose rule [entries] meet, whether or not it is due.
  ///
  /// The last of [entries] is the check-in just saved, because new ones are
  /// always appended. Any dated after it came from a wrong device clock.
  ///
  /// A prolonged low period always wins, so the lighter card can't replace it
  /// while it waits out its own interval.
  static MoodMedicineNudge? ruleMet(Iterable<MoodMedicineEntry> entries) {
    if (entries.isEmpty) {
      return null;
    }
    final DateTime savedAt = entries.last.occurredAtUtc;
    final List<MoodMedicineEntry> ordered = _chronological(
      entries.where(
        (MoodMedicineEntry entry) => !entry.occurredAtUtc.isAfter(savedAt),
      ),
    );
    if (_isProlongedLow(ordered)) {
      return MoodMedicineNudge.prolongedLow;
    }
    return _isRecentLow(ordered) ? MoodMedicineNudge.recentLow : null;
  }

  /// Whether [nudge] may be shown on [today], given when each was last shown.
  static bool isDue(
    MoodMedicineNudge nudge,
    MoodMedicineNudgeDays shown,
    String today,
  ) => switch (nudge) {
    MoodMedicineNudge.prolongedLow => _hasPassed(
      shown.shownOn(MoodMedicineNudge.prolongedLow),
      today,
      _prolongedLowIntervalDays,
    ),
    // Either card counts, so a person never gets the lighter one straight
    // after the more serious one.
    MoodMedicineNudge.recentLow => MoodMedicineNudge.values.every(
      (MoodMedicineNudge other) =>
          _hasPassed(shown.shownOn(other), today, _recentLowIntervalDays),
    ),
  };

  /// Whole calendar days from [from] to [to], unaffected by clock changes.
  static int daysBetween(String from, String to) => DateTime.parse(
    '${to}T00:00:00Z',
  ).difference(DateTime.parse('${from}T00:00:00Z')).inDays;

  static bool _hasPassed(String? shownDay, String today, int intervalDays) {
    if (shownDay == null) {
      return true;
    }
    final int days = daysBetween(shownDay, today);
    // Travelling west can put the shown day one day ahead. Further ahead means
    // the device clock was wrong, and must not silence the card for years.
    return days >= intervalDays || days < -1;
  }

  static bool _isRecentLow(List<MoodMedicineEntry> ordered) {
    if (ordered.length < _recentCheckIns) {
      return false;
    }
    final List<MoodMedicineEntry> recent = ordered.sublist(
      ordered.length - _recentCheckIns,
    );
    final int days = recent
        .map((MoodMedicineEntry entry) => entry.localDayKey)
        .toSet()
        .length;
    if (days < 2) {
      return false;
    }
    var falling = true;
    for (var index = 1; index < recent.length; index++) {
      falling = falling && recent[index].mood < recent[index - 1].mood;
    }
    return falling || recent.every(_isLow);
  }

  static bool _isProlongedLow(List<MoodMedicineEntry> ordered) {
    final String lastDay = ordered.last.localDayKey;
    var firstDay = lastDay;
    for (final MoodMedicineEntry entry in ordered.reversed) {
      if (!_isLow(entry) ||
          daysBetween(entry.localDayKey, firstDay) > _maxLowRunGapDays) {
        break;
      }
      firstDay = entry.localDayKey;
    }
    return daysBetween(firstDay, lastDay) > _prolongedLowDays;
  }

  static bool _isLow(MoodMedicineEntry entry) => entry.mood < _lowestOkayMood;

  /// Saved order breaks ties, because List.sort alone isn't stable.
  static List<MoodMedicineEntry> _chronological(
    Iterable<MoodMedicineEntry> entries,
  ) {
    final List<(int, MoodMedicineEntry)> indexed = entries.indexed.toList()
      ..sort(((int, MoodMedicineEntry) a, (int, MoodMedicineEntry) b) {
        final int byTime = a.$2.occurredAtUtc.compareTo(b.$2.occurredAtUtc);
        return byTime != 0 ? byTime : a.$1.compareTo(b.$1);
      });
    return <MoodMedicineEntry>[
      for (final (int _, MoodMedicineEntry entry) in indexed) entry,
    ];
  }
}
