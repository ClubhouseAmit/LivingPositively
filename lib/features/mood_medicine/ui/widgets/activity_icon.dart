import 'package:flutter/material.dart' hide Text;
import 'package:mazilon/design_system/widgets/text.dart';

/// The emoji of a personal activity, or the default heart.
///
/// Decorative: the activity's name is always next to it.
class ActivityIcon extends StatelessWidget {
  const ActivityIcon({super.key, required this.emoji, this.size});

  /// One of `moodMedicineActivityIcons`, or null for the heart.
  final String? emoji;
  final double? size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: switch (emoji) {
      null => Icon(Icons.favorite_outline, size: size),
      final String emoji => FittedBox(child: Text(emoji)),
    },
  );
}
