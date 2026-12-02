import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_day_open_world_adventure_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/subscription_page.dart';

/// 📄 Clean PDF-Style 21-Day English Syllabus & Secret Code Location Guide
/// Shows ONLY the topics covered in Days 1..21 + which step hides each Secret Code,
/// plus Premium VIP benefits (No Ads + All 21 Secret Codes Unlocked Immediately).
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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F1629),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          '📄 21-Day Syllabus & Secret Map',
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
                      '21 Days • 21 Secret Codes',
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
