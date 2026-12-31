import 'dart:collection';
import 'dart:convert';

part 'mood_medicine_personal_models.dart';
part 'mood_medicine_snapshot_parsing.dart';

/// The only persisted schema supported by the Mood Medicine feature.
const int moodMedicineSnapshotVersion = 1;

/// Stable, non-localized identifiers for the eight built-in activities.
///
/// Labels and explanatory content intentionally live in the presentation layer.
const Set<String> moodMedicineDefaultActivityIds = <String>{
  'physical_activity',
  'restorative_sleep',
  'nourishing_meal',
  'social_connection',
  'daylight_nature',
  'music',
  'laughter',
  'acts_of_kindness',
};

/// Explains why a persisted Mood Medicine snapshot cannot be recovered safely.
enum MoodMedicineSnapshotDecodeFailure {
  /// The root JSON value or an expected envelope field has the wrong shape.
  malformedEnvelope,

  /// The stored payload names a schema version this build does not support.
  unsupportedVersion,

  /// A custom activity or check-in record is invalid or internally inconsistent.
  malformedRecord,
}

/// Thrown when [MoodMedicineSnapshot.decode] rejects untrusted local data.
///
/// Callers should preserve the original stored value and ask the person to
/// explicitly discard it rather than replacing it with an empty snapshot.
final class MoodMedicineSnapshotDecodeException implements Exception {
  /// Creates a strict decoding failure with its category and optional cause.
  const MoodMedicineSnapshotDecodeException(this.failure, [this.cause]);

  /// The category the recovery UI can present without inspecting raw JSON.
  final MoodMedicineSnapshotDecodeFailure failure;

  /// The underlying parser error when one is available.
  final Object? cause;

  @override
  String toString() => 'MoodMedicineSnapshotDecodeException($failure)';
}

/// Formats a [DateTime] as the feature's local calendar-day key.
String moodMedicineLocalDayKey(DateTime value) {
  final DateTime local = value.toLocal();
  return '${local.year.toString().padLeft(4, '0')}-'
      '${local.month.toString().padLeft(2, '0')}-'
      '${local.day.toString().padLeft(2, '0')}';
}

/// An immutable check-in draft retained after a persistence failure.
final class MoodMedicineCheckInDraft {
  /// Creates a normalized, immutable check-in draft.
  MoodMedicineCheckInDraft({
    required this.mood,
    Iterable<String> emotionIds = const <String>[],
    Iterable<String> activityIds = const <String>[],
    String? note,
  }) : emotionIds = List<String>.unmodifiable(_normalizeIds(emotionIds)),
       activityIds = List<String>.unmodifiable(_normalizeIds(activityIds)),
       note = _optionalTrimmedString(note);

  /// Selected mood value, validated by the view model before saving.
  final int mood;

  /// Selected nonlocalized emotion identifiers.
  final List<String> emotionIds;

  /// Selected default or active custom activity identifiers.
  final List<String> activityIds;

  /// Optional private journal text.
  final String? note;
}

/// One timestamped, local-day-aware mood check-in.
final class MoodMedicineEntry {
  /// Creates an immutable check-in entry.
  MoodMedicineEntry({
    required String id,
    required DateTime occurredAtUtc,
    required String localDayKey,
    required this.mood,
    Iterable<String> emotionIds = const <String>[],
    Iterable<String> activityIds = const <String>[],
    String? note,
    Map<String, String> customActivityLabelSnapshots = const <String, String>{},
    Map<String, String> customEmotionLabelSnapshots = const <String, String>{},
  }) : id = id.trim(),
       occurredAtUtc = occurredAtUtc.toUtc(),
       localDayKey = localDayKey.trim(),
       emotionIds = List<String>.unmodifiable(_normalizeIds(emotionIds)),
       activityIds = List<String>.unmodifiable(_normalizeIds(activityIds)),
       note = _optionalTrimmedString(note),
       customActivityLabelSnapshots = UnmodifiableMapView<String, String>(
         _normalizeLabelSnapshots(customActivityLabelSnapshots),
       ),
       customEmotionLabelSnapshots = UnmodifiableMapView<String, String>(
         _normalizeLabelSnapshots(customEmotionLabelSnapshots),
       ) {
    if (this.id.isEmpty ||
        !isMoodMedicineLocalDayKey(this.localDayKey) ||
        mood < 1 ||
        mood > 5) {
      throw ArgumentError('Mood entries need valid ids, days, and moods.');
    }
  }

  /// Stable entry identifier.
  final String id;

  /// UTC timestamp recorded when the person completed this check-in.
  final DateTime occurredAtUtc;

  /// Local calendar day captured at check-in time.
  final String localDayKey;

