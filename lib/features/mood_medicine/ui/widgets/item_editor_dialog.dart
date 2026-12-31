import 'package:flutter/material.dart' hide Text;
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/design_system/widgets/button.dart';
import 'package:mazilon/design_system/widgets/text.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/compact_button.dart';
import 'package:mazilon/l10n/app_localizations.dart';

/// Layout shared by the forms that name a personal activity or emotion.
class ItemEditorDialog extends StatelessWidget {
  const ItemEditorDialog({
    super.key,
    required this.title,
    required this.nameLabel,
    required this.field,
    required this.saveLabel,
    required this.onSave,
    this.error,
    this.children = const <Widget>[],
  });

  final String title;
  final String nameLabel;
  final Widget field;
  final String? error;

  /// Further choices under the name.
  final List<Widget> children;
  final String saveLabel;

  /// Null while a save is running; that also disables Cancel.
  final VoidCallback? onSave;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return AlertDialog(
      scrollable: true,
      title: Text(title, style: AppTextStyle.titleLarge),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          // Merged, so a screen reader names the field.
          MergeSemantics(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(nameLabel, style: AppTextStyle.labelLarge),
                const SizedBox(height: AppSpacing.xs),
                field,
              ],
            ),
          ),
          if (error case final String error)
            Padding(
              padding: const EdgeInsets.only(top: AppSpacing.xs),
              child: Semantics(
                liveRegion: true,
                child: Text(error, color: Theme.of(context).colorScheme.error),
              ),
            ),
          ...children,
        ],
      ),
      actions: <Widget>[
        CompactButton(
          label: l10n.moodMedicineCancel,
          onPressed: onSave == null ? null : Navigator.of(context).pop,
        ),
        CompactButton(
          label: saveLabel,
          variant: ButtonVariant.primary,
          onPressed: onSave,
        ),
      ],
    );
  }
}
