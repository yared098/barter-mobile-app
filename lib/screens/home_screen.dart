import 'package:barter_ethio/l10n/app_localizations.dart';
import 'package:barter_ethio/providers/offers_provider.dart';
import 'package:barter_ethio/providers/requests_provider.dart';
import 'package:barter_ethio/screens/chat/chats_screen.dart';
import 'package:barter_ethio/screens/barter/product_detail_screen.dart';
import 'package:barter_ethio/screens/barter/my_products_screen.dart';
import 'package:barter_ethio/widgets/image_gallery.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'subscription_history_screen.dart';
import '../widgets/match_card.dart';
import '../widgets/upgrade_prompt_sheet.dart';
import '../providers/auth_provider.dart';
import '../providers/locale_provider.dart';
import '../providers/matches_provider.dart';
import '../providers/products_provider.dart';
import '../providers/theme_provider.dart';
import '../theme.dart';
import '../utils/subscription_access.dart';
import '../widgets/premium_checkout_sheet.dart';
import '../widgets/empty_view.dart';
import '../widgets/error_view.dart';
import '../widgets/loading_view.dart';
import '../widgets/language_picker_sheet.dart';
import 'auth/login_screen.dart';
import 'barter/post_product_screen.dart';
import 'request/wanted_board_screen.dart';

// ═══════════════════════════════════════════════════════
//  HOME SCREEN
// ═══════════════════════════════════════════════════════

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _showMatches = false;

  void _openChats() {
    Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const ChatsScreen()));
  }

  void _openWanted() {
    setState(() => _showMatches = false);
  }

  void _openMatches() {
    setState(() => _showMatches = true);
  }

  void _openMenu() {
    _scaffoldKey.currentState?.openEndDrawer();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);
    final matchesAsync = _showMatches ? ref.watch(matchesProvider) : null;

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: _HomeAppBar(
        showMatches: _showMatches,
        onToggleHomeView: _showMatches ? _openWanted : _openMatches,
        onOpenChats: _openChats,
        onOpenMenu: _openMenu,
      ),
      endDrawer: _AppDrawer(
        onShowWanted: _openWanted,
        onShowMatches: _openMatches,
      ),
      body: _showMatches
          ? matchesAsync!.when(
              skipLoadingOnRefresh: true,
              loading: () => LoadingView(message: t.findingMatches),
              error: (e, _) => ErrorView(
                message: e.toString().replaceFirst('Exception: ', ''),
                onRetry: () => ref.invalidate(matchesProvider),
              ),
              data: (data) => _MatchesList(
                data: data,
                onRefresh: () async {
                  ref.invalidate(incomingOffersProvider);
                  ref.invalidate(outgoingOffersProvider);
                  await ref.refresh(matchesProvider.future);
                },
              ),
            )
          : const WantedBoardScreen(showAppBar: false),
    );
  }
}

class _DrawerSectionLabel extends StatelessWidget {
  final String label;

