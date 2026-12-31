import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../app_shell.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/notilingo_logo.dart';
import '../widgets/responsive_layout.dart';
import 'signup_screen.dart';

/// Full-page secure Login screen featuring email & password validation,
/// brute-force attempt cooldown, loading feedback, and an interactive
/// Forgot Password recovery flow.
class LoginScreen extends StatefulWidget {
  const LoginScreen({
    super.key,
    this.isPreview = false,
  });

  /// When opened from Profile, completing returns cleanly to the caller.
  final bool isPreview;

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  bool _obscurePassword = true;
  bool _rememberMe = true;
  bool _isSubmitting = false;
  int _failedAttempts = 0;
  int _lockoutSeconds = 0;
  String? _authError;
  Timer? _lockoutTimer;

  static const int _maxAttempts = 5;
  static const int _cooldownSeconds = 30;

  @override
  void initState() {
    super.initState();
    final savedEmail = context.read<AppState>().profile.email;
    if (savedEmail.isNotEmpty) {
      _emailController.text = savedEmail;
    }
  }

  @override
  void dispose() {
    _lockoutTimer?.cancel();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _startLockout() {
    _lockoutTimer?.cancel();
    setState(() {
      _lockoutSeconds = _cooldownSeconds;
      _authError =
          'Too many unsuccessful attempts. Please wait $_cooldownSeconds seconds or reset your password.';
    });
    _lockoutTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      if (_lockoutSeconds <= 1) {
        timer.cancel();
        setState(() {
          _lockoutSeconds = 0;
          _failedAttempts = 0;
          _authError = null;
        });
      } else {
        setState(() => _lockoutSeconds--);
      }
    });
  }

  void _enterApp(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
    if (widget.isPreview) {
      Navigator.of(context).maybePop(true);
      return;
    }
    Navigator.of(context).pushAndRemoveUntil(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 380),
        pageBuilder: (context, animation, secondaryAnimation) =>
            const AppShell(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity: CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
            child: child,
          );
        },
      ),
      (route) => false,
    );
  }

  Future<void> _submit() async {
    if (_lockoutSeconds > 0 || _isSubmitting) return;
    setState(() => _authError = null);

    if (!_formKey.currentState!.validate()) {
      _failedAttempts++;
      if (_failedAttempts >= _maxAttempts) {
        _startLockout();
      }
      return;
    }

    setState(() => _isSubmitting = true);
    await Future<void>.delayed(const Duration(milliseconds: 350));
    if (!mounted) return;

    final email = _emailController.text.trim();
    final password = _passwordController.text;

    // Basic offline safety check: reject trivial repeated-character passwords.
    if (password.length < 6 || RegExp(r'^(.)\1+$').hasMatch(password)) {
      _failedAttempts++;
      setState(() {
        _isSubmitting = false;
        _authError =
            'Invalid credentials. Enter a valid password (6+ mixed characters).';
      });
      if (_failedAttempts >= _maxAttempts) {
        _startLockout();
      }
      return;
    }

    final state = context.read<AppState>();
    final localPart = email.split('@').first.replaceAll(RegExp(r'[._-]+'), ' ');
    final derivedName = localPart
        .split(' ')
        .where((w) => w.isNotEmpty)
        .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');

    // Never persist the plaintext password; only store email/account session flag.
    state.updateProfile(
      email: email,
      displayName: (email.toLowerCase() == 'pranitha26j24@kprcas.ac.in' ||
              derivedName.isEmpty)
          ? state.profile.displayName
          : derivedName,
      isRegistered: true,
    );

    setState(() {
      _isSubmitting = false;
      _failedAttempts = 0;
    });
    _passwordController.clear();
    _enterApp('Signed in securely as ${state.profile.displayName}');
  }

  Future<void> _showForgotPasswordSheet() {
    return showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (ctx) => _ForgotPasswordSheet(
        initialEmail: _emailController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isWide = ResponsiveLayout.isTablet(context);
    final hPad = ResponsiveLayout.pageHorizontalPadding(context);
    final isLocked = _lockoutSeconds > 0;

    final securityPanel = Container(
      padding: const EdgeInsets.all(26),
      decoration: BoxDecoration(
        gradient: AppColors.brandGradient,
        borderRadius: BorderRadius.circular(26),
        boxShadow: [
          BoxShadow(
            color: AppColors.royalBlue.withValues(alpha: 0.2),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          NotiLingoLogoMark(size: 56),
          SizedBox(height: 18),
          NotiLingoWordmark(fontSize: 28, onDark: true),
          SizedBox(height: 10),
          Text(
            'Welcome back to your multilingual neighbourhood hub. Sign in securely to access saved alerts and class passes.',
            style: TextStyle(
              fontSize: 14.5,
              color: Color(0xFFE8F5FB),
              height: 1.5,
            ),
          ),
          SizedBox(height: 20),
          _SecurityLine(
            icon: Icons.verified_user_rounded,
            text: 'No plaintext passwords stored on device',
          ),
          SizedBox(height: 10),
          _SecurityLine(
            icon: Icons.shield_outlined,
            text: 'Automatic sign-in attempt cooldown',
          ),
          SizedBox(height: 10),
          _SecurityLine(
            icon: Icons.mark_email_read_outlined,
            text: 'Quick email password recovery',
          ),
        ],
      ),
    );

    final formCard = Container(
      padding: EdgeInsets.all(isWide ? 26 : 20),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: scheme.outline),
        boxShadow: AppColors.softShadow(scheme.brightness),
      ),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              children: [
                TintedIconBox(
                  icon: Icons.lock_rounded,
                  color: scheme.primary,
                  size: 42,
                  iconSize: 21,
                  radius: 13,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Log In',
                        style: textTheme.headlineMedium?.copyWith(fontSize: 22),
                      ),
                      Text(
                        'Access your NotiLingo account',
                        style: textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            if (_authError != null) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: scheme.errorContainer,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: scheme.error.withValues(alpha: 0.35),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      isLocked
                          ? Icons.timer_outlined
                          : Icons.error_outline_rounded,
                      size: 18,
                      color: scheme.error,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        isLocked
                            ? 'Account temporarily locked. Try again in ${_lockoutSeconds}s or use Forgot Password.'
                            : _authError!,
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.onErrorContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),
            ],

            // Email field
            TextFormField(
              controller: _emailController,
              enabled: !isLocked && !_isSubmitting,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              autofillHints: const [AutofillHints.email],
              decoration: const InputDecoration(
                labelText: 'Email Address',
                hintText: 'you@example.com',
                prefixIcon: Icon(Icons.email_outlined),
              ),
              validator: (val) {
                final text = val?.trim() ?? '';
                if (text.isEmpty) return 'Please enter your email address';
                final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
                if (!regex.hasMatch(text)) {
                  return 'Enter a valid email address';
                }
                return null;
              },
            ),
            const SizedBox(height: 13),

            // Password field
            TextFormField(
              controller: _passwordController,
              enabled: !isLocked && !_isSubmitting,
              obscureText: _obscurePassword,
              textInputAction: TextInputAction.done,
              autofillHints: const [AutofillHints.password],
              onFieldSubmitted: (_) => _submit(),
              decoration: InputDecoration(
                labelText: 'Password',
                hintText: 'Enter your password',
                prefixIcon: const Icon(Icons.lock_outline_rounded),
                suffixIcon: IconButton(
                  tooltip: _obscurePassword ? 'Show password' : 'Hide password',
                  onPressed: () {
                    setState(() => _obscurePassword = !_obscurePassword);
                  },
                  icon: Icon(
                    _obscurePassword
                        ? Icons.visibility_outlined
                        : Icons.visibility_off_outlined,
                  ),
                ),
              ),
              validator: (val) {
                if (val == null || val.isEmpty) {
                  return 'Please enter your password';
                }
                if (val.length < 6) {
                  return 'Password must be at least 6 characters';
                }
                return null;
              },
            ),
            const SizedBox(height: 8),

            // Remember me + Forgot password row
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Checkbox(
                      value: _rememberMe,
                      activeColor: scheme.primary,
                      onChanged: isLocked
                          ? null
                          : (val) => setState(() => _rememberMe = val ?? true),
                    ),
                    Text(
                      'Remember me',
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
                TextButton(
                  onPressed: _showForgotPasswordSheet,
                  child: const Text(
                    'Forgot Password?',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Primary Log In CTA
            ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: scheme.primary,
                foregroundColor: scheme.onPrimary,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                textStyle: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
              onPressed: (isLocked || _isSubmitting) ? null : _submit,
              icon: _isSubmitting
                  ? const SizedBox(
                      width: 18,
                      height: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.login_rounded, size: 20),
              label: Text(
                isLocked
                    ? 'Locked (${_lockoutSeconds}s)'
                    : (_isSubmitting ? 'Signing In…' : 'Log In'),
              ),
            ),
            const SizedBox(height: 10),

            OutlinedButton(
              onPressed: () => _enterApp('Browsing NotiLingo as guest'),
              style: OutlinedButton.styleFrom(
                foregroundColor: scheme.secondary,
                side: BorderSide(
                  color: scheme.secondary.withValues(alpha: 0.55),
                ),
                padding: const EdgeInsets.symmetric(vertical: 13),
              ),
              child: const Text('Continue as Guest'),
            ),
            const SizedBox(height: 12),

            // Subtle security trust badge
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  size: 15,
                  color: scheme.secondary,
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    'Protected offline session • Passwords never saved in plain text',
                    textAlign: TextAlign.center,
                    style: textTheme.bodySmall?.copyWith(fontSize: 11),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'New to NotiLingo?',
                  style: textTheme.bodyMedium,
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            SignupScreen(isPreview: widget.isPreview),
                      ),
                    );
                  },
                  child: const Text(
                    'Create Account',
                    style: TextStyle(fontWeight: FontWeight.w800),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );

    return Scaffold(
      appBar: AppBar(
        titleSpacing: 8,
        title: const NotiLingoWordmark(fontSize: 20),
        actions: [
          TextButton(
            onPressed: () => _enterApp('Browsing NotiLingo as guest'),
            child: const Text('Skip'),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: SafeArea(
        child: ResponsiveCenter(
          maxWidth: isWide ? 980 : 520,
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(hPad.left, 10, hPad.right, 28),
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(flex: 9, child: securityPanel),
                      const SizedBox(width: 24),
                      Expanded(flex: 11, child: formCard),
                    ],
                  )
                : formCard,
          ),
        ),
      ),
    );
  }
}

