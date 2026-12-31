import 'package:flutter/material.dart' hide Text;
import 'package:flutter/services.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_emotions.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_model.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_state.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/item_editor_dialog.dart';
import 'package:mazilon/features/shell/ui/styles.dart';
import 'package:mazilon/l10n/app_localizations.dart';

/// Adds a personal emotion, or renames [emotion].
///
/// Like the activity form, it closes after a failed save and leaves the
/// message and retry to the page.
class EmotionEditorDialog extends StatefulWidget {
  const EmotionEditorDialog({super.key, required this.viewModel, this.emotion});

  final MoodMedicineViewModel viewModel;
  final MoodMedicineCustomEmotion? emotion;

  @override
  State<EmotionEditorDialog> createState() => _EmotionEditorDialogState();
}

class _EmotionEditorDialogState extends State<EmotionEditorDialog> {
  late final TextEditingController _nameController = TextEditingController(
    text: widget.emotion?.label,
  );
  bool _submitting = false;
  MoodMedicineEmotionNameError? _error;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final MoodMedicineReadyState? ready = widget.viewModel.readyState;
    if (_submitting || ready == null) {
      return;
    }
    final String name = _nameController.text.trim();
    final MoodMedicineEmotionNameError? error =
        MoodMedicineEmotions.validateName(
          name,
          l10n: AppLocalizations.of(context)!,
          snapshot: ready.snapshot,
          renamedId: widget.emotion?.id,
        );
    setState(() {
      _error = error;
      _submitting = error == null;
    });
    if (error != null) {
      return;
    }
    if (widget.emotion case final MoodMedicineCustomEmotion emotion) {
      await widget.viewModel.renameCustomEmotion(emotion.id, name);
    } else {
      await widget.viewModel.addCustomEmotion(name);
    }
    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return ItemEditorDialog(
      title: widget.emotion == null
          ? l10n.moodMedicineAddCustomEmotion
          : l10n.moodMedicineEditCustomEmotion,
      nameLabel: l10n.moodMedicineEmotionName,
      error: switch (_error) {
        null => null,
        MoodMedicineEmotionNameError.empty =>
          l10n.moodMedicineEmotionNameRequired,
        MoodMedicineEmotionNameError.duplicate =>
          l10n.moodMedicineEmotionDuplicate,
      },
      saveLabel: l10n.saveButton('other'),
      onSave: _submitting ? null : _save,
      field: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: formFieldWidth(context)),
        child: TextField(
          key: const Key('moodMedicineEmotionEditorField'),
          controller: _nameController,
          autofocus: true,
          textInputAction: TextInputAction.done,
          // Counts visible characters, so an emoji is one. "Enforced" also
          // stops keyboards that compose words, as most Android ones do.
          inputFormatters: <TextInputFormatter>[
            LengthLimitingTextInputFormatter(
              MoodMedicineEmotions.maxNameLength,
              maxLengthEnforcement: MaxLengthEnforcement.enforced,
            ),
          ],
          onSubmitted: (_) => _save(),
        ),
      ),
    );
  }
}
