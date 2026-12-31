part of 'mood_medicine_view_model.dart';

/// Commands that change which activities and emotions a check-in offers.
///
/// None of them touches a saved check-in. All return false (or null) when
/// history is not writable or persistence fails; a failed change stays
/// available through [MoodMedicineViewModel.retryLastWrite].
extension MoodMedicinePersonalItems on MoodMedicineViewModel {
  /// Adds a personal activity and returns it after persistence succeeds.
  ///
  /// Throws [ArgumentError] for a blank [label].
  Future<MoodMedicineCustomActivity?> addCustomActivity(
    String label, {
    String? icon,
    MoodMedicineActivityColor color = MoodMedicineActivityColor.grey,
  }) async {
    final MoodMedicineReadyState? ready = _writableReadyState();
    if (ready == null) {
      return null;
    }
    final MoodMedicineCustomActivity activity = MoodMedicineCustomActivity(
      id: _newId(ready.snapshot),
      label: _requiredLabel(label),
      icon: icon,
      color: color,
    );
    final bool didSave = await _persist(
      ready,
      (MoodMedicineSnapshot current) =>
          current.customActivityForId(activity.id) != null
          ? current
          : current.copyWith(
              customActivities: <MoodMedicineCustomActivity>[
                ...current.customActivities,
                activity,
              ],
            ),
    );
    return didSave ? activity : null;
  }

  /// Replaces the name and look of a personal activity.
  ///
  /// Names saved in past check-ins do not change; the look has no history.
  /// Throws [ArgumentError] for a blank [label].
  Future<bool> editCustomActivity(
    String id,
    String label, {
    String? icon,
    MoodMedicineActivityColor color = MoodMedicineActivityColor.grey,
  }) async {
    final String normalizedLabel = _requiredLabel(label);
    return _replaceCustomActivity(
      id,
      (MoodMedicineCustomActivity activity) => MoodMedicineCustomActivity(
        id: id,
        label: normalizedLabel,
        icon: icon,
        color: color,
        isHidden: activity.isHidden,
      ),
    );
  }

  /// Hides a personal activity from, or restores it to, future check-ins.
  ///
  /// Hiding also unselects it in the open check-in.
  Future<bool> setCustomActivityHidden(String id, {required bool hidden}) =>
      _replaceCustomActivity(
        id,
        (MoodMedicineCustomActivity activity) =>
            activity.copyWith(isHidden: hidden),
        deselectId: hidden ? id : null,
      );

  /// Deletes a personal activity while retaining labelled history.
  Future<bool> deleteCustomActivity(String id) async {
    final MoodMedicineReadyState? ready = _writableReadyState();
    if (ready == null || ready.snapshot.customActivityForId(id) == null) {
      return false;
    }
    return _persist(
      ready,
      (MoodMedicineSnapshot current) => current.copyWith(
        customActivities: current.customActivities.where(
          (MoodMedicineCustomActivity activity) => activity.id != id,
        ),
      ),
      deselectId: id,
    );
  }

  /// Adds any known emotion to the check-in list, or hides it from the list.
  ///
  /// Hiding also unselects it in the open check-in.
  Future<bool> setEmotionListed(String id, {required bool listed}) async {
    final MoodMedicineReadyState? ready = _writableReadyState();
    if (ready == null) {
      return false;
    }
    return _persist(
      ready,
      (MoodMedicineSnapshot current) => current.copyWith(
        hiddenEmotionIds: <String>{
          ...current.hiddenEmotionIds.where((String item) => item != id),
          if (!listed) id,
        },
        addedEmotionIds: <String>{
          ...current.addedEmotionIds.where((String item) => item != id),
          if (listed) id,
        },
        customEmotions: current.customEmotions.map(
          (MoodMedicineCustomEmotion emotion) =>
              emotion.id == id ? emotion.copyWith(isHidden: !listed) : emotion,
        ),
      ),
      deselectId: listed ? null : id,
    );
  }

  /// Adds a personal emotion to the end of the list, unselected.
  ///
  /// The caller checks length and duplicates, which need localized names.
  /// Throws [ArgumentError] for a blank [label].
  Future<bool> addCustomEmotion(String label) async {
    final MoodMedicineReadyState? ready = _writableReadyState();
    if (ready == null) {
      return false;
    }
    final MoodMedicineCustomEmotion emotion = MoodMedicineCustomEmotion(
      id: _newId(ready.snapshot),
      label: _requiredLabel(label),
    );
    return _persist(
      ready,
      (MoodMedicineSnapshot current) =>
          current.customEmotionForId(emotion.id) != null
          ? current
          : current.copyWith(
              customEmotions: <MoodMedicineCustomEmotion>[
                ...current.customEmotions,
                emotion,
              ],
            ),
    );
  }

  /// Renames a personal emotion. Saved check-ins keep the earlier name.
  ///
  /// Throws [ArgumentError] for a blank [label].
  Future<bool> renameCustomEmotion(String id, String label) async {
    final String normalizedLabel = _requiredLabel(label);
    final MoodMedicineReadyState? ready = _writableReadyState();
    if (ready == null || ready.snapshot.customEmotionForId(id) == null) {
      return false;
    }
    return _persist(
      ready,
      (MoodMedicineSnapshot current) => current.copyWith(
        customEmotions: current.customEmotions.map(
          (MoodMedicineCustomEmotion emotion) => emotion.id == id
              ? emotion.copyWith(label: normalizedLabel)
              : emotion,
        ),
      ),
    );
  }

  /// Deletes a personal emotion. Saved check-ins keep its name.
  Future<bool> deleteCustomEmotion(String id) async {
    final MoodMedicineReadyState? ready = _writableReadyState();
    if (ready == null || ready.snapshot.customEmotionForId(id) == null) {
      return false;
    }
    return _persist(
      ready,
      (MoodMedicineSnapshot current) => current.copyWith(
        customEmotions: current.customEmotions.where(
          (MoodMedicineCustomEmotion emotion) => emotion.id != id,
        ),
      ),
      deselectId: id,
    );
  }

  Future<bool> _replaceCustomActivity(
    String id,
    MoodMedicineCustomActivity Function(MoodMedicineCustomActivity activity)
    replace, {
    String? deselectId,
  }) async {
    final MoodMedicineReadyState? ready = _writableReadyState();
    if (ready == null || ready.snapshot.customActivityForId(id) == null) {
      return false;
    }
    final bool didSave = await _persist(
      ready,
      (MoodMedicineSnapshot current) => current.copyWith(
        customActivities: current.customActivities.map(
          (MoodMedicineCustomActivity activity) =>
              activity.id == id ? replace(activity) : activity,
        ),
      ),
      deselectId: deselectId,
    );
    // The write rebases on the latest history, where the activity may be gone.
    return didSave && readyState?.snapshot.customActivityForId(id) != null;
  }

  String _requiredLabel(String label) {
    final String normalized = label.trim();
    if (normalized.isEmpty) {
      throw ArgumentError.value(label, 'label', 'Cannot be empty.');
    }
    return normalized;
  }
}
