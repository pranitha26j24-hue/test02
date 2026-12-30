import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'screens/classes_screen.dart';
import 'screens/notices_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/translate_screen.dart';
import 'state/app_state.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key});

  static const List<Widget> _screens = [
    NoticesScreen(),
    ClassesScreen(),
    TranslateScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppState>();
    final activeIndex = state.activeTabIndex;

    return Scaffold(
      body: IndexedStack(
        index: activeIndex,
        children: _screens,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: activeIndex,
        onDestinationSelected: state.setTab,
        destinations: [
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
    );
  }
}
