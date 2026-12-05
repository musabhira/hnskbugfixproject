import 'dart:async';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';
import 'package:pocket_mates_app/services/push_notification_service.dart';

/// 🌐 Unified Global Language & Localization Service for Pocket Mates
/// Ensures chosen native language (Hindi, Tamil, Malayalam, Telugu, Kannada, English)
/// is synchronized across local storage, Supabase user profile, and all curriculum engines.
/// Guarantees that users selecting Hindi or Tamil NEVER see hardcoded Malayalam text!
class PocketLanguageService {
  static final ValueNotifier<String> activeLanguageNotifier =
      ValueNotifier<String>('Malayalam');

  static const String kPrefNativeLang = 'pm_native_language';
  static const String kPrefMissionLang = 'pocket_mission_pref_lang';
  static const String kPrefHasSelected = 'pocket_user_has_selected_lang';

  static bool _initialized = false;

  /// Initialize and load saved language globally
  static Future<String> init({bool force = false, String? userId}) async {
    if (_initialized && !force) return activeLanguageNotifier.value;
    try {
      final prefs = await SharedPreferences.getInstance();
      final currentUserId = userId ?? SupaFlow.client.auth.currentUser?.id;

      String? savedLang;
      // 1. Prioritize active user's specific saved language key
      if (currentUserId != null && currentUserId.isNotEmpty) {
        savedLang = prefs.getString('pm_native_language_$currentUserId');
      }
      // 2. Global saved keys
      savedLang ??= prefs.getString(kPrefNativeLang);
      savedLang ??= prefs.getString(kPrefMissionLang);
      savedLang ??= prefs.getString('preferred_language');
      savedLang ??= prefs.getString('selected_native_language');

      if (savedLang != null && savedLang.isNotEmpty) {
        activeLanguageNotifier.value = _normalizeLanguage(savedLang);
      } else {
        // Default language: Malayalam
        activeLanguageNotifier.value = 'Malayalam';
        // Persist default to user profile if logged in
        if (currentUserId != null && currentUserId.isNotEmpty) {
          unawaited(setNativeLanguage('Malayalam', userId: currentUserId));
        }
      }
      _initialized = true;
    } catch (e) {
      debugPrint('PocketLanguageService init error: $e');
    }
    return activeLanguageNotifier.value;
  }

  /// Sync language directly from fetched Supabase user profile
  static Future<void> syncWithUserProfile(Map<String, dynamic>? profile, {String? userId}) async {
    if (profile == null) return;
    final lang = profile['native_language']?.toString();
    if (lang != null && lang.trim().isNotEmpty) {
      await setNativeLanguage(lang, userId: userId);
    }
  }

  /// Universal Multi-Language Text Resolver
  /// Returns the text in the active user's chosen language.
  /// Guarantees that Hindi, Tamil, Telugu, Kannada, and English users NEVER see Malayalam fallback!
  static String localize({
    required String en,
    String? ml,
    String? hi,
    String? ta,
    String? te,
    String? kn,
    String? mr,
    String? bn,
    String? gu,
    String? pa,
    String? ur,
    String? ar,
    String? prs,
    String? ps,
  }) {
    if (isEnglish) return en;
    if (isHindi) return (hi != null && hi.isNotEmpty) ? hi : en;
    if (isTamil) return (ta != null && ta.isNotEmpty) ? ta : en;
    if (isTelugu) return (te != null && te.isNotEmpty) ? te : en;
    if (isKannada) return (kn != null && kn.isNotEmpty) ? kn : en;
    if (isMarathi) return (mr != null && mr.isNotEmpty) ? mr : en;
    if (isBengali) return (bn != null && bn.isNotEmpty) ? bn : en;
    if (isGujarati) return (gu != null && gu.isNotEmpty) ? gu : en;
    if (isPunjabi) return (pa != null && pa.isNotEmpty) ? pa : en;
    if (isUrdu) return (ur != null && ur.isNotEmpty) ? ur : en;
    if (isArabic) return (ar != null && ar.isNotEmpty) ? ar : en;
    if (isDari) return (prs != null && prs.isNotEmpty) ? prs : en;
    if (isPashto) return (ps != null && ps.isNotEmpty) ? ps : en;
    if (isMalayalam) return (ml != null && ml.isNotEmpty) ? ml : en;
    return en;
  }

  /// 🌐 Predefined System & Action Phrases across all 6 supported languages
  static const Map<String, Map<String, String>> _systemPhrases = {
    'lets_learn_abcd': {
      'en': '✅ YES, LET\'S LEARN ABCD!',
      'ml': 'പഠിക്കാം! 🔤',
      'ta': 'கற்கலாம்! 🔤',
      'hi': 'सीखते हैं! 🔤',
      'kn': 'ಕಲಿಯೋಣ! 🔤',
      'te': 'నేర్చుకుందాం! 🔤',
    },
    'lets_learn_german_alpha': {
      'en': '✅ YES, LET\'S LEARN GERMAN LETTERS!',
      'ml': 'അതെ, ജർമൻ അക്ഷരങ്ങൾ പഠിക്കാം! 🔤',
      'ta': 'ஆம், ஜெர்மன் எழுத்துக்களைக் கற்கலாம்! 🔤',
      'hi': 'हाँ, आइए जर्मन अक्षर सीखें! 🔤',
      'kn': 'ಹೌದು, ಜರ್ಮನ್ ಅಕ್ಷರಗಳನ್ನು ಕಲಿಯೋಣ! 🔤',
      'te': 'అవును, జర్మన్ అక్షరాలు నేర్చుకుందాం! 🔤',
    },
    'know_next_level': {
      'en': '⚡ I know ABCD (Next Level) ➔',
      'ml': 'അറിയാം (Next Level) ➔',
      'ta': 'எனக்குத் தெரியும் (அடுத்த நிலை) ➔',
      'hi': 'मुझे पता है (अगला लेवल) ➔',
      'kn': 'ಗೊತ್ತಿದೆ (ಮುಂದಿನ ಹಂತ) ➔',
      'te': 'తెలుసు (తదుపరి స్థాయి) ➔',
    },
    'know_next_level_german': {
      'en': '⚡ I know A–Z, ÄÖÜß (Next Step) ➔',
      'ml': 'എനിക്കറിയാം (അടുത്ത ഘട്ടം) ➔',
      'ta': 'எனக்குத் தெரியும் (அடுத்த நிலை) ➔',
      'hi': 'मुझे आता है (अगला स्तर) ➔',
      'kn': 'ನನಗೆ ಗೊತ್ತಿದೆ (ಮುಂದಿನ ಹಂತ) ➔',
      'te': 'నాకు తెలుసు (తదుపరి దశ) ➔',
    },
    'drive_to_level_2': {
      'en': 'Drive to Level 2 🚗',
      'ml': 'ലെവൽ 2-ലേക്ക് ഡ്രൈവ് ചെയ്യാം 🚗',
      'ta': 'நிலை 2-க்கு செல்வோம் 🚗',
      'hi': 'लेवल 2 पर ड्राइव करें 🚗',
      'kn': 'ಹಂತ 2 ಕ್ಕೆ ಹೋಗೋಣ 🚗',
      'te': 'లెవెల్ 2 కి వెళ్దాం 🚗',
    },
    'balloon_pop_learn': {
      'en': 'Pop Balloons & Learn! 💥',
      'ml': 'ബലൂൺ പൊട്ടിച്ചു പഠിക്കാം! 💥',
      'ta': 'பலூன்களை உடைத்து கற்கலாம்! 💥',
      'hi': 'गुब्बारे फोड़कर सीखें! 💥',
      'kn': 'ಬಲೂನ್ ಒಡೆದು ಕಲಿಯಿರಿ! 💥',
      'te': 'బెలూన్లు పగలగొట్టి నేర్చుకోండి! 💥',
    },
    'speak_to_learn': {
      'en': 'Speak & Learn! 🎙️',
      'ml': 'സംസാരിച്ചു പഠിക്കാം! 🎙️',
      'ta': 'பேசி கற்கலாம்! 🎙️',
      'hi': 'बोलकर सीखें! 🎙️',
      'kn': 'ಮಾತನಾಡಿ ಕಲಿಯಿರಿ! 🎙️',
      'te': 'మాట్లాడి నేర్చుకోండి! 🎙️',
    },
    'start_fullscreen_game': {
      'en': 'Start Full-Screen Game ➔',
      'ml': 'ഫുൾ-സ്ക്രീൻ ഗെയിം ആരംഭിക്കുക ➔',
      'ta': 'முழுத்திரை விளையாட்டைத் தொடங்கு ➔',
      'hi': 'फुल-स्क्रीन गेम शुरू करें ➔',
      'kn': 'ಪೂರ್ಣ-ಪರದೆ ಆಟ ಪ್ರಾರಂಭಿಸಿ ➔',
      'te': 'పూర్తి-స్క్రీన్ గేమ్ ప్రారంభించండి ➔',
    },
    'switch_to_speaking': {
      'en': 'Switch to Spoken Learning 🎙️',
      'ml': 'സംസാരിച്ചു പഠിക്കുന്നതിലേക്ക് മാറ്റുക 🎙️',
      'ta': 'பேசி கற்பதற்கு மாறவும் 🎙️',
      'hi': 'बोलकर सीखने पर स्विच करें 🎙️',
      'kn': 'ಮಾತನಾಡಿ ಕಲಿಯಲು ಬದಲಾಯಿಸಿ 🎙️',
      'te': 'మాట్లాడి నేర్చుకోవడానికి మారండి 🎙️',
    },
    'hunt_in_chat': {
      'en': 'Hunt in Chat! 💬',
      'ml': 'ചാറ്റിൽ വേട്ടയാടാം! 💬',
      'ta': 'அரட்டையில் வேட்டையாடலாம்! 💬',
      'hi': 'चैट में खोजें! 💬',
      'kn': 'ಚಾಟ್‌ನಲ್ಲಿ ಹುಡುಕಿ! 💬',
      'te': 'చాట్‌లో వేటాడండి! 💬',
    },
    'play_game_2d': {
      'en': 'Play 2D Game! 🕹️',
      'ml': 'ഗെയിം കളിക്കാം! 🕹️',
      'ta': 'விளையாட்டு விளையாடலாம்! 🕹️',
      'hi': 'गेम खेलें! 🕹️',
      'kn': 'ಆಟವಾಡಿ! 🕹️',
      'te': 'గేమ్ ఆడండి! 🕹️',
    },
    'proceed_to_gate': {
      'en': 'PROCEED TO FORTRESS GATE ➔',
      'ml': 'കോട്ട വാതിലിലേക്ക് കടക്കാം ➔',
      'ta': 'கோட்டை வாயிலுக்குச் செல்லவும் ➔',
      'hi': 'किला द्वार पर जाएं ➔',
      'kn': 'ಕೋಟೆ ಬಾಗಿಲಿಗೆ ಹೋಗಿ ➔',
      'te': 'కోట ద్వారానికి వెళ్ళండి ➔',
    },
    'launch_attack_now': {
      'en': 'LAUNCH ATTACK NOW ⚔️',
      'ml': 'ഇപ്പോൾ ആക്രമിക്കുക ⚔️',
      'ta': 'இப்போது தாக்குங்கள் ⚔️',
      'hi': 'अभी हमला करें ⚔️',
      'kn': 'ಈಗ ದಾಳಿ ಮಾಡಿ ⚔️',
      'te': 'ఇప్పుడే దాడి చేయండి ⚔️',
    },
    'gate_attack_title': {
      'en': 'GATE CITADEL ASSAULT ⚔️',
      'ml': 'കോട്ട ആക്രമണം ⚔️',
      'ta': 'கோட்டை தாக்குதல் ⚔️',
      'hi': 'किला आक्रमण ⚔️',
      'kn': 'ಕೋಟೆ ದಾಳಿ ⚔️',
      'te': 'కోట దాడి ⚔️',
    },
    'step_done': {
      'en': 'Step Completed! +30 PS 🪙',
      'ml': 'സ്റ്റെപ്പ് പൂർത്തിയായി! +30 PS 🪙',
      'ta': 'படி முடிந்தது! +30 PS 🪙',
      'hi': 'स्टेप पूरा हुआ! +30 PS 🪙',
      'kn': 'ಹಂತ ಪೂರ್ಣಗೊಂಡಿದೆ! +30 PS 🪙',
      'te': 'దశ పూర్తయింది! +30 PS 🪙',
    },
    'day_mastered': {
      'en': '🎉 Day Mastered! Fortress Gate Unlocked!',
      'ml': '🎉 ഈ ദിവസത്തെ പഠനം പൂർത്തിയായി! കോട്ട വാതിൽ തുറന്നു!',
      'ta': '🎉 நாள் பயிற்சி முடிந்தது! கோட்டை வாயில் திறக்கப்பட்டது!',
      'hi': '🎉 दिन का अभ्यास पूरा! किला द्वार अनलॉक हो गया!',
      'kn': '🎉 ದಿನದ ತರಬೇತಿ ಮುಗಿದಿದೆ! ಕೋಟೆ ಬಾಗಿಲು ಅನ್‌ಲಾಕ್ ಆಗಿದೆ!',
      'te': '🎉 రోజు శిక్షణ పూర్తయింది! కోట ద్వారం అన్‌లాక్ అయింది!',
    },
  };

