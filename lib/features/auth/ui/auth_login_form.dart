part of '../../../pages/auth_page.dart';

/// Figma `01 - Email Sign In` and its `error` frame.
class _LoginForm extends StatefulWidget {
  final Future<void> Function(User user) onSuccess;
  final VoidCallback onBack;
  final ValueChanged<bool> onBusy;
  final VoidCallback onSignup;

  const _LoginForm({
    super.key,
    required this.onSuccess,
    required this.onBack,
    required this.onBusy,
    required this.onSignup,
  });

  @override
  State<_LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends LPExtendedState<_LoginForm> {
  bool _isLoading = false;
  String? _errorMessage;

  /// Figma `error` frame: the field's own error. Empty marks it red with no
  /// message (wrong email or password marks both, and the alert explains).
  String? _emailError;
  String? _passwordError;

  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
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

    setState(() {
      _isLoading = true;
      _errorMessage = null;
      _clearFieldErrors();
    });
    widget.onBusy(true);
    try {
      final result = await AuthService.signInWithEmail(email, password);
      final user = result.user ?? AuthService.currentUser;
      if (user == null) {
        throw StateError('Signed-in Firebase account has no user.');
      }
      await widget.onSuccess(user);
    } catch (error, stackTrace) {
      await reportAuthenticationError(error, stackTrace);
      if (mounted) {
        setState(() => _showError(AuthService.localizedError(error)));
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
      widget.onBusy(false);
    }
  }

  void _showError(String? key) {
    final message = _resolveError(appLocale, key);
    switch (key) {
      case 'authErrorInvalidEmail':
        _emailError = message;
      case 'authErrorUserNotFound':
        _emailError = '';
        _passwordError = '';
        _errorMessage = message;
      default:
        _errorMessage = message;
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
          title: appLocale.authEmailSignIn,
          onBack: _isLoading ? null : widget.onBack,
        ),
        const SizedBox(height: AppSpacing.xxxl),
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
        const SizedBox(height: _AuthLayout.fieldsToActions),
        LpButton(
          label: appLocale.authLoginButton,
          variant: LpButtonVariant.emphasis,
          icon: PhosphorIcons.arrowRight, // points left in Hebrew, as in Figma
          iconPosition: LpIconPosition.end,
          onPressed: _isLoading ? null : _submit,
        ),
        const SizedBox(height: AppSpacing.xl),
        Center(
          child: LpButton(
            label: appLocale.authForgotPassword,
            variant: LpButtonVariant.text,
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ForgotPasswordPage()),
            ),
          ),
        ),
        // shortcut: Figma has no sign-up screen (designer question 4), so
        // sign-up is this same layout, reached from here. Replace with its
        // design when there is one.
        Center(
          child: LpButton(
            label: appLocale.authSignupTab,
            variant: LpButtonVariant.textAccent,
            onPressed: _isLoading ? null : widget.onSignup,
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
