part of '../../../pages/auth_page.dart';

/// Sign-up with email. Figma has none yet; it follows `01 - Email Sign In`.
class _SignupForm extends StatefulWidget {
  final Future<void> Function(User user) onSuccess;
  final VoidCallback onBack;
  final ValueChanged<bool> onBusy;
  final VoidCallback onLogin;

  const _SignupForm({
    super.key,
    required this.onSuccess,
    required this.onBack,
    required this.onBusy,
    required this.onLogin,
  });

  @override
  State<_SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends LPExtendedState<_SignupForm> {
  bool _isLoading = false;
  String? _errorMessage;

  /// Field errors ("Required", an invalid email), as on the sign-in view.
  String? _emailError;
  String? _passwordError;

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    // The result shows below the fold; the open keyboard would hide it.
    FocusScope.of(context).unfocus();
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    if (email.isEmpty || password.isEmpty) {
      setState(() {
        _errorMessage = null;
        _emailError = email.isEmpty ? appLocale.authFieldRequired : null;
        _passwordError = password.isEmpty ? appLocale.authFieldRequired : null;
      });
      return;
    }

    setState(_clearFieldErrors);
    if (password != _confirmPasswordController.text) {
      setState(() => _errorMessage = appLocale.authErrorPasswordMismatch);
      return;
    }
    if (password.length < 6) {
      setState(() => _errorMessage = appLocale.authErrorWeakPassword);
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });
    widget.onBusy(true);
    try {
      final result = await AuthService.signUpWithEmail(email, password);
      if (_nameController.text.trim().isNotEmpty) {
        try {
          await result.user?.updateDisplayName(_nameController.text.trim());
          await result.user?.reload();
        } catch (error, stackTrace) {
          // The Firebase account already exists at this point. A best-effort
          // profile update must not strand the user at a non-retryable
          // email-already-in-use sign-up form.
          await reportAuthenticationError(error, stackTrace);
        }
      }
      final user = result.user ?? AuthService.currentUser;
      if (user == null) {
        throw StateError('Created Firebase account has no user.');
      }
      await widget.onSuccess(user);
    } catch (error, stackTrace) {
      await reportAuthenticationError(error, stackTrace);
      if (mounted) {
        final key = AuthService.localizedError(error);
        final message = _resolveError(appLocale, key);
        setState(() {
          if (key == 'authErrorInvalidEmail') {
            _emailError = message;
          } else {
            _errorMessage = message;
          }
        });
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
      widget.onBusy(false);
    }
  }

  void _clearFieldErrors() {
    _emailError = null;
    _passwordError = null;
  }

  void _onFieldChanged(String _) {
    if (_emailError != null || _passwordError != null) {
      setState(_clearFieldErrors);
    }
  }

  @override
  Widget build(BuildContext context) {
    final clearLabel = MaterialLocalizations.of(context).clearButtonTooltip;
    return ListView(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.xxl),
      children: [
        _EmailHeader(
          title: appLocale.authSignupTab,
          onBack: _isLoading ? null : widget.onBack,
        ),
        const SizedBox(height: AppSpacing.xxxl),
        LpTextField(
          clearIcon: PhosphorIconsFill.xCircle,
          clearLabel: clearLabel,
          autocorrect: false,
          controller: _nameController,
          label: appLocale.authNameHint,
        ),
        const SizedBox(height: _AuthLayout.fieldGap),
        LpTextField(
          clearIcon: PhosphorIconsFill.xCircle,
          clearLabel: clearLabel,
          autocorrect: false,
          controller: _emailController,
          label: appLocale.authEmailFieldLabel,
          keyboardType: TextInputType.emailAddress,
          errorText: _emailError,
          icon: _emailError == null ? null : PhosphorIconsFill.warning,
          onChanged: _onFieldChanged,
        ),
        SizedBox(height: _fieldGapBelow(_emailError)),
        LpTextField(
          clearIcon: PhosphorIconsFill.xCircle,
          clearLabel: clearLabel,
          autocorrect: false,
          controller: _passwordController,
          label: appLocale.authPasswordHint,
          obscureText: true,
          errorText: _passwordError,
          icon: _passwordError == null ? null : PhosphorIconsFill.warning,
          onChanged: _onFieldChanged,
        ),
        SizedBox(height: _fieldGapBelow(_passwordError)),
        LpTextField(
          clearIcon: PhosphorIconsFill.xCircle,
          clearLabel: clearLabel,
          autocorrect: false,
          controller: _confirmPasswordController,
          label: appLocale.authConfirmPasswordHint,
          obscureText: true,
        ),
        const SizedBox(height: _AuthLayout.fieldsToActions),
        LpButton(
          label: appLocale.authSignupButton,
          variant: LpButtonVariant.emphasis,
          onPressed: _isLoading ? null : _submit,
        ),
        const SizedBox(height: AppSpacing.xl),
        Center(
          child: LpButton(
            label: appLocale.authLoginTab,
            variant: LpButtonVariant.textAccent,
            onPressed: _isLoading ? null : widget.onLogin,
          ),
        ),
        if (_isLoading || _errorMessage != null) ...[
          const SizedBox(height: _AuthLayout.fieldsToActions),
          _AuthStatus(isLoading: _isLoading, errorMessage: _errorMessage),
        ],
        const SizedBox(height: AppSpacing.lg),
      ],
    );
  }
}
