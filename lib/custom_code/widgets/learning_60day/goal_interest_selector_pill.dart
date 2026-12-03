import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_goal_interest_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_retention_localization.dart';

/// 🎯 Expandable Goal / Interest Selector Pill placed right below MasterTrackSelectorPill.
/// Allows manual filtering between Job Seeker (20+), Student Exam (<20), Daily Spoken, and Abroad.
class GoalInterestSelectorPill extends StatefulWidget {
  final Future<void> Function(String selectedGoal)? onGoalChanged;

  const GoalInterestSelectorPill({
    super.key,
    this.onGoalChanged,
  });

  @override
  State<GoalInterestSelectorPill> createState() =>
      _GoalInterestSelectorPillState();
}

class _GoalInterestSelectorPillState extends State<GoalInterestSelectorPill> {
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    PocketGoalInterestService.init();
  }

  Future<void> _selectGoal(String goal) async {
    HapticFeedback.mediumImpact();
    await PocketGoalInterestService.setGoal(goal);
    if (widget.onGoalChanged != null) {
      await widget.onGoalChanged!(goal);
    }
    if (mounted) {
      setState(() => _isExpanded = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: PocketGoalInterestService.activeGoalNotifier,
      builder: (context, activeGoal, _) {
        final emoji = PocketGoalInterestService.emojiFor(activeGoal);
        final label = PocketGoalInterestService.displayLabelEn(activeGoal);

        final options = [
          (
            PocketGoalInterestService.goalJob,
            '💼',
            PocketRetentionLocalization.t('goal_job_title'),
          ),
          (
            PocketGoalInterestService.goalExam,
            '🎓',
            PocketRetentionLocalization.t('goal_exam_title'),
          ),
          (
            PocketGoalInterestService.goalSpoken,
            '🗣️',
            PocketRetentionLocalization.t('goal_spoken_title'),
          ),
          (
            PocketGoalInterestService.goalAbroad,
            '✈️',
            'Abroad & Travel',
          ),
        ];

        return AnimatedSize(
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOutCubic,
          alignment: Alignment.topCenter,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                onTap: () {
                  HapticFeedback.selectionClick();
                  setState(() => _isExpanded = !_isExpanded);
                },
                child: Container(
                  width: double.infinity,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0A0E17).withValues(alpha: 0.85),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: const Color(0xFF10B981).withValues(alpha: 0.55),
                      width: 1.2,
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Flexible(
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(emoji, style: const TextStyle(fontSize: 12)),
                            const SizedBox(width: 7),
                            Flexible(
                              child: Text(
                                label,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                  fontSize: 11.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        _isExpanded
                            ? Icons.keyboard_arrow_up_rounded
                            : Icons.keyboard_arrow_down_rounded,
                        color: const Color(0xFF34D399),
                        size: 16,
                      ),
                    ],
                  ),
                ),
              ),
              if (_isExpanded) ...[
                const SizedBox(height: 6),
                Container(
                  width: 246,
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F172A).withValues(alpha: 0.96),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: const Color(0xFF10B981).withValues(alpha: 0.45),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.5),
                        blurRadius: 12,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      for (final (key, optEmoji, optTitle) in options)
                        InkWell(
                          borderRadius: BorderRadius.circular(10),
                          onTap: () => _selectGoal(key),
                          child: Container(
                            margin: const EdgeInsets.only(bottom: 4),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 7),
                            decoration: BoxDecoration(
                              color: activeGoal == key
                                  ? const Color(0xFF064E3B)
                                      .withValues(alpha: 0.6)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Row(
                              children: [
                                Text(optEmoji,
                                    style: const TextStyle(fontSize: 13)),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Text(
                                    optTitle,
                                    style: GoogleFonts.inter(
                                      color: Colors.white,
                                      fontSize: 11.5,
                                      fontWeight: activeGoal == key
                                          ? FontWeight.w700
                                          : FontWeight.w400,
                                    ),
                                  ),
                                ),
                                if (activeGoal == key)
                                  const Icon(Icons.check_circle_rounded,
                                      color: Color(0xFF10B981), size: 15),
                              ],
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}