  /// Returns localized phrase from predefined phrase dictionary
  static String getAppPhrase(String key, {String? fallback}) {
    final entry = _systemPhrases[key];
    if (entry == null) return fallback ?? key;
    final code = languageCode;
    return entry[code] ?? entry['en'] ?? fallback ?? key;
  }

  /// Get current active native language name (e.g. "Hindi", "Tamil", "Malayalam")
  static String get currentLanguage => activeLanguageNotifier.value;

  /// Convenience language check getters
  static bool get isHindi => activeLanguageNotifier.value.toLowerCase() == 'hindi';
  static bool get isTamil => activeLanguageNotifier.value.toLowerCase() == 'tamil';
  static bool get isMalayalam => activeLanguageNotifier.value.toLowerCase() == 'malayalam';
  static bool get isTelugu => activeLanguageNotifier.value.toLowerCase() == 'telugu';
  static bool get isKannada => activeLanguageNotifier.value.toLowerCase() == 'kannada';
  static bool get isMarathi => activeLanguageNotifier.value.toLowerCase() == 'marathi';
  static bool get isBengali => activeLanguageNotifier.value.toLowerCase() == 'bengali';
  static bool get isGujarati => activeLanguageNotifier.value.toLowerCase() == 'gujarati';
  static bool get isPunjabi => activeLanguageNotifier.value.toLowerCase() == 'punjabi';
  static bool get isUrdu => activeLanguageNotifier.value.toLowerCase() == 'urdu';
  static bool get isArabic => activeLanguageNotifier.value.toLowerCase() == 'arabic';
  static bool get isDari => activeLanguageNotifier.value.toLowerCase() == 'dari';
  static bool get isPashto => activeLanguageNotifier.value.toLowerCase() == 'pashto';
  static bool get isEnglish => activeLanguageNotifier.value.toLowerCase() == 'english';

  /// 🌐 Single Source of Truth for all Native Languages across Onboarding, Settings, Profile & Switcher
  static const List<Map<String, String>> supportedLanguageCatalog = [
    {
      'code': 'Malayalam',
      'native': 'മലയാളം',
      'flag': '🌴',
      'desc': 'മാതൃഭാഷയിലൂടെ ഇംഗ്ലീഷ് വേഗത്തിൽ പഠിക്കാം',
    },
    {
      'code': 'Hindi',
      'native': 'हिन्दी',
      'flag': '🪷',
      'desc': 'सरल हिन्दी में सम्पूर्ण व्याख्या और अभ्यास',
    },
    {
      'code': 'Tamil',
      'native': 'தமிழ்',
      'flag': '🦚',
      'desc': 'தமிழ் மூலமாக எளிய ஆங்கிலப் பயிற்சி',
    },
    {
      'code': 'Telugu',
      'native': 'తెలుగు',
      'flag': '🌺',
      'desc': 'తెలుగు ద్వారా స్పష్టమైన ఆంగ్ల సంభాషణ',
    },
    {
      'code': 'Kannada',
      'native': 'ಕನ್ನಡ',
      'flag': '🌸',
      'desc': 'ಕನ್ನಡದ ಮೂಲಕ ಸುಲಭ ಇಂಗ್ಲಿಷ್ ಕಲಿಕೆ',
    },
    {
      'code': 'Marathi',
      'native': 'मराठी',
      'flag': '🇮🇳',
      'desc': 'मराठीतून सोप्या पद्धतीने इंग्रजी शिका',
    },
    {
      'code': 'Bengali',
      'native': 'বাংলা',
      'flag': '🌊',
      'desc': 'সহজ বাংলায় ইংরেজি শেখার অনুশীলন',
    },
    {
      'code': 'Gujarati',
      'native': 'ગુજરાતી',
      'flag': '🇮🇳',
      'desc': 'ગુજરાતીમાં સરળ અંગ્રેજી સમજૂતી અને અભ્યાસ',
    },
    {
      'code': 'Punjabi',
      'native': 'ਪੰਜਾਬੀ',
      'flag': '🇮🇳',
      'desc': 'ਪੰਜਾਬੀ ਵਿੱਚ ਆਸਾਨ ਅੰਗਰੇਜ਼ੀ ਸਿੱਖੋ',
    },
    {
      'code': 'Urdu',
      'native': 'اردو',
      'flag': '🌙',
      'desc': 'آسان اردو میں انگریزی سیکھیں',
    },
    {
      'code': 'Arabic',
      'native': 'العربية',
      'flag': '🇸🇦',
      'desc': 'تعلّم الإنجليزية بسهولة باللغة العربية',
    },
    {
      'code': 'Dari',
      'native': 'دری',
      'flag': '🇦🇫',
      'desc': 'یادگیری آسان انگلیسی به زبان دری (افغانستان)',
    },
    {
      'code': 'Pashto',
      'native': 'پښتو',
      'flag': '🇦🇫',
      'desc': 'په پښتو ژبه کې اسانه انګلیسي زده کړه (افغانستان)',
    },
    {
      'code': 'English',
      'native': 'English',
      'flag': '🇬🇧',
      'desc': 'Full English explanations & practice',
    },
  ];

  static const List<String> supportedNativeLanguages = [
    'Malayalam',
    'Hindi',
    'Tamil',
    'Telugu',
    'Kannada',
    'Marathi',
    'Bengali',
    'Gujarati',
    'Punjabi',
    'Urdu',
    'Arabic',
    'Dari',
    'Pashto',
    'English',
  ];

  /// Standard 2-letter language code
  static String get languageCode {
    switch (activeLanguageNotifier.value.toLowerCase()) {
      case 'hindi':
      case 'hi':
        return 'hi';
      case 'tamil':
      case 'ta':
        return 'ta';
      case 'malayalam':
      case 'ml':
        return 'ml';
      case 'telugu':
      case 'te':
        return 'te';
      case 'kannada':
      case 'kn':
        return 'kn';
      case 'marathi':
      case 'mr':
        return 'mr';
      case 'bengali':
      case 'bn':
        return 'bn';
      case 'gujarati':
      case 'gu':
        return 'gu';
      case 'punjabi':
      case 'pa':
        return 'pa';
      case 'urdu':
      case 'ur':
        return 'ur';
      case 'arabic':
      case 'ar':
        return 'ar';
      case 'dari':
      case 'prs':
        return 'prs';
      case 'pashto':
      case 'ps':
        return 'ps';
      default:
        return 'en';
    }
  }

  /// Public normalize helper
  static String normalize(String lang) => _normalizeLanguage(lang);

  /// Automatically detect user's device system language / locale
  static String detectDeviceLanguage() {
    try {
      final locale = ui.PlatformDispatcher.instance.locale;
      final code = locale.languageCode.toLowerCase();
      if (code == 'ml') return 'Malayalam';
      if (code == 'ta') return 'Tamil';
      if (code == 'hi') return 'Hindi';
      if (code == 'te') return 'Telugu';
      if (code == 'kn') return 'Kannada';
      if (code == 'mr') return 'Marathi';
      if (code == 'bn') return 'Bengali';
      if (code == 'gu') return 'Gujarati';
      if (code == 'pa') return 'Punjabi';
      if (code == 'ur') return 'Urdu';
      if (code == 'ar') return 'Arabic';
      if (code == 'prs' || code == 'fa') return 'Dari';
      if (code == 'ps') return 'Pashto';
    } catch (_) {}
    // Default fallback: Malayalam as per user directive
    return 'Malayalam';
  }

