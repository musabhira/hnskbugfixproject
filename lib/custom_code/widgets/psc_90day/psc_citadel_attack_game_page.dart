import 'dart:math' as math;
import 'package:flame/components.dart';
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

class _PscBattleFlameGame extends FlameGame {
  final Color accentColor;
  final Color secondaryColor;
  double bossHpRatio = 1.0;
  double _fireProgress = -1.0;
  double _pulse = 0.0;

  _PscBattleFlameGame({
    required this.accentColor,
    required this.secondaryColor,
  });

  void triggerFireball(double newHpRatio) {
    bossHpRatio = newHpRatio.clamp(0.0, 1.0);
    _fireProgress = 0.0;
  }

  @override
  Color backgroundColor() => const Color(0xFF0A0E1A);

  @override
  void update(double dt) {
    super.update(dt);
    _pulse += dt * 3.0;
    if (_fireProgress >= 0.0) {
      _fireProgress += dt * 2.4;
      if (_fireProgress >= 1.0) {
        _fireProgress = -1.0;
      }
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final w = size.x;
    final h = size.y;

    // Ground platform
    final groundPaint = Paint()..color = const Color(0xFF1E293B);
    canvas.drawRect(Rect.fromLTWH(0, h * 0.76, w, h * 0.24), groundPaint);

    // Hero Warrior (Left)
    final heroBob = math.sin(_pulse) * 3.0;
    final heroCenter = Offset(w * 0.2, h * 0.56 + heroBob);
    canvas.drawCircle(
      heroCenter,
      24,
      Paint()..color = secondaryColor.withValues(alpha: 0.25),
    );
    canvas.drawCircle(heroCenter, 16, Paint()..color = secondaryColor);

    // Citadel Boss (Right)
    final bossShake = (_fireProgress > 0.7) ? math.sin(_pulse * 10) * 5.0 : 0.0;
    final bossRect = Rect.fromCenter(
      center: Offset(w * 0.78 + bossShake, h * 0.50),
      width: 56,
      height: 68,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(bossRect, const Radius.circular(10)),
      Paint()..color = accentColor.withValues(alpha: 0.85),
    );

    // Boss HP Bar
    final hpBg = Rect.fromLTWH(w * 0.62, h * 0.14, w * 0.32, 10);
    canvas.drawRRect(
      RRect.fromRectAndRadius(hpBg, const Radius.circular(5)),
      Paint()..color = Colors.white24,
    );
    final hpFg = Rect.fromLTWH(w * 0.62, h * 0.14, w * 0.32 * bossHpRatio, 10);
    canvas.drawRRect(
      RRect.fromRectAndRadius(hpFg, const Radius.circular(5)),
      Paint()..color = const Color(0xFFEF4444),
    );

    // Fireball Projectile
    if (_fireProgress >= 0.0) {
      final fx = w * 0.24 + (w * 0.52 * _fireProgress);
      final fy = h * 0.54 - math.sin(_fireProgress * math.pi) * 24;
      canvas.drawCircle(
        Offset(fx, fy),
        12,
        Paint()..color = const Color(0xFFFFB703),
      );
      canvas.drawCircle(
        Offset(fx, fy),
        6,
        Paint()..color = Colors.white,
      );
    }
  }
}

/// ⚔️ Step 19: Flame-Powered Kerala PSC Citadel Boss Attack!
class PscCitadelAttackGamePage extends StatefulWidget {
  final int day;
  final String? userId;
  final Function(int)? onStepFinished;

  const PscCitadelAttackGamePage({
    super.key,
    required this.day,
    this.userId,
    this.onStepFinished,
  });

  static Future<void> show(
    BuildContext context, {
    required int day,
    String? userId,
    Function(int)? onStepFinished,
  }) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PscCitadelAttackGamePage(
          day: day,
          userId: userId,
          onStepFinished: onStepFinished,
        ),
      ),
    );
  }

  @override
  State<PscCitadelAttackGamePage> createState() =>
      _PscCitadelAttackGamePageState();
}

