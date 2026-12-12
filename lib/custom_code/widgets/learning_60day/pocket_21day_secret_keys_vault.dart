import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:pocket_mates_app/custom_code/widgets/subscription_page.dart';

class SecretCodeExampleItem {
  final String badge;
  final String sentence;
  final String whyMl;

  const SecretCodeExampleItem({
    required this.badge,
    required this.sentence,
    required this.whyMl,
  });
}

class SecretKeyMnemonic {
  final int day;
  final String code;
  final String topic;
  final String breakdown;
  final String exampleEn;
  final String tipMl;
  final Color color;
  final List<SecretCodeExampleItem> examples;

  const SecretKeyMnemonic({
    required this.day,
    required this.code,
    required this.topic,
    required this.breakdown,
    required this.exampleEn,
    required this.tipMl,
    required this.color,
    this.examples = const [],
  });

  List<SecretCodeExampleItem> get resolvedExamples {
    if (examples.isNotEmpty) return examples;
    final parts = breakdown
        .split('•')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    final sentences = exampleEn
        .split(RegExp(r'(?<=[.!?])\s+'))
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
    final count = parts.length > sentences.length ? parts.length : sentences.length;
    if (count == 0) return const [];
    return List.generate(count, (i) {
      final part = i < parts.length ? parts[i] : code;
      final sent = i < sentences.length ? sentences[i] : exampleEn;
      return SecretCodeExampleItem(
        badge: 'Rule ${i + 1}: $part',
        sentence: sent,
        whyMl: 'ഈ ഉദാഹരണത്തിൽ "$part" എന്ന റൂൾ ഉപയോഗിച്ചിരിക്കുന്നു.',
      );
    });
  }
}

