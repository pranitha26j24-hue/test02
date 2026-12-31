import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import 'app_shell.dart';
import 'screens/splash_screen.dart';
import 'screens/welcome_screen.dart';
import 'services/voice_service.dart';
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
    this.voiceService,
    this.showSplash = true,
    this.showWelcome = true,
  });

  final AppState? state;
  final VoiceService? voiceService;
  final bool showSplash;
  final bool showWelcome;

  @override
  Widget build(BuildContext context) {
    final providedState = state;
    final providedVoice = voiceService;

    return MultiProvider(
      providers: [
        if (providedState != null)
          ChangeNotifierProvider<AppState>.value(value: providedState)
        else
          ChangeNotifierProvider<AppState>(
            create: (_) {
              final s = AppState();
              unawaited(s.hydrate());
              return s;
            },
          ),
        if (providedVoice != null)
          ChangeNotifierProvider<VoiceService>.value(value: providedVoice)
        else
          ChangeNotifierProvider<VoiceService>(
            create: (_) => VoiceService(),
          ),
      ],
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
