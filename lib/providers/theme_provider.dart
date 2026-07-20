import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kThemeKey = 'is_dark_mode';

/// Controls app-wide theme. Dark by default — primary experience.
/// Persists across sessions via SharedPreferences.
class ThemeNotifier extends Notifier<bool> {
  @override
  bool build() {
    _loadTheme();
    return true; // dark mode default
  }

  Future<void> _loadTheme() async {
    final prefs = await SharedPreferences.getInstance();
    state = prefs.getBool(_kThemeKey) ?? true;
  }

  Future<void> toggle() async {
    state = !state;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_kThemeKey, state);
  }
}

final themeProvider = NotifierProvider<ThemeNotifier, bool>(ThemeNotifier.new);