class Pocket21DaySecretKeysVault {
  static const List<SecretKeyMnemonic> allKeys = [
    SecretKeyMnemonic(
      day: 1,
      code: 'H.S.I. + I.A.S.',
      topic: 'Singular / Plural & Do / Does (Most Used)',
      breakdown:
          'H.S.I. (He / She / It) → is / DOES • I.A.S. (I → am, All Singular → is, Several → are)',
      exampleEn:
          'He is ready & does his work. She is smart. They are ready & do practice.',
      tipMl:
          'H.S.I. (He, She, It) വന്നാൽ എപ്പോഴും is / DOES വരും; I വന്നാൽ am / DO; ഒന്നിൽ കൂടുതൽ (You, We, They) വന്നാൽ are / DO!',
      color: Color(0xFFFFD700),
      examples: [
        SecretCodeExampleItem(
          badge: 'H = He (അവൻ - ഒരാൾ)',
          sentence: 'He is ready. He does his work.',
          whyMl: 'He (ഒരാൾ) ആയതുകൊണ്ട് "is"-ഉം "does"-ഉം വന്നു (H.S.I. റൂൾ).',
        ),
        SecretCodeExampleItem(
          badge: 'S = She (അവൾ - ഒരാൾ)',
          sentence: 'She is smart. Does she speak English?',
          whyMl: 'She (ഒരാൾ) ആയതുകൊണ്ട് "is"-ഉം ചോദ്യത്തിൽ "Does"-ഉം വന്നു.',
        ),
        SecretCodeExampleItem(
          badge: 'I = It (അത് - ഒരു കാര്യം)',
          sentence: 'It is simple. It does help me.',
          whyMl: 'It (ഒന്ന്) ആയതുകൊണ്ട് "is"-ഉം "does"-ഉം വന്നു.',
        ),
        SecretCodeExampleItem(
          badge: 'I = I (ഞാൻ)',
          sentence: 'I am learning. I do practice daily.',
          whyMl: '"I" വരുമ്പോൾ എപ്പോഴും "am"-ഉം "do"-ഉം മാത്രമേ വരൂ (I.A.S. റൂൾ).',
        ),
        SecretCodeExampleItem(
          badge: 'S = Several (You / We / They)',
          sentence: 'They are fast. Do you speak English?',
          whyMl: 'ഒന്നിൽ കൂടുതൽ (You/We/They) ആയതുകൊണ്ട് "are"-ഉം "do"-ഉം വന്നു.',
        ),
      ],
    ),
    SecretKeyMnemonic(
      day: 2,
      code: 'I.A.S.',
      topic: 'am / is / are Rule',
      breakdown: 'I → am • All Singular (He/She/It) → is • Several (You/We/They) → are',
      exampleEn: 'I am ready. He is smart. They are learning fast.',
      tipMl: 'I വന്നാൽ am, ഒരാൾ മാത്രം വന്നാൽ is, ഒന്നിൽ കൂടുതൽ വന്നാൽ are.',
      color: Color(0xFF38BDF8),
      examples: [
        SecretCodeExampleItem(
          badge: 'I → am (ഞാൻ)',
          sentence: 'I am ready for today.',
          whyMl: '"I" യോടൊപ്പം എപ്പോഴും "am" ആണ് വരുന്നത്.',
        ),
        SecretCodeExampleItem(
          badge: 'A = All Singular → is',
          sentence: 'He is smart. She is kind. It is good.',
          whyMl: 'ഒരാളെ മാത്രം പറയുമ്പോൾ (He/She/It/Name) "is" വരുന്നു.',
        ),
        SecretCodeExampleItem(
          badge: 'S = Several → are',
          sentence: 'You are great. We are a team. They are fast.',
          whyMl: 'ഒന്നിൽ കൂടുതൽ പേരെ പറയുമ്പോൾ (You/We/They) "are" വരുന്നു.',
        ),
      ],
    ),
    SecretKeyMnemonic(
      day: 3,
      code: 'H.S.I.',
      topic: 'Do vs Does (Questions)',
      breakdown: 'H = He • S = She • I = It → always DOES (others → DO)',
      exampleEn: 'Does he work here? Does she know? Do you speak English?',
      tipMl: 'He, She, It (H.S.I.) വന്നാൽ മാത്രം DOES, ബാക്കി എല്ലാത്തിനും DO!',
      color: Color(0xFF4ADE80),
      examples: [
        SecretCodeExampleItem(
          badge: 'H = He → Does',
          sentence: 'Does he work here?',
          whyMl: 'He ഉള്ളതുകൊണ്ട് ചോദ്യം തുടങ്ങുമ്പോൾ "Does" ഉപയോഗിച്ചു.',
        ),
        SecretCodeExampleItem(
          badge: 'S = She → Does',
          sentence: 'Does she speak English?',
          whyMl: 'She (H.S.I. ഗ്രൂപ്പ്) ആയതുകൊണ്ട് "Does" വന്നു.',
        ),
        SecretCodeExampleItem(
          badge: 'I = It → Does',
          sentence: 'Does it work well?',
          whyMl: 'It (H.S.I. ഗ്രൂപ്പ്) ആയതുകൊണ്ട് "Does" വന്നു.',
        ),
        SecretCodeExampleItem(
          badge: 'Others (I/You/We/They) → Do',
          sentence: 'Do you understand? Do they practice?',
          whyMl: 'H.S.I. അല്ലെങ്കിൽ (I/You/We/They) എപ്പോഴും "Do" ഉപയോഗിക്കണം.',
        ),
      ],
    ),
    SecretKeyMnemonic(
      day: 4,
      code: 'T.N.T.',
      topic: 'This / That / These / Those',
      breakdown: 'T = Touch (Near: This/These) • N = Not near (Far: That/Those) • T = Two+ (Plural)',
      exampleEn: 'This pen is mine; those books on the shelf are yours.',
      tipMl: 'അടുത്തുള്ളത് This/These, ദൂരെയുള്ളത് That/Those.',
      color: Color(0xFFA78BFA),
    ),
    SecretKeyMnemonic(
      day: 5,
      code: 'T.A.P.',
      topic: 'Preposition AT (3 Major Uses)',
      breakdown: 'T = Time (at 7 AM) • A = Address/Exact Point (at the bus stop) • P = Price/Speed (at ₹50)',
      exampleEn: 'Meet me at the station at 6 PM; tickets are at ₹100.',
      tipMl: 'സമയം, കൃത്യമായ സ്ഥലം, വില എന്നിവ ടാപ്പ് (T.A.P.) ചെയ്യാൻ AT ഉപയോഗിക്കുക.',
      color: Color(0xFFFF9F1C),
    ),
    SecretKeyMnemonic(
      day: 6,
      code: 'B.M.C.',
      topic: 'Preposition IN (3 Major Uses)',
      breakdown: 'B = Big Place (in India) • M = Months/Seasons (in May) • C = Centuries/Closed Room (in 2026)',
      exampleEn: 'I live in Kerala and joined this course in May.',
      tipMl: 'വലിയ സ്ഥലം, മാസം, വർഷം, അടഞ്ഞ മുറി — ഇവിടെയെല്ലാം IN!',
      color: Color(0xFF2EC4B6),
    ),
    SecretKeyMnemonic(
      day: 7,
      code: 'D.D.S.',
      topic: 'Preposition ON (3 Major Uses)',
      breakdown: 'D = Days (on Monday) • D = Dates (on 15th Aug) • S = Surface (on the table)',
      exampleEn: 'The meeting is on Monday; the file is on the desk.',
      tipMl: 'ദിവസങ്ങൾ, തീയതികൾ, ഒരു പ്രതലം (Surface) എന്നിവയ്ക്ക് ON.',
      color: Color(0xFFFB7185),
    ),
    SecretKeyMnemonic(
      day: 8,
      code: 'S.H.V.O.',
      topic: 'Universal Sentence Builder',
      breakdown: 'S = Subject • H = Helper (am/will/can) • V = Verb • O = Object',
      exampleEn: 'I (S) can (H) speak (V) English (O) clearly.',
      tipMl: 'ഏത് ഇംഗ്ലീഷ് വാചകവും ഈ 4 കള്ളികളിൽ (S.H.V.O.) കൃത്യമായി ഉണ്ടാക്കാം.',
      color: Color(0xFFFACC15),
    ),
    SecretKeyMnemonic(
      day: 9,
      code: 'N.O.W.',
      topic: 'Present Continuous (-ing)',
      breakdown: 'N = Now happening • O = Ongoing action • W = With am/is/are + V-ing',
      exampleEn: 'I am practicing my English speaking right now.',
      tipMl: 'ഇപ്പോൾ നടന്നുകൊണ്ടിരിക്കുന്ന കാര്യങ്ങൾക്ക് am/is/are + -ing ചേർക്കുക.',
      color: Color(0xFF34D399),
    ),
    SecretKeyMnemonic(
      day: 10,
      code: 'V2-Y',
      topic: 'Simple Past (Yesterday)',
      breakdown: 'Positive = Subject + V2 (went, ate) • Question = Did + V1?',
      exampleEn: 'I went to the office yesterday. Did you call him?',
      tipMl: 'കഴിഞ്ഞുപോയ കാര്യത്തിന് V2 ഉപയോഗിക്കുക; Did വന്നാൽ പിന്നെ V1 മതി!',
      color: Color(0xFF60A5FA),
    ),
    SecretKeyMnemonic(
      day: 11,
      code: 'D.N.1',
      topic: 'Past Negative (Didn\'t + V1)',
      breakdown: 'D = Didn\'t • N = Never use V2 after didn\'t • 1 = Always use V1',
      exampleEn: 'I didn\'t go there (NOT didn\'t went).',
      tipMl: 'Didn\'t-ന് ശേഷം എപ്പോഴും Verb-ന്റെ ഒന്നാമത്തെ രൂപം (V1) മാത്രം!',
      color: Color(0xFFF472B6),
    ),
    SecretKeyMnemonic(
      day: 12,
      code: 'W.I.G.',
      topic: 'Future Talk (Will vs Going to)',
      breakdown: 'W = Will (Instant decision) • I = Intention • G = Going to (Already planned)',
      exampleEn: 'I will help you now. I am going to start a business next month.',
      tipMl: 'പെട്ടെന്നുള്ള തീരുമാനത്തിന് Will; മുൻകൂട്ടി പ്ലാൻ ചെയ്തതിന് Going to.',
      color: Color(0xFFC084FC),
    ),
    SecretKeyMnemonic(
      day: 13,
      code: 'C.C.W.',
      topic: 'Polite Requests (Can/Could/Would)',
      breakdown: 'C = Can (Friends) • C = Could (Polite) • W = Would you mind / Could you please (Very Polite)',
      exampleEn: 'Could you please send me the report?',
      tipMl: 'ബഹുമാനത്തോടെ ചോദിക്കാൻ "Could you please..." ഉപയോഗിച്ചാൽ സൂപ്പറാകും.',
      color: Color(0xFF38BDF8),
    ),
    SecretKeyMnemonic(
      day: 14,
      code: 'S.M.H.',
      topic: 'Advice & Rules (Should/Must/Have to)',
      breakdown: 'S = Should (Advice) • M = Must (Strong rule) • H = Have to (External duty)',
      exampleEn: 'You should practice daily. You must wear a seatbelt.',
      tipMl: 'ഉപദേശത്തിന് Should, നിർബന്ധ നിയമത്തിന് Must / Have to.',
      color: Color(0xFFFBBF24),
    ),
    SecretKeyMnemonic(
      day: 15,
      code: '5W-1H',
      topic: 'Question Power Keys',
      breakdown: 'What • Where • When • Why • Who • How (+ Helper + Subject)',
      exampleEn: 'Where do you live? How did you solve this?',
      tipMl: 'WH-വാക്കിന് തൊട്ടുപിന്നാലെ Helper (do/did/is/can) ഇടാൻ മറക്കരുത്!',
      color: Color(0xFF4ADE80),
    ),
    SecretKeyMnemonic(
      day: 16,
      code: 'P.P.P.',
      topic: 'Present Perfect (Just Finished)',
      breakdown: 'P = Past action with present result • P = Partner (have/has) • P = Past Participle (V3)',
      exampleEn: 'I have completed my work. She has arrived.',
      tipMl: 'ഇപ്പോൾ തീർന്ന കാര്യത്തിന് have/has + V3 (done, seen, gone) ഉപയോഗിക്കുക.',
      color: Color(0xFFFB923C),
    ),
    SecretKeyMnemonic(
      day: 17,
      code: 'F.S.T.',
      topic: 'For vs Since (Time Duration)',
      breakdown: 'F = For (Total duration: 2 hours, 5 days) • S = Since (Exact start point: 9 AM, Monday)',
      exampleEn: 'I have been waiting for 2 hours since 8 AM.',
      tipMl: 'ആകെ സമയത്തിന് For; തുടങ്ങിയ സമയത്തിന് Since.',
      color: Color(0xFFA78BFA),
    ),
    SecretKeyMnemonic(
      day: 18,
      code: 'A.B.S.',
      topic: 'Sentence Connectors',
      breakdown: 'A = And (Add) • B = But (Contrast) • S = So / Because (Result / Reason)',
      exampleEn: 'I was tired, but I practiced because I want fluency.',
      tipMl: 'രണ്ട് ചെറിയ വാചകങ്ങൾ And, But, Because, So വെച്ച് ഒറ്റ വരിയാക്കാം.',
      color: Color(0xFF2DD4BF),
    ),
    SecretKeyMnemonic(
      day: 19,
      code: 'P.E.A.',
      topic: 'Job & Viva Answer Formula',
      breakdown: 'P = Point (Direct answer) • E = Example (Proof) • A = Action/Result',
      exampleEn: 'I am a fast learner; for example, I built 2 apps in college.',
      tipMl: 'ഇന്റർവ്യൂവിലും വൈവയിലും ഉത്തരം പറയാൻ P.E.A. ഫോർമുല ഉപയോഗിക്കുക.',
      color: Color(0xFFF43F5E),
    ),
    SecretKeyMnemonic(
      day: 20,
      code: 'F.B.C.',
      topic: 'Natural Conversation Openers',
      breakdown: 'F = Friendly greeting • B = Bridge question • C = Compliment/Comment',
      exampleEn: 'Hi! How is your day going? By the way, nice presentation!',
      tipMl: 'ആരോടും മടിയില്ലാതെ സംസാരം തുടങ്ങാൻ F.B.C. രീതി സഹായിക്കും.',
      color: Color(0xFF818CF8),
    ),
    SecretKeyMnemonic(
      day: 21,
      code: 'C.A.P.',
      topic: '21-Day Confidence Master Key',
      breakdown: 'C = Clarity (Slow & clear) • A = Active listening • P = Practice 10 mins daily',
      exampleEn: 'I don\'t need perfection to speak; I speak with clarity and confidence!',
      tipMl: 'വേഗത്തിലല്ല, വ്യക്തമായി (Clarity) സംസാരിക്കുകയാണ് യഥാർത്ഥ ഇംഗ്ലീഷ് വിജയം!',
      color: Color(0xFFFFD700),
    ),
  ];

