import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_tomorrow_brief_page.dart';
import 'psc_90day_curriculum_data.dart';
import 'psc_citadel_attack_game_page.dart';
import 'psc_drag_drop_game_page.dart';
import 'psc_flame_detective_game_page.dart';
import 'psc_step_activity_page.dart';
import 'psc_theme_service.dart';

/// 🏔️ Dedicated 20-Step Kerala PSC Open-World Day Page (Strictly isolated from English & German)
class PscDayOpenWorldAdventurePage extends StatefulWidget {
  final int day;
  final String? userId;
  final VoidCallback? onDayCompleted;

  const PscDayOpenWorldAdventurePage({
    super.key,
    required this.day,
    this.userId,
    this.onDayCompleted,
  });

  static Future<void> show(
    BuildContext context, {
    required int day,
    String? userId,
    VoidCallback? onDayCompleted,
  }) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PscDayOpenWorldAdventurePage(
          day: day,
          userId: userId,
          onDayCompleted: onDayCompleted,
        ),
      ),
    );
  }

  @override
  State<PscDayOpenWorldAdventurePage> createState() =>
      _PscDayOpenWorldAdventurePageState();
}

class _PscDayOpenWorldAdventurePageState
    extends State<PscDayOpenWorldAdventurePage> {
  final Map<int, bool> _stepDone = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    PscThemeService.init();
    _loadProgress();
  }

  Future<void> _loadProgress() async {
    final prefs = await SharedPreferences.getInstance();
    final uid = widget.userId ?? SupaFlow.client.auth.currentUser?.id;
    final map = <int, bool>{};
    for (int s = 1; s <= 20; s++) {
      final uDone = uid != null &&
          uid.isNotEmpty &&
          (prefs.getBool('pocket_psc_day_${uid}_${widget.day}_step_${s}_done') ==
              true);
      final gDone =
          prefs.getBool('pocket_psc_day_guest_${widget.day}_step_${s}_done') ==
              true;
      map[s] = uDone || gDone;
    }
    if (mounted) {
      setState(() {
        _stepDone
          ..clear()
          ..addAll(map);
        _loading = false;
      });
    }
  }

  Future<void> _onStepDone(int s) async {
    final prefs = await SharedPreferences.getInstance();
    final uid = widget.userId ?? SupaFlow.client.auth.currentUser?.id;
    if (uid != null && uid.isNotEmpty) {
      await prefs.setBool(
          'pocket_psc_day_${uid}_${widget.day}_step_${s}_done', true);
    }
    await prefs.setBool(
        'pocket_psc_day_guest_${widget.day}_step_${s}_done', true);

    if (s == 20) {
      if (uid != null && uid.isNotEmpty) {
        await prefs.setBool(
            'pocket_psc_day_${uid}_${widget.day}_completed', true);
        final cur = prefs.getInt('learning_psc_current_day_$uid') ?? 1;
        if (widget.day >= cur && widget.day < 90) {
          await prefs.setInt('learning_psc_current_day_$uid', widget.day + 1);
        }
      }
      widget.onDayCompleted?.call();
    }
    await _loadProgress();
  }

  (String title, String icon, PscStepMode mode) _stepMeta(int s) {
    if (s <= 3) return ('Learn: Story & Map ($s/3)', '📖', PscStepMode.conceptStory);
    if (s <= 6) return ('Play: Drag & Drop Connect', '🗺️', PscStepMode.factMatcher);
    if (s <= 9) return ('Play: Flame Detective Mode', '🕵️', PscStepMode.wordBankBuilder);
    if (s <= 12) return ('Remember: Statement Trap', '❌', PscStepMode.statementFixer);
    if (s <= 15) return ('Play: Maths & Grammar Sprint', '⚡', PscStepMode.mathsSprint);
    if (s <= 18) return ('Remember: PYQ Audio', '🎧', PscStepMode.pyqAudio);
    if (s == 19) return ('Master: PSC Citadel Attack', '⚔️', PscStepMode.citadelAttack);
    return ('Master: OMR Gate & Brief', '📝', PscStepMode.omrGate);
  }

  Future<void> _launchStep(int s) async {
    HapticFeedback.lightImpact();
    final uid = widget.userId ?? SupaFlow.client.auth.currentUser?.id;
    final (_, _, mode) = _stepMeta(s);
    if (s == 19) {
      await PscCitadelAttackGamePage.show(
        context,
        day: widget.day,
        userId: uid,
        onStepFinished: (_) => _onStepDone(19),
      );
    } else if (s >= 4 && s <= 6) {
      await PscDragDropGamePage.show(
        context,
        day: widget.day,
        stepIndex: s,
        userId: uid,
        onStepFinished: (_) => _onStepDone(s),
      );
    } else if (s >= 7 && s <= 12) {
      await PscFlameDetectiveGamePage.show(
        context,
        day: widget.day,
        stepIndex: s,
        mode: mode,
        userId: uid,
        onStepFinished: (_) => _onStepDone(s),
      );
    } else {
      await PscStepActivityPage.show(
        context,
        day: widget.day,
        stepIndex: s,
        mode: mode,
        userId: uid,
        onStepFinished: (_) => _onStepDone(s),
      );
    }
    await _loadProgress();
    if (s == 20 && mounted && (_stepDone[20] == true)) {
      await PocketTomorrowBriefPage.show(
        context,
        completedDay: widget.day,
        userId: uid,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final completedCount = _stepDone.values.where((v) => v).length;
    return ValueListenableBuilder<PscThemePalette>(
      valueListenable: PscThemeService.activeThemeNotifier,
      builder: (context, theme, _) {
        return Scaffold(
          backgroundColor: theme.bg,
          bottomNavigationBar: const SafeArea(
            top: false,
            child: PocketBannerAdWidget(margin: EdgeInsets.symmetric(vertical: 4)),
          ),
          appBar: AppBar(
            backgroundColor: theme.cardBg,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back_ios_new_rounded,
                  color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  Psc90DayCurriculumData.getDayTitle(widget.day),
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold),
                ),
                Text(
                  '$completedCount / 20 Steps • 🔥 Quick Win ${completedCount.clamp(0, 3)}/3',
                  style: GoogleFonts.inter(
                      color: theme.accent,
                      fontSize: 11,
                      fontWeight: FontWeight.w600),
                ),
              ],
            ),
            actions: const [
              PscLanguageTogglePill(),
              SizedBox(width: 6),
              Padding(
                padding: EdgeInsets.only(right: 12),
                child: PscThemeSelectorPill(),
              ),
            ],
          ),
          body: _loading
              ? const Center(child: CircularProgressIndicator())
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
                  itemCount: 20,
                  itemBuilder: (context, i) {
                    final s = i + 1;
                    final (title, icon, _) = _stepMeta(s);
                    final done = _stepDone[s] == true;
                    final unlocked = s == 1 ||
                        (_stepDone[s - 1] == true) ||
                        done;
                    return GestureDetector(
                      onTap: unlocked ? () => _launchStep(s) : null,
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 13),
                        decoration: BoxDecoration(
                          color: done
                              ? theme.accent.withValues(alpha: 0.14)
                              : theme.cardBg,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: done
                                ? theme.accent
                                : unlocked
                                    ? theme.secondary.withValues(alpha: 0.55)
                                    : Colors.white12,
                            width: done || unlocked ? 1.3 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: unlocked
                                    ? theme.accent.withValues(alpha: 0.2)
                                    : Colors.white10,
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(icon,
                                    style: const TextStyle(fontSize: 18)),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Step $s • $title',
                                    style: GoogleFonts.outfit(
                                      color: unlocked
                                          ? Colors.white
                                          : Colors.white38,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    done
                                        ? 'Completed ✓'
                                        : (unlocked
                                            ? 'Tap to Play'
                                            : 'Complete Step ${s - 1} to unlock'),
                                    style: GoogleFonts.inter(
                                      color: done
                                          ? theme.accent
                                          : (unlocked
                                              ? theme.secondary
                                              : Colors.white24),
                                      fontSize: 11.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              done
                                  ? Icons.check_circle_rounded
                                  : (unlocked
                                      ? Icons.play_arrow_rounded
                                      : Icons.lock_rounded),
                              color: done
                                  ? theme.accent
                                  : (unlocked
                                      ? theme.secondary
                                      : Colors.white24),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        );
      },
    );
  }
}
