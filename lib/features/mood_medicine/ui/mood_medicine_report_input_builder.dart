import 'dart:ui' show Color;

import 'package:mazilon/design_system/tokens/colors.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_report_models.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_content.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_state.dart';

/// Maps [dashboard], which must cover [period], to an exportable report.
MoodMedicineReportInput buildMoodMedicineReportInput({
  required MoodMedicineReportPresentation presentation,
  required MoodMedicineSnapshot snapshot,
  required MoodMedicineDashboard dashboard,
  required ({DateTime start, DateTime end}) period,
  required bool includeNotes,
}) {
  final entriesByDay = <String, List<MoodMedicineEntry>>{};
  for (final entry in snapshot.entries) {
    (entriesByDay[entry.localDayKey] ??= <MoodMedicineEntry>[]).add(entry);
  }
  return MoodMedicineReportInput(
    title: presentation.title,
    dateRangeLabel: presentation.periodLabelFor(period.start, period.end),
    labels: presentation.labels,
    graph: _graph(dashboard),
    omittedCount: dashboard.trendSeries.omittedCount,
    days: <MoodMedicineReportDay>[
      for (final summary in dashboard.summaries)
        MoodMedicineReportDay(
          dayLabel: presentation.dayLabelFor(summary.dayKey),
          moodAverage: summary.averageMood,
          activities: <String>[
            for (final id in summary.activityIds.toList()..sort())
              dashboard.activityLabelForDay(summary.dayKey, id),
          ],
          note: _notes(entriesByDay[summary.dayKey]!),
        ),
    ],
    associations: <MoodMedicineReportAssociation>[
      for (final association in dashboard.associations)
        MoodMedicineReportAssociation(
          activityLabel: dashboard.activityLabelForRange(
            association.activityId,
          ),
          withActivityMoodAverage: association.withActivityAverageMood,
          withoutActivityMoodAverage: association.withoutActivityAverageMood,
        ),
    ],
    sources: presentation.sources,
    textDirection: presentation.textDirection,
    includeNotes: includeNotes,
    fileNameStem: presentation.fileNameStem,
  );
}

/// One day's notes in time order.
String _notes(List<MoodMedicineEntry> entries) =>
    (entries.toList()
          ..sort((a, b) => a.occurredAtUtc.compareTo(b.occurredAtUtc)))
        .map((entry) => entry.note)
        .nonNulls
        .join('\n');

/// The in-app graph's check-ins and marker lanes, in its light mode colors and
/// without the highlight, so a shared file looks the same for everyone.
MoodMedicineReportGraph? _graph(MoodMedicineDashboard dashboard) {
  final checkIns = dashboard.trendSeries.checkIns;
  if (checkIns.isEmpty) return null;
  const paper = AppColors.surfaceRaised;
  final present = <String>{
    for (final checkIn in checkIns) ...checkIn.activityIds,
  };
  final defaults = MoodMedicineContent.activityColors.keys;
  final lanes = <String>[
    ...defaults.where(present.contains),
    ...present.difference(defaults.toSet()).toList()..sort(),
  ];
  return MoodMedicineReportGraph(
    points: <MoodMedicineReportGraphPoint>[
      for (final checkIn in checkIns)
        MoodMedicineReportGraphPoint(
          mood: checkIn.mood,
          activityIndexes: checkIn.activityIds.map(lanes.indexOf),
        ),
    ],
    activities: <MoodMedicineReportGraphActivity>[
      for (final id in lanes)
        MoodMedicineReportGraphActivity(
          label: dashboard.activityLabelForRange(id),
          color: MoodMedicineContent.resolveActivityColor(
            id,
            palette: MoodMedicineContent.activityColors,
            fallback: AppColors.statusSuccess,
          ),
        ),
    ],
    lineColor: AppColors.accentPrimary,
    gridColor: Color.alphaBlend(
      AppColors.contentSecondary.withValues(alpha: 0.25),
      paper,
    ),
    pointCenterColor: paper,
  );
}
