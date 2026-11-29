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

class _KeralaHistoryFlameWorld extends FlameGame with TapCallbacks {
  final int totalNodes;
  final ValueChanged<int> onNodeSelected;
  int activeNode = 0;
  Set<int> visitedNodes = {0};

  double _time = 0.0;
  double _explorerX = 0.2;
  double _targetX = 0.2;
  double _pulse = 0.0;
  bool _celebrating = false;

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
    activeNode = index.clamp(0, totalNodes - 1);
    visitedNodes = Set<int>.from(visited);
    _targetX = _nodeFractionX(activeNode);
    _pulse = 1.0;
  }

  void triggerCelebrate() {
    _celebrating = true;
    _pulse = 1.2;
  }

  @override
  Color backgroundColor() => const Color(0xFF061B16);

  @override
  void onTapDown(TapDownEvent event) {
    super.onTapDown(event);
    final w = size.x;
    final h = size.y;
    if (w <= 0 || h <= 0) return;

    final tap = event.localPosition;
    for (int i = 0; i < totalNodes; i++) {
      final nx = w * _nodeFractionX(i);
      final ny = h * (0.52 + math.sin(i * 1.4) * 0.08);
      final dist = math.sqrt(math.pow(tap.x - nx, 2) + math.pow(tap.y - ny, 2));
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
    _explorerX += (_targetX - _explorerX) * (dt * 6.0).clamp(0.0, 1.0);
    if (_pulse > 0) {
      _pulse = math.max(0.0, _pulse - dt * 1.8);
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final w = size.x;
    final h = size.y;
    if (w <= 0 || h <= 0) return;

    // 1. Kerala twilight sky gradient
    final skyPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFF09231E),
          Color(0xFF0F3D31),
          Color(0xFF082721),
        ],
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
    canvas.drawPath(
      hillPath,
      Paint()..color = const Color(0xFF0B2F26),
    );

    // 3. Backwater ripples
    final waterPaint = Paint()..color = const Color(0xFF0D443A).withValues(alpha: 0.7);
    canvas.drawRect(Rect.fromLTWH(0, h * 0.66, w, h * 0.34), waterPaint);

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

    // 4. Swaying coconut palm silhouettes on left & right
    _drawPalmTree(canvas, Offset(w * 0.07, h * 0.68), 0.9, 1);
    _drawPalmTree(canvas, Offset(w * 0.93, h * 0.68), 0.85, -1);

    // 5. Golden history trail connecting nodes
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

    // 6. Glowing Historical Scroll Checkpoints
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
        Offset(nx, ny),
        isActive ? 17 : 14,
        Paint()..color = const Color(0xFF061B16),
      );
      canvas.drawCircle(
        Offset(nx, ny),
        isActive ? 17 : 14,
        Paint()
          ..color = nodeColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3,
      );
      canvas.drawCircle(
        Offset(nx, ny),
        isActive ? 9 : 6,
        Paint()..color = nodeColor,
      );
    }

    // 7. Explorer Kettuvallam / Flame Lantern gliding along the trail
    final ex = w * _explorerX;
    final ey = h * 0.72 + math.sin(_time * 3.0) * 3.5;

    // Boat hull
    final boat = Path()
      ..moveTo(ex - 22, ey)
      ..quadraticBezierTo(ex, ey + 14, ex + 22, ey)
      ..lineTo(ex + 16, ey - 5)
      ..lineTo(ex - 16, ey - 5)
      ..close();
    canvas.drawPath(boat, Paint()..color = const Color(0xFFD97706));

    // Canopy
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: Offset(ex, ey - 9), width: 20, height: 10),
        const Radius.circular(6),
      ),
      Paint()..color = const Color(0xFFFDE68A),
    );

    // Flame torch glow on bow
    final flameColor = _celebrating ? const Color(0xFF34D399) : const Color(0xFFFBBF24);
    canvas.drawCircle(
      Offset(ex + 15, ey - 8),
      5 + math.sin(_time * 8) * 1.5,
      Paint()..color = flameColor.withValues(alpha: 0.85),
    );
  }

  void _drawPalmTree(Canvas canvas, Offset base, double scale, int dir) {
    final sway = math.sin(_time * 1.6 + base.dx) * 4.0;
    final top = Offset(base.dx + dir * 12 * scale + sway, base.dy - 68 * scale);
    final trunkPaint = Paint()
      ..color = const Color(0xFF041410)
      ..strokeWidth = 5 * scale
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final trunk = Path()
      ..moveTo(base.dx, base.dy)
      ..quadraticBezierTo(
        base.dx + dir * 6 * scale,
        base.dy - 36 * scale,
        top.dx,
        top.dy,
      );
    canvas.drawPath(trunk, trunkPaint);

    final leafPaint = Paint()
      ..color = const Color(0xFF064E3B)
      ..strokeWidth = 3 * scale
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;
    for (int i = -2; i <= 2; i++) {
      final angle = -math.pi / 2 + i * 0.45;
      final end = Offset(
        top.dx + math.cos(angle) * 26 * scale,
        top.dy + math.sin(angle) * 18 * scale + 8 * scale,
      );
      canvas.drawLine(top, end, leafPaint);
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

  bool get _allScrollsRead =>
      _visitedScrolls.length >= _chapter.scrolls.length;

  void _startQuiz() {
    HapticFeedback.mediumImpact();
    setState(() {
      _inQuizMode = true;
      _quizIndex = 0;
      _selectedOption = null;
      _answeredCurrent = false;
    });
  }

  Future<void> _handleOptionTap(int optionIndex) async {
    if (_answeredCurrent || _isSaving) return;
    final q = _chapter.quiz[_quizIndex];
    final isCorrect = optionIndex == q.correctIndex;

    setState(() {
      _selectedOption = optionIndex;
      _answeredCurrent = true;
    });

    if (isCorrect) {
      HapticFeedback.lightImpact();
      PocketGameSfx.instance.playSnapCorrect();
      _flameWorld.triggerCelebrate();
    } else {
      HapticFeedback.heavyImpact();
      PocketGameSfx.instance.playErrorBuzz();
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
    await prefs.setBool('pocket_psc_day_guest_1_step_${widget.chapterIndex}_done', true);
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
                  // Flame Interactive Kerala History World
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
                              color: Colors.black.withValues(alpha: 0.55),
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(
                                color: const Color(0xFFFBBF24).withValues(alpha: 0.5),
                              ),
                            ),
                            child: Text(
                              isMl
                                  ? '⛵ ടാപ്പ് ചെയ്ത് ചരിത്രം വായിക്കൂ (${_visitedScrolls.length}/${_chapter.scrolls.length})'
                                  : '⛵ Tap glowing scrolls (${_visitedScrolls.length}/${_chapter.scrolls.length})',
                              style: GoogleFonts.notoSansMalayalam(
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Story Reader or Chapter Quiz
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
        // Scroll selector pills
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
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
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
                    color: selected ? Colors.white : textPrimary,
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: 14),

        // Detailed History Card
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: accent.withValues(alpha: 0.35)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.12),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF59E0B).withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      scroll.eraYear,
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFFF59E0B),
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${_scrollIndex + 1} / ${_chapter.scrolls.length}',
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: textSecondary,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                isMl ? scroll.titleMl : scroll.titleEn,
                style: GoogleFonts.notoSansMalayalam(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                isMl ? scroll.storyMl : scroll.storyEn,
                style: GoogleFonts.notoSansMalayalam(
                  fontSize: 15,
                  height: 1.65,
                  color: textPrimary,
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withValues(alpha: 0.12),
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

        // Navigation / Start Quiz Button
        Row(
          children: [
            if (_scrollIndex > 0)
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _selectScroll(_scrollIndex - 1),
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: Text(isMl ? 'മുൻപത്തേത്' : 'Previous'),
                  style: OutlinedButton.styleFrom(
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
                    : (_allScrollsRead ? _startQuiz : null),
                icon: Icon(
                  hasNext ? Icons.arrow_forward_rounded : Icons.quiz_rounded,
                ),
                label: Text(
                  hasNext
                      ? (isMl ? 'അടുത്ത ചരിത്രം വായിക്കൂ' : 'Next History Scroll')
                      : (isMl
                          ? 'ചാപ്റ്റർ പരീക്ഷ തുടങ്ങാം 🎯'
                          : 'Start Chapter Quiz 🎯'),
                  style: GoogleFonts.notoSansMalayalam(
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: hasNext ? accent : const Color(0xFF10B981),
                  foregroundColor: Colors.white,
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
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: const Color(0xFF10B981).withValues(alpha: 0.45)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(
                isMl
                    ? '🎯 ചാപ്റ്റർ പരീക്ഷ (${_quizIndex + 1}/${_chapter.quiz.length})'
                    : '🎯 Chapter Quiz (${_quizIndex + 1}/${_chapter.quiz.length})',
                style: GoogleFonts.notoSansMalayalam(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: const Color(0xFF10B981),
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => setState(() => _inQuizMode = false),
                child: Text(isMl ? 'വീണ്ടും വായിക്കുക' : 'Re-read'),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            isMl ? q.questionMl : q.questionEn,
            style: GoogleFonts.notoSansMalayalam(
              fontSize: 17,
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
                fillColor = const Color(0xFF10B981).withValues(alpha: 0.16);
              } else if (isPicked) {
                borderColor = const Color(0xFFEF4444);
                fillColor = const Color(0xFFEF4444).withValues(alpha: 0.16);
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
                  child: Text(
                    q.options[idx],
                    style: GoogleFonts.notoSansMalayalam(
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: textPrimary,
                    ),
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
                    .withValues(alpha: 0.14),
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
                foregroundColor: Colors.white,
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
                  fontWeight: FontWeight.w800,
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
