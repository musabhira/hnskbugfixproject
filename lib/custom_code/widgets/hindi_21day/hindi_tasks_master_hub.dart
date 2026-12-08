import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_language_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/german_90day/master_track_selector_pill.dart';
import 'hindi_21day_curriculum_data.dart';
import 'hindi_day1_varnamala_page.dart';
import 'hindi_day_open_world_adventure_page.dart';

/// 🇮🇳 Hindi 21-Day Mastery Hub
/// 21 Days • 21 Secret Codes • Day 1 Varnamala (अ–ज्ञ) + Core Survival Hindi
class HindiTasksMasterHubPage extends StatefulWidget {
  final String? userId;

  const HindiTasksMasterHubPage({super.key, this.userId});

  @override
  State<HindiTasksMasterHubPage> createState() =>
      _HindiTasksMasterHubPageState();
}

class _HindiTasksMasterHubPageState extends State<HindiTasksMasterHubPage> {
  final FlutterTts _tts = FlutterTts();
  final Set<int> _completedDays = {};
  bool _day1Step1Done = false;
  bool _day1Step2Done = false;
  bool _day1Step3Done = false;
  int _currentDay = 1;
  int _score = 0;

  String get _uid =>
      widget.userId ?? SupaFlow.client.auth.currentUser?.id ?? 'guest';

  @override
  void initState() {
    super.initState();
    _initTts();
    _loadProgress();
  }

