import 'dart:convert';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:http/http.dart' as http;
import 'package:mazilon/features/auth/data/auth_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum DeletionStatus { none, unknown, pending, complete }

class AccountDeletionRepository {
  const AccountDeletionRepository({
    this.client,
    this.currentUser,
    this.onOffline,
  });

  final http.Client? client;
  final User? Function()? currentUser;
  final void Function()? onOffline;
  static const _marker = 'accountDeletion.inFlight';
  static const _timeout = Duration(seconds: 15);

  User? get _current =>
      currentUser == null ? AuthService.registeredUser : currentUser!();

  Future<DeletionStatus> submit(User user, {String? appleCode}) async {
    if (user.isAnonymous || user.uid.isEmpty || _current?.uid != user.uid) {
      throw StateError('Account changed before deletion');
    }
    final prefs = await SharedPreferences.getInstance();
    final previous = await pendingUid();
    if (previous != null && previous != user.uid) {
      throw StateError('Unresolved deletion for a different account');
    }
    final token = await user.getIdToken(previous == null).timeout(_timeout);
    if (token == null || token.isEmpty || _current?.uid != user.uid) {
      throw StateError('Account verification required');
    }
    if (appleCode != null) {
      await AuthService.revokeAppleAuthorization(appleCode).timeout(_timeout);
      if (_current?.uid != user.uid) return DeletionStatus.unknown;
    }
    return _send(user, token, prefs, previous != null, appleCode != null);
  }

  Future<DeletionStatus> retry(User user, {bool appleRevoked = false}) async {
    final prefs = await SharedPreferences.getInstance();
    if (await pendingUid() != user.uid || _current?.uid != user.uid) {
      return DeletionStatus.unknown;
    }
    final token = await user.getIdToken().timeout(_timeout);
    if (token == null || token.isEmpty || _current?.uid != user.uid) {
      return DeletionStatus.unknown;
    }
    return _send(user, token, prefs, true, appleRevoked);
  }

  Future<DeletionStatus> _send(
    User user,
    String token,
    SharedPreferences prefs,
    bool previouslyUncertain,
    bool appleRevoked,
  ) async {
    if (!previouslyUncertain) await _save(prefs, user.uid, accepted: false);
    if (_current?.uid != user.uid) return DeletionStatus.unknown;
    final transport = client ?? http.Client();
    try {
      final response = await transport
          .post(
            Uri.https(
              'us-central1-mezilondb.cloudfunctions.net',
              '/requestAccountDeletion',
            ),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $token',
            },
            body: jsonEncode({
              'confirm': true,
              if (appleRevoked) 'appleRevoked': true,
            }),
          )
          .timeout(_timeout);
      if (response.statusCode == 200) {
        final status = switch (jsonDecode(response.body)) {
          {'status': 'pending'} => DeletionStatus.pending,
          {'status': 'complete'} => DeletionStatus.complete,
          _ => DeletionStatus.unknown,
        };
        if (status == DeletionStatus.pending ||
            status == DeletionStatus.complete) {
          await _save(prefs, user.uid, accepted: true);
        }
        return status;
      }
      if (!previouslyUncertain &&
          const {400, 401, 403}.contains(response.statusCode)) {
        await _remove(prefs, _marker);
        return DeletionStatus.none;
      }
      return DeletionStatus.unknown;
    } on Exception {
      return DeletionStatus.unknown;
    } finally {
      if (client == null) transport.close();
    }
  }

  Future<String?> pendingUid() async {
    final raw = (await SharedPreferences.getInstance()).getString(_marker);
    if (raw == null) return null;
    return (jsonDecode(raw) as Map<String, dynamic>)['uid'] as String;
  }

  Future<String?> reconcile() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_marker);
    if (raw == null) return null;
    final record = jsonDecode(raw) as Map<String, dynamic>;
    if (record['accepted'] != true) {
      throw StateError('Awaiting confirmation of deletion');
    }
    return record['uid'] as String;
  }

  Future<void> requireAcceptance(String uid) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_marker);
    final record = raw == null ? null : jsonDecode(raw);
    if (uid.isEmpty || record?['uid'] != uid || record?['accepted'] != true) {
      throw StateError('Deletion is unconfirmed');
    }
    final active = _current?.uid;
    final previous = prefs.getString('userId');
    if ((active != null && active != uid) ||
        (previous != null && previous.isNotEmpty && previous != uid)) {
      throw StateError('Local account changed');
    }
  }

  Future<void> _save(
    SharedPreferences prefs,
    String uid, {
    required bool accepted,
  }) async {
    if (!await prefs.setString(
      _marker,
      jsonEncode({'uid': uid, 'accepted': accepted}),
    )) {
      await prefs.reload();
      throw StateError('Could not record deletion status');
    }
  }

  Future<void> _remove(SharedPreferences prefs, String key) async {
    if (!await prefs.remove(key)) {
      await prefs.reload();
      throw StateError('Could not clear deletion status');
    }
  }

  Future<void> finishLocalCleanup(String uid) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_marker);
    if (raw == null) return;
    final record = jsonDecode(raw) as Map<String, dynamic>;
    if (record['uid'] != uid || record['accepted'] != true) {
      throw StateError('Deletion is unconfirmed');
    }
    await _remove(prefs, _marker);
  }
}
