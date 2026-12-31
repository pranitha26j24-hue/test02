import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/app_language.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/notilingo_logo.dart';
import '../widgets/responsive_layout.dart';

/// Polished 3-step interactive App Tour introducing NotiLingo's core flows
/// and letting residents pick their preferred reading language.
class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  final _controller = PageController();
  int _pageIndex = 0;

  static const _slides = [
    _TourSlideData(
      icon: Icons.campaign_rounded,
      accent: AppColors.royalBlue,
      softBg: AppColors.skyBlueSoft,
      tag: 'COMMUNITY NOTICES',
      title: 'Read every neighbourhood alert in your language',
      description:
          'Switch live across 12 languages including English, Tamil, Hindi, Malayalam, Telugu, Kannada, Bengali, Marathi, and RTL Arabic — or compare notices side by side.',
      highlights: ['Urgent pinned alerts', 'Original / Compare view', 'Offline phrasebook'],
    ),
    _TourSlideData(
      icon: Icons.school_rounded,
      accent: AppColors.leafGreen,
      softBg: AppColors.mintSoft,
      tag: 'LOCAL CLASSES',
      title: 'Discover & register for workshops near you',
      description:
          'Join free or low-cost language circles, digital safety sessions, yoga, crafts, and youth labs with live seat counts and an instant digital class pass.',
      highlights: ['Live seat tracking', 'Automatic waitlist', 'Digital QR-style pass'],
    ),
    _TourSlideData(
      icon: Icons.translate_rounded,
      accent: AppColors.skyBlue,
      softBg: AppColors.skyBlueSoft,
      tag: 'PERSONALIZE',
      title: 'Choose your preferred reading language',
      description:
          'You can change this anytime from the top bar or Profile settings. NotiLingo adapts notices, classes, and text direction instantly.',
      highlights: [],
    ),
  ];

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isLast = _pageIndex == _slides.length - 1;

    return Scaffold(
      body: SafeArea(
        child: ResponsiveCenter(
          maxWidth: 560,
          child: Column(
            children: [
              // Top bar
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 12, 4),
                child: Row(
                  children: [
                    const NotiLingoLogoMark(size: 32),
                    const SizedBox(width: 8),
                    const NotiLingoWordmark(fontSize: 18),
                    const Spacer(),
                    TextButton(
                      onPressed: () => Navigator.of(context).maybePop(),
                      child: const Text('Skip'),
                    ),
                  ],
                ),
              ),

              // Pages
              Expanded(
                child: PageView.builder(
                  controller: _controller,
                  itemCount: _slides.length,
                  onPageChanged: (idx) => setState(() => _pageIndex = idx),
                  itemBuilder: (context, index) {
                    final slide = _slides[index];
                    final isDark = scheme.brightness == Brightness.dark;
                    return SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(24, 18, 24, 12),
                      child: Column(
                        children: [
                          // Hero illustration badge
                          Container(
                            width: 126,
                            height: 126,
                            decoration: BoxDecoration(
                              gradient: index == 2
                                  ? AppColors.brandGradient
                                  : LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        slide.accent.withValues(alpha: 0.92),
                                        AppColors.skyBlue,
                                      ],
                                    ),
                              borderRadius: BorderRadius.circular(36),
                              boxShadow: [
                                BoxShadow(
                                  color: slide.accent.withValues(alpha: 0.22),
                                  blurRadius: 28,
                                  offset: const Offset(0, 12),
                                ),
                              ],
                            ),
                            child: Icon(
                              slide.icon,
                              size: 56,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 26),

                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 5,
                            ),
                            decoration: BoxDecoration(
                              color: isDark
                                  ? slide.accent.withValues(alpha: 0.22)
                                  : slide.softBg,
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              slide.tag,
                              style: TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.8,
                                color: isDark ? scheme.onSurface : slide.accent,
                              ),
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            slide.title,
                            textAlign: TextAlign.center,
                            style: textTheme.headlineMedium?.copyWith(
                              fontSize: 23,
                              height: 1.24,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            slide.description,
                            textAlign: TextAlign.center,
                            style: textTheme.bodyLarge?.copyWith(
                              color: scheme.onSurfaceVariant,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 22),

                          if (slide.highlights.isNotEmpty)
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              alignment: WrapAlignment.center,
                              children: slide.highlights
                                  .map(
                                    (label) => Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 8,
                                      ),
                                      decoration: BoxDecoration(
                                        color: scheme.surface,
                                        borderRadius: BorderRadius.circular(12),
                                        border:
                                            Border.all(color: scheme.outline),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.check_circle_rounded,
                                            size: 16,
                                            color: slide.accent,
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            label,
                                            style: textTheme.bodySmall?.copyWith(
                                              color: scheme.onSurface,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                  .toList(),
                            )
                          else
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              alignment: WrapAlignment.center,
                              children: AppLanguage.values.map((lang) {
                                final selected =
                                    lang == state.preferredLanguage;
                                return ChoiceChip(
                                  label: Text(
                                    '${lang.nativeName} (${lang.shortCode})',
                                  ),
                                  selected: selected,
                                  selectedColor: scheme.primary,
                                  labelStyle: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    color: selected
                                        ? Colors.white
                                        : scheme.onSurface,
                                  ),
                                  onSelected: (_) =>
                                      state.setPreferredLanguage(lang),
                                );
                              }).toList(),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // Bottom dot indicators + CTA button
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 10, 24, 24),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_slides.length, (idx) {
                        final active = idx == _pageIndex;
                        return AnimatedContainer(
                          duration: const Duration(milliseconds: 240),
                          curve: Curves.easeOutCubic,
                          margin: const EdgeInsets.symmetric(horizontal: 4),
                          width: active ? 26 : 8,
                          height: 8,
                          decoration: BoxDecoration(
                            color: active
                                ? scheme.primary
                                : scheme.outline,
                            borderRadius: BorderRadius.circular(999),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 18),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: () {
                          if (isLast) {
                            Navigator.of(context).maybePop();
                          } else {
                            _controller.nextPage(
                              duration: const Duration(milliseconds: 300),
                              curve: Curves.easeOutCubic,
                            );
                          }
                        },
                        icon: Icon(
                          isLast
                              ? Icons.check_rounded
                              : Icons.arrow_forward_rounded,
                        ),
                        label: Text(isLast ? 'Start Exploring' : 'Continue'),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TourSlideData {
  const _TourSlideData({
    required this.icon,
    required this.accent,
    required this.softBg,
    required this.tag,
    required this.title,
    required this.description,
    required this.highlights,
  });

  final IconData icon;
  final Color accent;
  final Color softBg;
  final String tag;
  final String title;
  final String description;
  final List<String> highlights;
}
