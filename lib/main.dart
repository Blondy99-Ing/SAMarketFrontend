import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import 'core/theme/app_theme.dart';
import 'core/utils/app_state.dart';
import 'features/onboarding/onboarding_screen.dart';
import 'features/auth/auth_screen.dart';
import 'features/home/main_shell.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp, DeviceOrientation.portraitDown]);
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.dark,
  ));
  runApp(
    ChangeNotifierProvider(create: (_) => AppState(), child: const SamarketApp()),
  );
}

class SamarketApp extends StatelessWidget {
  const SamarketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Samarket',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const _RootNavigator(),
    );
  }
}

// ── Root navigator : splash → onboarding → auth → app ─────────
class _RootNavigator extends StatefulWidget {
  const _RootNavigator();

  @override
  State<_RootNavigator> createState() => _RootNavigatorState();
}

class _RootNavigatorState extends State<_RootNavigator> {
  _Stage _stage = _Stage.splash;

  @override
  void initState() {
    super.initState();
    // Auto-advance from splash after animation
    Future.delayed(const Duration(milliseconds: 2200), () {
      if (mounted) setState(() => _stage = _Stage.onboarding);
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 450),
      transitionBuilder: (child, anim) => FadeTransition(opacity: anim, child: child),
      child: switch (_stage) {
        _Stage.splash    => const _SplashScreen(key: ValueKey('splash')),
        _Stage.onboarding => OnboardingScreen(key: const ValueKey('onboarding'), onDone: () => setState(() => _stage = _Stage.auth)),
        _Stage.auth      => AuthScreen(key: const ValueKey('auth'), onEnterApp: () => setState(() => _stage = _Stage.app)),
        _Stage.app       => MainShell(key: const ValueKey('app'), onLogout: () => setState(() => _stage = _Stage.onboarding)),
      },
    );
  }
}

enum _Stage { splash, onboarding, auth, app }

// ── Splash screen ──────────────────────────────────────────────
class _SplashScreen extends StatelessWidget {
  const _SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.dark,
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Logo mark
            Container(
              width: 88, height: 88,
              decoration: BoxDecoration(
                color: AppColors.orange,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [BoxShadow(color: AppColors.orange.withOpacity(0.4), blurRadius: 30, offset: const Offset(0, 12))],
              ),
              child: const Center(child: Text('S', style: TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.w900, height: 1))),
            )
            .animate()
            .scale(begin: const Offset(0.5, 0.5), end: const Offset(1, 1), duration: 600.ms, curve: Curves.elasticOut)
            .fadeIn(duration: 400.ms),

            const SizedBox(height: 24),

            Text('SAMARKET', style: GoogleFonts.orbitron(fontSize: 26, fontWeight: FontWeight.w900, color: Colors.white, letterSpacing: 4))
            .animate(delay: 300.ms)
            .fadeIn(duration: 500.ms)
            .slideY(begin: 0.3, end: 0, duration: 500.ms, curve: Curves.easeOut),

            const SizedBox(height: 8),

            const Text('Super App Commerce & Services',
              style: TextStyle(color: Colors.white54, fontSize: 13, letterSpacing: 0.5))
            .animate(delay: 500.ms)
            .fadeIn(duration: 400.ms),

            const SizedBox(height: 48),

            SizedBox(
              width: 28, height: 28,
              child: CircularProgressIndicator(strokeWidth: 2.5, color: AppColors.orange.withOpacity(0.7)),
            ).animate(delay: 800.ms).fadeIn(duration: 300.ms),
          ],
        ),
      ),
    );
  }
}
