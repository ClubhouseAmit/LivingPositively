import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_report_exporter.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_source_link_service.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_store.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_model.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_state.dart';
import 'package:mazilon/features/shell/ui/app_builder.dart';
import 'package:mazilon/l10n/app_localizations.dart';
import 'package:mazilon/pages/mood_medicine_page.dart';
import 'package:mazilon/util/async/app_theme.dart';
import 'package:mocktail/mocktail.dart';

import '../../../test_support/contract_persistent_memory_service.dart';
import '../../helpers/widget_test_scaffold.dart';

final class _MockExportService extends Mock
    implements MoodMedicineReportExportService {}

final class _MockSourceLinkService extends Mock
    implements MoodMedicineSourceLinkService {}

/// A real view model over a real store, with ids `id-1`, `id-2`, …
MoodMedicineViewModel moodViewModel({
  required ContractPersistentMemoryService memory,
  String idPrefix = 'id',
}) {
  var nextId = 0;
  return MoodMedicineViewModel(
    MoodMedicineStore(memory),
    _MockExportService(),
    sourceLinkService: _MockSourceLinkService(),
    incidentLoggerService: NoopIncidentLoggerService(),
    clock: () => DateTime(2026, 8, 29, 12),
    idGenerator: () => '$idPrefix-${++nextId}',
  );
}

/// The snapshot as a restarted app would read it.
Future<MoodMedicineSnapshot> storedSnapshot(
  ContractPersistentMemoryService memory,
) async => MoodMedicineSnapshot.decode(
  memory.store[MoodMedicineStore.snapshotKey]! as String,
);

/// The page inside the same app shell `main.dart` uses.
Widget moodPage({
  required MoodMedicineViewModel viewModel,
  MoodMedicineInitialView initialView = MoodMedicineInitialView.checkIn,
  Locale locale = const Locale('en'),
  bool dark = false,
  double textScale = 1,
}) => MaterialApp(
  locale: locale,
  theme: dark ? buildDarkTheme() : buildLightTheme(),
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: AppLocalizations.localizationsDelegates,
  builder: (BuildContext context, Widget? child) => MediaQuery(
    data: MediaQuery.of(
      context,
    ).copyWith(textScaler: TextScaler.linear(textScale)),
    child: Builder(
      builder: (BuildContext context) => appBuilder(context, child),
    ),
  ),
  home: MoodMedicinePage(viewModel: viewModel, initialView: initialView),
);

/// Opens the check-in with its emotions and activities visible.
Future<void> openCheckIn({
  required WidgetTester tester,
  required MoodMedicineViewModel viewModel,
  Locale locale = const Locale('en'),
  bool dark = false,
  double textScale = 1,
  Size size = const Size(800, 2400),
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await viewModel.load(initialView: MoodMedicineInitialView.checkIn);
  await tester.pumpWidget(
    moodPage(
      viewModel: viewModel,
      locale: locale,
      dark: dark,
      textScale: textScale,
    ),
  );
  await tester.pumpAndSettle();
  await tapVisible(tester, find.byKey(const Key('moodMedicineMood3')));
}

/// Scrolls to [finder] and taps it.
Future<void> tapVisible(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}
