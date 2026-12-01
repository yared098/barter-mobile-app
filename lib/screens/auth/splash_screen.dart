import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/auth_provider.dart';
import '../../providers/products_provider.dart';
import '../../theme.dart';
import '../../widgets/introduction_screen.dart';
import 'login_screen.dart';
import '../home_screen.dart';
import '../barter/post_product_screen.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _fadeCtrl;
  late final Animation<double> _fadeAnim;
  late final Animation<Offset> _slideAnim;

  @override
  void initState() {
    super.initState();
    _fadeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );
    _fadeAnim = CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOutCubic);
    _slideAnim = Tween<Offset>(
      begin: const Offset(0, 0.08),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _fadeCtrl, curve: Curves.easeOutCubic));
    _fadeCtrl.forward();
    Future.microtask(_navigate);
  }

  @override
  void dispose() {
    _fadeCtrl.dispose();
    super.dispose();
  }

  Future<void> _navigate() async {
    await Future.delayed(const Duration(milliseconds: 1200));
    if (!mounted) return;

    var showIntroduction = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      showIntroduction = !(prefs.getBool('introductionCompleted') ?? false);
    } catch (error) {
      debugPrint('[Splash] Could not read introduction state: $error');
    }
    if (!mounted) return;

    if (showIntroduction) {
      await Navigator.of(context).push<void>(
        MaterialPageRoute(builder: (_) => const IntroductionScreen()),
      );
      if (!mounted) return;
    }

    var auth = ref.read(authProvider);
    var waited = 0;
    while (auth.status == AuthStatus.unknown && waited < 10000) {
      await Future.delayed(const Duration(milliseconds: 100));
      if (!mounted) return;
      auth = ref.read(authProvider);
      waited += 100;
    }

    debugPrint('[Splash] auth resolved: ${auth.status} after ${waited}ms');

    if (auth.status != AuthStatus.authenticated) {
      _go(const LoginScreen());
      return;
    }

    try {
      final products = await ref.read(myProductsProvider.future);
      if (!mounted) return;
      _go(
        products.isEmpty
            ? const PostProductScreen(isFirstProduct: true)
            : const HomeScreen(),
      );
    } catch (e) {
      debugPrint('[Splash] products fetch failed: $e');
      if (!mounted) return;
      _go(const HomeScreen());
    }
  }

  void _go(Widget screen) {
    if (!mounted) return;
    Navigator.of(context)
        .pushReplacement(MaterialPageRoute(builder: (_) => screen));
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final t = AppLocalizations.of(context);

    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Stack(
        children: [
          // ── Background gradient — fills screen ──
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppColors.primary, AppColors.primaryDark],
              ),
            ),
          ),

          // ── Radial glow (top-left) ──
          Positioned(
            top: -size.height * 0.15,
            left: -size.width * 0.2,
            child: Container(
              width: size.width * 0.9,
              height: size.width * 0.9,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withValues(alpha: 0.08),
                    Colors.white.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),

          // ── Radial glow (bottom-right) ──
          Positioned(
            bottom: -size.height * 0.2,
            right: -size.width * 0.25,
            child: Container(
              width: size.width * 0.9,
              height: size.width * 0.9,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    AppColors.primaryMid.withValues(alpha: 0.15),
                    AppColors.primaryMid.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),

          // ── ⭐ THE FIX — fill the screen, then center ──
          Positioned.fill(
            child: SafeArea(
              left: false,
              right: false,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Spacer(flex: 4),

                  // Logo + wordmark
                  FadeTransition(
                    opacity: _fadeAnim,
                    child: SlideTransition(
                      position: _slideAnim,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const _LogoBadge(),
                          const SizedBox(height: 28),
                          Text(
                            t.appName,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 30,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                              letterSpacing: -0.8,
                              height: 1.1,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            t.tagline,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.white.withValues(alpha: 0.82),
                              letterSpacing: 0.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Spacer(flex: 5),

                  // Loader dots
                  FadeTransition(opacity: _fadeAnim, child: const _LoaderDot()),

                  const SizedBox(height: 20),

                  // Loading text
                  FadeTransition(
                    opacity: _fadeAnim,
                    child: Text(
                      t.loadingBarter,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: Colors.white.withValues(alpha: 0.7),
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),

                  const Spacer(flex: 1),

                  // Footer
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Text(
                      'v1.0 · Made in Ethiopia 🇪🇹',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withValues(alpha: 0.5),
                        letterSpacing: 0.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════
//  LOGO BADGE
// ═══════════════════════════════════════════════════════

class _LogoBadge extends StatelessWidget {
  const _LogoBadge(); // ⭐ add const constructor so `const _LogoBadge()` works

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 108,
      height: 108,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.15),
            blurRadius: 30,
            offset: const Offset(0, 12),
          ),
          BoxShadow(
            color: Colors.white.withValues(alpha: 0.2),
            blurRadius: 1,
            offset: const Offset(0, -1),
          ),
        ],
      ),
      alignment: Alignment.center,
      child: const Text(
        'B',
        style: TextStyle(
          fontSize: 64,
          fontWeight: FontWeight.w900,
          color: AppColors.primary,
          height: 1,
          letterSpacing: -3,
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════
//  LOADER DOTS
// ═══════════════════════════════════════════════════════

class _LoaderDot extends StatefulWidget {
  const _LoaderDot({super.key});

  @override
  State<_LoaderDot> createState() => _LoaderDotState();
}

class _LoaderDotState extends State<_LoaderDot>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, __) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (i) {
            final t = (_ctrl.value + i * 0.15) % 1.0;
            final opacity = (0.3 + 0.7 * (1 - (t - 0.5).abs() * 2)).clamp(
              0.3,
              1.0,
            );
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              child: Opacity(
                opacity: opacity,
                child: Container(
                  width: 7,
                  height: 7,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
