import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/widgets/arabic_90day/curriculum_data/arabic_90day_curriculum_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/hindi_21day/curriculum_data/hindi_5000_dataset_service.dart';
import 'package:pocket_mates_app/services/push_notification_service.dart';

/// 🌍 Unified Target Track Service (English Mastery vs German A1 Master Track)
/// Allows reusing the exact same UI, Open-World Mountain Climb, Games, and Avatar Voice Engine
/// while isolating progress keys and switching curriculum + TTS/STT locales cleanly.
class PocketLearningTrackService {
  PocketLearningTrackService._();

  static const String trackEnglish = 'english';
  static const String trackGerman = 'german';
  static const String trackPsc = 'psc';
  static const String trackArabic = 'arabic';
  static const String trackHindi = 'hindi';
  static const int germanMaxDay = 90;
  static const int germanPhase1MaxDay = 90;
  static const int hindiMaxDay = 21;

  static const String officialInstagramWebUrl =
      'https://www.instagram.com/mus.ab.hira/';
  static const String officialInstagramAppUrl =
      'instagram://user?username=mus.ab.hira';

  /// Opens the official @poketmates Instagram profile directly in the Instagram app
  /// on Android/iOS when installed, falling back to clean HTTPS in external browser.
  static Future<void> openOfficialInstagram() async {
    final appUri = Uri.parse(officialInstagramAppUrl);
    final webUri = Uri.parse(officialInstagramWebUrl);
    try {
      final launchedApp =
          await launchUrl(appUri, mode: LaunchMode.externalApplication);
      if (launchedApp) return;
    } catch (_) {}
    try {
      final launchedNative = await launchUrl(
        webUri,
        mode: LaunchMode.externalNonBrowserApplication,
      );
      if (launchedNative) return;
    } catch (_) {}
    try {
      await launchUrl(webUri, mode: LaunchMode.externalApplication);
    } catch (e) {
      debugPrint('Error launching Instagram: $e');
    }
  }

