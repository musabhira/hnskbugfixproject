import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_sfx.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_step_skip_helper.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_voice_service.dart';
import 'curriculum_data/pocket_90day_adult_career_data.dart';
import 'pocket_fortress_defense_service.dart';
import 'pocket_pronunciation_evaluator.dart';

/// Minimal Day-1 style interactive page for Adult / Job-Seeker Steps 7–12.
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

class _PocketAdultCareerStepPageState extends State<PocketAdultCareerStepPage> {
  final FlutterTts _tts = FlutterTts();
  final stt.SpeechToText _stt = stt.SpeechToText();

  late final List<AdultCareerChallenge> _challenges;
  int _currentIndex = 0;
  String? _selectedOption;
  bool _isAnsweredCorrectly = false;
  bool _isSpeakingTts = false;

  // Voice roleplay state (Step 12)
  bool _sttReady = false;
  bool _isListening = false;
  String _liveTranscript = '';
  DateTime? _listenStartedAt;
  final List<Map<String, dynamic>> _voiceHistory = [];

  @override
  void initState() {
    super.initState();
    PocketAdPreloadManager.instance
        .preloadForPlacement(PocketAdPlacement.review);
    _challenges = Pocket90DayAdultCareerData.getChallenges(
      day: widget.day,
      mode: widget.mode,
    );
    _initTts();
    if (widget.mode == AdultCareerStepMode.officeRoleplay) {
      _initStt();
    }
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
        return ('Email & WhatsApp Lab', '📧', const Color(0xFF38BDF8));
      case AdultCareerStepMode.listeningQuiz:
        return ('Listening Comprehension', '🎧', const Color(0xFF10B981));
      case AdultCareerStepMode.interviewHr:
        return ('Interview & HR Q&A', '💼', const Color(0xFFA855F7));
      case AdultCareerStepMode.prepositionsPhrasal:
        return ('Prepositions & Phrasal Verbs', '🔗', const Color(0xFFF59E0B));
      case AdultCareerStepMode.commonMistakes:
        return ('Common Mistakes Fixer', '🛠️', const Color(0xFFEF4444));
      case AdultCareerStepMode.officeRoleplay:
        return ('Office & Client Roleplay', '🎙️', const Color(0xFF10B981));
    }
  }

  void _onSelectOption(String opt, AdultCareerChallenge item) {
    HapticFeedback.selectionClick();
    final isCorrect = opt == item.correctAnswer;
    setState(() {
      _selectedOption = opt;
      _isAnsweredCorrectly = isCorrect;
    });
    if (isCorrect) {
      PocketGameSfx.instance.playSnapCorrect();
      _speak(item.correctAnswer);
    } else {
      PocketGameSfx.instance.playErrorBuzz();
    }
  }

  Future<void> _startListening() async {
    HapticFeedback.mediumImpact();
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
    final eval = PocketPronunciationEvaluator.evaluate(
      targetSentence: item.prompt,
      spokenText: hasVoice ? rawSpoken : '',
    );
    final mistakes = eval.wrongCount + eval.missedCount;

    PocketGameSfx.instance.playSnapCorrect();
    setState(() {
      _voiceHistory.add({
        'spoken': hasVoice ? rawSpoken : item.prompt,
        'hasVoice': hasVoice,
        'durationSec': durSec,
        'accuracy': eval.accuracyPercentage,
        'mistakes': mistakes,
        'wrong': eval.wrongCount,
        'missed': eval.missedCount,
        'words': eval.words,
        'tip': item.tip,
      });
    });

    await _advanceOrFinish();
  }

  Future<void> _advanceOrFinish() async {
    if (_currentIndex + 1 < _challenges.length) {
      setState(() {
        _currentIndex++;
        _selectedOption = null;
        _isAnsweredCorrectly = false;
        _liveTranscript = '';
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
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: accent, width: 2),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 44)),
              const SizedBox(height: 10),
              Text(
                'STEP ${widget.stepIndex} COMPLETED!',
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  color: const Color(0xFFFFD700),
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Great progress on Day ${widget.day} career & real-life English!',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(color: Colors.white70, fontSize: 13),
              ),
              const SizedBox(height: 12),
              const PocketNativeAdCard(placement: PocketAdPlacement.review),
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
                  onPressed: () {
                    Navigator.pop(ctx);
                    Navigator.pop(context);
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
    );
  }

  @override
  void dispose() {
    _tts.stop();
    _stt.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final (pageTitle, emoji, accent) = _headerMeta;
    final item = _challenges[_currentIndex];
    final isVoiceMode = widget.mode == AdultCareerStepMode.officeRoleplay;

    return Scaffold(
      backgroundColor: const Color(0xFF090D16),
      bottomNavigationBar: const SafeArea(
        top: false,
        child: PocketBannerAdWidget(margin: EdgeInsets.symmetric(vertical: 4)),
      ),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: Colors.white70),
          onPressed: () => Navigator.pop(context),
        ),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text(emoji, style: const TextStyle(fontSize: 16)),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    pageTitle,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 15.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            Text(
              'Day ${widget.day} • Step ${widget.stepIndex} (Adult 20+)',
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
                color: accent,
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
                padding: const EdgeInsets.fromLTRB(14, 14, 14, 16),
                children: [
                  // Minimal Day-1 Prompt Card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF131D2D),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: _isAnsweredCorrectly
                            ? const Color(0xFF10B981)
                            : const Color(0xFF334155),
                        width: 1.4,
                      ),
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
                                  color: const Color(0xFFFFD700),
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () => _speak(item.prompt),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1E293B),
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                      color: accent.withValues(alpha: 0.5)),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      _isSpeakingTts
                                          ? Icons.volume_up_rounded
                                          : Icons.headphones_rounded,
                                      color: accent,
                                      size: 14,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      'Listen',
                                      style: GoogleFonts.outfit(
                                        color: accent,
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item.contextMl,
                          style: GoogleFonts.inter(
                            color: const Color(0xFF94A3B8),
                            fontSize: 12.5,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 10),
                        if (widget.mode == AdultCareerStepMode.listeningQuiz)
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: const Color(0xFF0F172A),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: accent.withValues(alpha: 0.35)),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.graphic_eq_rounded,
                                    color: accent, size: 20),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    'Tap "Listen" above to hear the audio, or read: "${item.prompt}"',
                                    style: GoogleFonts.inter(
                                      color: Colors.white70,
                                      fontSize: 12.5,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        else
                          Text(
                            item.prompt,
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 15.5,
                              height: 1.4,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  if (!isVoiceMode) ...[
                    for (final opt in item.options) ...[
                      _buildOptionTile(opt, item, accent),
                      const SizedBox(height: 10),
                    ],
                    if (_selectedOption != null) ...[
                      const SizedBox(height: 4),
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: _isAnsweredCorrectly
                              ? const Color(0xFF064E3B).withValues(alpha: 0.45)
                              : const Color(0xFF4C0519).withValues(alpha: 0.45),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: _isAnsweredCorrectly
                                ? const Color(0xFF10B981)
                                : const Color(0xFFF43F5E),
                          ),
                        ),
                        child: Text(
                          _isAnsweredCorrectly
                              ? '✅ Correct! ${item.tip}'
                              : '💡 Try the most polite & natural option. ${item.tip}',
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 12.5,
                          ),
                        ),
                      ),
                    ],
                  ] else ...[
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

            // Bottom Action Bar
            if (!isVoiceMode && _isAnsweredCorrectly)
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
                          ? 'NEXT ➔'
                          : 'COMPLETE STEP ✓',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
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
    );
  }

  Widget _buildOptionTile(
      String opt, AdultCareerChallenge item, Color accent) {
    final isSelected = _selectedOption == opt;
    final isCorrect = opt == item.correctAnswer;
    Color borderColor = const Color(0xFF334155);
    Color bgColor = const Color(0xFF131D2D);
    if (isSelected) {
      borderColor =
          isCorrect ? const Color(0xFF10B981) : const Color(0xFFF43F5E);
      bgColor = isCorrect
          ? const Color(0xFF064E3B).withValues(alpha: 0.45)
          : const Color(0xFF4C0519).withValues(alpha: 0.45);
    }
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () => _onSelectOption(opt, item),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: borderColor, width: 1.3),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                opt,
                style: GoogleFonts.inter(
                  color: Colors.white,
                  fontSize: 13.5,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                ),
              ),
            ),
            if (isSelected)
              Icon(
                isCorrect ? Icons.check_circle_rounded : Icons.cancel_rounded,
                color: isCorrect
                    ? const Color(0xFF10B981)
                    : const Color(0xFFF43F5E),
                size: 20,
              ),
          ],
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
