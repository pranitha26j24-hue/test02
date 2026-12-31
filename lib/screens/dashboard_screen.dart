import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/app_language.dart';
import '../models/community_class.dart';
import '../models/notice.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/admin_upload_notice_sheet.dart';
import '../widgets/language_chip.dart';
import '../widgets/notilingo_logo.dart';
import '../widgets/notice_card.dart';
import '../widgets/post_notice_sheet.dart';
import '../widgets/registration_pass_sheet.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';
import 'class_detail_screen.dart';
import 'notice_detail_screen.dart';
import 'onboarding_screen.dart';

/// User Dashboard (Home tab) bringing together announcements,
/// quick-access actions, upcoming classes, and recent community notices.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final lang = state.preferredLanguage;
    final isWide = ResponsiveLayout.isTablet(context);
    final hPad = ResponsiveLayout.pageHorizontalPadding(context);
    final firstName = state.profile.displayName.trim().split(' ').first;

    // Filter area-scoped lists when a specific neighbourhood filter is active.
    final areaNotices = state.notices.where((n) {
      return state.selectedNeighbourhoodFilter == Neighbourhoods.all ||
          n.neighbourhood == state.selectedNeighbourhoodFilter;
    }).toList();

    final areaClasses = state.classes.where((c) {
      return state.selectedNeighbourhoodFilter == Neighbourhoods.all ||
          c.neighbourhood == state.selectedNeighbourhoodFilter;
    }).toList();

    // Announcements: urgent & important notices first.
    final announcements = areaNotices
        .where((n) => n.isPinned || n.urgency != NoticeUrgency.info)
        .take(3)
        .toList();

    // Upcoming classes: user's confirmed classes first, then open classes.
    final upcomingClasses = [...areaClasses]..sort((a, b) {
        final aJoined =
            state.registrationFor(a.id)?.status == RegistrationStatus.confirmed
                ? 0
                : 1;
        final bJoined =
            state.registrationFor(b.id)?.status == RegistrationStatus.confirmed
                ? 0
                : 1;
        return aJoined.compareTo(bJoined);
      });
    final featuredClasses = upcomingClasses.take(4).toList();
    final recentNotices = areaNotices.take(4).toList();
    final unreadCount =
        (state.notices.length - state.readNoticeIds.length).clamp(0, 999);

    return Scaffold(
      appBar: AppBar(
        titleSpacing: hPad.left,
        title: Row(
          children: [
            const NotiLingoLogoMark(size: 36),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const NotiLingoWordmark(fontSize: 20),
                Text(
                  state.selectedNeighbourhoodFilter,
                  style: textTheme.bodySmall?.copyWith(
                    color: scheme.secondary,
                    fontWeight: FontWeight.w700,
                    height: 1.15,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'App tour & tips',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const OnboardingScreen(),
              ),
            ),
            icon: const Icon(Icons.auto_awesome_outlined, size: 21),
          ),
          Padding(
            padding: EdgeInsets.only(right: hPad.right),
            child: LanguageChip(
              selected: lang,
              onSelected: state.setPreferredLanguage,
              compact: true,
            ),
          ),
        ],
      ),
      body: ResponsiveCenter(
        child: ListView(
          padding: EdgeInsets.fromLTRB(hPad.left, 6, hPad.right, 32),
          children: [
            // Hero welcome banner + live snapshot stats
            _DashboardHeroCard(
              greeting: _greeting(),
              firstName: firstName.isEmpty ? 'Neighbour' : firstName,
              neighbourhood: state.profile.neighbourhood,
              language: lang,
              unreadAlerts: unreadCount,
              joinedClasses: state.confirmedClassCount,
              savedCount: state.bookmarkedNoticeIds.length,
              onOpenNotices: () => state.setTab(1),
              onOpenClasses: () => state.setTab(2),
            ),
            const SizedBox(height: 18),

            // Quick-access buttons
            _SectionRow(
              title: 'Quick Access',
              subtitle: 'Common actions in one tap',
            ),
            const SizedBox(height: 10),
            _QuickAccessGrid(
              isWide: isWide,
              actions: [
                _QuickActionData(
                  icon: Icons.translate_rounded,
                  label: 'Translate Notice',
                  caption: '12 languages',
                  color: AppColors.royalBlue,
                  onTap: () => state.setTab(3),
                ),
                _QuickActionData(
                  icon: Icons.campaign_outlined,
                  label: 'Post Notice',
                  caption: 'Share alert',
                  color: AppColors.skyBlue,
                  onTap: () async {
                    final created = await showPostNoticeSheet(
                      context: context,
                      state: state,
                    );
                    if (created != null && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            'Notice published & translated for neighbours',
                          ),
                        ),
                      );
                    }
                  },
                ),
                _QuickActionData(
                  icon: Icons.school_outlined,
                  label: 'Join a Class',
                  caption: '${areaClasses.length} available',
                  color: AppColors.leafGreen,
                  onTap: () => state.setTab(2),
                ),
                _QuickActionData(
                  icon: Icons.cloud_upload_outlined,
                  label: 'Admin Upload',
                  caption: 'Text, Image, PDF',
                  color: AppColors.royalBlueDark,
                  onTap: () async {
                    final created = await showAdminUploadNoticeSheet(
                      context: context,
                      state: state,
                    );
                    if (created != null && context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            'Uploaded verified ${created.attachment?.type.label ?? 'Text'} notice',
                          ),
                        ),
                      );
                    }
                  },
                ),
              ],
            ),

            // Notice Categories browse grid
            const SizedBox(height: 22),
            _SectionRow(
              title: 'Notice Categories',
              subtitle: 'Organized for quick browsing',
            ),
            const SizedBox(height: 10),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: NoticeCategory.values.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: isWide ? 3 : 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                mainAxisExtent: 68,
              ),
              itemBuilder: (context, idx) {
                final cat = NoticeCategory.values[idx];
                final count = state.countNoticesByCategory(cat);
                return Material(
                  color: scheme.surface,
                  borderRadius: BorderRadius.circular(16),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => state.openNoticesForCategory(cat),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: scheme.outline),
                        boxShadow: AppColors.softShadow(scheme.brightness),
                      ),
                      child: Row(
                        children: [
                          TintedIconBox(
                            icon: cat.icon,
                            color: cat.color,
                            size: 38,
                            iconSize: 19,
                            radius: 11,
                          ),
                          const SizedBox(width: 9),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  cat.shortLabel,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w800,
                                    fontSize: 12.5,
                                  ),
                                ),
                                Text(
                                  '$count ${count == 1 ? 'notice' : 'notices'}',
                                  style: textTheme.bodySmall?.copyWith(
                                    fontSize: 11,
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
              },
            ),

            // Pinned Announcements section
            if (announcements.isNotEmpty) ...[
              const SizedBox(height: 22),
              _SectionRow(
                title: 'Announcements',
                actionLabel: 'All notices',
                onAction: () => state.setTab(1),
              ),
              const SizedBox(height: 10),
              SizedBox(
                height: 136,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: announcements.length,
                  separatorBuilder: (_, _) => const SizedBox(width: 12),
                  itemBuilder: (context, idx) {
                    final notice = announcements[idx];
                    return _AnnouncementCard(
                      notice: notice,
                      language: lang,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) =>
                              NoticeDetailScreen(noticeId: notice.id),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],

            // Upcoming Classes section
            const SizedBox(height: 22),
            _SectionRow(
              title: 'Upcoming Classes',
              actionLabel: 'See all',
              onAction: () => state.setTab(2),
            ),
            const SizedBox(height: 10),
            if (featuredClasses.isEmpty)
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Text(
                    'No classes scheduled in this neighbourhood filter yet.',
                    style: textTheme.bodyMedium,
                  ),
                ),
              )
            else if (isWide)
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  mainAxisExtent: 126,
                ),
                itemCount: featuredClasses.length,
                itemBuilder: (context, idx) {
                  final cls = featuredClasses[idx];
                  return _CompactClassCard(
                    communityClass: cls,
                    language: lang,
                    registration: state.registrationFor(cls.id),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ClassDetailScreen(classId: cls.id),
                      ),
                    ),
                    onViewPass: (reg) => showRegistrationPassSheet(
                      context: context,
                      communityClass: cls,
                      registration: reg,
                      preferredLanguage: lang,
                      onCancel: () => state.cancelRegistration(cls.id),
                    ),
                  );
                },
              )
            else
              ...featuredClasses.map(
                (cls) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: _CompactClassCard(
                    communityClass: cls,
                    language: lang,
                    registration: state.registrationFor(cls.id),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) => ClassDetailScreen(classId: cls.id),
                      ),
                    ),
                    onViewPass: (reg) => showRegistrationPassSheet(
                      context: context,
                      communityClass: cls,
                      registration: reg,
                      preferredLanguage: lang,
                      onCancel: () => state.cancelRegistration(cls.id),
                    ),
                  ),
                ),
              ),

            // Recent Community Notices section
            const SizedBox(height: 22),
            _SectionRow(
              title: 'Community Notices',
              actionLabel: 'Browse all',
              onAction: () => state.setTab(1),
            ),
            const SizedBox(height: 10),
            if (isWide)
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14,
                  mainAxisSpacing: 14,
                  mainAxisExtent: 238,
                ),
                itemCount: recentNotices.length,
                itemBuilder: (context, idx) {
                  final notice = recentNotices[idx];
                  return NoticeCard(
                    notice: notice,
                    preferredLanguage: lang,
                    autoTranslate: state.profile.autoTranslate,
                    isBookmarked: state.isBookmarked(notice.id),
                    isRead: state.isRead(notice.id),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            NoticeDetailScreen(noticeId: notice.id),
                      ),
                    ),
                    onToggleBookmark: () => state.toggleBookmark(notice.id),
                  );
                },
              )
            else
              ...recentNotices.map(
                (notice) => Padding(
                  padding: const EdgeInsets.only(bottom: 11),
                  child: NoticeCard(
                    notice: notice,
                    preferredLanguage: lang,
                    autoTranslate: state.profile.autoTranslate,
                    isBookmarked: state.isBookmarked(notice.id),
                    isRead: state.isRead(notice.id),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute<void>(
                        builder: (_) =>
                            NoticeDetailScreen(noticeId: notice.id),
                      ),
                    ),
                    onToggleBookmark: () => state.toggleBookmark(notice.id),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _DashboardHeroCard extends StatelessWidget {
  const _DashboardHeroCard({
    required this.greeting,
    required this.firstName,
    required this.neighbourhood,
    required this.language,
    required this.unreadAlerts,
    required this.joinedClasses,
    required this.savedCount,
    required this.onOpenNotices,
    required this.onOpenClasses,
  });

  final String greeting;
  final String firstName;
  final String neighbourhood;
  final AppLanguage language;
  final int unreadAlerts;
  final int joinedClasses;
  final int savedCount;
  final VoidCallback onOpenNotices;
  final VoidCallback onOpenClasses;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: AppColors.brandGradient,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: AppColors.royalBlue.withValues(alpha: 0.22),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$greeting, $firstName',
                      style: const TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.w800,
                        letterSpacing: -0.3,
                        color: AppColors.pureWhite,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '$neighbourhood • Reading in ${language.nativeName}',
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFE5F4FA),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.pureWhite.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.dashboard_rounded,
                  color: AppColors.pureWhite,
                  size: 22,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _HeroMetricPill(
                value: '$unreadAlerts',
                label: 'Unread Alerts',
                onTap: onOpenNotices,
              ),
              const SizedBox(width: 8),
              _HeroMetricPill(
                value: '$joinedClasses',
                label: 'My Classes',
                onTap: onOpenClasses,
              ),
              const SizedBox(width: 8),
              _HeroMetricPill(
                value: '$savedCount',
                label: 'Saved',
                onTap: onOpenNotices,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroMetricPill extends StatelessWidget {
  const _HeroMetricPill({
    required this.value,
    required this.label,
    required this.onTap,
  });

  final String value;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Material(
        color: AppColors.pureWhite.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                    color: AppColors.pureWhite,
                    height: 1.05,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFE6F6F0),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionRow extends StatelessWidget {
  const _SectionRow({
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  final String title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: textTheme.titleMedium?.copyWith(fontSize: 17)),
              if (subtitle != null)
                Text(subtitle!, style: textTheme.bodySmall),
            ],
          ),
        ),
        if (actionLabel != null && onAction != null)
          TextButton(
            onPressed: onAction,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  actionLabel!,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const SizedBox(width: 2),
                const Icon(Icons.chevron_right_rounded, size: 18),
              ],
            ),
          ),
      ],
    );
  }
}

