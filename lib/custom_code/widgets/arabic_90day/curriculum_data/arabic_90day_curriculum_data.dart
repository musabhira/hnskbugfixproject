import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_language_service.dart';

/// Gzipped JSON-backed 90-Day Arabic Curriculum Data
/// Lazily loads `assets/curriculum/arabic_90day_master.json.gz` once into memory
/// for minimal app size and fast runtime performance.
class ArabicLetterInfo {
  final int index;
  final String letter;
  final String initial;
  final String medial;
  final String finalForm;
  final bool connectsNext;
  final String nameAr;
  final String nameEn;
  final String nameMl;
  final String sound;
  final String exampleWord;
  final String exampleTranslit;
  final String exampleMeaningMl;

  const ArabicLetterInfo({
    required this.index,
    required this.letter,
    required this.initial,
    required this.medial,
    required this.finalForm,
    required this.connectsNext,
    required this.nameAr,
    required this.nameEn,
    required this.nameMl,
    required this.sound,
    required this.exampleWord,
    required this.exampleTranslit,
    required this.exampleMeaningMl,
  });

  factory ArabicLetterInfo.fromJson(Map<String, dynamic> m) => ArabicLetterInfo(
        index: (m['i'] as num?)?.toInt() ?? 0,
        letter: (m['l'] ?? '').toString(),
        initial: (m['in'] ?? '').toString(),
        medial: (m['md'] ?? '').toString(),
        finalForm: (m['fn'] ?? '').toString(),
        connectsNext: m['cn'] == true,
        nameAr: (m['nAr'] ?? '').toString(),
        nameEn: (m['nEn'] ?? '').toString(),
        nameMl: (m['nMl'] ?? '').toString(),
        sound: (m['s'] ?? '').toString(),
        exampleWord: (m['ex'] ?? '').toString(),
        exampleTranslit: (m['exTr'] ?? '').toString(),
        exampleMeaningMl: (m['exMl'] ?? '').toString(),
      );
}

class ArabicHarakatInfo {
  final String mark;
  final String nameEn;
  final String nameMl;
  final String exampleWithBaa;
  final String exampleSound;
  final String noteMl;

  const ArabicHarakatInfo({
    required this.mark,
    required this.nameEn,
    required this.nameMl,
    required this.exampleWithBaa,
    required this.exampleSound,
    required this.noteMl,
  });

  factory ArabicHarakatInfo.fromJson(Map<String, dynamic> m) =>
      ArabicHarakatInfo(
        mark: (m['m'] ?? '').toString(),
        nameEn: (m['en'] ?? '').toString(),
        nameMl: (m['ml'] ?? '').toString(),
        exampleWithBaa: (m['ex'] ?? '').toString(),
        exampleSound: (m['s'] ?? '').toString(),
        noteMl: (m['nMl'] ?? '').toString(),
      );
}

class ArabicNumberItem {
  final int value;
  final String numeralAr;
  final String wordAr;
  final String translit;
  final String meaningMl;

  const ArabicNumberItem({
    required this.value,
    required this.numeralAr,
    required this.wordAr,
    required this.translit,
    required this.meaningMl,
  });

  factory ArabicNumberItem.fromJson(Map<String, dynamic> m) => ArabicNumberItem(
        value: (m['v'] as num?)?.toInt() ?? 0,
        numeralAr: (m['n'] ?? '').toString(),
        wordAr: (m['w'] ?? '').toString(),
        translit: (m['tr'] ?? '').toString(),
        meaningMl: (m['ml'] ?? '').toString(),
      );
}

class ArabicVocabItem {
  final String wordAr;
  final String translit;
  final String meaningEn;
  final String meaningMl;
  final String meaningHi;
  final String meaningTa;
  final String category;
  final String exampleAr;
  final String exampleMl;

  const ArabicVocabItem({
    required this.wordAr,
    required this.translit,
    required this.meaningEn,
    required this.meaningMl,
    this.meaningHi = '',
    this.meaningTa = '',
    required this.category,
    required this.exampleAr,
    required this.exampleMl,
  });

  /// Picks the user's active native language meaning (`hi`, `ta`, `ml`, `en`).
  String get nativeMeaning {
    if (PocketLanguageService.isHindi && meaningHi.isNotEmpty) return meaningHi;
    if (PocketLanguageService.isTamil && meaningTa.isNotEmpty) return meaningTa;
    if (PocketLanguageService.isMalayalam && meaningMl.isNotEmpty) {
      return meaningMl;
    }
    return meaningMl.isNotEmpty ? meaningMl : meaningEn;
  }

