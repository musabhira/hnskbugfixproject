import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_21day_syllabus_page.dart';
import 'arabic_90day_curriculum_data.dart';

class ArabicSecretCodeEntry {
  final int day;
  final String cefr;
  final String titleEn;
  final String titleMl;
  final String secretTitleAr;
  final String memoryHookMl;
  final String corePatternAr;
  final String translit;
  final String meaningMl;
  final List<Map<String, String>> examples;
  final String quickQuizQuestionMl;
  final List<String> quickQuizOptions;
  final int quickQuizCorrectIndex;

  const ArabicSecretCodeEntry({
    required this.day,
    required this.cefr,
    required this.titleEn,
    required this.titleMl,
    required this.secretTitleAr,
    required this.memoryHookMl,
    required this.corePatternAr,
    required this.translit,
    required this.meaningMl,
    required this.examples,
    required this.quickQuizQuestionMl,
    required this.quickQuizOptions,
    required this.quickQuizCorrectIndex,
  });

  factory ArabicSecretCodeEntry.fromJson(
    Map<String, dynamic> m, {
    int? overrideDay,
    String? overrideCefr,
  }) {
    final day = overrideDay ?? ((m['d'] as num?)?.toInt() ?? 1);
    final cefr = overrideCefr ?? (m['c'] ?? 'A1').toString();
    final tEn = (m['tEn'] ?? '').toString();
    final tMl = (m['tMl'] ?? '').toString();
    return ArabicSecretCodeEntry(
      day: day,
      cefr: cefr,
      titleEn: overrideDay != null ? 'Day $day: $tEn' : tEn,
      titleMl: overrideDay != null ? 'à´¦à´¿à´µà´¸à´‚ $day: $tMl' : tMl,
      secretTitleAr: (m['sAr'] ?? '').toString(),
      memoryHookMl: (m['hook'] ?? '').toString(),
      corePatternAr: (m['pat'] ?? '').toString(),
      translit: (m['tr'] ?? '').toString(),
      meaningMl: (m['mMl'] ?? '').toString(),
      examples: (m['ex'] as List<dynamic>? ?? const [])
          .whereType<Map>()
          .map((e) => e.map((k, v) => MapEntry(k.toString(), v.toString())))
          .toList(growable: false),
      quickQuizQuestionMl: (m['q'] ?? '').toString(),
      quickQuizOptions: (m['opts'] as List<dynamic>? ?? const [])
          .map((e) => e.toString())
          .toList(growable: false),
      quickQuizCorrectIndex: (m['ans'] as num?)?.toInt() ?? 0,
    );
  }
}

class Arabic90DaySecretCodes {
  Arabic90DaySecretCodes._();

  static int secretCodeStepForDay(int day) {
    const spots = <int>[10, 7, 14, 5, 13, 17, 9, 12, 6, 15, 8, 16, 11];
    return spots[(day - 1) % spots.length];
  }

  static Future<void> ensureLoaded() =>
      Arabic90DayCurriculumData.ensureLoaded();

  static ArabicSecretCodeEntry getForDay(int day) {
    final d = day.clamp(1, 90);
    final list21 = Arabic90DayCurriculumData.rawSecretCodes21;
    final listTemplates = Arabic90DayCurriculumData.rawSecretTemplates22To90;

    if (d <= 21 && d - 1 < list21.length) {
      return ArabicSecretCodeEntry.fromJson(list21[d - 1]);
    }
    if (listTemplates.isNotEmpty) {
      final tpl = listTemplates[(d - 22).abs() % listTemplates.length];
      final cefr = d <= 45 ? 'A2' : (d <= 70 ? 'B1' : 'B2');
      return ArabicSecretCodeEntry.fromJson(
        tpl,
        overrideDay: d,
        overrideCefr: cefr,
      );
    }
    return ArabicSecretCodeEntry(
      day: d,
      cefr: 'A1',
      titleEn: 'Day $d Arabic Secret Code',
      titleMl: 'à´¦à´¿à´µà´¸à´‚ $d à´…à´±à´¬à´¿à´•àµ à´¸àµ€à´•àµà´°à´Ÿàµà´Ÿàµ à´•àµ‹à´¡àµ',
      secretTitleAr: 'Ø³ÙØ±ÙÙ‘ Ø§Ù„Ù’Ø¹ÙŽØ±ÙŽØ¨ÙÙŠÙŽÙ‘Ø©Ù',
      memoryHookMl: 'à´…à´±à´¬à´¿à´•àµ à´ªà´¾à´±àµà´±àµ‡àµº à´²àµ‹à´¡àµ à´šàµ†à´¯àµà´¯àµà´¨àµà´¨àµ...',
      corePatternAr: 'ÙÙŽØ¹ÙŽÙ„ÙŽ â€¢ Ø£-Øª-ÙŠ-Ù†',
      translit: 'Faâ€˜ala â€¢ A-Ta-Ya-Na',
      meaningMl: 'à´…à´±à´¬à´¿à´•àµ à´¬àµ‡à´¸à´¿à´•àµà´¸àµ',
      examples: const [],
      quickQuizQuestionMl: 'Arabic Secret Code Check',
      quickQuizOptions: const ['ÙÙŽØ¹ÙŽÙ„ÙŽ'],
      quickQuizCorrectIndex: 0,
    );
  }
}

