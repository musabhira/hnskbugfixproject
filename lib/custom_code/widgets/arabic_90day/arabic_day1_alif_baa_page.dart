import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:pocket_mates_app/custom_code/services/arabic_tts_text.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_audio_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_language_service.dart';
import 'curriculum_data/arabic_90day_curriculum_data.dart';

/// 🎈 Arabic Day 1 — Step 1: Alif–Baa Balloon & Mic Game (Alif ا → Yaa ي)
/// Minimalist game UI matching English Day 1 Phonics:
/// - Floating Balloon displays the current Arabic letter
/// - Play Sound speaks clear phonetic pronunciation (works on iOS & Android)
/// - Mic button immediately pauses BGM, listens without strict validation,
///   and ticks ✓ through all 28 letters up to Yaa
/// - Scrollable 28-letter Alif–Baa strip at the bottom for instant tap-to-hear
class ArabicDay1AlifBaaPage extends StatefulWidget {
  final VoidCallback? onComplete;
  const ArabicDay1AlifBaaPage({super.key, this.onComplete});

  static Future<void> show(
    BuildContext context, {
    String? userId,
    ValueChanged<int>? onStepFinished,
  }) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ArabicDay1AlifBaaPage(
          onComplete: () => onStepFinished?.call(1),
        ),
      ),
    );
  }

  @override
  State<ArabicDay1AlifBaaPage> createState() => _ArabicDay1AlifBaaPageState();
}

