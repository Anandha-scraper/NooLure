import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../core/theme/app_palette.dart';

class ThemeProvider extends ChangeNotifier {
  ThemeProvider._(this._prefs, this._mode, this._palette);

  static const modeKey = 'noolure_theme_mode';
  static const paletteKey = 'noolure_palette_id';
  static const _oldAccentKey = 'noolure_accent_sage';
  static const _oldColorsKey = 'noolure_custom_colors';

  final SharedPreferences _prefs;
  ThemeMode _mode;
  AppPalette _palette;

  ThemeMode get mode => _mode;
  AppPalette get palette => _palette;

  static Future<ThemeProvider> load() async {
    final prefs = await SharedPreferences.getInstance();
    final mode = prefs.getString(modeKey) == 'dark'
        ? ThemeMode.dark
        : ThemeMode.light;
    final paletteId = prefs.getString(paletteKey);
    final palette =
        AppPalette.values.where((p) => p.name == paletteId).firstOrNull ??
        AppPalette.cabin;

    // Free-form colors cannot be mapped reliably to a complete palette.
    await prefs.remove(_oldAccentKey);
    await prefs.remove(_oldColorsKey);
    return ThemeProvider._(prefs, mode, palette);
  }

  Future<void> setMode(ThemeMode value) async {
    final next = value == ThemeMode.dark ? ThemeMode.dark : ThemeMode.light;
    if (_mode == next) return;
    _mode = next;
    notifyListeners();
    await _prefs.setString(modeKey, next == ThemeMode.dark ? 'dark' : 'light');
  }

  Future<void> setPalette(AppPalette value) async {
    if (_palette == value) return;
    _palette = value;
    notifyListeners();
    await _prefs.setString(paletteKey, value.name);
  }
}
