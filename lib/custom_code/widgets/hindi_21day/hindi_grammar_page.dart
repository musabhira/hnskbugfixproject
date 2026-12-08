import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_audio_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_kids_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_step_skip_helper.dart';

class _HindiGrammarRule {
  final String title;
  final String formula;
  final String exampleHi;
  final String exampleHinglish;
  final String meaningMl;
  final String meaningEn;
  final Color accent;

  const _HindiGrammarRule({
    required this.title,
    required this.formula,
    required this.exampleHi,
    required this.exampleHinglish,
    required this.meaningMl,
    required this.meaningEn,
    required this.accent,
  });
}

class _HindiGrammarQuizItem {
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const _HindiGrammarQuizItem({
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

/// 📜 Dedicated Hindi Grammar Page (Separate from Verb Timeline & Secret Code)
class HindiGrammarPage extends StatefulWidget {
  final int day;
  final int stepIndex;
  final String? userId;
  final void Function(int finishedStep)? onStepFinished;

  const HindiGrammarPage({
    super.key,
    this.day = 1,
    this.stepIndex = 13,
    this.userId,
    this.onStepFinished,
  });

  static Future<void> show(
    BuildContext context, {
    int day = 1,
    int stepIndex = 13,
    String? userId,
    void Function(int finishedStep)? onStepFinished,
  }) {
    return Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => HindiGrammarPage(
          day: day,
          stepIndex: stepIndex,
          userId: userId,
          onStepFinished: onStepFinished,
        ),
      ),
    );
  }

  @override
  State<HindiGrammarPage> createState() => _HindiGrammarPageState();
}

class _HindiGrammarPageState extends State<HindiGrammarPage> {
  final FlutterTts _tts = FlutterTts();
  final Map<int, int> _selectedAnswers = {};
  bool _completed = false;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  Future<void> _initTts() async {
    try {
      await _tts.setLanguage('en-IN');
      await _tts.setSpeechRate(0.45);
    } catch (_) {}
  }

