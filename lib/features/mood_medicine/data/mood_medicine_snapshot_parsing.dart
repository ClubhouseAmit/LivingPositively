part of 'mood_medicine_models.dart';

Map<String, Object?> _strictMap(
  Object? value,
  MoodMedicineSnapshotDecodeFailure failure,
) {
  if (value is! Map) {
    throw MoodMedicineSnapshotDecodeException(failure);
  }
  final Map<String, Object?> result = <String, Object?>{};
  value.forEach((Object? key, Object? nestedValue) {
    if (key is! String) {
      throw MoodMedicineSnapshotDecodeException(failure);
    }
    result[key] = nestedValue;
  });
  return result;
}

List<Object?> _strictList(
  Object? value,
  MoodMedicineSnapshotDecodeFailure failure,
) {
  if (value is! List) {
    throw MoodMedicineSnapshotDecodeException(failure);
  }
  return List<Object?>.unmodifiable(value);
}

Set<String> _parseHiddenDefaultActivityIds(List<Object?> values) {
  final Set<String> result = <String>{};
  for (final Object? value in values) {
    final String id = _strictNonEmptyString(
      value,
      MoodMedicineSnapshotDecodeFailure.malformedEnvelope,
    );
    if (!moodMedicineDefaultActivityIds.contains(id) || !result.add(id)) {
      throw const MoodMedicineSnapshotDecodeException(
        MoodMedicineSnapshotDecodeFailure.malformedEnvelope,
      );
    }
  }
  return result;
}

List<MoodMedicineCustomActivity> _parseCustomActivities(List<Object?> values) {
  final Set<String> ids = <String>{};
  final List<MoodMedicineCustomActivity> result =
      <MoodMedicineCustomActivity>[];
  for (final Object? value in values) {
    final Map<String, Object?> record = _strictMap(
      value,
      MoodMedicineSnapshotDecodeFailure.malformedRecord,
    );
    final String id = _strictNonEmptyString(
      record['id'],
      MoodMedicineSnapshotDecodeFailure.malformedRecord,
    );
    final String label = _strictNonEmptyString(
      record['label'],
      MoodMedicineSnapshotDecodeFailure.malformedRecord,
    );
    if (!ids.add(id)) {
      throw const MoodMedicineSnapshotDecodeException(
        MoodMedicineSnapshotDecodeFailure.malformedRecord,
      );
    }
    try {
      result.add(
        MoodMedicineCustomActivity(
          id: id,
          label: label,
          icon: _activityIcon(record['icon']),
          color: _activityColor(record['color']),
          isHidden: _optionalBool(record['hidden']),
        ),
      );
    } on ArgumentError catch (error) {
      throw MoodMedicineSnapshotDecodeException(
        MoodMedicineSnapshotDecodeFailure.malformedRecord,
        error,
      );
    }
  }
  return List<MoodMedicineCustomActivity>.unmodifiable(result);
}

List<MoodMedicineCustomEmotion> _parseCustomEmotions(Object? value) {
  const MoodMedicineSnapshotDecodeFailure failure =
      MoodMedicineSnapshotDecodeFailure.malformedRecord;
  if (value == null) {
    return const <MoodMedicineCustomEmotion>[];
  }
  // A duplicate id or a built-in id fails in the constructors, which the
  // caller reports as a malformed record.
  return _strictList(value, failure)
      .map((Object? item) {
        final Map<String, Object?> record = _strictMap(item, failure);
        return MoodMedicineCustomEmotion(
          id: _strictNonEmptyString(record['id'], failure),
          label: _strictNonEmptyString(record['label'], failure),
          isHidden: _optionalBool(record['hidden']),
        );
      })
      .toList(growable: false);
}

List<String> _optionalIdList(Object? value) => value == null
    ? const <String>[]
    : _strictIdList(value, MoodMedicineSnapshotDecodeFailure.malformedEnvelope);

bool _optionalBool(Object? value) => switch (value) {
  null => false,
  final bool value => value,
  _ => throw const MoodMedicineSnapshotDecodeException(
    MoodMedicineSnapshotDecodeFailure.malformedRecord,
  ),
};

List<MoodMedicineEntry> _parseEntries(
  List<Object?> values, {
  required Set<String> activeCustomIds,
}) {
  final Set<String> ids = <String>{};
  final List<MoodMedicineEntry> result = <MoodMedicineEntry>[];
  for (final Object? value in values) {
    final MoodMedicineEntry entry = _parseEntry(value);
    if (!ids.add(entry.id) ||
        !_hasValidActivityReferences(entry, activeCustomIds)) {
      throw const MoodMedicineSnapshotDecodeException(
        MoodMedicineSnapshotDecodeFailure.malformedRecord,
      );
    }
    result.add(entry);
  }
  return List<MoodMedicineEntry>.unmodifiable(result);
}

