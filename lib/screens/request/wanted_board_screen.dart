// import 'package:flutter/material.dart';
// import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:geolocator/geolocator.dart';
// import '../../config.dart';

// import '../../l10n/app_localizations.dart';
// import '../../providers/auth_provider.dart';
// import '../../providers/requests_provider.dart';
// import '../../theme.dart';
// import '../../widgets/empty_view.dart';
// import '../../widgets/error_view.dart';
// import '../../widgets/loading_view.dart';
// import '../../widgets/request_card.dart';
// import '../../widgets/upgrade_prompt_sheet.dart';
// import 'create_request_screen.dart';
// import 'request_detail_screen.dart';

// bool hasPaidAccess(dynamic user) {
//   if (user == null) return false;
//   final tier = user['tier'] as String?;
//   final now = DateTime.now();

//   if (tier == 'PRO') {
//     final exp = user['proExpiresAt'];
//     if (exp == null) return true;
//     try {
//       return DateTime.parse(exp as String).isAfter(now);
//     } catch (_) {
//       return true;
//     }
//   }

//   if (tier == 'DAILY') {
//     final exp = user['dailyPassExpiresAt'];
//     if (exp == null) return false;
//     try {
//       return DateTime.parse(exp as String).isAfter(now);
//     } catch (_) {
//       return false;
//     }
//   }

//   if (tier == 'CREDIT') {
//     final credits = (user['creditsRemaining'] as num?)?.toInt() ?? 0;
//     return credits > 0;
//   }

//   return false;
// }

// class WantedBoardScreen extends ConsumerStatefulWidget {
//   const WantedBoardScreen({super.key});

//   @override
//   ConsumerState<WantedBoardScreen> createState() => _WantedBoardScreenState();
// }

// class _WantedBoardScreenState extends ConsumerState<WantedBoardScreen> {
//   static const _scopes = ['all', 'mine', 'replies'];

//   // ⭐ Active scope — switched by the app bar icon buttons
//   String _scope = 'all';

//   // ── location toggle state ──
//   bool _useLocation = false;
//   bool _fetchingLocation = false;

