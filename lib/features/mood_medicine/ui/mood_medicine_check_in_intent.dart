part of 'mood_medicine_view_model.dart';

/// A single immutable check-in save intent retained across an awaited retry.
///
/// The draft, identifier, UTC timestamp, and original local day are captured
/// once. Its pure mutation is then rebased on the latest persisted snapshot so
/// visibility and custom labels cannot become stale while a write is queued.
@immutable
final class _MoodMedicineCheckInIntent {
  _MoodMedicineCheckInIntent({
    required String id,
    required DateTime occurredAt,
    required MoodMedicineCheckInDraft draft,
    required this.isSelectableActivity,
  }) : id = id.trim(),
       occurredAtUtc = occurredAt.toUtc(),
       localDayKey = moodMedicineLocalDayKey(occurredAt),
       draft = MoodMedicineCheckInDraft(
         mood: draft.mood,
         emotionIds: draft.emotionIds,
         activityIds: draft.activityIds,
         note: draft.note,
       );

  final String id;
  final DateTime occurredAtUtc;
  final String localDayKey;
  final MoodMedicineCheckInDraft draft;
  final bool Function(MoodMedicineSnapshot snapshot, String activityId)
  isSelectableActivity;

  /// Applies this intent to the latest snapshot without mutating captured data.
  MoodMedicineSnapshot apply(MoodMedicineSnapshot currentSnapshot) {
    final MoodMedicineEntry intendedEntry = _entryFor(currentSnapshot);
    final MoodMedicineEntry? existingEntry = _entryWithId(currentSnapshot, id);
    if (existingEntry != null) {
      if (_entriesMatch(existingEntry, intendedEntry)) {
        return currentSnapshot;
      }
      throw const _MoodMedicineCheckInCollision();
    }
    return currentSnapshot.copyWith(
      entries: <MoodMedicineEntry>[...currentSnapshot.entries, intendedEntry],
    );
  }

  /// Whether a repository result contains this exact rebased check-in entry.
  bool isCommittedIn(MoodMedicineSnapshot snapshot) {
    final MoodMedicineEntry intendedEntry = _entryFor(snapshot);
    final MoodMedicineEntry? existingEntry = _entryWithId(snapshot, id);
    return existingEntry != null && _entriesMatch(existingEntry, intendedEntry);
  }

  MoodMedicineEntry _entryFor(MoodMedicineSnapshot snapshot) {
    final List<String> activityIds = draft.activityIds
        .where(
          (String activityId) => isSelectableActivity(snapshot, activityId),
        )
        .toList(growable: false);
    final Map<String, String> customActivityLabelSnapshots = <String, String>{
      for (final String activityId in activityIds)
        if (snapshot.customActivityForId(activityId)
            case final MoodMedicineCustomActivity activity)
          activityId: activity.label,
    };
    final List<String> listedEmotionIds = snapshot.listedEmotionIds;
    final List<String> emotionIds = draft.emotionIds
        .where(listedEmotionIds.contains)
        .toList(growable: false);
    return MoodMedicineEntry(
      id: id,
      occurredAtUtc: occurredAtUtc,
      localDayKey: localDayKey,
      mood: draft.mood,
      emotionIds: emotionIds,
      activityIds: activityIds,
      note: draft.note,
      customActivityLabelSnapshots: customActivityLabelSnapshots,
      customEmotionLabelSnapshots: <String, String>{
        for (final String emotionId in emotionIds)
          if (snapshot.customEmotionForId(emotionId)
              case final MoodMedicineCustomEmotion emotion)
            emotionId: emotion.label,
      },
    );
  }
}

MoodMedicineEntry? _entryWithId(MoodMedicineSnapshot snapshot, String id) {
  for (final MoodMedicineEntry entry in snapshot.entries) {
    if (entry.id == id) {
      return entry;
    }
  }
  return null;
}

bool _entriesMatch(MoodMedicineEntry first, MoodMedicineEntry second) {
  return first.id == second.id &&
      first.occurredAtUtc == second.occurredAtUtc &&
      first.localDayKey == second.localDayKey &&
      first.mood == second.mood &&
      listEquals(first.emotionIds, second.emotionIds) &&
      listEquals(first.activityIds, second.activityIds) &&
      first.note == second.note &&
      mapEquals(
        first.customActivityLabelSnapshots,
        second.customActivityLabelSnapshots,
      ) &&
      mapEquals(
        first.customEmotionLabelSnapshots,
        second.customEmotionLabelSnapshots,
      );
}

/// A generated check-in id already belongs to different persisted content.
final class _MoodMedicineCheckInCollision implements Exception {
  const _MoodMedicineCheckInCollision();
}

/// A repository claimed success without returning the intended check-in entry.
final class _MoodMedicineCheckInPostconditionFailure implements Exception {
  const _MoodMedicineCheckInPostconditionFailure();
}
