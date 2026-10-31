// import 'package:flutter_riverpod/flutter_riverpod.dart';

// import '../providers/api_provider.dart';
// import '../services/requests_service.dart';

// final requestsServiceProvider = Provider<RequestsService>((ref) {
//   return RequestsService(ref.read(apiProvider));
// });

// /// Feed — scope: 'all' | 'mine' | 'replies'
// final wantedFeedProvider =
//     FutureProvider.autoDispose.family<List<dynamic>, String>((ref, scope) async {
//   return ref.read(requestsServiceProvider).list(scope: scope);
// });

// /// Detail — autoDispose so every screen open refetches replies.
// final requestDetailProvider =
//     FutureProvider.autoDispose.family<Map<String, dynamic>, String>(
//   (ref, id) async {
//     return ref.read(requestsServiceProvider).get(id);
//   },
// );  

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../providers/api_provider.dart';
import '../services/requests_service.dart';

final requestsServiceProvider = Provider<RequestsService>((ref) {
  return RequestsService(ref.read(apiProvider));
});

// ═══════════════════════════════════════════════════════════
//  LOCATION (app-bar toggle state)
// ═══════════════════════════════════════════════════════════

class UserLocation {
  final double lat;
  final double lng;
  final double radiusKm;
  const UserLocation(this.lat, this.lng, {this.radiusKm = 50});
}

/// `null` = disabled. When non-null, feed calls include lat/lng/radiusKm.
final userLocationProvider = StateProvider<UserLocation?>((ref) => null);

// ═══════════════════════════════════════════════════════════
//  LEGACY (unchanged — kept for any caller still on it)
// ═══════════════════════════════════════════════════════════

final wantedFeedProvider =
    FutureProvider.autoDispose.family<List<dynamic>, String>((ref, scope) async {
  final resp = await ref.read(requestsServiceProvider).list(scope: scope);
  return (resp['items'] as List?) ?? [];
});

final requestDetailProvider =
    FutureProvider.autoDispose.family<Map<String, dynamic>, String>(
  (ref, id) async {
    return ref.read(requestsServiceProvider).get(id);
  },
);

// ═══════════════════════════════════════════════════════════
//  PAGINATED FEED
// ═══════════════════════════════════════════════════════════

class WantedFeedState {
  final List<dynamic> items;
  final bool loading;
  final bool loadingMore;
  final bool hasMore;
  final int page;
  final Object? error;
  final Object? loadMoreError;

  const WantedFeedState({
    this.items = const [],
    this.loading = false,
    this.loadingMore = false,
    this.hasMore = true,
    this.page = 1,
    this.error,
    this.loadMoreError,
  });

  WantedFeedState copyWith({
    List<dynamic>? items,
    bool? loading,
    bool? loadingMore,
    bool? hasMore,
    int? page,
    Object? error,
    Object? loadMoreError,
    bool clearError = false,
    bool clearLoadMoreError = false,
  }) {
    return WantedFeedState(
      items: items ?? this.items,
      loading: loading ?? this.loading,
      loadingMore: loadingMore ?? this.loadingMore,
      hasMore: hasMore ?? this.hasMore,
      page: page ?? this.page,
      error: clearError ? null : (error ?? this.error),
      loadMoreError:
          clearLoadMoreError ? null : (loadMoreError ?? this.loadMoreError),
    );
  }
}

class WantedFeedNotifier extends StateNotifier<WantedFeedState> {
  final RequestsService _service;
  final UserLocation? Function() _getLocation; // reads userLocationProvider
  final String scope;
  final int limit;

  WantedFeedNotifier(
    this._service,
    this._getLocation,
    this.scope, {
    this.limit = 20,
  }) : super(const WantedFeedState());

  /// Geo filter only applies to the "browse all" feed.
  /// For `mine` / `replies`, latitude is meaningless — the backend
  /// ANDs the geo box with `authorId = me`, which would hide your own
  /// requests when you enable location.
  bool get _sendGeo => scope == 'all';

  Future<void> ensureLoaded() async {
    if (state.items.isNotEmpty || state.loading) return;
    await initial();
  }

  Future<void> initial() async {
    state = state.copyWith(
      loading: true,
      error: null,
      clearError: true,
      loadingMore: false,
      clearLoadMoreError: true,
    );
    try {
      final loc = _sendGeo ? _getLocation() : null;
      final resp = await _service.list(
        scope: scope,
        page: 1,
        limit: limit,
        lat: loc?.lat,
        lng: loc?.lng,
        radiusKm: loc?.radiusKm,
      );
      final items = (resp['items'] as List?) ?? [];
      final pag = (resp['pagination'] as Map?) ?? {};
      state = state.copyWith(
        items: items,
        loading: false,
        hasMore: pag['hasMore'] == true,
        page: 1,
        clearError: true,
      );
    } catch (e) {
      state = state.copyWith(loading: false, error: e);
    }
  }

  Future<void> loadMore() async {
    if (state.loadingMore || !state.hasMore || state.loading) return;
    state = state.copyWith(loadingMore: true, clearLoadMoreError: true);
    try {
      final next = state.page + 1;
      final loc = _sendGeo ? _getLocation() : null;
      final resp = await _service.list(
        scope: scope,
        page: next,
        limit: limit,
        lat: loc?.lat,
        lng: loc?.lng,
        radiusKm: loc?.radiusKm,
      );
      final more = (resp['items'] as List?) ?? [];
      final pag = (resp['pagination'] as Map?) ?? {};
      state = state.copyWith(
        items: [...state.items, ...more],
        loadingMore: false,
        hasMore: pag['hasMore'] == true,
        page: next,
        clearLoadMoreError: true,
      );
    } catch (e) {
      state = state.copyWith(loadingMore: false, loadMoreError: e);
    }
  }

  Future<void> refresh() async {
    state = state.copyWith(
      items: const [],
      page: 1,
      hasMore: true,
      loading: true,
      clearError: true,
      clearLoadMoreError: true,
    );
    await initial();
  }
}

final wantedFeedPagedProvider = StateNotifierProvider.autoDispose
    .family<WantedFeedNotifier, WantedFeedState, String>((ref, scope) {
  final svc = ref.read(requestsServiceProvider);
  return WantedFeedNotifier(
    svc,
    () => ref.read(userLocationProvider),
    scope,
  );
});