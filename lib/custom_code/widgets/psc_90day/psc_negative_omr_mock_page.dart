import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_psc_exam_catalog.dart';
import 'package:pocket_mates_app/custom_code/services/psc_question_bank_service.dart';
import 'psc_day1_kerala_history_data.dart';
import 'psc_mistake_vault_service.dart';

/// 🎯 Authentic Kerala PSC OMR Mock Exam with -0.33 (1/3) Negative Marking.
/// +1.00 for Correct, -0.33 for Wrong, 0.00 for Skip.
/// Wrong answers are automatically added to PscMistakeVaultService.
class PscNegativeOmrMockPage extends StatefulWidget {
  final int? day;
  final int questionCount;
  final VoidCallback? onCompleted;

  const PscNegativeOmrMockPage({
    super.key,
    this.day,
    this.questionCount = 20,
    this.onCompleted,
  });

  static Future<void> open(
    BuildContext context, {
    int? day,
    int questionCount = 20,
    VoidCallback? onCompleted,
  }) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PscNegativeOmrMockPage(
          day: day,
          questionCount: questionCount,
          onCompleted: onCompleted,
        ),
      ),
    );
  }

  @override
  State<PscNegativeOmrMockPage> createState() => _PscNegativeOmrMockPageState();
}

class _PscNegativeOmrMockPageState extends State<PscNegativeOmrMockPage> {
  bool _loading = true;
  bool _submitted = false;
  late int _selectedCount;
  List<KeralaHistoryQuizQ> _questions = [];
  final Map<int, int> _answers = {}; // qIndex -> optionIndex (0..3)
  int _currentIdx = 0;
  int _secondsLeft = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _selectedCount = widget.questionCount;
    _loadQuestions();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  Future<void> _loadQuestions() async {
    _timer?.cancel();
    setState(() {
      _loading = true;
      _submitted = false;
      _answers.clear();
      _currentIdx = 0;
    });
    final cat = PocketPscExamCatalog.currentExam.category;
    final daySeed = widget.day ?? (DateTime.now().day + DateTime.now().month * 31);
    final qs = await PscQuestionBankService.getNonRepeatingMcqs(
      category: cat,
      day: daySeed,
      chapter: 20 + _selectedCount,
      basePool: const [],
      count: _selectedCount,
    );
    await PscQuestionBankService.markQuestionsSeen(cat, qs);
    if (!mounted) return;
    setState(() {
      _questions = qs;
      _secondsLeft = _selectedCount * 45; // 45s per question (100Q = 75 min)
      _loading = false;
    });
    _startTimer();
  }

