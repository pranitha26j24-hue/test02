import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../app_shell.dart';
import '../models/app_language.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/notilingo_logo.dart';
import '../widgets/responsive_layout.dart';
import 'login_screen.dart';

/// User Registration / Sign Up page collecting name, email, mobile number,
/// password (with live strength indicator), and preferred reading language.
class SignupScreen extends StatefulWidget {
  const SignupScreen({
    super.key,
    this.isPreview = false,
  });

  /// When opened from Profile, completing or skipping pops back smoothly.
  final bool isPreview;

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _mobileController = TextEditingController();
  final _passwordController = TextEditingController();

  late AppLanguage _preferredLanguage;
  late String _neighbourhood;
  bool _obscurePassword = true;
  bool _acceptedTerms = true;
  bool _showTermsError = false;

  @override
  void initState() {
    super.initState();
    final profile = context.read<AppState>().profile;
    _preferredLanguage = profile.preferredLanguage;
    _neighbourhood = profile.neighbourhood;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _mobileController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  double get _passwordStrength {
    final p = _passwordController.text;
    if (p.isEmpty) return 0;
    var score = 0.0;
    if (p.length >= 6) score += 0.30;
    if (p.length >= 10) score += 0.20;
    if (RegExp(r'[A-Z]').hasMatch(p)) score += 0.16;
    if (RegExp(r'[0-9]').hasMatch(p)) score += 0.17;
    if (RegExp(r'[^A-Za-z0-9]').hasMatch(p)) score += 0.17;
    return score.clamp(0.0, 1.0);
  }

  String get _strengthLabel {
    final s = _passwordStrength;
    if (s == 0) return 'Minimum 6 characters';
    if (s < 0.45) return 'Weak password';
    if (s < 0.78) return 'Good password';
    return 'Strong password';
  }

  Color _strengthColor(ColorScheme scheme) {
    final s = _passwordStrength;
    if (s == 0) return scheme.outline;
    if (s < 0.45) return AppColors.urgentCrimson;
    if (s < 0.78) return AppColors.skyBlue;
    return AppColors.leafGreen;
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

  void _submit() {
    setState(() => _showTermsError = !_acceptedTerms);
    if (!_formKey.currentState!.validate() || !_acceptedTerms) return;

    final state = context.read<AppState>();
    state.registerUser(
      name: _nameController.text,
      email: _emailController.text,
      mobileNumber: _mobileController.text,
      preferredLanguage: _preferredLanguage,
      neighbourhood: _neighbourhood,
    );

    _enterApp(
      'Welcome, ${_nameController.text.trim()}! Language set to ${_preferredLanguage.nativeName}.',
    );
  }

  Future<void> _openLogin() async {
    await Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => LoginScreen(isPreview: widget.isPreview),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isWide = ResponsiveLayout.isTablet(context);
    final hPad = ResponsiveLayout.pageHorizontalPadding(context);

    final brandAside = Container(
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
            'Create your free neighbourhood account to receive translated civic alerts and save class passes.',
            style: TextStyle(
              fontSize: 14.5,
              color: Color(0xFFE8F5FB),
              height: 1.5,
            ),
          ),
          SizedBox(height: 20),
          _BenefitLine(icon: Icons.verified_rounded, text: 'Instant alerts in 12 languages'),
          SizedBox(height: 10),
          _BenefitLine(icon: Icons.confirmation_number_rounded, text: 'One-tap class registration'),
          SizedBox(height: 10),
          _BenefitLine(icon: Icons.offline_pin_rounded, text: 'Offline-first saved passes'),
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
            Text(
              'Create Account',
              style: textTheme.headlineMedium?.copyWith(fontSize: 22),
            ),
            const SizedBox(height: 4),
            Text(
              'Join your neighbourhood on NotiLingo',
              style: textTheme.bodyMedium,
            ),
            const SizedBox(height: 18),

            // 1. Full Name
            TextFormField(
              controller: _nameController,
              textCapitalization: TextCapitalization.words,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Full Name',
                hintText: 'e.g., Pranitha Rao',
                prefixIcon: Icon(Icons.person_outline_rounded),
              ),
              validator: (val) {
                if (val == null || val.trim().isEmpty) {
                  return 'Please enter your full name';
                }
                if (val.trim().length < 2) {
                  return 'Name must be at least 2 characters';
                }
                return null;
              },
            ),
            const SizedBox(height: 13),

            // 2. Email Address
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Email Address',
                hintText: 'you@example.com',
                prefixIcon: Icon(Icons.email_outlined),
              ),
              validator: (val) {
                final text = val?.trim() ?? '';
                if (text.isEmpty) return 'Please enter your email address';
                final emailRegex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
                if (!emailRegex.hasMatch(text)) {
                  return 'Enter a valid email address';
                }
                return null;
              },
            ),
            const SizedBox(height: 13),

