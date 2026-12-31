import 'package:flutter/material.dart' hide Text;
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_model.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/activity_look_picker.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/item_editor_dialog.dart';
import 'package:mazilon/features/shell/ui/styles.dart';
import 'package:mazilon/l10n/app_localizations.dart';

/// Adds a personal activity, or edits [activity].
///
/// It closes after a failed save too: the page then shows the shared message
/// and retry, and the activity keeps its saved look until the retry works.
class ActivityEditorDialog extends StatefulWidget {
  const ActivityEditorDialog({
    super.key,
    required this.viewModel,
    this.activity,
  });

  final MoodMedicineViewModel viewModel;
  final MoodMedicineCustomActivity? activity;

  @override
  State<ActivityEditorDialog> createState() => _ActivityEditorDialogState();
}

class _ActivityEditorDialogState extends State<ActivityEditorDialog> {
  late final TextEditingController _nameController = TextEditingController(
    text: widget.activity?.label,
  );
  late String? _icon = widget.activity?.icon;
  late MoodMedicineActivityColor _color =
      widget.activity?.color ?? MoodMedicineActivityColor.grey;
  bool _submitting = false;
  bool _nameMissing = false;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_submitting) {
      return;
    }
    final String label = _nameController.text.trim();
    if (label.isEmpty) {
      setState(() => _nameMissing = true);
      return;
    }
    setState(() => _submitting = true);
    if (widget.activity case final MoodMedicineCustomActivity activity) {
      await widget.viewModel.editCustomActivity(
        activity.id,
        label,
        icon: _icon,
        color: _color,
      );
    } else {
      await widget.viewModel.addCustomActivity(
        label,
        icon: _icon,
        color: _color,
      );
    }
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  void _selectIcon(String? value) => setState(() => _icon = value);

  void _selectColor(MoodMedicineActivityColor value) =>
      setState(() => _color = value);

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return ItemEditorDialog(
      title: widget.activity == null
          ? l10n.moodMedicineAddCustomActivity
          : l10n.moodMedicineEditCustomActivity,
      nameLabel: l10n.moodMedicineActivityName,
      error: _nameMissing ? l10n.moodMedicineActivityNameRequired : null,
      saveLabel: l10n.moodMedicineSaveActivity,
      onSave: _submitting ? null : _save,
      field: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: formFieldWidth(context)),
        child: TextField(
          key: const Key('moodMedicineActivityEditorField'),
          controller: _nameController,
          autofocus: true,
          textInputAction: TextInputAction.done,
          decoration: InputDecoration(
            hintText: l10n.moodMedicineActivityNameHint,
          ),
          onSubmitted: (_) => _save(),
        ),
      ),
      children: <Widget>[
        const SizedBox(height: AppSpacing.lg),
        ActivityLookPicker(
          icon: _icon,
          color: _color,
          onIconChanged: _selectIcon,
          onColorChanged: _selectColor,
        ),
      ],
    );
  }
}
