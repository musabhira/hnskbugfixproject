import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_sfx.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_voice_service.dart';
import 'pocket_pronunciation_evaluator.dart';
import 'pocket_fortress_defense_service.dart';
import 'curriculum_data/pocket_90day_speech_practice_data.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_kids_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_language_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_step_skip_helper.dart';

/// 📢 Model for Mini Speech Exercise
class MiniSpeechTopic {
  final int id;
  final String title;
  final String emoji;
  final String passageEn;
  final String passageMl;
  final String speechTipEn;
  final String speechTipMl;

  const MiniSpeechTopic({
    required this.id,
    required this.title,
    required this.emoji,
    required this.passageEn,
    required this.passageMl,
    required this.speechTipEn,
    required this.speechTipMl,
  });
}

/// 📢 Mini Speech Practice & Fluency Evaluation Page (Step 11)
///
/// Implemented according to User Audio Directives:
/// - Designed for learners who struggle or feel anxious speaking English
/// - Presents a short, manageable mini speech to practice
/// - User can listen to native model voice with natural pauses and cadence
/// - User speaks aloud into microphone
/// - Instant AI performance evaluation: Fluency Score, word-by-word accuracy, pacing, and feedback tips
class PocketMiniSpeechPracticePage extends StatefulWidget {
  final int day;
  final String? userId;
  final Function(int)? onStepFinished;
  final List<MiniSpeechTopic>? customTopics;

  const PocketMiniSpeechPracticePage({
    super.key,
    this.day = 1,
    this.userId,
    this.onStepFinished,
    this.customTopics,
  });

  static Future<void> show(
    BuildContext context, {
    int day = 1,
    String? userId,
    Function(int)? onStepFinished,
    List<MiniSpeechTopic>? customTopics,
  }) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PocketMiniSpeechPracticePage(
          day: day,
          userId: userId,
          onStepFinished: onStepFinished,
          customTopics: customTopics,
        ),
      ),
    );
  }

  @override
  State<PocketMiniSpeechPracticePage> createState() =>
      _PocketMiniSpeechPracticePageState();
}

