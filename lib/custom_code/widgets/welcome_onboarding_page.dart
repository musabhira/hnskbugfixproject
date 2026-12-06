import 'dart:convert';
import 'dart:math' as math;
import 'dart:ui' as ui;
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:pocket_mates_app/custom_code/widgets/kids/pocket_pure_kids_home_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_tts/flutter_tts.dart';

import '/auth/supabase_auth/auth_util.dart';
import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/pages/home_page/home_page_widget.dart';
import 'package:pocket_mates_app/custom_code/widgets/profile_create_custom_widget.dart';
import 'package:pocket_mates_app/services/push_notification_service.dart';
import 'learning_60day/flame_english_house_game.dart';
import 'learning_60day/pocket_citadel_attack_page.dart';
import 'avatar/vector_avatar_widget.dart';
import 'avatar/vector_avatar_config.dart';
import 'learning_60day/pocket_syllabus_repository.dart';
import 'learning_60day/pocket_generating_syllabus_page.dart';
import 'german_90day/german_generating_syllabus_page.dart';
import 'tools_page.dart';
import '../services/pocket_game_audio_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_language_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_kids_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/kids/pocket_kids_onboarding_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/kids/pocket_kids_home_page.dart';
import 'onboarding/why_no_c_widget.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_voice_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_saved_account_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_goal_interest_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_app_update_service.dart';

enum WelcomeMode {
  welcome,
  onboarding,
  signIn,
}

class OnboardingRoutineItem {
  String id;
  String title;
  String? description;
  DateTime startTime;
  DateTime endTime;
  Color color;
  bool isCompleted;
  bool hasAlarm;
  bool isStudySlot;

  OnboardingRoutineItem({
    required this.id,
    required this.title,
    this.description,
    required this.startTime,
    required this.endTime,
    required this.color,
    this.isCompleted = false,
    this.hasAlarm = false,
    this.isStudySlot = false,
  });

  ScheduleItem toScheduleItem() {
    return ScheduleItem(
      id: id,
      title: title,
      description: description,
      startTime: startTime,
      endTime: endTime,
      color: color,
      isCompleted: isCompleted,
      source: isStudySlot ? ScheduleSource.aiGenerated : ScheduleSource.manual,
    );
  }
}

class WelcomeOnboardingPage extends StatefulWidget {
  const WelcomeOnboardingPage({super.key});

  @override
  State<WelcomeOnboardingPage> createState() => _WelcomeOnboardingPageState();
}

