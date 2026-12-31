import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:fake_cloud_firestore/fake_cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mazilon/features/intro_video/data/intro_video_repository.dart';

import '../../helpers/widget_test_scaffold.dart';

class _BrokenFirestore extends Fake implements FirebaseFirestore {
  @override
  CollectionReference<Map<String, dynamic>> collection(String _) =>
      throw FirebaseException(plugin: 'cloud_firestore', code: 'internal');
}

const _marker = IntroVideoRepository.chanceUsedKey;

void main() {
  late FakePersistentMemoryService memory;

  setUp(() => memory = FakePersistentMemoryService());

  Future<IntroVideoRepository> launch() async {
    final repository = IntroVideoRepository(memory);
    await repository.hydrate();
    return repository;
  }

  test('a fresh install gets the step once', () async {
    final repository = await launch();
    expect(repository.stepPending, isFalse);

    repository.passLogin(showStep: true);
    expect(repository.stepPending, isTrue);

    repository.finishStep();
    repository.passLogin(showStep: true);
    expect(repository.stepPending, isFalse);
  });

  test('closing the app during the step uses up the chance', () async {
    (await launch()).passLogin(showStep: true);
    await pumpEventQueue();

    final relaunched = await launch();
    expect(relaunched.stepPending, isFalse);
    relaunched.passLogin(showStep: true);
    expect(relaunched.stepPending, isFalse);
  });

  test('a bypass uses up the chance too', () async {
    final repository = await launch();
    repository
      ..passLogin(showStep: false)
      ..passLogin(showStep: true);
    expect(repository.stepPending, isFalse);
  });

  for (final key in [
    'authDecisionMade',
    'loggedIn',
    'enteredBefore',
    'hasFilled',
  ]) {
    test('an updated install with $key never shows the step', () async {
      memory.store[key] = true;
      final repository = await launch();
      expect(memory.store[_marker], isTrue);

      // Sign-out, data reset and account deletion all clear the login state.
      memory.store.remove(key);
      repository.passLogin(showStep: true);
      expect(repository.stepPending, isFalse);

      final relaunched = await launch();
      relaunched.passLogin(showStep: true);
      expect(relaunched.stepPending, isFalse);
    });
  }

  test('the marker is written again after a data reset', () async {
    final repository = await launch();
    repository.passLogin(showStep: true);
    await pumpEventQueue();
    await memory.reset();
    await repository.restoreMarkerAfterReset();

    final relaunched = await launch();
    relaunched.passLogin(showStep: true);
    expect(relaunched.stepPending, isFalse);
  });

  test('a reset before the login screen was passed keeps the chance', () async {
    final repository = await launch();
    await repository.restoreMarkerAfterReset();
    expect(memory.store.containsKey(_marker), isFalse);
  });

  test('unreadable storage means no step', () async {
    memory.onRead = (_, _) => throw StateError('storage unavailable');
    final repository = await launch();
    repository.passLogin(showStep: true);
    expect(repository.stepPending, isFalse);
  });

  test('a failed marker write does not stop the step', () async {
    final repository = await launch();
    memory.onPersist = (_, _, _) => throw StateError('storage full');
    repository.passLogin(showStep: true);
    await pumpEventQueue();
    expect(repository.stepPending, isTrue);
  });

  test('nothing is shown before the saved state was read', () {
    final repository = IntroVideoRepository(memory)..passLogin(showStep: true);
    expect(repository.stepPending, isFalse);
  });

  test('a failed content read is reported and leaves the defaults', () async {
    final logger = registerTestServices().logger;
    addTearDown(resetTestServices);
    final config = await loadIntroVideoConfig(_BrokenFirestore());
    expect(config.onboardingEnabled, isTrue);
    expect(config.defaultVideoId, 'DudnTRCNONQ');
    expect(logger.captured.single, isA<FirebaseException>());
  });

  test('remote content is read from every IntroVideo document', () async {
    final firestore = FakeFirebaseFirestore();
    expect((await loadIntroVideoConfig(firestore)).onboardingEnabled, isTrue);

    final collection = firestore.collection('IntroVideo');
    await collection.add({'onboardingEnabled': false});
    await collection.add({'videoIdDefault': 'englishVide'});

    final config = await loadIntroVideoConfig(firestore);
    expect(config.onboardingEnabled, isFalse);
    expect(config.defaultVideoId, 'englishVide');
    expect(config.hebrewVideoId, 'jAlcO3xol0c');
  });
}
