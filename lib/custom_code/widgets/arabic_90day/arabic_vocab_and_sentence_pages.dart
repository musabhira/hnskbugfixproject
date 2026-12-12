import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:pocket_mates_app/custom_code/services/arabic_tts_text.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_step_skip_helper.dart';
import 'curriculum_data/arabic_90day_curriculum_data.dart';

Future<void> _configureArabicTts(FlutterTts tts) async {
  try {
    if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
      await tts.setSharedInstance(true);
      await tts.setIosAudioCategory(
        IosTextToSpeechAudioCategory.playback,
        [
          IosTextToSpeechAudioCategoryOptions.allowBluetooth,
          IosTextToSpeechAudioCategoryOptions.allowBluetoothA2DP,
          IosTextToSpeechAudioCategoryOptions.defaultToSpeaker,
        ],
      );
    }
    await tts.setSpeechRate(0.36);
    await tts.setVolume(1.0);
    await tts.setPitch(1.0);
  } catch (_) {}
}

/// 🔊 Speaks ONLY the pure Arabic script with the Arabic voice (never the transliteration).
Future<void> _speakSlowAranglish(FlutterTts tts, String arabic) async {
  HapticFeedback.selectionClick();
  await ArabicTtsText.speak(tts, arabic, rate: 0.36);
}

/// 📚 English-Style Arabic Vocabulary Builder
/// Shows Arabic word + Aranglish (English-phonetic) + Meaning + Example + 4-option check
class ArabicVocabBuilderPage extends StatefulWidget {
  final int day;
  final ValueChanged<int>? onStepFinished;

  const ArabicVocabBuilderPage({
    super.key,
    required this.day,
    this.onStepFinished,
  });

  static Future<void> show(
    BuildContext context, {
    required int day,
    ValueChanged<int>? onStepFinished,
  }) async {
    await Arabic90DayCurriculumData.ensureLoaded();
    if (!context.mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ArabicVocabBuilderPage(
          day: day,
          onStepFinished: onStepFinished,
        ),
      ),
    );
  }

  @override
  State<ArabicVocabBuilderPage> createState() => _ArabicVocabBuilderPageState();
}

class _ArabicVocabBuilderPageState extends State<ArabicVocabBuilderPage> {
  final FlutterTts _tts = FlutterTts();
  late final List<ArabicVocabItem> _words;
  int _idx = 0;
  List<String> _options = const [];
  String? _selected;
  bool? _isCorrect;