class _WelcomeOnboardingPageState extends State<WelcomeOnboardingPage>
    with TickerProviderStateMixin {
  WelcomeMode _mode = WelcomeMode.welcome;
  final PageController _pageController = PageController();
  int _currentStep = 0;
  static const int _totalSteps = 10;

  // Background Audio
  AudioPlayer? _bgmPlayer;
  bool _isAudioMuted = false;

  // Superhero President Animation
  late AnimationController _heroAnimController;
  late Animation<double> _floatAnimation;

  // 🏡 Interactive House World & Estate Canvas
  late TransformationController _transformationController;
  late AnimationController _ambientController;
  late AnimationController _cloudRevealController;
  late AnimationController _houseRiseController;
  late Animation<double> _houseRiseAnimation;
  bool _isHouseRevealed = false;
  bool _isQuestionSheetMinimized = false;
  bool _hasInitializedTransform = false;
  final String _selectedHousePalette = 'terracotta';

  // Auth & Form State
  bool _isLoading = false;
  String? _loadingMessage;
  String? _errorMessage;
  final _loginFormKey = GlobalKey<FormState>();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _isSignUpMode = false;
  bool _obscurePassword = true;
  bool _agreedToTerms = false;
  final ScrollController _signInScrollController = ScrollController();
  final FocusNode _emailFocusNode = FocusNode();
  final FocusNode _passwordFocusNode = FocusNode();

  // Feature Flags: Social Logins
  static const bool kEnableAppleSignIn = false;
  static const bool kEnableGoogleSignIn = false;

  // Set your Google OAuth Client IDs (from Google Cloud Console -> Credentials)
  static const String kGoogleWebClientId = String.fromEnvironment(
    'GOOGLE_WEB_CLIENT_ID',
    defaultValue: '',
  );
  static const String kGoogleIosClientId = String.fromEnvironment(
    'GOOGLE_IOS_CLIENT_ID',
    defaultValue: '',
  );
  static bool _googleSignInInitialized = false;

  // TTS & Interactive Avatar State
  FlutterTts? _flutterTts;
  bool _isAvatarSpeaking = false;
  String _generatedPassword = '';
  bool _useCustomPassword = true;

  // Onboarding Selections
  String _selectedNativeLanguage =
      (PocketLanguageService.detectDeviceLanguage() == 'English')
          ? 'Malayalam'
          : PocketLanguageService.detectDeviceLanguage();
  String _selectedTargetLanguage = PocketLearningTrackService.isGerman
      ? 'German'
      : (PocketLearningTrackService.isPsc
          ? 'PSC'
          : (PocketLearningTrackService.isArabic ? 'Arabic' : 'English'));
  bool get _isGermanTarget => _selectedTargetLanguage == 'German';
  bool get _isPscTarget => _selectedTargetLanguage == 'PSC';
  bool get _isArabicTarget => _selectedTargetLanguage == 'Arabic';
  bool get _isEnglishTarget => _selectedTargetLanguage == 'English';
  String get _targetLabel => _selectedTargetLanguage == 'PSC'
      ? 'Kerala PSC'
      : _selectedTargetLanguage;
  final String _selectedReferralSource = 'Instagram / Reels';
  String _selectedEnglishLevel = 'Level 1: Beginner';
  String _selectedLearningGoal = 'Job & Interview (20+)';
  int _selectedDailyGoalMins = 15;
  String _selectedPlan = 'free'; // 'free' or 'super'
  String _selectedPath = 'scratch'; // 'scratch' or 'placement'

  // ⏰ Schedule & Routine Planner State
  final String _selectedOccupation = 'Student';
  String _selectedStudyTimeSlot = 'Custom';
  TimeOfDay? _customStudyTimeOfDay = const TimeOfDay(hour: 20, minute: 0);
  int _routineVariationIndex = 0;
  List<OnboardingRoutineItem> _onboardingRoutineItems = [];

  // Placement Quiz State
  int _quizStep = 0;
  int _quizScore = 0;
  int? _selectedQuizAnswer;

  List<Map<String, dynamic>> get _placementQuestions =>
      PocketLanguageService.getTargetPlacementQuestions(
        _selectedNativeLanguage,
        isGerman: _isGermanTarget,
      );

  String _langSearchQuery = '';

  // Include English as a native language only when learning German
  List<Map<String, String>> get _nativeLanguages => [
        for (final item in PocketLanguageService.supportedLanguageCatalog)
          if (item['code'] != 'English' || _selectedTargetLanguage != 'English')
            {
              'code': item['code']!,
              'name': item['code'] == 'English'
                  ? 'English (Mother Tongue)'
                  : '${item['native']} (${item['code']})',
              'flag': item['flag']!,
            },
        {'code': 'Other', 'name': 'Other Language', 'flag': '✨'},
      ];

  List<Map<String, String>> get _englishLevels =>
      PocketLanguageService.getTargetLevels(
        _selectedNativeLanguage,
        isGerman: _isGermanTarget,
      );

  final List<Map<String, dynamic>> _studyTimeSlots = [
    {
      'title': 'Morning',
      'range': '7:00 AM - 8:00 AM',
      'startHour': 7,
      'startMin': 0,
      'endHour': 8,
      'endMin': 0,
      'icon': Icons.wb_sunny_rounded,
      'color': Color(0xFFF59E0B),
    },
    {
      'title': 'Afternoon',
      'range': '2:00 PM - 3:00 PM',
      'startHour': 14,
      'startMin': 0,
      'endHour': 15,
      'endMin': 0,
      'icon': Icons.light_mode_rounded,
      'color': Color(0xFF06B6D4),
    },
    {
      'title': 'Evening',
      'range': '8:00 PM - 9:00 PM',
      'startHour': 20,
      'startMin': 0,
      'endHour': 21,
      'endMin': 0,
      'icon': Icons.nights_stay_rounded,
      'color': Color(0xFF10B981),
    },
    {
      'title': 'Night',
      'range': '10:00 PM - 11:00 PM',
      'startHour': 22,
      'startMin': 0,
      'endHour': 23,
      'endMin': 0,
      'icon': Icons.bedtime_rounded,
      'color': Color(0xFF818CF8),
    },
  ];

  final List<Map<String, dynamic>> _dailyCommitments = [
    {
      'minutes': 15,
      'label': '15 Minutes / day',
      'desc': 'Quick 3-step daily win for busy learners & job seekers',
      'badge': 'QUICK WIN',
      'badgeColor': Color(0xFF10B981),
      'icon': Icons.local_fire_department_rounded,
    },
    {
      'minutes': 30,
      'label': '30 Minutes / day',
      'desc': 'Quick bite-sized daily conversational sprint',
      'badge': 'LIGHT',
      'badgeColor': Color(0xFF38BDF8),
      'icon': Icons.bolt_rounded,
    },
    {
      'minutes': 45,
      'label': '45 Minutes / day',
      'desc': 'Steady learning pace with voice practice',
      'badge': 'BALANCED',
      'badgeColor': Color(0xFF38BDF8),
      'icon': Icons.timer_outlined,
    },
    {
      'minutes': 60,
      'label': '1 Hour / day',
      'desc': 'Accelerated fluency & daily coffee table discussions',
      'badge': 'RECOMMENDED',
      'badgeColor': Color(0xFF10B981),
      'icon': Icons.workspace_premium_rounded,
    },
    {
      'minutes': 120,
      'label': '2 Hours / day',
      'desc': 'Rapid mastery: mock interviews, debates & peer practice',
      'badge': 'DEDICATED',
      'badgeColor': Color(0xFFA855F7),
      'icon': Icons.local_fire_department_rounded,
    },
    {
      'minutes': 180,
      'label': '3 Hours / day',
      'desc': 'Full immersion for exams & international relocations',
      'badge': 'IMMERSION',
      'badgeColor': Color(0xFFEC4899),
      'icon': Icons.stars_rounded,
    },
  ];

  @override
  void initState() {
    super.initState();
    _initHeroAnimation();
    _initBgm();
    _initTts();
    _initHouseWorld();
    _generateNewPassword();
    _generateOnboardingRoutine();
    _emailFocusNode.addListener(_handleFieldFocus);
    _passwordFocusNode.addListener(_handleFieldFocus);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        PocketAppUpdateService.checkForUpdate(context);
      }
    });
  }

  void _generateOnboardingRoutine() {
    final now = DateTime.now();
    DateTime makeTime(int hour, int min) =>
        DateTime(now.year, now.month, now.day, hour, min);

    // Determine study slot start and end times
    int studyStartHour = 20;
    int studyStartMin = 0;

    if (_customStudyTimeOfDay != null) {
      studyStartHour = _customStudyTimeOfDay!.hour;
      studyStartMin = _customStudyTimeOfDay!.minute;
    } else {
      final slot = _studyTimeSlots.firstWhere(
        (s) => _selectedStudyTimeSlot.startsWith(s['title'] as String),
        orElse: () => _studyTimeSlots[2],
      );
      studyStartHour = slot['startHour'] as int;
      studyStartMin = slot['startMin'] as int;
    }

    final studyStartDT = makeTime(studyStartHour, studyStartMin);
    final studyEndDT =
        studyStartDT.add(Duration(minutes: _selectedDailyGoalMins));

    // Study slot (Alarm ALWAYS ON by default as requested!)
    final studyItem = OnboardingRoutineItem(
      id: 'onboarding_study_slot',
      title: _isPscTarget
          ? 'Kerala PSC Study & Mock Practice 📚'
          : (_isArabicTarget
              ? 'Arabic Speaking & Practice 🇸🇦'
              : (_isGermanTarget
                  ? 'German Speaking & Practice 🇩🇪'
                  : 'English Speaking & Practice 🗣️')),
      description: _isPscTarget
          ? 'Daily Kerala PSC GK, PYQs & timed quiz practice (${_selectedDailyGoalMins}m)'
          : (_isArabicTarget
              ? 'Daily Arabic reading, vocab & speaking practice (${_selectedDailyGoalMins}m)'
              : (_isGermanTarget
                  ? 'Daily German alphabet, vocab & speaking practice (${_selectedDailyGoalMins}m)'
                  : 'Daily speaking sprint & voice coffee table with peers (${_selectedDailyGoalMins}m)')),
      startTime: studyStartDT,
      endTime: studyEndDT,
      color: const Color(0xFF10B981),
      isStudySlot: true,
      hasAlarm: true, // Default ON
    );

    final List<OnboardingRoutineItem> items = [];
    final varIdx = _routineVariationIndex % 3;

    if (_selectedOccupation == 'Student') {
      if (varIdx == 0) {
        items.addAll([
          OnboardingRoutineItem(
            id: 'routine_wake',
            title: 'Wake Up & Fresh Start 🌅',
            description: 'Morning stretch, freshen up & glass of water',
            startTime: makeTime(6, 30),
            endTime: makeTime(7, 15),
            color: const Color(0xFF38BDF8),
          ),
          OnboardingRoutineItem(
            id: 'routine_breakfast',
            title: 'Bath & Energized Breakfast 🍳',
            description: 'Shower, healthy breakfast & daily packing',
            startTime: makeTime(7, 15),
            endTime: makeTime(8, 0),
            color: const Color(0xFFF59E0B),
          ),
          OnboardingRoutineItem(
            id: 'routine_classes',
            title: 'School / College Classes 📚',
            description:
                'Core lectures, notes, lab work & active participation',
            startTime: makeTime(8, 30),
            endTime: makeTime(16, 0),
            color: const Color(0xFF818CF8),
          ),
          OnboardingRoutineItem(
            id: 'routine_play',
            title: 'Sports, Play & Refreshment ⚽',
            description:
                'Outdoor play, evening snack, tea & unwind with friends',
            startTime: makeTime(16, 30),
            endTime: makeTime(18, 0),
            color: const Color(0xFF10B981),
          ),
          OnboardingRoutineItem(
            id: 'routine_homework',
            title: 'Self-Study & Academic Revision 📝',
            description: 'Homework assignments, exam prep & concept reading',
            startTime: makeTime(18, 30),
            endTime: makeTime(20, 0),
            color: const Color(0xFF6366F1),
          ),
          studyItem,
          OnboardingRoutineItem(
            id: 'routine_dinner',
            title: 'Dinner & Family Time 🍲',
            description: 'Wholesome dinner, family chats & decompressing',
            startTime: makeTime(21, 15),
            endTime: makeTime(22, 15),
            color: const Color(0xFFA855F7),
          ),
          OnboardingRoutineItem(
            id: 'routine_sleep',
            title: 'Night Sleep & Recovery 🌙',
            description:
                'No screens, restful 8 hours of sleep for a fresh brain',
            startTime: makeTime(22, 45),
            endTime: makeTime(6, 30),
            color: const Color(0xFF64748B),
          ),
        ]);
      } else if (varIdx == 1) {
        items.addAll([
          OnboardingRoutineItem(
            id: 'routine_wake',
            title: 'Early Rise & Morning Workout 🏃',
            description: 'Jogging, hydration & revitalizing shower',
            startTime: makeTime(6, 0),
            endTime: makeTime(7, 0),
            color: const Color(0xFFF97316),
          ),
          OnboardingRoutineItem(
            id: 'routine_breakfast',
            title: 'Healthy Breakfast & News ☕',
            description: 'Nutritious meal, check daily timetable',
            startTime: makeTime(7, 15),
            endTime: makeTime(8, 0),
            color: const Color(0xFFF59E0B),
          ),
          OnboardingRoutineItem(
            id: 'routine_classes',
            title: 'College Lectures & Group Projects 🔬',
            description: 'Academic modules, group discussions & coursework',
            startTime: makeTime(8, 30),
            endTime: makeTime(15, 30),
            color: const Color(0xFF6366F1),
          ),
          OnboardingRoutineItem(
            id: 'routine_play',
            title: 'Unwind & Walk / Games 🏸',
            description: 'Campus grounds walk, badminton & evening chai',
            startTime: makeTime(16, 0),
            endTime: makeTime(17, 30),
            color: const Color(0xFF06B6D4),
          ),
          studyItem,
          OnboardingRoutineItem(
            id: 'routine_homework',
            title: 'Project Submission & Coding Practice 💻',
            description: 'Online labs, revision & preparing for exams',
            startTime: makeTime(20, 15),
            endTime: makeTime(21, 30),
            color: const Color(0xFF8B5CF6),
          ),
          OnboardingRoutineItem(
            id: 'routine_dinner',
            title: 'Dinner & Music 🍽️',
            description: 'Warm dinner & relaxing playlist',
            startTime: makeTime(21, 30),
            endTime: makeTime(22, 15),
            color: const Color(0xFFEC4899),
          ),
          OnboardingRoutineItem(
            id: 'routine_sleep',
            title: 'Night Sleep & Rest 🌙',
            description: 'Peaceful bedtime recharge',
            startTime: makeTime(22, 30),
            endTime: makeTime(6, 0),
            color: const Color(0xFF64748B),
          ),
        ]);
      } else {
        items.addAll([
          OnboardingRoutineItem(
            id: 'routine_wake',
            title: 'Morning Awakening & Chai ☕',
            description: 'Quiet mindful start, fresh breeze & meditation',
            startTime: makeTime(6, 45),
            endTime: makeTime(7, 30),
            color: const Color(0xFFF59E0B),
          ),
          OnboardingRoutineItem(
            id: 'routine_breakfast',
            title: 'Bath, Grooming & Breakfast 🥞',
            description: 'Dress up, wholesome breakfast & travel to campus',
            startTime: makeTime(7, 30),
            endTime: makeTime(8, 30),
            color: const Color(0xFF38BDF8),
          ),
          OnboardingRoutineItem(
            id: 'routine_classes',
            title: 'University Classes & Library Study 📖',
            description: 'Reference reading, workshops & seminar sessions',
            startTime: makeTime(9, 0),
            endTime: makeTime(16, 30),
            color: const Color(0xFF3B82F6),
          ),
          OnboardingRoutineItem(
            id: 'routine_play',
            title: 'Evening Relax & Hobby Time 🎸',
            description: 'Listen to podcast, campus hangout & coffee',
            startTime: makeTime(17, 0),
            endTime: makeTime(18, 30),
            color: const Color(0xFF10B981),
          ),
          studyItem,
          OnboardingRoutineItem(
            id: 'routine_dinner',
            title: 'Family Dinner & Evening Walk 🌙',
            description: 'Nutritious dinner, quick stroll & day recap',
            startTime: makeTime(21, 0),
            endTime: makeTime(22, 0),
            color: const Color(0xFFA855F7),
          ),
          OnboardingRoutineItem(
            id: 'routine_sleep',
            title: 'Deep Sleep & Recovery 😴',
            description: 'Sleep for peak mental focus tomorrow',
            startTime: makeTime(22, 30),
            endTime: makeTime(6, 45),
            color: const Color(0xFF64748B),
          ),
        ]);
      }
    } else if (_selectedOccupation == 'Working Professional') {
      if (varIdx == 0) {
        items.addAll([
          OnboardingRoutineItem(
            id: 'routine_wake',
            title: 'Wake Up & Fresh Start 🌅',
            description: 'Hydrate, morning stretch & light breathing',
            startTime: makeTime(6, 30),
            endTime: makeTime(7, 15),
            color: const Color(0xFF38BDF8),
          ),
          OnboardingRoutineItem(
            id: 'routine_breakfast',
            title: 'Bath & Energized Breakfast ☕',
            description: 'Warm shower, healthy breakfast & commute prep',
            startTime: makeTime(7, 15),
            endTime: makeTime(8, 15),
            color: const Color(0xFFF59E0B),
          ),
          OnboardingRoutineItem(
            id: 'routine_work_morn',
            title: 'Work Sprint & Team Standup 💼',
            description:
                'High-focus work tasks, project deliverables & meetings',
            startTime: makeTime(9, 0),
            endTime: makeTime(13, 0),
            color: const Color(0xFF3B82F6),
          ),
          OnboardingRoutineItem(
            id: 'routine_lunch',
            title: 'Lunch Break & Mindful Walk 🥗',
            description: 'Nutritious lunch, step away from screens & fresh air',
            startTime: makeTime(13, 0),
            endTime: makeTime(14, 0),
            color: const Color(0xFF10B981),
          ),
          OnboardingRoutineItem(
            id: 'routine_work_aft',
            title: 'Afternoon Execution & Wrap-Up 📊',
            description: 'Client communication, emails & finalizing goals',
            startTime: makeTime(14, 0),
            endTime: makeTime(18, 0),
            color: const Color(0xFF6366F1),
          ),
          OnboardingRoutineItem(
            id: 'routine_play',
            title: 'Commute & Evening Unwind 🎧',
            description: 'Listen to favorite podcast, workout or gym session',
            startTime: makeTime(18, 30),
            endTime: makeTime(19, 45),
            color: const Color(0xFFF97316),
          ),
          studyItem,
          OnboardingRoutineItem(
            id: 'routine_dinner',
            title: 'Dinner & Family Time 🍽️',
            description: 'Decompress over dinner, casual talks with loved ones',
            startTime: makeTime(21, 15),
            endTime: makeTime(22, 15),
            color: const Color(0xFFA855F7),
          ),
          OnboardingRoutineItem(
            id: 'routine_sleep',
            title: 'Peaceful Night Sleep 🌙',
            description: 'Screen-off bedtime routine & restorative sleep',
            startTime: makeTime(22, 45),
            endTime: makeTime(6, 30),
            color: const Color(0xFF64748B),
          ),
        ]);
      } else {
        items.addAll([
          OnboardingRoutineItem(
            id: 'routine_wake',
            title: 'Morning Gym & Fresh Start 🏋️',
            description: 'Cardio workout, quick stretch & hydration',
            startTime: makeTime(6, 0),
            endTime: makeTime(7, 15),
            color: const Color(0xFFF97316),
          ),
          OnboardingRoutineItem(
            id: 'routine_breakfast',
            title: 'Shower, Grooming & Breakfast ☕',
            description: 'High-protein breakfast & plan today’s priorities',
            startTime: makeTime(7, 15),
            endTime: makeTime(8, 15),
            color: const Color(0xFFF59E0B),
          ),
          OnboardingRoutineItem(
            id: 'routine_work',
            title: 'Office Operations & Client Syncs 💼',
            description: 'Deep focus projects, strategy & deliverables',
            startTime: makeTime(9, 0),
            endTime: makeTime(17, 30),
            color: const Color(0xFF0284C7),
          ),
          OnboardingRoutineItem(
            id: 'routine_play',
            title: 'Evening Walk & Tea Break ☕',
            description: 'Neighborhood walk, coffee break & relaxing music',
            startTime: makeTime(18, 0),
            endTime: makeTime(19, 15),
            color: const Color(0xFF06B6D4),
          ),
          studyItem,
          OnboardingRoutineItem(
            id: 'routine_dinner',
            title: 'Dinner & Book Reading 📖',
            description: 'Light dinner, wind down without blue light',
            startTime: makeTime(21, 15),
            endTime: makeTime(22, 15),
            color: const Color(0xFFA855F7),
          ),
          OnboardingRoutineItem(
            id: 'routine_sleep',
            title: 'Night Sleep & Recovery 🌙',
            description: 'Unbroken restful sleep to recharge energy',
            startTime: makeTime(22, 45),
            endTime: makeTime(6, 0),
            color: const Color(0xFF64748B),
          ),
        ]);
      }
    } else if (_selectedOccupation == 'Homemaker') {
      items.addAll([
        OnboardingRoutineItem(
          id: 'routine_wake',
          title: 'Morning Awakening & Warm Chai ☕',
          description: 'Peaceful quiet morning, hydration & planning the day',
          startTime: makeTime(6, 0),
          endTime: makeTime(6, 45),
          color: const Color(0xFFF59E0B),
        ),
        OnboardingRoutineItem(
          id: 'routine_breakfast',
          title: 'Breakfast Preparation & Family Routine 🍳',
          description:
              'Nutritious cooking, packing lunches & family morning start',
          startTime: makeTime(6, 45),
          endTime: makeTime(8, 30),
          color: const Color(0xFF38BDF8),
        ),
        OnboardingRoutineItem(
          id: 'routine_chores',
          title: 'Home Care, Organizing & Lunch Prep 🥗',
          description:
              'Household tidying, grocery arrangements & delicious lunch',
          startTime: makeTime(9, 30),
          endTime: makeTime(13, 0),
          color: const Color(0xFF10B981),
        ),
        OnboardingRoutineItem(
          id: 'routine_rest',
          title: 'Afternoon Rest & Personal Time 🧘',
          description: 'Relaxing break, hobbies, reading or short nap',
          startTime: makeTime(13, 30),
          endTime: makeTime(15, 30),
          color: const Color(0xFF818CF8),
        ),
        OnboardingRoutineItem(
          id: 'routine_play',
          title: 'Evening Tea & Family Catch-up ☕',
          description:
              'Snacks, talking with family, neighborly chats & walking',
          startTime: makeTime(16, 30),
          endTime: makeTime(18, 0),
          color: const Color(0xFFEC4899),
        ),
        studyItem,
        OnboardingRoutineItem(
          id: 'routine_dinner',
          title: 'Dinner & Family Gathering 👨‍👩‍👧‍👦',
          description: 'Wholesome dinner together & quality bonding',
          startTime: makeTime(20, 30),
          endTime: makeTime(22, 0),
          color: const Color(0xFFA855F7),
        ),
        OnboardingRoutineItem(
          id: 'routine_sleep',
          title: 'Peaceful Night Sleep 🌙',
          description: 'Quiet, restful sleep to wake up rejuvenated',
          startTime: makeTime(22, 30),
          endTime: makeTime(6, 0),
          color: const Color(0xFF64748B),
        ),
      ]);
    } else {
      // Freelancer / Self-Employed
      items.addAll([
        OnboardingRoutineItem(
          id: 'routine_wake',
          title: 'Mindful Morning & Fresh Start ☕',
          description: 'Hydration, quick stretch & priority to-do list',
          startTime: makeTime(7, 0),
          endTime: makeTime(7, 45),
          color: const Color(0xFF06B6D4),
        ),
        OnboardingRoutineItem(
          id: 'routine_breakfast',
          title: 'Shower, Grooming & Breakfast 🍳',
          description: 'Energized meal, set up workstation & coffee',
          startTime: makeTime(7, 45),
          endTime: makeTime(8, 45),
          color: const Color(0xFFF59E0B),
        ),
        OnboardingRoutineItem(
          id: 'routine_deep_work',
          title: 'Deep Work & Client Deliverables 💻',
          description: 'Zero distractions creative execution & building',
          startTime: makeTime(9, 0),
          endTime: makeTime(13, 0),
          color: const Color(0xFF3B82F6),
        ),
        OnboardingRoutineItem(
          id: 'routine_lunch',
          title: 'Lunch & Screen Detox Break 🥗',
          description: 'Healthy lunch, outdoor stroll & mind refresh',
          startTime: makeTime(13, 0),
          endTime: makeTime(14, 0),
          color: const Color(0xFF10B981),
        ),
        OnboardingRoutineItem(
          id: 'routine_client_calls',
          title: 'Client Calls & Business Outreach 📈',
          description: 'Proposals, communications & wrap up today’s tasks',
          startTime: makeTime(14, 30),
          endTime: makeTime(17, 30),
          color: const Color(0xFF8B5CF6),
        ),
        OnboardingRoutineItem(
          id: 'routine_play',
          title: 'Workout / Outdoor Hobby 🎨',
          description: 'Gym, running, gaming or spending time outdoors',
          startTime: makeTime(18, 0),
          endTime: makeTime(19, 30),
          color: const Color(0xFFF97316),
        ),
        studyItem,
        OnboardingRoutineItem(
          id: 'routine_dinner',
          title: 'Dinner & Social Unwind 🍕',
          description: 'Dinner, catching up with friends or favorite series',
          startTime: makeTime(21, 15),
          endTime: makeTime(22, 15),
          color: const Color(0xFFEC4899),
        ),
        OnboardingRoutineItem(
          id: 'routine_sleep',
          title: 'Restorative Sleep 🌙',
          description: 'Calm night sleep for creative energy',
          startTime: makeTime(23, 0),
          endTime: makeTime(7, 0),
          color: const Color(0xFF64748B),
        ),
      ]);
    }

    // Sort items chronologically by startTime
    items.sort((a, b) => a.startTime.compareTo(b.startTime));

    setState(() {
      _onboardingRoutineItems = items;
    });
  }

  void _handleFieldFocus() {
    if (_emailFocusNode.hasFocus || _passwordFocusNode.hasFocus) {
      Future.delayed(const Duration(milliseconds: 280), () {
        if (_signInScrollController.hasClients) {
          _signInScrollController.animateTo(
            _passwordFocusNode.hasFocus ? 240.0 : 140.0,
            duration: const Duration(milliseconds: 280),
            curve: Curves.easeOutCubic,
          );
        }
      });
    }
  }

  void _initHeroAnimation() {
    _heroAnimController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);

    _floatAnimation = Tween<double>(begin: 0.0, end: -9.0).animate(
      CurvedAnimation(parent: _heroAnimController, curve: Curves.easeInOut),
    );
  }

  void _initHouseWorld() {
    _transformationController = TransformationController();
    _ambientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 14),
    )..repeat();

    _cloudRevealController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _houseRiseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _houseRiseAnimation = CurvedAnimation(
      parent: _houseRiseController,
      curve: Curves.easeOutBack,
    );
  }

  Future<void> _initBgm() async {
    try {
      await PocketGameAudioService.instance.setMuted(false, persist: false);
      _isAudioMuted = false;
      await PocketGameAudioService.instance.setVolume(0.16);
      await PocketGameAudioService.instance.playAmbientAppTheme();
    } catch (e) {
      debugPrint('Non-critical BGM note: $e');
    }
  }

  // 🔑 Simple & Memorable Password Generation for Onboarding (Audio Directive: pocket + 3 digits, e.g. pocket782)
  String _createRandomSecurePassword() {
    final rand = math.Random();
    final num = 100 + rand.nextInt(900);
    return 'pocket$num';
  }

  void _generateNewPassword() {
    setState(() {
      _generatedPassword = _createRandomSecurePassword();
      if (_isSignUpMode && !_useCustomPassword) {
        _passwordController.text = _generatedPassword;
      }
    });
  }

  // 🗣️ Text-to-Speech Engine for Interactive Cyber Cat Avatar
  Future<void> _initTts() async {
    try {
      _flutterTts = FlutterTts();
      try {
        await PocketVoiceService.instance
            .configureOptimalFemaleVoice(_flutterTts!);
      } catch (_) {
        await _flutterTts!.setLanguage("en-IN");
      }
      await _flutterTts!.setSpeechRate(0.48);
      await _flutterTts!.setPitch(1.05);
      await _flutterTts!.setVolume(1.0);

      _flutterTts!.setStartHandler(() {
        if (mounted) setState(() => _isAvatarSpeaking = true);
      });
      _flutterTts!.setCompletionHandler(() {
        if (mounted) setState(() => _isAvatarSpeaking = false);
      });
      _flutterTts!.setCancelHandler(() {
        if (mounted) setState(() => _isAvatarSpeaking = false);
      });
      _flutterTts!.setErrorHandler((msg) {
        if (mounted) setState(() => _isAvatarSpeaking = false);
      });
    } catch (e) {
      debugPrint('TTS init error: $e');
    }
  }

  String _getPromptForStep(int step) {
    final targetName = _isGermanTarget ? 'German' : 'English';
    switch (step) {
      case 0:
        return "Notice something missing? There is no C in Poket Mates! No Comparison, No Criticism, No Classroom. The only C you need is Confidence!";
      case 1:
        return "Which language would you like to learn? Choose English or German!";
      case 2:
        return "What is your native language?";
      case 3:
        return "Who is learning $targetName? Choose the personalized track suited for your learning journey.";
      case 4:
        return "What time of day works best for your daily $targetName practice?";
      case 5:
        return "How much time can you commit each day to practice speaking $targetName?";
      case 6:
        return "Here is your personalized daily routine and study schedule. Take a look!";
      case 7:
        return "Turn on reminders so you never miss your daily speaking practice.";
      case 8:
        return "Commit to your daily streak and watch what you will achieve in 3 months!";
      case 9:
        return "How would you like to start your $targetName journey today?";
      default:
        return "Let's continue your $targetName learning journey!";
    }
  }

  Future<void> _speakText(String text) async {
    if (_flutterTts == null) return;
    try {
      await _flutterTts!.stop();
      final clean = text
          .replaceAll(
              RegExp(r'[\u{1F300}-\u{1FAFF}|\u{2600}-\u{27BF}]', unicode: true),
              '')
          .replaceAll('\n', ' ')
          .replaceAll(RegExp(r'\s+'), ' ')
          .trim();
      if (clean.isNotEmpty) {
        await _flutterTts!.speak(clean);
      }
    } catch (e) {
      debugPrint('TTS speak error: $e');
    }
  }

  Future<void> _speakStepPrompt(int step) async {
    final prompt = _getPromptForStep(step);
    await _speakText(prompt);
  }

  void _toggleAudioMute() {
    HapticFeedback.lightImpact();
    PocketGameAudioService.instance.toggleMute();
    setState(() =>
        _isAudioMuted = PocketGameAudioService.instance.isMutedNotifier.value);
  }

  @override
  void dispose() {
    _flutterTts?.stop();
    _emailFocusNode.removeListener(_handleFieldFocus);
    _passwordFocusNode.removeListener(_handleFieldFocus);
    _emailFocusNode.dispose();
    _passwordFocusNode.dispose();
    _signInScrollController.dispose();
    _bgmPlayer?.stop();
    _bgmPlayer?.dispose();
    PocketGameAudioService.instance.stop();

    _heroAnimController.dispose();
    _transformationController.dispose();
    _ambientController.dispose();
    _cloudRevealController.dispose();
    _houseRiseController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  void _nextStep() {
    HapticFeedback.mediumImpact();
    if (_currentStep < _totalSteps - 1) {
      int nextStep = _currentStep + 1;
      // Skip "Who is learning English?" step for PSC, Arabic, and German
      if (nextStep == 3 && !_isEnglishTarget) {
        nextStep = 4;
      }
      setState(() => _currentStep = nextStep);
      _pageController.animateToPage(
        nextStep,
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeInOutCubic,
      );
      if (nextStep >= 2 && !_isHouseRevealed) {
        _revealHouse();
      }
      _speakStepPrompt(nextStep);
    }
  }

  void _revealHouse() {
    if (_isHouseRevealed) return;
    setState(() => _isHouseRevealed = true);
    HapticFeedback.heavyImpact();
    _cloudRevealController.forward();
  }

  void _resetHouseCamera(double w, double h) {
    const double worldW = 1200.0;
    const double worldH = 1600.0;
    const double houseW = 420.0;
    const double houseH = 380.0;
    const double groundY = 920.0;
    final double houseTop = groundY - 14.0 - houseH;

    final minScale = math.max(w / worldW, h / worldH);
    const maxScale = 3.5;
    final defaultScale = (w / (houseW * 1.15)).clamp(minScale, maxScale);

    final houseCenterX = worldW / 2; // 600
    final houseCenterY = houseTop + (houseH * 0.52);

    final maxTx = 0.0;
    final minTx = -((worldW * defaultScale) - w);
    final safeMinTx = minTx < maxTx ? minTx : maxTx;
    final tx =
        ((w / 2) - (houseCenterX * defaultScale)).clamp(safeMinTx, maxTx);

    final maxTy = 0.0;
    final minTy = -((worldH * defaultScale) - h);
    final safeMinTy = minTy < maxTy ? minTy : maxTy;
    // Position the house in the lower viewport (around 68% of screen height) so the sky above is open for the question card!
    final targetTy = (h * 0.68) - (houseCenterY * defaultScale);
    final ty = targetTy.clamp(safeMinTy, maxTy);

    final matrix = Matrix4.identity();
    matrix.setEntry(0, 0, defaultScale);
    matrix.setEntry(1, 1, defaultScale);
    matrix.setEntry(0, 3, tx);
    matrix.setEntry(1, 3, ty);

    _transformationController.value = matrix;
  }

  void _prevStep() {
    HapticFeedback.lightImpact();
    if (_currentStep > 0) {
      int prevStep = _currentStep - 1;
      // Skip back over "Who is learning English?" step for PSC, Arabic, and German
      if (prevStep == 3 && !_isEnglishTarget) {
        prevStep = 2;
      }
      setState(() => _currentStep = prevStep);
      _pageController.animateToPage(
        prevStep,
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeInOutCubic,
      );
      _speakStepPrompt(prevStep);
    } else {
      _flutterTts?.stop();
      setState(() => _mode = WelcomeMode.welcome);
    }
  }

  Future<void> _saveOnboardingChoicesLocally() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final user = SupaFlow.client.auth.currentUser;
      await prefs.setString('pm_native_language', _selectedNativeLanguage);
      await PocketLanguageService.setNativeLanguage(_selectedNativeLanguage,
          userId: user?.id);
      await prefs.setString('pm_target_language', _selectedTargetLanguage);
      await PocketLearningTrackService.setTrack(
        _selectedTargetLanguage == 'German'
            ? PocketLearningTrackService.trackGerman
            : (_selectedTargetLanguage == 'PSC'
                ? PocketLearningTrackService.trackPsc
                : (_selectedTargetLanguage == 'Arabic'
                    ? PocketLearningTrackService.trackArabic
                    : PocketLearningTrackService.trackEnglish)),
        userId: user?.id,
      );
      await prefs.setString('pm_referral_source', _selectedReferralSource);
      await prefs.setString('pm_english_level', _selectedEnglishLevel);
      final resolvedLvl =
          PocketSyllabusRepository.resolveLevelFromText(_selectedEnglishLevel);
      await prefs.setString(
          PocketSyllabusRepository.kPrefsLearnerLevel, resolvedLvl.name);
      await prefs.setString('pm_learning_goal', _selectedLearningGoal);
      await PocketGoalInterestService.setGoal(_selectedLearningGoal);
      await prefs.setInt('pm_daily_goal_mins', _selectedDailyGoalMins);
      await prefs.setString('pm_plan_type', _selectedPlan);
      await prefs.setString('pm_starting_path', _selectedPath);
      await prefs.setString('pm_house_palette', _selectedHousePalette);
      await prefs.setBool('pm_onboarding_completed', true);
      await prefs.setInt('pm_streak_days', 1);

      final trackStr = (resolvedLvl == LearnerLevel.zero)
          ? 'zero'
          : ((resolvedLvl == LearnerLevel.advanced ||
                  resolvedLvl == LearnerLevel.expert)
              ? 'higher'
              : 'middle');
      await prefs.setString(
          'pocket_day1_selected_track_${user?.id ?? "guest"}', trackStr);
      if (user != null) {
        await PocketLanguageService.setNativeLanguage(_selectedNativeLanguage,
            userId: user.id);
        await prefs.setBool('pm_onboarding_seen_${user.id}', true);
        await SupaFlow.client.from('profile').upsert({
          'user_id': user.id,
          'native_language': _selectedNativeLanguage,
          'english_level': _selectedEnglishLevel,
          'learning_goal': _selectedLearningGoal,
          'learning_day': 1,
          'learning_points': 50,
          'xp': 50,
          'palette_id': _selectedHousePalette,
          'updated_at': DateTime.now().toIso8601String(),
        }, onConflict: 'user_id');
      }

      // ⏰ 1. Save Schedule locally & sync to Supabase user_schedules
      final scheduleItems =
          _onboardingRoutineItems.map((e) => e.toScheduleItem()).toList();
      final scheduleJson =
          jsonEncode(scheduleItems.map((item) => item.toJson()).toList());

      // Save for both guest and authenticated user
      if (user != null) {
        await prefs.setString('schedule_${user.id}', scheduleJson);
      }
      await prefs.setString('schedule_guest', scheduleJson);
      await prefs.setString('schedule_default', scheduleJson);

      if (user != null && scheduleItems.isNotEmpty) {
        try {
          await SupaFlow.client.from('user_schedules').upsert(
                scheduleItems
                    .map((s) => {
                          'id': s.id,
                          'user_id': user.id,
                          'title': s.title,
                          'start_time': s.startTime.toIso8601String(),
                          'end_time': s.endTime.toIso8601String(),
                          'color':
                              '0x${s.color.toARGB32().toRadixString(16).padLeft(8, '0')}',
                          'is_completed': s.isCompleted,
                          'source': s.source.index,
                        })
                    .toList(),
              );
        } catch (dbError) {
          debugPrint('user_schedules sync note: $dbError');
        }
      }

      // 📌 2. Pin "Schedule" to Favorited Tools list so it appears directly on Chat Screen!
      final targetUserId = user?.id ?? 'guest';
      final favKey = 'favorited_tools_$targetUserId';
      final existingFavRaw = prefs.getString(favKey);
      List<dynamic> favTools = [];
      if (existingFavRaw != null) {
        try {
          favTools = jsonDecode(existingFavRaw) as List<dynamic>;
        } catch (_) {
          favTools = [];
        }
      } else {
        // If first time, include the standard starters + Schedule at top!
        favTools = [
          {'title': 'Schedule', 'timeAdded': DateTime.now().toIso8601String()},
          {
            'title': _isGermanTarget
                ? 'German Learning Tasks'
                : '90-Day English Tasks',
            'timeAdded': DateTime.now().toIso8601String()
          },
          if (!_isGermanTarget) ...[
            {
              'title': '1-on-1 English Match',
              'timeAdded': DateTime.now()
                  .subtract(const Duration(minutes: 1))
                  .toIso8601String()
            },
            {
              'title': 'Voice Speaking Sprint',
              'timeAdded': DateTime.now()
                  .subtract(const Duration(minutes: 2))
                  .toIso8601String()
            },
          ],
        ];
      }

      final alreadyContainsSchedule =
          favTools.any((t) => t is Map && t['title'] == 'Schedule');
      if (!alreadyContainsSchedule) {
        favTools.insert(0, {
          'title': 'Schedule',
          'timeAdded': DateTime.now().toIso8601String(),
        });
      }
      await prefs.setString(favKey, jsonEncode(favTools));

      // Also set for guest fallback
      await prefs.setString('favorited_tools_guest', jsonEncode(favTools));

      // 🔔 3. Schedule Recurring Study Notification Alarm for all active alarms (Android only as requested)
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
        for (int i = 0; i < _onboardingRoutineItems.length; i++) {
          final item = _onboardingRoutineItems[i];
          if (item.hasAlarm) {
            final notifId = item.isStudySlot ? 7777 : (8000 + i);
            await PushNotificationService.scheduleDailyNotification(
              id: notifId,
              title: item.isStudySlot
                  ? (_isGermanTarget
                      ? '⏰ German Speaking Practice Time!'
                      : '⏰ English Speaking Practice Time!')
                  : '⏰ ${item.title}',
              body: item.isStudySlot
                  ? (_isGermanTarget
                      ? 'Time for your daily German learning session! Practice German and keep your streak strong! 🔥'
                      : 'Time for your daily English speaking session! Hop in, practice with friends and keep your streak strong! 🔥')
                  : (item.description ?? 'Scheduled routine reminder'),
              hour: item.startTime.hour,
              minute: item.startTime.minute,
              payload: 'tool_Schedule',
              isAlarm: true,
            );
          }
        }
      }
    } catch (e) {
      debugPrint('Cache onboarding note: $e');
    }
  }

  Future<void> _handleGoogleSignIn() async {
    setState(() {
      _isLoading = true;
      _loadingMessage = _isSignUpMode
          ? 'Connecting with Google...'
          : 'Signing into PoketMates with Google...';
      _errorMessage = null;
    });

    try {
      final prefs = await SharedPreferences.getInstance();
      if (_isSignUpMode) {
        await prefs.setBool('pending_signup_flow', true);
      } else {
        await prefs.setBool('pending_signup_flow', false);
      }
      setState(() => _isQuestionSheetMinimized = true);
      await _houseRiseController.forward();
      await _saveOnboardingChoicesLocally();
      if (!mounted) return;
      GoRouter.of(context).prepareAuthEvent();

      if (!kIsWeb &&
          kGoogleWebClientId.isNotEmpty &&
          (defaultTargetPlatform == TargetPlatform.android ||
              defaultTargetPlatform == TargetPlatform.iOS)) {
        // Native In-App Bottom Sheet Google Sign-In (no external Chrome browser!)
        if (!_googleSignInInitialized) {
          await GoogleSignIn.instance.initialize(
            clientId: defaultTargetPlatform == TargetPlatform.iOS &&
                    kGoogleIosClientId.isNotEmpty
                ? kGoogleIosClientId
                : null,
            serverClientId: kGoogleWebClientId,
          );
          _googleSignInInitialized = true;
        }
        final googleUser = await GoogleSignIn.instance.authenticate();
        final idToken = googleUser.authentication.idToken;
        if (idToken == null || idToken.isEmpty) {
          throw const AuthException(
              'Google Sign-In did not return an ID token.');
        }
        final res = await SupaFlow.client.auth.signInWithIdToken(
          provider: OAuthProvider.google,
          idToken: idToken,
        );
        final uid = res.user?.id;
        if (uid != null && mounted) {
          await _finishSocialAuthNavigation(uid);
        }
      } else {
        await SupaFlow.client.auth.signInWithOAuth(
          OAuthProvider.google,
          redirectTo: kIsWeb
              ? null
              : 'pocketmatesapp://pocketmatesapp.com/auth-callback',
        );
      }
    } on AuthException catch (e) {
      if (mounted) setState(() => _errorMessage = e.message);
    } catch (e) {
      if (mounted) setState(() => _errorMessage = 'Google Sign-In note: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _handleAppleSignIn() async {
    if (_isSignUpMode && !_agreedToTerms) {
      setState(() {
        _errorMessage =
            'Please accept the Terms of Service & Privacy Policy to continue.';
      });
      return;
    }
    setState(() {
      _isLoading = true;
      _loadingMessage = 'Connecting with Apple...';
      _errorMessage = null;
    });

    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('pending_signup_flow', _isSignUpMode);
      setState(() => _isQuestionSheetMinimized = true);
      await _houseRiseController.forward();
      await _saveOnboardingChoicesLocally();
      if (!mounted) return;
      GoRouter.of(context).prepareAuthEvent();

      final rawNonce = SupaFlow.client.auth.generateRawNonce();
      final hashedNonce = sha256.convert(utf8.encode(rawNonce)).toString();
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
        nonce: hashedNonce,
      );
      final idToken = credential.identityToken;
      if (idToken == null || idToken.isEmpty) {
        throw const AuthException('Apple Sign-In did not return an ID token.');
      }
      final res = await SupaFlow.client.auth.signInWithIdToken(
        provider: OAuthProvider.apple,
        idToken: idToken,
        nonce: rawNonce,
      );
      final uid = res.user?.id;
      if (uid != null && mounted) {
        await _finishSocialAuthNavigation(uid);
      }
    } on AuthException catch (e) {
      if (mounted) setState(() => _errorMessage = e.message);
    } catch (e) {
      if (mounted) setState(() => _errorMessage = 'Apple Sign-In note: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _finishSocialAuthNavigation(String uid) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('profile_setup_completed_$uid', true);
    await prefs.setBool('profile_setup_prompted_$uid', true);
    await PocketSavedAccountService.saveCurrentLoggedInUser();
    await PocketKidsService.loadKidProgressFromParentCloud();
    final isKid = await PocketKidsService.syncAndVerifyUserAccountType(uid);
    await _bgmPlayer?.stop();
    await PocketGameAudioService.instance.stop();
    if (!mounted) return;
    if (isKid) {
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const PocketPureKidsHomePage()),
        (route) => false,
      );
      return;
    }
    context.goNamedAuth(HomePageWidget.routeName, context.mounted);
  }

  Future<void> _handleEmailAuth() async {
    if (_isSignUpMode && !_useCustomPassword) {
      _passwordController.text = _generatedPassword;
    }
    if (!_loginFormKey.currentState!.validate()) return;
    if (_isSignUpMode && !_agreedToTerms) {
      setState(() {
        _errorMessage =
            'Please accept the Terms of Service & Privacy Policy to continue.';
      });
      return;
    }
    setState(() {
      _isLoading = true;
      _loadingMessage = _isSignUpMode
          ? 'Creating your account...'
          : 'Signing into PoketMates...';
      _errorMessage = null;
    });

    try {
      await _saveOnboardingChoicesLocally();
      if (!mounted) return;
      GoRouter.of(context).prepareAuthEvent();
      if (_isSignUpMode) {
        final cleanEmail = _emailController.text.trim();
        final rawPassword = _passwordController.text;
        final user = await authManager.createAccountWithEmail(
          context,
          cleanEmail,
          rawPassword,
        );
        if (user != null && mounted) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setBool('just_created_account_${user.uid}', true);
          await prefs.setString(
              'saved_pm_password_${cleanEmail.toLowerCase()}', rawPassword);
          await PocketSavedAccountService.saveCurrentLoggedInUser(
              password: rawPassword);
          setState(() {
            _loadingMessage = 'Account created! Starting profile setup...';
          });
          await Future.delayed(const Duration(milliseconds: 300));
          if (mounted) {
            context.goNamedAuth(
                ProfileCreateCustomWidget.routeName, context.mounted);
          }
        }
      } else {
        final cleanEmail = _emailController.text.trim();
        final rawPassword = _passwordController.text;
        final user = await authManager.signInWithEmail(
          context,
          cleanEmail,
          rawPassword,
        );
        if (user != null && mounted) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setBool('profile_setup_completed_${user.uid}', true);
          await prefs.setBool('profile_setup_prompted_${user.uid}', true);
          await prefs.remove('just_created_account_${user.uid}');
          await prefs.setString(
              'saved_pm_password_${cleanEmail.toLowerCase()}', rawPassword);
          await PocketSavedAccountService.saveCurrentLoggedInUser(
              password: rawPassword);

          // Restore paired kid profile progress from parent's cloud account
          await PocketKidsService.loadKidProgressFromParentCloud();

          final isKid = await PocketKidsService.syncAndVerifyUserAccountType(
              user.uid ?? '');
          if (isKid && mounted) {
            setState(() {
              _loadingMessage =
                  'Welcome to Kids Adventure! Opening your home...';
            });
            await Future.delayed(const Duration(milliseconds: 350));
            await _bgmPlayer?.stop();
            await PocketGameAudioService.instance.stop();
            if (mounted) {
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                    builder: (_) => const PocketPureKidsHomePage()),
                (route) => false,
              );
              return;
            }
          }
          setState(() {
            _loadingMessage = 'Welcome back! Opening your home...';
          });
          await Future.delayed(const Duration(milliseconds: 350));
          await _bgmPlayer?.stop();
          await PocketGameAudioService.instance.stop();
          if (mounted) {
            context.goNamedAuth(HomePageWidget.routeName, context.mounted);
          }
        }
      }
    } on AuthException catch (e) {
      if (mounted) setState(() => _errorMessage = e.message);
    } catch (e) {
      if (mounted) setState(() => _errorMessage = 'Auth failed: $e');
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  void _finishAsGuest() async {
    HapticFeedback.heavyImpact();
    setState(() => _isQuestionSheetMinimized = true);
    await _houseRiseController.forward();
    await Future.delayed(const Duration(milliseconds: 400));
    await _saveOnboardingChoicesLocally();
    _bgmPlayer?.stop();
    await PocketGameAudioService.instance.stop();
    if (mounted) {
      final lvl =
          PocketSyllabusRepository.resolveLevelFromText(_selectedEnglishLevel);
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (ctx) => _isGermanTarget
              ? GermanGeneratingSyllabusPage(
                  level: lvl,
                  nativeLanguage: _selectedNativeLanguage,
                  onContinue: () {
                    Navigator.of(ctx).pop();
                    _bgmPlayer?.stop();
                    PocketGameAudioService.instance.stop();
                    if (mounted) {
                      context.goNamed(HomePageWidget.routeName);
                    }
                  },
                )
              : PocketGeneratingSyllabusPage(
                  level: lvl,
                  nativeLanguage: _selectedNativeLanguage,
                  onContinue: () {
                    Navigator.of(ctx).pop();
                    _bgmPlayer?.stop();
                    PocketGameAudioService.instance.stop();
                    if (mounted) {
                      context.goNamed(HomePageWidget.routeName);
                    }
                  },
                ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _mode == WelcomeMode.onboarding
          ? const Color(0xFF0284C7)
          : const Color(0xFF080C16),
      resizeToAvoidBottomInset: false,
      floatingActionButton: _mode == WelcomeMode.signIn
          ? FutureBuilder<List<SavedLoginAccount>>(
              future: PocketSavedAccountService.getSavedAccounts(),
              builder: (context, snapshot) {
                final list = snapshot.data ?? [];
                if (list.isEmpty) return const SizedBox.shrink();
                return FloatingActionButton.extended(
                  heroTag: 'saved_accounts_fab',
                  backgroundColor: const Color(0xFFFFFC00),
                  foregroundColor: Colors.black,
                  elevation: 6,
                  icon: const Icon(Icons.manage_accounts_rounded, size: 20),
                  label: Text(
                    'Saved Accounts (${list.length})',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  onPressed: () {
                    HapticFeedback.mediumImpact();
                    PocketSavedAccountService.showLoginInfoBottomSheet(context);
                  },
                );
              },
            )
          : null,
      body: Stack(
        children: [
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: _buildCurrentModeWidget(),
          ),
          if (_isLoading)
            Positioned.fill(
              child: Container(
                color: Colors.black.withValues(alpha: 0.75),
                child: BackdropFilter(
                  filter: ui.ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                  child: Center(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 36),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 28, vertical: 26),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(
                          color:
                              const Color(0xFF10B981).withValues(alpha: 0.35),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.5),
                            blurRadius: 24,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(
                            width: 38,
                            height: 38,
                            child: CircularProgressIndicator(
                              strokeWidth: 3.0,
                              valueColor: AlwaysStoppedAnimation<Color>(
                                  Color(0xFF10B981)),
                            ),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            _loadingMessage ?? 'Connecting to Poket Mates...',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Please wait a moment...',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF94A3B8),
                              fontSize: 12.5,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildCurrentModeWidget() {
    switch (_mode) {
      case WelcomeMode.welcome:
        return _buildWelcomeScreen();
      case WelcomeMode.onboarding:
        return _buildOnboardingFlow();
      case WelcomeMode.signIn:
        return _buildSignInScreen();
    }
  }

  // =========================================================================
  // 1. WELCOME SCREEN (Initial Launch)
  // =========================================================================
  Widget _buildWelcomeScreen() {
    return Stack(
      key: const ValueKey('WelcomeScreen'),
      children: [
        // Ambient soft radial gradient in center - fills full screen edge-to-edge
        Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(
              gradient: RadialGradient(
                center: Alignment(0, -0.2),
                radius: 0.85,
                colors: [
                  Color(0xFF0F172A),
                  Color(0xFF080C16),
                ],
              ),
            ),
          ),
        ),

        // Safe area content
        SafeArea(
          child: Stack(
            children: [
              // Top Controls: Mute/Unmute Audio
              Positioned(
                top: 12,
                right: 16,
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.4),
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: _toggleAudioMute,
                    icon: Icon(
                      _isAudioMuted
                          ? Icons.volume_off_rounded
                          : Icons.volume_up_rounded,
                      color: _isAudioMuted
                          ? Colors.white38
                          : const Color(0xFFFACC15),
                      size: 22,
                    ),
                    tooltip: _isAudioMuted ? 'Unmute BGM' : 'Mute BGM',
                  ),
                ),
              ),

              // Main Center Content
              Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 28.0, vertical: 20.0),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const SizedBox(height: 20),

                        // Minimal Floating Starter Avatar
                        Center(
                          child: AnimatedBuilder(
                            animation: _floatAnimation,
                            builder: (context, child) {
                              return Transform.translate(
                                offset: Offset(0, _floatAnimation.value),
                                child: child,
                              );
                            },
                            child: _buildStarterAvatar(size: 110),
                          ),
                        ),

                        const SizedBox(height: 28),

                        // App Title
                        Text(
                          'Poket Mates',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 38,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Tagline
                        Text(
                          'Your interactive English speaking world.\nBuild your home, talk daily, unlock fluency.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            color: const Color(0xFF94A3B8),
                            fontSize: 14.5,
                            height: 1.45,
                          ),
                        ),

                        const SizedBox(height: 26),

                        // Minimal Feature Badges
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            _buildFeaturePill('🏡 Level 1 Home'),
                            _buildFeaturePill('🗣️ Voice Practice'),
                            _buildFeaturePill('🔥 Daily Streaks'),
                          ],
                        ),

                        const SizedBox(height: 40),

                        // PRIMARY CTA: "GET STARTED"
                        _buildDuolingoButton(
                          label: 'GET STARTED',
                          backgroundColor: const Color(0xFF10B981),
                          shadowColor: const Color(0xFF059669),
                          textColor: Colors.white,
                          onPressed: () {
                            HapticFeedback.heavyImpact();
                            setState(() {
                              _mode = WelcomeMode.onboarding;
                              _currentStep = 0;
                            });
                            _speakStepPrompt(0);
                          },
                        ),

                        const SizedBox(height: 14),

                        // SECONDARY CTA: "I ALREADY HAVE AN ACCOUNT"
                        _buildDuolingoOutlineButton(
                          label: 'I ALREADY HAVE AN ACCOUNT',
                          onPressed: () {
                            HapticFeedback.lightImpact();
                            setState(() {
                              _isSignUpMode = false;
                              _errorMessage = null;
                              _mode = WelcomeMode.signIn;
                            });
                          },
                        ),

                        const SizedBox(height: 14),

                        // 💡 Trial: Brand Philosophy Footnote (Why no 'C'?)
                        _buildWhyNoCFootnote(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildWhyNoCFootnote() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.08),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Why no "C"? ',
                style: GoogleFonts.inter(
                  color: const Color(0xFF94A3B8),
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
              RichText(
                text: TextSpan(
                  style: GoogleFonts.outfit(
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.8,
                  ),
                  children: [
                    const TextSpan(
                      text: 'PO',
                      style: TextStyle(color: Colors.white),
                    ),
                    TextSpan(
                      text: 'C',
                      style: TextStyle(
                        color: const Color(0xFFEF4444),
                        decoration: TextDecoration.lineThrough,
                        decorationColor: const Color(0xFFEF4444),
                        decorationThickness: 2.2,
                      ),
                    ),
                    const TextSpan(
                      text: 'KET MATES',
                      style: TextStyle(color: Color(0xFFF59E0B)),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 3),
          Text(
            'No Comparison • No Criticism • Only Confidence',
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: const Color(0xFFCBD5E1),
              fontSize: 10.5,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.2,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturePill(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B).withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Text(
        text,
        style: GoogleFonts.inter(
          color: const Color(0xFFE2E8F0),
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  // =========================================================================
  // 2. DUOLINGO-STYLE ONBOARDING FLOW WITH INTERACTIVE HOUSE & CLOUDS
  // =========================================================================
  Widget _buildOnboardingFlow() {
    final double progress = (_currentStep + 1) / _totalSteps;

    return LayoutBuilder(
      key: const ValueKey('OnboardingFlow'),
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final h = constraints.maxHeight;

        return Stack(
          clipBehavior: Clip.none,
          children: [
            // 🏡 1. Full-Screen Interactive House & Living World (Zoom & Pan)
            Positioned.fill(
              child: _buildInteractiveHouseWorld(w, h),
            ),

            // ☁️ 2. Puffy Cloud Parting Reveal Layer
            Positioned.fill(
              child: _buildCloudOverlay(w, h),
            ),

            // 🌟 3. Top Navigation & Progress Bar
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 16.0, vertical: 8.0),
                  child: Row(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.5),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          onPressed: _prevStep,
                          icon: const Icon(Icons.arrow_back_ios_new_rounded,
                              color: Colors.white, size: 18),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: LinearProgressIndicator(
                            value: progress,
                            minHeight: 12,
                            backgroundColor:
                                const Color(0xFF27272A).withValues(alpha: 0.8),
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              Color(0xFF58CC02),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      // Camera Center Button (re-focus on house)
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.5),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          tooltip: 'Focus on House',
                          onPressed: () {
                            HapticFeedback.selectionClick();
                            _resetHouseCamera(w, h);
                          },
                          icon: const Icon(Icons.home_rounded,
                              color: Color(0xFF38BDF8), size: 20),
                        ),
                      ),
                      const SizedBox(width: 6),
                      // Audio Mute Button
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.5),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          onPressed: _toggleAudioMute,
                          icon: Icon(
                            _isAudioMuted
                                ? Icons.volume_off_rounded
                                : Icons.volume_up_rounded,
                            color: _isAudioMuted
                                ? Colors.white38
                                : const Color(0xFFFACC15),
                            size: 20,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // 📋 4. Floating Question Card in the Sky (Above the House)
            Positioned(
              top: MediaQuery.of(context).padding.top + 52,
              left: 16,
              right: 16,
              child: _buildFloatingQuestionCard(w, h),
            ),
          ],
        );
      },
    );
  }

  Widget _buildInteractiveHouseWorld(double w, double h) {
    const double worldW = 1200.0;
    const double worldH = 1600.0;
    const double houseW = 420.0;
    const double houseH = 380.0;
    const double groundY = 920.0;
    final double houseLeft = (worldW - houseW) / 2; // 390.0
    final double houseTop = groundY - 14.0 - houseH; // 526.0

    final minScale = math.max(w / worldW, h / worldH);
    const maxScale = 3.5;

    if (!_hasInitializedTransform && w > 0 && h > 0) {
      _hasInitializedTransform = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _resetHouseCamera(w, h);
      });
    }

    return InteractiveViewer(
      transformationController: _transformationController,
      minScale: minScale,
      maxScale: maxScale,
      boundaryMargin: EdgeInsets.zero,
      constrained: false,
      clipBehavior: Clip.hardEdge,
      child: SizedBox(
        width: worldW,
        height: worldH,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // 1. Scenic 2D Living Landscape Painter (Sky, Mountains, Waterfall, Rolling Green Foothills, Sun, Birds)
            Positioned.fill(
              child: AnimatedBuilder(
                animation: _ambientController,
                builder: (context, _) {
                  return CustomPaint(
                    painter: CitadelScenicLandscapePainter(
                      isDamaged: false,
                      groundBaseY: groundY,
                      isNight: false,
                      isDay90: false,
                      ambientProg: _ambientController.value,
                      isPresident: false,
                    ),
                  );
                },
              ),
            ),

            // 2. The Level 1 House with Celebratory Rise Animation
            Positioned(
              left: houseLeft,
              top: houseTop,
              width: houseW,
              height: houseH,
              child: AnimatedBuilder(
                animation: _houseRiseAnimation,
                builder: (context, child) {
                  return Transform.translate(
                    offset: Offset(0, -_houseRiseAnimation.value * 34.0),
                    child: Transform.scale(
                      scale: 1.0 + (_houseRiseAnimation.value * 0.12),
                      child: child,
                    ),
                  );
                },
                child: FlameEnglishHouseWidget(
                  currentDay: 1,
                  streak: 1,
                  isDamaged: false,
                  houseId: 'new_user_home',
                  paletteId: _selectedHousePalette,
                  showTestingControls: false,
                ),
              ),
            ),

            // 3. Chimney Smoke Puffs floating above the roof
            Positioned(
              top: houseTop - 28,
              left: 600.0 - 88,
              child: _buildChimneySmoke(),
            ),
            Positioned(
              top: houseTop - 28,
              left: 600.0 + 88 - 18,
              child: _buildChimneySmoke(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFloatingQuestionCard(double w, double h) {
    final topOffset = MediaQuery.of(context).padding.top + 52;
    final bottomPadding = MediaQuery.of(context).padding.bottom;
    final maxAvailableHeight = h - topOffset - bottomPadding - 16;

    final double cardMaxHeight =
        _isQuestionSheetMinimized ? 48.0 : maxAvailableHeight;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOutCubic,
      height: cardMaxHeight,
      decoration: BoxDecoration(
        color: const Color(0xE80F172A),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: Colors.white.withValues(alpha: 0.14),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.55),
            blurRadius: 24,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: BackdropFilter(
          filter: ui.ImageFilter.blur(sigmaX: 16, sigmaY: 16),
          child: Column(
            children: [
              // Minimal header bar / collapse toggle
              GestureDetector(
                onTap: () {
                  HapticFeedback.selectionClick();
                  setState(() =>
                      _isQuestionSheetMinimized = !_isQuestionSheetMinimized);
                },
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 14.0, vertical: 8.0),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2.5),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E293B),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                              color: Colors.white.withValues(alpha: 0.08)),
                        ),
                        child: Text(
                          '${_currentStep + 1}/$_totalSteps',
                          style: GoogleFonts.inter(
                            color: const Color(0xFFFACC15),
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        width: 36,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.3),
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      const Spacer(),
                      Icon(
                        _isQuestionSheetMinimized
                            ? Icons.keyboard_arrow_down_rounded
                            : Icons.keyboard_arrow_up_rounded,
                        color: Colors.white60,
                        size: 18,
                      ),
                    ],
                  ),
                ),
              ),

              if (!_isQuestionSheetMinimized)
                Expanded(
                  child: PageView(
                    controller: _pageController,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      _buildStep0Greeting(),
                      _buildStep1TargetLanguage(),
                      _buildStep2NativeLanguage(),
                      _buildStepLearnerTrack(),
                      _buildStepPreferredStudyTime(),
                      _buildStepDailyCommitment(),
                      _buildStepScheduleReview(),
                      _buildStep6Notifications(),
                      _buildStep7StreakAndPromiseCombined(),
                      _buildStep10StartingPath(),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCloudOverlay(double w, double h) {
    return AnimatedBuilder(
      animation: _cloudRevealController,
      builder: (context, _) {
        final val = _cloudRevealController.value;
        if (val >= 1.0) {
          return const SizedBox.shrink();
        }

        final curve = Curves.easeInOutCubic.transform(val);
        final opacity = (1.0 - curve).clamp(0.0, 1.0);
        final leftOffset = -w * 1.15 * curve;
        final rightOffset = w * 1.15 * curve;

        return IgnorePointer(
          ignoring: val > 0.3,
          child: Opacity(
            opacity: opacity,
            child: Stack(
              children: [
                AnimatedBuilder(
                  animation: _ambientController,
                  builder: (context, _) {
                    final floatY =
                        math.sin(_ambientController.value * 2 * math.pi) * 8.0;

                    return Stack(
                      children: [
                        // Left Cloud Mass
                        Positioned(
                          left: leftOffset,
                          top: floatY,
                          width: w * 0.95,
                          height: h * 0.65,
                          child: CustomPaint(
                            painter: FluffyCloudClusterPainter(isLeft: true),
                          ),
                        ),

                        // Right Cloud Mass
                        Positioned(
                          right: -rightOffset,
                          top: -floatY,
                          width: w * 0.95,
                          height: h * 0.65,
                          child: CustomPaint(
                            painter: FluffyCloudClusterPainter(isLeft: false),
                          ),
                        ),
                      ],
                    );
                  },
                ),

                // Center Dream Mystery Badge
                if (val < 0.2)
                  Center(
                    child: Container(
                      margin: EdgeInsets.only(bottom: h * 0.25),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: Colors.white.withValues(alpha: 0.25)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.3),
                            blurRadius: 12,
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('☁️', style: TextStyle(fontSize: 18)),
                          const SizedBox(width: 8),
                          Text(
                            'Your Home is hidden behind the clouds...',
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildChimneySmoke() {
    return AnimatedBuilder(
      animation: _ambientController,
      builder: (context, _) {
        final dy = math.sin(_ambientController.value * 2 * math.pi) * 4.0;
        return Transform.translate(
          offset: Offset(0, dy),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 10,
                height: 10,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.25),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(height: 5),
              Container(
                width: 14,
                height: 14,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.4),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(height: 5),
              Container(
                width: 18,
                height: 18,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.6),
                  shape: BoxShape.circle,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // --- Step 0: Welcome Greeting ---
  Widget _buildStep0Greeting() {
    return _buildStepContainer(
      title: "Why no 'C' in POKET? 🤔",
      mascotHint:
          "We dropped the 'C' because real speaking doesn't need pressure!",
      child: const WhyNoCWidget(),
      onContinue: _nextStep,
      buttonText: "START WITH CONFIDENCE ➔",
    );
  }

  // --- Step 1: Target Language (Asked BEFORE Native Language) ---
  Widget _buildStep1TargetLanguage() {
    final targets = [
      {
        'code': 'English',
        'title': 'English 🇬🇧',
        'subtitle': '90-Day Spoken English Mastery, Phonics & Real Fluency',
        'badge': 'POPULAR',
        'color': const Color(0xFF10B981),
        'flag': '🇬🇧',
      },
      {
        'code': 'German',
        'title': 'Deutsch (German) 🇩🇪',
        'subtitle':
            '90-Day German A1 → B2: Alphabet (Ä, Ö, Ü, ß), Speaking & Cases',
        'badge': 'SEPARATE TRACK',
        'color': const Color(0xFF38BDF8),
        'flag': '🇩🇪',
      },
      {
        'code': 'Arabic',
        'title': 'Arabic (العربية) 🇸🇦',
        'subtitle':
            '90-Day Alif-Baa (28 Letters), فَعَلَ Verbs & Spoken Gulf Arabic',
        'badge': 'NEW TRACK',
        'color': const Color(0xFF34D399),
        'flag': '🇸🇦',
      },
      {
        'code': 'PSC',
        'title': 'Kerala PSC 🏛️',
        'subtitle':
            '90-Day LDC / LGS / Degree PYQs, Maths, Malayalam & Memory Codes',
        'badge': 'KERALA PSC',
        'color': const Color(0xFFF59E0B),
        'flag': '🏛️',
      },
    ];

    void selectTarget(String code) {
      HapticFeedback.selectionClick();
      setState(() {
        _selectedTargetLanguage = code;
        if (code == 'English' && _selectedNativeLanguage == 'English') {
          _selectedNativeLanguage = 'Malayalam';
          PocketLanguageService.setNativeLanguage('Malayalam');
        }
        _selectedEnglishLevel = _englishLevels.first['title']!;
        _generateOnboardingRoutine();
      });
      PocketLearningTrackService.setTrack(
        code == 'German'
            ? PocketLearningTrackService.trackGerman
            : (code == 'PSC'
                ? PocketLearningTrackService.trackPsc
                : (code == 'Arabic'
                    ? PocketLearningTrackService.trackArabic
                    : PocketLearningTrackService.trackEnglish)),
      );
    }

    return _buildStepContainer(
      title: 'Which language to learn?',
      mascotHint:
          'Choose English, German, Arabic or Kerala PSC first. Next, select your Mother Tongue!',
      child: Column(
        children: targets.map((t) {
          final code = t['code'] as String;
          final isSelected = _selectedTargetLanguage == code;
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: _buildOptionCard(
              title: t['title'] as String,
              subtitle: t['subtitle'] as String,
              badge: t['badge'] as String,
              badgeColor: t['color'] as Color,
              leadingEmoji: t['flag'] as String,
              isSelected: isSelected,
              onTap: () => selectTarget(code),
            ),
          );
        }).toList(),
      ),
      onContinue: _nextStep,
      buttonText: 'CONTINUE',
    );
  }

  // --- Step 2: Native Language ---
  Widget _buildStep2NativeLanguage() {
    final q = _langSearchQuery.trim().toLowerCase();
    final filteredLangs = q.isEmpty
        ? _nativeLanguages
        : _nativeLanguages
            .where((l) =>
                l['code']!.toLowerCase().contains(q) ||
                l['name']!.toLowerCase().contains(q))
            .toList();

    return _buildStepContainer(
      title: 'What is your native language?',
      mascotHint: _isGermanTarget
          ? 'Learning 🇩🇪 German! Pick your mother tongue so every German explanation & meaning is shown in your own language.'
          : 'Select your native language so all daily explanations, phonics, and grammar hints are personalized for you.',
      scrollable: false,
      child: Column(
        children: [
          TextField(
            onChanged: (val) => setState(() => _langSearchQuery = val),
            style: GoogleFonts.inter(color: Colors.white, fontSize: 13.5),
            decoration: InputDecoration(
              hintText: 'Search language (e.g. Dari, Pashto, Hindi, Tamil...)',
              hintStyle: GoogleFonts.inter(color: Colors.white38, fontSize: 12.5),
              prefixIcon: const Icon(Icons.search_rounded,
                  color: Color(0xFFFFD700), size: 19),
              suffixIcon: _langSearchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close_rounded,
                          color: Colors.white54, size: 18),
                      onPressed: () => setState(() => _langSearchQuery = ''),
                    )
                  : null,
              filled: true,
              fillColor: const Color(0xFF0F172A),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                    color: Colors.white.withValues(alpha: 0.14)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(
                    color: Colors.white.withValues(alpha: 0.14)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide:
                    const BorderSide(color: Color(0xFFFFD700), width: 1.4),
              ),
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.zero,
              physics: const BouncingScrollPhysics(),
              itemCount: filteredLangs.length,
              separatorBuilder: (_, __) => const SizedBox(height: 6),
              itemBuilder: (context, index) {
                final lang = filteredLangs[index];
                final isSelected = _selectedNativeLanguage == lang['code'];
                return _buildOptionCard(
                  title: lang['name']!,
                  leadingEmoji: lang['flag'],
                  isSelected: isSelected,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    final code = lang['code']!;
                    setState(() {
                      _selectedNativeLanguage = code;
                      _selectedEnglishLevel = _englishLevels.first['title']!;
                    });
                    PocketLanguageService.setNativeLanguage(code);
                  },
                );
              },
            ),
          ),
        ],
      ),
      onContinue: _nextStep,
      buttonText: 'CONTINUE',
    );
  }

  // --- Step 3: Learner Track Choice (Adult 9+ vs Kids Up to 8) ---
  Widget _buildStepLearnerTrack() {
    final trans = PocketLanguageService.getTargetLearnerTypeTranslations(
      _selectedNativeLanguage,
      isGerman: _isGermanTarget,
    );
    return _buildStepContainer(
      title: trans['title'] ?? 'Who is learning $_targetLabel?',
      mascotHint: trans['subtitle'] ??
          'Choose the personalized track suited for your learning journey.',
      child: Column(
        children: [
          // Option 1: 🚀 English Mastery (9+ Years)
          GestureDetector(
            onTap: () async {
              HapticFeedback.selectionClick();
              await PocketKidsService.activateAdultAccount();
              _nextStep();
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              margin: const EdgeInsets.only(bottom: 14),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFFF59E0B).withValues(alpha: 0.22),
                    const Color(0xFF1E293B),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFFFFD700).withValues(alpha: 0.8),
                  width: 1.6,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF59E0B).withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    alignment: Alignment.center,
                    child: const Text('🚀', style: TextStyle(fontSize: 26)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            Text(
                              trans['adultTitle'] ??
                                  '$_targetLabel Mastery (9+ Years)',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF59E0B)
                                    .withValues(alpha: 0.25),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                trans['adultBadge'] ?? '9+ YEARS',
                                style: GoogleFonts.outfit(
                                  color: const Color(0xFFFFD700),
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          trans['adultDesc'] ?? '',
                          style: GoogleFonts.inter(
                            color: const Color(0xFF94A3B8),
                            fontSize: 11,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded,
                      color: Color(0xFFFFD700), size: 15),
                ],
              ),
            ),
          ),

          // Option 2: 🧸 Junior Explorer (Kids Up to 8)
          GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              _bgmPlayer?.stop();
              PocketKidsOnboardingPage.launch(context, initialAgeGroup: '6-8');
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFF0284C7).withValues(alpha: 0.25),
                    const Color(0xFF0F172A),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFF38BDF8).withValues(alpha: 0.8),
                  width: 1.6,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 50,
                    height: 50,
                    decoration: BoxDecoration(
                      color: const Color(0xFF38BDF8).withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    alignment: Alignment.center,
                    child: const Text('🧸', style: TextStyle(fontSize: 26)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Wrap(
                          crossAxisAlignment: WrapCrossAlignment.center,
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            Text(
                              trans['kidsTitle'] ??
                                  'Kids (Up to 8) - Junior Explorer',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 2),
                              decoration: BoxDecoration(
                                color: const Color(0xFF38BDF8)
                                    .withValues(alpha: 0.25),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                trans['kidsBadge'] ?? 'UP TO 8 KIDS',
                                style: GoogleFonts.outfit(
                                  color: const Color(0xFF38BDF8),
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          trans['kidsDesc'] ?? '',
                          style: GoogleFonts.inter(
                            color: const Color(0xFF94A3B8),
                            fontSize: 11,
                            height: 1.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_forward_ios_rounded,
                      color: Color(0xFF38BDF8), size: 15),
                ],
              ),
            ),
          ),
        ],
      ),
      onContinue: () async {
        await PocketKidsService.activateAdultAccount();
        _nextStep();
      },
      buttonText: 'CONTINUE ➔',
    );
  }

  // --- Step 7: Preferred Study Time Slot (+ Custom Clock UI as First Priority) ---
  Widget _buildStepPreferredStudyTime() {
    final currentTOD =
        _customStudyTimeOfDay ?? const TimeOfDay(hour: 20, minute: 0);
    final rawHour = currentTOD.hour;
    final rawMinute = currentTOD.minute;
    final isPM = rawHour >= 12;
    final displayHour12 =
        rawHour == 0 ? 12 : (rawHour > 12 ? rawHour - 12 : rawHour);
    final hourStr = displayHour12.toString().padLeft(2, '0');
    final minStr = rawMinute.toString().padLeft(2, '0');
    final periodStr = isPM ? 'PM' : 'AM';
    final formattedTime = '$hourStr:$minStr $periodStr';

    void updateTime(int newHour24, int newMin) {
      HapticFeedback.selectionClick();
      final clampedMin = (newMin % 60 + 60) % 60;
      final clampedHour = (newHour24 % 24 + 24) % 24;
      setState(() {
        _customStudyTimeOfDay =
            TimeOfDay(hour: clampedHour, minute: clampedMin);
        _selectedStudyTimeSlot = 'Custom';
        _generateOnboardingRoutine();
      });
    }

    void stepHour(int delta) {
      updateTime(rawHour + delta, rawMinute);
    }

    void stepMinute(int delta) {
      updateTime(rawHour, rawMinute + delta);
    }

    void togglePeriod(bool toPM) {
      if (toPM && !isPM) {
        updateTime(rawHour + 12, rawMinute);
      } else if (!toPM && isPM) {
        updateTime(rawHour - 12, rawMinute);
      }
    }

    return _buildStepContainer(
      title: 'When do you prefer to practice?',
      mascotHint:
          'Set your ideal daily $_targetLabel speaking time. Tap the clock steppers or presets below to customize!',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // ⏰ Main Interactive Clock Card (First Priority!)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0F172A), Color(0xFF131D2E)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: const Color(0xFF10B981).withValues(alpha: 0.5),
                width: 1.6,
              ),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF10B981).withValues(alpha: 0.2),
                  blurRadius: 18,
                  offset: const Offset(0, 6),
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.4),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              children: [
                // Top Tag
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.alarm_on_rounded,
                            color: Color(0xFF10B981), size: 18),
                        const SizedBox(width: 6),
                        Text(
                          'PRACTICE CLOCK',
                          style: GoogleFonts.outfit(
                            color: const Color(0xFF10B981),
                            fontSize: 12,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color(0xFF10B981).withValues(alpha: 0.4),
                          width: 0.8,
                        ),
                      ),
                      child: Text(
                        'DAILY ALARM ACTIVE',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFF10B981),
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // Digital Clock Display with Stepper Taps
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Hour Stepper
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        InkWell(
                          borderRadius: BorderRadius.circular(8),
                          onTap: () => stepHour(1),
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E293B),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.1),
                              ),
                            ),
                            child: const Icon(
                              Icons.keyboard_arrow_up_rounded,
                              color: Color(0xFF10B981),
                              size: 22,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        GestureDetector(
                          onTap: () async {
                            HapticFeedback.selectionClick();
                            final picked = await showTimePicker(
                              context: context,
                              initialTime: currentTOD,
                              builder: (context, child) => Theme(
                                data: Theme.of(context).copyWith(
                                  colorScheme: const ColorScheme.dark(
                                    primary: Color(0xFF10B981),
                                    surface: Color(0xFF1E293B),
                                    onSurface: Colors.white,
                                  ),
                                ),
                                child: child!,
                              ),
                            );
                            if (picked != null) {
                              setState(() {
                                _customStudyTimeOfDay = picked;
                                _selectedStudyTimeSlot = 'Custom';
                                _generateOnboardingRoutine();
                              });
                            }
                          },
                          child: Container(
                            width: 66,
                            height: 64,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: const Color(0xFF0B111E),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: const Color(0xFF10B981)
                                    .withValues(alpha: 0.6),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF10B981)
                                      .withValues(alpha: 0.15),
                                  blurRadius: 10,
                                ),
                              ],
                            ),
                            child: Text(
                              hourStr,
                              style: GoogleFonts.outfit(
                                fontSize: 34,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        InkWell(
                          borderRadius: BorderRadius.circular(8),
                          onTap: () => stepHour(-1),
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E293B),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.1),
                              ),
                            ),
                            child: const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: Color(0xFF10B981),
                              size: 22,
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Colon Divider
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      child: Text(
                        ':',
                        style: GoogleFonts.outfit(
                          fontSize: 34,
                          fontWeight: FontWeight.w900,
                          color: const Color(0xFF10B981),
                        ),
                      ),
                    ),

                    // Minute Stepper
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        InkWell(
                          borderRadius: BorderRadius.circular(8),
                          onTap: () => stepMinute(5),
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E293B),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.1),
                              ),
                            ),
                            child: const Icon(
                              Icons.keyboard_arrow_up_rounded,
                              color: Color(0xFF10B981),
                              size: 22,
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        GestureDetector(
                          onTap: () async {
                            HapticFeedback.selectionClick();
                            final picked = await showTimePicker(
                              context: context,
                              initialTime: currentTOD,
                              builder: (context, child) => Theme(
                                data: Theme.of(context).copyWith(
                                  colorScheme: const ColorScheme.dark(
                                    primary: Color(0xFF10B981),
                                    surface: Color(0xFF1E293B),
                                    onSurface: Colors.white,
                                  ),
                                ),
                                child: child!,
                              ),
                            );
                            if (picked != null) {
                              setState(() {
                                _customStudyTimeOfDay = picked;
                                _selectedStudyTimeSlot = 'Custom';
                                _generateOnboardingRoutine();
                              });
                            }
                          },
                          child: Container(
                            width: 66,
                            height: 64,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: const Color(0xFF0B111E),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: const Color(0xFF10B981)
                                    .withValues(alpha: 0.6),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFF10B981)
                                      .withValues(alpha: 0.15),
                                  blurRadius: 10,
                                ),
                              ],
                            ),
                            child: Text(
                              minStr,
                              style: GoogleFonts.outfit(
                                fontSize: 34,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 6),
                        InkWell(
                          borderRadius: BorderRadius.circular(8),
                          onTap: () => stepMinute(-5),
                          child: Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E293B),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.1),
                              ),
                            ),
                            child: const Icon(
                              Icons.keyboard_arrow_down_rounded,
                              color: Color(0xFF10B981),
                              size: 22,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(width: 14),

                    // AM / PM Segmented Switch
                    Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0B111E),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.12),
                        ),
                      ),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () => togglePeriod(false),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 150),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(
                                color: !isPM
                                    ? const Color(0xFF10B981)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                'AM',
                                style: GoogleFonts.inter(
                                  color: !isPM ? Colors.black : Colors.white60,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          InkWell(
                            borderRadius: BorderRadius.circular(10),
                            onTap: () => togglePeriod(true),
                            child: AnimatedContainer(
                              duration: const Duration(milliseconds: 150),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(
                                color: isPM
                                    ? const Color(0xFF10B981)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                'PM',
                                style: GoogleFonts.inter(
                                  color: isPM ? Colors.black : Colors.white60,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Quick minute nudges
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildTimeNudgeChip('-15m', () => stepMinute(-15)),
                    const SizedBox(width: 8),
                    _buildTimeNudgeChip('-5m', () => stepMinute(-5)),
                    const SizedBox(width: 8),
                    _buildTimeNudgeChip('+5m', () => stepMinute(5)),
                    const SizedBox(width: 8),
                    _buildTimeNudgeChip('+15m', () => stepMinute(15)),
                  ],
                ),
                const SizedBox(height: 12),

                // Direct Dial Helper
                InkWell(
                  onTap: () async {
                    HapticFeedback.selectionClick();
                    final picked = await showTimePicker(
                      context: context,
                      initialTime: currentTOD,
                      builder: (context, child) => Theme(
                        data: Theme.of(context).copyWith(
                          colorScheme: const ColorScheme.dark(
                            primary: Color(0xFF10B981),
                            surface: Color(0xFF1E293B),
                            onSurface: Colors.white,
                          ),
                        ),
                        child: child!,
                      ),
                    );
                    if (picked != null) {
                      setState(() {
                        _customStudyTimeOfDay = picked;
                        _selectedStudyTimeSlot = 'Custom';
                        _generateOnboardingRoutine();
                      });
                    }
                  },
                  borderRadius: BorderRadius.circular(20),
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.touch_app_rounded,
                            color: Color(0xFF38BDF8), size: 14),
                        const SizedBox(width: 5),
                        Text(
                          'Tap here to pick from full visual clock dial 🕒',
                          style: GoogleFonts.inter(
                            color: const Color(0xFF38BDF8),
                            fontSize: 11.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Preset Routine Slots Header
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 8),
            child: Text(
              'OR TAP A POPULAR TIME PRESET',
              style: GoogleFonts.outfit(
                color: const Color(0xFF94A3B8),
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.8,
              ),
            ),
          ),

          // Quick preset buttons
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildPresetSlotChip(
                label: 'Morning Focus',
                time: '7:30 AM',
                hour: 7,
                min: 30,
                icon: Icons.wb_sunny_rounded,
                color: const Color(0xFFF59E0B),
                currentHour: rawHour,
                currentMin: rawMinute,
              ),
              _buildPresetSlotChip(
                label: 'After Lunch',
                time: '1:30 PM',
                hour: 13,
                min: 30,
                icon: Icons.light_mode_rounded,
                color: const Color(0xFF06B6D4),
                currentHour: rawHour,
                currentMin: rawMinute,
              ),
              _buildPresetSlotChip(
                label: 'Evening Tea',
                time: '6:30 PM',
                hour: 18,
                min: 30,
                icon: Icons.coffee_rounded,
                color: const Color(0xFFEC4899),
                currentHour: rawHour,
                currentMin: rawMinute,
              ),
              _buildPresetSlotChip(
                label: 'Prime Night',
                time: '8:00 PM',
                hour: 20,
                min: 0,
                icon: Icons.nights_stay_rounded,
                color: const Color(0xFF10B981),
                currentHour: rawHour,
                currentMin: rawMinute,
              ),
              _buildPresetSlotChip(
                label: 'Late Night',
                time: '10:00 PM',
                hour: 22,
                min: 0,
                icon: Icons.bedtime_rounded,
                color: const Color(0xFFA855F7),
                currentHour: rawHour,
                currentMin: rawMinute,
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Active Schedule Banner
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF10B981).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFF10B981).withValues(alpha: 0.3),
              ),
            ),
            child: Row(
              children: [
                const Icon(Icons.check_circle_rounded,
                    color: Color(0xFF10B981), size: 18),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Daily Speaking Session: $formattedTime ($_selectedDailyGoalMins mins)',
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      onContinue: _nextStep,
      buttonText: 'CONTINUE',
    );
  }

  Widget _buildTimeNudgeChip(String label, VoidCallback onTap) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.1),
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.inter(
            color: const Color(0xFF94A3B8),
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildPresetSlotChip({
    required String label,
    required String time,
    required int hour,
    required int min,
    required IconData icon,
    required Color color,
    required int currentHour,
    required int currentMin,
  }) {
    final isSelected = currentHour == hour && currentMin == min;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: () {
        HapticFeedback.selectionClick();
        setState(() {
          _customStudyTimeOfDay = TimeOfDay(hour: hour, minute: min);
          _selectedStudyTimeSlot = 'Custom';
          _generateOnboardingRoutine();
        });
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? color.withValues(alpha: 0.22)
              : const Color(0xFF141416),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? color : const Color(0xFF27272A),
            width: isSelected ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: isSelected ? color : Colors.white54, size: 15),
            const SizedBox(width: 6),
            Text(
              '$label ($time)',
              style: GoogleFonts.inter(
                color: isSelected ? Colors.white : Colors.white70,
                fontSize: 11.5,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Step 8: Daily Study Commitment Duration ---
  Widget _buildStepDailyCommitment() {
    return _buildStepContainer(
      title: 'Daily Language Learning Commitment',
      mascotHint:
          'How much time can you comfortably dedicate to $_targetLabel practice daily?',
      child: ListView.separated(
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        itemCount: _dailyCommitments.length,
        separatorBuilder: (_, __) => const SizedBox(height: 8),
        itemBuilder: (context, index) {
          final c = _dailyCommitments[index];
          final minutes = c['minutes'] as int;
          final isSelected = _selectedDailyGoalMins == minutes;

          return _buildOptionCard(
            title: c['label'] as String,
            subtitle: c['desc'] as String,
            badge: c['badge'] as String?,
            badgeColor: c['badgeColor'] as Color?,
            leadingIcon: c['icon'] as IconData,
            isSelected: isSelected,
            onTap: () {
              HapticFeedback.selectionClick();
              setState(() {
                _selectedDailyGoalMins = minutes;
                _generateOnboardingRoutine();
              });
            },
          );
        },
      ),
      onContinue: _nextStep,
      buttonText: 'CONTINUE',
    );
  }

  // --- Step 9: Schedule Screen (Full Day Routine Review) ---
  // --- Step 9: Schedule Screen (Full Day Routine Review) ---
  Widget _buildStepScheduleReview() {
    return _buildStepContainer(
      title: 'Full-Day Routine Schedule',
      mascotHint:
          'Tap any routine activity or ✏️ to customize its time, name, or alarm. Alarms sync directly to your Schedule Tool!',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Top Action Row - Responsive & Minimal
          Row(
            children: [
              Expanded(
                child: Text(
                  'ROUTINE SCHEDULE',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF94A3B8),
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.8,
                  ),
                ),
              ),
              // + Add Slot button
              InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  HapticFeedback.selectionClick();
                  _showEditRoutineItemModal(context, null, -1);
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFF10B981).withValues(alpha: 0.4),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.add_rounded,
                          color: Color(0xFF10B981), size: 14),
                      const SizedBox(width: 3),
                      Text(
                        'Add Slot',
                        style: GoogleFonts.inter(
                          color: const Color(0xFF10B981),
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 6),
              // Shuffle Preset button
              InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: () {
                  HapticFeedback.mediumImpact();
                  setState(() {
                    _routineVariationIndex++;
                    _generateOnboardingRoutine();
                  });
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFF38BDF8).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: const Color(0xFF38BDF8).withValues(alpha: 0.35),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.shuffle_rounded,
                          color: Color(0xFF38BDF8), size: 13),
                      const SizedBox(width: 4),
                      Text(
                        'Shuffle',
                        style: GoogleFonts.inter(
                          color: const Color(0xFF38BDF8),
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Routine Cards List
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _onboardingRoutineItems.length,
            itemBuilder: (context, index) {
              final item = _onboardingRoutineItems[index];
              return _buildOnboardingScheduleCard(item, index);
            },
          ),
        ],
      ),
      onContinue: _handleConfirmSchedule,
      buttonText: 'CONFIRM SCHEDULE',
    );
  }

  // 💾 Handle schedule confirmation: syncs to Schedule Tool & pins favorite on Chat & Home!
  Future<void> _handleConfirmSchedule() async {
    HapticFeedback.mediumImpact();
    try {
      final prefs = await SharedPreferences.getInstance();
      final user = SupaFlow.client.auth.currentUser;
      final scheduleItems =
          _onboardingRoutineItems.map((e) => e.toScheduleItem()).toList();
      final scheduleJson =
          jsonEncode(scheduleItems.map((item) => item.toJson()).toList());

      // 1. Save schedule for user and guest fallbacks
      if (user != null) {
        await prefs.setString('schedule_${user.id}', scheduleJson);
      }
      await prefs.setString('schedule_guest', scheduleJson);
      await prefs.setString('schedule_default', scheduleJson);

      // 2. Sync to Supabase user_schedules
      if (user != null && scheduleItems.isNotEmpty) {
        try {
          await SupaFlow.client.from('user_schedules').upsert(
                scheduleItems
                    .map((s) => {
                          'id': s.id,
                          'user_id': user.id,
                          'title': s.title,
                          'start_time': s.startTime.toIso8601String(),
                          'end_time': s.endTime.toIso8601String(),
                          'color':
                              '0x${s.color.toARGB32().toRadixString(16).padLeft(8, '0')}',
                          'is_completed': s.isCompleted,
                          'source': s.source.index,
                        })
                    .toList(),
              );
        } catch (dbError) {
          debugPrint('user_schedules sync note: $dbError');
        }
      }

      // 3. Pin "Schedule" to Favorited Tools list for user and guest fallbacks
      final targetUserId = user?.id ?? 'guest';
      final favKey = 'favorited_tools_$targetUserId';
      final existingFavRaw =
          prefs.getString(favKey) ?? prefs.getString('favorited_tools_guest');
      List<dynamic> favTools = [];
      if (existingFavRaw != null) {
        try {
          favTools = jsonDecode(existingFavRaw) as List<dynamic>;
        } catch (_) {
          favTools = [];
        }
      } else {
        favTools = [
          {'title': 'Schedule', 'timeAdded': DateTime.now().toIso8601String()},
          {
            'title': _isGermanTarget
                ? 'German Learning Tasks'
                : '90-Day English Tasks',
            'timeAdded': DateTime.now().toIso8601String()
          },
          if (!_isGermanTarget) ...[
            {
              'title': '1-on-1 English Match',
              'timeAdded': DateTime.now()
                  .subtract(const Duration(minutes: 1))
                  .toIso8601String()
            },
            {
              'title': 'Voice Speaking Sprint',
              'timeAdded': DateTime.now()
                  .subtract(const Duration(minutes: 2))
                  .toIso8601String()
            },
          ],
        ];
      }

      final alreadyContainsSchedule =
          favTools.any((t) => t is Map && t['title'] == 'Schedule');
      if (!alreadyContainsSchedule) {
        favTools.insert(0, {
          'title': 'Schedule',
          'timeAdded': DateTime.now().toIso8601String(),
        });
      }
      await prefs.setString(favKey, jsonEncode(favTools));
      await prefs.setString('favorited_tools_guest', jsonEncode(favTools));
      if (user != null) {
        await prefs.setString(
            'favorited_tools_${user.id}', jsonEncode(favTools));
      }

      // 4. Schedule Alarms for all routine items where hasAlarm == true! (Android only as requested)
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
        for (int i = 0; i < _onboardingRoutineItems.length; i++) {
          final item = _onboardingRoutineItems[i];
          if (item.hasAlarm) {
            final notifId = item.isStudySlot ? 7777 : (8000 + i);
            await PushNotificationService.scheduleDailyNotification(
              id: notifId,
              title: item.isStudySlot
                  ? (_isGermanTarget
                      ? '⏰ German Speaking Practice Time!'
                      : '⏰ English Speaking Practice Time!')
                  : '⏰ ${item.title}',
              body: item.isStudySlot
                  ? (_isGermanTarget
                      ? 'Time for your daily German learning session! Practice German and keep your streak strong! 🔥'
                      : 'Time for your daily English speaking session! Hop in, practice with friends and keep your streak strong! 🔥')
                  : (item.description ?? 'Scheduled routine reminder'),
              hour: item.startTime.hour,
              minute: item.startTime.minute,
              payload: 'tool_Schedule',
              isAlarm: true,
            );
          }
        }
      }
    } catch (e) {
      debugPrint('Error confirming schedule: $e');
    }

    _nextStep();
  }

  // ✏️ Edit or Add Routine Activity Modal Bottom Sheet
  void _showEditRoutineItemModal(
      BuildContext context, OnboardingRoutineItem? existingItem, int index) {
    HapticFeedback.mediumImpact();
    final isNew = existingItem == null;
    final titleController =
        TextEditingController(text: isNew ? '' : existingItem.title);
    final descController = TextEditingController(
        text: isNew ? '' : (existingItem.description ?? ''));

    final now = DateTime.now();
    DateTime startDT = isNew
        ? DateTime(now.year, now.month, now.day, 17, 0)
        : existingItem.startTime;
    DateTime endDT = isNew
        ? DateTime(now.year, now.month, now.day, 18, 0)
        : existingItem.endTime;
    bool hasAlarm = isNew ? true : existingItem.hasAlarm;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF131722),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (modalContext, setModalState) {
            String formatDT(DateTime dt) {
              final h = dt.hour;
              final m = dt.minute;
              final p = h >= 12 ? 'PM' : 'AM';
              final h12 = h == 0 ? 12 : (h > 12 ? h - 12 : h);
              return '${h12.toString().padLeft(2, '0')}:${m.toString().padLeft(2, '0')} $p';
            }

            return Padding(
              padding: EdgeInsets.only(
                left: 20,
                right: 20,
                top: 20,
                bottom: MediaQuery.of(modalContext).viewInsets.bottom + 24,
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Handle Bar
                    Center(
                      child: Container(
                        width: 40,
                        height: 4,
                        decoration: BoxDecoration(
                          color: Colors.white24,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          isNew
                              ? 'Add Routine Activity ➕'
                              : 'Edit Routine Activity ✏️',
                          style: GoogleFonts.outfit(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        IconButton(
                          icon: const Icon(Icons.close, color: Colors.white70),
                          onPressed: () => Navigator.pop(modalContext),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    // Title Field
                    TextField(
                      controller: titleController,
                      style:
                          GoogleFonts.inter(color: Colors.white, fontSize: 14),
                      decoration: InputDecoration(
                        labelText: 'Activity Name',
                        labelStyle:
                            GoogleFonts.inter(color: const Color(0xFF94A3B8)),
                        hintText: 'e.g., Morning Workout, Study, Dinner',
                        hintStyle: GoogleFonts.inter(color: Colors.white38),
                        filled: true,
                        fillColor: const Color(0xFF1E2333),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Description Field
                    TextField(
                      controller: descController,
                      style:
                          GoogleFonts.inter(color: Colors.white, fontSize: 13),
                      decoration: InputDecoration(
                        labelText: 'Description / Notes (Optional)',
                        labelStyle:
                            GoogleFonts.inter(color: const Color(0xFF94A3B8)),
                        hintText: 'e.g., Hydrate, notes & 30 min focus',
                        hintStyle: GoogleFonts.inter(color: Colors.white38),
                        filled: true,
                        fillColor: const Color(0xFF1E2333),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Start Time & End Time Picker Row
                    Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () async {
                              final picked = await showTimePicker(
                                context: context,
                                initialTime: TimeOfDay.fromDateTime(startDT),
                                builder: (context, child) => Theme(
                                  data: Theme.of(context).copyWith(
                                    colorScheme: const ColorScheme.dark(
                                      primary: Color(0xFF10B981),
                                      surface: Color(0xFF1E293B),
                                      onSurface: Colors.white,
                                    ),
                                  ),
                                  child: child!,
                                ),
                              );
                              if (picked != null) {
                                setModalState(() {
                                  startDT = DateTime(now.year, now.month,
                                      now.day, picked.hour, picked.minute);
                                  if (endDT.isBefore(startDT)) {
                                    endDT = startDT
                                        .add(const Duration(minutes: 30));
                                  }
                                });
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 12),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1E2333),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.1),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'START TIME',
                                    style: GoogleFonts.outfit(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: const Color(0xFF94A3B8),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(Icons.access_time_rounded,
                                          color: Color(0xFF10B981), size: 16),
                                      const SizedBox(width: 6),
                                      Text(
                                        formatDT(startDT),
                                        style: GoogleFonts.outfit(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () async {
                              final picked = await showTimePicker(
                                context: context,
                                initialTime: TimeOfDay.fromDateTime(endDT),
                                builder: (context, child) => Theme(
                                  data: Theme.of(context).copyWith(
                                    colorScheme: const ColorScheme.dark(
                                      primary: Color(0xFF10B981),
                                      surface: Color(0xFF1E293B),
                                      onSurface: Colors.white,
                                    ),
                                  ),
                                  child: child!,
                                ),
                              );
                              if (picked != null) {
                                setModalState(() {
                                  endDT = DateTime(now.year, now.month, now.day,
                                      picked.hour, picked.minute);
                                });
                              }
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 12),
                              decoration: BoxDecoration(
                                color: const Color(0xFF1E2333),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.1),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'END TIME',
                                    style: GoogleFonts.outfit(
                                      fontSize: 10,
                                      fontWeight: FontWeight.w700,
                                      color: const Color(0xFF94A3B8),
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(Icons.access_time_rounded,
                                          color: Color(0xFF38BDF8), size: 16),
                                      const SizedBox(width: 6),
                                      Text(
                                        formatDT(endDT),
                                        style: GoogleFonts.outfit(
                                          fontSize: 14,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),

                    // Alarm Toggle Switch
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E2333),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              Icon(
                                hasAlarm
                                    ? Icons.notifications_active_rounded
                                    : Icons.notifications_none_rounded,
                                color: hasAlarm
                                    ? const Color(0xFFFACC15)
                                    : const Color(0xFF71717A),
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                'Daily Alarm for this activity',
                                style: GoogleFonts.inter(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                          Switch(
                            value: hasAlarm,
                            activeThumbColor: const Color(0xFF10B981),
                            onChanged: (val) {
                              setModalState(() {
                                hasAlarm = val;
                              });
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // Save Button
                    ElevatedButton(
                      onPressed: () {
                        final title = titleController.text.trim();
                        if (title.isEmpty) return;
                        HapticFeedback.mediumImpact();
                        setState(() {
                          if (isNew) {
                            _onboardingRoutineItems.add(OnboardingRoutineItem(
                              id: 'routine_${DateTime.now().millisecondsSinceEpoch}',
                              title: title,
                              description: descController.text.trim(),
                              startTime: startDT,
                              endTime: endDT,
                              hasAlarm: hasAlarm,
                              color: const Color(0xFF38BDF8),
                            ));
                          } else {
                            existingItem.title = title;
                            existingItem.description =
                                descController.text.trim();
                            existingItem.startTime = startDT;
                            existingItem.endTime = endDT;
                            existingItem.hasAlarm = hasAlarm;
                          }
                          _onboardingRoutineItems.sort(
                              (a, b) => a.startTime.compareTo(b.startTime));
                        });
                        Navigator.pop(modalContext);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF10B981),
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        isNew ? 'Add to Schedule' : 'Save Changes',
                        style: GoogleFonts.outfit(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),

                    // Delete Button (if editing an existing item)
                    if (!isNew && !existingItem.isStudySlot) ...[
                      const SizedBox(height: 8),
                      TextButton(
                        onPressed: () {
                          HapticFeedback.selectionClick();
                          setState(() {
                            _onboardingRoutineItems.removeAt(index);
                          });
                          Navigator.pop(modalContext);
                        },
                        child: Text(
                          'Delete Activity',
                          style: GoogleFonts.inter(
                            color: const Color(0xFFEF4444),
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  // 🌐 Native language translation helper for routine items
  Map<String, String>? _getLocalizedRoutineItem(String id, String nativeLang) {
    final lang = nativeLang.toLowerCase();
    if (lang == 'english') return null;

    final isMl = lang == 'malayalam';
    final isTa = lang == 'tamil';
    final isHi = lang == 'hindi';
    final isKn = lang == 'kannada';
    final isTe = lang == 'telugu';

    if (id == 'onboarding_study_slot') {
      if (_isPscTarget) {
        if (isMl) {
          return {
            'title': 'കേരള പി.എസ്.സി പഠനവും മോക്ക് ടെസ്റ്റും 📚',
            'desc': 'ദിവസേനയുള്ള ജി.കെ, മുൻവർഷ ചോദ്യങ്ങൾ & ക്വിസ് പരിശീലനം'
          };
        }
        return null;
      }
      if (!_isEnglishTarget) return null;
      if (isMl)
        return {
          'title': 'ഇംഗ്ലീഷ് സംഭാഷണ പരിശീലനം 🗣️',
          'desc': 'ദിവസേനയുള്ള ഇംഗ്ലീഷ് സംസാര പരിശീലനവും വോയ്സ് റൂമും'
        };
      if (isTa)
        return {
          'title': 'ஆங்கில பேசும் பயிற்சி 🗣️',
          'desc': 'தினசரி உரையாடல் பயிற்சி மற்றும் குரல் அறை'
        };
      if (isHi)
        return {
          'title': 'अंग्रेजी बोलने का अभ्यास 🗣️',
          'desc': 'दैनिक स्पोकन इंग्लिश अभ्यास और वॉयस रूम'
        };
      if (isKn)
        return {
          'title': 'ಇಂಗ್ಲಿಷ್ ಮಾತನಾಡುವ ಅಭ್ಯಾಸ 🗣️',
          'desc': 'ದೈನಂದಿನ ಇಂಗ್ಲಿಷ್ ಸಂಭಾಷಣೆ ಮತ್ತು ಧ್ವನಿ ಕೊಠಡಿ'
        };
      if (isTe)
        return {
          'title': 'ఇంగ్లీష్ మాట్లాడే సాధన 🗣️',
          'desc': 'రోజువారీ స్పోకెన్ ఇంగ్లీష్ సాధన & వాయిస్ రూమ్'
        };
    } else if (id == 'routine_wake') {
      if (isMl)
        return {
          'title': 'ഉണരലും പ്രഭാത ഉന്മേഷവും 🌅',
          'desc': 'പ്രഭാത വ്യായാമം, ഫ്രഷ് ആകൽ, ശുദ്ധജലം'
        };
      if (isTa)
        return {
          'title': 'விடியலும் காலை புத்துணர்ச்சியும் 🌅',
          'desc': 'காலை உடற்பயிற்சி மற்றும் புத்துணர்ச்சி'
        };
      if (isHi)
        return {
          'title': 'सुबह जागना और ताजगी 🌅',
          'desc': 'सुबह का व्यायाम, फ्रेश होना और पानी पीना'
        };
      if (isKn)
        return {
          'title': 'ಬೆಳಗ್ಗೆ ಏಳುವುದು & ನವಚೈತನ್ಯ 🌅',
          'desc': 'ಬೆಳಗಿನ ವ್ಯಾಯಾಮ, ಮುಖ ತೊಳೆಯುವುದು & ನೀರು'
        };
      if (isTe)
        return {
          'title': 'మేల్కొలుపు & ఉదయపు ఉత్సాహం 🌅',
          'desc': 'ఉదయపు వ్యಾಯామం, ఫ్రెష్ అవ్వడం & నీరు'
        };
    } else if (id == 'routine_breakfast') {
      if (isMl)
        return {
          'title': 'കുളിയും ആരോഗ്യകരമായ പ്രഭാതഭക്ഷണവും 🍳',
          'desc': 'കുളിയും ആരോഗ്യകരമായ പ്രഭാതഭക്ഷണവും'
        };
      if (isTa)
        return {
          'title': 'குளியல் மற்றும் சத்தான காலை உணவு 🍳',
          'desc': 'குளியல், சுவையான காலை உணவு மற்றும் புறப்படுதல்'
        };
      if (isHi)
        return {
          'title': 'स्नान और पौष्टिक नाश्ता 🍳',
          'desc': 'नहाना, सेहतमंद नाश्ता और दिन की तैयारी'
        };
      if (isKn)
        return {
          'title': 'ಸ್ನಾನ ಮತ್ತು ಪೌಷ್ಟಿಕ ಉಪಹಾರ 🍳',
          'desc': 'ಸ್ನಾನ, ಉತ್ತಮ ಉಪಹಾರ ಮತ್ತು ದಿನದ ಆರಂಭ'
        };
      if (isTe)
        return {
          'title': 'స్నానం & పోషకమైన అల్పాహారం 🍳',
          'desc': 'స్నానం, ఆరోగ్యకరమైన టిఫిన్ & తయారీ'
        };
    } else if (id == 'routine_classes') {
      if (isMl)
        return {
          'title': 'സ്കൂൾ / കോളേജ് ക്ലാസുകൾ 📚',
          'desc': 'ക്ലാസ്സ് ലക്ചറുകൾ, കുറിപ്പുകൾ, സജീവ പങ്കാളിത്തം'
        };
      if (isTa)
        return {
          'title': 'பள்ளி / கல்லூரி வகுப்புகள் 📚',
          'desc': 'பாடங்கள், குறிப்புகள் மற்றும் கலந்துரையாடல்'
        };
      if (isHi)
        return {
          'title': 'स्कूल / कॉलेज की कक्षाएं 📚',
          'desc': 'मुख्य व्याख्यान, नोट्स और पढ़ाई'
        };
      if (isKn)
        return {
          'title': 'ಶಾಲೆ / ಕಾಲೇಜು ತರಗತಿಗಳು 📚',
          'desc': 'ಉಪನ್ಯಾಸಗಳು, ಟಿಪ್ಪಣಿಗಳು ಮತ್ತು ಅಧ್ಯಯನ'
        };
      if (isTe)
        return {
          'title': 'పాఠశాల / కళాశాల తరగతులు 📚',
          'desc': 'తరగతులు, నోట్స్ మరియు విద్యార్థి భాగస్వామ్యం'
        };
    } else if (id == 'routine_work_morn' || id == 'routine_work') {
      if (isMl)
        return {
          'title': 'ഓഫീസ് ജോലിയും ടീം മീറ്റിംഗുകളും 💼',
          'desc': 'പ്രധാന പ്രോജക്റ്റുകൾ, ടീം ചർച്ചകൾ'
        };
      if (isTa)
        return {
          'title': 'அலுவலக வேலை மற்றும் சந்திப்புகள் 💼',
          'desc': 'முக்கிய திட்டங்கள் மற்றும் குழு விவாதங்கள்'
        };
      if (isHi)
        return {
          'title': 'कार्यालय कार्य और टीम मीटिंग 💼',
          'desc': 'महत्वपूर्ण प्रोजेक्ट्स और टीम चर्चा'
        };
      if (isKn)
        return {
          'title': 'ಕಚೇರಿ ಕೆಲಸ ಮತ್ತು ಸಭೆಗಳು 💼',
          'desc': 'ಮುಖ್ಯ ಯೋಜನೆಗಳು ಮತ್ತು ತಂಡದ ಚರ್ಚೆಗಳು'
        };
      if (isTe)
        return {
          'title': 'ఆఫీస్ పని & మీటింగులు 💼',
          'desc': 'ముఖ్యమైన ప్రాజెక్ట్‌లు మరియు సమావేశాలు'
        };
    } else if (id == 'routine_lunch') {
      if (isMl)
        return {
          'title': 'ഉച്ചഭക്ഷണവും ലഘുവിശ്രമവും 🥗',
          'desc': 'രുചികരമായ ഉച്ചഭക്ഷണവും നടപ്പും'
        };
      if (isTa)
        return {
          'title': 'மதிய உணவு மற்றும் நடைபயிற்சி 🥗',
          'desc': 'ஆரோக்கியமான மதிய உணவு மற்றும் ஓய்வு'
        };
      if (isHi)
        return {
          'title': 'दोपहर का भोजन और थोड़ा आराम 🥗',
          'desc': 'पौष्टिक खाना और स्क्रीन से दूरी'
        };
      if (isKn)
        return {
          'title': 'ಮಧ್ಯಾಹ್ನದ ಊಟ & ವಿಶ್ರಾಂತಿ 🥗',
          'desc': 'ಪೌಷ್ಟಿಕ ಊಟ ಮತ್ತು ಸಣ್ಣ ನಡಿಗೆ'
        };
      if (isTe)
        return {
          'title': 'మధ్యాహ్న భోజనం & విశ్రాంతి 🥗',
          'desc': 'ఆరోగ్యకరమైన భోజనం మరియు కొద్దిసేపు నడక'
        };
    } else if (id == 'routine_work_aft') {
      if (isMl)
        return {
          'title': 'ഉച്ചകഴിഞ്ഞുള്ള ജോലികൾ 📊',
          'desc': 'ഇമെയിലുകൾ, പ്രോജക്റ്റ് പൂർത്തീകരണം'
        };
      if (isTa)
        return {
          'title': 'பிற்பகல் பணிகள் மற்றும் நிறைவு 📊',
          'desc': 'மின்னஞ்சல்கள் மற்றும் வேலைகள்'
        };
      if (isHi)
        return {
          'title': 'दोपहर का कार्य समापन 📊',
          'desc': 'ईमेल, बातचीत और कार्य समापन'
        };
      if (isKn)
        return {
          'title': 'ಮಧ್ಯಾಹ್ನದ ನಂತರದ ಕೆಲಸ 📊',
          'desc': 'ಇಮೇಲ್‌ಗಳು ಮತ್ತು ದಿನದ ಗುರಿಗಳು'
        };
      if (isTe)
        return {
          'title': 'మధ్యాహ్నపు పనులు & ముగింపు 📊',
          'desc': 'ఈమెయిల్స్ మరియు ప్రాజెక్ట్ పనులు'
        };
    } else if (id == 'routine_chores') {
      if (isMl)
        return {
          'title': 'വീട്ടുജോലിയും തയ്യാറെടുപ്പുകളും 🥗',
          'desc': 'വീട് അടുക്കലും ഉച്ചഭക്ഷണ തയ്യാറെടുപ്പും'
        };
      if (isTa)
        return {
          'title': 'வீட்டுப் பராமரிப்பு மற்றும் சமையல் 🥗',
          'desc': 'வீட்டை ஒழுங்குபடுத்துதல் மற்றும் மதிய உணவு தயாரிப்பு'
        };
      if (isHi)
        return {
          'title': 'घर की देखभाल और खाना बनाना 🥗',
          'desc': 'घर का काम और दोपहर के भोजन की तैयारी'
        };
      if (isKn)
        return {
          'title': 'ಮನೆ ಕೆಲಸ ಮತ್ತು ಅಡುಗೆ 🥗',
          'desc': 'ಮನೆ ಸ್ವಚ್ಛತೆ ಮತ್ತು ಮಧ್ಯಾಹ್ನದ ಊಟದ ತಯಾರಿ'
        };
      if (isTe)
        return {
          'title': 'ఇంటి పనులు & వంట తయారీ 🥗',
          'desc': 'ఇల్లు సర్దుకోవడం మరియు భోజనం సిద్ధం చేయడం'
        };
    } else if (id == 'routine_rest') {
      if (isMl)
        return {
          'title': 'വിശ്രമവും വ്യക്തിഗത സമയവും 🧘',
          'desc': 'വിശ്രമം, ഹോബികൾ, പുസ്തക വായന'
        };
      if (isTa)
        return {
          'title': 'ஓய்வு மற்றும் தனிப்பட்ட நேரம் 🧘',
          'desc': 'புத்தக வாசிப்பு மற்றும் அமைதியான நேரம்'
        };
      if (isHi)
        return {
          'title': 'आराम और व्यक्तिगत समय 🧘',
          'desc': 'हॉबी, पढ़ना या छोटी झपकी'
        };
      if (isKn)
        return {
          'title': 'ವಿಶ್ರಾಂತಿ ಮತ್ತು ವೈಯಕ್ತಿಕ ಸಮಯ 🧘',
          'desc': 'ವಿಶ್ರಾಂತಿ, ಹವ್ಯಾಸಗಳು ಅಥವಾ ಪುಸ್ತಕ ಓದುವುದು'
        };
      if (isTe)
        return {
          'title': 'విశ్రాంతి & వ్యక్తిగత సమయం 🧘',
          'desc': 'విశ్రాంతి, అభిరుచులు మరియు పుస్తక పఠనం'
        };
    } else if (id == 'routine_play') {
      if (isMl)
        return {
          'title': 'വിനോദവും കളിയും വൈകുന്നേര ചായയും ⚽',
          'desc': 'കളി, വൈകുന്നേരത്തെ ചായ, സുഹൃത്തുക്കളുമായി സമയം'
        };
      if (isTa)
        return {
          'title': 'விளையாட்டு, மாலை தேநீர் மற்றும் ஓய்வு ⚽',
          'desc': 'நண்பர்களுடன் விளையாட்டு, தேநீர் மற்றும் அரட்டை'
        };
      if (isHi)
        return {
          'title': 'खेलकूद, शाम की चाय और ताजगी ⚽',
          'desc': 'दोस्तों के साथ खेल, शाम की चाय और मौज'
        };
      if (isKn)
        return {
          'title': 'ಆಟ, ಸಂಜೆಯ ಚಹಾ ಮತ್ತು ಮನರಂಜನೆ ⚽',
          'desc': 'ಆಟವಾಡುವುದು, ಚಹಾ ಮತ್ತು ಸ್ನೇಹಿತರೊಂದಿಗೆ ಮಾತುಕತೆ'
        };
      if (isTe)
        return {
          'title': 'ఆటలు, సాయంత్రపు టీ & సేదదీరడం ⚽',
          'desc': 'స్నేహితులతో ఆటలు, టీ మరియు ముచ్చట్లు'
        };
    } else if (id == 'routine_homework') {
      if (isMl)
        return {
          'title': 'സ്വയംപഠനവും പുനരവലോകനവും 📝',
          'desc': 'ഹോംവർക്ക്, പരീക്ഷാ തയ്യാറെടുപ്പ്, പാഠഭാഗങ്ങൾ'
        };
      if (isTa)
        return {
          'title': 'சுய படிப்பு மற்றும் வீட்டுப்பாடம் 📝',
          'desc': 'வீட்டுப்பாடம் மற்றும் தேர்வுக்கான படிப்பு'
        };
      if (isHi)
        return {
          'title': 'स्वाध्याय और रिवीजन 📝',
          'desc': 'होमवर्क, परीक्षा की तैयारी और पुनरावृत्ति'
        };
      if (isKn)
        return {
          'title': 'ಸ್ವಯಂ ಅಧ್ಯಯನ ಮತ್ತು ಪುನರಾವರ್ತನೆ 📝',
          'desc': 'ಮನೆಕೆಲಸ ಮತ್ತು ಪರೀಕ್ಷೆಯ ತಯಾರಿ'
        };
      if (isTe)
        return {
          'title': 'స్వీయ అధ్యయనం & పునశ్చరణ 📝',
          'desc': 'హోంవర్క్ మరియు పరీక్షల ప్రిపరేషన్'
        };
    } else if (id == 'routine_dinner') {
      if (isMl)
        return {
          'title': 'അത്താഴവും കുടുംബത്തോടൊപ്പമുള്ള സമയവും 🍲',
          'desc': 'സ്വാദിഷ്ടമായ അത്താഴവും കുടുംബ സല്ലാപവും'
        };
      if (isTa)
        return {
          'title': 'இரவு உணவு மற்றும் குடும்ப நேரம் 🍲',
          'desc': 'சுவையான இரவு உணவு மற்றும் குடும்ப உரையாடல்'
        };
      if (isHi)
        return {
          'title': 'रात का भोजन और परिवार के साथ समय 🍲',
          'desc': 'स्वादिष्ट खाना और परिवार के साथ बातचीत'
        };
      if (isKn)
        return {
          'title': 'ರಾತ್ರಿಯ ಊಟ ಮತ್ತು ಕುಟುಂಬದ ಸಮಯ 🍲',
          'desc': 'ಕುಟುಂಬದೊಂದಿಗೆ ಊಟ ಮತ್ತು ಮಾತುಕತೆ'
        };
      if (isTe)
        return {
          'title': 'రాత్రి భోజనం & కుటుంబ సమయం 🍲',
          'desc': 'కుటుంబ సభ్యులతో భోజనం మరియు ఆనంద సమయం'
        };
    } else if (id == 'routine_sleep') {
      if (isMl)
        return {
          'title': 'രാത്രി ഉറക്കവും വിശ്രമവും 🌙',
          'desc': 'ഫോൺ മാറ്റി വെച്ചുള്ള സുഖകരമായ ഉറക്കം'
        };
      if (isTa)
        return {
          'title': 'இரவு நிம்மதியான தூக்கம் 🌙',
          'desc': 'திரை இல்லாமல் ஆரோக்கியமான தூக்கம்'
        };
      if (isHi)
        return {
          'title': 'रात की आरामदायक नींद 🌙',
          'desc': 'स्क्रीन बंद करके गहरी और शांतिपूर्ण नींद'
        };
      if (isKn)
        return {
          'title': 'ರಾತ್ರಿಯ ಸುಖ ನಿದ್ರೆ 🌙',
          'desc': 'ಮೊಬೈಲ್ ಬದಿಗಿಟ್ಟು ಶಾಂತ ನಿದ್ರೆ'
        };
      if (isTe)
        return {
          'title': 'హాయిగా రాత్రి నిద్ర 🌙',
          'desc': 'స్క్రీన్ పక్కన పెట్టి ప్రశాంతమైన నిద్ర'
        };
    }
    return null;
  }

  // 📇 Sleek dark schedule card with tap-to-edit, alarm bell, and checkmark
  Widget _buildOnboardingScheduleCard(OnboardingRoutineItem item, int index) {
    final startHour = item.startTime.hour;
    final startMin = item.startTime.minute;
    final endHour = item.endTime.hour;
    final endMin = item.endTime.minute;

    final startPeriod = startHour >= 12 ? 'PM' : 'AM';
    final endPeriod = endHour >= 12 ? 'PM' : 'AM';

    final startHour12 =
        startHour > 12 ? startHour - 12 : (startHour == 0 ? 12 : startHour);
    final endHour12 =
        endHour > 12 ? endHour - 12 : (endHour == 0 ? 12 : endHour);

    final startStr =
        '${startHour12.toString().padLeft(2, '0')}:${startMin.toString().padLeft(2, '0')} $startPeriod';
    final endStr =
        '${endHour12.toString().padLeft(2, '0')}:${endMin.toString().padLeft(2, '0')} $endPeriod';

    final isStudy = item.isStudySlot;
    final locItem = _getLocalizedRoutineItem(item.id, _selectedNativeLanguage);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isStudy ? const Color(0xFF0F231C) : const Color(0xFF131722),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isStudy
              ? const Color(0xFF10B981)
              : (item.isCompleted
                  ? const Color(0xFF10B981)
                  : const Color(0xFF1E2333)),
          width: isStudy ? 1.5 : (item.isCompleted ? 1.3 : 1.0),
        ),
        boxShadow: [
          BoxShadow(
            color: isStudy
                ? const Color(0xFF10B981).withValues(alpha: 0.15)
                : Colors.black.withValues(alpha: 0.25),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top Section: Time badge + Study / Type badge
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: (isStudy ? const Color(0xFF10B981) : item.color)
                          .withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: (isStudy ? const Color(0xFF10B981) : item.color)
                            .withValues(alpha: 0.4),
                        width: 0.8,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.access_time_rounded,
                          size: 12,
                          color: isStudy ? const Color(0xFF10B981) : item.color,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '$startStr – $endStr',
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Colors.white,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (isStudy)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 2.5),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                            color: const Color(0xFF10B981), width: 0.8),
                      ),
                      child: Text(
                        'STUDY SLOT',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFF10B981),
                          fontSize: 9.5,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.4,
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Content Section: Full width Title and Description (NO truncation!)
            InkWell(
              onTap: () => _showEditRoutineItemModal(context, item, index),
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: GoogleFonts.inter(
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                        decoration: item.isCompleted
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                    if (locItem != null && locItem['title'] != null) ...[
                      const SizedBox(height: 2),
                      Text(
                        locItem['title']!,
                        style: GoogleFonts.inter(
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: const Color(0xFF38BDF8),
                        ),
                      ),
                    ],
                    if (item.description != null &&
                        item.description!.isNotEmpty) ...[
                      const SizedBox(height: 4),
                      Text(
                        item.description!,
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: const Color(0xFF94A3B8),
                          height: 1.35,
                        ),
                      ),
                      if (locItem != null && locItem['desc'] != null) ...[
                        const SizedBox(height: 2),
                        Text(
                          locItem['desc']!,
                          style: GoogleFonts.inter(
                            fontSize: 11,
                            color: const Color(0xFF64748B),
                            height: 1.3,
                          ),
                        ),
                      ],
                    ],
                  ],
                ),
              ),
            ),

            const SizedBox(height: 6),
            // Subtle Divider
            Container(
              height: 1,
              color: const Color(0xFF1E2333),
            ),

            // Footer Action Row: Edit, Alarm, Done
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                children: [
                  // ✏️ Edit Action
                  InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () =>
                        _showEditRoutineItemModal(context, item, index),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.edit_outlined,
                              color: Color(0xFF38BDF8), size: 15),
                          const SizedBox(width: 4),
                          Text(
                            'Edit',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF38BDF8),
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Spacer(),

                  // 🔔 Alarm Toggle Action
                  InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setState(() {
                        item.hasAlarm = !item.hasAlarm;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            item.hasAlarm
                                ? Icons.notifications_active_rounded
                                : Icons.notifications_none_rounded,
                            color: item.hasAlarm
                                ? const Color(0xFFFACC15)
                                : const Color(0xFF64748B),
                            size: 15,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            item.hasAlarm ? 'Alarm On' : 'Alarm Off',
                            style: GoogleFonts.inter(
                              color: item.hasAlarm
                                  ? const Color(0xFFFACC15)
                                  : const Color(0xFF64748B),
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 4),

                  // ✅ Complete Checkbox Action
                  InkWell(
                    borderRadius: BorderRadius.circular(8),
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setState(() {
                        item.isCompleted = !item.isCompleted;
                      });
                    },
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 18,
                            height: 18,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: item.isCompleted
                                  ? const Color(0xFF10B981)
                                  : Colors.transparent,
                              border: Border.all(
                                color: item.isCompleted
                                    ? const Color(0xFF10B981)
                                    : const Color(0xFF64748B),
                                width: 1.6,
                              ),
                            ),
                            child: item.isCompleted
                                ? const Icon(Icons.check,
                                    color: Colors.white, size: 12)
                                : null,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            item.isCompleted ? 'Done' : 'Mark Done',
                            style: GoogleFonts.inter(
                              color: item.isCompleted
                                  ? const Color(0xFF10B981)
                                  : const Color(0xFF94A3B8),
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // --- Step 6: Notifications ---
  Widget _buildStep6Notifications() {
    return _buildStepContainer(
      title: "Stay on track with gentle reminders ⏰",
      mascotHint:
          "Pocket Mates can send friendly daily reminders to protect your speaking streak.",
      child: Column(
        children: [
          const SizedBox(height: 16),
          Container(
            width: 76,
            height: 76,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF18181B),
              border: Border.all(color: const Color(0xFF58CC02), width: 2),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF58CC02).withValues(alpha: 0.25),
                  blurRadius: 16,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: const Icon(Icons.notifications_active_rounded,
                color: Color(0xFF58CC02), size: 38),
          ),
          const SizedBox(height: 24),
          _buildDuolingoButton(
            label: 'ALLOW NOTIFICATIONS',
            backgroundColor: const Color(0xFF58CC02),
            shadowColor: const Color(0xFF46A302),
            textColor: Colors.white,
            onPressed: () async {
              try {
                final granted =
                    await PushNotificationService.requestPermissionExplicitly();
                final prefs = await SharedPreferences.getInstance();
                await prefs.setBool('pm_notifications_enabled', granted);
                if (granted &&
                    !kIsWeb &&
                    defaultTargetPlatform == TargetPlatform.android) {
                  final studySlot = _onboardingRoutineItems.firstWhere(
                    (it) => it.isStudySlot,
                    orElse: () => _onboardingRoutineItems.first,
                  );
                  await PushNotificationService.scheduleDailyNotification(
                    id: 7777,
                    title: _isGermanTarget
                        ? '⏰ German Speaking Practice Time!'
                        : '⏰ English Speaking Practice Time!',
                    body: _isGermanTarget
                        ? 'Time for your daily German learning session! Keep your streak strong! 🔥'
                        : 'Time for your daily English speaking session! Hop in, practice with friends and keep your streak strong! 🔥',
                    hour: studySlot.startTime.hour,
                    minute: studySlot.startTime.minute,
                    payload: 'tool_Schedule',
                    isAlarm: true,
                  );
                }
              } catch (_) {}
              _nextStep();
            },
          ),
          const SizedBox(height: 8),
          TextButton(
            onPressed: _nextStep,
            child: Text(
              'MAYBE LATER',
              style: GoogleFonts.inter(
                color: const Color(0xFFA1A1AA),
                fontSize: 13,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      showDefaultButton: false,
    );
  }

  // --- Step 8: Streak & 3-Month Achievement Motivation ---
  Widget _buildStep7StreakAndPromiseCombined() {
    return _buildStepContainer(
      title: 'Commit to your daily streak 🔥',
      mascotHint: _isPscTarget
          ? 'Consistency is the fastest route to cracking Kerala PSC exams.'
          : 'Consistency is the fastest route to spoken $_targetLabel fluency.',
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                  color: const Color(0xFFF97316).withValues(alpha: 0.35)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.4),
                  blurRadius: 14,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                _buildStarterAvatar(size: 46),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text('🔥 ', style: TextStyle(fontSize: 15)),
                          Text(
                            'Day 1 Streak Ready!',
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '$_selectedDailyGoalMins minutes daily practice goal active',
                        style: GoogleFonts.inter(
                          color: const Color(0xFFA1A1AA),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          _buildWidgetInstructionItem(
            stepNumber: '1',
            text:
                'Bite-sized practice: $_selectedDailyGoalMins minutes a day builds lasting $_targetLabel fluency.',
          ),
          const SizedBox(height: 10),
          _buildWidgetInstructionItem(
            stepNumber: '2',
            text:
                'Live speaking: Practice immediately in friendly voice rooms.',
          ),
          const SizedBox(height: 10),
          _buildWidgetInstructionItem(
            stepNumber: '3',
            text:
                'Streak rewards: Keep your streak alive to unlock rooms & items!',
          ),
          const SizedBox(height: 20),
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              "What you will achieve in 3 months:",
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 10),
          _buildPromiseCard(
            emoji: '🎓',
            title: 'Official CEFR-Aligned Certificate',
            desc:
                'Earn an official, verified Certificate of $_targetLabel Fluency upon Day 90 graduation.',
            badge: 'CERTIFIED',
            badgeColor: const Color(0xFFFACC15),
          ),
          const SizedBox(height: 8),
          _buildPromiseCard(
            emoji: '🏰',
            title: 'Level 1 to 90 Citadel Evolution',
            desc:
                'Watch your personal virtual house evolve from a cottage into a grand Presidential Citadel.',
            badge: 'EVOLUTION',
            badgeColor: const Color(0xFFA855F7),
          ),
          const SizedBox(height: 8),
          _buildPromiseCard(
            emoji: '🤖',
            title: '24/7 AI Mentors (Maya & Alex)',
            desc:
                'Get instant conversational roleplay, speech correction & pronunciation coaching anytime.',
            badge: 'AI COACH',
            badgeColor: const Color(0xFF06B6D4),
          ),
          const SizedBox(height: 8),
          _buildPromiseCard(
            emoji: '⚔️',
            title: 'Fortress Defense & Citadel Battles',
            desc:
                'Defend your house against raiders and master vocabulary through tactical daily games.',
            badge: 'GAMIFIED',
            badgeColor: const Color(0xFFEF4444),
          ),
          const SizedBox(height: 8),
          _buildPromiseCard(
            emoji: '☕',
            title: _isPscTarget
                ? 'Live PSC Quiz Rooms & Study Lounges'
                : 'Live Voice Lounges & Coffee Tables',
            desc: _isPscTarget
                ? 'Practice $_targetLabel GK, current affairs & PYQs with fellow aspirants.'
                : 'Practice spoken $_targetLabel with peer learners in friendly audio rooms & guided sessions.',
            badge: 'COMMUNITY',
            badgeColor: const Color(0xFF38BDF8),
          ),
          const SizedBox(height: 8),
          _buildPromiseCard(
            emoji: _isPscTarget ? '🏆' : '🗣️',
            title: _isPscTarget
                ? 'Rank-Ready Speed & Accuracy'
                : 'Confident Accent & Speaking Stamina',
            desc: _isPscTarget
                ? 'Master 90 days of structured $_targetLabel topics, mock tests & daily revision.'
                : 'Conquer fear, master 1,500+ everyday expressions, and speak fluent $_targetLabel without hesitation.',
            badge: _isPscTarget ? 'PSC MASTER' : 'FLUENCY',
            badgeColor: const Color(0xFF10B981),
          ),
        ],
      ),
      onContinue: _nextStep,
      buttonText: "LET'S DO THIS!",
    );
  }

  // --- Step 8: How Would You Like to Begin & Save Journey ---
  Widget _buildStep10StartingPath() {
    if (_isEnglishTarget && _selectedPath == 'placement_active') {
      return _buildPlacementQuizStep();
    }

    return _buildStepContainer(
      title: _isEnglishTarget
          ? 'How would you like to begin?'
          : 'Create Your Account',
      mascotHint: _isEnglishTarget
          ? 'Choose your starting point. All learners start at Day 1.'
          : 'Save your Day 1 $_targetLabel journey and start learning right away!',
      child: Column(
        children: [
          if (_isEnglishTarget) ...[
            // Start from Scratch
            _buildOptionCard(
              title: 'Start from scratch',
              subtitle:
                  'Begin with Day 1 basics: greetings, alphabet & essentials.',
              leadingEmoji: '🟢',
              isSelected: _selectedPath == 'scratch',
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() => _selectedPath = 'scratch');
              },
            ),
            const SizedBox(height: 10),
            // Find my level
            _buildOptionCard(
              title: 'Find my level',
              subtitle:
                  'Take a quick check with 4-5 questions to personalize your vocabulary.',
              leadingEmoji: '🔵',
              badge: 'QUICK CHECK',
              badgeColor: const Color(0xFF818CF8),
              isSelected: _selectedPath == 'placement',
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() => _selectedPath = 'placement');
              },
            ),
            const SizedBox(height: 20),
            const Divider(color: Color(0xFF27272A)),
            const SizedBox(height: 14),
          ],

          // Save Progress Section directly integrated
          _buildStarterAvatar(size: 52),
          const SizedBox(height: 10),
          Text(
            "Save your Day 1 journey to lock in your streak:",
            textAlign: TextAlign.center,
            style: GoogleFonts.inter(
              color: const Color(0xFFA1A1AA),
              fontSize: 13,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 16),

          if (kEnableGoogleSignIn) ...[
            _buildSocialButton(
              label: 'Save with Google',
              iconWidget: const FaIcon(FontAwesomeIcons.google,
                  color: Color(0xFFDB4437), size: 19),
              backgroundColor: Colors.white,
              textColor: Colors.black87,
              onPressed: _handleGoogleSignIn,
            ),
            const SizedBox(height: 10),
          ],

          if (kEnableAppleSignIn) ...[
            _buildSocialButton(
              label: 'Save with Apple',
              iconWidget: const FaIcon(FontAwesomeIcons.apple,
                  color: Colors.white, size: 19),
              backgroundColor: const Color(0xFF18181B),
              textColor: Colors.white,
              onPressed: _handleAppleSignIn,
            ),
            const SizedBox(height: 10),
          ],

          _buildDuolingoOutlineButton(
            label: 'Save with Email',
            onPressed: () {
              setState(() {
                _isSignUpMode = true;
                _useCustomPassword = true;
                _mode = WelcomeMode.signIn;
              });
            },
          ),

          const SizedBox(height: 8),

          TextButton(
            onPressed: () {
              HapticFeedback.lightImpact();
              setState(() {
                _isSignUpMode = false;
                _errorMessage = null;
                _mode = WelcomeMode.signIn;
              });
            },
            child: Text(
              'I Already Have an Account',
              style: GoogleFonts.inter(
                color: const Color(0xFF38BDF8),
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      onContinue: () {
        if (_selectedPath == 'placement') {
          setState(() {
            _selectedPath = 'placement_active';
            _quizStep = 0;
            _quizScore = 0;
            _selectedQuizAnswer = null;
          });
        }
      },
      showDefaultButton: _selectedPath == 'placement',
      buttonText: 'START QUICK CHECK',
    );
  }

  // --- Interactive Placement Quiz ---
  Widget _buildPlacementQuizStep() {
    final questionData = _placementQuestions[_quizStep];
    final options = questionData['options'] as List<String>;

    return _buildStepContainer(
      title: 'Placement Check (${_quizStep + 1}/${_placementQuestions.length})',
      mascotHint: questionData['question'] as String,
      child: Column(
        children: [
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: options.length,
            separatorBuilder: (_, __) => const SizedBox(height: 8),
            itemBuilder: (context, idx) {
              final isSelected = _selectedQuizAnswer == idx;
              return _buildOptionCard(
                title: options[idx],
                isSelected: isSelected,
                onTap: () {
                  HapticFeedback.selectionClick();
                  setState(() => _selectedQuizAnswer = idx);
                },
              );
            },
          ),
        ],
      ),
      onContinue: () {
        if (_selectedQuizAnswer == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content: Text('Please select an answer to continue')),
          );
          return;
        }

        if (_selectedQuizAnswer == questionData['correct']) {
          _quizScore++;
        }

        if (_quizStep < _placementQuestions.length - 1) {
          setState(() {
            _quizStep++;
            _selectedQuizAnswer = null;
          });
        } else {
          final levels = _englishLevels;
          if (_quizScore == 0) {
            _selectedEnglishLevel = levels[0]['title']!;
          } else if (_quizScore == 1) {
            _selectedEnglishLevel =
                levels.length > 1 ? levels[1]['title']! : levels[0]['title']!;
          } else if (_quizScore == 2) {
            _selectedEnglishLevel =
                levels.length > 2 ? levels[2]['title']! : levels[1]['title']!;
          } else {
            _selectedEnglishLevel =
                levels.length > 3 ? levels[3]['title']! : levels[2]['title']!;
          }
          setState(() => _selectedPath = 'scratch');
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                  'Level determined: $_selectedEnglishLevel! Starting at Day 1! 🚀'),
              backgroundColor: const Color(0xFF10B981),
            ),
          );
        }
      },
      buttonText:
          _quizStep == _placementQuestions.length - 1 ? 'FINISH CHECK' : 'NEXT',
    );
  }

  // =========================================================================
  // 3. SIGN IN / SIGN UP SCREEN ("I ALREADY HAVE AN ACCOUNT")
  // =========================================================================
  Widget _buildSignInScreen() {
    final topPadding = MediaQuery.of(context).padding.top;
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Stack(
      key: const ValueKey('SignInScreen'),
      children: [
        // 🌌 1. Deep Slate Dark Atmosphere with Gradient & Ambient Orbs
        Positioned.fill(
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF0F172A),
                  Color(0xFF070B14),
                ],
              ),
            ),
          ),
        ),

        // Ambient emerald glow at top right
        Positioned(
          top: -80,
          right: -80,
          child: Container(
            width: 280,
            height: 280,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF10B981).withValues(alpha: 0.12),
            ),
          ),
        ),

        // Ambient cyan glow at bottom left
        Positioned(
          bottom: -60,
          left: -60,
          child: Container(
            width: 260,
            height: 260,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: const Color(0xFF0284C7).withValues(alpha: 0.10),
            ),
          ),
        ),

        // 📱 2. Scrollable Form with Keyboard Inset Handling
        Positioned.fill(
          child: SingleChildScrollView(
            controller: _signInScrollController,
            physics: const BouncingScrollPhysics(),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: EdgeInsets.fromLTRB(
              20.0,
              topPadding + 62.0,
              20.0,
              24.0 + bottomInset,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 440),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 22.0, vertical: 24.0),
                  decoration: BoxDecoration(
                    color: const Color(0xE80F172A),
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.12),
                      width: 1.2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.55),
                        blurRadius: 30,
                        offset: const Offset(0, 10),
                      ),
                    ],
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(24),
                    child: BackdropFilter(
                      filter: ui.ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                      child: Form(
                        key: _loginFormKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Center(child: _buildStarterAvatar(size: 68)),
                            const SizedBox(height: 14),
                            Text(
                              _isSignUpMode ? 'Create Account' : 'Welcome Back',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                letterSpacing: -0.3,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              _isSignUpMode
                                  ? 'Join PoketMates to protect your streak & live speaking rank'
                                  : 'Log in to continue your daily speaking streak',
                              textAlign: TextAlign.center,
                              style: GoogleFonts.inter(
                                color: const Color(0xFFA1A1AA),
                                fontSize: 13,
                                height: 1.35,
                              ),
                            ),
                            const SizedBox(height: 22),

                            if (kEnableGoogleSignIn) ...[
                              // Google Sign In
                              _buildSocialButton(
                                label: 'Continue with Google',
                                iconWidget: const FaIcon(
                                  FontAwesomeIcons.google,
                                  color: Color(0xFFDB4437),
                                  size: 19,
                                ),
                                backgroundColor: Colors.white,
                                textColor: Colors.black87,
                                onPressed: _handleGoogleSignIn,
                              ),
                              const SizedBox(height: 10),
                            ],

                            if (kEnableAppleSignIn) ...[
                              const SizedBox(height: 10),
                              _buildSocialButton(
                                label: 'Sign in with Apple',
                                iconWidget: const FaIcon(
                                  FontAwesomeIcons.apple,
                                  color: Colors.white,
                                  size: 19,
                                ),
                                backgroundColor: const Color(0xFF18181B),
                                textColor: Colors.white,
                                onPressed: _handleAppleSignIn,
                              ),
                            ],

                            if (kEnableGoogleSignIn || kEnableAppleSignIn) ...[
                              const SizedBox(height: 18),
                              Row(
                                children: [
                                  const Expanded(
                                      child: Divider(color: Color(0xFF27272A))),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12),
                                    child: Text(
                                      'OR WITH EMAIL',
                                      style: GoogleFonts.inter(
                                        color: const Color(0xFF71717A),
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1.0,
                                      ),
                                    ),
                                  ),
                                  const Expanded(
                                      child: Divider(color: Color(0xFF27272A))),
                                ],
                              ),
                              const SizedBox(height: 18),
                            ],

                            // 📱 Instagram-Style Saved Accounts Switcher Quick Banner
                            if (!_isSignUpMode)
                              FutureBuilder<List<SavedLoginAccount>>(
                                future: PocketSavedAccountService
                                    .getSavedAccounts(),
                                builder: (context, snapshot) {
                                  final saved = snapshot.data ?? [];
                                  if (saved.isEmpty)
                                    return const SizedBox.shrink();
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 14),
                                    child: GestureDetector(
                                      onTap: () {
                                        HapticFeedback.selectionClick();
                                        PocketSavedAccountService
                                            .showLoginInfoBottomSheet(context);
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 14, vertical: 10),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF1E293B),
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          border: Border.all(
                                            color: const Color(0xFFFFFC00)
                                                .withValues(alpha: 0.4),
                                            width: 1,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Container(
                                              padding: const EdgeInsets.all(7),
                                              decoration: const BoxDecoration(
                                                color: Color(0xFFFFFC00),
                                                shape: BoxShape.circle,
                                              ),
                                              child: const Icon(
                                                Icons.manage_accounts_rounded,
                                                color: Colors.black,
                                                size: 18,
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Saved Accounts (${saved.length})',
                                                    style: GoogleFonts.outfit(
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 13.5,
                                                    ),
                                                  ),
                                                  Text(
                                                    'Tap to 1-tap switch or log in',
                                                    style: GoogleFonts.outfit(
                                                      color: Colors.white60,
                                                      fontSize: 11.5,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            const Icon(
                                              Icons.arrow_forward_ios_rounded,
                                              color: Color(0xFFFFFC00),
                                              size: 14,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                              ),

                            // Error Message Banner
                            if (_errorMessage != null) ...[
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 10),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF7F1D1D)
                                      .withValues(alpha: 0.6),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                      color: const Color(0xFFEF4444)),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(Icons.error_outline_rounded,
                                        color: Color(0xFFFECACA), size: 18),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        _errorMessage!,
                                        style: GoogleFonts.inter(
                                          color: const Color(0xFFFECACA),
                                          fontSize: 12.5,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 14),
                            ],

                            // Email Field
                            TextFormField(
                              controller: _emailController,
                              focusNode: _emailFocusNode,
                              keyboardType: TextInputType.emailAddress,
                              textInputAction: TextInputAction.next,
                              style: GoogleFonts.inter(
                                  color: Colors.white, fontSize: 14),
                              decoration: _inputDecoration(
                                hint: 'name@example.com',
                                icon: Icons.mail_outline_rounded,
                              ),
                              validator: (val) =>
                                  (val == null || !val.contains('@'))
                                      ? 'Valid email required'
                                      : null,
                            ),
                            const SizedBox(height: 12),

                            // Password Field (Login & Signup)
                            if (!_isSignUpMode || _useCustomPassword) ...[
                              TextFormField(
                                controller: _passwordController,
                                focusNode: _passwordFocusNode,
                                obscureText: _obscurePassword,
                                textInputAction: TextInputAction.done,
                                onFieldSubmitted: (_) => _handleEmailAuth(),
                                style: GoogleFonts.inter(
                                    color: Colors.white, fontSize: 14),
                                decoration: _inputDecoration(
                                  hint: _isSignUpMode
                                      ? 'Create custom password (min 6 chars)'
                                      : 'Password (min 6 characters)',
                                  icon: Icons.lock_outline_rounded,
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _obscurePassword
                                          ? Icons.visibility_off
                                          : Icons.visibility,
                                      color: const Color(0xFFA1A1AA),
                                      size: 19,
                                    ),
                                    onPressed: () => setState(() =>
                                        _obscurePassword = !_obscurePassword),
                                  ),
                                ),
                                validator: (val) =>
                                    (val == null || val.length < 6)
                                        ? 'Password must be 6+ chars'
                                        : null,
                              ),
                              if (_isSignUpMode) ...[
                                const SizedBox(height: 6),
                                Align(
                                  alignment: Alignment.centerLeft,
                                  child: TextButton.icon(
                                    onPressed: () {
                                      HapticFeedback.selectionClick();
                                      setState(() {
                                        _useCustomPassword = false;
                                        if (_generatedPassword.isEmpty) {
                                          _generatedPassword =
                                              _createRandomSecurePassword();
                                        }
                                        _passwordController.text =
                                            _generatedPassword;
                                      });
                                    },
                                    icon: const Icon(Icons.auto_awesome_rounded,
                                        size: 14, color: Color(0xFF10B981)),
                                    label: Text(
                                      'Auto-Generate Secure Password 🔑',
                                      style: GoogleFonts.inter(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600,
                                        color: const Color(0xFF10B981),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ] else ...[
                              _buildGeneratedPasswordCard(),
                            ],

                            if (!_isSignUpMode) ...[
                              const SizedBox(height: 6),
                              Align(
                                alignment: Alignment.centerRight,
                                child: TextButton.icon(
                                  onPressed: _showForgotPasswordModal,
                                  icon: const Icon(Icons.key_rounded,
                                      size: 14, color: Color(0xFFFACC15)),
                                  label: Text(
                                    'Forgot Password?',
                                    style: GoogleFonts.inter(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFFFACC15),
                                    ),
                                  ),
                                ),
                              ),
                            ],

                            // 📜 Terms & Conditions Checkbox (App Store & Play Store mandatory)
                            if (_isSignUpMode) ...[
                              const SizedBox(height: 12),
                              GestureDetector(
                                onTap: () {
                                  HapticFeedback.selectionClick();
                                  setState(
                                      () => _agreedToTerms = !_agreedToTerms);
                                },
                                behavior: HitTestBehavior.opaque,
                                child: Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AnimatedContainer(
                                      duration:
                                          const Duration(milliseconds: 180),
                                      width: 20,
                                      height: 20,
                                      margin: const EdgeInsets.only(
                                          top: 2, right: 10),
                                      decoration: BoxDecoration(
                                        color: _agreedToTerms
                                            ? const Color(0xFF10B981)
                                            : const Color(0xFF1E293B),
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(
                                          color: _agreedToTerms
                                              ? const Color(0xFF10B981)
                                              : const Color(0xFF52525B),
                                          width: 1.5,
                                        ),
                                        boxShadow: _agreedToTerms
                                            ? [
                                                BoxShadow(
                                                  color: const Color(0xFF10B981)
                                                      .withValues(alpha: 0.35),
                                                  blurRadius: 6,
                                                ),
                                              ]
                                            : null,
                                      ),
                                      child: _agreedToTerms
                                          ? const Icon(Icons.check_rounded,
                                              color: Colors.white, size: 15)
                                          : null,
                                    ),
                                    Expanded(
                                      child: RichText(
                                        text: TextSpan(
                                          text: 'I agree to the ',
                                          style: GoogleFonts.inter(
                                            color: const Color(0xFFA1A1AA),
                                            fontSize: 12,
                                            height: 1.35,
                                          ),
                                          children: [
                                            TextSpan(
                                              text: 'Terms of Service',
                                              style: GoogleFonts.inter(
                                                color: const Color(0xFF38BDF8),
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                                decoration:
                                                    TextDecoration.underline,
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () => _showTermsSheet(
                                                    isPrivacy: false),
                                            ),
                                            const TextSpan(text: ' and '),
                                            TextSpan(
                                              text: 'Privacy Policy',
                                              style: GoogleFonts.inter(
                                                color: const Color(0xFF38BDF8),
                                                fontSize: 12,
                                                fontWeight: FontWeight.w600,
                                                decoration:
                                                    TextDecoration.underline,
                                              ),
                                              recognizer: TapGestureRecognizer()
                                                ..onTap = () => _showTermsSheet(
                                                    isPrivacy: true),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],

                            const SizedBox(height: 18),

                            // Submit Button
                            _buildDuolingoButton(
                              label:
                                  _isSignUpMode ? 'CREATE ACCOUNT' : 'LOG IN',
                              backgroundColor: _isSignUpMode
                                  ? const Color(0xFF10B981)
                                  : const Color(0xFFFACC15),
                              shadowColor: _isSignUpMode
                                  ? const Color(0xFF059669)
                                  : const Color(0xFFCA8A04),
                              textColor:
                                  _isSignUpMode ? Colors.white : Colors.black,
                              onPressed: _isLoading ? null : _handleEmailAuth,
                            ),

                            const SizedBox(height: 12),

                            // Toggle Sign In vs Onboarding Sign Up
                            Center(
                              child: TextButton(
                                onPressed: () {
                                  HapticFeedback.lightImpact();
                                  if (!_isSignUpMode) {
                                    setState(() {
                                      _errorMessage = null;
                                      _mode = WelcomeMode.onboarding;
                                      _currentStep = 0;
                                    });
                                    _speakStepPrompt(0);
                                  } else {
                                    setState(() {
                                      _isSignUpMode = false;
                                      _useCustomPassword = true;
                                      _errorMessage = null;
                                    });
                                  }
                                },
                                child: Text(
                                  _isSignUpMode
                                      ? 'Already have an account? Sign In'
                                      : "Don't have an account? Sign Up",
                                  style: GoogleFonts.inter(
                                    color: const Color(0xFFFACC15),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),

                            // Guest Button
                            Center(
                              child: TextButton(
                                onPressed: _finishAsGuest,
                                child: Text(
                                  'Skip & Continue as Guest 🚀',
                                  style: GoogleFonts.inter(
                                    color: const Color(0xFFA1A1AA),
                                    fontSize: 12.5,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),

        // 🔙 3. Top Navigation Bar (Back & Brand Pill)
        Positioned(
          top: topPadding + 10,
          left: 16,
          right: 16,
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  HapticFeedback.lightImpact();
                  setState(() => _mode = WelcomeMode.welcome);
                },
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF1E293B).withValues(alpha: 0.85),
                    border:
                        Border.all(color: Colors.white.withValues(alpha: 0.15)),
                  ),
                  child: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    color: Colors.white,
                    size: 16,
                  ),
                ),
              ),
              const Spacer(),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B).withValues(alpha: 0.85),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: const Color(0xFF10B981).withValues(alpha: 0.35)),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('⚡', style: TextStyle(fontSize: 11)),
                    const SizedBox(width: 4),
                    Text(
                      'POKETMATES',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFF10B981),
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showTermsSheet({required bool isPrivacy}) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(
                      isPrivacy
                          ? Icons.privacy_tip_rounded
                          : Icons.gavel_rounded,
                      color: const Color(0xFF10B981),
                      size: 22,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        isPrivacy ? 'Privacy Policy' : 'Terms of Service',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded,
                          color: Colors.white60),
                      onPressed: () => Navigator.pop(ctx),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  isPrivacy
                      ? 'PoketMates respects your privacy. We collect minimal account data (email, name, learning preferences) strictly to synchronize your daily streak, calibrate speaking lessons, and match conversation partners. Your audio in live rooms is ephemeral and never recorded or sold to third parties.'
                      : 'By using PoketMates, you agree to treat all language practice partners with respect, follow community guidelines in voice lounges, and refrain from abusive language. Violation of community standards may result in immediate suspension.',
                  style: GoogleFonts.inter(
                    color: const Color(0xFFA1A1AA),
                    fontSize: 13,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 18),
                _buildDuolingoButton(
                  label: 'I UNDERSTAND',
                  backgroundColor: const Color(0xFF10B981),
                  shadowColor: const Color(0xFF059669),
                  textColor: Colors.white,
                  onPressed: () {
                    Navigator.pop(ctx);
                    setState(() => _agreedToTerms = true);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showForgotPasswordModal() async {
    HapticFeedback.lightImpact();
    final currentEmail = _emailController.text.trim();
    final prefs = await SharedPreferences.getInstance();
    final savedPassword = currentEmail.isNotEmpty
        ? prefs.getString('saved_pm_password_${currentEmail.toLowerCase()}')
        : null;

    if (!mounted) return;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => _ForgotPasswordSheet(
        initialEmail: currentEmail,
        cachedPassword: savedPassword,
        onSuccessLogin: (email, password) async {
          _emailController.text = email;
          _passwordController.text = password;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              backgroundColor: Color(0xFF10B981),
              content: Text('🎉 Verified! Logging in to your account...'),
              duration: Duration(seconds: 2),
            ),
          );
          await _handleEmailAuth();
        },
      ),
    );
  }

  // =========================================================================
  // REUSABLE UI BUILDERS
  // =========================================================================

  Widget _buildStepContainer({
    String? title,
    String? mascotHint,
    required Widget child,
    VoidCallback? onContinue,
    String buttonText = 'CONTINUE',
    bool showDefaultButton = true,
    bool scrollable = true,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (title != null) ...[
            _buildChatSpeechHeader(
              promptText: title,
              hintText: mascotHint,
            ),
          ] else if (mascotHint != null) ...[
            _buildChatSpeechHeader(
              promptText: mascotHint,
            ),
          ],
          Expanded(
            child: scrollable
                ? SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: child,
                  )
                : child,
          ),
          if (showDefaultButton && onContinue != null) ...[
            const SizedBox(height: 10),
            _buildDuolingoButton(
              label: buttonText,
              backgroundColor: const Color(0xFF10B981),
              shadowColor: const Color(0xFF059669),
              textColor: Colors.white,
              onPressed: onContinue,
            ),
            const SizedBox(height: 4),
          ],
        ],
      ),
    );
  }

  // 👤 Starter Avatar Widget
  Widget _buildStarterAvatar({
    double size = 80,
    bool isSpeaking = false,
    VoidCallback? onReplay,
  }) {
    final avatarWidget = Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(
          color: isSpeaking ? const Color(0xFF10B981) : const Color(0xFFFACC15),
          width: size > 40 ? (isSpeaking ? 2.5 : 1.8) : 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: isSpeaking
                ? const Color(0xFF10B981).withValues(alpha: 0.5)
                : const Color(0xFFFACC15).withValues(alpha: 0.25),
            blurRadius: isSpeaking ? size * 0.35 : size * 0.2,
            spreadRadius: isSpeaking ? 2 : 1,
          ),
        ],
      ),
      child: ClipOval(
        child: VectorAvatarWidget(
          config: const VectorAvatarConfig(),
          size: size,
          showAura: false,
        ),
      ),
    );

    if (onReplay == null) return avatarWidget;

    return GestureDetector(
      onTap: onReplay,
      child: avatarWidget,
    );
  }

  // 🐱 Conversational Chat Speech Header with Cyber Cat Mascot & Audio Replay
  Widget _buildChatSpeechHeader({
    required String promptText,
    String? hintText,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Cyber Cat Mascot with speaking wave badge
          GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              _speakText(promptText);
            },
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                _buildStarterAvatar(
                  size: 46,
                  isSpeaking: _isAvatarSpeaking,
                ),
                Positioned(
                  bottom: -2,
                  right: -2,
                  child: Container(
                    padding: const EdgeInsets.all(3.5),
                    decoration: BoxDecoration(
                      color: _isAvatarSpeaking
                          ? const Color(0xFF10B981)
                          : const Color(0xFF1E293B),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.8),
                        width: 1.2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.4),
                          blurRadius: 4,
                        ),
                      ],
                    ),
                    child: Icon(
                      _isAvatarSpeaking
                          ? Icons.volume_up_rounded
                          : Icons.play_arrow_rounded,
                      size: 11,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),

          // Conversational Chat Speech Bubble
          Expanded(
            child: GestureDetector(
              onTap: () {
                HapticFeedback.lightImpact();
                _speakText(promptText);
              },
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B).withValues(alpha: 0.95),
                  borderRadius: const BorderRadius.only(
                    topRight: Radius.circular(16),
                    bottomLeft: Radius.circular(16),
                    bottomRight: Radius.circular(16),
                    topLeft: Radius.circular(4),
                  ),
                  border: Border.all(
                    color: _isAvatarSpeaking
                        ? const Color(0xFF10B981).withValues(alpha: 0.6)
                        : Colors.white.withValues(alpha: 0.14),
                    width: 1.2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.25),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            promptText,
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 14.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: -0.2,
                              height: 1.25,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.all(4),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.08),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Icon(
                            Icons.volume_up_rounded,
                            size: 13,
                            color: _isAvatarSpeaking
                                ? const Color(0xFF10B981)
                                : const Color(0xFFA1A1AA),
                          ),
                        ),
                      ],
                    ),
                    if (hintText != null) ...[
                      const SizedBox(height: 4),
                      Text(
                        hintText,
                        style: GoogleFonts.inter(
                          color: const Color(0xFFA1A1AA),
                          fontSize: 12,
                          height: 1.2,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGeneratedPasswordCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF10B981).withValues(alpha: 0.6),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF10B981).withValues(alpha: 0.12),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(Icons.vpn_key_rounded,
                  color: Color(0xFF10B981), size: 18),
              const SizedBox(width: 8),
              Text(
                'Auto-Generated Secure Password 🔑',
                style: GoogleFonts.outfit(
                  color: const Color(0xFF10B981),
                  fontSize: 13.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const Spacer(),
              IconButton(
                icon: const Icon(Icons.refresh_rounded,
                    color: Color(0xFFA1A1AA), size: 18),
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
                tooltip: 'Regenerate password',
                onPressed: () {
                  HapticFeedback.lightImpact();
                  _generateNewPassword();
                },
              ),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: SelectableText(
                    _generatedPassword,
                    style: GoogleFonts.firaCode(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1.2,
                    ),
                  ),
                ),
                InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () {
                    HapticFeedback.mediumImpact();
                    Clipboard.setData(ClipboardData(text: _generatedPassword));
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Row(
                          children: [
                            const Icon(Icons.check_circle_rounded,
                                color: Color(0xFF10B981), size: 18),
                            const SizedBox(width: 8),
                            Text(
                              'Password copied to clipboard! Keep it safe.',
                              style: GoogleFonts.inter(
                                  color: Colors.white, fontSize: 13),
                            ),
                          ],
                        ),
                        backgroundColor: const Color(0xFF1E293B),
                        duration: const Duration(seconds: 2),
                        behavior: SnackBarBehavior.floating,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                    );
                  },
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.copy_rounded,
                            color: Colors.white, size: 13),
                        const SizedBox(width: 4),
                        Text(
                          'COPY',
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'We generated this password for you. Tap COPY to save it for future logins.',
            style: GoogleFonts.inter(
              color: const Color(0xFFA1A1AA),
              fontSize: 11.5,
              height: 1.3,
            ),
          ),
          const SizedBox(height: 10),
          InkWell(
            onTap: () {
              HapticFeedback.selectionClick();
              setState(() {
                _useCustomPassword = true;
                _passwordController.clear();
              });
            },
            borderRadius: BorderRadius.circular(10),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.12),
                  width: 0.8,
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.edit_rounded,
                      size: 13, color: Color(0xFF38BDF8)),
                  const SizedBox(width: 6),
                  Text(
                    'Prefer your own password? Set custom ✏️',
                    style: GoogleFonts.inter(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF38BDF8),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOptionCard({
    required String title,
    String? subtitle,
    String? badge,
    Color? badgeColor,
    String? leadingEmoji,
    IconData? leadingIcon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF1E293B)
              : const Color(0xFF141416).withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color:
                isSelected ? const Color(0xFF10B981) : const Color(0xFF27272A),
            width: isSelected ? 1.8 : 1.0,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFF10B981).withValues(alpha: 0.2),
                    blurRadius: 10,
                    spreadRadius: 1,
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            if (leadingEmoji != null) ...[
              Text(leadingEmoji, style: const TextStyle(fontSize: 20)),
              const SizedBox(width: 12),
            ] else if (leadingIcon != null) ...[
              Icon(leadingIcon,
                  color: isSelected
                      ? const Color(0xFF10B981)
                      : const Color(0xFFA1A1AA),
                  size: 20),
              const SizedBox(width: 12),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight:
                                isSelected ? FontWeight.w700 : FontWeight.w500,
                          ),
                        ),
                      ),
                      if (badge != null) ...[
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 2),
                          decoration: BoxDecoration(
                            color: (badgeColor ?? const Color(0xFF10B981))
                                .withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: badgeColor ?? const Color(0xFF10B981),
                              width: 1,
                            ),
                          ),
                          child: Text(
                            badge,
                            style: GoogleFonts.inter(
                              color: badgeColor ?? const Color(0xFF10B981),
                              fontSize: 9.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: GoogleFonts.inter(
                        color: const Color(0xFFA1A1AA),
                        fontSize: 12,
                        height: 1.25,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(width: 10),
            Container(
              width: 19,
              height: 19,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color:
                    isSelected ? const Color(0xFF10B981) : Colors.transparent,
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFF10B981)
                      : const Color(0xFF52525B),
                  width: 1.6,
                ),
              ),
              child: isSelected
                  ? const Icon(Icons.check, size: 12, color: Colors.white)
                  : null,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDuolingoButton({
    required String label,
    required Color backgroundColor,
    required Color shadowColor,
    required Color textColor,
    required VoidCallback? onPressed,
  }) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: shadowColor,
            offset: const Offset(0, 3.5),
            blurRadius: 0,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onPressed,
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.outfit(
                color: textColor,
                fontSize: 15.5,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDuolingoOutlineButton({
    required String label,
    required VoidCallback onPressed,
  }) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: const Color(0xFF141416),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF27272A), width: 1.8),
        boxShadow: const [
          BoxShadow(
            color: Color(0xFF27272A),
            offset: Offset(0, 4),
            blurRadius: 0,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: onPressed,
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.outfit(
                color: const Color(0xFFFACC15),
                fontSize: 15,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton({
    required String label,
    required Widget iconWidget,
    required Color backgroundColor,
    required Color textColor,
    required VoidCallback onPressed,
  }) {
    return Container(
      height: 50,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14),
        border:
            Border.all(color: const Color(0xFFE4E4E7).withValues(alpha: 0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.25),
            offset: const Offset(0, 3),
            blurRadius: 4,
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(14),
          onTap: onPressed,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              iconWidget,
              const SizedBox(width: 12),
              Text(
                label,
                style: GoogleFonts.inter(
                  color: textColor,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWidgetInstructionItem({
    required String stepNumber,
    required String text,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 24,
          height: 24,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            color: Color(0xFF58CC02),
          ),
          child: Center(
            child: Text(
              stepNumber,
              style: GoogleFonts.inter(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.inter(
              color: const Color(0xFFD4D4D8),
              fontSize: 13.5,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPromiseCard({
    required String emoji,
    required String title,
    required String desc,
    String? badge,
    Color? badgeColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFF141416),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFF27272A)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 22)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13.5,
                        ),
                      ),
                    ),
                    if (badge != null) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 2),
                        decoration: BoxDecoration(
                          color: (badgeColor ?? const Color(0xFF10B981))
                              .withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: badgeColor ?? const Color(0xFF10B981),
                            width: 0.8,
                          ),
                        ),
                        child: Text(
                          badge,
                          style: GoogleFonts.inter(
                            color: badgeColor ?? const Color(0xFF10B981),
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 2),
                Text(
                  desc,
                  style: GoogleFonts.inter(
                    color: const Color(0xFFA1A1AA),
                    fontSize: 12,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle:
          GoogleFonts.inter(color: const Color(0xFF64748B), fontSize: 13.5),
      filled: true,
      fillColor: const Color(0xFF1E293B).withValues(alpha: 0.65),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      prefixIcon: Icon(icon, color: const Color(0xFF94A3B8), size: 19),
      suffixIcon: suffixIcon,
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide:
            BorderSide(color: Colors.white.withValues(alpha: 0.12), width: 1.2),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFF10B981), width: 1.8),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFEF4444), width: 1.2),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFEF4444), width: 1.5),
      ),
    );
  }
}

/// ☁️ Soft, Puffy Dreamy Cumulus Cloud Clusters for Onboarding House Reveal
class FluffyCloudClusterPainter extends CustomPainter {
  final bool isLeft;
  FluffyCloudClusterPainter({required this.isLeft});

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.94)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10);

    final shadowPaint = Paint()
      ..color = const Color(0xFFCBD5E1).withValues(alpha: 0.45)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 16);

    final centers = isLeft
        ? [
            Offset(w * 0.15, h * 0.35),
            Offset(w * 0.38, h * 0.28),
            Offset(w * 0.52, h * 0.42),
            Offset(w * 0.25, h * 0.52),
            Offset(w * 0.48, h * 0.62),
            Offset(w * 0.12, h * 0.65),
            Offset(w * 0.32, h * 0.75),
            Offset(w * 0.60, h * 0.25),
          ]
        : [
            Offset(w * 0.85, h * 0.35),
            Offset(w * 0.62, h * 0.28),
            Offset(w * 0.48, h * 0.42),
            Offset(w * 0.75, h * 0.52),
            Offset(w * 0.52, h * 0.62),
            Offset(w * 0.88, h * 0.65),
            Offset(w * 0.68, h * 0.75),
            Offset(w * 0.40, h * 0.25),
          ];

    final radii = [95.0, 115.0, 105.0, 120.0, 110.0, 90.0, 105.0, 100.0];

    for (int i = 0; i < centers.length; i++) {
      canvas.drawCircle(
          Offset(centers[i].dx, centers[i].dy + 8), radii[i], shadowPaint);
    }
    for (int i = 0; i < centers.length; i++) {
      canvas.drawCircle(centers[i], radii[i], paint);
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// 🔐 Instant Profile Security Verification & Account Recovery Sheet
class _ForgotPasswordSheet extends StatefulWidget {
  final String initialEmail;
  final String? cachedPassword;
  final Future<void> Function(String email, String password) onSuccessLogin;

  const _ForgotPasswordSheet({
    required this.initialEmail,
    required this.cachedPassword,
    required this.onSuccessLogin,
  });

  @override
  State<_ForgotPasswordSheet> createState() => _ForgotPasswordSheetState();
}

class _ForgotPasswordSheetState extends State<_ForgotPasswordSheet> {
  late final TextEditingController _emailController;
  late final TextEditingController _nameController;
  late final TextEditingController _newPasswordController;

  DateTime? _selectedDob;
  bool _obscurePassword = true;
  bool _revealSavedPassword = false;
  bool _isLoading = false;
  String? _errorMessage;
  late bool _showProfileReset;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController(text: widget.initialEmail);
    _nameController = TextEditingController();
    _newPasswordController = TextEditingController();
    _showProfileReset =
        widget.cachedPassword == null || widget.cachedPassword!.isEmpty;
    _selectedDob = DateTime(2000, 1, 1);
  }

  @override
  void dispose() {
    _emailController.dispose();
    _nameController.dispose();
    _newPasswordController.dispose();
    super.dispose();
  }

  void _generateSuggestedPassword() {
    HapticFeedback.selectionClick();
    final rand = math.Random();
    final num = 1000 + rand.nextInt(9000);
    setState(() {
      _newPasswordController.text = 'Poket#$num';
      _obscurePassword = false;
    });
  }

  Future<void> _pickDateOfBirth() async {
    HapticFeedback.lightImpact();
    final initialDate = _selectedDob ?? DateTime(2000, 1, 1);
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: DateTime(1940),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.dark(
              primary: Color(0xFF10B981),
              onPrimary: Colors.white,
              surface: Color(0xFF1E293B),
              onSurface: Colors.white,
            ),
            dialogTheme: const DialogThemeData(
              backgroundColor: Color(0xFF0F172A),
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() => _selectedDob = picked);
    }
  }

  Future<void> _verifyAndResetPassword() async {
    final email = _emailController.text.trim().toLowerCase();
    final name = _nameController.text.trim();
    final newPass = _newPasswordController.text.trim();

    if (email.isEmpty || !email.contains('@')) {
      setState(() => _errorMessage = 'Please enter a valid registered email');
      return;
    }
    if (name.isEmpty) {
      setState(() => _errorMessage = 'Please enter your profile name');
      return;
    }
    if (_selectedDob == null) {
      setState(() => _errorMessage = 'Please choose your Date of Birth');
      return;
    }
    if (newPass.length < 6) {
      setState(
          () => _errorMessage = 'New password must be at least 6 characters');
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final dynamic res = await SupaFlow.client.rpc(
        'recover_password_with_dob',
        params: {
          'p_email': email,
          'p_name': name,
          'p_day': _selectedDob!.day,
          'p_month': _selectedDob!.month,
          'p_year': _selectedDob!.year,
          'p_new_password': newPass,
        },
      );

      final resMap = (res is Map)
          ? res
          : (res is String ? jsonDecode(res) : <String, dynamic>{});
      final isSuccess = resMap['success'] == true;

      if (isSuccess) {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('saved_pm_password_$email', newPass);
        if (!mounted) return;
        Navigator.pop(context);
        await widget.onSuccessLogin(email, newPass);
      } else {
        setState(() {
          _isLoading = false;
          _errorMessage = resMap['error']?.toString() ??
              'Profile verification failed. Check your Name and Date of Birth.';
        });
      }
    } catch (e) {
      setState(() {
        _isLoading = false;
        _errorMessage = 'Reset failed: $e';
      });
    }
  }

  String _formatDob(DateTime d) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec'
    ];
    return '${d.day.toString().padLeft(2, '0')} ${months[d.month - 1]} ${d.year}';
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;

    return Container(
      decoration: const BoxDecoration(
        color: Color(0xFF0F172A),
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
        border: Border(
          top: BorderSide(color: Color(0xFF334155), width: 1.2),
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 12,
            bottom: math.max(16, bottomInset + 12),
          ),
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Drag Handle
                Center(
                  child: Container(
                    width: 44,
                    height: 4.5,
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                // Header
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: const Color(0xFF10B981).withValues(alpha: 0.18),
                        border: Border.all(
                            color:
                                const Color(0xFF10B981).withValues(alpha: 0.4)),
                      ),
                      child: const Center(
                        child: Icon(Icons.lock_reset_rounded,
                            color: Color(0xFF10B981), size: 22),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _showProfileReset
                                ? 'Instant Account Recovery'
                                : 'Saved Password Found',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            _showProfileReset
                                ? 'Verify your profile to reset password & auto-login'
                                : 'Found cached password on this device',
                            style: GoogleFonts.inter(
                              color: const Color(0xFFA1A1AA),
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close_rounded,
                          color: Colors.white60, size: 22),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // 🌟 Saved Password Card Mode
                if (!_showProfileReset && widget.cachedPassword != null) ...[
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E293B).withValues(alpha: 0.75),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: const Color(0xFF10B981).withValues(alpha: 0.35),
                        width: 1.2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color:
                              const Color(0xFF10B981).withValues(alpha: 0.12),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Text('📱', style: TextStyle(fontSize: 18)),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                widget.initialEmail,
                                style: GoogleFonts.inter(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 10),
                          decoration: BoxDecoration(
                            color: const Color(0xFF0F172A),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFF334155)),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.key_rounded,
                                  color: Color(0xFFFACC15), size: 18),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  _revealSavedPassword
                                      ? widget.cachedPassword!
                                      : '••••••••••••',
                                  style: GoogleFonts.inter(
                                    color: Colors.white,
                                    fontSize: 15,
                                    letterSpacing:
                                        _revealSavedPassword ? 0.5 : 2.0,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              IconButton(
                                constraints: const BoxConstraints(),
                                padding: EdgeInsets.zero,
                                icon: Icon(
                                  _revealSavedPassword
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: const Color(0xFFA1A1AA),
                                  size: 20,
                                ),
                                onPressed: () => setState(() =>
                                    _revealSavedPassword =
                                        !_revealSavedPassword),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  // 1-Tap Log In Button
                  Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0xFF059669),
                          offset: Offset(0, 3.5),
                          blurRadius: 0,
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: () async {
                          Navigator.pop(context);
                          await widget.onSuccessLogin(
                            widget.initialEmail,
                            widget.cachedPassword!,
                          );
                        },
                        child: Center(
                          child: Text(
                            'LOG IN WITH SAVED PASSWORD 🚀',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.6,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 12),
                  Center(
                    child: TextButton.icon(
                      onPressed: () => setState(() => _showProfileReset = true),
                      icon: const Icon(Icons.security_rounded,
                          size: 15, color: Color(0xFF38BDF8)),
                      label: Text(
                        'Change or Reset Password with Profile 🔄',
                        style: GoogleFonts.inter(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF38BDF8),
                        ),
                      ),
                    ),
                  ),
                ] else ...[
                  // 🛡️ Profile Verification Reset Form
                  if (_errorMessage != null) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF7F1D1D).withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFEF4444)),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.error_outline_rounded,
                              color: Color(0xFFFECACA), size: 18),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              _errorMessage!,
                              style: GoogleFonts.inter(
                                color: const Color(0xFFFECACA),
                                fontSize: 12.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],

                  // Email Input
                  Text(
                    'Registered Email',
                    style: GoogleFonts.inter(
                      color: const Color(0xFFA1A1AA),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    style: GoogleFonts.inter(color: Colors.white, fontSize: 14),
                    decoration: InputDecoration(
                      hintText: 'name@example.com',
                      hintStyle: GoogleFonts.inter(
                          color: const Color(0xFF64748B), fontSize: 13),
                      filled: true,
                      fillColor:
                          const Color(0xFF1E293B).withValues(alpha: 0.65),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 12),
                      prefixIcon: const Icon(Icons.mail_outline_rounded,
                          color: Color(0xFF94A3B8), size: 18),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                            color: Colors.white.withValues(alpha: 0.12)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                            color: Colors.white.withValues(alpha: 0.12)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                            color: Color(0xFF10B981), width: 1.5),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Profile Name Input
                  Text(
                    'Profile Name (as on your account)',
                    style: GoogleFonts.inter(
                      color: const Color(0xFFA1A1AA),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _nameController,
                    style: GoogleFonts.inter(color: Colors.white, fontSize: 14),
                    decoration: InputDecoration(
                      hintText: 'e.g. Rahul Sharma',
                      hintStyle: GoogleFonts.inter(
                          color: const Color(0xFF64748B), fontSize: 13),
                      filled: true,
                      fillColor:
                          const Color(0xFF1E293B).withValues(alpha: 0.65),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 12),
                      prefixIcon: const Icon(Icons.person_outline_rounded,
                          color: Color(0xFF94A3B8), size: 18),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                            color: Colors.white.withValues(alpha: 0.12)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                            color: Colors.white.withValues(alpha: 0.12)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                            color: Color(0xFF10B981), width: 1.5),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Date of Birth Picker
                  Text(
                    'Date of Birth',
                    style: GoogleFonts.inter(
                      color: const Color(0xFFA1A1AA),
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  GestureDetector(
                    onTap: _pickDateOfBirth,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 13),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B).withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: Colors.white.withValues(alpha: 0.12)),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_month_rounded,
                              color: Color(0xFF10B981), size: 18),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              _selectedDob != null
                                  ? _formatDob(_selectedDob!)
                                  : 'Select Date of Birth',
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          const Icon(Icons.edit_calendar_rounded,
                              color: Color(0xFFA1A1AA), size: 18),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // New Password Input
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'New Password (min 6 chars)',
                        style: GoogleFonts.inter(
                          color: const Color(0xFFA1A1AA),
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      GestureDetector(
                        onTap: _generateSuggestedPassword,
                        child: Row(
                          children: [
                            const Icon(Icons.auto_awesome_rounded,
                                size: 13, color: Color(0xFF10B981)),
                            const SizedBox(width: 4),
                            Text(
                              'Quick Suggest',
                              style: GoogleFonts.inter(
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF10B981),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  TextFormField(
                    controller: _newPasswordController,
                    obscureText: _obscurePassword,
                    style: GoogleFonts.inter(color: Colors.white, fontSize: 14),
                    decoration: InputDecoration(
                      hintText: 'Enter new password',
                      hintStyle: GoogleFonts.inter(
                          color: const Color(0xFF64748B), fontSize: 13),
                      filled: true,
                      fillColor:
                          const Color(0xFF1E293B).withValues(alpha: 0.65),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 12),
                      prefixIcon: const Icon(Icons.lock_outline_rounded,
                          color: Color(0xFF94A3B8), size: 18),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscurePassword
                              ? Icons.visibility_off
                              : Icons.visibility,
                          color: const Color(0xFFA1A1AA),
                          size: 19,
                        ),
                        onPressed: () => setState(
                            () => _obscurePassword = !_obscurePassword),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                            color: Colors.white.withValues(alpha: 0.12)),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                            color: Colors.white.withValues(alpha: 0.12)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                            color: Color(0xFF10B981), width: 1.5),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Reset Submit Button
                  Container(
                    height: 48,
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0xFF059669),
                          offset: Offset(0, 3.5),
                          blurRadius: 0,
                        ),
                      ],
                    ),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        borderRadius: BorderRadius.circular(14),
                        onTap: _isLoading ? null : _verifyAndResetPassword,
                        child: Center(
                          child: _isLoading
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : Text(
                                  'VERIFY & RESET PASSWORD ⚡',
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: 0.6,
                                  ),
                                ),
                        ),
                      ),
                    ),
                  ),

                  if (widget.cachedPassword != null) ...[
                    const SizedBox(height: 10),
                    Center(
                      child: TextButton(
                        onPressed: () =>
                            setState(() => _showProfileReset = false),
                        child: Text(
                          'Back to Saved Device Password ⬅️',
                          style: GoogleFonts.inter(
                            fontSize: 12.5,
                            color: const Color(0xFFA1A1AA),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