  /// Mood from one through five.
  final int mood;

  /// Selected nonlocalized emotion identifiers.
  final List<String> emotionIds;

  /// Selected default, active custom, or historically labelled custom ids.
  final List<String> activityIds;

  /// Optional private journal text.
  final String? note;

  /// Last-known labels for custom activities on this particular entry.
  ///
  /// They deliberately remain unchanged when an activity is edited or deleted.
  final Map<String, String> customActivityLabelSnapshots;

  /// Names the personal emotions had when this entry was saved.
  ///
  /// No screen shows them yet. They are kept so one can, after a rename or
  /// delete.
  final Map<String, String> customEmotionLabelSnapshots;

  /// Encodes this entry for the feature-local snapshot.
  Map<String, Object?> toJson() => <String, Object?>{
    'id': id,
    'occurredAtUtc': occurredAtUtc.toUtc().toIso8601String(),
    'localDayKey': localDayKey,
    'mood': mood,
    'emotionIds': emotionIds,
    'activityIds': activityIds,
    if (note != null) 'note': note,
    if (customActivityLabelSnapshots.isNotEmpty)
      'customActivityLabelSnapshots': customActivityLabelSnapshots,
    if (customEmotionLabelSnapshots.isNotEmpty)
      'customEmotionLabelSnapshots': customEmotionLabelSnapshots,
  };

  /// Best-effort legacy parser retained for non-storage callers.
  ///
  /// Snapshot storage uses [MoodMedicineSnapshot.decode], which rejects an
  /// invalid record rather than dropping it.
  static MoodMedicineEntry? fromJson(Object? value) {
    if (value is! Map) {
      return null;
    }
    final String id = _trimmedString(value['id']);
    final DateTime? occurredAt = DateTime.tryParse(
      _trimmedString(value['occurredAtUtc']),
    );
    final String localDayKey = _trimmedString(value['localDayKey']);
    final int? mood = _validMood(value['mood']);
    if (id.isEmpty ||
        occurredAt == null ||
        !isMoodMedicineLocalDayKey(localDayKey) ||
        mood == null) {
      return null;
    }
    try {
      return MoodMedicineEntry(
        id: id,
        occurredAtUtc: occurredAt,
        localDayKey: localDayKey,
        mood: mood,
        emotionIds: _stringList(value['emotionIds']),
        activityIds: _stringList(value['activityIds']),
        note: value['note'] is String ? value['note'] as String : null,
        customActivityLabelSnapshots: _stringMap(
          value['customActivityLabelSnapshots'],
        ),
        customEmotionLabelSnapshots: _stringMap(
          value['customEmotionLabelSnapshots'],
        ),
      );
    } on ArgumentError {
      return null;
    }
  }
}

/// The atomic, versioned feature-local data snapshot.
final class MoodMedicineSnapshot {
  /// Creates a valid version-one Mood Medicine snapshot.
  MoodMedicineSnapshot({
    this.version = moodMedicineSnapshotVersion,
    Iterable<String> hiddenDefaultActivityIds = const <String>[],
    Iterable<MoodMedicineCustomActivity> customActivities =
        const <MoodMedicineCustomActivity>[],
    Iterable<MoodMedicineEntry> entries = const <MoodMedicineEntry>[],
    Iterable<String> hiddenEmotionIds = const <String>[],
    Iterable<String> addedEmotionIds = const <String>[],
    Iterable<MoodMedicineCustomEmotion> customEmotions =
        const <MoodMedicineCustomEmotion>[],
  }) : hiddenDefaultActivityIds = Set<String>.unmodifiable(
         _normalizeIds(
           hiddenDefaultActivityIds.where(
             moodMedicineDefaultActivityIds.contains,
           ),
         ),
       ),
       customActivities = List<MoodMedicineCustomActivity>.unmodifiable(
         customActivities,
       ),
       entries = List<MoodMedicineEntry>.unmodifiable(entries),
       hiddenEmotionIds = Set<String>.unmodifiable(
         hiddenEmotionIds.where(moodMedicineDefaultEmotionIds.contains),
       ),
       addedEmotionIds = Set<String>.unmodifiable(
         addedEmotionIds.where(moodMedicineAdditionalEmotionIds.contains),
       ),
       customEmotions = List<MoodMedicineCustomEmotion>.unmodifiable(
         customEmotions,
       ) {
    if (version != moodMedicineSnapshotVersion) {
      throw ArgumentError.value(
        version,
        'version',
        'Only schema v$moodMedicineSnapshotVersion is supported.',
      );
    }
    _validateEntryActivityReferences();
  }

