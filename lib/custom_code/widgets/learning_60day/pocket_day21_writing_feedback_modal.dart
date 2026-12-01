import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_feedback_service.dart';

/// Minimal curated color palettes (tap-to-cycle like Pocket Spend / Story Card)
class _WritingThemePalette {
  final String name;
  final Color bg;
  final Color cardBg;
  final Color accent;
  final Color textPrimary;
  final Color textSecondary;
  final Color border;

  const _WritingThemePalette({
    required this.name,
    required this.bg,
    required this.cardBg,
    required this.accent,
    required this.textPrimary,
    required this.textSecondary,
    required this.border,
  });
}

const List<_WritingThemePalette> _kWritingPalettes = [
  _WritingThemePalette(
    name: 'Sky Mist',
    bg: Color(0xFFF4F8FB),
    cardBg: Color(0xFFFFFFFF),
    accent: Color(0xFF0284C7),
    textPrimary: Color(0xFF0F172A),
    textSecondary: Color(0xFF475569),
    border: Color(0xFFE2E8F0),
  ),
  _WritingThemePalette(
    name: 'Warm Sand',
    bg: Color(0xFFFDF8F3),
    cardBg: Color(0xFFFFFFFF),
    accent: Color(0xFFD97706),
    textPrimary: Color(0xFF1C1917),
    textSecondary: Color(0xFF57534E),
    border: Color(0xFFE7E5E4),
  ),
  _WritingThemePalette(
    name: 'Mint Sage',
    bg: Color(0xFFF2FBF7),
    cardBg: Color(0xFFFFFFFF),
    accent: Color(0xFF059669),
    textPrimary: Color(0xFF064E3B),
    textSecondary: Color(0xFF475569),
    border: Color(0xFFD1FAE5),
  ),
  _WritingThemePalette(
    name: 'Lavender Soft',
    bg: Color(0xFFF7F5FF),
    cardBg: Color(0xFFFFFFFF),
    accent: Color(0xFF7C3AED),
    textPrimary: Color(0xFF1E1B4B),
    textSecondary: Color(0xFF4C1D95),
    border: Color(0xFFE9D5FF),
  ),
  _WritingThemePalette(
    name: 'Midnight Minimal',
    bg: Color(0xFF0F172A),
    cardBg: Color(0xFF1E293B),
    accent: Color(0xFF38BDF8),
    textPrimary: Color(0xFFF8FAFC),
    textSecondary: Color(0xFF94A3B8),
    border: Color(0xFF334155),
  ),
];

/// ✍️ Step 21: Minimal AI English Writing & Feedback Pad
/// Encourages learners to write in their own words (mistakes welcome),
/// explains AI weak-point & syllabus personalization, and supports instant Skip.
class PocketDay21WritingFeedbackModal extends StatefulWidget {
  final int day;
  final Future<void> Function() onStepCompleted;

  const PocketDay21WritingFeedbackModal({
    super.key,
    required this.day,
    required this.onStepCompleted,
  });

  static Future<void> show(
    BuildContext context, {
    required int day,
    required Future<void> Function() onStepCompleted,
  }) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => PocketDay21WritingFeedbackModal(
        day: day,
        onStepCompleted: onStepCompleted,
      ),
    );
  }

  @override
  State<PocketDay21WritingFeedbackModal> createState() =>
      _PocketDay21WritingFeedbackModalState();
}

