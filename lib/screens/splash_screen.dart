import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../app_shell.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/notilingo_logo.dart';
import 'welcome_screen.dart';

/// Animated NotiLingo launch splash screen featuring the brand logo,
/// two-tone wordmark, tagline, ambient background rings, and smooth loading bar.
class SplashScreen extends StatefulWidget {
  const SplashScreen({
    super.key,
    this.duration = const Duration(milliseconds: 2200),
    this.isPreview = false,
    this.showWelcomeAfter = true,
  });

  final Duration duration;

  /// When opened from Profile -> "Preview Splash Screen", taps/completion pop
  /// back instead of replacing the route stack with a fresh [AppShell].
  final bool isPreview;

  /// Routes to [WelcomeScreen] after splash when true, otherwise [AppShell].
  final bool showWelcomeAfter;

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late final AnimationController _entranceController;
  late final AnimationController _progressController;
  late final AnimationController _ambientController;

  late final Animation<double> _logoScale;
  late final Animation<double> _logoFade;
  late final Animation<double> _textFade;
  late final Animation<Offset> _textSlide;

  bool _navigated = false;

  static const List<String> _loadingMessages = [
    'Preparing multilingual notices…',
    'Loading neighbourhood classes…',
    'Setting up 12 languages…',
  ];

  @override
  void initState() {
    super.initState();

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 950),
    );

    _progressController = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _ambientController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3200),
    )..repeat(reverse: true);

    _logoScale = Tween<double>(begin: 0.72, end: 1.0).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.0, 0.68, curve: Curves.easeOutBack),
      ),
    );

    _logoFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.0, 0.48, curve: Curves.easeOut),
    );

    _textFade = CurvedAnimation(
      parent: _entranceController,
      curve: const Interval(0.32, 0.92, curve: Curves.easeOut),
    );

    _textSlide = Tween<Offset>(
      begin: const Offset(0, 0.28),
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _entranceController,
        curve: const Interval(0.32, 0.95, curve: Curves.easeOutCubic),
      ),
    );

    _entranceController.forward();
    _progressController.forward();

    _progressController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        unawaited(_finishSplash());
      }
    });
  }

  Future<void> _finishSplash() async {
    if (_navigated || !mounted) return;
    _navigated = true;

    if (widget.isPreview) {
      Navigator.of(context).maybePop();
      return;
    }

    // Ensure local state hydration finishes (with a short safety cap).
    final appState = context.read<AppState>();
    if (!appState.isHydrated) {
      await Future.any<void>([
        appState.hydrate(),
        Future<void>.delayed(const Duration(milliseconds: 400)),
      ]);
    }
    if (!mounted) return;

    await Navigator.of(context).pushReplacement(
      PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 460),
        pageBuilder: (context, animation, secondaryAnimation) =>
            widget.showWelcomeAfter ? const WelcomeScreen() : const AppShell(),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          final curved = CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          );
          return FadeTransition(
            opacity: curved,
            child: ScaleTransition(
              scale: Tween<double>(begin: 0.97, end: 1.0).animate(curved),
              child: child,
            ),
          );
        },
      ),
    );
  }

  @override
  void dispose() {
    _entranceController.dispose();
    _progressController.dispose();
    _ambientController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: widget.isPreview ? _finishSplash : null,
        child: Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppColors.royalBlueDark,
                AppColors.royalBlue,
                AppColors.skyBlue,
                AppColors.leafGreen,
              ],
              stops: [0.0, 0.34, 0.68, 1.0],
            ),
          ),
          child: Stack(
            children: [
              // Subtle ambient drifting translucent rings
              AnimatedBuilder(
                animation: _ambientController,
                builder: (context, _) {
                  final t = _ambientController.value;
                  return Stack(
                    children: [
                      Positioned(
                        top: -70 + (14 * t),
                        right: -60 - (10 * t),
                        child: _AmbientRing(size: 240, opacity: 0.08),
                      ),
                      Positioned(
                        bottom: -85 - (12 * t),
                        left: -70 + (14 * t),
                        child: _AmbientRing(size: 270, opacity: 0.09),
                      ),
                      Positioned(
                        top: 160 - (10 * t),
                        left: 28 + (8 * t),
                        child: _AmbientRing(size: 62, opacity: 0.06),
                      ),
                    ],
                  );
                },
              ),

              // Main centered brand content + bottom loader
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 28,
                    vertical: 28,
                  ),
                  child: Column(
                    children: [
                      const Spacer(flex: 3),

                      // Animated logo mark with white frosted halo
                      FadeTransition(
                        opacity: _logoFade,
                        child: ScaleTransition(
                          scale: _logoScale,
                          child: AnimatedBuilder(
                            animation: _ambientController,
                            builder: (context, child) {
                              final glow = 0.18 + (0.10 * _ambientController.value);
                              return Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: AppColors.pureWhite.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(38),
                                  border: Border.all(
                                    color: AppColors.pureWhite.withValues(alpha: 0.32),
                                    width: 1.5,
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: AppColors.pureWhite.withValues(alpha: glow),
                                      blurRadius: 36,
                                      spreadRadius: 2,
                                    ),
                                  ],
                                ),
                                child: child,
                              );
                            },
                            child: const NotiLingoLogoMark(size: 88),
                          ),
                        ),
                      ),
                      const SizedBox(height: 26),

                      // Wordmark & tagline
                      FadeTransition(
                        opacity: _textFade,
                        child: SlideTransition(
                          position: _textSlide,
                          child: Column(
                            children: [
                              const NotiLingoWordmark(
                                fontSize: 36,
                                onDark: true,
                              ),
                              const SizedBox(height: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 14,
                                  vertical: 6,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.pureWhite.withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(999),
                                  border: Border.all(
                                    color: AppColors.pureWhite.withValues(alpha: 0.22),
                                  ),
                                ),
                                child: const Text(
                                  'COMMUNITY NOTICES • LOCAL CLASSES',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.1,
                                    color: AppColors.pureWhite,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'Every neighbour informed, in every language.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 14.5,
                                  fontWeight: FontWeight.w500,
                                  color: Color(0xFFE6F4FA),
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const Spacer(flex: 3),

                      // Bottom loading animation (bouncing dots + sleek bar)
                      AnimatedBuilder(
                        animation: Listenable.merge([
                          _progressController,
                          _ambientController,
                        ]),
                        builder: (context, _) {
                          final progress = _progressController.value;
                          final msgIndex = (progress * _loadingMessages.length)
                              .floor()
                              .clamp(0, _loadingMessages.length - 1);

                          return ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 260),
                            child: Column(
                              children: [
                                _PulsingDots(phase: _ambientController.value),
                                const SizedBox(height: 14),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(999),
                                  child: LinearProgressIndicator(
                                    value: progress,
                                    minHeight: 5,
                                    backgroundColor:
                                        AppColors.pureWhite.withValues(alpha: 0.24),
                                    valueColor: const AlwaysStoppedAnimation<Color>(
                                      AppColors.pureWhite,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 220),
                                  child: Text(
                                    _loadingMessages[msgIndex],
                                    key: ValueKey<int>(msgIndex),
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFFDDF2EB),
                                      letterSpacing: 0.15,
                                    ),
                                  ),
                                ),
                                if (widget.isPreview) ...[
                                  const SizedBox(height: 12),
                                  Text(
                                    'Tap anywhere to close preview',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: AppColors.pureWhite.withValues(alpha: 0.72),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          );
                        },
                      ),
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

class _AmbientRing extends StatelessWidget {
  const _AmbientRing({required this.size, required this.opacity});

  final double size;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.pureWhite.withValues(alpha: opacity),
        border: Border.all(
          color: AppColors.pureWhite.withValues(alpha: opacity * 1.4),
          width: 1.5,
        ),
      ),
    );
  }
}

class _PulsingDots extends StatelessWidget {
  const _PulsingDots({required this.phase});

  final double phase;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (index) {
        final wave = math.sin((phase * math.pi * 2) - (index * 0.85));
        final scale = 0.72 + (0.34 * ((wave + 1) / 2));
        final opacity = 0.48 + (0.52 * ((wave + 1) / 2));
        final color = index == 2
            ? const Color(0xFFBDF5DB)
            : AppColors.pureWhite;

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: Transform.scale(
            scale: scale,
            child: Opacity(
              opacity: opacity,
              child: Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        );
      }),
    );
  }
}
