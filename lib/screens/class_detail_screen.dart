import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/community_class.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/language_chip.dart';
import '../widgets/register_class_sheet.dart';
import '../widgets/registration_pass_sheet.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';

class ClassDetailScreen extends StatelessWidget {
  const ClassDetailScreen({super.key, required this.classId});

  final String classId;

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final cls = state.findClassById(classId);

    if (cls == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Class Details')),
        body: const EmptyStateCard(
          icon: Icons.school_outlined,
          title: 'Class not found',
          message: 'This class may have ended or been removed.',
        ),
      );
    }

    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = scheme.brightness == Brightness.dark;
    final lang = state.preferredLanguage;
    final content = cls.translationFor(lang);
    final registration = state.registrationFor(cls.id);
    final isConfirmed = registration?.status == RegistrationStatus.confirmed;
    final isWaitlisted = registration?.status == RegistrationStatus.waitlisted;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Class Details'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: LanguageChip(
              selected: lang,
              onSelected: state.setPreferredLanguage,
              compact: true,
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
          decoration: BoxDecoration(
            color: scheme.surface,
            border: Border(top: BorderSide(color: scheme.outline)),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      cls.feeLabel,
                      style: textTheme.titleMedium?.copyWith(
                        color: scheme.primary,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      cls.isFull
                          ? 'Class full • Waitlist open'
                          : '${cls.seatsRemaining} of ${cls.capacity} seats left',
                      style: textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              if (registration != null)
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isConfirmed
                        ? AppColors.successSage
                        : AppColors.warningAmber,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 13,
                    ),
                  ),
                  onPressed: () => showRegistrationPassSheet(
                    context: context,
                    communityClass: cls,
                    registration: registration,
                    preferredLanguage: lang,
                    onCancel: () {
                      state.cancelRegistration(cls.id);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Seat cancelled and returned to pool'),
                        ),
                      );
                    },
                  ),
                  icon: Icon(
                    isConfirmed
                        ? Icons.qr_code_2_rounded
                        : Icons.hourglass_top_rounded,
                  ),
                  label: Text(isWaitlisted ? 'View Waitlist' : 'View Pass'),
                )
              else
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        cls.isFull ? scheme.secondary : scheme.primary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 13,
                    ),
                  ),
                  onPressed: () async {
                    final created = await showRegisterClassSheet(
                      context: context,
                      state: state,
                      communityClass: cls,
                    );
                    if (created != null && context.mounted) {
                      await showRegistrationPassSheet(
                        context: context,
                        communityClass: state.findClassById(cls.id) ?? cls,
                        registration: created,
                        preferredLanguage: lang,
                        onCancel: () => state.cancelRegistration(cls.id),
                      );
                    }
                  },
                  icon: Icon(
                    cls.isFull
                        ? Icons.hourglass_top_rounded
                        : Icons.event_seat_rounded,
                  ),
                  label: Text(cls.isFull ? 'Join Waitlist' : 'Register Now'),
                ),
            ],
          ),
        ),
      ),
      body: ResponsiveCenter(
        maxWidth: 780,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          // Hero category header card
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: isDark
                  ? cls.category.color.withValues(alpha: 0.22)
                  : cls.category.softColor,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: cls.category.color.withValues(alpha: 0.28),
              ),
            ),
            child: Directionality(
              textDirection: lang.textDirection,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(cls.category.icon, color: cls.category.color, size: 22),
                      const SizedBox(width: 8),
                      Text(
                        cls.category.label,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                          color: isDark ? scheme.onSurface : cls.category.color,
                        ),
                      ),
                      const Spacer(),
                      StatusPill(
                        label: cls.level,
                        foreground: scheme.onSurface,
                        background: isDark
                            ? scheme.surface.withValues(alpha: 0.7)
                            : Colors.white,
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    content.title,
                    style: textTheme.headlineMedium?.copyWith(fontSize: 22),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    content.subtitle,
                    style: textTheme.bodyLarge?.copyWith(
                      color: scheme.onSurface.withValues(alpha: 0.85),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Seat availability card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: scheme.outline),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text('Seat Availability', style: textTheme.titleSmall),
                    const Spacer(),
                    Text(
                      '${cls.enrolledCount} / ${cls.capacity} filled',
                      style: textTheme.labelLarge?.copyWith(
                        color: cls.isFull
                            ? AppColors.warningAmber
                            : scheme.tertiary,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: cls.fillRatio,
                    minHeight: 8,
                    backgroundColor: scheme.surfaceContainerHighest,
                    color: cls.isFull
                        ? AppColors.warningAmber
                        : scheme.tertiary,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Description
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: scheme.outline),
            ),
            child: Directionality(
              textDirection: lang.textDirection,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('About This Class', style: textTheme.titleMedium),
                  const SizedBox(height: 8),
                  Text(content.description, style: textTheme.bodyLarge),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),

          // Schedule & Venue
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: scheme.outline),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Schedule & Venue', style: textTheme.titleMedium),
                const SizedBox(height: 12),
                _DetailLine(
                  icon: Icons.calendar_month_rounded,
                  title: 'When',
                  subtitle:
                      '${cls.scheduleDay} • ${cls.scheduleTime} (${cls.duration})',
                ),
                _DetailLine(
                  icon: Icons.location_on_outlined,
                  title: 'Where',
                  subtitle: '${cls.venue}, ${cls.neighbourhood}',
                ),
                _DetailLine(
                  icon: Icons.translate_rounded,
                  title: 'Languages Supported',
                  subtitle: cls.teachingLanguages
                      .map((l) => '${l.nativeName} (${l.englishName})')
                      .join(', '),
                ),
                _DetailLine(
                  icon: cls.isVerifiedHost
                      ? Icons.verified_rounded
                      : Icons.person_outline_rounded,
                  title: 'Host',
                  subtitle: '${cls.instructor} • ${cls.instructorRole}',
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // Accessibility tags
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: cls.accessibilityTags
                .map(
                  (tag) => StatusPill(
                    label: tag,
                    icon: Icons.accessible_forward_rounded,
                    foreground: scheme.primary,
                    background: scheme.primaryContainer,
                  ),
                )
                .toList(),
          ),
          const SizedBox(height: 14),

          // What to bring
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: scheme.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: scheme.outline),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('What to Bring', style: textTheme.titleMedium),
                const SizedBox(height: 8),
                ...cls.whatToBring.map(
                  (item) => Padding(
                    padding: const EdgeInsets.only(bottom: 6),
                    child: Row(
                      children: [
                        Icon(
                          Icons.check_circle_outline_rounded,
                          size: 18,
                          color: scheme.tertiary,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(item, style: textTheme.bodyMedium?.copyWith(color: scheme.onSurface)),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
        ),
      ),
    );
  }
}

class _DetailLine extends StatelessWidget {
  const _DetailLine({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 19, color: scheme.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: Theme.of(context).textTheme.bodySmall),
                Text(
                  subtitle,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: scheme.onSurface,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