  static Future<void> show(BuildContext context, {int currentDay = 1}) {
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => _SecretKeysVaultSheet(currentDay: currentDay),
    );
  }

  /// Opens ONLY a single day's Secret Code Chest (Treasure Hunt reveal)
  static Future<void> showSingleKey(BuildContext context, int day) {
    final item = allKeys.firstWhere(
      (k) => k.day == day,
      orElse: () => allKeys.first,
    );
    return showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: const Color(0xFF111624),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: item.color.withValues(alpha: 0.7), width: 1.5),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: item.color.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text('🔓', style: TextStyle(fontSize: 22)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Day ${item.day} Secret Code Unlocked!',
                          style: GoogleFonts.outfit(
                            color: item.color,
                            fontWeight: FontWeight.w900,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          item.topic,
                          style: GoogleFonts.inter(
                            color: Colors.white70,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                decoration: BoxDecoration(
                  color: item.color.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: item.color.withValues(alpha: 0.45)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SECRET KEY: ${item.code}',
                      style: GoogleFonts.outfit(
                        color: item.color,
                        fontWeight: FontWeight.w900,
                        fontSize: 18,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      item.breakdown,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '💬 Example:\n"${item.exampleEn}"',
                style: GoogleFonts.inter(
                  color: Colors.lightBlueAccent,
                  fontSize: 12.5,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '💡 ${item.tipMl}',
                style: GoogleFonts.inter(
                  color: const Color(0xFFFFFC00),
                  fontSize: 12.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: item.color,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () => Navigator.pop(ctx),
                  child: Text(
                    'Got it! Keep Climbing 🚀',
                    style: GoogleFonts.outfit(fontWeight: FontWeight.w900),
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

class _SecretKeysVaultSheet extends StatefulWidget {
  final int currentDay;
  const _SecretKeysVaultSheet({required this.currentDay});

  @override
  State<_SecretKeysVaultSheet> createState() => _SecretKeysVaultSheetState();
}

class _SecretKeysVaultSheetState extends State<_SecretKeysVaultSheet> {
  String _filter = 'All';

  @override
  Widget build(BuildContext context) {
    final items = Pocket21DaySecretKeysVault.allKeys.where((k) {
      if (_filter == 'W1') return k.day <= 7;
      if (_filter == 'W2') return k.day >= 8 && k.day <= 14;
      if (_filter == 'W3') return k.day >= 15 && k.day <= 21;
      return true;
    }).toList();

    return Container(
      height: MediaQuery.of(context).size.height * 0.86,
      decoration: const BoxDecoration(
        color: Color(0xFF0E121D),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          const SizedBox(height: 10),
          Container(
            width: 44,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(18, 14, 12, 8),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFD700).withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text('🔐', style: TextStyle(fontSize: 20)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '21-Day Secret Code Vault',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFFFFD700),
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        '21 Secret Keys • 21 ദിവസം കൊണ്ട് ഇംഗ്ലീഷ് ഹാക്ക് ചെയ്യൂ!',
                        style: GoogleFonts.inter(
                          color: Colors.white70,
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.close, color: Colors.white54),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            child: Row(
              children: [
                _buildFilterChip('All', 'All (21)'),
                const SizedBox(width: 8),
                _buildFilterChip('W1', 'Week 1 (1-7)'),
                const SizedBox(width: 8),
                _buildFilterChip('W2', 'Week 2 (8-14)'),
                const SizedBox(width: 8),
                _buildFilterChip('W3', 'Week 3 (15-21)'),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 24),
              itemCount: items.length,
              itemBuilder: (context, idx) {
                final item = items[idx];
                final isUnlocked = item.day <= widget.currentDay;
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF161B2A),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: item.color.withValues(alpha: isUnlocked ? 0.55 : 0.2),
                    ),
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
                              color: item.color.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              'KEY: ${item.code}',
                              style: GoogleFonts.outfit(
                                color: item.color,
                                fontWeight: FontWeight.w900,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              item.topic,
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13.5,
                              ),
                            ),
                          ),
                          Text(
                            isUnlocked ? '✅ Day ${item.day}' : 'Day ${item.day}',
                            style: GoogleFonts.inter(
                              color: isUnlocked
                                  ? Colors.greenAccent
                                  : Colors.white54,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item.breakdown,
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...item.resolvedExamples.map((ex) => Container(
                            width: double.infinity,
                            margin: const EdgeInsets.only(bottom: 6),
                            padding: const EdgeInsets.all(9),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.28),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: item.color.withValues(alpha: 0.3),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  ex.badge,
                                  style: GoogleFonts.outfit(
                                    color: item.color,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '"${ex.sentence}"',
                                  style: GoogleFonts.inter(
                                    color: Colors.lightBlueAccent,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  '↳ ${ex.whyMl}',
                                  style: GoogleFonts.inter(
                                    color: Colors.white70,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          )),
                      const SizedBox(height: 4),
                      Text(
                        '💡 ${item.tipMl}',
                        style: GoogleFonts.inter(
                          color: const Color(0xFFFFFC00),
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String id, String label) {
    final active = _filter == id;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          setState(() => _filter = id);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 7),
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: active ? const Color(0xFFFFD700) : const Color(0xFF1A2033),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            label,
            style: GoogleFonts.outfit(
              color: active ? Colors.black : Colors.white70,
              fontWeight: FontWeight.w800,
              fontSize: 11,
            ),
          ),
        ),
      ),
    );
  }
}

/// Milestone Syllabus Brief Bottom Sheet for 21 / 30 / 60 / 75 / 90 Days
class PocketMilestoneBriefSheet {
  static Future<void> show(
    BuildContext context, {
    required int milestoneDay,
    required int currentDay,
    required VoidCallback onJumpToHouse,
  }) {
    final info = _getInfo(milestoneDay);
    return showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF111624),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Row(
              children: [
                Text(info.icon, style: const TextStyle(fontSize: 26)),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        info.title,
                        style: GoogleFonts.outfit(
                          color: const Color(0xFFFFD700),
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        info.subtitle,
                        style: GoogleFonts.inter(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...info.bullets.map(
              (b) => Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('• ',
                        style: TextStyle(
                            color: Color(0xFFFFD700),
                            fontWeight: FontWeight.bold)),
                    Expanded(
                      child: Text(
                        b,
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 12.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 14),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFD700),
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(ctx);
                  onJumpToHouse();
                },
                icon: const Icon(Icons.explore_rounded, size: 18),
                label: Text(
                  'Jump to Day $milestoneDay House',
                  style: GoogleFonts.outfit(fontWeight: FontWeight.w900),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  static ({String icon, String title, String subtitle, List<String> bullets})
      _getInfo(int day) {
    switch (day) {
      case 21:
        return (
          icon: '🏁',
          title: 'Day 21: First Challenge Finish Pack',
          subtitle: '21 ദിവസം കൊണ്ട് സംസാര ഇംഗ്ലീഷ് അടിത്തറ (Priority)',
          bullets: const [
            '21 Secret Codes (T.A.P., B.M.C., D.D.S., I.A.S., H.S.I., S.H.V.O.)',
            'Self Intro, Present, Past & Future സംസാരം',
            'Real-life Scenarios: Shopping, Travel, Doctor, Bank, Interview',
            'Day 21-ൽ 🏁 1st Challenge Finish House അച്ചീവ്മെന്റ്!',
          ],
        );
      case 30:
        return (
          icon: '⭐',
          title: 'Day 30: Expert Level 1 (1 Month)',
          subtitle: 'Articles, Comparisons & 3-Min Conversation',
          bullets: const [
            'Articles (A/An/The), Possessives & Superlatives',
            'Connectors വെച്ച് നീണ്ട വാചകങ്ങൾ നിർമ്മിക്കൽ',
            'Day 30 Foundation Capstone & Silver B1 Rank',
          ],
        );
      case 60:
        return (
          icon: '💼',
          title: 'Day 60: Career & Pro Fluency (2 Months)',
          subtitle: 'Workplace, Client Calls & Confident Grammar',
          bullets: const [
            'Active/Passive, Conditionals & Formal Communication',
            'Office Meetings, Presentations & Storytelling',
            'Gold C1 Rank Milestone',
          ],
        );
      case 75:
        return (
          icon: '🔥',
          title: 'Day 75: High Expert Level',
          subtitle: 'Debates, Idioms & Complex Situations',
          bullets: const [
            'Advanced Idioms, Phrasal Verbs & Negotiation',
            'Spontaneous Public Speaking & Debate Mastery',
          ],
        );
      default:
        return (
          icon: '👑',
          title: 'Day 90: Peak Master & Certificate',
          subtitle: 'Hard Expert Level + Official Graduation Certificate',
          bullets: const [
            'C2 Peak Fluency & Real-World Executive Mastery',
            'Official 90-Day Graduation Certificate (Day 90-ൽ മാത്രം!)',
          ],
        );
    }
  }
}

/// 🔐 Full-Screen Secret Code Reveal + Mini Practice + VIP Instant Unlock Page
class PocketSecretCodeFullScreenPage extends StatefulWidget {
  final int day;
  final SecretKeyMnemonic? customKey;
  final List<({String q, List<String> opts, int ans})>? customDrills;

  /// Track name shown in the heading, e.g. "Arabic Fluency" / "German Fluency".
  final String trackLabel;

  /// 'ar' | 'de' | 'hi' | null. When set, every example is tappable to hear it.
  final String? speakLang;
  const PocketSecretCodeFullScreenPage({
    super.key,
    required this.day,
    this.customKey,
    this.customDrills,
    this.trackLabel = 'English Grammar',
    this.speakLang,
  });

  static Future<void> open(
    BuildContext context, {
    required int day,
    SecretKeyMnemonic? customKey,
    List<({String q, List<String> opts, int ans})>? customDrills,
    String trackLabel = 'English Grammar',
    String? speakLang,
  }) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => PocketSecretCodeFullScreenPage(
          day: day,
          customKey: customKey,
          customDrills: customDrills,
          trackLabel: trackLabel,
          speakLang: speakLang,
        ),
      ),
    );
  }

  @override
  State<PocketSecretCodeFullScreenPage> createState() =>
      _PocketSecretCodeFullScreenPageState();
}

class _PocketSecretCodeFullScreenPageState
    extends State<PocketSecretCodeFullScreenPage> {
  final Map<int, int> _answers = {};
  final Set<int> _revealed = {};
  final FlutterTts _tts = FlutterTts();

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  /// Speaks one example in the track language. Arabic gets pure Arabic script only.
  Future<void> _speakExample(String sentence) async {
    HapticFeedback.selectionClick();
    final lang = widget.speakLang;
    if (lang == null) return;
    if (lang == 'ar') {
      // Arabic: read the bracketed transliteration with the English voice.
      final m = RegExp(r'[\(\[]([^\)\]]+)[\)\]]').firstMatch(sentence);
      final translit = (m?.group(1) ?? '').replaceAll(RegExp(r'[#\-–—]+'), ' ').trim();
      if (translit.isEmpty) return;
      try {
        await _tts.stop();
        await _tts.setLanguage('en-IN');
        await _tts.setSpeechRate(0.36);
        await _tts.speak(translit);
      } catch (_) {}
      return;
    }
    // German / Hindi: drop bracketed transliteration/translation before speaking.
    final clean = sentence
        .replaceAll(RegExp(r'\s*[\(\[][^\)\]]*[\)\]]'), ' ')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
    if (clean.isEmpty) return;
    try {
      await _tts.stop();
      await _tts.setLanguage(lang == 'de' ? 'de-DE' : 'hi-IN');
      await _tts.setSpeechRate(0.42);
      await _tts.speak(clean);
    } catch (_) {}
  }

  SecretKeyMnemonic get _item {
    if (widget.customKey != null) return widget.customKey!;
    final keys = Pocket21DaySecretKeysVault.allKeys;
    final idx = ((widget.day - 1) % keys.length);
    return keys[idx];
  }

  List<({String q, List<String> opts, int ans})> _build10Drills(
      SecretKeyMnemonic item) {
    if (widget.customDrills != null && widget.customDrills!.isNotEmpty) {
      return _shuffleDrillOptions(widget.customDrills!, widget.day);
    }
    if (widget.day == 1 && widget.customKey == null) {
      return _shuffleDrillOptions(const [
        (q: '1. "___ she speak English?"', opts: ['Does', 'Do', 'Are', 'Am'], ans: 0),
        (q: '2. "They ___ ready for the test."', opts: ['are', 'is', 'am', 'does'], ans: 0),
        (q: '3. "He ___ his homework daily."', opts: ['does', 'do', 'are', 'am'], ans: 0),
        (q: '4. "___ you live in Kochi?"', opts: ['Do', 'Does', 'Is', 'Am'], ans: 0),
        (q: '5. "I ___ learning fast!"', opts: ['am', 'is', 'are', 'does'], ans: 0),
        (q: '6. "It ___ not work like that."', opts: ['does', 'do', 'are', 'am'], ans: 0),
        (q: '7. "We ___ good friends."', opts: ['are', 'is', 'am', 'does'], ans: 0),
        (q: '8. "___ Arun come here often?"', opts: ['Does', 'Do', 'Are', 'Am'], ans: 0),
        (q: '9. "My brother ___ a student."', opts: ['is', 'are', 'am', 'do'], ans: 0),
        (q: '10. "___ they know the secret?"', opts: ['Do', 'Does', 'Is', 'Am'], ans: 0),
      ], widget.day);
    }
    final rawDrills = List<({String q, List<String> opts, int ans})>.generate(10, (i) {
      final n = i + 1;
      if (i % 3 == 0) {
        return (
          q: '$n. Choose the sentence that correctly applies "${item.code}" (${item.topic}):',
          opts: [
            item.exampleEn,
            'She doesn\'t went there yesterday.',
            'They is coming tomorrow morning.',
            'I am agree with you completely.',
          ],
          ans: 0,
        );
      } else if (i % 3 == 1) {
        return (
          q: '$n. What does "${item.code}" remind you of?',
          opts: [
            item.breakdown,
            'Only used in passive voice questions',
            'Never use with singular subjects',
            'Only used for past tense negatives',
          ],
          ans: 0,
        );
      } else {
        return (
          q: '$n. Pick the BEST shortcut for ${item.topic}:',
          opts: [
            'Apply Key: ${item.code}',
            'Ignore grammar order',
            'Always add -ed to every verb',
            'Replace all verbs with is',
          ],
          ans: 0,
        );
      }
    });
    return _shuffleDrillOptions(rawDrills, widget.day);
  }

  List<({String q, List<String> opts, int ans})> _shuffleDrillOptions(
      List<({String q, List<String> opts, int ans})> list, int day) {
    return List.generate(list.length, (i) {
      final d = list[i];
      final correctText = d.opts[d.ans];
      final shuffled = List<String>.from(d.opts)
        ..shuffle(math.Random(day * 97 + i * 31 + 7));
      // Guarantee not all questions land on index 0
      if (shuffled.indexOf(correctText) == 0 && shuffled.length > 1) {
        final swapIdx = 1 + (i % (shuffled.length - 1));
        final tmp = shuffled[0];
        shuffled[0] = shuffled[swapIdx];
        shuffled[swapIdx] = tmp;
      }
      return (q: d.q, opts: shuffled, ans: shuffled.indexOf(correctText));
    });
  }

  @override
  Widget build(BuildContext context) {
    final item = _item;
    final drills = _build10Drills(item);
    final correctCount = drills
        .asMap()
        .entries
        .where((e) => _answers[e.key] == e.value.ans)
        .length;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F1629),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          '🔐 ${widget.trackLabel} Secret Code ${widget.day}',
          style: GoogleFonts.outfit(
            color: item.color,
            fontWeight: FontWeight.w900,
            fontSize: 17,
          ),
        ),
        actions: [
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 14),
              child: Text(
                '✅ $correctCount/10',
                style: GoogleFonts.outfit(
                  color: Colors.greenAccent,
                  fontWeight: FontWeight.w900,
                  fontSize: 13,
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Secret Code Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    item.color.withValues(alpha: 0.22),
                    const Color(0xFF141B2D),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: item.color.withValues(alpha: 0.65),
                  width: 1.5,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: item.color,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      '${widget.trackLabel.toUpperCase()} SECRET CODE ${widget.day}',
                      style: GoogleFonts.outfit(
                        color: Colors.black,
                        fontWeight: FontWeight.w900,
                        fontSize: 10.5,
                        letterSpacing: 0.6,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    item.code,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 28,
                      letterSpacing: 1.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item.topic,
                    style: GoogleFonts.outfit(
                      color: item.color,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      item.breakdown,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        height: 1.45,
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '💬 Step-by-Step Examples (എന്തുകൊണ്ട് ഇങ്ങനെ വന്നു?):',
                    style: GoogleFonts.outfit(
                      color: item.color,
                      fontSize: 13,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...item.resolvedExamples.asMap().entries.map((entry) {
                    final exIdx = entry.key;
                    final ex = entry.value;
                    final revealed = _revealed.contains(exIdx);
                    return InkWell(
                      borderRadius: BorderRadius.circular(12),
                      onTap: () {
                        HapticFeedback.selectionClick();
                        setState(() => _revealed.add(exIdx));
                        if (widget.speakLang != null) _speakExample(ex.sentence);
                      },
                      child: Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.all(11),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: item.color.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              ex.badge,
                              style: GoogleFonts.outfit(
                                color: item.color,
                                fontSize: 12,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Text(
                                    '"${ex.sentence}"',
                                    style: GoogleFonts.inter(
                                      color: Colors.lightBlueAccent,
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ),
                                if (widget.speakLang != null)
                                  Padding(
                                    padding: const EdgeInsets.only(left: 6),
                                    child: Icon(Icons.volume_up_rounded,
                                        color: item.color, size: 20),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 3),
                            AnimatedCrossFade(
                              duration: const Duration(milliseconds: 220),
                              crossFadeState: revealed
                                  ? CrossFadeState.showSecond
                                  : CrossFadeState.showFirst,
                              firstChild: Text(
                                widget.speakLang != null
                                    ? '👆 Tap to hear it & reveal why'
                                    : '👆 Tap to reveal why',
                                style: GoogleFonts.inter(
                                  color: Colors.white54,
                                  fontSize: 11.5,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                              secondChild: Text(
                                '↳ ${ex.whyMl}',
                                style: GoogleFonts.inter(
                                  color: Colors.white70,
                                  fontSize: 12,
                                  height: 1.35,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                  const SizedBox(height: 8),
                  Text(
                    '💡 ${item.tipMl}',
                    style: GoogleFonts.inter(
                      color: const Color(0xFFFFFC00),
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            Text(
              '⚡ Try This Secret Code',
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),

            ...List.generate(drills.length, (qIdx) {
              final d = drills[qIdx];
              final picked = _answers[qIdx];
              final answered = picked != null;
              return Container(
                margin: const EdgeInsets.only(bottom: 14),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF13192B),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      d.q,
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 13.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    ...List.generate(d.opts.length, (optIdx) {
                      final isSel = picked == optIdx;
                      final isCorr = optIdx == d.ans;
                      Color bCol = Colors.white12;
                      Color bg = const Color(0xFF1A2238);
                      if (answered) {
                        if (isCorr) {
                          bCol = Colors.greenAccent;
                          bg = Colors.green.withValues(alpha: 0.22);
                        } else if (isSel) {
                          bCol = Colors.redAccent;
                          bg = Colors.red.withValues(alpha: 0.22);
                        }
                      }
                      return GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          setState(() => _answers[qIdx] = optIdx);
                        },
                        child: Container(
                          width: double.infinity,
                          margin: const EdgeInsets.only(bottom: 6),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            color: bg,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: bCol),
                          ),
                          child: Text(
                            d.opts[optIdx],
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      );
                    }),
                    if (answered) ...[
                      const SizedBox(height: 8),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: (picked == d.ans
                                  ? Colors.green
                                  : Colors.amber)
                              .withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: (picked == d.ans
                                    ? Colors.greenAccent
                                    : Colors.amberAccent)
                                .withValues(alpha: 0.55),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              picked == d.ans
                                  ? '✅ Correct! Answer: ${d.opts[d.ans]}'
                                  : '💡 Correct Answer: ${d.opts[d.ans]}',
                              style: GoogleFonts.outfit(
                                color: picked == d.ans
                                    ? Colors.greenAccent
                                    : Colors.amberAccent,
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Rule (${item.code}): ${item.breakdown}\n${item.tipMl}',
                              style: GoogleFonts.inter(
                                color: Colors.white.withValues(alpha: 0.9),
                                fontSize: 11.5,
                                height: 1.4,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ],
                ),
              );
            }),

            const SizedBox(height: 12),

            // Minimal VIP Instant Unlock All 21 Secret Codes at the bottom
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF14192B),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xFFFFD700).withValues(alpha: 0.4),
                ),
              ),
              child: Row(
                children: [
                  const Text('👑', style: TextStyle(fontSize: 20)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Unlock All 21 Secret Codes Immediately (No Ads)',
                      style: GoogleFonts.inter(
                        color: Colors.white70,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFD700),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SubscriptionPage(),
                        ),
                      );
                    },
                    child: Text(
                      'VIP',
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.w900,
                        fontSize: 12,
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
}
