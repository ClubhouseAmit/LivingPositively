import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:mazilon/features/auth/data/account_deletion_repository.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _User extends Mock implements User {}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late _User user;
  late User? current;
  late List<http.Request> requests;
  late Future<http.Response> Function(http.Request) respond;
  late AccountDeletionRepository repository;

  setUp(() {
    SharedPreferences.setMockInitialValues({'userId': 'alice'});
    user = _User();
    current = user;
    when(() => user.uid).thenReturn('alice');
    when(() => user.isAnonymous).thenReturn(false);
    when(() => user.getIdToken(true)).thenAnswer((_) async => 'token');
    when(() => user.getIdToken(false)).thenAnswer((_) async => 'token');
    requests = [];
    respond = (_) async => http.Response('{"status":"pending"}', 200);
    repository = AccountDeletionRepository(
      currentUser: () => current,
      client: MockClient((request) async {
        requests.add(request);
        return respond(request);
      }),
    );
  });

  test('saves acceptance and sends no receipt or watch', () async {
    expect(await repository.submit(user), DeletionStatus.pending);
    expect(jsonDecode(requests.single.body), {'confirm': true});
    expect(requests.single.headers['authorization'], 'Bearer token');
    expect(await repository.reconcile(), 'alice');
    await repository.requireAcceptance('alice');
    await repository.finishLocalCleanup('alice');
    expect(await repository.pendingUid(), isNull);
  });

  test(
    'unknown survives restart without requests and explicit retry succeeds',
    () async {
      respond = (_) async => throw http.ClientException('disconnected');
      expect(await repository.submit(user), DeletionStatus.unknown);
      final restarted = AccountDeletionRepository(
        currentUser: () => current,
        client: repository.client,
      );
      await expectLater(restarted.reconcile(), throwsStateError);
      expect(requests, hasLength(1));
      respond = (_) async => http.Response('{"status":"complete"}', 200);
      expect(await restarted.retry(user), DeletionStatus.complete);
      expect(requests, hasLength(2));
      await restarted.requireAcceptance('alice');
    },
  );

  test('rejection of an uncertain retry remains unknown', () async {
    respond = (_) async => http.Response('', 503);
    expect(await repository.submit(user), DeletionStatus.unknown);
    respond = (_) async => http.Response('', 401);
    expect(await repository.retry(user), DeletionStatus.unknown);
    expect(await repository.pendingUid(), 'alice');
    await expectLater(repository.requireAcceptance('alice'), throwsStateError);
  });

  test('first definitive rejection clears the marker', () async {
    respond = (_) async => http.Response('', 403);
    expect(await repository.submit(user), DeletionStatus.none);
    expect(await repository.pendingUid(), isNull);
  });

  test(
    'account switch blocks retry and preserves original pending state',
    () async {
      respond = (_) async => http.Response('', 503);
      await repository.submit(user);
      current = null;
      expect(await repository.retry(user), DeletionStatus.unknown);
      expect(requests, hasLength(1));
      expect(await repository.pendingUid(), 'alice');
    },
  );
}
