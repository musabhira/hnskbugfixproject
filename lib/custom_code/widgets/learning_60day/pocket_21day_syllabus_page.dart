import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_day_open_world_adventure_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/subscription_page.dart';

/// Milestone phase entry for Expert Learning (Days 22–90)
class ExpertLearningPhase {
  final String dayRange;
  final String milestoneTag;
  final String title;
  final String outcome;
  final String secretNote;

  const ExpertLearningPhase({
    required this.dayRange,
    required this.milestoneTag,
    required this.title,
    required this.outcome,
    required this.secretNote,
  });
}

/// Reusable Finishing Point Banner + PDF-Style Expert Learning Card (Days 22–90)
class Expert90DaySyllabusPdfCard extends StatelessWidget {
  final String finishHeadline;
  final String finishSubMl;
  final String trackTitle;
  final List<ExpertLearningPhase> phases;

  const Expert90DaySyllabusPdfCard({
    super.key,
    required this.finishHeadline,
    required this.finishSubMl,
    required this.trackTitle,
    required this.phases,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 16),
        // 🎉 21-Day Finishing Point Banner
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF065F46), Color(0xFF047857)],
            ),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: const Color(0xFF34D399),
              width: 1.4,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text('🏁', style: TextStyle(fontSize: 20)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      finishHeadline,
                      style: GoogleFonts.outfit(
                        color: const Color(0xFFFFD700),
                        fontSize: 15.5,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                finishSubMl,
                style: GoogleFonts.notoSansMalayalam(
                  color: Colors.white,
                  fontSize: 12.5,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        // 📄 Expert Learning Card (Days 22–90: 30, 60, 75, 90)
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFF8FAFC),
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.35),
                blurRadius: 12,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFF312E81),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'EXPERT LEARNING • DAYS 22–90',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFFFFD700),
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  const Spacer(),
                  Text(
                    'Day 30 • 60 • 75 • 90',
                    style: GoogleFonts.outfit(
                      color: const Color(0xFF4338CA),
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                '$trackTitle — Expert Learning (Days 22–90)',
                style: GoogleFonts.outfit(
                  color: const Color(0xFF0F172A),
                  fontSize: 17,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '21 ദിവസത്തിന് ശേഷം Day 30, 60, 75, 90 എന്നിങ്ങനെ പ്രൊഫഷണൽ ലെവലിലേക്ക് ഉയർത്തുന്ന സമ്പൂർണ്ണ എക്സ്പെർട്ട് സിലബസ്.',
                style: GoogleFonts.notoSansMalayalam(
                  color: const Color(0xFF475569),
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
              const Divider(height: 22, color: Color(0xFFCBD5E1)),
              ...phases.map((p) => Container(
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
                                color: const Color(0xFF4338CA),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                p.dayRange,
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
                                '🏆 ${p.milestoneTag} • ${p.secretNote}',
                                style: GoogleFonts.outfit(
                                  color: const Color(0xFF047857),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Text(
                          p.title,
                          style: GoogleFonts.outfit(
                            color: const Color(0xFF0F172A),
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '✓ ${p.outcome}',
                          style: GoogleFonts.inter(
                            color: const Color(0xFF475569),
                            fontSize: 11.5,
                          ),
                        ),
                      ],
                    ),
                  )),
            ],
          ),
        ),
      ],
    );
  }
}

