import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_sfx.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_step_skip_helper.dart';
import 'psc_90day_curriculum_data.dart';
import 'psc_theme_service.dart';

/// 🧩 Drag & Drop Kerala/India Map & Fact Connect Game (Steps 4–6)
class PscDragDropGamePage extends StatefulWidget {
  final int day;
  final int stepIndex;
  final String? userId;
  final Function(int)? onStepFinished;

  const PscDragDropGamePage({
    super.key,
    required this.day,
    required this.stepIndex,
    this.userId,
    this.onStepFinished,
  });

  static Future<void> show(
    BuildContext context, {
    required int day,
    required int stepIndex,
    String? userId,
    Function(int)? onStepFinished,
  }) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PscDragDropGamePage(
          day: day,
          stepIndex: stepIndex,
          userId: userId,
          onStepFinished: onStepFinished,
        ),
      ),
    );
  }

  @override
  State<PscDragDropGamePage> createState() => _PscDragDropGamePageState();
}

class _PscDragDropGamePageState extends State<PscDragDropGamePage> {
  late final List<PscMatchPair> _pairs;
  late final List<String> _draggables;
  final Set<String> _solvedLefts = {};

  @override
  void initState() {
    super.initState();
    PocketAdPreloadManager.instance
        .preloadForPlacement(PocketAdPlacement.review);
    _pairs = Psc90DayCurriculumData.getMatchPairs(widget.day);
    _draggables = _pairs.map((e) => e.right).toList()
      ..shuffle(math.Random(widget.day * 29 + widget.stepIndex));
  }

