import 'dart:async';

import 'package:flutter/material.dart' hide Text;
import 'package:mazilon/design_system/widgets/button.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_emotions.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_model.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_state.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/compact_button.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/confirm_delete_dialog.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/emotion_editor_dialog.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/manager_row.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/manager_section.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/manager_sheet.dart';
import 'package:mazilon/l10n/app_localizations.dart';

/// "Manage emotions": which emotions the check-in offers.
class EmotionManager extends StatelessWidget {
  const EmotionManager({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return ManagerSheet(
      title: l10n.moodMedicineManageEmotions,
      sections: (MoodMedicineViewModel model, MoodMedicineReadyState ready) =>
          _sections(context, l10n, model, ready),
    );
  }

  List<Widget> _sections(
    BuildContext context,
    AppLocalizations l10n,
    MoodMedicineViewModel model,
    MoodMedicineReadyState ready,
  ) {
    final List<Widget> listed = <Widget>[];
    final List<Widget> more = <Widget>[];
    final List<Widget> custom = <Widget>[];
    final Set<String> listedIds = ready.snapshot.listedEmotionIds.toSet();
    final Map<String, String> labels = MoodMedicineEmotions.labels(l10n);
    for (final String id in <String>[
      ...moodMedicineDefaultEmotionIds,
      ...moodMedicineAdditionalEmotionIds,
    ]) {
      final bool isListed = listedIds.contains(id);
      (isListed ? listed : more).add(
        _row(l10n, model, ready, id, labels[id]!, isListed: isListed),
      );
    }
    for (final MoodMedicineCustomEmotion item
        in ready.snapshot.customEmotions) {
      (item.isHidden ? more : custom).add(
        _customRow(context, l10n, model, ready, item),
      );
    }
    return <Widget>[
      ManagerSection(title: l10n.moodMedicineEmotionsInList, children: listed),
      ManagerSection(title: l10n.moodMedicineMoreEmotions, children: more),
      ManagerSection(
        title: l10n.moodMedicineCustomEmotions,
        children: <Widget>[
          ...custom,
          CompactButton(
            label: l10n.moodMedicineAddCustomEmotion,
            variant: ButtonVariant.primary,
            onPressed: ready.writesBlocked
                ? null
                : () => _openEditor(context, model),
          ),
        ],
      ),
    ];
  }

  Widget _customRow(
    BuildContext context,
    AppLocalizations l10n,
    MoodMedicineViewModel model,
    MoodMedicineReadyState ready,
    MoodMedicineCustomEmotion item,
  ) => _row(
    l10n,
    model,
    ready,
    item.id,
    item.label,
    isListed: !item.isHidden,
    onEdit: item.isHidden
        ? null
        : () => _openEditor(context, model, emotion: item),
    onDelete: () => _delete(context, l10n, model, item),
  );

  Widget _row(
    AppLocalizations l10n,
    MoodMedicineViewModel model,
    MoodMedicineReadyState ready,
    String id,
    String label, {
    required bool isListed,
    VoidCallback? onEdit,
    VoidCallback? onDelete,
  }) => ManagerRow(
    key: ValueKey<String>(id),
    label: label,
    enabled: !ready.writesBlocked,
    actionLabel: isListed ? l10n.moodMedicineHide : l10n.moodMedicineAdd,
    onAction: () => unawaited(model.setEmotionListed(id, listed: !isListed)),
    editLabel: l10n.moodMedicineEdit,
    deleteLabel: l10n.moodMedicineDelete,
    onEdit: onEdit,
    onDelete: onDelete,
  );

  Future<void> _openEditor(
    BuildContext context,
    MoodMedicineViewModel model, {
    MoodMedicineCustomEmotion? emotion,
  }) => showDialog<void>(
    context: context,
    builder: (_) => EmotionEditorDialog(viewModel: model, emotion: emotion),
  );

  Future<void> _delete(
    BuildContext context,
    AppLocalizations l10n,
    MoodMedicineViewModel model,
    MoodMedicineCustomEmotion emotion,
  ) async {
    final bool confirmed = await confirmDelete(
      context: context,
      title: l10n.moodMedicineDeleteEmotionTitle,
      body: l10n.moodMedicineDeleteEmotionBody,
      confirmLabel: l10n.moodMedicineDeleteEmotionConfirm,
    );
    if (confirmed) {
      await model.deleteCustomEmotion(emotion.id);
    }
  }
}
