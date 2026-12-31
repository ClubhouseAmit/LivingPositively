import 'package:flutter/material.dart' hide Text;
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/design_system/widgets/text.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_activity_look.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/activity_icon.dart';
import 'package:mazilon/l10n/app_localizations.dart';

/// Icon and color choices for a personal activity.
class ActivityLookPicker extends StatelessWidget {
  const ActivityLookPicker({
    super.key,
    required this.icon,
    required this.color,
    required this.onIconChanged,
    required this.onColorChanged,
  });

  final String? icon;
  final MoodMedicineActivityColor color;
  final ValueChanged<String?> onIconChanged;
  final ValueChanged<MoodMedicineActivityColor> onColorChanged;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        _title(l10n.moodMedicineActivityIcon),
        _choices(<Widget>[
          _iconChoice(null, l10n.moodMedicineActivityIconDefault),
          // A screen reader already knows an emoji's name in its own language.
          for (final String emoji in moodMedicineActivityIcons)
            _iconChoice(emoji, emoji),
        ]),
        const SizedBox(height: AppSpacing.md),
        _title(l10n.moodMedicineActivityColor),
        _choices(<Widget>[
          for (final MoodMedicineActivityColor value
              in MoodMedicineActivityColor.values)
            _LookChoice(
              key: Key('moodMedicineColor${value.name}'),
              label: value.label(l10n),
              selected: value == color,
              background: value.background(context),
              onTap: () => onColorChanged(value),
              child: Text(value.label(l10n), style: AppTextStyle.bodySmall),
            ),
        ]),
      ],
    );
  }

  Widget _title(String text) => Padding(
    padding: const EdgeInsets.only(bottom: AppSpacing.xs),
    child: Text(text, style: AppTextStyle.labelLarge),
  );

  Widget _choices(List<Widget> children) => Wrap(
    spacing: AppSpacing.xs,
    runSpacing: AppSpacing.xs,
    children: children,
  );

  Widget _iconChoice(String? value, String label) => _LookChoice(
    key: Key('moodMedicineIcon${value ?? 'Default'}'),
    label: label,
    selected: value == icon,
    onTap: () => onIconChanged(value),
    child: ActivityIcon(emoji: value),
  );
}

/// One choice. Selection is a thick border and a check mark, not only color.
class _LookChoice extends StatelessWidget {
  const _LookChoice({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
    required this.child,
    this.background,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final Widget child;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    return Semantics(
      container: true,
      button: true,
      inMutuallyExclusiveGroup: true,
      selected: selected,
      label: label,
      onTap: onTap,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          constraints: const BoxConstraints(
            minWidth: kMinInteractiveDimension,
            minHeight: kMinInteractiveDimension,
          ),
          padding: const EdgeInsets.all(AppSpacing.sm),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(AppRadii.input),
            border: Border.all(
              color: selected ? colors.onSurface : colors.outlineVariant,
              width: selected ? 2 : 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              if (selected) const Icon(Icons.check, size: AppSpacing.lg),
              Flexible(child: child),
            ],
          ),
        ),
      ),
    );
  }
}