  const _DrawerSectionLabel({required this.label});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 4, 14, 8),
      child: Text(
        label,
        style: TextStyle(
          color: Theme.of(context).colorScheme.onSurfaceVariant,
          fontSize: 10,
          letterSpacing: 1,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _DrawerSubscriptionCard extends StatelessWidget {
  final String summary;
  final bool paid;
  final VoidCallback onTap;
  final VoidCallback onUpgrade;

  const _DrawerSubscriptionCard({
    required this.summary,
    required this.paid,
    required this.onTap,
    required this.onUpgrade,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final t = AppLocalizations.of(context);
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colors.primaryContainer.withValues(alpha: 0.65),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.primary.withValues(alpha: 0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.workspace_premium_rounded,
                color: AppColors.primary,
                size: 19,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  paid ? t.currentPlan : t.getMoreFromBarter,
                  style: TextStyle(
                    color: colors.onSurface,
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                tooltip: t.plansAndPayments,
                onPressed: onTap,
                icon: const Icon(
                  Icons.receipt_long_outlined,
                  color: AppColors.primary,
                  size: 20,
                ),
              ),
            ],
          ),
          Text(
            summary,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: colors.onSurfaceVariant,
              fontSize: 11,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: paid ? onTap : onUpgrade,
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                minimumSize: const Size.fromHeight(38),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text(paid ? t.managePlan : t.explorePlans),
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════
//  SHARED HELPERS
// ═══════════════════════════════════════════════════════

final _whitespace = RegExp(r'\s+');

String resolveName(dynamic user) {
  final name = (user?['name'] as String?)?.trim();
  if (name != null && name.isNotEmpty) return name;

  final first = (user?['firstName'] as String?)?.trim();
  if (first != null && first.isNotEmpty) return first;

  final email = (user?['email'] as String?)?.trim();
  if (email != null && email.isNotEmpty) {
    return email.split('@').first;
  }

  return '';
}

// ═══════════════════════════════════════════════════════
//  HOME APP BAR — avatar + title + wanted + chats + menu
// ═══════════════════════════════════════════════════════

class _HomeAppBar extends ConsumerWidget implements PreferredSizeWidget {
  final bool showMatches;
  final VoidCallback onToggleHomeView;
  final VoidCallback onOpenChats;
  final VoidCallback onOpenMenu;

  const _HomeAppBar({
    required this.showMatches,
    required this.onToggleHomeView,
    required this.onOpenChats,
    required this.onOpenMenu,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context)!;
    final user = ref.watch(authProvider).user;

    final rawName = resolveName(user);
    final firstName = rawName.split(_whitespace).first;
    final paid = hasPaidAccess(user);

    // ── chat badge = pending offers ──
    final incoming = ref.watch(incomingOffersProvider).value ?? const [];
    final outgoing = ref.watch(outgoingOffersProvider).value ?? const [];
    final chatBadge = _countPendingOffers(incoming, outgoing);

    final darkPrimary =
        Color.lerp(AppColors.primary, Colors.black, 0.18) ?? AppColors.primary;

    return AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: 56,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      flexibleSpace: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [AppColors.primary, darkPrimary],
          ),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.22),
              blurRadius: 16,
              offset: const Offset(0, 5),
            ),
          ],
        ),
      ),
      titleSpacing: 12,
      title: Row(
        children: [
          _Avatar(firstName: firstName, isPro: paid, size: 34),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  showMatches ? t.homeTitle : t.wantedBoard,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    letterSpacing: -0.3,
                    height: 1.2,
                  ),
                ),
                const SizedBox(height: 1),
                Text(
                  firstName.isEmpty ? 'Welcome back 👋' : 'Hi, $firstName 👋',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.85),
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      actions: [
        // Switch between the two home sections.
        _AppBarIconButton(
          icon: showMatches ? Icons.campaign_rounded : Icons.swap_horiz_rounded,
          tooltip: showMatches ? t.wantedBoard : t.homeTitle,
          onTap: onToggleHomeView,
        ),

        // Chats
        _AppBarIconButton(
          icon: Icons.chat_bubble_outline,
          tooltip: t.chats,
          badgeCount: chatBadge,
          onTap: onOpenChats,
        ),

        // Menu
        _AppBarIconButton(
          icon: Icons.more_vert,
          tooltip: t.menu,
          onTap: onOpenMenu,
        ),

        const SizedBox(width: 4),
      ],
    );
  }

  static int _countPendingOffers(List incoming, List outgoing) {
    int n = 0;
    for (final o in incoming) {
      if (o is Map && o['status'] == 'PENDING') n++;
    }
    for (final o in outgoing) {
      if (o is Map && o['status'] == 'PENDING') n++;
    }
    return n;
  }
}

// ═══════════════════════════════════════════════════════
//  APP BAR ICON BUTTON
// ═══════════════════════════════════════════════════════

class _AppBarIconButton extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final int badgeCount;
  final VoidCallback onTap;

  const _AppBarIconButton({
    required this.icon,
    required this.tooltip,
    required this.onTap,
    this.badgeCount = 0,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 8),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(20),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          splashColor: Colors.white.withValues(alpha: 0.20),
          highlightColor: Colors.white.withValues(alpha: 0.10),
          child: Tooltip(
            message: tooltip,
            child: SizedBox(
              width: 44,
              height: 44,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  Icon(icon, color: Colors.white, size: 24),
                  if (badgeCount > 0)
                    Positioned(
                      right: 6,
                      top: 6,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 1,
                        ),
                        constraints: const BoxConstraints(
                          minWidth: 16,
                          minHeight: 16,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.error,
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.white, width: 1.4),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 3,
                              offset: const Offset(0, 1),
                            ),
                          ],
                        ),
                        child: Text(
                          badgeCount > 9 ? '9+' : '$badgeCount',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                            height: 1.2,
                          ),
                        ),
                      ),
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

