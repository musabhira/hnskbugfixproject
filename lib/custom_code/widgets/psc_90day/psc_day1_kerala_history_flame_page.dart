import 'dart:math' as math;
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_sfx.dart';
import 'psc_day1_kerala_history_data.dart';
import 'psc_theme_service.dart';

class _FlameSpark {
  double x;
  double y;
  double vx;
  double vy;
  double life;
  final Color color;

  _FlameSpark({
    required this.x,
    required this.y,
    required this.vx,
    required this.vy,
    required this.life,
    required this.color,
  });
}

class _KeralaHistoryFlameWorld extends FlameGame with TapCallbacks {
  final int totalNodes;
  final ValueChanged<int> onNodeSelected;
  int activeNode = 0;
  Set<int> visitedNodes = {0};

  bool battleMode = false;
  int streak = 0;
  double _time = 0.0;
  double _explorerX = 0.2;
  double _targetX = 0.2;
  double _pulse = 0.0;
  double _boltProgress = -1.0;
  double _shieldHit = 0.0;
  double _missFlash = 0.0;
  final List<_FlameSpark> _sparks = [];
  final math.Random _rng = math.Random();

  _KeralaHistoryFlameWorld({
    required this.totalNodes,
    required this.onNodeSelected,
  }) {
    _explorerX = _nodeFractionX(0);
    _targetX = _explorerX;
  }

  double _nodeFractionX(int index) {
    if (totalNodes <= 1) return 0.5;
    return 0.18 + (index / (totalNodes - 1)) * 0.64;
  }

  void focusNode(int index, Set<int> visited) {
    battleMode = false;
    activeNode = index.clamp(0, totalNodes - 1);
    visitedNodes = Set<int>.from(visited);
    _targetX = _nodeFractionX(activeNode);
    _pulse = 1.0;
  }

  void enterBattleMode() {
    battleMode = true;
    _targetX = 0.22;
    _pulse = 1.0;
  }

  void fireCorrectBolt(int newStreak) {
    streak = newStreak;
    _boltProgress = 0.0;
  }

  void triggerMissShake() {
    streak = 0;
    _missFlash = 1.0;
    _spawnSparks(size.x * 0.22, size.y * 0.64, const Color(0xFFEF4444), 14);
  }

  void _spawnSparks(double x, double y, Color color, int count) {
    for (int i = 0; i < count; i++) {
      final angle = _rng.nextDouble() * math.pi * 2;
      final speed = 45 + _rng.nextDouble() * 110;
      _sparks.add(_FlameSpark(
        x: x,
        y: y,
        vx: math.cos(angle) * speed,
        vy: math.sin(angle) * speed,
        life: 0.7 + _rng.nextDouble() * 0.4,
        color: color,
      ));
    }
  }

