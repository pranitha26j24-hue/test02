import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../models/app_language.dart';
import '../models/community_class.dart';
import '../state/app_state.dart';
import '../theme/app_theme.dart';
import '../widgets/class_card.dart';
import '../widgets/host_class_sheet.dart';
import '../widgets/language_chip.dart';
import '../widgets/register_class_sheet.dart';
import '../widgets/registration_pass_sheet.dart';
import '../widgets/responsive_layout.dart';
import '../widgets/section_header.dart';
import 'class_detail_screen.dart';
import 'class_registration_screen.dart';

enum _ClassFeedMode { all, registered, waitlist }

class ClassesScreen extends StatefulWidget {
  const ClassesScreen({super.key});

  @override
  State<ClassesScreen> createState() => _ClassesScreenState();
}

class _ClassesScreenState extends State<ClassesScreen> {
  final _searchController = TextEditingController();
  _ClassFeedMode _mode = _ClassFeedMode.all;
  ClassCategory? _selectedCategory;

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

    final filtered = state.classes.where((cls) {
      final reg = state.registrationFor(cls.id);
      if (_mode == _ClassFeedMode.registered &&
          reg?.status != RegistrationStatus.confirmed) {
        return false;
      }
      if (_mode == _ClassFeedMode.waitlist &&
          reg?.status != RegistrationStatus.waitlisted) {
        return false;
      }
      if (_selectedCategory != null && cls.category != _selectedCategory) {
        return false;
      }
      if (state.selectedNeighbourhoodFilter != Neighbourhoods.all &&
          cls.neighbourhood != state.selectedNeighbourhoodFilter) {
        return false;
      }
      if (query.isNotEmpty) {
        final content = cls.translationFor(lang);
        final en = cls.translationFor(AppLanguage.en);
        final hay = [
          content.title,
          content.subtitle,
          en.title,
          cls.instructor,
          cls.venue,
          cls.neighbourhood,
          cls.category.label,
        ].join(' ').toLowerCase();
        if (!hay.contains(query)) return false;
      }
      return true;
    }).toList();

