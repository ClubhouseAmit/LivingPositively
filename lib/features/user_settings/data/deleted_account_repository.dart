import 'dart:io';

import 'package:get_it/get_it.dart';
import 'package:mazilon/features/mood_medicine/data/mood_medicine_store.dart';
import 'package:mazilon/features/remember_to_breathe/data/breathing_store.dart';
import 'package:mazilon/util/async/persistent_memory_service.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Only these unscoped fields follow the active account. Reminder ownership
/// and other accounts' snapshots are handled by NotificationRepository.
final class DeletedAccountRepository {
  const DeletedAccountRepository();

  void invalidatePendingWrites() {
    if (GetIt.instance.isRegistered<BreathingStore>()) {
      GetIt.instance<BreathingStore>().invalidatePendingWrites();
    }
  }

  static const _keys = {
    'userId',
    'loggedIn',
    'authDecisionMade',
    'email',
    'displayName',
    'disclaimerConfirmed',
    'enteredBefore',
    'hasFilled',
    'gender',
    'age',
    'binary',
    'location',
    'name',
    'thankYous',
    'dates',
    'positiveTraits',
    'customCategories',
    'customCategoryTitles',
    'customCategoryDescriptions',
    'customCategoriesLegacyCommit',
    'feelGoodImageRotations',
    'customReminder',
    'legacyDefaultReminderEnabled',
    'fcmDefaultReminderMigrated',
    'notificationHour',
    'notificationMinute',
    'mood_medicine.snapshot.v1',
    'mood_medicine.card_days.v1',
    'remember_to_breathe.snapshot.v1',
  };

  bool _personal(String key) =>
      _keys.contains(key) ||
      key.startsWith('userSelection') ||
      key.startsWith('selectionSourcesPersonalPlan-') ||
      key.startsWith('addedStrings') ||
      key.startsWith('reminder_debug_') ||
      key.endsWith('SavedPhoneNames') ||
      key.endsWith('SavedPhoneNumbers');

  Future<void> erase(
    PersistentMemoryService memory,
    String uid, {
    Directory? directory,
    Directory? temporary,
  }) async {
    if (uid.isEmpty) throw StateError('Missing deletion identity');
    if (GetIt.instance.isRegistered<MoodMedicineStore>()) {
      await GetIt.instance<MoodMedicineStore>().drainPendingWrites();
    }
    // Drain already queued model writes, including the empty reset snapshots.
    await memory.readSnapshot(const {});
    final prefs = await SharedPreferences.getInstance();
    await prefs.reload();
    final owner = prefs.getString('userId') ?? '';
    if (owner.isNotEmpty && owner != uid) {
      throw StateError('Local owner changed');
    }
    await _removeCopies(
      directory ?? await getApplicationDocumentsDirectory(),
      RegExp(
        r'^(?:imagePaths\.txt|\d{13}(?:_\d+)?\.(?:jpg|jpeg|png|webp|gif|heic|heif|bmp))$',
        caseSensitive: false,
      ),
    );
    await _removeCopies(
      temporary ?? await getTemporaryDirectory(),
      RegExp(r'^התוכנית שלי\d{13}\.pdf$'),
    );
    for (final key in prefs.getKeys().where(_personal)) {
      if (!await prefs.remove(key)) {
        await prefs.reload();
        throw StateError('Local cleanup incomplete');
      }
    }
  }

  Future<void> _removeCopies(Directory directory, RegExp generated) async {
    // A crash between copying an image and updating its manifest can leave
    // orphaned copies. Match the writers' filenames only in their app folder.
    await for (final file in directory.list(followLinks: false)) {
      if (file is File && generated.hasMatch(file.uri.pathSegments.last)) {
        await file.delete();
      }
    }
  }
}