  /// Creates the feature's canonical empty v1 snapshot.
  const MoodMedicineSnapshot.empty()
    : version = moodMedicineSnapshotVersion,
      hiddenDefaultActivityIds = const <String>{},
      customActivities = const <MoodMedicineCustomActivity>[],
      entries = const <MoodMedicineEntry>[],
      hiddenEmotionIds = const <String>{},
      addedEmotionIds = const <String>{},
      customEmotions = const <MoodMedicineCustomEmotion>[];

  /// Persisted schema version.
  final int version;

  /// Built-in activity ids intentionally hidden from future check-ins.
  final Set<String> hiddenDefaultActivityIds;

  /// User-created activities, including hidden ones.
  final List<MoodMedicineCustomActivity> customActivities;

  /// Immutable history of saved check-ins.
  final List<MoodMedicineEntry> entries;

  /// Default emotions the person removed from their list.
  final Set<String> hiddenEmotionIds;

  /// Additional emotions the person added to their list.
  final Set<String> addedEmotionIds;

  /// User-created emotions, oldest first, including hidden ones.
  final List<MoodMedicineCustomEmotion> customEmotions;

  /// Emotion ids offered in a check-in, in display order.
  List<String> get listedEmotionIds => <String>[
    ...moodMedicineDefaultEmotionIds.where(
      (String id) => !hiddenEmotionIds.contains(id),
    ),
    ...moodMedicineAdditionalEmotionIds.where(addedEmotionIds.contains),
    for (final MoodMedicineCustomEmotion emotion in customEmotions)
      if (!emotion.isHidden) emotion.id,
  ];

  /// Returns the personal emotion with [id], if it exists.
  MoodMedicineCustomEmotion? customEmotionForId(String id) {
    for (final MoodMedicineCustomEmotion emotion in customEmotions) {
      if (emotion.id == id) {
        return emotion;
      }
    }
    return null;
  }

  /// Returns the custom activity with [id], hidden or not, if it exists.
  MoodMedicineCustomActivity? customActivityForId(String id) {
    for (final MoodMedicineCustomActivity activity in customActivities) {
      if (activity.id == id) {
        return activity;
      }
    }
    return null;
  }

  /// Returns a v1 snapshot with the supplied fields replaced.
  MoodMedicineSnapshot copyWith({
    Iterable<String>? hiddenDefaultActivityIds,
    Iterable<MoodMedicineCustomActivity>? customActivities,
    Iterable<MoodMedicineEntry>? entries,
    Iterable<String>? hiddenEmotionIds,
    Iterable<String>? addedEmotionIds,
    Iterable<MoodMedicineCustomEmotion>? customEmotions,
  }) => MoodMedicineSnapshot(
    version: version,
    hiddenDefaultActivityIds:
        hiddenDefaultActivityIds ?? this.hiddenDefaultActivityIds,
    customActivities: customActivities ?? this.customActivities,
    entries: entries ?? this.entries,
    hiddenEmotionIds: hiddenEmotionIds ?? this.hiddenEmotionIds,
    addedEmotionIds: addedEmotionIds ?? this.addedEmotionIds,
    customEmotions: customEmotions ?? this.customEmotions,
  );

  /// Encodes the v1 snapshot envelope without changing its version.
  Map<String, Object> toJson() => <String, Object>{
    'version': version,
    'hiddenDefaultActivityIds': hiddenDefaultActivityIds.toList(
      growable: false,
    ),
    'customActivities': customActivities
        .map((MoodMedicineCustomActivity activity) => activity.toJson())
        .toList(growable: false),
    'entries': entries
        .map((MoodMedicineEntry entry) => entry.toJson())
        .toList(growable: false),
    // Optional v1 fields: left out when unused, read as empty when missing.
    if (hiddenEmotionIds.isNotEmpty)
      'hiddenEmotionIds': hiddenEmotionIds.toList(growable: false),
    if (addedEmotionIds.isNotEmpty)
      'addedEmotionIds': addedEmotionIds.toList(growable: false),
    if (customEmotions.isNotEmpty)
      'customEmotions': customEmotions
          .map((MoodMedicineCustomEmotion emotion) => emotion.toJson())
          .toList(growable: false),
  };

  /// Serializes this atomic snapshot for feature-local persistence.
  String encode() => jsonEncode(toJson());

