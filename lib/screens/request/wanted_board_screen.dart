import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../config.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/auth_provider.dart';
import '../../providers/requests_provider.dart';
import '../../theme.dart';
import '../../utils/subscription_access.dart';
import '../../widgets/empty_view.dart';
import '../../widgets/error_view.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/request_card.dart';
import '../../widgets/upgrade_prompt_sheet.dart';
import 'create_request_screen.dart';
import 'request_detail_screen.dart';

class WantedBoardScreen extends ConsumerStatefulWidget {
  final bool showAppBar;

  const WantedBoardScreen({super.key, this.showAppBar = true});

  @override
  ConsumerState<WantedBoardScreen> createState() => _WantedBoardScreenState();
}

class _WantedBoardScreenState extends ConsumerState<WantedBoardScreen> {
  static const _scopes = ['all', 'mine', 'replies'];

  String _scope = 'all';

  bool _fetchingLocation = false;

  @override
  void initState() {
    super.initState();
    // ⭐ DO NOT preload all 3 scopes — the unused ones get autoDispose'd
    //   mid-fetch and crash. Each _FeedTab loads its own scope.
    //
    // (If you want to preload, use `ref.listen` or a keepAlive provider,
    //  not a raw `ref.read(...notifier)` loop.)
  }

  // ═══════════════════════════════════════════════
  //  LOCATION TOGGLE
  // ═══════════════════════════════════════════════
  Future<void> _toggleLocation() async {
    if (_fetchingLocation) return;

    if (ref.read(userLocationProvider) != null) {
      ref.read(userLocationProvider.notifier).state = null;
      await _reloadActiveFeed();
      _snack('Showing all requests');
      return;
    }

    setState(() => _fetchingLocation = true);
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) {
        _snack('Please turn on location services');
        return;
      }

      var perm = await Geolocator.checkPermission();
      if (perm == LocationPermission.denied) {
        perm = await Geolocator.requestPermission();
      }
      if (perm == LocationPermission.denied ||
          perm == LocationPermission.deniedForever) {
        _snack('Location permission is required');
        return;
      }

