import 'dart:async';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart' show kIsWeb, visibleForTesting;
import 'package:flutter/material.dart' hide Text;
import 'package:get_it/get_it.dart';
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/design_system/widgets/lp_button.dart';
import 'package:mazilon/design_system/widgets/text.dart';
import 'package:mazilon/features/auth/data/account_deletion_repository.dart';
import 'package:mazilon/features/shell/ui/app_builder.dart';
import 'package:mazilon/features/shell/ui/app_time_format.dart';
import 'package:mazilon/features/user_settings/ui/account_details_view_model.dart';
import 'package:mazilon/features/user_settings/ui/finish_account_deletion.dart';
import 'package:mazilon/l10n/app_localizations.dart';
import 'package:mazilon/pages/account_details_page.dart';
import 'package:mazilon/util/userInformation.dart';
import 'package:provider/provider.dart';

/// Keeps unresolved requests separate from normal account startup.
class AccountDeletionGate extends StatefulWidget {
  const AccountDeletionGate({
    required this.child,
    required this.onReady,
    super.key,
  }) : createRepository = null;

  @visibleForTesting
  const AccountDeletionGate.forTesting({
    required this.child,
    required this.onReady,
    required this.createRepository,
    super.key,
  });

  final Widget child;
  final VoidCallback onReady;
  final AccountDeletionRepository Function(VoidCallback)? createRepository;

  static Future<void> trackHydration(
    BuildContext context,
    Future<void> hydration,
  ) => hydration;

  static void beforeSync(BuildContext context, VoidCallback sync) {
    final gate = context.findAncestorStateOfType<_AccountDeletionGateState>();
    if (kIsWeb || gate == null || gate._ready) sync();
  }

  @override
  State<AccountDeletionGate> createState() => _AccountDeletionGateState();
}

class _AccountDeletionGateState extends State<AccountDeletionGate> {
  late final _repository =
      widget.createRepository?.call(() {}) ?? const AccountDeletionRepository();
  bool _ready = false;
  bool _failed = false;
  String? _unresolved;

  @override
  void initState() {
    super.initState();
    if (!kIsWeb &&
        (widget.createRepository != null ||
            GetIt.instance.isRegistered<FirebaseAuth>())) {
      unawaited(_recover());
    } else {
      _ready = true;
      widget.onReady();
    }
  }

  Future<void> _recover() async {
    var accepted = false;
    try {
      final uid = await _repository.reconcile();
      if (uid != null) {
        accepted = true;
        await _repository.requireAcceptance(uid);
        if (!mounted) return;
        await finishAccountDeletion(context.read<UserInformation>(), uid);
      }
      if (!mounted) return;
      setState(() {
        _ready = true;
        _failed = false;
        _unresolved = null;
      });
      widget.onReady();
    } catch (_) {
      final uid = await _repository.pendingUid().catchError((Object _) => null);
      if (!mounted) return;
      setState(() {
        _unresolved = accepted ? null : uid;
        _failed = accepted || uid == null;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_ready) return widget.child;
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      builder: appBuilder,
      localizationsDelegates: appLocalizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: _unresolved == null
          ? Scaffold(
              body: SafeArea(child: Center(child: _loading())),
            )
          : AccountDetailsPage(
              createModel: () => AccountDetailsViewModel(
                context.read<UserInformation>(),
                repository: _repository,
                recoveryUid: _unresolved,
              ),
              onDone: _recover,
            ),
    );
  }

  Widget _loading() {
    if (!_failed) return const CircularProgressIndicator();
    return Builder(
      builder: (context) {
        final strings = AppLocalizations.of(context)!;
        return Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(strings.deletionCleanupFailed),
              LpButton(label: strings.asyncRetryButton, onPressed: _recover),
            ],
          ),
        );
      },
    );
  }
}