/// 📄 Clean PDF-Style 90-Day English Syllabus & Secret Code Location Guide
/// Shows Phase 1 (Days 1..21) + Finishing Point + Phase 2 Expert Learning (Days 22..90),
/// plus Premium VIP benefits (No Ads + All Secret Codes Unlocked Immediately).
class Pocket21DaySyllabusPage extends StatelessWidget {
  const Pocket21DaySyllabusPage({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => const Pocket21DaySyllabusPage(),
      ),
    );
  }

  static const List<({int day, String topic, String outcome})> _topics = [
    (
      day: 1,
      topic: 'Personal Pronouns, Self Intro & Singular/Plural Basics',
      outcome: 'Confident self-introduction & am/is/are + do/does',
    ),
    (
      day: 2,
      topic: 'Present State of Being (am / is / are)',
      outcome: 'Describe yourself, people & situations accurately',
    ),
    (
      day: 3,
      topic: 'Basic Nouns, Action Verbs & Daily Questions (Do / Does)',
      outcome: 'Ask everyday questions cleanly',
    ),
    (
      day: 4,
      topic: 'Demonstratives (This / That / These / Those)',
      outcome: 'Point & talk about objects near and far',
    ),
    (
      day: 5,
      topic: 'Shopping, Bakery & Preposition AT',
      outcome: 'Polite ordering, pricing & exact time/place',
    ),
    (
      day: 6,
      topic: 'Travel, Directions & Preposition IN',
      outcome: 'Navigate stations, cities & closed spaces',
    ),
    (
      day: 7,
      topic: 'Health, Doctor Visit & Preposition ON',
      outcome: 'Explain symptoms, dates & days clearly',
    ),
    (
      day: 8,
      topic: 'Banking, UPI Inquiries & Universal Sentence Builder',
      outcome: 'Frame clear S+H+V+O sentences effortlessly',
    ),
    (
      day: 9,
      topic: 'House Hunting, Renting & Ongoing Actions (-ing)',
      outcome: 'Talk about what is happening right now',
    ),
    (
      day: 10,
      topic: 'Tech Support, Wi-Fi & Simple Past (Yesterday)',
      outcome: 'Describe past events & ask Did you...?',
    ),
    (
      day: 11,
      topic: 'Job Interviews, Self-Pitch & Past Negatives (Didn\'t)',
      outcome: 'Answer interview questions without V2 mistakes',
    ),
    (
      day: 12,
      topic: 'Airport Check-In, Hotel & Future Plans (Will / Going to)',
      outcome: 'Express instant decisions & planned trips',
    ),
    (
      day: 13,
      topic: 'Client Pitch, Meetings & Polite Requests (Can/Could/Would)',
      outcome: 'Sound polite & professional in any meeting',
    ),
    (
      day: 14,
      topic: 'Emergencies & Rules / Advice (Should / Must / Have to)',
      outcome: 'Give advice & handle urgent situations',
    ),
    (
      day: 15,
      topic: 'Power Question Framing (What, Where, When, Why, How)',
      outcome: 'Lead conversations with sharp WH-questions',
    ),
    (
      day: 16,
      topic: 'Recent Results & Present Perfect (Have / Has + V3)',
      outcome: 'Report completed work naturally',
    ),
    (
      day: 17,
      topic: 'Time Duration (For vs Since)',
      outcome: 'Talk about how long you have been doing something',
    ),
    (
      day: 18,
      topic: 'Connecting Ideas (And, But, Because, So)',
      outcome: 'Speak in smooth, connected sentences',
    ),
    (
      day: 19,
      topic: 'Structured Interview & Viva Answers',
      outcome: 'Give Point + Example + Action answers',
    ),
    (
      day: 20,
      topic: 'Natural Conversation Openers & Small Talk',
      outcome: 'Start and continue friendly English chats',
    ),
    (
      day: 21,
      topic: '21-Day Spoken Mastery & Confidence Capstone',
      outcome: 'Complete 21-Day Foundation & Unlock Achievement!',
    ),
  ];

  static const List<ExpertLearningPhase> _expertPhases = [
    ExpertLearningPhase(
      dayRange: 'DAYS 22–30',
      milestoneTag: 'Day 30 Milestone',
      title: 'Intermediate Fluency, Conditionals & Real-Life Storytelling',
      outcome:
          'Master If-clauses, Modals (Might/Would/Could Have) & smooth past-to-present narration',
      secretNote: 'A2→B1 Bridge',
    ),
    ExpertLearningPhase(
      dayRange: 'DAYS 31–45',
      milestoneTag: 'Day 45 Checkpoint',
      title: 'Workplace English, Emails, Presentations & Phrasal Verbs',
      outcome:
          'Lead meetings, handle client calls & use 150+ high-frequency phrasal verbs naturally',
      secretNote: 'Pro Workplace Pack',
    ),
    ExpertLearningPhase(
      dayRange: 'DAYS 46–60',
      milestoneTag: 'Day 60 Milestone',
      title: 'Debate, Persuasion, Idioms & Complex Sentence Connectors',
      outcome:
          'Express opinions clearly with Although, Despite, However & native idioms',
      secretNote: 'B2 Upper-Intermediate',
    ),
    ExpertLearningPhase(
      dayRange: 'DAYS 61–75',
      milestoneTag: 'Day 75 Milestone',
      title: 'Executive Communication, IELTS/Interview Drills & Rapid Thinking',
      outcome:
          'Answer unexpected questions fluently without translating in your head',
      secretNote: 'Zero-Hesitation Fluency',
    ),
    ExpertLearningPhase(
      dayRange: 'DAYS 76–90',
      milestoneTag: 'Day 90 Mastery',
      title: 'C1 Peak Mastery, Public Speaking & Citadel Grand Finale',
      outcome:
          'Full 90-Day English Mastery Certificate & President Citadel Victory',
      secretNote: '90-Day Grand Certificate',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F1629),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          '📄 Syllabus & Secret Map',
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.outfit(
            color: const Color(0xFFFFD700),
            fontWeight: FontWeight.w900,
            fontSize: 16.5,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 14, 16, 32),
        children: [
          // PDF Document Header Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.35),
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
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
                        'PDF SYLLABUS',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFFFFD700),
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      'Days 1–21 + Expert 22–90',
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
                  'What You Will Master in 21 Days',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF0F172A),
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'ഓരോ ദിവസവും പഠിക്കേണ്ട ടോപ്പിക്കുകളും, ആ ദിവസത്തെ Secret Code ഏത് സ്റ്റെപ്പിന് ശേഷമാണ് അൺലോക്ക് ആകുന്നത് എന്നും താഴെ കാണാം.',
                  style: GoogleFonts.inter(
                    color: const Color(0xFF475569),
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
                const Divider(height: 22, color: Color(0xFFCBD5E1)),
                ..._topics.map((item) {
                  final secretStep =
                      PocketDayOpenWorldAdventurePage.secretCodeStepForDay(
                          item.day);
                  return Container(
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
                                color: const Color(0xFF1D4ED8),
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
                                '🔐 Secret Code ${item.day} → After Step $secretStep',
                                style: GoogleFonts.outfit(
                                  color: const Color(0xFF047857),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Text(
                          item.topic,
                          style: GoogleFonts.outfit(
                            color: const Color(0xFF0F172A),
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '✓ ${item.outcome}',
                          style: GoogleFonts.inter(
                            color: const Color(0xFF475569),
                            fontSize: 11.5,
                          ),
                        ),
                      ],
                    ),
                  );
                }),
              ],
            ),
          ),

          const Expert90DaySyllabusPdfCard(
            finishHeadline: 'You Have Learned English! (21-Day Core Complete)',
            finishSubMl:
                'അഭിനന്ദനങ്ങൾ! 21 ദിവസം കൊണ്ട് നിങ്ങൾ അടിസ്ഥാന ഇംഗ്ലീഷ് പഠിച്ചു കഴിഞ്ഞു. ഇനി നിങ്ങളുടെ സംസാരശേഷി പ്രൊഫഷണൽ ലെവലിലേക്ക് ഉയർത്താനുള്ള Expert Learning (Days 22–90) ഘട്ടമാണ്!',
            trackTitle: 'English',
            phases: _expertPhases,
          ),

          const SizedBox(height: 18),

          // Premium Benefits Banner (No Ads + All 21 Secret Codes Unlocked)
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF312E81), Color(0xFF1E1B4B)],
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: const Color(0xFFFFD700).withValues(alpha: 0.7),
                width: 1.4,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '👑 PoketMates VIP Premium Benefits',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFFFFD700),
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '• 🚫 Zero Ads — പരസ്യങ്ങളൊന്നുമില്ലാതെ പഠിക്കാം\n'
                  '• 🔓 All 21 Secret Codes Unlocked — 21 ദിവസവും കാത്തിരിക്കാതെ എല്ലാ സീക്രട്ട് കോഡുകളും ഒറ്റയടിക്ക് തുറക്കാം\n'
                  '• 🚀 Unlimited Practice & Full Access',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 12.5,
                    height: 1.5,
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
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const SubscriptionPage(),
                        ),
                      );
                    },
                    icon: const Icon(Icons.workspace_premium_rounded, size: 19),
                    label: Text(
                      'Upgrade to VIP (No Ads + All 21 Codes)',
                      style: GoogleFonts.outfit(fontWeight: FontWeight.w900),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