  Future<void> _initTts() async {
    try {
      await _tts.setLanguage('hi-IN');
      await _tts.setSpeechRate(0.42);
      await _tts.setVolume(1.0);
    } catch (_) {}
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  Future<void> _loadProgress() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final uid = _uid;
      final completed = <int>{};
      for (int d = 1; d <= PocketLearningTrackService.hindiMaxDay; d++) {
        if (prefs.getBool('pocket_hi_day_${uid}_${d}_completed') == true) {
          completed.add(d);
        }
      }
      final s1 = prefs.getBool('pocket_hi_day_${uid}_1_step_1_done') == true;
      final s2 = prefs.getBool('pocket_hi_day_${uid}_1_step_2_done') == true;
      final s3 = prefs.getBool('pocket_hi_day_${uid}_1_step_3_done') == true;
      final cur = prefs.getInt('learning_hi_current_day_$uid') ??
          prefs.getInt('learning_hi_day_$uid') ??
          1;
      final sc = prefs.getInt('learning_hi_score_$uid') ?? 0;

      if (!mounted) return;
      setState(() {
        _completedDays
          ..clear()
          ..addAll(completed);
        _day1Step1Done = s1;
        _day1Step2Done = s2;
        _day1Step3Done = s3;
        _currentDay = cur.clamp(1, PocketLearningTrackService.hindiMaxDay);
        _score = sc;
      });
    } catch (_) {}
  }

  Future<void> _speakHindi(String text) async {
    HapticFeedback.selectionClick();
    try {
      await _tts.stop();
      await _tts.setLanguage('hi-IN');
      await _tts.setSpeechRate(0.42);
      await _tts.speak(text);
    } catch (_) {}
  }

  Future<void> _markDay1StepDone(int stepIndex, {int bonusXp = 50}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final uid = _uid;
      final key = 'pocket_hi_day_${uid}_1_step_${stepIndex}_done';
      final already = prefs.getBool(key) == true;
      await prefs.setBool(key, true);
      if (!already) {
        final newScore = (prefs.getInt('learning_hi_score_$uid') ?? 0) + bonusXp;
        await prefs.setInt('learning_hi_score_$uid', newScore);
      }
      final s1 = prefs.getBool('pocket_hi_day_${uid}_1_step_1_done') == true;
      final s2 = prefs.getBool('pocket_hi_day_${uid}_1_step_2_done') == true;
      final s3 = prefs.getBool('pocket_hi_day_${uid}_1_step_3_done') == true;
      if (s1 && s2 && s3) {
        await _markDayCompleted(1, silent: true);
      }
      await _loadProgress();
    } catch (_) {}
  }

  Future<void> _markDayCompleted(int day, {bool silent = false}) async {
    HapticFeedback.mediumImpact();
    try {
      final prefs = await SharedPreferences.getInstance();
      final uid = _uid;
      final doneKey = 'pocket_hi_day_${uid}_${day}_completed';
      final already = prefs.getBool(doneKey) == true;
      await prefs.setBool(doneKey, true);
      await prefs.setInt('learning_hi_last_completed_day_$uid', day);
      final nextDay = (day + 1).clamp(1, PocketLearningTrackService.hindiMaxDay);
      final prevCur = prefs.getInt('learning_hi_current_day_$uid') ?? 1;
      if (nextDay > prevCur) {
        await prefs.setInt('learning_hi_current_day_$uid', nextDay);
        await prefs.setInt('learning_hi_day_$uid', nextDay);
        await prefs.setInt('pocket_learning_hi_stage_$uid', nextDay);
      }
      if (!already) {
        final newScore = (prefs.getInt('learning_hi_score_$uid') ?? 0) + 100;
        await prefs.setInt('learning_hi_score_$uid', newScore);
      }
      if (uid != 'guest') {
        unawaited(PocketLearningTrackService.syncTrackLevelsToSupabase(uid));
      }
      await _loadProgress();
      if (!silent && mounted) {
        final isMl = PocketLanguageService.isMalayalam;
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: const Color(0xFF10B981),
            content: Text(
              isMl
                  ? '🎉 Day $day പൂർത്തിയായി! (+100 XP)'
                  : '🎉 Day $day Completed! (+100 XP)',
              style: GoogleFonts.outfit(
                color: Colors.black,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
        );
      }
    } catch (_) {}
  }

  Future<void> _openDayAdventure(int day) async {
    HapticFeedback.mediumImpact();
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => HindiDayOpenWorldAdventurePage(
          day: day,
          userId: _uid == 'guest' ? null : _uid,
          onCompleted: () => _loadProgress(),
        ),
      ),
    );
    await _loadProgress();
  }

  Future<void> _openDay1Step1Varnamala() async {
    await HindiDay1VarnamalaPage.show(
      context,
      userId: _uid,
      onStepFinished: (_) async {
        await _markDay1StepDone(1, bonusXp: 100);
      },
    );
    await _loadProgress();
  }

  void _openDay1Step2Words() {
    final isMl = PocketLanguageService.isMalayalam;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: 0.78,
        minChildSize: 0.5,
        maxChildSize: 0.92,
        builder: (_, scrollCtrl) => Column(
          children: [
            const SizedBox(height: 10),
            Container(
              width: 42,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 10),
              child: Row(
                children: [
                  const Text('🗣️', style: TextStyle(fontSize: 22)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      isMl
                          ? 'Day 1: 10 അടിസ്ഥാന ഹിന്ദി വാക്കുകൾ'
                          : 'Day 1: 10 Core Hindi Words',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.separated(
                controller: scrollCtrl,
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                itemCount: Hindi21DayCurriculumData.day1CoreWords.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (_, i) {
                  final w = Hindi21DayCurriculumData.day1CoreWords[i];
                  return InkWell(
                    onTap: () => _speakHindi(w.hindi),
                    borderRadius: BorderRadius.circular(16),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white12),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 34,
                            height: 34,
                            decoration: BoxDecoration(
                              color: const Color(0xFFFF9100)
                                  .withValues(alpha: 0.18),
                              shape: BoxShape.circle,
                            ),
                            child: Center(
                              child: Text(
                                '${i + 1}',
                                style: GoogleFonts.outfit(
                                  color: const Color(0xFFFFB300),
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${w.hindi}  (${w.transliteration})',
                                  style: GoogleFonts.notoSansDevanagari(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  isMl
                                      ? '${w.meaningMl} • ${w.meaningEn}'
                                      : '${w.meaningEn} • ${w.meaningMl}',
                                  style: GoogleFonts.inter(
                                    color: Colors.white70,
                                    fontSize: 12.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(
                            Icons.volume_up_rounded,
                            color: Color(0xFFFFB300),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
            SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () async {
                      Navigator.of(ctx).pop();
                      await _markDay1StepDone(2, bonusXp: 50);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF10B981),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: const StadiumBorder(),
                    ),
                    child: Text(
                      isMl ? 'പഠിച്ചു കഴിഞ്ഞു ✓ (+50 XP)' : 'MARK LEARNED ✓ (+50 XP)',
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.w900,
                        fontSize: 14,
                      ),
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

  void _openSecretCodeDetail(HindiSecretCodeInfo code, {bool isDay1Step3 = false}) {
    final isMl = PocketLanguageService.isMalayalam;
    final done = _completedDays.contains(code.day);
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF9100).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: const Color(0xFFFF9100)),
                    ),
                    child: Text(
                      'DAY ${code.day} / 21',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFFFFB300),
                        fontWeight: FontWeight.w900,
                        fontSize: 11.5,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      code.codeTitle,
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.w900,
                        fontSize: 17,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: const Color(0xFFFF9100).withValues(alpha: 0.45)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '🔑 FORMULA',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFFFFB300),
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      code.formula,
                      style: GoogleFonts.notoSansDevanagari(
                        color: Colors.white,
                        fontSize: 19,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              InkWell(
                onTap: () => _speakHindi(code.exampleHi),
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF111827),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              code.exampleHi,
                              style: GoogleFonts.notoSansDevanagari(
                                color: const Color(0xFF34D399),
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              code.examplePhonetic,
                              style: GoogleFonts.inter(
                                color: Colors.white70,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              isMl
                                  ? '${code.meaningMl} (${code.meaningEn})'
                                  : '${code.meaningEn} (${code.meaningMl})',
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      const CircleAvatar(
                        backgroundColor: Color(0xFFFFB300),
                        foregroundColor: Colors.black,
                        child: Icon(Icons.volume_up_rounded),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: () async {
                  Navigator.of(ctx).pop();
                  if (isDay1Step3) {
                    await _markDay1StepDone(3, bonusXp: 50);
                  } else {
                    await _markDayCompleted(code.day);
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      done ? const Color(0xFF1E293B) : const Color(0xFF10B981),
                  foregroundColor: done ? Colors.white : Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: const StadiumBorder(),
                ),
                child: Text(
                  isDay1Step3
                      ? (isMl ? 'സീക്രട്ട് കോഡ് പൂർത്തിയാക്കൂ ✓' : 'COMPLETE SECRET CODE ✓')
                      : (done
                          ? (isMl ? 'വീണ്ടും പ്രാക്ടീസ് ചെയ്തു ✓' : 'PRACTICED AGAIN ✓')
                          : (isMl ? 'Day ${code.day} പൂർത്തിയാക്കൂ (+100 XP)' : 'COMPLETE DAY ${code.day} (+100 XP)')),
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w900,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMl = PocketLanguageService.isMalayalam;
    final completedCount = _completedDays.length;
    final progress = completedCount / PocketLearningTrackService.hindiMaxDay;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E17),
      bottomNavigationBar: const SafeArea(
        top: false,
        child: PocketBannerAdWidget(margin: EdgeInsets.zero),
      ),
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: _loadProgress,
          color: const Color(0xFFFFB300),
          child: CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              // 1. Top Track Selector + Cosmic Hero Header
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      MasterTrackSelectorPill(
                        isGermanActive: false,
                        userId: _uid == 'guest' ? null : _uid,
                      ),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFF1E293B),
                              Color(0xFF0F172A),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(22),
                          border: Border.all(
                            color:
                                const Color(0xFFFF9100).withValues(alpha: 0.5),
                            width: 1.4,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Text('🇮🇳',
                                    style: TextStyle(fontSize: 28)),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Hindi 21-Day Master',
                                        style: GoogleFonts.outfit(
                                          color: Colors.white,
                                          fontSize: 20,
                                          fontWeight: FontWeight.w900,
                                        ),
                                      ),
                                      Text(
                                        isMl
                                            ? '21 ദിവസം • 21 സീക്രട്ട് കോഡുകൾ'
                                            : '21 Days • 21 Secret Codes Challenge',
                                        style: GoogleFonts.inter(
                                          color: const Color(0xFFFFB300),
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF10B981)
                                        .withValues(alpha: 0.16),
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(
                                        color: const Color(0xFF10B981)
                                            .withValues(alpha: 0.45)),
                                  ),
                                  child: Text(
                                    '⚡ $_score XP',
                                    style: GoogleFonts.outfit(
                                      color: const Color(0xFF34D399),
                                      fontWeight: FontWeight.w900,
                                      fontSize: 12.5,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  isMl
                                      ? 'പൂർത്തിയായത്: $completedCount / 21 ദിവസം'
                                      : 'Progress: $completedCount / 21 Days',
                                  style: GoogleFonts.outfit(
                                    color: Colors.white70,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                Text(
                                  'Day $_currentDay',
                                  style: GoogleFonts.outfit(
                                    color: const Color(0xFFFFB300),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: progress.clamp(0.0, 1.0),
                                minHeight: 8,
                                backgroundColor: Colors.white10,
                                valueColor: const AlwaysStoppedAnimation<Color>(
                                  Color(0xFFFF9100),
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

              // 2. Day 1 Mission Card (Same Balloon & Mic UI as Arabic Day 1)
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF111827),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: const Color(0xFF10B981).withValues(alpha: 0.45),
                        width: 1.4,
                      ),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFF10B981)
                                    .withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                'DAY 1 MISSION',
                                style: GoogleFonts.outfit(
                                  color: const Color(0xFF34D399),
                                  fontWeight: FontWeight.w900,
                                  fontSize: 11,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                isMl
                                    ? 'ഹിന്ദി അക്ഷരമാല & അടിസ്ഥാന വാക്കുകൾ'
                                    : 'Hindi Alphabets & Core Basics',
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        _buildDay1StepTile(
                          emoji: '🚗',
                          title: isMl
                              ? 'Day 1 Open-World Adventure (16 Steps)'
                              : 'Day 1 Open-World Adventure (16 Steps)',
                          subtitle: isMl
                              ? 'അറബിക് Day 1 പോലെ കാർ ഡ്രൈവ് + 16 ഗെയിമുകൾ!'
                              : 'Car drive hill-climb + all 16 Day 1 Hindi quests',
                          done: _completedDays.contains(1),
                          accent: const Color(0xFF10B981),
                          onTap: () => _openDayAdventure(1),
                        ),
                        const SizedBox(height: 8),
                        _buildDay1StepTile(
                          emoji: '🎈',
                          title: isMl
                              ? 'Step 1: ഹിന്ദി അക്ഷരമാല (अ – ज्ञ)'
                              : 'Step 1: Hindi Varnamala (अ – ज्ञ)',
                          subtitle: isMl
                              ? '49 അക്ഷരങ്ങൾ — ബലൂൺ + സൗണ്ട് + മൈക്ക് ഗെയിം'
                              : '49 Letters (Swar & Vyanjan) — Balloon & Mic',
                          done: _day1Step1Done,
                          accent: const Color(0xFFFFB300),
                          onTap: _openDay1Step1Varnamala,
                        ),
                        const SizedBox(height: 8),
                        _buildDay1StepTile(
                          emoji: '🗣️',
                          title: isMl
                              ? 'Step 2: 10 പ്രധാന ഹിന്ദി വാക്കുകൾ'
                              : 'Step 2: 10 Core Survival Words',
                          subtitle: isMl
                              ? 'നമസ്കാരം, നന്ദി, വെള്ളം, ഭക്ഷണം...'
                              : 'Namaste, Dhanyavaad, Paani, Khaana...',
                          done: _day1Step2Done,
                          accent: const Color(0xFF38BDF8),
                          onTap: _openDay1Step2Words,
                        ),
                        const SizedBox(height: 8),
                        _buildDay1StepTile(
                          emoji: '🔑',
                          title: isMl
                              ? 'Step 3: സീക്രട്ട് കോഡ് #1 (मैं ... हूँ)'
                              : 'Step 3: Secret Code #1 (मैं ... हूँ)',
                          subtitle: isMl
                              ? 'സ്വയം പരിചയപ്പെടുത്താനുള്ള ഹിന്ദി ഫോർമുല'
                              : 'Self-identity formula with audio practice',
                          done: _day1Step3Done,
                          accent: const Color(0xFF10B981),
                          onTap: () => _openSecretCodeDetail(
                            Hindi21DayCurriculumData.secretCodes21.first,
                            isDay1Step3: true,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // 3. Section Header: All 21 Secret Codes
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(18, 4, 18, 10),
                  child: Text(
                    isMl
                        ? '🔑 21 ദിവസത്തെ 21 സീക്രട്ട് കോഡുകൾ'
                        : '🔑 21-Day Secret Codes Roadmap',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ),

              // 4. 21 Secret Code Cards
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 28),
                sliver: SliverList.separated(
                  itemCount: Hindi21DayCurriculumData.secretCodes21.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final code = Hindi21DayCurriculumData.secretCodes21[index];
                    final done = _completedDays.contains(code.day);
                    final isToday = code.day == _currentDay;

                    return InkWell(
                      onTap: () => code.day <= 2
                          ? _openDayAdventure(code.day)
                          : _openSecretCodeDetail(code),
                      borderRadius: BorderRadius.circular(18),
                      child: Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: isToday
                              ? const Color(0xFF1E293B)
                              : const Color(0xFF111827),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: done
                                ? const Color(0xFF10B981)
                                : (isToday
                                    ? const Color(0xFFFF9100)
                                    : Colors.white12),
                            width: (done || isToday) ? 1.4 : 1.0,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 44,
                              height: 44,
                              decoration: BoxDecoration(
                                color: done
                                    ? const Color(0xFF10B981)
                                    : (isToday
                                        ? const Color(0xFFFF9100)
                                        : const Color(0xFF1E293B)),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Center(
                                child: done
                                    ? const Icon(Icons.check_rounded,
                                        color: Colors.black)
                                    : Text(
                                        'D${code.day}',
                                        style: GoogleFonts.outfit(
                                          color: isToday
                                              ? Colors.black
                                              : Colors.white,
                                          fontWeight: FontWeight.w900,
                                          fontSize: 14,
                                        ),
                                      ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    code.codeTitle,
                                    style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w800,
                                      fontSize: 14,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    code.formula,
                                    style: GoogleFonts.notoSansDevanagari(
                                      color: const Color(0xFFFFB300),
                                      fontWeight: FontWeight.w700,
                                      fontSize: 13.5,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    isMl ? code.meaningMl : code.meaningEn,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.inter(
                                      color: Colors.white60,
                                      fontSize: 11.5,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              onPressed: () => _speakHindi(code.exampleHi),
                              icon: const Icon(
                                Icons.volume_up_rounded,
                                color: Color(0xFFFFB300),
                                size: 20,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDay1StepTile({
    required String emoji,
    required String title,
    required String subtitle,
    required bool done,
    required Color accent,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 11),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: done ? const Color(0xFF10B981) : accent.withValues(alpha: 0.35),
          ),
        ),
        child: Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 22)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 13.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      color: Colors.white60,
                      fontSize: 11.5,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              done ? Icons.check_circle_rounded : Icons.play_circle_fill_rounded,
              color: done ? const Color(0xFF10B981) : accent,
              size: 26,
            ),
          ],
        ),
      ),
    );
  }
}