class ArabicSecretCodeFullScreenPage extends StatefulWidget {
  final int day;
  const ArabicSecretCodeFullScreenPage({super.key, required this.day});

  static Future<void> open(BuildContext context, {required int day}) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ArabicSecretCodeFullScreenPage(day: day),
      ),
    );
  }

  @override
  State<ArabicSecretCodeFullScreenPage> createState() =>
      _ArabicSecretCodeFullScreenPageState();
}

class _ArabicSecretCodeFullScreenPageState
    extends State<ArabicSecretCodeFullScreenPage> {
  final FlutterTts _tts = FlutterTts();
  int? _selectedOption;
  bool _ready = Arabic90DayCurriculumData.isLoaded;

  @override
  void initState() {
    super.initState();
    _initTts();
    if (!_ready) {
      Arabic90DaySecretCodes.ensureLoaded().then((_) {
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
      await _tts.setLanguage('ar-SA');
      await _tts.setSpeechRate(0.45);
      await _tts.setPitch(1.0);
      await _tts.setVolume(1.0);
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

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const emerald = Color(0xFF10B981);
    const gold = Color(0xFFFFCE00);

    if (!_ready) {
      return const Scaffold(
        backgroundColor: Color(0xFF07110E),
        body: Center(child: CircularProgressIndicator(color: emerald)),
      );
    }

    final code = Arabic90DaySecretCodes.getForDay(widget.day);

    return Scaffold(
      backgroundColor: const Color(0xFF07110E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1C16),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          'ðŸ‡¸ðŸ‡¦ Secret Code â€¢ Day ${code.day} (${code.cefr})',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w800,
            fontSize: 16,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0D2E22), Color(0xFF091B15)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: emerald.withValues(alpha: 0.45)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: gold.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: gold.withValues(alpha: 0.5)),
                      ),
                      child: Text(
                        'DAY ${code.day} â€¢ ${code.cefr}',
                        style: GoogleFonts.outfit(
                          color: gold,
                          fontWeight: FontWeight.w900,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => _speak(code.corePatternAr),
                      icon: const Icon(Icons.volume_up_rounded, color: emerald),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Text(
                    code.secretTitleAr,
                    style: TextStyle(
                      color: gold,
                      fontWeight: FontWeight.w800,
                      fontSize: 20,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  code.titleEn,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  code.titleMl,
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13.5,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Column(
                    children: [
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: Text(
                          code.corePatternAr,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        code.translit,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.outfit(
                          color: emerald,
                          fontWeight: FontWeight.w700,
                          fontSize: 12.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        code.meaningMl,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF0E1D18),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'ðŸ§  Memory Hook (à´®à´²à´¯à´¾à´³à´¤àµà´¤à´¿àµ½ à´Žà´³àµà´ªàµà´ªà´µà´´à´¿)',
                  style: GoogleFonts.outfit(
                    color: gold,
                    fontWeight: FontWeight.w800,
                    fontSize: 13.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  code.memoryHookMl,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            'ðŸ”Š Examples (à´Ÿà´¾à´ªàµà´ªàµ à´šàµ†à´¯àµà´¤àµ à´•àµ‡àµ¾à´•àµà´•àµà´•)',
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          ...code.examples.map((ex) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: InkWell(
                  onTap: () => _speak(ex['ar'] ?? ''),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F211B),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: emerald.withValues(alpha: 0.3)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.volume_up_rounded,
                            color: emerald, size: 22),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Directionality(
                                textDirection: TextDirection.rtl,
                                child: Text(
                                  ex['ar'] ?? '',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 17,
                                  ),
                                ),
                              ),
                              Text(
                                ex['tr'] ?? '',
                                style: GoogleFonts.outfit(
                                  color: emerald,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                ex['ml'] ?? '',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF0E1D18),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: gold.withValues(alpha: 0.35)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'âš¡ Quick Check',
                  style: GoogleFonts.outfit(
                    color: gold,
                    fontWeight: FontWeight.w900,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  code.quickQuizQuestionMl,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                ...List.generate(code.quickQuizOptions.length, (i) {
                  final selected = _selectedOption == i;
                  final isCorrect = i == code.quickQuizCorrectIndex;
                  Color border = Colors.white12;
                  Color bg = Colors.white.withValues(alpha: 0.04);
                  if (_selectedOption != null) {
                    if (isCorrect) {
                      border = emerald;
                      bg = emerald.withValues(alpha: 0.18);
                    } else if (selected) {
                      border = Colors.redAccent;
                      bg = Colors.redAccent.withValues(alpha: 0.16);
                    }
                  }
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: InkWell(
                      onTap: () {
                        HapticFeedback.selectionClick();
                        setState(() => _selectedOption = i);
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 11),
                        decoration: BoxDecoration(
                          color: bg,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: border),
                        ),
                        child: Text(
                          code.quickQuizOptions[i],
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// ðŸ“„ PDF-Style 90-Day Arabic Syllabus & Secret Map (Days 1â€“21 + Finishing Point + Expert 22â€“90)
class Arabic90DaySyllabusPage extends StatefulWidget {
  const Arabic90DaySyllabusPage({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const Arabic90DaySyllabusPage(),
      ),
    );
  }

  @override
  State<Arabic90DaySyllabusPage> createState() =>
      _Arabic90DaySyllabusPageState();
}

class _Arabic90DaySyllabusPageState extends State<Arabic90DaySyllabusPage> {
  bool _ready = Arabic90DayCurriculumData.isLoaded;

  @override
  void initState() {
    super.initState();
    if (!_ready) {
      Arabic90DaySecretCodes.ensureLoaded().then((_) {
        if (mounted) setState(() => _ready = true);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_ready) {
      return const Scaffold(
        backgroundColor: Color(0xFF0A0F1D),
        body: Center(
          child: CircularProgressIndicator(color: Color(0xFF10B981)),
        ),
      );
    }

    final days1To21 = List.generate(
      21,
      (i) => Arabic90DaySecretCodes.getForDay(i + 1),
    );

    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F1629),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          'ðŸ“„ 90-Day Arabic Syllabus & Secret Map',
          style: GoogleFonts.outfit(
            color: const Color(0xFFFFD700),
            fontWeight: FontWeight.w900,
            fontSize: 15.5,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 32),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0F172A),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'ARABIC PDF SYLLABUS',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFFFFD700),
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'Days 1â€“21 + Expert 22â€“90',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFF047857),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  'What You Will Master in 21 Days (A1)',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF0F172A),
                    fontSize: 17.5,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'à´†à´¦àµà´¯ 21 à´¦à´¿à´µà´¸à´‚ à´•àµŠà´£àµà´Ÿàµ à´…à´²à´¿à´«àµ-à´¬à´¾à´…àµ (28 à´…à´•àµà´·à´°à´™àµà´™àµ¾), à´¹à´±à´•àµà´•à´¤àµà´¤àµà´•àµ¾, à´«à´…à´² (ÙÙŽØ¹ÙŽÙ„ÙŽ) 6 à´°àµ‚à´ªà´™àµà´™àµ¾, à´…-à´¤-à´¯-à´¨ à´µàµ¼à´¤àµà´¤à´®à´¾à´¨à´•à´¾à´²à´‚ & 21 Secret Codes à´ªà´ à´¿à´•àµà´•à´¾à´‚.',
                  style: TextStyle(
                    color: const Color(0xFF475569),
                    fontSize: 12,
                  ),
                ),
                const Divider(height: 22, color: Color(0xFFCBD5E1)),
                ...days1To21.map((item) => Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(11),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF047857),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  'DAY ${item.day}',
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'ðŸ” ${item.corePatternAr}',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    color: const Color(0xFF047857),
                                    fontSize: 11.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Text(
                            '${item.titleEn} â€” ${item.titleMl}',
                            style: TextStyle(
                              color: const Color(0xFF0F172A),
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    )),
              ],
            ),
          ),
          const Expert90DaySyllabusPdfCard(
            finishHeadline:
                'You Have Learned Arabic Basics! (21-Day Survival Complete)',
            finishSubMl:
                'à´…à´­à´¿à´¨à´¨àµà´¦à´¨à´™àµà´™àµ¾! 21 à´¦à´¿à´µà´¸à´‚ à´•àµŠà´£àµà´Ÿàµ à´¨à´¿à´™àµà´™àµ¾ à´…à´²à´¿à´«àµ-à´¬à´¾à´…àµ, à´«à´…à´² (ÙÙŽØ¹ÙŽÙ„ÙŽ), à´…à´Ÿà´¿à´¸àµà´¥à´¾à´¨ à´…à´±à´¬à´¿à´•àµ à´¸à´‚à´­à´¾à´·à´£à´‚ à´Žà´¨àµà´¨à´¿à´µ à´ªà´ à´¿à´šàµà´šàµ à´•à´´à´¿à´žàµà´žàµ. à´‡à´¨à´¿ A2 à´®àµà´¤àµ½ B2 à´µà´°àµ†à´¯àµà´³àµà´³ Expert Learning (Days 22â€“90) à´˜à´Ÿàµà´Ÿà´®à´¾à´£àµ!',
            trackTitle: 'Arabic',
            phases: [
              ExpertLearningPhase(
                dayRange: 'DAYS 22â€“30',
                milestoneTag: 'Day 30 Milestone',
                title: 'A2 Core: Idafa (Ø§Ù„Ù’Ø¥ÙØ¶ÙŽØ§ÙÙŽØ©Ù), Ø£ÙŽÙÙ’Ø¹ÙŽÙ„Ù & 3-Letter Root Engine',
                outcome:
                    'Master possessive chains, comparatives & build 10+ words from any 3-letter root',
                secretNote: 'Root Engine Mastery',
              ),
              ExpertLearningPhase(
                dayRange: 'DAYS 31â€“45',
                milestoneTag: 'Day 45 Checkpoint',
                title: 'A2+ Past State (ÙƒÙŽØ§Ù†ÙŽ), Office, Travel & Hotel Dialogues',
                outcome:
                    'Speak smoothly about past schedules, meetings & travel situations in Arabic',
                secretNote: 'Workplace Fluency',
              ),
              ExpertLearningPhase(
                dayRange: 'DAYS 46â€“60',
                milestoneTag: 'Day 60 Milestone',
                title: 'B1 Fluency: Connectors (Ù„ÙØ£ÙŽÙ†ÙŽÙ‘ / Ù„ÙŽÙƒÙÙ†ÙŽÙ‘ / Ø¥ÙØ°ÙŽØ§) & Gulf Dialect',
                outcome:
                    'Bridge Modern Standard Arabic (MSA) with everyday Gulf Khaleeji spoken Arabic',
                secretNote: 'Gulf + MSA Bridge',
              ),
              ExpertLearningPhase(
                dayRange: 'DAYS 61â€“75',
                milestoneTag: 'Day 75 Milestone',
                title: 'B1+ / B2 Bridge: Active Participle (ÙÙŽØ§Ø¹ÙÙ„) & Rapid Listening',
                outcome:
                    'Understand fast native speech & respond naturally using ÙÙŽØ§Ø¹ÙÙ„ shortcuts',
                secretNote: 'Zero-Hesitation Arabic',
              ),
              ExpertLearningPhase(
                dayRange: 'DAYS 76â€“90',
                milestoneTag: 'Day 90 Mastery',
                title: 'B2 Expert Arabic Mastery & 90-Day Grand Finale',
                outcome:
                    'Complete 90-Day Arabic Mastery Certificate & President Citadel Victory',
                secretNote: '90-Day Arabic Certificate',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