// ═══════════════════════════════════════════════════════
//  END DRAWER
// ═══════════════════════════════════════════════════════

class _AppDrawer extends ConsumerWidget {
  final VoidCallback onShowWanted;
  final VoidCallback onShowMatches;

  const _AppDrawer({required this.onShowWanted, required this.onShowMatches});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final t = AppLocalizations.of(context)!;
    final user = ref.watch(authProvider).user;

    final name = resolveName(user);
    final email = (user?['email'] as String?) ?? '';
    final paid = hasPaidAccess(user);
    final label = tierLabel(user);
    final summary = tierSummary(user);

    final currentUserId = user?['id'] as String?;
    final products = ref.watch(myProductsProvider).value ?? const [];
    final activeProductCount = products
        .whereType<Map<String, dynamic>>()
        .where((product) => product['status'] == 'AVAILABLE')
        .length;
    final wantedFeed =
        ref.watch(wantedFeedProvider('all')).asData?.value ?? const [];
    final locale = ref.watch(localeProvider).languageCode;
    final currentLanguageName = supportedLanguages.firstWhere(
      (language) => language['code'] == locale,
      orElse: () => supportedLanguages.first,
    )['name']!;

    int wantedCount = 0;
    for (final r in wantedFeed) {
      if (r is Map && r['status'] == 'OPEN' && r['authorId'] != currentUserId) {
        wantedCount++;
      }
    }

    final incoming = ref.watch(incomingOffersProvider).value ?? const [];
    final outgoing = ref.watch(outgoingOffersProvider).value ?? const [];
    int pendingOffers = 0;
    for (final o in incoming) {
      if (o is Map && o['status'] == 'PENDING') pendingOffers++;
    }
    for (final o in outgoing) {
      if (o is Map && o['status'] == 'PENDING') pendingOffers++;
    }

    final nav = Navigator.of(context, rootNavigator: true);

    Future<void> handlePost() async {
      nav.pop();

      final products = ref.read(myProductsProvider).value ?? const [];
      final activeCount = products
          .whereType<Map<String, dynamic>>()
          .where((p) => p['status'] == 'AVAILABLE')
          .length;

      if (!paid && activeCount > 0) {
        await showUpgradePromptSheet(context, reason: UpgradeReason.products);
        return;
      }

      await nav.push(
        MaterialPageRoute(
          builder: (_) => PostProductScreen(isFirstProduct: products.isEmpty),
        ),
      );
      ref.invalidate(matchesProvider);
      ref.invalidate(myProductsProvider);
    }

    void handleWanted() {
      nav.pop();
      onShowWanted();
    }

    void handleMatches() {
      nav.pop();
      onShowMatches();
    }

    void handleMyProducts() {
      nav.pop();
      nav.push(MaterialPageRoute(builder: (_) => const MyProductsScreen()));
    }

    void handleChats() {
      nav.pop();
      nav.push(MaterialPageRoute(builder: (_) => const ChatsScreen()));
    }

    void handleSubscriptionHistory() {
      nav.pop();
      nav.push(
        MaterialPageRoute(builder: (_) => const SubscriptionHistoryScreen()),
      );
    }

    Future<void> handleUpgrade() async {
      nav.pop();
      final upgraded = await showPremiumSheet(context);
      if (!context.mounted || !upgraded) return;
      await ref.read(authProvider.notifier).refreshUser();
      ref.invalidate(matchesProvider);
    }

    Future<void> handleRefresh() async {
      await ref.read(authProvider.notifier).refreshUser().catchError((_) {});
      ref.invalidate(incomingOffersProvider);
      ref.invalidate(outgoingOffersProvider);
      ref.refresh(matchesProvider.future);
      if (context.mounted) nav.pop();
    }

    void handleLanguage() {
      nav.pop();
      showLanguagePickerSheet(context);
    }

