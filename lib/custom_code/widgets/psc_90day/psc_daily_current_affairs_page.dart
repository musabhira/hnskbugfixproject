import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class _CaFlashcard {
  final String tag;
  final String questionMl;
  final String answerMl;
  final String noteMl;

  const _CaFlashcard({
    required this.tag,
    required this.questionMl,
    required this.answerMl,
    required this.noteMl,
  });
}

/// 📰 Daily 5 PSC Current Affairs & Rapid Revision Flashcards
class PscDailyCurrentAffairsPage extends StatefulWidget {
  const PscDailyCurrentAffairsPage({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const PscDailyCurrentAffairsPage()),
    );
  }

  @override
  State<PscDailyCurrentAffairsPage> createState() =>
      _PscDailyCurrentAffairsPageState();
}

class _PscDailyCurrentAffairsPageState
    extends State<PscDailyCurrentAffairsPage> {
  int _idx = 0;
  bool _revealed = false;
  late final List<_CaFlashcard> _todayCards;

  static const List<_CaFlashcard> _deck = [
    _CaFlashcard(
      tag: '🏛️ Kerala Governance',
      questionMl: 'കേരളത്തിലെ ആദ്യ സമ്പൂർണ്ണ ഡിജിറ്റൽ സാക്ഷരതാ പഞ്ചായത്ത് ഏത്?',
      answerMl: 'പുല്ലമ്പാറ (തിരുവനന്തപുരം)',
      noteMl: 'ഡിജി കേരളം പദ്ധതിയിലൂടെയാണ് സംസ്ഥാനതലത്തിൽ ഡിജിറ്റൽ സാക്ഷരത വ്യാപിപ്പിക്കുന്നത്.',
    ),
    _CaFlashcard(
      tag: '🚀 Space & ISRO',
      questionMl: 'ചന്ദ്രയാൻ-3 ലാൻഡർ ചന്ദ്രന്റെ ദക്ഷിണധ്രുവത്തിൽ ഇറങ്ങിയ പോയിന്റിന്റെ പേര്?',
      answerMl: 'ശിവശക്തി പോയിന്റ് (2023 ഓഗസ്റ്റ് 23)',
      noteMl: 'ഓഗസ്റ്റ് 23 ദേശീയ ബഹിരാകാശ ദിനമായി (National Space Day) ആചരിക്കുന്നു.',
    ),
    _CaFlashcard(
      tag: '⚖️ Constitution',
      questionMl: 'ലോക്‌സഭയിലും നിയമസഭകളിലും വനിതകൾക്ക് 33% സംവരണം നൽകുന്ന ഭരണഘടനാ ഭേദഗതി?',
      answerMl: '106-ാം ഭരണഘടനാ ഭേദഗതി (നാരീ ശക്തി വന്ദൻ അധീനിയം)',
      noteMl: '2023 സെപ്റ്റംബറിലാണ് പാർലമെന്റ് ഈ ബിൽ പാസാക്കിയത്.',
    ),
    _CaFlashcard(
      tag: '🌿 Kerala Environment',
      questionMl: 'കേരളത്തിലെ ഏറ്റവും പുതിയ റാംസർ തണ്ണീർത്തടങ്ങളിൽ ഉൾപ്പെട്ടവ ഏവ?',
      answerMl: 'വേമ്പനാട്, അഷ്ടമുടി, ശാസ്താംകോട്ട എന്നിവയാണ് പ്രധാന റാംസർ സൈറ്റുകൾ',
      noteMl: 'ഫെബ്രുവരി 2 ലോക തണ്ണീർത്തട ദിനം (World Wetlands Day).',
    ),
    _CaFlashcard(
      tag: '📚 Literature & Awards',
      questionMl: 'എഴുത്തച്ഛൻ പുരസ്കാരം നൽകുന്നത് ഏത് സർക്കാരാണ്?',
      answerMl: 'കേരള സർക്കാർ (സാഹിത്യ രംഗത്തെ പരമോന്നത പുരസ്കാരം)',
      noteMl: 'ആദ്യ ജേതാവ് ശൂരനാട് കുഞ്ഞൻപിള്ള (1993).',
    ),
    _CaFlashcard(
      tag: '🏥 Welfare Schemes',
      questionMl: 'കേരളത്തിലെ വയോജനങ്ങൾക്കുള്ള സൗജന്യ മരുന്ന് വിതരണ പദ്ധതി ഏത്?',
      answerMl: 'വയോമിത്രം / കാരുണ്യ ആരോഗ്യ സുരക്ഷാ പദ്ധതി (KASP)',
      noteMl: '65 വയസ്സിന് മുകളിലുള്ളവർക്ക് സാമൂഹിക സുരക്ഷാ മിഷൻ വഴി നടപ്പാക്കുന്നു.',
    ),
    _CaFlashcard(
      tag: '🏅 Sports GK',
      questionMl: 'ഇന്ത്യയിലെ പരമോന്നത കായിക പുരസ്കാരം ഏതാണ്?',
      answerMl: 'മേജർ ധ്യാൻചന്ദ് ഖേൽ രത്ന പുരസ്കാരം',
      noteMl: 'നേരത്തെ രാജീവ് ഗാന്ധി ഖേൽ രത്ന എന്നായിരുന്നു അറിയപ്പെട്ടിരുന്നത്.',
    ),
    _CaFlashcard(
      tag: '💻 IT & Cyber Law',
      questionMl: 'ഇന്ത്യയിൽ ഇൻഫർമേഷൻ ടെക്നോളജി ആക്ട് (IT Act) നിലവിൽ വന്ന വർഷം?',
      answerMl: '2000 (ഒക്ടോബർ 17)',
      noteMl: 'സൈബർ കുറ്റകൃത്യങ്ങളും ഇ-കൊമേഴ്സും നിയന്ത്രിക്കുന്ന പ്രധാന നിയമം.',
    ),
    _CaFlashcard(
      tag: '🔬 Science',
      questionMl: 'ആവർത്തനപ്പട്ടികയിലെ (Periodic Table) ഏറ്റവും ഭാരം കുറഞ്ഞ മൂലകം ഏത്?',
      answerMl: 'ഹൈഡ്രജൻ (Hydrogen)',
      noteMl: 'അറ്റോമിക നമ്പർ 1; ഭാവിയിലെ ശുദ്ധ ഇന്ധനമായി അറിയപ്പെടുന്നു.',
    ),
    _CaFlashcard(
      tag: '📜 Malayalam Rapid Fix',
      questionMl: '"അതിശയോക്തി" പിരിച്ചെഴുതിയാൽ?',
      answerMl: 'അതിശയ + ഉക്തി (ഗുണസന്ധി)',
      noteMl: 'അ/ആ + ഉ/ഊ → ഓ എന്നത് ഗുണസന്ധി നിയമമാണ്.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    final daySeed = DateTime.now().difference(DateTime(2026, 1, 1)).inDays;
    final start = (daySeed * 5) % _deck.length;
    _todayCards = List.generate(5, (i) => _deck[(start + i) % _deck.length]);
  }

  @override
  Widget build(BuildContext context) {
    final card = _todayCards[_idx];
    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          '📰 Daily 5 Rapid Revision',
          style: GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 17),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text(
                  'Card ${_idx + 1} / ${_todayCards.length}',
                  style: GoogleFonts.outfit(
                      color: const Color(0xFF38BDF8),
                      fontWeight: FontWeight.w800),
                ),
                const Spacer(),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    card.tag,
                    style: GoogleFonts.inter(
                        color: const Color(0xFFFDE68A),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: GestureDetector(
                onTap: () {
                  HapticFeedback.selectionClick();
                  setState(() => _revealed = !_revealed);
                },
                child: Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF131C2E), Color(0xFF0F172A)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: _revealed
                          ? const Color(0xFF10B981)
                          : const Color(0xFF38BDF8),
                      width: 1.5,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        card.questionMl,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.notoSansMalayalam(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w800,
                          height: 1.5,
                        ),
                      ),
                      const SizedBox(height: 22),
                      if (!_revealed)
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF38BDF8)
                                .withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '👆 Tap card to reveal answer',
                            style: GoogleFonts.outfit(
                                color: const Color(0xFF7DD3FC),
                                fontWeight: FontWeight.w700),
                          ),
                        )
                      else ...[
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: const Color(0xFF064E3B),
                            borderRadius: BorderRadius.circular(14),
                            border:
                                Border.all(color: const Color(0xFF10B981)),
                          ),
                          child: Text(
                            '✅ ${card.answerMl}',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.notoSansMalayalam(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          '💡 ${card.noteMl}',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.notoSansMalayalam(
                            color: Colors.white70,
                            fontSize: 13,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: _idx > 0
                        ? () => setState(() {
                              _idx--;
                              _revealed = false;
                            })
                        : null,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.white70,
                      side: const BorderSide(color: Colors.white24),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('← Prev'),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      if (_idx + 1 < _todayCards.length) {
                        setState(() {
                          _idx++;
                          _revealed = false;
                        });
                      } else {
                        Navigator.pop(context);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF10B981),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: Text(
                      _idx + 1 < _todayCards.length
                          ? 'Next Card →'
                          : 'Done ✓',
                      style: GoogleFonts.outfit(fontWeight: FontWeight.w900),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
