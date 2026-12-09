import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'package:flame/game.dart' show FlameGame, GameWidget;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/subscription_page.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'pocket_spend_page.dart';
import 'pocketgang_diagram_hub_widget.dart';
import 'pocketgang_tool_storage.dart';

/// 🎓 Poket Focus: Unified All-in-One Student Productivity & Study Suite
/// Parallel flagship to Poket Spend — consolidates Focus Timer, Exam & Homework Planner,
/// Weekly Timetable, Active Recall Flashcards, Formula & Mistake Vault, and Habit Streaks
/// inside one rich multi-theme panel.
class PoketFocusPage extends StatefulWidget {
  final String? groupId;
  final String? groupName;
  final bool embeddedInGroup;
  final int initialTab;
  final PocketSpendCoupleTheme? coupleTheme;

  static final ValueNotifier<int> focusThemeNotifier = ValueNotifier<int>(0);

  static const List<PocketSpendCoupleTheme> focusThemes = [
    PocketSpendCoupleTheme(
      name: 'Obsidian Gold',
      isDark: true,
      bgGradient: [Color(0xFF090D16), Color(0xFF1E1B4B)],
      cardColor: Color(0xFF171F33),
      accent: Color(0xFFFFD700),
      secondaryAccent: Color(0xFF38BDF8),
      textColor: Colors.white,
      subTextColor: Colors.white60,
    ),
    PocketSpendCoupleTheme(
      name: 'Ocean Sky',
      isDark: true,
      bgGradient: [Color(0xFF071B2E), Color(0xFF0F294A)],
      cardColor: Color(0xFF132A40),
      accent: Color(0xFF38BDF8),
      secondaryAccent: Color(0xFF22D3EE),
      textColor: Colors.white,
      subTextColor: Color(0xFFBAE6FD),
    ),
    PocketSpendCoupleTheme(
      name: 'Emerald Mint',
      isDark: true,
      bgGradient: [Color(0xFF042F2E), Color(0xFF065F46)],
      cardColor: Color(0xFF0B3B36),
      accent: Color(0xFF34D399),
      secondaryAccent: Color(0xFFA7F3D0),
      textColor: Colors.white,
      subTextColor: Colors.white70,
    ),
    PocketSpendCoupleTheme(
      name: 'Cosmic Violet',
      isDark: true,
      bgGradient: [Color(0xFF1A0B2E), Color(0xFF3B0764)],
      cardColor: Color(0xFF1E133D),
      accent: Color(0xFFC084FC),
      secondaryAccent: Color(0xFF22D3EE),
      textColor: Colors.white,
      subTextColor: Color(0xFFE9D5FF),
    ),
    PocketSpendCoupleTheme(
      name: 'Clean Light',
      isDark: false,
      bgGradient: [Color(0xFFF8FAFC), Color(0xFFE0E7FF)],
      cardColor: Colors.white,
      accent: Color(0xFF0F172A),
      secondaryAccent: Color(0xFF10B981),
      textColor: Color(0xFF0F172A),
      subTextColor: Color(0xFF64748B),
    ),
    PocketSpendCoupleTheme(
      name: 'Daylight Mint',
      isDark: false,
      bgGradient: [Color(0xFFF0FDF4), Color(0xFFD1FAE5)],
      cardColor: Colors.white,
      accent: Color(0xFF059669),
      secondaryAccent: Color(0xFF10B981),
      textColor: Color(0xFF064E3B),
      subTextColor: Color(0xFF047857),
    ),
    PocketSpendCoupleTheme(
      name: 'Blush Light',
      isDark: false,
      bgGradient: [Color(0xFFFFF1F5), Color(0xFFFCE7F3)],
      cardColor: Colors.white,
      accent: Color(0xFFE11D48),
      secondaryAccent: Color(0xFFF43F5E),
      textColor: Color(0xFF4C0519),
      subTextColor: Color(0xFF9F1239),
    ),
  ];

  const PoketFocusPage({
    super.key,
    this.groupId,
    this.groupName,
    this.embeddedInGroup = false,
    this.initialTab = 0,
    this.coupleTheme,
  });

  @override
  State<PoketFocusPage> createState() => _PoketFocusPageState();
}

class _PoketFocusPageState extends State<PoketFocusPage> {
  static const List<String> _subjects = [
    'English',
    'German',
    'Math',
    'Science',
    'Coding',
    'General',
  ];

  static const List<String> _weekdays = [
    'Mon',
    'Tue',
    'Wed',
    'Thu',
    'Fri',
    'Sat',
    'Sun',
  ];

  static const List<Map<String, dynamic>> _defaultHabits = [
    {
      'id': 'h_revise',
      'title': 'Revise class notes (15m)',
      'done': false,
      'streak': 1
    },
    {
      'id': 'h_lang',
      'title': 'Daily language / vocab drill',
      'done': false,
      'streak': 1
    },
    {
      'id': 'h_practice',
      'title': 'Solve 10 practice questions',
      'done': false,
      'streak': 1
    },
  ];

  static const List<Map<String, dynamic>> _defaultFlashcards = [
    {
      'id': 'fc_1',
      'subject': 'English',
      'front': 'Resilient',
      'back': 'Able to bounce back quickly after setbacks.',
      'mastered': false,
    },
    {
      'id': 'fc_2',
      'subject': 'German',
      'front': 'die Konzentration',
      'back':
          'Focus / Concentration — Ich brauche Ruhe für gute Konzentration.',
      'mastered': false,
    },
    {
      'id': 'fc_3',
      'subject': 'Math',
      'front': 'Quadratic Formula',
      'back': 'x = (-b ± √(b² - 4ac)) / 2a',
      'mastered': false,
    },
  ];

  static const int _freeItemLimit = 7;

  late int _tabIndex;
  bool _isSquadMode = false;
  bool _isVip = false;
  int _themeIdx = 0;
  int _dailyTargetMins = 120;
  bool _isLoading = true;

  // Focus Timer State
  int _presetMinutes = 25;
  bool _isBreakMode = false;
  int _remainingSeconds = 25 * 60;
  bool _isRunning = false;
  String _selectedSubject = 'English';
  Timer? _timer;

  // Planner / Vault sub-tabs
  int _plannerSubTab = 0; // 0: Exams & Homework, 1: Timetable
  int _selectedWeekday = DateTime.now().weekday - 1;
  int _vaultSubTab = 0; // 0: Flashcards, 1: Formula & Mistake Notes
  int _flashcardIndex = 0;
  bool _showCardBack = false;

  final TextEditingController _quickAddCtrl = TextEditingController();
  final FlutterTts _tts = FlutterTts();

  List<Map<String, dynamic>> _sessions = [];
  List<Map<String, dynamic>> _exams = [];
  List<Map<String, dynamic>> _timetable = [];
  List<Map<String, dynamic>> _habits = [];
  List<Map<String, dynamic>> _flashcards = [];
  List<Map<String, dynamic>> _notes = [];
  String _selectedPetId = 'elephant';

  String get _uid {
    try {
      return Supabase.instance.client.auth.currentUser?.id ?? 'guest';
    } catch (_) {
      return 'guest';
    }
  }

  String get _scopeKey {
    if (widget.groupId != null && widget.groupId!.isNotEmpty && _isSquadMode) {
      return 'squad_${widget.groupId}';
    }
    return _isSquadMode ? 'squad_$_uid' : 'solo_$_uid';
  }

  PocketSpendCoupleTheme get _theme =>
      widget.coupleTheme ??
      PoketFocusPage.focusThemes[_themeIdx % PoketFocusPage.focusThemes.length];

  String get _todayKey {
    final n = DateTime.now();
    return '${n.year}-${n.month.toString().padLeft(2, '0')}-${n.day.toString().padLeft(2, '0')}';
  }

  @override
  void initState() {
    super.initState();
    _tabIndex = widget.initialTab.clamp(0, 4);
    _isSquadMode = widget.embeddedInGroup;
    _initData();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _quickAddCtrl.dispose();
    _tts.stop();
    super.dispose();
  }

  Future<void> _initData() async {
    final prefs = await SharedPreferences.getInstance();
    final savedTheme = prefs.getInt('poket_focus_theme_idx') ?? 0;
    final savedTarget = prefs.getInt('poket_focus_daily_target_$_uid') ?? 120;
    final savedPet = prefs.getString('poket_focus_selected_pet_$_scopeKey') ??
        prefs.getString('poket_focus_selected_pet_$_uid') ??
        prefs.getString('poket_focus_selected_pet_global') ??
        'elephant';
    _selectedPetId = savedPet;
    bool vip = false;
    try {
      vip = await PocketAdMobService.instance.isUserVip();
    } catch (_) {}
    PoketFocusPage.focusThemeNotifier.value = savedTheme;

    if (mounted) {
      setState(() {
        _themeIdx = savedTheme;
        _dailyTargetMins = savedTarget;
        _isVip = vip;
      });
    }
    PocketAdMobService.instance.showAppOpenAd(
      placement: PocketAdPlacement.appOpenLaunch,
    );
    await _loadScopedData();
  }

  Future<void> _loadScopedData() async {
    final prefs = await SharedPreferences.getInstance();
    final scopedPet = prefs.getString('poket_focus_selected_pet_$_scopeKey') ??
        prefs.getString('poket_focus_selected_pet_$_uid') ??
        prefs.getString('poket_focus_selected_pet_global');
    if (scopedPet != null && scopedPet.isNotEmpty && mounted) {
      setState(() => _selectedPetId = scopedPet);
    }
    final useCloudGroup =
        _isSquadMode && widget.groupId != null && widget.groupId!.isNotEmpty;

    List<Map<String, dynamic>> decodeList(String? raw) {
      if (raw == null || raw.isEmpty) return [];
      try {
        return List<Map<String, dynamic>>.from(jsonDecode(raw));
      } catch (_) {
        return [];
      }
    }

    List<Map<String, dynamic>> sessions;
    List<Map<String, dynamic>> exams;
    List<Map<String, dynamic>> timetable;
    List<Map<String, dynamic>> habits;
    List<Map<String, dynamic>> flashcards;
    List<Map<String, dynamic>> notes;

    if (useCloudGroup) {
      sessions = await PocketGangToolStorage.loadList(
        groupId: widget.groupId!,
        activityType: 'poket_focus_sessions',
        memberCount: 2,
      );
      exams = await PocketGangToolStorage.loadList(
        groupId: widget.groupId!,
        activityType: 'poket_focus_exams',
        memberCount: 2,
      );
      timetable = await PocketGangToolStorage.loadList(
        groupId: widget.groupId!,
        activityType: 'poket_focus_timetable',
        memberCount: 2,
      );
      habits = await PocketGangToolStorage.loadList(
        groupId: widget.groupId!,
        activityType: 'poket_focus_habits',
        memberCount: 2,
      );
      flashcards = await PocketGangToolStorage.loadList(
        groupId: widget.groupId!,
        activityType: 'poket_focus_flashcards',
        memberCount: 2,
      );
      notes = await PocketGangToolStorage.loadList(
        groupId: widget.groupId!,
        activityType: 'poket_focus_notes',
        memberCount: 2,
      );
    } else {
      sessions = decodeList(prefs.getString('poket_focus_sessions_$_scopeKey'));
      exams = decodeList(prefs.getString('poket_focus_exams_$_scopeKey'));
      timetable =
          decodeList(prefs.getString('poket_focus_timetable_$_scopeKey'));
      habits = decodeList(prefs.getString('poket_focus_habits_$_scopeKey'));
      flashcards =
          decodeList(prefs.getString('poket_focus_flashcards_$_scopeKey'));
      notes = decodeList(prefs.getString('poket_focus_notes_$_scopeKey'));
    }

    // Daily habit reset check if last reset date != today
    final lastHabitDate =
        prefs.getString('poket_focus_habit_date_$_scopeKey') ?? '';
    if (habits.isEmpty) {
      habits = _defaultHabits.map((e) => Map<String, dynamic>.from(e)).toList();
    } else if (lastHabitDate != _todayKey) {
      for (final h in habits) {
        h['done'] = false;
      }
      await prefs.setString('poket_focus_habit_date_$_scopeKey', _todayKey);
    }

    if (flashcards.isEmpty) {
      flashcards =
          _defaultFlashcards.map((e) => Map<String, dynamic>.from(e)).toList();
    }

    if (mounted) {
      setState(() {
        _sessions = sessions;
        _exams = exams;
        _timetable = timetable;
        _habits = habits;
        _flashcards = flashcards;
        _notes = notes;
        _isLoading = false;
      });
    }
  }

