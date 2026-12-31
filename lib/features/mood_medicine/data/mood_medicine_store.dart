import 'package:mazilon/util/async/global_enums.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_nudge_models.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_repository.dart';
import 'package:mazilon/util/async/persistent_memory_service.dart';

/// Feature-local persistence adapter. A Settings reset clears this key through
/// the existing [PersistentMemoryService] reset contract.
final class MoodMedicineStore implements MoodMedicineRepository {
  /// Creates a store backed by the existing feature-neutral memory service.
  MoodMedicineStore(this._memoryService);

  /// Namespaced key containing the one atomic Mood Medicine v1 snapshot.
  static const String snapshotKey = 'mood_medicine.snapshot.v1';

  /// Key holding the day each nudge was last shown.
  ///
  /// The memory service names the key when it reports a rejected write. So the
  /// name is neutral and [claimNudge] writes after every check-in, or the
  /// report alone would reveal a low mood. Account deletion erases a fixed
  /// list of keys that includes this one.
  static const String cardDaysKey = 'mood_medicine.card_days.v1';

  final PersistentMemoryService _memoryService;
  Future<void> _pendingOperation = Future<void>.value();

  /// Account deletion must wait for queued read-modify-write operations.
  Future<void> drainPendingWrites() => _pendingOperation;

  /// Loads the local snapshot after earlier Mood Medicine operations complete.
  ///
  /// Only an exact empty string is an absent snapshot. A null value, another
  /// type, parser error, unsupported version, or malformed record requires an
  /// explicit feature-only recovery decision in the view model. Unexpected
  /// decoder implementation errors are allowed to reach that caller boundary
  /// instead of being classified as corrupt history.
  @override
  Future<MoodMedicineLoadResult> loadSnapshot() {
    return _enqueue(_readSnapshot);
  }

  @override
  Future<MoodMedicineLoadResult> mutateSnapshot(
    MoodMedicineSnapshotMutation mutation,
  ) {
    return _enqueue(() async {
      final MoodMedicineLoadResult currentResult = await _readSnapshot();
      if (currentResult is MoodMedicineUnreadableSnapshot) {
        return currentResult;
      }
      final MoodMedicineSnapshot currentSnapshot = switch (currentResult) {
        MoodMedicineMissingSnapshot() => const MoodMedicineSnapshot.empty(),
        MoodMedicineLoadedSnapshot(:final MoodMedicineSnapshot snapshot) =>
          snapshot,
        MoodMedicineUnreadableSnapshot() => throw StateError(
          'Unreadable snapshots must return before mutation.',
        ),
      };
      final MoodMedicineSnapshot nextSnapshot = mutation(currentSnapshot);
      await _writeSnapshot(nextSnapshot);
      return MoodMedicineLoadedSnapshot(nextSnapshot);
    });
  }

  @override
  Future<MoodMedicineLoadResult> discardUnreadableSnapshot() {
    return _enqueue(() async {
      final MoodMedicineLoadResult currentResult = await _readSnapshot();
      if (currentResult is! MoodMedicineUnreadableSnapshot) {
        return currentResult;
      }
      const MoodMedicineSnapshot empty = MoodMedicineSnapshot.empty();
      await _writeSnapshot(empty);
      return const MoodMedicineLoadedSnapshot(empty);
    });
  }

  @override
  Future<MoodMedicineNudge?> claimNudge(
    MoodMedicineNudge? Function(MoodMedicineNudgeDays shown) choose, {
    required String today,
  }) {
    return _enqueue(() async {
      // Not getItem: after a rejected write its cache still holds the date,
      // which would hide a nudge that nobody saw.
      final Map<String, Object?> stored = await _memoryService.readSnapshot(
        const <String, PersistentMemoryType>{
          cardDaysKey: PersistentMemoryType.String,
        },
      );
      final Object? raw = stored[cardDaysKey];
      final MoodMedicineNudgeDays shown = MoodMedicineNudgeDays.decode(
        raw is String ? raw : '',
      );
      final MoodMedicineNudge? nudge = choose(shown);
      await _memoryService.setItem(
        cardDaysKey,
        PersistentMemoryType.String,
        (nudge == null ? shown : shown.withShown(nudge, today)).encode(),
      );
      return nudge;
    });
  }

  Future<MoodMedicineLoadResult> _readSnapshot() async {
    final dynamic rawValue;
    try {
      rawValue = await _memoryService.getItem(
        snapshotKey,
        PersistentMemoryType.String,
      );
    } catch (error) {
      return MoodMedicineUnreadableSnapshot(
        MoodMedicineLoadFailure(
          MoodMedicineLoadFailureKind.readError,
          // Keep diagnostics independent of the persisted value or an
          // arbitrary platform exception message.
          exceptionType: error.runtimeType,
        ),
      );
    }

    if (rawValue is String && rawValue == '') {
      return const MoodMedicineMissingSnapshot();
    }
    if (rawValue == null) {
      return const MoodMedicineUnreadableSnapshot(
        MoodMedicineLoadFailure(MoodMedicineLoadFailureKind.nullValue),
      );
    }
    if (rawValue is! String) {
      return MoodMedicineUnreadableSnapshot(
        MoodMedicineLoadFailure(
          MoodMedicineLoadFailureKind.wrongValueType,
          valueType: rawValue.runtimeType,
        ),
      );
    }

    // The strict decoder translates documented malformed input into its
    // typed exception. Unexpected implementation errors must reach the
    // caller's error boundary instead of being presented as corrupt history.
    try {
      return MoodMedicineLoadedSnapshot(MoodMedicineSnapshot.decode(rawValue));
    } on MoodMedicineSnapshotDecodeException catch (error) {
      return MoodMedicineUnreadableSnapshot(
        MoodMedicineLoadFailure(
          moodMedicineLoadFailureKindForDecodeFailure(error.failure),
          exceptionType: error.runtimeType,
        ),
      );
    }
  }

  Future<void> _writeSnapshot(MoodMedicineSnapshot snapshot) {
    return _memoryService.setItem(
      snapshotKey,
      PersistentMemoryType.String,
      snapshot.encode(),
    );
  }

  Future<T> _enqueue<T>(Future<T> Function() operation) {
    final Future<T> queuedOperation = _pendingOperation.then<T>(
      (_) => operation(),
    );
    _pendingOperation = queuedOperation.then<void>(
      (_) {},
      onError: (Object _, StackTrace _) {},
    );
    return queuedOperation;
  }

  /// Legacy snapshot-only adapter.
  ///
  /// New code must use [loadSnapshot] so it can present recovery without
  /// overwriting unreadable history.
  @Deprecated('Use loadSnapshot and handle MoodMedicineLoadResult.')
  Future<MoodMedicineSnapshot> load() async {
    final MoodMedicineLoadResult result = await loadSnapshot();
    return switch (result) {
      MoodMedicineMissingSnapshot() => const MoodMedicineSnapshot.empty(),
      MoodMedicineLoadedSnapshot(:final MoodMedicineSnapshot snapshot) =>
        snapshot,
      MoodMedicineUnreadableSnapshot(:final MoodMedicineLoadFailure failure) =>
        throw MoodMedicineUnreadableSnapshotException(failure),
    };
  }
}
