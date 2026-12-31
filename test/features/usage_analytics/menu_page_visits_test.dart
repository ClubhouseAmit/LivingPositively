// Opens every main page from every place that leads to it, through the real
// Menu, and checks the visits that are sent.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_models.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_store.dart';
import 'package:mazilon/features/mood_medicine/ui/mood_medicine_view_model.dart';
import 'package:mazilon/features/remember_to_breathe/data/breathing_photo_importer.dart';
import 'package:mazilon/features/remember_to_breathe/data/breathing_store.dart';
import 'package:mazilon/features/remember_to_breathe/ui/breathing_view_model.dart';
import 'package:mazilon/features/usage_analytics/data/approved_events.dart';
import 'package:mazilon/features/usage_analytics/data/usage_page.dart';
import 'package:mazilon/features/usage_analytics/data/usage_tracker.dart';
import 'package:mazilon/l10n/app_localizations_en.dart';
import 'package:mazilon/pages/home_page.dart';
import 'package:mazilon/util/appInformation.dart';
import 'package:mazilon/util/async/global_enums.dart';
import 'package:mazilon/util/userInformation.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../helpers/widget_test_scaffold.dart';
import '../../MenuTest/TestMenu.dart';
import '../../MenuTest/test_data.dart';
import '../../../test_support/contract_persistent_memory_service.dart';
import '../mood_medicine/mood_medicine_view_model_factory.dart';

