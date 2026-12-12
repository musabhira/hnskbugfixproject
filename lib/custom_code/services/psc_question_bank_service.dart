import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_day1_kerala_history_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_study_plan.dart';

/// 📚 Offline-first, lazy-loading, non-repeating PSC question bank.
///
/// Data: `assets/curriculum/psc_<category>.json.gz` + the shared
/// `psc_common.json.gz`, compiled from `tool/psc_bank/data/*.txt` by
/// `dart run tool/psc_bank/build_psc_bank.dart`. Every question carries a
/// subject key `s` and an optional topic tag `t`.
///
/// Selection:
/// * With a `subject` (chapter steps): tag matches → topic-matched generated
///   Maths/Reasoning → the rest of the same subject. Never another subject.
/// * Without a subject (OMR mock, Citadel): all subjects interleaved.
/// * Already-seen questions (per category, in `SharedPreferences`) are skipped
///   first; once a subject is exhausted, its questions repeat in rotation.
class PscQuestionBankService {
  static final Map<String, List<KeralaHistoryQuizQ>> _memoryCache = {};
  static final Map<String, Set<String>> _seenCache = {};

  static String _cacheKey(String category) =>
      'psc_local_bank_${category.toLowerCase().replaceAll(RegExp(r"[^a-z0-9]"), "_")}';

  static String _seenKey(String category) =>
      'psc_seen_q_${category.toLowerCase().replaceAll(RegExp(r"[^a-z0-9]"), "_")}';

  /// Lazily gets [count] non-repeating MCQs for `(category, day, chapter)`.
  ///
  /// Pass [subject] (and optionally [tags]) to restrict the result to one
  /// subject; leave it null or [PscStudyPlan.mixedSubject] for a mixed set.
  static Future<List<KeralaHistoryQuizQ>> getNonRepeatingMcqs({
    required String category,
    required int day,
    required int chapter,
    required List<KeralaHistoryQuizQ> basePool,
    int count = 20,
    String? subject,
    List<String> tags = const [],
  }) async {
    final seen = await _getSeenSet(category);
    final bank = await _getOrLazyLoadCachedBank(category);
    final offset = ((day - 1) * 23 + (chapter - 1) * 7).abs();
    final s = (subject == null || subject == PscStudyPlan.mixedSubject)
        ? null
        : subject;

    final List<KeralaHistoryQuizQ> combined;
    final List<String> refillModes;
    if (s == null) {
      refillModes = [..._mathModes, ..._reasonModes];
      combined = [
        ...basePool,
        ..._interleaveBySubject([
          ...bank,
          ..._generateParametricBatch(
            category: category,
            day: day,
            chapter: chapter,
            needed: 40,
            modes: refillModes,
          ),
        ], offset),
      ];
    } else {
      final inSubject = bank.where((q) => q.subject == s).toList();
      final tagged = tags.isEmpty
          ? const <KeralaHistoryQuizQ>[]
          : inSubject.where((q) => tags.contains(q.tag)).toList();
      final others = tags.isEmpty
          ? inSubject
          : inSubject.where((q) => !tags.contains(q.tag)).toList();
      final tagModes = _modesFor(s, tags);
      final allModes = _modesFor(s, const []);
      refillModes = tagModes.isNotEmpty ? tagModes : allModes;
      combined = [
        ...basePool.where((q) => q.subject == s),
        ..._rotate(tagged, offset),
        if (tagModes.isNotEmpty)
          ..._generateParametricBatch(
            category: category,
            day: day,
            chapter: chapter,
            needed: 40,
            modes: tagModes,
          ),
        ..._rotate(others, offset),
        if (allModes.isNotEmpty)
          ..._generateParametricBatch(
            category: category,
            day: day + 500,
            chapter: chapter,
            needed: 20,
            modes: allModes,
          ),
      ];
    }

    final picked = <KeralaHistoryQuizQ>[];
    final localSeen = <String>{};

    // Pass 1: strictly unseen questions.
    for (final q in combined) {
      final hash = _qHash(q);
      if (!seen.contains(hash) && localSeen.add(_textKey(q))) {
        picked.add(q);
        if (picked.length >= count) break;
      }
    }

    // Pass 2: fresh generated questions (Maths / Reasoning only).
    int extraSeed = 1;
    while (picked.length < count && refillModes.isNotEmpty && extraSeed <= 10) {
      final more = _generateParametricBatch(
        category: category,
        day: day + extraSeed * 97,
        chapter: chapter + extraSeed * 13,
        needed: count - picked.length + 5,
        modes: refillModes,
      );
      for (final q in more) {
        final hash = _qHash(q);
        if (!seen.contains(hash) && localSeen.add(_textKey(q))) {
          picked.add(q);
          if (picked.length >= count) break;
        }
      }
      extraSeed++;
    }

    // Pass 3: the subject is exhausted for this learner — repeat its
    // questions in day/chapter rotation rather than switch subject.
    if (picked.length < count) {
      for (final q in combined) {
        if (localSeen.add(_textKey(q))) {
          picked.add(q);
          if (picked.length >= count) break;
        }
      }
    }

    return picked;
  }

