import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'psc_day1_kerala_history_data.dart';

/// 📈 Tracks cumulative PSC MCQ accuracy (correct vs wrong) locally for the Growth bar.
class PocketPscAccuracyTracker {
  static const String _kCorrect = 'pm_psc_acc_correct';
  static const String _kWrong = 'pm_psc_acc_wrong';
  static const String _kHistory = 'pm_psc_acc_history';

  static Future<void> recordAttempt({required bool isCorrect}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = isCorrect ? _kCorrect : _kWrong;
      final newVal = (prefs.getInt(key) ?? 0) + 1;
      await prefs.setInt(key, newVal);
      final c = isCorrect ? newVal : (prefs.getInt(_kCorrect) ?? 0);
      final w = isCorrect ? (prefs.getInt(_kWrong) ?? 0) : newVal;
      final total = c + w;
      final pct = total == 0 ? 0 : ((c * 100) / total).round();
      final rawHist = prefs.getStringList(_kHistory) ?? <String>[];
      final hist = [...rawHist, '$pct'];
      final trimmed =
          hist.length > 7 ? hist.sublist(hist.length - 7) : hist;
      await prefs.setStringList(_kHistory, trimmed);
    } catch (_) {}
  }

  static Future<({int correct, int wrong, int percent, List<int> history})>
      getStats() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final c = prefs.getInt(_kCorrect) ?? 0;
      final w = prefs.getInt(_kWrong) ?? 0;
      final total = c + w;
      final pct = total == 0 ? 0 : ((c * 100) / total).round();
      final hist = (prefs.getStringList(_kHistory) ?? const <String>[])
          .map((e) => int.tryParse(e) ?? pct)
          .toList();
      return (correct: c, wrong: w, percent: pct, history: hist);
    } catch (_) {
      return (correct: 0, wrong: 0, percent: 0, history: const <int>[]);
    }
  }
}

/// 📓 Persists wrong PSC MCQs answered by the user so they can revise
/// and clear their weak questions anytime.
class PscMistakeVaultService {
  static const String _prefKey = 'pm_psc_mistake_vault_v1';

  static Future<List<KeralaHistoryQuizQ>> loadMistakes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_prefKey);
      if (raw == null || raw.isEmpty) return [];
      final list = jsonDecode(raw) as List<dynamic>;
      return list.whereType<Map>().map((m) {
        final map = Map<String, dynamic>.from(m);
        final opts = (map['o'] as List<dynamic>? ?? const [])
            .map((e) => e.toString())
            .toList();
        return KeralaHistoryQuizQ(
          questionMl: (map['ml'] ?? '').toString(),
          questionEn: (map['en'] ?? '').toString(),
          options: opts.length >= 2 ? opts : const ['A', 'B', 'C', 'D'],
          correctIndex: ((map['a'] as num?)?.toInt() ?? 0)
              .clamp(0, opts.isNotEmpty ? opts.length - 1 : 0),
          explanationMl: (map['e'] ?? '').toString(),
        );
      }).toList();
    } catch (_) {
      return [];
    }
  }

  static Future<int> getCount() async {
    final list = await loadMistakes();
    return list.length;
  }

  static Future<void> recordMistake(KeralaHistoryQuizQ q) async {
    try {
      final list = await loadMistakes();
      final key = q.questionMl.trim().isNotEmpty
          ? q.questionMl.trim()
          : q.questionEn.trim();
      if (key.isEmpty) return;
      final exists = list.any((item) =>
          item.questionMl.trim() == key || item.questionEn.trim() == key);
      if (exists) return;
      final updated = [q, ...list].take(120).toList();
      await _save(updated);
    } catch (_) {}
  }

  static Future<void> removeMistake(KeralaHistoryQuizQ q) async {
    try {
      final list = await loadMistakes();
      final keyMl = q.questionMl.trim();
      final keyEn = q.questionEn.trim();
      list.removeWhere((item) =>
          (keyMl.isNotEmpty && item.questionMl.trim() == keyMl) ||
          (keyEn.isNotEmpty && item.questionEn.trim() == keyEn));
      await _save(list);
    } catch (_) {}
  }

  static Future<void> clearAll() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_prefKey);
    } catch (_) {}
  }

  static Future<void> _save(List<KeralaHistoryQuizQ> list) async {
    final prefs = await SharedPreferences.getInstance();
    final encoded = jsonEncode(list
        .map((q) => {
              'ml': q.questionMl,
              'en': q.questionEn,
              'o': q.options,
              'a': q.correctIndex,
              'e': q.explanationMl,
            })
        .toList());
    await prefs.setString(_prefKey, encoded);
  }
}

/// 📓 Interactive Mistake Vault Practice Page
class PscMistakeVaultPage extends StatefulWidget {
  final VoidCallback? onCompleted;

  const PscMistakeVaultPage({super.key, this.onCompleted});

  static Future<void> open(BuildContext context, {VoidCallback? onCompleted}) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PscMistakeVaultPage(onCompleted: onCompleted),
      ),
    );
  }

  @override
  State<PscMistakeVaultPage> createState() => _PscMistakeVaultPageState();
}

