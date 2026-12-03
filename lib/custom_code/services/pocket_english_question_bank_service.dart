import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_language_service.dart';

/// 📚 4,200+ Non-Repeating Multilingual English Question Bank (Gzipped JSON Asset)
/// - Lazily loads `assets/curriculum/english_attack_bank.json.gz` once
/// - Filters prompt text by the user's native language (`ml`, `hi`, `ta`, `te`, `en`)
/// - Tracks seen items in `SharedPreferences` so Attack & Fight questions never repeat
class PocketEnglishQuestionBankService {
  PocketEnglishQuestionBankService._();

  static const String _assetPath =
      'assets/curriculum/english_attack_bank.json.gz';
  static const String _seenKey = 'pm_seen_en_attack_q_v1';

  static List<Map<String, String>>? _cache;

  static Future<List<Map<String, String>>> _loadAll() async {
    if (_cache != null) return _cache!;
    if (kIsWeb) return const [];
    try {
      final byteData = await rootBundle.load(_assetPath);
      final gzBytes = byteData.buffer.asUint8List();
      final jsonStr = utf8.decode(gzip.decode(gzBytes));
      final raw = jsonDecode(jsonStr) as List<dynamic>;
      _cache = raw
          .whereType<Map>()
          .map((m) => m.map((k, v) => MapEntry(k.toString(), v.toString())))
          .toList();
      return _cache!;
    } catch (e) {
      debugPrint('PocketEnglishQuestionBankService load error: $e');
      return const [];
    }
  }

  /// Returns [count] unseen `[nativePrompt, englishSentence]` pairs for Attack / Fight.
  static Future<List<List<String>>> getUnseenSentences({
    int count = 30,
    int? seed,
  }) async {
    final all = await _loadAll();
    if (all.isEmpty) return const [];

    final lang = PocketLanguageService.isHindi
        ? 'hi'
        : (PocketLanguageService.isTamil
            ? 'ta'
            : (PocketLanguageService.isTelugu
                ? 'te'
                : (PocketLanguageService.isMalayalam ? 'ml' : 'en')));
    final prefs = await SharedPreferences.getInstance();
    final seen = (prefs.getStringList(_seenKey) ?? const <String>[]).toSet();

    final rng = Random(seed ?? DateTime.now().microsecondsSinceEpoch);
    final indices = List<int>.generate(all.length, (i) => i)..shuffle(rng);

    final picked = <List<String>>[];
    final newlySeen = <String>[];

    for (final idx in indices) {
      final item = all[idx];
      final en = item['en'] ?? '';
      if (en.isEmpty || seen.contains(en)) continue;
      final native = (item[lang] ?? item['ml'] ?? en).trim();
      picked.add([native, en]);
      newlySeen.add(en);
      if (picked.length >= count) break;
    }

    // If all 4,200 have been seen, reset seen history cleanly and pick fresh batch
    if (picked.isEmpty) {
      await prefs.remove(_seenKey);
      for (final idx in indices.take(count)) {
        final item = all[idx];
        final en = item['en'] ?? '';
        if (en.isEmpty) continue;
        final native = (item[lang] ?? item['ml'] ?? en).trim();
        picked.add([native, en]);
        newlySeen.add(en);
      }
    }

    if (newlySeen.isNotEmpty) {
      final updated = <String>{...seen, ...newlySeen};
      // Cap stored list to avoid unbounded growth (supports 6,000+ unique sentences)
      final trimmed = updated.length > 6000
          ? updated.skip(updated.length - 6000).toList()
          : updated.toList();
      await prefs.setStringList(_seenKey, trimmed);
    }

    return picked;
  }
}