  Future<void> _onAllMatched() async {
    final uid = widget.userId ?? SupaFlow.client.auth.currentUser?.id;
    final prefs = await SharedPreferences.getInstance();
    if (uid != null && uid.isNotEmpty) {
      await prefs.setBool(
          'pocket_psc_day_${uid}_${widget.day}_step_${widget.stepIndex}_done',
          true);
    }
    await prefs.setBool(
        'pocket_psc_day_guest_${widget.day}_step_${widget.stepIndex}_done',
        true);
    widget.onStepFinished?.call(widget.stepIndex);

    if (!mounted) return;
    PocketGameSfx.instance.playVictory();
    final theme = PscThemeService.current;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: theme.cardBg,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: theme.accent, width: 2),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('🗺️🏆', style: TextStyle(fontSize: 42)),
                const SizedBox(height: 8),
                Text(
                  'DRAG & DROP MASTERED!',
                  style: GoogleFonts.outfit(
                    color: theme.accent,
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '+30 PSC Score • Day ${widget.day}',
                  style: GoogleFonts.inter(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 12),
                const PocketTrueNativeAdWidget(
                  placement: PocketAdPlacement.review,
                  margin: EdgeInsets.symmetric(vertical: 4),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.accent,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    onPressed: () async {
                      Navigator.pop(ctx);
                      try {
                        await PocketAdMobService.instance.showInterstitialAd(
                          context: context,
                          placement: PocketAdPlacement.learningStep,
                        );
                      } catch (_) {}
                      if (mounted) Navigator.pop(context);
                    },
                    child: Text(
                      'CONTINUE ➔',
                      style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w900, fontSize: 14),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<PscThemePalette>(
      valueListenable: PscThemeService.activeThemeNotifier,
      builder: (context, theme, _) {
        return ValueListenableBuilder<bool>(
          valueListenable: PscThemeService.isMalayalamNotifier,
          builder: (context, isMl, _) {
            return Scaffold(
              backgroundColor: theme.bg,
              bottomNavigationBar: const SafeArea(
                top: false,
                child: PocketBannerAdWidget(
                    margin: EdgeInsets.symmetric(vertical: 4)),
              ),
              appBar: AppBar(
                backgroundColor: theme.cardBg,
                elevation: 0,
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back_ios_new_rounded,
                      color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
                title: Text(
                  isMl ? '🗺️ വലിച്ചിട്ട് യോജിപ്പിക്കുക' : '🗺️ Drag & Drop Connect',
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 14.5,
                      fontWeight: FontWeight.bold),
                ),
                actions: [
                  const PscLanguageTogglePill(),
                  const SizedBox(width: 4),
                  const PscThemeSelectorPill(),
                  PocketStepSkipHelper.buildSkipAppBarAction(
                    context: context,
                    day: widget.day,
                    stepIndex: widget.stepIndex,
                    stepName: 'PSC Drag & Drop',
                    userId: widget.userId,
                    onSkipped: () =>
                        widget.onStepFinished?.call(widget.stepIndex),
                  ),
                ],
              ),
              body: SafeArea(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    // Visual Map / Travel Header
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: theme.cardBg,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: theme.secondary.withValues(alpha: 0.45)),
                      ),
                      child: Row(
                        children: [
                          const Text('🧭', style: TextStyle(fontSize: 28)),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              isMl
                                  ? 'താഴെയുള്ള ടാഗുകൾ വലിച്ചിട്ട് ശരിയായ ബോക്സിൽ ഇടുക (${_solvedLefts.length}/4):'
                                  : 'Drag each answer tag onto its matching fact (${_solvedLefts.length}/4):',
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    // Drop Targets
                    for (final p in _pairs) ...[
                      DragTarget<String>(
                        onWillAcceptWithDetails: (details) =>
                            !_solvedLefts.contains(p.left),
                        onAcceptWithDetails: (details) {
                          if (details.data == p.right) {
                            HapticFeedback.lightImpact();
                            PocketGameSfx.instance.playSnapCorrect();
                            setState(() => _solvedLefts.add(p.left));
                            if (_solvedLefts.length >= _pairs.length) {
                              _onAllMatched();
                            }
                          } else {
                            HapticFeedback.heavyImpact();
                            PocketGameSfx.instance.playErrorBuzz();
                          }
                        },
                        builder: (context, candidateData, rejectedData) {
                          final done = _solvedLefts.contains(p.left);
                          final hovering = candidateData.isNotEmpty;
                          return Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 12),
                            decoration: BoxDecoration(
                              color: done
                                  ? const Color(0xFF064E3B)
                                  : hovering
                                      ? theme.accent.withValues(alpha: 0.25)
                                      : theme.cardBg,
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: done
                                    ? const Color(0xFF10B981)
                                    : hovering
                                        ? theme.accent
                                        : Colors.white24,
                                width: 1.4,
                              ),
                            ),
                            child: Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    p.left,
                                    style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: done
                                        ? const Color(0xFF10B981)
                                        : Colors.white10,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    done ? '✓ ${p.right}' : 'Drop Here',
                                    style: GoogleFonts.outfit(
                                      color: done
                                          ? Colors.black
                                          : Colors.white54,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
                    ],
                    const SizedBox(height: 12),
                    // Draggable Chips
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: _draggables.map((r) {
                        final alreadyUsed = _pairs.any((p) =>
                            p.right == r && _solvedLefts.contains(p.left));
                        if (alreadyUsed) return const SizedBox.shrink();
                        return Draggable<String>(
                          data: r,
                          feedback: Material(
                            color: Colors.transparent,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 10),
                              decoration: BoxDecoration(
                                color: theme.accent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                r,
                                style: GoogleFonts.outfit(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 13.5,
                                ),
                              ),
                            ),
                          ),
                          childWhenDragging: Opacity(
                            opacity: 0.3,
                            child: _chip(r, theme),
                          ),
                          child: _chip(r, theme),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 14),
                    const PocketTrueNativeAdWidget(
                      placement: PocketAdPlacement.learningStep,
                      margin: EdgeInsets.symmetric(vertical: 4),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Widget _chip(String label, PscThemePalette theme) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: theme.secondary.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.secondary),
      ),
      child: Text(
        '✋ $label',
        style: GoogleFonts.outfit(
          color: Colors.white,
          fontWeight: FontWeight.w800,
          fontSize: 13,
        ),
      ),
    );
  }
}