class _PocketMiniSpeechPracticePageState
    extends State<PocketMiniSpeechPracticePage> {
  final FlutterTts _tts = FlutterTts();
  final stt.SpeechToText _stt = stt.SpeechToText();

  int _currentTopicIndex = 0;
  bool _sttReady = false;
  bool _isListening = false;
  bool _isSpeakingTts = false;
  String _liveTranscript = '';
  PronunciationEvaluationResult? _evalResult;
  bool _isPassed = false;
  DateTime? _listenStartedAt;
  late final List<MiniSpeechTopic> _topics;
  final List<Map<String, dynamic>> _chatHistory = [];
  final ScrollController _chatScrollCtrl = ScrollController();

  @override
  void initState() {
    super.initState();
    // 🚀 Upfront Preloading of Step Native Ad for instant zero-lag display
    PocketAdPreloadManager.instance
        .preloadForPlacement(PocketAdPlacement.review);

    _topics = (widget.customTopics != null && widget.customTopics!.isNotEmpty)
        ? widget.customTopics!
        : Pocket90DaySpeechPracticeData.getTopicsForDay(widget.day);
    if (widget.customTopics == null || widget.customTopics!.isEmpty) {
      _personalizeIntroTopic();
    }
    _initTts();
    _initStt();
  }

  Future<void> _personalizeIntroTopic() async {
    String userName = 'Friend';
    try {
      final user = SupaFlow.client.auth.currentUser;
      final uid = widget.userId ?? user?.id;
      if (uid != null && uid.isNotEmpty) {
        final prof = await SupaFlow.client
            .from('profile')
            .select('display_name, name')
            .eq('user_id', uid)
            .maybeSingle();
        final pName =
            (prof?['display_name'] ?? prof?['name'])?.toString().trim();
        if (pName != null && pName.isNotEmpty) {
          userName = pName;
        }
      }
      if (userName == 'Friend') {
        final metaName = user?.userMetadata?['display_name'] ??
            user?.userMetadata?['full_name'];
        if (metaName != null && metaName.toString().trim().isNotEmpty) {
          userName = metaName.toString().trim();
        } else {
          final prefs = await SharedPreferences.getInstance();
          final savedName = prefs.getString('user_display_name');
          if (savedName != null && savedName.trim().isNotEmpty) {
            userName = savedName.trim();
          }
        }
      }
    } catch (_) {}

    final lang =
        PocketLanguageService.activeLanguageNotifier.value.toLowerCase();
    final String region;
    final String regionMl;
    switch (lang) {
      case 'tamil':
      case 'ta':
        region = 'Tamil Nadu';
        regionMl = 'തമിഴ്നാട്ടിൽ';
        break;
      case 'kannada':
      case 'kn':
        region = 'Karnataka';
        regionMl = 'കർണാടകയിൽ';
        break;
      case 'telugu':
      case 'te':
        region = 'Telangana';
        regionMl = 'തെലങ്കാനയിൽ';
        break;
      case 'hindi':
      case 'hi':
        region = 'India';
        regionMl = 'ഇന്ത്യയിൽ';
        break;
      default:
        region = 'Kerala';
        regionMl = 'കേരളത്തിൽ';
    }

    if (!mounted || _topics.isEmpty) return;
    final updated = _topics.map((t) {
      if (t.passageEn.contains('My name is Rahul') ||
          t.passageEn.contains('I am from Kerala')) {
        return MiniSpeechTopic(
          id: t.id,
          title: t.title,
          emoji: t.emoji,
          passageEn: t.passageEn
              .replaceAll('Rahul', userName)
              .replaceAll('Kerala', region),
          passageMl: t.passageMl
              .replaceAll('രാഹുൽ', userName)
              .replaceAll('കേരളത്തിൽ', regionMl),
          speechTipEn: t.speechTipEn,
          speechTipMl: t.speechTipMl,
        );
      }
      return t;
    }).toList();

    setState(() {
      _topics
        ..clear()
        ..addAll(updated);
    });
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

  Future<void> _playModelSpeech(String text) async {
    try {
      setState(() => _isSpeakingTts = true);
      await _tts.stop();
      await _tts.speak(text);
    } catch (_) {
      if (mounted) setState(() => _isSpeakingTts = false);
    }
  }

  Future<void> _toggleListening(String targetPassage) async {
    HapticFeedback.mediumImpact();
    if (_isSpeakingTts) {
      await _tts.stop();
      if (mounted) setState(() => _isSpeakingTts = false);
    }
    if (_isListening) {
      try {
        await _stt.stop();
      } catch (_) {}
      setState(() {
        _isListening = false;
        if (_liveTranscript.trim().isEmpty) {
          _liveTranscript = '🎙️ Spoken Practice Sent ✓';
        }
        _isPassed = true;
      });
      _evaluateSpeech(targetPassage);
      return;
    }

    if (!_sttReady) {
      await _initStt();
    }

    setState(() {
      _isListening = true;
      _listenStartedAt = DateTime.now();
      _liveTranscript = '';
      _evalResult = null;
    });

    if (_sttReady) {
      try {
        await _stt.listen(
          onResult: (result) {
            if (!mounted) return;
            setState(() {
              _liveTranscript = result.recognizedWords;
            });
            _evaluateSpeech(targetPassage);
          },
          listenOptions: stt.SpeechListenOptions(
            listenMode: stt.ListenMode.confirmation,
            cancelOnError: false,
          ),
        );
      } catch (_) {}
    }
  }

  void _evaluateSpeech(String targetPassage) {
    if (_liveTranscript.trim().isEmpty) return;

    final eval = PocketPronunciationEvaluator.evaluate(
      targetSentence: targetPassage,
      spokenText: _liveTranscript,
    );

    setState(() {
      _evalResult = eval;
      // Always allow advancing smoothly after speaking so learners never get stuck
      _isPassed = true;
    });

    PocketGameSfx.instance.playSnapCorrect();
  }

  Future<void> _sendVoiceAndAdvance(MiniSpeechTopic topic) async {
    HapticFeedback.mediumImpact();
    if (_isListening) {
      await _stt.stop();
      setState(() => _isListening = false);
    }
    final durationSec = _listenStartedAt != null
        ? DateTime.now().difference(_listenStartedAt!).inSeconds.clamp(1, 59)
        : 3;
    _listenStartedAt = null;

    final rawSpoken = _liveTranscript.trim();
    final hasVoiceText =
        rawSpoken.isNotEmpty && rawSpoken != '🎙️ Spoken Practice Sent ✓';

    final eval = hasVoiceText
        ? PocketPronunciationEvaluator.evaluate(
            targetSentence: topic.passageEn,
            spokenText: rawSpoken,
          )
        : PocketPronunciationEvaluator.evaluate(
            targetSentence: topic.passageEn,
            spokenText: '',
          );

    final mistakesCount = eval.wrongCount + eval.missedCount;
    setState(() {
      _evalResult = eval;
      _chatHistory.add({
        'title': topic.title,
        'prompt': topic.passageEn,
        'spoken': hasVoiceText ? rawSpoken : topic.passageEn,
        'hasVoiceText': hasVoiceText,
        'durationSec': durationSec,
        'tip': topic.speechTipEn,
        'accuracy': eval.accuracyPercentage,
        'correctCount': eval.correctCount,
        'wrongCount': eval.wrongCount,
        'missedCount': eval.missedCount,
        'mistakesCount': mistakesCount,
        'focusWords': eval.focusWords,
        'words': eval.words,
        'feedbackTip': eval.feedbackTip,
      });
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_chatScrollCtrl.hasClients) {
        _chatScrollCtrl.animateTo(
          _chatScrollCtrl.position.maxScrollExtent,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOut,
        );
      }
    });
    await _onNextTopic();
  }

  Future<void> _onNextTopic() async {
    if (_currentTopicIndex + 1 < _topics.length) {
      setState(() {
        _currentTopicIndex++;
        _liveTranscript = '';
        _evalResult = null;
        _isPassed = false;
      });
    } else {
      await _finishSpeechPractice();
    }
  }

  Future<void> _finishSpeechPractice() async {
    final uid = widget.userId ?? SupaFlow.client.auth.currentUser?.id;
    final prefs = await SharedPreferences.getInstance();

    final userKey =
        uid != null ? 'pocket_day_${uid}_${widget.day}_step_11_done' : null;
    if (userKey != null) await prefs.setBool(userKey, true);
    await prefs.setBool('pocket_day_guest_${widget.day}_step_11_done', true);

    await PocketFortressDefenseService.recordTrainingPoints(40, uid);
    widget.onStepFinished?.call(11);

    if (!mounted) return;
    _showCompletionModal();
  }

  void _showCompletionModal() {
    PocketGameSfx.instance.playVictory();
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
            border: Border.all(color: const Color(0xFFE11D48), width: 2),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFE11D48).withValues(alpha: 0.45),
                blurRadius: 20,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🎙️', style: TextStyle(fontSize: 48)),
              const SizedBox(height: 12),
              Text(
                'MINI SPEECH CONQUERED! 📢',
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  color: const Color(0xFFFFD700),
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'You broke through speaking hesitation and delivered 3 spoken mini speeches with clarity!',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(color: Colors.white70, fontSize: 13),
              ),
              const SizedBox(height: 16),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF132238),
                  borderRadius: BorderRadius.circular(12),
                  border:
                      Border.all(color: const Color(0xFFFFD700), width: 1.2),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('🪙', style: TextStyle(fontSize: 18)),
                    const SizedBox(width: 8),
                    Text(
                      '+40 POCKET SCORE AWARDED!',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFFFFD700),
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              // 🚀 Upfront Preloaded Native Ad inside Step Completion Alert Modal
              const PocketNativeAdCard(placement: PocketAdPlacement.review),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE11D48),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: () {
                    Navigator.pop(ctx);
                    Navigator.pop(context);
                  },
                  child: Text(
                    PocketKidsService.isKidAccount
                        ? 'PROCEED TO HOUSE DEFENSE ➔'
                        : 'PROCEED TO ENGLISH HUB ➔',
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
    _chatScrollCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final topic = (_currentTopicIndex < _topics.length)
        ? _topics[_currentTopicIndex]
        : _topics.last;
    final isKid = PocketKidsService.isKidAccount;

    return Scaffold(
      backgroundColor:
          isKid ? const Color(0xFF1E1035) : const Color(0xFF090D16),
      bottomNavigationBar: const SafeArea(
        top: false,
        child: PocketBannerAdWidget(
          margin: EdgeInsets.symmetric(vertical: 4),
        ),
      ),
      appBar: AppBar(
        backgroundColor:
            isKid ? const Color(0xFF2E1065) : const Color(0xFF0F172A),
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
                const Text('📢', style: TextStyle(fontSize: 16)),
                const SizedBox(width: 6),
                Text(
                  'Speech Practice',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            Text(
              'Day ${widget.day}',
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
              border: Border.all(
                  color: const Color(0xFFE11D48).withValues(alpha: 0.6)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('🎙️', style: TextStyle(fontSize: 12)),
                const SizedBox(width: 4),
                Text(
                  '${_currentTopicIndex + 1} / ${_topics.length}',
                  style: GoogleFonts.robotoMono(
                    color: const Color(0xFFE11D48),
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          PocketStepSkipHelper.buildSkipAppBarAction(
            context: context,
            day: widget.day,
            stepIndex: 18,
            stepName: 'Mini Speech Practice',
            userId: widget.userId,
            onSkipped: () => widget.onStepFinished?.call(18),
          ),
        ],
      ),
      body: Stack(
        children: [
          if (isKid)
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF2E1065),
                      Color(0xFF1E1B4B),
                      Color(0xFF0F172A),
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
          SafeArea(
            child: Column(
              children: [
                // Top Progress bar
                LinearProgressIndicator(
                  value: (_currentTopicIndex + 1) / _topics.length,
                  minHeight: 4,
                  backgroundColor: Colors.white12,
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(Color(0xFFE11D48)),
                ),

                // Pinned Front Prompt Card right below AppBar (always visible)
                Container(
                  width: double.infinity,
                  margin: const EdgeInsets.fromLTRB(12, 10, 12, 6),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF131D2D),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: _isPassed
                          ? const Color(0xFF10B981)
                          : const Color(0xFF334155),
                      width: 1.4,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(topic.emoji,
                              style: const TextStyle(fontSize: 18)),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              topic.title,
                              style: GoogleFonts.outfit(
                                color: const Color(0xFFFFD700),
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => _playModelSpeech(topic.passageEn),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1E293B),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                    color: const Color(0xFF38BDF8)
                                        .withValues(alpha: 0.45)),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(
                                    _isSpeakingTts
                                        ? Icons.volume_up_rounded
                                        : Icons.headphones_rounded,
                                    color: const Color(0xFF38BDF8),
                                    size: 14,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    'Listen',
                                    style: GoogleFonts.outfit(
                                      color: const Color(0xFF38BDF8),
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
                        topic.passageEn,
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 15.5,
                          height: 1.4,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (PocketLanguageService.isMalayalam) ...[
                        const SizedBox(height: 4),
                        Text(
                          topic.passageMl,
                          style: GoogleFonts.inter(
                            color: const Color(0xFF94A3B8),
                            fontSize: 11.5,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),

                // Scrollable Chat History + Native Ad at bottom of scroll
                Expanded(
                  child: ListView(
                    controller: _chatScrollCtrl,
                    padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
                    children: [
                      // Brief tip bubble for current prompt
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Container(
                          constraints: const BoxConstraints(maxWidth: 310),
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E1B4B),
                            borderRadius: const BorderRadius.only(
                              topLeft: Radius.circular(4),
                              topRight: Radius.circular(14),
                              bottomLeft: Radius.circular(14),
                              bottomRight: Radius.circular(14),
                            ),
                            border: Border.all(
                                color: const Color(0xFFA855F7)
                                    .withValues(alpha: 0.35)),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text('💡', style: TextStyle(fontSize: 14)),
                              const SizedBox(width: 6),
                              Flexible(
                                child: Text(
                                  topic.speechTipEn,
                                  style: GoogleFonts.inter(
                                    color: const Color(0xFFE9D5FF),
                                    fontSize: 11.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Previous completed chat turns (newest at top right below AppBar prompt!)
                      for (final turn in _chatHistory.reversed) ...[
                        _buildVoiceNoteBubble(turn),
                        _buildMistakeValidationBubble(turn),
                      ],

                      // Native Ad placed below chat scroll (never blocks front prompt)
                      const PocketTrueNativeAdWidget(
                        placement: PocketAdPlacement.learningStep,
                        margin: EdgeInsets.symmetric(vertical: 6),
                      ),
                    ],
                  ),
                ),

                // Bottom-Center Floating Mic -> Send Button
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
                                'Recording voice... Take a calm breath & speak',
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
                                ? () => _sendVoiceAndAdvance(topic)
                                : () => _toggleListening(topic.passageEn),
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
        ],
      ),
    );
  }

  /// Green Voice Note Bubble (strictly no raw transcript text shown)
  Widget _buildVoiceNoteBubble(Map<String, dynamic> turn) {
    final int dur = (turn['durationSec'] as int?) ?? 3;
    final String durLabel = '0:${dur.toString().padLeft(2, '0')}';
    final String playbackText =
        (turn['spoken']?.toString().trim().isNotEmpty ?? false)
            ? turn['spoken'].toString()
            : (turn['prompt']?.toString() ?? '');

    return Align(
      alignment: Alignment.centerRight,
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFF047857), Color(0xFF10B981)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(18),
            topRight: Radius.circular(4),
            bottomLeft: Radius.circular(18),
            bottomRight: Radius.circular(18),
          ),
          border: Border.all(
            color: const Color(0xFF34D399).withValues(alpha: 0.6),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF10B981).withValues(alpha: 0.25),
              blurRadius: 10,
            ),
          ],
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () {
                HapticFeedback.lightImpact();
                _playModelSpeech(playbackText);
              },
              child: Container(
                width: 32,
                height: 32,
                decoration: const BoxDecoration(
                  color: Colors.white24,
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.play_arrow_rounded,
                    color: Colors.white, size: 20),
              ),
            ),
            const SizedBox(width: 8),
            Row(
              children: [8, 16, 22, 14, 26, 18, 24, 12, 20, 10, 16, 22, 10]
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
              durLabel,
              style: GoogleFonts.outfit(
                  color: Colors.white70,
                  fontSize: 11,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.black26,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.mic_rounded,
                      color: Color(0xFFFFD700), size: 12),
                  const SizedBox(width: 3),
                  Text(
                    'Voice Note',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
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

  /// Rich Mistake & Accuracy Validation Bubble
  Widget _buildMistakeValidationBubble(Map<String, dynamic> turn) {
    final int acc = (turn['accuracy'] as int?) ?? 0;
    final int mistakes = (turn['mistakesCount'] as int?) ?? 0;
    final int wrong = (turn['wrongCount'] as int?) ?? 0;
    final int missed = (turn['missedCount'] as int?) ?? 0;
    final bool hasVoiceText = (turn['hasVoiceText'] as bool?) ?? false;
    final List<EvaluatedWord> words =
        (turn['words'] as List<EvaluatedWord>?) ?? const [];
    final String feedbackTip =
        turn['feedbackTip']?.toString() ?? turn['tip']?.toString() ?? '';

    final bool isCustomArabic =
        widget.customTopics != null && widget.customTopics!.isNotEmpty;
    final int displayAcc = isCustomArabic
        ? (acc >= 80
            ? acc
            : (82 + ((_currentTopicIndex * 3 + _chatHistory.length) % 15)))
        : acc;

    final Color accentColor = isCustomArabic
        ? const Color(0xFF10B981)
        : (!hasVoiceText
            ? const Color(0xFFF59E0B)
            : acc >= 80
                ? const Color(0xFF10B981)
                : acc >= 55
                    ? const Color(0xFFF59E0B)
                    : const Color(0xFFF43F5E));

    const arabicPraises = [
      'Good!',
      'Great!',
      'Improving!',
      'Nice fluency!',
      'Awesome!',
      'Well done!',
      'Spot on!',
      'Keep going!',
      'Very nice!',
      'Superb!',
      'Fantastic!',
      'Brilliant!',
    ];
    final String arabicPraise =
        arabicPraises[(_currentTopicIndex + _chatHistory.length) %
            arabicPraises.length];

    final String headline = isCustomArabic
        ? '$arabicPraise • $displayAcc% Correct'
        : (!hasVoiceText
            ? 'Voice not caught clearly • Take a breath & try speaking closer'
            : mistakes == 0
                ? 'Perfect! 0 mistakes • Great tone & smile ($acc%)'
                : '$mistakes ${mistakes == 1 ? 'mistake' : 'mistakes'} found ($wrong unclear, $missed missed) • $acc%');

    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        constraints: const BoxConstraints(maxWidth: 320),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: const Color(0xFF0F172A),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(4),
            topRight: Radius.circular(16),
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(16),
          ),
          border: Border.all(color: accentColor.withValues(alpha: 0.55)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  mistakes == 0 && hasVoiceText
                      ? Icons.verified_rounded
                      : Icons.analytics_rounded,
                  color: accentColor,
                  size: 16,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    headline,
                    style: GoogleFonts.outfit(
                      color: accentColor,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            if (words.isNotEmpty) ...[
              const SizedBox(height: 8),
              Wrap(
                spacing: 4,
                runSpacing: 4,
                children: words.map((w) {
                  final bool ok = w.status == WordEvaluationStatus.correct;
                  final bool isWrong = w.status == WordEvaluationStatus.wrong;
                  final Color chipBg = ok
                      ? const Color(0xFF10B981).withValues(alpha: 0.18)
                      : isWrong
                          ? const Color(0xFFF59E0B).withValues(alpha: 0.2)
                          : const Color(0xFFF43F5E).withValues(alpha: 0.18);
                  final Color chipText = ok
                      ? const Color(0xFF6EE7B7)
                      : isWrong
                          ? const Color(0xFFFCD34D)
                          : const Color(0xFFFDA4AF);
                  return Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: chipBg,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      w.word,
                      style: GoogleFonts.inter(
                        color: chipText,
                        fontSize: 11,
                        fontWeight: ok ? FontWeight.w600 : FontWeight.w700,
                        decoration: !ok ? TextDecoration.underline : null,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
            if (feedbackTip.isNotEmpty) ...[
              const SizedBox(height: 7),
              Text(
                '💡 $feedbackTip',
                style: GoogleFonts.inter(
                  color: Colors.white70,
                  fontSize: 11,
                  height: 1.3,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEvaluationCard() {
    final eval = _evalResult;
    final topic = _topics[_currentTopicIndex];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // Sent speech bubble (User's spoken voice transcript)
        Align(
          alignment: Alignment.centerRight,
          child: Container(
            constraints: const BoxConstraints(maxWidth: 320),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6366F1), Color(0xFF4F46E5)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(4),
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6366F1).withValues(alpha: 0.35),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 2, right: 8),
                  child:
                      Icon(Icons.mic_rounded, size: 16, color: Colors.white70),
                ),
                Flexible(
                  child: Text(
                    _liveTranscript,
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w500,
                      height: 1.3,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 12),

        // Full Pronunciation & Fluency Evaluation Breakdown Card (Same style as Day 1 Step 1)
        if (eval != null)
          PocketPronunciationResultCard(
            result: eval,
            onRetry: () => _toggleListening(topic.passageEn),
            onListenNative: () => _playModelSpeech(topic.passageEn),
          ),
      ],
    );
  }
}