    Future<void> handleLogout() async {
      nav.pop();
      await ref.read(authProvider.notifier).logout();
      nav.pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
        (_) => false,
      );
    }

    final colors = Theme.of(context).colorScheme;

    return Drawer(
      width: (MediaQuery.of(context).size.width * 0.88)
          .clamp(300.0, 400.0)
          .toDouble(),
      backgroundColor: colors.surface,
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Header ──
            Container(
              padding: const EdgeInsets.fromLTRB(20, 22, 20, 20),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [AppColors.primary, AppColors.primaryDark],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _Avatar(firstName: name, isPro: paid, size: 56),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name.isEmpty ? t.welcome : name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.w800,
                                letterSpacing: -0.3,
                              ),
                            ),
                            if (email.isNotEmpty) ...[
                              const SizedBox(height: 2),
                              Text(
                                email,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.75),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.3),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(_tierIcon(label), size: 13, color: Colors.white),
                        const SizedBox(width: 6),
                        Flexible(
                          child: Text(
                            summary,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.1,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // ── Actions ──
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(8, 14, 8, 10),
                children: [
                  _DrawerSectionLabel(label: t.yourAccount),
                  _DrawerSubscriptionCard(
                    summary: summary,
                    paid: paid,
                    onTap: handleSubscriptionHistory,
                    onUpgrade: handleUpgrade,
                  ),
                  const SizedBox(height: 12),
                  _DrawerSectionLabel(label: t.explore),
                  _DrawerItem(
                    icon: Icons.auto_awesome_outlined,
                    label: t.homeTitle,
                    subtitle: t.matchedItemsSubtitle,
                    onTap: handleMatches,
                  ),
                  _DrawerItem(
                    icon: Icons.add_circle_outline_rounded,
                    label: t.postProduct,
                    subtitle: !paid && activeProductCount > 0
                        ? t.upgradeToPostAnotherItem
                        : t.shareSwapItem,
                    onTap: handlePost,
                  ),
                  _DrawerItem(
                    icon: Icons.inventory_2_outlined,
                    label: t.myPosts,
                    subtitle: t.managePostsSubtitle,
                    onTap: handleMyProducts,
                  ),
                  _DrawerItem(
                    icon: Icons.campaign_rounded,
                    label: t.wantedBoard,
                    subtitle: t.seeWantedRequests,
                    trailingCount: wantedCount,
                    onTap: handleWanted,
                  ),
                  _DrawerItem(
                    icon: Icons.chat_bubble_outline,
                    label: t.chats,
                    subtitle: t.activeConversations,
                    trailingCount: pendingOffers,
                    onTap: handleChats,
                  ),
                  const SizedBox(height: 12),
                  _DrawerSectionLabel(label: t.settings),
                  _ThemeModeToggle(
                    onChanged: (enabled) async {
                      try {
                        await ref
                            .read(themeModeProvider.notifier)
                            .setDarkMode(enabled);
                      } catch (error) {
                        if (!context.mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(t.themeSaveFailed(error.toString())),
                          ),
                        );
                      }
                    },
                  ),
                  _DrawerItem(
                    icon: Icons.language_rounded,
                    label: t.language,
                    subtitle: currentLanguageName,
                    onTap: handleLanguage,
                  ),
                  _DrawerItem(
                    icon: Icons.receipt_long_outlined,
                    label: t.plansAndPayments,
                    subtitle: t.viewPlanPaymentHistory,
                    onTap: handleSubscriptionHistory,
                  ),
                  _DrawerItem(
                    icon: Icons.refresh_rounded,
                    label: t.refresh,
                    subtitle: t.syncMatchesProfile,
                    onTap: handleRefresh,
                  ),
                ],
              ),
            ),

            // ── Footer ──
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
              child: Column(
                children: [
                  _DrawerItem(
                    icon: Icons.logout_rounded,
                    label: t.signOut,
                    destructive: true,
                    onTap: handleLogout,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Barter Ethio · v1.0',
                    style: TextStyle(
                      fontSize: 10.5,
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static IconData _tierIcon(String label) {
    return switch (label) {
      'PRO' => Icons.workspace_premium,
      'DAILY' => Icons.today_rounded,
      'CREDIT' => Icons.confirmation_number_outlined,
      _ => Icons.person_outline,
    };
  }
}

class _ThemeModeToggle extends ConsumerWidget {
  final ValueChanged<bool> onChanged;

  const _ThemeModeToggle({required this.onChanged});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = ref.watch(themeModeProvider) == ThemeMode.dark;
    final colors = Theme.of(context).colorScheme;

    return SwitchListTile(
      value: isDark,
      onChanged: onChanged,
      secondary: Icon(
        isDark ? Icons.dark_mode_rounded : Icons.light_mode_rounded,
        color: colors.primary,
      ),
      title: const Text(
        'Dark mode',
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
      ),
      subtitle: Text(isDark ? 'On' : 'Off'),
      activeTrackColor: colors.primary,
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
    );
  }
}

// ═══════════════════════════════════════════════════════
//  DRAWER ROW
// ═══════════════════════════════════════════════════════

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String? subtitle;
  final int? trailingCount;
  final bool destructive;
  final VoidCallback onTap;

  const _DrawerItem({
    required this.icon,
    required this.label,
    this.subtitle,
    this.trailingCount,
    this.destructive = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final iconColor = destructive ? colors.error : colors.primary;
    final iconBg = destructive
        ? colors.error.withValues(alpha: 0.10)
        : colors.primaryContainer;
    final textColor = destructive ? colors.error : colors.onSurface;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          splashColor: iconColor.withValues(alpha: 0.08),
          highlightColor: iconColor.withValues(alpha: 0.04),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 10),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    color: iconBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(icon, size: 20, color: iconColor),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        label,
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: textColor,
                          letterSpacing: -0.1,
                        ),
                      ),
                      if (subtitle != null) ...[
                        const SizedBox(height: 1),
                        Text(
                          subtitle!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11.5,
                            color: colors.onSurfaceVariant,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                if (trailingCount != null && trailingCount! > 0)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 3,
                    ),
                    constraints: const BoxConstraints(minWidth: 22),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      trailingCount! > 99 ? '99+' : '$trailingCount',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  )
                else
                  Icon(
                    Icons.chevron_right,
                    size: 18,
                    color: colors.onSurfaceVariant,
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════
//  AVATAR
// ═══════════════════════════════════════════════════════

class _Avatar extends StatelessWidget {
  final String firstName;
  final bool isPro;
  final double? size;

  const _Avatar({required this.firstName, this.isPro = false, this.size});

  @override
  Widget build(BuildContext context) {
    final initial = firstName.isNotEmpty
        ? firstName.characters.first.toUpperCase()
        : '?';

    const proRing = Color(0xFF22C55E);
    const proGlow = Color(0xFF16A34A);

    final effectiveSize = size ?? (isPro ? 40.0 : 36.0);
    final fontSize = size != null ? size! * 0.4 : (isPro ? 16.0 : 15.0);

    return Stack(
      clipBehavior: Clip.none,
      children: [
        if (isPro)
          Container(
            width: effectiveSize + 4,
            height: effectiveSize + 4,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  proGlow.withValues(alpha: 0.30),
                  proGlow.withValues(alpha: 0.0),
                ],
              ),
            ),
          ),
        Container(
          width: effectiveSize,
          height: effectiveSize,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white.withValues(alpha: 0.20),
            border: Border.all(
              color: isPro ? proRing : Colors.white.withValues(alpha: 0.35),
              width: isPro ? 2.4 : 1.2,
            ),
            boxShadow: isPro
                ? [
                    BoxShadow(
                      color: proRing.withValues(alpha: 0.45),
                      blurRadius: 8,
                      spreadRadius: 1,
                    ),
                  ]
                : null,
          ),
          alignment: Alignment.center,
          child: Text(
            initial,
            style: TextStyle(
              color: Colors.white,
              fontSize: fontSize,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
        ),
        if (isPro)
          Positioned(
            right: -2,
            bottom: -2,
            child: Container(
              width: size != null ? 20 : 16,
              height: size != null ? 20 : 16,
              decoration: BoxDecoration(
                color: proRing,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
              child: Icon(
                Icons.check_rounded,
                size: size != null ? 13 : 10,
                color: Colors.white,
              ),
            ),
          ),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════
//  MATCHES LIST
// ═══════════════════════════════════════════════════════

class _MatchesList extends StatelessWidget {
  final Map<String, dynamic> data;
  final Future<void> Function() onRefresh;

  const _MatchesList({required this.data, required this.onRefresh});

  String _conditionLabel(String? condition, AppLocalizations t) {
    switch (condition) {
      case 'NEW':
        return t.conditionNew;
      case 'LIKE_NEW':
        return t.conditionLikeNew;
      case 'GOOD':
        return t.conditionGood;
      case 'FAIR':
        return t.conditionFair;
      default:
        return condition?.replaceAll('_', ' ') ?? '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final matches = (data['matches'] as List?) ?? const [];
    final teasers = (data['teaserMatches'] as List?) ?? const [];
    final total = data['totalCount'] ?? 0;
    final hidden = data['hiddenCount'] ?? 0;
    final tier = (data['tier'] as String?) ?? 'FREE';
    final isFree = tier == 'FREE';

    if (matches.isEmpty && teasers.isEmpty) {
      return EmptyView(
        icon: Icons.explore_outlined,
        title: t.noMatchesYet,
        message: t.noMatchesMessage,
      );
    }

    final openUpgrade = () =>
        showUpgradePromptSheet(context, hiddenCount: hidden, totalCount: total);

    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: onRefresh,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
        children: [
          _MatchesHero(
            visible: matches.length,
            total: total is num ? total.toInt() : matches.length,
            hidden: hidden is num ? hidden.toInt() : 0,
            isFree: isFree,
            onUpgrade: openUpgrade,
          ),
          const SizedBox(height: 14),
          if (matches.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 22),
              child: Text(
                t.noMatchesYet,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppColors.textMuted,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

          ...matches.map((m) {
            final match = m as Map<String, dynamic>;
            final p = match['product'] as Map<String, dynamic>;
            final score = (match['score'] as num).toInt();
            final reasons =
                (match['reasons'] as List?)?.cast<String>() ?? const [];

            final cardData = MatchCardData.fromMatch(
              match,
              conditionLabel: (raw) => _conditionLabel(raw, t),
              fromPerson: t.fromPerson,
            );

            return MatchCard(
              data: cardData,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => ProductDetailScreen(
                      productId: p['id'] as String,
                      matchScore: score,
                      matchReasons: reasons,
                    ),
                  ),
                );
              },
              onImageTap: cardData.imageUrl != null
                  ? () => showImageGallery(
                      context,
                      images: cardData.allImages,
                      initialIndex: 0,
                    )
                  : null,
            );
          }),

          if (isFree && teasers.isNotEmpty) ...[
            const SizedBox(height: 6),
            _TeaserSection(
              teasers: teasers.cast<Map<String, dynamic>>(),
              hidden: hidden,
              onOpenUpgrade: openUpgrade,
            ),
          ],
        ],
      ),
    );
  }
}

class _MatchesHero extends StatelessWidget {
  final int visible;
  final int total;
  final int hidden;
  final bool isFree;
  final VoidCallback onUpgrade;

  const _MatchesHero({
    required this.visible,
    required this.total,
    required this.hidden,
    required this.isFree,
    required this.onUpgrade,
  });

  @override
  Widget build(BuildContext context) {
    final title = isFree ? '$visible of $total matches' : '$total matches';
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [AppColors.primary, AppColors.primaryDark],
        ),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: AppColors.primary.withValues(alpha: 0.18),
            blurRadius: 16,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.auto_awesome_rounded,
              color: Colors.white,
              size: 25,
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Picked for you',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  title,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.82),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          if (isFree && hidden > 0)
            IconButton(
              tooltip: AppLocalizations.of(context).unlockAllMatches,
              onPressed: onUpgrade,
              style: IconButton.styleFrom(
                backgroundColor: Colors.white.withValues(alpha: 0.16),
              ),
              icon: const Icon(
                Icons.lock_open_rounded,
                color: Colors.white,
                size: 20,
              ),
            ),
        ],
      ),
    );
  }
}

class _TeaserSection extends StatelessWidget {
  final List<Map<String, dynamic>> teasers;
  final int hidden;
  final VoidCallback onOpenUpgrade;

  const _TeaserSection({
    required this.teasers,
    required this.hidden,
    required this.onOpenUpgrade,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: AppColors.primaryLight,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppColors.primary.withValues(alpha: 0.2),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.lock, size: 11, color: AppColors.primary),
                    const SizedBox(width: 4),
                    Text(
                      '$hidden locked match${hidden == 1 ? '' : 'es'}',
                      style: const TextStyle(
                        fontSize: 10.5,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                        letterSpacing: 0.1,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              Expanded(child: Container(height: 1, color: AppColors.border)),
            ],
          ),
        ),
        ...teasers.map(
          (teaser) => MatchCard(
            locked: true,
            data: MatchCardData.fromTeaser(teaser),
            onTap: onOpenUpgrade,
          ),
        ),
      ],
    );
  }
}