  /// ⚔️ Global Pop-Art Language Mode Chooser used by Island Attack, Mock Attack & Live Fight
  static Future<String?> showAttackModeDialog(
    BuildContext context, {
    String title = 'CHOOSE ATTACK MODE',
    String subtitle = '',
    String? luxuryBuyLabel,
    int? luxuryBuyPricePs,
  }) {
    Widget buildBattleOption({
      required BuildContext dialogCtx,
      required String modeKey,
      required String emoji,
      required String label,
      required Color accent,
    }) {
      return GestureDetector(
        onTap: () {
          HapticFeedback.mediumImpact();
          Navigator.pop(dialogCtx, modeKey);
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(
            color: accent,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.black, width: 3),
            boxShadow: const [
              BoxShadow(color: Colors.black, offset: Offset(5, 5)),
            ],
          ),
          child: Center(
            child: Text(
              '${label.toUpperCase()} $emoji',
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                color: Colors.black,
                fontSize: 16.5,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.5,
              ),
            ),
          ),
        ),
      );
    }

    return showDialog<String>(
      context: context,
      barrierColor: Colors.black54,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: const Color(0xFF5E35B1),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.black, width: 3),
            boxShadow: const [
              BoxShadow(color: Colors.black, offset: Offset(8, 8)),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('⚔️', style: TextStyle(fontSize: 48)),
              Text(
                title,
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                ),
              ),
              if (subtitle.isNotEmpty) ...[
                const SizedBox(height: 6),
                Text(
                  subtitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13.5,
                    color: Color(0xFFFFF59D),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
              const SizedBox(height: 16),
              buildBattleOption(
                dialogCtx: ctx,
                modeKey: 'english',
                emoji: '🇬🇧',
                label: 'English Attack',
                accent: const Color(0xFF69F0AE),
              ),
              const SizedBox(height: 11),
              buildBattleOption(
                dialogCtx: ctx,
                modeKey: 'german',
                emoji: '🇩🇪',
                label: 'German Attack',
                accent: const Color(0xFFFFD600),
              ),
              const SizedBox(height: 11),
              buildBattleOption(
                dialogCtx: ctx,
                modeKey: 'psc',
                emoji: '📚',
                label: 'PSC Attack',
                accent: const Color(0xFF40C4FF),
              ),
              const SizedBox(height: 11),
              buildBattleOption(
                dialogCtx: ctx,
                modeKey: 'arabic',
                emoji: '🇸🇦',
                label: 'Arabic Attack',
                accent: const Color(0xFFFF80AB),
              ),
              const SizedBox(height: 11),
              buildBattleOption(
                dialogCtx: ctx,
                modeKey: 'hindi',
                emoji: '🇮🇳',
                label: 'Hindi Attack (21 Days)',
                accent: const Color(0xFFFF9100),
              ),
              if (luxuryBuyLabel != null && luxuryBuyPricePs != null) ...[
                const SizedBox(height: 11),
                buildBattleOption(
                  dialogCtx: ctx,
                  modeKey: 'buy_luxury',
                  emoji: '🪙',
                  label: 'BUY ($luxuryBuyPricePs PS)',
                  accent: const Color(0xFFF59E0B),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  static final ValueNotifier<String> activeTrackNotifier =
      ValueNotifier<String>(trackEnglish);

  static String get currentTrack => activeTrackNotifier.value;
  static bool get isGerman => activeTrackNotifier.value == trackGerman;
  static bool get isPsc => activeTrackNotifier.value == trackPsc;
  static bool get isArabic => activeTrackNotifier.value == trackArabic;
  static bool get isHindi => activeTrackNotifier.value == trackHindi;
  static bool get isEnglish => !isGerman && !isPsc && !isArabic && !isHindi;

  /// Compact 3-letter track badge for chat headers & rank bubbles
  static String get shortTrackTag => isGerman
      ? 'GER'
      : (isPsc ? 'PSC' : (isArabic ? 'ARB' : (isHindi ? 'HIN' : 'ENG')));

  static String get ttsLocale => isGerman
      ? 'de-DE'
      : (isPsc
          ? 'ml-IN'
          : (isArabic ? 'ar-SA' : (isHindi ? 'hi-IN' : 'en-US')));
  static String get sttLocale => isGerman
      ? 'de_DE'
      : (isPsc
          ? 'ml_IN'
          : (isArabic ? 'ar_SA' : (isHindi ? 'hi_IN' : 'en_US')));

  /// Isolated SharedPreferences key prefixes so German, PSC, Arabic & Hindi progress never overwrite English progress
  static String get dayPrefPrefix => isGerman
      ? 'pocket_de_day_'
      : (isPsc
          ? 'pocket_psc_day_'
          : (isArabic
              ? 'pocket_ar_day_'
              : (isHindi ? 'pocket_hi_day_' : 'pocket_day_')));
  static String dayStorageKey(String suffix) => '$dayPrefPrefix$suffix';
  static String get learningDatePrefix => isGerman
      ? 'learning_de_day_'
      : (isPsc
          ? 'learning_psc_day_'
          : (isArabic
              ? 'learning_ar_day_'
              : (isHindi ? 'learning_hi_day_' : 'learning_day_')));
  static String get gateBreachedPrefix => isGerman
      ? 'pocket_de_gate_'
      : (isPsc
          ? 'pocket_psc_gate_'
          : (isArabic
              ? 'pocket_ar_gate_'
              : (isHindi ? 'pocket_hi_gate_' : 'pocket_gate_')));
  static String get stagePrefPrefix => isGerman
      ? 'pocket_learning_de_stage_'
      : (isPsc
          ? 'pocket_learning_psc_stage_'
          : (isArabic
              ? 'pocket_learning_ar_stage_'
              : (isHindi
                  ? 'pocket_learning_hi_stage_'
                  : 'pocket_learning_user_stage_')));
  static String get activeDayPrefPrefix => isGerman
      ? 'learning_de_day_'
      : (isPsc
          ? 'learning_psc_day_'
          : (isArabic
              ? 'learning_ar_day_'
              : (isHindi ? 'learning_hi_day_' : 'learning_day_')));

  static String lastCompletedDayKey(String uid) => isGerman
      ? 'learning_de_last_completed_day_$uid'
      : (isPsc
          ? 'learning_psc_last_completed_day_$uid'
          : (isArabic
              ? 'learning_ar_last_completed_day_$uid'
              : (isHindi
                  ? 'learning_hi_last_completed_day_$uid'
                  : 'learning_last_completed_day_$uid')));

  static String currentDayPref(String uid) => isGerman
      ? 'learning_de_current_day_$uid'
      : (isPsc
          ? 'learning_psc_current_day_$uid'
          : (isArabic
              ? 'learning_ar_current_day_$uid'
              : (isHindi
                  ? 'learning_hi_current_day_$uid'
                  : 'learning_current_day_$uid')));

  static String scorePref(String uid) => isGerman
      ? 'learning_de_score_$uid'
      : (isPsc
          ? 'learning_psc_score_$uid'
          : (isArabic
              ? 'learning_ar_score_$uid'
              : (isHindi
                  ? 'learning_hi_score_$uid'
                  : 'learning_score_$uid')));

  static String streakPref(String uid) => isGerman
      ? 'learning_de_streak_$uid'
      : (isPsc
          ? 'learning_psc_streak_$uid'
          : (isArabic
              ? 'learning_ar_streak_$uid'
              : (isHindi
                  ? 'learning_hi_streak_$uid'
                  : 'learning_streak_$uid')));

  static String completedDayPref(String uid, int day) =>
      '${dayPrefPrefix}${uid}_${day}_completed';

  static String get displayTitle => isGerman
      ? 'Deutsch 90-Tage-Kurs'
      : (isPsc
          ? 'Kerala PSC 90-Day Master'
          : (isArabic
              ? 'Arabic 90-Day Master'
              : (isHindi ? 'Hindi 21-Day Master' : 'English Mastery Track')));
  static String get displayPillTitle => isGerman
      ? 'DEUTSCH 90-DAY TRACK'
      : (isPsc
          ? 'PSC 90-DAY TRACK'
          : (isArabic
              ? 'ARABIC 90-DAY TRACK'
              : (isHindi ? 'HINDI 21-DAY TRACK' : 'ENGLISH MASTERY TRACK')));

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
      } else if (saved == trackHindi) {
        activeTrackNotifier.value = trackHindi;
        Hindi5000DatasetService.ensureLoaded();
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
            : (track == trackArabic
                ? trackArabic
                : (track == trackHindi ? trackHindi : trackEnglish)));
    activeTrackNotifier.value = normalized;
    _initialized = true;
    if (normalized == trackArabic) {
      await Arabic90DayCurriculumData.ensureLoaded();
    } else if (normalized == trackHindi) {
      await Hindi5000DatasetService.ensureLoaded();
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
        'pm_target_language',
        normalized == trackGerman
            ? 'German'
            : (normalized == trackPsc
                ? 'PSC'
                : (normalized == trackArabic
                    ? 'Arabic'
                    : (normalized == trackHindi ? 'Hindi' : 'English'))),
      );
      final savedDay = prefs.getInt(currentDayPref(uid)) ?? 1;
      unawaited(PushNotificationService.scheduleMultiSlotDailyReminders(
        currentDay: savedDay,
        forceReschedule: true,
      ));
      if (uid.isNotEmpty) {
        unawaited(syncTrackLevelsToSupabase(uid));
      }
    } catch (e) {
      debugPrint('PocketLearningTrackService setTrack error: $e');
    }
  }

  /// 📊 Reads all active track levels (EN, DE, AR, PSC) from SharedPreferences for [uid].
  /// Only includes tracks where the user has actually started/played (or the active track).
  static Future<Map<String, int>> getLocalTrackLevels(String uid) async {
    final Map<String, int> result = {};
    try {
      final prefs = await SharedPreferences.getInstance();
      final active = prefs.getString('pm_active_learning_track_$uid') ??
          prefs.getString('pm_active_learning_track') ??
          activeTrackNotifier.value;

      int readTrackDay(String curKey, String dayKey, String stageKey, String lastKey) {
        final c = prefs.getInt(curKey) ?? 0;
        final d = prefs.getInt(dayKey) ?? 0;
        final s = prefs.getInt(stageKey) ?? 0;
        final l = prefs.getInt(lastKey) ?? 0;
        int best = c;
        if (d > best) best = d;
        if (s > best) best = s;
        if (l > 0 && l + 1 > best) best = l + 1;
        return best;
      }

      final en = readTrackDay(
        'learning_current_day_$uid',
        'learning_day_$uid',
        'pocket_learning_user_stage_$uid',
        'learning_last_completed_day_$uid',
      );
      final de = readTrackDay(
        'learning_de_current_day_$uid',
        'learning_de_day_$uid',
        'pocket_learning_de_stage_$uid',
        'learning_de_last_completed_day_$uid',
      );
      final ar = readTrackDay(
        'learning_ar_current_day_$uid',
        'learning_ar_day_$uid',
        'pocket_learning_ar_stage_$uid',
        'learning_ar_last_completed_day_$uid',
      );
      final psc = readTrackDay(
        'learning_psc_current_day_$uid',
        'learning_psc_day_$uid',
        'pocket_learning_psc_stage_$uid',
        'learning_psc_last_completed_day_$uid',
      );
      final hi = readTrackDay(
        'learning_hi_current_day_$uid',
        'learning_hi_day_$uid',
        'pocket_learning_hi_stage_$uid',
        'learning_hi_last_completed_day_$uid',
      );

      final enScore = prefs.getInt('learning_score_$uid') ?? 0;
      final deScore = prefs.getInt('learning_de_score_$uid') ?? 0;
      final arScore = prefs.getInt('learning_ar_score_$uid') ?? 0;
      final pscScore = prefs.getInt('learning_psc_score_$uid') ?? 0;
      final hiScore = prefs.getInt('learning_hi_score_$uid') ?? 0;

      if (en > 1 || enScore > 0 || active == trackEnglish) {
        result['EN'] = en.clamp(1, 90);
      }
      if (de > 1 || deScore > 0 || active == trackGerman) {
        result['DE'] = de.clamp(1, 90);
      }
      if (ar > 1 || arScore > 0 || active == trackArabic) {
        result['AR'] = ar.clamp(1, 90);
      }
      if (psc > 1 || pscScore > 0 || active == trackPsc) {
        result['PSC'] = psc.clamp(1, 90);
      }
      if (hi > 1 || hiScore > 0 || active == trackHindi) {
        result['HI'] = hi.clamp(1, hindiMaxDay);
      }
      if (result.isEmpty) {
        result['EN'] = 1;
      }
    } catch (_) {
      result['EN'] = 1;
    }
    return result;
  }

  /// Extracts `{EN, DE, AR, PSC}` levels from a Supabase profile row (`avatar_config['track_levels']`),
  /// merging optional [localFallback] and falling back to `learning_day`/`level`.
  static Map<String, int> extractTrackLevelsFromProfile(
    Map<String, dynamic>? profile, {
    Map<String, int>? localFallback,
  }) {
    final Map<String, int> levels = {};
    if (localFallback != null) {
      levels.addAll(localFallback);
    }
    if (profile != null) {
      final cfg = profile['avatar_config'];
      if (cfg is Map && cfg['track_levels'] is Map) {
        final rawMap = cfg['track_levels'] as Map;
        for (final entry in rawMap.entries) {
          final k = entry.key.toString().toUpperCase();
          final v = (entry.value as num?)?.toInt();
          if (v != null && v > 0 && ['EN', 'DE', 'AR', 'PSC', 'HI'].contains(k)) {
            final prev = levels[k] ?? 0;
            if (v > prev) levels[k] = v.clamp(1, 90);
          }
        }
      }
      if (levels.isEmpty) {
        final explicitDay = (profile['learning_day'] as num?)?.toInt() ??
            (profile['learning_stage'] as num?)?.toInt() ??
            (profile['level'] as num?)?.toInt() ??
            1;
        levels['EN'] = explicitDay.clamp(1, 90);
      }
    }
    return levels;
  }

  /// Returns the highest level and its short track code (`EN`, `DE`, `AR`, `PSC`).
  static ({String trackCode, int level}) getHighestTrackLevel(
    Map<String, int> trackLevels, {
    int fallbackLevel = 1,
  }) {
    if (trackLevels.isEmpty) {
      return (trackCode: 'EN', level: fallbackLevel.clamp(1, 90));
    }
    String bestCode = trackLevels.keys.first;
    int bestLvl = trackLevels.values.first;
    for (final entry in trackLevels.entries) {
      if (entry.value > bestLvl) {
        bestLvl = entry.value;
        bestCode = entry.key;
      }
    }
    return (trackCode: bestCode, level: bestLvl.clamp(1, 90));
  }

  /// Syncs local multi-track levels into `profile.avatar_config.track_levels` & `learning_day` (highest).
  static Future<void> syncTrackLevelsToSupabase(String uid) async {
    if (uid.isEmpty) return;
    try {
      final levels = await getLocalTrackLevels(uid);
      final highest = getHighestTrackLevel(levels);
      final existing = await SupaFlow.client
          .from('profile')
          .select('avatar_config, learning_day')
          .or('user_id.eq.$uid,id.eq.$uid')
          .maybeSingle();
      if (existing == null) return;
      final Map<String, dynamic> cfg = existing['avatar_config'] is Map
          ? Map<String, dynamic>.from(existing['avatar_config'] as Map)
          : <String, dynamic>{};
      cfg['track_levels'] = levels;
      final prevDay = (existing['learning_day'] as num?)?.toInt() ?? 1;
      await SupaFlow.client
          .from('profile')
          .update({
            'avatar_config': cfg,
            if (highest.level > prevDay) ...{
              'learning_day': highest.level,
              'level': highest.level,
            },
          })
          .or('user_id.eq.$uid,id.eq.$uid');
      if (highest.level > prevDay) {
        await SupaFlow.client
            .from('pocket_homes')
            .update({
              'day': highest.level,
              'updated_at': DateTime.now().toIso8601String(),
            })
            .eq('user_id', uid);
      }
    } catch (_) {}
  }
}