  @override
  void initState() {
    super.initState();
    _configureArabicTts(_tts);
    final raw = Arabic90DayCurriculumData.getVocabForDay(widget.day);
    _words = raw.take(8).toList();
    _setupRound();
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  void _setupRound() {
    if (_words.isEmpty || _idx >= _words.length) return;
    final current = _words[_idx];
    final rng = math.Random(_idx + widget.day * 17);
    final pool = _words
        .where((w) => w.wordAr != current.wordAr)
        .map((w) => w.nativeMeaning)
        .toSet()
        .toList()
      ..shuffle(rng);
    final opts = <String>[current.nativeMeaning, ...pool.take(3)]..shuffle(rng);
    _options = opts;
    _selected = null;
    _isCorrect = null;
  }

  void _pickOption(String opt) {
    if (_isCorrect == true) return;
    final current = _words[_idx];
    final ok = opt == current.nativeMeaning;
    HapticFeedback.mediumImpact();
    setState(() {
      _selected = opt;
      _isCorrect = ok;
    });
    if (ok) {
      _speakSlowAranglish(_tts, current.wordAr);
    }
  }

  void _next() {
    if (_idx + 1 < _words.length) {
      setState(() {
        _idx++;
        _setupRound();
      });
    } else {
      widget.onStepFinished?.call(widget.day);
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    const emerald = Color(0xFF10B981);
    const gold = Color(0xFFFFD700);
    if (_words.isEmpty) {
      return Scaffold(
        backgroundColor: const Color(0xFF0A0F14),
        appBar: AppBar(
          backgroundColor: const Color(0xFF0A0F14),
          foregroundColor: Colors.white,
          title: const Text('Arabic Vocabulary'),
        ),
        body: Center(
          child: ElevatedButton(
            onPressed: () {
              widget.onStepFinished?.call(widget.day);
              Navigator.of(context).pop(true);
            },
            child: const Text('Complete Step'),
          ),
        ),
      );
    }

    final current = _words[_idx];
    final progress = (_idx + 1) / _words.length;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0F14),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0F14),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          '🇸🇦 Day ${widget.day} Vocabulary',
          style: GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 16.5),
        ),
        actions: [
          PocketStepSkipHelper.buildSkipAppBarAction(
            context: context,
            day: widget.day,
            stepIndex: 5,
            stepName: 'Arabic Vocabulary',
            onSkipped: () => widget.onStepFinished?.call(widget.day),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                '${_idx + 1}/${_words.length}',
                style: GoogleFonts.outfit(
                  color: gold,
                  fontWeight: FontWeight.w800,
                  fontSize: 13.5,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 18),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 7,
                  backgroundColor: Colors.white12,
                  valueColor: const AlwaysStoppedAnimation<Color>(emerald),
                ),
              ),
              const SizedBox(height: 16),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      // Word Showcase Card (English-style clean card)
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [Color(0xFF0E2C21), Color(0xFF0F172A)],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(20),
                          border:
                              Border.all(color: emerald.withValues(alpha: 0.45)),
                        ),
                        child: Column(
                          children: [
                            Directionality(
                              textDirection: TextDirection.rtl,
                              child: Text(
                                current.wordAr,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 34,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              current.translit,
                              style: GoogleFonts.outfit(
                                color: gold,
                                fontSize: 20,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'English: ${current.meaningEn}',
                              style: GoogleFonts.inter(
                                color: Colors.white70,
                                fontSize: 12.5,
                              ),
                            ),
                            const SizedBox(height: 12),
                            ElevatedButton.icon(
                              onPressed: () =>
                                  _speakSlowAranglish(_tts, current.translit),
                              icon: const Icon(Icons.volume_up_rounded, size: 18),
                              label: Text(
                                'Listen Slowly (Aranglish)',
                                style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.w800, fontSize: 12.5),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: emerald,
                                foregroundColor: Colors.black,
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12)),
                              ),
                            ),
                            if (current.exampleAr.isNotEmpty) ...[
                              const SizedBox(height: 12),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.25),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Column(
                                  children: [
                                    Directionality(
                                      textDirection: TextDirection.rtl,
                                      child: Text(
                                        current.exampleAr,
                                        textAlign: TextAlign.center,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 15,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ),
                                    if (current.exampleMl.isNotEmpty)
                                      Text(
                                        current.exampleMl,
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.inter(
                                          color: Colors.white60,
                                          fontSize: 11.5,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ],
                          ],
                        ),
                      ),
                      const SizedBox(height: 18),
                      Text(
                        'Select the correct meaning:',
                        style: GoogleFonts.outfit(
                          color: Colors.white70,
                          fontSize: 13.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 10),
                      ..._options.map((opt) {
                        final isSel = _selected == opt;
                        final right = opt == current.nativeMeaning;
                        Color border = Colors.white12;
                        Color bg = const Color(0xFF151E2E);
                        if (isSel) {
                          border =
                              right ? emerald : const Color(0xFFEF4444);
                          bg = (right ? emerald : const Color(0xFFEF4444))
                              .withValues(alpha: 0.18);
                        }
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: InkWell(
                            onTap: () => _pickOption(opt),
                            borderRadius: BorderRadius.circular(14),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 14),
                              decoration: BoxDecoration(
                                color: bg,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: border, width: 1.3),
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      opt,
                                      style: GoogleFonts.outfit(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w700,
                                        fontSize: 14.5,
                                      ),
                                    ),
                                  ),
                                  if (isSel)
                                    Icon(
                                      right
                                          ? Icons.check_circle_rounded
                                          : Icons.cancel_rounded,
                                      color: right
                                          ? emerald
                                          : const Color(0xFFEF4444),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ),
              ),
              if (_isCorrect == true)
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: _next,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: gold,
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                    child: Text(
                      _idx + 1 < _words.length
                          ? 'Next Word ➔'
                          : 'Complete Vocabulary ✓',
                      style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w900, fontSize: 15.5),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 🧩 English-Style Arabic Sentence Builder
/// Tap word chips in order to build short Arabic sentences with Aranglish audio!
class ArabicSentenceBuilderPage extends StatefulWidget {
  final int day;
  final ValueChanged<int>? onStepFinished;

  const ArabicSentenceBuilderPage({
    super.key,
    required this.day,
    this.onStepFinished,
  });

  static Future<void> show(
    BuildContext context, {
    required int day,
    ValueChanged<int>? onStepFinished,
  }) async {
    await Arabic90DayCurriculumData.ensureLoaded();
    if (!context.mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ArabicSentenceBuilderPage(
          day: day,
          onStepFinished: onStepFinished,
        ),
      ),
    );
  }

  @override
  State<ArabicSentenceBuilderPage> createState() =>
      _ArabicSentenceBuilderPageState();
}

class _ArabicSentenceBuilderPageState extends State<ArabicSentenceBuilderPage> {
  final FlutterTts _tts = FlutterTts();
  late final List<ArabicSentenceRound> _rounds;
  int _idx = 0;
  List<String> _bank = [];
  final List<String> _built = [];
  bool? _isCorrect;

  @override
  void initState() {
    super.initState();
    _configureArabicTts(_tts);
    _rounds = Arabic90DayCurriculumData.getSentenceRoundsForDay(widget.day)
        .take(5)
        .toList();
    _setupRound();
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  void _setupRound() {
    if (_rounds.isEmpty || _idx >= _rounds.length) return;
    final r = _rounds[_idx];
    final tokens = r.tokens.isNotEmpty
        ? List<String>.from(r.tokens)
        : r.sentenceAr.split(' ').where((e) => e.trim().isNotEmpty).toList();
    tokens.shuffle(math.Random(_idx + widget.day * 31));
    _bank = tokens;
    _built.clear();
    _isCorrect = null;
  }

  void _check() {
    final r = _rounds[_idx];
    final expected = (r.tokens.isNotEmpty
            ? r.tokens
            : r.sentenceAr.split(' ').where((e) => e.trim().isNotEmpty))
        .join(' ');
    final actual = _built.join(' ');
    final ok = Arabic90DayCurriculumData.normalizeArabic(actual) ==
        Arabic90DayCurriculumData.normalizeArabic(expected);
    HapticFeedback.mediumImpact();
    setState(() => _isCorrect = ok);
    if (ok) {
      _speakSlowAranglish(_tts, r.sentenceAr);
    }
  }

  void _next() {
    if (_idx + 1 < _rounds.length) {
      setState(() {
        _idx++;
        _setupRound();
      });
    } else {
      widget.onStepFinished?.call(widget.day);
      Navigator.of(context).pop(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    const emerald = Color(0xFF10B981);
    const gold = Color(0xFFFFD700);
    if (_rounds.isEmpty) {
      return Scaffold(
        backgroundColor: const Color(0xFF0A0F14),
        appBar: AppBar(
          backgroundColor: const Color(0xFF0A0F14),
          foregroundColor: Colors.white,
          title: const Text('Arabic Sentence Builder'),
        ),
        body: Center(
          child: ElevatedButton(
            onPressed: () {
              widget.onStepFinished?.call(widget.day);
              Navigator.of(context).pop(true);
            },
            child: const Text('Complete Step'),
          ),
        ),
      );
    }

    final r = _rounds[_idx];
    final progress = (_idx + 1) / _rounds.length;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0F14),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0F14),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          '🧩 Day ${widget.day} Sentence Builder',
          style: GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 16),
        ),
        actions: [
          PocketStepSkipHelper.buildSkipAppBarAction(
            context: context,
            day: widget.day,
            stepIndex: 9,
            stepName: 'Arabic Sentence Builder',
            onSkipped: () => widget.onStepFinished?.call(widget.day),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 16),
              child: Text(
                '${_idx + 1}/${_rounds.length}',
                style: GoogleFonts.outfit(
                    color: gold, fontWeight: FontWeight.w800, fontSize: 13.5),
              ),
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 7,
                  backgroundColor: Colors.white12,
                  valueColor: const AlwaysStoppedAnimation<Color>(emerald),
                ),
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF151E2E),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: emerald.withValues(alpha: 0.45)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'BUILD THIS SENTENCE',
                      style: GoogleFonts.outfit(
                        color: emerald,
                        fontSize: 11,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      r.meaningMl.isNotEmpty ? r.meaningMl : r.meaningEn,
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    if (r.meaningEn.isNotEmpty) ...[
                      const SizedBox(height: 2),
                      Text(
                        r.meaningEn,
                        style: GoogleFonts.inter(
                            color: Colors.white60, fontSize: 12.5),
                      ),
                    ],
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Aranglish: ${r.translit}',
                            style: GoogleFonts.outfit(
                              color: gold,
                              fontWeight: FontWeight.w700,
                              fontSize: 13.5,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () =>
                              _speakSlowAranglish(_tts, r.sentenceAr),
                          icon: const Icon(Icons.volume_up_rounded,
                              color: emerald),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              // Answer Tray (RTL for Arabic)
              Container(
                constraints: const BoxConstraints(minHeight: 84),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF0E1726),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: _isCorrect == true
                        ? emerald
                        : (_isCorrect == false
                            ? const Color(0xFFEF4444)
                            : Colors.white24),
                    width: 1.4,
                  ),
                ),
                child: Directionality(
                  textDirection: TextDirection.rtl,
                  child: _built.isEmpty
                      ? Center(
                          child: Text(
                            'Tap Arabic words below in order',
                            style: GoogleFonts.inter(
                                color: Colors.white38, fontSize: 13),
                          ),
                        )
                      : Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (int i = 0; i < _built.length; i++)
                              ActionChip(
                                label: Text(
                                  _built[i],
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                backgroundColor: const Color(0xFF064E3B),
                                side: const BorderSide(color: emerald),
                                onPressed: _isCorrect == true
                                    ? null
                                    : () {
                                        setState(() {
                                          _bank.add(_built.removeAt(i));
                                          _isCorrect = null;
                                        });
                                      },
                              ),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 18),
              // Word Bank
              Expanded(
                child: SingleChildScrollView(
                  child: Directionality(
                    textDirection: TextDirection.rtl,
                    child: Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      alignment: WrapAlignment.center,
                      children: [
                        for (int i = 0; i < _bank.length; i++)
                          ActionChip(
                            label: Text(
                              _bank[i],
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 16.5,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            backgroundColor: const Color(0xFF1E293B),
                            side: const BorderSide(color: Colors.white24),
                            onPressed: () {
                              HapticFeedback.selectionClick();
                              setState(() {
                                _built.add(_bank.removeAt(i));
                                _isCorrect = null;
                              });
                            },
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              if (_isCorrect == false)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: Text(
                    'Try swapping the word order! Hint: ${r.translit}',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                        color: const Color(0xFFFCA5A5), fontSize: 12.5),
                  ),
                ),
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: _isCorrect == true
                      ? _next
                      : (_built.isEmpty ? null : _check),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isCorrect == true ? gold : emerald,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  child: Text(
                    _isCorrect == true
                        ? (_idx + 1 < _rounds.length
                            ? 'Next Sentence ➔'
                            : 'Complete Builder ✓')
                        : 'Check Sentence',
                    style: GoogleFonts.outfit(
                        fontWeight: FontWeight.w900, fontSize: 15.5),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 🎙️ Spoken Arabic & Slow Aranglish Listening Practice
class ArabicSpokenPracticePage extends StatefulWidget {
  final int day;
  final ValueChanged<int>? onStepFinished;

  const ArabicSpokenPracticePage({
    super.key,
    required this.day,
    this.onStepFinished,
  });

  static Future<void> show(
    BuildContext context, {
    required int day,
    ValueChanged<int>? onStepFinished,
  }) async {
    await Arabic90DayCurriculumData.ensureLoaded();
    if (!context.mounted) return;
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ArabicSpokenPracticePage(
          day: day,
          onStepFinished: onStepFinished,
        ),
      ),
    );
  }

  @override
  State<ArabicSpokenPracticePage> createState() =>
      _ArabicSpokenPracticePageState();
}

class _ArabicSpokenPracticePageState extends State<ArabicSpokenPracticePage> {
  final FlutterTts _tts = FlutterTts();
  late final List<ArabicSpokenLine> _lines;
  int _idx = 0;

  @override
  void initState() {
    super.initState();
    _configureArabicTts(_tts);
    _lines = Arabic90DayCurriculumData.getSpokenLinesForDay(widget.day)
        .take(6)
        .toList();
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const emerald = Color(0xFF10B981);
    const gold = Color(0xFFFFD700);
    if (_lines.isEmpty) {
      return Scaffold(
        backgroundColor: const Color(0xFF0A0F14),
        appBar: AppBar(
          backgroundColor: const Color(0xFF0A0F14),
          foregroundColor: Colors.white,
          title: const Text('Arabic Speaking'),
        ),
        body: Center(
          child: ElevatedButton(
            onPressed: () {
              widget.onStepFinished?.call(widget.day);
              Navigator.of(context).pop(true);
            },
            child: const Text('Complete Step'),
          ),
        ),
      );
    }

    final item = _lines[_idx];
    return Scaffold(
      backgroundColor: const Color(0xFF0A0F14),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0F14),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          '🎙️ Day ${widget.day} Spoken Arabic',
          style: GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 16),
        ),
        actions: [
          PocketStepSkipHelper.buildSkipAppBarAction(
            context: context,
            day: widget.day,
            stepIndex: 14,
            stepName: 'Arabic Spoken Practice',
            onSkipped: () => widget.onStepFinished?.call(widget.day),
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
          child: Column(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: (_idx + 1) / _lines.length,
                  minHeight: 7,
                  backgroundColor: Colors.white12,
                  valueColor: const AlwaysStoppedAnimation<Color>(emerald),
                ),
              ),
              const Spacer(),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0E2C21), Color(0xFF151E2E)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: emerald.withValues(alpha: 0.45)),
                ),
                child: Column(
                  children: [
                    if (item.situation.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: gold.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          item.situation,
                          style: GoogleFonts.outfit(
                            color: gold,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    const SizedBox(height: 16),
                    Directionality(
                      textDirection: TextDirection.rtl,
                      child: Text(
                        item.arabic,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      item.translit,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.outfit(
                        color: gold,
                        fontSize: 19,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      item.malayalam.isNotEmpty
                          ? '${item.malayalam}\n(${item.english})'
                          : item.english,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                        color: Colors.white70,
                        fontSize: 13.5,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () =>
                          _speakSlowAranglish(_tts, item.arabic),
                      icon: const Icon(Icons.volume_up_rounded),
                      label: Text(
                        'Listen & Repeat (Slow Aranglish)',
                        style: GoogleFonts.outfit(fontWeight: FontWeight.w800),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: emerald,
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: () {
                    if (_idx + 1 < _lines.length) {
                      setState(() => _idx++);
                    } else {
                      widget.onStepFinished?.call(widget.day);
                      Navigator.of(context).pop(true);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: gold,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  child: Text(
                    _idx + 1 < _lines.length
                        ? 'Next Phrase ➔'
                        : 'Complete Spoken Practice ✓',
                    style: GoogleFonts.outfit(
                        fontWeight: FontWeight.w900, fontSize: 15.5),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