class _ArabicDay1AlifBaaPageState extends State<ArabicDay1AlifBaaPage>
    with TickerProviderStateMixin {
  final FlutterTts _tts = FlutterTts();
  final stt.SpeechToText _speech = stt.SpeechToText();
  final ScrollController _stripScrollCtrl = ScrollController();

  bool _ready = Arabic90DayCurriculumData.isLoaded;
  int _currentIndex = 0;
  final Set<int> _tickedIndices = {};
  bool _isPlayingAudio = false;
  bool _isListening = false;
  bool _speechAvailable = false;
  String _spokenPreview = '';
  double _balloonScale = 1.0;
  bool _completedTriggered = false;

  Timer? _listenTimeoutTimer;
  late final AnimationController _floatCtrl;
  late final Animation<double> _floatOffset;
  late final AnimationController _pulseCtrl;
  late final Animation<double> _pulseScale;

  static const List<Color> _balloonPalette = [
    Color(0xFF0EA5E9),
    Color(0xFF10B981),
    Color(0xFFF59E0B),
    Color(0xFF8B5CF6),
    Color(0xFFEC4899),
    Color(0xFF06B6D4),
  ];

  @override
  void initState() {
    super.initState();
    _floatCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
    _floatOffset = Tween<double>(begin: -7.0, end: 7.0).animate(
      CurvedAnimation(parent: _floatCtrl, curve: Curves.easeInOut),
    );

    _pulseCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 850),
    )..repeat(reverse: true);
    _pulseScale = Tween<double>(begin: 0.96, end: 1.05).animate(
      CurvedAnimation(parent: _pulseCtrl, curve: Curves.easeInOut),
    );

    _initTts();
    if (!_ready) {
      Arabic90DayCurriculumData.ensureLoaded().then((_) {
        if (mounted) setState(() => _ready = true);
      });
    }
  }

  Future<void> _initTts() async {
    try {
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
        await _tts.setSharedInstance(true);
        await _tts.setIosAudioCategory(
          IosTextToSpeechAudioCategory.playback,
          [
            IosTextToSpeechAudioCategoryOptions.allowBluetooth,
            IosTextToSpeechAudioCategoryOptions.allowBluetoothA2DP,
            IosTextToSpeechAudioCategoryOptions.defaultToSpeaker,
          ],
        );
      }
      await _tts.setLanguage('en-IN');
      await _tts.setSpeechRate(0.38);
      await _tts.setPitch(1.0);
      await _tts.setVolume(1.0);
      _tts.setCompletionHandler(() {
        if (mounted) setState(() => _isPlayingAudio = false);
      });
      _tts.setErrorHandler((_) {
        if (mounted) setState(() => _isPlayingAudio = false);
      });
    } catch (_) {}
  }

  @override
  void dispose() {
    _listenTimeoutTimer?.cancel();
    _speech.stop();
    _tts.stop();
    _stripScrollCtrl.dispose();
    _floatCtrl.dispose();
    _pulseCtrl.dispose();
    super.dispose();
  }

  List<ArabicLetterInfo> get _letters => Arabic90DayCurriculumData.alphabet28;

  ArabicLetterInfo? get _currentLetter {
    if (_letters.isEmpty) return null;
    return _letters[_currentIndex.clamp(0, _letters.length - 1)];
  }

  void _bounceBalloon() {
    setState(() => _balloonScale = 1.12);
    Future.delayed(const Duration(milliseconds: 140), () {
      if (mounted) setState(() => _balloonScale = 1.0);
    });
  }

  /// Speaks the clean phonetic letter name (e.g. "Alif", "Baa", "Taa")
  /// using English phonetic TTS so iOS and Android both pronounce it reliably.
  Future<void> _speakLetter(ArabicLetterInfo info) async {
    HapticFeedback.selectionClick();
    _bounceBalloon();
    try {
      if (mounted) setState(() => _isPlayingAudio = true);
      await _tts.stop();
      // Real Arabic letter name (e.g. أَلِف) via the Arabic voice, not English phonetics.
      await ArabicTtsText.speak(_tts, info.nameAr.isNotEmpty ? info.nameAr : info.letter,
          rate: 0.36);
    } catch (_) {
      if (mounted) setState(() => _isPlayingAudio = false);
    }
  }

  Future<void> _toggleMicAndSay() async {
    HapticFeedback.mediumImpact();
    // 🔇 Immediately pause background music on ANY mic tap
    await PocketGameAudioService.instance.pause();

    if (_isListening) {
      await _finishListeningAndTick();
      return;
    }

    await _tts.stop();
    if (mounted) setState(() => _isPlayingAudio = false);

    if (!_speechAvailable) {
      try {
        _speechAvailable = await _speech.initialize(
          onStatus: (status) {
            if ((status == 'done' || status == 'notListening') &&
                mounted &&
                _isListening) {
              _finishListeningAndTick();
            }
          },
          onError: (_) {
            if (mounted && _isListening) {
              _finishListeningAndTick();
            }
          },
        );
      } catch (_) {
        _speechAvailable = false;
      }
    }

    if (!mounted) return;
    setState(() {
      _isListening = true;
      _spokenPreview = '';
    });

    _listenTimeoutTimer?.cancel();
    _listenTimeoutTimer = Timer(
      Duration(milliseconds: _speechAvailable ? 3200 : 1400),
      () {
        if (mounted && _isListening) {
          _finishListeningAndTick();
        }
      },
    );

    if (_speechAvailable) {
      try {
        await _speech.listen(
          listenOptions: stt.SpeechListenOptions(
            listenFor: const Duration(seconds: 4),
            pauseFor: const Duration(milliseconds: 1200),
          ),
          onResult: (result) {
            if (!mounted) return;
            setState(() => _spokenPreview = result.recognizedWords);
            if (result.finalResult || result.recognizedWords.trim().isNotEmpty) {
              _listenTimeoutTimer?.cancel();
              Future.delayed(const Duration(milliseconds: 350), () {
                if (mounted && _isListening) {
                  _finishListeningAndTick();
                }
              });
            }
          },
        );
      } catch (_) {
        // Fallback: timed pulse will auto-tick cleanly without blocking learner
      }
    }
  }

  Future<void> _finishListeningAndTick() async {
    _listenTimeoutTimer?.cancel();
    try {
      if (_speechAvailable) {
        await _speech.stop();
      }
    } catch (_) {}
    if (!mounted) return;
    setState(() => _isListening = false);
    _tickCurrentAndAdvance();
  }

  void _tickCurrentAndAdvance() {
    if (_letters.isEmpty) return;
    HapticFeedback.lightImpact();
    PocketGameAudioService.instance.playCorrectSound();

    setState(() {
      _tickedIndices.add(_currentIndex);
    });

    if (_currentIndex < _letters.length - 1) {
      Future.delayed(const Duration(milliseconds: 260), () {
        if (!mounted) return;
        _selectLetterIndex(_currentIndex + 1, autoSpeak: false);
      });
    } else {
      _completeStepIfReady();
    }
  }

  void _selectLetterIndex(int idx, {bool autoSpeak = true}) {
    if (_letters.isEmpty) return;
    final clamped = idx.clamp(0, _letters.length - 1);
    setState(() {
      _currentIndex = clamped;
      _spokenPreview = '';
    });
    _scrollStripTo(clamped);
    if (autoSpeak) {
      _speakLetter(_letters[clamped]);
    }
  }

  void _scrollStripTo(int idx) {
    if (!_stripScrollCtrl.hasClients) return;
    final target = (idx * 62.0) - 120.0;
    _stripScrollCtrl.animateTo(
      target.clamp(0.0, _stripScrollCtrl.position.maxScrollExtent),
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOut,
    );
  }

  void _completeStepIfReady() {
    if (_completedTriggered) return;
    _completedTriggered = true;
    PocketGameAudioService.instance.playVictorySfx();
    widget.onComplete?.call();

    final isMl = PocketLanguageService.isMalayalam;
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0F172A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: Color(0xFF10B981), width: 1.5),
        ),
        title: Text(
          isMl ? '🎉 അലിഫ് മുതൽ യാ വരെ പൂർത്തിയായി!' : '🎉 Alif to Yaa Complete!',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: 18,
          ),
          textAlign: TextAlign.center,
        ),
        content: Text(
          isMl
              ? '28 അറബി അക്ഷരങ്ങളും നിങ്ങൾ മനോഹരമായി പ്രാക്ടീസ് ചെയ്തു. അടുത്ത സ്റ്റെപ്പിലേക്ക് പോകാം!'
              : 'You practiced all 28 Arabic letters from Alif to Yaa. Ready for the next step!',
          style: GoogleFonts.inter(color: Colors.white70, fontSize: 13.5),
          textAlign: TextAlign.center,
        ),
        actionsAlignment: MainAxisAlignment.center,
        actions: [
          ElevatedButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              if (mounted) Navigator.of(context).pop();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF10B981),
              foregroundColor: Colors.black,
              shape: const StadiumBorder(),
              padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 12),
            ),
            child: Text(
              isMl ? 'തുടരുക (+100 XP)' : 'CONTINUE (+100 XP)',
              style: GoogleFonts.outfit(fontWeight: FontWeight.w900),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMl = PocketLanguageService.isMalayalam;
    final letters = _letters;
    final item = _currentLetter;
    final balloonColor = _balloonPalette[_currentIndex % _balloonPalette.length];
    final isTicked = _tickedIndices.contains(_currentIndex);
    final progress = letters.isEmpty ? 0.0 : _tickedIndices.length / letters.length;

    return Scaffold(
      backgroundColor: const Color(0xFF0B1220),
      bottomNavigationBar: const SafeArea(
        top: false,
        child: PocketBannerAdWidget(margin: EdgeInsets.zero),
      ),
      body: SafeArea(
        child: !_ready || item == null
            ? const Center(
                child: CircularProgressIndicator(color: Color(0xFFFFB300)),
              )
            : Column(
                children: [
                  // 1. Minimalist Game Header + Progress Bar
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 8, 14, 4),
                    child: Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(Icons.close_rounded,
                              color: Colors.white70),
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Alif – Baa (${_currentIndex + 1}/${letters.length})',
                                    style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 15,
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF10B981)
                                          .withValues(alpha: 0.18),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      '✓ ${_tickedIndices.length}/${letters.length}',
                                      style: GoogleFonts.outfit(
                                        color: const Color(0xFF34D399),
                                        fontWeight: FontWeight.w800,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(6),
                                child: LinearProgressIndicator(
                                  value: progress,
                                  minHeight: 6,
                                  backgroundColor: Colors.white12,
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                    Color(0xFF10B981),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 2. Center Balloon & Mic Game Stage
                  Expanded(
                    child: Stack(
                      children: [
                        Center(
                          child: SingleChildScrollView(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 28, vertical: 10),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // 🎈 Floating Balloon with Arabic Letter
                                AnimatedBuilder(
                                  animation: _floatOffset,
                                  builder: (context, child) =>
                                      Transform.translate(
                                    offset: Offset(0, _floatOffset.value),
                                    child: child,
                                  ),
                                  child: GestureDetector(
                                    onTap: () => _speakLetter(item),
                                    child: AnimatedScale(
                                      scale: _balloonScale,
                                      duration:
                                          const Duration(milliseconds: 140),
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Stack(
                                            alignment: Alignment.topRight,
                                            children: [
                                              Container(
                                                width: 158,
                                                height: 176,
                                                decoration: BoxDecoration(
                                                  gradient: RadialGradient(
                                                    center:
                                                        const Alignment(-0.3, -0.35),
                                                    radius: 0.9,
                                                    colors: [
                                                      Colors.white
                                                          .withValues(alpha: 0.35),
                                                      balloonColor,
                                                      balloonColor
                                                          .withValues(alpha: 0.78),
                                                    ],
                                                  ),
                                                  borderRadius:
                                                      const BorderRadius.all(
                                                    Radius.elliptical(158, 176),
                                                  ),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: balloonColor
                                                          .withValues(alpha: 0.45),
                                                      blurRadius: 28,
                                                      spreadRadius: 2,
                                                    ),
                                                  ],
                                                  border: Border.all(
                                                    color: Colors.white
                                                        .withValues(alpha: 0.3),
                                                    width: 2,
                                                  ),
                                                ),
                                                child: Center(
                                                  child: Text(
                                                    item.letter,
                                                    style: GoogleFonts.amiri(
                                                      color: Colors.white,
                                                      fontSize: 82,
                                                      fontWeight: FontWeight.bold,
                                                      height: 1.1,
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              if (isTicked)
                                                Container(
                                                  margin:
                                                      const EdgeInsets.all(8),
                                                  padding:
                                                      const EdgeInsets.all(5),
                                                  decoration:
                                                      const BoxDecoration(
                                                    color: Color(0xFF10B981),
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: const Icon(
                                                    Icons.check_rounded,
                                                    color: Colors.white,
                                                    size: 18,
                                                  ),
                                                ),
                                            ],
                                          ),
                                          // Balloon knot + string
                                          Container(
                                            width: 12,
                                            height: 8,
                                            decoration: BoxDecoration(
                                              color: balloonColor,
                                              borderRadius:
                                                  BorderRadius.circular(3),
                                            ),
                                          ),
                                          Container(
                                            width: 2,
                                            height: 22,
                                            color: Colors.white30,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 6),

                                // Letter Name in Native Language + Phonetic Hint
                                Text(
                                  isMl && item.nameMl.isNotEmpty
                                      ? '${item.nameMl}  (${item.nameEn})'
                                      : item.nameEn,
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  isMl
                                      ? 'മൈക്ക് ടാപ്പ് ചെയ്ത് "${item.nameMl}" എന്ന് പറയൂ, എന്നിട്ട് ടിക്ക് ചെയ്യൂ'
                                      : 'Tap the mic and say "${item.nameEn}", then tick ✓',
                                  textAlign: TextAlign.center,
                                  style: GoogleFonts.inter(
                                    color: Colors.white70,
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),

                                const SizedBox(height: 18),

                                // 🔊 Play Sound Button
                                ScaleTransition(
                                  scale: _isPlayingAudio
                                      ? _pulseScale
                                      : const AlwaysStoppedAnimation(1.0),
                                  child: ElevatedButton.icon(
                                    onPressed: () => _speakLetter(item),
                                    icon: Icon(
                                      _isPlayingAudio
                                          ? Icons.graphic_eq_rounded
                                          : Icons.volume_up_rounded,
                                      color: const Color(0xFF0F172A),
                                      size: 20,
                                    ),
                                    label: Text(
                                      _isPlayingAudio
                                          ? 'PLAYING...'
                                          : (isMl ? 'കേൾക്കൂ (SOUND)' : 'PLAY SOUND'),
                                      style: GoogleFonts.outfit(
                                        color: const Color(0xFF0F172A),
                                        fontWeight: FontWeight.w900,
                                        fontSize: 13.5,
                                      ),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFFFB300),
                                      shape: const StadiumBorder(),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 26, vertical: 12),
                                      elevation: 0,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 16),

                                // 🎙️ Mic Button + Instant Tick Button
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    ScaleTransition(
                                      scale: _isListening
                                          ? _pulseScale
                                          : const AlwaysStoppedAnimation(1.0),
                                      child: ElevatedButton.icon(
                                        onPressed: _toggleMicAndSay,
                                        icon: Icon(
                                          _isListening
                                              ? Icons.mic_rounded
                                              : Icons.mic_none_rounded,
                                          color: Colors.white,
                                          size: 22,
                                        ),
                                        label: Text(
                                          _isListening
                                              ? (isMl
                                                  ? 'കേൾക്കുന്നു...'
                                                  : 'LISTENING...')
                                              : (isMl
                                                  ? 'മൈക്ക് ഓൺ'
                                                  : 'TAP MIC'),
                                          style: GoogleFonts.outfit(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w800,
                                            fontSize: 13.5,
                                          ),
                                        ),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: _isListening
                                              ? const Color(0xFFEF4444)
                                              : const Color(0xFF2563EB),
                                          shape: const StadiumBorder(),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 20, vertical: 13),
                                          elevation: 4,
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    ElevatedButton.icon(
                                      onPressed: _tickCurrentAndAdvance,
                                      icon: const Icon(
                                        Icons.check_circle_rounded,
                                        color: Color(0xFF0F172A),
                                        size: 20,
                                      ),
                                      label: Text(
                                        _currentIndex == letters.length - 1
                                            ? (isMl ? 'പൂർത്തിയാക്കൂ' : 'FINISH')
                                            : (isMl ? 'ടിക്ക് ✓' : 'TICK ✓'),
                                        style: GoogleFonts.outfit(
                                          color: const Color(0xFF0F172A),
                                          fontWeight: FontWeight.w900,
                                          fontSize: 13.5,
                                        ),
                                      ),
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            const Color(0xFF10B981),
                                        shape: const StadiumBorder(),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 20, vertical: 13),
                                        elevation: 4,
                                      ),
                                    ),
                                  ],
                                ),

                                if (_spokenPreview.trim().isNotEmpty) ...[
                                  const SizedBox(height: 8),
                                  Text(
                                    '🎙️ "$_spokenPreview"',
                                    style: GoogleFonts.inter(
                                      color: const Color(0xFF34D399),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),

                        // Left Prev Arrow
                        if (_currentIndex > 0)
                          Positioned(
                            left: 4,
                            top: 0,
                            bottom: 0,
                            child: Center(
                              child: IconButton(
                                onPressed: () => _selectLetterIndex(
                                    _currentIndex - 1,
                                    autoSpeak: false),
                                icon: const Icon(
                                  Icons.arrow_back_ios_new_rounded,
                                  color: Colors.white54,
                                  size: 20,
                                ),
                              ),
                            ),
                          ),

                        // Right Next Arrow
                        Positioned(
                          right: 4,
                          top: 0,
                          bottom: 0,
                          child: Center(
                            child: IconButton(
                              onPressed: () {
                                if (_currentIndex < letters.length - 1) {
                                  _selectLetterIndex(_currentIndex + 1,
                                      autoSpeak: false);
                                } else {
                                  _completeStepIfReady();
                                }
                              },
                              icon: Icon(
                                _currentIndex < letters.length - 1
                                    ? Icons.arrow_forward_ios_rounded
                                    : Icons.check_rounded,
                                color: _currentIndex < letters.length - 1
                                    ? const Color(0xFFFFB300)
                                    : const Color(0xFF10B981),
                                size: 22,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 3. Bottom Tap-to-Hear Alif–Baa 28-Letter Quick Strip
                  Container(
                    height: 76,
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: const BoxDecoration(
                      color: Color(0xFF111827),
                      border: Border(
                        top: BorderSide(color: Colors.white10),
                      ),
                    ),
                    child: ListView.separated(
                      controller: _stripScrollCtrl,
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      itemCount: letters.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (context, idx) {
                        final l = letters[idx];
                        final selected = idx == _currentIndex;
                        final done = _tickedIndices.contains(idx);
                        return GestureDetector(
                          onTap: () => _selectLetterIndex(idx, autoSpeak: true),
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 180),
                            width: 54,
                            decoration: BoxDecoration(
                              color: selected
                                  ? const Color(0xFFFFB300)
                                  : done
                                      ? const Color(0xFF10B981)
                                          .withValues(alpha: 0.22)
                                      : const Color(0xFF1E293B),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: selected
                                    ? Colors.white
                                    : done
                                        ? const Color(0xFF10B981)
                                        : Colors.white12,
                                width: selected ? 1.8 : 1.0,
                              ),
                            ),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      l.letter,
                                      style: GoogleFonts.amiri(
                                        color: selected
                                            ? const Color(0xFF0F172A)
                                            : Colors.white,
                                        fontSize: 24,
                                        fontWeight: FontWeight.bold,
                                        height: 1.0,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      l.nameEn,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.outfit(
                                        color: selected
                                            ? const Color(0xFF0F172A)
                                            : Colors.white60,
                                        fontSize: 9.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                                if (done && !selected)
                                  const Positioned(
                                    top: 3,
                                    right: 4,
                                    child: Icon(
                                      Icons.check_circle_rounded,
                                      color: Color(0xFF34D399),
                                      size: 12,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
