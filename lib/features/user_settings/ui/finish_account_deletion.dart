import 'package:flutter/painting.dart';
import 'package:get_it/get_it.dart';
import 'package:mazilon/features/auth/data/account_deletion_repository.dart';
import 'package:mazilon/features/auth/data/auth_repository.dart';
import 'package:mazilon/features/intro_video/data/intro_video_repository.dart';
import 'package:mazilon/features/notifications/data/notification_repository.dart';
import 'package:mazilon/features/user_settings/data/deleted_account_repository.dart';
import 'package:mazilon/util/userInformation.dart';

/// Never reactivate reminders as compensation after the server accepts.
/// Keep the marker until all steps succeed so a restart can resume them.
Future<void> finishAccountDeletion(UserInformation userInfo, String uid) async {
  const deletion = AccountDeletionRepository();
  await deletion.requireAcceptance(uid);
  if (userInfo.userId.isNotEmpty && userInfo.userId != uid) {
    throw StateError('Account changed during deletion');
  }
  final memory = userInfo.service;
  const DeletedAccountRepository().invalidatePendingWrites();
  final reminders = NotificationRepository.forService(memory);
  await reminders.stopForDeletion();
  await reminders.forgetDeletedAccount(uid);
  await deletion.requireAcceptance(uid);
  if (AuthService.registeredUser != null) {
    await AuthService.signOut();
  }
  // Startup recovery can get here before the login state was read.
  if (GetIt.instance.isRegistered<IntroVideoRepository>()) {
    await GetIt.instance<IntroVideoRepository>().hydrate();
  }
  await userInfo.reset(userInfo.localeName);
  await deletion.requireAcceptance(uid);
  await const DeletedAccountRepository().erase(memory, uid);
  PaintingBinding.instance.imageCache
    ..clear()
    ..clearLiveImages();
  await deletion.finishLocalCleanup(uid);
}
