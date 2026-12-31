import 'package:flutter/material.dart' hide Text;
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/design_system/widgets/text.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_model.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_state.dart';
import 'package:provider/provider.dart';

/// Opens [child], a manager built on [ManagerSheet], over the check-in.
Future<void> showManagerSheet({
  required BuildContext context,
  required MoodMedicineViewModel viewModel,
  required Widget child,
}) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  builder: (_) => ChangeNotifierProvider<MoodMedicineViewModel>.value(
    value: viewModel,
    child: child,
  ),
);

/// Draggable list shared by "Manage activities" and "Manage emotions".
class ManagerSheet extends StatelessWidget {
  const ManagerSheet({super.key, required this.title, required this.sections});

  final String title;

  /// Builds the content again whenever the saved lists change.
  final List<Widget> Function(
    MoodMedicineViewModel viewModel,
    MoodMedicineReadyState ready,
  )
  sections;

  static const double _handleWidth = 38;

  @override
  Widget build(BuildContext context) => DraggableScrollableSheet(
    expand: false,
    initialChildSize: 0.72,
    maxChildSize: 0.92,
    builder: (_, ScrollController controller) =>
        Consumer<MoodMedicineViewModel>(
          builder: (BuildContext context, MoodMedicineViewModel model, _) =>
              _list(context, model, controller),
        ),
  );

  Widget _list(
    BuildContext context,
    MoodMedicineViewModel viewModel,
    ScrollController controller,
  ) {
    final MoodMedicineReadyState? ready = viewModel.readyState;
    if (ready == null) {
      return const SizedBox.shrink();
    }
    return SafeArea(
      child: ListView(
        controller: controller,
        padding: const EdgeInsets.fromLTRB(
          AppSpacing.xl,
          AppSpacing.md,
          AppSpacing.xl,
          AppSpacing.xxxl,
        ),
        children: <Widget>[
          Center(
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.outline,
                borderRadius: BorderRadius.circular(AppSpacing.xs),
              ),
              child: const SizedBox(
                width: _handleWidth,
                height: AppSpacing.xs,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          Semantics(
            header: true,
            child: Text(title, style: AppTextStyle.titleLarge),
          ),
          for (final Widget section in sections(viewModel, ready)) ...<Widget>[
            const SizedBox(height: AppSpacing.md),
            section,
          ],
        ],
      ),
    );
  }
}
