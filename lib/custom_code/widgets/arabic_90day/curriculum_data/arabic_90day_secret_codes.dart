import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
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
      titleMl: overrideDay != null ? 'ദിവസം $day: $tMl' : tMl,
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
      titleMl: 'ദിവസം $d അറബിക് സീക്രട്ട് കോഡ്',
      secretTitleAr: 'سِرُّ الْعَرَبِيَّةِ',
      memoryHookMl: 'അറബിക് പാറ്റേൺ ലോഡ് ചെയ്യുന്നു...',
      corePatternAr: 'فَعَلَ • أ-ت-ي-ن',
      translit: 'Fa‘ala • A-Ta-Ya-Na',
      meaningMl: 'അറബിക് ബേസിക്സ്',
      examples: const [],
      quickQuizQuestionMl: 'Arabic Secret Code Check',
      quickQuizOptions: const ['فَعَلَ'],
      quickQuizCorrectIndex: 0,
    );
  }
}

class ArabicSecretCodeFullScreenPage extends StatefulWidget {
  final int day;
  const ArabicSecretCodeFullScreenPage({super.key, required this.day});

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
      await _tts.setLanguage('ar-SA');
      await _tts.setSpeechRate(0.45);
      await _tts.setPitch(1.0);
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
          '🇸🇦 Secret Code • Day ${code.day} (${code.cefr})',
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
                        'DAY ${code.day} • ${code.cefr}',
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
                    style: GoogleFonts.notoSansArabic(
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
                  style: GoogleFonts.notoSansMalayalam(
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
                          style: GoogleFonts.notoSansArabic(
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
                        style: GoogleFonts.notoSansMalayalam(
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
                  '🧠 Memory Hook (മലയാളത്തിൽ എളുപ്പവഴി)',
                  style: GoogleFonts.outfit(
                    color: gold,
                    fontWeight: FontWeight.w800,
                    fontSize: 13.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  code.memoryHookMl,
                  style: GoogleFonts.notoSansMalayalam(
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
            '🔊 Examples (ടാപ്പ് ചെയ്ത് കേൾക്കുക)',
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
                                  style: GoogleFonts.notoSansArabic(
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
                                style: GoogleFonts.notoSansMalayalam(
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
                  '⚡ Quick Check',
                  style: GoogleFonts.outfit(
                    color: gold,
                    fontWeight: FontWeight.w900,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  code.quickQuizQuestionMl,
                  style: GoogleFonts.notoSansMalayalam(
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
