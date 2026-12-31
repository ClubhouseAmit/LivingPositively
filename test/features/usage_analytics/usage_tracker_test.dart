import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mazilon/features/personal_plan/data/phone_models.dart';
import 'package:mazilon/features/usage_analytics/data/usage_page.dart';
import 'package:mazilon/features/usage_analytics/data/usage_tracker.dart';
import 'package:mazilon/main.dart' show MyApp;
import 'package:mazilon/util/async/analytics_service.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/widget_test_scaffold.dart';

final class _FailingAnalytics implements AnalyticsService {
  _FailingAnalytics({required this.sync});
  final bool sync;

  @override
  Future<void> init() async {}

  @override
  Future<void> trackEvent(String name, [Map<String, dynamic>? properties]) =>
      sync
      ? throw StateError('no analytics')
      : Future<void>.error(StateError('no network'));
}

PhonePageData _phones() => PhonePageData(
  key: 'PhonePage',
  phoneNames: [],
  phoneNumbers: [],
  header: '',
  subTitle: '',
  midTitle: '',
  phoneNameTitle: '',
  phoneNumberTitle: '',
  savedPhoneNames: [],
  savedPhoneNumbers: [],
  phoneDescription: [],
);

void main() {
  late DateTime now;
  late NoopAnalyticsService analytics;

  void wait(int seconds) => now = now.add(Duration(seconds: seconds));

  /// What was sent, such as `Page closed home 20`.
  List<String> sent() => [
    for (final event in analytics.events)
      [event.key, ...?event.value?.values].join(' '),
  ];

  setUp(() {
    now = DateTime(2026, 12, 31, 9);
    UsageTracker.debugClock = () => now;
    analytics = registerTestServices().analytics;
  });

  tearDown(() async {
    UsageTracker.debugClock = DateTime.now;
    await GetIt.instance.reset();
  });

  group('MyApp sessions', () {
    Future<void> inApp(
      WidgetTester tester,
      Future<void> Function() body,
    ) async {
      SharedPreferences.setMockInitialValues({});
      final phones = _phones();
      await pumpWithProviders(
        tester,
        ChangeNotifierProvider<PhonePageData>.value(
          value: phones,
          child: const MyApp(),
        ),
      );
      await body();
      await tester.pumpWidget(const SizedBox.shrink());
      await tester.pump(const Duration(seconds: 10));
      phones.dispose();
      tester.binding.resetInternalState();
    }

    void go(WidgetTester tester, List<AppLifecycleState> states) =>
        states.forEach(tester.binding.handleAppLifecycleStateChanged);

    testWidgets('a cold start sends one start', (tester) async {
      await inApp(tester, () async {
        // Android reports the first resume after the app is built.
        go(tester, [AppLifecycleState.resumed]);
        expect(sent(), ['Session started']);
      });
    });

    testWidgets('a short interruption is part of the session', (tester) async {
      await inApp(tester, () async {
        go(tester, [AppLifecycleState.resumed]);
        wait(30);
        go(tester, [AppLifecycleState.inactive]);
        wait(5);
        go(tester, [AppLifecycleState.resumed]);
        wait(25);
        go(tester, [
          AppLifecycleState.inactive,
          AppLifecycleState.hidden,
          AppLifecycleState.paused,
        ]);
        expect(sent(), ['Session started', 'Session Ended 60']);
      });
    });

    testWidgets('returning from the background starts another', (tester) async {
      await inApp(tester, () async {
        go(tester, [AppLifecycleState.resumed]);
        wait(10);
        go(tester, [
          AppLifecycleState.inactive,
          AppLifecycleState.hidden,
          AppLifecycleState.paused,
        ]);
        wait(600);
        go(tester, [
          AppLifecycleState.hidden,
          AppLifecycleState.inactive,
          AppLifecycleState.resumed,
        ]);
        wait(7);
        go(tester, [AppLifecycleState.inactive, AppLifecycleState.hidden]);
        go(tester, [AppLifecycleState.paused, AppLifecycleState.detached]);
        expect(sent(), [
          'Session started',
          'Session Ended 10',
          'Session started',
          'Session Ended 7',
        ]);
      });
    });

    testWidgets('a start in the background waits for the foreground', (
      tester,
    ) async {
      go(tester, [AppLifecycleState.inactive, AppLifecycleState.hidden]);
      go(tester, [AppLifecycleState.paused]);
      await inApp(tester, () async {
        expect(sent(), isEmpty);
        go(tester, [
          AppLifecycleState.hidden,
          AppLifecycleState.inactive,
          AppLifecycleState.resumed,
        ]);
        // Nothing is drawn in the background, so the app is built only now.
        await tester.pump();
        expect(sent(), ['Session started']);
      });
    });
  });

  group('page visits', () {
    test('close the page that was left and count its seconds', () {
      usageTracker
        ..startSession()
        ..startAt(UsagePage.home);
      wait(4);
      usageTracker.showPage(UsagePage.sos);
      wait(20);
      usageTracker.showPage(UsagePage.home);
      expect(sent(), [
        'Session started',
        'Page opened home',
        'Page closed home 4',
        'Page opened sos',
        'Page closed sos 20',
        'Page opened home',
      ]);
    });

    test('belong to one session', () {
      usageTracker
        ..startSession()
        ..startAt(UsagePage.wellnessTools);
      wait(30);
      usageTracker.endSession();
      wait(600);
      usageTracker.startSession();
      wait(5);
      usageTracker.endSession();
      expect(sent(), [
        'Session started',
        'Page opened wellness_tools',
        'Page closed wellness_tools 30',
        'Session Ended 30',
        'Session started',
        'Page opened wellness_tools',
        'Page closed wellness_tools 5',
        'Session Ended 5',
      ]);
    });

    test('are not negative when the clock moves back', () {
      usageTracker
        ..startSession()
        ..startAt(UsagePage.home);
      wait(-3600);
      usageTracker.endSession();
      expect(sent(), contains('Page closed home 0'));
      expect(sent(), contains('Session Ended 0'));
    });

    for (final sync in [true, false]) {
      test('ignore analytics that fail, sync: $sync', () async {
        await GetIt.instance.unregister<AnalyticsService>();
        GetIt.instance.registerSingleton<AnalyticsService>(
          _FailingAnalytics(sync: sync),
        );
        final errors = <Object>[];
        await runZonedGuarded(() async {
          usageTracker
            ..startSession()
            ..startAt(UsagePage.sos)
            ..endSession();
          await Future<void>.delayed(Duration.zero);
        }, (error, _) => errors.add(error));
        expect(errors, isEmpty);
      });
    }
  });
}
