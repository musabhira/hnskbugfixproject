import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/widgets/arabic_90day/curriculum_data/arabic_90day_curriculum_data.dart';

/// 🌍 Unified Target Track Service (English Mastery vs German A1 Master Track)
/// Allows reusing the exact same UI, Open-World Mountain Climb, Games, and Avatar Voice Engine
/// while isolating progress keys and switching curriculum + TTS/STT locales cleanly.
class PocketLearningTrackService {
  PocketLearningTrackService._();

  static const String trackEnglish = 'english';
  static const String trackGerman = 'german';
  static const String trackPsc = 'psc';
  static const String trackArabic = 'arabic';
  static const int germanMaxDay = 90;
  static const int germanPhase1MaxDay = 90;

  static const String officialInstagramWebUrl =
      'https://www.instagram.com/poketmates.app/';
  static const String officialInstagramAppUrl =
      'instagram://user?username=poketmates.app';

  /// Opens the official @poketmates.app Instagram profile directly in the Instagram app
  /// on Android/iOS when installed, falling back to clean HTTPS in external browser.
  static Future<void> openOfficialInstagram() async {
    final appUri = Uri.parse(officialInstagramAppUrl);
    final webUri = Uri.parse(officialInstagramWebUrl);
    try {
      if (await canLaunchUrl(appUri)) {
        final launched =
            await launchUrl(appUri, mode: LaunchMode.externalApplication);
        if (launched) return;
      }
    } catch (_) {}
    try {
      await launchUrl(webUri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Error launching Instagram: $e');
    }
  }

  static final ValueNotifier<String> activeTrackNotifier =
      ValueNotifier<String>(trackEnglish);

  static String get currentTrack => activeTrackNotifier.value;
  static bool get isGerman => activeTrackNotifier.value == trackGerman;
  static bool get isPsc => activeTrackNotifier.value == trackPsc;
  static bool get isArabic => activeTrackNotifier.value == trackArabic;
  static bool get isEnglish => !isGerman && !isPsc && !isArabic;

  /// Compact 3-letter track badge for chat headers & rank bubbles
  static String get shortTrackTag => isGerman
      ? 'GER'
      : (isPsc ? 'PSC' : (isArabic ? 'ARB' : 'ENG'));

  static String get ttsLocale => isGerman
      ? 'de-DE'
      : (isPsc ? 'ml-IN' : (isArabic ? 'ar-SA' : 'en-US'));
  static String get sttLocale => isGerman
      ? 'de_DE'
      : (isPsc ? 'ml_IN' : (isArabic ? 'ar_SA' : 'en_US'));

  /// Isolated SharedPreferences key prefixes so German, PSC & Arabic progress never overwrite English progress
  static String get dayPrefPrefix => isGerman
      ? 'pocket_de_day_'
      : (isPsc
          ? 'pocket_psc_day_'
          : (isArabic ? 'pocket_ar_day_' : 'pocket_day_'));
  static String dayStorageKey(String suffix) => '$dayPrefPrefix$suffix';
  static String get learningDatePrefix => isGerman
      ? 'learning_de_day_'
      : (isPsc
          ? 'learning_psc_day_'
          : (isArabic ? 'learning_ar_day_' : 'learning_day_'));
  static String get gateBreachedPrefix => isGerman
      ? 'pocket_de_gate_'
      : (isPsc
          ? 'pocket_psc_gate_'
          : (isArabic ? 'pocket_ar_gate_' : 'pocket_gate_'));
  static String get stagePrefPrefix => isGerman
      ? 'pocket_learning_de_stage_'
      : (isPsc
          ? 'pocket_learning_psc_stage_'
          : (isArabic
              ? 'pocket_learning_ar_stage_'
              : 'pocket_learning_user_stage_'));
  static String get activeDayPrefPrefix => isGerman
      ? 'learning_de_day_'
      : (isPsc
          ? 'learning_psc_day_'
          : (isArabic ? 'learning_ar_day_' : 'learning_day_'));

  static String lastCompletedDayKey(String uid) => isGerman
      ? 'learning_de_last_completed_day_$uid'
      : (isPsc
          ? 'learning_psc_last_completed_day_$uid'
          : (isArabic
              ? 'learning_ar_last_completed_day_$uid'
              : 'learning_last_completed_day_$uid'));

  static String currentDayPref(String uid) => isGerman
      ? 'learning_de_current_day_$uid'
      : (isPsc
          ? 'learning_psc_current_day_$uid'
          : (isArabic
              ? 'learning_ar_current_day_$uid'
              : 'learning_current_day_$uid'));

  static String scorePref(String uid) => isGerman
      ? 'learning_de_score_$uid'
      : (isPsc
          ? 'learning_psc_score_$uid'
          : (isArabic
              ? 'learning_ar_score_$uid'
              : 'learning_score_$uid'));

  static String streakPref(String uid) => isGerman
      ? 'learning_de_streak_$uid'
      : (isPsc
          ? 'learning_psc_streak_$uid'
          : (isArabic
              ? 'learning_ar_streak_$uid'
              : 'learning_streak_$uid'));

  static String completedDayPref(String uid, int day) =>
      '${dayPrefPrefix}${uid}_${day}_completed';

  static String get displayTitle => isGerman
      ? 'Deutsch 90-Tage-Kurs'
      : (isPsc
          ? 'Kerala PSC 90-Day Master'
          : (isArabic ? 'Arabic 90-Day Master' : 'English Mastery Track'));
  static String get displayPillTitle => isGerman
      ? 'DEUTSCH 90-DAY TRACK'
      : (isPsc
          ? 'PSC 90-DAY TRACK'
          : (isArabic ? 'ARABIC 90-DAY TRACK' : 'ENGLISH MASTERY TRACK'));

  static bool _initialized = false;

  static Future<String> init({bool force = false, String? userId}) async {
    if (_initialized && !force) return activeTrackNotifier.value;
    try {
      final prefs = await SharedPreferences.getInstance();
      String uid = userId ?? '';
      if (uid.isEmpty) {
        try {
          uid = SupaFlow.client.auth.currentUser?.id ?? '';
        } catch (_) {}
      }
      String? saved;
      if (uid.isNotEmpty) {
        saved = prefs.getString('pm_active_learning_track_$uid');
      }
      saved ??= prefs.getString('pm_active_learning_track');
      if (saved == trackGerman) {
        activeTrackNotifier.value = trackGerman;
      } else if (saved == trackPsc) {
        activeTrackNotifier.value = trackPsc;
      } else if (saved == trackArabic) {
        activeTrackNotifier.value = trackArabic;
        Arabic90DayCurriculumData.ensureLoaded();
      } else {
        activeTrackNotifier.value = trackEnglish;
      }
      _initialized = true;
    } catch (e) {
      debugPrint('PocketLearningTrackService init error: $e');
    }
    return activeTrackNotifier.value;
  }

  static Future<void> setTrack(String track, {String? userId}) async {
    final normalized = track == trackGerman
        ? trackGerman
        : (track == trackPsc
            ? trackPsc
            : (track == trackArabic ? trackArabic : trackEnglish));
    activeTrackNotifier.value = normalized;
    _initialized = true;
    if (normalized == trackArabic) {
      await Arabic90DayCurriculumData.ensureLoaded();
    }
    try {
      final prefs = await SharedPreferences.getInstance();
      String uid = userId ?? '';
      if (uid.isEmpty) {
        try {
          uid = SupaFlow.client.auth.currentUser?.id ?? '';
        } catch (_) {}
      }
      if (uid.isNotEmpty) {
        await prefs.setString('pm_active_learning_track_$uid', normalized);
      }
      await prefs.setString('pm_active_learning_track', normalized);
      await prefs.setString(
          'pm_target_language', normalized == trackGerman ? 'German' : 'English');
    } catch (e) {
      debugPrint('PocketLearningTrackService setTrack error: $e');
    }
  }
}