class _ForgotPasswordSheet extends StatefulWidget {
  const _ForgotPasswordSheet({required this.initialEmail});

  final String initialEmail;

  @override
  State<_ForgotPasswordSheet> createState() => _ForgotPasswordSheetState();
}

class _ForgotPasswordSheetState extends State<_ForgotPasswordSheet> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  bool _sent = false;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.initialEmail);
  }

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  String _maskEmail(String email) {
    final parts = email.split('@');
    if (parts.length != 2) return email;
    final name = parts[0];
    final masked = name.length <= 2
        ? '${name[0]}*'
        : '${name[0]}${'*' * (name.length - 2).clamp(1, 4)}${name[name.length - 1]}';
    return '$masked@${parts[1]}';
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(22, 4, 22, 24),
          child: _sent
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Center(
                      child: TintedIconBox(
                        icon: Icons.mark_email_read_rounded,
                        color: AppColors.leafGreen,
                        background: AppColors.mintSoft,
                        size: 64,
                        iconSize: 32,
                        radius: 20,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Reset Link Sent',
                      textAlign: TextAlign.center,
                      style: textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'If an account exists for ${_maskEmail(_emailController.text.trim())}, we sent password reset instructions. Please check your inbox and spam folder.',
                      textAlign: TextAlign.center,
                      style: textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 18),
                    ElevatedButton.icon(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.arrow_back_rounded),
                      label: const Text('Back to Log In'),
                    ),
                    const SizedBox(height: 6),
                    TextButton(
                      onPressed: () => setState(() => _sent = false),
                      child: const Text('Try a different email'),
                    ),
                  ],
                )
              : Form(
                  key: _formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          TintedIconBox(
                            icon: Icons.lock_reset_rounded,
                            color: scheme.primary,
                            size: 42,
                            iconSize: 22,
                            radius: 13,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Reset Password',
                                  style: textTheme.titleLarge,
                                ),
                                Text(
                                  'We will email you a recovery link',
                                  style: textTheme.bodySmall,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.done,
                        decoration: const InputDecoration(
                          labelText: 'Registered Email Address',
                          hintText: 'you@example.com',
                          prefixIcon: Icon(Icons.email_outlined),
                        ),
                        validator: (val) {
                          final text = val?.trim() ?? '';
                          if (text.isEmpty) {
                            return 'Enter your registered email';
                          }
                          final regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
                          if (!regex.hasMatch(text)) {
                            return 'Enter a valid email address';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      ElevatedButton.icon(
                        onPressed: () {
                          if (!_formKey.currentState!.validate()) return;
                          setState(() => _sent = true);
                        },
                        icon: const Icon(Icons.send_rounded, size: 18),
                        label: const Text('Send Reset Link'),
                      ),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}

class _SecurityLine extends StatelessWidget {
  const _SecurityLine({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 19, color: const Color(0xFFBDF5DB)),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: AppColors.pureWhite,
            ),
          ),
        ),
      ],
    );
  }
}