      final pos = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
        timeLimit: const Duration(seconds: 20),
      );

      ref.read(userLocationProvider.notifier).state = UserLocation(
        pos.latitude,
        pos.longitude,
      );
      if (!mounted) return;
      await _reloadActiveFeed();
      _snack('Showing requests near you (~50 km)');
    } catch (e) {
      _snack(
        'Could not get location: ${e.toString().replaceFirst('Exception: ', '')}',
      );
    } finally {
      if (mounted) setState(() => _fetchingLocation = false);
    }
  }

  /// ⭐ Only refresh the currently-visible scope — not all 3.
  Future<void> _reloadActiveFeed() async {
    if (!mounted) return;
    await ref.read(wantedFeedPagedProvider(_scope).notifier).refresh();
  }

  void _snack(String msg) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), backgroundColor: AppColors.primary),
    );
  }

  // ═══════════════════════════════════════════════
  //  CREATE / POST
  // ═══════════════════════════════════════════════
  Future<void> _openCreate() async {
    final user = ref.read(authProvider).user;
    final paid = hasPaidAccess(user);

    if (!paid) {
      // Read 'mine' state directly — no notifier call, no autoDispose risk
      final paged = ref.read(wantedFeedPagedProvider('mine'));
      final openCount = paged.items
          .whereType<Map<String, dynamic>>()
          .where((r) => r['status'] == 'OPEN')
          .length;

      if (openCount >= 1) {
        if (!mounted) return;
        showUpgradePromptSheet(context, reason: UpgradeReason.products);
        return;
      }
    }

    final created = await Navigator.of(context).push<bool>(
      MaterialPageRoute(builder: (_) => const CreateRequestScreen()),
    );
    if (created == true && mounted) {
      // ⭐ silent refresh instead of invalidate → no empty flash
      ref.read(wantedFeedPagedProvider('mine').notifier).silentRefresh();
      ref.read(wantedFeedPagedProvider('all').notifier).silentRefresh();
    }
  }

  void _switchScope(String s) {
    if (_scope == s) return;
    setState(() => _scope = s);
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final usingLocation = ref.watch(userLocationProvider) != null;
    final showFab = _scope == 'mine';

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: widget.showAppBar ? _buildAppBar(t, usingLocation) : null,
      floatingActionButton: showFab ? _buildPostFab(t) : null,
      body: Column(
        children: [
          _buildScopeSelector(t, usingLocation),
          Expanded(
            child: _FeedTab(
              key: ValueKey(_scope),
              scope: _scope,
              onRefresh: () async {
                await ref
                    .read(wantedFeedPagedProvider(_scope).notifier)
                    .refresh();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScopeSelector(AppLocalizations t, bool usingLocation) {
    final colors = Theme.of(context).colorScheme;
    final labels = {
      'all': t.browse,
      'mine': t.myRequests,
      'replies': t.myReplies,
    };
    final icons = {
      'all': Icons.public_rounded,
      'mine': Icons.person_rounded,
      'replies': Icons.forum_rounded,
    };

    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 4),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: _scopes.map((scope) {
                final selected = _scope == scope;
                return Expanded(
                  child: Semantics(
                    button: true,
                    selected: selected,
                    label: labels[scope],
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () => _switchScope(scope),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          curve: Curves.easeOut,
                          padding: const EdgeInsets.symmetric(
                            horizontal: 5,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: selected
                                ? AppColors.primary
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                icons[scope],
                                size: 16,
                                color: selected
                                    ? Colors.white
                                    : colors.onSurfaceVariant,
                              ),
                              const SizedBox(width: 5),
                              Flexible(
                                child: Text(
                                  labels[scope]!,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: selected
                                        ? Colors.white
                                        : colors.onSurfaceVariant,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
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
              }).toList(),
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton.icon(
              onPressed: _fetchingLocation ? null : _toggleLocation,
              icon: _fetchingLocation
                  ? SizedBox.square(
                      dimension: 16,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: colors.primary,
                      ),
                    )
                  : Icon(
                      usingLocation
                          ? Icons.location_on_rounded
                          : Icons.near_me_outlined,
                      size: 17,
                    ),
              label: Text(
                _fetchingLocation
                    ? 'Finding nearby requests…'
                    : usingLocation
                    ? 'Nearby · On'
                    : 'Show nearby',
              ),
              style: TextButton.styleFrom(
                foregroundColor: colors.primary,
                visualDensity: VisualDensity.compact,
                padding: const EdgeInsets.symmetric(horizontal: 10),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPostFab(AppLocalizations t) {
    final user = ref.watch(authProvider).user;
    final paid = hasPaidAccess(user);
    final colors = Theme.of(context).colorScheme;

    final mineState = ref.watch(wantedFeedPagedProvider('mine'));
    final openCount = mineState.items
        .whereType<Map<String, dynamic>>()
        .where((r) => r['status'] == 'OPEN')
        .length;

    final canPost = paid || openCount == 0;

    if (canPost) {
      return FloatingActionButton.extended(
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
        onPressed: _openCreate,
        icon: const Icon(Icons.add_rounded, size: 20),
        label: Text(
          t.postRequest,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
        ),
      );
    }

    return FloatingActionButton.extended(
      backgroundColor: colors.surfaceContainerHighest,
      foregroundColor: colors.primary,
      elevation: 5,
      onPressed: () =>
          showUpgradePromptSheet(context, reason: UpgradeReason.products),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: AppColors.primary.withValues(alpha: 0.35),
          width: 1.5,
        ),
      ),
      icon: Container(
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          color: colors.primaryContainer,
          shape: BoxShape.circle,
        ),
        child: const Icon(
          Icons.workspace_premium,
          size: 14,
          color: AppColors.primary,
        ),
      ),
      label: const Text(
        'Go PRO',
        style: TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 13.5,
          letterSpacing: 0.1,
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(AppLocalizations t, bool usingLocation) {
    final darkPrimary =
        Color.lerp(AppColors.primary, Colors.black, 0.18) ?? AppColors.primary;

    final headerTitle = switch (_scope) {
      'mine' => t.myRequests,
      'replies' => t.myReplies,
      _ => t.wantedBoard,
    };

    return AppBar(
      toolbarHeight: 56,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      foregroundColor: Colors.white,
      iconTheme: const IconThemeData(color: Colors.white),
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
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            headerTitle,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.2,
            ),
          ),
        ],
      ),
      actions: [
        IconButton(
          tooltip: usingLocation ? 'Showing nearby' : 'Show nearby',
          onPressed: _fetchingLocation ? null : _toggleLocation,
          icon: _fetchingLocation
              ? const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                  ),
                )
              : Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: usingLocation
                        ? Colors.white.withValues(alpha: 0.28)
                        : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    usingLocation
                        ? Icons.location_on
                        : Icons.location_off_outlined,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
        ),
      ],
    );
  }
}

class _FeedTab extends ConsumerStatefulWidget {
  final String scope;
  final Future<void> Function() onRefresh;

  const _FeedTab({super.key, required this.scope, required this.onRefresh});

  @override
  ConsumerState<_FeedTab> createState() => _FeedTabState();
}

class _FeedTabState extends ConsumerState<_FeedTab> {
  final _scrollCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollCtrl.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(wantedFeedPagedProvider(widget.scope).notifier).ensureLoaded();
    });
  }

  @override
  void dispose() {
    _scrollCtrl.removeListener(_onScroll);
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (!_scrollCtrl.hasClients) return;
    final pos = _scrollCtrl.position;
    if (pos.pixels >= pos.maxScrollExtent - 400) {
      final state = ref.read(wantedFeedPagedProvider(widget.scope));
      if (state.hasMore && !state.loadingMore && !state.loading) {
        ref.read(wantedFeedPagedProvider(widget.scope).notifier).loadMore();
      }
    }
  }

  String? _firstImage(Map<String, dynamic> r) {
    final raw = r['images'];
    String? path;

    if (raw is List && raw.isNotEmpty) {
      for (final item in raw) {
        if (item is String && item.trim().isNotEmpty) {
          path = item.trim();
          break;
        }
      }
    } else if (raw is String && raw.trim().isNotEmpty) {
      path = raw.trim();
    }

    if (path == null) return null;

    final resolved = AppConfig.resolveImageUrl(path);
    return resolved.isEmpty ? null : resolved;
  }

  int _replyCount(Map<String, dynamic> r) {
    final count = r['_count'];
    if (count is Map<String, dynamic>) {
      final n = count['responses'];
      if (n is num) return n.toInt();
    }
    return 0;
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final state = ref.watch(wantedFeedPagedProvider(widget.scope));
    final currentUserId = ref.watch(authProvider).user?['id'] as String?;
    final hasLocation = ref.watch(userLocationProvider) != null;

    if (state.loading && state.items.isEmpty) {
      return LoadingView(message: t.loadingRequests);
    }

    if (state.error != null && state.items.isEmpty) {
      return ErrorView(
        message: state.error.toString().replaceFirst('Exception: ', ''),
        onRetry: () =>
            ref.read(wantedFeedPagedProvider(widget.scope).notifier).refresh(),
      );
    }

    if (state.items.isEmpty) {
      return EmptyView(
        icon: widget.scope == 'mine'
            ? Icons.person_outline_rounded
            : Icons.assignment_outlined,
        title: hasLocation && widget.scope == 'all'
            ? 'No requests near you'
            : switch (widget.scope) {
                'mine' => 'No requests from you yet',
                'replies' => t.noRepliesYet,
                _ => t.nobodyAskingYet,
              },
        message: hasLocation && widget.scope == 'all'
            ? 'Try turning off "Show nearby" in the top bar to see all requests.'
            : switch (widget.scope) {
                'mine' => 'Tap "Post request" below to ask for what you need.',
                'replies' => t.browseBoardHint,
                _ => t.boardQuietHint,
              },
      );
    }

    final showFooter = state.hasMore || state.loadMoreError != null;
    final totalRows = state.items.length + (showFooter ? 1 : 0);

    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: widget.onRefresh,
      child: ListView.builder(
        controller: _scrollCtrl,
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(14, 12, 14, 96),
        itemCount: totalRows,
        itemBuilder: (_, i) {
          if (i == state.items.length) {
            if (state.loadMoreError != null) {
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 16),
                child: Center(
                  child: TextButton.icon(
                    onPressed: () => ref
                        .read(wantedFeedPagedProvider(widget.scope).notifier)
                        .loadMore(),
                    icon: const Icon(Icons.refresh, size: 16),
                    label: Text(
                      t.loadMore,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    style: TextButton.styleFrom(
                      foregroundColor: AppColors.primary,
                    ),
                  ),
                ),
              );
            }
            return const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Center(
                child: SizedBox(
                  width: 22,
                  height: 22,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              ),
            );
          }

          final r = state.items[i] as Map<String, dynamic>;
          final isYours =
              widget.scope == 'mine' ||
              (currentUserId != null && r['authorId'] == currentUserId);

          final imageUrl = _firstImage(r);
          final replies = _replyCount(r);

          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                RequestCard(
                  request: r,
                  onTap: () async {
                    await Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) =>
                            RequestDetailScreen(requestId: r['id'] as String),
                      ),
                    );
                    // ⭐ silentRefresh instead of invalidate → no flash
                    if (!mounted) return;
                    ref
                        .read(wantedFeedPagedProvider(widget.scope).notifier)
                        .silentRefresh();
                  },
                ),
                Positioned(
                  left: 12,
                  bottom: 10,
                  child: Row(
                    children: [
                      _ImageBadge(imageUrl: imageUrl),
                      const SizedBox(width: 6),
                      _ReplyChip(count: replies),
                    ],
                  ),
                ),
                if (isYours)
                  Positioned(
                    top: 10,
                    right: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primary,
                        borderRadius: BorderRadius.circular(10),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.15),
                            blurRadius: 4,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.person_rounded,
                            size: 10,
                            color: Colors.white,
                          ),
                          SizedBox(width: 3),
                          Text(
                            'YOURS',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ],
                      ),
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

