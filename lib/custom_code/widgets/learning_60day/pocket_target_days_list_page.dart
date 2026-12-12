import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_psc_exam_catalog.dart';
import 'package:pocket_mates_app/custom_code/widgets/german_90day/curriculum_data/pocket_german_90day_master_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/learning_models.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_milestone_achievement_cards.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_21day_syllabus_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_90day_curriculum_data.dart';

/// Shared Challenge Days list page for English, German, and PSC tracks.
/// Includes minimal Gate Pills between days, Filter chips, Syllabus button,
/// PSC exam plan banner, and auto-scroll to the user's current active day.
class PocketTargetDaysListPage extends StatefulWidget {
  final String trackMode; // 'english' | 'german' | 'psc'
  final int totalDays;
  final int currentDay;
  final bool Function(int day) isDayCompleted;
  final bool Function(int day) isDayUnlocked;
  final void Function(int day) onDayTap;
  final void Function(int milestoneDay)? onMilestoneExamTap;
  final VoidCallback? onSyllabusTap;

  const PocketTargetDaysListPage({
    super.key,
    this.trackMode = 'english',
    required this.totalDays,
    required this.currentDay,
    required this.isDayCompleted,
    required this.isDayUnlocked,
    required this.onDayTap,
    this.onMilestoneExamTap,
    this.onSyllabusTap,
  });

  @override
  State<PocketTargetDaysListPage> createState() =>
      _PocketTargetDaysListPageState();
}