class _PscMistakeVaultPageState extends State<PscMistakeVaultPage> {
  bool _loading = true;
  List<KeralaHistoryQuizQ> _items = [];
  int _idx = 0;
  int? _picked;
  int _clearedCount = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await PscMistakeVaultService.loadMistakes();
    if (!mounted) return;
    setState(() {
      _items = list;
      _idx = 0;
      _picked = null;
      _loading = false;
    });
  }

  Future<void> _selectOption(int i) async {
    if (_picked != null) return;
    HapticFeedback.selectionClick();
    final q = _items[_idx];
    final isRight = i == q.correctIndex;
    setState(() => _picked = i);
    if (isRight) {
      _clearedCount++;
      await PscMistakeVaultService.removeMistake(q);
    }
  }

  void _next() {
    if (_idx + 1 < _items.length) {
      setState(() {
        _idx++;
        _picked = null;
      });
    } else {
      widget.onCompleted?.call();
      _load();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          '📓 Mistake Vault (${_items.length})',
          style: GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 17),
        ),
        actions: [
          if (_items.isNotEmpty)
            TextButton(
              onPressed: () async {
                await PscMistakeVaultService.clearAll();
                _load();
              },
              child: Text(
                'Clear All',
                style: GoogleFonts.inter(
                    color: Colors.redAccent, fontWeight: FontWeight.w700),
              ),
            ),
        ],
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFFFBBF24)))
          : _items.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('🎉', style: TextStyle(fontSize: 52)),
                        const SizedBox(height: 12),
                        Text(
                          _clearedCount > 0
                              ? 'All $_clearedCount mistakes mastered!'
                              : 'No saved mistakes yet!',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 19,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Any question you miss in PSC MCQs or Negative OMR Mock tests is automatically saved here for quick revision.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                              color: Colors.white60, fontSize: 13, height: 1.5),
                        ),
                        if (widget.onCompleted != null) ...[
                          const SizedBox(height: 20),
                          ElevatedButton(
                            onPressed: () {
                              widget.onCompleted?.call();
                              Navigator.pop(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF10B981),
                              foregroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 24, vertical: 13),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14)),
                            ),
                            child: Text(
                              'Mark Step Done ✓',
                              style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.w900, fontSize: 14.5),
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                )
              : Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      LinearProgressIndicator(
                        value: (_idx + 1) / _items.length,
                        minHeight: 6,
                        backgroundColor: Colors.white12,
                        valueColor: const AlwaysStoppedAnimation<Color>(
                            Color(0xFFFBBF24)),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        'Question ${_idx + 1} of ${_items.length}',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFFFBBF24),
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(16),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF131C2E),
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                      color: Colors.white12, width: 1.2),
                                ),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    if (_items[_idx]
                                        .questionMl
                                        .trim()
                                        .isNotEmpty)
                                      Text(
                                        _items[_idx].questionMl,
                                        style: GoogleFonts.notoSansMalayalam(
                                          color: Colors.white,
                                          fontSize: 15.5,
                                          fontWeight: FontWeight.w700,
                                          height: 1.45,
                                        ),
                                      ),
                                    if (_items[_idx]
                                        .questionEn
                                        .trim()
                                        .isNotEmpty) ...[
                                      const SizedBox(height: 6),
                                      Text(
                                        _items[_idx].questionEn,
                                        style: GoogleFonts.inter(
                                          color: Colors.white70,
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              const SizedBox(height: 14),
                              for (int i = 0;
                                  i < _items[_idx].options.length;
                                  i++)
                                _buildOptionTile(i, _items[_idx]),
                              if (_picked != null &&
                                  _items[_idx]
                                      .explanationMl
                                      .trim()
                                      .isNotEmpty) ...[
                                const SizedBox(height: 10),
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF1E293B),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                        color: const Color(0xFF38BDF8)
                                            .withValues(alpha: 0.45)),
                                  ),
                                  child: Text(
                                    '💡 ${_items[_idx].explanationMl}',
                                    style: GoogleFonts.notoSansMalayalam(
                                      color: const Color(0xFFBAE6FD),
                                      fontSize: 13,
                                      height: 1.45,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      if (_picked != null)
                        ElevatedButton(
                          onPressed: _next,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF10B981),
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14)),
                          ),
                          child: Text(
                            _idx + 1 < _items.length
                                ? 'Next Mistake →'
                                : 'Finish Revision ✓',
                            style: GoogleFonts.outfit(
                                fontWeight: FontWeight.w900, fontSize: 15),
                          ),
                        ),
                    ],
                  ),
                ),
    );
  }

  Widget _buildOptionTile(int i, KeralaHistoryQuizQ q) {
    final isPicked = _picked == i;
    final isCorrect = i == q.correctIndex;
    Color bg = const Color(0xFF131C2E);
    Color border = Colors.white12;
    if (_picked != null) {
      if (isCorrect) {
        bg = const Color(0xFF064E3B);
        border = const Color(0xFF10B981);
      } else if (isPicked) {
        bg = const Color(0xFF7F1D1D);
        border = const Color(0xFFEF4444);
      }
    }
    return GestureDetector(
      onTap: () => _selectOption(i),
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
        decoration: BoxDecoration(
          color: bg,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: border, width: 1.4),
        ),
        child: Text(
          '${String.fromCharCode(65 + i)}) ${q.options[i]}',
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
