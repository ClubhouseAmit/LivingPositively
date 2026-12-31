@TestOn('vm')
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mazilon/features/user_settings/ui/finish_account_deletion.dart';
import 'package:mazilon/features/user_settings/ui/user_settings_account_actions.dart';
import 'package:mazilon/util/async/analytics_service.dart';
import 'package:mazilon/util/async/persistent_memory_service.dart';
import 'package:mazilon/util/userInformation.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../helpers/widget_test_scaffold.dart';

final class _IdentityAnalytics extends NoopAnalyticsService
    implements AnalyticsIdentity {
  int resets = 0;

  @override
  Future<void> resetIdentity() async => resets++;
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _IdentityAnalytics analytics;
  late UserSettingsAccountActions actions;

  setUp(() async {
    final services = registerTestServices();
    analytics = _IdentityAnalytics();
    await GetIt.instance.unregister<AnalyticsService>();
    GetIt.instance.registerSingleton<AnalyticsService>(analytics);
    actions = UserSettingsAccountActions(
      imagePickerService: services.picker,
      invalidatePendingWrites: () {},
      resetPhoneData: () {},
    );
  });

  tearDown(() => GetIt.instance.reset());

  test('resetting data gives a new identity', () async {
    final memory = FakePersistentMemoryService();
    await actions.resetData(UserInformation(service: memory));
    expect(analytics.resets, 1);
  });

  test('signing out keeps the identity', () async {
    final memory = FakePersistentMemoryService();
    await actions.signOut(UserInformation(service: memory));
    expect(analytics.resets, 0);
  });

  test('deleting the account gives a new identity', () async {
    SharedPreferences.setMockInitialValues({
      'userId': 'synthetic-account',
      'accountDeletion.inFlight': jsonEncode({
        'uid': 'synthetic-account',
        'accepted': true,
      }),
    });
    final folder = Directory.systemTemp.createTempSync('identity_reset_test_');
    addTearDown(() => folder.deleteSync(recursive: true));
    AndroidFlutterLocalNotificationsPlugin.registerWith();
    const reminders = MethodChannel(
      'dexterous.com/flutter/local_notifications',
    );
    const paths = MethodChannel('plugins.flutter.io/path_provider');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          ..setMockMethodCallHandler(paths, (_) async => folder.path)
          ..setMockMethodCallHandler(reminders, (_) async => null);
    addTearDown(
      () => messenger
        ..setMockMethodCallHandler(paths, null)
        ..setMockMethodCallHandler(reminders, null),
    );

    await finishAccountDeletion(
      UserInformation(service: SharedPreferencesService()),
      'synthetic-account',
    );
    expect(analytics.resets, 1);
  });
}