  /// Update native language across all storage keys and Supabase profile
  static Future<void> setNativeLanguage(String language, {String? userId}) async {
    final normalized = _normalizeLanguage(language);
    activeLanguageNotifier.value = normalized;

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(kPrefNativeLang, normalized);
      await prefs.setString(kPrefMissionLang, normalized);
      await prefs.setString('preferred_language', normalized);
      await prefs.setString('selected_native_language', normalized);
      await prefs.setBool(kPrefHasSelected, true);

      final uid = userId ?? SupaFlow.client.auth.currentUser?.id;
      if (uid != null && uid.isNotEmpty) {
        await prefs.setString('pm_native_language_$uid', normalized);
        try {
          await SupaFlow.client.from('profile').update({
            'native_language': normalized,
            'updated_at': DateTime.now().toIso8601String(),
          }).or('user_id.eq.$uid,id.eq.$uid');
        } catch (_) {
          try {
            await SupaFlow.client.from('profile').upsert({
              'user_id': uid,
              'native_language': normalized,
              'updated_at': DateTime.now().toIso8601String(),
            }, onConflict: 'user_id');
          } catch (dbErr) {
            debugPrint('Error syncing language to profile: $dbErr');
          }
        }
      }
      final savedDay =
          prefs.getInt(PocketLearningTrackService.currentDayPref(uid ?? '')) ??
              1;
      PushNotificationService.scheduleMultiSlotDailyReminders(
        currentDay: savedDay,
        forceReschedule: true,
      );
    } catch (e) {
      debugPrint('Error saving language in PocketLanguageService: $e');
    }
  }

  static String _normalizeLanguage(String lang) {
    final l = lang.trim().toLowerCase();
    if (l.contains('hind') || l == 'hi') return 'Hindi';
    if (l.contains('tamil') || l == 'ta') return 'Tamil';
    if (l.contains('malay') || l == 'ml') return 'Malayalam';
    if (l.contains('telug') || l == 'te') return 'Telugu';
    if (l.contains('kannad') || l == 'kn') return 'Kannada';
    if (l.contains('marath') || l == 'mr') return 'Marathi';
    if (l.contains('bengal') || l == 'bn') return 'Bengali';
    if (l.contains('gujarat') || l == 'gu') return 'Gujarati';
    if (l.contains('punjab') || l == 'pa') return 'Punjabi';
    if (l.contains('urdu') || l == 'ur') return 'Urdu';
    if (l.contains('arab') || l == 'ar') return 'Arabic';
    if (l.contains('dari') || l == 'prs' || l.contains('دری')) return 'Dari';
    if (l.contains('pashto') || l.contains('pushto') || l == 'ps' || l.contains('پښتو')) {
      return 'Pashto';
    }
    return 'English';
  }

  static List<Map<String, dynamic>> getTargetPlacementQuestions(
    String langName, {
    bool isGerman = false,
  }) {
    if (!isGerman) return getPlacementQuestions(langName);
    final l = _normalizeLanguage(langName).toLowerCase();
    switch (l) {
      case 'malayalam':
        return [
          {
            'question': '"വെള്ളം" (Water) എന്നതിന് ജർമൻ വാക്ക് ഏതാണ്?',
            'options': ['Haus', 'Wasser', 'Buch', 'അറിയില്ല'],
            'correct': 1,
          },
          {
            'question': '"നന്ദി" എന്ന് ജർമനിൽ എങ്ങനെ പറയും?',
            'options': ['Bitte', 'Danke', 'Tschüss', 'അറിയില്ല'],
            'correct': 1,
          },
          {
            'question': 'ശരിയായ ജർമൻ വാക്യം ഏതാണ്?',
            'options': [
              'Ich lernen Deutsch heute.',
              'Ich lerne heute Deutsch.',
              'Lerne ich Deutsch kein.',
              'അറിയില്ല',
            ],
            'correct': 1,
          },
        ];
      case 'hindi':
        return [
          {
            'question': '"पानी" को जर्मन में क्या कहते हैं?',
            'options': ['Haus', 'Wasser', 'Buch', 'मुझे नहीं पता'],
            'correct': 1,
          },
          {
            'question': '"धन्यवाद" के लिए जर्मन शब्द कौन सा है?',
            'options': ['Bitte', 'Danke', 'Tschüss', 'मुझे नहीं पता'],
            'correct': 1,
          },
          {
            'question': 'कौन सा जर्मन वाक्य व्याकरण के अनुसार सही है?',
            'options': [
              'Ich lernen Deutsch heute.',
              'Ich lerne heute Deutsch.',
              'Lerne ich Deutsch kein.',
              'मुझे नहीं पता',
            ],
            'correct': 1,
          },
        ];
      case 'tamil':
        return [
          {
            'question': '"தண்ணீர்" என்பதற்கான ஜெர்மன் சொல் எது?',
            'options': ['Haus', 'Wasser', 'Buch', 'எனக்கு தெரியாது'],
            'correct': 1,
          },
          {
            'question': '"நன்றி" என்பதை ஜெர்மனில் எப்படி சொல்வீர்கள்?',
            'options': ['Bitte', 'Danke', 'Tschüss', 'எனக்கு தெரியாது'],
            'correct': 1,
          },
          {
            'question': 'சரியான ஜெர்மன் வாக்கியம் எது?',
            'options': [
              'Ich lernen Deutsch heute.',
              'Ich lerne heute Deutsch.',
              'Lerne ich Deutsch kein.',
              'எனக்கு தெரியாது',
            ],
            'correct': 1,
          },
        ];
      case 'kannada':
        return [
          {
            'question': '"ನೀರು" ಎಂಬುದಕ್ಕೆ ಜರ್ಮನ್ ಪದ ಯಾವುದು?',
            'options': ['Haus', 'Wasser', 'Buch', 'ನನಗೆ ಗೊತ್ತಿಲ್ಲ'],
            'correct': 1,
          },
          {
            'question': '"ಧನ್ಯವಾದ" ಎಂದು ಜರ್ಮನ್ ಭಾಷೆಯಲ್ಲಿ ಹೇಗೆ ಹೇಳುತ್ತಾರೆ?',
            'options': ['Bitte', 'Danke', 'Tschüss', 'ನನಗೆ ಗೊತ್ತಿಲ್ಲ'],
            'correct': 1,
          },
          {
            'question': 'ಯಾವ ಜರ್ಮನ್ ವಾಕ್ಯ ಸರಿ ಇದೆ?',
            'options': [
              'Ich lernen Deutsch heute.',
              'Ich lerne heute Deutsch.',
              'Lerne ich Deutsch kein.',
              'ನನಗೆ ಗೊತ್ತಿಲ್ಲ',
            ],
            'correct': 1,
          },
        ];
      case 'telugu':
        return [
          {
            'question': '"నీరు" కు జర్మన్ పదం ఏది?',
            'options': ['Haus', 'Wasser', 'Buch', 'నాకు తెలియదు'],
            'correct': 1,
          },
          {
            'question': '"ధన్యవాదాలు" అని జర్మన్‌లో ఎలా అంటారు?',
            'options': ['Bitte', 'Danke', 'Tschüss', 'నాకు తెలియదు'],
            'correct': 1,
          },
          {
            'question': 'సరైన జర్మన్ వాక్యం ఏది?',
            'options': [
              'Ich lernen Deutsch heute.',
              'Ich lerne heute Deutsch.',
              'Lerne ich Deutsch kein.',
              'నాకు తెలియదు',
            ],
            'correct': 1,
          },
        ];
      default:
        return [
          {
            'question': 'What is the German word for "Water"?',
            'options': ['Haus', 'Wasser', 'Buch', 'I do not know'],
            'correct': 1,
          },
          {
            'question': 'How do you say "Thank you" in German?',
            'options': ['Bitte', 'Danke', 'Tschüss', 'I do not know'],
            'correct': 1,
          },
          {
            'question': 'Which German sentence is grammatically correct?',
            'options': [
              'Ich lernen Deutsch heute.',
              'Ich lerne heute Deutsch.',
              'Lerne ich Deutsch kein.',
              'I do not know',
            ],
            'correct': 1,
          },
        ];
    }
  }

  /// Placement Quiz questions dynamically localized so Hindi/Tamil users never see Malayalam
  static List<Map<String, dynamic>> getPlacementQuestions(String langName) {
    final l = _normalizeLanguage(langName).toLowerCase();

    switch (l) {
      case 'hindi':
        return [
          {
            'question': 'What is the English word for "पानी" (Water)?',
            'options': [
              'Paper',
              'Water',
              'Sleep',
              'मुझे नहीं पता',
            ],
            'correct': 1,
          },
          {
            'question': 'How do you say "मुझे चाय चाहिए" (I want tea)?',
            'options': [
              'Me tea give',
              'I want tea',
              'Tea want I',
              'मुझे नहीं पता',
            ],
            'correct': 1,
          },
          {
            'question': 'Which sentence is grammatically correct?',
            'options': [
              'She go to the office every day.',
              'She goes to the office every day.',
              'She going to the office every day.',
              'मुझे नहीं पता',
            ],
            'correct': 1,
          },
        ];

      case 'tamil':
        return [
          {
            'question': 'What is the English word for "தண்ணீர்" (Water)?',
            'options': [
              'Paper',
              'Water',
              'Sleep',
              'எனக்கு தெரியாது',
            ],
            'correct': 1,
          },
          {
            'question': 'How do you say "எனக்கு தேநீர் வேண்டும்" (I want tea)?',
            'options': [
              'Me tea give',
              'I want tea',
              'Tea want I',
              'எனக்கு தெரியாது',
            ],
            'correct': 1,
          },
          {
            'question': 'Which sentence is grammatically correct?',
            'options': [
              'She go to the office every day.',
              'She goes to the office every day.',
              'She going to the office every day.',
              'எனக்கு தெரியாது',
            ],
            'correct': 1,
          },
        ];

      case 'telugu':
        return [
          {
            'question': 'What is the English word for "నీరు" (Water)?',
            'options': [
              'Paper',
              'Water',
              'Sleep',
              'నాకు తెలియదు',
            ],
            'correct': 1,
          },
          {
            'question': 'How do you say "నాకు టీ కావాలి" (I want tea)?',
            'options': [
              'Me tea give',
              'I want tea',
              'Tea want I',
              'నాకు తెలియదు',
            ],
            'correct': 1,
          },
          {
            'question': 'Which sentence is grammatically correct?',
            'options': [
              'She go to the office every day.',
              'She goes to the office every day.',
              'She going to the office every day.',
              'నాకు తెలియదు',
            ],
            'correct': 1,
          },
        ];

      case 'kannada':
        return [
          {
            'question': 'What is the English word for "ನೀರು" (Water)?',
            'options': [
              'Paper',
              'Water',
              'Sleep',
              'ನನಗೆ ಗೊತ್ತಿಲ್ಲ',
            ],
            'correct': 1,
          },
          {
            'question': 'How do you say "ನನಗೆ ಚಹಾ ಬೇಕು" (I want tea)?',
            'options': [
              'Me tea give',
              'I want tea',
              'Tea want I',
              'ನನಗೆ ಗೊತ್ತಿಲ್ಲ',
            ],
            'correct': 1,
          },
          {
            'question': 'Which sentence is grammatically correct?',
            'options': [
              'She go to the office every day.',
              'She goes to the office every day.',
              'She going to the office every day.',
              'ನನಗೆ ಗೊತ್ತಿಲ್ಲ',
            ],
            'correct': 1,
          },
        ];

      case 'malayalam':
        return [
          {
            'question': 'What is the English word for "വെള്ളം" (Water)?',
            'options': [
              'Paper',
              'Water',
              'Sleep',
              'അറിയില്ല / I do not know',
            ],
            'correct': 1,
          },
          {
            'question': 'How do you say "എനിക്ക് ചായ വേണം" (I want tea)?',
            'options': [
              'Me tea give',
              'I want tea',
              'Tea want I',
              'അറിയില്ല / I do not know',
            ],
            'correct': 1,
          },
          {
            'question': 'Which sentence is grammatically correct?',
            'options': [
              'She go to the office every day.',
              'She goes to the office every day.',
              'She going to the office every day.',
              'അറിയില്ല / I do not know',
            ],
            'correct': 1,
          },
        ];

      default:
        return [
          {
            'question': 'What is the English word for "Water"?',
            'options': [
              'Paper',
              'Water',
              'Sleep',
              'I do not know',
            ],
            'correct': 1,
          },
          {
            'question': 'Choose the sentence meaning "I want tea":',
            'options': [
              'Me tea give',
              'I want tea',
              'Tea want I',
              'I do not know',
            ],
            'correct': 1,
          },
          {
            'question': 'Which sentence is grammatically correct?',
            'options': [
              'She go to the office every day.',
              'She goes to the office every day.',
              'She going to the office every day.',
              'I do not know',
            ],
            'correct': 1,
          },
        ];
    }
  }

  static List<Map<String, String>> getTargetLevels(
    String langName, {
    bool isGerman = false,
  }) {
    if (!isGerman) return getEnglishLevels(langName);
    final l = _normalizeLanguage(langName).toLowerCase();
    switch (l) {
      case 'malayalam':
        return [
          {
            'title': 'Level 0: Zero Foundation (ജർമൻ A–Z & Ä, Ö, Ü, ß തുടക്കം)',
            'subtitle': 'പൂർണ്ണമായും തുടക്കം — ജർമൻ അക്ഷരങ്ങളും ഉച്ചാരണവും കേട്ട് പഠിക്കാം',
            'emoji': '🌱',
          },
          {
            'title': 'Level 1: A1–A2 Core (ദൈനംദിന ജർമൻ സംഭാഷണം)',
            'subtitle': 'വാക്കുകളും der/die/das നിയമങ്ങളും വാക്യ നിർമ്മാണവും പഠിക്കാം',
            'emoji': '🗣️',
          },
          {
            'title': 'Level 2: B1–B2 Fluency (കരിയറും പ്രൊഫഷണൽ ജർമനും)',
            'subtitle': 'ജോലി, പഠനം, അഭിമുഖങ്ങൾക്കായുള്ള ജർമൻ പ്രാവീണ്യം',
            'emoji': '🚀',
          },
        ];
      case 'hindi':
        return [
          {
            'title': 'Level 0: Zero Foundation (जर्मन A–Z और Ä, Ö, Ü, ß शुरुआत)',
            'subtitle': 'बिल्कुल शुरुआत — जर्मन अक्षर, ध्वनि और उच्चारण से सीखें',
            'emoji': '🌱',
          },
          {
            'title': 'Level 1: A1–A2 Core (रोज़मर्रा की जर्मन बातचीत)',
            'subtitle': 'शब्द, der/die/das नियम और आत्मविश्वास से जर्मन बोलना सीखें',
            'emoji': '🗣️',
          },
          {
            'title': 'Level 2: B1–B2 Fluency (करियर और उच्च प्रवाह)',
            'subtitle': 'जर्मनी में पढ़ाई, इंटरव्यू और ऑफिस के लिए सटीक जर्मन',
            'emoji': '🚀',
          },
        ];
      case 'tamil':
        return [
          {
            'title': 'Level 0: Zero Foundation (ஜெர்மன் A–Z & Ä, Ö, Ü, ß தொடக்கம்)',
            'subtitle': 'முழுமையான அடிப்படை — ஜெர்மன் எழுத்துக்கள் & ஒலிகள்',
            'emoji': '🌱',
          },
          {
            'title': 'Level 1: A1–A2 Core (தினசரி ஜெர்மன் உரையாடல்)',
            'subtitle': 'சொற்கள், der/die/das & வாக்கிய அமைப்புடன் பேசப் பழகுங்கள்',
            'emoji': '🗣️',
          },
          {
            'title': 'Level 2: B1–B2 Fluency (தொழில் & உயர்கல்வி ஜெர்மன்)',
            'subtitle': 'நேர்காணல் மற்றும் பணி இடத்திற்கான சரளமான ஜெர்மன்',
            'emoji': '🚀',
          },
        ];
      case 'kannada':
        return [
          {
            'title': 'Level 0: Zero Foundation (ಜರ್ಮನ್ A–Z & Ä, Ö, Ü, ß ಆರಂಭ)',
            'subtitle': 'ಸಂಪೂರ್ಣ ಆರಂಭ — ಜರ್ಮನ್ ಅಕ್ಷರಗಳು ಮತ್ತು ಧ್ವನಿಯಿಂದ ಕಲಿಯಿರಿ',
            'emoji': '🌱',
          },
          {
            'title': 'Level 1: A1–A2 Core (ದೈನಂದಿನ ಜರ್ಮನ್ ಸಂಭಾಷಣೆ)',
            'subtitle': 'ಪದಗಳು, der/die/das ಮತ್ತು ವಾಕ್ಯ ರಚನೆಯೊಂದಿಗೆ ಮಾತನಾಡಿ',
            'emoji': '🗣️',
          },
          {
            'title': 'Level 2: B1–B2 Fluency (ವೃತ್ತಿಪರ ಜರ್ಮನ್ ಪ್ರಾವೀಣ್ಯತೆ)',
            'subtitle': 'ಉದ್ಯೋಗ, ಅಧ್ಯಯನ ಮತ್ತು ಸಂದರ್ಶನಕ್ಕಾಗಿ ಸ್ಪಷ್ಟ ಜರ್ಮನ್',
            'emoji': '🚀',
          },
        ];
      case 'telugu':
        return [
          {
            'title': 'Level 0: Zero Foundation (జర్మన్ A–Z & Ä, Ö, Ü, ß ఆరంభం)',
            'subtitle': 'పూర్తి ఆరంభం — జర్మన్ అక్షరాలు మరియు శబ్దాలతో నేర్చుకోండి',
            'emoji': '🌱',
          },
          {
            'title': 'Level 1: A1–A2 Core (రోజువారీ జర్మన్ సంభాషణ)',
            'subtitle': 'పదాలు, der/die/das నియమాలు మరియు వాక్య నిర్మాణం నేర్చుకోండి',
            'emoji': '🗣️',
          },
          {
            'title': 'Level 2: B1–B2 Fluency (కెరీర్ & ప్రొఫెషనల్ జర్మన్)',
            'subtitle': 'ఉద్యోగం మరియు ఇంటర్వ్యూల కోసం స్పష్టమైన జర్మన్',
            'emoji': '🚀',
          },
        ];
      default:
        return [
          {
            'title': 'Level 0: Zero Foundation (German A–Z & Ä, Ö, Ü, ß)',
            'subtitle': 'Absolute zero — learn German letters, umlauts, sounds & voice',
            'emoji': '🌱',
          },
          {
            'title': 'Level 1: A1–A2 Core (Everyday German Sentences)',
            'subtitle': 'Master der/die/das articles, core vocab & speaking',
            'emoji': '🗣️',
          },
          {
            'title': 'Level 2: B1–B2 Fluency (Career & Interviews)',
            'subtitle': 'Fluent German expressions for work, study & relocation',
            'emoji': '🚀',
          },
        ];
    }
  }

  /// English Levels with native descriptions (3 Clean Master Tracks: Zero, Middle, Higher)
  static List<Map<String, String>> getEnglishLevels(String langName) {
    final l = _normalizeLanguage(langName).toLowerCase();

    switch (l) {
      case 'hindi':
        return [
          {
            'title': 'Level 0: Zero Foundation (ABC नहीं जानते)',
            'subtitle': 'बिल्कुल शुरुआत - बुनियादी अक्षर और आवाज़ से सीखें',
            'emoji': '🌱',
          },
          {
            'title': 'Level 1: Core Middle (साधारण बातचीत / मिडिल)',
            'subtitle': 'बुनियादी शब्द जानते हैं, आत्मविश्वास से वाक्य बनाना और बोलना सीखें',
            'emoji': '🗣️',
          },
          {
            'title': 'Level 2: Higher Fluency (प्रवाह और करियर / उच्च)',
            'subtitle': 'इंटरव्यू, ऑफिस और प्राकृतिक प्रवाह के साथ धाराप्रवाह अंग्रेज़ी',
            'emoji': '🚀',
          },
        ];

      case 'tamil':
        return [
          {
            'title': 'Level 0: Zero Foundation (ABC தெரியாது)',
            'subtitle': 'முற்றிலும் புதிது - அடிப்படை எழுத்துக்கள் மற்றும் ஒலிகள்',
            'emoji': '🌱',
          },
          {
            'title': 'Level 1: Core Middle (எளிய உரையாடல்கள் / மிடில்)',
            'subtitle': 'வார்த்தைகள் தெரியும், வாக்கியங்கள் அமைத்து சரளமாகப் பேசப் பழகுங்கள்',
            'emoji': '🗣️',
          },
          {
            'title': 'Level 2: Higher Fluency (முழு சரளம் & தொழில்முறை)',
            'subtitle': 'வேலை நேர்காணல் மற்றும் நம்பிக்கையான சரளமான ஆங்கிலம்',
            'emoji': '🚀',
          },
        ];

      case 'kannada':
        return [
          {
            'title': 'Level 0: Zero Foundation (ABC ಗೊತ್ತಿಲ್ಲ / ಆರಂಭ)',
            'subtitle': 'ಸಂಪೂರ್ಣ ಆರಂಭ - ಅಕ್ಷರಗಳು, ಶಬ್ದಗಳು ಮತ್ತು ಧ್ವನಿಯಿಂದ ಕಲಿಯಿರಿ',
            'emoji': '🌱',
          },
          {
            'title': 'Level 1: Core Middle (ಸಾಮಾನ್ಯ ಸಂಭಾಷಣೆ / ಮಿಡಲ್)',
            'subtitle': 'ಪದಗಳು ತಿಳಿದಿವೆ, ವಾಕ್ಯಗಳನ್ನು ನಿರ್ಮಿಸಿ ಆತ್ಮವಿಶ್ವಾಸದಿಂದ ಮಾತನಾಡಿ',
            'emoji': '🗣️',
          },
          {
            'title': 'Level 2: Higher Fluency (ಸರಾಗ ಮಾತುಕತೆ ಮತ್ತು ಉದ್ಯೋಗ / ಉನ್ನತ)',
            'subtitle': 'ಸಂದರ್ಶನ, ಕಚೇರಿ ಮತ್ತು ಸಹಜ ಸರಾಗ ಇಂಗ್ಲಿಷ್ ಮಾತುಕತೆ',
            'emoji': '🚀',
          },
        ];

      case 'malayalam':
        return [
          {
            'title': 'Level 0: Zero Foundation (ABC അറിയില്ല / തുടക്കം)',
            'subtitle': 'പൂർണ്ണമായും തുടക്കം - അക്ഷരങ്ങളും ശബ്ദങ്ങളും ഉച്ചാരണവും കേട്ട് പഠിക്കാം',
            'emoji': '🌱',
          },
          {
            'title': 'Level 1: Core Middle (സാധാരണ ഇംഗ്ലീഷ് & സംഭാഷണം / മിഡിൽ)',
            'subtitle': 'വാക്കുകൾ അറിയാം, വാക്യങ്ങൾ നിർമ്മിക്കാനും സംസാരിക്കാനും പഠിക്കാം',
            'emoji': '🗣️',
          },
          {
            'title': 'Level 2: Higher Fluency (കോൺഫിഡൻസും ഫ്ലുവെൻസിയും / ഡിഗ്രി & കരിയർ)',
            'subtitle': 'ഇന്റർവ്യൂ, ഓഫീസ്, പൊതു ഇടങ്ങളിൽ ഒഴുക്കോടെ സംസാരിക്കാനുള്ള ഇംഗ്ലീഷ്',
            'emoji': '🚀',
          },
        ];

      default:
        return [
          {
            'title': 'Level 0: Zero Foundation (Starting from scratch)',
            'subtitle': 'Absolute zero - learn from letters, sounds & voice',
            'emoji': '🌱',
          },
          {
            'title': 'Level 1: Core Middle (Everyday Sentences & Conversation)',
            'subtitle': 'Know some words, learn to build sentences and speak freely',
            'emoji': '🗣️',
          },
          {
            'title': 'Level 2: Higher Fluency (Confidence, Interviews & Career)',
            'subtitle': 'Natural fluency, professional expressions & confidence',
            'emoji': '🚀',
          },
        ];
    }
  }

  /// Multilingual Vocabulary translations dictionary
  static final Map<String, Map<String, String>> _wordTranslations = {
    'hello': {
      'hindi': 'नमस्ते / हैलो',
      'tamil': 'வணக்கம் / ஹலோ',
      'malayalam': 'നമസ്കാരം / ഹലോ',
      'telugu': 'నమస్కారం / హలో',
      'kannada': 'ನಮಸ್ಕಾರ / ಹಲೋ',
    },
    'apple': {
      'hindi': 'सेब',
      'tamil': 'ஆப்பிள் பழம்',
      'malayalam': 'ആപ്പിൾ പഴം',
      'telugu': 'యాపిల్ పండు',
      'kannada': 'ಸೇಬು ಹಣ್ಣು',
    },
    'book': {
      'hindi': 'किताब / पुस्तक',
      'tamil': 'புத்தகம்',
      'malayalam': 'പുസ്തകം',
      'telugu': 'పుస్తకం',
      'kannada': 'ಪುಸ್ತಕ',
    },
    'water': {
      'hindi': 'पानी',
      'tamil': 'தண்ணீர்',
      'malayalam': 'വെള്ളം',
      'telugu': 'నీరు',
      'kannada': 'ನೀರು',
    },
    'cat': {
      'hindi': 'बिल्ली',
      'tamil': 'பூனை',
      'malayalam': 'പൂച്ച',
      'telugu': 'పిల్లి',
      'kannada': 'ಬೆಕ್ಕು',
    },
    'door': {
      'hindi': 'दरवाज़ा',
      'tamil': 'கதவு',
      'malayalam': 'വാതിൽ',
      'telugu': 'తలుపు',
      'kannada': 'ಬಾಗಿಲು',
    },
    'tea': {
      'hindi': 'चाय',
      'tamil': 'தேநீர் / டீ',
      'malayalam': 'ചായ',
      'telugu': 'టీ',
      'kannada': 'ಚಹಾ',
    },
    'food': {
      'hindi': 'खाना / भोजन',
      'tamil': 'உணவு',
      'malayalam': 'ഭക്ഷണം / ചോറ്',
      'telugu': 'ఆహారం',
      'kannada': 'ಆಹಾರ',
    },
    'money': {
      'hindi': 'पैसा / धन',
      'tamil': 'பணம்',
      'malayalam': 'പണം / കാശ്',
      'telugu': 'డబ్బు',
      'kannada': 'ಹಣ',
    },
    'market': {
      'hindi': 'बाज़ार',
      'tamil': 'சந்தை',
      'malayalam': 'ചന്ത / അങ്ങാടി',
      'telugu': 'మార్కెట్',
      'kannada': 'ಮಾರುಕಟ್ಟೆ',
    },
    'good': {
      'hindi': 'अच्छा / बढ़िया',
      'tamil': 'நல்லது',
      'malayalam': 'നല്ലത്',
      'telugu': 'మంచిది',
      'kannada': 'ಒಳ್ಳೆಯದು',
    },
    'morning': {
      'hindi': 'सुबह / सवेरा',
      'tamil': 'காலை',
      'malayalam': 'പ്രഭാതം',
      'telugu': 'ఉదయం',
      'kannada': 'ಮುಂಜಾನೆ',
    },
    'house': {
      'hindi': 'घर / मकान',
      'tamil': 'வீடு',
      'malayalam': 'വീട്',
      'telugu': 'ఇల్లు',
      'kannada': 'ಮನೆ',
    },
    'friend': {
      'hindi': 'दोस्त / मित्र',
      'tamil': 'நண்பன் / தோழன்',
      'malayalam': 'സുഹൃത്ത് / ചങ്ങാതി',
      'telugu': 'స్నేహితుడు',
      'kannada': 'ಸ್ನೇಹಿತ',
    },
    'time': {
      'hindi': 'समय / वक़्त',
      'tamil': 'நேரம்',
      'malayalam': 'സമയം',
      'telugu': 'సమయం',
      'kannada': 'ಸಮಯ',
    },
    'work': {
      'hindi': 'काम / कार्य',
      'tamil': 'வேலை',
      'malayalam': 'ജോലി / പ്രവർത്തി',
      'telugu': 'పని',
      'kannada': 'ಕೆಲಸ',
    },
    'speak': {
      'hindi': 'बोलना',
      'tamil': 'பேசுதல்',
      'malayalam': 'സംസാരിക്കുക',
      'telugu': 'మాట్లాడటం',
      'kannada': 'ಮಾತನಾಡು',
    },
    'learn': {
      'hindi': 'सीखना',
      'tamil': 'கற்றல்',
      'malayalam': 'പഠിക്കുക',
      'telugu': 'నేర్చుకోవడం',
      'kannada': 'ಕಲಿಯಿರಿ',
    },
    'help': {
      'hindi': 'मदद / सहायता',
      'tamil': 'உதவி',
      'malayalam': 'സഹായം',
      'telugu': 'సహాయం',
      'kannada': 'ಸಹಾಯ',
    },
  };

  /// Get accurate native word translation for a given language
  static String getWordTranslation(String word, String langName) {
    final key = word.trim().toLowerCase();
    final lang = _normalizeLanguage(langName).toLowerCase();
    if (_wordTranslations.containsKey(key)) {
      final entry = _wordTranslations[key]!;
      if (entry.containsKey(lang) && entry[lang]!.isNotEmpty) {
        return entry[lang]!;
      }
    }
    return '';
  }

  static Map<String, String> getTargetLearnerTypeTranslations(
    String langName, {
    bool isGerman = false,
  }) {
    if (!isGerman) return getLearnerTypeTranslations(langName);
    final l = _normalizeLanguage(langName).toLowerCase();
    switch (l) {
      case 'malayalam':
        return {
          'title': 'ആരാണ് ജർമൻ പഠിക്കുന്നത്?\nഈ അക്കൗണ്ട് ആർക്കുവേണ്ടിയാണ്?',
          'subtitle': 'നിങ്ങളുടെ പ്രായത്തിനും ആവശ്യത്തിനും അനുയോജ്യമായ ജർമൻ ട്രാക്ക് തിരഞ്ഞെടുക്കുക:',
          'adultTitle': 'German Mastery (9+ Years)',
          'adultBadge': '9+ YEARS',
          'adultDesc': '90 ദിവസത്തെ ജർമൻ A1→B2 സ്പീക്കിംഗ്, അക്ഷരങ്ങൾ & പ്രാക്ടീസ്!',
          'kidsTitle': 'Kids (Up to 8) - Junior Explorer',
          'kidsBadge': 'UP TO 8 KIDS',
          'kidsDesc': '8 വയസ്സുവരെയുള്ള കുട്ടികൾക്കായി 2D ഗെയിമുകളും രസകരമായ കളികളും!',
        };
      case 'hindi':
        return {
          'title': 'कौन जर्मन सीख रहा है?\nयह खाता किसके लिए है?',
          'subtitle': 'अपनी उम्र और लक्ष्य के अनुसार जर्मन ट्रैक चुनें:',
          'adultTitle': 'German Mastery (9+ Years)',
          'adultBadge': '9+ YEARS',
          'adultDesc': '90 दिनों की जर्मन A1→B2 बोलचाल, अक्षर और वास्तविक अभ्यास!',
          'kidsTitle': 'Kids (Up to 8) - Junior Explorer',
          'kidsBadge': 'UP TO 8 KIDS',
          'kidsDesc': '8 वर्ष तक के बच्चों के लिए मज़ेदार 2D गेम्स और कार्टून अभ्यास!',
        };
      case 'tamil':
        return {
          'title': 'யார் ஜெர்மன் கற்கிறார்கள்?\nஇந்த கணக்கு யாருக்காக?',
          'subtitle': 'உங்கள் வயது மற்றும் தேவைக்கு ஏற்ப ஜெர்மன் வழியைத் தேர்ந்தெடுக்கவும்:',
          'adultTitle': 'German Mastery (9+ Years)',
          'adultBadge': '9+ YEARS',
          'adultDesc': '90 நாட்கள் ஜெர்மன் A1→B2 பேச்சு, எழுத்துக்கள் மற்றும் பயிற்சிகள்!',
          'kidsTitle': 'Kids (Up to 8) - Junior Explorer',
          'kidsBadge': 'UP TO 8 KIDS',
          'kidsDesc': '8 வயது வரையிலான குழந்தைகளுக்கான 2D விளையாட்டுகள்!',
        };
      case 'kannada':
        return {
          'title': 'ಯಾರು ಜರ್ಮನ್ ಕಲಿಯುತ್ತಿದ್ದಾರೆ?\nಈ ಖಾತೆ ಯಾರಿಗಾಗಿ?',
          'subtitle': 'ನಿಮ್ಮ ವಯಸ್ಸು ಮತ್ತು ಗುರಿಗೆ ತಕ್ಕಂತೆ ಜರ್ಮನ್ ಮಾರ್ಗವನ್ನು ಆರಿಸಿ:',
          'adultTitle': 'German Mastery (9+ Years)',
          'adultBadge': '9+ YEARS',
          'adultDesc': '90 ದಿನಗಳ ಜರ್ಮನ್ A1→B2 ಮಾತುಕತೆ, ಅಕ್ಷರಗಳು ಮತ್ತು ಅಭ್ಯಾಸ!',
          'kidsTitle': 'Kids (Up to 8) - Junior Explorer',
          'kidsBadge': 'UP TO 8 KIDS',
          'kidsDesc': '8 ವರ್ಷದೊಳಗಿನ ಮಕ್ಕಳಿಗೆ 2D ಆಟಗಳು ಮತ್ತು ಕಲಿಕೆ!',
        };
      case 'telugu':
        return {
          'title': 'జర్మన్ ఎవరు నేర్చుకుంటున్నారు?\nఈ ఖాతా ఎవరి కోసం?',
          'subtitle': 'మీ వయస్సు మరియు లక్ష్యానికి అనుగుణంగా జర్మన్ ట్రాక్‌ను ఎంచుకోండి:',
          'adultTitle': 'German Mastery (9+ Years)',
          'adultBadge': '9+ YEARS',
          'adultDesc': '90 రోజుల జర్మన్ A1→B2 మాటలు, అక్షరాలు మరియు అభ్యాసం!',
          'kidsTitle': 'Kids (Up to 8) - Junior Explorer',
          'kidsBadge': 'UP TO 8 KIDS',
          'kidsDesc': '8 సంవత్సరాల లోపు పిల్లల కోసం 2D గేమ్‌లు!',
        };
      default:
        return {
          'title': 'Who is learning German?',
          'subtitle': 'Choose the personalized German learning track for your journey:',
          'adultTitle': 'German Mastery (9+ Years)',
          'adultBadge': '9+ YEARS',
          'adultDesc': 'For learners aged 9+: 90-day German A1→B2 speaking, letters & real practice!',
          'kidsTitle': 'Kids (Up to 8) - Junior Explorer',
          'kidsBadge': 'UP TO 8 KIDS',
          'kidsDesc': 'For kids up to 8: 2D cartoon games & fun animal adventures!',
        };
    }
  }

  /// 🎓 Dynamic Learner Type Choice translations (Adult vs Kids)
  static Map<String, String> getLearnerTypeTranslations(String langName) {
    final l = _normalizeLanguage(langName).toLowerCase();
    switch (l) {
      case 'hindi':
        return {
          'title': 'Who is learning English?\nयह खाता किसके लिए है?',
          'subtitle': 'अपनी उम्र और सीखने की ज़रूरत के अनुसार ट्रैक चुनें:',
          'adultTitle': 'English Mastery (Adults)',
          'adultBadge': '18+ ADULT',
          'adultDesc': '18+ वयस्कों के लिए 90 दिनों का स्पोकन इंग्लिश, करियर और वास्तविक बातचीत!',
          'studentTitle': 'Student English & Fluency',
          'studentBadge': '9–18 STUDENT',
          'studentDesc': '9 से 18 वर्ष के छात्रों के लिए स्कूल टास्क, व्याकरण और सिटाडेल फाइट्स!',
          'kidsTitle': 'Junior Explorer (Kids)',
          'kidsBadge': 'UP TO 8 KIDS',
          'kidsDesc': '8 वर्ष तक के बच्चों के लिए 2D गेम्स, फोनिक्स और मज़ेदार कार्टून एडवेंचर!',
        };
      case 'tamil':
        return {
          'title': 'Who is learning English?\nஇந்த கணக்கு யாருக்காக?',
          'subtitle': 'உங்கள் வயது மற்றும் தேவைக்கு ஏற்ப வழியைத் தேர்ந்தெடுக்கவும்:',
          'adultTitle': 'English Mastery (Adults)',
          'adultBadge': '18+ ADULT',
          'adultDesc': '18+ பெரியவர்களுக்கான 90 நாட்கள் ஸ்போக்கன் இங்கிலீஷ், வேலைவாய்ப்பு & பயிற்சி!',
          'studentTitle': 'Student English & Fluency',
          'studentBadge': '9–18 STUDENT',
          'studentDesc': '9 முதல் 18 வயது மாணவர்களுக்கான பள்ளி பணிகள், இலக்கணம் & பயிற்சிகள்!',
          'kidsTitle': 'Junior Explorer (Kids)',
          'kidsBadge': 'UP TO 8 KIDS',
          'kidsDesc': '8 வயது வரையிலான குழந்தைகளுக்கான 2D விளையாட்டுகள் & கார்ட்டூன் போனிக்ஸ்!',
        };
      case 'telugu':
        return {
          'title': 'Who is learning English?\nఈ ఖాతా ఎవరి కోసం?',
          'subtitle': 'మీ వయస్సు మరియు అభ్యాస అవసరాల ఆధారంగా ఎంచుకోండి:',
          'adultTitle': 'English Mastery (Adults)',
          'adultBadge': '18+ ADULT',
          'adultDesc': '18+ పెద్దల కోసం 90 రోజుల స్పోకెన్ ఇంగ్లీష్, కెరీర్ మరియు మాట్లాడే సాధన!',
          'studentTitle': 'Student English & Fluency',
          'studentBadge': '9–18 STUDENT',
          'studentDesc': '9 నుండి 18 సంవత్సరాల విద్యార్థుల కోసం పాఠశాల ఆంగ్లం మరియు సాధన!',
          'kidsTitle': 'Junior Explorer (Kids)',
          'kidsBadge': 'UP TO 8 KIDS',
          'kidsDesc': '8 సంవత్సరాల లోపు పిల్లల కోసం 2D గేమ్‌లు మరియు కార్టూన్ ఫోనిక్స్!',
        };
      case 'kannada':
        return {
          'title': 'Who is learning English?\nಈ ಖಾತೆ ಯಾರಿಗಾಗಿ?',
          'subtitle': 'ನಿಮ್ಮ ವಯಸ್ಸು ಮತ್ತು ಕಲಿಕೆಯ ಅಗತ್ಯಕ್ಕೆ ತಕ್ಕಂತೆ ಆಯ್ಕೆಮಾಡಿ:',
          'adultTitle': 'English Mastery (Adults)',
          'adultBadge': '18+ ADULT',
          'adultDesc': '18+ ವಯಸ್ಕರಿಗೆ 90 ದಿನಗಳ ಸ್ಪೋಕನ್ ಇಂಗ್ಲಿಷ್ ಮತ್ತು ವೃತ್ತಿಪರ ಅಭ್ಯಾಸ!',
          'studentTitle': 'Student English & Fluency',
          'studentBadge': '9–18 STUDENT',
          'studentDesc': '9 ರಿಂದ 18 ವರ್ಷದ ವಿದ್ಯಾರ್ಥಿಗಳಿಗೆ ಶಾಲಾ ಇಂಗ್ಲಿಷ್ ಮತ್ತು ಅಭ್ಯಾಸ!',
          'kidsTitle': 'Junior Explorer (Kids)',
          'kidsBadge': 'UP TO 8 KIDS',
          'kidsDesc': '8 ವರ್ಷದೊಳಗಿನ ಮಕ್ಕಳಿಗೆ 2D ಆಟಗಳು ಮತ್ತು ಕಾರ್ಟೂನ್ ಫೋನಿಕ್ಸ್!',
        };
      case 'arabic':
        return {
          'title': 'Who is learning English?\nلمن هذا الحساب؟',
          'subtitle': 'اختر المسار المناسب لعمرك وأهدافك:',
          'adultTitle': 'English Mastery (Adults)',
          'adultBadge': '18+ ADULT',
          'adultDesc': 'للبالغين 18+: 90 يومًا لتعلم التحدث بالإنجليزية والمهام المهنية!',
          'studentTitle': 'Student English & Fluency',
          'studentBadge': '9–18 STUDENT',
          'studentDesc': 'للطلاب من 9 إلى 18 سنة: مهام مدرسية، قواعد ومحادثات ممتعة!',
          'kidsTitle': 'Junior Explorer (Kids)',
          'kidsBadge': 'UP TO 8 KIDS',
          'kidsDesc': 'للأطفال حتى 8 سنوات: ألعاب كرتونية ثنائية الأبعاد وأصوات الحروف!',
        };
      case 'bengali':
        return {
          'title': 'Who is learning English?\nএই অ্যাকাউন্টটি কার জন্য?',
          'subtitle': 'আপনার বয়স এবং লক্ষ্য অনুসারে ট্র্যাক চয়ন করুন:',
          'adultTitle': 'English Mastery (Adults)',
          'adultBadge': '18+ ADULT',
          'adultDesc': '18+ প্রাপ্তবয়স্কদের জন্য 90 দিনের স্পোকেন ইংলিশ এবং বাস্তব অনুশীলন!',
          'studentTitle': 'Student English & Fluency',
          'studentBadge': '9–18 STUDENT',
          'studentDesc': '9 থেকে 18 বছর বয়সী শিক্ষার্থীদের জন্য স্কুল ইংরেজি এবং ব্যাকরণ!',
          'kidsTitle': 'Junior Explorer (Kids)',
          'kidsBadge': 'UP TO 8 KIDS',
          'kidsDesc': '8 বছর পর্যন্ত শিশুদের জন্য 2D গেম এবং কার্টুন ধ্বনিবিদ্যা!',
        };
      case 'malayalam':
        return {
          'title': 'Who is learning English?\nആർക്കുവേണ്ടിയാണ് ഈ അക്കൗണ്ട്?',
          'subtitle': 'നിങ്ങളുടെ പ്രായത്തിനും ആവശ്യത്തിനും അനുയോജ്യമായ ട്രാക്ക് തിരഞ്ഞെടുക്കുക:',
          'adultTitle': 'English Mastery (9+ Years)',
          'adultBadge': '9+ YEARS',
          'adultDesc': '9 വയസ്സും അതിൽ കൂടുതലുമുള്ള എല്ലാവർക്കുമായി 90 ദിവസത്തെ സ്പോക്കൺ ഇംഗ്ലീഷ്, പ്രാക്ടീസ് & ലൈവ് ചാറ്റുകൾ!',
          'kidsTitle': 'Kids (Up to 8) - Junior Explorer',
          'kidsBadge': 'UP TO 8 KIDS',
          'kidsDesc': '8 വയസ്സുവരെയുള്ള കുട്ടികൾക്കായി 2D ഗെയിമുകൾ, കാർട്ടൂൺ ഫോണിക്സ് & രസകരമായ കളികൾ!',
        };
      default:
        return {
          'title': 'Who is learning English?',
          'subtitle': 'Choose the personalized track suited for your learning journey:',
          'adultTitle': 'English Mastery (9+ Years)',
          'adultBadge': '9+ YEARS',
          'adultDesc': 'For learners aged 9 and above: 90 days spoken English, real speaking & interactive tasks!',
          'kidsTitle': 'Kids (Up to 8) - Junior Explorer',
          'kidsBadge': 'UP TO 8 KIDS',
          'kidsDesc': 'For kids up to 8: 2D cartoon games, phonics & fun animal adventures!',
        };
    }
  }

  /// 🔒 Parent Zone localized title
  static String getParentZoneTitle(String langName) {
    final l = _normalizeLanguage(langName).toLowerCase();
    switch (l) {
      case 'hindi':
        return 'Parent Zone / अभिभावक क्षेत्र';
      case 'tamil':
        return 'Parent Zone / பெற்றோர் மண்டலம்';
      case 'telugu':
        return 'Parent Zone / తల్లిదండ్రుల జోన్';
      case 'kannada':
        return 'Parent Zone / ಪೋಷಕರ ವಲಯ';
      case 'arabic':
        return 'Parent Zone / منطقة الوالدين';
      case 'bengali':
        return 'Parent Zone / অভিভাবক জোন';
      case 'malayalam':
        return 'Parent Zone / രക്ഷാകർത്താവ്';
      default:
        return 'Parent Zone / Parent Gate';
    }
  }

  /// 🧸 Kids Onboarding & Profile setup localized strings
  static Map<String, String> getKidsProfileTranslations(String langName) {
    final l = _normalizeLanguage(langName).toLowerCase();
    switch (l) {
      case 'hindi':
        return {
          'nameTitle': "What is your Kid's Name / Nickname? 🌟",
          'nameSub': 'एक प्यारा नाम चुनें जिसे साथी और रोबोट पुकारेंगे!',
          'nameHint': 'बच्चे का नाम लिखें (उदा: आरव, रिया)',
          'ageTitle': 'Pick Age Group & Standard 📚',
          'ageSub': 'हम उनकी कक्षा के अनुसार उपयुक्त खेल तैयार करेंगे!',
          'avatarTitle': 'Pick Your Mascot Buddy! 🦁',
          'avatarSub': '100-दिन के पहाड़ पर आपके साथ चढ़ने वाला साथी!',
        };
      case 'tamil':
        return {
          'nameTitle': "What is your Kid's Name / Nickname? 🌟",
          'nameSub': 'தோழர்கள் மற்றும் ரோபோக்கள் கூப்பிட ஒரு பெயர்!',
          'nameHint': 'குழந்தையின் பெயரை உள்ளிடவும்',
          'ageTitle': 'Pick Age Group & Standard 📚',
          'ageSub': 'அவர்களின் வகுப்புக்கு ஏற்ற விளையாட்டுகளை அமைப்போம்!',
          'avatarTitle': 'Pick Your Mascot Buddy! 🦁',
          'avatarSub': '100-நாள் மலையில் உங்களுடன் ஏறும் தோழன்!',
        };
      case 'telugu':
        return {
          'nameTitle': "What is your Kid's Name / Nickname? 🌟",
          'nameSub': 'స్నేహితులు మరియు రోబోట్లు పిలవడానికి ఒక ముద్దుపేరు!',
          'nameHint': 'పిల్లల పేరు నమోదు చేయండి',
          'ageTitle': 'Pick Age Group & Standard 📚',
          'ageSub': 'వారి తరగతికి తగిన సరదా ఆటలను సిద్ధం చేస్తాము!',
          'avatarTitle': 'Pick Your Mascot Buddy! 🦁',
          'avatarSub': '100-రోజుల కొండపై మీతో ప్రయాణించే సహచరుడు!',
        };
      case 'kannada':
        return {
          'nameTitle': "What is your Kid's Name / Nickname? 🌟",
          'nameSub': 'ಸ್ನೇಹಿತರು ಕರೆಯಲು ಒಂದು ಮುದ್ದಾದ ಹೆಸರು!',
          'nameHint': 'ಮಗುವಿನ ಹೆಸರನ್ನು ನಮೂದಿಸಿ',
          'ageTitle': 'Pick Age Group & Standard 📚',
          'ageSub': 'ಅವರ ತರಗತಿಗೆ ಸೂಕ್ತವಾದ ಆಟಗಳನ್ನು ಸಿದ್ಧಪಡಿಸುತ್ತೇವೆ!',
          'avatarTitle': 'Pick Your Mascot Buddy! 🦁',
          'avatarSub': '100-ದಿನಗಳ ಬೆಟ್ಟದಲ್ಲಿ ನಿಮ್ಮೊಂದಿಗೆ ಸಾಗುವ ಒಡನಾಡಿ!',
        };
      case 'arabic':
        return {
          'nameTitle': "What is your Kid's Name / Nickname? 🌟",
          'nameSub': 'اختر اسمًا لطيفًا سيناديه به الأصدقاء والروبوتات!',
          'nameHint': 'أدخل اسم الطفل',
          'ageTitle': 'Pick Age Group & Standard 📚',
          'ageSub': 'سنخصص ألعابًا تناسب مرحلته العمرية!',
          'avatarTitle': 'Pick Your Mascot Buddy! 🦁',
          'avatarSub': 'صديقك المفضل لتسلق جبل الـ 100 يوم!',
        };
      case 'bengali':
        return {
          'nameTitle': "What is your Kid's Name / Nickname? 🌟",
          'nameSub': 'বন্ধুরা ডাকার জন্য একটি সুন্দর ডাকনাম!',
          'nameHint': 'বাচ্চার নাম লিখুন',
          'ageTitle': 'Pick Age Group & Standard 📚',
          'ageSub': 'আমরা তাদের ক্লাসের উপযোগী গেম তৈরি করব!',
          'avatarTitle': 'Pick Your Mascot Buddy! 🦁',
          'avatarSub': '১০০ দিনের পাহাড়ি পথে আপনার সঙ্গী!',
        };
      case 'malayalam':
        return {
          'nameTitle': "What is your Kid's Name / Nickname? 🌟",
          'nameSub': 'കൂട്ടുകാരും റോബോട്ടുകളും വിളിക്കാൻ ഒരു പേര് തിരഞ്ഞെടുക്കൂ!',
          'nameHint': 'കുട്ടിയുടെ പേര് നൽകുക (ഉദാ: ലിയോ, രാഹുൽ)',
          'ageTitle': 'Pick Age Group & Standard 📚',
          'ageSub': 'അവരുടെ ക്ലാസിന് അനുയോജ്യമായ ഗെയിമുകൾ ഞങ്ങൾ ഒരുക്കും!',
          'avatarTitle': 'Pick Your Mascot Buddy! 🦁',
          'avatarSub': '100 ദിവസത്തെ മലകയറ്റത്തിൽ ഒപ്പം നിൽക്കുന്ന ചങ്ങാതി!',
        };
      default:
        return {
          'nameTitle': "What is your Kid's Name / Nickname? 🌟",
          'nameSub': 'Choose a friendly name your mates & robots will call you!',
          'nameHint': "Enter kid's nickname (e.g. Leo)",
          'ageTitle': 'Pick Age Group & Standard 📚',
          'ageSub': 'We will tailor curriculum games for their grade!',
          'avatarTitle': 'Pick Your Mascot Buddy! 🦁',
          'avatarSub': 'Your animated climbing partner for the 100-Day Summit!',
        };
    }
  }

  /// 📖 Vocabulary Meaning Resolver
  /// Translates common English words to Tamil, Hindi, or Malayalam dynamically.
  /// Guarantees that Tamil users NEVER see fallback Malayalam words like "വെള്ളം"!
  static String getVocabMeaning(dynamic itemOrWord, {String? defaultFallback}) {
    final lang = currentLanguage.toLowerCase();
    String wordKey = '';
    if (itemOrWord is Map) {
      wordKey = (itemOrWord['word'] ?? '').toString().trim().toLowerCase();
    } else if (itemOrWord != null) {
      wordKey = itemOrWord.toString().trim().toLowerCase();
    }
    wordKey = wordKey.replaceAll(RegExp(r'[^a-zA-Z]'), '');

    if (_vocabDict.containsKey(wordKey)) {
      final entry = _vocabDict[wordKey]!;
      if (lang == 'tamil' && entry.containsKey('ta')) return entry['ta']!;
      if (lang == 'hindi' && entry.containsKey('hi')) return entry['hi']!;
      if (lang == 'telugu' && entry.containsKey('te')) return entry['te']!;
      if (lang == 'kannada' && entry.containsKey('kn')) return entry['kn']!;
      if (lang == 'malayalam' && entry.containsKey('ml')) return entry['ml']!;
      if (lang == 'english') return wordKey;
    }

    if (_wordTranslations.containsKey(wordKey)) {
      final entry = _wordTranslations[wordKey]!;
      if (entry.containsKey(lang)) return entry[lang]!;
    }

    if (lang == 'malayalam') {
      if (itemOrWord is Map && itemOrWord['meaning'] != null) {
        return itemOrWord['meaning'].toString();
      }
      return defaultFallback ?? (wordKey.isNotEmpty ? wordKey : 'വാക്ക്');
    }

    if (lang == 'tamil') {
      if (itemOrWord is Map) {
        final tm = itemOrWord['tamilMeaning'] ??
            itemOrWord['meaning_ta'] ??
            itemOrWord['ta'] ??
            itemOrWord['meaningTa'];
        if (tm != null && tm.toString().trim().isNotEmpty) {
          return tm.toString().trim();
        }
      }
      if (defaultFallback != null &&
          defaultFallback.isNotEmpty &&
          !RegExp(r'[\u0D00-\u0D7F]').hasMatch(defaultFallback)) {
        return defaultFallback;
      }
      return wordKey.isNotEmpty ? wordKey : 'சொல்';
    }

    if (lang == 'hindi') {
      if (itemOrWord is Map) {
        final hm = itemOrWord['hindiMeaning'] ??
            itemOrWord['meaning_hi'] ??
            itemOrWord['hi'] ??
            itemOrWord['meaningHi'];
        if (hm != null && hm.toString().trim().isNotEmpty) {
          return hm.toString().trim();
        }
      }
      if (defaultFallback != null &&
          defaultFallback.isNotEmpty &&
          !RegExp(r'[\u0D00-\u0D7F]').hasMatch(defaultFallback)) {
        return defaultFallback;
      }
      return wordKey.isNotEmpty ? wordKey : 'शब्द';
    }

    if (lang == 'telugu') {
      if (itemOrWord is Map) {
        final tm = itemOrWord['teluguMeaning'] ??
            itemOrWord['meaning_te'] ??
            itemOrWord['te'] ??
            itemOrWord['meaningTe'];
        if (tm != null && tm.toString().trim().isNotEmpty) {
          return tm.toString().trim();
        }
      }
      if (defaultFallback != null &&
          defaultFallback.isNotEmpty &&
          !RegExp(r'[\u0D00-\u0D7F]').hasMatch(defaultFallback)) {
        return defaultFallback;
      }
      return wordKey.isNotEmpty ? wordKey : 'పదం';
    }

    if (lang == 'kannada') {
      if (itemOrWord is Map) {
        final km = itemOrWord['kannadaMeaning'] ??
            itemOrWord['meaning_kn'] ??
            itemOrWord['kn'] ??
            itemOrWord['meaningKn'];
        if (km != null && km.toString().trim().isNotEmpty) {
          return km.toString().trim();
        }
      }
      if (defaultFallback != null &&
          defaultFallback.isNotEmpty &&
          !RegExp(r'[\u0D00-\u0D7F]').hasMatch(defaultFallback)) {
        return defaultFallback;
      }
      return wordKey.isNotEmpty ? wordKey : 'ಪದ';
    }

    return wordKey.isNotEmpty ? wordKey : (defaultFallback ?? '');
  }

  static const Map<String, Map<String, String>> _vocabDict = {
    'water': {'ta': 'தண்ணீர்', 'hi': 'पानी', 'kn': 'ನೀರು', 'ml': 'വെള്ളം'},
    'food': {'ta': 'உணவு', 'hi': 'खाना', 'kn': 'ಆಹಾರ', 'ml': 'ഭക്ഷണം'},
    'book': {'ta': 'புத்தகம்', 'hi': 'किताब', 'kn': 'ಪುಸ್ತಕ', 'ml': 'പുസ്തകം'},
    'pen': {'ta': 'பேனா', 'hi': 'कलम', 'kn': 'ಲೇಖನಿ', 'ml': 'പേന'},
    'paper': {'ta': 'காகிதம்', 'hi': 'कागज़', 'kn': 'ಕಾಗದ', 'ml': 'കടലാസ്'},
    'bag': {'ta': 'பை', 'hi': 'बस्ता', 'kn': 'ಚೀಲ', 'ml': 'ബാഗ് / സഞ്ചി'},
    'chair': {'ta': 'நாற்காலி', 'hi': 'कुर्सी', 'kn': 'ಕುರ್ಚಿ', 'ml': 'കസേര'},
    'table': {'ta': 'மேசை', 'hi': 'मेज़', 'kn': 'ಮೇಜು', 'ml': 'മേശ'},
    'bed': {'ta': 'படுக்கை', 'hi': 'बिस्तर', 'kn': 'ಹಾಸಿಗೆ', 'ml': 'കിടക്ക'},
    'door': {'ta': 'கதவு', 'hi': 'दरवाज़ा', 'kn': 'ಬಾಗಿಲು', 'ml': 'വാതിൽ'},
    'window': {'ta': 'ஜன்னல்', 'hi': 'खिड़की', 'kn': 'ಕಿಟಕಿ', 'ml': 'ജനൽ'},
    'phone': {'ta': 'தொலைபேசி', 'hi': 'फ़ोन', 'kn': 'ದೂರವಾಣಿ', 'ml': 'ഫോൺ'},
    'key': {'ta': 'சாவி', 'hi': 'चाबी', 'kn': 'ಕೀಲಿ', 'ml': 'താക്കോൽ'},
    'clock': {'ta': 'கடிகாரம்', 'hi': 'घड़ी', 'kn': 'ಗಡಿಯಾರ', 'ml': 'ഘടികാരം'},
    'cup': {'ta': 'கோப்பை', 'hi': 'प्याला', 'kn': 'ಕಪ್', 'ml': 'കപ്പ്'},
    'plate': {'ta': 'தட்டு', 'hi': 'थाली', 'kn': 'ತಟ್ಟೆ', 'ml': 'തളിക / പ്ലേറ്റ്'},
    'spoon': {'ta': 'கரண்டி', 'hi': 'चम्मच', 'kn': 'ಚಮಚ', 'ml': 'സ്പൂൺ'},
    'glass': {'ta': 'டம்ளர்', 'hi': 'गिलास', 'kn': 'ಲೋಟ', 'ml': 'ഗ്ലാസ്'},
    'bottle': {'ta': 'பாட்டில்', 'hi': 'बोतल', 'kn': 'ಬಾಟಲಿ', 'ml': 'കുപ്പി'},
    'box': {'ta': 'பெட்டி', 'hi': 'डिब्बा', 'kn': 'ಪೆಟ್ಟಿಗೆ', 'ml': 'പെട്ടി'},
    'light': {'ta': 'வெளிச்சம்', 'hi': 'रोशनी', 'kn': 'ಬೆಳಕು', 'ml': 'വെളിച്ചം'},
    'fan': {'ta': 'மின்விசிறி', 'hi': 'पंखा', 'kn': 'ಪಂಖಾ', 'ml': 'ഫാൻ'},
    'mirror': {'ta': 'கண்ணாடி', 'hi': 'आईना', 'kn': 'ಕನ್ನಡಿ', 'ml': 'കണ്ണാടി'},
    'shoes': {'ta': 'காலணி', 'hi': 'जूते', 'kn': 'ಶೂಗಳು', 'ml': 'ഷൂസ്'},
    'shirt': {'ta': 'சட்டை', 'hi': 'कमीज़', 'kn': 'ಅಂಗಿ', 'ml': 'കുപ്പായം'},
    'pants': {'ta': 'கால்சட்டை', 'hi': 'पतलून', 'kn': 'ಪ್ಯಾಂಟ್', 'ml': 'പാന്റ്സ്'},
    'hat': {'ta': 'தொப்பி', 'hi': 'टोपी', 'kn': 'ಟೋಪಿ', 'ml': 'തൊപ്പി'},
    'watch': {'ta': 'கைக்கடிகாரம்', 'hi': 'घड़ी', 'kn': 'ಕೈಗಡಿಯಾರ', 'ml': 'വാച്ച്'},
    'ring': {'ta': 'மோதிரம்', 'hi': 'अंगूठी', 'kn': 'ಉಂಗುರ', 'ml': 'മോതിരം'},
    'car': {'ta': 'மகிழுந்து', 'hi': 'गाड़ी', 'kn': 'ಕಾರು', 'ml': 'കാർ'},
    'bus': {'ta': 'பேருந்து', 'hi': 'बस', 'kn': 'ಬಸ್ಸು', 'ml': 'ബസ്'},
    'train': {'ta': 'ரயில்', 'hi': 'रेलगाड़ी', 'kn': 'ರೈಲು', 'ml': 'തീവണ്ടി'},
    'road': {'ta': 'சாலை', 'hi': 'सड़क', 'kn': 'ರಸ್ತೆ', 'ml': 'വഴി / റോഡ്'},
    'bridge': {'ta': 'பாலம்', 'hi': 'पुल', 'kn': 'ಸೇತುವೆ', 'ml': 'പാലം'},
    'school': {'ta': 'பள்ளி', 'hi': 'स्कूल', 'kn': 'ಶಾಲೆ', 'ml': 'സ്കൂൾ'},
    'college': {'ta': 'கல்லூரி', 'hi': 'कॉलेज', 'kn': 'ಕಾಲೇಜು', 'ml': 'കോളേജ്'},
    'office': {'ta': 'அலுவலகம்', 'hi': 'कार्यालय', 'kn': 'ಕಚೇರಿ', 'ml': 'ഓഫീസ്'},
    'market': {'ta': 'சந்தை', 'hi': 'बाज़ार', 'kn': 'ಮಾರುಕಟ್ಟೆ', 'ml': 'മാർക്കറ്റ്'},
    'hospital': {'ta': 'மருத்துவமனை', 'hi': 'अस्पताल', 'kn': 'ಆಸ್ಪತ್ರೆ', 'ml': 'ആശുപത്രി'},
    'bank': {'ta': 'வங்கி', 'hi': 'बैंक', 'kn': 'ಬ್ಯಾಂಕ್', 'ml': 'ബാങ്ക്'},
    'park': {'ta': 'பூங்கா', 'hi': 'बगीचा', 'kn': 'ಉದ್ಯಾನ', 'ml': 'പാർക്ക്'},
    'tree': {'ta': 'மரம்', 'hi': 'पेड़', 'kn': 'ಮರ', 'ml': 'മരം'},
    'flower': {'ta': 'பூ', 'hi': 'फूल', 'kn': 'ಹೂವು', 'ml': 'പൂവ്'},
    'sun': {'ta': 'சூரியன்', 'hi': 'सूरज', 'kn': 'ಸೂರ್ಯ', 'ml': 'സൂര്യൻ'},
    'moon': {'ta': 'நிலவு', 'hi': 'चाँद', 'kn': 'ಚಂದ್ರ', 'ml': 'ചന്ദ്രൻ'},
    'star': {'ta': 'நட்சத்திரம்', 'hi': 'तारा', 'kn': 'ನಕ್ಷತ್ರ', 'ml': 'നക്ഷത്രം'},
    'sky': {'ta': 'வானம்', 'hi': 'आसमान', 'kn': 'ಆಕಾಶ', 'ml': 'ആകാശം'},
    'rain': {'ta': 'மழை', 'hi': 'बारिश', 'kn': 'ಮಳೆ', 'ml': 'മഴ'},
    'wind': {'ta': 'காற்று', 'hi': 'हवा', 'kn': 'ಗಾಳಿ', 'ml': 'കാറ്റ്'},
    'dog': {'ta': 'நாய்', 'hi': 'कुत्ता', 'kn': 'ನಾಯಿ', 'ml': 'നായ'},
    'cat': {'ta': 'பூனை', 'hi': 'बिल्ली', 'kn': 'ಬೆಕ್ಕು', 'ml': 'പൂച്ച'},
    'bird': {'ta': 'பறவை', 'hi': 'चिड़िया', 'kn': 'ಪಕ್ಷಿ', 'ml': 'പക്ഷി'},
    'fish': {'ta': 'மீன்', 'hi': 'मछली', 'kn': 'ಮೀನು', 'ml': 'മീൻ'},
    'cow': {'ta': 'பசு', 'hi': 'गाय', 'kn': 'ಹಸು', 'ml': 'പശു'},
    'milk': {'ta': 'பால்', 'hi': 'दूध', 'kn': 'ಹಾಲು', 'ml': 'പാൽ'},
    'tea': {'ta': 'தேநீர்', 'hi': 'चाय', 'kn': 'ಚಹಾ', 'ml': 'ചായ'},
    'coffee': {'ta': 'காபி', 'hi': 'कॉफ़ी', 'kn': 'ಕಾಫಿ', 'ml': 'കാപ്പി'},
    'bread': {'ta': 'ரொட்டி', 'hi': 'रोटी', 'kn': 'ಬ್ರೆಡ್', 'ml': 'ബ്രെഡ്'},
    'rice': {'ta': 'சாதம்', 'hi': 'चावल', 'kn': 'ಅನ್ನ', 'ml': 'അരി / ചോറ്'},
    'apple': {'ta': 'ஆப்பிள்', 'hi': 'सेब', 'kn': 'ಸೇಬು', 'ml': 'ആപ്പിൾ'},
    'mango': {'ta': 'மாம்பழம்', 'hi': 'आम', 'kn': 'ಮಾವಿನ ಹಣ್ಣು', 'ml': 'മാമ്പഴം'},
    'banana': {'ta': 'வாழைப்பழம்', 'hi': 'केला', 'kn': 'ಬಾಳೆಹಣ್ಣು', 'ml': 'വാഴപ്പഴം'},
    'orange': {'ta': 'ஆரஞ்சு', 'hi': 'संतरा', 'kn': 'ಕಿತ್ತಳೆ', 'ml': 'ഓറഞ്ച്'},
    'egg': {'ta': 'முட்டை', 'hi': 'अंडा', 'kn': 'ಮೊಟ್ಟೆ', 'ml': 'മുട്ട'},
    'salt': {'ta': 'உப்பு', 'hi': 'नमक', 'kn': 'ಉಪ್ಪು', 'ml': 'ഉപ്പ്'},
    'sugar': {'ta': 'சர்க்கரை', 'hi': 'चीनी', 'kn': 'ಸಕ್ಕರೆ', 'ml': 'പഞ്ചസാര'},
    'oil': {'ta': 'எண்ணெய்', 'hi': 'तेल', 'kn': 'ಎಣ್ಣೆ', 'ml': 'എണ്ണ'},
    'soap': {'ta': 'சோப்பு', 'hi': 'साबुन', 'kn': 'ಸೋಪು', 'ml': 'സോപ്പ്'},
    'towel': {'ta': 'துண்டு', 'hi': 'தौलिया', 'kn': 'ಟವಲ್', 'ml': 'തോർത്ത്'},
    'clean': {'ta': 'சுத்தம்', 'hi': 'साफ़', 'kn': 'ಸ್ವಚ್ಛ', 'ml': 'വൃത്തിയുള്ള'},
    'wash': {'ta': 'கழுவுதல்', 'hi': 'धोना', 'kn': 'ತೊಳೆಯಿರಿ', 'ml': 'കഴുകുക'},
    'sleep': {'ta': 'தூங்குதல்', 'hi': 'सोना', 'kn': 'ನಿದ್ರೆ', 'ml': 'ഉറങ്ങുക'},
    'wake': {'ta': 'எழுந்திருத்தல்', 'hi': 'जागना', 'kn': 'ಎಚ್ಚರಗೊಳ್ಳಿ', 'ml': 'ഉണരുക'},
    'eat': {'ta': 'சாப்பிடுதல்', 'hi': 'खाना', 'kn': 'ತಿನ್ನು', 'ml': 'കഴിക്കുക'},
    'drink': {'ta': 'குடித்தல்', 'hi': 'पीना', 'kn': 'ಕುಡಿಯಿರಿ', 'ml': 'കുടിക്കുക'},
    'read': {'ta': 'படித்தல்', 'hi': 'पढ़ना', 'kn': 'ಓದಿ', 'ml': 'വായിക്കുക'},
    'write': {'ta': 'எழுதுதல்', 'hi': 'लिखना', 'kn': 'ಬರೆಯಿರಿ', 'ml': 'ಎഴുതുക'},
    'speak': {'ta': 'பேசுதல்', 'hi': 'बोलना', 'kn': 'ಮಾತನಾಡಿ', 'ml': 'സംസാരിക്കുക'},
    'listen': {'ta': 'கேட்டல்', 'hi': 'सुनना', 'kn': 'ಕೇಳಿ', 'ml': 'കേൾക്കുക'},
    'walk': {'ta': 'நடத்தல்', 'hi': 'चलना', 'kn': 'ನಡೆಯಿರಿ', 'ml': 'നടക്കുക'},
    'run': {'ta': 'ஓடுதல்', 'hi': 'दौड़ना', 'kn': 'ಓಡಿ', 'ml': 'ഓടുക'},
    'sit': {'ta': 'உட்காருதல்', 'hi': 'बैठना', 'kn': 'ಕುಳಿತುಕೊಳ್ಳಿ', 'ml': 'ഇരിക്കുക'},
    'stand': {'ta': 'நிற்றல்', 'hi': 'खड़े होना', 'kn': 'ನಿಲ್ಲಿ', 'ml': 'നിൽക്കുക'},
    'play': {'ta': 'விளையாடுதல்', 'hi': 'खेलना', 'kn': 'ಆಟವಾಡಿ', 'ml': 'കളിക്കുക'},
    'learn': {'ta': 'கற்றுக்கொள்ளுதல்', 'hi': 'सीखना', 'kn': 'ಕಲಿಯಿರಿ', 'ml': 'പഠിക്കുക'},
    'work': {'ta': 'வேலை செய்தல்', 'hi': 'काम करना', 'kn': 'ಕೆಲಸ', 'ml': 'ജോലി ചെയ്യുക'},
    'help': {'ta': 'உதவுதல்', 'hi': 'मदद करना', 'kn': 'ಸಹಾಯ', 'ml': 'സഹായിക്കുക'},
    'happy': {'ta': 'மகிழ்ச்சி', 'hi': 'खुश', 'kn': 'ಸಂತೋಷ', 'ml': 'സന്തോഷം'},
    'sad': {'ta': 'சோகம்', 'hi': 'उदास', 'kn': 'ದುಃಖ', 'ml': 'വിഷമം'},
    'fast': {'ta': 'வேகமாக', 'hi': 'तेज़', 'kn': 'ವೇಗವಾಗಿ', 'ml': 'വേഗതയുള്ള'},
    'slow': {'ta': 'மெதுவாக', 'hi': 'धीमा', 'kn': 'ನಿಧಾನ', 'ml': 'പതുക്കെ'},
    'first': {'ta': 'முதலில்', 'hi': 'पहला', 'kn': 'ಮೊದಲು', 'ml': 'ആദ്യം'},
    'last': {'ta': 'கடைசி', 'hi': 'आखिरी', 'kn': 'ಕೊನೆಯ', 'ml': 'അവസാനം'},
    'today': {'ta': 'இன்று', 'hi': 'आज', 'kn': 'ಇಂದು', 'ml': 'ഇന്ന്'},
    'tomorrow': {'ta': 'நாளை', 'hi': 'कल', 'kn': 'ನಾಳೆ', 'ml': 'നാളെ'},
    'yesterday': {'ta': 'நேற்று', 'hi': 'कल (बीता)', 'kn': 'ನಿನ್ನೆ', 'ml': 'ഇന്നലെ'},
    'morning': {'ta': 'காலை', 'hi': 'सुबह', 'kn': 'ಬೆಳಿಗ್ಗೆ', 'ml': 'രാവിലെ'},
    'night': {'ta': 'இரவு', 'hi': 'रात', 'kn': 'ರಾತ್ರಿ', 'ml': 'രാത്രി'},
    'friend': {'ta': 'நண்பர்', 'hi': 'दोस्त', 'kn': 'ಸ್ನೇಹಿತ', 'ml': 'സുഹൃത്ത്'},
    'family': {'ta': 'குடும்பம்', 'hi': 'परिवार', 'kn': 'ಕುಟುಂಬ', 'ml': 'കുടുംബം'},
    'mother': {'ta': 'அம்மா', 'hi': 'माँ', 'kn': 'ಅಮ್ಮ', 'ml': 'അമ്മ'},
    'father': {'ta': 'அப்பா', 'hi': 'पिता', 'kn': 'ಅಪ್ಪ', 'ml': 'അച്ഛൻ'},
    'brother': {'ta': 'சகோதரன்', 'hi': 'भाई', 'kn': 'ಸಹೋದರ', 'ml': 'സഹോദരൻ'},
    'sister': {'ta': 'சகோதரி', 'hi': 'बहन', 'kn': 'ಸಹೋದರಿ', 'ml': 'സഹോദരി'},
    'doctor': {'ta': 'மருத்துவர்', 'hi': 'डॉक्टर', 'kn': 'ವೈದ್ಯ', 'ml': 'ഡോക്ടർ'},
    'teacher': {'ta': 'ஆசிரியர்', 'hi': 'शिक्षक', 'kn': 'ಶಿಕ್ಷಕ', 'ml': 'അധ്യാപകൻ'},
    'money': {'ta': 'பணம்', 'hi': 'पैसे', 'kn': 'ಹಣ', 'ml': 'പണം'},
    'house': {'ta': 'வீடு', 'hi': 'घर', 'kn': 'ಮನೆ', 'ml': 'വീട്'},
    'time': {'ta': 'நேரம்', 'hi': 'समय', 'kn': 'ಸಮಯ', 'ml': 'സമയം'},
    'day': {'ta': 'நாள்', 'hi': 'दिन', 'kn': 'ದಿನ', 'ml': 'ദിവസം'},
  };
}

