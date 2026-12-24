import 'package:firebase_auth/firebase_auth.dart';
import 'package:mazilon/features/auth/data/account_deletion_repository.dart';
import 'package:mazilon/features/auth/data/auth_repository.dart';

enum DeletionProvider { password, google, apple }

/// Pins the session displayed in Settings across both provider and server calls.
class DeletionVerificationRepository {
  DeletionVerificationRepository(this.uid);

  final String uid;
  String? _appleCode;
  Stopwatch? _verified;
  DeletionProvider? _verifiedWith;
  bool _appleRevoked = false;

  User? get _active {
    final user = AuthService.registeredUser;
    if (uid.isEmpty || user == null || user.isAnonymous || user.uid != uid) {
      return null;
    }
    return user;
  }

  String? get identity {
    final user = _active;
    if (user == null) return null;
    final email = user.email;
    return email == null || email.isEmpty ? user.uid : email;
  }

  bool get needsAppleRecovery =>
      !AuthService.isAppleSignInAvailable &&
      (_active?.providerData.any((info) => info.providerId == 'apple.com') ??
          false);

  DeletionProvider? get provider {
    final user = _active;
    if (user == null) return null;
    final linked = user.providerData.map((info) => info.providerId);
    if (linked.contains('apple.com') && AuthService.isAppleSignInAvailable) {
      return DeletionProvider.apple;
    }
    if (linked.contains('password') && (user.email?.isNotEmpty ?? false)) {
      return DeletionProvider.password;
    }
    if (linked.contains('google.com') && AuthService.isGoogleSignInAvailable) {
      return DeletionProvider.google;
    }
    return null;
  }

  void discard() {
    _verified = null;
    _verifiedWith = null;
    _appleCode = null;
    _appleRevoked = false;
  }

  Future<bool> verify(String password) async {
    discard();
    final user = _active;
    final method = provider;
    if (user == null || method == null) return false;
    final UserCredential result;
    switch (method) {
      case DeletionProvider.password:
        if (password.isEmpty) return false;
        result = await user.reauthenticateWithCredential(
          EmailAuthProvider.credential(email: user.email!, password: password),
        );
      case DeletionProvider.apple:
        result = await user.reauthenticateWithProvider(AppleAuthProvider());
      case DeletionProvider.google:
        final account = await AuthService.requestGoogleAccount();
        final token = account?.authentication.idToken;
        if (token == null || token.isEmpty || _active == null) return false;
        result = await user.reauthenticateWithCredential(
          GoogleAuthProvider.credential(idToken: token),
        );
    }
    if (result.user?.uid != uid || provider != method) return false;
    if (method == DeletionProvider.apple) {
      final code = result.additionalUserInfo?.authorizationCode;
      if (code == null || code.isEmpty) return false;
      _appleCode = code;
    }
    // A second linked method verifies ownership for recovery only.
    if (needsAppleRecovery) return true;
    _verifiedWith = method;
    _verified = Stopwatch()..start();
    return true;
  }

  /// Keeps recent proof for a deliberate retry in the same session.
  Future<DeletionStatus> confirm(AccountDeletionRepository repository) async {
    final proof = _verified;
    final method = _verifiedWith;
    final code = _appleCode;
    if (needsAppleRecovery ||
        proof == null ||
        proof.elapsed >= const Duration(minutes: 5) ||
        method == null ||
        provider != method) {
      return DeletionStatus.none;
    }
    if (method == DeletionProvider.apple && code == null) {
      return DeletionStatus.none;
    }
    final user = _active;
    if (user == null || provider != method) return DeletionStatus.none;
    _appleCode = null;
    final status = await repository.submit(user, appleCode: code);
    _appleRevoked =
        method == DeletionProvider.apple && status != DeletionStatus.none;
    return status;
  }

  Future<DeletionStatus?> retry(AccountDeletionRepository repository) async {
    final method = _verifiedWith;
    if (needsAppleRecovery ||
        _verified == null ||
        _verified!.elapsed >= const Duration(minutes: 5) ||
        method == null ||
        provider != method ||
        (method == DeletionProvider.apple && !_appleRevoked)) {
      discard();
      return null;
    }
    final user = _active;
    if (user == null) return null;
    return repository.retry(user, appleRevoked: _appleRevoked);
  }
}