            // 3. Mobile Number
            TextFormField(
              controller: _mobileController,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'Mobile Number',
                hintText: 'e.g., +91 98765 43210',
                prefixIcon: Icon(Icons.phone_outlined),
              ),
              validator: (val) {
                final digits = (val ?? '').replaceAll(RegExp(r'\D'), '');
                if (digits.isEmpty) return 'Please enter your mobile number';
                if (digits.length < 7 || digits.length > 15) {
                  return 'Enter a valid mobile number (7–15 digits)';
                }
                return null;
              },
            ),
            const SizedBox(height: 13),

            // 4. Password with show/hide & strength bar
            TextFormField(
              controller: _passwordController,
              obscureText: _obscurePassword,
              textInputAction: TextInputAction.done,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: 'Password',
                hintText: 'Create a strong password',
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
                  return 'Please create a password';
                }
                if (val.length < 6) {
                  return 'Password must be at least 6 characters';
                }
                return null;
              },
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(999),
                    child: LinearProgressIndicator(
                      value: _passwordStrength,
                      minHeight: 5,
                      backgroundColor: scheme.surfaceContainerHighest,
                      valueColor: AlwaysStoppedAnimation<Color>(
                        _strengthColor(scheme),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Text(
                  _strengthLabel,
                  style: textTheme.bodySmall?.copyWith(
                    color: _passwordStrength == 0
                        ? scheme.onSurfaceVariant
                        : _strengthColor(scheme),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // 5. Preferred Language selector
            DropdownButtonFormField<AppLanguage>(
              initialValue: _preferredLanguage,
              decoration: const InputDecoration(
                labelText: 'Preferred Language',
                prefixIcon: Icon(Icons.translate_rounded),
              ),
              items: AppLanguage.values
                  .map(
                    (lang) => DropdownMenuItem(
                      value: lang,
                      child: Text(
                        lang.isRtl
                            ? '${lang.nativeName} (${lang.englishName} • RTL)'
                            : '${lang.nativeName} (${lang.englishName})',
                      ),
                    ),
                  )
                  .toList(),
              onChanged: (lang) {
                if (lang != null) setState(() => _preferredLanguage = lang);
              },
            ),
            const SizedBox(height: 12),

            // Optional Neighbourhood selector
            DropdownButtonFormField<String>(
              initialValue: _neighbourhood,
              decoration: const InputDecoration(
                labelText: 'Neighbourhood (Optional)',
                prefixIcon: Icon(Icons.location_on_outlined),
              ),
              items: Neighbourhoods.selectableZones
                  .map(
                    (zone) => DropdownMenuItem(value: zone, child: Text(zone)),
                  )
                  .toList(),
              onChanged: (zone) {
                if (zone != null) setState(() => _neighbourhood = zone);
              },
            ),
            const SizedBox(height: 10),

            // Terms checkbox
            InkWell(
              borderRadius: BorderRadius.circular(10),
              onTap: () => setState(() {
                _acceptedTerms = !_acceptedTerms;
                if (_acceptedTerms) _showTermsError = false;
              }),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: Row(
                  children: [
                    Checkbox(
                      value: _acceptedTerms,
                      activeColor: scheme.primary,
                      onChanged: (val) => setState(() {
                        _acceptedTerms = val ?? false;
                        if (_acceptedTerms) _showTermsError = false;
                      }),
                    ),
                    Expanded(
                      child: Text(
                        'I agree to NotiLingo community guidelines and local privacy terms.',
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.onSurface,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (_showTermsError)
              Padding(
                padding: const EdgeInsets.only(left: 12, bottom: 6),
                child: Text(
                  'Please accept the community guidelines to continue.',
                  style: textTheme.bodySmall?.copyWith(
                    color: scheme.error,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            const SizedBox(height: 12),

            // Primary Submit CTA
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
              onPressed: _submit,
              icon: const Icon(Icons.person_add_alt_1_rounded, size: 20),
              label: const Text('Create Account'),
            ),
            const SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Already have an account?',
                  style: textTheme.bodyMedium,
                ),
                TextButton(
                  onPressed: _openLogin,
                  child: const Text(
                    'Log In',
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
          maxWidth: isWide ? 980 : 540,
          child: SingleChildScrollView(
            padding: EdgeInsets.fromLTRB(hPad.left, 8, hPad.right, 28),
            child: isWide
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 9, child: brandAside),
                      const SizedBox(width: 24),
                      Expanded(flex: 12, child: formCard),
                    ],
                  )
                : formCard,
          ),
        ),
      ),
    );
  }
}

class _BenefitLine extends StatelessWidget {
  const _BenefitLine({required this.icon, required this.text});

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