MoodMedicineEntry _parseEntry(Object? value) {
  const MoodMedicineSnapshotDecodeFailure failure =
      MoodMedicineSnapshotDecodeFailure.malformedRecord;
  final Map<String, Object?> record = _strictMap(value, failure);
  final DateTime? occurredAt = DateTime.tryParse(
    _strictNonEmptyString(record['occurredAtUtc'], failure),
  );
  final int? mood = _validMood(record['mood']);
  final Object? note = record['note'];
  if (occurredAt == null ||
      !occurredAt.isUtc ||
      mood == null ||
      (note != null && (note is! String || note.trim().isEmpty))) {
    throw const MoodMedicineSnapshotDecodeException(failure);
  }
  try {
    return MoodMedicineEntry(
      id: _strictNonEmptyString(record['id'], failure),
      occurredAtUtc: occurredAt,
      // The constructor rejects a day that is not a real calendar day.
      localDayKey: _strictNonEmptyString(record['localDayKey'], failure),
      mood: mood,
      emotionIds: _strictIdList(record['emotionIds'], failure),
      activityIds: _strictIdList(record['activityIds'], failure),
      note: note as String?,
      customActivityLabelSnapshots: _strictLabelSnapshots(
        record['customActivityLabelSnapshots'],
      ),
      customEmotionLabelSnapshots: _strictLabelSnapshots(
        record['customEmotionLabelSnapshots'],
      ),
    );
  } on ArgumentError catch (error) {
    throw MoodMedicineSnapshotDecodeException(failure, error);
  }
}

bool _hasValidActivityReferences(
  MoodMedicineEntry entry,
  Set<String> activeCustomIds,
) {
  final Map<String, String> snapshots = entry.customActivityLabelSnapshots;
  return snapshots.keys.every(
        (String id) =>
            !moodMedicineDefaultActivityIds.contains(id) &&
            entry.activityIds.contains(id),
      ) &&
      entry.activityIds.every(
        (String id) =>
            moodMedicineDefaultActivityIds.contains(id) ||
            activeCustomIds.contains(id) ||
            snapshots.containsKey(id),
      );
}

String _strictNonEmptyString(
  Object? value,
  MoodMedicineSnapshotDecodeFailure failure,
) {
  if (value is! String || value.trim().isEmpty) {
    throw MoodMedicineSnapshotDecodeException(failure);
  }
  return value.trim();
}

List<String> _strictIdList(
  Object? value,
  MoodMedicineSnapshotDecodeFailure failure,
) {
  final List<Object?> values = _strictList(value, failure);
  final Set<String> ids = <String>{};
  for (final Object? nested in values) {
    final String id = _strictNonEmptyString(nested, failure);
    if (!ids.add(id)) {
      throw MoodMedicineSnapshotDecodeException(failure);
    }
  }
  return List<String>.unmodifiable(ids);
}

Map<String, String> _strictLabelSnapshots(Object? value) {
  if (value == null) {
    return const <String, String>{};
  }
  final Map<String, Object?> raw = _strictMap(
    value,
    MoodMedicineSnapshotDecodeFailure.malformedRecord,
  );
  final Map<String, String> result = <String, String>{};
  for (final MapEntry<String, Object?> entry in raw.entries) {
    final String id = _strictNonEmptyString(
      entry.key,
      MoodMedicineSnapshotDecodeFailure.malformedRecord,
    );
    final String label = _strictNonEmptyString(
      entry.value,
      MoodMedicineSnapshotDecodeFailure.malformedRecord,
    );
    if (result.containsKey(id)) {
      throw const MoodMedicineSnapshotDecodeException(
        MoodMedicineSnapshotDecodeFailure.malformedRecord,
      );
    }
    result[id] = label;
  }
  return Map<String, String>.unmodifiable(result);
}

List<String> _normalizeIds(Iterable<String> values) {
  final Set<String> unique = <String>{};
  for (final String value in values) {
    final String normalized = value.trim();
    if (normalized.isNotEmpty) {
      unique.add(normalized);
    }
  }
  return unique.toList(growable: false);
}

String _trimmedString(Object? value) => value is String ? value.trim() : '';

String? _optionalTrimmedString(String? value) {
  final String normalized = value?.trim() ?? '';
  return normalized.isEmpty ? null : normalized;
}

int? _validMood(Object? value) {
  final int? parsed = switch (value) {
    int number => number,
    num number when number == number.roundToDouble() => number.toInt(),
    _ => null,
  };
  return parsed != null && parsed >= 1 && parsed <= 5 ? parsed : null;
}

List<String> _stringList(Object? value) {
  if (value is! Iterable) {
    return const <String>[];
  }
  return _normalizeIds(value.whereType<String>());
}

Map<String, String> _stringMap(Object? value) {
  if (value is! Map) {
    return const <String, String>{};
  }
  final Map<String, String> result = <String, String>{};
  value.forEach((Object? key, Object? label) {
    final String normalizedKey = _trimmedString(key);
    final String normalizedLabel = _trimmedString(label);
    if (normalizedKey.isNotEmpty && normalizedLabel.isNotEmpty) {
      result[normalizedKey] = normalizedLabel;
    }
  });
  return result;
}

Map<String, String> _normalizeLabelSnapshots(Map<String, String> snapshots) =>
    _stringMap(snapshots);