class _PscCitadelAttackGamePageState extends State<PscCitadelAttackGamePage> {
  late final List<PscFactItem> _questions;
  late final _PscBattleFlameGame _flameGame;
  int _qIndex = 0;
  int _bossHp = 3;
  String? _feedback;

  @override
  void initState() {
    super.initState();
    PocketAdPreloadManager.instance
        .preloadForPlacement(PocketAdPlacement.review);
    _questions =
        Psc90DayCurriculumData.getItemsForStep(widget.day, PscStepMode.citadelAttack);
    _bossHp = _questions.length;
    final theme = PscThemeService.current;
    _flameGame = _PscBattleFlameGame(
      accentColor: theme.accent,
      secondaryColor: theme.secondary,
    );
  }

  void _onStrike(String option, PscFactItem q) {
    HapticFeedback.mediumImpact();
    if (option == q.answer) {
      PocketGameSfx.instance.playSnapCorrect();
      final nextHp = (_bossHp - 1).clamp(0, _questions.length);
      _flameGame.triggerFireball(nextHp / _questions.length);
      setState(() {
        _bossHp = nextHp;
        _feedback = '🔥 Direct Hit! ${q.tipMl}';
      });
      Future.delayed(const Duration(milliseconds: 700), () {
        if (!mounted) return;
        if (_qIndex + 1 < _questions.length) {
          setState(() {
            _qIndex++;
            _feedback = null;
          });
        } else {
          _onBossDefeated();
        }
      });
    } else {
      PocketGameSfx.instance.playErrorBuzz();
      setState(() => _feedback = '🛡️ Shield Blocked! Try another strike.');
    }
  }

  Future<void> _onBossDefeated() async {
    final uid = widget.userId ?? SupaFlow.client.auth.currentUser?.id;
    final prefs = await SharedPreferences.getInstance();
    if (uid != null && uid.isNotEmpty) {
      await prefs.setBool('pocket_psc_day_${uid}_${widget.day}_step_19_done', true);
    }
    await prefs.setBool('pocket_psc_day_guest_${widget.day}_step_19_done', true);
    widget.onStepFinished?.call(19);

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
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: theme.accent, width: 2),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('⚔️🏆', style: TextStyle(fontSize: 42)),
                const SizedBox(height: 8),
                Text(
                  'PSC CITADEL CONQUERED!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    color: theme.accent,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '+50 PSC Rank Points Earned on Day ${widget.day}!',
                  textAlign: TextAlign.center,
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
    final q = _questions[_qIndex];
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
              '⚔️ PSC Citadel Attack • Day ${widget.day}',
              style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold),
            ),
            actions: [
              const PscThemeSelectorPill(),
              PocketStepSkipHelper.buildSkipAppBarAction(
                context: context,
                day: widget.day,
                stepIndex: 19,
                stepName: 'PSC Citadel Attack',
                userId: widget.userId,
                onSkipped: () => widget.onStepFinished?.call(19),
              ),
            ],
          ),
          body: SafeArea(
            child: ListView(
              padding: const EdgeInsets.all(14),
              children: [
                // Live Flame Game Arena
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: SizedBox(
                    height: 170,
                    child: GameWidget(game: _flameGame),
                  ),
                ),
                const SizedBox(height: 14),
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
                        'STRIKE ${_qIndex + 1} / ${_questions.length} • ${q.title}',
                        style: GoogleFonts.outfit(
                          color: theme.accent,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        q.prompt,
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                for (final opt in q.options) ...[
                  InkWell(
                    borderRadius: BorderRadius.circular(14),
                    onTap: () => _onStrike(opt, q),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 13),
                      decoration: BoxDecoration(
                        color: theme.cardBg,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                            color: theme.secondary.withValues(alpha: 0.45)),
                      ),
                      child: Row(
                        children: [
                          const Text('⚡', style: TextStyle(fontSize: 16)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              opt,
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                if (_feedback != null)
                  Container(
                    padding: const EdgeInsets.all(11),
                    decoration: BoxDecoration(
                      color: Colors.black26,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      _feedback!,
                      style: GoogleFonts.inter(
                          color: theme.accent, fontSize: 12.5),
                    ),
                  ),
                const SizedBox(height: 8),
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
