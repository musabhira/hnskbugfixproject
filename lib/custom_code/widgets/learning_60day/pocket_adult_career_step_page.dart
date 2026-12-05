import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_audio_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_sfx.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_language_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_step_skip_helper.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_voice_service.dart';
import 'curriculum_data/pocket_90day_adult_career_data.dart';
import 'pocket_fortress_defense_service.dart';
import 'pocket_pronunciation_evaluator.dart';

class _WordBankTile {
  final int id;
  final String word;
  bool used = false;

  _WordBankTile({required this.id, required this.word});
}

/// Gamified Story-Card + Rotating 4-Tile Word-Bank Page for Steps 7–12.
/// Each step mode has a distinct visual card theme so no two steps feel repetitive,
/// and the Word Bank never shows more than 4 tiles at a time.
class PocketAdultCareerStepPage extends StatefulWidget {
  final int day;
  final int stepIndex;
  final AdultCareerStepMode mode;
  final String? userId;
  final Function(int)? onStepFinished;

  const PocketAdultCareerStepPage({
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
    required AdultCareerStepMode mode,
    String? userId,
    Function(int)? onStepFinished,
  }) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PocketAdultCareerStepPage(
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
  State<PocketAdultCareerStepPage> createState() =>
      _PocketAdultCareerStepPageState();
}

class _PocketAdultCareerStepPageState extends State<PocketAdultCareerStepPage>
    with SingleTickerProviderStateMixin {
  final FlutterTts _tts = FlutterTts();
  final stt.SpeechToText _stt = stt.SpeechToText();
  late final AnimationController _shakeCtrl;

  late final List<AdultCareerChallenge> _challenges;
  int _currentIndex = 0;
  bool _isSpeakingTts = false;

  // Chunked 4-tile rotating Word Bank state
  List<String> _targetChunks = [];
  List<String> _distractorPool = [];
  int _placedCount = 0;
  int _batchStart = 0;
  List<_WordBankTile> _visibleBankTiles = [];
  bool _isRoundComplete = false;

  // Voice roleplay state (Step 12)
  bool _sttReady = false;
  bool _isListening = false;
  String _liveTranscript = '';
  DateTime? _listenStartedAt;
  final List<Map<String, dynamic>> _voiceHistory = [];

  @override
  void initState() {
    super.initState();
    _shakeCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 360),
    );
    PocketAdPreloadManager.instance
        .preloadForPlacement(PocketAdPlacement.review);
    PocketAdPreloadManager.instance
        .preloadForPlacement(PocketAdPlacement.learningStep);
    _challenges = Pocket90DayAdultCareerData.getChallenges(
      day: widget.day,
      mode: widget.mode,
    );
    _setupWordBankRound();
    _initTts();
    if (widget.mode == AdultCareerStepMode.officeRoleplay) {
      PocketGameAudioService.instance.pause();
      _initStt();
    }
  }

  /// Groups long sentences into 2-word phrase chunks so learners finish
  /// in 3–5 quick taps, and builds rotating 4-tile Word Bank batches.
  void _setupWordBankRound() {
    if (widget.mode == AdultCareerStepMode.officeRoleplay) {
      _isRoundComplete = false;
      return;
    }
    final item = _challenges[_currentIndex];
    final words = item.correctAnswer
        .trim()
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .toList();

    final chunks = <String>[];
    if (words.length <= 4) {
      chunks.addAll(words);
    } else {
      for (int i = 0; i < words.length; i += 2) {
        if (i + 1 < words.length) {
          chunks.add('${words[i]} ${words[i + 1]}');
        } else {
          chunks.add(words[i]);
        }
      }
    }

    final targetLower = words.map((e) => e.toLowerCase()).toSet();
    final distractors = <String>[];
    for (final opt in item.options) {
      if (opt == item.correctAnswer) continue;
      for (final w in opt.trim().split(RegExp(r'\s+'))) {
        final clean = w.trim();
        if (clean.isNotEmpty &&
            !targetLower.contains(clean.toLowerCase()) &&
            !distractors.contains(clean)) {
          distractors.add(clean);
        }
      }
    }

    _targetChunks = chunks;
    _distractorPool = distractors;
    _placedCount = 0;
    _batchStart = 0;
    _isRoundComplete = false;
    _loadCurrent4TileBatch();
  }

  /// Loads at most 4 tiles (up to 3 next chunks + 1 distractor) for zero clutter.
  void _loadCurrent4TileBatch() {
    if (_placedCount >= _targetChunks.length) {
      _visibleBankTiles = [];
      return;
    }
    final batchEnd = math.min(_batchStart + 3, _targetChunks.length);
    final batchWords = <String>[
      for (int i = _batchStart; i < batchEnd; i++) _targetChunks[i],
    ];
    // Pad up to 4 tiles with distractors (max 4 total!)
    int dIdx = _batchStart;
    while (batchWords.length < 4 && _distractorPool.isNotEmpty) {
      final d = _distractorPool[dIdx % _distractorPool.length];
      if (!batchWords.contains(d)) {
        batchWords.add(d);
      } else {
        batchWords.add('${d}_alt'.replaceAll('_alt', ''));
        break;
      }
      dIdx++;
      if (dIdx - _batchStart > _distractorPool.length) break;
    }

    final rng = math.Random(widget.day * 43 + _currentIndex * 11 + _batchStart);
    batchWords.shuffle(rng);

    _visibleBankTiles = List.generate(
      batchWords.length.clamp(0, 4),
      (i) => _WordBankTile(id: i, word: batchWords[i]),
    );
  }

  Future<void> _initTts() async {
    try {
      await PocketVoiceService.instance.configureOptimalFemaleVoice(_tts);
      _tts.setCompletionHandler(() {
        if (mounted) setState(() => _isSpeakingTts = false);
      });
    } catch (_) {}
  }

  Future<void> _initStt() async {
    try {
      _sttReady = await _stt.initialize(
        onStatus: (status) {
          if (status == 'done' || status == 'notListening') {
            if (mounted) setState(() => _isListening = false);
          }
        },
        onError: (_) {
          if (mounted) setState(() => _isListening = false);
        },
      );
    } catch (_) {}
  }

  Future<void> _speak(String text) async {
    try {
      setState(() => _isSpeakingTts = true);
      await _tts.stop();
      await _tts.speak(text);
    } catch (_) {
      if (mounted) setState(() => _isSpeakingTts = false);
    }
  }

  (String title, String emoji, Color accent) get _headerMeta {
    switch (widget.mode) {
      case AdultCareerStepMode.emailLab:
        return ('Email & WhatsApp Lab', '📧', const Color(0xFFD95D39));
      case AdultCareerStepMode.listeningQuiz:
        return ('Listening Studio', '🎧', const Color(0xFF10B981));
      case AdultCareerStepMode.interviewHr:
        return ('HR Interview Desk', '💼', const Color(0xFF8B5CF6));
      case AdultCareerStepMode.prepositionsPhrasal:
        return ('Grammar & Phrasal Lab', '🔗', const Color(0xFFF59E0B));
      case AdultCareerStepMode.commonMistakes:
        return ('Mistake Fixer', '🛠️', const Color(0xFFEF4444));
      case AdultCareerStepMode.officeRoleplay:
        return ('Client Reply', '🎙️', const Color(0xFF10B981));
    }
  }

  void _onTapWordTile(_WordBankTile tile, AdultCareerChallenge item) {
    if (tile.used || _isRoundComplete || _placedCount >= _targetChunks.length) {
      return;
    }
    final expected = _targetChunks[_placedCount];
    if (tile.word.toLowerCase() == expected.toLowerCase()) {
      HapticFeedback.lightImpact();
      setState(() {
        tile.used = true;
        _placedCount++;
        if (_placedCount >= _targetChunks.length) {
          _isRoundComplete = true;
        } else if (_placedCount >= _batchStart + 3) {
          // Rotate to the next 4-tile Word Bank batch!
          _batchStart = _placedCount;
          _loadCurrent4TileBatch();
        }
      });
      if (_isRoundComplete) {
        PocketGameSfx.instance.playSnapCorrect();
        _speak(item.correctAnswer);
      } else {
        PocketGameSfx.instance.playTilePop();
      }
    } else {
      HapticFeedback.heavyImpact();
      PocketGameSfx.instance.playErrorBuzz();
      _shakeCtrl.forward(from: 0);
    }
  }

  Future<void> _startListening() async {
    HapticFeedback.mediumImpact();
    PocketGameAudioService.instance.pause();
    if (_isSpeakingTts) {
      await _tts.stop();
      if (mounted) setState(() => _isSpeakingTts = false);
    }
    if (!_sttReady) await _initStt();
    setState(() {
      _isListening = true;
      _listenStartedAt = DateTime.now();
      _liveTranscript = '';
    });
    if (_sttReady) {
      try {
        await _stt.listen(
          onResult: (res) {
            if (mounted) setState(() => _liveTranscript = res.recognizedWords);
          },
          listenOptions: stt.SpeechListenOptions(
            listenMode: stt.ListenMode.confirmation,
            cancelOnError: false,
          ),
        );
      } catch (_) {}
    }
  }

  Future<void> _sendVoiceRoleplay(AdultCareerChallenge item) async {
    HapticFeedback.mediumImpact();
    if (_isListening) {
      await _stt.stop();
      setState(() => _isListening = false);
    }
    final durSec = _listenStartedAt != null
        ? DateTime.now().difference(_listenStartedAt!).inSeconds.clamp(1, 59)
        : 3;
    _listenStartedAt = null;

    final rawSpoken = _liveTranscript.trim();
    final hasVoice = rawSpoken.isNotEmpty;
    final target = item.correctAnswer.trim().isNotEmpty
        ? item.correctAnswer
        : item.prompt;
    final eval = PocketPronunciationEvaluator.evaluate(
      targetSentence: target,
      spokenText: hasVoice ? rawSpoken : '',
    );
    final mistakes = eval.wrongCount + eval.missedCount;

    PocketGameSfx.instance.playSnapCorrect();
    setState(() {
      _voiceHistory.add({
        'spoken': hasVoice ? rawSpoken : target,
        'hasVoice': hasVoice,
        'durationSec': durSec,
        'accuracy': eval.accuracyPercentage,
        'mistakes': mistakes,
        'words': eval.words,
      });
    });

    await _advanceOrFinish();
  }

  Future<void> _advanceOrFinish() async {
    if (_currentIndex + 1 < _challenges.length) {
      setState(() {
        _currentIndex++;
        _liveTranscript = '';
        _setupWordBankRound();
      });
    } else {
      await _completeStep();
    }
  }

  Future<void> _completeStep() async {
    final uid = widget.userId ?? SupaFlow.client.auth.currentUser?.id;
    final prefs = await SharedPreferences.getInstance();
    if (uid != null && uid.isNotEmpty) {
      await prefs.setBool(
          'pocket_day_${uid}_${widget.day}_step_${widget.stepIndex}_done', true);
    }
    await prefs.setBool(
        'pocket_day_guest_${widget.day}_step_${widget.stepIndex}_done', true);

    await PocketFortressDefenseService.recordTrainingPoints(30, uid);
    widget.onStepFinished?.call(widget.stepIndex);

    if (!mounted) return;
    PocketGameSfx.instance.playVictory();
    final (_, emoji, accent) = _headerMeta;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: const Color(0xFF141210),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: accent, width: 2),
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(emoji, style: const TextStyle(fontSize: 44)),
                const SizedBox(height: 10),
                Text(
                  'STEP ${widget.stepIndex} MASTERED!',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    color: const Color(0xFFFFD700),
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '+30 Pocket Score! Great job on Day ${widget.day}.',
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
                      backgroundColor: accent,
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
                      if (mounted) {
                        Navigator.pop(this.context);
                      }
                    },
                    child: Text(
                      'CONTINUE ➔',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 14,
                      ),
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

  Color _getTileColor(int index) {
    const colors = [
      Color(0xFF00E5FF),
      Color(0xFF10B981),
      Color(0xFFFF9100),
      Color(0xFFA855F7),
    ];
    return colors[index % colors.length];
  }

  /// Distinct Card Theme per Step Mode so every step feels fresh & unique!
  Widget _buildDistinctStepCard(AdultCareerChallenge item, Color accent) {
    switch (widget.mode) {
      case AdultCareerStepMode.emailLab:
        // Cream Editorial Mail Sheet
        return _buildCardShell(
          bg: const Color(0xFFFDF8EE),
          border: const Color(0xFFD4A373),
          titleColor: accent,
          contextColor: const Color(0xFF7A5C3D),
          promptBg: const Color(0xFFF3EAD8),
          promptTextColor: const Color(0xFF1C1917),
          badgeText: '📧 INBOX • ${item.title}',
          item: item,
          isLightCard: true,
        );
      case AdultCareerStepMode.listeningQuiz:
        // Dark Teal Audio Studio Player Card
        return _buildCardShell(
          bg: const Color(0xFF0B1F24),
          border: const Color(0xFF10B981),
          titleColor: const Color(0xFF34D399),
          contextColor: const Color(0xFFA7F3D0),
          promptBg: const Color(0xFF064E3B).withValues(alpha: 0.45),
          promptTextColor: Colors.white,
          badgeText: '🎧 AUDIO CLIP • ${item.title}',
          item: item,
          isLightCard: false,
          showWaveformBanner: true,
        );
      case AdultCareerStepMode.interviewHr:
        // Deep Indigo HR Interview Desk Card
        return _buildCardShell(
          bg: const Color(0xFF16132E),
          border: const Color(0xFF8B5CF6),
          titleColor: const Color(0xFFC4B5FD),
          contextColor: const Color(0xFFCBD5E1),
          promptBg: const Color(0xFF2E1065).withValues(alpha: 0.55),
          promptTextColor: Colors.white,
          badgeText: '💼 INTERVIEW DESK • ${item.title}',
          item: item,
          isLightCard: false,
        );
      case AdultCareerStepMode.prepositionsPhrasal:
        // Warm Slate Amber Grammar Card
        return _buildCardShell(
          bg: const Color(0xFF1E1A14),
          border: const Color(0xFFF59E0B),
          titleColor: const Color(0xFFFCD34D),
          contextColor: const Color(0xFFFDE68A),
          promptBg: const Color(0xFF292524),
          promptTextColor: Colors.white,
          badgeText: '🔗 PHRASAL & PREP • ${item.title}',
          item: item,
          isLightCard: false,
        );
      case AdultCareerStepMode.commonMistakes:
        // Red-Accent Mistake Fixer Card
        return _buildCardShell(
          bg: const Color(0xFF221114),
          border: const Color(0xFFEF4444),
          titleColor: const Color(0xFFFCA5A5),
          contextColor: const Color(0xFFE2E8F0),
          promptBg: const Color(0xFF4C0519).withValues(alpha: 0.6),
          promptTextColor: const Color(0xFFFECDD3),
          badgeText: '❌ FIX THIS TRAP • ${item.title}',
          item: item,
          isLightCard: false,
          strikePrompt: true,
        );
      case AdultCareerStepMode.officeRoleplay:
        return _buildCardShell(
          bg: const Color(0xFF0F172A),
          border: const Color(0xFF10B981),
          titleColor: const Color(0xFF6EE7B7),
          contextColor: const Color(0xFF94A3B8),
          promptBg: const Color(0xFF1E293B),
          promptTextColor: Colors.white,
          badgeText: '🎙️ CLIENT REPLY • ${item.title}',
          item: item,
          isLightCard: false,
        );
    }
  }

  Widget _buildCardShell({
    required Color bg,
    required Color border,
    required Color titleColor,
    required Color contextColor,
    required Color promptBg,
    required Color promptTextColor,
    required String badgeText,
    required AdultCareerChallenge item,
    required bool isLightCard,
    bool showWaveformBanner = false,
    bool strikePrompt = false,
  }) {
    final isVoiceMode = widget.mode == AdultCareerStepMode.officeRoleplay;
    final isGrammarBig =
        widget.mode == AdultCareerStepMode.prepositionsPhrasal;
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(isGrammarBig ? 22 : 18),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: border.withValues(alpha: 0.65), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 16,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  badgeText,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w800,
                    fontSize: 12.5,
                    color: titleColor,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              GestureDetector(
                onTap: () => _speak(item.prompt),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: isLightCard
                        ? const Color(0xFFF3EAD8)
                        : Colors.white.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: border.withValues(alpha: 0.5)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        _isSpeakingTts
                            ? Icons.volume_up_rounded
                            : Icons.headphones_rounded,
                        color: titleColor,
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'Listen',
                        style: GoogleFonts.outfit(
                          color: titleColor,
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
          const SizedBox(height: 10),
          Divider(height: 1, color: border.withValues(alpha: 0.25)),
          const SizedBox(height: 10),
          if (PocketLanguageService.isMalayalam) ...[
            Text(
              item.contextMl,
              style: GoogleFonts.inter(
                color: contextColor,
                fontSize: 12.5,
                height: 1.4,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 10),
          ] else ...[
            Text(
              item.tip,
              style: GoogleFonts.inter(
                color: contextColor,
                fontSize: 12.5,
                height: 1.4,
                fontWeight: FontWeight.w500,
              ),
            ),
            const SizedBox(height: 10),
          ],
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(11),
            decoration: BoxDecoration(
              color: promptBg,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Row(
              children: [
                if (showWaveformBanner) ...[
                  const Icon(Icons.graphic_eq_rounded,
                      color: Color(0xFF34D399), size: 22),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: Text(
                    item.prompt,
                    style: GoogleFonts.outfit(
                      color: promptTextColor,
                      fontSize: isGrammarBig ? 17 : 14.5,
                      fontWeight: FontWeight.w700,
                      height: 1.35,
                      decoration:
                          strikePrompt ? TextDecoration.lineThrough : null,
                    ),
                  ),
                ),
              ],
            ),
          ),
          if (!isVoiceMode) ...[
            const SizedBox(height: 14),
            Text(
              'BUILD ANSWER (${_placedCount}/${_targetChunks.length}):',
              style: GoogleFonts.outfit(
                fontSize: 10.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.0,
                color: contextColor.withValues(alpha: 0.85),
              ),
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: List.generate(_targetChunks.length, (i) {
                final isFilled = i < _placedCount;
                final isNext = i == _placedCount;
                return Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: isFilled
                        ? const Color(0xFF0F766E)
                        : isNext
                            ? const Color(0xFFFDE68A)
                            : (isLightCard
                                ? const Color(0xFFE7DFD0)
                                : Colors.white.withValues(alpha: 0.08)),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isFilled
                          ? const Color(0xFF10B981)
                          : isNext
                              ? const Color(0xFFF59E0B)
                              : border.withValues(alpha: 0.4),
                      width: isNext ? 1.5 : 1,
                    ),
                  ),
                  child: Text(
                    isFilled ? _targetChunks[i] : '____',
                    style: GoogleFonts.outfit(
                      color: isFilled
                          ? Colors.white
                          : (isNext
                              ? const Color(0xFF78350F)
                              : contextColor.withValues(alpha: 0.7)),
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                );
              }),
            ),
            if (_isRoundComplete) ...[
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F766E).withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: const Color(0xFF10B981)),
                ),
                child: Text(
                  '✅ ${item.tip}',
                  style: GoogleFonts.inter(
                    color: isLightCard ? const Color(0xFF065F46) : Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ] else ...[
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(11),
              decoration: BoxDecoration(
                color: const Color(0xFF064E3B).withValues(alpha: 0.35),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: const Color(0xFF10B981).withValues(alpha: 0.45),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '💡 DEMO REPLY (Speak this or your own reply):',
                    style: GoogleFonts.outfit(
                      color: const Color(0xFF6EE7B7),
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.6,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.correctAnswer,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  @override
  void dispose() {
    _shakeCtrl.dispose();
    _tts.stop();
    _stt.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final (pageTitle, emoji, accent) = _headerMeta;
    final item = _challenges[_currentIndex];
    final isVoiceMode = widget.mode == AdultCareerStepMode.officeRoleplay;
    final totalBatches = (_targetChunks.length / 3).ceil().clamp(1, 10);
    final currentBatchNum = ((_batchStart ~/ 3) + 1).clamp(1, totalBatches);

    return Scaffold(
      backgroundColor: const Color(0xFF141210),
      bottomNavigationBar: const SafeArea(
        top: false,
        child: PocketBannerAdWidget(margin: EdgeInsets.symmetric(vertical: 4)),
      ),
      appBar: AppBar(
        backgroundColor: const Color(0xFF141210),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: Colors.white, size: 20),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(emoji, style: const TextStyle(fontSize: 15)),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    pageTitle,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            Text(
              'Day ${widget.day} • Step ${widget.stepIndex}',
              style: GoogleFonts.inter(color: Colors.white54, fontSize: 11),
            ),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 6),
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: accent.withValues(alpha: 0.6)),
            ),
            child: Text(
              '${_currentIndex + 1} / ${_challenges.length}',
              style: GoogleFonts.robotoMono(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
          PocketStepSkipHelper.buildSkipAppBarAction(
            context: context,
            day: widget.day,
            stepIndex: widget.stepIndex,
            stepName: pageTitle,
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
          child: Column(
            children: [
              LinearProgressIndicator(
                value: (_currentIndex + 1) / _challenges.length,
                minHeight: 4,
                backgroundColor: Colors.white12,
                valueColor: AlwaysStoppedAnimation<Color>(accent),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                  children: [
                    _buildDistinctStepCard(item, accent),
                    const SizedBox(height: 14),
                    if (!isVoiceMode && !_isRoundComplete) ...[
                      // Rotating 4-Tile Word Bank Tray (Max 4 options!)
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1F1C18),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.white12),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  'WORD BANK',
                                  style: GoogleFonts.outfit(
                                    color: const Color(0xFFFFD700),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 1.1,
                                  ),
                                ),
                                const Spacer(),
                                if (totalBatches > 1)
                                  Text(
                                    'Set $currentBatchNum / $totalBatches',
                                    style: GoogleFonts.robotoMono(
                                      color: Colors.white54,
                                      fontSize: 10.5,
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: List.generate(_visibleBankTiles.length,
                                  (i) {
                                final tile = _visibleBankTiles[i];
                                final chipColor = _getTileColor(i);
                                return GestureDetector(
                                  onTap: tile.used
                                      ? null
                                      : () => _onTapWordTile(tile, item),
                                  child: AnimatedOpacity(
                                    duration: const Duration(milliseconds: 180),
                                    opacity: tile.used ? 0.25 : 1.0,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 13, vertical: 9),
                                      decoration: BoxDecoration(
                                        color: chipColor.withValues(alpha: 0.16),
                                        borderRadius: BorderRadius.circular(10),
                                        border: Border.all(
                                            color: chipColor
                                                .withValues(alpha: 0.75)),
                                      ),
                                      child: Text(
                                        tile.word,
                                        style: GoogleFonts.outfit(
                                          color: Colors.white,
                                          fontSize: 13.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),
                      ),
                    ] else if (isVoiceMode) ...[
                      for (final turn in _voiceHistory.reversed) ...[
                        _buildGreenVoiceBubble(turn),
                        _buildVoiceValidationCard(turn),
                      ],
                    ],
                    const SizedBox(height: 8),
                    const PocketTrueNativeAdWidget(
                      placement: PocketAdPlacement.learningStep,
                      margin: EdgeInsets.symmetric(vertical: 4),
                    ),
                  ],
                ),
              ),
              if (!isVoiceMode && _isRoundComplete)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
                  child: SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF10B981),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: _advanceOrFinish,
                      child: Text(
                        _currentIndex + 1 < _challenges.length
                            ? 'NEXT CARD ➔'
                            : 'COMPLETE STEP ✓',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontWeight: FontWeight.w900,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ),
                )
              else if (isVoiceMode)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 6, 16, 12),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (_isListening)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.graphic_eq_rounded,
                                  color: Color(0xFF34D399), size: 18),
                              const SizedBox(width: 6),
                              Text(
                                'Recording voice... Speak clearly',
                                style: GoogleFonts.outfit(
                                  color: const Color(0xFF6EE7B7),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      Center(
                        child: Material(
                          color: _isListening
                              ? const Color(0xFF10B981)
                              : const Color(0xFFE11D48),
                          borderRadius: BorderRadius.circular(30),
                          elevation: 6,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(30),
                            onTap: _isListening
                                ? () => _sendVoiceRoleplay(item)
                                : _startListening,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 24, vertical: 13),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    _isListening
                                        ? Icons.send_rounded
                                        : Icons.mic_rounded,
                                    color: Colors.white,
                                    size: 22,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    _isListening
                                        ? 'Send Voice'
                                        : 'Tap to Speak',
                                    style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGreenVoiceBubble(Map<String, dynamic> turn) {
    final dur = (turn['durationSec'] as int?) ?? 3;
    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF047857), Color(0xFF10B981)],
          ),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(18),
            topRight: Radius.circular(4),
            bottomLeft: Radius.circular(18),
            bottomRight: Radius.circular(18),
          ),
          border:
              Border.all(color: const Color(0xFF34D399).withValues(alpha: 0.6)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () => _speak(turn['spoken']?.toString() ?? ''),
              child: Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                    color: Colors.white24, shape: BoxShape.circle),
                child: const Icon(Icons.play_arrow_rounded,
                    color: Colors.white, size: 20),
              ),
            ),
            const SizedBox(width: 8),
            Row(
              children: [8, 16, 22, 14, 24, 18, 20, 12, 18, 10]
                  .map((h) => Container(
                        margin: const EdgeInsets.symmetric(horizontal: 1.5),
                        width: 3,
                        height: h.toDouble(),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ))
                  .toList(),
            ),
            const SizedBox(width: 8),
            Text(
              '0:${dur.toString().padLeft(2, '0')}',
              style: GoogleFonts.outfit(
                  color: Colors.white70,
                  fontSize: 11,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVoiceValidationCard(Map<String, dynamic> turn) {
    final acc = (turn['accuracy'] as int?) ?? 0;
    final mistakes = (turn['mistakes'] as int?) ?? 0;
    final hasVoice = (turn['hasVoice'] as bool?) ?? false;
    final words = (turn['words'] as List<EvaluatedWord>?) ?? const [];
    final color = !hasVoice
        ? const Color(0xFFF59E0B)
        : acc >= 80
            ? const Color(0xFF10B981)
            : const Color(0xFFF59E0B);

    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: const Color(0xFF0F172A),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withValues(alpha: 0.55)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              !hasVoice
                  ? 'Voice not caught clearly • Speak closer to mic'
                  : mistakes == 0
                      ? 'Perfect! 0 mistakes ($acc%)'
                      : '$mistakes mistake(s) found • $acc%',
              style: GoogleFonts.outfit(
                  color: color, fontSize: 11.5, fontWeight: FontWeight.w800),
            ),
            if (words.isNotEmpty) ...[
              const SizedBox(height: 6),
              Wrap(
                spacing: 4,
                runSpacing: 4,
                children: words.map((w) {
                  final ok = w.status == WordEvaluationStatus.correct;
                  return Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: ok
                          ? const Color(0xFF10B981).withValues(alpha: 0.18)
                          : const Color(0xFFF43F5E).withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      w.word,
                      style: GoogleFonts.inter(
                        color: ok
                            ? const Color(0xFF6EE7B7)
                            : const Color(0xFFFDA4AF),
                        fontSize: 11,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
