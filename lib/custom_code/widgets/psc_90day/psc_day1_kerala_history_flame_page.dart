import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_sfx.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_fortress_defense_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_step_skip_helper.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_psc_exam_catalog.dart';
import 'package:pocket_mates_app/custom_code/services/psc_question_bank_service.dart';
import 'psc_day1_category_syllabi.dart';
import 'psc_day1_kerala_history_data.dart';
import 'psc_mistake_vault_service.dart';
import 'psc_theme_service.dart';

enum _ChapterStepPhase {
  brief,
  mcq,
  result,
}

/// ⚡ Fast, Clean Day 1 Chapter Experience (Brief -> 20-MCQ Practice -> Result)
/// Zero heavy Flame canvas/boat lag; includes ML/EN toggle & Vibration toggle.
class PscDay1KeralaHistoryFlamePage extends StatefulWidget {
  final int day;
  final int chapterIndex;
  final String? userId;
  final ValueChanged<bool> onStepFinished;

  const PscDay1KeralaHistoryFlamePage({
    super.key,
    this.day = 1,
    required this.chapterIndex,
    this.userId,
    required this.onStepFinished,
  });

  static Future<dynamic> show(
    BuildContext context, {
    int day = 1,
    required int chapterIndex,
    String? userId,
    required ValueChanged<bool> onStepFinished,
  }) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PscDay1KeralaHistoryFlamePage(
          day: day,
          chapterIndex: chapterIndex,
          userId: userId,
          onStepFinished: onStepFinished,
        ),
      ),
    );
  }

  @override
  State<PscDay1KeralaHistoryFlamePage> createState() =>
      _PscDay1KeralaHistoryFlamePageState();
}

