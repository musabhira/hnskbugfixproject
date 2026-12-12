import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pocket_mates_app/flutter_flow/nav/nav.dart';

/// Arabic speech helper (single place that talks to the Arabic voice).
///
/// 1. Only real Arabic script (with Harakat) is ever spoken: transliteration, Latin
///    text, `#`, `-`, `•` and bracketed guides are dropped ("shukran" is never fed to
///    an English voice again).
/// 2. iOS audio session is configured (shared instance + playback category with
///    mixWithOthers) so speech is not muted by the silent switch / fights other audio.
/// 3. The voice is looked up dynamically through `getVoices` (ar-SA > ar-AE > ar-001 >
///    any ar-*), instead of blindly calling `setLanguage('ar-SA')`.
/// 4. If the phone has NO Arabic voice, we say so once (subtle snackbar) instead of
///    failing silently.
class ArabicTtsText {
  ArabicTtsText._();

  // Arabic, Arabic Supplement, Presentation Forms A/B (letters + Harakat).
  static final RegExp _arabicRun = RegExp(
      r'[\u0600-\u06FF\u0750-\u077F\uFB50-\uFDFF\uFE70-\uFEFF]+(?:[\s\u060C\u061B\u061F.!?]+[\u0600-\u06FF\u0750-\u077F\uFB50-\uFDFF\uFE70-\uFEFF]+)*');

  static bool hasArabic(String s) =>
      RegExp(r'[\u0600-\u06FF\u0750-\u077F\uFB50-\uFDFF\uFE70-\uFEFF]')
          .hasMatch(s);

  /// Pure vocalized Arabic only (never transliteration / symbols / English).
  static String pure(String input) {
    // Remove bracketed guides first, e.g. "(Shukran)" or "[ana]".
    final s = input.replaceAll(RegExp(r'[\(\[\{][^\)\]\}]*[\)\]\}]'), ' ');
    final runs = _arabicRun.allMatches(s).map((m) => m.group(0)!.trim());
    return runs.join(' ، ').replaceAll(RegExp(r'\s+'), ' ').trim();
  }

  // ---------------------------------------------------------------------------
  // iOS audio session
  // ---------------------------------------------------------------------------

  static final Expando<bool> _iosReady = Expando<bool>('arabicTtsIosReady');

  static bool get _isIos =>
      !kIsWeb && defaultTargetPlatform == TargetPlatform.iOS;

  static Future<void> _ensureIosSession(FlutterTts tts) async {
    if (!_isIos || _iosReady[tts] == true) return;
    try {
      await tts.setSharedInstance(true);
      // `playback` plays even with the silent switch on; mixWithOthers avoids
      // killing/ducking other audio. (defaultToSpeaker/allowBluetooth are
      // playAndRecord-only options and are rejected with `playback`.)
      await tts.setIosAudioCategory(
        IosTextToSpeechAudioCategory.playback,
        [
          IosTextToSpeechAudioCategoryOptions.mixWithOthers,
          IosTextToSpeechAudioCategoryOptions.allowBluetoothA2DP,
        ],
        IosTextToSpeechAudioMode.spokenAudio,
      );
      _iosReady[tts] = true;
    } catch (e) {
      debugPrint('ArabicTtsText iOS session error: $e');
    }
  }

  // ---------------------------------------------------------------------------
  // Voice lookup
  // ---------------------------------------------------------------------------

  static Map<String, String>? _voice; // cached positive result
  static String? _langOnly; // cached language when only isLanguageAvailable works

  static String _norm(String locale) => locale.toLowerCase().replaceAll('_', '-');

