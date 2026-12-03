import 'package:flutter/material.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:provider/provider.dart';

import '../../core/theme/app_palette.dart';
import '../../core/theme/text_styles.dart';
import '../../providers/theme_provider.dart';
import '../../widgets/app_scaffold.dart';

class ThemePickerScreen extends StatelessWidget {
  const ThemePickerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final selected = context.watch<ThemeProvider>().palette;
    final theme = Theme.of(context);
    final ink = theme.colorScheme.onSurface;

    return AppScaffold(
      title: 'Accent color',
      titleStyle: TextStyles.h2(color: ink),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 40),
        children: [
          Text('Choose a color combination', style: TextStyles.h4(color: ink)),
          const SizedBox(height: 6),
          Text(
            'Each combination has a coordinated Light and Dark appearance.',
            style: TextStyle(color: ink.withValues(alpha: 0.7)),
          ),
          const SizedBox(height: 18),
          for (final palette in AppPalette.values) ...[
            _PaletteOption(
              palette: palette,
              selected: selected == palette,
              onTap: () => context.read<ThemeProvider>().setPalette(palette),
            ),
            const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}

class _PaletteOption extends StatelessWidget {
  const _PaletteOption({
    required this.palette,
    required this.selected,
    required this.onTap,
  });

  final AppPalette palette;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ink = theme.colorScheme.onSurface;
    return Semantics(
      button: true,
      selected: selected,
      label: '${palette.label}: ${palette.description}',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(24),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: theme.colorScheme.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: selected ? theme.colorScheme.primary : theme.dividerColor,
              width: selected ? 2 : 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(palette.label, style: TextStyles.h4(color: ink)),
                        Text(
                          palette.description,
                          style: TextStyle(
                            fontSize: 12,
                            color: ink.withValues(alpha: 0.65),
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (selected)
                    Icon(
                      LucideIcons.circleCheck,
                      color: theme.colorScheme.primary,
                    ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _PalettePreview(
                      label: 'Light',
                      colors: palette.colors(Brightness.light),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _PalettePreview(
                      label: 'Dark',
                      colors: palette.colors(Brightness.dark),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PalettePreview extends StatelessWidget {
  const _PalettePreview({required this.label, required this.colors});

  final String label;
  final PaletteColors colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 84,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: colors.text.withValues(alpha: 0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: colors.text,
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 5),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 5),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 5,
                    decoration: BoxDecoration(
                      color: colors.text.withValues(alpha: 0.65),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
                const SizedBox(width: 7),
                CircleAvatar(radius: 5, backgroundColor: colors.secondary),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Container(
            width: 38,
            height: 11,
            decoration: BoxDecoration(
              color: colors.primary,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
        ],
      ),
    );
  }
}