  /// Strictly decodes a v1 snapshot from untrusted local storage.
  ///
  /// Empty strings are not accepted here because the repository distinguishes
  /// a missing value from corrupt data before calling this method. Every
  /// envelope field and nested record must be well formed; no data is silently
  /// dropped or converted to an empty history.
  static MoodMedicineSnapshot decode(String raw) {
    late final Object? decoded;
    try {
      decoded = jsonDecode(raw);
    } on FormatException catch (error) {
      throw MoodMedicineSnapshotDecodeException(
        MoodMedicineSnapshotDecodeFailure.malformedEnvelope,
        error,
      );
    }

    final Map<String, Object?> envelope = _strictMap(
      decoded,
      MoodMedicineSnapshotDecodeFailure.malformedEnvelope,
    );
    final Object? version = envelope['version'];
    if (version is! int) {
      throw const MoodMedicineSnapshotDecodeException(
        MoodMedicineSnapshotDecodeFailure.malformedEnvelope,
      );
    }
    if (version != moodMedicineSnapshotVersion) {
      throw const MoodMedicineSnapshotDecodeException(
        MoodMedicineSnapshotDecodeFailure.unsupportedVersion,
      );
    }

    final List<Object?> hiddenDefaultActivityIds = _strictList(
      envelope['hiddenDefaultActivityIds'],
      MoodMedicineSnapshotDecodeFailure.malformedEnvelope,
    );
    final List<Object?> customActivities = _strictList(
      envelope['customActivities'],
      MoodMedicineSnapshotDecodeFailure.malformedEnvelope,
    );
    final List<Object?> entries = _strictList(
      envelope['entries'],
      MoodMedicineSnapshotDecodeFailure.malformedEnvelope,
    );

    final Set<String> parsedHidden = _parseHiddenDefaultActivityIds(
      hiddenDefaultActivityIds,
    );
    final List<MoodMedicineCustomActivity> parsedCustomActivities =
        _parseCustomActivities(customActivities);
    final Set<String> activeCustomIds = parsedCustomActivities
        .map((MoodMedicineCustomActivity activity) => activity.id)
        .toSet();
    final List<MoodMedicineEntry> parsedEntries = _parseEntries(
      entries,
      activeCustomIds: activeCustomIds,
    );

    try {
      return MoodMedicineSnapshot(
        version: version,
        hiddenDefaultActivityIds: parsedHidden,
        customActivities: parsedCustomActivities,
        entries: parsedEntries,
        hiddenEmotionIds: _optionalIdList(envelope['hiddenEmotionIds']),
        addedEmotionIds: _optionalIdList(envelope['addedEmotionIds']),
        customEmotions: _parseCustomEmotions(envelope['customEmotions']),
      );
    } on ArgumentError catch (error) {
      throw MoodMedicineSnapshotDecodeException(
        MoodMedicineSnapshotDecodeFailure.malformedRecord,
        error,
      );
    }
  }

  void _validateEntryActivityReferences() {
    final Set<String> activeCustomIds = <String>{};
    for (final MoodMedicineCustomActivity activity in customActivities) {
      if (!activeCustomIds.add(activity.id)) {
        throw ArgumentError(
          'Mood Medicine custom activity ids must be unique.',
        );
      }
    }
    final Set<String> emotionIds = <String>{};
    for (final MoodMedicineCustomEmotion emotion in customEmotions) {
      if (!emotionIds.add(emotion.id)) {
        throw ArgumentError('Mood Medicine custom emotion ids must be unique.');
      }
    }
    final Set<String> entryIds = <String>{};
    for (final MoodMedicineEntry entry in entries) {
      if (!entryIds.add(entry.id)) {
        throw ArgumentError('Mood Medicine entry ids must be unique.');
      }
      for (final String activityId in entry.activityIds) {
        if (moodMedicineDefaultActivityIds.contains(activityId) ||
            activeCustomIds.contains(activityId)) {
          continue;
        }
        if (!entry.customActivityLabelSnapshots.containsKey(activityId)) {
          throw ArgumentError(
            'Historical custom activities require an entry label snapshot.',
          );
        }
      }
      for (final String snapshotId in entry.customActivityLabelSnapshots.keys) {
        if (moodMedicineDefaultActivityIds.contains(snapshotId)) {
          throw ArgumentError(
            'Default activities cannot have custom label snapshots.',
          );
        }
        if (!entry.activityIds.contains(snapshotId)) {
          throw ArgumentError(
            'Custom activity label snapshots must belong to the entry.',
          );
        }
      }
    }
  }
}

/// Whether [value] is a real ISO local calendar day in `yyyy-MM-dd` form.
bool isMoodMedicineLocalDayKey(String value) {
  final RegExp match = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$');
  final RegExpMatch? result = match.firstMatch(value);
  if (result == null) {
    return false;
  }
  final int? year = int.tryParse(result.group(1)!);
  final int? month = int.tryParse(result.group(2)!);
  final int? day = int.tryParse(result.group(3)!);
  if (year == null || month == null || day == null) {
    return false;
  }
  final DateTime candidate = DateTime(year, month, day);
  return candidate.year == year &&
      candidate.month == month &&
      candidate.day == day;
}
