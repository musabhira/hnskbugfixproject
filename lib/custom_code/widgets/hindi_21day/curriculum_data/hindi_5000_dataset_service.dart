import 'dart:convert';
import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart' show rootBundle;

class HindiDatasetItem {
  final int id;
  final int day;
  final String category;
  final String wordHi;
  final String translit;
  final String meaningMl;
  final String meaningEn;
  final String exampleHi;
  final String exampleMl;
  final String exampleEn;

  const HindiDatasetItem({
    required this.id,
    required this.day,
    required this.category,
    required this.wordHi,
    required this.translit,
    required this.meaningMl,
    required this.meaningEn,
    required this.exampleHi,
    required this.exampleMl,
    required this.exampleEn,
  });

  factory HindiDatasetItem.fromJson(Map<String, dynamic> j) {
    return HindiDatasetItem(
      id: (j['id'] as num?)?.toInt() ?? 0,
      day: ((j['day'] as num?)?.toInt() ?? 1).clamp(1, 21),
      category: j['category']?.toString() ?? 'Daily Hindi',
      wordHi: j['word_hi']?.toString() ?? '',
      translit: j['translit']?.toString() ?? '',
      meaningMl: j['meaning_ml']?.toString() ?? '',
      meaningEn: j['meaning_en']?.toString() ?? '',
      exampleHi: j['example_hi']?.toString() ?? '',
      exampleMl: j['example_ml']?.toString() ?? '',
      exampleEn: j['example_en']?.toString() ?? '',
    );
  }
}

/// 🇮🇳 Loads & serves the 5,000-item unique Hindi learning JSON dataset
/// (`assets/curriculum/hindi_5000_dataset.json`) for Robots, Vibes, Homes & Notifications.
class Hindi5000DatasetService {
  Hindi5000DatasetService._();

  static List<HindiDatasetItem>? _cachedItems;
  static Future<void>? _loadingFuture;

  static bool get isLoaded => _cachedItems != null && _cachedItems!.isNotEmpty;

  static const List<HindiDatasetItem> _instantFallback = [
    HindiDatasetItem(
      id: 1,
      day: 1,
      category: 'Greetings',
      wordHi: 'नमस्ते',
      translit: 'Namaste',
      meaningMl: 'നമസ്കാരം',
      meaningEn: 'Hello / Greetings',
      exampleHi: 'नमस्ते, आप कैसे हैं?',
      exampleMl: 'നമസ്കാരം, സുഖമാണോ?',
      exampleEn: 'Hello, how are you?',
    ),
    HindiDatasetItem(
      id: 2,
      day: 1,
      category: 'Greetings',
      wordHi: 'धन्यवाद',
      translit: 'Dhanyavaad',
      meaningMl: 'നന്ദി',
      meaningEn: 'Thank you',
      exampleHi: 'मदद के लिए धन्यवाद।',
      exampleMl: 'സഹായത്തിന് നന്ദി.',
      exampleEn: 'Thank you for the help.',
    ),
    HindiDatasetItem(
      id: 3,
      day: 1,
      category: 'Need & Desire',
      wordHi: 'मुझे पानी चाहिए',
      translit: 'Mujhe paani chahiye',
      meaningMl: 'എനിക്ക് വെള്ളം വേണം',
      meaningEn: 'I want water',
      exampleHi: 'कृपया मुझे थोड़ा पानी दीजिए।',
      exampleMl: 'ദയവായി എനിക്ക് കുറച്ച് വെള്ളം തരൂ.',
      exampleEn: 'Please give me some water.',
    ),
    HindiDatasetItem(
      id: 4,
      day: 2,
      category: 'Possession',
      wordHi: 'मेरे पास समय है',
      translit: 'Mere paas samay hai',
      meaningMl: 'എനിക്ക് സമയമുണ്ട്',
      meaningEn: 'I have time',
      exampleHi: 'आज मेरे पास बहुत समय है।',
      exampleMl: 'ഇന്ന് എനിക്ക് ഒരുപാട് സമയമുണ്ട്.',
      exampleEn: 'Today I have a lot of time.',
    ),
  ];

  static Future<void> ensureLoaded() async {
    if (isLoaded) return;
    if (_loadingFuture != null) {
      await _loadingFuture;
      return;
    }
    _loadingFuture = _loadInternal();
    await _loadingFuture;
  }

  static Future<void> _loadInternal() async {
    try {
      final raw = await rootBundle
          .loadString('assets/curriculum/hindi_5000_dataset.json');
      final List<dynamic> decoded = jsonDecode(raw) as List<dynamic>;
      _cachedItems = decoded
          .whereType<Map<String, dynamic>>()
          .map(HindiDatasetItem.fromJson)
          .toList(growable: false);
    } catch (e) {
      debugPrint('Hindi5000DatasetService load error: $e');
      _cachedItems ??= _instantFallback;
    }
  }

  static List<HindiDatasetItem> get allItems =>
      (_cachedItems != null && _cachedItems!.isNotEmpty)
          ? _cachedItems!
          : _instantFallback;

  static List<HindiDatasetItem> getItemsForDay(int day) {
    final safeDay = ((day - 1) % 21) + 1;
    final list = allItems.where((e) => e.day == safeDay).toList();
    return list.isNotEmpty ? list : allItems;
  }

  static HindiDatasetItem getRandomItem({int? day, Random? random}) {
    final rng = random ?? Random();
    final pool = day != null ? getItemsForDay(day) : allItems;
    return pool[rng.nextInt(pool.length)];
  }
}
