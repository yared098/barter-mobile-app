import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final initialThemeModeProvider = Provider<ThemeMode>(
  (ref) => ThemeMode.light,
);

class ThemeModeNotifier extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ref.read(initialThemeModeProvider);

  Future<void> setDarkMode(bool enabled) async {
    final previous = state;
    final updated = enabled ? ThemeMode.dark : ThemeMode.light;
    if (previous == updated) return;

    state = updated;
    try {
      final preferences = await SharedPreferences.getInstance();
      await preferences.setString('themeMode', enabled ? 'dark' : 'light');
    } catch (error) {
      state = previous;
      rethrow;
    }
  }
}

final themeModeProvider = NotifierProvider<ThemeModeNotifier, ThemeMode>(
  ThemeModeNotifier.new,
);
