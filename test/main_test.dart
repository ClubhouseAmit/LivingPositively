import 'dart:async';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mazilon/features/notifications/data/fcm_service.dart';
import 'package:mazilon/main.dart' show bootstrapApp;

void main() {
  group('bootstrapApp', () {
    test(
      'should buffer native iOS taps after binding and before Firebase',
      () async {
        // A widget test would install the binding before startup runs.
        expect(BindingBase.debugBindingType(), isNull);
        debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
        final calls = <String>[];
        final opens = StreamController<RemoteMessage>.broadcast(
          onListen: () {
            expect(
              ServicesBinding.instance.defaultBinaryMessenger,
              isA<BinaryMessenger>(),
            );
            calls.add('listen');
          },
        );
        addTearDown(() async {
          debugDefaultTargetPlatformOverride = null;
          FcmService.resetForTesting();
          await opens.close();
        });
        FcmService.debugOpenedMessagesOverride = opens.stream;

        await bootstrapApp(
          firebaseInitializer: () async => calls.add('firebase'),
          locatorSetup: () => calls.add('locator'),
        );

        expect(calls, [if (!kIsWeb) 'listen', 'firebase', 'locator']);
      },
    );
  });
}