  factory ArabicVocabItem.fromJson(Map<String, dynamic> m) => ArabicVocabItem(
        wordAr: (m['ar'] ?? '').toString(),
        translit: (m['tr'] ?? '').toString(),
        meaningEn: (m['en'] ?? '').toString(),
        meaningMl: (m['ml'] ?? '').toString(),
        meaningHi: (m['hi'] ?? '').toString(),
        meaningTa: (m['ta'] ?? '').toString(),
        category: (m['cat'] ?? '').toString(),
        exampleAr: (m['exAr'] ?? '').toString(),
        exampleMl: (m['exMl'] ?? '').toString(),
      );
}

class ArabicVerbForm {
  final String pronounAr;
  final String pronounMl;
  final String formAr;
  final String translit;
  final String meaningMl;
  final String patternTag;

  const ArabicVerbForm({
    required this.pronounAr,
    required this.pronounMl,
    required this.formAr,
    required this.translit,
    required this.meaningMl,
    required this.patternTag,
  });

  factory ArabicVerbForm.fromJson(Map<String, dynamic> m) => ArabicVerbForm(
        pronounAr: (m['pr'] ?? '').toString(),
        pronounMl: (m['prMl'] ?? '').toString(),
        formAr: (m['f'] ?? '').toString(),
        translit: (m['tr'] ?? '').toString(),
        meaningMl: (m['ml'] ?? '').toString(),
        patternTag: (m['t'] ?? '').toString(),
      );
}

class ArabicVerbRoot {
  final String rootAr;
  final String basePastAr;
  final String basePresentAr;
  final String meaningEn;
  final String meaningMl;
  final List<ArabicVerbForm> pastSixForms;
  final List<ArabicVerbForm> presentFourForms;

  const ArabicVerbRoot({
    required this.rootAr,
    required this.basePastAr,
    required this.basePresentAr,
    required this.meaningEn,
    required this.meaningMl,
    required this.pastSixForms,
    required this.presentFourForms,
  });

  factory ArabicVerbRoot.fromJson(Map<String, dynamic> m) => ArabicVerbRoot(
        rootAr: (m['r'] ?? '').toString(),
        basePastAr: (m['past'] ?? '').toString(),
        basePresentAr: (m['pres'] ?? '').toString(),
        meaningEn: (m['en'] ?? '').toString(),
        meaningMl: (m['ml'] ?? '').toString(),
        pastSixForms: (m['p6'] as List<dynamic>? ?? const [])
            .whereType<Map>()
            .map((e) => ArabicVerbForm.fromJson(Map<String, dynamic>.from(e)))
            .toList(),
        presentFourForms: (m['pr4'] as List<dynamic>? ?? const [])
            .whereType<Map>()
            .map((e) => ArabicVerbForm.fromJson(Map<String, dynamic>.from(e)))
            .toList(),
      );
}

class ArabicSentenceRound {
  final String sentenceAr;
  final List<String> tokens;
  final String translit;
  final String meaningEn;
  final String meaningMl;

  const ArabicSentenceRound({
    required this.sentenceAr,
    required this.tokens,
    required this.translit,
    required this.meaningEn,
    required this.meaningMl,
  });

  factory ArabicSentenceRound.fromJson(Map<String, dynamic> m) =>
      ArabicSentenceRound(
        sentenceAr: (m['ar'] ?? '').toString(),
        tokens: (m['tok'] as List<dynamic>? ?? const [])
            .map((e) => e.toString())
            .toList(),
        translit: (m['tr'] ?? '').toString(),
        meaningEn: (m['en'] ?? '').toString(),
        meaningMl: (m['ml'] ?? '').toString(),
      );
}

class ArabicSpokenLine {
  final String arabic;
  final String translit;
  final String english;
  final String malayalam;
  final String situation;

  const ArabicSpokenLine({
    required this.arabic,
    required this.translit,
    required this.english,
    required this.malayalam,
    required this.situation,
  });

  factory ArabicSpokenLine.fromJson(Map<String, dynamic> m) => ArabicSpokenLine(
        arabic: (m['ar'] ?? '').toString(),
        translit: (m['tr'] ?? '').toString(),
        english: (m['en'] ?? '').toString(),
        malayalam: (m['ml'] ?? '').toString(),
        situation: (m['sit'] ?? '').toString(),
      );
}

