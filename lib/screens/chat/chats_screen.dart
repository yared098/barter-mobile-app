import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../config.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/auth_provider.dart';
import '../../providers/offers_provider.dart';
import '../../theme.dart';
import '../../widgets/empty_view.dart';
import '../../widgets/error_view.dart';
import '../../widgets/loading_view.dart';
import 'chat_detail_screen.dart';

class ChatsScreen extends ConsumerStatefulWidget {
  const ChatsScreen({super.key});

  @override
  ConsumerState<ChatsScreen> createState() => _ChatsScreenState();
}

class _ChatsScreenState extends ConsumerState<ChatsScreen> {
  final _searchController = TextEditingController();
  String _query = '';
  String _filter = 'all';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>> _filterChats(List<Map<String, dynamic>> chats) {
    final query = _query.trim().toLowerCase();
    return chats.where((chat) {
      final status = (chat['status'] as String? ?? '').toUpperCase();
      final unread = (chat['unreadCount'] as num?)?.toInt() ?? 0;
      final matchesFilter = switch (_filter) {
        'unread' => unread > 0,
        'active' => status == 'PENDING' || status == 'ACCEPTED',
        'closed' => const {'COMPLETED', 'DECLINED', 'CANCELLED'}
            .contains(status),
        _ => true,
      };
      if (!matchesFilter || query.isEmpty) return matchesFilter;

      final incoming = chat['_direction'] == 'incoming';
      final person = incoming ? chat['sender'] : chat['receiver'];
      final product =
          incoming ? chat['offeredProduct'] : chat['requestedProduct'];
      final messages = (chat['messages'] as List?) ?? const [];
      var latestMessage = chat['message']?.toString() ?? '';
      if (messages.isNotEmpty && messages.last is Map) {
        latestMessage =
            (messages.last as Map)['content']?.toString() ?? latestMessage;
      }
      final personName = person is Map ? person['name']?.toString() : '';
      final productTitle = product is Map ? product['title']?.toString() : '';

      return '$personName $productTitle $latestMessage'
          .toLowerCase()
          .contains(query);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final chatsAsync = ref.watch(allChatsProvider);
    final currentUserId = ref.watch(authProvider).user?['id'] as String?;
    final colors = Theme.of(context).colorScheme;

    final chatCount = chatsAsync.asData?.value.length ?? 0;

    Future<void> refreshAll() async {
      ref.invalidate(incomingOffersProvider);
      ref.invalidate(outgoingOffersProvider);
      await ref.refresh(allChatsProvider.future);
    }

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: _ChatsAppBar(
        title: t.chats,
        count: chatCount,
        onRefresh: () => refreshAll(),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: TextField(
              controller: _searchController,
              onChanged: (value) => setState(() => _query = value),
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: t.searchChatsHint,
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        tooltip: t.clearSearch,
                        onPressed: () {
                          _searchController.clear();
                          setState(() => _query = '');
                        },
                        icon: const Icon(Icons.close_rounded),
                      ),
                filled: true,
                fillColor: colors.surfaceContainerHighest,
                contentPadding: const EdgeInsets.symmetric(vertical: 12),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          SizedBox(
            height: 42,
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              scrollDirection: Axis.horizontal,
              children: [
                _InboxFilter(
                  label: t.allItems,
                  selected: _filter == 'all',
                  onTap: () => setState(() => _filter = 'all'),
                ),
                _InboxFilter(
                  label: t.unread,
                  selected: _filter == 'unread',
                  onTap: () => setState(() => _filter = 'unread'),
                ),
                _InboxFilter(
                  label: t.active,
                  selected: _filter == 'active',
                  onTap: () => setState(() => _filter = 'active'),
                ),
                _InboxFilter(
                  label: t.closed,
                  selected: _filter == 'closed',
                  onTap: () => setState(() => _filter = 'closed'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: chatsAsync.when(
              skipLoadingOnRefresh: true,
              loading: () => LoadingView(message: t.loadingConversations),
              error: (e, _) => ErrorView(
                message: e.toString().replaceFirst('Exception: ', ''),
                onRetry: refreshAll,
              ),
              data: (chats) {
                if (chats.isEmpty) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: refreshAll,
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        SizedBox(
                          height: 440,
                          child: EmptyView(
                            icon: Icons.chat_bubble_outline,
                            title: t.noChatsYet,
                            message: t.noChatsMessage,
                          ),
                        ),
                      ],
                    ),
                  );
                }

                final visible = _filterChats(chats);
                if (visible.isEmpty) {
                  return RefreshIndicator(
                    color: AppColors.primary,
                    onRefresh: refreshAll,
                    child: ListView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      children: [
                        SizedBox(
                          height: 360,
                          child: Center(
                            child: Text(
                              'No conversations match these filters.',
                              style: TextStyle(color: colors.onSurfaceVariant),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  color: AppColors.primary,
                  onRefresh: refreshAll,
                  child: ListView.builder(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: const EdgeInsets.fromLTRB(14, 4, 14, 24),
                    itemCount: visible.length,
                    itemBuilder: (_, i) => _ChatCard(
                      offer: visible[i],
                      currentUserId: currentUserId,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _InboxFilter extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _InboxFilter({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        showCheckmark: false,
        backgroundColor: colors.surface,
        selectedColor: colors.primaryContainer,
        side: BorderSide(
          color: selected ? colors.primary : colors.outline,
        ),
        labelStyle: TextStyle(
          color: selected ? colors.primary : colors.onSurfaceVariant,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════
//  BRANDED CHATS APP BAR
// ═══════════════════════════════════════════════════════

class _ChatsAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final int count;
  final VoidCallback onRefresh;

  const _ChatsAppBar({
    required this.title,
    required this.count,
    required this.onRefresh,
  });

  @override
  Size get preferredSize => const Size.fromHeight(56);

  @override
  Widget build(BuildContext context) {
    final darkPrimary =
        Color.lerp(AppColors.primary, Colors.black, 0.18) ?? AppColors.primary;

    return AppBar(
      toolbarHeight: 56,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: Colors.transparent,
      surfaceTintColor: Colors.transparent,
      foregroundColor: Colors.white,
      iconTheme: const IconThemeData(color: Colors.white),
      titleTextStyle: const TextStyle(color: Colors.white),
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
      title: Row(
        children: [
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.3,
            ),
          ),
          if (count > 0) ...[
            const SizedBox(width: 8),
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
              constraints: const BoxConstraints(minWidth: 20),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.22),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '$count',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  height: 1.3,
                ),
              ),
            ),
          ],
        ],
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.refresh, color: Colors.white),
          tooltip: AppLocalizations.of(context)!.refresh,
          onPressed: onRefresh,
        ),
        const SizedBox(width: 4),
      ],
    );
  }
}

// ═══════════════════════════════════════════════════════
//  CHAT CARD
// ═══════════════════════════════════════════════════════

class _ChatCard extends StatelessWidget {
  final Map<String, dynamic> offer;
  final String? currentUserId;

  const _ChatCard({required this.offer, required this.currentUserId});

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context)!;
    final colors = Theme.of(context).colorScheme;
    final direction = offer['_direction'] as String? ?? 'incoming';
    final isIncoming = direction == 'incoming';

    final other = isIncoming ? offer['sender'] : offer['receiver'];
    final otherName = (other is Map ? other['name'] : null) as String? ??
        (isIncoming ? t.sender : t.receiver);

    final theirProduct =
        isIncoming ? offer['offeredProduct'] : offer['requestedProduct'];
    final theirTitle =
        (theirProduct is Map ? theirProduct['title'] : null) as String? ??
            t.product;
    final theirImages =
        (theirProduct is Map ? theirProduct['images'] : null) as List? ?? [];
    final theirFirstImage = theirImages.isNotEmpty ? theirImages.first : null;
    final imageUrl =
        theirFirstImage is String && theirFirstImage.trim().isNotEmpty
            ? AppConfig.resolveImageUrl(theirFirstImage)
            : null;

    final messages = (offer['messages'] as List?) ?? [];
    String preview;
    DateTime? lastTime;

    if (messages.isNotEmpty) {
      final last = messages.last as Map<String, dynamic>;
      preview = (last['content'] as String? ?? '').trim();
      if (preview.isEmpty) preview = t.attachment;
      final raw = last['createdAt'];
      if (raw is String) {
        try {
          lastTime = DateTime.parse(raw);
        } catch (_) {}
      }
    } else {
      final msg = (offer['message'] as String? ?? '').trim();
      preview = msg.isEmpty ? t.newOffer : msg;
      final raw = offer['createdAt'];
      if (raw is String) {
        try {
          lastTime = DateTime.parse(raw);
        } catch (_) {}
      }
    }

    if (preview.length > 60) {
      preview = '${preview.substring(0, 60)}…';
    }

    final status = offer['status'] as String? ?? 'PENDING';
    final unreadCount = (offer['unreadCount'] as num?)?.toInt() ?? 0;
    final hasUnread = unreadCount > 0;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: colors.surface,
        borderRadius: BorderRadius.circular(14),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            Navigator.of(context).push(
              MaterialPageRoute(
                builder: (_) =>
                    ChatDetailScreen(offerId: offer['id'] as String),
              ),
            );
          },
          splashColor: AppColors.primary.withValues(alpha: 0.08),
          highlightColor: AppColors.primary.withValues(alpha: 0.04),
          child: Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: hasUnread
                    ? AppColors.primary.withValues(alpha: 0.22)
                    : AppColors.primary.withValues(alpha: 0.08),
                width: 1,
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Image avatar with direction badge ──
                SizedBox(
                  width: 58,
                  height: 58,
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned.fill(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            color: colors.primaryContainer,
                            child: imageUrl != null
                                ? Image.network(
                                    imageUrl,
                                    cacheWidth: 174,
                                    cacheHeight: 174,
                                    fit: BoxFit.cover,
                                    frameBuilder:
                                        (context, child, frame, syncLoaded) =>
                                            frame == null && !syncLoaded
                                                ? const Icon(
                                                    Icons.inventory_2_outlined,
                                                    color: AppColors.primary,
                                                    size: 24,
                                                  )
                                                : child,
                                    errorBuilder: (_, __, ___) => Icon(
                                      Icons.broken_image_outlined,
                                      color: colors.onSurfaceVariant,
                                      size: 22,
                                    ),
                                  )
                                : const Icon(
                                    Icons.inventory_2_outlined,
                                    color: AppColors.primary,
                                    size: 24,
                                  ),
                          ),
                        ),
                      ),
                      // Direction badge (bottom-right)
                      Positioned(
                        bottom: -2,
                        right: -2,
                        child: Container(
                          width: 18,
                          height: 18,
                          decoration: BoxDecoration(
                            color: isIncoming
                                ? AppColors.primary
                                : colors.onSurfaceVariant,
                            shape: BoxShape.circle,
                            border: Border.all(color: colors.surface, width: 2),
                          ),
                          child: Icon(
                            isIncoming
                                ? Icons.arrow_downward
                                : Icons.arrow_upward,
                            size: 10,
                            color: colors.onPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 12),

                // ── Text column ──
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Name + time + unread badge
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              otherName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: hasUnread
                                    ? FontWeight.w800
                                    : FontWeight.w700,
                                color: colors.onSurface,
                              ),
                            ),
                          ),
                          if (lastTime != null)
                            Padding(
                              padding: const EdgeInsets.only(left: 6),
                              child: Text(
                                _formatTime(lastTime, t),
                                style: TextStyle(
                                  fontSize: 10.5,
                                  color: status == 'PENDING' || hasUnread
                                      ? AppColors.primary
                                      : colors.onSurfaceVariant,
                                  fontWeight:
                                      status == 'PENDING' || hasUnread
                                          ? FontWeight.w700
                                          : FontWeight.w500,
                                ),
                              ),
                            ),
                          if (hasUnread) ...[
                            const SizedBox(width: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 5, vertical: 1),
                              constraints:
                                  const BoxConstraints(minWidth: 16),
                              decoration: BoxDecoration(
                                color: AppColors.primary,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                unreadCount > 9 ? '9+' : '$unreadCount',
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 9,
                                  fontWeight: FontWeight.w700,
                                  height: 1.3,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),

                      // Product title
                      Text(
                        t.aboutProduct(theirTitle),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 11,
                          color: colors.onSurfaceVariant,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 4),

                      // Preview
                      Text(
                        preview,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          color: messages.isEmpty
                              ? colors.onSurfaceVariant
                              : colors.onSurface,
                          fontWeight:
                              hasUnread ? FontWeight.w600 : FontWeight.w400,
                        ),
                      ),
                      const SizedBox(height: 6),

                      // Status pill
                      _StatusPill(status: status, t: t),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _formatTime(DateTime dt, AppLocalizations t) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inSeconds < 60) return t.timeNow;
    if (diff.inMinutes < 60) return t.timeMinutes(diff.inMinutes);
    if (diff.inHours < 24) return t.timeHours(diff.inHours);
    if (diff.inDays < 7) return t.timeDays(diff.inDays);
    return '${dt.day}/${dt.month}';
  }
}

// ═══════════════════════════════════════════════════════
//  STATUS PILL
// ═══════════════════════════════════════════════════════

class _StatusPill extends StatelessWidget {
  final String status;
  final AppLocalizations t;

  const _StatusPill({required this.status, required this.t});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    late Color color;
    late String label;

    switch (status) {
      case 'PENDING':
        color = AppColors.primary;
        label = t.pending;
        break;
      case 'ACCEPTED':
        color = const Color(0xFF2E7D32);
        label = t.accepted;
        break;
      case 'COMPLETED':
        color = const Color(0xFF2E7D32);
        label = t.completed;
        break;
      case 'DECLINED':
        color = AppColors.error;
        label = t.declined;
        break;
      case 'CANCELLED':
        color = colors.onSurfaceVariant;
        label = t.cancelled;
        break;
      default:
        color = colors.onSurfaceVariant;
        label = status;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: color.withValues(alpha: 0.20),
          width: 0.8,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 5,
            height: 5,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 5),
          Text(
            label,
            style: TextStyle(
              fontSize: 9.5,
              fontWeight: FontWeight.w700,
              color: color,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }
}