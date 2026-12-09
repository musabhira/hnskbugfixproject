import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_step_skip_helper.dart';

class _SprintNoun {
  final String article; // der, die, das
  final String noun;
  final String meaning;
  final String tip;

  const _SprintNoun(this.article, this.noun, this.meaning, this.tip);
}

/// ⚡ 60-Second German Article Gender Sprint (der / die / das)
/// Includes top-right Skip button with AdMob gating + local accuracy tracking.
class GermanArticleSprintPage extends StatefulWidget {
  final int day;

  const GermanArticleSprintPage({super.key, this.day = 1});

  static Future<void> open(BuildContext context, {int day = 1}) {
    return Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => GermanArticleSprintPage(day: day)),
    );
  }

  @override
  State<GermanArticleSprintPage> createState() =>
      _GermanArticleSprintPageState();
}

class _GermanArticleSprintPageState extends State<GermanArticleSprintPage> {
  static const List<_SprintNoun> _items = [
    _SprintNoun('der', 'Kaffee', 'Coffee (കാപ്പി)', '-ee / drinks are often der'),
    _SprintNoun('die', 'Milch', 'Milk (പാൽ)', 'Milch is feminine (die)'),
    _SprintNoun('das', 'Wasser', 'Water (വെള്ളം)', 'Basic elements are often das'),
    _SprintNoun('der', 'Bahnhof', 'Train station', '-hof / compound with der Hof'),
    _SprintNoun('die', 'Arbeit', 'Work / Job', 'Abstract nouns often die'),
    _SprintNoun('das', 'Krankenhaus', 'Hospital', 'Last noun Haus -> das'),
    _SprintNoun('die', 'Zeitung', 'Newspaper', '-ung is ALWAYS die'),
    _SprintNoun('das', 'Mädchen', 'Girl', '-chen is ALWAYS das'),
    _SprintNoun('der', 'Montag', 'Monday', 'Days & months are ALWAYS der'),
    _SprintNoun('die', 'Freiheit', 'Freedom', '-heit / -keit are ALWAYS die'),
    _SprintNoun('das', 'Auto', 'Car', 'Most vehicles/loanwords: das Auto'),
    _SprintNoun('die', 'Wohnung', 'Apartment', '-ung is ALWAYS die'),
    _SprintNoun('der', 'Vertrag', 'Contract', 'Masculine noun: der Vertrag'),
    _SprintNoun('das', 'Gehalt', 'Salary', 'Neutral noun: das Gehalt'),
    _SprintNoun('die', 'Gesundheit', 'Health', '-heit is ALWAYS die'),
  ];

  int _idx = 0;
  int _correct = 0;
  int _wrong = 0;
  int _seconds = 60;
  String? _picked;
  bool _finished = false;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted || _finished) {
        t.cancel();
        return;
      }
      if (_seconds <= 1) {
        t.cancel();
        setState(() => _finished = true);
      } else {
        setState(() => _seconds--);
      }
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _pick(String art) async {
    if (_picked != null || _finished) return;
    HapticFeedback.selectionClick();
    final ok = art == _items[_idx].article;
    setState(() {
      _picked = art;
      if (ok) {
        _correct++;
      } else {
        _wrong++;
      }
    });
    try {
      final prefs = await SharedPreferences.getInstance();
      final k = ok ? 'pm_german_acc_correct' : 'pm_german_acc_wrong';
      await prefs.setInt(k, (prefs.getInt(k) ?? 0) + 1);
    } catch (_) {}

    await Future.delayed(const Duration(milliseconds: 550));
    if (!mounted || _finished) return;
    if (_idx + 1 < _items.length) {
      setState(() {
        _idx++;
        _picked = null;
      });
    } else {
      _timer?.cancel();
      setState(() => _finished = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final item = _items[_idx];
    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          '🇩🇪 Article Sprint (${_idx + 1}/${_items.length})',
          style: GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 16),
        ),
        actions: [
          PocketStepSkipHelper.buildSkipAppBarAction(
            context: context,
            day: widget.day,
            stepIndex: 1,
            stepName: 'German Article Sprint',
            onSkipped: () {},
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.only(right: 12),
              child: Text(
                '⏱️ ${_seconds}s',
                style: GoogleFonts.outfit(
                  color: const Color(0xFFFBBF24),
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
      body: _finished
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('🏆', style: TextStyle(fontSize: 54)),
                    const SizedBox(height: 12),
                    Text(
                      'Sprint Complete!',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '✅ $_correct Correct  •  ❌ $_wrong Wrong',
                      style: GoogleFonts.inter(
                        color: const Color(0xFF34D399),
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF10B981),
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 28, vertical: 13),
                      ),
                      child: const Text('Done ✓'),
                    ),
                  ],
                ),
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
                        color: const Color(0xFF38BDF8).withValues(alpha: 0.5),
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          '___ ${item.noun}',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          item.meaning,
                          style: GoogleFonts.inter(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                        if (_picked != null) ...[
                          const SizedBox(height: 10),
                          Text(
                            '💡 ${item.tip}',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              color: const Color(0xFFFDE68A),
                              fontSize: 12.5,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      for (final (art, col) in [
                        ('der', const Color(0xFF38BDF8)),
                        ('die', const Color(0xFFF472B6)),
                        ('das', const Color(0xFF34D399)),
                      ])
                        Expanded(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 5),
                            child: ElevatedButton(
                              onPressed: () => _pick(art),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _picked == null
                                    ? col
                                    : (art == item.article
                                        ? const Color(0xFF10B981)
                                        : (_picked == art
                                            ? const Color(0xFFEF4444)
                                            : Colors.white12)),
                                foregroundColor: Colors.black,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 18),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(14)),
                              ),
                              child: Text(
                                art,
                                style: GoogleFonts.outfit(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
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
