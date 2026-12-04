import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;

import '../../services/pocket_learning_track_service.dart';
import '../german_90day/master_track_selector_pill.dart';
import '../learning_60day/games/pocket_citadel_fight_duel_page.dart';
import 'arabic_day1_alif_baa_page.dart';
import 'curriculum_data/arabic_90day_curriculum_data.dart';
import 'curriculum_data/arabic_90day_secret_codes.dart';

class ArabicTasksMasterHubPage extends StatefulWidget {
  final String? userId;
  const ArabicTasksMasterHubPage({super.key, this.userId});

  @override
  State<ArabicTasksMasterHubPage> createState() =>
      _ArabicTasksMasterHubPageState();
}

class _ArabicTasksMasterHubPageState extends State<ArabicTasksMasterHubPage> {
  final FlutterTts _tts = FlutterTts();
  final stt.SpeechToText _speech = stt.SpeechToText();

  int _selectedDay = 1;
  Set<int> _completedSteps = {};
  bool _isListening = false;
  String _recognizedSpeech = '';
  int _activeSpokenIdx = 0;

  // Sentence builder state
  int _sentenceIdx = 0;
  List<String> _pickedTokens = [];
  String? _sentenceResult;

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadProgress();
  }

  Future<void> _initTts() async {
    try {
      await _tts.setLanguage('ar-SA');
      await _tts.setSpeechRate(0.45);
    } catch (_) {}
  }

  Future<void> _speak(String text) async {
    HapticFeedback.selectionClick();
    try {
      await _tts.stop();
      await _tts.setLanguage('ar-SA');
      await _tts.speak(text);
    } catch (_) {}
  }

  Future<void> _loadProgress() async {
    await Arabic90DayCurriculumData.ensureLoaded();
    final prefs = await SharedPreferences.getInstance();
    final key = PocketLearningTrackService.dayStorageKey(
      'ar_steps_${widget.userId ?? 'guest'}_$_selectedDay',
    );
    final list = prefs.getStringList(key) ?? const [];
    if (!mounted) return;
    setState(() {
      _completedSteps =
          list.map((e) => int.tryParse(e) ?? -1).where((e) => e >= 0).toSet();
      _pickedTokens = [];
      _sentenceResult = null;
      _sentenceIdx = 0;
      _activeSpokenIdx = 0;
      _recognizedSpeech = '';
    });
  }

  Future<void> _markStepDone(int stepIndex) async {
    if (_completedSteps.contains(stepIndex)) return;
    final next = {..._completedSteps, stepIndex};
    setState(() => _completedSteps = next);
    final prefs = await SharedPreferences.getInstance();
    final key = PocketLearningTrackService.dayStorageKey(
      'ar_steps_${widget.userId ?? 'guest'}_$_selectedDay',
    );
    await prefs.setStringList(key, next.map((e) => e.toString()).toList());
  }

  Future<void> _toggleSpeechCheck(ArabicSpokenLine line) async {
    if (_isListening) {
      await _speech.stop();
      setState(() => _isListening = false);
      return;
    }
    final ok = await _speech.initialize();
    if (!ok) return;
    setState(() {
      _isListening = true;
      _recognizedSpeech = '';
    });
    await _speech.listen(
      localeId: PocketLearningTrackService.sttLocale,
      onResult: (res) {
        if (!mounted) return;
        setState(() => _recognizedSpeech = res.recognizedWords);
        final expected =
            Arabic90DayCurriculumData.normalizeArabic(line.arabic);
        final actual =
            Arabic90DayCurriculumData.normalizeArabic(res.recognizedWords);
        if (actual.isNotEmpty &&
            (expected.contains(actual) || actual.contains(expected.split(' ').first))) {
          _markStepDone(5);
        }
      },
    );
  }

  @override
  void dispose() {
    _tts.stop();
    _speech.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const emerald = Color(0xFF10B981);
    const gold = Color(0xFFFFCE00);
    if (!Arabic90DayCurriculumData.isLoaded) {
      return const Scaffold(
        backgroundColor: Color(0xFF060F0C),
        body: Center(child: CircularProgressIndicator(color: emerald)),
      );
    }
    final theme = Arabic90DayCurriculumData.getDayTheme(_selectedDay);
    final secret = Arabic90DaySecretCodes.getForDay(_selectedDay);
    final vocab = Arabic90DayCurriculumData.getVocabForDay(_selectedDay);
    final verb = Arabic90DayCurriculumData.getVerbForDay(_selectedDay);
    final rounds = Arabic90DayCurriculumData.getSentenceRoundsForDay(_selectedDay);
    final spoken = Arabic90DayCurriculumData.getSpokenLinesForDay(_selectedDay);

    final activeRound = rounds.isNotEmpty
        ? rounds[_sentenceIdx % rounds.length]
        : const ArabicSentenceRound(
            sentenceAr: 'أَنَا أَتَعَلَّمُ الْعَرَبِيَّةَ',
            tokens: ['أَنَا', 'أَتَعَلَّمُ', 'الْعَرَبِيَّةَ'],
            translit: 'Anā ata‘allamu al-‘arabiyyah',
            meaningEn: 'I am learning Arabic',
            meaningMl: 'ഞാൻ അറബി പഠിക്കുന്നു',
          );
    final activeSpoken = spoken.isNotEmpty
        ? spoken[_activeSpokenIdx % spoken.length]
        : const ArabicSpokenLine(
            arabic: 'السَّلَامُ عَلَيْكُمْ',
            translit: 'As-salāmu ‘alaykum',
            english: 'Peace be upon you',
            malayalam: 'നിങ്ങൾക്ക് സമാധാനമുണ്ടാകട്ടെ',
            situation: 'Greeting',
          );

    return Scaffold(
      backgroundColor: const Color(0xFF060F0C),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(14, 10, 14, 96),
          children: [
            Row(
              children: [
                MasterTrackSelectorPill(
                  isGermanActive: false,
                  userId: widget.userId,
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: emerald.withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: emerald.withValues(alpha: 0.5)),
                  ),
                  child: Text(
                    'Day $_selectedDay / 90 • ${theme.cefr}',
                    style: GoogleFonts.outfit(
                      color: emerald,
                      fontWeight: FontWeight.w800,
                      fontSize: 11.5,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),

            // Day Hero Banner
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0E3225), Color(0xFF091D16)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: emerald.withValues(alpha: 0.45)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text('🇸🇦', style: TextStyle(fontSize: 22)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'Arabic 90-Day Master Hub',
                          style: GoogleFonts.outfit(
                            color: gold,
                            fontWeight: FontWeight.w900,
                            fontSize: 16,
                          ),
                        ),
                      ),
                      Text(
                        '${_completedSteps.length}/6 Done',
                        style: GoogleFonts.outfit(
                          color: emerald,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    theme.titleEn,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                    ),
                  ),
                  Text(
                    theme.titleMl,
                    style: GoogleFonts.notoSansMalayalam(
                      color: Colors.white70,
                      fontSize: 12.5,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: Text(
                      theme.focusAr,
                      style: GoogleFonts.notoSansArabic(
                        color: emerald,
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // 📄 90-Day Syllabus & Secret Map Button
            InkWell(
              onTap: () {
                HapticFeedback.selectionClick();
                Arabic90DaySyllabusPage.open(context);
              },
              borderRadius: BorderRadius.circular(14),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFF0C1A15),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: emerald.withValues(alpha: 0.5)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.menu_book_rounded, color: emerald, size: 18),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        '📄 90-Day Syllabus & Secret Map (Days 1–21 + Expert 22–90)',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    Icon(Icons.chevron_right_rounded, color: emerald, size: 20),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            // 90-Day Horizontal Selector
            SizedBox(
              height: 44,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: 90,
                separatorBuilder: (_, __) => const SizedBox(width: 6),
                itemBuilder: (context, i) {
                  final d = i + 1;
                  final selected = d == _selectedDay;
                  final is21 = d <= 21;
                  return GestureDetector(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setState(() => _selectedDay = d);
                      _loadProgress();
                    },
                    child: Container(
                      width: 56,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: selected
                            ? gold
                            : (is21
                                ? const Color(0xFF102820)
                                : const Color(0xFF0C1714)),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: selected
                              ? gold
                              : (is21
                                  ? emerald.withValues(alpha: 0.45)
                                  : Colors.white12),
                        ),
                      ),
                      child: Text(
                        'D$d',
                        style: GoogleFonts.outfit(
                          color: selected ? Colors.black : Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 12.5,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 14),

            // Secret Code Mailbox Box
            InkWell(
              onTap: () async {
                await Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) =>
                        ArabicSecretCodeFullScreenPage(day: _selectedDay),
                  ),
                );
                _markStepDone(0);
              },
              borderRadius: BorderRadius.circular(18),
              child: Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF281F06), Color(0xFF141108)],
                  ),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: gold.withValues(alpha: 0.6)),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: gold.withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Text('📬', style: TextStyle(fontSize: 22)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Day $_selectedDay Arabic Secret Code (${secret.cefr})',
                            style: GoogleFonts.outfit(
                              color: gold,
                              fontWeight: FontWeight.w900,
                              fontSize: 13.5,
                            ),
                          ),
                          Text(
                            secret.titleMl,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.notoSansMalayalam(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios_rounded,
                        color: gold, size: 16),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),

            // Step 1: Alif-Baa & Harakat Lab
            _sectionCard(
              stepNumber: 1,
              title: 'Step 1: Alif-Baa 28 Letters & Harakat',
              subtitleMl: 'അറബി അക്ഷരങ്ങൾ, രൂപങ്ങൾ, എഴുത്ത് പരിശീലനം',
              done: _completedSteps.contains(1),
              child: ElevatedButton.icon(
                onPressed: () async {
                  await Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (_) => ArabicDay1AlifBaaPage(
                        onComplete: () => _markStepDone(1),
                      ),
                    ),
                  );
                },
                icon: const Icon(Icons.auto_stories_rounded),
                label: const Text('Open Alif-Baa & Drawing Lab'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: emerald,
                  foregroundColor: Colors.white,
                  minimumSize: const Size(double.infinity, 44),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Step 2: Daily Vocabulary
            _sectionCard(
              stepNumber: 2,
              title: 'Step 2: Core Arabic Vocabulary',
              subtitleMl: 'നിത്യോപയോഗ വാക്കുകൾ (കേട്ട് പഠിക്കുക)',
              done: _completedSteps.contains(2),
              child: Column(
                children: [
                  ...vocab.map((v) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: InkWell(
                          onTap: () {
                            _speak(v.wordAr);
                            _markStepDone(2);
                          },
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.all(11),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.28),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.white12),
                            ),
                            child: Row(
                              children: [
                                Icon(Icons.volume_up_rounded,
                                    color: emerald, size: 20),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        '${v.translit} • ${v.meaningEn}',
                                        style: GoogleFonts.outfit(
                                          color: Colors.white,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 12.5,
                                        ),
                                      ),
                                      Text(
                                        v.nativeMeaning,
                                        style: GoogleFonts.notoSansMalayalam(
                                          color: Colors.white70,
                                          fontSize: 11.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Directionality(
                                  textDirection: TextDirection.rtl,
                                  child: Text(
                                    v.wordAr,
                                    style: GoogleFonts.notoSansArabic(
                                      color: gold,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      )),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Step 3: فَعَلَ & أ-ت-ي-ن Verb Grammar Lab
            if (verb != null)
              _sectionCard(
              stepNumber: 3,
              title: 'Step 3: ${verb.basePastAr} (${verb.meaningEn}) Verb Scale',
              subtitleMl:
                  '${verb.meaningMl} — فَعَلَ / فَعَلَا / فَعَلُوا / فَعَلَتْ / فَعَلَتَا / فَعَلْنَ',
              done: _completedSteps.contains(3),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Past Tense (6 Core Forms)',
                    style: GoogleFonts.outfit(
                      color: gold,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 8),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      mainAxisSpacing: 8,
                      crossAxisSpacing: 8,
                      childAspectRatio: 2.15,
                    ),
                    itemCount: verb.pastSixForms.length,
                    itemBuilder: (context, i) {
                      final f = verb.pastSixForms[i];
                      return InkWell(
                        onTap: () {
                          _speak(f.formAr);
                          _markStepDone(3);
                        },
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: emerald.withValues(alpha: 0.35)),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                f.formAr,
                                style: GoogleFonts.notoSansArabic(
                                  color: gold,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 16,
                                ),
                              ),
                              Text(
                                '${f.pronounMl} (${f.translit})',
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.notoSansMalayalam(
                                  color: Colors.white70,
                                  fontSize: 10.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Present Tense (أ-ت-ي-ن)',
                    style: GoogleFonts.outfit(
                      color: emerald,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: verb.presentFourForms
                        .map((f) => ActionChip(
                              backgroundColor: const Color(0xFF102820),
                              side: BorderSide(
                                  color: emerald.withValues(alpha: 0.4)),
                              label: Text(
                                '${f.formAr} • ${f.meaningMl}',
                                style: GoogleFonts.notoSansMalayalam(
                                  color: Colors.white,
                                  fontSize: 11.5,
                                ),
                              ),
                              onPressed: () {
                                _speak(f.formAr);
                                _markStepDone(3);
                              },
                            ))
                        .toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Step 4: RTL Sentence Builder
            _sectionCard(
              stepNumber: 4,
              title: 'Step 4: RTL Sentence Builder',
              subtitleMl: activeRound.meaningMl,
              done: _completedSteps.contains(4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.32),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.white12),
                    ),
                    child: Directionality(
                      textDirection: TextDirection.rtl,
                      child: Text(
                        _pickedTokens.isEmpty
                            ? 'ഇവിടെ വാക്കുകൾ ക്രമത്തിൽ ടാപ്പ് ചെയ്യുക...'
                            : _pickedTokens.join(' '),
                        style: GoogleFonts.notoSansArabic(
                          color: _pickedTokens.isEmpty ? Colors.white38 : gold,
                          fontWeight: FontWeight.w800,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: List.of(activeRound.tokens.reversed).map((tok) {
                        final used = _pickedTokens.contains(tok);
                        return ActionChip(
                          backgroundColor: used
                              ? emerald.withValues(alpha: 0.25)
                              : const Color(0xFF102820),
                          label: Text(
                            tok,
                            style: GoogleFonts.notoSansArabic(
                              color: Colors.white,
                              fontWeight: FontWeight.w700,
                              fontSize: 14,
                            ),
                          ),
                          onPressed: used
                              ? null
                              : () {
                                  setState(() {
                                    _pickedTokens.add(tok);
                                    if (_pickedTokens.length ==
                                        activeRound.tokens.length) {
                                      final ok = _pickedTokens.join(' ') ==
                                          activeRound.tokens.join(' ');
                                      _sentenceResult = ok
                                          ? '✅ ശരിയാണ്! (${activeRound.translit})'
                                          : '🔄 വീണ്ടും ശ്രമിക്കൂ!';
                                      if (ok) {
                                        _speak(activeRound.sentenceAr);
                                        _markStepDone(4);
                                      }
                                    }
                                  });
                                },
                        );
                      }).toList(),
                    ),
                  ),
                  if (_sentenceResult != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      _sentenceResult!,
                      style: GoogleFonts.notoSansMalayalam(
                        color: gold,
                        fontWeight: FontWeight.w700,
                        fontSize: 12.5,
                      ),
                    ),
                  ],
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      TextButton(
                        onPressed: () => setState(() {
                          _pickedTokens = [];
                          _sentenceResult = null;
                        }),
                        child: const Text('Reset'),
                      ),
                      const Spacer(),
                      TextButton(
                        onPressed: () => setState(() {
                          _sentenceIdx++;
                          _pickedTokens = [];
                          _sentenceResult = null;
                        }),
                        child: const Text('Next Sentence →'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Step 5: Spoken Arabic (ar-SA TTS + STT)
            _sectionCard(
              stepNumber: 5,
              title: 'Step 5: Spoken Arabic (${activeSpoken.situation})',
              subtitleMl: activeSpoken.malayalam,
              done: _completedSteps.contains(5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Directionality(
                    textDirection: TextDirection.rtl,
                    child: Text(
                      activeSpoken.arabic,
                      style: GoogleFonts.notoSansArabic(
                        color: gold,
                        fontWeight: FontWeight.w800,
                        fontSize: 18,
                      ),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${activeSpoken.translit}\n"${activeSpoken.english}"',
                    style: GoogleFonts.outfit(
                      color: Colors.white70,
                      fontSize: 12.5,
                    ),
                  ),
                  if (_recognizedSpeech.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      'You said: $_recognizedSpeech',
                      style: GoogleFonts.notoSansArabic(
                        color: emerald,
                        fontSize: 13,
                      ),
                    ),
                  ],
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () => _speak(activeSpoken.arabic),
                          icon: const Icon(Icons.volume_up_rounded),
                          label: const Text('Listen'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: emerald,
                            side: BorderSide(color: emerald),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => _toggleSpeechCheck(activeSpoken),
                          icon: Icon(
                              _isListening ? Icons.stop_rounded : Icons.mic),
                          label: Text(_isListening ? 'Stop' : 'Speak'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                _isListening ? Colors.redAccent : emerald,
                            foregroundColor: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            // Step 6: Arabic Speed Duel
            ElevatedButton.icon(
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => CitadelFightDuelPage(
                      opponentName: 'Arabic Master Bot',
                      opponentAvatar: '🇸🇦',
                      opponentLevel: _selectedDay,
                    ),
                  ),
                );
              },
              icon: const Icon(Icons.bolt_rounded),
              label: const Text('Launch Arabic Speed Duel ⚔️'),
              style: ElevatedButton.styleFrom(
                backgroundColor: gold,
                foregroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                textStyle: GoogleFonts.outfit(
                    fontWeight: FontWeight.w900, fontSize: 14),
              ),
            ),
            const SizedBox(height: 10),
            OutlinedButton.icon(
              onPressed: () async {
                HapticFeedback.mediumImpact();
                await PocketLearningTrackService.openOfficialInstagram();
              },
              icon: const Icon(Icons.camera_alt_rounded, size: 18),
              label: const Text('Follow @poketmates.app on Instagram'),
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.white,
                side: BorderSide(color: emerald.withValues(alpha: 0.55)),
                minimumSize: const Size(double.infinity, 44),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sectionCard({
    required int stepNumber,
    required String title,
    required String subtitleMl,
    required bool done,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFF0C1A15),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: done
              ? const Color(0xFF10B981).withValues(alpha: 0.65)
              : Colors.white12,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  title,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 14.5,
                  ),
                ),
              ),
              if (done)
                const Icon(Icons.check_circle_rounded,
                    color: Color(0xFF10B981), size: 20),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            subtitleMl,
            style: GoogleFonts.notoSansMalayalam(
              color: Colors.white70,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 12),
          child,
        ],
      ),
    );
  }
}
