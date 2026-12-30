import 'package:material_ui/material_ui.dart';
import '../models/app_language.dart';
import '../models/community_class.dart';
import '../theme/app_theme.dart';
import 'section_header.dart';

class ClassCard extends StatelessWidget {
  const ClassCard({
    super.key,
    required this.communityClass,
    required this.preferredLanguage,
    required this.registration,
    required this.onTap,
    required this.onPrimaryAction,
  });

  final CommunityClass communityClass;
  final AppLanguage preferredLanguage;
  final ClassRegistration? registration;
  final VoidCallback onTap;
  final VoidCallback onPrimaryAction;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final isDark = scheme.brightness == Brightness.dark;
    final content = communityClass.translationFor(preferredLanguage);

    final isConfirmed = registration?.status == RegistrationStatus.confirmed;
    final isWaitlisted = registration?.status == RegistrationStatus.waitlisted;
    final isFree = communityClass.feeLabel.toLowerCase() == 'free';

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Soft category header band
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              color: isDark
                  ? communityClass.category.color.withValues(alpha: 0.18)
                  : communityClass.category.softColor,
              child: Row(
                children: [
                  Icon(
                    communityClass.category.icon,
                    size: 18,
                    color: isDark ? scheme.onSurface : communityClass.category.color,
                  ),
                  const SizedBox(width: 7),
                  Expanded(
                    child: Text(
                      communityClass.category.label,
                      style: TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: isDark
                            ? scheme.onSurface
                            : communityClass.category.color,
                      ),
                    ),
                  ),
                  StatusPill(
                    label: communityClass.feeLabel,
                    foreground: isFree
                        ? (isDark ? const Color(0xFFC1EBDA) : AppColors.successSage)
                        : (isDark ? scheme.onSurface : scheme.onSecondaryContainer),
                    background: isFree
                        ? (isDark
                            ? AppColors.successSage.withValues(alpha: 0.3)
                            : Colors.white)
                        : (isDark
                            ? scheme.secondaryContainer
                            : Colors.white),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(14, 13, 14, 13),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Directionality(
                    textDirection: preferredLanguage.textDirection,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          content.title,
                          style: textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          content.subtitle,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 11),

                  // Schedule + venue row
                  Wrap(
                    spacing: 12,
                    runSpacing: 6,
                    children: [
                      _MetaItem(
                        icon: Icons.schedule_rounded,
                        text:
                            '${communityClass.scheduleDay}, ${communityClass.scheduleTime}',
                      ),
                      _MetaItem(
                        icon: Icons.location_on_outlined,
                        text: communityClass.neighbourhood,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Instructor + language support row
                  Row(
                    children: [
                      if (communityClass.isVerifiedHost) ...[
                        Icon(
                          Icons.verified_rounded,
                          size: 14,
                          color: scheme.tertiary,
                        ),
                        const SizedBox(width: 4),
                      ],
                      Expanded(
                        child: Text(
                          '${communityClass.instructor} • Taught in ${communityClass.teachingLanguages.map((l) => l.shortCode).join(' + ')}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodySmall,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),

                  // Capacity bar + CTA row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(999),
                              child: LinearProgressIndicator(
                                value: communityClass.fillRatio,
                                minHeight: 6,
                                backgroundColor: scheme.surfaceContainerHighest,
                                color: communityClass.isFull
                                    ? AppColors.warningAmber
                                    : scheme.tertiary,
                              ),
                            ),
                            const SizedBox(height: 5),
                            Text(
                              communityClass.isFull
                                  ? 'Full (${communityClass.enrolledCount}/${communityClass.capacity}) • Waitlist open'
                                  : '${communityClass.seatsRemaining} of ${communityClass.capacity} seats left',
                              style: textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: communityClass.isFull
                                    ? AppColors.warningAmber
                                    : scheme.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      if (isConfirmed)
                        FilledButton.tonalIcon(
                          onPressed: onPrimaryAction,
                          style: FilledButton.styleFrom(
                            backgroundColor: isDark
                                ? scheme.tertiaryContainer
                                : AppColors.successSageSoft,
                            foregroundColor: isDark
                                ? scheme.onTertiaryContainer
                                : AppColors.successSage,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 9,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: const Icon(Icons.qr_code_2_rounded, size: 17),
                          label: const Text(
                            'Pass',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        )
                      else if (isWaitlisted)
                        OutlinedButton.icon(
                          onPressed: onPrimaryAction,
                          style: OutlinedButton.styleFrom(
                            foregroundColor: AppColors.warningAmber,
                            side: const BorderSide(color: AppColors.warningAmber),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 9,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: const Icon(Icons.hourglass_top_rounded, size: 16),
                          label: const Text('Waitlisted'),
                        )
                      else
                        ElevatedButton(
                          onPressed: onPrimaryAction,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: communityClass.isFull
                                ? scheme.secondary
                                : scheme.primary,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 14,
                              vertical: 10,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          child: Text(
                            communityClass.isFull ? 'Waitlist' : 'Register',
                          ),
                        ),
                    ],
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

class _MetaItem extends StatelessWidget {
  const _MetaItem({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: scheme.onSurfaceVariant),
        const SizedBox(width: 4),
        Text(
          text,
          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: scheme.onSurface,
                fontWeight: FontWeight.w600,
              ),
        ),
      ],
    );
  }
}
