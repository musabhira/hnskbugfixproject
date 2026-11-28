import 'dart:math' as math;
import 'package:flame/game.dart';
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

class _DetectiveScannerFlameGame extends FlameGame {
  final Color accent;
  final Color secondary;
  double _t = 0.0;
  bool _clueFound = false;

  _DetectiveScannerFlameGame({required this.accent, required this.secondary});

  void flashClueFound() {
    _clueFound = true;
    Future.delayed(const Duration(milliseconds: 650), () {
      _clueFound = false;
    });
  }

  @override
  Color backgroundColor() => const Color(0xFF0B101D);

  @override
  void update(double dt) {
    super.update(dt);
    _t += dt * 2.2;
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final w = size.x;
    final h = size.y;

    // Radar Grid
    final gridPaint = Paint()
      ..color = Colors.white10
      ..strokeWidth = 1;
    for (double x = 0; x < w; x += 28) {
      canvas.drawLine(Offset(x, 0), Offset(x, h), gridPaint);
    }
    for (double y = 0; y < h; y += 28) {
      canvas.drawLine(Offset(0, y), Offset(w, y), gridPaint);
    }

    // Moving Magnifying Scanner
    final sx = w * 0.5 + math.sin(_t) * (w * 0.28);
    final sy = h * 0.5 + math.cos(_t * 1.3) * (h * 0.16);
    canvas.drawCircle(
      Offset(sx, sy),
      26,
      Paint()
        ..color = (_clueFound ? const Color(0xFF10B981) : accent)
            .withValues(alpha: 0.25),
    );
    canvas.drawCircle(
      Offset(sx, sy),
      26,
      Paint()
        ..color = _clueFound ? const Color(0xFF10B981) : accent
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5,
    );
  }
}

/// 🕵️ 100% Flame-Powered PSC Detective Mode (Steps 7–9 & 10–12)
class PscFlameDetectiveGamePage extends StatefulWidget {
  final int day;
  final int stepIndex;
  final PscStepMode mode;
  final String? userId;
  final Function(int)? onStepFinished;

  const PscFlameDetectiveGamePage({
    super.key,
    required this.day,
    required this.stepIndex,
    required this.mode,
    this.userId,
    this.onStepFinished,
  });

  static Future<void> show(
    BuildContext context, {
    required int day,
    required int stepIndex,
    required PscStepMode mode,
    String? userId,
    Function(int)? onStepFinished,
  }) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PscFlameDetectiveGamePage(
          day: day,
          stepIndex: stepIndex,
          mode: mode,
          userId: userId,
          onStepFinished: onStepFinished,
        ),
      ),
    );
  }

  @override
  State<PscFlameDetectiveGamePage> createState() =>
      _PscFlameDetectiveGamePageState();
}

class _PscFlameDetectiveGamePageState extends State<PscFlameDetectiveGamePage> {
  late final List<PscFactItem> _items;
  late final _DetectiveScannerFlameGame _flame;
  int _idx = 0;
  String? _selected;
  bool _isCorrect = false;

  @override
  void initState() {
    super.initState();
    PocketAdPreloadManager.instance
        .preloadForPlacement(PocketAdPlacement.review);
    _items = Psc90DayCurriculumData.getItemsForStep(widget.day, widget.mode);
    final theme = PscThemeService.current;
    _flame = _DetectiveScannerFlameGame(
        accent: theme.accent, secondary: theme.secondary);
  }

  void _pick(String opt, PscFactItem item) {
    HapticFeedback.selectionClick();
    final ok = opt == item.answer;
    setState(() {
      _selected = opt;
      _isCorrect = ok;
    });
    if (ok) {
      PocketGameSfx.instance.playSnapCorrect();
      _flame.flashClueFound();
    } else {
      PocketGameSfx.instance.playErrorBuzz();
    }
  }

  Future<void> _nextOrFinish() async {
    if (_idx + 1 < _items.length) {
      setState(() {
        _idx++;
        _selected = null;
        _isCorrect = false;
      });
      return;
    }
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
                const Text('🕵️🏆', style: TextStyle(fontSize: 42)),
                const SizedBox(height: 8),
                Text(
                  'CASE SOLVED!',
                  style: GoogleFonts.outfit(
                    color: theme.accent,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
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
    final item = _items[_idx];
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
            title: Text(
              '🕵️ Detective Mode • D${widget.day}',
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
                stepName: 'PSC Detective',
                userId: widget.userId,
                onSkipped: () => widget.onStepFinished?.call(widget.stepIndex),
              ),
            ],
          ),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(14),
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(16),
                  child: SizedBox(
                    height: 110,
                    child: GameWidget(game: _flame),
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: theme.cardBg,
                    borderRadius: BorderRadius.circular(16),
                    border:
                        Border.all(color: theme.accent.withValues(alpha: 0.5)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CLUE ${_idx + 1} / ${_items.length} • ${item.title}',
                        style: GoogleFonts.outfit(
                            color: theme.accent,
                            fontSize: 12,
                            fontWeight: FontWeight.w800),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        item.factMl,
                        style: GoogleFonts.inter(
                            color: Colors.white70, fontSize: 12.5, height: 1.4),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        item.prompt,
                        style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 15.5,
                            fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                for (final opt in item.options)
                  InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => _pick(opt, item),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 13),
                      decoration: BoxDecoration(
                        color: _selected == opt
                            ? (_isCorrect
                                ? const Color(0xFF064E3B)
                                : const Color(0xFF4C0519))
                            : theme.cardBg,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: _selected == opt
                              ? (_isCorrect
                                  ? const Color(0xFF10B981)
                                  : const Color(0xFFEF4444))
                              : Colors.white24,
                        ),
                      ),
                      child: Text(
                        opt,
                        style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                if (_isCorrect)
                  SizedBox(
                    height: 46,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.accent,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: _nextOrFinish,
                      child: Text(
                        _idx + 1 < _items.length
                            ? 'NEXT CLUE ➔'
                            : 'SOLVE CASE ✓',
                        style: GoogleFonts.outfit(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ),
                const SizedBox(height: 10),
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
  }
}
