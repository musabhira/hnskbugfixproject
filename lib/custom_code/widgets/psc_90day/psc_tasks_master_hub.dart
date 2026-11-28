import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/german_90day/master_track_selector_pill.dart';
import 'psc_90day_curriculum_data.dart';
import 'psc_day_open_world_adventure_page.dart';
import 'psc_theme_service.dart';

/// 🏆 Kerala PSC 90-Day Master Hub (Strictly isolated in psc_90day/)
class PscTasksMasterHubPage extends StatefulWidget {
  final String? userId;

  const PscTasksMasterHubPage({super.key, this.userId});

  @override
  State<PscTasksMasterHubPage> createState() => _PscTasksMasterHubPageState();
}

class _PscTasksMasterHubPageState extends State<PscTasksMasterHubPage> {
  int _unlockedDay = 1;

  @override
  void initState() {
    super.initState();
    PscThemeService.init();
    _loadUnlockedDay();
  }

  Future<void> _loadUnlockedDay() async {
    final prefs = await SharedPreferences.getInstance();
    final uid = widget.userId ?? SupaFlow.client.auth.currentUser?.id ?? 'guest';
    final d = prefs.getInt('learning_psc_current_day_$uid') ?? 1;
    if (mounted) setState(() => _unlockedDay = d.clamp(1, 90));
  }

  @override
  Widget build(BuildContext context) {
    final uid = widget.userId ?? SupaFlow.client.auth.currentUser?.id;
    return ValueListenableBuilder<PscThemePalette>(
      valueListenable: PscThemeService.activeThemeNotifier,
      builder: (context, theme, _) {
        return Scaffold(
          backgroundColor: theme.bg,
          bottomNavigationBar: const SafeArea(
            top: false,
            child: PocketBannerAdWidget(margin: EdgeInsets.symmetric(vertical: 4)),
          ),
          body: SafeArea(
            child: Column(
              children: [
                // Top Track & Theme Switcher Bar
                Padding(
                  padding: const EdgeInsets.fromLTRB(14, 10, 14, 6),
                  child: Row(
                    children: [
                      MasterTrackSelectorPill(
                        isGermanActive: false,
                        userId: uid,
                      ),
                      const Spacer(),
                      const PscLanguageTogglePill(),
                      const SizedBox(width: 6),
                      const PscThemeSelectorPill(),
                    ],
                  ),
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(14, 4, 14, 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: theme.cardBg,
                    borderRadius: BorderRadius.circular(18),
                    border:
                        Border.all(color: theme.accent.withValues(alpha: 0.5)),
                  ),
                  child: Row(
                    children: [
                      const Text('🏆', style: TextStyle(fontSize: 30)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Kerala PSC 90-Day Master Track',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 15.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              'LDC • LGS • Degree • Police | 20 Steps/Day',
                              style: GoogleFonts.inter(
                                color: theme.accent,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.fromLTRB(14, 2, 14, 18),
                    itemCount: 90,
                    itemBuilder: (context, i) {
                      final day = i + 1;
                      final unlocked = day <= _unlockedDay;
                      return GestureDetector(
                        onTap: () {
                          HapticFeedback.lightImpact();
                          PscDayOpenWorldAdventurePage.show(
                            context,
                            day: day,
                            userId: uid,
                            onDayCompleted: _loadUnlockedDay,
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 13),
                          decoration: BoxDecoration(
                            color: theme.cardBg,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: unlocked
                                  ? theme.accent.withValues(alpha: 0.65)
                                  : Colors.white12,
                            ),
                          ),
                          child: Row(
                            children: [
                              CircleAvatar(
                                radius: 18,
                                backgroundColor: unlocked
                                    ? theme.accent
                                    : Colors.white12,
                                child: Text(
                                  '$day',
                                  style: GoogleFonts.outfit(
                                    color: unlocked
                                        ? Colors.black
                                        : Colors.white54,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Text(
                                  Psc90DayCurriculumData.getDayTitle(day),
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Icon(
                                unlocked
                                    ? Icons.play_circle_fill_rounded
                                    : Icons.lock_open_rounded,
                                color:
                                    unlocked ? theme.accent : Colors.white30,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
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
