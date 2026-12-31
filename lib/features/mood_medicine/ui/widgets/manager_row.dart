import 'package:flutter/material.dart' hide Text;
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/design_system/widgets/text.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/compact_button.dart';

/// One activity or emotion in a manager sheet, with its actions.
///
/// The actions move under the name when they don't fit beside it, so large
/// text never pushes them off the screen. Null callbacks for [onEdit] and
/// [onDelete] leave the action out; [enabled] turns all actions off.
class ManagerRow extends StatelessWidget {
  const ManagerRow({
    super.key,
    required this.label,
    required this.actionLabel,
    required this.onAction,
    required this.enabled,
    required this.editLabel,
    required this.deleteLabel,
    this.leading,
    this.background,
    this.onEdit,
    this.onDelete,
  });

  final String label;
  final Widget? leading;

  /// Color behind [label] and [leading], or null for none.
  final Color? background;

  /// Hide, Restore or Add.
  final String actionLabel;
  final VoidCallback onAction;
  final bool enabled;
  final String editLabel;
  final String deleteLabel;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
    child: SizedBox(
      width: double.infinity,
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: AppSpacing.sm,
        runSpacing: AppSpacing.xs,
        children: <Widget>[
          // A node of its own, so a screen reader can stop at each name.
          Semantics(container: true, child: _name()),
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            children: <Widget>[
              CompactButton(
                label: actionLabel,
                semanticLabel: '$actionLabel $label',
                onPressed: enabled ? onAction : null,
              ),
              if (onEdit case final VoidCallback onEdit)
                _icon(Icons.edit_outlined, editLabel, onEdit),
              if (onDelete case final VoidCallback onDelete)
                _icon(Icons.delete_outline, deleteLabel, onDelete),
            ],
          ),
        ],
      ),
    ),
  );

  Widget _name() => DecoratedBox(
    decoration: BoxDecoration(
      color: background,
      borderRadius: BorderRadius.circular(AppRadii.input),
    ),
    child: Padding(
      padding: const EdgeInsets.all(AppSpacing.sm),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          if (leading case final Widget leading) ...<Widget>[
            leading,
            const SizedBox(width: AppSpacing.md),
          ],
          Flexible(child: Text(label)),
        ],
      ),
    ),
  );

  Widget _icon(IconData icon, String action, VoidCallback onPressed) =>
      IconButton(
        tooltip: '$action $label',
        onPressed: enabled ? onPressed : null,
        icon: Icon(icon),
      );
}
