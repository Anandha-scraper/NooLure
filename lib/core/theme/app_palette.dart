import 'package:flutter/material.dart';

/// A coordinated pair of light and dark color palettes.
enum AppPalette { cabin, harbor, grove, merlot, slate }

class PaletteColors {
  const PaletteColors({
    required this.background,
    required this.surface,
    required this.text,
    required this.primary,
    required this.secondary,
  });

  final Color background;
  final Color surface;
  final Color text;
  final Color primary;
  final Color secondary;
}

extension AppPaletteDetails on AppPalette {
  String get label => switch (this) {
    AppPalette.cabin => 'Cabin',
    AppPalette.harbor => 'Harbor',
    AppPalette.grove => 'Grove',
    AppPalette.merlot => 'Merlot',
    AppPalette.slate => 'Slate',
  };

  String get description => switch (this) {
    AppPalette.cabin => 'Warm neutrals, gold and sage',
    AppPalette.harbor => 'Navy, blue and soft slate',
    AppPalette.grove => 'Forest green and olive',
    AppPalette.merlot => 'Plum, rose and linen',
    AppPalette.slate => 'Graphite, copper and teal',
  };

  PaletteColors colors(Brightness brightness) {
    final dark = brightness == Brightness.dark;
    return switch (this) {
      AppPalette.cabin =>
        dark
            ? const PaletteColors(
                background: Color(0xFF171A18),
                surface: Color(0xFF242925),
                text: Color(0xFFF3F1EA),
                primary: Color(0xFFD6B36A),
                secondary: Color(0xFFA5C5AB),
              )
            : const PaletteColors(
                background: Color(0xFFF7F4EE),
                surface: Color(0xFFFFFDFC),
                text: Color(0xFF24231F),
                primary: Color(0xFF74552B),
                secondary: Color(0xFF4A6753),
              ),
      AppPalette.harbor =>
        dark
            ? const PaletteColors(
                background: Color(0xFF111827),
                surface: Color(0xFF1B2635),
                text: Color(0xFFF1F5FA),
                primary: Color(0xFF93B5F6),
                secondary: Color(0xFF84C7D4),
              )
            : const PaletteColors(
                background: Color(0xFFF5F7FA),
                surface: Color(0xFFFFFFFF),
                text: Color(0xFF182230),
                primary: Color(0xFF2857A7),
                secondary: Color(0xFF406B81),
              ),
      AppPalette.grove =>
        dark
            ? const PaletteColors(
                background: Color(0xFF121D19),
                surface: Color(0xFF1D2C25),
                text: Color(0xFFEEF5EE),
                primary: Color(0xFF84C7A0),
                secondary: Color(0xFFB7C78A),
              )
            : const PaletteColors(
                background: Color(0xFFF5F6F0),
                surface: Color(0xFFFFFFFF),
                text: Color(0xFF1C2A24),
                primary: Color(0xFF245B43),
                secondary: Color(0xFF667841),
              ),
      AppPalette.merlot =>
        dark
            ? const PaletteColors(
                background: Color(0xFF211820),
                surface: Color(0xFF30232E),
                text: Color(0xFFF6EDF3),
                primary: Color(0xFFD9A8C2),
                secondary: Color(0xFFE1A7AD),
              )
            : const PaletteColors(
                background: Color(0xFFFBF7F8),
                surface: Color(0xFFFFFFFF),
                text: Color(0xFF2C2028),
                primary: Color(0xFF74435E),
                secondary: Color(0xFF9A5A65),
              ),
      AppPalette.slate =>
        dark
            ? const PaletteColors(
                background: Color(0xFF171C20),
                surface: Color(0xFF232B30),
                text: Color(0xFFF0F2F1),
                primary: Color(0xFFE0A36C),
                secondary: Color(0xFF9FC3CC),
              )
            : const PaletteColors(
                background: Color(0xFFF7F5F2),
                surface: Color(0xFFFFFFFF),
                text: Color(0xFF24282B),
                primary: Color(0xFF895123),
                secondary: Color(0xFF4C6670),
              ),
    };
  }
}