  @override
  Color backgroundColor() => const Color(0xFF061B16);

  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);
    if (battleMode) return;
    final w = size.x;
    final h = size.y;
    if (w <= 0 || h <= 0) return;

    final tap = event.localPosition;
    for (int i = 0; i < totalNodes; i++) {
      final nx = w * _nodeFractionX(i);
      final ny = h * (0.52 + math.sin(i * 1.4) * 0.08);
      final dist =
          math.sqrt(math.pow(tap.x - nx, 2) + math.pow(tap.y - ny, 2));
      if (dist <= 34) {
        HapticFeedback.selectionClick();
        onNodeSelected(i);
        return;
      }
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    _time += dt;
    _explorerX += (_targetX - _explorerX) * (dt * 6.5).clamp(0.0, 1.0);
    if (_pulse > 0) _pulse = math.max(0.0, _pulse - dt * 1.8);
    if (_shieldHit > 0) _shieldHit = math.max(0.0, _shieldHit - dt * 2.2);
    if (_missFlash > 0) _missFlash = math.max(0.0, _missFlash - dt * 2.4);

    if (_boltProgress >= 0) {
      _boltProgress += dt * 3.4;
      if (_boltProgress >= 1.0) {
        _boltProgress = -1.0;
        _shieldHit = 1.0;
        _spawnSparks(size.x * 0.78, size.y * 0.48, const Color(0xFFFBBF24), 22);
        _spawnSparks(size.x * 0.78, size.y * 0.48, const Color(0xFF10B981), 12);
      }
    }

    for (final s in _sparks) {
      s.x += s.vx * dt;
      s.y += s.vy * dt;
      s.vy += 120 * dt;
      s.life -= dt;
    }
    _sparks.removeWhere((s) => s.life <= 0);
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final w = size.x;
    final h = size.y;
    if (w <= 0 || h <= 0) return;

    // 1. Kerala twilight sky gradient
    final skyPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: battleMode
            ? const [Color(0xFF12102E), Color(0xFF1E293B), Color(0xFF0A241E)]
            : const [Color(0xFF09231E), Color(0xFF0F3D31), Color(0xFF082721)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), skyPaint);

    // 2. Distant Western Ghats hills
    final hillPath = Path()..moveTo(0, h * 0.65);
    for (double x = 0; x <= w; x += 18) {
      final y = h * 0.44 + math.sin(x * 0.015) * 16 + math.cos(x * 0.032) * 8;
      hillPath.lineTo(x, y);
    }
    hillPath.lineTo(w, h);
    hillPath.lineTo(0, h);
    hillPath.close();
    canvas.drawPath(hillPath, Paint()..color = const Color(0xFF0B2F26));

    // 3. Backwater ripples
    canvas.drawRect(
      Rect.fromLTWH(0, h * 0.66, w, h * 0.34),
      Paint()..color = const Color(0xFF0D443A).withValues(alpha: 0.72),
    );
    final ripplePaint = Paint()
      ..color = const Color(0xFF34D399).withValues(alpha: 0.22)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    for (int row = 0; row < 3; row++) {
      final ry = h * (0.72 + row * 0.08);
      final path = Path()..moveTo(0, ry);
      for (double x = 0; x <= w; x += 20) {
        path.lineTo(x, ry + math.sin(x * 0.04 + _time * 2.4 + row) * 3.0);
      }
      canvas.drawPath(path, ripplePaint);
    }

    // 4. Coconut palms
    _drawPalmTree(canvas, Offset(w * 0.07, h * 0.68), 0.9, 1);
    _drawPalmTree(canvas, Offset(w * 0.93, h * 0.68), 0.85, -1);

    if (!battleMode) {
      // Story Trail + Glowing Scroll Checkpoints
      if (totalNodes > 1) {
        final trailPath = Path();
        for (int i = 0; i < totalNodes; i++) {
          final p = Offset(
            w * _nodeFractionX(i),
            h * (0.52 + math.sin(i * 1.4) * 0.08),
          );
          if (i == 0) {
            trailPath.moveTo(p.dx, p.dy);
          } else {
            trailPath.lineTo(p.dx, p.dy);
          }
        }
        canvas.drawPath(
          trailPath,
          Paint()
            ..color = const Color(0xFFFBBF24).withValues(alpha: 0.35)
            ..strokeWidth = 3.5
            ..style = PaintingStyle.stroke,
        );
      }

      for (int i = 0; i < totalNodes; i++) {
        final nx = w * _nodeFractionX(i);
        final ny = h * (0.52 + math.sin(i * 1.4) * 0.08);
        final isActive = i == activeNode;
        final isVisited = visitedNodes.contains(i);

        if (isActive) {
          final glowR = 24 + math.sin(_time * 4) * 4 + _pulse * 12;
          canvas.drawCircle(
            Offset(nx, ny),
            glowR,
            Paint()..color = const Color(0xFFFBBF24).withValues(alpha: 0.25),
          );
        }

        final nodeColor = isActive
            ? const Color(0xFFFBBF24)
            : isVisited
                ? const Color(0xFF10B981)
                : const Color(0xFF475569);

        canvas.drawCircle(
            Offset(nx, ny), isActive ? 17 : 14, Paint()..color = const Color(0xFF061B16));
        canvas.drawCircle(
          Offset(nx, ny),
          isActive ? 17 : 14,
          Paint()
            ..color = nodeColor
            ..style = PaintingStyle.stroke
            ..strokeWidth = 3,
        );
        canvas.drawCircle(
            Offset(nx, ny), isActive ? 9 : 6, Paint()..color = nodeColor);
      }
    } else {
      // MCQ Battle Mode: Floating Golden PSC Shield Target on the Right
      final tx = w * 0.78 + math.sin(_shieldHit * 24) * 6;
      final ty = h * 0.48 + math.sin(_time * 2.5) * 4;

      canvas.drawCircle(
        Offset(tx, ty),
        34 + _shieldHit * 14,
        Paint()
          ..color = (_shieldHit > 0
                  ? const Color(0xFF10B981)
                  : const Color(0xFFFBBF24))
              .withValues(alpha: 0.22),
      );
      canvas.drawCircle(
        Offset(tx, ty),
        22,
        Paint()..color = const Color(0xFF0F172A),
      );
      canvas.drawCircle(
        Offset(tx, ty),
        22,
        Paint()
          ..color = _shieldHit > 0
              ? const Color(0xFF10B981)
              : const Color(0xFFFBBF24)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3.5,
      );
      canvas.drawCircle(
        Offset(tx, ty),
        10,
        Paint()..color = const Color(0xFFF59E0B),
      );

      // Flying Golden Bolt from Explorer to Target
      if (_boltProgress >= 0) {
        final sx = w * _explorerX + 16;
        final sy = h * 0.66;
        final bx = sx + (tx - sx) * _boltProgress;
        final by = sy + (ty - sy) * _boltProgress - math.sin(_boltProgress * math.pi) * 28;
        canvas.drawCircle(
          Offset(bx, by),
          9,
          Paint()..color = const Color(0xFFFDE047),
        );
        canvas.drawCircle(
          Offset(bx, by),
          15,
          Paint()..color = const Color(0xFFF59E0B).withValues(alpha: 0.35),
        );
      }
    }

    // 5. Explorer Kettuvallam Boat
    final shakeX = _missFlash > 0 ? math.sin(_missFlash * 32) * 5 : 0.0;
    final ex = w * _explorerX + shakeX;
    final ey = h * 0.72 + math.sin(_time * 3.0) * 3.5;

    final boat = Path()
      ..moveTo(ex - 22, ey)
      ..quadraticBezierTo(ex, ey + 14, ex + 22, ey)
      ..lineTo(ex + 16, ey - 5)
      ..lineTo(ex - 16, ey - 5)
      ..close();
    canvas.drawPath(boat, Paint()..color = const Color(0xFFD97706));

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(ex, ey - 9), width: 20, height: 10),
        const Radius.circular(6),
      ),
      Paint()..color = const Color(0xFFFDE68A),
    );

    final flameColor =
        _missFlash > 0 ? const Color(0xFFEF4444) : const Color(0xFFFBBF24);
    canvas.drawCircle(
      Offset(ex + 15, ey - 8),
      5 + math.sin(_time * 8) * 1.5,
      Paint()..color = flameColor.withValues(alpha: 0.9),
    );

    // 6. Render Sparks
    for (final s in _sparks) {
      canvas.drawCircle(
        Offset(s.x, s.y),
        3.5 * s.life.clamp(0.2, 1.0),
        Paint()..color = s.color.withValues(alpha: s.life.clamp(0.0, 1.0)),
      );
    }
  }

  void _drawPalmTree(Canvas canvas, Offset base, double scale, int dir) {
    final sway = math.sin(_time * 1.6 + base.dx) * 4.0;
    final top = Offset(base.dx + dir * 12 * scale + sway, base.dy - 68 * scale);
    final trunk = Path()
      ..moveTo(base.dx, base.dy)
      ..quadraticBezierTo(
          base.dx + dir * 6 * scale, base.dy - 36 * scale, top.dx, top.dy);
    canvas.drawPath(
      trunk,
      Paint()
        ..color = const Color(0xFF041410)
        ..strokeWidth = 5 * scale
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round,
    );

    final leafPaint = Paint()
      ..color = const Color(0xFF064E3B)
      ..strokeWidth = 3 * scale
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    for (int i = -2; i <= 2; i++) {
      final angle = -math.pi / 2 + i * 0.45;
      canvas.drawLine(
        top,
        Offset(
          top.dx + math.cos(angle) * 26 * scale,
          top.dy + math.sin(angle) * 18 * scale + 8 * scale,
        ),
        leafPaint,
      );
    }
  }
}

