import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:get_it/get_it.dart';
import 'package:mazilon/features/intro_video/data/intro_video_models.dart';
import 'package:mazilon/util/async/global_enums.dart';
import 'package:mazilon/util/async/logger_service.dart';
import 'package:mazilon/util/async/persistent_memory_service.dart';

/// Reads the optional `IntroVideo` content. An admin's Rowy table names its
/// documents itself, so every document's fields count. A failed read must not
/// stop the app's startup.
Future<IntroVideoConfig> loadIntroVideoConfig(
  FirebaseFirestore firestore,
) async {
  try {
    final snapshot = await firestore.collection('IntroVideo').get();
    return IntroVideoConfig.fromMap({
      for (final doc in snapshot.docs) ...doc.data(),
    });
  } on FirebaseException catch (error, stackTrace) {
    await GetIt.instance<IncidentLoggerService>().captureLog(
      error,
      stackTrace: stackTrace,
    );
    return const IntroVideoConfig();
  }
}

/// Owns the onboarding video's one chance per install: the first time the
/// person gets past the login screen, whatever happens then.
class IntroVideoRepository {
  IntroVideoRepository(this._memory);

  /// Deliberately absent from `DeletedAccountRepository`'s list, and written
  /// again after a data reset, because the chance belongs to the install.
  static const chanceUsedKey = 'introVideoChanceUsed';

  /// Saved by versions without the marker once the login screen was passed.
  static const _pastLoginKeys = [
    'authDecisionMade',
    'loggedIn',
    'enteredBefore',
    'hasFilled',
  ];

  final PersistentMemoryService _memory;

  /// Until [hydrate] proves otherwise, assume the chance is gone: when the app
  /// can't tell, the step isn't shown.
  bool _chanceUsed = true;
  bool _stepPending = false;

  /// Whether onboarding should show the video now. Kept in memory only, so
  /// closing the app during playback ends the step.
  bool get stepPending => _stepPending;

  /// Must run before a restored session or an account deletion overwrites the
  /// saved login state.
  Future<void> hydrate() async {
    try {
      final marked = await _isSet(chanceUsedKey);
      final pastLogin = await Future.wait(_pastLoginKeys.map(_isSet));
      _chanceUsed = marked || pastLogin.contains(true);
      if (_chanceUsed && !marked) await _saveMarker();
    } on Object {
      _chanceUsed = true;
    }
  }

  /// Records that the person got past the login screen. The first call on an
  /// install uses up the chance; [showStep] says whether it shows the video.
  void passLogin({required bool showStep}) {
    if (_chanceUsed) return;
    _chanceUsed = true;
    _stepPending = showStep;
    unawaited(_saveMarker());
  }

  void finishStep() => _stepPending = false;

  /// A data reset clears every saved preference, including the marker.
  Future<void> restoreMarkerAfterReset() async {
    if (_chanceUsed) await _saveMarker();
  }

  Future<bool> _isSet(String key) async =>
      await _memory.getItem(key, PersistentMemoryType.Bool) == true;

  Future<void> _saveMarker() async {
    try {
      await _memory.setItem(chanceUsedKey, PersistentMemoryType.Bool, true);
    } on Object {
      // The service already reported it. The saved login state marks the
      // install again on the next launch.
    }
  }
}
