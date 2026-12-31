import 'package:flutter_test/flutter_test.dart';
import 'package:get_it/get_it.dart';
import 'package:mazilon/features/intro_video/data/intro_video_repository.dart';
import 'package:mazilon/features/user_settings/ui/user_settings_account_actions.dart';
import 'package:mazilon/util/userInformation.dart';

import '../../../helpers/widget_test_scaffold.dart';

final class _FailingAccountActivationMemory
    extends FakePersistentMemoryService {
  _FailingAccountActivationMemory() {
    onPersist = (key, _, _) {
      if (key == 'notificationPreferences') {
        throw StateError('notification storage unavailable');
      }
    };
  }
}

void main() {
  group('UserSettingsAccountActions', () {
    late TestServiceLocators services;
    late UserSettingsAccountActions actions;
    late UserInformation user;

    setUp(() {
      services = registerTestServices(locale: 'en');
      actions = UserSettingsAccountActions(
        imagePickerService: services.picker,
        invalidatePendingWrites: () {},
        resetPhoneData: () {},
      );
      user = UserInformation(
        service: _FailingAccountActivationMemory(),
        loggedIn: true,
        userId: 'account-a',
        localeName: 'en',
      );
    });

    tearDown(resetTestServices);

    for (final loggedIn in [false, true]) {
      test('a data reset keeps the used intro video chance '
          '(signed in: $loggedIn)', () async {
        final memory = FakePersistentMemoryService();
        final introVideo = IntroVideoRepository(memory);
        await introVideo.hydrate();
        introVideo.passLogin(showStep: false);
        GetIt.instance.registerSingleton<IntroVideoRepository>(introVideo);
        await actions.resetData(
          UserInformation(
            service: memory,
            loggedIn: loggedIn,
            userId: loggedIn ? 'account-a' : '',
            localeName: 'en',
          ),
        );

        final relaunched = IntroVideoRepository(memory);
        await relaunched.hydrate();
        relaunched.passLogin(showStep: true);
        expect(relaunched.stepPending, isFalse);
        expect(memory.store[IntroVideoRepository.chanceUsedKey], isTrue);
      });
    }

    test(
      'should return null when account activation cannot be persisted',
      () async {
        expect(await actions.signOut(user), isNull);
        await Future<void>.delayed(Duration.zero);

        expect(user.loggedIn, isTrue);
        expect(
          services.logger.captured,
          contains(
            isA<StateError>().having(
              (error) => error.message,
              'message',
              'notification storage unavailable',
            ),
          ),
        );
      },
    );

    test(
      'should report and rethrow account activation failure on reset',
      () async {
        await expectLater(
          actions.resetData(user),
          throwsA(
            isA<StateError>().having(
              (error) => error.message,
              'message',
              'notification storage unavailable',
            ),
          ),
        );
        await Future<void>.delayed(Duration.zero);

        expect(user.loggedIn, isTrue);
        expect(services.logger.captured, hasLength(1));
      },
    );
  });
}
