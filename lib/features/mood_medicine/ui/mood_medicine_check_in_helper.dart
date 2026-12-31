part of 'package:mazilon/pages/mood_medicine_page.dart';

Widget buildMoodMedicineCheckIn(
  _MoodMedicinePageState state,
  AppLocalizations l10n,
  MoodMedicineReadyState ready,
) {
  final BuildContext context = state.context;
  final MoodMedicineViewModel viewModel = state._viewModel;
  final MoodMedicineCheckInForm form = ready.checkInForm;
  final List<_ActivityChip> activityChips = <_ActivityChip>[
    ...state
        ._activities(l10n)
        .where(
          (MoodMedicineActivityContent activity) =>
              !ready.snapshot.hiddenDefaultActivityIds.contains(activity.id),
        )
        .map(
          (MoodMedicineActivityContent activity) => _ActivityChip(
            id: activity.id,
            label: activity.label,
            icon: activity.icon,
            color: activity.color,
            source: activity,
          ),
        ),
    for (final MoodMedicineCustomActivity activity
        in ready.snapshot.customActivities)
      if (!activity.isHidden)
        _ActivityChip(
          id: activity.id,
          label: activity.label,
          icon: Icons.favorite_outline,
          emoji: activity.icon,
          look: activity.color,
        ),
  ];
  final List<String> emotionIds = ready.snapshot.listedEmotionIds;
  return Column(
    key: const Key('moodMedicineCheckIn'),
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: <Widget>[
      _PageHeading(
        title: l10n.moodMedicineCheckIn,
        subtitle: l10n.moodMedicineHowFeel,
      ),
      const SizedBox(height: AppSpacing.lg),
      _FeatureCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text(
              l10n.moodMedicineChooseMood,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: AppSpacing.md),
            Wrap(
              spacing: AppSpacing.sm,
              runSpacing: AppSpacing.sm,
              alignment: WrapAlignment.spaceBetween,
              children: state
                  ._moodOptions(l10n)
                  .map(
                    (_MoodOption option) => Semantics(
                      button: true,
                      selected: form.mood == option.value,
                      label: option.label,
                      child: ChoiceChip(
                        key: Key('moodMedicineMood${option.value}'),
                        selected: form.mood == option.value,
                        onSelected: ready.writesBlocked
                            ? null
                            : (_) => viewModel.selectMood(option.value),
                        avatar: Icon(option.icon),
                        label: Text(option.label),
                      ),
                    ),
                  )
                  .toList(growable: false),
            ),
          ],
        ),
      ),
      if (ready.isCheckInDetailsExpanded) ...<Widget>[
        const SizedBox(height: AppSpacing.md),
        _FeatureCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _ManagedHeader(
                title: l10n.moodMedicineEmotions,
                action: l10n.moodMedicineManageEmotions,
                onPressed: ready.writesBlocked
                    ? null
                    : state._openEmotionManager,
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(l10n.moodMedicineEmotionsHint),
              const SizedBox(height: AppSpacing.md),
              if (emotionIds.isEmpty)
                Text(l10n.moodMedicineEmotionsEmpty)
              else
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: emotionIds
                      .map(
                        (String id) => FilterChip(
                          key: Key('moodMedicineEmotion$id'),
                          selected: form.emotionIds.contains(id),
                          onSelected: ready.writesBlocked
                              ? null
                              : (_) => viewModel.toggleEmotion(id),
                          label: Text(
                            MoodMedicineEmotions.labelFor(
                              l10n,
                              ready.snapshot,
                              id,
                            ),
                          ),
                        ),
                      )
                      .toList(growable: false),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        _FeatureCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              _ManagedHeader(
                title: l10n.moodMedicineActivities,
                action: l10n.moodMedicineManageActivities,
                onPressed: ready.writesBlocked
                    ? null
                    : state._openActivityManager,
              ),
              Text(l10n.moodMedicineActivitiesHint),
              const SizedBox(height: AppSpacing.md),
              if (activityChips.isEmpty)
                Text(l10n.moodMedicineNoActivitiesSelected)
              else
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: activityChips
                      .map(
                        (_ActivityChip item) => _ActivityFilterChip(
                          item: item,
                          selected: form.activityIds.contains(item.id),
                          onSelected: ready.writesBlocked
                              ? null
                              : (_) => viewModel.toggleActivity(item.id),
                          onInfo: item.source == null
                              ? null
                              : () =>
                                    state._openActivityEducation(item.source!),
                        ),
                      )
                      .toList(growable: false),
                ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.md),
        _FeatureCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Text(
                l10n.moodMedicineOptionalNote,
                style: Theme.of(context).textTheme.titleMedium,
              ),
              const SizedBox(height: AppSpacing.sm),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: formFieldWidth(context),
                  ),
                  child: TextField(
                    key: const Key('moodMedicineNoteField'),
                    controller: state._noteController,
                    enabled: !ready.writesBlocked,
                    minLines: 3,
                    maxLines: 6,
                    textCapitalization: TextCapitalization.sentences,
                    onChanged: viewModel.setJournalNote,
                    decoration: InputDecoration(
                      hintText: l10n.moodMedicineNoteHint,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Text(
                l10n.moodMedicineNotePrivacy,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        FilledButton.icon(
          key: const Key('moodMedicineSaveCheckIn'),
          onPressed: ready.writesBlocked || !form.canSave
              ? null
              : () async {
                  final bool saved = await viewModel.saveCheckIn();
                  if (saved) {
                    state._popCheckInSheet();
                  }
                },
          icon: ready.persistence.isSaving
              ? const SizedBox(
                  width: 18,
                  height: 18,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Icon(Icons.check),
          label: Text(
            ready.persistence.isSaving
                ? l10n.moodMedicineSaving
                : l10n.moodMedicineSave,
          ),
        ),
      ] else ...<Widget>[
        const SizedBox(height: AppSpacing.lg),
        FilledButton(
          key: const Key('moodMedicineContinueCheckIn'),
          onPressed: form.canSave
              ? () => viewModel.setCheckInDetailsExpanded(true)
              : null,
          child: Text(l10n.moodMedicineContinue),
        ),
      ],
    ],
  );
}

