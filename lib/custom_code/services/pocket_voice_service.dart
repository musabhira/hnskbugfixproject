import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb, debugPrint;
import 'package:flutter_tts/flutter_tts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'pocket_learning_track_service.dart';
import 'arabic_tts_text.dart';

/// 🎙️ PocketVoiceService: Free Native Multi-Persona Voice Engine
///
/// Implemented according to User Audio Directives:
/// - 100% Free: Uses only on-device native TTS voices (zero paid cloud APIs).
/// - Settings switchable personas:
///   1. 'female' -> Smooth Female (Ava / Samantha / Allison / sfg)
///   2. 'cybercat' -> CyberCat Warm & Friendly (higher pitch 1.25, cheerful pace)
///   3. 'male' -> Clear Male (Daniel / Alex / en-us-x-sfg#male)
///   4. 'british' -> British Accent (en-GB / Oliver / Serena / George)
class PocketVoiceService {
  static final PocketVoiceService instance = PocketVoiceService._internal();
  PocketVoiceService._internal();

  static const String prefKeyVoicePersona = 'tutor_voice_persona';
  String _currentPersona = 'indian';

  String get currentPersona => _currentPersona;

  Future<String> getSelectedPersona() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      _currentPersona = prefs.getString(prefKeyVoicePersona) ?? 'indian';
    } catch (_) {}
    return _currentPersona;
  }

  Future<void> setPersona(String persona) async {
    _currentPersona = persona;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(prefKeyVoicePersona, persona);
    } catch (_) {}
  }

  /// Applies the optimal high-quality voice settings to any [FlutterTts] instance based on user preferences
  Future<void> configureOptimalFemaleVoice(FlutterTts tts) async {
    try {
      await getSelectedPersona();
      final isIos = !kIsWeb && Platform.isIOS;

      if (isIos) {
        try {
          await tts.setIosAudioCategory(
            IosTextToSpeechAudioCategory.playback,
            [
              IosTextToSpeechAudioCategoryOptions.defaultToSpeaker,
              IosTextToSpeechAudioCategoryOptions.allowBluetooth,
              IosTextToSpeechAudioCategoryOptions.mixWithOthers,
            ],
            IosTextToSpeechAudioMode.defaultMode,
          );
        } catch (_) {}
      }

      await tts.setVolume(1.0);

      // 🇩🇪 When German Master Track is active, switch TTS automatically to German (de-DE)
      if (PocketLearningTrackService.isGerman) {
        await tts.setLanguage('de-DE');
        await tts.setSpeechRate(isIos ? 0.47 : 0.44);
        final double pitch = _currentPersona == 'cybercat'
            ? 1.24
            : (_currentPersona == 'male' ? 0.95 : 1.08);
        await tts.setPitch(pitch);
        await _applyVoiceCandidates(
          tts,
          _currentPersona == 'male'
              ? ['markus', 'yannick', 'martin', 'de-de-x-nfh', 'de-de', 'de_de', 'german']
              : ['anna', 'helena', 'petra', 'katrin', 'de-de-x-deg', 'de-de', 'de_de', 'german'],
          localePrefix: 'de',
        );
        return;
      }

      // 🇸🇦 When Arabic Master Track is active, switch TTS automatically to Arabic (ar-SA)
      if (PocketLearningTrackService.isArabic) {
        await ArabicTtsText.prepare(tts); // iOS session + best installed ar-* voice
        await tts.setSpeechRate(isIos ? 0.45 : 0.42);
        final double pitch = _currentPersona == 'cybercat'
            ? 1.18
            : (_currentPersona == 'male' ? 0.96 : 1.05);
        await tts.setPitch(pitch);
        await _applyVoiceCandidates(
          tts,
          _currentPersona == 'male'
              ? ['maged', 'tarik', 'ar-sa', 'ar_sa', 'arabic']
              : ['laila', 'mariam', 'ar-sa', 'ar_sa', 'arabic'],
          localePrefix: 'ar',
        );
        return;
      }

      // 🇮🇳 When Hindi 21-Day Track is active, switch TTS automatically to Hindi (hi-IN)
      if (PocketLearningTrackService.isHindi) {
        await tts.setLanguage('hi-IN');
        await tts.setSpeechRate(isIos ? 0.45 : 0.42);
        final double pitch = _currentPersona == 'cybercat'
            ? 1.18
            : (_currentPersona == 'male' ? 0.96 : 1.05);
        await tts.setPitch(pitch);
        await _applyVoiceCandidates(
          tts,
          _currentPersona == 'male'
              ? ['hemant', 'prabhat', 'hi-in', 'hi_in', 'hindi']
              : ['lekha', 'kalpana', 'hi-in', 'hi_in', 'hindi'],
          localePrefix: 'hi',
        );
        return;
      }

      switch (_currentPersona) {
        case 'cybercat':
          await tts.setLanguage('en-US');
          await tts.setSpeechRate(isIos ? 0.50 : 0.48);
          await tts.setPitch(1.28); // Cheerful playful CyberCat tutor pitch
          await _applyVoiceCandidates(tts, ['ava', 'samantha', 'allison', 'karen', 'sfg', 'female']);
          break;

        case 'male':
          await tts.setLanguage('en-US');
          await tts.setSpeechRate(isIos ? 0.48 : 0.45);
          await tts.setPitch(0.95); // Deep, articulate male mentor pitch
          await _applyVoiceCandidates(tts, ['daniel', 'alex', 'oliver', 'en-us-x-sfg#male', 'male']);
          break;

        case 'british':
          await tts.setLanguage('en-GB');
          await tts.setSpeechRate(isIos ? 0.48 : 0.46);
          await tts.setPitch(1.08); // Polished British RP tutor
          await _applyVoiceCandidates(tts, ['oliver', 'serena', 'george', 'stephanie', 'en-gb']);
          break;

        case 'australian':
          await tts.setLanguage('en-AU');
          await tts.setSpeechRate(isIos ? 0.49 : 0.46);
          await tts.setPitch(1.06); // Friendly Australian accent
          await _applyVoiceCandidates(tts, ['katherine', 'catherine', 'lee', 'en-au-x-aud', 'en-au', 'australian']);
          break;

        case 'female':
          await tts.setLanguage('en-US');
          await tts.setSpeechRate(isIos ? 0.49 : 0.46);
          await tts.setPitch(1.12); // Smooth, pleasant female pitch
          await _applyVoiceCandidates(tts, [
            'ava',
            'samantha',
            'allison',
            'susan',
            'karen',
            'victoria',
            'sfg',
            'tpf',
            'iob',
            'female'
          ]);
          break;

        case 'indian':
        default:
          await tts.setLanguage('en-IN');
          await tts.setSpeechRate(isIos ? 0.49 : 0.46);
          await tts.setPitch(1.08); // Clear, familiar Indian English
          await _applyVoiceCandidates(tts, [
            'en-in',
            'en_in',
            'rishi',
            'veena',
            'neerja',
            'prabhat',
            'cfl#female',
            'enc#female',
            'indian'
          ]);
          break;
      }
    } catch (e) {
      debugPrint('⚠️ Error configuring voice persona: $e');
    }
  }

  Future<void> _applyVoiceCandidates(
    FlutterTts tts,
    List<String> candidateNames, {
    String localePrefix = 'en',
  }) async {
    try {
      final rawVoices = await tts.getVoices;
      if (rawVoices is! List || rawVoices.isEmpty) return;

      Map? selectedVoice;
      for (final candidate in candidateNames) {
        for (final v in rawVoices) {
          if (v is Map) {
            final name = (v['name'] ?? '').toString().toLowerCase();
            final locale = (v['locale'] ?? '').toString().toLowerCase();
            if (locale.startsWith(localePrefix) &&
                (name.contains(candidate) || locale.contains(candidate))) {
              selectedVoice = v;
              break;
            }
          }
        }
        if (selectedVoice != null) break;
      }

      if (selectedVoice != null) {
        final voiceMap = {
          "name": selectedVoice['name'].toString(),
          "locale": selectedVoice['locale'].toString(),
        };
        await tts.setVoice(voiceMap);
        debugPrint('🎙️ Applied Tutor Voice Persona [$_currentPersona]: ${voiceMap["name"]}');
      }
    } catch (e) {
      debugPrint('⚠️ Voice candidate selection error: $e');
    }
  }

  FlutterTts? _previewTts;
  bool _isPlayingPreview = false;
  bool get isPlayingPreview => _isPlayingPreview;

  /// Immediately stops any currently active voice preview
  Future<void> stopPreview() async {
    try {
      if (_previewTts != null) {
        await _previewTts!.stop();
      }
      _isPlayingPreview = false;
    } catch (_) {}
  }

  /// Previews the selected persona voice immediately with strict single-instance lifecycle
  Future<void> previewPersona(String persona) async {
    try {
      await stopPreview();
      await setPersona(persona);

      _previewTts ??= FlutterTts();
      _previewTts!.setStartHandler(() => _isPlayingPreview = true);
      _previewTts!.setCompletionHandler(() => _isPlayingPreview = false);
      _previewTts!.setCancelHandler(() => _isPlayingPreview = false);
      _previewTts!.setErrorHandler((_) => _isPlayingPreview = false);

      await configureOptimalFemaleVoice(_previewTts!);
      String previewLine;
      switch (persona) {
        case 'cybercat':
          previewLine = 'Hi! I am CyberCat! Let us learn English together!';
          break;
        case 'male':
          previewLine = 'Hello! I am your English tutor. Ready to practice speaking?';
          break;
        case 'british':
          previewLine = 'Good day! Let us practise your English pronunciation.';
          break;
        case 'australian':
          previewLine = 'G\'day mate! Ready to master everyday English with me?';
          break;
        case 'indian':
          previewLine = 'Namaste! Welcome to your daily English speaking practice.';
          break;
        case 'storyteller':
          previewLine = 'Welcome. Breathe deeply, relax, and let us speak together.';
          break;
        case 'coach':
          previewLine = 'Awesome energy! Let us crush today\'s speaking challenge!';
          break;
        case 'female':
        default:
          previewLine = 'Hello! Welcome to Pocket Mates. Let us learn English!';
          break;
      }
      await _previewTts!.speak(previewLine);
    } catch (e) {
      debugPrint('⚠️ Voice preview error: $e');
    }
  }
}

