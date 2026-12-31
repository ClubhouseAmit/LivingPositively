import 'package:mazilon/features/mood_medicine/data/mood_medicine_report_exporter.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_source_link_service.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_store.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_model.dart';
import 'package:mazilon/util/async/persistent_memory_service.dart';

import '../../helpers/widget_test_scaffold.dart';

/// A real view model over a real store in [memory].
MoodMedicineViewModel moodMedicineViewModelForTests(
  PersistentMemoryService memory,
) {
  final logger = NoopIncidentLoggerService();
  return MoodMedicineViewModel(
    MoodMedicineStore(memory),
    MoodMedicineReportExporter(incidentLoggerService: logger),
    sourceLinkService: const UrlLauncherMoodMedicineSourceLinkService(),
    incidentLoggerService: logger,
  );
}