class PscDay1KeralaHistoryFlamePage extends StatefulWidget {
  final int chapterIndex;
  final String? userId;
  final ValueChanged<bool> onStepFinished;

  const PscDay1KeralaHistoryFlamePage({
    super.key,
    required this.chapterIndex,
    this.userId,
    required this.onStepFinished,
  });

  static Future<void> show(
    BuildContext context, {
    required int chapterIndex,
    String? userId,
    required ValueChanged<bool> onStepFinished,
  }) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PscDay1KeralaHistoryFlamePage(
          chapterIndex: chapterIndex,
          userId: userId,
          onStepFinished: onStepFinished,
        ),
      ),
    );
  }

  @override
  State<PscDay1KeralaHistoryFlamePage> createState() =>
      _PscDay1KeralaHistoryFlamePageState();
}

class _PscDay1KeralaHistoryFlamePageState
    extends State<PscDay1KeralaHistoryFlamePage> {
  late final KeralaHistoryChapterData _chapter;
  late final _KeralaHistoryFlameWorld _flameWorld;

  int _scrollIndex = 0;
  final Set<int> _visitedScrolls = {0};

  bool _inQuizMode = false;
  int _quizIndex = 0;
  int? _selectedOption;
  bool _answeredCurrent = false;
  int _streak = 0;
  int _xpScore = 0;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _chapter = PscDay1KeralaHistoryData.getChapter(widget.chapterIndex);
    _flameWorld = _KeralaHistoryFlameWorld(
      totalNodes: _chapter.scrolls.length,
      onNodeSelected: _selectScroll,
    );
  }

  void _selectScroll(int idx) {
    if (!mounted) return;
    setState(() {
      _inQuizMode = false;
      _scrollIndex = idx.clamp(0, _chapter.scrolls.length - 1);
      _visitedScrolls.add(_scrollIndex);
      _flameWorld.focusNode(_scrollIndex, _visitedScrolls);
    });
  }

  void _startQuiz() {
    HapticFeedback.mediumImpact();
    setState(() {
      _inQuizMode = true;
      _quizIndex = 0;
      _selectedOption = null;
      _answeredCurrent = false;
      _flameWorld.enterBattleMode();
    });
  }

  Future<void> _handleOptionTap(int optionIndex) async {
    if (_answeredCurrent || _isSaving) return;
    final q = _chapter.quiz[_quizIndex];
    final isCorrect = optionIndex == q.correctIndex;

    setState(() {
      _selectedOption = optionIndex;
      _answeredCurrent = true;
      if (isCorrect) {
        _streak++;
        _xpScore += 25 + (_streak > 1 ? _streak * 5 : 0);
      } else {
        _streak = 0;
      }
    });

    if (isCorrect) {
      HapticFeedback.lightImpact();
      PocketGameSfx.instance.playSnapCorrect();
      _flameWorld.fireCorrectBolt(_streak);
    } else {
      HapticFeedback.heavyImpact();
      PocketGameSfx.instance.playErrorBuzz();
      _flameWorld.triggerMissShake();
    }
  }

  Future<void> _nextQuizOrComplete() async {
    if (_quizIndex + 1 < _chapter.quiz.length) {
      setState(() {
        _quizIndex++;
        _selectedOption = null;
        _answeredCurrent = false;
      });
      return;
    }
    await _completeChapter();
  }

  Future<void> _completeChapter() async {
    if (_isSaving) return;
    setState(() => _isSaving = true);

    final uid = widget.userId ?? Supabase.instance.client.auth.currentUser?.id;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(
        'pocket_psc_day_guest_1_step_${widget.chapterIndex}_done', true);
    await prefs.setBool(
        'pocket_psc_day_guest_1_step_${widget.chapterIndex}_completed', true);
    if (uid != null && uid.isNotEmpty) {
      await prefs.setBool(
          'pocket_psc_day_${uid}_1_step_${widget.chapterIndex}_done', true);
      await prefs.setBool(
          'pocket_psc_day_${uid}_1_step_${widget.chapterIndex}_completed',
          true);
    }

    if (mounted) {
      widget.onStepFinished(true);
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<PscThemePalette>(
      valueListenable: PscThemeService.activeThemeNotifier,
      builder: (context, theme, __) {
        return ValueListenableBuilder<bool>(
          valueListenable: PscThemeService.isMalayalamNotifier,
          builder: (context, isMl, __) {
            final bg = theme.bg;
            final cardBg = theme.cardBg;
            const textPrimary = Colors.white;
            const textSecondary = Colors.white70;
            final accent = theme.accent;

            return Scaffold(
              backgroundColor: bg,
              appBar: AppBar(
                backgroundColor: cardBg,
                foregroundColor: Colors.white,
                elevation: 0,
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isMl
                          ? 'Day 1 • ചാപ്റ്റർ ${widget.chapterIndex}'
                          : 'Day 1 • Chapter ${widget.chapterIndex}',
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFFFDE68A),
                      ),
                    ),
                    Text(
                      isMl ? _chapter.titleMl : _chapter.titleEn,
                      style: GoogleFonts.notoSansMalayalam(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
                actions: [
                  const Padding(
                    padding: EdgeInsets.only(right: 6),
                    child: Center(child: PscLanguageTogglePill()),
                  ),
                  IconButton(
                    tooltip: isMl ? 'ചാപ്റ്റർ സ്കിപ്പ് ചെയ്യുക' : 'Skip Chapter',
                    icon: const Icon(Icons.fast_forward_rounded, size: 20),
                    onPressed: _completeChapter,
                  ),
                ],
              ),
              body: Column(
                children: [
                  // Flame Interactive Kerala History World + Battle Arena
                  SizedBox(
                    height: 195,
                    width: double.infinity,
                    child: Stack(
                      children: [
                        GameWidget(game: _flameWorld),
                        Positioned(
                          left: 12,
                          top: 10,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.6),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xFFFBBF24)
                                    .withValues(alpha: 0.55),
                              ),
                            ),
                            child: Text(
                              _inQuizMode
                                  ? (isMl
                                      ? '⚔️ MCQ Flame Battle • 🔥 $_streak • ⚡ $_xpScore XP'
                                      : '⚔️ MCQ Flame Battle • 🔥 $_streak • ⚡ $_xpScore XP')
                                  : (isMl
                                      ? '⛵ സ്ക്രോളിൽ ടാപ്പ് ചെയ്ത് വായിക്കൂ (${_visitedScrolls.length}/${_chapter.scrolls.length})'
                                      : '⛵ Tap glowing scrolls (${_visitedScrolls.length}/${_chapter.scrolls.length})'),
                              style: GoogleFonts.notoSansMalayalam(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        // Quick toggle between History Reader & MCQ Game
                        Positioned(
                          right: 12,
                          top: 8,
                          child: GestureDetector(
                            onTap: _inQuizMode
                                ? () => _selectScroll(_scrollIndex)
                                : _startQuiz,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: _inQuizMode
                                    ? const Color(0xFF0F766E)
                                    : const Color(0xFFD97706),
                                borderRadius: BorderRadius.circular(20),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withValues(alpha: 0.35),
                                    blurRadius: 6,
                                  ),
                                ],
                              ),
                              child: Text(
                                _inQuizMode
                                    ? (isMl ? '📖 ചരിത്രം' : '📖 Story')
                                    : (isMl
                                        ? '🎯 MCQ (${_chapter.quiz.length})'
                                        : '🎯 MCQ (${_chapter.quiz.length})'),
                                style: GoogleFonts.notoSansMalayalam(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Story Reader or Flame MCQ Battle
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                      child: _inQuizMode
                          ? _buildQuizCard(
                              isMl: isMl,
                              cardBg: cardBg,
                              textPrimary: textPrimary,
                              textSecondary: textSecondary,
                              accent: accent,
                            )
                          : _buildStoryReader(
                              isMl: isMl,
                              cardBg: cardBg,
                              textPrimary: textPrimary,
                              textSecondary: textSecondary,
                              accent: accent,
                            ),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildImageBanner(String? url, String badgeText, Color accent) {
    if (url == null || url.isEmpty) return const SizedBox.shrink();
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Stack(
        children: [
          Image.network(
            url,
            height: 165,
            width: double.infinity,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;
              return Container(
                height: 165,
                color: Colors.white.withValues(alpha: 0.06),
                child: const Center(
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
              );
            },
            errorBuilder: (context, error, stack) {
              return Container(
                height: 90,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      accent.withValues(alpha: 0.25),
                      const Color(0xFF064E3B),
                    ],
                  ),
                ),
                child: Center(
                  child: Text(
                    badgeText,
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              );
            },
          ),
          Positioned(
            left: 10,
            bottom: 10,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.68),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                badgeText,
                style: GoogleFonts.poppins(
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFFFDE68A),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoryReader({
    required bool isMl,
    required Color cardBg,
    required Color textPrimary,
    required Color textSecondary,
    required Color accent,
  }) {
    final scroll = _chapter.scrolls[_scrollIndex];
    final hasNext = _scrollIndex + 1 < _chapter.scrolls.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: List.generate(_chapter.scrolls.length, (i) {
            final selected = i == _scrollIndex;
            final visited = _visitedScrolls.contains(i);
            return InkWell(
              onTap: () => _selectScroll(i),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: selected
                      ? accent
                      : visited
                          ? const Color(0xFF10B981).withValues(alpha: 0.16)
                          : cardBg,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: selected
                        ? accent
                        : visited
                            ? const Color(0xFF10B981)
                            : textSecondary.withValues(alpha: 0.3),
                  ),
                ),
                child: Text(
                  '${_chapter.scrolls[i].badge}${visited && !selected ? ' ✓' : ''}',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: selected ? Colors.black : textPrimary,
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 14),

        // Detailed History Card with Historical Image
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: accent.withValues(alpha: 0.35)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildImageBanner(
                scroll.imageUrl ?? _chapter.coverImageUrl,
                scroll.eraYear,
                accent,
              ),
              const SizedBox(height: 12),
              Text(
                isMl ? scroll.titleMl : scroll.titleEn,
                style: GoogleFonts.notoSansMalayalam(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                isMl ? scroll.storyMl : scroll.storyEn,
                style: GoogleFonts.notoSansMalayalam(
                  fontSize: 14.5,
                  height: 1.65,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: const Color(0xFF10B981).withValues(alpha: 0.4),
                  ),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('💡 ', style: TextStyle(fontSize: 16)),
                    Expanded(
                      child: Text(
                        scroll.pscTipMl,
                        style: GoogleFonts.notoSansMalayalam(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          height: 1.5,
                          color: textPrimary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        Row(
          children: [
            if (_scrollIndex > 0)
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _selectScroll(_scrollIndex - 1),
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: Text(isMl ? 'മുൻപത്തേത്' : 'Prev'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white30),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ),
            if (_scrollIndex > 0) const SizedBox(width: 10),
            Expanded(
              flex: 2,
              child: ElevatedButton.icon(
                onPressed: hasNext
                    ? () => _selectScroll(_scrollIndex + 1)
                    : _startQuiz,
                icon: Icon(
                  hasNext ? Icons.arrow_forward_rounded : Icons.bolt_rounded,
                ),
                label: Text(
                  hasNext
                      ? (isMl ? 'അടുത്ത ചരിത്രം വായിക്കൂ' : 'Next History Scroll')
                      : (isMl
                          ? 'MCQ Flame Battle തുടങ്ങാം ⚔️'
                          : 'Start MCQ Flame Battle ⚔️'),
                  style: GoogleFonts.notoSansMalayalam(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: hasNext ? accent : const Color(0xFF10B981),
                  foregroundColor: hasNext ? Colors.black : Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildQuizCard({
    required bool isMl,
    required Color cardBg,
    required Color textPrimary,
    required Color textSecondary,
    required Color accent,
  }) {
    final q = _chapter.quiz[_quizIndex];
    final isCorrect = _selectedOption == q.correctIndex;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(18),
        border:
            Border.all(color: const Color(0xFF10B981).withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (_chapter.coverImageUrl != null) ...[
            _buildImageBanner(
              _chapter.coverImageUrl,
              isMl
                  ? 'ചോദ്യം ${_quizIndex + 1}/${_chapter.quiz.length} • 🔥 Streak $_streak'
                  : 'Q ${_quizIndex + 1}/${_chapter.quiz.length} • 🔥 Streak $_streak',
              accent,
            ),
            const SizedBox(height: 12),
          ],
          Text(
            isMl ? q.questionMl : q.questionEn,
            style: GoogleFonts.notoSansMalayalam(
              fontSize: 16.5,
              fontWeight: FontWeight.w800,
              color: textPrimary,
            ),
          ),
          const SizedBox(height: 14),
          ...List.generate(q.options.length, (idx) {
            final isPicked = _selectedOption == idx;
            final isAnswer = idx == q.correctIndex;
            Color borderColor = textSecondary.withValues(alpha: 0.3);
            Color fillColor = Colors.transparent;
            if (_answeredCurrent) {
              if (isAnswer) {
                borderColor = const Color(0xFF10B981);
                fillColor = const Color(0xFF10B981).withValues(alpha: 0.18);
              } else if (isPicked) {
                borderColor = const Color(0xFFEF4444);
                fillColor = const Color(0xFFEF4444).withValues(alpha: 0.18);
              }
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                onTap: () => _handleOptionTap(idx),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: fillColor,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: borderColor, width: 1.5),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 26,
                        height: 26,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: borderColor.withValues(alpha: 0.25),
                          shape: BoxShape.circle,
                        ),
                        child: Text(
                          String.fromCharCode(65 + idx),
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          q.options[idx],
                          style: GoogleFonts.notoSansMalayalam(
                            fontSize: 14.5,
                            fontWeight: FontWeight.w700,
                            color: textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
          if (_answeredCurrent) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: (isCorrect
                        ? const Color(0xFF10B981)
                        : const Color(0xFFF59E0B))
                    .withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                '${isCorrect ? "✅ ശരിയുത്തരം! " : "ℹ️ ശ്രദ്ധിക്കുക: "}${q.explanationMl}',
                style: GoogleFonts.notoSansMalayalam(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: textPrimary,
                ),
              ),
            ),
            const SizedBox(height: 14),
            ElevatedButton(
              onPressed: _isSaving ? null : _nextQuizOrComplete,
              style: ElevatedButton.styleFrom(
                backgroundColor: accent,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                _quizIndex + 1 < _chapter.quiz.length
                    ? (isMl ? 'അടുത്ത ചോദ്യം ➔' : 'Next Question ➔')
                    : (isMl
                        ? 'ചാപ്റ്റർ പൂർത്തിയാക്കൂ ✅'
                        : 'Complete Chapter ✅'),
                style: GoogleFonts.notoSansMalayalam(
                  fontWeight: FontWeight.w900,
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