//   @override
//   void initState() {
//     super.initState();
//     // Preload all three feeds once, so switching is instant.
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       for (final s in _scopes) {
//         ref.read(wantedFeedPagedProvider(s).notifier).ensureLoaded();
//       }
//     });
//   }

//   // ═══════════════════════════════════════════════
//   //  LOCATION TOGGLE
//   // ═══════════════════════════════════════════════
//   Future<void> _toggleLocation() async {
//     if (_fetchingLocation) return;

//     if (_useLocation) {
//       ref.read(userLocationProvider.notifier).state = null;
//       setState(() => _useLocation = false);
//       await _reloadAllFeeds();
//       _snack('Showing all requests');
//       return;
//     }

//     setState(() => _fetchingLocation = true);
//     try {
//       final enabled = await Geolocator.isLocationServiceEnabled();
//       if (!enabled) {
//         _snack('Please turn on location services');
//         return;
//       }

//       var perm = await Geolocator.checkPermission();
//       if (perm == LocationPermission.denied) {
//         perm = await Geolocator.requestPermission();
//       }
//       if (perm == LocationPermission.denied ||
//           perm == LocationPermission.deniedForever) {
//         _snack('Location permission is required');
//         return;
//       }

//       final pos = await Geolocator.getCurrentPosition(
//         desiredAccuracy: LocationAccuracy.medium,
//         timeLimit: const Duration(seconds: 20),
//       );

//       ref.read(userLocationProvider.notifier).state =
//           UserLocation(pos.latitude, pos.longitude);
//       if (!mounted) return;
//       setState(() => _useLocation = true);
//       await _reloadAllFeeds();
//       _snack('Showing requests near you (~50 km)');
//     } catch (e) {
//       _snack('Could not get location: ${e.toString().replaceFirst('Exception: ', '')}');
//     } finally {
//       if (mounted) setState(() => _fetchingLocation = false);
//     }
//   }

//   Future<void> _reloadAllFeeds() async {
//     await Future.wait(_scopes.map((s) async {
//       try {
//         final notifier = ref.read(wantedFeedPagedProvider(s).notifier);
//         await notifier.refresh();
//       } catch (_) {}
//     }));
//   }

//   void _snack(String msg) {
//     if (!mounted) return;
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(content: Text(msg), backgroundColor: AppColors.primary),
//     );
//   }

//   // ═══════════════════════════════════════════════
//   //  CREATE / POST
//   // ═══════════════════════════════════════════════
//   Future<void> _openCreate() async {
//     final user = ref.read(authProvider).user;
//     final paid = hasPaidAccess(user);

//     if (!paid) {
//       final notifier = ref.read(wantedFeedPagedProvider('mine').notifier);
//       await notifier.ensureLoaded();
//       final paged = ref.read(wantedFeedPagedProvider('mine'));
//       final openCount = paged.items
//           .whereType<Map<String, dynamic>>()
//           .where((r) => r['status'] == 'OPEN')
//           .length;

//       if (openCount >= 1) {
//         if (!mounted) return;
//         showUpgradePromptSheet(
//           context,
//           reason: UpgradeReason.products,
//         );
//         return;
//       }
//     }

//     final created = await Navigator.of(context).push<bool>(
//       MaterialPageRoute(builder: (_) => const CreateRequestScreen()),
//     );
//     if (created == true) {
//       ref.invalidate(wantedFeedPagedProvider('mine'));
//       ref.invalidate(wantedFeedPagedProvider('all'));
//     }
//   }

//   // ⭐ Switch scope without page navigation
//   void _switchScope(String s) {
//     if (_scope == s) return;
//     setState(() => _scope = s);
//   }

//   @override
//   Widget build(BuildContext context) {
//     final t = AppLocalizations.of(context)!;
//     final showFab = _scope == 'mine';

//     return Scaffold(
//       backgroundColor: AppColors.white,
//       appBar: _buildAppBar(t),
//       floatingActionButton: showFab ? _buildPostFab(t) : null,
//       body: _FeedTab(
//         // key changes when scope changes → fresh scroll position per scope
//         key: ValueKey(_scope),
//         scope: _scope,
//         onRefresh: () async {
//           ref.invalidate(wantedFeedPagedProvider(_scope));
//           await ref.read(wantedFeedPagedProvider(_scope).notifier).refresh();
//         },
//       ),
//     );
//   }

//   Widget _buildPostFab(AppLocalizations t) {
//     final user = ref.watch(authProvider).user;
//     final paid = hasPaidAccess(user);

//     final mineState = ref.watch(wantedFeedPagedProvider('mine'));
//     final openCount = mineState.items
//         .whereType<Map<String, dynamic>>()
//         .where((r) => r['status'] == 'OPEN')
//         .length;

//     final canPost = paid || openCount == 0;

//     if (canPost) {
//       return FloatingActionButton.extended(
//         backgroundColor: AppColors.primary,
//         foregroundColor: Colors.white,
//         onPressed: _openCreate,
//         icon: const Icon(Icons.add_rounded, size: 20),
//         label: Text(
//           t.postRequest,
//           style: const TextStyle(
//             fontWeight: FontWeight.w700,
//             fontSize: 13.5,
//           ),
//         ),
//       );
//     }

//     return FloatingActionButton.extended(
//       backgroundColor: Colors.white,
//       foregroundColor: AppColors.primary,
//       elevation: 5,
//       onPressed: () => showUpgradePromptSheet(
//         context,
//         reason: UpgradeReason.products,
//       ),
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.circular(16),
//         side: BorderSide(
//           color: AppColors.primary.withValues(alpha: 0.35),
//           width: 1.5,
//         ),
//       ),
//       icon: Container(
//         width: 22,
//         height: 22,
//         decoration: const BoxDecoration(
//           color: AppColors.primaryLight,
//           shape: BoxShape.circle,
//         ),
//         child: const Icon(
//           Icons.workspace_premium,
//           size: 14,
//           color: AppColors.primary,
//         ),
//       ),
//       label: const Text(
//         'Go PRO',
//         style: TextStyle(
//           fontWeight: FontWeight.w700,
//           fontSize: 13.5,
//           letterSpacing: 0.1,
//         ),
//       ),
//     );
//   }

//   PreferredSizeWidget _buildAppBar(AppLocalizations t) {
//     final darkPrimary =
//         Color.lerp(AppColors.primary, Colors.black, 0.18) ?? AppColors.primary;

//     // ⭐ Header title changes with active scope
//     final headerTitle = switch (_scope) {
//       'mine' => 'My Requests',
//       'replies' => 'My Replies',
//       _ => t.wantedBoard,
//     };

//     final headerSubtitle = switch (_scope) {
//       'mine' => 'Requests you posted',
//       'replies' => 'Replies you sent',
//       _ => t.wantedBoardSubtitle,
//     };

//     return AppBar(
//       toolbarHeight: 64,
//       elevation: 0,
//       scrolledUnderElevation: 0,
//       backgroundColor: Colors.transparent,
//       surfaceTintColor: Colors.transparent,
//       foregroundColor: Colors.white,
//       iconTheme: const IconThemeData(color: Colors.white),
//       flexibleSpace: Container(
//         decoration: BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topLeft,
//             end: Alignment.bottomRight,
//             colors: [AppColors.primary, darkPrimary],
//           ),
//           boxShadow: [
//             BoxShadow(
//               color: AppColors.primary.withValues(alpha: 0.22),
//               blurRadius: 16,
//               offset: const Offset(0, 5),
//             ),
//           ],
//         ),
//       ),
//       title: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text(
//             headerTitle,
//             style: const TextStyle(
//               color: Colors.white,
//               fontSize: 12,
//               fontWeight: FontWeight.w800,
//               letterSpacing: 0,
//             ),
//           ),
         
//         ],
//       ),
//       actions: [
//         // ⭐ Scope toggle icons: Browse / Mine / Replies
//         _ScopeIcon(
//           icon: Icons.public_rounded,
//           tooltip: 'Browse all',
//           active: _scope == 'all',
//           onTap: () => _switchScope('all'),
//         ),
//         _ScopeIcon(
//           icon: Icons.person_rounded,
//           tooltip: 'My requests',
//           active: _scope == 'mine',
//           onTap: () => _switchScope('mine'),
//         ),
//         _ScopeIcon(
//           icon: Icons.forum_rounded,
//           tooltip: 'My replies',
//           active: _scope == 'replies',
//           onTap: () => _switchScope('replies'),
//         ),
//         // ⭐ Location toggle
//         IconButton(
//           tooltip: _useLocation ? 'Showing nearby' : 'Show nearby',
//           onPressed: _fetchingLocation ? null : _toggleLocation,
//           icon: _fetchingLocation
//               ? const SizedBox(
//                   width: 20,
//                   height: 20,
//                   child: CircularProgressIndicator(
//                     strokeWidth: 2,
//                     valueColor:
//                         AlwaysStoppedAnimation<Color>(Colors.white),
//                   ),
//                 )
//               : Container(
//                   width: 34,
//                   height: 34,
//                   decoration: BoxDecoration(
//                     color: _useLocation
//                         ? Colors.white.withValues(alpha: 0.28)
//                         : Colors.transparent,
//                     shape: BoxShape.circle,
//                   ),
//                   child: Icon(
//                     _useLocation
//                         ? Icons.location_on
//                         : Icons.location_off_outlined,
//                     color: Colors.white,
//                     size: 20,
//                   ),
//                 ),
//         ),
//         // const SizedBox(width: 4),
//       ],
//     );
//   }
// }

// // ═══════════════════════════════════════════════════════════
// //  SCOPE ICON BUTTON
// // ═══════════════════════════════════════════════════════════
// class _ScopeIcon extends StatelessWidget {
//   final IconData icon;
//   final String tooltip;
//   final bool active;
//   final VoidCallback onTap;

//   const _ScopeIcon({
//     required this.icon,
//     required this.tooltip,
//     required this.active,
//     required this.onTap,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return IconButton(
//       tooltip: tooltip,
//       onPressed: onTap,
//       icon: Container(
//         width: 34,
//         height: 34,
//         decoration: BoxDecoration(
//           color: active
//               ? Colors.white.withValues(alpha: 0.28)
//               : Colors.transparent,
//           shape: BoxShape.circle,
//         ),
//         child: Icon(
//           icon,
//           color: active ? Colors.white : Colors.white70,
//           size: 19,
//         ),
//       ),
//     );
//   }
// }

// // ═══════════════════════════════════════════════════════════
// //  FEED TAB — paginated, infinite scroll
// // ═══════════════════════════════════════════════════════════
// class _FeedTab extends ConsumerStatefulWidget {
//   final String scope;
//   final Future<void> Function() onRefresh;

//   const _FeedTab({
//     super.key,
//     required this.scope,
//     required this.onRefresh,
//   });

//   @override
//   ConsumerState<_FeedTab> createState() => _FeedTabState();
// }

// class _FeedTabState extends ConsumerState<_FeedTab> {
//   final _scrollCtrl = ScrollController();

//   @override
//   void initState() {
//     super.initState();
//     _scrollCtrl.addListener(_onScroll);
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       if (!mounted) return;
//       ref
//           .read(wantedFeedPagedProvider(widget.scope).notifier)
//           .ensureLoaded();
//     });
//   }

//   @override
//   void dispose() {
//     _scrollCtrl.removeListener(_onScroll);
//     _scrollCtrl.dispose();
//     super.dispose();
//   }

//   void _onScroll() {
//     if (!_scrollCtrl.hasClients) return;
//     final pos = _scrollCtrl.position;
//     if (pos.pixels >= pos.maxScrollExtent - 400) {
//       final state = ref.read(wantedFeedPagedProvider(widget.scope));
//       if (state.hasMore && !state.loadingMore && !state.loading) {
//         ref
//             .read(wantedFeedPagedProvider(widget.scope).notifier)
//             .loadMore();
//       }
//     }
//   }

//   // String? _firstImage(Map<String, dynamic> r) {
//   //   final raw = r['images'];
//   //   if (raw is List && raw.isNotEmpty) {
//   //     for (final item in raw) {
//   //       if (item is String && item.trim().isNotEmpty) return item.trim();
//   //     }
//   //   } else if (raw is String && raw.trim().isNotEmpty) {
//   //     return raw.trim();
//   //   }
//   //   return null;
//   // }

// /// Extract the first valid image path and resolve it to a full URL
// /// using AppConfig (reads API_BASE_URL from .env).
// String? _firstImage(Map<String, dynamic> r) {
//   final raw = r['images'];
//   String? path;

//   if (raw is List && raw.isNotEmpty) {
//     for (final item in raw) {
//       if (item is String && item.trim().isNotEmpty) {
//         path = item.trim();
//         break;
//       }
//     }
//   } else if (raw is String && raw.trim().isNotEmpty) {
//     path = raw.trim();
//   }

//   if (path == null) return null;

//   // AppConfig handles:
//   //   • absolute http/https URLs (returns as-is)
//   //   • relative "/uploads/..." paths (prepends apiOrigin)
//   //   • empty strings (returns '')
//   final resolved = AppConfig.resolveImageUrl(path);
//   return resolved.isEmpty ? null : resolved;
// }
//   int _replyCount(Map<String, dynamic> r) {
//     final count = r['_count'];
//     if (count is Map<String, dynamic>) {
//       final n = count['responses'];
//       if (n is num) return n.toInt();
//     }
//     return 0;
//   }

//   @override
//   Widget build(BuildContext context) {
//     final t = AppLocalizations.of(context)!;
//     final state = ref.watch(wantedFeedPagedProvider(widget.scope));
//     final currentUserId = ref.watch(authProvider).user?['id'] as String?;
//     final hasLocation = ref.watch(userLocationProvider) != null;

//     if (state.loading && state.items.isEmpty) {
//       return LoadingView(message: t.loadingRequests);
//     }

//     if (state.error != null && state.items.isEmpty) {
//       return ErrorView(
//         message: state.error.toString().replaceFirst('Exception: ', ''),
//         onRetry: () => ref
//             .read(wantedFeedPagedProvider(widget.scope).notifier)
//             .refresh(),
//       );
//     }

//     if (state.items.isEmpty) {
//       return EmptyView(
//         icon: widget.scope == 'mine'
//             ? Icons.person_outline_rounded
//             : Icons.assignment_outlined,
//         title: hasLocation && widget.scope == 'all'
//             ? 'No requests near you'
//             : switch (widget.scope) {
//                 'mine' => 'No requests from you yet',
//                 'replies' => t.noRepliesYet,
//                 _ => t.nobodyAskingYet,
//               },
//         message: hasLocation && widget.scope == 'all'
//             ? 'Try turning off "Show nearby" in the top bar to see all requests.'
//             : switch (widget.scope) {
//                 'mine' => 'Tap "Post request" below to ask for what you need.',
//                 'replies' => t.browseBoardHint,
//                 _ => t.boardQuietHint,
//               },
//       );
//     }

//     final showFooter = state.hasMore || state.loadMoreError != null;
//     final totalRows = state.items.length + (showFooter ? 1 : 0);

//     return RefreshIndicator(
//       color: AppColors.primary,
//       onRefresh: widget.onRefresh,
//       child: ListView.builder(
//         controller: _scrollCtrl,
//         physics: const AlwaysScrollableScrollPhysics(),
//         padding: const EdgeInsets.fromLTRB(14, 12, 14, 96),
//         itemCount: totalRows,
//         itemBuilder: (_, i) {
//           if (i == state.items.length) {
//             if (state.loadMoreError != null) {
//               return Padding(
//                 padding: const EdgeInsets.symmetric(vertical: 16),
//                 child: Center(
//                   child: TextButton.icon(
//                     onPressed: () => ref
//                         .read(wantedFeedPagedProvider(widget.scope).notifier)
//                         .loadMore(),
//                     icon: const Icon(Icons.refresh, size: 16),
//                     label: Text(
//                       t.loadMore,
//                       style: const TextStyle(
//                         fontSize: 12,
//                         fontWeight: FontWeight.w700,
//                       ),
//                     ),
//                     style: TextButton.styleFrom(
//                       foregroundColor: AppColors.primary,
//                     ),
//                   ),
//                 ),
//               );
//             }
//             return const Padding(
//               padding: EdgeInsets.symmetric(vertical: 20),
//               child: Center(
//                 child: SizedBox(
//                   width: 22,
//                   height: 22,
//                   child: CircularProgressIndicator(strokeWidth: 2),
//                 ),
//               ),
//             );
//           }

//           final r = state.items[i] as Map<String, dynamic>;
//           final isYours = widget.scope == 'mine' ||
//               (currentUserId != null && r['authorId'] == currentUserId);

//           final imageUrl = _firstImage(r);
//           final replies = _replyCount(r);

//           return Padding(
//             padding: const EdgeInsets.only(bottom: 8),
//             child: Stack(
//               clipBehavior: Clip.none,
//               children: [
//                 RequestCard(
//                   request: r,
//                   onTap: () async {
//                     await Navigator.of(context).push(
//                       MaterialPageRoute(
//                         builder: (_) => RequestDetailScreen(
//                           requestId: r['id'] as String,
//                         ),
//                       ),
//                     );
//                     ref.invalidate(wantedFeedPagedProvider(widget.scope));
//                   },
//                 ),

//                 // bottom-left strip: image status + reply count
//                 Positioned(
//                   left: 12,
//                   bottom: 10,
//                   child: Row(
//                     children: [
//                       _ImageBadge(imageUrl: imageUrl),
//                       const SizedBox(width: 6),
//                       _ReplyChip(count: replies),
//                     ],
//                   ),
//                 ),

//                 if (isYours)
//                   Positioned(
//                     top: 10,
//                     right: 10,
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(
//                         horizontal: 8,
//                         vertical: 3,
//                       ),
//                       decoration: BoxDecoration(
//                         color: AppColors.primary,
//                         borderRadius: BorderRadius.circular(10),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withValues(alpha: 0.15),
//                             blurRadius: 4,
//                             offset: const Offset(0, 1),
//                           ),
//                         ],
//                       ),
//                       child: const Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: [
//                           Icon(
//                             Icons.person_rounded,
//                             size: 10,
//                             color: Colors.white,
//                           ),
//                           SizedBox(width: 3),
//                           Text(
//                             'YOURS',
//                             style: TextStyle(
//                               fontSize: 9,
//                               fontWeight: FontWeight.w900,
//                               color: Colors.white,
//                               letterSpacing: 0.5,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
// }

// // ═══════════════════════════════════════════════════════════
// //  IMAGE AVAILABILITY BADGE
// // ═══════════════════════════════════════════════════════════
// class _ImageBadge extends StatelessWidget {
//   final String? imageUrl;

//   const _ImageBadge({required this.imageUrl});

//   @override
//   Widget build(BuildContext context) {
//     final hasUrl = imageUrl != null && imageUrl!.isNotEmpty;

//     if (!hasUrl) {
//       return _pill(
//         icon: Icons.image_not_supported_outlined,
//         label: 'No image',
//         bg: Colors.grey.shade200,
//         fg: Colors.grey.shade700,
//       );
//     }

//     return ClipRRect(
//       borderRadius: BorderRadius.circular(10),
//       child: Image.network(
//         imageUrl!,
//         width: 28,
//         height: 28,
//         fit: BoxFit.cover,
//         loadingBuilder: (_, child, progress) {
//           if (progress == null) return child;
//           return Container(
//             width: 28,
//             height: 28,
//             color: Colors.grey.shade200,
//             child: const Center(
//               child: SizedBox(
//                 width: 12,
//                 height: 12,
//                 child: CircularProgressIndicator(strokeWidth: 2),
//               ),
//             ),
//           );
//         },
//         errorBuilder: (_, __, ___) => _pill(
//           icon: Icons.broken_image_outlined,
//           label: 'Image error',
//           bg: Colors.grey.shade200,
//           fg: Colors.grey.shade700,
//         ),
//       ),
//     );
//   }

//   Widget _pill({
//     required IconData icon,
//     required String label,
//     required Color bg,
//     required Color fg,
//   }) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: bg,
//         borderRadius: BorderRadius.circular(10),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.08),
//             blurRadius: 4,
//             offset: const Offset(0, 1),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(icon, size: 11, color: fg),
//           const SizedBox(width: 4),
//           Text(
//             label,
//             style: TextStyle(
//               fontSize: 9,
//               fontWeight: FontWeight.w800,
//               color: fg,
//               letterSpacing: 0.3,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// // ═══════════════════════════════════════════════════════════
// //  REPLY COUNT CHIP
// // ═══════════════════════════════════════════════════════════
// class _ReplyChip extends StatelessWidget {
//   final int count;

//   const _ReplyChip({required this.count});

//   @override
//   Widget build(BuildContext context) {
//     final hasReplies = count > 0;
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//       decoration: BoxDecoration(
//         color: hasReplies ? AppColors.primaryLight : Colors.grey.shade200,
//         borderRadius: BorderRadius.circular(10),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.black.withValues(alpha: 0.08),
//             blurRadius: 4,
//             offset: const Offset(0, 1),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(
//             Icons.chat_bubble_outline_rounded,
//             size: 11,
//             color: hasReplies ? AppColors.primary : Colors.grey.shade700,
//           ),
//           const SizedBox(width: 4),
//           Text(
//             count == 0
//                 ? 'No replies'
//                 : '$count ${count == 1 ? 'reply' : 'replies'}',
//             style: TextStyle(
//               fontSize: 9,
//               fontWeight: FontWeight.w800,
//               color: hasReplies ? AppColors.primary : Colors.grey.shade700,
//               letterSpacing: 0.3,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }  


import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';
import '../../config.dart';

import '../../l10n/app_localizations.dart';
import '../../providers/auth_provider.dart';
import '../../providers/requests_provider.dart';
import '../../theme.dart';
import '../../widgets/empty_view.dart';
import '../../widgets/error_view.dart';
import '../../widgets/loading_view.dart';
import '../../widgets/request_card.dart';
import '../../widgets/upgrade_prompt_sheet.dart';
import 'create_request_screen.dart';
import 'request_detail_screen.dart';

bool hasPaidAccess(dynamic user) {
  if (user == null) return false;
  final tier = user['tier'] as String?;
  final now = DateTime.now();

  if (tier == 'PRO') {
    final exp = user['proExpiresAt'];
    if (exp == null) return true;
    try {
      return DateTime.parse(exp as String).isAfter(now);
    } catch (_) {
      return true;
    }
  }

  if (tier == 'DAILY') {
    final exp = user['dailyPassExpiresAt'];
    if (exp == null) return false;
    try {
      return DateTime.parse(exp as String).isAfter(now);
    } catch (_) {
      return false;
    }
  }

  if (tier == 'CREDIT') {
    final credits = (user['creditsRemaining'] as num?)?.toInt() ?? 0;
    return credits > 0;
  }

  return false;
}

class WantedBoardScreen extends ConsumerStatefulWidget {
  const WantedBoardScreen({super.key});

  @override
  ConsumerState<WantedBoardScreen> createState() => _WantedBoardScreenState();
}

class _WantedBoardScreenState extends ConsumerState<WantedBoardScreen> {
  static const _scopes = ['all', 'mine', 'replies'];

  String _scope = 'all';

  bool _useLocation = false;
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

    if (_useLocation) {
      ref.read(userLocationProvider.notifier).state = null;
      setState(() => _useLocation = false);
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

      ref.read(userLocationProvider.notifier).state =
          UserLocation(pos.latitude, pos.longitude);
      if (!mounted) return;
      setState(() => _useLocation = true);
      await _reloadActiveFeed();
      _snack('Showing requests near you (~50 km)');
    } catch (e) {
      _snack('Could not get location: ${e.toString().replaceFirst('Exception: ', '')}');
    } finally {
      if (mounted) setState(() => _fetchingLocation = false);
    }
  }

  /// ⭐ Only refresh the currently-visible scope — not all 3.
  Future<void> _reloadActiveFeed() async {
    if (!mounted) return;
    try {
      await ref.read(wantedFeedPagedProvider(_scope).notifier).refresh();
    } catch (_) {}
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
        showUpgradePromptSheet(
          context,
          reason: UpgradeReason.products,
        );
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
    final showFab = _scope == 'mine';

    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: _buildAppBar(t),
      floatingActionButton: showFab ? _buildPostFab(t) : null,
      body: _FeedTab(
        key: ValueKey(_scope),
        scope: _scope,
        onRefresh: () async {
          // ⭐ no invalidate — .refresh() clears + reloads correctly
          await ref.read(wantedFeedPagedProvider(_scope).notifier).refresh();
        },
      ),
    );
  }

  Widget _buildPostFab(AppLocalizations t) {
    final user = ref.watch(authProvider).user;
    final paid = hasPaidAccess(user);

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
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 13.5,
          ),
        ),
      );
    }

    return FloatingActionButton.extended(
      backgroundColor: Colors.white,
      foregroundColor: AppColors.primary,
      elevation: 5,
      onPressed: () => showUpgradePromptSheet(
        context,
        reason: UpgradeReason.products,
      ),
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
        decoration: const BoxDecoration(
          color: AppColors.primaryLight,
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

  PreferredSizeWidget _buildAppBar(AppLocalizations t) {
    final darkPrimary =
        Color.lerp(AppColors.primary, Colors.black, 0.18) ?? AppColors.primary;

    final headerTitle = switch (_scope) {
      'mine' => 'My Requests',
      'replies' => 'My Replies',
      _ => t.wantedBoard,
    };

    return AppBar(
      toolbarHeight: 64,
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
              fontSize: 12,
              fontWeight: FontWeight.w800,
              letterSpacing: 0,
            ),
          ),
        ],
      ),
      actions: [
        _ScopeIcon(
          icon: Icons.public_rounded,
          tooltip: 'Browse all',
          active: _scope == 'all',
          onTap: () => _switchScope('all'),
        ),
        _ScopeIcon(
          icon: Icons.person_rounded,
          tooltip: 'My requests',
          active: _scope == 'mine',
          onTap: () => _switchScope('mine'),
        ),
        _ScopeIcon(
          icon: Icons.forum_rounded,
          tooltip: 'My replies',
          active: _scope == 'replies',
          onTap: () => _switchScope('replies'),
        ),
        IconButton(
          tooltip: _useLocation ? 'Showing nearby' : 'Show nearby',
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
                    color: _useLocation
                        ? Colors.white.withValues(alpha: 0.28)
                        : Colors.transparent,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    _useLocation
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

class _ScopeIcon extends StatelessWidget {
  final IconData icon;
  final String tooltip;
  final bool active;
  final VoidCallback onTap;

  const _ScopeIcon({
    required this.icon,
    required this.tooltip,
    required this.active,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: tooltip,
      onPressed: onTap,
      icon: Container(
        width: 34,
        height: 34,
        decoration: BoxDecoration(
          color: active
              ? Colors.white.withValues(alpha: 0.28)
              : Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: Icon(
          icon,
          color: active ? Colors.white : Colors.white70,
          size: 19,
        ),
      ),
    );
  }
}

class _FeedTab extends ConsumerStatefulWidget {
  final String scope;
  final Future<void> Function() onRefresh;

  const _FeedTab({
    super.key,
    required this.scope,
    required this.onRefresh,
  });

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
      ref
          .read(wantedFeedPagedProvider(widget.scope).notifier)
          .ensureLoaded();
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
        ref
            .read(wantedFeedPagedProvider(widget.scope).notifier)
            .loadMore();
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
        onRetry: () => ref
            .read(wantedFeedPagedProvider(widget.scope).notifier)
            .refresh(),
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
          final isYours = widget.scope == 'mine' ||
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
                        builder: (_) => RequestDetailScreen(
                          requestId: r['id'] as String,
                        ),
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
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: hasReplies ? AppColors.primaryLight : Colors.grey.shade200,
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
            color: hasReplies ? AppColors.primary : Colors.grey.shade700,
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