  void _startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted || _submitted) {
        t.cancel();
        return;
      }
      if (_secondsLeft <= 1) {
        t.cancel();
        _submitExam();
      } else {
        setState(() => _secondsLeft--);
      }
    });
  }

  Future<void> _submitExam() async {
    _timer?.cancel();
    HapticFeedback.heavyImpact();
    for (int i = 0; i < _questions.length; i++) {
      final ans = _answers[i];
      if (ans != null) {
        final ok = ans == _questions[i].correctIndex;
        await PocketPscAccuracyTracker.recordAttempt(isCorrect: ok);
        if (!ok) {
          await PscMistakeVaultService.recordMistake(_questions[i]);
        }
      }
    }
    if (!mounted) return;
    widget.onCompleted?.call();
    setState(() => _submitted = true);
  }

  String _fmtTime(int sec) {
    final m = (sec ~/ 60).toString().padLeft(2, '0');
    final s = (sec % 60).toString().padLeft(2, '0');
    return '$m:$s';
  }

  @override
  Widget build(BuildContext context) {
    final cat = PocketPscExamCatalog.currentExam.category;
    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          '📝 OMR Negative Mock (-0.33)',
          style: GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 16),
        ),
        actions: [
          if (!_loading && !_submitted)
            Container(
              margin: const EdgeInsets.only(right: 12, top: 10, bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                color: (_secondsLeft < 60
                        ? const Color(0xFFEF4444)
                        : const Color(0xFFFBBF24))
                    .withValues(alpha: 0.16),
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.center,
              child: Text(
                '⏱️ ${_fmtTime(_secondsLeft)}',
                style: GoogleFonts.outfit(
                  color: _secondsLeft < 60
                      ? const Color(0xFFFCA5A5)
                      : const Color(0xFFFDE68A),
                  fontWeight: FontWeight.w800,
                  fontSize: 12.5,
                ),
              ),
            ),
        ],
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFFFBBF24)))
          : _submitted
              ? _buildResultView(cat)
              : _buildExamView(cat),
    );
  }

  Widget _buildExamView(String cat) {
    if (_questions.isEmpty) {
      return const Center(
        child: Text('No questions found', style: TextStyle(color: Colors.white)),
      );
    }
    final q = _questions[_currentIdx];
    final picked = _answers[_currentIdx];
    return Column(
      children: [
        // Exam size selector + status strip
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          color: const Color(0xFF111827),
          child: Row(
            children: [
              Text(
                '$cat • Q ${_currentIdx + 1}/${_questions.length}',
                style: GoogleFonts.outfit(
                    color: const Color(0xFF38BDF8),
                    fontWeight: FontWeight.w800,
                    fontSize: 12.5),
              ),
              const Spacer(),
              for (final cnt in [20, 50])
                Padding(
                  padding: const EdgeInsets.only(left: 6),
                  child: GestureDetector(
                    onTap: () {
                      if (_selectedCount == cnt) return;
                      _selectedCount = cnt;
                      _loadQuestions();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: _selectedCount == cnt
                            ? const Color(0xFFFBBF24)
                            : Colors.white10,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${cnt}Q',
                        style: GoogleFonts.outfit(
                          color: _selectedCount == cnt
                              ? Colors.black
                              : Colors.white70,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
        // Question body + OMR bubbles
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF131C2E),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (q.questionMl.trim().isNotEmpty)
                        Text(
                          q.questionMl,
                          style: GoogleFonts.notoSansMalayalam(
                            color: Colors.white,
                            fontSize: 15.5,
                            fontWeight: FontWeight.w700,
                            height: 1.45,
                          ),
                        ),
                      if (q.questionEn.trim().isNotEmpty) ...[
                        const SizedBox(height: 6),
                        Text(
                          q.questionEn,
                          style: GoogleFonts.inter(
                              color: Colors.white70, fontSize: 13),
                        ),
                      ],
                    ],
                  ),
                ),
                const SizedBox(height: 14),
                for (int i = 0; i < q.options.length; i++)
                  GestureDetector(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setState(() {
                        if (picked == i) {
                          _answers.remove(_currentIdx); // Clear / Skip
                        } else {
                          _answers[_currentIdx] = i;
                        }
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 13),
                      decoration: BoxDecoration(
                        color: picked == i
                            ? const Color(0xFF1E3A5F)
                            : const Color(0xFF131C2E),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: picked == i
                              ? const Color(0xFF38BDF8)
                              : Colors.white12,
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 26,
                            height: 26,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: picked == i
                                  ? const Color(0xFF38BDF8)
                                  : Colors.transparent,
                              border: Border.all(
                                color: picked == i
                                    ? const Color(0xFF38BDF8)
                                    : Colors.white38,
                                width: 1.6,
                              ),
                            ),
                            child: Text(
                              String.fromCharCode(65 + i),
                              style: GoogleFonts.outfit(
                                color: picked == i ? Colors.black : Colors.white,
                                fontWeight: FontWeight.w900,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              q.options[i],
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 6),
                Text(
                  '💡 Tip: Correct = +1.00 | Wrong = -0.33 | Tap again to Skip (0.00)',
                  textAlign: TextAlign.center,
                  style:
                      GoogleFonts.inter(color: Colors.white54, fontSize: 11.5),
                ),
              ],
            ),
          ),
        ),
        // Bottom Nav
        Container(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
          color: const Color(0xFF0F172A),
          child: Row(
            children: [
              OutlinedButton(
                onPressed: _currentIdx > 0
                    ? () => setState(() => _currentIdx--)
                    : null,
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white70,
                  side: const BorderSide(color: Colors.white24),
                ),
                child: const Text('← Prev'),
              ),
              const SizedBox(width: 8),
              OutlinedButton(
                onPressed: () {
                  setState(() => _answers.remove(_currentIdx));
                  if (_currentIdx + 1 < _questions.length) {
                    setState(() => _currentIdx++);
                  }
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFFBBF24),
                  side: const BorderSide(color: Color(0xFFFBBF24)),
                ),
                child: const Text('Skip (0)'),
              ),
              const Spacer(),
              if (_currentIdx + 1 < _questions.length)
                ElevatedButton(
                  onPressed: () => setState(() => _currentIdx++),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF38BDF8),
                    foregroundColor: Colors.black,
                  ),
                  child: const Text('Next →'),
                )
              else
                ElevatedButton(
                  onPressed: _submitExam,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF10B981),
                    foregroundColor: Colors.black,
                  ),
                  child: const Text('Submit OMR ✓'),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildResultView(String cat) {
    int correct = 0;
    int wrong = 0;
    int skipped = 0;
    for (int i = 0; i < _questions.length; i++) {
      final a = _answers[i];
      if (a == null) {
        skipped++;
      } else if (a == _questions[i].correctIndex) {
        correct++;
      } else {
        wrong++;
      }
    }
    final netScore = correct - (wrong / 3.0);

    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFFFBBF24), width: 1.5),
            ),
            child: Column(
              children: [
                Text(
                  '🏆 $cat OMR Score',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFFFDE68A),
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${netScore.toStringAsFixed(2)} / ${_questions.length}',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _statPill('✅ Correct', '+$correct', const Color(0xFF10B981)),
                    _statPill(
                        '❌ Wrong',
                        '-${(wrong / 3.0).toStringAsFixed(2)} ($wrong)',
                        const Color(0xFFEF4444)),
                    _statPill('⏭️ Skip', '$skipped', const Color(0xFFFBBF24)),
                  ],
                ),
                if (wrong > 0) ...[
                  const SizedBox(height: 12),
                  Text(
                    '📓 $wrong wrong questions saved to Mistake Vault for revision!',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                        color: const Color(0xFF93C5FD), fontSize: 12),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: _loadQuestions,
                  icon: const Icon(Icons.replay_rounded, size: 18),
                  label: const Text('New OMR Mock'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF38BDF8),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              if (wrong > 0)
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () => PscMistakeVaultPage.open(context),
                    icon: const Icon(Icons.menu_book_rounded, size: 18),
                    label: const Text('Review Mistakes'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFBBF24),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 13),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _statPill(String label, String val, Color c) {
    return Column(
      children: [
        Text(val,
            style: GoogleFonts.outfit(
                color: c, fontSize: 16, fontWeight: FontWeight.w900)),
        Text(label,
            style: GoogleFonts.inter(color: Colors.white60, fontSize: 11)),
      ],
    );
  }
}
