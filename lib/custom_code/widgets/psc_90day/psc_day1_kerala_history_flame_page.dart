import 'dart:async';
import 'dart:math' as math;
import 'package:flame/events.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_sfx.dart';
import 'psc_day1_game_modes_data.dart';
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

    final skyPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: battleMode
            ? const [Color(0xFF12102E), Color(0xFF1E293B), Color(0xFF0A241E)]
            : const [Color(0xFF09231E), Color(0xFF0F3D31), Color(0xFF082721)],
      ).createShader(Rect.fromLTWH(0, 0, w, h));
    canvas.drawRect(Rect.fromLTWH(0, 0, w, h), skyPaint);

    final hillPath = Path()..moveTo(0, h * 0.65);
    for (double x = 0; x <= w; x += 18) {
      final y = h * 0.44 + math.sin(x * 0.015) * 16 + math.cos(x * 0.032) * 8;
      hillPath.lineTo(x, y);
    }
    hillPath.lineTo(w, h);
    hillPath.lineTo(0, h);
    hillPath.close();
    canvas.drawPath(hillPath, Paint()..color = const Color(0xFF0B2F26));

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

    _drawPalmTree(canvas, Offset(w * 0.07, h * 0.68), 0.9, 1);
    _drawPalmTree(canvas, Offset(w * 0.93, h * 0.68), 0.85, -1);

    if (!battleMode) {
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

        canvas.drawCircle(Offset(nx, ny), isActive ? 17 : 14,
            Paint()..color = const Color(0xFF061B16));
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
          Offset(tx, ty), 22, Paint()..color = const Color(0xFF0F172A));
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
          Offset(tx, ty), 10, Paint()..color = const Color(0xFFF59E0B));

      if (_boltProgress >= 0) {
        final sx = w * _explorerX + 16;
        final sy = h * 0.66;
        final bx = sx + (tx - sx) * _boltProgress;
        final by = sy +
            (ty - sy) * _boltProgress -
            math.sin(_boltProgress * math.pi) * 28;
        canvas.drawCircle(
            Offset(bx, by), 9, Paint()..color = const Color(0xFFFDE047));
        canvas.drawCircle(
          Offset(bx, by),
          15,
          Paint()..color = const Color(0xFFF59E0B).withValues(alpha: 0.35),
        );
      }
    }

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