  static List<T> _rotate<T>(List<T> list, int offset) {
    if (list.length < 2) return list;
    final o = offset % list.length;
    return [...list.skip(o), ...list.take(o)];
  }

  /// Round-robin across subjects so mixed sets (OMR mocks) cover the syllabus.
  static List<KeralaHistoryQuizQ> _interleaveBySubject(
      List<KeralaHistoryQuizQ> all, int offset) {
    final groups = <String, List<KeralaHistoryQuizQ>>{};
    for (final q in all) {
      groups.putIfAbsent(q.subject ?? '_', () => []).add(q);
    }
    final lists = groups.values.map((g) => _rotate(g, offset)).toList();
    if (lists.isEmpty) return const [];
    final out = <KeralaHistoryQuizQ>[];
    for (int i = 0;; i++) {
      var any = false;
      for (int k = 0; k < lists.length; k++) {
        final l = lists[(k + offset) % lists.length];
        if (i < l.length) {
          out.add(l[i]);
          any = true;
        }
      }
      if (!any) break;
    }
    return out;
  }

  /// Mark questions as seen in local cache so they don't repeat
  static Future<void> markQuestionsSeen(
    String category,
    List<KeralaHistoryQuizQ> questions,
  ) async {
    if (questions.isEmpty) return;
    final seen = await _getSeenSet(category);
    for (final q in questions) {
      seen.add(_qHash(q));
    }
    // Keep up to 20,000 seen hashes per category
    if (seen.length > 20000) {
      final trimmed = seen.skip(seen.length - 20000).toSet();
      _seenCache[category] = trimmed;
    }
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(_seenKey(category), _seenCache[category]!.toList());
    } catch (_) {}
  }

  static Future<Set<String>> _getSeenSet(String category) async {
    if (_seenCache.containsKey(category)) return _seenCache[category]!;
    try {
      final prefs = await SharedPreferences.getInstance();
      final list = prefs.getStringList(_seenKey(category)) ?? const [];
      _seenCache[category] = list.toSet();
    } catch (_) {
      _seenCache[category] = <String>{};
    }
    return _seenCache[category]!;
  }

  /// Lazy-loads per-category gzipped asset (`assets/curriculum/psc_<slug>.json.gz`)
  /// plus the shared common pool (`assets/curriculum/psc_common.json.gz`)
  /// so each category only decodes what it needs, working 100% offline on Android, iOS & Windows.
  static List<KeralaHistoryQuizQ>? _commonPoolCache;

  static const Map<String, String> _categoryAssetMap = {
    '10th Level': 'assets/curriculum/psc_10th_level.json.gz',
    'LDC Mains': 'assets/curriculum/psc_ldc_mains.json.gz',
    '7th Level': 'assets/curriculum/psc_7th_level.json.gz',
    'Plus Two (+2)': 'assets/curriculum/psc_plus_two.json.gz',
    'Degree Level': 'assets/curriculum/psc_degree_level.json.gz',
    'Teaching': 'assets/curriculum/psc_teaching.json.gz',
    'High Court': 'assets/curriculum/psc_high_court.json.gz',
    'Kerala Bank': 'assets/curriculum/psc_kerala_bank.json.gz',
    'Devaswom': 'assets/curriculum/psc_devaswom.json.gz',
    'Driver': 'assets/curriculum/psc_driver.json.gz',
    'SSC & RRB': 'assets/curriculum/psc_ssc_rrb.json.gz',
    'Foundation': 'assets/curriculum/psc_foundation.json.gz',
  };

  /// All available offline PSC asset buckets (Common + 12 categories)
  static List<String> get allAssetBuckets =>
      ['Common', ..._categoryAssetMap.keys];

  /// Loads only the specific `.json.gz` asset for [bucket] (for Admin inspection)
  static Future<List<KeralaHistoryQuizQ>> loadAssetBucket(String bucket) async {
    if (bucket == 'Common') {
      _commonPoolCache ??=
          await _loadGzipAsset('assets/curriculum/psc_common.json.gz');
      return _commonPoolCache!;
    }
    final path = _categoryAssetMap[bucket];
    if (path == null) return const [];
    return _loadGzipAsset(path);
  }

  static Future<List<KeralaHistoryQuizQ>> _loadGzipAsset(String path) async {
    if (kIsWeb) return const [];
    try {
      final byteData = await rootBundle.load(path);
      final gzBytes = byteData.buffer.asUint8List();
      final jsonStr = utf8.decode(gzip.decode(gzBytes));
      return decodeBankJson(jsonStr);
    } catch (_) {
      return const [];
    }
  }

  /// Decodes a compiled bank (`[{s,t,ml,en,o,a,e}, …]`). Public for tests.
  @visibleForTesting
  static List<KeralaHistoryQuizQ> decodeBankJson(String jsonStr) {
    final rawList = jsonDecode(jsonStr) as List<dynamic>;
    return rawList.whereType<Map>().map((m) {
      final map = Map<String, dynamic>.from(m);
      final s = map['s']?.toString();
      final t = map['t']?.toString();
      return KeralaHistoryQuizQ(
        questionMl: (map['ml'] ?? '').toString(),
        questionEn: (map['en'] ?? '').toString(),
        options: (map['o'] as List<dynamic>? ?? const [])
            .map((e) => e.toString())
            .toList(),
        correctIndex: ((map['a'] as num?)?.toInt() ?? 0).clamp(0, 3),
        explanationMl: (map['e'] ?? '').toString(),
        subject: (s == null || s.isEmpty) ? null : s,
        tag: (t == null || t.isEmpty) ? null : t,
      );
    }).toList();
  }

  static Future<List<KeralaHistoryQuizQ>> _getOrLazyLoadCachedBank(
      String category) async {
    if (_memoryCache.containsKey(category)) {
      return _memoryCache[category]!;
    }

    final result = <KeralaHistoryQuizQ>[];

    // 1. Load category-specific gzipped JSON asset first
    final catPath = _categoryAssetMap[category];
    if (catPath != null) {
      result.addAll(await _loadGzipAsset(catPath));
    }

    // 2. Load the shared common pool (all general PSC subjects)
    _commonPoolCache ??=
        await _loadGzipAsset('assets/curriculum/psc_common.json.gz');
    result.addAll(_commonPoolCache!);

    // 3. Optional remote extras (untagged — only used in mixed sets)
    try {
      final prefs = await SharedPreferences.getInstance();
      final raw = prefs.getString(_cacheKey(category));
      if (raw != null && raw.isNotEmpty) {
        final decoded = jsonDecode(raw) as List<dynamic>;
        result.addAll(
          decoded
              .whereType<Map>()
              .map((m) => _fromMap(Map<String, dynamic>.from(m))),
        );
      } else {
        // Lazy one-time fetch if Supabase `psc_questions` table exists
        try {
          final rows = await SupaFlow.client
              .from('psc_questions')
              .select(
                  'question_ml, question_en, options, correct_index, explanation_ml')
              .eq('category', category)
              .limit(500);
          final list = (rows as List)
              .whereType<Map>()
              .map((m) => _fromMap(Map<String, dynamic>.from(m)))
              .toList();
          if (list.isNotEmpty) {
            await prefs.setString(
              _cacheKey(category),
              jsonEncode(list.map(_toMap).toList()),
            );
            result.addAll(list);
          }
        } catch (_) {}
      }
    } catch (_) {}

    _memoryCache[category] = result;
    return result;
  }

  /// Same question text = same question inside one set, whatever the
  /// option order (generated questions can repeat with another shuffle).
  static String _textKey(KeralaHistoryQuizQ q) =>
      q.questionEn.trim().toLowerCase();

  static String _qHash(KeralaHistoryQuizQ q) =>
      '${q.questionEn.trim().toLowerCase()}|${q.correctIndex}';

  static KeralaHistoryQuizQ _fromMap(Map<String, dynamic> m) {
    final opts = (m['options'] as List<dynamic>? ?? const [])
        .map((e) => e.toString())
        .toList();
    return KeralaHistoryQuizQ(
      questionMl: (m['question_ml'] ?? '').toString(),
      questionEn: (m['question_en'] ?? '').toString(),
      options: opts.length >= 4 ? opts.take(4).toList() : const ['A', 'B', 'C', 'D'],
      correctIndex: ((m['correct_index'] as num?)?.toInt() ?? 0).clamp(0, 3),
      explanationMl: (m['explanation_ml'] ?? '').toString(),
    );
  }

  static Map<String, dynamic> _toMap(KeralaHistoryQuizQ q) => {
        'question_ml': q.questionMl,
        'question_en': q.questionEn,
        'options': q.options,
        'correct_index': q.correctIndex,
        'explanation_ml': q.explanationMl,
      };

  // ─────────────── ⚡ Deterministic offline Maths / Reasoning generator ───────────────

  static const List<String> _mathModes = [
    'percent', 'si', 'ci', 'train', 'profit', 'average', 'ratio', 'work', 'lcm',
  ];
  static const List<String> _reasonModes = ['nseries', 'coding', 'dayafter'];

  static const Map<String, List<String>> _tagModes = {
    'percent': ['percent', 'profit'],
    'profit': ['profit', 'percent'],
    'si': ['si', 'ci'],
    'ci': ['ci'],
    'interest': ['si', 'ci'],
    'speed': ['train'],
    'train': ['train'],
    'average': ['average'],
    'ratio': ['ratio'],
    'age': ['ratio'],
    'work': ['work'],
    'lcm': ['lcm'],
    'fractions': ['lcm', 'percent'],
    'series': ['nseries'],
    'coding': ['coding'],
    'calendar': ['dayafter'],
  };

  /// Generator modes for [subject] restricted to [tags] (all modes when
  /// [tags] is empty). Only Maths and Reasoning have generators.
  static List<String> _modesFor(String subject, List<String> tags) {
    final all = subject == 'math'
        ? _mathModes
        : subject == 'reason'
            ? _reasonModes
            : const <String>[];
    if (all.isEmpty || tags.isEmpty) return all;
    final out = <String>[];
    for (final t in tags) {
      for (final m in _tagModes[t] ?? const <String>[]) {
        if (all.contains(m) && !out.contains(m)) out.add(m);
      }
    }
    return out;
  }

  static List<KeralaHistoryQuizQ> _generateParametricBatch({
    required String category,
    required int day,
    required int chapter,
    required List<String> modes,
    int needed = 30,
  }) {
    if (modes.isEmpty || needed <= 0) return const [];
    final seed = (day * 1009) ^ (chapter * 97) ^ category.hashCode;
    final rng = math.Random(seed);
    final out = <KeralaHistoryQuizQ>[];

    for (int i = 0; i < needed; i++) {
      switch (modes[(i + day + chapter).abs() % modes.length]) {
        case 'percent':
          out.add(_genPercentageQ(rng));
        case 'si':
          out.add(_genSimpleInterestQ(rng));
        case 'ci':
          out.add(_genCompoundInterestQ(rng));
        case 'train':
          out.add(_genTrainSpeedQ(rng));
        case 'profit':
          out.add(_genProfitLossQ(rng));
        case 'average':
          out.add(_genAverageQ(rng));
        case 'ratio':
          out.add(_genRatioAgeQ(rng));
        case 'work':
          out.add(_genTimeWorkQ(rng));
        case 'lcm':
          out.add(_genLcmHcfQ(rng));
        case 'nseries':
          out.add(_genNumberSeriesQ(rng));
        case 'coding':
          out.add(_genLetterCodingQ(rng));
        case 'dayafter':
          out.add(_genDayAfterQ(rng));
      }
    }
    return out;
  }

  static KeralaHistoryQuizQ _genPercentageQ(math.Random rng) {
    final pcts = [10, 15, 20, 25, 30, 40, 50, 75];
    final p = pcts[rng.nextInt(pcts.length)];
    final base = (rng.nextInt(36) + 4) * 20; // 80..780
    final ans = (p * base) ~/ 100;
    return _buildNumericMcq(
      ml: '$base-ന്റെ $p% എത്രയാണ്?',
      en: 'What is $p% of $base?',
      ans: ans,
      rng: rng,
      expMl: '($p × $base) / 100 = $ans.',
      tag: 'percent',
    );
  }

  static KeralaHistoryQuizQ _genSimpleInterestQ(math.Random rng) {
    final p = (rng.nextInt(18) + 2) * 500; // 1000..9500
    final r = rng.nextInt(8) + 4; // 4..11%
    final t = rng.nextInt(4) + 2; // 2..5 yrs
    final si = (p * r * t) ~/ 100;
    return _buildNumericMcq(
      ml: '₹$p-ന് $r% സാധാരണ പലിശ നിരക്കിൽ $t വർഷത്തേക്കുള്ള പലിശ എത്ര?',
      en: 'Find Simple Interest on ₹$p at $r% p.a. for $t years.',
      ans: si,
      rng: rng,
      expMl: 'I = (P × N × R) / 100 = ($p × $t × $r) / 100 = ₹$si.',
      prefix: '₹',
      tag: 'si',
    );
  }

  static KeralaHistoryQuizQ _genCompoundInterestQ(math.Random rng) {
    final p = (rng.nextInt(5) + 1) * 2000; // 2000..10000
    final r = [5, 10, 20][rng.nextInt(3)];
    final ci = p * ((100 + r) * (100 + r) - 10000) ~/ 10000;
    return _buildNumericMcq(
      ml: '₹$p-ന് $r% കൂട്ടുപലിശ നിരക്കിൽ 2 വർഷത്തേക്കുള്ള കൂട്ടുപലിശ എത്ര?',
      en: 'Find the Compound Interest on ₹$p at $r% p.a. for 2 years.',
      ans: ci,
      rng: rng,
      expMl: 'CI = P(1 + R/100)² − P = $p × (${100 + r}/100)² − $p = ₹$ci.',
      prefix: '₹',
      tag: 'si',
    );
  }

  static KeralaHistoryQuizQ _genTrainSpeedQ(math.Random rng) {
    if (rng.nextBool()) {
      final speed = (rng.nextInt(12) + 4) * 5; // 20..75 km/h
      final hrs = rng.nextInt(5) + 2; // 2..6 hrs
      final dist = speed * hrs;
      return _buildNumericMcq(
        ml: 'മണിക്കൂറിൽ $speed കി.മീ വേഗതയിൽ പോകുന്ന ഒരു ട്രെയിൻ $hrs മണിക്കൂർ കൊണ്ട് എത്ര ദൂരം സഞ്ചരിക്കും?',
        en: 'A train at $speed km/h travels for $hrs hours. Find the distance.',
        ans: dist,
        rng: rng,
        expMl: 'ദൂരം = വേഗത × സമയം = $speed × $hrs = $dist കി.മീ.',
        suffix: ' km',
        tag: 'speed',
      );
    }
    // Train crossing a pole: length / time → m/s → km/h (multiple of 18).
    final kmh = (rng.nextInt(6) + 2) * 18; // 36..126 km/h
    final ms = kmh * 5 ~/ 18;
    final secs = rng.nextInt(8) + 8; // 8..15 s
    final len = ms * secs;
    return _buildNumericMcq(
      ml: '$len മീറ്റർ നീളമുള്ള ഒരു ട്രെയിൻ ഒരു പോസ്റ്റ് $secs സെക്കൻഡിൽ കടക്കുന്നു. വേഗത (km/h)?',
      en: 'A $len m long train passes a pole in $secs seconds. Find its speed in km/h.',
      ans: kmh,
      rng: rng,
      expMl: '$len ÷ $secs = $ms m/s; $ms × 18/5 = $kmh km/h.',
      suffix: ' km/h',
      tag: 'speed',
    );
  }

  static KeralaHistoryQuizQ _genProfitLossQ(math.Random rng) {
    final cp = (rng.nextInt(20) + 5) * 40; // 200..960
    final gainPct = [10, 15, 20, 25, 30][rng.nextInt(5)];
    final sp = cp + ((cp * gainPct) ~/ 100);
    return _buildNumericMcq(
      ml: '₹$cp-ന് വാങ്ങിയ സാധനം $gainPct% ലാഭത്തിൽ വിറ്റാൽ വിറ്റവില എത്ര?',
      en: 'An item bought for ₹$cp is sold at $gainPct% profit. Find the selling price.',
      ans: sp,
      rng: rng,
      expMl: 'വിറ്റവില = $cp + ($cp × $gainPct/100) = ₹$sp.',
      prefix: '₹',
      tag: 'profit',
    );
  }

  static KeralaHistoryQuizQ _genAverageQ(math.Random rng) {
    final start = rng.nextInt(25) + 5;
    final step = rng.nextInt(4) + 2;
    final nums = List.generate(5, (i) => start + i * step);
    final avg = nums[2];
    return _buildNumericMcq(
      ml: '${nums.join(", ")} എന്നീ സംഖ്യകളുടെ ശരാശരി എത്ര?',
      en: 'What is the average of ${nums.join(", ")}?',
      ans: avg,
      rng: rng,
      expMl: 'തുല്യ ഇടവേളയുള്ള 5 സംഖ്യകളുടെ ശരാശരി നടുവിലെ സംഖ്യയായ $avg ആണ്.',
      tag: 'average',
    );
  }

  static KeralaHistoryQuizQ _genRatioAgeQ(math.Random rng) {
    final k = rng.nextInt(6) + 3; // 3..8
    final r1 = rng.nextInt(3) + 2; // 2..4
    final r2 = r1 + rng.nextInt(3) + 1;
    final a1 = r1 * k;
    final a2 = r2 * k;
    final sum = a1 + a2;
    return _buildNumericMcq(
      ml: 'രാജുവിന്റെയും അനുവിന്റെയും പ്രായങ്ങളുടെ അംശബന്ധം $r1:$r2 ഉം ആകെ തുക $sum ഉം ആയാൽ അനുവിന്റെ പ്രായം എത്ര?',
      en: 'Ages of Raju and Anu are in ratio $r1:$r2 and their sum is $sum. Find Anu\'s age.',
      ans: a2,
      rng: rng,
      expMl: '${r1 + r2} ഭാഗം = $sum → 1 ഭാഗം = $k → അനു = $r2 × $k = $a2.',
      tag: 'ratio',
    );
  }

  static const List<(int, int, int)> _workPairs = [
    (6, 12, 4), (10, 15, 6), (12, 24, 8), (20, 30, 12), (15, 30, 10),
    (12, 36, 9), (18, 36, 12), (24, 40, 15), (10, 40, 8), (30, 60, 20),
    (20, 60, 15), (28, 84, 21), (8, 24, 6), (9, 18, 6),
  ];

  static KeralaHistoryQuizQ _genTimeWorkQ(math.Random rng) {
    final (a, b, t) = _workPairs[rng.nextInt(_workPairs.length)];
    return _buildNumericMcq(
      ml: 'A ഒരു ജോലി $a ദിവസം കൊണ്ടും B $b ദിവസം കൊണ്ടും ചെയ്തുതീർക്കും. ഇരുവരും ഒരുമിച്ച് എത്ര ദിവസം കൊണ്ട് ചെയ്യും?',
      en: 'A can finish a work in $a days and B in $b days. In how many days can they finish it together?',
      ans: t,
      rng: rng,
      expMl: '($a × $b) / ($a + $b) = ${a * b} / ${a + b} = $t ദിവസം.',
      suffix: ' days',
      tag: 'work',
    );
  }

  static int _gcd(int a, int b) => b == 0 ? a : _gcd(b, a % b);

  static KeralaHistoryQuizQ _genLcmHcfQ(math.Random rng) {
    final h = rng.nextInt(6) + 2; // common factor 2..7
    final x = rng.nextInt(5) + 2;
    var y = rng.nextInt(5) + 2;
    if (y == x) y = x + 1;
    final a = h * x;
    final b = h * y;
    final hcf = _gcd(a, b);
    final lcm = a * b ~/ hcf;
    final askLcm = rng.nextBool();
    return _buildNumericMcq(
      ml: askLcm
          ? '$a, $b എന്നിവയുടെ ല.സാ.ഗു (LCM) എത്ര?'
          : '$a, $b എന്നിവയുടെ ഉ.സാ.ഘ (HCF) എത്ര?',
      en: askLcm
          ? 'What is the LCM of $a and $b?'
          : 'What is the HCF of $a and $b?',
      ans: askLcm ? lcm : hcf,
      rng: rng,
      expMl: 'HCF($a, $b) = $hcf; LCM = ($a × $b) / HCF = $lcm.',
      tag: 'lcm',
    );
  }

  static KeralaHistoryQuizQ _genNumberSeriesQ(math.Random rng) {
    final a = rng.nextInt(12) + 2;
    final d = rng.nextInt(7) + 3;
    final s1 = a;
    final s2 = a + d;
    final s3 = s2 + d * 2;
    final s4 = s3 + d * 3;
    final ans = s4 + d * 4;
    return _buildNumericMcq(
      ml: 'ശ്രേണിയിലെ അടുത്ത സംഖ്യ ഏത്? $s1, $s2, $s3, $s4, ?',
      en: 'Find the next number in the series: $s1, $s2, $s3, $s4, ?',
      ans: ans,
      rng: rng,
      expMl: 'വ്യത്യാസം $d, ${d * 2}, ${d * 3}, ${d * 4} എന്ന ക്രമത്തിലാണ്. $s4 + ${d * 4} = $ans.',
      subject: 'reason',
      tag: 'series',
    );
  }

  static const List<String> _codeWords = [
    'CAT', 'DOG', 'SUN', 'PEN', 'BOOK', 'LION', 'RAIN', 'MILK', 'TREE',
    'FISH', 'BIRD', 'GOLD', 'ROSE', 'KING', 'LAMP', 'DESK',
  ];

  static String _shiftWord(String w, int k) => String.fromCharCodes(
        w.codeUnits.map((c) => 65 + ((c - 65 + k) % 26 + 26) % 26),
      );

  static KeralaHistoryQuizQ _genLetterCodingQ(math.Random rng) {
    final k = rng.nextInt(3) + 1; // +1..+3
    final i = rng.nextInt(_codeWords.length);
    var j = rng.nextInt(_codeWords.length);
    if (j == i) j = (i + 1) % _codeWords.length;
    final sample = _codeWords[i];
    final target = _codeWords[j];
    final ans = _shiftWord(target, k);
    final distractors = <String>{
      _shiftWord(target, k + 1),
      _shiftWord(target, k == 1 ? 2 : k - 1),
      _shiftWord(target.split('').reversed.join(), k),
      _shiftWord(target, -k),
    }..remove(ans);
    return _buildChoiceMcq(
      ml: '$sample എന്നത് ${_shiftWord(sample, k)} എന്ന് കോഡ് ചെയ്താൽ $target എങ്ങനെ കോഡ് ചെയ്യാം?',
      en: 'If $sample is coded as ${_shiftWord(sample, k)}, how is $target coded?',
      correct: ans,
      distractors: distractors.toList(),
      rng: rng,
      expMl: 'ഓരോ അക്ഷരവും +$k സ്ഥാനം മുന്നോട്ട്: $target → $ans.',
      subject: 'reason',
      tag: 'coding',
    );
  }

  static const List<(String, String)> _weekDays = [
    ('Sunday', 'ഞായറാഴ്ച'),
    ('Monday', 'തിങ്കളാഴ്ച'),
    ('Tuesday', 'ചൊവ്വാഴ്ച'),
    ('Wednesday', 'ബുധനാഴ്ച'),
    ('Thursday', 'വ്യാഴാഴ്ച'),
    ('Friday', 'വെള്ളിയാഴ്ച'),
    ('Saturday', 'ശനിയാഴ്ച'),
  ];

  static KeralaHistoryQuizQ _genDayAfterQ(math.Random rng) {
    final today = rng.nextInt(7);
    final n = rng.nextInt(90) + 10; // 10..99
    final ansIdx = (today + n) % 7;
    String label(int i) => '${_weekDays[i].$1} (${_weekDays[i].$2})';
    final distractors = <String>[
      label((ansIdx + 1) % 7),
      label((ansIdx + 6) % 7),
      label((ansIdx + 2) % 7),
    ];
    return _buildChoiceMcq(
      ml: 'ഇന്ന് ${_weekDays[today].$2} ആണെങ്കിൽ $n ദിവസം കഴിഞ്ഞ് ഏത് ദിവസം?',
      en: 'If today is ${_weekDays[today].$1}, what day will it be after $n days?',
      correct: label(ansIdx),
      distractors: distractors,
      rng: rng,
      expMl: '$n ÷ 7 = ${n ~/ 7}, ശിഷ്ടം ${n % 7} → ${_weekDays[today].$2} + ${n % 7} = ${_weekDays[ansIdx].$2}.',
      subject: 'reason',
      tag: 'calendar',
    );
  }

  static KeralaHistoryQuizQ _buildChoiceMcq({
    required String ml,
    required String en,
    required String correct,
    required List<String> distractors,
    required math.Random rng,
    required String expMl,
    required String subject,
    required String tag,
  }) {
    final opts = <String>[correct];
    for (final d in distractors) {
      if (opts.length >= 4) break;
      if (!opts.contains(d)) opts.add(d);
    }
    while (opts.length < 4) {
      opts.add('${correct}_${opts.length}');
    }
    opts.shuffle(rng);
    return KeralaHistoryQuizQ(
      questionMl: ml,
      questionEn: en,
      options: opts,
      correctIndex: opts.indexOf(correct),
      explanationMl: expMl,
      subject: subject,
      tag: tag,
    );
  }

  static KeralaHistoryQuizQ _buildNumericMcq({
    required String ml,
    required String en,
    required int ans,
    required math.Random rng,
    required String expMl,
    String prefix = '',
    String suffix = '',
    String subject = 'math',
    String? tag,
  }) {
    final distractors = <int>{ans};
    final deltas = [-10, -5, -2, 2, 5, 10, 15, -15, 20, -20];
    int guard = 0;
    while (distractors.length < 4 && guard < 30) {
      final cand = ans + deltas[rng.nextInt(deltas.length)];
      if (cand > 0) distractors.add(cand);
      guard++;
    }
    while (distractors.length < 4) {
      distractors.add(ans + distractors.length + 1);
    }
    final list = distractors.toList()..shuffle(rng);
    final correctIdx = list.indexOf(ans);
    return KeralaHistoryQuizQ(
      questionMl: ml,
      questionEn: en,
      options: list.map((v) => '$prefix$v$suffix').toList(),
      correctIndex: correctIdx,
      explanationMl: expMl,
      subject: subject,
      tag: tag,
    );
  }
}
