import 'dart:async';

import 'package:flutter/material.dart' hide Text;
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/design_system/widgets/button.dart';
import 'package:mazilon/design_system/widgets/text.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_activity_look.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_content.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_model.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_state.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/activity_editor_dialog.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/activity_icon.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/compact_button.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/confirm_delete_dialog.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/manager_row.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/manager_section.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/manager_sheet.dart';
import 'package:mazilon/l10n/app_localizations.dart';

/// "Manage activities": which activities the check-in offers.
class ActivityManager extends StatelessWidget {
  const ActivityManager({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return ManagerSheet(
      title: l10n.moodMedicineManageActivities,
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
    final List<Widget> visible = <Widget>[];
    final List<Widget> hidden = <Widget>[];
    for (final MoodMedicineActivityContent item
        in MoodMedicineContent.activities(l10n)) {
      final bool isHidden = ready.snapshot.hiddenDefaultActivityIds.contains(
        item.id,
      );
      (isHidden ? hidden : visible).add(
        _defaultRow(l10n, model, ready, item, isHidden: isHidden),
      );
    }
    final List<Widget> custom = <Widget>[];
    for (final MoodMedicineCustomActivity item
        in ready.snapshot.customActivities) {
      (item.isHidden ? hidden : custom).add(
        _customRow(context, l10n, model, ready, item),
      );
    }
    return <Widget>[
      Text(l10n.moodMedicineActivityHistoryNote),
      ManagerSection(
        title: l10n.moodMedicineDefaultActivities,
        children: visible,
      ),
      if (hidden.isNotEmpty)
        ManagerSection(
          title: l10n.moodMedicineHiddenActivities,
          children: hidden,
        ),
      ManagerSection(
        title: l10n.moodMedicineCustomActivities,
        children: <Widget>[
          if (ready.snapshot.customActivities.isEmpty)
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Text(l10n.moodMedicineNoCustomActivities),
            ),
          ...custom,
          CompactButton(
            label: l10n.moodMedicineAddCustomActivity,
            variant: ButtonVariant.primary,
            onPressed: ready.writesBlocked
                ? null
                : () => _openEditor(context, model),
          ),
        ],
      ),
    ];
  }

  Widget _defaultRow(
    AppLocalizations l10n,
    MoodMedicineViewModel model,
    MoodMedicineReadyState ready,
    MoodMedicineActivityContent item, {
    required bool isHidden,
  }) => ManagerRow(
    key: ValueKey<String>(item.id),
    label: item.label,
    leading: Icon(item.icon),
    enabled: !ready.writesBlocked,
    actionLabel: isHidden ? l10n.moodMedicineRestore : l10n.moodMedicineHide,
    onAction: () => unawaited(
      isHidden
          ? model.restoreDefaultActivity(item.id)
          : model.hideDefaultActivity(item.id),
    ),
    editLabel: l10n.moodMedicineEdit,
    deleteLabel: l10n.moodMedicineDelete,
  );

  // A hidden activity is restored before it can be edited.
  Widget _customRow(
    BuildContext context,
    AppLocalizations l10n,
    MoodMedicineViewModel model,
    MoodMedicineReadyState ready,
    MoodMedicineCustomActivity item,
  ) => ManagerRow(
    key: ValueKey<String>(item.id),
    label: item.label,
    leading: SizedBox.square(
      dimension: AppSpacing.xxl,
      child: ActivityIcon(emoji: item.icon),
    ),
    background: item.color.background(context),
    enabled: !ready.writesBlocked,
    actionLabel: item.isHidden
        ? l10n.moodMedicineRestore
        : l10n.moodMedicineHide,
    onAction: () => unawaited(
      model.setCustomActivityHidden(item.id, hidden: !item.isHidden),
    ),
    editLabel: l10n.moodMedicineEdit,
    deleteLabel: l10n.moodMedicineDelete,
    onEdit: item.isHidden
        ? null
        : () => _openEditor(context, model, activity: item),
    onDelete: () => _delete(context, l10n, model, item),
  );

  Future<void> _openEditor(
    BuildContext context,
    MoodMedicineViewModel model, {
    MoodMedicineCustomActivity? activity,
  }) => showDialog<void>(
    context: context,
    builder: (_) => ActivityEditorDialog(viewModel: model, activity: activity),
  );

  Future<void> _delete(
    BuildContext context,
    AppLocalizations l10n,
    MoodMedicineViewModel model,
    MoodMedicineCustomActivity activity,
  ) async {
    final bool confirmed = await confirmDelete(
      context: context,
      title: l10n.moodMedicineDeleteActivityTitle,
      body: l10n.moodMedicineDeleteActivityBody,
      confirmLabel: l10n.moodMedicineDeleteActivityConfirm,
    );
    if (confirmed) {
      await model.deleteCustomActivity(activity.id);
    }
  }
}
