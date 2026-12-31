@TestOn('vm')
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mazilon/features/intro_video/data/intro_video_repository.dart';
import 'package:mazilon/features/notifications/data/notification_models.dart';
import 'package:mazilon/features/notifications/data/notification_repository.dart';
import 'package:mazilon/features/user_settings/data/deleted_account_repository.dart';
import 'package:mazilon/util/async/logger_service.dart';
import 'package:mazilon/util/async/persistent_memory_service.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Logger extends Mock implements IncidentLoggerService {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  const repository = DeletedAccountRepository();
  late SharedPreferencesService memory;
  late SharedPreferences prefs;
  late Directory documents;
  late Directory temporary;

  setUp(() async {
    SharedPreferences.setMockInitialValues({
      'userId': 'alice',
      'userSelectionPersonalPlan-1': ['entry'],
      'thankYous': ['guest entry'],
      'mood_medicine.snapshot.v1': 'journal',
      'remember_to_breathe.snapshot.v1': 'session',
      'friendsSavedPhoneNumbers': ['number'],
      'accountDeletion.inFlight': 'receipt',
      'locale': 'he',
    });
    prefs = await SharedPreferences.getInstance();
    memory = SharedPreferencesService();
    GetIt.instance.registerSingleton<IncidentLoggerService>(_Logger());
    documents = await Directory.systemTemp.createTemp('deletion_test_');
    temporary = await Directory('${documents.path}/cache').create();
  });

  tearDown(() async {
    await GetIt.instance.reset();
    await documents.delete(recursive: true);
  });

  test(
    'unlabelled guest entries and app images follow the active UID',
    () async {
      final copy = File('${documents.path}/1720000000000_1.png');
      final export = File('${documents.path}/export.png');
      final manifest = File('${documents.path}/imagePaths.txt');
      await copy.writeAsString('copy');
      await export.writeAsString('export');
      await manifest.writeAsString(
        '/old/sandbox/1720000000000_1.png\n${export.path}',
      );
      final orphan = await File('${documents.path}/1720000000001.jpg').create();
      final share = await File('${temporary.path}/התוכנית שלי1720000000000.pdf')
          .create();
      final kept = await File('${temporary.path}/other.pdf').create();
      await repository.erase(
        memory,
        'alice',
        directory: documents,
        temporary: temporary,
      );
      expect(await orphan.exists(), isFalse);
      expect(await share.exists(), isFalse);
      expect(await kept.exists(), isTrue);
      expect(await copy.exists(), isFalse);
      expect(await manifest.exists(), isFalse);
      expect(await export.exists(), isTrue);
      expect(prefs.getKeys(), {'locale', 'accountDeletion.inFlight'});
      await repository.erase(
        memory,
        'alice',
        directory: documents,
        temporary: temporary,
      );
      expect(await export.exists(), isTrue);
    },
  );

  test('the used intro video chance belongs to the install', () async {
    await prefs.setBool(IntroVideoRepository.chanceUsedKey, true);
    await repository.erase(
      memory,
      'alice',
      directory: documents,
      temporary: temporary,
    );
    expect(prefs.getBool(IntroVideoRepository.chanceUsedKey), isTrue);
  });

  test('an explicit different owner protects both storage and files', () async {
    final manifest = File('${documents.path}/imagePaths.txt');
    await manifest.writeAsString('entry');
    await expectLater(
      repository.erase(memory, 'bob', directory: documents),
      throwsStateError,
    );
    expect(await manifest.exists(), isTrue);
    expect(prefs.getStringList('thankYous'), ['guest entry']);
  });

  test('corrupt reminder copies do not prevent local cleanup', () async {
    await prefs.setString('notificationPreferences', '{');
    await prefs.setString('notificationReminderSettings', '[');
    final reminders = NotificationRepository.forService(memory);
    await reminders.forgetDeletedAccount('alice');
    expect(reminders.preferences, isEmpty);
    expect(prefs.getString('locale'), 'he');
  });

  for (final corruptPrimary in [true, false]) {
    test(
      'preserves other reminders when primary corruption is $corruptPrimary',
      () async {
        final reminders = NotificationRepository.forService(memory);
        await reminders.activateAccount('bob');
        await reminders.setPreference(
          'default',
          const NotificationPreference(hour: 8, minute: 15),
        );
        await reminders.activateAccount('alice');
        await reminders.setPreference(
          'default',
          const NotificationPreference(hour: 12, minute: 30),
        );
        if (corruptPrimary) {
          await prefs.setString('notificationPreferences', '{');
        }
        await reminders.forgetDeletedAccount('alice');
        expect(reminders.preferences, isEmpty);
        for (final key in [
          'notificationPreferences',
          'notificationReminderSettings',
        ]) {
          expect(prefs.getString(key) ?? '', isNot(contains('alice')));
        }
        await reminders.activateAccount('bob');
        expect(reminders.getPreference('default')?.hour, 8);
      },
    );
  }
}
