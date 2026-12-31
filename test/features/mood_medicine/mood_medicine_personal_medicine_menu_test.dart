import 'dart:async';
import 'dart:typed_data';
import 'dart:ui' show SemanticsAction;

import 'package:flutter/material.dart';
import 'package:flutter/semantics.dart' show SemanticsNode;
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_nudge_models.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_report_exporter.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_source_link_service.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_store.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_content.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_personal_insights_card.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_model.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_state.dart';
import 'package:mazilon/l10n/app_localizations.dart';
import 'package:mazilon/pages/mood_medicine_page.dart';
import 'package:mazilon/pages/my_plan_page.dart';
import 'package:mazilon/pages/phone_page.dart';
import 'package:mazilon/pages/wellness_tools_page.dart';
import 'package:mazilon/util/appInformation.dart';
import 'package:mazilon/util/async/global_enums.dart';
import 'package:mazilon/util/async/persistent_memory_service.dart';
import 'package:mazilon/util/userInformation.dart';
import 'package:mocktail/mocktail.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_platform_interface.dart';

import '../../MenuTest/TestMenu.dart';
import '../../MenuTest/test_data.dart';
import '../../helpers/widget_test_scaffold.dart';
import 'mood_medicine_test_entries.dart';

final class _MockLinks extends Mock implements MoodMedicineSourceLinkService {}

/// Keeps the report input, so tests can see what a report would contain.
final class _CapturingExporter extends Fake
    implements MoodMedicineReportExportService {
  MoodMedicineReportInput? input;

  @override
  Future<MoodMedicineBuiltReport> build(
    MoodMedicineReportInput input,
    MoodMedicineReportFormat format,
  ) async {
    this.input = input;
    return MoodMedicineBuiltReport(
      bytes: Uint8List(1),
      fileName: input.fileNameFor(format),
      format: format,
    );
  }
}

/// A platform store that rejects every write while [rejecting].
final class _RejectingStore extends InMemorySharedPreferencesStore {
  _RejectingStore() : super.empty();

  bool rejecting = true;

  @override
  Future<bool> setValue(String valueType, String key, Object value) async =>
      !rejecting && await super.setValue(valueType, key, value);
}

const Key _plan = Key('moodMedicineNudgePlan');
const Key _notNow = Key('moodMedicineNudgeDismiss');
const Key _support = Key('moodMedicineNudgeSupport');

/// Two low days, so one more low check-in on the 9th meets the first rule.
final List<MoodMedicineEntry> _twoLowDays = <MoodMedicineEntry>[
  entryOn('2026-12-07', 2),
  entryOn('2026-12-08', 1),
];

/// One more low check-in on the 16th meets the two-week rule.
final List<MoodMedicineEntry> _twoLowWeeks = <MoodMedicineEntry>[
  entryOn('2026-12-01', 2),
  entryOn('2026-12-08', 2),
  entryOn('2026-12-15', 2),
];