class ArabicDayTheme {
  final int day;
  final String titleEn;
  final String titleMl;
  final String cefr;
  final String focusAr;

  const ArabicDayTheme({
    required this.day,
    required this.titleEn,
    required this.titleMl,
    required this.cefr,
    required this.focusAr,
  });
}

class Arabic90DayCurriculumData {
  Arabic90DayCurriculumData._();

  static const String assetPath =
      'assets/curriculum/arabic_90day_master.json.gz';

  static bool _loaded = false;
  static Future<void>? _loadingFuture;

  static List<ArabicLetterInfo> alphabet28 = const [];
  static List<ArabicHarakatInfo> harakatList = const [];
  static List<ArabicNumberItem> numbers1To20 = const [];
  static List<ArabicVerbRoot> coreVerbs = const [];
  static List<ArabicVocabItem> _vocabBank = const [];
  static List<ArabicSentenceRound> _sentenceBank = const [];
  static List<ArabicSpokenLine> _spokenBank = const [];
  static List<Map<String, dynamic>> rawSecretCodes21 = const [];
  static List<Map<String, dynamic>> rawSecretTemplates22To90 = const [];

  static bool get isLoaded => _loaded;

  /// Lazily loads & caches the compressed `.json.gz` bundle once.
  static Future<void> ensureLoaded() async {
    if (_loaded) return;
    _loadingFuture ??= _loadInternal();
    await _loadingFuture;
  }

  static Future<void> _loadInternal() async {
    if (kIsWeb) {
      _loaded = true;
      return;
    }
    try {
      final byteData = await rootBundle.load(assetPath);
      final gzBytes = byteData.buffer.asUint8List();
      final jsonStr = utf8.decode(gzip.decode(gzBytes));
      final root = Map<String, dynamic>.from(jsonDecode(jsonStr) as Map);

      alphabet28 = (root['alphabet28'] as List<dynamic>? ?? const [])
          .whereType<Map>()
          .map((e) => ArabicLetterInfo.fromJson(Map<String, dynamic>.from(e)))
          .toList(growable: false);

      harakatList = (root['harakat'] as List<dynamic>? ?? const [])
          .whereType<Map>()
          .map((e) => ArabicHarakatInfo.fromJson(Map<String, dynamic>.from(e)))
          .toList(growable: false);

      numbers1To20 = (root['numbers'] as List<dynamic>? ?? const [])
          .whereType<Map>()
          .map((e) => ArabicNumberItem.fromJson(Map<String, dynamic>.from(e)))
          .toList(growable: false);

      coreVerbs = (root['verbs'] as List<dynamic>? ?? const [])
          .whereType<Map>()
          .map((e) => ArabicVerbRoot.fromJson(Map<String, dynamic>.from(e)))
          .toList(growable: false);

      _vocabBank = (root['vocab'] as List<dynamic>? ?? const [])
          .whereType<Map>()
          .map((e) => ArabicVocabItem.fromJson(Map<String, dynamic>.from(e)))
          .toList(growable: false);

      _sentenceBank = (root['sentences'] as List<dynamic>? ?? const [])
          .whereType<Map>()
          .map(
              (e) => ArabicSentenceRound.fromJson(Map<String, dynamic>.from(e)))
          .toList(growable: false);

      _spokenBank = (root['spoken'] as List<dynamic>? ?? const [])
          .whereType<Map>()
          .map((e) => ArabicSpokenLine.fromJson(Map<String, dynamic>.from(e)))
          .toList(growable: false);

      rawSecretCodes21 = (root['secretCodes21'] as List<dynamic>? ?? const [])
          .whereType<Map>()
          .map((e) => Map<String, dynamic>.from(e))
          .toList(growable: false);

      rawSecretTemplates22To90 =
          (root['secretTemplates22To90'] as List<dynamic>? ?? const [])
              .whereType<Map>()
              .map((e) => Map<String, dynamic>.from(e))
              .toList(growable: false);

      _loaded = true;
    } catch (e) {
      debugPrint('Arabic90DayCurriculumData load error: $e');
      _loadingFuture = null;
    }
  }

