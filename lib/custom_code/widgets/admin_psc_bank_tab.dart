import 'package:flutter/material.dart';
import 'package:pocket_mates_app/custom_code/services/psc_question_bank_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_day1_kerala_history_data.dart';

/// Admin inspector tab to list all offline PSC `.json.gz` categories,
/// verify question counts, and tap any category to inspect all questions.
class AdminPscBankTab extends StatefulWidget {
  const AdminPscBankTab({super.key});

  @override
  State<AdminPscBankTab> createState() => _AdminPscBankTabState();
}

class _AdminPscBankTabState extends State<AdminPscBankTab> {
  final Map<String, int> _counts = {};
  final Map<String, List<KeralaHistoryQuizQ>> _loaded = {};
  bool _loadingCounts = true;
  String? _selectedBucket;
  String _searchQuery = '';
  final TextEditingController _searchCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadAllCounts();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadAllCounts() async {
    setState(() => _loadingCounts = true);
    for (final bucket in PscQuestionBankService.allAssetBuckets) {
      final list = await PscQuestionBankService.loadAssetBucket(bucket);
      if (!mounted) return;
      _loaded[bucket] = list;
      _counts[bucket] = list.length;
    }
    if (mounted) {
      setState(() => _loadingCounts = false);
    }
  }

  int get _totalQuestions =>
      _counts.values.fold<int>(0, (sum, c) => sum + c);

  @override
  Widget build(BuildContext context) {
    if (_selectedBucket != null) {
      return _buildBucketInspector(_selectedBucket!);
    }

    final buckets = PscQuestionBankService.allAssetBuckets;
    return Container(
      color: Colors.black,
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.fromLTRB(12, 12, 12, 8),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF141418),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFFFFFC00).withValues(alpha: 0.35),
              ),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.verified_rounded,
                  color: Color(0xFFFFFC00),
                  size: 26,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'PSC Offline Gzipped Bank (20,000+)',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        _loadingCounts
                            ? 'Loading categories... ($_totalQuestions loaded)'
                            : 'Total Verified: $_totalQuestions Qs across ${buckets.length} buckets • Tap any category to inspect',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: _loadAllCounts,
                  icon: const Icon(Icons.refresh_rounded, color: Colors.white70),
                  tooltip: 'Reload counts',
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(12, 4, 12, 24),
              itemCount: buckets.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final bucket = buckets[index];
                final count = _counts[bucket];
                final isCommon = bucket == 'Common';
                return Material(
                  color: const Color(0xFF18181E),
                  borderRadius: BorderRadius.circular(12),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      setState(() {
                        _selectedBucket = bucket;
                        _searchQuery = '';
                        _searchCtrl.clear();
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 13),
                      child: Row(
                        children: [
                          Container(
                            width: 36,
                            height: 36,
                            decoration: BoxDecoration(
                              color: isCommon
                                  ? Colors.blueAccent.withValues(alpha: 0.18)
                                  : const Color(0xFFFFFC00).withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              isCommon
                                  ? Icons.public_rounded
                                  : Icons.menu_book_rounded,
                              color: isCommon
                                  ? Colors.lightBlueAccent
                                  : const Color(0xFFFFFC00),
                              size: 19,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  bucket,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 14,
                                  ),
                                ),
                                Text(
                                  isCommon
                                      ? 'Shared Maths, Reasoning, GK & Science'
                                      : 'Category-specific + Shared Common',
                                  style: const TextStyle(
                                    color: Colors.white54,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: (count ?? 0) > 0
                                  ? Colors.green.withValues(alpha: 0.2)
                                  : Colors.white10,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              count == null ? '...' : '$count Qs',
                              style: TextStyle(
                                color: (count ?? 0) > 0
                                    ? Colors.greenAccent
                                    : Colors.white54,
                                fontWeight: FontWeight.bold,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Icon(Icons.chevron_right_rounded,
                              color: Colors.white54),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBucketInspector(String bucket) {
    final all = _loaded[bucket] ?? const [];
    final q = _searchQuery.trim().toLowerCase();
    final filtered = q.isEmpty
        ? all
        : all
            .where((item) =>
                item.questionEn.toLowerCase().contains(q) ||
                item.questionMl.toLowerCase().contains(q))
            .toList();

    return Container(
      color: Colors.black,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(8, 10, 12, 10),
            color: const Color(0xFF141418),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => setState(() => _selectedBucket = null),
                  icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        bucket,
                        style: const TextStyle(
                          color: Color(0xFFFFFC00),
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      Text(
                        'Showing ${filtered.length} of ${all.length} questions',
                        style: const TextStyle(
                          color: Colors.white60,
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
            child: TextField(
              controller: _searchCtrl,
              style: const TextStyle(color: Colors.white, fontSize: 13),
              onChanged: (val) => setState(() => _searchQuery = val),
              decoration: InputDecoration(
                hintText: 'Search question (English / Malayalam)...',
                hintStyle: const TextStyle(color: Colors.white38),
                prefixIcon:
                    const Icon(Icons.search_rounded, color: Colors.white54),
                suffixIcon: _searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear, color: Colors.white54),
                        onPressed: () {
                          _searchCtrl.clear();
                          setState(() => _searchQuery = '');
                        },
                      )
                    : null,
                filled: true,
                fillColor: const Color(0xFF1A1A22),
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: filtered.isEmpty
                ? const Center(
                    child: Text(
                      'No questions found',
                      style: TextStyle(color: Colors.white54),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(12, 2, 12, 24),
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final item = filtered[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF16161C),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white10),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Q${index + 1}. ${item.questionMl}',
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w600,
                                fontSize: 13.5,
                              ),
                            ),
                            if (item.questionEn.isNotEmpty) ...[
                              const SizedBox(height: 4),
                              Text(
                                item.questionEn,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 12.5,
                                ),
                              ),
                            ],
                            const SizedBox(height: 8),
                            ...List.generate(item.options.length, (optIdx) {
                              final isAns = optIdx == item.correctIndex;
                              return Container(
                                margin: const EdgeInsets.only(bottom: 4),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: isAns
                                      ? Colors.green.withValues(alpha: 0.18)
                                      : Colors.white.withValues(alpha: 0.04),
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: isAns
                                        ? Colors.greenAccent.withValues(alpha: 0.6)
                                        : Colors.transparent,
                                  ),
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      '${String.fromCharCode(65 + optIdx)}. ',
                                      style: TextStyle(
                                        color: isAns
                                            ? Colors.greenAccent
                                            : Colors.white54,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12,
                                      ),
                                    ),
                                    Expanded(
                                      child: Text(
                                        item.options[optIdx],
                                        style: TextStyle(
                                          color: isAns
                                              ? Colors.greenAccent
                                              : Colors.white70,
                                          fontSize: 12.5,
                                        ),
                                      ),
                                    ),
                                    if (isAns)
                                      const Icon(Icons.check_circle_rounded,
                                          color: Colors.greenAccent, size: 16),
                                  ],
                                ),
                              );
                            }),
                            if (item.explanationMl.isNotEmpty) ...[
                              const SizedBox(height: 6),
                              Text(
                                '💡 ${item.explanationMl}',
                                style: const TextStyle(
                                  color: Color(0xFFFFFC00),
                                  fontSize: 11.5,
                                ),
                              ),
                            ],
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
}
