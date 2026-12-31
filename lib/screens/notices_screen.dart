import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/app_language.dart';
import '../models/notice.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/admin_upload_notice_sheet.dart';
import '../widgets/language_chip.dart';
import '../widgets/notilingo_logo.dart';
import '../widgets/notice_card.dart';
import '../widgets/post_notice_sheet.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';
import 'notice_detail_screen.dart';
import 'onboarding_screen.dart';

class NoticesScreen extends StatefulWidget {
  const NoticesScreen({super.key});

  @override
  State<NoticesScreen> createState() => _NoticesScreenState();
}

class _NoticesScreenState extends State<NoticesScreen> {
  final _searchController = TextEditingController();
  bool _savedOnly = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final lang = state.preferredLanguage;
    final query = _searchController.text.trim().toLowerCase();
    final isWide = ResponsiveLayout.isTablet(context);
    final hPad = ResponsiveLayout.pageHorizontalPadding(context);

    final selectedCategory = state.selectedNoticeCategory;
    final filteredNotices = state.notices.where((notice) {
      if (_savedOnly && !state.isBookmarked(notice.id)) return false;
      if (selectedCategory != null && notice.category != selectedCategory) {
        return false;
      }
      if (state.selectedNeighbourhoodFilter != Neighbourhoods.all &&
          notice.neighbourhood != state.selectedNeighbourhoodFilter) {
        return false;
      }
      if (query.isNotEmpty) {
        final localized = notice.translationFor(lang);
        final original = notice.originalTranslation;
        final haystack = [
          localized.title,
          localized.summary,
          localized.body,
          original.title,
          original.body,
          notice.neighbourhood,
          notice.issuer,
          notice.category.label,
        ].join(' ').toLowerCase();
        if (!haystack.contains(query)) return false;
      }
      return true;
    }).toList();

