import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_sfx.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_step_skip_helper.dart';
import 'psc_90day_curriculum_data.dart';
import 'psc_theme_service.dart';

/// 🏆 Gamified PSC Activity Engine for Steps 1–18 & 20:
/// - Concept Story Cards with real historical/landmark images + Audio Listen
/// - 4-Pair Fact & Year Matcher
/// - Editorial Fact Builder with Rotating 4-Tile Word Bank (max 4 options)
/// - Statement Trap Fixer & Maths 30s Shortcut Sprint
class PscStepActivityPage extends StatefulWidget {
  final int day;
  final int stepIndex;
  final PscStepMode mode;
  final String? userId;
  final Function(int)? onStepFinished;

  const PscStepActivityPage({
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
        builder: (_) => PscStepActivityPage(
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
  State<PscStepActivityPage> createState() => _PscStepActivityPageState();
}

class _PscStepActivityPageState extends State<PscStepActivityPage>
    with SingleTickerProviderStateMixin {
  final FlutterTts _tts = FlutterTts();
  late final AnimationController _shakeCtrl;

  late final List<PscFactItem> _items;
  late final List<PscMatchPair> _matchPairs;
  int _idx = 0;

  // 4-tile Word Bank state
  List<String> _chunks = [];
  int _placed = 0;
  int _batchStart = 0;
  List<String> _visibleBank = [];
  bool _roundDone = false;

  // Single-Select Word-Bank MCQ state (for Malayalam, English, Maths)
  String? _selectedMcqOption;
  List<String> _shuffledMcqOptions = [];

  bool get _isSingleSelectMcqMode =>
      widget.mode == PscStepMode.malayalamDaily ||
      widget.mode == PscStepMode.englishDaily ||
      widget.mode == PscStepMode.mathsSprint;

  // 4-pair Matcher state
  String? _selectedLeft;
  final Set<String> _matchedLefts = {};
  List<String> _shuffledRights = [];

  @override
  void initState() {
    super.initState();
    _shakeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );
    PocketAdPreloadManager.instance
        .preloadForPlacement(PocketAdPlacement.review);
    PocketAdPreloadManager.instance
        .preloadForPlacement(PocketAdPlacement.learningStep);
    _items = Psc90DayCurriculumData.getItemsForStep(widget.day, widget.mode);
    _matchPairs = Psc90DayCurriculumData.getMatchPairs(widget.day);
    _shuffledRights = _matchPairs.map((e) => e.right).toList()
      ..shuffle(math.Random(widget.day * 17));
    _setupWordBank();
    _initTts();
  }

  Future<void> _initTts() async {
    try {
      await _tts.setLanguage('ml-IN');
      await _tts.setSpeechRate(0.46);
    } catch (_) {}
  }

  Future<void> _speak(String text) async {
    try {
      await _tts.stop();
      await _tts.speak(text);
    } catch (_) {}
  }

  void _setupWordBank() {
    if (widget.mode == PscStepMode.factMatcher) {
      _roundDone = false;
      return;
    }
    final item = _items[_idx];
    if (_isSingleSelectMcqMode) {
      final opts = List<String>.from(item.options);
      if (!opts.contains(item.answer)) {
        opts.insert(0, item.answer);
      }
      opts.shuffle(math.Random(widget.day * 31 + _idx * 7));
      _shuffledMcqOptions = opts;
      _selectedMcqOption = null;
      _roundDone = false;
      return;
    }
    final words = item.answer
        .trim()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();
    final chunks = <String>[];
    if (words.length <= 3) {
      chunks.addAll(words);
    } else {
      for (int i = 0; i < words.length; i += 2) {
        chunks.add(i + 1 < words.length
            ? '${words[i]} ${words[i + 1]}'
            : words[i]);
      }
    }
    _chunks = chunks;
    _placed = 0;
    _batchStart = 0;
    _roundDone = false;
    _load4TileBatch();
  }

  void _load4TileBatch() {
    if (_placed >= _chunks.length) {
      _visibleBank = [];
      return;
    }
    final end = math.min(_batchStart + 3, _chunks.length);
    final batch = <String>[for (int i = _batchStart; i < end; i++) _chunks[i]];
    final item = _items[_idx];
    for (final opt in item.options) {
      if (batch.length >= 4) break;
      final firstTok = opt.split(' ').first;
      if (!batch.contains(firstTok)) batch.add(firstTok);
    }
    batch.shuffle(math.Random(widget.day * 19 + _idx + _batchStart));
    _visibleBank = batch.take(4).toList();
  }

  void _onTapMcqOption(String option) {
    if (_roundDone) return;
    final item = _items[_idx];
    final isCorrect = option == item.answer;
    if (isCorrect) {
      HapticFeedback.lightImpact();
      PocketGameSfx.instance.playSnapCorrect();
    } else {
      HapticFeedback.heavyImpact();
      PocketGameSfx.instance.playErrorBuzz();
      _shakeCtrl.forward(from: 0);
    }
    setState(() {
      _selectedMcqOption = option;
      _roundDone = true;
    });
  }

  void _onTapWord(String word) {
    if (_roundDone || _placed >= _chunks.length) return;
    if (word == _chunks[_placed]) {
      HapticFeedback.lightImpact();
      setState(() {
        _placed++;
        if (_placed >= _chunks.length) {
          _roundDone = true;
          PocketGameSfx.instance.playSnapCorrect();
        } else {
          PocketGameSfx.instance.playTilePop();
          if (_placed >= _batchStart + 3) {
            _batchStart = _placed;
            _load4TileBatch();
          }
        }
      });
    } else {
      HapticFeedback.heavyImpact();
      PocketGameSfx.instance.playErrorBuzz();
      _shakeCtrl.forward(from: 0);
    }
  }

  void _onTapMatchRight(String right) {
    if (_selectedLeft == null) return;
    final match = _matchPairs.firstWhere((p) => p.left == _selectedLeft);
    if (match.right == right) {
      HapticFeedback.lightImpact();
      PocketGameSfx.instance.playSnapCorrect();
      setState(() {
        _matchedLefts.add(_selectedLeft!);
        _selectedLeft = null;
        if (_matchedLefts.length >= _matchPairs.length) {
          _roundDone = true;
        }
      });
    } else {
      HapticFeedback.heavyImpact();
      PocketGameSfx.instance.playErrorBuzz();
      _shakeCtrl.forward(from: 0);
      setState(() => _selectedLeft = null);
    }
  }

  Future<void> _nextOrFinish() async {
    if (widget.mode != PscStepMode.factMatcher && _idx + 1 < _items.length) {
      setState(() {
        _idx++;
        _setupWordBank();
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
                const Text('🏆', style: TextStyle(fontSize: 42)),
                const SizedBox(height: 8),
                Text(
                  'STEP ${widget.stepIndex} COMPLETED!',
                  style: GoogleFonts.outfit(
                    color: theme.accent,
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '+30 PSC Rank Score • Day ${widget.day}',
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

  String get _modeLabel {
    switch (widget.mode) {
      case PscStepMode.conceptStory:
        return '📖 PSC Story Card';
      case PscStepMode.factMatcher:
        return '🔗 Year & Fact Match';
      case PscStepMode.wordBankBuilder:
        return '🧩 Fact Builder';
      case PscStepMode.statementFixer:
        return '❌ Statement Trap Fixer';
      case PscStepMode.mathsSprint:
        return '⚡ Maths & Grammar Sprint';
      case PscStepMode.pyqAudio:
        return '🎧 PYQ Audio Rapid Fire';
      case PscStepMode.omrGate:
        return '📝 Daily OMR Gate Exam';
      case PscStepMode.citadelAttack:
        return '⚔️ Citadel Attack';
      case PscStepMode.malayalamDaily:
        return '📝 മലയാളം (PSC Malayalam)';
      case PscStepMode.englishDaily:
        return '🔤 PSC English Grammar';
    }
  }

  @override
  void dispose() {
    _shakeCtrl.dispose();
    _tts.stop();
    super.dispose();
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
              '$_modeLabel • D${widget.day}',
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 14.5,
                fontWeight: FontWeight.bold,
              ),
            ),
            actions: [
              const PscThemeSelectorPill(),
              PocketStepSkipHelper.buildSkipAppBarAction(
                context: context,
                day: widget.day,
                stepIndex: widget.stepIndex,
                stepName: _modeLabel,
                userId: widget.userId,
                onSkipped: () => widget.onStepFinished?.call(widget.stepIndex),
              ),
            ],
          ),
          body: SafeArea(
            child: AnimatedBuilder(
              animation: _shakeCtrl,
              builder: (context, child) {
                final dx = math.sin(_shakeCtrl.value * math.pi * 6) *
                    8 *
                    (1 - _shakeCtrl.value);
                return Transform.translate(offset: Offset(dx, 0), child: child);
              },
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  if (widget.mode == PscStepMode.factMatcher) ...[
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: theme.cardBg,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                            color: theme.accent.withValues(alpha: 0.55)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ഇടതും വലതും ശരിയായി ജോഡി ചേർക്കുക (${_matchedLefts.length}/4):',
                            style: GoogleFonts.outfit(
                              color: theme.accent,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  children: _matchPairs.map((p) {
                                    final done = _matchedLefts.contains(p.left);
                                    final sel = _selectedLeft == p.left;
                                    return GestureDetector(
                                      onTap: done
                                          ? null
                                          : () => setState(
                                              () => _selectedLeft = p.left),
                                      child: Container(
                                        width: double.infinity,
                                        margin: const EdgeInsets.only(bottom: 8),
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: done
                                              ? const Color(0xFF064E3B)
                                              : sel
                                                  ? theme.accent
                                                      .withValues(alpha: 0.25)
                                                  : Colors.white10,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          border: Border.all(
                                            color: sel
                                                ? theme.accent
                                                : Colors.white24,
                                          ),
                                        ),
                                        child: Text(
                                          p.left,
                                          style: GoogleFonts.inter(
                                            color: Colors.white,
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  children: _shuffledRights.map((r) {
                                    final done = _matchPairs.any((p) =>
                                        p.right == r &&
                                        _matchedLefts.contains(p.left));
                                    return GestureDetector(
                                      onTap: done
                                          ? null
                                          : () => _onTapMatchRight(r),
                                      child: Container(
                                        width: double.infinity,
                                        margin: const EdgeInsets.only(bottom: 8),
                                        padding: const EdgeInsets.all(10),
                                        decoration: BoxDecoration(
                                          color: done
                                              ? const Color(0xFF064E3B)
                                              : Colors.white10,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          border: Border.all(
                                              color: theme.secondary
                                                  .withValues(alpha: 0.45)),
                                        ),
                                        child: Text(
                                          r,
                                          style: GoogleFonts.outfit(
                                            color: theme.secondary,
                                            fontSize: 12.5,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                    );
                                  }).toList(),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ] else if (_isSingleSelectMcqMode) ...[
                    // Sentence-Builder-Inspired PSC Question Card + Colorful Word-Bank Single-Select
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: theme.cardBg,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                            color: theme.accent.withValues(alpha: 0.65),
                            width: 1.5),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item.title,
                                  style: GoogleFonts.outfit(
                                    color: theme.accent,
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: theme.secondary.withValues(alpha: 0.16),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                      color: theme.secondary
                                          .withValues(alpha: 0.5)),
                                ),
                                child: Text(
                                  '🔥 PSC PYQ',
                                  style: GoogleFonts.outfit(
                                    color: theme.secondary,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              GestureDetector(
                                onTap: () => _speak(item.prompt),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.white10,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Icon(Icons.volume_up_rounded,
                                      size: 16, color: Colors.white70),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.25),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.white12),
                            ),
                            child: Text(
                              item.prompt,
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.w800,
                                height: 1.4,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 10),
                            decoration: BoxDecoration(
                              color: _roundDone
                                  ? (_selectedMcqOption == item.answer
                                      ? const Color(0xFF064E3B)
                                      : const Color(0xFF7F1D1D))
                                  : Colors.white10,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: _roundDone
                                    ? (_selectedMcqOption == item.answer
                                        ? Colors.greenAccent
                                        : Colors.redAccent)
                                    : Colors.white24,
                              ),
                            ),
                            child: Text(
                              _selectedMcqOption ?? '____ (Select one answer below)',
                              style: GoogleFonts.outfit(
                                color: _selectedMcqOption != null
                                    ? Colors.white
                                    : Colors.white54,
                                fontSize: 14,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          if (_roundDone) ...[
                            const SizedBox(height: 12),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: const Color(0xFF064E3B)
                                    .withValues(alpha: 0.45),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                    color: Colors.greenAccent
                                        .withValues(alpha: 0.5)),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    _selectedMcqOption == item.answer
                                        ? '✅ ശരിയുത്തരം: ${item.answer}'
                                        : '💡 ശരിയുത്തരം: ${item.answer}',
                                    style: GoogleFonts.outfit(
                                      color: Colors.greenAccent,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '${item.factMl}\n📌 ${item.tipMl}',
                                    style: GoogleFonts.inter(
                                      color: Colors.white.withValues(alpha: 0.92),
                                      fontSize: 12,
                                      height: 1.45,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    if (!_roundDone)
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: theme.cardBg,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'WORD BANK (TAP ONE ANSWER)',
                              style: GoogleFonts.outfit(
                                color: theme.accent,
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.8,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: List.generate(
                                _shuffledMcqOptions.length,
                                (i) {
                                  const bankColors = [
                                    Color(0xFF00E5FF),
                                    Color(0xFF10B981),
                                    Color(0xFFF59E0B),
                                    Color(0xFFA855F7),
                                  ];
                                  final c = bankColors[i % bankColors.length];
                                  final opt = _shuffledMcqOptions[i];
                                  return GestureDetector(
                                    onTap: () => _onTapMcqOption(opt),
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 14, vertical: 10),
                                      decoration: BoxDecoration(
                                        color: c.withValues(alpha: 0.16),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                            color: c.withValues(alpha: 0.8),
                                            width: 1.3),
                                      ),
                                      child: Text(
                                        opt,
                                        style: GoogleFonts.outfit(
                                          color: Colors.white,
                                          fontSize: 14,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                  ] else ...[
                    // Story / Editorial Fact Card
                    Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFDF8EE),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: theme.accent, width: 1.5),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  item.title,
                                  style: GoogleFonts.outfit(
                                    color: const Color(0xFF7C2D12),
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                              GestureDetector(
                                onTap: () =>
                                    _speak('${item.factMl}. ${item.prompt}'),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF3EAD8),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.headphones_rounded,
                                          size: 14, color: Color(0xFF7A5C3D)),
                                      const SizedBox(width: 4),
                                      Text(
                                        'Listen',
                                        style: GoogleFonts.outfit(
                                          color: const Color(0xFF7A5C3D),
                                          fontSize: 11,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (item.imageUrl != null) ...[
                            const SizedBox(height: 10),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(12),
                              child: Image.network(
                                item.imageUrl!,
                                height: 120,
                                width: double.infinity,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) =>
                                    const SizedBox.shrink(),
                              ),
                            ),
                          ],
                          const SizedBox(height: 10),
                          Text(
                            item.factMl,
                            style: GoogleFonts.inter(
                              color: const Color(0xFF451A03),
                              fontSize: 12.5,
                              height: 1.45,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: const Color(0xFFF3EAD8),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              item.prompt,
                              style: GoogleFonts.outfit(
                                color: const Color(0xFF1C1917),
                                fontSize: 14.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: List.generate(_chunks.length, (i) {
                              final filled = i < _placed;
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: filled
                                      ? const Color(0xFF0F766E)
                                      : const Color(0xFFE7DFD0),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  filled ? _chunks[i] : '____',
                                  style: GoogleFonts.outfit(
                                    color: filled
                                        ? Colors.white
                                        : const Color(0xFF7A5C3D),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              );
                            }),
                          ),
                          if (_roundDone) ...[
                            const SizedBox(height: 10),
                            Text(
                              '✅ ${item.tipMl}',
                              style: GoogleFonts.inter(
                                color: const Color(0xFF065F46),
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    if (!_roundDone)
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: theme.cardBg,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'WORD BANK (TAP IN ORDER)',
                              style: GoogleFonts.outfit(
                                color: theme.accent,
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: _visibleBank
                                  .map(
                                    (w) => GestureDetector(
                                      onTap: () => _onTapWord(w),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 13, vertical: 9),
                                        decoration: BoxDecoration(
                                          color: theme.secondary
                                              .withValues(alpha: 0.16),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          border: Border.all(
                                              color: theme.secondary
                                                  .withValues(alpha: 0.75)),
                                        ),
                                        child: Text(
                                          w,
                                          style: GoogleFonts.outfit(
                                            color: Colors.white,
                                            fontSize: 13.5,
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                    ),
                                  )
                                  .toList(),
                            ),
                          ],
                        ),
                      ),
                  ],
                  const SizedBox(height: 14),
                  if (_roundDone)
                    SizedBox(
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: theme.accent,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14)),
                        ),
                        onPressed: _nextOrFinish,
                        child: Text(
                          (widget.mode != PscStepMode.factMatcher &&
                                  _idx + 1 < _items.length)
                              ? 'NEXT CARD ➔'
                              : 'COMPLETE STEP ✓',
                          style: GoogleFonts.outfit(
                              fontWeight: FontWeight.w900, fontSize: 14),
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
          ),
        );
      },
    );
  }
}