enum _Day1Phase { story, signatureGame, mcqBattle }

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
  late final PscDay1GameType _gameType;
  late final _KeralaHistoryFlameWorld _flameWorld;

  _Day1Phase _phase = _Day1Phase.story;
  int _scrollIndex = 0;
  final Set<int> _visitedScrolls = {0};

  // Signature Game States
  // 1) Map Pinning
  late final List<PscMapPinItem> _mapPins;
  int _mapTargetIdx = 0;
  String? _mapFeedback;

  // 2) Timeline Chronology
  late final List<PscTimelineEvent> _timelineShuffled;
  final List<PscTimelineEvent> _timelinePicked = [];
  bool _timelineDone = false;

  // 3) Statement Trap Fixer
  late final PscStatementTrapItem _trapItem;
  bool _trapWordFound = false;
  bool _trapFixed = false;

  // 4) RPG Boss Duel Timer
  late final PscRpgEncounter _rpgEncounter;
  Timer? _bossTimer;
  int _bossSecondsLeft = 60;

  // MCQ Battle State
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
    _gameType = PscDay1GameModesData.getGameType(widget.chapterIndex);
    _flameWorld = _KeralaHistoryFlameWorld(
      totalNodes: _chapter.scrolls.length,
      onNodeSelected: _selectScroll,
    );

    _mapPins = PscDay1GameModesData.getMapPins(widget.chapterIndex);
    _timelineShuffled =
        List.of(PscDay1GameModesData.getTimelineEvents(widget.chapterIndex))
          ..shuffle(math.Random(widget.chapterIndex * 17));
    _trapItem = PscDay1GameModesData.getStatementTrap(widget.chapterIndex);
    _rpgEncounter = PscDay1GameModesData.getRpgEncounter(widget.chapterIndex);
  }

  @override
  void dispose() {
    _bossTimer?.cancel();
    super.dispose();
  }

  void _selectScroll(int idx) {
    if (!mounted) return;
    _bossTimer?.cancel();
    setState(() {
      _phase = _Day1Phase.story;
      _scrollIndex = idx.clamp(0, _chapter.scrolls.length - 1);
      _visitedScrolls.add(_scrollIndex);
      _flameWorld.focusNode(_scrollIndex, _visitedScrolls);
    });
  }

  void _enterSignatureGame() {
    HapticFeedback.mediumImpact();
    _flameWorld.enterBattleMode();
    if (_gameType == PscDay1GameType.rpgBossDuel) {
      _startBossTimer();
    }
    setState(() => _phase = _Day1Phase.signatureGame);
  }

  void _startBossTimer() {
    _bossTimer?.cancel();
    _bossSecondsLeft = 60;
    _bossTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      if (_bossSecondsLeft > 0) {
        setState(() => _bossSecondsLeft--);
      } else {
        t.cancel();
      }
    });
  }

  void _enterMcqBattle() {
    HapticFeedback.mediumImpact();
    _flameWorld.enterBattleMode();
    if (_gameType == PscDay1GameType.rpgBossDuel && _bossTimer == null) {
      _startBossTimer();
    }
    setState(() {
      _phase = _Day1Phase.mcqBattle;
      _quizIndex = 0;
      _selectedOption = null;
      _answeredCurrent = false;
    });
  }

  Future<void> _recordMistake(String questionMl) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final list = prefs.getStringList('pocket_psc_day1_mistakes') ?? [];
      if (!list.contains(questionMl)) {
        list.add(questionMl);
        await prefs.setStringList('pocket_psc_day1_mistakes', list);
      }
    } catch (_) {}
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
      await _recordMistake(q.questionMl);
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
    _bossTimer?.cancel();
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
                    tooltip: isMl ? 'സ്കിപ്പ്' : 'Skip',
                    icon: const Icon(Icons.fast_forward_rounded, size: 20),
                    onPressed: _completeChapter,
                  ),
                ],
              ),
              body: Column(
                children: [
                  // Flame World + HUD
                  SizedBox(
                    height: 185,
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
                              color: Colors.black.withValues(alpha: 0.62),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xFFFBBF24)
                                    .withValues(alpha: 0.55),
                              ),
                            ),
                            child: Text(
                              _phase == _Day1Phase.story
                                  ? '⛵ ${isMl ? "ചരിത്ര യാത്ര" : "History"} • $_xpScore XP'
                                  : '🔥 $_streak • ⚡ $_xpScore XP${_gameType == PscDay1GameType.rpgBossDuel ? " • ⏱️ ${_bossSecondsLeft}s" : ""}',
                              style: GoogleFonts.notoSansMalayalam(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        // Phase Switcher Pills
                        Positioned(
                          right: 10,
                          top: 8,
                          child: Row(
                            children: [
                              _phaseChip('📖', _phase == _Day1Phase.story,
                                  () => _selectScroll(_scrollIndex)),
                              const SizedBox(width: 6),
                              _phaseChip(
                                  '🎮',
                                  _phase == _Day1Phase.signatureGame,
                                  _enterSignatureGame),
                              const SizedBox(width: 6),
                              _phaseChip('🎯', _phase == _Day1Phase.mcqBattle,
                                  _enterMcqBattle),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                      child: _phase == _Day1Phase.story
                          ? _buildStoryReader(isMl, cardBg, accent)
                          : _phase == _Day1Phase.signatureGame
                              ? _buildSignatureGame(isMl, cardBg, accent)
                              : _buildQuizCard(isMl, cardBg, accent),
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

  Widget _phaseChip(String icon, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
        decoration: BoxDecoration(
          color: active
              ? const Color(0xFFFBBF24)
              : Colors.black.withValues(alpha: 0.55),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: active ? Colors.white : Colors.white24,
          ),
        ),
        child: Text(icon, style: const TextStyle(fontSize: 13)),
      ),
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
            height: 155,
            width: double.infinity,
            fit: BoxFit.cover,
            loadingBuilder: (context, child, progress) {
              if (progress == null) return child;
              return Container(
                height: 155,
                color: Colors.white.withValues(alpha: 0.06),
                child: const Center(
                    child: CircularProgressIndicator(strokeWidth: 2)),
              );
            },
            errorBuilder: (_, __, ___) => Container(
              height: 80,
              color: accent.withValues(alpha: 0.2),
              alignment: Alignment.center,
              child: Text(badgeText,
                  style: GoogleFonts.poppins(color: Colors.white70)),
            ),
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

  Widget _buildStoryReader(bool isMl, Color cardBg, Color accent) {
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
                            : Colors.white24,
                  ),
                ),
                child: Text(
                  '${_chapter.scrolls[i].badge}${visited && !selected ? ' ✓' : ''}',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: selected ? Colors.black : Colors.white,
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 14),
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
                  scroll.imageUrl ?? _chapter.coverImageUrl, scroll.eraYear, accent),
              const SizedBox(height: 12),
              Text(
                isMl ? scroll.titleMl : scroll.titleEn,
                style: GoogleFonts.notoSansMalayalam(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                isMl ? scroll.storyMl : scroll.storyEn,
                style: GoogleFonts.notoSansMalayalam(
                  fontSize: 14.5,
                  height: 1.65,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: const Color(0xFF10B981).withValues(alpha: 0.4)),
                ),
                child: Text(
                  '💡 ${scroll.pscTipMl}',
                  style: GoogleFonts.notoSansMalayalam(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ElevatedButton.icon(
          onPressed: hasNext
              ? () => _selectScroll(_scrollIndex + 1)
              : _enterSignatureGame,
          icon: Icon(
              hasNext ? Icons.arrow_forward_rounded : Icons.sports_esports_rounded),
          label: Text(
            hasNext
                ? (isMl ? 'അടുത്ത സ്ക്രോൾ വായിക്കൂ' : 'Next Scroll')
                : '${PscDay1GameModesData.getModeBadgeMl(_gameType)} ➔',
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
      ],
    );
  }

  Widget _buildSignatureGame(bool isMl, Color cardBg, Color accent) {
    switch (_gameType) {
      case PscDay1GameType.mapPinning:
        return _buildMapPinningGame(cardBg, accent);
      case PscDay1GameType.timelineOrder:
        return _buildTimelineGame(cardBg, accent);
      case PscDay1GameType.statementTrap:
        return _buildStatementTrapGame(cardBg, accent);
      case PscDay1GameType.rpgBossDuel:
        return _buildRpgEncounterCard(cardBg, accent);
    }
  }

  Widget _buildMapPinningGame(Color cardBg, Color accent) {
    final target = _mapPins[_mapTargetIdx];
    final allDone = _mapTargetIdx >= _mapPins.length - 1 &&
        _mapFeedback == '✅ ശരിയാണ്!';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '🗺️ കേരള മാപ്പിൽ ശരിയായ ജില്ല പിൻ ചെയ്യൂ (${_mapTargetIdx + 1}/${_mapPins.length})',
            style: GoogleFonts.notoSansMalayalam(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              color: const Color(0xFFFDE68A),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            target.landmarkMl,
            style: GoogleFonts.notoSansMalayalam(
              fontSize: 17,
              fontWeight: FontWeight.w800,
              color: Colors.white,
            ),
          ),
          Text(
            target.hintMl,
            style: GoogleFonts.notoSansMalayalam(
              fontSize: 12.5,
              color: Colors.white70,
            ),
          ),
          const SizedBox(height: 12),
          // Interactive Kerala Map Canvas
          Container(
            height: 230,
            decoration: BoxDecoration(
              color: const Color(0xFF062620),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF10B981).withValues(alpha: 0.4)),
            ),
            child: LayoutBuilder(
              builder: (context, constraints) {
                return Stack(
                  children: [
                    CustomPaint(
                      size: Size(constraints.maxWidth, constraints.maxHeight),
                      painter: _KeralaMapOutlinePainter(),
                    ),
                    for (int i = 0; i < _mapPins.length; i++)
                      Positioned(
                        left: constraints.maxWidth * _mapPins[i].mapX - 42,
                        top: constraints.maxHeight * _mapPins[i].mapY - 18,
                        child: GestureDetector(
                          onTap: () {
                            if (i == _mapTargetIdx) {
                              PocketGameSfx.instance.playSnapCorrect();
                              _streak++;
                              _xpScore += 30;
                              _flameWorld.fireCorrectBolt(_streak);
                              setState(() => _mapFeedback = '✅ ശരിയാണ്!');
                              if (_mapTargetIdx + 1 < _mapPins.length) {
                                Future.delayed(const Duration(milliseconds: 650),
                                    () {
                                  if (!mounted) return;
                                  setState(() {
                                    _mapTargetIdx++;
                                    _mapFeedback = null;
                                  });
                                });
                              }
                            } else {
                              PocketGameSfx.instance.playErrorBuzz();
                              _flameWorld.triggerMissShake();
                              setState(
                                  () => _mapFeedback = '❌ തെറ്റി! വീണ്ടും ശ്രമിക്കൂ');
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: i < _mapTargetIdx
                                  ? const Color(0xFF10B981)
                                  : const Color(0xFF0F172A),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                  color: const Color(0xFFFBBF24), width: 1.5),
                            ),
                            child: Text(
                              '📍 ${_mapPins[i].districtMl}',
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
                );
              },
            ),
          ),
          if (_mapFeedback != null) ...[
            const SizedBox(height: 10),
            Text(
              _mapFeedback!,
              textAlign: TextAlign.center,
              style: GoogleFonts.notoSansMalayalam(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: _mapFeedback!.startsWith('✅')
                    ? const Color(0xFF34D399)
                    : const Color(0xFFF87171),
              ),
            ),
          ],
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: allDone ? _enterMcqBattle : _enterMcqBattle,
            style: ElevatedButton.styleFrom(
              backgroundColor: allDone ? const Color(0xFF10B981) : accent,
              foregroundColor: allDone ? Colors.white : Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            child: Text(
              allDone
                  ? 'മാപ്പ് പൂർത്തിയായി! MCQ യുദ്ധത്തിലേക്ക് ➔'
                  : 'MCQ യുദ്ധത്തിലേക്ക് പോകൂ ➔',
              style: GoogleFonts.notoSansMalayalam(fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimelineGame(Color cardBg, Color accent) {
    final sorted = List.of(_timelineShuffled)
      ..sort((a, b) => a.year.compareTo(b.year));

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '⏳ കാലഗണന ഗെയിം: പഴയതിൽ നിന്ന് പുതിയതിലേക്ക് ടാപ്പ് ചെയ്യൂ!',
            style: GoogleFonts.notoSansMalayalam(
              fontSize: 14,
              fontWeight: FontWeight.w800,
              color: const Color(0xFFFDE68A),
            ),
          ),
          const SizedBox(height: 12),
          for (final ev in _timelineShuffled)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                onTap: () {
                  if (_timelinePicked.contains(ev) || _timelineDone) return;
                  final expected = sorted[_timelinePicked.length];
                  if (ev.year == expected.year) {
                    PocketGameSfx.instance.playSnapCorrect();
                    _streak++;
                    _xpScore += 25;
                    _flameWorld.fireCorrectBolt(_streak);
                    setState(() {
                      _timelinePicked.add(ev);
                      if (_timelinePicked.length == sorted.length) {
                        _timelineDone = true;
                      }
                    });
                  } else {
                    PocketGameSfx.instance.playErrorBuzz();
                    _flameWorld.triggerMissShake();
                  }
                },
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: _timelinePicked.contains(ev)
                        ? const Color(0xFF10B981).withValues(alpha: 0.2)
                        : Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: _timelinePicked.contains(ev)
                          ? const Color(0xFF10B981)
                          : Colors.white24,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          ev.labelMl,
                          style: GoogleFonts.notoSansMalayalam(
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      if (_timelinePicked.contains(ev))
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: const Color(0xFF10B981),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${ev.year}',
                            style: GoogleFonts.poppins(
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              color: Colors.white,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          const SizedBox(height: 8),
          ElevatedButton(
            onPressed: _enterMcqBattle,
            style: ElevatedButton.styleFrom(
              backgroundColor: _timelineDone ? const Color(0xFF10B981) : accent,
              foregroundColor: _timelineDone ? Colors.white : Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            child: Text(
              _timelineDone
                  ? 'ടൈംലൈൻ ജയിച്ചു! MCQ യുദ്ധത്തിലേക്ക് ➔'
                  : 'MCQ യുദ്ധത്തിലേക്ക് പോകൂ ➔',
              style: GoogleFonts.notoSansMalayalam(fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatementTrapGame(Color cardBg, Color accent) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '🕵️ PSC പ്രസ്താവനയിലെ തെറ്റായ ഭാഗം കണ്ടെത്തി ടാപ്പ് ചെയ്യൂ:',
            style: GoogleFonts.notoSansMalayalam(
              fontSize: 13.5,
              fontWeight: FontWeight.w800,
              color: const Color(0xFFFDE68A),
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(_trapItem.segments.length, (i) {
              final isTrap = i == _trapItem.trapIndex;
              final revealed = _trapWordFound && isTrap;
              return GestureDetector(
                onTap: () {
                  if (_trapWordFound) return;
                  if (isTrap) {
                    PocketGameSfx.instance.playSnapCorrect();
                    setState(() => _trapWordFound = true);
                  } else {
                    PocketGameSfx.instance.playErrorBuzz();
                    _flameWorld.triggerMissShake();
                  }
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: revealed
                        ? (_trapFixed
                            ? const Color(0xFF10B981)
                            : const Color(0xFFEF4444))
                        : Colors.white.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: revealed ? Colors.white : Colors.white24,
                    ),
                  ),
                  child: Text(
                    revealed && _trapFixed
                        ? _trapItem.fixOptions[_trapItem.correctFixIndex]
                        : _trapItem.segments[i],
                    style: GoogleFonts.notoSansMalayalam(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                      decoration: revealed && !_trapFixed
                          ? TextDecoration.lineThrough
                          : null,
                    ),
                  ),
                ),
              );
            }),
          ),
          if (_trapWordFound && !_trapFixed) ...[
            const SizedBox(height: 16),
            Text(
              '✅ ശരി! ഇനി ശരിയായ ഉത്തരം തിരഞ്ഞെടുക്കൂ:',
              style: GoogleFonts.notoSansMalayalam(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF34D399),
              ),
            ),
            const SizedBox(height: 8),
            for (int i = 0; i < _trapItem.fixOptions.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: ElevatedButton(
                  onPressed: () {
                    if (i == _trapItem.correctFixIndex) {
                      PocketGameSfx.instance.playSnapCorrect();
                      _streak++;
                      _xpScore += 35;
                      _flameWorld.fireCorrectBolt(_streak);
                      setState(() => _trapFixed = true);
                    } else {
                      PocketGameSfx.instance.playErrorBuzz();
                      _flameWorld.triggerMissShake();
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white12,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text(_trapItem.fixOptions[i]),
                ),
              ),
          ],
          if (_trapFixed) ...[
            const SizedBox(height: 10),
            Text(
              '💡 ${_trapItem.explanationMl}',
              style: GoogleFonts.notoSansMalayalam(
                  fontSize: 13, color: Colors.white70),
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: _enterMcqBattle,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF10B981),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              child: Text(
                'MCQ യുദ്ധത്തിലേക്ക് പോകൂ ➔',
                style: GoogleFonts.notoSansMalayalam(fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildRpgEncounterCard(Color cardBg, Color accent) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: 0.5)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: accent.withValues(alpha: 0.2),
                child: Text(_rpgEncounter.heroEmoji,
                    style: const TextStyle(fontSize: 28)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  _rpgEncounter.heroNameMl,
                  style: GoogleFonts.notoSansMalayalam(
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFFFDE68A),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.black.withValues(alpha: 0.3),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white12),
            ),
            child: Text(
              _rpgEncounter.quoteMl,
              style: GoogleFonts.notoSansMalayalam(
                fontSize: 15,
                height: 1.55,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            _rpgEncounter.challengePromptMl,
            style: GoogleFonts.notoSansMalayalam(
                fontSize: 13, color: Colors.white70),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: _enterMcqBattle,
            icon: const Icon(Icons.bolt_rounded),
            label: Text(
              '60s ബോസ് യുദ്ധം തുടങ്ങാം ⚔️',
              style: GoogleFonts.notoSansMalayalam(
                  fontWeight: FontWeight.w900, fontSize: 15),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildQuizCard(bool isMl, Color cardBg, Color accent) {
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
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 14),
          ...List.generate(q.options.length, (idx) {
            final isPicked = _selectedOption == idx;
            final isAnswer = idx == q.correctIndex;
            Color borderColor = Colors.white24;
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
                            color: Colors.white,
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
                  color: Colors.white,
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

class _KeralaMapOutlinePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final kerala = Path()
      ..moveTo(w * 0.34, h * 0.08)
      ..lineTo(w * 0.50, h * 0.14)
      ..lineTo(w * 0.56, h * 0.28)
      ..lineTo(w * 0.68, h * 0.44)
      ..lineTo(w * 0.74, h * 0.62)
      ..lineTo(w * 0.66, h * 0.80)
      ..lineTo(w * 0.62, h * 0.94)
      ..lineTo(w * 0.48, h * 0.86)
      ..lineTo(w * 0.42, h * 0.66)
      ..lineTo(w * 0.38, h * 0.46)
      ..lineTo(w * 0.30, h * 0.24)
      ..close();

    canvas.drawPath(
      kerala,
      Paint()..color = const Color(0xFF065F46).withValues(alpha: 0.65),
    );
    canvas.drawPath(
      kerala,
      Paint()
        ..color = const Color(0xFF34D399)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.2,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
