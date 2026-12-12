import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';

/// Arabic speech helper.
///
/// ROOT CAUSE it fixes: Arabic lessons stored "Arabic + transliteration" strings
/// (e.g. `شكرا  •  shukran`) and the transliteration was read by an English voice,
/// giving "Shakran", "Keefa", "Kam"... Here ONLY real Arabic script (with Harakat) is
/// ever handed to the Arabic voice; Latin text, digits, `#`, `-`, `•`, `/.../` and
/// bracketed guides are dropped.
class ArabicTtsText {
  ArabicTtsText._();

  // Arabic, Arabic Supplement, Presentation Forms A/B (letters + Harakat).
  static final RegExp _arabicRun = RegExp(
      r'[\u0600-\u06FF\u0750-\u077F\uFB50-\uFDFF\uFE70-\uFEFF]+(?:[\s\u060C\u061B\u061F.!?]+[\u0600-\u06FF\u0750-\u077F\uFB50-\uFDFF\uFE70-\uFEFF]+)*');

  static bool hasArabic(String s) =>
      RegExp(r'[\u0600-\u06FF\u0750-\u077F\uFB50-\uFDFF\uFE70-\uFEFF]').hasMatch(s);

  /// Pure vocalized Arabic only (never transliteration / symbols / English).
  static String pure(String input) {
    // Remove bracketed guides first, e.g. "(Shukran)" or "[ana]".
    var s = input.replaceAll(RegExp(r'[\(\[\{][^\)\]\}]*[\)\]\}]'), ' ');
    final runs = _arabicRun.allMatches(s).map((m) => m.group(0)!.trim());
    return runs.join(' ، ').replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  static String? _lang;

  static Future<String> _resolveLanguage(FlutterTts tts) async {
    if (_lang != null) return _lang!;
    try {
      for (final l in const ['ar-SA', 'ar']) {
        final ok = await tts.isLanguageAvailable(l);
        if (ok == true || ok == 1) {
          _lang = l;
          return l;
        }
      }
    } catch (_) {}
    _lang = 'ar-SA';
    return _lang!;
  }

  /// Speaks only the Arabic script found in [text] with the Arabic voice.
  /// [spoken] (fully vocalized) wins over [text] when supplied.
  static Future<void> speak(
    FlutterTts tts,
    String text, {
    String? spoken,
    double rate = 0.40,
  }) async {
    final out = pure((spoken != null && spoken.trim().isNotEmpty) ? spoken : text);
    if (out.isEmpty) return;
    try {
      await tts.stop();
      await tts.setLanguage(await _resolveLanguage(tts));
      await tts.setSpeechRate(rate);
      await tts.setPitch(1.0);
      await tts.speak(out);
    } catch (e) {
      debugPrint('ArabicTtsText.speak error: $e');
    }
  }
}
