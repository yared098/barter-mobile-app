

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';

import '../providers/api_provider.dart';
import '../services/requests_service.dart';

final requestsServiceProvider = Provider<RequestsService>((ref) {
  return RequestsService(ref.read(apiProvider));
});

// ═══════════════════════════════════════════════════════════
//  LOCATION
// ═══════════════════════════════════════════════════════════

class UserLocation {
  final double lat;
  final double lng;
  final double radiusKm;
  const UserLocation(this.lat, this.lng, {this.radiusKm = 50});
}

final userLocationProvider = StateProvider<UserLocation?>((ref) => null);

// ═══════════════════════════════════════════════════════════
//  LEGACY providers (kept for any old callers)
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
  final bool loaded;
  final bool loading;
  final bool loadingMore;
  final bool hasMore;
  final int page;
  final Object? error;
  final Object? loadMoreError;

  const WantedFeedState({
    this.items = const [],
    this.loaded = false,
    this.loading = false,
    this.loadingMore = false,
    this.hasMore = true,
    this.page = 1,
    this.error,
    this.loadMoreError,
  });

  WantedFeedState copyWith({
    List<dynamic>? items,
    bool? loaded,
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
      loaded: loaded ?? this.loaded,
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
  final UserLocation? Function() _getLocation;
  final String scope;
  final int limit;

  // ⭐ Guard: never touch state after dispose
  bool _disposed = false;

  WantedFeedNotifier(
    this._service,
    this._getLocation,
    this.scope, {
    this.limit = 20,
  }) : super(const WantedFeedState());

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  /// Safe setter — no-op after dispose.
  void _set(WantedFeedState Function(WantedFeedState) update) {
    if (_disposed) return;
    state = update(state);
  }

  bool get _sendGeo => scope == 'all';

  Future<void> ensureLoaded() async {
    if (_disposed) return;
    if (state.loaded || state.loading) return;
    await initial();
  }

  Future<void> initial() async {
    if (_disposed) return;
    _set((s) => s.copyWith(
          loading: true,
          error: null,
          clearError: true,
          loadingMore: false,
          clearLoadMoreError: true,
        ));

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
      if (_disposed) return;   // ⭐ check AFTER await
      final items = (resp['items'] as List?) ?? [];
      final pag = (resp['pagination'] as Map?) ?? {};
      _set((s) => s.copyWith(
            items: items,
            loaded: true,
            loading: false,
            hasMore: pag['hasMore'] == true,
            page: 1,
            clearError: true,
          ));
    } catch (e) {
      if (_disposed) return;
      _set((s) => s.copyWith(loading: false, error: e));
    }
  }

  Future<void> loadMore() async {
    if (_disposed) return;
    if (state.loadingMore || !state.hasMore || state.loading) return;
    _set((s) => s.copyWith(loadingMore: true, clearLoadMoreError: true));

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
      if (_disposed) return;
      final more = (resp['items'] as List?) ?? [];
      final pag = (resp['pagination'] as Map?) ?? {};
      _set((s) => s.copyWith(
            items: [...s.items, ...more],
            loadingMore: false,
            hasMore: pag['hasMore'] == true,
            page: next,
            clearLoadMoreError: true,
          ));
    } catch (e) {
      if (_disposed) return;
      _set((s) => s.copyWith(loadingMore: false, loadMoreError: e));
    }
  }

  /// ⭐ NEW — refresh without flashing empty.
  /// Re-fetches page 1, merges with previously-loaded pages so scroll position
  /// and already-seen items are preserved. No `loading = true` → no spinner.
  Future<void> silentRefresh() async {
    if (_disposed) return;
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
      if (_disposed) return;

      final fresh = (resp['items'] as List?) ?? [];
      final pag = (resp['pagination'] as Map?) ?? {};

      // Keep any extras loaded from pages 2+ whose IDs are not in fresh page 1
      final freshIds = <String>{};
      for (final f in fresh) {
        final id = (f as Map?)?['id']?.toString();
        if (id != null) freshIds.add(id);
      }
      final extras = state.items.where((e) {
        final id = (e as Map?)?['id']?.toString();
        return id != null && !freshIds.contains(id);
      }).toList();

      _set((s) => s.copyWith(
            items: [...fresh, ...extras],
            loaded: true,
            hasMore: pag['hasMore'] == true,
            clearError: true,
            clearLoadMoreError: true,
          ));
    } catch (_) {
      // silent — keep old items
    }
  }

  Future<void> refresh() async {
    if (_disposed) return;
    _set((s) => s.copyWith(
          items: const [],
          loaded: false,
          page: 1,
          hasMore: true,
          loading: true,
          clearError: true,
          clearLoadMoreError: true,
        ));
    await initial();
  }
}

final wantedFeedPagedProvider = StateNotifierProvider
    .family<WantedFeedNotifier, WantedFeedState, String>((ref, scope) {
  final svc = ref.read(requestsServiceProvider);
  return WantedFeedNotifier(
    svc,
    () => ref.read(userLocationProvider),
    scope,
  );
});