import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:noolure/core/constants/app_colors.dart';
import 'package:noolure/core/theme/app_palette.dart';
import 'package:noolure/providers/theme_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

double contrast(Color a, Color b) {
  final x = a.computeLuminance();
  final y = b.computeLuminance();
  return (x > y ? x + 0.05 : y + 0.05) / (x > y ? y + 0.05 : x + 0.05);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test(
    'legacy free-form colors reset while dark appearance is preserved',
    () async {
      SharedPreferences.setMockInitialValues({
        ThemeProvider.modeKey: 'dark',
        'noolure_custom_colors': ['dark_background:4278190080'],
        'noolure_accent_sage': true,
      });

      final provider = await ThemeProvider.load();
      final prefs = await SharedPreferences.getInstance();
      expect(provider.mode, ThemeMode.dark);
      expect(provider.palette, AppPalette.cabin);
      expect(prefs.containsKey('noolure_custom_colors'), isFalse);
      expect(prefs.containsKey('noolure_accent_sage'), isFalse);

      await provider.setPalette(AppPalette.merlot);
      await provider.setMode(ThemeMode.light);
      final restored = await ThemeProvider.load();
      expect(restored.palette, AppPalette.merlot);
      expect(restored.mode, ThemeMode.light);
    },
  );

  test('every palette has readable colors in Light and Dark', () {
    for (final palette in AppPalette.values) {
      for (final brightness in [Brightness.light, Brightness.dark]) {
        final colors = palette.colors(brightness);
        final onAccent = brightness == Brightness.light
            ? Colors.white
            : colors.background;
        final label = '${palette.name} ${brightness.name}';
        expect(
          contrast(colors.background, colors.text),
          greaterThanOrEqualTo(4.5),
          reason: '$label page text',
        );
        expect(
          contrast(colors.surface, colors.text),
          greaterThanOrEqualTo(4.5),
          reason: '$label card text',
        );
        expect(
          contrast(colors.primary, onAccent),
          greaterThanOrEqualTo(4.5),
          reason: '$label primary button',
        );
        expect(
          contrast(colors.secondary, onAccent),
          greaterThanOrEqualTo(4.5),
          reason: '$label secondary button',
        );
        for (final accent in [colors.primary, colors.secondary]) {
          expect(
            contrast(
              colors.background,
              AppColors.accentInk(accent, brightness),
            ),
            greaterThanOrEqualTo(4.5),
            reason: '$label accent text',
          );
          expect(
            contrast(
              AppColors.softFill(accent, brightness),
              AppColors.softInk(accent, brightness),
            ),
            greaterThanOrEqualTo(4.5),
            reason: '$label tinted control',
          );
        }
      }
    }
  });
}