class _PocketDay21WritingFeedbackModalState
    extends State<PocketDay21WritingFeedbackModal> {
  final TextEditingController _controller = TextEditingController();
  int _paletteIndex = 0;
  bool _isSubmitting = false;

  _WritingThemePalette get _theme => _kWritingPalettes[_paletteIndex];

  int get _wordCount {
    final trimmed = _controller.text.trim();
    if (trimmed.isEmpty) return 0;
    return trimmed.split(RegExp(r'\s+')).length;
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _cycleTheme() {
    HapticFeedback.selectionClick();
    setState(() {
      _paletteIndex = (_paletteIndex + 1) % _kWritingPalettes.length;
    });
  }

  Future<void> _handleSkip() async {
    if (_isSubmitting) return;
    HapticFeedback.lightImpact();
    setState(() => _isSubmitting = true);
    await widget.onStepCompleted();
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _handleSubmit() async {
    final text = _controller.text.trim();
    if (text.isEmpty) {
      HapticFeedback.lightImpact();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Write a few words in English — or tap Skip at the top anytime.',
            style: GoogleFonts.inter(fontWeight: FontWeight.w500),
          ),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    if (_isSubmitting) return;
    setState(() => _isSubmitting = true);
    HapticFeedback.mediumImpact();

    await PocketFeedbackService.instance.submitFeedback(
      text: text,
      suggestedStep: 'Day ${widget.day} • Step 21 Writing',
      dayNumber: widget.day,
      type: 'english_writing',
      language: 'en',
    );

    await widget.onStepCompleted();

    if (mounted) {
      Navigator.of(context).pop();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '✨ AI analyzed your writing! Your weak points & score will personalize your next syllabus.',
            style: GoogleFonts.inter(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),
          backgroundColor: const Color(0xFF059669),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).viewInsets.bottom;
    final t = _theme;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOut,
      padding: EdgeInsets.fromLTRB(20, 14, 20, 20 + bottomInset),
      decoration: BoxDecoration(
        color: t.bg,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(26)),
        border: Border.all(color: t.border, width: 1),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Drag handle
            Center(
              child: Container(
                width: 40,
                height: 4,
                margin: const EdgeInsets.only(bottom: 14),
                decoration: BoxDecoration(
                  color: t.textSecondary.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),

            // Top Bar: Step Pill + Theme Tap + Skip
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: t.accent.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    'Day ${widget.day} • Step 21',
                    style: GoogleFonts.outfit(
                      color: t.accent,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: _cycleTheme,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
                    decoration: BoxDecoration(
                      color: t.cardBg,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: t.border),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: t.accent,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          t.name,
                          style: GoogleFonts.inter(
                            color: t.textSecondary,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                TextButton(
                  onPressed: _isSubmitting ? null : _handleSkip,
                  style: TextButton.styleFrom(
                    foregroundColor: t.textSecondary,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                      side: BorderSide(color: t.border),
                    ),
                  ),
                  child: Text(
                    'Skip',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.w700,
                      fontSize: 12.5,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Motivational Title
            Text(
              'Write & Grow Your English ✍️',
              style: GoogleFonts.outfit(
                color: t.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.w800,
              ),
            ),
            const SizedBox(height: 8),

            // Minimal Motivational + AI Syllabus Brief
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: t.cardBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: t.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Try writing in English in your own words — mistakes are completely okay! Typing and writing every day is how real English fluency grows.',
                    style: GoogleFonts.inter(
                      color: t.textPrimary,
                      fontSize: 13,
                      height: 1.45,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.auto_awesome_rounded,
                          size: 16, color: t.accent),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Our AI analyzes your writing and score right away to spot your weak points and customize your future syllabus.',
                          style: GoogleFonts.inter(
                            color: t.textSecondary,
                            fontSize: 12,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 14),

            // Feedback Label + Word Counter
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Feedback & Practice Writing',
                  style: GoogleFonts.outfit(
                    color: t.textPrimary,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '$_wordCount words',
                  style: GoogleFonts.inter(
                    color: t.textSecondary,
                    fontSize: 11.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Writing Pad
            TextField(
              controller: _controller,
              maxLines: 5,
              minLines: 4,
              onChanged: (_) => setState(() {}),
              style: GoogleFonts.inter(
                color: t.textPrimary,
                fontSize: 14,
                height: 1.5,
              ),
              decoration: InputDecoration(
                hintText:
                    'Write your feedback or a few sentences in English about today\'s lesson... (mistakes are welcome!)',
                hintStyle: GoogleFonts.inter(
                  color: t.textSecondary.withValues(alpha: 0.65),
                  fontSize: 13,
                ),
                filled: true,
                fillColor: t.cardBg,
                contentPadding: const EdgeInsets.all(14),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: t.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: t.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: t.accent, width: 1.5),
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Submit Button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _isSubmitting ? null : _handleSubmit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: t.accent,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                child: _isSubmitting
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : Text(
                        'Submit & Complete Day ${widget.day}',
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w700,
                          fontSize: 15,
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