  /// Picks the best Arabic voice: ar-SA, then ar-AE, ar-001, ar-EG, then any ar-*.
  static Future<Map<String, String>?> _findVoice(FlutterTts tts) async {
    try {
      final raw = await tts.getVoices;
      if (raw is! List) return null;
      final arabic = <Map<String, String>>[];
      for (final v in raw) {
        if (v is! Map) continue;
        final locale = (v['locale'] ?? '').toString();
        final name = (v['name'] ?? '').toString();
        if (!_norm(locale).startsWith('ar') || name.isEmpty) continue;
        // Android lists voices that are not downloaded yet; skip those.
        final features = (v['features'] ?? '').toString().toLowerCase();
        if (features.contains('notinstalled')) continue;
        arabic.add({'name': name, 'locale': locale});
      }
      if (arabic.isEmpty) return null;
      for (final pref in const ['ar-sa', 'ar-ae', 'ar-001', 'ar-eg']) {
        for (final v in arabic) {
          if (_norm(v['locale']!) == pref) return v;
        }
      }
      return arabic.first;
    } catch (e) {
      debugPrint('ArabicTtsText getVoices error: $e');
      return null;
    }
  }

  /// Configures [tts] for Arabic (iOS session + best available voice).
  /// Returns false when the device has no usable Arabic voice (user is told once).
  static Future<bool> prepare(FlutterTts tts) async {
    await _ensureIosSession(tts);

    _voice ??= await _findVoice(tts);
    if (_voice != null) {
      try {
        await tts.setLanguage(_voice!['locale']!);
        await tts.setVoice(_voice!);
        return true;
      } catch (e) {
        debugPrint('ArabicTtsText setVoice error: $e');
        _voice = null; // re-detect next time
      }
    }

    // No listed voice: some engines still accept a plain Arabic language code.
    if (_langOnly == null) {
      for (final l in const ['ar-SA', 'ar-AE', 'ar-001', 'ar']) {
        try {
          final ok = await tts.isLanguageAvailable(l);
          if (ok == true || ok == 1) {
            _langOnly = l;
            break;
          }
        } catch (_) {}
      }
    }
    if (_langOnly != null) {
      try {
        await tts.setLanguage(_langOnly!);
        return true;
      } catch (_) {
        _langOnly = null;
      }
    }

    await _notifyMissingVoiceOnce();
    return false;
  }

  // ---------------------------------------------------------------------------
  // One-time notice
  // ---------------------------------------------------------------------------

  static bool _noticeShownThisSession = false;
  static const String _noticePrefKey = 'pm_arabic_tts_missing_notice_v1';

  static Future<void> _notifyMissingVoiceOnce() async {
    if (_noticeShownThisSession) return;
    _noticeShownThisSession = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getBool(_noticePrefKey) == true) return;
      final ctx = appNavigatorKey.currentContext;
      if (ctx == null || !ctx.mounted) return;
      final messenger = ScaffoldMessenger.maybeOf(ctx);
      if (messenger == null) return;
      await prefs.setBool(_noticePrefKey, true);
      messenger
        ..hideCurrentSnackBar()
        ..showSnackBar(const SnackBar(
          duration: Duration(seconds: 5),
          behavior: SnackBarBehavior.floating,
          content: Text('Install Arabic voice in phone TTS settings for audio'),
        ));
    } catch (_) {}
  }

  // ---------------------------------------------------------------------------
  // Speak
  // ---------------------------------------------------------------------------

  /// Speaks only the Arabic script found in [text] with the Arabic voice.
  /// [spoken] (fully vocalized) wins over [text] when supplied.
  /// Returns false if nothing was spoken (no Arabic text or no Arabic voice).
  static Future<bool> speak(
    FlutterTts tts,
    String text, {
    String? spoken,
    double rate = 0.40,
  }) async {
    final out =
        pure((spoken != null && spoken.trim().isNotEmpty) ? spoken : text);
    if (out.isEmpty) return false;
    try {
      await tts.stop();
      if (!await prepare(tts)) return false;
      await tts.setSpeechRate(rate);
      await tts.setPitch(1.0);
      await tts.setVolume(1.0);
      await tts.speak(out);
      return true;
    } catch (e) {
      debugPrint('ArabicTtsText.speak error: $e');
      return false;
    }
  }
}