/// Section title with its "Manage" button, which moves below at large text.
class _ManagedHeader extends StatelessWidget {
  const _ManagedHeader({
    required this.title,
    required this.action,
    required this.onPressed,
  });

  final String title;
  final String action;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: double.infinity,
    child: Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.xs,
      children: <Widget>[
        Text(title, style: Theme.of(context).textTheme.titleMedium),
        CompactButton(label: action, onPressed: onPressed),
      ],
    ),
  );
}

class _ActivityFilterChip extends StatelessWidget {
  const _ActivityFilterChip({
    required this.item,
    required this.selected,
    required this.onSelected,
    required this.onInfo,
  });

  final _ActivityChip item;
  final bool selected;
  final ValueChanged<bool>? onSelected;
  final VoidCallback? onInfo;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final bool isDark = theme.brightness == Brightness.dark;
    final Color? personal = item.look.background(context);
    return FilterChip(
      key: Key('moodMedicineActivity${item.id}'),
      selected: selected,
      onSelected: onSelected,
      backgroundColor:
          personal ?? item.color?.withValues(alpha: isDark ? 0.24 : 0.12),
      selectedColor:
          personal ?? item.color?.withValues(alpha: isDark ? 0.42 : 0.24),
      // A personal color stays the same when selected, so the outline changes.
      side: personal != null && selected
          ? BorderSide(color: item.look.marker(context)!, width: 2)
          : null,
      labelStyle: personal == null
          ? null
          : TextStyle(color: theme.colorScheme.onSurface),
      avatar: item.emoji == null
          ? Icon(
              item.icon,
              size: 18,
              color: item.color ?? theme.colorScheme.onSurfaceVariant,
            )
          : ActivityIcon(emoji: item.emoji),
      label: Text(item.label),
      deleteIcon: onInfo == null
          ? null
          : const Icon(Icons.info_outline, size: 18),
      onDeleted: onInfo,
    );
  }
}
