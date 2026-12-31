import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../app_shell.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/language_chip.dart';
import '../widgets/login_sheet.dart';
import '../widgets/notilingo_logo.dart';
import '../widgets/responsive_layout.dart';
import 'onboarding_screen.dart';
import 'signup_screen.dart';

/// Welcoming landing page explaining NotiLingo's purpose with crisp
/// **Get Started** and **Login** actions across phone, tablet, and desktop.
class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({
    super.key,
    this.isPreview = false,
  });

  /// When opened from Profile -> "View Welcome Page", buttons return smoothly.
  final bool isPreview;

  void _enterApp(BuildContext context, {String? message}) {
    if (message != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(message)),
      );
    }
    if (isPreview) {
      Navigator.of(context).maybePop();
      return;
    }
    Navigator.of(context).pushReplacement(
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
    );
  }

  Future<void> _handleLogin(BuildContext context) async {
    final success = await showLoginSheet(context: context);
    if (success == true && context.mounted) {
      _enterApp(context, message: 'Signed in to NotiLingo');
    }
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final scheme = Theme.of(context).colorScheme;
    final isWide = ResponsiveLayout.isTablet(context);
    final hPad = ResponsiveLayout.pageHorizontalPadding(context);

    final heroPanel = Container(
      padding: EdgeInsets.all(isWide ? 28 : 22),
      decoration: BoxDecoration(
        gradient: AppColors.brandGradient,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: AppColors.royalBlue.withValues(alpha: 0.22),
            blurRadius: 26,
            offset: const Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: AppColors.pureWhite.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: AppColors.pureWhite.withValues(alpha: 0.28),
                  ),
                ),
                child: const NotiLingoLogoMark(size: 54),
              ),
              const SizedBox(width: 12),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: AppColors.pureWhite.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: const Text(
                  '7 LANGUAGES • OFFLINE-FIRST',
                  style: TextStyle(
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.7,
                    color: AppColors.pureWhite,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          Text(
            'Understand every notice.\nJoin every class.',
            style: TextStyle(
              fontSize: isWide ? 30 : 26,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.6,
              height: 1.15,
              color: AppColors.pureWhite,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'NotiLingo bridges diverse neighbourhoods by translating important civic alerts into your language and simplifying registration for local workshops and classes.',
            style: TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w500,
              height: 1.5,
              color: Color(0xFFE8F5FB),
            ),
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: const [
              _HeroTag(icon: Icons.verified_rounded, label: 'Verified Alerts'),
              _HeroTag(icon: Icons.language_rounded, label: 'RTL Support'),
              _HeroTag(icon: Icons.qr_code_2_rounded, label: 'Class Passes'),
            ],
          ),
        ],
      ),
    );

    final highlightsAndActions = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        const _PurposeTile(
          icon: Icons.translate_rounded,
          color: AppColors.royalBlue,
          title: 'Community Notice Translation',
          subtitle:
              'Read water, transit, health, and safety alerts in English, Tamil, Hindi, Spanish, French, Chinese, or Arabic.',
        ),
        const SizedBox(height: 10),
        const _PurposeTile(
          icon: Icons.school_rounded,
          color: AppColors.leafGreen,
          title: 'Neighbourhood Class Registration',
          subtitle:
              'Browse free and low-cost classes with live seat availability, automatic waitlists, and instant digital passes.',
        ),
        const SizedBox(height: 10),
        const _PurposeTile(
          icon: Icons.offline_bolt_rounded,
          color: AppColors.skyBlue,
          title: 'Instant Translator & Phrasebook',
          subtitle:
              'Paste flyers or SMS notices offline to extract key times, phone numbers, and clear translated summaries.',
        ),
        const SizedBox(height: 22),

        // Primary Get Started button
        ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: scheme.primary,
            foregroundColor: scheme.onPrimary,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            textStyle: const TextStyle(
              fontSize: 15.5,
              fontWeight: FontWeight.w800,
              letterSpacing: 0.1,
            ),
          ),
          onPressed: () {
            if (isPreview) {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const SignupScreen(isPreview: true),
                ),
              );
            } else {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => const SignupScreen(),
                ),
              );
            }
          },
          icon: const Icon(Icons.arrow_forward_rounded, size: 20),
          label: const Text('Get Started'),
        ),
        const SizedBox(height: 10),

        // Secondary Login button
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(
            foregroundColor: scheme.secondary,
            side: BorderSide(
              color: scheme.secondary.withValues(alpha: 0.65),
              width: 1.4,
            ),
            padding: const EdgeInsets.symmetric(vertical: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            textStyle: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w700,
            ),
          ),
          onPressed: () => _handleLogin(context),
          icon: const Icon(Icons.login_rounded, size: 20),
          label: const Text('Login'),
        ),
        const SizedBox(height: 8),

        Center(
          child: TextButton.icon(
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const OnboardingScreen(),
              ),
            ),
            icon: const Icon(Icons.explore_outlined, size: 17),
            label: const Text('Take a quick 3-step tour'),
          ),
        ),
      ],
    );

    return Scaffold(
      body: SafeArea(
        child: ResponsiveCenter(
          maxWidth: isWide ? 1020 : 560,
          child: Column(
            children: [
              // Clean top brand bar with live language selector
              Padding(
                padding: EdgeInsets.fromLTRB(hPad.left, 12, hPad.right, 6),
                child: Row(
                  children: [
                    const NotiLingoLogoMark(size: 34),
                    const SizedBox(width: 9),
                    const NotiLingoWordmark(fontSize: 20),
                    const Spacer(),
                    LanguageChip(
                      selected: state.preferredLanguage,
                      onSelected: state.setPreferredLanguage,
                      compact: true,
                    ),
                  ],
                ),
              ),

              Expanded(
                child: SingleChildScrollView(
                  padding: EdgeInsets.fromLTRB(hPad.left, 10, hPad.right, 24),
                  child: isWide
                      ? Padding(
                          padding: const EdgeInsets.only(top: 12),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(flex: 11, child: heroPanel),
                              const SizedBox(width: 24),
                              Expanded(flex: 10, child: highlightsAndActions),
                            ],
                          ),
                        )
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            heroPanel,
                            const SizedBox(height: 18),
                            highlightsAndActions,
                          ],
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HeroTag extends StatelessWidget {
  const _HeroTag({required this.icon, required this.label});

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.pureWhite.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: AppColors.pureWhite.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: const Color(0xFFBDF5DB)),
          const SizedBox(width: 5),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11.5,
              fontWeight: FontWeight.w700,
              color: AppColors.pureWhite,
            ),
          ),
        ],
      ),
    );
  }
}

class _PurposeTile extends StatelessWidget {
  const _PurposeTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: scheme.outline),
        boxShadow: AppColors.softShadow(scheme.brightness),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TintedIconBox(
            icon: icon,
            color: color,
            size: 42,
            iconSize: 21,
            radius: 13,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: textTheme.bodySmall?.copyWith(height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