class _ImageBadge extends StatelessWidget {
  final String? imageUrl;

  const _ImageBadge({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    final hasUrl = imageUrl != null && imageUrl!.isNotEmpty;

    if (!hasUrl) {
      return _pill(
        icon: Icons.image_not_supported_outlined,
        label: 'No image',
        bg: Colors.grey.shade200,
        fg: Colors.grey.shade700,
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: Image.network(
        imageUrl!,
        width: 28,
        height: 28,
        cacheWidth: 84,
        cacheHeight: 84,
        fit: BoxFit.cover,
        loadingBuilder: (_, child, progress) {
          if (progress == null) return child;
          return Container(
            width: 28,
            height: 28,
            color: Colors.grey.shade200,
            child: const Center(
              child: SizedBox(
                width: 12,
                height: 12,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
            ),
          );
        },
        errorBuilder: (_, __, ___) => _pill(
          icon: Icons.broken_image_outlined,
          label: 'Image error',
          bg: Colors.grey.shade200,
          fg: Colors.grey.shade700,
        ),
      ),
    );
  }

  Widget _pill({
    required IconData icon,
    required String label,
    required Color bg,
    required Color fg,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: fg),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w800,
              color: fg,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}

class _ReplyChip extends StatelessWidget {
  final int count;

  const _ReplyChip({required this.count});

  @override
  Widget build(BuildContext context) {
    final hasReplies = count > 0;
    final colors = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: hasReplies
            ? colors.primaryContainer
            : colors.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.chat_bubble_outline_rounded,
            size: 11,
            color: hasReplies ? colors.primary : colors.onSurfaceVariant,
          ),
          const SizedBox(width: 4),
          Text(
            count == 0
                ? 'No replies'
                : '$count ${count == 1 ? 'reply' : 'replies'}',
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w800,
              color: hasReplies ? AppColors.primary : Colors.grey.shade700,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}
