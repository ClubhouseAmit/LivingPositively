import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:mazilon/features/notifications/data/local_notification_service.dart';

/// Connects FCM message streams to the notification lifecycle callbacks.
final class FcmMessageListener {
  StreamSubscription<RemoteMessage>? _opens;
  final _earlyIds = <String>{};
  String? _initialId;
  bool _started = false;
  bool _initialResolved = false;
  bool _disposed = false;

  // A paused subscription retains broadcast taps until the first frame.
  void bufferOpens(
    Stream<RemoteMessage> messages,
    void Function(RemoteMessage) onOpened,
    void Function(Object, StackTrace) onFailure,
  ) {
    if (_opens != null) return;
    _opens = messages.listen((message) {
      final id = message.messageId;
      if (id != null) {
        if (id == _initialId) return;
        if (!_initialResolved && !_earlyIds.add(id)) return;
      }
      onOpened(message);
    }, onError: onFailure)..pause();
  }

  Future<void> startOpens({
    required Future<RemoteMessage?> Function()? getInitialMessage,
    required void Function(RemoteMessage message) onOpened,
    required void Function(Object error, StackTrace stackTrace) onFailure,
  }) async {
    if (_started) return;
    _started = true;
    _opens?.resume();
    try {
      final message = await getInitialMessage?.call();
      if (message == null || _disposed) return;
      _initialId = message.messageId;
      if (!_earlyIds.contains(_initialId)) onOpened(message);
    } catch (error, stackTrace) {
      if (!_disposed) onFailure(error, stackTrace);
    } finally {
      _initialResolved = true;
      _earlyIds.clear();
    }
  }

  void dispose() {
    _disposed = true;
    unawaited(_opens?.cancel());
  }

  static void register({
    required Future<void> Function(String token) onTokenRefresh,
    required void Function(Object error, StackTrace stackTrace) onFailure,
  }) {
    LocalNotificationService.listenForForegroundMessages(onFailure);
    FirebaseMessaging.instance.onTokenRefresh.listen(
      (token) => unawaited(onTokenRefresh(token)),
    );
  }
}