void main() {
  final strings = AppLocalizationsEn();
  late NoopAnalyticsService analytics;
  late MoodMedicineViewModel mood;
  late bool dailyPrompt;

  setUp(() {
    final services = registerTestServices();
    analytics = services.analytics;
    dailyPrompt = false;
    PackageInfo.setMockInitialValues(
      appName: 'Mazilon',
      packageName: 'mazilon',
      version: '1.0.0',
      buildNumber: '1',
      buildSignature: '',
    );
    GetIt.instance.registerFactory<BreathingViewModel>(
      () => BreathingViewModel(
        BreathingStore(services.memory),
        photoImporter: BreathingPhotoImporter(services.picker),
      ),
    );
  });

  tearDown(() => GetIt.instance.reset());

  /// The visits since the last call, such as `+sos` for opened and `-sos`.
  List<String> visits() {
    final result = [
      for (final event in analytics.events)
        if (event.key.startsWith('Page '))
          '${event.key == 'Page opened' ? '+' : '-'}${event.value!['page']}',
    ];
    analytics.events.clear();
    return result;
  }

  Future<void> openMenu(WidgetTester tester) async {
    final today = DateTime.now();
    final memory = ContractPersistentMemoryService(
      initialValues: {
        if (!dailyPrompt)
          MoodMedicineStore.snapshotKey: MoodMedicineSnapshot(
            entries: [
              MoodMedicineEntry(
                id: 'today',
                occurredAtUtc: today.toUtc(),
                localDayKey: moodMedicineLocalDayKey(today),
                mood: 3,
              ),
            ],
          ).encode(),
      },
    );
    final app = AppInformation();
    getData(app);
    usageTracker.startSession();
    await tester.pumpWidget(
      getMenuForTests(
        UserInformation()
          ..gender = 'other'
          ..localeName = 'en',
        app,
        locale: const Locale('en'),
        moodMedicineViewModelFactory: () =>
            mood = moodMedicineViewModelForTests(memory),
      ),
    );
    await tester.pumpAndSettle();
  }

  Future<void> tap(WidgetTester tester, Finder finder) async {
    await tester.tap(finder);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  }

  Future<void> back(WidgetTester tester) async {
    await tester.binding.handlePopRoute();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));
  }

  Future<void> fromHome(WidgetTester tester, PagesCode page) async {
    tester
        .widget<Home>(find.byType(Home))
        .changeCurrentIndex(tester.element(find.byType(Home)), page);
    await tester.pump();
  }

  testWidgets('the bottom bar, SOS and Android Back', (tester) async {
    await openMenu(tester);
    expect(visits(), ['+home']);
    for (final (String key, UsagePage page) in [
      ('bottomNavMyPlan', UsagePage.personalPlan),
      ('bottomNavFeelGood', UsagePage.feelGood),
      ('bottomNavSupportTools', UsagePage.wellnessTools),
    ]) {
      await tap(tester, find.byKey(Key(key)));
      expect(visits(), ['-home', '+${page.id}']);
      await tap(tester, find.byKey(Key(key)));
      expect(visits(), isEmpty, reason: 'the open page was chosen again');
      await tap(tester, find.byKey(const Key('bottomNavHome')));
      expect(visits(), ['-${page.id}', '+home']);
    }
    await tap(tester, find.byType(FloatingActionButton));
    expect(visits(), ['-home', '+sos']);
    await back(tester);
    expect(visits(), ['-sos', '+home']);
  });

  testWidgets('the buttons on Home', (tester) async {
    await openMenu(tester);
    visits();
    final sections = find.byKey(const Key('dashedListTitleTapTarget'));
    final home = find.byType(Home);
    for (final (Finder button, UsagePage page) in [
      (
        find.descendant(
          of: home,
          matching: find.text(strings.moodMedicineViewInsights),
        ),
        UsagePage.moodTracker,
      ),
      (
        find.byKey(const Key('personalPlanHeaderTitle')),
        UsagePage.personalPlan,
      ),
      (sections.first, UsagePage.gratitudeJournal),
      (sections.last, UsagePage.qualitiesList),
    ]) {
      await tester.ensureVisible(button);
      await tester.pump();
      await tap(tester, button);
      expect(visits(), ['-home', '+${page.id}']);
      await back(tester);
      expect(visits(), ['-${page.id}', '+home']);
    }
  });

  testWidgets('the menu', (tester) async {
    await openMenu(tester);
    visits();
    for (final (String label, UsagePage page) in [
      (strings.homePageAbout('other'), UsagePage.about),
      (strings.notifications('other'), UsagePage.reminders),
      (strings.breathingTitle, UsagePage.breathing),
      (strings.moodMedicineQuickCheckIn, UsagePage.moodTracker),
      (strings.settings('other'), UsagePage.settings),
    ]) {
      await tap(tester, find.byKey(const Key('mainMenuButton')));
      await tap(tester, find.widgetWithText(MenuItemButton, label));
      expect(visits(), ['-home', '+${page.id}'], reason: label);
      await back(tester);
      expect(visits(), ['-${page.id}', '+home'], reason: label);
    }
  });

  testWidgets('Settings from the menu dialog', (tester) async {
    await openMenu(tester);
    tester
        .widget<Home>(find.byType(Home))
        .openMainMenu(tester.element(find.byType(Home)));
    await tester.pumpAndSettle();
    visits();
    await tap(
      tester,
      find.widgetWithText(MenuItemButton, strings.settings('other')),
    );
    expect(visits(), ['-home', '+settings']);
    await back(tester);
    expect(visits(), ['-settings', '+home']);
  });

  testWidgets('leaving the main screen from Settings opens no page', (
    tester,
  ) async {
    await openMenu(tester);
    await tap(tester, find.byKey(const Key('mainMenuButton')));
    await tap(
      tester,
      find.widgetWithText(MenuItemButton, strings.settings('other')),
    );
    visits();
    // As after signing out or resetting: a first-use screen replaces all.
    tester
        .state<NavigatorState>(find.byType(Navigator).first)
        .pushAndRemoveUntil<void>(
          MaterialPageRoute<void>(builder: (_) => const Scaffold()),
          (_) => false,
        )
        .ignore();
    await tester.pumpAndSettle();
    expect(visits(), isEmpty);
    // The main screen appears again.
    usageTracker.startAt(UsagePage.home);
    expect(visits(), ['-settings', '+home']);
  });

  testWidgets('the daily check-in that opens by itself', (tester) async {
    dailyPrompt = true;
    await openMenu(tester);
    expect(visits(), ['+home', '-home', '+mood_tracker']);
  });

  testWidgets('a saved check-in is in no event', (tester) async {
    await openMenu(tester);
    await fromHome(tester, PagesCode.MoodMedicinePage);
    await tester.pumpAndSettle();
    mood
      ..selectMood(4)
      ..toggleEmotion('lonely')
      ..toggleActivity('music')
      ..setJournalNote('synthetic private note');
    expect(await mood.saveCheckIn(), isTrue);
    await tester.pumpAndSettle();
    await back(tester);

    expect(analytics.events, isNotEmpty);
    for (final event in analytics.events) {
      expect(approvedAnalyticsEvents, contains(event.key));
      expect(
        approvedAnalyticsEvents[event.key],
        containsAll(event.value?.keys ?? const <String>[]),
      );
      final String values = '${event.value?.values}'.toLowerCase();
      for (final secret in ['lonely', 'music', 'synthetic', 'note']) {
        expect(values, isNot(contains(secret)));
      }
    }
    expect(
      analytics.events.map((event) => event.key).toSet(),
      {
        'Session started',
        'Page opened',
        'Page closed',
        'Viewed Mood Medicine Insights',
      },
    );
  });

  test('all 12 pages have the agreed names', () {
    expect(UsagePage.values.map((page) => page.id), [
      'home',
      'personal_plan',
      'gratitude_journal',
      'qualities_list',
      'sos',
      'about',
      'reminders',
      'feel_good',
      'wellness_tools',
      'mood_tracker',
      'breathing',
      'settings',
    ]);
    expect(
      {for (final page in PagesCode.values) UsagePage.of(page)},
      UsagePage.values.toSet()..remove(UsagePage.settings),
    );
  });
}