    final pinnedUrgent = query.isEmpty && selectedCategory == null && !_savedOnly
        ? state.pinnedUrgentNotice
        : null;
    final firstName = state.profile.displayName.trim().split(' ').first;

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
            tooltip: 'Admin upload (text, image, PDF)',
            onPressed: () async {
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
            icon: const Icon(Icons.cloud_upload_outlined, size: 22),
          ),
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
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () async {
          final created = await showPostNoticeSheet(
            context: context,
            state: state,
          );
          if (created != null && context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Notice published & translated for neighbours'),
              ),
            );
          }
        },
        icon: const Icon(Icons.add_rounded),
        label: const Text('Post Notice'),
      ),
      body: ResponsiveCenter(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(hPad.left, 6, hPad.right, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Welcoming gradient hero banner with quick actions
                    _WelcomeHeroBanner(
                      firstName: firstName.isEmpty ? 'Neighbour' : firstName,
                      language: lang,
                      unreadCount: (state.notices.length - state.readNoticeIds.length)
                          .clamp(0, state.notices.length),
                      classCount: state.confirmedClassCount,
                      onQuickTranslate: () => state.setTab(3),
                      onOpenClasses: () => state.setTab(2),
                    ),
                    const SizedBox(height: 12),

                    // Search + area dropdown row
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _searchController,
                            onChanged: (_) => setState(() {}),
                            decoration: InputDecoration(
                              hintText: 'Search notices in ${lang.englishName}...',
                              prefixIcon:
                                  const Icon(Icons.search_rounded, size: 20),
                              suffixIcon: query.isNotEmpty
                                  ? IconButton(
                                      onPressed: () {
                                        _searchController.clear();
                                        setState(() {});
                                      },
                                      icon: const Icon(
                                        Icons.clear_rounded,
                                        size: 18,
                                      ),
                                    )
                                  : null,
                              contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14,
                                vertical: 12,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        PopupMenuButton<String>(
                          tooltip: 'Filter by neighbourhood',
                          initialValue: state.selectedNeighbourhoodFilter,
                          onSelected: state.setNeighbourhoodFilter,
                          itemBuilder: (ctx) => Neighbourhoods.zones
                              .map(
                                (z) => PopupMenuItem(
                                  value: z,
                                  child: Row(
                                    children: [
                                      Icon(
                                        z == state.selectedNeighbourhoodFilter
                                            ? Icons.radio_button_checked_rounded
                                            : Icons.radio_button_off_rounded,
                                        size: 18,
                                        color: scheme.primary,
                                      ),
                                      const SizedBox(width: 8),
                                      Text(z),
                                    ],
                                  ),
                                ),
                              )
                              .toList(),
                          child: Container(
                            height: 50,
                            width: 50,
                            decoration: BoxDecoration(
                              color: state.selectedNeighbourhoodFilter ==
                                      Neighbourhoods.all
                                  ? scheme.surface
                                  : scheme.primaryContainer,
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: state.selectedNeighbourhoodFilter ==
                                        Neighbourhoods.all
                                    ? scheme.outline
                                    : scheme.primary,
                              ),
                            ),
                            child: Icon(
                              Icons.location_on_outlined,
                              color: scheme.primary,
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Urgent pinned alert banner
                    if (pinnedUrgent != null) ...[
                      const SizedBox(height: 12),
                      _UrgentAlertBanner(
                        notice: pinnedUrgent,
                        language: lang,
                        onTap: () => _openDetail(context, pinnedUrgent.id),
                      ),
                    ],

                    const SizedBox(height: 12),

                    // Category chips
                    SizedBox(
                      height: 38,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _FilterChipItem(
                            label: 'All',
                            selected: selectedCategory == null && !_savedOnly,
                            onTap: () {
                              state.setNoticeCategoryFilter(null);
                              setState(() => _savedOnly = false);
                            },
                          ),
                          const SizedBox(width: 6),
                          _FilterChipItem(
                            label: 'Saved (${state.bookmarkedNoticeIds.length})',
                            icon: Icons.bookmark_rounded,
                            selected: _savedOnly,
                            onTap: () {
                              setState(() => _savedOnly = !_savedOnly);
                              if (_savedOnly) state.setNoticeCategoryFilter(null);
                            },
                          ),
                          const SizedBox(width: 6),
                          ...NoticeCategory.values.map(
                            (cat) => Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: _FilterChipItem(
                                label:
                                    '${cat.shortLabel} (${state.countNoticesByCategory(cat)})',
                                icon: cat.icon,
                                selected: selectedCategory == cat,
                                onTap: () {
                                  setState(() => _savedOnly = false);
                                  state.setNoticeCategoryFilter(
                                    selectedCategory == cat ? null : cat,
                                  );
                                },
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Results summary line
                    Row(
                      children: [
                        Text(
                          '${filteredNotices.length} ${filteredNotices.length == 1 ? 'notice' : 'notices'}',
                          style: textTheme.labelLarge?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          state.profile.autoTranslate
                              ? Icons.auto_awesome_rounded
                              : Icons.language_rounded,
                          size: 14,
                          color: scheme.primary,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          state.profile.autoTranslate
                              ? 'Auto-translated to ${lang.nativeName}'
                              : 'Showing original language',
                          style: textTheme.bodySmall?.copyWith(
                            color: scheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            if (filteredNotices.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyStateCard(
                  icon: Icons.mark_email_read_outlined,
                  title: 'No matching notices',
                  message:
                      'Try switching your area filter, clearing search, or posting a new community notice.',
                  actionLabel: 'Reset filters',
                  onAction: () {
                    _searchController.clear();
                    state.setNeighbourhoodFilter(Neighbourhoods.all);
                    state.setNoticeCategoryFilter(null);
                    setState(() => _savedOnly = false);
                  },
                ),
              )
            else if (isWide)
              SliverPadding(
                padding: EdgeInsets.fromLTRB(hPad.left, 2, hPad.right, 96),
                sliver: SliverGrid(
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    mainAxisExtent: 238,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final notice = filteredNotices[index];
                      return NoticeCard(
                        notice: notice,
                        preferredLanguage: lang,
                        autoTranslate: state.profile.autoTranslate,
                        isBookmarked: state.isBookmarked(notice.id),
                        isRead: state.isRead(notice.id),
                        onTap: () => _openDetail(context, notice.id),
                        onToggleBookmark: () => state.toggleBookmark(notice.id),
                      );
                    },
                    childCount: filteredNotices.length,
                  ),
                ),
              )
            else
              SliverPadding(
                padding: EdgeInsets.fromLTRB(hPad.left, 2, hPad.right, 96),
                sliver: SliverList.separated(
                  itemCount: filteredNotices.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 11),
                  itemBuilder: (context, index) {
                    final notice = filteredNotices[index];
                    return NoticeCard(
                      notice: notice,
                      preferredLanguage: lang,
                      autoTranslate: state.profile.autoTranslate,
                      isBookmarked: state.isBookmarked(notice.id),
                      isRead: state.isRead(notice.id),
                      onTap: () => _openDetail(context, notice.id),
                      onToggleBookmark: () => state.toggleBookmark(notice.id),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  void _openDetail(BuildContext context, String noticeId) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => NoticeDetailScreen(noticeId: noticeId),
      ),
    );
  }
}

class _WelcomeHeroBanner extends StatelessWidget {
  const _WelcomeHeroBanner({
    required this.firstName,
    required this.language,
    required this.unreadCount,
    required this.classCount,
    required this.onQuickTranslate,
    required this.onOpenClasses,
  });

  final String firstName;
  final AppLanguage language;
  final int unreadCount;
  final int classCount;
  final VoidCallback onQuickTranslate;
  final VoidCallback onOpenClasses;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: AppColors.brandGradient,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: AppColors.royalBlue.withValues(alpha: 0.22),
            blurRadius: 18,
            offset: const Offset(0, 8),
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
                      'Hello, $firstName 👋',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                        letterSpacing: -0.2,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '$unreadCount unread alerts • $classCount joined ${classCount == 1 ? 'class' : 'classes'}',
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFE6F3FC),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  language.nativeName,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _HeroActionButton(
                icon: Icons.translate_rounded,
                label: 'Translate Notice',
                onTap: onQuickTranslate,
              ),
              _HeroActionButton(
                icon: Icons.school_outlined,
                label: 'Explore Classes',
                onTap: onOpenClasses,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HeroActionButton extends StatelessWidget {
  const _HeroActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: AppColors.royalBlue),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12.5,
                  fontWeight: FontWeight.w700,
                  color: AppColors.royalBlueDark,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _UrgentAlertBanner extends StatelessWidget {
  const _UrgentAlertBanner({
    required this.notice,
    required this.language,
    required this.onTap,
  });

  final CommunityNotice notice;
  final AppLanguage language;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final content = notice.translationFor(language);
    return Material(
      color: AppColors.urgentCrimson,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.priority_high_rounded,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Directionality(
                  textDirection: language.textDirection,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'URGENT • ${notice.neighbourhood.toUpperCase()}',
                        style: const TextStyle(
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.6,
                          color: Color(0xFFFFDCD9),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        content.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontSize: 14.5,
                          fontWeight: FontWeight.w800,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${notice.effectiveDate} • ${notice.timeWindow}',
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFFFFE6E3),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 16,
                color: Colors.white,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterChipItem extends StatelessWidget {
  const _FilterChipItem({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 180),
      curve: Curves.easeOutCubic,
      decoration: ShapeDecoration(
        color: selected ? scheme.primary : scheme.surface,
        shape: StadiumBorder(
          side: BorderSide(color: selected ? scheme.primary : scheme.outline),
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 7),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(
                    icon,
                    size: 14,
                    color:
                        selected ? scheme.onPrimary : scheme.onSurfaceVariant,
                  ),
                  const SizedBox(width: 5),
                ],
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: selected ? scheme.onPrimary : scheme.onSurface,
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
