import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'app_shell.dart';
import 'screens/splash_screen.dart';
import 'screens/welcome_screen.dart';
import 'state/app_state.dart';
import 'theme/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  final appState = AppState();
  unawaited(appState.hydrate());
  runApp(NotiLingoApp(state: appState));
}

class NotiLingoApp extends StatelessWidget {
  const NotiLingoApp({
    super.key,
    this.state,
    this.showSplash = true,
    this.showWelcome = true,
  });

  final AppState? state;
  final bool showSplash;
  final bool showWelcome;

  @override
  Widget build(BuildContext context) {
    final providedState = state;
    if (providedState != null) {
      return ChangeNotifierProvider<AppState>.value(
        value: providedState,
        child: _NotiLingoMaterialApp(
          showSplash: showSplash,
          showWelcome: showWelcome,
        ),
      );
    }

    return ChangeNotifierProvider<AppState>(
      create: (_) {
        final s = AppState();
        unawaited(s.hydrate());
        return s;
      },
      child: _NotiLingoMaterialApp(
        showSplash: showSplash,
        showWelcome: showWelcome,
      ),
    );
  }
}

class _NotiLingoMaterialApp extends StatelessWidget {
  const _NotiLingoMaterialApp({
    required this.showSplash,
    required this.showWelcome,
  });

  final bool showSplash;
  final bool showWelcome;

  @override
  Widget build(BuildContext context) {
    final profile = context.watch<AppState>().profile;
    final Widget entry = showSplash
        ? SplashScreen(showWelcomeAfter: showWelcome)
        : (showWelcome ? const WelcomeScreen() : const AppShell());

    return MaterialApp(
      title: 'NotiLingo',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      darkTheme: AppTheme.dark(),
      themeMode: profile.themeMode,
      builder: (context, child) {
        final media = MediaQuery.of(context);
        return MediaQuery(
          data: media.copyWith(
            textScaler: TextScaler.linear(profile.textScale),
          ),
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: entry,
    );
  }
}
