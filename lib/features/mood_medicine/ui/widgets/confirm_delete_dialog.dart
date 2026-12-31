import 'package:flutter/material.dart' hide Text;
import 'package:mazilon/design_system/widgets/button.dart';
import 'package:mazilon/design_system/widgets/text.dart';
import 'package:mazilon/features/mood_medicine/ui/widgets/compact_button.dart';
import 'package:mazilon/l10n/app_localizations.dart';

/// Asks before a personal item is deleted. Returns true only on confirmation.
Future<bool> confirmDelete({
  required BuildContext context,
  required String title,
  required String body,
  required String confirmLabel,
}) async {
  final bool? confirmed = await showDialog<bool>(
    context: context,
    builder: (BuildContext context) => AlertDialog(
      scrollable: true,
      title: Text(title, style: AppTextStyle.titleLarge),
      content: Text(body),
      actions: <Widget>[
        CompactButton(
          label: AppLocalizations.of(context)!.moodMedicineCancel,
          onPressed: () => Navigator.of(context).pop(false),
        ),
        CompactButton(
          label: confirmLabel,
          variant: ButtonVariant.destructive,
          onPressed: () => Navigator.of(context).pop(true),
        ),
      ],
    ),
  );
  return confirmed ?? false;
}
