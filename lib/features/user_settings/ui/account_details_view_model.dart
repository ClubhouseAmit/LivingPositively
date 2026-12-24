import 'package:flutter/foundation.dart';
import 'package:mazilon/features/auth/data/account_deletion_repository.dart';
import 'package:mazilon/features/auth/data/deletion_verification_repository.dart';
import 'package:mazilon/features/user_settings/ui/finish_account_deletion.dart';
import 'package:mazilon/util/userInformation.dart';

enum DeletionStep {
  details,
  verify,
  verificationFailed,
  appleRecovery,
  confirm,
  rejected,
  unknown,
  cleanupFailed,
  pending,
  complete,
}

class AccountDetailsViewModel extends ChangeNotifier {
  AccountDetailsViewModel(
    this._user, {
    this.repository = const AccountDeletionRepository(),
    this.cleanup = finishAccountDeletion,
    String? recoveryUid,
  }) : _recovery = recoveryUid != null,
       _unresolved = recoveryUid != null,
       _verification = DeletionVerificationRepository(
         recoveryUid ?? _user.userId,
       ),
       _step = recoveryUid == null
           ? DeletionStep.details
           : DeletionStep.unknown;

  final UserInformation _user;
  final AccountDeletionRepository repository;
  final Future<void> Function(UserInformation, String) cleanup;
  final DeletionVerificationRepository _verification;
  final bool _recovery;
  bool _unresolved;

  DeletionStep _step;
  DeletionStep get step => _step;
  bool _busy = false;
  bool get busy => _busy;
  bool _disposed = false;
  bool _complete = false;

  String? get identity =>
      (_recovery || (_user.loggedIn && _user.userId == _verification.uid))
      ? _verification.identity
      : null;
  DeletionProvider? get provider =>
      identity == null ? null : _verification.provider;

  bool get needsAppleRecovery =>
      identity != null && _verification.needsAppleRecovery;

  bool get canLeave =>
      !_busy &&
      switch (step) {
        DeletionStep.unknown ||
        DeletionStep.cleanupFailed ||
        DeletionStep.pending ||
        DeletionStep.complete => false,
        _ => true,
      };

  bool get canPop => canLeave && !_unresolved;

  void returnToUncertain() {
    if (_unresolved && !_busy) {
      _verification.discard();
      _update(DeletionStep.unknown);
    }
  }

  void _update(DeletionStep next, {bool busy = false}) {
    if (next == DeletionStep.unknown) _unresolved = true;
    if (_disposed) {
      _verification.discard();
      return;
    }
    _step = next;
    _busy = busy;
    notifyListeners();
  }

  void begin() {
    if (step == DeletionStep.details && provider != null) {
      _update(DeletionStep.verify);
    }
  }

  Future<void> verify(String password) async {
    if (_busy ||
        provider == null ||
        !const {
          DeletionStep.verify,
          DeletionStep.verificationFailed,
          DeletionStep.rejected,
        }.contains(step)) {
      return;
    }
    _update(DeletionStep.verify, busy: true);
    try {
      final verified = await _verification.verify(password);
      if (!verified || identity == null) {
        _update(DeletionStep.verificationFailed);
      } else {
        _update(
          needsAppleRecovery
              ? DeletionStep.appleRecovery
              : DeletionStep.confirm,
        );
      }
    } catch (_) {
      _update(DeletionStep.verificationFailed);
    }
  }

  Future<void> confirm() async {
    if (_busy || step != DeletionStep.confirm) return;
    if (identity == null) {
      _verification.discard();
      _update(
        await repository.pendingUid() == null
            ? DeletionStep.rejected
            : DeletionStep.unknown,
      );
      return;
    }
    _update(step, busy: true);
    final DeletionStatus status;
    try {
      status = await _verification.confirm(repository);
    } catch (_) {
      // A persistence failure can happen on either side of the HTTP call.
      try {
        final pending = await repository.pendingUid();
        _update(pending == null ? DeletionStep.rejected : DeletionStep.unknown);
      } catch (_) {
        _update(DeletionStep.unknown);
      }
      return;
    }
    await _resolve(status);
  }

  Future<void> check() async {
    if (_busy ||
        (step != DeletionStep.unknown && step != DeletionStep.pending)) {
      return;
    }
    if (step == DeletionStep.pending) return;
    _update(DeletionStep.unknown, busy: true);
    try {
      final status = await _verification.retry(repository);
      if (status == null && identity != null && provider != null) {
        _update(DeletionStep.verify);
      } else if (status == null || status == DeletionStatus.none) {
        _update(DeletionStep.unknown);
      } else {
        await _resolve(status);
      }
    } catch (_) {
      _update(DeletionStep.unknown);
    }
  }

  Future<void> _resolve(DeletionStatus status) async {
    switch (status) {
      case DeletionStatus.none:
        _update(
          await repository.pendingUid() == null
              ? DeletionStep.rejected
              : DeletionStep.unknown,
        );
      case DeletionStatus.unknown:
        _unresolved = true;
        _update(DeletionStep.unknown);
      case DeletionStatus.pending || DeletionStatus.complete:
        _unresolved = false;
        _complete = status == DeletionStatus.complete;
        await _finish();
    }
  }

  Future<void> retryCleanup() async {
    if (!_busy && step == DeletionStep.cleanupFailed) {
      _update(step, busy: true);
      await _finish();
    }
  }

  Future<void> _finish() async {
    try {
      await cleanup(_user, _verification.uid);
      _update(_complete ? DeletionStep.complete : DeletionStep.pending);
    } catch (_) {
      _update(DeletionStep.cleanupFailed);
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _verification.discard();
    super.dispose();
  }
}