void main() {
  late TestServiceLocators services;
  late UserInformation user;
  late AppInformation app;
  late _MockLinks links;
  late _CapturingExporter exporter;
  late DateTime now;

  setUpAll(() async {
    registerFallbackValue(Uri.parse('https://example.test'));
    await loadTestFonts();
  });

  setUp(() {
    services = registerTestServices();
    PackageInfo.setMockInitialValues(
      appName: 'Mazilon',
      packageName: 'mazilon',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
    );
    user = UserInformation()
      ..gender = 'male'
      ..localeName = 'en';
    app = AppInformation();
    getData(app);
    exporter = _CapturingExporter();
    links = _MockLinks();
    when(() => links.openExternal(any())).thenAnswer((_) async => true);
    now = DateTime(2026, 12, 9, 12);
  });

  tearDown(() => GetIt.instance.reset());

  MoodMedicineViewModel viewModel() => MoodMedicineViewModel(
    MoodMedicineStore(services.memory),
    exporter,
    sourceLinkService: links,
    incidentLoggerService: services.logger,
    clock: () => now,
  );

  Future<void> seed(MoodMedicineSnapshot snapshot) => services.memory.setItem(
    MoodMedicineStore.snapshotKey,
    PersistentMemoryType.String,
    snapshot.encode(),
  );

  Future<AppLocalizations> openInsights(
    WidgetTester tester, {
    Locale locale = const Locale('en'),
    Size size = const Size(400, 1600),
    double textScale = 1,
  }) async {
    // Home overflows on a narrow screen (not part of this feature), so pass
    // through it wide and shrink only once the insights are open.
    tester.view.physicalSize = const Size(800, 1600);
    tester.view.devicePixelRatio = 1;
    tester.platformDispatcher.clearTextScaleFactorTestValue();
    addTearDown(tester.view.reset);
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(
      getMenuForTests(
        user,
        app,
        locale: locale,
        moodMedicineViewModelFactory: viewModel,
      ),
    );
    await tester.pumpAndSettle();
    // The daily prompt opened the check-in. Leave it and go to the insights.
    if (find.byKey(const Key('moodMedicineCheckIn')).evaluate().isNotEmpty) {
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
    }
    final Finder home = find.byKey(const Key('moodMedicineHomeInsights'));
    await tester.ensureVisible(home);
    await tester.pumpAndSettle();
    await tester.tap(home);
    await tester.pumpAndSettle();
    tester.view.physicalSize = size;
    tester.platformDispatcher.textScaleFactorTestValue = textScale;
    await tester.pumpAndSettle();
    services.analytics.events.clear();
    return AppLocalizations.of(tester.element(find.byType(MoodMedicinePage)))!;
  }

  Future<void> checkIn(WidgetTester tester, int mood) async {
    final Finder open = find.byKey(const Key('moodMedicineManualCheckIn'));
    await tester.ensureVisible(open);
    await tester.pumpAndSettle();
    await tester.tap(open);
    await tester.pumpAndSettle();
    final Finder option = find.byKey(Key('moodMedicineMood$mood'));
    await tester.ensureVisible(option);
    await tester.pumpAndSettle();
    await tester.tap(option);
    await tester.pumpAndSettle();
    final Finder save = find.byKey(const Key('moodMedicineSaveCheckIn'));
    await tester.ensureVisible(save);
    await tester.pumpAndSettle();
    await tester.tap(save);
    await tester.pumpAndSettle();
  }

  Future<void> tapKey(WidgetTester tester, Key key) async {
    await tester.ensureVisible(find.byKey(key));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(key));
    await tester.pumpAndSettle();
  }

  group('recent low card', () {
    testWidgets('AC-PM5.1, 7.5 appears at the top and sends nothing', (
      WidgetTester tester,
    ) async {
      await seed(MoodMedicineSnapshot(entries: _twoLowDays));
      final AppLocalizations l10n = await openInsights(tester);
      expect(find.byKey(_plan), findsNothing);

      await checkIn(tester, 2);

      expect(find.text(l10n.moodMedicineNudgeRecentLow), findsOneWidget);
      expect(find.byKey(_support), findsNothing);
      expect(
        tester.getTopLeft(find.byKey(_plan)).dy,
        lessThan(
          tester
              .getTopLeft(find.byKey(const Key('moodMedicineManualCheckIn')))
              .dy,
        ),
      );
      await tapKey(tester, _notNow);

      expect(find.byKey(_plan), findsNothing);
      expect(services.analytics.events, isEmpty);
      expect(services.logger.captured, isEmpty);
    });

    testWidgets('scrolls into view when the insights are scrolled', (
      WidgetTester tester,
    ) async {
      await seed(MoodMedicineSnapshot(entries: _twoLowDays));
      await openInsights(tester, size: const Size(400, 600));
      final Finder list = find.byKey(const Key('moodMedicineInsights'));
      ScrollPosition position() => tester
          .state<ScrollableState>(
            find.descendant(of: list, matching: find.byType(Scrollable)).first,
          )
          .position;
      position().jumpTo(60);
      await tester.pumpAndSettle();
      await checkIn(tester, 2);

      expect(find.byKey(_plan), findsOneWidget);
      expect(position().pixels, 0);
    });

    testWidgets('AC-PM7.2 does not return after leaving or restarting', (
      WidgetTester tester,
    ) async {
      await seed(MoodMedicineSnapshot(entries: _twoLowDays));
      await openInsights(tester);
      await checkIn(tester, 2);
      expect(find.byKey(_plan), findsOneWidget);

      tester.view.physicalSize = const Size(800, 1600);
      await tester.tap(find.byKey(const Key('bottomNavHome')));
      await tester.pumpAndSettle();
      await tapKey(tester, const Key('moodMedicineHomeInsights'));
      expect(find.byType(MoodMedicinePage), findsOneWidget);
      expect(find.byKey(_plan), findsNothing);

      await tester.pumpWidget(const SizedBox.shrink());
      await openInsights(tester);
      expect(find.byKey(_plan), findsNothing);
      await checkIn(tester, 1);
      expect(find.byKey(_plan), findsNothing);
    });

    testWidgets('AC-PM7.1 appears again on the eighth day', (
      WidgetTester tester,
    ) async {
      now = DateTime(2027, 1, 1, 12);
      await seed(
        MoodMedicineSnapshot(
          entries: <MoodMedicineEntry>[
            entryOn('2026-12-30', 2),
            entryOn('2026-12-31', 2),
          ],
        ),
      );
      await openInsights(tester);
      await checkIn(tester, 2);
      await tapKey(tester, _notNow);

      now = DateTime(2027, 1, 7, 12);
      await checkIn(tester, 2);
      expect(find.byKey(_plan), findsNothing);

      now = DateTime(2027, 1, 8, 12);
      await checkIn(tester, 2);
      expect(find.byKey(_plan), findsOneWidget);
    });

    testWidgets('AC-PM5.6 waits for a failed save to be retried', (
      WidgetTester tester,
    ) async {
      await seed(MoodMedicineSnapshot(entries: _twoLowDays));
      final AppLocalizations l10n = await openInsights(tester);
      services.memory.onPersist = (_, _, _) => throw StateError('disk full');

      await checkIn(tester, 2);
      expect(find.byKey(_plan), findsNothing);

      services.memory.onPersist = null;
      await tester.tap(find.text(l10n.asyncRetryButton));
      await tester.pumpAndSettle();
      expect(find.byKey(_plan), findsOneWidget);
    });

    testWidgets('stays hidden until its date can be stored', (
      WidgetTester tester,
    ) async {
      await seed(MoodMedicineSnapshot(entries: _twoLowDays));
      await openInsights(tester);
      services.memory.onPersist = (String key, _, _) {
        if (key == MoodMedicineStore.cardDaysKey) {
          throw StateError('disk full');
        }
      };
      await checkIn(tester, 2);
      expect(find.byKey(_plan), findsNothing);

      services.memory.onPersist = null;
      await checkIn(tester, 2);
      expect(find.byKey(_plan), findsOneWidget);
    });

    testWidgets('closes when a better check-in makes it out of date', (
      WidgetTester tester,
    ) async {
      await seed(MoodMedicineSnapshot(entries: _twoLowDays));
      await openInsights(tester);
      await checkIn(tester, 2);
      await checkIn(tester, 1);
      expect(find.byKey(_plan), findsOneWidget);

      await checkIn(tester, 5);
      expect(find.byKey(_plan), findsNothing);
    });

    testWidgets('is not used up when the person leaves during the save', (
      WidgetTester tester,
    ) async {
      await seed(MoodMedicineSnapshot(entries: _twoLowDays));
      await openInsights(tester);
      final MoodMedicineViewModel model = tester
          .widget<MoodMedicinePage>(find.byType(MoodMedicinePage))
          .viewModel;
      final Completer<void> gate = Completer<void>();
      services.memory.onPersist = (_, _, _) => gate.future;
      model.selectMood(2);
      final Future<bool> save = model.saveCheckIn();
      await tester.pumpWidget(const SizedBox.shrink());
      gate.complete();
      expect(await save, isTrue);
      await tester.pumpAndSettle();
      expect(
        services.memory.store,
        isNot(contains(MoodMedicineStore.cardDaysKey)),
      );
    });

    testWidgets('follows the newest check-in when two overlap', (
      WidgetTester tester,
    ) async {
      await seed(MoodMedicineSnapshot(entries: _twoLowDays));
      await openInsights(tester);
      final MoodMedicineViewModel model = tester
          .widget<MoodMedicinePage>(find.byType(MoodMedicinePage))
          .viewModel;
      final Completer<void> gate = Completer<void>();
      services.memory.onPersist = (String key, _, _) =>
          key == MoodMedicineStore.cardDaysKey && !gate.isCompleted
          ? gate.future
          : null;
      model.selectMood(2);
      expect(await model.saveCheckIn(), isTrue);
      model.selectMood(5);
      final Future<bool> second = model.saveCheckIn();
      gate.complete();
      expect(await second, isTrue);
      await tester.pumpAndSettle();
      expect(find.byKey(_plan), findsNothing);
    });

    testWidgets('AC-PM7.5 stores the same key after a good check-in', (
      WidgetTester tester,
    ) async {
      // A rejected write is reported with its key. If the key were written
      // only for a low mood, the report would give the mood away.
      await openInsights(tester);
      await checkIn(tester, 5);
      expect(services.memory.store[MoodMedicineStore.cardDaysKey], '{}');
    });

    testWidgets('AC-PM5.7, 7.5 opens the plan without an event', (
      WidgetTester tester,
    ) async {
      await seed(MoodMedicineSnapshot(entries: _twoLowDays));
      await openInsights(tester);
      await checkIn(tester, 2);
      await tapKey(tester, _plan);
      drainOverflowExceptions(tester);

      expect(find.byType(MyPlanPageFull), findsOneWidget);
      expect(services.analytics.events, isEmpty);
    });

    testWidgets('AC-PM7.9 appears again after a data reset', (
      WidgetTester tester,
    ) async {
      await seed(MoodMedicineSnapshot(entries: _twoLowDays));
      await openInsights(tester);
      await checkIn(tester, 2);
      expect(
        services.memory.store,
        contains(MoodMedicineStore.cardDaysKey),
      );

      await services.memory.reset();
      expect(
        services.memory.store,
        isNot(contains(MoodMedicineStore.cardDaysKey)),
      );
      await tester.pumpWidget(const SizedBox.shrink());
      now = DateTime(2026, 12, 11, 12);
      await seed(MoodMedicineSnapshot(entries: _twoLowDays));
      await openInsights(tester);
      await checkIn(tester, 2);
      expect(find.byKey(_plan), findsOneWidget);
    });
  });

  group('prolonged low card', () {
    setUp(() => now = DateTime(2026, 12, 16, 12));

    testWidgets('AC-PM6.1, 6.5 replaces the first card and opens SOS', (
      WidgetTester tester,
    ) async {
      await seed(MoodMedicineSnapshot(entries: _twoLowWeeks));
      final AppLocalizations l10n = await openInsights(tester);
      await checkIn(tester, 2);

      expect(find.text(l10n.moodMedicineNudgeProlongedLow), findsOneWidget);
      expect(find.text(l10n.moodMedicineNudgeRecentLow), findsNothing);
      await tapKey(tester, _support);
      drainOverflowExceptions(tester);
      expect(find.byType(PhonePage), findsOneWidget);
      expect(services.analytics.events, isEmpty);
    });

    testWidgets('AC-PM6.5 opens the plan and shares nothing', (
      WidgetTester tester,
    ) async {
      await seed(MoodMedicineSnapshot(entries: _twoLowWeeks));
      await openInsights(tester);
      await checkIn(tester, 2);
      await tapKey(tester, _plan);
      drainOverflowExceptions(tester);

      expect(find.byType(MyPlanPageFull), findsOneWidget);
      expect(services.files.shareCalls, 0);
      expect(services.files.shareTextCalls, 0);
      expect(services.analytics.events, isEmpty);
    });

    testWidgets('AC-PM6.6 waits for a retry, closes, and clears on reset', (
      WidgetTester tester,
    ) async {
      await seed(MoodMedicineSnapshot(entries: _twoLowWeeks));
      final AppLocalizations l10n = await openInsights(tester);
      services.memory.onPersist = (_, _, _) => throw StateError('disk full');
      await checkIn(tester, 2);
      expect(find.byKey(_support), findsNothing);

      services.memory.onPersist = null;
      await tester.tap(find.text(l10n.asyncRetryButton));
      await tester.pumpAndSettle();
      await tapKey(tester, _notNow);
      expect(find.byKey(_support), findsNothing);

      await tester.pumpWidget(const SizedBox.shrink());
      await openInsights(tester);
      expect(find.byKey(_support), findsNothing);
      await checkIn(tester, 2);
      expect(find.byKey(_support), findsNothing);

      await tester.pumpWidget(const SizedBox.shrink());
      await services.memory.reset();
      await seed(MoodMedicineSnapshot(entries: _twoLowWeeks));
      await openInsights(tester);
      await checkIn(tester, 2);
      expect(find.byKey(_support), findsOneWidget);
    });

    testWidgets('AC-PM7.6 shows no card for 14 days, then this one', (
      WidgetTester tester,
    ) async {
      await seed(MoodMedicineSnapshot(entries: _twoLowWeeks));
      await openInsights(tester);
      await checkIn(tester, 2);
      await tapKey(tester, _notNow);

      for (var day = 17; day <= 29; day++) {
        now = DateTime(2026, 12, day, 12);
        await checkIn(tester, 2);
        expect(find.byKey(_plan), findsNothing, reason: 'on $day Dec');
      }
      now = DateTime(2026, 12, 30, 12);
      await checkIn(tester, 2);
      expect(find.byKey(_support), findsOneWidget);
    });

    testWidgets('AC-PM7.7 is not delayed by a recent first card', (
      WidgetTester tester,
    ) async {
      services.memory.store[MoodMedicineStore.cardDaysKey] =
          '{"recentLow":"2026-12-14"}';
      await seed(MoodMedicineSnapshot(entries: _twoLowWeeks));
      await openInsights(tester);
      await checkIn(tester, 2);
      expect(find.byKey(_support), findsOneWidget);
    });

    testWidgets('AC-PM7.8 holds back the first card for 7 days', (
      WidgetTester tester,
    ) async {
      services.memory.store[MoodMedicineStore.cardDaysKey] =
          '{"prolongedLow":"2026-12-16"}';
      await seed(
        MoodMedicineSnapshot(
          entries: <MoodMedicineEntry>[
            entryOn('2026-12-17', 4),
            entryOn('2026-12-18', 3),
          ],
        ),
      );
      now = DateTime(2026, 12, 19, 12);
      await openInsights(tester);
      await checkIn(tester, 2);
      expect(find.byKey(_plan), findsNothing);
    });
  });

  testWidgets('AC-PM7.3 SOS works at the largest text on a small screen', (
    WidgetTester tester,
  ) async {
    now = DateTime(2026, 12, 16, 12);
    await seed(MoodMedicineSnapshot(entries: _twoLowWeeks));
    await openInsights(tester);
    await checkIn(tester, 2);
    tester.view.physicalSize = const Size(320, 568);
    // The app's bottom bar labels overflow at this size, with or without a
    // card. Any other layout error still fails the test.
    final void Function(FlutterErrorDetails)? report = FlutterError.onError;
    FlutterError.onError = (FlutterErrorDetails details) {
      if (!details.toString().contains('bottomNavigationItem.dart')) {
        report?.call(details);
      }
    };
    addTearDown(() => FlutterError.onError = report);
    // iOS accessibility sizes reach about 310%.
    tester.platformDispatcher.textScaleFactorTestValue = 3.1;
    await tester.pumpAndSettle();

    final AppLocalizations l10n = AppLocalizations.of(
      tester.element(find.byType(MoodMedicinePage)),
    )!;
    expect(find.text(l10n.moodMedicineNudgeProlongedLow), findsOneWidget);
    for (final Key key in <Key>[_support, _plan, _notNow]) {
      await tester.ensureVisible(find.byKey(key));
      await tester.pumpAndSettle();
      expect(find.byKey(key).hitTestable(), findsOneWidget);
      expect(
        find.byType(FloatingActionButton).hitTestable(),
        findsOneWidget,
      );
    }
    await tester.tap(find.byType(FloatingActionButton));
    await tester.pumpAndSettle();
    drainOverflowExceptions(tester);
    expect(find.byType(PhonePage), findsOneWidget);
  });

  for (final String language in <String>['en', 'he', 'ar']) {
    testWidgets('AC-PM7.4, 9.1 reads in order in $language', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      now = DateTime(2026, 12, 16, 12);
      await seed(MoodMedicineSnapshot(entries: _twoLowWeeks));
      final AppLocalizations l10n = await openInsights(
        tester,
        locale: Locale(language),
      );
      await checkIn(tester, 2);

      final List<SemanticsNode> nodes = tester.semantics
          .simulatedAccessibilityTraversal(
            startNode: find.semantics.byLabel(
              l10n.moodMedicineNudgeProlongedLow,
            ),
          )
          .take(5)
          .toList();
      expect(nodes.map((SemanticsNode node) => node.label), <String>[
        l10n.moodMedicineNudgeProlongedLow,
        l10n.moodMedicineNudgeFindSupport,
        l10n.moodMedicineNudgeOpenPlan,
        l10n.moodMedicineNudgeNotNow,
        l10n.moodMedicineCredit,
      ]);
      for (final SemanticsNode button in nodes.sublist(1, 4)) {
        expect(
          button.getSemanticsData().hasAction(SemanticsAction.tap),
          isTrue,
        );
      }
      expect(
        Directionality.of(tester.element(find.byKey(_plan))),
        language == 'en' ? TextDirection.ltr : TextDirection.rtl,
      );
      handle.dispose();
    });
  }

  group('insights card', () {
    MoodMedicineSnapshot movementHelps() => MoodMedicineSnapshot(
      entries: <MoodMedicineEntry>[
        ...dailyEntries(
          '2026-11-01',
          3,
          4,
          activityIds: <String>['physical_activity'],
        ),
        ...dailyEntries('2026-11-04', 11, 3),
      ],
    );

    testWidgets('AC-PM1.3, 2.3, 9.2 is the same in every range', (
      WidgetTester tester,
    ) async {
      final SemanticsHandle handle = tester.ensureSemantics();
      await seed(movementHelps());
      final AppLocalizations l10n = await openInsights(tester);
      final String insight = l10n.moodMedicineBetterDaysInsight(
        l10n.moodMedicineActivityPhysicalActivity,
      );
      for (final String range in <String>[
        l10n.moodMedicineToday,
        l10n.moodMedicineWeek,
        l10n.moodMedicineMonth,
        l10n.moodMedicineYear,
      ]) {
        await tester.tap(find.text(range));
        await tester.pumpAndSettle();
        expect(find.text(insight), findsOneWidget, reason: range);
        expect(find.text(l10n.moodMedicineBetterDaysCaveat), findsOneWidget);
        expect(find.text(l10n.moodMedicineCredit), findsOneWidget);
      }
      expect(
        tester
            .getSemantics(find.byType(MoodMedicinePersonalInsightsCard))
            .label,
        contains('$insight\n${l10n.moodMedicineBetterDaysCaveat}\n'),
      );
      handle.dispose();
    });

    testWidgets('AC-PM1.1, 2.2 explains when there is nothing to show', (
      WidgetTester tester,
    ) async {
      await seed(const MoodMedicineSnapshot.empty());
      AppLocalizations l10n = await openInsights(tester);
      expect(
        find.text(l10n.moodMedicineBetterDaysMoreEntries),
        findsOneWidget,
      );
      expect(find.text(l10n.moodMedicineBetterDaysCaveat), findsNothing);

      await tester.pumpWidget(const SizedBox.shrink());
      await seed(
        MoodMedicineSnapshot(
          entries: <MoodMedicineEntry>[
            ...dailyEntries(
              '2026-11-01',
              7,
              1,
              activityIds: <String>['music'],
            ),
            ...dailyEntries('2026-11-08', 7, 5),
          ],
        ),
      );
      l10n = await openInsights(tester);
      expect(find.text(l10n.moodMedicineBetterDaysNoPattern), findsOneWidget);
      expect(
        find.text(
          l10n.moodMedicineBetterDaysInsight(l10n.moodMedicineActivityMusic),
        ),
        findsNothing,
      );
    });

    testWidgets('AC-PM2.4, 3.5 leaves the report as it was', (
      WidgetTester tester,
    ) async {
      // Six days this week: too few for the card, enough for the report.
      now = DateTime(2026, 12, 13, 12);
      user.feelBetter = <String>['Tea'];
      await seed(
        MoodMedicineSnapshot(
          entries: <MoodMedicineEntry>[
            ...dailyEntries(
              '2026-12-07',
              3,
              2,
              activityIds: <String>['music'],
            ),
            ...dailyEntries('2026-12-10', 3, 4),
          ],
        ),
      );
      final AppLocalizations l10n = await openInsights(tester);
      expect(
        find.text(l10n.moodMedicineBetterDaysMoreEntries),
        findsOneWidget,
      );
      final MoodMedicineViewModel model = tester
          .widget<MoodMedicinePage>(find.byType(MoodMedicinePage))
          .viewModel;
      expect(
        await model.buildReport(),
        isA<MoodMedicineReportBuiltOutcome>(),
      );
      final MoodMedicineReportInput report = exporter.input!;
      expect(report.associations.single.activityLabel, 'Music');
      expect(find.text('Tea'), findsOneWidget);
      expect(
        report
            .buildSections()
            .expand((MoodMedicineReportSection section) => section.lines)
            .join(),
        isNot(contains('Tea')),
      );
      expect(
        report.sources.map((MoodMedicineReportSource item) => item.url),
        isNot(contains(MoodMedicineContent.researchReviewUri)),
      );
    });

    testWidgets('AC-PM9.2 credits Dr. Deegan once in the education view', (
      WidgetTester tester,
    ) async {
      final AppLocalizations l10n = await openInsights(tester);
      await tapKey(tester, const Key('moodMedicineEducationButton'));
      expect(find.text(l10n.moodMedicineCredit), findsOneWidget);
    });
  });

  group('ideas card', () {
    testWidgets('AC-PM3.1 shows two plan entries exactly as written', (
      WidgetTester tester,
    ) async {
      user.feelBetter = <String>['  Tea, on the balcony ', 'שירים', 'Third'];
      final AppLocalizations l10n = await openInsights(tester);
      expect(find.text(l10n.moodMedicineIdeasFromPlan), findsOneWidget);
      expect(find.text('  Tea, on the balcony '), findsOneWidget);
      expect(find.text('שירים'), findsOneWidget);
      expect(find.text('Third'), findsNothing);
    });

    testWidgets('AC-PM3.2 uses no other plan section', (
      WidgetTester tester,
    ) async {
      user
        ..feelBetter = <String>[]
        ..difficultEvents = <String>['difficult entry']
        ..makeSafer = <String>['safer entry']
        ..safeEnvironment = <String>['environment entry']
        ..dreamsAndGoals = <String>['goal entry']
        ..positiveTraits = <String>['trait entry']
        ..customCategories = <MapEntry<String, String>>[
          const MapEntry<String, String>('custom entry', 'custom entry text'),
        ]
        ..distractions = <String>['warning sign entry'];
      final AppLocalizations l10n = await openInsights(tester);
      expect(find.text(l10n.moodMedicineIdeasTitle), findsOneWidget);
      expect(find.text(l10n.moodMedicineIdeasFromPlan), findsNothing);
      expect(find.textContaining('entry'), findsNothing);
    });

    testWidgets('AC-PM3.3, 3.5 opens the information sheet untracked', (
      WidgetTester tester,
    ) async {
      await seed(
        MoodMedicineSnapshot(
          hiddenDefaultActivityIds: const <String>['restorative_sleep'],
          entries: <MoodMedicineEntry>[
            entryOn(
              '2026-12-04',
              3,
              activityIds: <String>['physical_activity'],
            ),
          ],
        ),
      );
      final AppLocalizations l10n = await openInsights(tester);
      expect(
        find.descendant(
          of: find.byKey(const Key('moodMedicineIdeaActivity')),
          matching: find.text(l10n.moodMedicineActivityNourishingMeal),
        ),
        findsOneWidget,
      );
      await tapKey(tester, const Key('moodMedicineIdeaActivity'));

      expect(
        find.text(l10n.moodMedicineActivityNourishingMealGuidance),
        findsOneWidget,
      );
      // AC-PM4.2: this sheet has no research text.
      expect(
        find.textContaining(l10n.moodMedicineResearchLimits),
        findsNothing,
      );
      expect(services.analytics.events, isEmpty);
    });

    testWidgets('AC-PM3.4 still links to the wellness tools', (
      WidgetTester tester,
    ) async {
      await seed(
        MoodMedicineSnapshot(
          entries: <MoodMedicineEntry>[
            entryOn(
              '2026-12-04',
              3,
              activityIds: moodMedicineDefaultActivityIds,
            ),
          ],
        ),
      );
      final AppLocalizations l10n = await openInsights(tester);
      expect(find.text(l10n.moodMedicineIdeasActivity), findsNothing);
      await tapKey(tester, const Key('moodMedicineIdeasWellnessTools'));
      drainOverflowExceptions(tester);
      expect(find.byType(WellnessTools), findsOneWidget);
    });
  });

  for (final (String id, String language, Size size, double scale)
      in <(String, String, Size, double)>[
        ('music', 'en', const Size(400, 800), 1),
        ('daylight_nature', 'he', const Size(320, 568), 2),
      ]) {
    testWidgets('AC-PM4.1 the $id sheet adds the research and its link', (
      WidgetTester tester,
    ) async {
      await seed(
        MoodMedicineSnapshot(
          hiddenDefaultActivityIds: moodMedicineDefaultActivityIds.where(
            (String other) => other != id,
          ),
        ),
      );
      final AppLocalizations l10n = await openInsights(
        tester,
        locale: Locale(language),
        size: size,
        textScale: scale,
      );
      await tester.scrollUntilVisible(
        find.byKey(const Key('moodMedicineIdeaActivity')),
        200,
        scrollable: find
            .descendant(
              of: find.byKey(const Key('moodMedicineInsights')),
              matching: find.byType(Scrollable),
            )
            .first,
      );
      await tapKey(tester, const Key('moodMedicineIdeaActivity'));

      final bool music = id == 'music';
      final Finder guidance = find.text(
        music
            ? l10n.moodMedicineActivityMusicGuidance
            : l10n.moodMedicineActivityDaylightNatureGuidance,
      );
      final Finder research = find.textContaining(
        music
            ? l10n.moodMedicineResearchMusic
            : l10n.moodMedicineResearchNature,
      );
      final Finder first = find.byKey(Key('moodMedicineActivitySource$id'));
      final Finder second = find.byKey(Key('moodMedicineActivityResearch$id'));
      final List<double> tops = <double>[
        for (final Finder part in <Finder>[guidance, research, first, second])
          tester.getTopLeft(part).dy,
      ];
      expect(tops, orderedEquals(<double>[...tops]..sort()));
      expect(
        find.textContaining(l10n.moodMedicineResearchLimits),
        findsOneWidget,
      );
      await tester.ensureVisible(second);
      await tester.pumpAndSettle();
      await tester.tap(second);
      await tester.pumpAndSettle();
      verify(
        () => links.openExternal(
          Uri.parse(
            'https://www.madinamerica.com/2021/11/'
            'recommended-doses-art-music-exercise/',
          ),
        ),
      ).called(1);
    });
  }

  test('a rejected date write leaves the card available', () async {
    final SharedPreferencesStorePlatform previous =
        SharedPreferencesStorePlatform.instance;
    final _RejectingStore platform = _RejectingStore();
    SharedPreferencesStorePlatform.instance = platform;
    SharedPreferences.resetStatic();
    addTearDown(() {
      SharedPreferencesStorePlatform.instance = previous;
      SharedPreferences.resetStatic();
    });
    final MoodMedicineStore store = MoodMedicineStore(
      SharedPreferencesService(),
    );
    Future<MoodMedicineNudge?> claim() => store.claimNudge(
      (MoodMedicineNudgeDays shown) =>
          shown.shownOn(MoodMedicineNudge.recentLow) == null
          ? MoodMedicineNudge.recentLow
          : null,
      today: '2026-12-09',
    );

    await expectLater(claim(), throwsStateError);
    platform.rejecting = false;
    expect(await claim(), MoodMedicineNudge.recentLow);
    expect(await claim(), isNull);
  });

  test('account deletion waits for a card date that is being stored', () async {
    final Completer<void> gate = Completer<void>();
    services.memory.onPersist = (_, _, _) => gate.future;
    final MoodMedicineStore store = MoodMedicineStore(services.memory);
    unawaited(store.claimNudge((_) => null, today: '2026-12-09'));
    final Future<void> claim = store.claimNudge(
      (_) => MoodMedicineNudge.recentLow,
      today: '2026-12-09',
    );
    var drained = false;
    final Future<void> drain = store.drainPendingWrites().then(
      (_) => drained = true,
    );
    await pumpEventQueue();
    expect(drained, isFalse);
    gate.complete();
    await claim;
    await drain;
    expect(
      await services.memory.getItem(
        MoodMedicineStore.cardDaysKey,
        PersistentMemoryType.String,
      ),
      '{"recentLow":"2026-12-09"}',
    );
  });
}