class _PscDay1KeralaHistoryFlamePageState
    extends State<PscDay1KeralaHistoryFlamePage> {
  late final KeralaHistoryChapterData _chapter;
  late List<KeralaHistoryQuizQ> _mcqs;

  /// False until the subject-matched questions for this chapter are loaded,
  /// so the learner can never start on a placeholder set.
  bool _mcqsReady = false;

  _ChapterStepPhase _phase = _ChapterStepPhase.brief;
  int _scrollIndex = 0;

  int _quizIndex = 0;
  int? _selectedOption;
  bool _answeredCurrent = false;
  int _correctCount = 0;
  int _wrongCount = 0;
  bool _vibrationEnabled = true;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _chapter = PscDay1KeralaHistoryData.getChapterForDay(
        widget.day, widget.chapterIndex);
    // Offline fallback only (e.g. web, where the gzipped bank is unavailable).
    _mcqs = PscCategoryDay1Syllabi.getExpandedMcqsForChapter(
      day: widget.day,
      chapter: widget.chapterIndex,
      category: PocketPscExamCatalog.currentExam.category,
      baseQuiz: _chapter.quiz,
    );
    _loadNonRepeatingMcqsLazy();
    _loadVibrationPref();
  }

  Future<void> _loadNonRepeatingMcqsLazy() async {
    try {
      // Serve only questions of this chapter's subject/tags (from the
      // exam-specific PscStudyPlan), never the generic mixed pool.
      final fresh = await PscQuestionBankService.getNonRepeatingMcqs(
        category: PocketPscExamCatalog.currentExam.category,
        day: widget.day,
        chapter: widget.chapterIndex,
        basePool: const <KeralaHistoryQuizQ>[],
        count: 20,
        subject: _chapter.subject,
        tags: _chapter.tags,
      );
      if (mounted && fresh.isNotEmpty && _phase == _ChapterStepPhase.brief) {
        setState(() => _mcqs = fresh);
      }
    } catch (_) {
    } finally {
      if (mounted) setState(() => _mcqsReady = true);
    }
  }

  Future<void> _loadVibrationPref() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final saved = prefs.getBool('pm_psc_vibration_enabled');
      if (saved != null && mounted) {
        setState(() => _vibrationEnabled = saved);
      }
    } catch (_) {}
  }

  Future<void> _toggleVibration() async {
    final next = !_vibrationEnabled;
    setState(() => _vibrationEnabled = next);
    if (next) HapticFeedback.selectionClick();
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool('pm_psc_vibration_enabled', next);
    } catch (_) {}
  }

  void _startMcqTrack() {
    if (!_mcqsReady || _mcqs.isEmpty) return;
    if (_vibrationEnabled) HapticFeedback.mediumImpact();
    setState(() {
      _phase = _ChapterStepPhase.mcq;
      _quizIndex = 0;
      _selectedOption = null;
      _answeredCurrent = false;
      _correctCount = 0;
      _wrongCount = 0;
    });
  }

  Future<void> _handleOptionTap(int optionIndex) async {
    if (_answeredCurrent || _isSaving) return;
    final q = _mcqs[_quizIndex];
    final isCorrect = optionIndex == q.correctIndex;

    setState(() {
      _selectedOption = optionIndex;
      _answeredCurrent = true;
      if (isCorrect) {
        _correctCount++;
      } else {
        _wrongCount++;
      }
    });

    if (isCorrect) {
      if (_vibrationEnabled) HapticFeedback.lightImpact();
      PocketGameSfx.instance.playSnapCorrect();
      PocketPscAccuracyTracker.recordAttempt(isCorrect: true);
    } else {
      if (_vibrationEnabled) HapticFeedback.heavyImpact();
      PocketGameSfx.instance.playErrorBuzz();
      PocketPscAccuracyTracker.recordAttempt(isCorrect: false);
      PscMistakeVaultService.recordMistake(q);
    }
  }

  void _nextQuestionOrFinish() {
    if (_quizIndex + 1 < _mcqs.length) {
      setState(() {
        _quizIndex++;
        _selectedOption = null;
        _answeredCurrent = false;
      });
    } else {
      if (_vibrationEnabled) HapticFeedback.mediumImpact();
      setState(() => _phase = _ChapterStepPhase.result);
    }
  }

  Future<void> _completeChapter() async {
    if (_isSaving) return;
    setState(() => _isSaving = true);

    final uid = widget.userId ?? Supabase.instance.client.auth.currentUser?.id;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(
        'pocket_psc_day_guest_${widget.day}_step_${widget.chapterIndex}_done',
        true);
    await prefs.setBool(
        'pocket_psc_day_guest_${widget.day}_step_${widget.chapterIndex}_completed',
        true);
    if (uid != null && uid.isNotEmpty) {
      await prefs.setBool(
          'pocket_psc_day_${uid}_${widget.day}_step_${widget.chapterIndex}_done',
          true);
      await prefs.setBool(
          'pocket_psc_day_${uid}_${widget.day}_step_${widget.chapterIndex}_completed',
          true);
    }

    await PscQuestionBankService.markQuestionsSeen(
      PocketPscExamCatalog.currentExam.category,
      _mcqs,
    );

    if (mounted) {
      widget.onStepFinished(true);
      Navigator.of(context).pop(true);
    }
  }

  void _cycleTheme() {
    if (_vibrationEnabled) HapticFeedback.selectionClick();
    final themes = PscThemeService.themes;
    final idx = themes.indexWhere((t) => t.id == PscThemeService.current.id);
    final next = themes[(idx + 1) % themes.length];
    PscThemeService.setTheme(next);
  }

  @override
  Widget build(BuildContext context) {
    final exam = PocketPscExamCatalog.currentExam;

    return ValueListenableBuilder<PscThemePalette>(
      valueListenable: PscThemeService.activeThemeNotifier,
      builder: (context, theme, __) {
        return ValueListenableBuilder<bool>(
          valueListenable: PscThemeService.isMalayalamNotifier,
          builder: (context, isMl, __) {
            final bg = theme.bg;
            final cardBg = theme.cardBg;
            final accent = theme.accent;

            return Scaffold(
              backgroundColor: bg,
              appBar: AppBar(
                backgroundColor: cardBg,
                foregroundColor: Colors.white,
                elevation: 0,
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Ch ${widget.chapterIndex} • ${exam.title}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.outfit(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFFFDE68A),
                      ),
                    ),
                    Text(
                      isMl ? _chapter.titleMl : _chapter.titleEn,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.notoSansMalayalam(
                        fontSize: 14,
                        fontWeight: FontWeight.w800,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                actions: [
                  // Direct Tap Color Theme Cycler (No Bottom Sheet)
                  IconButton(
                    tooltip: 'Switch Theme',
                    icon: Icon(
                      Icons.palette_outlined,
                      size: 19,
                      color: accent,
                    ),
                    onPressed: _cycleTheme,
                  ),
                  // Minimal Vibration Toggle
                  IconButton(
                    tooltip:
                        _vibrationEnabled ? 'Vibration ON' : 'Vibration OFF',
                    icon: Icon(
                      _vibrationEnabled
                          ? Icons.vibration_rounded
                          : Icons.notifications_off_outlined,
                      size: 18,
                      color: _vibrationEnabled ? accent : Colors.white38,
                    ),
                    onPressed: _toggleVibration,
                  ),
                  const Padding(
                    padding: EdgeInsets.only(right: 4),
                    child: Center(child: PscLanguageTogglePill()),
                  ),
                  PocketStepSkipHelper.buildSkipAppBarAction(
                    context: context,
                    day: widget.day,
                    stepIndex: widget.chapterIndex,
                    stepName: _chapter.titleEn,
                    userId: widget.userId,
                    onSkipped: _completeChapter,
                  ),
                ],
              ),
              bottomNavigationBar: const SafeArea(
                top: false,
                child: PocketBannerAdWidget(margin: EdgeInsets.zero),
              ),
              body: Column(
                children: [
                  // Clean Minimal Top Step Progress Bar
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 10),
                    color: cardBg.withValues(alpha: 0.7),
                    child: Row(
                      children: [
                        Flexible(
                          child: _buildStepPill(
                            label: isMl ? '1. സംഗ്രഹം' : '1. Brief',
                            active: _phase == _ChapterStepPhase.brief,
                            done: _phase != _ChapterStepPhase.brief,
                            accent: accent,
                            onTap: () =>
                                setState(() => _phase = _ChapterStepPhase.brief),
                          ),
                        ),
                        const SizedBox(width: 6),
                        Flexible(
                          child: _buildStepPill(
                            label: isMl
                                ? '2. MCQ (${_mcqs.length})'
                                : '2. MCQ (${_mcqs.length})',
                            active: _phase == _ChapterStepPhase.mcq,
                            done: _phase == _ChapterStepPhase.result,
                            accent: accent,
                            onTap: _startMcqTrack,
                          ),
                        ),
                        const SizedBox(width: 6),
                        if (_phase == _ChapterStepPhase.mcq)
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF10B981)
                                  .withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                  color: const Color(0xFF10B981)
                                      .withValues(alpha: 0.4)),
                            ),
                            child: Text(
                              '✅ $_correctCount/${_mcqs.length}',
                              style: GoogleFonts.outfit(
                                color: const Color(0xFF34D399),
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),

                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
                      child: _phase == _ChapterStepPhase.brief
                          ? _buildBriefView(isMl, cardBg, accent)
                          : _phase == _ChapterStepPhase.mcq
                              ? _buildMcqView(isMl, cardBg, accent)
                              : _buildResultView(isMl, cardBg, accent),
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildStepPill({
    required String label,
    required bool active,
    required bool done,
    required Color accent,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: active
              ? accent
              : done
                  ? const Color(0xFF10B981).withValues(alpha: 0.18)
                  : Colors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: active
                ? accent
                : done
                    ? const Color(0xFF10B981)
                    : Colors.white12,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.outfit(
            fontSize: 11.5,
            fontWeight: FontWeight.w800,
            color: active
                ? Colors.black
                : done
                    ? const Color(0xFF34D399)
                    : Colors.white70,
          ),
        ),
      ),
    );
  }

  Widget _buildBriefView(bool isMl, Color cardBg, Color accent) {
    final scroll = _chapter.scrolls[_scrollIndex];
    final hasNextScroll = _scrollIndex + 1 < _chapter.scrolls.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (_chapter.scrolls.length > 1) ...[
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: List.generate(_chapter.scrolls.length, (i) {
              final selected = i == _scrollIndex;
              return GestureDetector(
                onTap: () => setState(() => _scrollIndex = i),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: selected ? accent : cardBg,
                    borderRadius: BorderRadius.circular(14),
                    border:
                        Border.all(color: selected ? accent : Colors.white24),
                  ),
                  child: Text(
                    _chapter.scrolls[i].badge,
                    style: GoogleFonts.outfit(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: selected ? Colors.black : Colors.white70,
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 14),
        ],
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: accent.withValues(alpha: 0.35)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (scroll.imageUrl != null && scroll.imageUrl!.isNotEmpty) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    width: double.infinity,
                    constraints: const BoxConstraints(
                      minHeight: 140,
                      maxHeight: 240,
                    ),
                    color: Colors.black26,
                    child: Image.network(
                      scroll.imageUrl!,
                      width: double.infinity,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
              ],
              Wrap(
                spacing: 8,
                runSpacing: 6,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                    decoration: BoxDecoration(
                      color: accent.withValues(alpha: 0.16),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      scroll.eraYear,
                      style: GoogleFonts.outfit(
                        color: accent,
                        fontSize: 11,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                  Text(
                    isMl ? 'ചാപ്റ്റർ ബ്രീഫ്' : 'Chapter Brief',
                    style: GoogleFonts.outfit(
                      color: Colors.white54,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                isMl ? scroll.titleMl : scroll.titleEn,
                style: GoogleFonts.notoSansMalayalam(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                isMl ? scroll.storyMl : scroll.storyEn,
                style: GoogleFonts.notoSansMalayalam(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 14.5,
                  height: 1.6,
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFBBF24).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: const Color(0xFFFBBF24).withValues(alpha: 0.35)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('💡', style: TextStyle(fontSize: 16)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        scroll.pscTipMl,
                        style: GoogleFonts.notoSansMalayalam(
                          color: const Color(0xFFFDE68A),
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
        ),
        const SizedBox(height: 14),
        // Native Ad below Brief, before Next -> MCQ button
        PocketNativeAdCard(
          key: ValueKey('psc_brief_ad_${widget.chapterIndex}_$_scrollIndex'),
          placement: PocketAdPlacement.target,
          margin: EdgeInsets.zero,
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            if (hasNextScroll) ...[
              Expanded(
                child: OutlinedButton(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white,
                    side: const BorderSide(color: Colors.white24),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: () => setState(() => _scrollIndex++),
                  child: Text(
                    isMl ? 'അടുത്ത നോട്ട് →' : 'Next Note →',
                    style: GoogleFonts.outfit(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(width: 10),
            ],
            Expanded(
              flex: 2,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: accent,
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: _mcqsReady ? _startMcqTrack : null,
                child: Text(
                  !_mcqsReady
                      ? (isMl ? 'ചോദ്യങ്ങൾ തയ്യാറാക്കുന്നു…' : 'Loading questions…')
                      : isMl
                          ? 'അടുത്തത് → MCQ പരിശീലനം (${_mcqs.length})'
                          : 'Next → Start MCQ (${_mcqs.length} Qs)',
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w900,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildMcqView(bool isMl, Color cardBg, Color accent) {
    final q = _mcqs[_quizIndex];
    final progress = (_quizIndex + 1) / _mcqs.length;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: progress,
            minHeight: 6,
            backgroundColor: Colors.white12,
            color: accent,
          ),
        ),
        const SizedBox(height: 10),
        // Top Scoreboard: Correct (Green), Wrong (Red), Marks (Gold)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: Colors.white12),
          ),
          child: Row(
            children: [
              Text(
                'Q ${_quizIndex + 1}/${_mcqs.length}',
                style: GoogleFonts.outfit(
                  color: Colors.white70,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                      color: const Color(0xFF10B981).withValues(alpha: 0.45)),
                ),
                child: Text(
                  '✅ $_correctCount',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF34D399),
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFEF4444).withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                      color: const Color(0xFFEF4444).withValues(alpha: 0.45)),
                ),
                child: Text(
                  '❌ $_wrongCount',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFFF87171),
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: const Color(0xFFFBBF24).withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                      color: const Color(0xFFFBBF24).withValues(alpha: 0.45)),
                ),
                child: Text(
                  '🏆 ${_correctCount * 10}/${_mcqs.length * 10}',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFFFDE68A),
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: cardBg,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.white12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (q.imageUrl != null && q.imageUrl!.isNotEmpty) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Container(
                    width: double.infinity,
                    constraints:
                        const BoxConstraints(minHeight: 110, maxHeight: 190),
                    color: Colors.black26,
                    child: Image.network(
                      q.imageUrl!,
                      width: double.infinity,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) => const SizedBox.shrink(),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Text(
                isMl ? q.questionMl : q.questionEn,
                style: GoogleFonts.notoSansMalayalam(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  height: 1.45,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        ...List.generate(q.options.length, (i) {
          final isSelected = _selectedOption == i;
          final isCorrect = i == q.correctIndex;
          Color borderColor = Colors.white12;
          Color bgColor = cardBg;
          IconData? trailingIcon;
          Color? iconColor;

          if (_answeredCurrent) {
            if (isCorrect) {
              borderColor = const Color(0xFF10B981);
              bgColor = const Color(0xFF10B981).withValues(alpha: 0.16);
              trailingIcon = Icons.check_circle_rounded;
              iconColor = const Color(0xFF34D399);
            } else if (isSelected) {
              borderColor = const Color(0xFFEF4444);
              bgColor = const Color(0xFFEF4444).withValues(alpha: 0.16);
              trailingIcon = Icons.cancel_rounded;
              iconColor = const Color(0xFFF87171);
            }
          }

          return GestureDetector(
            onTap: () => _handleOptionTap(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 160),
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: borderColor, width: 1.3),
              ),
              child: Row(
                children: [
                  Container(
                    width: 26,
                    height: 26,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.08),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      String.fromCharCode(65 + i),
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      q.options[i],
                      style: GoogleFonts.notoSansMalayalam(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  if (trailingIcon != null)
                    Icon(trailingIcon, color: iconColor, size: 22),
                ],
              ),
            ),
          );
        }),
        if (_answeredCurrent) ...[
          const SizedBox(height: 6),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF10B981).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                  color: const Color(0xFF10B981).withValues(alpha: 0.4)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isMl
                      ? '✅ ശരിയുത്തരം: ${q.options[q.correctIndex]}'
                      : '✅ Correct Answer: ${q.options[q.correctIndex]}',
                  style: GoogleFonts.notoSansMalayalam(
                    color: const Color(0xFF34D399),
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  q.explanationMl,
                  style: GoogleFonts.notoSansMalayalam(
                    color: Colors.white.withValues(alpha: 0.88),
                    fontSize: 12.5,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: accent,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            onPressed: _nextQuestionOrFinish,
            child: Text(
              _quizIndex + 1 < _mcqs.length
                  ? (isMl ? 'അടുത്ത ചോദ്യം →' : 'Next Question →')
                  : (isMl ? 'ഫലം കാണുക 🎉' : 'See Score Summary 🎉'),
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.w900,
                fontSize: 14,
              ),
            ),
          ),
        ],
        // Native Ad always loaded & visible at the bottom while reading MCQ
        const SizedBox(height: 14),
        PocketNativeAdCard(
          key: ValueKey('psc_mcq_ad_${widget.chapterIndex}'),
          placement: PocketAdPlacement.target,
          margin: EdgeInsets.zero,
        ),
      ],
    );
  }

  Widget _buildResultView(bool isMl, Color cardBg, Color accent) {
    final pct = ((_correctCount / _mcqs.length) * 100).round();
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: cardBg,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: accent.withValues(alpha: 0.5)),
      ),
      child: Column(
        children: [
          const Text('🏆', style: TextStyle(fontSize: 48)),
          const SizedBox(height: 10),
          Text(
            isMl ? 'ചാപ്റ്റർ പൂർത്തിയായി!' : 'Chapter Completed!',
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            isMl
                ? 'നിങ്ങൾ ${_mcqs.length}-ൽ $_correctCount ചോദ്യങ്ങൾ ശരിയാക്കി ($pct%)'
                : 'You answered $_correctCount out of ${_mcqs.length} questions correctly ($pct%)',
            textAlign: TextAlign.center,
            style: GoogleFonts.notoSansMalayalam(
              color: const Color(0xFF34D399),
              fontSize: 14.5,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 20),
          if (!PocketAdMobService.instance.isUserVipSync()) ...[
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFFFFC00),
                  side: const BorderSide(color: Color(0xFFFFFC00), width: 1.4),
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: () async {
                  await PocketAdMobService.instance.showRewardedAd(
                    context: context,
                    onUserEarnedReward: (_) async {
                      final uid =
                          widget.userId ?? SupaFlow.client.auth.currentUser?.id;
                      if (uid != null && uid.isNotEmpty) {
                        await PocketFortressDefenseService.recordTrainingPoints(
                            30, uid);
                      }
                      await PscQuestionBankService.markQuestionsSeen(
                        PocketPscExamCatalog.currentExam.category,
                        _mcqs,
                      );

                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text('🪙 +30 Bonus Pocket Score added!'),
                            backgroundColor: Color(0xFF10B981),
                          ),
                        );
                      }
                    },
                  );
                },
                icon: const Icon(Icons.play_circle_fill_rounded, size: 18),
                label: Text(
                  isMl
                      ? '🎬 വീഡിയോ കണ്ട് +30 Bonus Score നേടൂ'
                      : '🎬 Watch Video for +30 Bonus PS',
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w800,
                    fontSize: 13.5,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: accent,
                foregroundColor: Colors.black,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
              ),
              onPressed: _isSaving ? null : _completeChapter,
              child: Text(
                isMl
                    ? 'പൂർത്തിയാക്കി അടുത്ത ചാപ്റ്ററിലേക്ക് →'
                    : 'Complete & Continue →',
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.w900,
                  fontSize: 14,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
