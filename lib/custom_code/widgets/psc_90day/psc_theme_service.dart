import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PscThemePalette {
  final String id;
  final String name;
  final String emoji;
  final Color bg;
  final Color cardBg;
  final Color accent;
  final Color secondary;

  const PscThemePalette({
    required this.id,
    required this.name,
    required this.emoji,
    required this.bg,
    required this.cardBg,
    required this.accent,
    required this.secondary,
  });
}

/// 🎨 Custom Selectable Color Themes for Kerala PSC 90-Day Track
class PscThemeService {
  static const List<PscThemePalette> themes = [
    PscThemePalette(
      id: 'pocket_gold',
      name: 'Pocket Gold',
      emoji: '👑',
      bg: Color(0xFF0B1015),
      cardBg: Color(0xFF121B22),
      accent: Color(0xFFFFD600),
      secondary: Color(0xFF38BDF8),
    ),
    PscThemePalette(
      id: 'ocean_cyan',
      name: 'Ocean Cyan',
      emoji: '🌊',
      bg: Color(0xFF082032),
      cardBg: Color(0xFF132A40),
      accent: Color(0xFF38BDF8),
      secondary: Color(0xFF22D3EE),
    ),
    PscThemePalette(
      id: 'emerald_mint',
      name: 'Emerald Mint',
      emoji: '🌴',
      bg: Color(0xFF06211A),
      cardBg: Color(0xFF0E2B22),
      accent: Color(0xFF34D399),
      secondary: Color(0xFF10B981),
    ),
    PscThemePalette(
      id: 'royal_violet',
      name: 'Royal Violet',
      emoji: '🌌',
      bg: Color(0xFF130B29),
      cardBg: Color(0xFF1E133D),
      accent: Color(0xFFA855F7),
      secondary: Color(0xFF22D3EE),
    ),
    PscThemePalette(
      id: 'crimson_fire',
      name: 'Rank Fire',
      emoji: '🔥',
      bg: Color(0xFF1B0C10),
      cardBg: Color(0xFF2D141B),
      accent: Color(0xFFEF4444),
      secondary: Color(0xFFFFB703),
    ),
  ];

  static final ValueNotifier<PscThemePalette> activeThemeNotifier =
      ValueNotifier<PscThemePalette>(themes.first);

  static PscThemePalette get current => activeThemeNotifier.value;

  static Future<void> init() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final id = prefs.getString('pocket_psc_theme_id');
      if (id != null) {
        final found = themes.where((t) => t.id == id);
        if (found.isNotEmpty) activeThemeNotifier.value = found.first;
      }
    } catch (_) {}
  }

  static Future<void> setTheme(PscThemePalette palette) async {
    activeThemeNotifier.value = palette;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('pocket_psc_theme_id', palette.id);
    } catch (_) {}
  }

  /// Malayalam ('ml') vs English ('en') switch for PSC Track
  static final ValueNotifier<bool> isMalayalamNotifier =
      ValueNotifier<bool>(true);
  static bool get isMalayalam => isMalayalamNotifier.value;
  static void toggleLanguage() {
    isMalayalamNotifier.value = !isMalayalamNotifier.value;
  }
}

/// Top-bar Malayalam / English Switch Pill for PSC Track
class PscLanguageTogglePill extends StatelessWidget {
  const PscLanguageTogglePill({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: PscThemeService.isMalayalamNotifier,
      builder: (context, isMl, _) {
        final theme = PscThemeService.current;
        return GestureDetector(
          onTap: () {
            HapticFeedback.selectionClick();
            PscThemeService.toggleLanguage();
          },
          child: Container(
            height: 30,
            padding: const EdgeInsets.symmetric(horizontal: 7),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(9),
              border: Border.all(
                  color: theme.accent.withValues(alpha: 0.45), width: 1.0),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.translate_rounded, color: theme.accent, size: 14),
                const SizedBox(width: 3),
                Text(
                  isMl ? 'ML' : 'EN',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Top-bar Theme Color Selector Pill for PSC Track
class PscThemeSelectorPill extends StatelessWidget {
  const PscThemeSelectorPill({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<PscThemePalette>(
      valueListenable: PscThemeService.activeThemeNotifier,
      builder: (context, theme, _) {
        return GestureDetector(
          onTap: () {
            HapticFeedback.selectionClick();
            final idx = PscThemeService.themes.indexWhere((t) => t.id == theme.id);
            final next = PscThemeService.themes[(idx + 1) % PscThemeService.themes.length];
            PscThemeService.setTheme(next);
          },
          child: Container(
            height: 34,
            padding: const EdgeInsets.symmetric(horizontal: 10),
            decoration: BoxDecoration(
              color: theme.cardBg.withValues(alpha: 0.94),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: theme.accent.withValues(alpha: 0.8), width: 1.2),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(theme.emoji, style: const TextStyle(fontSize: 13)),
                const SizedBox(width: 5),
                Text(
                  theme.name,
                  style: GoogleFonts.outfit(
                    color: theme.accent,
                    fontSize: 11,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
