part of 'mood_medicine_models.dart';

/// Stable ids of the emotions every check-in list starts with, in display order.
const List<String> moodMedicineDefaultEmotionIds = <String>[
  'calm',
  'sad',
  'anxious',
  'irritated',
  'tired',
  'grateful',
  'hopeful',
  'overwhelmed',
  'lonely',
  'energized',
];

/// Stable ids of the emotions a person can add to their list, in display order.
const List<String> moodMedicineAdditionalEmotionIds = <String>[
  'joyful',
  'content',
  'proud',
  'loved',
  'connected',
  'excited',
  'motivated',
  'relieved',
  'peaceful',
  'curious',
  'inspired',
  'confident',
  'angry',
  'frustrated',
  'stressed',
  'disappointed',
  'hurt',
  'insecure',
  'confused',
  'fearful',
  'bored',
  'empty',
  'restless',
  'guilt',
];

/// Emoji a personal activity can use instead of the default heart.
const List<String> moodMedicineActivityIcons = <String>[
  '🌳',
  '🌸',
  '🌿',
  '☀️',
  '🌊',
  '💼',
  '💰',
  '🛠️',
  '💻',
  '📚',
  '🎓',
  '✏️',
  '🎨',
  '🎵',
  '📷',
  '✍️',
  '👥',
  '💬',
  '🤝',
  '❤️',
  '🏃',
  '🧘',
  '💪',
  '😴',
  '🏠',
  '🍳',
  '🐕',
  '☕',
];

/// Color of a personal activity. The names are persisted: do not rename them.
enum MoodMedicineActivityColor { grey, purple, blue, green, orange, red }

/// A user-created activity, offered in future check-ins unless hidden.
final class MoodMedicineCustomActivity {
  /// Creates a custom activity with a stable identifier and visible label.
  MoodMedicineCustomActivity({
    required String id,
    required String label,
    this.icon,
    this.color = MoodMedicineActivityColor.grey,
    this.isHidden = false,
  }) : id = id.trim(),
       label = label.trim() {
    if (this.id.isEmpty || this.label.isEmpty) {
      throw ArgumentError('Custom activities need an id and a label.');
    }
    if (moodMedicineDefaultActivityIds.contains(this.id)) {
      throw ArgumentError('Custom activity ids cannot replace default ids.');
    }
  }

  /// Stable, nonlocalized identifier.
  final String id;

  /// The current editable label.
  final String label;

  /// One of [moodMedicineActivityIcons], or null for the default heart.
  final String? icon;

  /// The current color, for past check-ins too.
  final MoodMedicineActivityColor color;

  /// Whether the activity is left out of future check-ins.
  final bool isHidden;

  /// Encodes this user-created activity for the feature-local snapshot.
  ///
  /// Defaults are left out, so an activity without choices is stored exactly
  /// as it was before icons, colors and hiding existed.
  Map<String, Object> toJson() => <String, Object>{
    'id': id,
    'label': label,
    if (icon case final String icon) 'icon': icon,
    if (color != MoodMedicineActivityColor.grey) 'color': color.name,
    if (isHidden) 'hidden': true,
  };

  /// Best-effort legacy parser retained for callers that do not decode storage.
  ///
  /// Snapshot storage uses [MoodMedicineSnapshot.decode], which is strict.
  static MoodMedicineCustomActivity? fromJson(Object? value) {
    if (value is! Map) {
      return null;
    }
    final String id = _trimmedString(value['id']);
    final String label = _trimmedString(value['label']);
    if (id.isEmpty || label.isEmpty) {
      return null;
    }
    try {
      return MoodMedicineCustomActivity(
        id: id,
        label: label,
        icon: _activityIcon(value['icon']),
        color: _activityColor(value['color']),
        isHidden: value['hidden'] == true,
      );
    } on ArgumentError {
      return null;
    }
  }

  /// Returns this activity with an updated visible [label] or visibility.
  MoodMedicineCustomActivity copyWith({String? label, bool? isHidden}) =>
      MoodMedicineCustomActivity(
        id: id,
        label: label ?? this.label,
        icon: icon,
        color: color,
        isHidden: isHidden ?? this.isHidden,
      );
}

/// An emotion the person named themselves. Shown as typed in every language.
final class MoodMedicineCustomEmotion {
  /// Creates a personal emotion with a stable identifier and visible label.
  MoodMedicineCustomEmotion({
    required String id,
    required String label,
    this.isHidden = false,
  }) : id = id.trim(),
       label = label.trim() {
    if (this.id.isEmpty || this.label.isEmpty) {
      throw ArgumentError('Custom emotions need an id and a label.');
    }
    if (moodMedicineDefaultEmotionIds.contains(this.id) ||
        moodMedicineAdditionalEmotionIds.contains(this.id)) {
      throw ArgumentError('Custom emotion ids cannot replace built-in ids.');
    }
  }

  /// Stable, nonlocalized identifier.
  final String id;

  /// The current editable label.
  final String label;

  /// Whether the emotion is left out of future check-ins.
  final bool isHidden;

  /// Encodes this personal emotion for the feature-local snapshot.
  Map<String, Object> toJson() => <String, Object>{
    'id': id,
    'label': label,
    if (isHidden) 'hidden': true,
  };

  /// Returns this emotion with an updated visible [label] or visibility.
  MoodMedicineCustomEmotion copyWith({String? label, bool? isHidden}) =>
      MoodMedicineCustomEmotion(
        id: id,
        label: label ?? this.label,
        isHidden: isHidden ?? this.isHidden,
      );
}

// An unknown look falls back to the default: it is not worth making the whole
// history unreadable, which is what a strict failure would do.
String? _activityIcon(Object? value) =>
    moodMedicineActivityIcons.contains(value) ? value as String? : null;

MoodMedicineActivityColor _activityColor(Object? value) =>
    MoodMedicineActivityColor.values.asNameMap()[value] ??
    MoodMedicineActivityColor.grey;