  Future<void> _persist(String bucket, List<Map<String, dynamic>> data) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('poket_focus_${bucket}_$_scopeKey', jsonEncode(data));
    if (bucket == 'habits') {
      await prefs.setString('poket_focus_habit_date_$_scopeKey', _todayKey);
    }
    if (_isSquadMode && widget.groupId != null && widget.groupId!.isNotEmpty) {
      await PocketGangToolStorage.saveList(
        groupId: widget.groupId!,
        activityType: 'poket_focus_$bucket',
        title: 'Poket Focus $bucket',
        userId: _uid,
        memberCount: 2,
        items: data,
      );
    }
  }

  Future<void> _cycleTheme() async {
    HapticFeedback.selectionClick();
    final nextIdx = (_themeIdx + 1) % PoketFocusPage.focusThemes.length;
    PoketFocusPage.focusThemeNotifier.value = nextIdx;
    setState(() => _themeIdx = nextIdx);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('poket_focus_theme_idx', nextIdx);
  }

  int get _todayFocusedMins {
    return _sessions
        .where((s) => s['date'] == _todayKey)
        .fold<int>(0, (sum, s) => sum + ((s['minutes'] as num?)?.toInt() ?? 0));
  }

  int get _totalFocusedMins {
    return _sessions.fold<int>(
        0, (sum, s) => sum + ((s['minutes'] as num?)?.toInt() ?? 0));
  }

  int get _studyStreakDays {
    if (_sessions.isEmpty) return 0;
    final dates = _sessions
        .map((s) => s['date']?.toString() ?? '')
        .where((d) => d.isNotEmpty)
        .toSet();
    int streak = 0;
    DateTime cursor = DateTime.now();
    for (int i = 0; i < 60; i++) {
      final k =
          '${cursor.year}-${cursor.month.toString().padLeft(2, '0')}-${cursor.day.toString().padLeft(2, '0')}';
      if (dates.contains(k)) {
        streak++;
      } else if (i > 0) {
        break;
      }
      cursor = cursor.subtract(const Duration(days: 1));
    }
    return streak;
  }

  void _setTimerPreset(int mins, {bool isBreak = false}) {
    _timer?.cancel();
    HapticFeedback.selectionClick();
    setState(() {
      _isRunning = false;
      _isBreakMode = isBreak;
      _presetMinutes = mins;
      _remainingSeconds = mins * 60;
    });
  }

  void _toggleTimer() {
    HapticFeedback.selectionClick();
    if (_isRunning) {
      _timer?.cancel();
      setState(() => _isRunning = false);
      return;
    }
    setState(() => _isRunning = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      if (_remainingSeconds <= 1) {
        t.cancel();
        HapticFeedback.heavyImpact();
        if (!_isBreakMode) {
          _recordSession(_presetMinutes);
        }
        setState(() {
          _isRunning = false;
          _isBreakMode = !_isBreakMode;
          _presetMinutes = _isBreakMode ? 5 : 25;
          _remainingSeconds = _presetMinutes * 60;
        });
      } else {
        setState(() => _remainingSeconds--);
      }
    });
  }

  Future<void> _recordSession(int minutes) async {
    if (minutes <= 0) return;
    final entry = {
      'id': DateTime.now().millisecondsSinceEpoch.toString(),
      'subject': _selectedSubject,
      'minutes': minutes,
      'date': _todayKey,
      'created_at': DateTime.now().toIso8601String(),
      'uid': _uid,
    };
    final updated = [entry, ..._sessions];
    setState(() => _sessions = updated);
    await _persist('sessions', updated);
  }

  Future<void> _speakText(String text) async {
    if (text.trim().isEmpty) return;
    try {
      await _tts.setLanguage(PocketLearningTrackService.ttsLocale);
      await _tts.setSpeechRate(0.46);
      await _tts.speak(text);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final t = _theme;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 340),
      curve: Curves.easeOutCubic,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: t.bgGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        appBar: widget.embeddedInGroup
            ? null
            : AppBar(
                backgroundColor: Colors.transparent,
                elevation: 0,
                leading: IconButton(
                  icon: Icon(Icons.arrow_back_ios_new_rounded,
                      color: t.textColor, size: 20),
                  onPressed: () => Navigator.pop(context),
                ),
                title: Text(
                  'Poket Focus',
                  style: GoogleFonts.outfit(
                    color: t.textColor,
                    fontWeight: FontWeight.w900,
                    fontSize: 20,
                    letterSpacing: -0.3,
                  ),
                ),
                actions: [
                  IconButton(
                    tooltip: 'Change Theme',
                    onPressed: _cycleTheme,
                    icon: Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            t.accent.withValues(alpha: 0.22),
                            t.secondaryAccent.withValues(alpha: 0.14),
                          ],
                        ),
                        shape: BoxShape.circle,
                        border:
                            Border.all(color: t.accent.withValues(alpha: 0.5)),
                      ),
                      child: Icon(Icons.palette_rounded,
                          color: t.accent, size: 18),
                    ),
                  ),
                ],
              ),
        body: _isLoading
            ? Center(child: CircularProgressIndicator(color: t.accent))
            : Column(
                children: [
                  Expanded(
                    child: IndexedStack(
                      index: _tabIndex,
                      children: [
                        _buildFocusTimerTab(),
                        _buildTasksOnlyTab(),
                        _buildScheduleOnlyTab(),
                        PocketGangDiagramHubWidget(
                          groupId: _scopeKey,
                          groupName: 'Poket Focus',
                          currentUserId: _uid,
                          coupleTheme: t,
                        ),
                        _buildPetsTab(),
                      ],
                    ),
                  ),
                ],
              ),
        floatingActionButton: (_tabIndex == 1 || _tabIndex == 2)
            ? FloatingActionButton.extended(
                backgroundColor: t.accent,
                foregroundColor: t.onAccentTextColor,
                onPressed: _openQuickContextualAdd,
                icon: const Icon(Icons.add_rounded),
                label: Text(
                  _tabIndex == 1 ? 'Add Task' : 'Add Slot',
                  style: GoogleFonts.outfit(fontWeight: FontWeight.w800),
                ),
              )
            : null,
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: _tabIndex,
          onTap: (i) => setState(() => _tabIndex = i),
          backgroundColor: t.cardColor,
          type: BottomNavigationBarType.fixed,
          selectedItemColor: t.accent,
          unselectedItemColor: t.subTextColor,
          selectedLabelStyle:
              GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 11.5),
          unselectedLabelStyle:
              GoogleFonts.outfit(fontWeight: FontWeight.w600, fontSize: 11),
          items: const [
            BottomNavigationBarItem(
                icon: Icon(Icons.timer_rounded), label: 'Focus'),
            BottomNavigationBarItem(
                icon: Icon(Icons.task_alt_rounded), label: 'Tasks'),
            BottomNavigationBarItem(
                icon: Icon(Icons.calendar_month_rounded), label: 'Schedule'),
            BottomNavigationBarItem(
                icon: Icon(Icons.hub_rounded), label: 'Diagram'),
            BottomNavigationBarItem(
                icon: Icon(Icons.pets_rounded), label: 'Pets'),
          ],
        ),
      ),
    );
  }

  Widget _buildModeChip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    final t = _theme;
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 9),
        decoration: BoxDecoration(
          color: selected ? t.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
        ),
        alignment: Alignment.center,
        child: Text(
          label,
          style: GoogleFonts.outfit(
            color: selected ? t.onAccentTextColor : t.subTextColor,
            fontWeight: FontWeight.w800,
            fontSize: 13,
          ),
        ),
      ),
    );
  }

  Future<void> _showTargetMinutesDialog() async {
    final t = _theme;
    final options = [60, 90, 120, 180, 240];
    await showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text('Daily Focus Target',
            style: GoogleFonts.outfit(
                color: t.textColor, fontWeight: FontWeight.w800)),
        content: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: options.map((m) {
            final sel = _dailyTargetMins == m;
            return ChoiceChip(
              label: Text(
                  '${m}m (${(m / 60).toStringAsFixed(m % 60 == 0 ? 0 : 1)}h)'),
              selected: sel,
              selectedColor: t.accent,
              labelStyle: TextStyle(
                color: sel ? t.onAccentTextColor : t.textColor,
                fontWeight: FontWeight.w700,
              ),
              onSelected: (_) async {
                final prefs = await SharedPreferences.getInstance();
                await prefs.setInt('poket_focus_daily_target_$_uid', m);
                if (mounted) setState(() => _dailyTargetMins = m);
                if (ctx.mounted) Navigator.pop(ctx);
              },
            );
          }).toList(),
        ),
      ),
    );
  }

  void _openQuickContextualAdd() {
    if (_tabIndex == 2) {
      _openAddTimetableDialog();
    } else {
      _openAddExamDialog();
    }
  }

  Widget _buildTasksOnlyTab() {
    final t = _theme;
    return _exams.isEmpty
        ? Center(
            child: Text(
              'No tasks or exams yet.\nTap + Add Task below!',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(color: t.subTextColor, fontSize: 13),
            ),
          )
        : ListView.builder(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 88),
            itemCount: _exams.length,
            itemBuilder: (_, idx) => _buildExamCard(_exams[idx]),
          );
  }

  Widget _buildScheduleOnlyTab() {
    final t = _theme;
    final daySlots = _timetable
        .where((s) => (s['weekday'] as num?)?.toInt() == _selectedWeekday)
        .toList();
    return Column(
      children: [
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          child: Row(
            children: List.generate(_weekdays.length, (i) {
              final sel = _selectedWeekday == i;
              return Padding(
                padding: const EdgeInsets.only(right: 6),
                child: ChoiceChip(
                  label: Text(_weekdays[i]),
                  selected: sel,
                  selectedColor: t.accent,
                  backgroundColor: t.cardColor,
                  labelStyle: GoogleFonts.outfit(
                    color: sel ? t.onAccentTextColor : t.textColor,
                    fontWeight: FontWeight.w800,
                    fontSize: 12,
                  ),
                  onSelected: (_) => setState(() => _selectedWeekday = i),
                ),
              );
            }),
          ),
        ),
        const SizedBox(height: 6),
        Expanded(
          child: daySlots.isEmpty
              ? Center(
                  child: Text(
                    'No study blocks for ${_weekdays[_selectedWeekday]}.\nTap + Add Slot to schedule!',
                    textAlign: TextAlign.center,
                    style:
                        GoogleFonts.inter(color: t.subTextColor, fontSize: 13),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 88),
                  itemCount: daySlots.length,
                  itemBuilder: (_, idx) {
                    final slot = daySlots[idx];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            t.cardColor,
                            t.cardColor.withValues(alpha: 0.85),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: t.borderColor),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 6),
                            decoration: BoxDecoration(
                              color: t.accent.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              slot['time']?.toString() ?? '09:00',
                              style: GoogleFonts.outfit(
                                color: t.accent,
                                fontWeight: FontWeight.w800,
                                fontSize: 12,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              slot['title']?.toString() ?? '',
                              style: GoogleFonts.outfit(
                                color: t.textColor,
                                fontWeight: FontWeight.w700,
                                fontSize: 14,
                              ),
                            ),
                          ),
                          IconButton(
                            icon: Icon(Icons.delete_outline_rounded,
                                color: t.subTextColor, size: 18),
                            onPressed: () async {
                              final updated = List<Map<String, dynamic>>.from(
                                  _timetable)
                                ..removeWhere((s) => s['id'] == slot['id']);
                              setState(() => _timetable = updated);
                              await _persist('timetable', updated);
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildHabitsTab() => _buildTodayDashboardTab();

  // ---------------------------------------------------------------------------
  // 1. TODAY DASHBOARD
  // ---------------------------------------------------------------------------
  Widget _buildTodayDashboardTab() {
    final t = _theme;
    final todayMins = _todayFocusedMins;
    final pct = (_dailyTargetMins > 0 ? todayMins / _dailyTargetMins : 0.0)
        .clamp(0.0, 1.0);
    final pendingExams = _exams.where((e) => e['done'] != true).toList();
    final habitsDone = _habits.where((h) => h['done'] == true).length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 88),
      children: [
        // Hero Focus Card
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: t.cardColor,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: t.borderColor),
          ),
          child: Row(
            children: [
              SizedBox(
                width: 78,
                height: 78,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 78,
                      height: 78,
                      child: CircularProgressIndicator(
                        value: pct,
                        strokeWidth: 8,
                        backgroundColor: t.textColor.withValues(alpha: 0.1),
                        valueColor: AlwaysStoppedAnimation(t.accent),
                      ),
                    ),
                    Text(
                      '${(pct * 100).round()}%',
                      style: GoogleFonts.outfit(
                        color: t.textColor,
                        fontWeight: FontWeight.w900,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Today\'s Study Focus',
                      style: GoogleFonts.outfit(
                        color: t.subTextColor,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      '${todayMins}m / ${_dailyTargetMins}m',
                      style: GoogleFonts.outfit(
                        color: t.textColor,
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      crossAxisAlignment: WrapCrossAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: t.accent.withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '🔥 $_studyStreakDays day streak',
                            style: GoogleFonts.outfit(
                              color: t.accent,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                        GestureDetector(
                          onTap: () => setState(() => _tabIndex = 1),
                          child: Text(
                            'Start Timer ➔',
                            style: GoogleFonts.outfit(
                              color: t.secondaryAccent,
                              fontSize: 11.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Quick Add Homework / Habit
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            color: t.cardColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: t.borderColor),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _quickAddCtrl,
                  style: TextStyle(color: t.textColor, fontSize: 13.5),
                  decoration: InputDecoration(
                    hintText: 'Quick add daily study habit...',
                    hintStyle: TextStyle(color: t.subTextColor, fontSize: 13),
                    border: InputBorder.none,
                  ),
                ),
              ),
              IconButton(
                icon: Icon(Icons.add_circle_rounded, color: t.accent),
                onPressed: () async {
                  final text = _quickAddCtrl.text.trim();
                  if (text.isEmpty) return;
                  _quickAddCtrl.clear();
                  final updated = [
                    {
                      'id': 'hab_${DateTime.now().millisecondsSinceEpoch}',
                      'title': text,
                      'done': false,
                      'streak': 1,
                    },
                    ..._habits,
                  ];
                  setState(() => _habits = updated);
                  await _persist('habits', updated);
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Daily Study Habits (Consolidated seamlessly)
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                'Daily Study Habits ($habitsDone/${_habits.length})',
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.outfit(
                  color: t.textColor,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              'Resets daily',
              style: GoogleFonts.inter(color: t.subTextColor, fontSize: 11.5),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ..._habits.asMap().entries.map((e) {
          final idx = e.key;
          final h = e.value;
          final done = h['done'] == true;
          return Container(
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: t.cardColor,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                  color:
                      done ? t.accent.withValues(alpha: 0.45) : t.borderColor),
            ),
            child: CheckboxListTile(
              value: done,
              activeColor: t.accent,
              checkColor: t.onAccentTextColor,
              title: Text(
                h['title']?.toString() ?? '',
                style: GoogleFonts.outfit(
                  color: t.textColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 13.5,
                  decoration: done ? TextDecoration.lineThrough : null,
                ),
              ),
              subtitle: Text(
                'Streak: ${h['streak'] ?? 1}d',
                style: GoogleFonts.inter(color: t.subTextColor, fontSize: 11),
              ),
              secondary: IconButton(
                icon: Icon(Icons.delete_outline_rounded,
                    color: t.subTextColor, size: 18),
                onPressed: () async {
                  final copy = List<Map<String, dynamic>>.from(_habits)
                    ..removeAt(idx);
                  setState(() => _habits = copy);
                  await _persist('habits', copy);
                },
              ),
              onChanged: (v) async {
                final copy =
                    _habits.map((x) => Map<String, dynamic>.from(x)).toList();
                final prevDone = copy[idx]['done'] == true;
                copy[idx]['done'] = v == true;
                if (!prevDone && v == true) {
                  copy[idx]['streak'] =
                      ((copy[idx]['streak'] as num?)?.toInt() ?? 0) + 1;
                }
                setState(() => _habits = copy);
                await _persist('habits', copy);
              },
            ),
          );
        }),
        const SizedBox(height: 14),

        // Upcoming Exams & Deadlines Preview
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                'Upcoming Exams & Homework',
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.outfit(
                  color: t.textColor,
                  fontSize: 15,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            TextButton(
              onPressed: () => setState(() => _tabIndex = 2),
              child: Text('Open Planner',
                  style: GoogleFonts.outfit(
                      color: t.accent, fontWeight: FontWeight.w700)),
            ),
          ],
        ),
        if (pendingExams.isEmpty)
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: t.cardColor,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: t.borderColor),
            ),
            child: Text(
              'No pending exams or homework. Tap + Add to plan your study schedule!',
              style: GoogleFonts.inter(color: t.subTextColor, fontSize: 12.5),
            ),
          )
        else
          ...pendingExams.take(3).map((ex) => _buildExamCard(ex)),
      ],
    );
  }

  // ---------------------------------------------------------------------------
  // 2. FOCUS POMODORO & DEEP WORK TAB
  // ---------------------------------------------------------------------------
  Widget _buildFocusTimerTab() {
    final t = _theme;
    final total = _presetMinutes * 60;
    final progress = total > 0 ? 1.0 - (_remainingSeconds / total) : 0.0;
    final mins = (_remainingSeconds ~/ 60).toString().padLeft(2, '0');
    final secs = (_remainingSeconds % 60).toString().padLeft(2, '0');

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        // 🐾 Interactive Flame Focus Pet Habitat (~half screen)
        _PixelFocusPetCard(
          theme: t,
          scopeKey: _scopeKey,
          isFocusRunning: _isRunning,
          selectedPetId: _selectedPetId,
        ),
        const SizedBox(height: 10),

        // ⏱️ Minimal Start Focus Strip right above Quick Notes
        _buildMinimalTimerStrip(t, mins, secs),
        const SizedBox(height: 10),

        // 📝 Minimal Quick Notes Card (Full-Screen Note Editor)
        _buildQuickNotesCard(t),
        const SizedBox(height: 14),

        // Preset Chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: [
              _presetPill('25m Pomodoro', !_isBreakMode && _presetMinutes == 25,
                  () => _setTimerPreset(25)),
              const SizedBox(width: 8),
              _presetPill(
                  '50m Deep Work',
                  !_isBreakMode && _presetMinutes == 50,
                  () => _setTimerPreset(50)),
              const SizedBox(width: 8),
              _presetPill('15m Sprint', !_isBreakMode && _presetMinutes == 15,
                  () => _setTimerPreset(15)),
              const SizedBox(width: 8),
              _presetPill('5m Break', _isBreakMode && _presetMinutes == 5,
                  () => _setTimerPreset(5, isBreak: true)),
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Subject selector
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: _subjects.map((sub) {
              final sel = _selectedSubject == sub;
              return Padding(
                padding: const EdgeInsets.only(right: 8),
                child: ChoiceChip(
                  label: Text(sub),
                  selected: sel,
                  selectedColor: t.secondaryAccent,
                  backgroundColor: t.cardColor,
                  labelStyle: GoogleFonts.outfit(
                    color: sel ? Colors.black : t.textColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                  onSelected: (_) => setState(() => _selectedSubject = sub),
                ),
              );
            }).toList(),
          ),
        ),
        const SizedBox(height: 18),

        // Clock Circle Card
        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: t.cardColor,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: t.borderColor),
          ),
          child: Column(
            children: [
              SizedBox(
                width: 190,
                height: 190,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    SizedBox(
                      width: 190,
                      height: 190,
                      child: CircularProgressIndicator(
                        value: progress.clamp(0.0, 1.0),
                        strokeWidth: 11,
                        backgroundColor: t.textColor.withValues(alpha: 0.1),
                        valueColor: AlwaysStoppedAnimation(
                            _isBreakMode ? t.secondaryAccent : t.accent),
                      ),
                    ),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          '$mins:$secs',
                          style: GoogleFonts.outfit(
                            color: t.textColor,
                            fontSize: 40,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          _isBreakMode
                              ? 'RECHARGE BREAK'
                              : _selectedSubject.toUpperCase(),
                          style: GoogleFonts.inter(
                            color: t.subTextColor,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.1,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 10,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  ElevatedButton.icon(
                    onPressed: _toggleTimer,
                    icon: Icon(_isRunning
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded),
                    label: Text(_isRunning ? 'Pause' : 'Start Focus',
                        style: GoogleFonts.outfit(fontWeight: FontWeight.w800)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: t.accent,
                      foregroundColor: t.onAccentTextColor,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 22, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed: () =>
                        _setTimerPreset(_presetMinutes, isBreak: _isBreakMode),
                    icon: const Icon(Icons.refresh_rounded, size: 18),
                    label: const Text('Reset'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: t.textColor,
                      side: BorderSide(color: t.borderColor),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 12),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ],
              ),
              if (!_isBreakMode) ...[
                const SizedBox(height: 10),
                TextButton(
                  onPressed: () async {
                    final elapsed =
                        ((_presetMinutes * 60 - _remainingSeconds) ~/ 60)
                            .clamp(1, _presetMinutes);
                    await _recordSession(elapsed);
                    _setTimerPreset(_presetMinutes);
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                              '✅ Logged ${elapsed}m for $_selectedSubject!'),
                          backgroundColor: t.accent,
                        ),
                      );
                    }
                  },
                  child: Text(
                    'Finish & Log Session Now',
                    style: GoogleFonts.outfit(
                      color: t.secondaryAccent,
                      fontWeight: FontWeight.w700,
                      fontSize: 12.5,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'Recent Sessions (${_sessions.length})',
          style: GoogleFonts.outfit(
            color: t.textColor,
            fontSize: 14.5,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 8),
        ..._sessions.take(6).map((s) => Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: t.cardColor,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: t.borderColor),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${s['subject'] ?? 'Study'} • ${s['date'] ?? ''}',
                    style: GoogleFonts.outfit(
                      color: t.textColor,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                  Text(
                    '+${s['minutes'] ?? 0}m',
                    style: GoogleFonts.outfit(
                      color: t.accent,
                      fontWeight: FontWeight.w900,
                      fontSize: 13.5,
                    ),
                  ),
                ],
              ),
            )),
      ],
    );
  }

  Widget _presetPill(String label, bool active, VoidCallback onTap) {
    final t = _theme;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
        decoration: BoxDecoration(
          color: active ? t.accent : t.cardColor,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: active ? t.accent : t.borderColor),
        ),
        child: Text(
          label,
          style: GoogleFonts.outfit(
            color: active ? t.onAccentTextColor : t.textColor,
            fontWeight: FontWeight.w800,
            fontSize: 12,
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 3. PLANNER TAB (EXAMS & HOMEWORK + WEEKLY TIMETABLE)
  // ---------------------------------------------------------------------------
  Widget _buildPlannerTab() {
    final t = _theme;
    final daySlots = _timetable
        .where((s) => (s['weekday'] as num?)?.toInt() == _selectedWeekday)
        .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
          child: Row(
            children: [
              _subTabChip(
                  '📝 Exams & Tasks (${_exams.length})',
                  _plannerSubTab == 0,
                  () => setState(() => _plannerSubTab = 0)),
              const SizedBox(width: 8),
              _subTabChip('📅 Timetable', _plannerSubTab == 1,
                  () => setState(() => _plannerSubTab = 1)),
            ],
          ),
        ),
        if (_plannerSubTab == 1) ...[
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: List.generate(_weekdays.length, (i) {
                final sel = _selectedWeekday == i;
                return Padding(
                  padding: const EdgeInsets.only(right: 6),
                  child: ChoiceChip(
                    label: Text(_weekdays[i]),
                    selected: sel,
                    selectedColor: t.accent,
                    backgroundColor: t.cardColor,
                    labelStyle: GoogleFonts.outfit(
                      color: sel ? t.onAccentTextColor : t.textColor,
                      fontWeight: FontWeight.w800,
                      fontSize: 12,
                    ),
                    onSelected: (_) => setState(() => _selectedWeekday = i),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 8),
        ],
        Expanded(
          child: _plannerSubTab == 0
              ? (_exams.isEmpty
                  ? Center(
                      child: Text(
                        'No exams or assignments added.\nTap + Add Exam/Task below.',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                            color: t.subTextColor, fontSize: 13),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 88),
                      itemCount: _exams.length,
                      itemBuilder: (_, idx) => _buildExamCard(_exams[idx]),
                    ))
              : (daySlots.isEmpty
                  ? Center(
                      child: Text(
                        'No classes/study blocks for ${_weekdays[_selectedWeekday]}.\nTap + Add Slot to schedule!',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                            color: t.subTextColor, fontSize: 13),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 88),
                      itemCount: daySlots.length,
                      itemBuilder: (_, idx) {
                        final slot = daySlots[idx];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: t.cardColor,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: t.borderColor),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: t.accent.withValues(alpha: 0.16),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Text(
                                  slot['time']?.toString() ?? '09:00',
                                  style: GoogleFonts.outfit(
                                    color: t.accent,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 12,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      slot['subject']?.toString() ?? 'Study',
                                      style: GoogleFonts.outfit(
                                        color: t.textColor,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 14,
                                      ),
                                    ),
                                    if ((slot['topic']?.toString() ?? '')
                                        .isNotEmpty)
                                      Text(
                                        slot['topic'].toString(),
                                        style: GoogleFonts.inter(
                                          color: t.subTextColor,
                                          fontSize: 12,
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                              IconButton(
                                icon: Icon(Icons.delete_outline,
                                    color: t.subTextColor, size: 18),
                                onPressed: () async {
                                  final copy = _timetable
                                      .where((x) => x['id'] != slot['id'])
                                      .toList();
                                  setState(() => _timetable = copy);
                                  await _persist('timetable', copy);
                                },
                              ),
                            ],
                          ),
                        );
                      },
                    )),
        ),
      ],
    );
  }

  Widget _buildExamCard(Map<String, dynamic> item) {
    final t = _theme;
    final done = item['done'] == true;
    final due =
        DateTime.tryParse(item['due_date']?.toString() ?? '') ?? DateTime.now();
    final nowDay =
        DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
    final daysLeft = due.difference(nowDay).inDays;
    final badge = daysLeft <= 0
        ? 'Today'
        : (daysLeft == 1 ? '1d left' : '${daysLeft}d left');

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: t.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: t.borderColor),
      ),
      child: Row(
        children: [
          Checkbox(
            value: done,
            activeColor: t.accent,
            checkColor: t.onAccentTextColor,
            onChanged: (v) async {
              final copy =
                  _exams.map((e) => Map<String, dynamic>.from(e)).toList();
              final targetIdx = copy.indexWhere((e) => e['id'] == item['id']);
              if (targetIdx != -1) {
                copy[targetIdx]['done'] = v == true;
                setState(() => _exams = copy);
                await _persist('exams', copy);
              }
            },
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item['title']?.toString() ?? '',
                  style: GoogleFonts.outfit(
                    color: t.textColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                    decoration: done ? TextDecoration.lineThrough : null,
                  ),
                ),
                Text(
                  '${item['type'] ?? 'Exam'} • ${item['subject'] ?? 'General'}',
                  style:
                      GoogleFonts.inter(color: t.subTextColor, fontSize: 11.5),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: t.accent.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              badge,
              style: GoogleFonts.outfit(
                color: t.accent,
                fontSize: 11,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          IconButton(
            icon: Icon(Icons.delete_outline, color: t.subTextColor, size: 18),
            onPressed: () async {
              final copy = _exams.where((e) => e['id'] != item['id']).toList();
              setState(() => _exams = copy);
              await _persist('exams', copy);
            },
          ),
        ],
      ),
    );
  }

  void _showPremiumLimitDialog(String itemLabel) {
    final t = _theme;
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: t.cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(Icons.workspace_premium_rounded, color: t.accent),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Unlock Unlimited $itemLabel',
                style: GoogleFonts.outfit(
                    color: t.textColor,
                    fontWeight: FontWeight.w800,
                    fontSize: 17),
              ),
            ),
          ],
        ),
        content: Text(
          'Free plan includes up to $_freeItemLimit $itemLabel. Upgrade to Poket VIP (₹99) to create unlimited $itemLabel!',
          style: TextStyle(color: t.subTextColor, fontSize: 13.5, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Later', style: TextStyle(color: t.subTextColor)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: t.accent,
              foregroundColor: t.onAccentTextColor,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () async {
              Navigator.pop(ctx);
              await Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SubscriptionPage()),
              );
              final vip = await PocketAdMobService.instance.isUserVip();
              if (mounted) setState(() => _isVip = vip);
            },
            child: const Text('Upgrade ₹99',
                style: TextStyle(fontWeight: FontWeight.w800)),
          ),
        ],
      ),
    );
  }

  Future<void> _openAddExamDialog() async {
    // Poket Focus is 100% free (no task limit)
    final t = _theme;
    final titleCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
    String subject = _subjects.first;
    String kind = 'Task';
    String priority = 'Medium';
    DateTime due = DateTime.now().add(const Duration(days: 1));

    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (ctx) => StatefulBuilder(
          builder: (ctx, setM) => Scaffold(
            backgroundColor: t.bgGradient.first,
            appBar: AppBar(
              backgroundColor: t.cardColor,
              foregroundColor: t.textColor,
              elevation: 0,
              title: Text(
                'New Task / Study Note',
                style: GoogleFonts.outfit(fontWeight: FontWeight.w800),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    if (titleCtrl.text.trim().isEmpty) return;
                    Navigator.pop(ctx, true);
                  },
                  child: Text(
                    'Save ✓',
                    style: GoogleFonts.outfit(
                      color: t.accent,
                      fontWeight: FontWeight.w900,
                      fontSize: 15,
                    ),
                  ),
                ),
              ],
            ),
            body: ListView(
              padding: const EdgeInsets.all(18),
              children: [
                TextField(
                  controller: titleCtrl,
                  autofocus: true,
                  style: GoogleFonts.outfit(
                      color: t.textColor,
                      fontSize: 18,
                      fontWeight: FontWeight.w700),
                  decoration: InputDecoration(
                    labelText: 'Task Title',
                    hintText: 'e.g. Complete Chapter 4 Quiz',
                    labelStyle: TextStyle(color: t.subTextColor),
                    hintStyle: TextStyle(color: t.subTextColor),
                    filled: true,
                    fillColor: t.cardColor,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: notesCtrl,
                  maxLines: 6,
                  style: GoogleFonts.inter(color: t.textColor, fontSize: 14),
                  decoration: InputDecoration(
                    labelText: 'Notes / Details',
                    hintText: 'Write study notes, checklist, or key points...',
                    alignLabelWithHint: true,
                    labelStyle: TextStyle(color: t.subTextColor),
                    hintStyle: TextStyle(color: t.subTextColor),
                    filled: true,
                    fillColor: t.cardColor,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  initialValue: subject,
                  dropdownColor: t.cardColor,
                  style: TextStyle(color: t.textColor),
                  decoration: InputDecoration(
                    labelText: 'Subject / Track',
                    labelStyle: TextStyle(color: t.subTextColor),
                    filled: true,
                    fillColor: t.cardColor,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  items: _subjects
                      .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setM(() => subject = v);
                  },
                ),
                const SizedBox(height: 14),
                Text('Category',
                    style: GoogleFonts.outfit(
                        color: t.subTextColor, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: ['Task', 'Exam', 'Homework', 'Revision'].map((k) {
                    final sel = kind == k;
                    return ChoiceChip(
                      label: Text(k),
                      selected: sel,
                      selectedColor: t.accent,
                      labelStyle: TextStyle(
                        color: sel ? t.onAccentTextColor : t.textColor,
                        fontWeight: FontWeight.w700,
                      ),
                      onSelected: (_) => setM(() => kind = k),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 14),
                Text('Priority',
                    style: GoogleFonts.outfit(
                        color: t.subTextColor, fontWeight: FontWeight.w700)),
                const SizedBox(height: 6),
                Wrap(
                  spacing: 8,
                  children: ['Low', 'Medium', 'High'].map((p) {
                    final sel = priority == p;
                    return ChoiceChip(
                      label: Text(p),
                      selected: sel,
                      selectedColor: t.accent,
                      labelStyle: TextStyle(
                        color: sel ? t.onAccentTextColor : t.textColor,
                        fontWeight: FontWeight.w700,
                      ),
                      onSelected: (_) => setM(() => priority = p),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 14),
                ListTile(
                  tileColor: t.cardColor,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  leading: Icon(Icons.calendar_today_rounded, color: t.accent),
                  title: Text('Due Date: ${due.day}/${due.month}/${due.year}',
                      style: TextStyle(
                          color: t.textColor, fontWeight: FontWeight.w700)),
                  trailing: Text('Change', style: TextStyle(color: t.accent)),
                  onTap: () async {
                    final picked = await showDatePicker(
                      context: ctx,
                      initialDate: due,
                      firstDate:
                          DateTime.now().subtract(const Duration(days: 1)),
                      lastDate: DateTime.now().add(const Duration(days: 365)),
                    );
                    if (picked != null) setM(() => due = picked);
                  },
                ),
                const SizedBox(height: 24),
                SizedBox(
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      if (titleCtrl.text.trim().isEmpty) return;
                      Navigator.pop(ctx, true);
                    },
                    icon: const Icon(Icons.check_circle_rounded),
                    label: Text(
                      'Save Task',
                      style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: t.accent,
                      foregroundColor: t.onAccentTextColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (saved == true && titleCtrl.text.trim().isNotEmpty) {
      final updated = [
        {
          'id': 'ex_${DateTime.now().millisecondsSinceEpoch}',
          'title': titleCtrl.text.trim(),
          'notes': notesCtrl.text.trim(),
          'subject': subject,
          'type': kind,
          'priority': priority,
          'due_date': due.toIso8601String(),
          'done': false,
        },
        ..._exams,
      ];
      setState(() => _exams = updated);
      await _persist('exams', updated);
    }
  }

  Future<void> _openAddTimetableDialog() async {
    // Poket Focus is 100% free (no schedule limit)
    final t = _theme;
    final topicCtrl = TextEditingController();
    final notesCtrl = TextEditingController();
    TimeOfDay pickedTime = const TimeOfDay(hour: 9, minute: 0);
    int dayIdx = _selectedWeekday;
    String subject = _subjects.first;
    bool repeatWeekly = true;

    String formatTod(TimeOfDay tod) {
      final h = tod.hourOfPeriod == 0 ? 12 : tod.hourOfPeriod;
      final m = tod.minute.toString().padLeft(2, '0');
      final p = tod.period == DayPeriod.am ? 'AM' : 'PM';
      return '${h.toString().padLeft(2, '0')}:$m $p';
    }

    final saved = await Navigator.of(context).push<bool>(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (ctx) => StatefulBuilder(
          builder: (ctx, setM) => Scaffold(
            backgroundColor: t.bgGradient.first,
            appBar: AppBar(
              backgroundColor: t.cardColor,
              foregroundColor: t.textColor,
              elevation: 0,
              title: Text(
                'Schedule Study Slot',
                style: GoogleFonts.outfit(fontWeight: FontWeight.w800),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, true),
                  child: Text(
                    'Save ✓',
                    style: GoogleFonts.outfit(
                      color: t.accent,
                      fontWeight: FontWeight.w900,
                      fontSize: 15,
                    ),
                  ),
                ),
              ],
            ),
            body: ListView(
              padding: const EdgeInsets.all(18),
              children: [
                Text('Day of Week',
                    style: GoogleFonts.outfit(
                        color: t.subTextColor, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  children: List.generate(_weekdays.length, (i) {
                    final sel = dayIdx == i;
                    return ChoiceChip(
                      label: Text(_weekdays[i]),
                      selected: sel,
                      selectedColor: t.accent,
                      labelStyle: TextStyle(
                        color: sel ? t.onAccentTextColor : t.textColor,
                        fontWeight: FontWeight.w700,
                      ),
                      onSelected: (_) => setM(() => dayIdx = i),
                    );
                  }),
                ),
                const SizedBox(height: 16),
                ListTile(
                  tileColor: t.cardColor,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  leading: Icon(Icons.access_time_rounded, color: t.accent),
                  title: Text('Time: ${formatTod(pickedTime)}',
                      style: GoogleFonts.outfit(
                          color: t.textColor, fontWeight: FontWeight.w800)),
                  trailing: Text('Pick Time', style: TextStyle(color: t.accent)),
                  onTap: () async {
                    final res = await showTimePicker(
                      context: ctx,
                      initialTime: pickedTime,
                    );
                    if (res != null) setM(() => pickedTime = res);
                  },
                ),
                const SizedBox(height: 14),
                DropdownButtonFormField<String>(
                  initialValue: subject,
                  dropdownColor: t.cardColor,
                  style: TextStyle(color: t.textColor),
                  decoration: InputDecoration(
                    labelText: 'Subject / Track',
                    labelStyle: TextStyle(color: t.subTextColor),
                    filled: true,
                    fillColor: t.cardColor,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  items: _subjects
                      .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setM(() => subject = v);
                  },
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: topicCtrl,
                  style: GoogleFonts.outfit(color: t.textColor, fontSize: 16),
                  decoration: InputDecoration(
                    labelText: 'Topic / Chapter',
                    hintText: 'e.g. Grammar + Speaking 30 mins',
                    labelStyle: TextStyle(color: t.subTextColor),
                    hintStyle: TextStyle(color: t.subTextColor),
                    filled: true,
                    fillColor: t.cardColor,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                ),
                const SizedBox(height: 14),
                TextField(
                  controller: notesCtrl,
                  maxLines: 3,
                  style: GoogleFonts.inter(color: t.textColor, fontSize: 14),
                  decoration: InputDecoration(
                    labelText: 'Schedule Notes (optional)',
                    labelStyle: TextStyle(color: t.subTextColor),
                    filled: true,
                    fillColor: t.cardColor,
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                ),
                const SizedBox(height: 10),
                SwitchListTile(
                  tileColor: t.cardColor,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                  activeColor: t.accent,
                  title: Text('Repeat Weekly',
                      style: TextStyle(
                          color: t.textColor, fontWeight: FontWeight.w700)),
                  value: repeatWeekly,
                  onChanged: (v) => setM(() => repeatWeekly = v),
                ),
                const SizedBox(height: 24),
                SizedBox(
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: () => Navigator.pop(ctx, true),
                    icon: const Icon(Icons.event_available_rounded),
                    label: Text(
                      'Save Schedule Slot',
                      style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w900, fontSize: 16),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: t.accent,
                      foregroundColor: t.onAccentTextColor,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );

    if (saved == true) {
      final updated = [
        ..._timetable,
        {
          'id': 'tt_${DateTime.now().millisecondsSinceEpoch}',
          'weekday': dayIdx,
          'time': formatTod(pickedTime),
          'subject': subject,
          'topic': topicCtrl.text.trim(),
          'notes': notesCtrl.text.trim(),
          'repeat_weekly': repeatWeekly,
        }
      ];
      setState(() {
        _selectedWeekday = dayIdx;
        _timetable = updated;
      });
      await _persist('timetable', updated);
    }
  }

  // ---------------------------------------------------------------------------
  // 4. VAULT TAB (ACTIVE RECALL FLASHCARDS + FORMULA & MISTAKE NOTES)
  // ---------------------------------------------------------------------------
  Widget _buildVaultTab() {
    final t = _theme;
    final mastered = _flashcards.where((c) => c['mastered'] == true).length;
    final safeIdx = _flashcards.isEmpty
        ? 0
        : _flashcardIndex.clamp(0, _flashcards.length - 1);
    final currentCard = _flashcards.isNotEmpty ? _flashcards[safeIdx] : null;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
          child: Row(
            children: [
              _subTabChip('🃏 Flashcards ($mastered/${_flashcards.length})',
                  _vaultSubTab == 0, () => setState(() => _vaultSubTab = 0)),
              const SizedBox(width: 8),
              _subTabChip('📐 Formulas & Notes (${_notes.length})',
                  _vaultSubTab == 1, () => setState(() => _vaultSubTab = 1)),
            ],
          ),
        ),
        Expanded(
          child: _vaultSubTab == 0
              ? Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 84),
                  child: currentCard == null
                      ? Center(
                          child: Text(
                            'No flashcards yet. Tap + Add Card!',
                            style: GoogleFonts.inter(color: t.subTextColor),
                          ),
                        )
                      : Column(
                          children: [
                            Expanded(
                              child: GestureDetector(
                                onTap: () {
                                  HapticFeedback.selectionClick();
                                  setState(
                                      () => _showCardBack = !_showCardBack);
                                },
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(24),
                                  decoration: BoxDecoration(
                                    color: t.cardColor,
                                    borderRadius: BorderRadius.circular(24),
                                    border: Border.all(
                                      color: _showCardBack
                                          ? t.secondaryAccent
                                          : t.accent.withValues(alpha: 0.45),
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 9, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: t.accent
                                                  .withValues(alpha: 0.16),
                                              borderRadius:
                                                  BorderRadius.circular(8),
                                            ),
                                            child: Text(
                                              currentCard['subject']
                                                      ?.toString() ??
                                                  'Study',
                                              style: GoogleFonts.outfit(
                                                color: t.accent,
                                                fontSize: 11,
                                                fontWeight: FontWeight.w800,
                                              ),
                                            ),
                                          ),
                                          IconButton(
                                            icon: Icon(Icons.volume_up_rounded,
                                                color: t.accent),
                                            onPressed: () => _speakText(
                                              (_showCardBack
                                                          ? currentCard['back']
                                                          : currentCard[
                                                              'front'])
                                                      ?.toString() ??
                                                  '',
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      Text(
                                        _showCardBack
                                            ? 'ANSWER / EXPLANATION'
                                            : 'TAP CARD TO REVEAL',
                                        style: GoogleFonts.inter(
                                          color: _showCardBack
                                              ? t.secondaryAccent
                                              : t.subTextColor,
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.w800,
                                          letterSpacing: 1.2,
                                        ),
                                      ),
                                      const SizedBox(height: 14),
                                      Text(
                                        (_showCardBack
                                                    ? currentCard['back']
                                                    : currentCard['front'])
                                                ?.toString() ??
                                            '',
                                        textAlign: TextAlign.center,
                                        style: GoogleFonts.outfit(
                                          color: t.textColor,
                                          fontSize: _showCardBack ? 18 : 24,
                                          fontWeight: FontWeight.w800,
                                        ),
                                      ),
                                      const Spacer(),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                IconButton(
                                  onPressed: () => setState(() {
                                    _flashcardIndex = (_flashcardIndex -
                                            1 +
                                            _flashcards.length) %
                                        _flashcards.length;
                                    _showCardBack = false;
                                  }),
                                  icon: Icon(Icons.arrow_back_ios_rounded,
                                      color: t.textColor),
                                ),
                                ElevatedButton.icon(
                                  onPressed: () async {
                                    final copy = _flashcards
                                        .map(
                                            (e) => Map<String, dynamic>.from(e))
                                        .toList();
                                    copy[safeIdx]['mastered'] =
                                        !(copy[safeIdx]['mastered'] == true);
                                    setState(() => _flashcards = copy);
                                    await _persist('flashcards', copy);
                                  },
                                  icon: Icon(
                                    currentCard['mastered'] == true
                                        ? Icons.check_circle_rounded
                                        : Icons.star_outline_rounded,
                                    size: 18,
                                  ),
                                  label: Text(
                                    currentCard['mastered'] == true
                                        ? 'Mastered ✓'
                                        : 'Got It',
                                    style: GoogleFonts.outfit(
                                        fontWeight: FontWeight.w800),
                                  ),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor:
                                        currentCard['mastered'] == true
                                            ? t.secondaryAccent
                                            : t.cardColor,
                                    foregroundColor:
                                        currentCard['mastered'] == true
                                            ? Colors.black
                                            : t.textColor,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () => setState(() {
                                    _flashcardIndex = (_flashcardIndex + 1) %
                                        _flashcards.length;
                                    _showCardBack = false;
                                  }),
                                  icon: Icon(Icons.arrow_forward_ios_rounded,
                                      color: t.textColor),
                                ),
                              ],
                            ),
                          ],
                        ),
                )
              : (_notes.isEmpty
                  ? Center(
                      child: Text(
                        'Save formulas, grammar rules & mistake logs here.\nTap + Add Note below!',
                        textAlign: TextAlign.center,
                        style: GoogleFonts.inter(
                            color: t.subTextColor, fontSize: 13),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 88),
                      itemCount: _notes.length,
                      itemBuilder: (_, idx) {
                        final n = _notes[idx];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: t.cardColor,
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: t.borderColor),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: t.accent.withValues(alpha: 0.16),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      n['subject']?.toString() ?? 'Note',
                                      style: GoogleFonts.outfit(
                                        color: t.accent,
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                  const Spacer(),
                                  IconButton(
                                    icon: Icon(Icons.volume_up_rounded,
                                        color: t.subTextColor, size: 18),
                                    onPressed: () => _speakText(
                                        n['content']?.toString() ?? ''),
                                  ),
                                  IconButton(
                                    icon: Icon(Icons.delete_outline,
                                        color: t.subTextColor, size: 18),
                                    onPressed: () async {
                                      final copy =
                                          List<Map<String, dynamic>>.from(
                                              _notes)
                                            ..removeAt(idx);
                                      setState(() => _notes = copy);
                                      await _persist('notes', copy);
                                    },
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                n['title']?.toString() ?? '',
                                style: GoogleFonts.outfit(
                                  color: t.textColor,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14.5,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                n['content']?.toString() ?? '',
                                style: GoogleFonts.inter(
                                  color: t.subTextColor,
                                  fontSize: 12.5,
                                  height: 1.4,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    )),
        ),
      ],
    );
  }

  Future<void> _openAddFlashcardDialog() async {
    final t = _theme;
    final frontCtrl = TextEditingController();
    final backCtrl = TextEditingController();
    String subject = _subjects.first;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setM) => AlertDialog(
          backgroundColor: t.cardColor,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text('New Flashcard',
              style: GoogleFonts.outfit(
                  color: t.textColor, fontWeight: FontWeight.w800)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: subject,
                dropdownColor: t.cardColor,
                style: TextStyle(color: t.textColor),
                items: _subjects
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setM(() => subject = v);
                },
              ),
              TextField(
                controller: frontCtrl,
                style: TextStyle(color: t.textColor),
                decoration: InputDecoration(
                  labelText: 'Front (Question / Word)',
                  labelStyle: TextStyle(color: t.subTextColor),
                ),
              ),
              TextField(
                controller: backCtrl,
                maxLines: 2,
                style: TextStyle(color: t.textColor),
                decoration: InputDecoration(
                  labelText: 'Back (Answer / Formula)',
                  labelStyle: TextStyle(color: t.subTextColor),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text('Cancel', style: TextStyle(color: t.subTextColor))),
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: t.accent,
                    foregroundColor: t.onAccentTextColor),
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text('Save')),
          ],
        ),
      ),
    );
    if (ok == true &&
        frontCtrl.text.trim().isNotEmpty &&
        backCtrl.text.trim().isNotEmpty) {
      final updated = [
        {
          'id': 'fc_${DateTime.now().millisecondsSinceEpoch}',
          'subject': subject,
          'front': frontCtrl.text.trim(),
          'back': backCtrl.text.trim(),
          'mastered': false,
        },
        ..._flashcards,
      ];
      setState(() {
        _flashcards = updated;
        _flashcardIndex = 0;
        _showCardBack = false;
      });
      await _persist('flashcards', updated);
    }
  }

  Future<void> _openAddNoteDialog() async {
    final t = _theme;
    final titleCtrl = TextEditingController();
    final contentCtrl = TextEditingController();
    String subject = _subjects.first;
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setM) => AlertDialog(
          backgroundColor: t.cardColor,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Text('Add Formula / Mistake Note',
              style: GoogleFonts.outfit(
                  color: t.textColor, fontWeight: FontWeight.w800)),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              DropdownButtonFormField<String>(
                initialValue: subject,
                dropdownColor: t.cardColor,
                style: TextStyle(color: t.textColor),
                items: _subjects
                    .map((s) => DropdownMenuItem(value: s, child: Text(s)))
                    .toList(),
                onChanged: (v) {
                  if (v != null) setM(() => subject = v);
                },
              ),
              TextField(
                controller: titleCtrl,
                style: TextStyle(color: t.textColor),
                decoration: InputDecoration(
                  labelText: 'Title (e.g. Bayes Theorem / German Cases)',
                  labelStyle: TextStyle(color: t.subTextColor),
                ),
              ),
              TextField(
                controller: contentCtrl,
                maxLines: 3,
                style: TextStyle(color: t.textColor),
                decoration: InputDecoration(
                  labelText: 'Key Formula / Mistake to Remember',
                  labelStyle: TextStyle(color: t.subTextColor),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text('Cancel', style: TextStyle(color: t.subTextColor))),
            ElevatedButton(
                style: ElevatedButton.styleFrom(
                    backgroundColor: t.accent,
                    foregroundColor: t.onAccentTextColor),
                onPressed: () => Navigator.pop(ctx, true),
                child: const Text('Save')),
          ],
        ),
      ),
    );
    if (ok == true && titleCtrl.text.trim().isNotEmpty) {
      final updated = [
        {
          'id': 'nt_${DateTime.now().millisecondsSinceEpoch}',
          'subject': subject,
          'title': titleCtrl.text.trim(),
          'content': contentCtrl.text.trim(),
        },
        ..._notes,
      ];
      setState(() => _notes = updated);
      await _persist('notes', updated);
    }
  }

  Widget _subTabChip(String label, bool active, VoidCallback onTap) {
    final t = _theme;
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 9),
          decoration: BoxDecoration(
            color: active ? t.accent : t.cardColor,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: active ? t.accent : t.borderColor),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.outfit(
              color: active ? t.onAccentTextColor : t.textColor,
              fontWeight: FontWeight.w800,
              fontSize: 12,
            ),
          ),
        ),
      ),
    );
  }

  // ---------------------------------------------------------------------------
  // 5. STATS TAB
  // ---------------------------------------------------------------------------
  Widget _buildStatsTab() {
    final t = _theme;
    final Map<String, int> bySubject = {};
    for (final s in _sessions) {
      final sub = s['subject']?.toString() ?? 'General';
      bySubject[sub] =
          (bySubject[sub] ?? 0) + ((s['minutes'] as num?)?.toInt() ?? 0);
    }
    final maxSub = bySubject.values.fold<int>(1, (a, b) => a > b ? a : b);
    final masteredCards =
        _flashcards.where((c) => c['mastered'] == true).length;
    final completedExams = _exams.where((e) => e['done'] == true).length;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
      children: [
        Row(
          children: [
            Expanded(
              child: _statTile(
                'Total Focus',
                '${(_totalFocusedMins / 60).toStringAsFixed(1)}h',
                '${_sessions.length} sessions',
                t.accent,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _statTile(
                'Study Streak',
                '$_studyStreakDays Days',
                'Consistency score',
                t.secondaryAccent,
              ),
            ),
          ],
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            Expanded(
              child: _statTile(
                'Cards Mastered',
                '$masteredCards/${_flashcards.length}',
                'Active recall',
                t.accent,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: _statTile(
                'Tasks Cleared',
                '$completedExams/${_exams.length}',
                'Exams & homework',
                t.secondaryAccent,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: t.cardColor,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: t.borderColor),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Focus Breakdown by Subject',
                style: GoogleFonts.outfit(
                  color: t.textColor,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 12),
              if (bySubject.isEmpty)
                Text(
                  'Complete a focus session to see subject analytics.',
                  style:
                      GoogleFonts.inter(color: t.subTextColor, fontSize: 12.5),
                )
              else
                ...bySubject.entries.map((e) {
                  final frac = (e.value / maxSub).clamp(0.0, 1.0);
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(e.key,
                                style: GoogleFonts.outfit(
                                    color: t.textColor,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 13)),
                            Text('${e.value} mins',
                                style: GoogleFonts.outfit(
                                    color: t.accent,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 12.5)),
                          ],
                        ),
                        const SizedBox(height: 5),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: LinearProgressIndicator(
                            value: frac,
                            minHeight: 7,
                            backgroundColor: t.textColor.withValues(alpha: 0.1),
                            valueColor: AlwaysStoppedAnimation(t.accent),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildMinimalTimerStrip(
      PocketSpendCoupleTheme t, String mins, String secs) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(
        color: t.cardColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: (_isRunning ? t.accent : t.borderColor),
        ),
      ),
      child: Row(
        children: [
          Icon(
            _isRunning ? Icons.auto_stories_rounded : Icons.timer_outlined,
            color: t.accent,
            size: 18,
          ),
          const SizedBox(width: 8),
          Text(
            '$mins:$secs',
            style: GoogleFonts.robotoMono(
              color: t.textColor,
              fontSize: 16,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              _isRunning ? 'Focusing • $_selectedSubject' : _selectedSubject,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.inter(
                color: t.subTextColor,
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          GestureDetector(
            onTap: _toggleTimer,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: t.accent,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _isRunning ? Icons.pause_rounded : Icons.play_arrow_rounded,
                    color: t.onAccentTextColor,
                    size: 16,
                  ),
                  const SizedBox(width: 3),
                  Text(
                    _isRunning ? 'Pause' : 'Start Focus',
                    style: GoogleFonts.outfit(
                      color: t.onAccentTextColor,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800,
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

  Future<void> _openFullScreenNoteEditor({Map<String, dynamic>? existing}) async {
    final result = await Navigator.of(context).push<Map<String, String>>(
      MaterialPageRoute(
        builder: (_) => _FullScreenQuickNotePage(
          theme: _theme,
          initialTitle: existing?['title']?.toString() ?? '',
          initialContent: existing?['content']?.toString() ?? '',
        ),
      ),
    );
    if (result == null) return;
    final title = (result['title'] ?? '').trim();
    final content = (result['content'] ?? '').trim();
    if (title.isEmpty && content.isEmpty) return;

    List<Map<String, dynamic>> updated;
    if (existing != null) {
      updated = _notes.map((n) {
        if (n['id'] == existing['id']) {
          return {
            ...n,
            'title': title.isEmpty ? 'Note' : title,
            'content': content,
            'updated_at': DateTime.now().toIso8601String(),
          };
        }
        return n;
      }).toList();
    } else {
      final entry = {
        'id': DateTime.now().millisecondsSinceEpoch.toString(),
        'subject': _selectedSubject,
        'title': title.isEmpty ? 'Quick Note' : title,
        'content': content,
        'date': _todayKey,
        'created_at': DateTime.now().toIso8601String(),
      };
      updated = [entry, ..._notes];
    }
    setState(() => _notes = updated);
    await _persist('notes', updated);
  }

  Widget _buildQuickNotesCard(PocketSpendCoupleTheme t) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: t.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: t.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('📝', style: TextStyle(fontSize: 15)),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Quick Notes (${_notes.length})',
                  style: GoogleFonts.outfit(
                    color: t.textColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              GestureDetector(
                onTap: () => _openFullScreenNoteEditor(),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: t.accent,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.add_rounded,
                          color: t.onAccentTextColor, size: 15),
                      const SizedBox(width: 2),
                      Text(
                        'Add',
                        style: GoogleFonts.outfit(
                          color: t.onAccentTextColor,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          if (_notes.isEmpty) ...[
            const SizedBox(height: 8),
            Text(
              'Tap + Add to open a full-screen note pad.',
              style: GoogleFonts.inter(
                color: t.subTextColor,
                fontSize: 11.5,
              ),
            ),
          ] else ...[
            const SizedBox(height: 8),
            ..._notes.map((n) {
              return GestureDetector(
                onTap: () => _openFullScreenNoteEditor(existing: n),
                child: Container(
                  margin: const EdgeInsets.only(bottom: 6),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: t.bgGradient.first.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: t.borderColor),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if ((n['title']?.toString() ?? '').isNotEmpty)
                              Text(
                                n['title'].toString(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.outfit(
                                  color: t.textColor,
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            if ((n['content']?.toString() ?? '').isNotEmpty)
                              Text(
                                n['content'].toString(),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.inter(
                                  color: t.subTextColor,
                                  fontSize: 11.5,
                                ),
                              ),
                          ],
                        ),
                      ),
                      IconButton(
                        visualDensity: VisualDensity.compact,
                        icon: Icon(Icons.delete_outline_rounded,
                            color: t.subTextColor, size: 16),
                        onPressed: () async {
                          final copy = List<Map<String, dynamic>>.from(_notes)
                            ..removeWhere((item) => item['id'] == n['id']);
                          setState(() => _notes = copy);
                          await _persist('notes', copy);
                        },
                      ),
                    ],
                  ),
                ),
              );
            }),
          ],
        ],
      ),
    );
  }

  Future<void> _selectStudyPet(String petId) async {
    HapticFeedback.selectionClick();
    setState(() => _selectedPetId = petId);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('poket_focus_selected_pet_$_scopeKey', petId);
      await prefs.setString('poket_focus_selected_pet_$_uid', petId);
      await prefs.setString('poket_focus_selected_pet_global', petId);
    } catch (_) {}
  }

  Widget _buildPetsTab() {
    final t = _theme;
    const pets = _StudyPetCatalog.all;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
      children: [
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: t.cardColor,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: t.borderColor),
          ),
          child: Row(
            children: [
              const Text('🐾', style: TextStyle(fontSize: 22)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Choose Your Study Pet (10 Companions)',
                      style: GoogleFonts.outfit(
                        color: t.textColor,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      'Illustrated Flame companions & Pixel Buddy — reacts to your theme & Focus Timer!',
                      style: GoogleFonts.inter(
                        color: t.subTextColor,
                        fontSize: 11.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 10,
            crossAxisSpacing: 10,
            childAspectRatio: 0.92,
          ),
          itemCount: pets.length,
          itemBuilder: (_, idx) {
            final pet = pets[idx];
            final isSel = _selectedPetId == pet.id;
            return GestureDetector(
              onTap: () => _selectStudyPet(pet.id),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: t.cardColor,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: isSel ? t.accent : t.borderColor,
                    width: isSel ? 2.0 : 1.0,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 64,
                      height: 64,
                      decoration: BoxDecoration(
                        color: pet.primaryColor.withValues(alpha: 0.16),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: pet.primaryColor.withValues(alpha: 0.5),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(pet.emoji, style: const TextStyle(fontSize: 32)),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      pet.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        color: t.textColor,
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      pet.subtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(
                        color: t.subTextColor,
                        fontSize: 11,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 5),
                      decoration: BoxDecoration(
                        color: isSel
                            ? t.accent
                            : t.bgGradient.first.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isSel ? t.accent : t.borderColor,
                        ),
                      ),
                      child: Text(
                        isSel ? 'Selected ✓' : 'Select',
                        style: GoogleFonts.outfit(
                          color: isSel ? t.onAccentTextColor : t.textColor,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ],
    );
  }

  Widget _statTile(String title, String value, String sub, Color color) {
    final t = _theme;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: t.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: t.borderColor),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: GoogleFonts.inter(color: t.subTextColor, fontSize: 11.5)),
          const SizedBox(height: 4),
          Text(value,
              style: GoogleFonts.outfit(
                  color: color, fontSize: 21, fontWeight: FontWeight.w900)),
          const SizedBox(height: 2),
          Text(sub,
              style: GoogleFonts.inter(color: t.subTextColor, fontSize: 11)),
        ],
      ),
    );
  }
}

class _FloatingPixelHeart {
  final int id;
  final double startX;
  final double driftX;
  double progress = 0.0;

  _FloatingPixelHeart({
    required this.id,
    required this.startX,
    required this.driftX,
  });
}

/// 📝 Full-Screen Plain Note Pad (Save bar sits cleanly above the keyboard!)
class _FullScreenQuickNotePage extends StatefulWidget {
  final PocketSpendCoupleTheme theme;
  final String initialTitle;
  final String initialContent;

  const _FullScreenQuickNotePage({
    required this.theme,
    this.initialTitle = '',
    this.initialContent = '',
  });

  @override
  State<_FullScreenQuickNotePage> createState() =>
      _FullScreenQuickNotePageState();
}

class _FullScreenQuickNotePageState extends State<_FullScreenQuickNotePage> {
  late final TextEditingController _titleCtrl;
  late final TextEditingController _contentCtrl;

  @override
  void initState() {
    super.initState();
    _titleCtrl = TextEditingController(text: widget.initialTitle);
    _contentCtrl = TextEditingController(text: widget.initialContent);
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _contentCtrl.dispose();
    super.dispose();
  }

  void _saveAndClose() {
    Navigator.of(context).pop({
      'title': _titleCtrl.text,
      'content': _contentCtrl.text,
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.theme;
    return Scaffold(
      backgroundColor: t.bgGradient.first,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close_rounded, color: t.textColor),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          'Quick Note',
          style: GoogleFonts.outfit(
            color: t.textColor,
            fontWeight: FontWeight.w800,
            fontSize: 17,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(18, 8, 18, 8),
                child: Column(
                  children: [
                    TextField(
                      controller: _titleCtrl,
                      style: GoogleFonts.outfit(
                        color: t.textColor,
                        fontSize: 20,
                        fontWeight: FontWeight.w800,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Title (optional)',
                        hintStyle: GoogleFonts.outfit(
                          color: t.subTextColor.withValues(alpha: 0.6),
                        ),
                        border: InputBorder.none,
                      ),
                    ),
                    Divider(color: t.borderColor, height: 12),
                    Expanded(
                      child: TextField(
                        controller: _contentCtrl,
                        autofocus: true,
                        maxLines: null,
                        expands: true,
                        textAlignVertical: TextAlignVertical.top,
                        style: GoogleFonts.inter(
                          color: t.textColor,
                          fontSize: 15,
                          height: 1.55,
                        ),
                        decoration: InputDecoration(
                          hintText: 'Write your notes, ideas, or study points here...',
                          hintStyle: GoogleFonts.inter(
                            color: t.subTextColor.withValues(alpha: 0.55),
                          ),
                          border: InputBorder.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Sticky Save Bar directly above the keyboard
            Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              decoration: BoxDecoration(
                color: t.cardColor,
                border: Border(top: BorderSide(color: t.borderColor)),
              ),
              child: SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton.icon(
                  onPressed: _saveAndClose,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: t.accent,
                    foregroundColor: t.onAccentTextColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: const Icon(Icons.check_rounded, size: 20),
                  label: Text(
                    'Save Note',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.w900,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StudyPetInfo {
  final String id;
  final String name;
  final String subtitle;
  final String emoji;
  final Color primaryColor;
  final Color secondaryColor;

  const _StudyPetInfo({
    required this.id,
    required this.name,
    required this.subtitle,
    required this.emoji,
    required this.primaryColor,
    required this.secondaryColor,
  });
}

class _StudyPetCatalog {
  static const List<_StudyPetInfo> all = [
    _StudyPetInfo(
      id: 'elephant',
      name: 'Gajendra',
      subtitle: 'Baby Elephant • Calm',
      emoji: '🐘',
      primaryColor: Color(0xFF94A3B8),
      secondaryColor: Color(0xFFFDA4AF),
    ),
    _StudyPetInfo(
      id: 'tiger',
      name: 'Sheru',
      subtitle: 'Tiger Cub • Bold',
      emoji: '🐯',
      primaryColor: Color(0xFFF97316),
      secondaryColor: Color(0xFF1E293B),
    ),
    _StudyPetInfo(
      id: 'lion',
      name: 'Simba',
      subtitle: 'Lion Cub • Royal',
      emoji: '🦁',
      primaryColor: Color(0xFFF59E0B),
      secondaryColor: Color(0xFF92400E),
    ),
    _StudyPetInfo(
      id: 'puppy',
      name: 'Milo',
      subtitle: 'Golden Puppy • Loyal',
      emoji: '🐶',
      primaryColor: Color(0xFFFBBF24),
      secondaryColor: Color(0xFFB45309),
    ),
    _StudyPetInfo(
      id: 'kitten',
      name: 'Luna',
      subtitle: 'Cozy Kitten • Smart',
      emoji: '🐱',
      primaryColor: Color(0xFFE2E8F0),
      secondaryColor: Color(0xFFF472B6),
    ),
    _StudyPetInfo(
      id: 'panda',
      name: 'Bobo',
      subtitle: 'Study Panda • Zen',
      emoji: '🐼',
      primaryColor: Color(0xFFF8FAFC),
      secondaryColor: Color(0xFF0F172A),
    ),
    _StudyPetInfo(
      id: 'bunny',
      name: 'Coco',
      subtitle: 'Bunny • Quick',
      emoji: '🐰',
      primaryColor: Color(0xFFFCE7F3),
      secondaryColor: Color(0xFFFB7185),
    ),
    _StudyPetInfo(
      id: 'owl',
      name: 'Athena',
      subtitle: 'Scholar Owl • Wise',
      emoji: '🦉',
      primaryColor: Color(0xFFA16207),
      secondaryColor: Color(0xFFFEF3C7),
    ),
    _StudyPetInfo(
      id: 'penguin',
      name: 'Pingu',
      subtitle: 'Penguin • Cool',
      emoji: '🐧',
      primaryColor: Color(0xFF1E293B),
      secondaryColor: Color(0xFFFB923C),
    ),
    _StudyPetInfo(
      id: 'pixel_fox',
      name: 'Pixel Buddy',
      subtitle: 'Retro Pixel Fox',
      emoji: '🦊',
      primaryColor: Color(0xFFFBBF24),
      secondaryColor: Color(0xFFD97706),
    ),
  ];

  static _StudyPetInfo byId(String id) {
    return all.firstWhere(
      (p) => p.id == id,
      orElse: () => all.first,
    );
  }
}

/// 🐾 Flame-Powered Scenic Focus Pet World (~half screen, 10 selectable pets, study desk, & sleep Zzz!)
class _PixelFocusPetCard extends StatefulWidget {
  final PocketSpendCoupleTheme theme;
  final String scopeKey;
  final bool isFocusRunning;
  final String selectedPetId;

  const _PixelFocusPetCard({
    required this.theme,
    required this.scopeKey,
    this.isFocusRunning = false,
    this.selectedPetId = 'elephant',
  });

  @override
  State<_PixelFocusPetCard> createState() => _PixelFocusPetCardState();
}

class _PixelFocusPetCardState extends State<_PixelFocusPetCard> {
  late final _FocusPetFlameGame _game;
  int _loveCount = 0;

  @override
  void initState() {
    super.initState();
    _game = _FocusPetFlameGame(
      theme: widget.theme,
      isFocusRunning: widget.isFocusRunning,
      petId: widget.selectedPetId,
    );
    _loadLoveCount();
  }

  @override
  void didUpdateWidget(covariant _PixelFocusPetCard oldWidget) {
    super.didUpdateWidget(oldWidget);
    _game.theme = widget.theme;
    _game.isFocusRunning = widget.isFocusRunning;
    _game.petId = widget.selectedPetId;
  }

  Future<void> _loadLoveCount() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getInt('poket_focus_pet_love_${widget.scopeKey}') ?? 0;
      if (mounted) setState(() => _loveCount = saved);
    } catch (_) {}
  }

  Future<void> _onTapPet() async {
    HapticFeedback.lightImpact();
    _game.triggerHappyJump();
    setState(() => _loveCount++);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt('poket_focus_pet_love_${widget.scopeKey}', _loveCount);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.theme;
    return GestureDetector(
      onTap: _onTapPet,
      child: Container(
        height: 285,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          border: Border.all(
            color: t.accent.withValues(alpha: 0.6),
            width: 1.6,
          ),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(21),
          child: Stack(
            children: [
              Positioned.fill(child: GameWidget(game: _game)),
              Positioned(
                top: 10,
                left: 12,
                right: 12,
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.45),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: t.accent.withValues(alpha: 0.5)),
                      ),
                      child: Text(
                        widget.isFocusRunning
                            ? '${_StudyPetCatalog.byId(widget.selectedPetId).emoji} ${_StudyPetCatalog.byId(widget.selectedPetId).name} • Focusing'
                            : '${_StudyPetCatalog.byId(widget.selectedPetId).emoji} ${_StudyPetCatalog.byId(widget.selectedPetId).name}',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 9, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF43F5E).withValues(alpha: 0.25),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: const Color(0xFFF43F5E)
                                .withValues(alpha: 0.65)),
                      ),
                      child: Text(
                        '❤️ $_loveCount',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFFFDA4AF),
                          fontSize: 11.5,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FocusPetFlameGame extends FlameGame {
  PocketSpendCoupleTheme theme;
  bool isFocusRunning;
  String petId;

  double _time = 0.0;
  double _petX = 0.52;
  bool _facingRight = true;
  double _jumpTimer = 0.0;
  double _napTimer = 0.0;
  double _walkCooldown = 4.0;
  final List<_FloatingPixelHeart> _hearts = [];
  int _heartSeq = 0;
  final math.Random _rng = math.Random();

  _FocusPetFlameGame({
    required this.theme,
    required this.isFocusRunning,
    this.petId = 'elephant',
  });

  void triggerHappyJump() {
    _jumpTimer = 0.45;
    _napTimer = 0.0;
    for (int i = 0; i < 5; i++) {
      _hearts.add(_FloatingPixelHeart(
        id: _heartSeq++,
        startX: _petX + (_rng.nextDouble() - 0.5) * 0.14,
        driftX: (_rng.nextDouble() - 0.5) * 0.1,
      ));
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    _time += dt;
    if (_jumpTimer > 0) {
      _jumpTimer = (_jumpTimer - dt).clamp(0.0, 1.0);
    }

    if (isFocusRunning) {
      // During Focus Timer: pet settles calmly at its study spot in the center!
      _napTimer = 0.0;
      final diff = 0.5 - _petX;
      if (diff.abs() > 0.006) {
        _facingRight = diff > 0;
        _petX += diff.sign * dt * 0.18;
      }
    } else if (_napTimer > 0) {
      _napTimer = (_napTimer - dt).clamp(0.0, 10.0);
    } else {
      final speed = 0.09 * dt;
      if (_facingRight) {
        _petX += speed;
        if (_petX >= 0.80) {
          _petX = 0.80;
          _facingRight = false;
        }
      } else {
        _petX -= speed;
        if (_petX <= 0.24) {
          _petX = 0.24;
          _facingRight = true;
        }
      }
      _walkCooldown -= dt;
      if (_walkCooldown <= 0) {
        _napTimer = 3.2;
        _walkCooldown = 5.5 + _rng.nextDouble() * 3.0;
      }
    }

    for (final h in _hearts) {
      h.progress += dt * 0.9;
    }
    _hearts.removeWhere((h) => h.progress >= 1.0);
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final w = size.x;
    final h = size.y;
    if (w <= 0 || h <= 0) return;

    final accent = theme.accent;
    final secondary = theme.secondaryAccent;
    final groundY = h - 42.0;

    // 1. Theme-synced Sky Gradient
    final skyRect = Rect.fromLTWH(0, 0, w, groundY);
    canvas.drawRect(
      skyRect,
      Paint()
        ..shader = LinearGradient(
          colors: [theme.bgGradient.first, theme.cardColor],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ).createShader(skyRect),
    );

    // 2. Glowing Sun / Moon + Twinkling Stars
    canvas.drawCircle(
      Offset(w * 0.82, 52),
      22,
      Paint()..color = accent.withValues(alpha: 0.22),
    );
    canvas.drawCircle(
      Offset(w * 0.82, 52),
      13,
      Paint()..color = accent.withValues(alpha: 0.85),
    );
    for (int i = 0; i < 10; i++) {
      final sx = ((i * 61 + 18) % (w - 20)) + 10;
      final sy = 24.0 + ((i * 37) % 72);
      final alpha = 0.25 + 0.55 * math.sin(_time * 2.5 + i).abs();
      canvas.drawRect(
        Rect.fromLTWH(sx, sy, 3, 3),
        Paint()..color = Colors.white.withValues(alpha: alpha),
      );
    }

    // 3. Drifting Pixel Clouds
    for (int c = 0; c < 2; c++) {
      final cx = ((w * (0.25 + c * 0.5) + _time * (10 + c * 4)) % (w + 80)) - 40;
      final cy = 48.0 + c * 26.0;
      final cp = Paint()..color = Colors.white.withValues(alpha: 0.16);
      canvas.drawRect(Rect.fromLTWH(cx, cy, 42, 10), cp);
      canvas.drawRect(Rect.fromLTWH(cx + 8, cy - 8, 24, 10), cp);
    }

    // 4. Layered Rolling Mountains (Theme-tinted)
    final backMtn = Path()
      ..moveTo(0, groundY)
      ..lineTo(0, groundY - 58)
      ..quadraticBezierTo(w * 0.25, groundY - 108, w * 0.52, groundY - 54)
      ..quadraticBezierTo(w * 0.78, groundY - 100, w, groundY - 62)
      ..lineTo(w, groundY)
      ..close();
    canvas.drawPath(
      backMtn,
      Paint()..color = Color.lerp(theme.cardColor, accent, 0.18)!,
    );

    final frontHill = Path()
      ..moveTo(0, groundY)
      ..lineTo(0, groundY - 32)
      ..quadraticBezierTo(w * 0.35, groundY - 60, w * 0.65, groundY - 26)
      ..quadraticBezierTo(w * 0.85, groundY - 46, w, groundY - 24)
      ..lineTo(w, groundY)
      ..close();
    canvas.drawPath(
      frontHill,
      Paint()..color = Color.lerp(const Color(0xFF064E3B), secondary, 0.22)!,
    );

    // 5. Grassy Garden Floor & Fence
    final grassDark = Color.lerp(const Color(0xFF064E3B), theme.cardColor, 0.4)!;
    final grassTop = Color.lerp(const Color(0xFF10B981), accent, 0.35)!;
    canvas.drawRect(
      Rect.fromLTWH(0, groundY, w, 42),
      Paint()..color = grassDark,
    );
    canvas.drawRect(
      Rect.fromLTWH(0, groundY, w, 6),
      Paint()..color = grassTop,
    );
    final fencePaint = Paint()..color = const Color(0xFF78350F);
    for (double x = 14; x < w; x += 32) {
      canvas.drawRect(Rect.fromLTWH(x, groundY - 20, 4.5, 20), fencePaint);
    }
    canvas.drawRect(Rect.fromLTWH(0, groundY - 13, w, 3.5), fencePaint);

    // 6. Cozy Pixel Pet House (Left)
    final houseX = 16.0;
    final houseY = groundY - 54.0;
    canvas.drawRect(
      Rect.fromLTWH(houseX + 6, houseY + 18, 46, 36),
      Paint()..color = Color.lerp(const Color(0xFF92400E), secondary, 0.22)!,
    );
    canvas.drawRect(
      Rect.fromLTWH(houseX, houseY + 10, 58, 10),
      Paint()..color = accent.withValues(alpha: 0.9),
    );
    canvas.drawRect(
      Rect.fromLTWH(houseX + 10, houseY + 2, 38, 9),
      Paint()..color = accent,
    );
    canvas.drawRect(
      Rect.fromLTWH(houseX + 20, houseY + 30, 18, 24),
      Paint()..color = const Color(0xFF0F172A),
    );

    // 7. Garden Objects (Right: Plant, Food Bowl, Toy Ball, & Swaying Flowers)
    final rightX = w - 76.0;
    canvas.drawRect(
      Rect.fromLTWH(rightX + 42, groundY - 16, 16, 16),
      Paint()..color = const Color(0xFFB45309),
    );
    canvas.drawRect(
      Rect.fromLTWH(rightX + 45, groundY - 30, 10, 14),
      Paint()..color = const Color(0xFF34D399),
    );
    canvas.drawRect(
      Rect.fromLTWH(rightX + 8, groundY - 9, 22, 9),
      Paint()..color = secondary,
    );
    canvas.drawRect(
      Rect.fromLTWH(rightX + 11, groundY - 12, 16, 4),
      Paint()..color = const Color(0xFFFDE68A),
    );
    canvas.drawCircle(
      Offset(rightX - 14, groundY - 8),
      8,
      Paint()..color = accent,
    );
    // Swaying Pixel Flowers
    for (int f = 0; f < 3; f++) {
      final fx = 94.0 + f * 72.0 + math.sin(_time * 2.2 + f) * 1.5;
      canvas.drawRect(
        Rect.fromLTWH(fx, groundY - 9, 3, 9),
        Paint()..color = const Color(0xFF34D399),
      );
      canvas.drawRect(
        Rect.fromLTWH(fx - 2, groundY - 13, 7, 5),
        Paint()..color = f.isEven ? accent : const Color(0xFFF472B6),
      );
    }

    // 7.5 Study Desk + Mini ABC Blackboard + Glowing Study Lamp (when Focus Timer is ON!)
    if (isFocusRunning) {
      final deskX = w * 0.5 - 38.0;
      // Mini Blackboard behind the desk
      canvas.drawRect(
        Rect.fromLTWH(deskX + 12, groundY - 98, 56, 36),
        Paint()..color = const Color(0xFF064E3B),
      );
      canvas.drawRect(
        Rect.fromLTWH(deskX + 12, groundY - 98, 56, 36),
        Paint()
          ..color = const Color(0xFF92400E)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3,
      );
      final boardTp = TextPainter(
        text: TextSpan(
          text: 'A B C',
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.92),
            fontSize: 12,
            fontWeight: FontWeight.w900,
            letterSpacing: 1.5,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      boardTp.paint(canvas, Offset(deskX + 20, groundY - 87));

      // Warm Glowing Study Lamp on the desk
      final lampX = deskX + 64.0;
      canvas.drawPath(
        Path()
          ..moveTo(lampX, groundY - 40)
          ..lineTo(lampX - 24, groundY)
          ..lineTo(lampX + 14, groundY)
          ..close(),
        Paint()..color = accent.withValues(alpha: 0.14),
      );
      canvas.drawRect(
        Rect.fromLTWH(lampX - 2, groundY - 40, 4, 22),
        Paint()..color = Colors.white70,
      );
      canvas.drawRect(
        Rect.fromLTWH(lampX - 8, groundY - 46, 14, 8),
        Paint()..color = accent,
      );
    }

    // 8. Illustrated Flame Study Pet (or Classic Pixel Buddy)
    final cx = _petX * w;
    final jumpY = _jumpTimer > 0
        ? math.sin((_jumpTimer / 0.45) * math.pi) * 34.0
        : 0.0;
    final isNapping = !isFocusRunning && _napTimer > 0 && jumpY == 0;
    final stepPhase = (_petX * 42).floor() % 2;
    final studyBob = isFocusRunning ? (math.sin(_time * 4.5).abs() * 3.5) : 0.0;
    final walkBob = (!isNapping && !isFocusRunning && stepPhase == 1) ? 2.5 : 0.0;
    final baseY = groundY - jumpY - walkBob - studyBob + (isNapping ? 6.0 : 0.0);

    // Shadow
    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(cx, groundY + 3),
        width: (68 - jumpY * 0.45).clamp(30, 68),
        height: 10,
      ),
      Paint()..color = Colors.black.withValues(alpha: 0.35),
    );

    final blinking = (_time * 10).floor() % 40 == 0;
    if (petId == 'pixel_fox') {
      const px = 6.5;
      void drawPixel(int gx, int gy, Color c) {
        final dx = _facingRight ? gx : (11 - gx);
        canvas.drawRect(
          Rect.fromLTWH(cx - 6 * px + dx * px, baseY - 10 * px + gy * px, px, px),
          Paint()..color = c,
        );
      }

      final body = Color.lerp(const Color(0xFFFBBF24), accent, 0.32)!;
      final belly = Color.lerp(const Color(0xFFFEF3C7), Colors.white, 0.45)!;
      final ear = Color.lerp(const Color(0xFFD97706), secondary, 0.38)!;
      const eye = Color(0xFF0F172A);
      const cheek = Color(0xFFFB7185);

      drawPixel(2, 0, ear);
      drawPixel(3, 1, body);
      drawPixel(7, 0, ear);
      drawPixel(6, 1, body);
      for (int x = 2; x <= 8; x++) {
        for (int y = 2; y <= 5; y++) {
          drawPixel(x, y, body);
        }
      }
      if (isNapping || blinking) {
        drawPixel(4, 3, ear);
        drawPixel(7, 3, ear);
      } else {
        drawPixel(4, 3, eye);
        drawPixel(7, 3, eye);
      }
      drawPixel(3, 4, cheek);
      drawPixel(8, 4, cheek);
      if (isFocusRunning) {
        drawPixel(3, 3, Colors.white);
        drawPixel(5, 3, Colors.white);
        drawPixel(6, 3, Colors.white);
        drawPixel(8, 3, Colors.white);
      }
      for (int x = 2; x <= 8; x++) {
        for (int y = 6; y <= 8; y++) {
          drawPixel(
            x,
            y,
            y == 6 ? accent : ((x >= 4 && x <= 6) ? belly : body),
          );
        }
      }
      final wag = (_time * 4).floor() % 2 == 0 ? 0 : -1;
      drawPixel(0, 6 + wag, ear);
      drawPixel(1, 7, body);
      if (!isNapping) {
        if (isFocusRunning || stepPhase == 0) {
          drawPixel(3, 9, ear);
          drawPixel(7, 9, ear);
        } else {
          drawPixel(2, 9, ear);
          drawPixel(8, 9, ear);
        }
      }
    } else {
      _renderIllustratedPet(
        canvas: canvas,
        cx: cx,
        baseY: baseY,
        accent: accent,
        secondary: secondary,
        isNapping: isNapping,
        blinking: blinking,
        stepPhase: stepPhase,
      );
    }

    if (isFocusRunning) {
      // Wooden Study Desk + Open Glowing Book in front of the big pet
      canvas.drawRect(
        Rect.fromLTWH(cx - 28, groundY - 16, 56, 5),
        Paint()..color = const Color(0xFFB45309),
      );
      canvas.drawRect(
        Rect.fromLTWH(cx - 24, groundY - 11, 5, 11),
        Paint()..color = const Color(0xFF78350F),
      );
      canvas.drawRect(
        Rect.fromLTWH(cx + 19, groundY - 11, 5, 11),
        Paint()..color = const Color(0xFF78350F),
      );
      // Open Book
      canvas.drawRect(
        Rect.fromLTWH(cx - 16, groundY - 24, 32, 9),
        Paint()..color = Colors.white,
      );
      canvas.drawRect(
        Rect.fromLTWH(cx - 1, groundY - 24, 2, 9),
        Paint()..color = accent,
      );

      // Floating Study Letters (A, B, C, ✨)
      const tokens = ['A', 'B', 'C', '✨'];
      for (int i = 0; i < 3; i++) {
        final prog = ((_time * 0.45 + i * 0.33) % 1.0);
        final tx = cx - 22 + i * 20 + math.sin(_time * 3 + i) * 4;
        final ty = baseY - 68 - prog * 46;
        final stp = TextPainter(
          text: TextSpan(
            text: tokens[(i + _time.floor()) % tokens.length],
            style: TextStyle(
              color: accent.withValues(alpha: (1.0 - prog).clamp(0.0, 1.0)),
              fontSize: 13,
              fontWeight: FontWeight.w900,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        stp.paint(canvas, Offset(tx, ty));
      }
    }

    // Floating Zzz Bubbles while Napping!
    if (isNapping) {
      final tp = TextPainter(
        text: TextSpan(
          text: 'Zzz',
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.78),
            fontSize: 13,
            fontWeight: FontWeight.w900,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      final floatY = (math.sin(_time * 3) * 4);
      tp.paint(canvas, Offset(cx + 18, baseY - 64 + floatY));
    }

    // Floating Pixel Hearts on Tap
    for (final heart in _hearts) {
      final hx = (heart.startX + heart.driftX * heart.progress) * w;
      final hy = groundY - 66 - heart.progress * 90;
      final alpha = (1.0 - heart.progress).clamp(0.0, 1.0);
      final hp = Paint()..color = const Color(0xFFF43F5E).withValues(alpha: alpha);
      const hpSize = 3.8;
      const heartPixels = [
        [1, 0], [3, 0],
        [0, 1], [1, 1], [2, 1], [3, 1], [4, 1],
        [0, 2], [1, 2], [2, 2], [3, 2], [4, 2],
        [1, 3], [2, 3], [3, 3],
        [2, 4],
      ];
      for (final pt in heartPixels) {
        canvas.drawRect(
          Rect.fromLTWH(hx + pt[0] * hpSize, hy + pt[1] * hpSize, hpSize, hpSize),
          hp,
        );
      }
    }
  }

  /// Smooth illustrated vector Flame renderer for Elephant, Tiger, Lion, Puppy, Kitten, Panda, Bunny, Owl & Penguin!
  void _renderIllustratedPet({
    required Canvas canvas,
    required double cx,
    required double baseY,
    required Color accent,
    required Color secondary,
    required bool isNapping,
    required bool blinking,
    required int stepPhase,
  }) {
    final spec = _StudyPetCatalog.byId(petId);
    final dir = _facingRight ? 1.0 : -1.0;
    final bodyColor = Color.lerp(spec.primaryColor, accent, 0.14)!;
    final secColor = spec.secondaryColor;
    final wag = math.sin(_time * 6) * 5.0;

    canvas.save();
    canvas.translate(cx, baseY);
    canvas.scale(dir, 1.0);

    // Tail (not for penguin/owl)
    if (petId != 'owl' && petId != 'penguin') {
      final tailPaint = Paint()
        ..color = petId == 'tiger' || petId == 'lion' ? secColor : bodyColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = petId == 'bunny' ? 8 : 5
        ..strokeCap = StrokeCap.round;
      canvas.drawPath(
        Path()
          ..moveTo(-20, -18)
          ..quadraticBezierTo(-34, -28 + wag, -28, -42 + wag),
        tailPaint,
      );
    }

    // Body
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-22, -34, 44, 30),
        const Radius.circular(18),
      ),
      Paint()..color = bodyColor,
    );
    // Belly
    canvas.drawOval(
      const Rect.fromLTWH(-13, -28, 26, 20),
      Paint()
        ..color = petId == 'penguin' || petId == 'panda'
            ? Colors.white
            : Color.lerp(bodyColor, Colors.white, 0.55)!,
    );
    // Collar
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(-16, -35, 32, 5),
        const Radius.circular(3),
      ),
      Paint()..color = accent,
    );

    // Walking Feet
    if (!isNapping) {
      final f1 = (isFocusRunning || stepPhase == 0) ? 0.0 : -4.0;
      final f2 = (isFocusRunning || stepPhase == 0) ? -4.0 : 0.0;
      final footColor = petId == 'penguin' ? secColor : bodyColor;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(-16, -6 + f1, 11, 8),
          const Radius.circular(4),
        ),
        Paint()..color = footColor,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(5, -6 + f2, 11, 8),
          const Radius.circular(4),
        ),
        Paint()..color = footColor,
      );
    }

    // Species-specific Ears / Mane / Wings
    if (petId == 'elephant') {
      canvas.drawOval(
        const Rect.fromLTWH(-36, -66, 20, 28),
        Paint()..color = bodyColor,
      );
      canvas.drawOval(
        const Rect.fromLTWH(-32, -62, 12, 20),
        Paint()..color = secColor,
      );
      canvas.drawOval(
        const Rect.fromLTWH(16, -66, 20, 28),
        Paint()..color = bodyColor,
      );
      canvas.drawOval(
        const Rect.fromLTWH(20, -62, 12, 20),
        Paint()..color = secColor,
      );
    } else if (petId == 'lion') {
      canvas.drawCircle(
        const Offset(0, -52),
        27,
        Paint()..color = secColor,
      );
    } else if (petId == 'bunny') {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(-15, -94, 11, 32),
          const Radius.circular(6),
        ),
        Paint()..color = bodyColor,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(4, -94, 11, 32),
          const Radius.circular(6),
        ),
        Paint()..color = bodyColor,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(-12, -88, 5, 22),
          const Radius.circular(3),
        ),
        Paint()..color = secColor,
      );
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          const Rect.fromLTWH(7, -88, 5, 22),
          const Radius.circular(3),
        ),
        Paint()..color = secColor,
      );
    } else if (petId == 'puppy') {
      canvas.drawOval(
        const Rect.fromLTWH(-27, -60, 12, 24),
        Paint()..color = secColor,
      );
      canvas.drawOval(
        const Rect.fromLTWH(15, -60, 12, 24),
        Paint()..color = secColor,
      );
    } else if (petId == 'owl' || petId == 'penguin') {
      final flap = isFocusRunning ? math.sin(_time * 8) * 3 : 0.0;
      canvas.drawOval(
        Rect.fromLTWH(-28, -32 + flap, 10, 22),
        Paint()..color = Color.lerp(bodyColor, Colors.black, 0.15)!,
      );
      canvas.drawOval(
        Rect.fromLTWH(18, -32 + flap, 10, 22),
        Paint()..color = Color.lerp(bodyColor, Colors.black, 0.15)!,
      );
    } else {
      final earC = petId == 'panda' ? secColor : bodyColor;
      canvas.drawCircle(const Offset(-16, -70), 9, Paint()..color = earC);
      canvas.drawCircle(const Offset(16, -70), 9, Paint()..color = earC);
    }

    // Head
    canvas.drawCircle(
      const Offset(0, -52),
      22,
      Paint()..color = bodyColor,
    );

    // Tiger Stripes / Panda Eye Patches
    if (petId == 'tiger') {
      final stripe = Paint()..color = secColor;
      canvas.drawRect(const Rect.fromLTWH(-3, -72, 6, 7), stripe);
      canvas.drawRect(const Rect.fromLTWH(-18, -55, 7, 3), stripe);
      canvas.drawRect(const Rect.fromLTWH(11, -55, 7, 3), stripe);
    } else if (petId == 'panda') {
      canvas.drawOval(
        const Rect.fromLTWH(-15, -60, 10, 12),
        Paint()..color = secColor,
      );
      canvas.drawOval(
        const Rect.fromLTWH(5, -60, 10, 12),
        Paint()..color = secColor,
      );
    }

    // Eyes
    final eyePaint = Paint()..color = petId == 'panda' ? Colors.white : const Color(0xFF0F172A);
    if (isNapping || blinking) {
      final lid = Paint()
        ..color = const Color(0xFF0F172A)
        ..strokeWidth = 2.5
        ..style = PaintingStyle.stroke;
      canvas.drawLine(const Offset(-12, -54), const Offset(-4, -54), lid);
      canvas.drawLine(const Offset(4, -54), const Offset(12, -54), lid);
    } else {
      canvas.drawCircle(const Offset(-8, -54), 3.4, eyePaint);
      canvas.drawCircle(const Offset(8, -54), 3.4, eyePaint);
      canvas.drawCircle(const Offset(-7, -55), 1.2, Paint()..color = Colors.white);
      canvas.drawCircle(const Offset(9, -55), 1.2, Paint()..color = Colors.white);
    }

    // Study Glasses when Focus Timer is ON!
    if (isFocusRunning) {
      final glassPaint = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0;
      canvas.drawCircle(const Offset(-8, -54), 6.2, glassPaint);
      canvas.drawCircle(const Offset(8, -54), 6.2, glassPaint);
      canvas.drawLine(const Offset(-2, -54), const Offset(2, -54), glassPaint);
    }

    // Rosy Cheeks
    canvas.drawCircle(
      const Offset(-14, -46),
      3.5,
      Paint()..color = const Color(0xFFFB7185).withValues(alpha: 0.6),
    );
    canvas.drawCircle(
      const Offset(14, -46),
      3.5,
      Paint()..color = const Color(0xFFFB7185).withValues(alpha: 0.6),
    );

    // Trunk / Beak / Cute Snout
    if (petId == 'elephant') {
      final trunkSwing = math.sin(_time * 3) * 3;
      canvas.drawPath(
        Path()
          ..moveTo(2, -46)
          ..quadraticBezierTo(16, -42, 14 + trunkSwing, -26),
        Paint()
          ..color = bodyColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = 8
          ..strokeCap = StrokeCap.round,
      );
    } else if (petId == 'owl' || petId == 'penguin') {
      canvas.drawPath(
        Path()
          ..moveTo(-4, -48)
          ..lineTo(4, -48)
          ..lineTo(0, -41)
          ..close(),
        Paint()..color = const Color(0xFFFB923C),
      );
    } else {
      canvas.drawOval(
        const Rect.fromLTWH(-4, -48, 8, 5),
        Paint()..color = const Color(0xFFFB7185),
      );
    }

    canvas.restore();
  }
}
