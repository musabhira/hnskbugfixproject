import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'curriculum_data/arabic_90day_curriculum_data.dart';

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
    with SingleTickerProviderStateMixin {
  late final TabController _tabCtrl;
  final FlutterTts _tts = FlutterTts();

  int _selectedLetterIdx = 0;
  int _drawLetterIdx = 0;
  final List<List<Offset>> _strokes = [];
  List<Offset> _currentStroke = [];

  // Sound Pop Game state
  bool _ready = Arabic90DayCurriculumData.isLoaded;
  bool _usePhoneticVoice = true; // Manglish / Phonetic EN default for clear iOS/Android playback
  int _gameScore = 0;
  int _gameRound = 0;
  ArabicLetterInfo? _targetLetter;
  List<ArabicLetterInfo> _options = const [];
  String? _gameFeedback;

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 4, vsync: this);
    _initTts();
    if (_ready) {
      _setupGameRound();
    } else {
      Arabic90DayCurriculumData.ensureLoaded().then((_) {
        if (!mounted) return;
        setState(() {
          _ready = true;
          _setupGameRound();
        });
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
      await _tts.setLanguage('ar-SA');
      await _tts.setSpeechRate(0.42);
      await _tts.setPitch(1.0);
      await _tts.setVolume(1.0);
    } catch (_) {}
  }

  Future<void> _speak(String arText, {String? phoneticText}) async {
    HapticFeedback.selectionClick();
    try {
      await _tts.stop();
      if (_usePhoneticVoice &&
          phoneticText != null &&
          phoneticText.trim().isNotEmpty) {
        await _tts.setLanguage('en-IN');
        await _tts.setSpeechRate(0.36);
        await _tts.speak(phoneticText.trim());
      } else {
        await _tts.setLanguage('ar-SA');
        await _tts.setSpeechRate(0.42);
        await _tts.speak(arText);
      }
    } catch (_) {}
  }

  void _setupGameRound() {
    final all = Arabic90DayCurriculumData.alphabet28;
    if (all.isEmpty) return;
    final rng = math.Random();
    _targetLetter = all[rng.nextInt(all.length)];
    final pool = List<ArabicLetterInfo>.from(all)..remove(_targetLetter);
    pool.shuffle(rng);
    _options = [_targetLetter!, ...pool.take(3)]..shuffle(rng);
    _gameFeedback = null;
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const emerald = Color(0xFF10B981);
    const gold = Color(0xFFFFCE00);

    return Scaffold(
      backgroundColor: const Color(0xFF07110E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1C16),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          '🇸🇦 Day 1: Alif-Baa (28 Letters)',
          style: GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 16),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() => _usePhoneticVoice = !_usePhoneticVoice);
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: _usePhoneticVoice
                      ? emerald.withValues(alpha: 0.22)
                      : gold.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: _usePhoneticVoice ? emerald : gold,
                  ),
                ),
                child: Text(
                  _usePhoneticVoice ? '🗣️ Phonetic' : '🇸🇦 Arabic',
                  style: GoogleFonts.outfit(
                    color: _usePhoneticVoice ? emerald : gold,
                    fontWeight: FontWeight.w800,
                    fontSize: 11.5,
                  ),
                ),
              ),
            ),
          ),
        ],
        bottom: TabBar(
          controller: _tabCtrl,
          indicatorColor: gold,
          labelColor: gold,
          unselectedLabelColor: Colors.white60,
          labelStyle:
              GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 11.5),
          tabs: const [
            Tab(text: 'Alif-Baa'),
            Tab(text: 'Harakat & 1-20'),
            Tab(text: 'Sound Game'),
            Tab(text: 'Draw'),
          ],
        ),
      ),
      body: !_ready
          ? Center(child: CircularProgressIndicator(color: emerald))
          : TabBarView(
        controller: _tabCtrl,
        children: [
          _buildAlphabetTab(emerald, gold),
          _buildHarakatNumbersTab(emerald, gold),
          _buildSoundGameTab(emerald, gold),
          _buildDrawingTab(emerald, gold),
        ],
      ),
    );
  }

  Widget _buildAlphabetTab(Color emerald, Color gold) {
    final letters = Arabic90DayCurriculumData.alphabet28;
    final current = letters[_selectedLetterIdx];

    return Column(
      children: [
        Container(
          margin: const EdgeInsets.all(14),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF0E2C21), Color(0xFF091B15)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: emerald.withValues(alpha: 0.45)),
          ),
          child: Column(
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => _speak(current.nameAr, phoneticText: current.nameEn),
                    child: Container(
                      width: 78,
                      height: 78,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.35),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(color: gold.withValues(alpha: 0.6)),
                      ),
                      child: Text(
                        current.letter,
                        style: TextStyle(
                          color: gold,
                          fontSize: 42,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(
                              '${current.nameEn} (${current.nameAr})',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
                              ),
                            ),
                            const Spacer(),
                            IconButton(
                              onPressed: () => _speak(
                                '${current.nameAr} ... ${current.exampleWord}',
                                phoneticText:
                                    '${current.nameEn}, ${current.exampleTranslit}',
                              ),
                              icon: Icon(Icons.volume_up_rounded, color: emerald),
                            ),
                          ],
                        ),
                        Text(
                          '${current.nameMl} • Sound: ${current.sound}',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 12.5,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 9, vertical: 4),
                          decoration: BoxDecoration(
                            color: current.connectsNext
                                ? emerald.withValues(alpha: 0.16)
                                : Colors.orange.withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            current.connectsNext
                                ? '🔗 Connects both sides'
                                : '⚠️ Non-connector (വലത് മാത്രം ചേരും)',
                            style: GoogleFonts.outfit(
                              color: current.connectsNext
                                  ? emerald
                                  : Colors.orangeAccent,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _formBox('Final', current.finalForm),
                  const SizedBox(width: 8),
                  _formBox('Medial', current.medial),
                  const SizedBox(width: 8),
                  _formBox('Initial', current.initial),
                  const SizedBox(width: 8),
                  _formBox('Isolated', current.letter),
                ],
              ),
              const SizedBox(height: 10),
              InkWell(
                onTap: () => _speak(current.exampleWord,
                    phoneticText: current.exampleTranslit),
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.28),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '${current.exampleTranslit} — ${current.exampleMeaningMl}',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12.5,
                        ),
                      ),
                      Text(
                        current.exampleWord,
                        style: TextStyle(
                          color: gold,
                          fontWeight: FontWeight.w800,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 8,
                crossAxisSpacing: 8,
                childAspectRatio: 1.05,
              ),
              itemCount: letters.length,
              itemBuilder: (context, i) {
                final item = letters[i];
                final selected = i == _selectedLetterIdx;
                return InkWell(
                  onTap: () {
                    setState(() => _selectedLetterIdx = i);
                    _speak(item.nameAr, phoneticText: item.nameEn);
                  },
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    decoration: BoxDecoration(
                      color: selected
                          ? emerald.withValues(alpha: 0.22)
                          : const Color(0xFF0E1D18),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: selected ? gold : Colors.white12,
                        width: selected ? 1.6 : 1,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          item.letter,
                          style: TextStyle(
                            color: selected ? gold : Colors.white,
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        Text(
                          item.nameEn,
                          style: GoogleFonts.outfit(
                            color: Colors.white70,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _formBox(String label, String form) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.28),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: Colors.white12),
        ),
        child: Column(
          children: [
            Text(
              form,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              label,
              style: GoogleFonts.outfit(color: Colors.white54, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHarakatNumbersTab(Color emerald, Color gold) {
    return ListView(
      padding: const EdgeInsets.all(14),
      children: [
        Text(
          '🎵 Harakat (സ്വരചിഹ്നങ്ങൾ)',
          style: GoogleFonts.outfit(
            color: gold,
            fontWeight: FontWeight.w800,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 8),
        ...Arabic90DayCurriculumData.harakatList.map((h) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: InkWell(
                onTap: () => _speak(h.exampleWithBaa, phoneticText: h.exampleSound),
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0E1D18),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: emerald.withValues(alpha: 0.3)),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 54,
                        height: 54,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.35),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          h.exampleWithBaa,
                          style: TextStyle(
                            color: gold,
                            fontSize: 26,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${h.nameEn} (${h.exampleSound}) • ${h.nameMl}',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 13.5,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              h.noteMl,
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(Icons.volume_up_rounded, color: emerald),
                    ],
                  ),
                ),
              ),
            )),
        const SizedBox(height: 14),
        Text(
          '🔢 Numbers 1–20 (١ – ٢٠)',
          style: GoogleFonts.outfit(
            color: gold,
            fontWeight: FontWeight.w800,
            fontSize: 15,
          ),
        ),
        const SizedBox(height: 8),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 8,
            crossAxisSpacing: 8,
            childAspectRatio: 2.35,
          ),
          itemCount: Arabic90DayCurriculumData.numbers1To20.length,
          itemBuilder: (context, i) {
            final n = Arabic90DayCurriculumData.numbers1To20[i];
            return InkWell(
              onTap: () => _speak(n.wordAr, phoneticText: n.translit),
              borderRadius: BorderRadius.circular(12),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF0E1D18),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white12),
                ),
                child: Row(
                  children: [
                    Text(
                      '${n.value} (${n.numeralAr})',
                      style: GoogleFonts.outfit(
                        color: gold,
                        fontWeight: FontWeight.w900,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            n.wordAr,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            '${n.translit} • ${n.meaningMl}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white60,
                              fontSize: 10.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _buildSoundGameTab(Color emerald, Color gold) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Score: $_gameScore • Round ${_gameRound + 1}',
            style: GoogleFonts.outfit(
              color: gold,
              fontWeight: FontWeight.w800,
              fontSize: 15,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: _targetLetter == null
                ? null
                : () => _speak(_targetLetter!.nameAr,
                    phoneticText: _targetLetter!.nameEn),
            icon: const Icon(Icons.volume_up_rounded),
            label: Text(
              'Play Letter Sound (${_targetLetter?.nameEn ?? ''})',
              style: GoogleFonts.outfit(fontWeight: FontWeight.w800),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: emerald,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            'ശരിയായ അറബി അക്ഷരം തിരഞ്ഞെടുക്കുക (${_targetLetter?.nameMl ?? ''})',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 20),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.4,
            ),
            itemCount: _options.length,
            itemBuilder: (context, i) {
              final opt = _options[i];
              return InkWell(
                onTap: () {
                  final target = _targetLetter;
                  if (target == null) return;
                  final ok = opt.letter == target.letter;
                  setState(() {
                    if (ok) {
                      _gameScore += 10;
                      _gameFeedback = '✅ ശരി! ${opt.nameEn} (${opt.nameAr})';
                    } else {
                      _gameFeedback =
                          '❌ തെറ്റ്! ശരി: ${target.letter} (${target.nameEn})';
                    }
                  });
                  _speak(target.nameAr, phoneticText: target.nameEn);
                  Future.delayed(const Duration(milliseconds: 900), () {
                    if (!mounted) return;
                    setState(() {
                      _gameRound++;
                      _setupGameRound();
                    });
                  });
                },
                borderRadius: BorderRadius.circular(18),
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFF0E1D18),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: emerald.withValues(alpha: 0.45)),
                  ),
                  child: Text(
                    opt.letter,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 44,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              );
            },
          ),
          if (_gameFeedback != null) ...[
            const SizedBox(height: 16),
            Text(
              _gameFeedback!,
              style: TextStyle(
                color: gold,
                fontWeight: FontWeight.w700,
                fontSize: 14,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildDrawingTab(Color emerald, Color gold) {
    final letters = Arabic90DayCurriculumData.alphabet28;
    final current = letters[_drawLetterIdx];

    return Padding(
      padding: const EdgeInsets.all(14),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              IconButton(
                onPressed: _drawLetterIdx > 0
                    ? () => setState(() {
                          _drawLetterIdx--;
                          _strokes.clear();
                        })
                    : null,
                icon: const Icon(Icons.arrow_back_ios_rounded,
                    color: Colors.white),
              ),
              Column(
                children: [
                  Text(
                    'Trace: ${current.letter} (${current.nameEn})',
                    style: GoogleFonts.outfit(
                      color: gold,
                      fontWeight: FontWeight.w800,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    'വലത്തുനിന്ന് ഇടത്തോട്ട് വരയ്ക്കുക',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 11.5,
                    ),
                  ),
                ],
              ),
              IconButton(
                onPressed: _drawLetterIdx < letters.length - 1
                    ? () => setState(() {
                          _drawLetterIdx++;
                          _strokes.clear();
                        })
                    : null,
                icon: const Icon(Icons.arrow_forward_ios_rounded,
                    color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF0D1E18),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: emerald.withValues(alpha: 0.45)),
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  IgnorePointer(
                    child: Text(
                      current.letter,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.12),
                        fontSize: 210,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onPanStart: (details) {
                      setState(() {
                        _currentStroke = [details.localPosition];
                        _strokes.add(_currentStroke);
                      });
                    },
                    onPanUpdate: (details) {
                      setState(() {
                        _currentStroke.add(details.localPosition);
                      });
                    },
                    child: CustomPaint(
                      size: Size.infinite,
                      painter: _ArabicTracePainter(_strokes, gold),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => setState(() => _strokes.clear()),
                  icon: const Icon(Icons.refresh_rounded),
                  label: const Text('Clear'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white70,
                    side: const BorderSide(color: Colors.white24),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () {
                    _speak(current.nameAr);
                    widget.onComplete?.call();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Alif-Baa practice recorded!'),
                      ),
                    );
                  },
                  icon: const Icon(Icons.check_circle_rounded),
                  label: const Text('Complete'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: emerald,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ArabicTracePainter extends CustomPainter {
  final List<List<Offset>> strokes;
  final Color color;
  _ArabicTracePainter(this.strokes, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 9
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..style = PaintingStyle.stroke;

    for (final stroke in strokes) {
      if (stroke.length < 2) continue;
      final path = Path()..moveTo(stroke.first.dx, stroke.first.dy);
      for (int i = 1; i < stroke.length; i++) {
        path.lineTo(stroke[i].dx, stroke[i].dy);
      }
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _ArabicTracePainter oldDelegate) => true;
}

