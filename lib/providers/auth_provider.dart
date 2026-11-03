import 'dart:convert';

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:barter_ethio/providers/categories_provider.dart';
import 'package:barter_ethio/providers/matches_provider.dart';
import 'package:barter_ethio/providers/products_provider.dart';
import 'package:barter_ethio/services/google_auth_service.dart';

import '../services/api_service.dart';   // ⭐ for ApiException
import '../services/push_service.dart';
import 'api_provider.dart';

enum AuthStatus { unknown, authenticated, unauthenticated }

class AuthState {
  final AuthStatus status;
  final Map<String, dynamic>? user;
  final String? error;

  const AuthState({this.status = AuthStatus.unknown, this.user, this.error});

  AuthState copyWith({
    AuthStatus? status,
    Map<String, dynamic>? user,
    String? error,
    bool clearError = false,
    bool clearUser = false,
  }) {
    return AuthState(
      status: status ?? this.status,
      user: clearUser ? null : (user ?? this.user),
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class AuthNotifier extends Notifier<AuthState> {
  static const _userCacheKey = 'auth_user_cache';

  @override
  AuthState build() {
    _init();
    return const AuthState();
  }

  // ═══════════════════════════════════════════════════════════
  // INIT — resilient startup, no auto-logout on network errors
  // ═══════════════════════════════════════════════════════════
  Future<void> _init() async {
    final api = ref.read(apiProvider);
    await api.loadTokens();

    if (!api.isLoggedIn) {
      state = state.copyWith(status: AuthStatus.unauthenticated);
      return;
    }

    // STEP 1 — load cached user FIRST so app starts instantly
    final cached = await _loadCachedUser();
    if (cached != null) {
      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: cached,
      );
      debugPrint('[Auth._init] loaded cached user: ${cached['id']}');
    }

    // STEP 2 — refresh from server
    try {
      final user = await api.me();
      state = state.copyWith(status: AuthStatus.authenticated, user: user);
      await _cacheUser(user);
      debugPrint('[Auth._init] ✅ me() OK — user=${user['id']}');
    } on ApiException catch (e) {
      debugPrint(
        '[Auth._init] me() failed — status=${e.statusCode} code=${e.code}',
      );

      if (e.shouldSignInAgain) {
        debugPrint('[Auth._init] ⚠️ Session expired — logging out');
        await api.logout();
        await _clearCachedUser();
        state = state.copyWith(
          status: AuthStatus.unauthenticated,
          clearUser: true,
        );
        return;
      }

      // Network/server error → keep tokens
      if (cached != null) {
        debugPrint('[Auth._init] 🔶 Network error — keeping cached user');
        return;
      }

      debugPrint('[Auth._init] ⚠️ No cache, no network — unauthenticated');
      state = state.copyWith(status: AuthStatus.unauthenticated);
    } catch (e) {
      debugPrint('[Auth._init] me() unknown error: $e');
      if (cached == null) {
        state = state.copyWith(status: AuthStatus.unauthenticated);
      }
    }
  }

  // ── user cache helpers ──
  Future<void> _cacheUser(Map<String, dynamic> user) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_userCacheKey, jsonEncode(user));
    } catch (_) {}
  }

  Future<Map<String, dynamic>?> _loadCachedUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_userCacheKey);
      if (raw == null) return null;
      return Map<String, dynamic>.from(jsonDecode(raw) as Map);
    } catch (_) {
      return null;
    }
  }

  Future<void> _clearCachedUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_userCacheKey);
    } catch (_) {}
  }

  // ═══════════════════════════════════════════════════════════
  // REST OF THE CLASS
  // ═══════════════════════════════════════════════════════════

  Future<void> refreshUser() async {
    final api = ref.read(apiProvider);
    if (!api.isLoggedIn) return;

    try {
      final fresh = await api.me();
      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: fresh,
      );
      await _cacheUser(fresh);
      _refreshDependents();
    } catch (_) {
      // Silent — keep cached user
    }
  }

  void _refreshDependents() {
    try {
      ref.invalidate(categoriesProvider);
      ref.invalidate(myProductsProvider);
      ref.invalidate(matchesProvider);
    } catch (_) {}
  }

  Future<bool> loginWithPassword(String email, String password) async {
    state = state.copyWith(clearError: true);
    try {
      final api = ref.read(apiProvider);
      final data = await api.loginWithPassword(email, password);
      final user = data['user'] as Map<String, dynamic>?;
      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
      );
      if (user != null) await _cacheUser(user);
      _refreshDependents();
      PushService().saveTokenForUser().catchError((_) {});
      return true;
    } catch (e) {
      state = state.copyWith(
        error: e.toString().replaceFirst('Exception: ', ''),
      );
      return false;
    }
  }

  Future<bool> loginWithGoogle() async {
    state = state.copyWith(clearError: true);
    try {
      final idToken = await GoogleAuthService().signInAndGetIdToken();
      if (idToken == null) return false;

      final api = ref.read(apiProvider);
      final data = await api.loginWithGoogle(idToken);
      final user = data['user'] as Map<String, dynamic>?;
      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
      );
      if (user != null) await _cacheUser(user);
      _refreshDependents();
      PushService().saveTokenForUser().catchError((_) {});
      return true;
    } catch (e) {
      state = state.copyWith(
        error: e.toString().replaceFirst('Exception: ', ''),
      );
      return false;
    }
  }

  Future<bool> login(String email, String otp) async {
    state = state.copyWith(clearError: true);
    try {
      final api = ref.read(apiProvider);
      final data = await api.loginWithOtpDev(email, otp);
      final user = data['user'] as Map<String, dynamic>?;
      state = state.copyWith(
        status: AuthStatus.authenticated,
        user: user,
      );
      if (user != null) await _cacheUser(user);
      _refreshDependents();
      PushService().saveTokenForUser().catchError((_) {});
      return true;
    } catch (e) {
      state = state.copyWith(
        error: e.toString().replaceFirst('Exception: ', ''),
      );
      return false;
    }
  }

  Future<void> logout() async {
    await PushService().removeTokenForUser();
    final api = ref.read(apiProvider);
    await api.logout();
    await _clearCachedUser();
    state = const AuthState(status: AuthStatus.unauthenticated);
  }
}

// ⭐ ONLY ONE declaration — the duplicate at the bottom was removed
final authProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);