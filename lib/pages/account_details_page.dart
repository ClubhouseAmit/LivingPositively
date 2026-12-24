import 'dart:async';

import 'package:flutter/material.dart' hide Text;
import 'package:mazilon/design_system/tokens/color_tokens.dart';
import 'package:mazilon/design_system/tokens/spacing.dart';
import 'package:mazilon/design_system/widgets/button.dart';
import 'package:mazilon/design_system/widgets/lp_text_field.dart';
import 'package:mazilon/design_system/widgets/text.dart';
import 'package:mazilon/features/auth/data/deletion_verification_repository.dart';
import 'package:mazilon/features/user_settings/ui/account_details_view_model.dart';
import 'package:mazilon/l10n/app_localizations.dart';
import 'package:url_launcher/url_launcher.dart';

class AccountDetailsPage extends StatefulWidget {
  const AccountDetailsPage({
    required this.createModel,
    required this.onDone,
    super.key,
  });

  final AccountDetailsViewModel Function() createModel;
  final VoidCallback onDone;

  @override
  State<AccountDetailsPage> createState() => _AccountDetailsPageState();
}

class _AccountDetailsPageState extends State<AccountDetailsPage> {
  late final _model = widget.createModel();
  final _password = TextEditingController();

  @override
  void dispose() {
    _password.dispose();
    _model.dispose();
    super.dispose();
  }

  void _verify() {
    FocusScope.of(context).unfocus();
    final password = _password.text;
    _password.clear();
    unawaited(_model.verify(password));
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: _model,
    builder: _buildPage,
  );

  Widget _buildPage(BuildContext context, Widget? child) {
    final strings = AppLocalizations.of(context)!;
    return PopScope(
      canPop: _model.canPop,
      child: Scaffold(
        backgroundColor: context.colors.surfaceCanvas,
        appBar: AppBar(
          title: Text(strings.accountDetails, style: AppTextStyle.titleLarge),
          automaticallyImplyLeading: _model.canPop,
        ),
        body: SafeArea(
          child: Align(
            alignment: Alignment.topCenter,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 480),
              child: SingleChildScrollView(
                key: ValueKey(_model.step),
                padding: const EdgeInsets.all(AppSpacing.xxl),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: AppSpacing.lg,
                  children: [
                    if (_model.busy)
                      const Center(child: CircularProgressIndicator())
                    else if (_model.canLeave)
                      ..._account(strings)
                    else
                      ..._receipt(strings),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> _account(AppLocalizations strings) {
    final account = _model.identity;
    final provider = _model.provider;
    if (_model.step == DeletionStep.appleRecovery ||
        (provider == null && _model.needsAppleRecovery)) {
      return [
        Text(strings.deletionAppleRecovery),
        _support(strings),
        _back(strings),
      ];
    }
    if (account == null || provider == null) {
      return [Text(strings.deletionUnavailable), _back(strings)];
    }
    return [
      Directionality(
        textDirection: TextDirection.ltr,
        child: Text(account, style: AppTextStyle.titleSmall),
      ),
      const Divider(),
      if (_model.step == DeletionStep.details)
        Button(
          label: strings.deleteAccount,
          variant: ButtonVariant.secondary,
          onPressed: _model.begin,
        )
      else if (_model.step == DeletionStep.confirm) ...[
        _heading(strings.deletionConfirm),
        Text(strings.deletionWarning),
        Text(strings.deletionTiming),
        _back(strings),
        Button(
          label: strings.deletionConfirmAction,
          variant: ButtonVariant.destructive,
          onPressed: _model.confirm,
        ),
      ] else ...[
        _heading(strings.deletionSave),
        if (!_model.needsAppleRecovery) ...[
          Text(strings.deletionWarning),
          Text(strings.deletionCopies),
          Text(strings.deletionTiming),
        ],
        ..._verification(strings, provider),
        if (_model.needsAppleRecovery ||
            (_model.step == DeletionStep.verificationFailed &&
                provider == DeletionProvider.apple))
          _support(strings),
        _back(strings),
      ],
    ];
  }

  List<Widget> _verification(
    AppLocalizations strings,
    DeletionProvider provider,
  ) {
    final error = switch (_model.step) {
      DeletionStep.verificationFailed => strings.deletionVerifyFailed,
      DeletionStep.rejected => strings.deletionRejected,
      _ => null,
    };
    return [
      if (_model.needsAppleRecovery)
        Text(strings.deletionAppleRecovery)
      else
        Text(strings.deletionVerifyHint, style: AppTextStyle.titleSmall),
      if (error != null)
        Semantics(
          liveRegion: true,
          child: Text(error, color: context.colors.statusDanger),
        ),
      if (provider == DeletionProvider.password)
        LpTextField(
          controller: _password,
          label: strings.authPasswordHint,
          obscureText: true,
          autocorrect: false,
        ),
      Button(
        label: switch (provider) {
          DeletionProvider.password => strings.deletionVerify,
          DeletionProvider.google => strings.authGoogleButton,
          DeletionProvider.apple => strings.authAppleButton,
        },
        onPressed: _verify,
      ),
    ];
  }

  List<Widget> _receipt(AppLocalizations strings) {
    final message = switch (_model.step) {
      DeletionStep.unknown => strings.deletionUnknown,
      DeletionStep.cleanupFailed => strings.deletionCleanupFailed,
      DeletionStep.complete => strings.deletionComplete,
      _ => strings.deletionPending,
    };
    return [
      _heading(message),
      if (_model.step == DeletionStep.cleanupFailed)
        Button(label: strings.asyncRetryButton, onPressed: _model.retryCleanup),
      if (_model.step == DeletionStep.unknown) ...[
        Button(label: strings.deletionCheckStatus, onPressed: _model.check),
        _support(strings),
      ],
      if (_model.step == DeletionStep.pending ||
          _model.step == DeletionStep.complete)
        Button(
          label: strings.deletionDone,
          variant: ButtonVariant.secondary,
          onPressed: widget.onDone,
        ),
    ];
  }

  Widget _support(AppLocalizations strings) => Button(
    label: strings.deletionContactSupport,
    variant: ButtonVariant.secondary,
    onPressed: () => unawaited(
      launchUrl(
        Uri.parse(
          Localizations.localeOf(context).languageCode == 'he'
              ? 'https://hebsite.livepositively.club/Support'
              : 'https://engsite.livepositively.club/support',
        ),
      ),
    ),
  );

  Widget _heading(String title) => Semantics(
    header: true,
    liveRegion: true,
    child: Text(title, style: AppTextStyle.titleLarge),
  );

  Widget _back(AppLocalizations strings) => Button(
    label: strings.deletionBack,
    variant: ButtonVariant.secondary,
    onPressed: () => _model.canPop
        ? Navigator.of(context).maybePop()
        : _model.returnToUncertain(),
  );
}