class _QuickActionData {
  const _QuickActionData({
    required this.icon,
    required this.label,
    required this.caption,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final String caption;
  final Color color;
  final VoidCallback onTap;
}

class _QuickAccessGrid extends StatelessWidget {
  const _QuickAccessGrid({
    required this.isWide,
    required this.actions,
  });

  final bool isWide;
  final List<_QuickActionData> actions;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final cols = isWide ? 4 : 2;

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: actions.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: cols,
        crossAxisSpacing: 10,
        mainAxisSpacing: 10,
        mainAxisExtent: 82,
      ),
      itemBuilder: (context, idx) {
        final item = actions[idx];
        return Material(
          color: scheme.surface,
          borderRadius: BorderRadius.circular(18),
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: item.onTap,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: scheme.outline),
                boxShadow: AppColors.softShadow(scheme.brightness),
              ),
              child: Row(
                children: [
                  TintedIconBox(
                    icon: item.icon,
                    color: item.color,
                    size: 40,
                    iconSize: 20,
                    radius: 12,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          item.caption,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _AnnouncementCard extends StatelessWidget {
  const _AnnouncementCard({
    required this.notice,
    required this.language,
    required this.onTap,
  });

  final CommunityNotice notice;
  final AppLanguage language;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final content = notice.translationFor(language);
    final isUrgent = notice.urgency == NoticeUrgency.urgent;
    final accent = isUrgent ? AppColors.urgentCrimson : AppColors.royalBlue;
    final softBg = isUrgent ? AppColors.urgentCrimsonSoft : AppColors.skyBlueSoft;

    return SizedBox(
      width: 286,
      child: Material(
        color: scheme.surface,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: accent.withValues(alpha: 0.35),
                width: 1.2,
              ),
              boxShadow: AppColors.softShadow(scheme.brightness),
            ),
            child: Directionality(
              textDirection: language.textDirection,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      StatusPill(
                        label: isUrgent ? 'URGENT' : 'ANNOUNCEMENT',
                        icon: isUrgent
                            ? Icons.priority_high_rounded
                            : Icons.campaign_rounded,
                        foreground: accent,
                        background: scheme.brightness == Brightness.dark
                            ? accent.withValues(alpha: 0.22)
                            : softBg,
                      ),
                      const Spacer(),
                      Text(
                        notice.effectiveDate,
                        style: textTheme.bodySmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: accent,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 9),
                  Text(
                    content.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      height: 1.25,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${notice.neighbourhood} • ${notice.timeWindow}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.bodySmall,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _CompactClassCard extends StatelessWidget {
  const _CompactClassCard({
    required this.communityClass,
    required this.language,
    required this.registration,
    required this.onTap,
    required this.onViewPass,
  });

  final CommunityClass communityClass;
  final AppLanguage language;
  final ClassRegistration? registration;
  final VoidCallback onTap;
  final ValueChanged<ClassRegistration> onViewPass;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final content = communityClass.translationFor(language);
    final isConfirmed = registration?.status == RegistrationStatus.confirmed;

    return Material(
      color: scheme.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: scheme.outline),
            boxShadow: AppColors.softShadow(scheme.brightness),
          ),
          child: Row(
            children: [
              TintedIconBox(
                icon: communityClass.category.icon,
                color: communityClass.category.color,
                size: 46,
                iconSize: 22,
                radius: 14,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Directionality(
                  textDirection: language.textDirection,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        content.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '${communityClass.scheduleDay} • ${communityClass.scheduleTime} • ${communityClass.neighbourhood}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: textTheme.bodySmall,
                      ),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(999),
                              child: LinearProgressIndicator(
                                value: communityClass.fillRatio,
                                minHeight: 5,
                                backgroundColor:
                                    scheme.surfaceContainerHighest,
                                color: communityClass.isFull
                                    ? AppColors.warningAmber
                                    : AppColors.leafGreen,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            communityClass.isFull
                                ? 'Waitlist'
                                : '${communityClass.seatsRemaining} left',
                            style: textTheme.bodySmall?.copyWith(
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              color: communityClass.isFull
                                  ? AppColors.warningAmber
                                  : AppColors.leafGreen,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              if (isConfirmed && registration != null)
                TextButton.icon(
                  onPressed: () => onViewPass(registration!),
                  style: TextButton.styleFrom(
                    foregroundColor: AppColors.leafGreen,
                    backgroundColor: AppColors.mintSoft,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(11),
                    ),
                  ),
                  icon: const Icon(Icons.qr_code_2_rounded, size: 16),
                  label: const Text(
                    'Pass',
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w800),
                  ),
                )
              else
                const Icon(Icons.chevron_right_rounded),
            ],
          ),
        ),
      ),
    );
  }
}