  /// Normalizes Arabic text for speech recognition & tolerant quiz matching:
  /// strips Harakat/Tashkeel, Tatweel, normalizes Alef/Hamza & Ta Marbuta.
  static String normalizeArabic(String input) {
    return input
        .replaceAll(RegExp(r'[\u064B-\u065F\u0670\u0640]'), '')
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ى', 'ي')
        .replaceAll('ة', 'ه')
        .replaceAll(RegExp(r'[،؟.!?,؛:\s]+'), ' ')
        .trim();
  }

  static ArabicDayTheme getDayTheme(int day) {
    final d = day.clamp(1, 90);
    if (d == 1) {
      return const ArabicDayTheme(
        day: 1,
        titleEn: 'Alif-Baa & 28 Letters',
        titleMl: 'അലിഫ്-ബാഅ് & 28 അക്ഷരങ്ങൾ',
        cefr: 'A1',
        focusAr: 'أ ب ت ث — الأَبْجَدِيَّةُ الْعَرَبِيَّةُ',
      );
    }
    if (d <= 7) {
      return ArabicDayTheme(
        day: d,
        titleEn: 'Harakat, Letter Forms & Greetings',
        titleMl: 'ഹറക്കത്തുകൾ, അക്ഷര രൂപങ്ങൾ & ആശംസകൾ',
        cefr: 'A1',
        focusAr: 'فَتْحَة • كَسْرَة • ضَمَّة • سُكُون',
      );
    }
    if (d <= 21) {
      return ArabicDayTheme(
        day: d,
        titleEn: '21-Day Survival & فَعَلَ Core',
        titleMl: '21-ദിവസത്തെ സർവൈവൽ & ഫഅല ക്രിയാരൂപങ്ങൾ',
        cefr: 'A1+',
        focusAr: 'فَعَلَ • فَعَلَا • فَعَلُوا • فَعَلَتْ',
      );
    }
    if (d <= 45) {
      return ArabicDayTheme(
        day: d,
        titleEn: 'Present Tense أ-ت-ي-ن & Daily Dialogues',
        titleMl: 'വർത്തമാനകാലം (അ-ത-യ-ന) & സംഭാഷണം',
        cefr: 'A2',
        focusAr: 'أَفْعَلُ • تَفْعَلُ • يَفْعَلُ • نَفْعَلُ',
      );
    }
    if (d <= 70) {
      return ArabicDayTheme(
        day: d,
        titleEn: 'Gulf Workplace, Travel & Fluency',
        titleMl: 'ഗൾഫ് ജോലിസ്ഥലം, യാത്ര & ഒഴുക്കൻ സംസാരം',
        cefr: 'B1',
        focusAr: 'التَّوَاصُلُ الْيَوْمِيُّ وَالْعَمَلُ',
      );
    }
    return ArabicDayTheme(
      day: d,
      titleEn: 'Arabic Mastery & Secret Fluency',
      titleMl: 'അറബിക് മാസ്റ്ററി & പ്രൊഫഷണൽ സംഭാഷണം',
      cefr: 'B2',
      focusAr: 'إِتْقَانُ اللُّغَةِ الْعَرَبِيَّةِ',
    );
  }

  static List<ArabicVocabItem> getVocabForDay(int day) {
    if (_vocabBank.isEmpty) return const [];
    final start = ((day - 1) * 5) % _vocabBank.length;
    final out = <ArabicVocabItem>[];
    for (int i = 0; i < 6; i++) {
      out.add(_vocabBank[(start + i) % _vocabBank.length]);
    }
    return out;
  }

  static ArabicVerbRoot? getVerbForDay(int day) {
    if (coreVerbs.isEmpty) return null;
    return coreVerbs[(day - 1) % coreVerbs.length];
  }

  static List<ArabicSentenceRound> getSentenceRoundsForDay(int day) {
    if (_sentenceBank.isEmpty) return const [];
    final start = (day - 1) % _sentenceBank.length;
    return [
      _sentenceBank[start],
      _sentenceBank[(start + 1) % _sentenceBank.length],
      _sentenceBank[(start + 2) % _sentenceBank.length],
    ];
  }

  static List<ArabicSpokenLine> getSpokenLinesForDay(int day) {
    if (_spokenBank.isEmpty) return const [];
    final start = (day - 1) % _spokenBank.length;
    return [
      _spokenBank[start],
      _spokenBank[(start + 1) % _spokenBank.length],
      _spokenBank[(start + 2) % _spokenBank.length],
    ];
  }
}