    return Scaffold(
      appBar: AppBar(
        titleSpacing: hPad.left,
        title: const Text('Neighbourhood Classes'),
        actions: [
          IconButton(
            tooltip: 'Open registration form',
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(
                builder: (_) => const ClassRegistrationScreen(),
              ),
            ),
            icon: const Icon(Icons.assignment_ind_outlined, size: 22),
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
          final created = await showHostClassSheet(
            context: context,
            state: state,
          );
          if (created != null && context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Your class is now open for registration'),
              ),
            );
          }
        },
        icon: const Icon(Icons.add_rounded),
        label: const Text('Host Class'),
      ),
      body: ResponsiveCenter(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.fromLTRB(hPad.left, 4, hPad.right, 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Interactive summary stat strip
                    Row(
                      children: [
                        StatTile(
                          value: '${state.classes.length}',
                          label: 'Open Classes',
                          icon: Icons.school_outlined,
                          tint: scheme.primary,
                          onTap: () =>
                              setState(() => _mode = _ClassFeedMode.all),
                        ),
                        const SizedBox(width: 8),
                        StatTile(
                          value: '${state.confirmedClassCount}',
                          label: 'Registered',
                          icon: Icons.check_circle_outline_rounded,
                          tint: AppColors.successSage,
                          onTap: () =>
                              setState(() => _mode = _ClassFeedMode.registered),
                        ),
                        const SizedBox(width: 8),
                        StatTile(
                          value: '${state.waitlistedClassCount}',
                          label: 'Waitlisted',
                          icon: Icons.hourglass_empty_rounded,
                          tint: AppColors.warningAmber,
                          onTap: () =>
                              setState(() => _mode = _ClassFeedMode.waitlist),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Search bar
                    TextField(
                      controller: _searchController,
                      onChanged: (_) => setState(() {}),
                      decoration: InputDecoration(
                        hintText: 'Search classes, skills, or instructors...',
                        prefixIcon: const Icon(Icons.search_rounded, size: 20),
                        suffixIcon: query.isNotEmpty
                            ? IconButton(
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() {});
                                },
                                icon: const Icon(Icons.clear_rounded, size: 18),
                              )
                            : null,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // All / Registered / Waitlist segmented toggle
                    SizedBox(
                      width: double.infinity,
                      child: SegmentedButton<_ClassFeedMode>(
                        segments: const [
                          ButtonSegment(
                            value: _ClassFeedMode.all,
                            label: Text('All'),
                          ),
                          ButtonSegment(
                            value: _ClassFeedMode.registered,
                            label: Text('Registered'),
                          ),
                          ButtonSegment(
                            value: _ClassFeedMode.waitlist,
                            label: Text('Waitlist'),
                          ),
                        ],
                        selected: {_mode},
                        onSelectionChanged: (sel) {
                          setState(() => _mode = sel.first);
                        },
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Category chips
                    SizedBox(
                      height: 36,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        children: [
                          _CatChip(
                            label: 'All Topics',
                            selected: _selectedCategory == null,
                            onTap: () =>
                                setState(() => _selectedCategory = null),
                          ),
                          const SizedBox(width: 6),
                          ...ClassCategory.values.map(
                            (cat) => Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: _CatChip(
                                label: cat.label,
                                selected: _selectedCategory == cat,
                                onTap: () => setState(() {
                                  _selectedCategory =
                                      _selectedCategory == cat ? null : cat;
                                }),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${filtered.length} ${filtered.length == 1 ? 'class' : 'classes'} in ${state.selectedNeighbourhoodFilter}',
                      style: textTheme.bodySmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (filtered.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: EmptyStateCard(
                  icon: Icons.event_busy_outlined,
                  title: 'No classes match this view',
                  message: _mode == _ClassFeedMode.waitlist
                      ? 'You have no waitlisted classes right now.'
                      : 'Clear filters to browse all free and low-cost community workshops.',
                  actionLabel: 'Show all classes',
                  onAction: () {
                    _searchController.clear();
                    state.setNeighbourhoodFilter(Neighbourhoods.all);
                    setState(() {
                      _mode = _ClassFeedMode.all;
                      _selectedCategory = null;
                    });
                  },
                ),
              )
            else if (isWide)
              SliverPadding(
                padding: EdgeInsets.fromLTRB(hPad.left, 4, hPad.right, 96),
                sliver: SliverGrid(
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    crossAxisSpacing: 14,
                    mainAxisSpacing: 14,
                    mainAxisExtent: 268,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final cls = filtered[index];
                      final reg = state.registrationFor(cls.id);
                      return ClassCard(
                        communityClass: cls,
                        preferredLanguage: lang,
                        registration: reg,
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<void>(
                            builder: (_) => ClassDetailScreen(classId: cls.id),
                          ),
                        ),
                        onPrimaryAction: () => _handlePrimaryAction(
                          context,
                          state,
                          cls,
                          reg,
                        ),
                      );
                    },
                    childCount: filtered.length,
                  ),
                ),
              )
            else
              SliverPadding(
                padding: EdgeInsets.fromLTRB(hPad.left, 4, hPad.right, 96),
                sliver: SliverList.separated(
                  itemCount: filtered.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final cls = filtered[index];
                    final reg = state.registrationFor(cls.id);
                    return ClassCard(
                      communityClass: cls,
                      preferredLanguage: lang,
                      registration: reg,
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => ClassDetailScreen(classId: cls.id),
                        ),
                      ),
                      onPrimaryAction: () => _handlePrimaryAction(
                        context,
                        state,
                        cls,
                        reg,
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _handlePrimaryAction(
    BuildContext context,
    AppState state,
    CommunityClass cls,
    ClassRegistration? existing,
  ) async {
    if (existing != null) {
      await showRegistrationPassSheet(
        context: context,
        communityClass: cls,
        registration: existing,
        preferredLanguage: state.preferredLanguage,
        onCancel: () {
          state.cancelRegistration(cls.id);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Registration cancelled — seat released'),
            ),
          );
        },
      );
      return;
    }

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
        preferredLanguage: state.preferredLanguage,
        onCancel: () {
          state.cancelRegistration(cls.id);
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Registration cancelled — seat released'),
            ),
          );
        },
      );
    }
  }
}

class _CatChip extends StatelessWidget {
  const _CatChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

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
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: selected ? scheme.onPrimary : scheme.onSurface,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