class _PocketTargetDaysListPageState extends State<PocketTargetDaysListPage> {
  String _selectedFilter = 'all'; // 'all' | '21day' | 'active' | 'completed'
  late final ScrollController _scrollController;

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients && widget.currentDay > 2) {
        final approxOffset = ((widget.currentDay - 2) * 136.0)
            .clamp(0.0, _scrollController.position.maxScrollExtent);
        _scrollController.animateTo(
          approxOffset,
          duration: const Duration(milliseconds: 350),
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Color get _accentColor {
    if (widget.trackMode == 'german') return const Color(0xFF38BDF8);
    if (widget.trackMode == 'psc') return const Color(0xFFF59E0B);
    return const Color(0xFFFFFC00);
  }

  String get _headerTitle {
    if (widget.trackMode == 'german') {
      return '🇩🇪 German Days (1–${widget.totalDays})';
    }
    if (widget.trackMode == 'psc') {
      return '🏛️ PSC Plan (1–${widget.totalDays})';
    }
    return 'Challenge Days (1–${widget.totalDays})';
  }

  String _dayTitle(int day) {
    if (widget.trackMode == 'german') {
      return PocketGerman90DayMasterData.getDayTitle(day);
    }
    if (widget.trackMode == 'psc') {
      return Psc90DayCurriculumData.getDayTitle(day);
    }
    return EnglishCurriculumLesson.getLessonForDay(day).title;
  }

  String? _daySubBadge(int day) {
    if (widget.trackMode == 'german') {
      return PocketGerman90DayMasterData.phaseForDay(day)
          .split('·')
          .first
          .trim();
    }
    if (widget.trackMode == 'psc') {
      if (day <= 21) return '21-Day Foundation Sprint';
      if (day <= 45) return 'PYQ + Kerala & India GK';
      if (day <= 75) return 'Maths + Current Affairs';
      return 'Rank-Maker Mock Mastery';
    }
    return null;
  }

  List<int> _filteredDays() {
    final days = List<int>.generate(widget.totalDays, (i) => i + 1);
    switch (_selectedFilter) {
      case '21day':
        return days.where((d) => d <= 21).toList();
      case 'active':
        return days
            .where((d) => widget.isDayUnlocked(d) && !widget.isDayCompleted(d))
            .toList();
      case 'completed':
        return days.where((d) => widget.isDayCompleted(d)).toList();
      default:
        return days;
    }
  }

  void _openSyllabus() {
    HapticFeedback.lightImpact();
    if (widget.onSyllabusTap != null) {
      widget.onSyllabusTap!();
      return;
    }
    if (widget.trackMode == 'english') {
      Pocket21DaySyllabusPage.open(context);
      return;
    }
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF0F1524),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 26),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.trackMode == 'german'
                  ? '🇩🇪 90-Day German A1 → B2 Syllabus Plan'
                  : '🏛️ ${PocketPscExamCatalog.currentExam.title} 90-Day Study Plan',
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 12),
            if (widget.trackMode == 'german') ...[
              _syllabusRow(
                  'Days 1–15', 'Phase 1 · A1 Foundations (Alphabet, Basics)'),
              _syllabusRow('Days 16–30', 'Phase 2 · A1+ Daily Life & Verbs'),
              _syllabusRow('Days 31–45', 'Phase 3 · A2 Elementary Mastery'),
              _syllabusRow('Days 46–70', 'Phase 4 · B1 Independent Fluency'),
              _syllabusRow('Days 71–90', 'Phase 5 · B2 Grandmaster Oratory'),
            ] else ...[
              _syllabusRow(
                  'Days 1–21', 'Core Foundation + 21 Secret Memory Codes'),
              _syllabusRow(
                  'Days 22–45', 'Statement Traps + Kerala & Constitution PYQs'),
              _syllabusRow(
                  'Days 46–75', 'Maths Shortcuts + Science & Current Affairs'),
              _syllabusRow(
                  'Days 76–90', 'Full OMR Rank-Maker Gate Exams (80% Pass)'),
            ],
          ],
        ),
        ),
      ),
    );
  }

  Widget _syllabusRow(String span, String desc) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: _accentColor.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              span,
              style: GoogleFonts.outfit(
                color: _accentColor,
                fontSize: 11,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              desc,
              style: GoogleFonts.inter(color: Colors.white70, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final days = _filteredDays();

    return Scaffold(
      backgroundColor: const Color(0xFF0A0F14),
      bottomNavigationBar: const SafeArea(
        top: false,
        child: PocketBannerAdWidget(margin: EdgeInsets.symmetric(vertical: 4)),
      ),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0F14),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: Colors.white, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          _headerTitle,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 16,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 12),
            child: TextButton.icon(
              onPressed: _openSyllabus,
              style: TextButton.styleFrom(
                backgroundColor: _accentColor.withValues(alpha: 0.14),
                foregroundColor: _accentColor,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: BorderSide(color: _accentColor.withValues(alpha: 0.5)),
                ),
              ),
              icon: const Icon(Icons.menu_book_rounded, size: 15),
              label: Text(
                'Syllabus',
                style: GoogleFonts.outfit(
                    fontSize: 11.5, fontWeight: FontWeight.w800),
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          if (widget.trackMode == 'psc')
            Container(
              margin: const EdgeInsets.fromLTRB(16, 4, 16, 6),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
              decoration: BoxDecoration(
                color: const Color(0xFF151E2E),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                    color: const Color(0xFFF59E0B).withValues(alpha: 0.45)),
              ),
              child: Row(
                children: [
                  const Text('🎯', style: TextStyle(fontSize: 16)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Active Plan: ${PocketPscExamCatalog.currentExam.title} • Daily Story + PYQ + Maths + OMR Gate',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFFFDE68A),
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),

          // Minimal Filter Chips Bar
          SizedBox(
            height: 38,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildFilterChip('All (${widget.totalDays})', 'all'),
                const SizedBox(width: 8),
                _buildFilterChip('21-Day Plan', '21day'),
                const SizedBox(width: 8),
                _buildFilterChip('Active / Next', 'active'),
                const SizedBox(width: 8),
                _buildFilterChip('Completed ✓', 'completed'),
              ],
            ),
          ),
          const SizedBox(height: 6),

          Expanded(
            child: days.isEmpty
                ? Center(
                    child: Text(
                      'No days match this filter yet.',
                      style: GoogleFonts.outfit(
                          color: Colors.white54, fontSize: 13),
                    ),
                  )
                : ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                    itemCount: days.length,
                    itemBuilder: (context, idx) {
                      final day = days[idx];
                      final done = widget.isDayCompleted(day);
                      final unlocked = widget.isDayUnlocked(day);
                      final subBadge = _daySubBadge(day);
                      final isLastItem = idx == days.length - 1;

                      return Column(
                        children: [
                          IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                SizedBox(
                                  width: 32,
                                  child: Column(
                                    children: [
                                      Container(
                                        width: 3,
                                        height: 14,
                                        color: idx == 0
                                            ? Colors.transparent
                                            : (unlocked
                                                ? const Color(0xFF10B981)
                                                : const Color(0xFF243047)),
                                      ),
                                      Container(
                                        width: 22,
                                        height: 22,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: done
                                              ? const Color(0xFF10B981)
                                              : (unlocked
                                                  ? _accentColor
                                                  : const Color(0xFF151E2E)),
                                          border: Border.all(
                                            color: done
                                                ? const Color(0xFF10B981)
                                                : (unlocked
                                                    ? _accentColor
                                                    : const Color(0xFF243047)),
                                            width: 2,
                                          ),
                                        ),
                                        child: Center(
                                          child: done
                                              ? const Icon(Icons.check_rounded,
                                                  color: Colors.black, size: 13)
                                              : Text(
                                                  '$day',
                                                  style: GoogleFonts.outfit(
                                                    color: unlocked
                                                        ? Colors.black
                                                        : Colors.white54,
                                                    fontSize: 9.5,
                                                    fontWeight: FontWeight.w900,
                                                  ),
                                                ),
                                        ),
                                      ),
                                      Expanded(
                                        child: Container(
                                          width: 3,
                                          color: isLastItem
                                              ? Colors.transparent
                                              : (done
                                                  ? const Color(0xFF10B981)
                                                  : const Color(0xFF243047)),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Padding(
                                    padding: const EdgeInsets.only(bottom: 10),
                                    child: GestureDetector(
                                      onTap: () {
                                        if (unlocked) {
                                          Navigator.pop(context);
                                          widget.onDayTap(day);
                                        } else {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            SnackBar(
                                              backgroundColor:
                                                  const Color(0xFF151E2E),
                                              content: Text(
                                                '🔒 Pass Gate ${day - 1} (Complete Day ${day - 1}) to unlock Day $day',
                                                style: GoogleFonts.inter(
                                                    color: Colors.white,
                                                    fontSize: 12),
                                              ),
                                            ),
                                          );
                                        }
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 16, vertical: 14),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF151E2E),
                                          borderRadius:
                                              BorderRadius.circular(16),
                                          border: Border.all(
                                            color: done
                                                ? const Color(0xFF10B981)
                                                    .withValues(alpha: 0.6)
                                                : (unlocked
                                                    ? _accentColor.withValues(
                                                        alpha: 0.7)
                                                    : const Color(0xFF243047)),
                                            width:
                                                unlocked && !done ? 1.4 : 1.0,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Day $day • ${_dayTitle(day)}',
                                                    maxLines: 2,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    style: GoogleFonts.outfit(
                                                      color: unlocked
                                                          ? Colors.white
                                                          : Colors.white54,
                                                      fontSize: 13,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                    ),
                                                  ),
                                                  const SizedBox(height: 2),
                                                  Text(
                                                    done
                                                        ? 'Completed ✓${subBadge != null ? ' • $subBadge' : ''}'
                                                        : (unlocked
                                                            ? 'Tap to open →${subBadge != null ? ' • $subBadge' : ''}'
                                                            : 'Locked${subBadge != null ? ' • $subBadge' : ''}'),
                                                    style: GoogleFonts.inter(
                                                      color: done
                                                          ? const Color(
                                                              0xFF10B981)
                                                          : (unlocked
                                                              ? _accentColor
                                                              : Colors.white38),
                                                      fontSize: 10.5,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Icon(
                                              done
                                                  ? Icons.check_circle_rounded
                                                  : (unlocked
                                                      ? Icons
                                                          .play_circle_fill_rounded
                                                      : Icons.lock_rounded),
                                              color: done
                                                  ? const Color(0xFF10B981)
                                                  : (unlocked
                                                      ? _accentColor
                                                      : Colors.white30),
                                              size: 20,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Spacious Gate 1, Gate 2, Gate 3... Pass Indicator between days
                          if (_selectedFilter == 'all' &&
                              !isLastItem &&
                              day != 21 &&
                              day != 30 &&
                              day != 60 &&
                              day != 75 &&
                              day != 90)
                            IntrinsicHeight(
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  SizedBox(
                                    width: 32,
                                    child: Column(
                                      children: [
                                        Container(
                                          width: 3,
                                          height: 8,
                                          color: done
                                              ? const Color(0xFF10B981)
                                              : const Color(0xFF243047),
                                        ),
                                        Container(
                                          width: 18,
                                          height: 18,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: done
                                                ? const Color(0xFF10B981)
                                                    .withValues(alpha: 0.2)
                                                : const Color(0xFF151E2E),
                                            border: Border.all(
                                              color: done
                                                  ? const Color(0xFF10B981)
                                                  : const Color(0xFF243047),
                                              width: 1.4,
                                            ),
                                          ),
                                          child: Icon(
                                            done
                                                ? Icons.lock_open_rounded
                                                : Icons.shield_outlined,
                                            size: 10,
                                            color: done
                                                ? const Color(0xFF34D399)
                                                : Colors.white38,
                                          ),
                                        ),
                                        Expanded(
                                          child: Container(
                                            width: 3,
                                            color: done
                                                ? const Color(0xFF10B981)
                                                : const Color(0xFF243047),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.only(
                                          top: 2, bottom: 14),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 12, vertical: 7),
                                        decoration: BoxDecoration(
                                          color: done
                                              ? const Color(0xFF10B981)
                                                  .withValues(alpha: 0.12)
                                              : const Color(0xFF111827),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          border: Border.all(
                                            color: done
                                                ? const Color(0xFF10B981)
                                                    .withValues(alpha: 0.45)
                                                : const Color(0xFF243047),
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            Flexible(
                                              child: Text(
                                              done
                                                  ? '🔓 Gate $day • Passed'
                                                  : '🚧 Gate $day',
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: GoogleFonts.outfit(
                                                color: done
                                                    ? const Color(0xFF34D399)
                                                    : Colors.white60,
                                                fontSize: 11.5,
                                                fontWeight: FontWeight.w800,
                                              ),
                                            ),
                                            ),
                                            const SizedBox(width: 8),
                                            Flexible(
                                              child: Text(
                                              done
                                                  ? 'Day ${day + 1} Unlocked'
                                                  : 'Complete Day $day',
                                              textAlign: TextAlign.end,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: GoogleFonts.inter(
                                                color: done
                                                    ? const Color(0xFF34D399)
                                                        .withValues(alpha: 0.8)
                                                    : Colors.white38,
                                                fontSize: 10.5,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                          if (day == 21 ||
                              day == 30 ||
                              day == 60 ||
                              day == 75 ||
                              day == 90)
                            _buildListMilestoneBreak(context, day, done),

                          if (day == 1 || day % 4 == 0)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: PocketNativeAdCard(
                                key: ValueKey('target_list_native_ad_$day'),
                                placement: PocketAdPlacement.target,
                                margin: EdgeInsets.zero,
                              ),
                            ),
                        ],
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    final selected = _selectedFilter == value;
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        if (_selectedFilter == value) return;
        setState(() => _selectedFilter = value);
        // A shorter filtered list must not keep a stale scroll offset.
        if (_scrollController.hasClients) _scrollController.jumpTo(0);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? _accentColor : const Color(0xFF151E2E),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: selected ? _accentColor : const Color(0xFF243047),
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.outfit(
              color: selected ? Colors.black : Colors.white70,
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildListMilestoneBreak(
      BuildContext context, int milestoneDay, bool isAchieved) {
    final tier = MilestoneAchievementTier.forDay(milestoneDay);
    final int nextMilestone = milestoneDay == 21
        ? 30
        : (milestoneDay == 30
            ? 60
            : (milestoneDay == 60 ? 75 : (milestoneDay == 75 ? 90 : 90)));
    return Container(
      margin: const EdgeInsets.only(left: 40, bottom: 12, top: 2),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF172554), Color(0xFF0F172A)],
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFFFD700).withValues(alpha: 0.75),
          width: 1.4,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: SizedBox(
              height: 10,
              width: double.infinity,
              child: CustomPaint(painter: _ListCheckeredFinishPainter()),
            ),
          ),
          const SizedBox(height: 10),
          PocketMilestoneAchievementCard(
            tier: tier,
            isUnlocked: isAchieved,
            onTap: () {
              if (!isAchieved && widget.onMilestoneExamTap != null) {
                Navigator.pop(context);
                widget.onMilestoneExamTap!(milestoneDay);
              }
            },
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFD700),
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: widget.onMilestoneExamTap == null
                  ? null
                  : () {
                      Navigator.pop(context);
                      widget.onMilestoneExamTap!(milestoneDay);
                    },
              icon: const Icon(Icons.shield_rounded, size: 16),
              label: Text(
                isAchieved
                    ? '🏆 Day $milestoneDay Gate Passed (Retake Exam)'
                    : '⚔️ Attack Gate $milestoneDay Exam (80% Pass)',
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w900, fontSize: 12),
              ),
            ),
          ),
          if (milestoneDay < 90) ...[
            const SizedBox(height: 6),
            Text(
              '🚀 Next Track: Day ${milestoneDay + 1}–$nextMilestone • Secret Codes Inside!',
              style: GoogleFonts.outfit(
                color: const Color(0xFF7DD3FC),
                fontSize: 11,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _ListCheckeredFinishPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final blackPaint = Paint()..color = const Color(0xFF0A0F14);
    final whitePaint = Paint()..color = const Color(0xFFF8FAFC);
    const rows = 2;
    final cellSize = size.height / rows;
    final cols = (size.width / cellSize).ceil();
    for (int r = 0; r < rows; r++) {
      for (int c = 0; c < cols; c++) {
        final isWhite = (r + c) % 2 == 0;
        canvas.drawRect(
          Rect.fromLTWH(c * cellSize, r * cellSize, cellSize, cellSize),
          isWhite ? whitePaint : blackPaint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
