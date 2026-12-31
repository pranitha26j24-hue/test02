import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'screens/classes_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/notices_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/translate_screen.dart';
import 'state/app_state.dart';
import 'widgets/notilingo_logo.dart';
import 'widgets/responsive_layout.dart';

/// Adaptive 5-tab navigation shell:
/// - Phones (< 720px): polished Bottom NavigationBar
/// - Tablets / Desktop (>= 720px): sleek left NavigationRail with brand emblem
class AppShell extends StatelessWidget {
  const AppShell({super.key});

  static const List<Widget> _screens = [
    DashboardScreen(),
    NoticesScreen(),
    ClassesScreen(),
    TranslateScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final activeIndex = state.activeTabIndex;
    final useRail = ResponsiveLayout.isTablet(context);
    final scheme = Theme.of(context).colorScheme;

    if (useRail) {
      return Scaffold(
        body: Row(
          children: [
            Container(
              decoration: BoxDecoration(
                color: scheme.surface,
                border: Border(right: BorderSide(color: scheme.outline)),
              ),
              child: SafeArea(
                child: NavigationRail(
                  backgroundColor: Colors.transparent,
                  selectedIndex: activeIndex,
                  onDestinationSelected: state.setTab,
                  labelType: NavigationRailLabelType.all,
                  indicatorColor: scheme.primaryContainer,
                  leading: const Padding(
                    padding: EdgeInsets.only(top: 12, bottom: 20),
                    child: NotiLingoLogoMark(size: 40),
                  ),
                  destinations: [
                    const NavigationRailDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home_rounded),
                      label: Text('Home'),
                    ),
                    const NavigationRailDestination(
                      icon: Icon(Icons.campaign_outlined),
                      selectedIcon: Icon(Icons.campaign_rounded),
                      label: Text('Notices'),
                    ),
                    NavigationRailDestination(
                      icon: Badge(
                        isLabelVisible: state.confirmedClassCount > 0,
                        label: Text('${state.confirmedClassCount}'),
                        child: const Icon(Icons.school_outlined),
                      ),
                      selectedIcon: Badge(
                        isLabelVisible: state.confirmedClassCount > 0,
                        label: Text('${state.confirmedClassCount}'),
                        child: const Icon(Icons.school_rounded),
                      ),
                      label: const Text('Classes'),
                    ),
                    const NavigationRailDestination(
                      icon: Icon(Icons.translate_rounded),
                      selectedIcon: Icon(Icons.translate_rounded),
                      label: Text('Translate'),
                    ),
                    const NavigationRailDestination(
                      icon: Icon(Icons.person_outline_rounded),
                      selectedIcon: Icon(Icons.person_rounded),
                      label: Text('Profile'),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              child: IndexedStack(
                index: activeIndex,
                children: _screens,
              ),
            ),
          ],
        ),
      );
    }

    return Scaffold(
      body: IndexedStack(
        index: activeIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: scheme.surface,
          border: Border(top: BorderSide(color: scheme.outlineVariant)),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(
                alpha: scheme.brightness == Brightness.dark ? 0.25 : 0.04,
              ),
              blurRadius: 16,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: NavigationBar(
          height: 70,
          backgroundColor: Colors.transparent,
          selectedIndex: activeIndex,
          onDestinationSelected: state.setTab,
          destinations: [
            const NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Home',
            ),
            const NavigationDestination(
              icon: Icon(Icons.campaign_outlined),
              selectedIcon: Icon(Icons.campaign_rounded),
              label: 'Notices',
            ),
            NavigationDestination(
              icon: Badge(
                isLabelVisible: state.confirmedClassCount > 0,
                label: Text('${state.confirmedClassCount}'),
                child: const Icon(Icons.school_outlined),
              ),
              selectedIcon: Badge(
                isLabelVisible: state.confirmedClassCount > 0,
                label: Text('${state.confirmedClassCount}'),
                child: const Icon(Icons.school_rounded),
              ),
              label: 'Classes',
            ),
            const NavigationDestination(
              icon: Icon(Icons.translate_rounded),
              selectedIcon: Icon(Icons.translate_rounded),
              label: 'Translate',
            ),
            const NavigationDestination(
              icon: Icon(Icons.person_outline_rounded),
              selectedIcon: Icon(Icons.person_rounded),
              label: 'Profile',
            ),
          ],
        ),
      ),
    );
  }
}
