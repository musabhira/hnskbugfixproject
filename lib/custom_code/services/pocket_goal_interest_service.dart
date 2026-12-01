import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/services/push_notification_service.dart';
import 'pocket_kids_service.dart';
import 'pocket_retention_localization.dart';

/// 🎯 Manages the user's Learning Purpose / Interest ('job' | 'exam' | 'spoken' | 'abroad')
/// Drives Goal-based Step Shuffling (Day 2+), Adult vs Student mode, and Habit Notifications.
class PocketGoalInterestService {
  static const String goalJob = 'job';
  static const String goalExam = 'exam';
  static const String goalSpoken = 'spoken';
  static const String goalAbroad = 'abroad';

  static const String _kPrefKey = 'pocket_goal_interest';

  static final ValueNotifier<String> activeGoalNotifier =
      ValueNotifier<String>(goalJob);

  static Future<void> init() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final stored = prefs.getString(_kPrefKey);
      if (stored != null && stored.isNotEmpty) {
        activeGoalNotifier.value = normalizeGoal(stored);
        return;
      }
      if (PocketKidsService.isKidAccount) {
        activeGoalNotifier.value = goalExam;
      } else {
        // Default all non-kid users to Job & Interview (20+) unless explicitly switched
        activeGoalNotifier.value = goalJob;
      }
    } catch (_) {}
  }

  static String normalizeGoal(String raw) {
    final s = raw.toLowerCase().trim();
    if (s == goalExam || s.contains('exam') || s.contains('student') || s.contains('school')) {
      return goalExam;
    }
    if (s == goalAbroad || s.contains('abroad') || s.contains('relocat') || s.contains('travel')) {
      return goalAbroad;
    }
    if (s == goalSpoken || s.contains('spoken') || s.contains('fluency')) {
      return goalSpoken;
    }
    return goalJob;
  }

  static Future<void> setGoal(String goal) async {
    final normalized = normalizeGoal(goal);
    activeGoalNotifier.value = normalized;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_kPrefKey, normalized);
      await prefs.setString('pm_learning_goal', displayLabelEn(normalized));
      await scheduleOnboardingHabitHook(normalized);
    } catch (_) {}
  }

  static String displayLabelEn(String goal) {
    switch (normalizeGoal(goal)) {
      case goalExam:
        return 'Exam & School (<20)';
      case goalSpoken:
        return 'Daily Spoken Confidence';
      case goalAbroad:
        return 'Abroad & Travel';
      case goalJob:
      default:
        return 'Job & Interview (20+)';
    }
  }

  static String emojiFor(String goal) {
    switch (normalizeGoal(goal)) {
      case goalExam:
        return '🎓';
      case goalSpoken:
        return '🗣️';
      case goalAbroad:
        return '✈️';
      case goalJob:
      default:
        return '💼';
    }
  }

  /// Keeps Steps 1–20 in strict sequential order (1 -> 2 -> 3 -> 4 ... -> 20)
  /// so the vehicle always drives smoothly forward without jumping out of order.
  static List<int> getStepOrderForGoal(int day, String goal) {
    return List<int>.generate(20, (i) => i + 1);
  }

  /// Arms an 8:00 PM daily local notification immediately after onboarding/goal selection
  /// so even users who don't finish Day 1 get pulled back.
  static Future<void> scheduleOnboardingHabitHook(String goal) async {
    try {
      final norm = normalizeGoal(goal);
      final key = norm == goalExam
          ? 'president_morning_exam'
          : 'president_morning_job';
      final body = PocketRetentionLocalization.t(
        key,
        params: {'nextDay': '1'},
      );
      await PushNotificationService.scheduleDailyNotification(
        id: 9650,
        title: '${emojiFor(norm)} Poket Mates • 5-Min Quick Win',
        body: body,
        hour: 20,
        minute: 0,
        payload: 'daily_habit_$norm',
      );
    } catch (_) {}
  }
}
