import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_step_skip_helper.dart';

class _HarakatCard {
  final String arabic;
  final String aranglish;
  final String vowelName;
  final String meaning;
  final List<String> options;

  const _HarakatCard({
    required this.arabic,
    required this.aranglish,
    required this.vowelName,
    required this.meaning,
    required this.options,
  });
}

/// 🔤 Arabic Harakat & Reading Speed Booster (Fatha / Kasra / Damma)
/// Includes top-right Skip button + local accuracy tracking.
class ArabicHarakatPracticePage extends StatefulWidget {
  final int day;

  const ArabicHarakatPracticePage({super.key, this.day = 1});

  static Future<void> open(BuildContext context, {int day = 1}) {
    return Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ArabicHarakatPracticePage(day: day)),
    );
  }

  @override
  State<ArabicHarakatPracticePage> createState() =>
      _ArabicHarakatPracticePageState();
}

class _ArabicHarakatPracticePageState extends State<ArabicHarakatPracticePage> {
  static const List<_HarakatCard> _cards = [
    _HarakatCard(
      arabic: 'بَ',
      aranglish: 'Ba (Fatha = "a" sound)',
      vowelName: 'Fatha (ـَ)',
      meaning: 'Line on top gives short "a" sound',
      options: ['Ba', 'Bi', 'Bu'],
    ),
    _HarakatCard(
      arabic: 'بِ',
      aranglish: 'Bi (Kasra = "i" sound)',
      vowelName: 'Kasra (ـِ)',
      meaning: 'Line below gives short "i" sound',
      options: ['Ba', 'Bi', 'Bu'],
    ),
    _HarakatCard(
      arabic: 'بُ',
      aranglish: 'Bu (Damma = "u" sound)',
      vowelName: 'Damma (ـُ)',
      meaning: 'Small curl on top gives short "u" sound',
      options: ['Ba', 'Bi', 'Bu'],
    ),
    _HarakatCard(
      arabic: 'كَتَبَ',
      aranglish: 'Ka-ta-ba (Wrote)',
      vowelName: 'Three Fathas',
      meaning: 'എഴുതി (He wrote)',
      options: ['Ka-ta-ba', 'Ki-tu-bi', 'Ku-ti-ba'],
    ),
    _HarakatCard(
      arabic: 'مِنْ',
      aranglish: 'Min (From)',
      vowelName: 'Kasra + Sukoon',
      meaning: 'നിന്ന് (From)',
      options: ['Man', 'Min', 'Mun'],
    ),
    _HarakatCard(
      arabic: 'شُكْرًا',
      aranglish: 'Shukran (Thank you)',
      vowelName: 'Damma + Sukoon + Tanween',
      meaning: 'നന്ദി (Thank you)',
      options: ['Shukran', 'Shakran', 'Shikran'],
    ),
  ];

  int _idx = 0;
  int _correct = 0;
  int _wrong = 0;
  String? _picked;
  bool _done = false;

  Future<void> _select(String opt) async {
    if (_picked != null || _done) return;
    HapticFeedback.selectionClick();
    final ans = _cards[_idx].aranglish.split(' ').first;
    final ok = opt == ans;
    setState(() {
      _picked = opt;
      if (ok) {
        _correct++;
      } else {
        _wrong++;
      }
    });
    try {
      final prefs = await SharedPreferences.getInstance();
      final k = ok ? 'pm_arabic_acc_correct' : 'pm_arabic_acc_wrong';
      await prefs.setInt(k, (prefs.getInt(k) ?? 0) + 1);
    } catch (_) {}
  }

  void _next() {
    if (_idx + 1 < _cards.length) {
      setState(() {
        _idx++;
        _picked = null;
      });
    } else {
      setState(() => _done = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final c = _cards[_idx];
    final correctOpt = c.aranglish.split(' ').first;
    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          '🇸🇦 Harakat Booster (${_idx + 1}/${_cards.length})',
          style: GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 16),
        ),
        actions: [
          PocketStepSkipHelper.buildSkipAppBarAction(
            context: context,
            day: widget.day,
            stepIndex: 1,
            stepName: 'Arabic Harakat Booster',
            onSkipped: () {},
          ),
        ],
      ),
      body: _done
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('🎉', style: TextStyle(fontSize: 52)),
                  const SizedBox(height: 10),
                  Text(
                    'Harakat Booster Done!',
                    style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '✅ $_correct Correct  •  ❌ $_wrong Wrong',
                    style: GoogleFonts.inter(
                        color: const Color(0xFF34D399),
                        fontSize: 14,
                        fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 18),
                  ElevatedButton(
                    onPressed: () => Navigator.pop(context),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF10B981),
                      foregroundColor: Colors.black,
                    ),
                    child: const Text('Done ✓'),
                  ),
                ],
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Container(
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: const Color(0xFF131C2E),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: const Color(0xFF10B981).withValues(alpha: 0.55),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          c.arabic,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 54,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          '${c.vowelName} • ${c.meaning}',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                              color: Colors.white70, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  for (final opt in c.options)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: ElevatedButton(
                        onPressed: () => _select(opt),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _picked == null
                              ? const Color(0xFF1E293B)
                              : (opt == correctOpt
                                  ? const Color(0xFF10B981)
                                  : (_picked == opt
                                      ? const Color(0xFFEF4444)
                                      : const Color(0xFF1E293B))),
                          foregroundColor: _picked != null && opt == correctOpt
                              ? Colors.black
                              : Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        child: Text(
                          opt,
                          style: GoogleFonts.outfit(
                              fontSize: 16, fontWeight: FontWeight.w800),
                        ),
                      ),
                    ),
                  if (_picked != null) ...[
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: _next,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFBBF24),
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Text(
                        _idx + 1 < _cards.length ? 'Next →' : 'Finish ✓',
                        style: GoogleFonts.outfit(fontWeight: FontWeight.w900),
                      ),
                    ),
                  ],
                ],
              ),
            ),
    );
  }
}
