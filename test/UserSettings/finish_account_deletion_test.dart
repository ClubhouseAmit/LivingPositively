@TestOn('vm')
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mazilon/features/intro_video/data/intro_video_repository.dart';
import 'package:mazilon/features/notifications/data/fcm_service.dart';
import 'package:mazilon/features/user_settings/ui/finish_account_deletion.dart';
import 'package:mazilon/util/async/persistent_memory_service.dart';
import 'package:mazilon/util/userInformation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../helpers/widget_test_scaffold.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const paths = MethodChannel('plugins.flutter.io/path_provider');
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  late Directory documents;

  setUp(() async {
    registerTestServices();
    FcmService.debugCancelAllLegacyLocalNotificationsOverride = () async {};
    documents = await Directory.systemTemp.createTemp('deletion_test_');
    messenger.setMockMethodCallHandler(paths, (_) async => documents.path);
  });

  tearDown(() async {
    FcmService.resetForTesting();
    messenger.setMockMethodCallHandler(paths, null);
    resetTestServices();
    await documents.delete(recursive: true);
  });

  test('a deletion resumed at startup, before the saved login state was read, '
      'still uses up the intro video', () async {
    SharedPreferences.setMockInitialValues({
      'userId': 'alice',
      'loggedIn': true,
      'authDecisionMade': true,
      'accountDeletion.inFlight': jsonEncode({
        'uid': 'alice',
        'accepted': true,
      }),
    });
    final prefs = await SharedPreferences.getInstance();
    final memory = SharedPreferencesService();
    GetIt.instance.registerSingleton<IntroVideoRepository>(
      IntroVideoRepository(memory),
    );

    await finishAccountDeletion(
      UserInformation(service: memory, userId: 'alice', localeName: 'en'),
      'alice',
    );
    expect(prefs.getBool('loggedIn'), isNot(true));

    final relaunched = IntroVideoRepository(memory);
    await relaunched.hydrate();
    relaunched.passLogin(showStep: true);
    expect(relaunched.stepPending, isFalse);
  });
}
