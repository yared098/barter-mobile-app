import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../config.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/auth_provider.dart';
import '../../providers/locale_provider.dart';
import '../../providers/products_provider.dart';
import '../../theme.dart';
import '../../widgets/language_picker_sheet.dart';
import '../home_screen.dart';
import '../barter/post_product_screen.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final _emailCtrl = TextEditingController(
    text: AppConfig.showDevHelpers ? AppConfig.devTestEmail : '',
  );
  final _passwordCtrl = TextEditingController(
    text: AppConfig.showDevHelpers ? AppConfig.devTestPassword : '',
  );
  final _formKey = GlobalKey<FormState>();

  bool _emailLoading = false;
  bool _googleLoading = false;
  bool _obscure = true;
  String? _error;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _navigateAfterAuth() async {
    try {
      final products = await ref.read(myProductsProvider.future);
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) => products.isEmpty
              ? const PostProductScreen(isFirstProduct: true)
              : const HomeScreen(),
        ),
        (_) => false,
      );
    } catch (_) {
      if (!mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const HomeScreen()),
        (_) => false,
      );
    }
  }

  Future<void> _loginWithEmail() async {
    FocusScope.of(context).unfocus();
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _emailLoading = true;
      _error = null;
    });

    final ok = await ref
        .read(authProvider.notifier)
        .loginWithPassword(_emailCtrl.text.trim(), _passwordCtrl.text);

    if (!mounted) return;

    if (!ok) {
      setState(() {
        _error = ref.read(authProvider).error;
        _emailLoading = false;
      });
      return;
    }

    await _navigateAfterAuth();
  }

  Future<void> _loginWithGoogle() async {
    FocusScope.of(context).unfocus();
    setState(() {
      _googleLoading = true;
      _error = null;
    });

    final ok = await ref.read(authProvider.notifier).loginWithGoogle();
    if (!mounted) return;

    if (!ok) {
      setState(() {
        _error = ref.read(authProvider).error;
        _googleLoading = false;
      });
      return;
    }

    await _navigateAfterAuth();
  }

  void _showLanguageSheet(BuildContext context) {
    showLanguagePickerSheet(context);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final currentLang = ref.watch(localeProvider).languageCode;
    final langLabel = supportedLanguages.firstWhere(
      (language) => language['code'] == currentLang,
      orElse: () => supportedLanguages.first,
    )['name']!;

    return Theme(
      data: AppTheme.dark,
      child: Builder(
        builder: (context) {
          final colors = Theme.of(context).colorScheme;

          return Scaffold(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            resizeToAvoidBottomInset: true,
            body: Stack(
              children: [
                // ══════ Soft green glow behind logo ══════
                Positioned(
                  top: -60,
                  left: 0,
                  right: 0,
                  height: 340,
                  child: IgnorePointer(
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: const Alignment(0, -0.3),
                          radius: 1.1,
                          colors: [
                            colors.primary.withValues(alpha: 0.2),
                            colors.primary.withValues(alpha: 0.06),
                            colors.surface.withValues(alpha: 0),
                          ],
                          stops: const [0.0, 0.55, 1.0],
                        ),
                      ),
                    ),
                  ),
                ),

                // ══════ Content ══════
                SafeArea(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final h = constraints.maxHeight;
                      final isCompact = h < 700;

                      final gapL = isCompact ? 22.0 : 30.0;
                      final gapM = isCompact ? 14.0 : 18.0;
                      final gapS = isCompact ? 10.0 : 12.0;
                      final logoSize = isCompact ? 112.0 : 132.0;
                      final titleSize = isCompact ? 24.0 : 28.0;
                      final subtitleSize = isCompact ? 13.5 : 14.5;

                      return SingleChildScrollView(
                        physics: const ClampingScrollPhysics(),
                        child: ConstrainedBox(
                          constraints: BoxConstraints(minHeight: h),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 420),
                              child: Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 24,
                                  vertical: isCompact ? 16 : 20,
                                ),
                                child: _AnimatedEntrance(
                                  child: Form(
                                    key: _formKey,
                                    child: Column(
                                      mainAxisSize: MainAxisSize.min,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.stretch,
                                      children: [
                                        Align(
                                          alignment: Alignment.centerRight,
                                          child: _LanguageChip(
                                            label: langLabel,
                                            onTap: () =>
                                                _showLanguageSheet(context),
                                          ),
                                        ),
                                        SizedBox(height: gapM),
                                        Center(child: _Logo(size: logoSize)),
                                        SizedBox(height: gapS),
                                        Text(
                                          t.tagline,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: subtitleSize,
                                            color: colors.onSurfaceVariant,
                                            height: 1.5,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                        SizedBox(height: gapM),

                                        // ══════ HEADLINE ══════
                                        Text(
                                          t.welcome,
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontSize: titleSize,
                                            fontWeight: FontWeight.w800,
                                            color: colors.onSurface,
                                            letterSpacing: -0.6,
                                            height: 1.15,
                                          ),
                                        ),
                                        SizedBox(height: gapS),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 12,
                                          ),
                                          child: Text(
                                            t.signInToContinue,
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontSize: subtitleSize,
                                              color: colors.onSurfaceVariant,
                                              height: 1.5,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: gapL),

                                        // ══════ EMAIL ══════
                                        _FloatingField(
                                          label: t.email,
                                          hint: t.emailHint,
                                          controller: _emailCtrl,
                                          keyboardType:
                                              TextInputType.emailAddress,
                                          textInputAction: TextInputAction.next,
                                          validator: (v) {
                                            final value = (v ?? '').trim();
                                            if (value.isEmpty) {
                                              return t.emailRequired;
                                            }
                                            final re = RegExp(
                                              r'^[\w.+-]+@[\w-]+\.[\w.-]+$',
                                            );
                                            if (!re.hasMatch(value)) {
                                              return t.emailInvalid;
                                            }
                                            return null;
                                          },
                                        ),
                                        SizedBox(height: gapS),

                                        // ══════ PASSWORD ══════
                                        _FloatingField(
                                          label: t.password,
                                          hint: t.passwordHint,
                                          controller: _passwordCtrl,
                                          obscure: _obscure,
                                          textInputAction: TextInputAction.done,
                                          onFieldSubmitted: (_) =>
                                              _loginWithEmail(),
                                          validator: (v) {
                                            if ((v ?? '').isEmpty) {
                                              return t.passwordRequired;
                                            }
                                            if ((v ?? '').length < 6) {
                                              return t.passwordMinLength;
                                            }
                                            return null;
                                          },
                                          suffix: IconButton(
                                            onPressed: () => setState(
                                              () => _obscure = !_obscure,
                                            ),
                                            icon: Icon(
                                              _obscure
                                                  ? Icons
                                                        .visibility_off_outlined
                                                  : Icons.visibility_outlined,
                                              size: 20,
                                              color: colors.onSurfaceVariant,
                                            ),
                                            splashRadius: 20,
                                            tooltip: _obscure
                                                ? t.showPassword
                                                : t.hidePassword,
                                          ),
                                        ),

                                        // ══════ ERROR ══════
                                        if (_error != null) ...[
                                          SizedBox(height: gapS),
                                          _ErrorBanner(message: _error!),
                                        ],

                                        SizedBox(height: gapM),

                                        // ══════ SIGN IN ══════
                                        _PrimaryButton(
                                          label: t.signIn,
                                          loading: _emailLoading,
                                          onPressed: _loginWithEmail,
                                        ),
                                        SizedBox(height: gapL),

                                        // ══════ OR DIVIDER ══════
                                        _OrDivider(text: t.orContinueWith),
                                        SizedBox(height: gapM),

                                        // ══════ GOOGLE (single, full-width) ══════
                                        _GoogleSignInButton(
                                          loading: _googleLoading,
                                          disabled: _emailLoading,
                                          onPressed: _loginWithGoogle,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════
//  Animated entrance wrapper
// ═══════════════════════════════════════════════════════

class _AnimatedEntrance extends StatefulWidget {
  final Widget child;
  const _AnimatedEntrance({required this.child});

  @override
  State<_AnimatedEntrance> createState() => _AnimatedEntranceState();
}

class _AnimatedEntranceState extends State<_AnimatedEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 550),
    );
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeOutCubic);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.06),
      end: Offset.zero,
    ).animate(_fade);
    _ctrl.forward();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

// ═══════════════════════════════════════════════════════
//  Logo
// ═══════════════════════════════════════════════════════

class _Logo extends StatelessWidget {
  final double size;
  const _Logo({required this.size});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: const Color(0xFFF5F8F6),
        borderRadius: BorderRadius.circular(size * 0.28),
        boxShadow: [
          BoxShadow(
            color: colors.primary.withValues(alpha: 0.2),
            blurRadius: 26,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      padding: EdgeInsets.all(size * 0.04),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.24),
        child: Image.asset(
          'assets/native.png',
          fit: BoxFit.contain,
          semanticLabel: AppLocalizations.of(context).appName,
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════
//  Language chip
// ═══════════════════════════════════════════════════════

class _LanguageChip extends StatelessWidget {
  final String label;
  final VoidCallback onTap;

  const _LanguageChip({required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: colors.surfaceContainerHighest,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppColors.primary.withValues(alpha: 0.2)),
            boxShadow: [
              BoxShadow(
                color: AppColors.primary.withValues(alpha: 0.06),
                blurRadius: 8,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.language, size: 14, color: colors.primary),
              const SizedBox(width: 5),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  color: colors.primary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════
//  Floating label field
// ═══════════════════════════════════════════════════════

class _FloatingField extends StatelessWidget {
  final String label;
  final String hint;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final String? Function(String?)? validator;
  final Widget? suffix;
  final bool obscure;
  final void Function(String)? onFieldSubmitted;

  const _FloatingField({
    required this.label,
    required this.hint,
    required this.controller,
    this.keyboardType,
    this.textInputAction,
    this.validator,
    this.suffix,
    this.obscure = false,
    this.onFieldSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      obscureText: obscure,
      validator: validator,
      onFieldSubmitted: onFieldSubmitted,
      style: TextStyle(
        fontSize: 15,
        color: Theme.of(context).colorScheme.onSurface,
      ),
      decoration: InputDecoration(
        filled: true,
        fillColor: Theme.of(context).colorScheme.surfaceContainerHighest,
        labelText: label,
        hintText: hint,
        hintStyle: TextStyle(
          fontSize: 14,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        labelStyle: TextStyle(
          fontSize: 14,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        floatingLabelStyle: TextStyle(
          fontSize: 13,
          color: Theme.of(context).colorScheme.primary,
          fontWeight: FontWeight.w600,
        ),
        suffixIcon: suffix,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 18,
          vertical: 18,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Theme.of(context).colorScheme.outline),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Theme.of(context).colorScheme.outline),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.primary,
            width: 2,
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════
//  Primary (Sign In) button
// ═══════════════════════════════════════════════════════

class _PrimaryButton extends StatelessWidget {
  final String label;
  final bool loading;
  final VoidCallback? onPressed;

  const _PrimaryButton({
    required this.label,
    required this.loading,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      height: 54,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.28),
            blurRadius: 18,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: ElevatedButton(
        onPressed: loading ? null : onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primary,
          foregroundColor: colors.onPrimary,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: loading
            ? SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: colors.onPrimary,
                ),
              )
            : Text(
                label,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.2,
                ),
              ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════
//  Error banner
// ═══════════════════════════════════════════════════════

class _ErrorBanner extends StatelessWidget {
  final String message;
  const _ErrorBanner({required this.message});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: colors.error.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.error.withValues(alpha: 0.35)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 1),
            child: Icon(Icons.error_outline, color: colors.error, size: 16),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              message,
              style: TextStyle(color: colors.error, fontSize: 13, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════
//  "Or" divider
// ═══════════════════════════════════════════════════════

class _OrDivider extends StatelessWidget {
  final String text;
  const _OrDivider({required this.text});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      children: [
        Expanded(child: Divider(color: colors.outline, height: 1)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 12,
              color: colors.onSurfaceVariant,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.2,
            ),
          ),
        ),
        Expanded(child: Divider(color: colors.outline, height: 1)),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════
//  Google Sign-In button — full width, outlined
// ═══════════════════════════════════════════════════════

class _GoogleSignInButton extends StatelessWidget {
  final bool loading;
  final bool disabled;
  final VoidCallback onPressed;

  const _GoogleSignInButton({
    required this.loading,
    required this.disabled,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    final isEnabled = !loading && !disabled;
    final colors = Theme.of(context).colorScheme;

    return SizedBox(
      height: 54,
      child: OutlinedButton(
        onPressed: isEnabled ? onPressed : null,
        style: OutlinedButton.styleFrom(
          backgroundColor: colors.surfaceContainerHighest,
          foregroundColor: colors.onSurface,
          side: BorderSide(
            color: isEnabled
                ? colors.outline
                : colors.outline.withValues(alpha: 0.5),
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          elevation: 0,
        ),
        child: loading
            ? const SizedBox(
                width: 22,
                height: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2.5,
                  color: AppColors.primary,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                mainAxisSize: MainAxisSize.min,
                children: [
                  const _GoogleIcon(size: 20),
                  const SizedBox(width: 10),
                  Text(
                    'Continue with Google',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: isEnabled
                          ? colors.onSurface
                          : colors.onSurface.withValues(alpha: 0.5),
                      letterSpacing: 0.1,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════
//  Google logo painter
// ═══════════════════════════════════════════════════════

class _GoogleIcon extends StatelessWidget {
  final double size;
  const _GoogleIcon({this.size = 24});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(painter: _GoogleLogoPainter()),
    );
  }
}

class _GoogleLogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final r = size.width / 2;
    final center = Offset(r, r);
    final stroke = size.width * 0.22;

    Paint paint(Color c) => Paint()
      ..color = c
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke;

    final rect = Rect.fromCircle(center: center, radius: r * 0.75);

    canvas.drawArc(rect, -0.5, 1.0, false, paint(const Color(0xFF4285F4)));
    canvas.drawArc(rect, 0.55, 0.9, false, paint(const Color(0xFF34A853)));
    canvas.drawArc(rect, 1.5, 0.9, false, paint(const Color(0xFFFBBC05)));
    canvas.drawArc(rect, 2.45, 0.95, false, paint(const Color(0xFFEA4335)));

    canvas.drawLine(
      Offset(center.dx, r),
      Offset(size.width * 0.9, r),
      paint(const Color(0xFF4285F4)),
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