  Future<void> _speakHinglish(String text) async {
    try {
      await _tts.stop();
      await _tts.speak(text);
    } catch (_) {}
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  String get _headerSubtitle {
    if (widget.day == 1) return 'हूँ / है / हैं • Pronouns & Gender';
    if (widget.day == 2) return 'ता हूँ / ती हूँ • Possession (मेरे पास)';
    if (widget.day == 3) return 'क्या / कहाँ / कौन • Polite Requests';
    return 'Core Hindi Sentence Structure & Grammar';
  }

  List<_HindiGrammarRule> get _rules {
    if (widget.day == 1) {
      return const [
        _HindiGrammarRule(
          title: '1. "I am" Rule (मैं ... हूँ)',
          formula: 'मैं + [Noun/Adjective] + हूँ',
          exampleHi: 'मैं एक छात्र हूँ।',
          exampleHinglish: 'Main ek chhaatr hoon.',
          meaningMl: 'ഞാൻ ഒരു വിദ്യാർത്ഥിയാണ്.',
          meaningEn: 'I am a student.',
          accent: Color(0xFF10B981),
        ),
        _HindiGrammarRule(
          title: '2. "Is" vs "Are" (है vs हैं)',
          formula: 'यह / वह → है (Singular)  |  आप / हम → हैं (Respect/Plural)',
          exampleHi: 'आप कैसे हैं? — वह अच्छा है।',
          exampleHinglish: 'Aap kaise hain? Woh accha hai.',
          meaningMl: 'നിങ്ങൾക്ക് സുഖമാണോ? — അവൻ നല്ലവനാണ്.',
          meaningEn: 'How are you? — He is good.',
          accent: Color(0xFF38BDF8),
        ),
        _HindiGrammarRule(
          title: '3. Gender Agreement (पुल्लिंग / स्त्रीलिंग)',
          formula: 'Male: अच्छा / जाता है  |  Female: अच्छी / जाती है',
          exampleHi: 'लड़का पढ़ता है। लड़की पढ़ती है।',
          exampleHinglish: 'Ladka padhta hai. Ladki padhti hai.',
          meaningMl: 'ആൺകുട്ടി പഠിക്കുന്നു. പെൺകുട്ടി പഠിക്കുന്നു.',
          meaningEn: 'The boy studies. The girl studies.',
          accent: Color(0xFFA855F7),
        ),
        _HindiGrammarRule(
          title: '4. Negative Rule (नहीं)',
          formula: '[Subject] + [Word] + नहीं + है/हूँ',
          exampleHi: 'यह मुश्किल नहीं है।',
          exampleHinglish: 'Yeh mushkil nahin hai.',
          meaningMl: 'ഇത് പ്രയാസമുള്ളതല്ല.',
          meaningEn: 'This is not difficult.',
          accent: Color(0xFFF59E0B),
        ),
      ];
    }
    if (widget.day == 2) {
      return const [
        _HindiGrammarRule(
          title: '1. Present Habit (ता हूँ / ती हूँ / ते हैं)',
          formula: 'मैं [Verb]ता/ती हूँ  |  हम/आप [Verb]ते हैं',
          exampleHi: 'मैं रोज़ काम करता हूँ।',
          exampleHinglish: 'Main roz kaam karta hoon.',
          meaningMl: 'ഞാൻ ദിവസവും ജോലി ചെയ്യുന്നു.',
          meaningEn: 'I work every day.',
          accent: Color(0xFF38BDF8),
        ),
        _HindiGrammarRule(
          title: '2. Possession "I have" (मेरे पास है)',
          formula: 'मेरे पास + [Object] + है / नहीं है',
          exampleHi: 'मेरे पास एक नया फोन है।',
          exampleHinglish: 'Mere paas ek naya phone hai.',
          meaningMl: 'എന്റെ കയ്യിൽ ഒരു പുതിയ ഫോൺ ഉണ്ട്.',
          meaningEn: 'I have a new phone.',
          accent: Color(0xFF10B981),
        ),
        _HindiGrammarRule(
          title: '3. Wanting Something (मुझे चाहिए)',
          formula: 'मुझे + [Item] + चाहिए',
          exampleHi: 'मुझे एक कप गरम चाय चाहिए।',
          exampleHinglish: 'Mujhe ek cup garam chai chahiye.',
          meaningMl: 'എനിക്ക് ഒരു കപ്പ് ചൂടുള്ള ചായ വേണം.',
          meaningEn: 'I want a cup of hot tea.',
          accent: Color(0xFFF59E0B),
        ),
        _HindiGrammarRule(
          title: '4. Plural Nouns (एकवचन → बहुवचन)',
          formula: 'किताब → किताबें  |  लड़का → लड़के',
          exampleHi: 'मेज़ पर तीन किताबें हैं।',
          exampleHinglish: 'Mez par teen kitaabein hain.',
          meaningMl: 'മേശപ്പുറത്ത് മൂന്ന് പുസ്തകങ്ങളുണ്ട്.',
          meaningEn: 'There are three books on the table.',
          accent: Color(0xFFEC4899),
        ),
      ];
    }
    return const [
      _HindiGrammarRule(
        title: '1. 5W Question Words (क्या / कहाँ / कौन / कब)',
        formula: '[Subject] + [Question Word] + है/हैं?',
        exampleHi: 'आपका नाम क्या है? आप कहाँ हैं?',
        exampleHinglish: 'Aapka naam kya hai? Aap kahaan hain?',
        meaningMl: 'നിങ്ങളുടെ പേരെന്താണ്? നിങ്ങൾ എവിടെയാണ്?',
        meaningEn: 'What is your name? Where are you?',
        accent: Color(0xFFA855F7),
      ),
      _HindiGrammarRule(
        title: '2. Polite Requests (कृपया + ...िए)',
        formula: 'कृपया + [Verb]-इए (दीजिए / बताइए / जाइए)',
        exampleHi: 'कृपया मुझे रास्ता बताइए।',
        exampleHinglish: 'Kripya mujhe raasta bataiye.',
        meaningMl: 'ദയവായി എനിക്ക് വഴി പറഞ്ഞുതരൂ.',
        meaningEn: 'Please tell me the way.',
        accent: Color(0xFF10B981),
      ),
      _HindiGrammarRule(
        title: '3. Postpositions (में / पर / से)',
        formula: '[Place] + में (in) / पर (on) / से (from)',
        exampleHi: 'मैं केरल से हूँ। किताब मेज़ पर है।',
        exampleHinglish: 'Main Kerala se hoon. Kitaab mez par hai.',
        meaningMl: 'ഞാൻ കേരളത്തിൽ നിന്നാണ്. പുസ്തകം മേശപ്പുറത്താണ്.',
        meaningEn: 'I am from Kerala. The book is on the table.',
        accent: Color(0xFF38BDF8),
      ),
    ];
  }

  List<_HindiGrammarQuizItem> get _quizItems {
    if (widget.day == 1) {
      return const [
        _HindiGrammarQuizItem(
          question: '1. Complete: "मैं एक छात्र ___" (I am a student)',
          options: ['हूँ (hoon)', 'है (hai)', 'हैं (hain)', 'था (tha)'],
          correctIndex: 0,
          explanation: '"मैं" (Main) always takes "हूँ" (hoon).',
        ),
        _HindiGrammarQuizItem(
          question: '2. Complete: "आप कैसे ___?" (How are you?)',
          options: ['हैं (hain)', 'हूँ (hoon)', 'है (hai)', 'नहीं (nahin)'],
          correctIndex: 0,
          explanation: 'Respectful "आप" (Aap) always takes plural "हैं" (hain).',
        ),
        _HindiGrammarQuizItem(
          question: '3. Choose the feminine form: "लड़की ___ है।" (The girl reads)',
          options: ['पढ़ती (padhti)', 'पढ़ता (padhta)', 'पढ़ते (padhte)', 'पढ़ा (padha)'],
          correctIndex: 0,
          explanation: 'Feminine singular takes "-ती" (padhti).',
        ),
        _HindiGrammarQuizItem(
          question: '4. Make negative: "यह अच्छा ___ है।" (This is not good)',
          options: ['नहीं (nahin)', 'हाँ (haan)', 'क्या (kya)', 'कौन (kaun)'],
          correctIndex: 0,
          explanation: 'Place "नहीं" before "है".',
        ),
      ];
    }
    if (widget.day == 2) {
      return const [
        _HindiGrammarQuizItem(
          question: '1. "I have a pen" = "___ एक कलम है।"',
          options: ['मेरे पास (Mere paas)', 'मैं हूँ (Main hoon)', 'कहाँ है (Kahaan hai)', 'कौन है (Kaun hai)'],
          correctIndex: 0,
          explanation: '"मेरे पास" expresses possession ("I have").',
        ),
        _HindiGrammarQuizItem(
          question: '2. "I want tea" = "मुझे चाय ___।"',
          options: ['चाहिए (chahiye)', 'जाता हूँ (jaata hoon)', 'कहाँ (kahaan)', 'नहीं (nahin)'],
          correctIndex: 0,
          explanation: '"मुझे [X] चाहिए" means "I want [X]".',
        ),
        _HindiGrammarQuizItem(
          question: '3. Plural of "किताब" (Book) is:',
          options: ['किताबें (Kitaabein)', 'किताबों (Kitaabon)', 'किताबी (Kitaabi)', 'किताबता (Kitaabta)'],
          correctIndex: 0,
          explanation: 'Feminine consonant-ending nouns add "-एँ" (किताबें).',
        ),
      ];
    }
    return const [
      _HindiGrammarQuizItem(
        question: '1. "Where is the station?" = "स्टेशन ___ है?"',
        options: ['कहाँ (kahaan)', 'कौन (kaun)', 'कब (kab)', 'क्या (kya)'],
        correctIndex: 0,
        explanation: '"कहाँ" (Kahaan) means Where.',
      ),
      _HindiGrammarQuizItem(
        question: '2. Polite request: "___ मुझे रास्ता बताइए।"',
        options: ['कृपया (Kripya)', 'नहीं (Nahin)', 'कौन (Kaun)', 'मैं (Main)'],
        correctIndex: 0,
        explanation: '"कृपया" (Kripya) means Please.',
      ),
      _HindiGrammarQuizItem(
        question: '3. "I am from Kerala" = "मैं केरल ___ हूँ।"',
        options: ['से (se)', 'पर (par)', 'में (mein)', 'को (ko)'],
        correctIndex: 0,
        explanation: '"से" (se) means "from".',
      ),
    ];
  }

  void _completeStep() {
    if (_completed) return;
    setState(() => _completed = true);
    PocketGameAudioService.instance.playCorrectSound();
    widget.onStepFinished?.call(widget.stepIndex);
    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    final rules = _rules;
    final quiz = _quizItems;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1A),
      body: SafeArea(
        child: Column(
          children: [
            // Top Bar
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.arrow_back_ios_new_rounded,
                        color: Colors.white, size: 20),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'DAY ${widget.day} • HINDI GRAMMAR 📜',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.outfit(
                            color: const Color(0xFFFFD700),
                            fontSize: 15,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          _headerSubtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.inter(
                            color: Colors.white70,
                            fontSize: 11.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  PocketStepSkipHelper.buildSkipAppBarAction(
                    context: context,
                    day: widget.day,
                    stepIndex: widget.stepIndex,
                    stepName: 'Hindi Grammar',
                    userId: widget.userId,
                    onSkipped: () {
                      widget.onStepFinished?.call(widget.stepIndex);
                      if (mounted) Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),

            // Body
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                children: [
                  ...rules.map(
                    (rule) => Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF151C2C),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: rule.accent.withValues(alpha: 0.45),
                          width: 1.2,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  rule.title,
                                  style: GoogleFonts.outfit(
                                    color: rule.accent,
                                    fontSize: 14.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              InkWell(
                                borderRadius: BorderRadius.circular(20),
                                onTap: () {
                                  HapticFeedback.lightImpact();
                                  _speakHinglish(rule.exampleHinglish);
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: rule.accent.withValues(alpha: 0.16),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.volume_up_rounded,
                                          size: 15, color: rule.accent),
                                      const SizedBox(width: 4),
                                      Text(
                                        'Listen',
                                        style: GoogleFonts.inter(
                                          color: rule.accent,
                                          fontSize: 11,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 7),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.05),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              rule.formula,
                              style: GoogleFonts.notoSansDevanagari(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '${rule.exampleHi}  (${rule.exampleHinglish})',
                            style: GoogleFonts.notoSansDevanagari(
                              color: const Color(0xFFE2E8F0),
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '${rule.meaningEn} • ${rule.meaningMl}',
                            style: GoogleFonts.inter(
                              color: Colors.white60,
                              fontSize: 11.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 8),
                  Text(
                    '⚡ Quick Grammar Check',
                    style: GoogleFonts.outfit(
                      color: const Color(0xFFFFD700),
                      fontSize: 15.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 10),

                  ...List.generate(quiz.length, (qIdx) {
                    final item = quiz[qIdx];
                    final chosen = _selectedAnswers[qIdx];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF151C2C),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.white12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item.question,
                            style: GoogleFonts.notoSansDevanagari(
                              color: Colors.white,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: List.generate(item.options.length, (oIdx) {
                              final isSelected = chosen == oIdx;
                              final isCorrect = oIdx == item.correctIndex;
                              Color borderColor = Colors.white24;
                              Color bgColor = Colors.white.withValues(alpha: 0.05);
                              if (chosen != null) {
                                if (isCorrect) {
                                  borderColor = const Color(0xFF10B981);
                                  bgColor = const Color(0xFF10B981).withValues(alpha: 0.2);
                                } else if (isSelected) {
                                  borderColor = const Color(0xFFEF4444);
                                  bgColor = const Color(0xFFEF4444).withValues(alpha: 0.2);
                                }
                              }
                              return GestureDetector(
                                onTap: () {
                                  HapticFeedback.selectionClick();
                                  setState(() => _selectedAnswers[qIdx] = oIdx);
                                  if (oIdx == item.correctIndex) {
                                    PocketGameAudioService.instance.playCorrectSound();
                                  } else {
                                    HapticFeedback.heavyImpact();
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 7),
                                  decoration: BoxDecoration(
                                    color: bgColor,
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: borderColor),
                                  ),
                                  child: Text(
                                    item.options[oIdx],
                                    style: GoogleFonts.notoSansDevanagari(
                                      color: Colors.white,
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                          if (chosen != null) ...[
                            const SizedBox(height: 8),
                            Text(
                              item.explanation,
                              style: GoogleFonts.inter(
                                color: chosen == item.correctIndex
                                    ? const Color(0xFF6EE7B7)
                                    : const Color(0xFFFCA5A5),
                                fontSize: 11.5,
                              ),
                            ),
                          ],
                        ],
                      ),
                    );
                  }),

                  const SizedBox(height: 8),
                  SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      onPressed: _completeStep,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF10B981),
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        'COMPLETE GRAMMAR STEP ✓',
                        style: GoogleFonts.outfit(
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            if (!PocketKidsService.isKidAccount)
              const PocketBannerAdWidget(
                margin: EdgeInsets.only(top: 4, bottom: 2),
              ),
          ],
        ),
      ),
    );
  }
}
