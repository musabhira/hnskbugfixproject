import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_feedback_service.dart';

/// ✍️ Step 21: Poket Mates Writing Practice & App Feedback Page
/// - Uses Poket Mates signature Dark + Cyber Yellow (#FFFC00) theme.
/// - Header shows only "Day N" + Skip button.
/// - 1) Short Writing Practice prompt (e.g., "Are you happy today? Write 4 lines about yourself")
/// - 2) 2-line App Feedback prompt
/// - Single "Send & Next" button -> saves & opens Next Episode Brief.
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
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => PocketDay21WritingFeedbackModal(
          day: day,
          onStepCompleted: onStepCompleted,
        ),
      ),
    );
  }

  @override
  State<PocketDay21WritingFeedbackModal> createState() =>
      _PocketDay21WritingFeedbackModalState();
}

class _PocketDay21WritingFeedbackModalState
    extends State<PocketDay21WritingFeedbackModal> {
  static const Color _bg = Color(0xFF0A0F14);
  static const Color _cardBg = Color(0xFF151E2E);
  static const Color _border = Color(0xFF243047);
  static const Color _yellow = Color(0xFFFFFC00);
  static const Color _textPrimary = Color(0xFFF8FAFC);
  static const Color _textSecondary = Color(0xFF94A3B8);

  final TextEditingController _writingCtrl = TextEditingController();
  final TextEditingController _feedbackCtrl = TextEditingController();
  bool _isSubmitting = false;

  String get _writingPrompt {
    const prompts = [
      'Are you happy today? Write 4 lines about yourself and how you feel.',
      'What did you do today? Write 4 simple lines about your day.',
      'What is your favorite goal right now? Write 4 lines about it.',
      'Who inspires you the most? Write 4 lines about them in English.',
      'What makes you smile? Write 4 short lines in your own words.',
    ];
    return prompts[(widget.day - 1) % prompts.length];
  }

  @override
  void dispose() {
    _writingCtrl.dispose();
    _feedbackCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleSkip() async {
    if (_isSubmitting) return;
    HapticFeedback.lightImpact();
    setState(() => _isSubmitting = true);
    await widget.onStepCompleted();
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _handleSendAndNext() async {
    final writing = _writingCtrl.text.trim();
    final appFeedback = _feedbackCtrl.text.trim();

    if (writing.isEmpty && appFeedback.isEmpty) {
      HapticFeedback.lightImpact();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Write a few lines to practice English — mistakes are okay! (Or tap Skip above)',
            style: GoogleFonts.inter(fontWeight: FontWeight.w500),
          ),
          backgroundColor: _cardBg,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    if (_isSubmitting) return;
    FocusScope.of(context).unfocus();
    setState(() => _isSubmitting = true);
    HapticFeedback.mediumImpact();

    final combinedText = [
      if (writing.isNotEmpty) 'Writing Practice: $writing',
      if (appFeedback.isNotEmpty) 'App Feedback: $appFeedback',
    ].join('\n');

    await PocketFeedbackService.instance.submitFeedback(
      text: combinedText,
      suggestedStep: 'Day ${widget.day} Writing Practice',
      dayNumber: widget.day,
      type: 'english_writing',
      language: 'en',
    );

    await widget.onStepCompleted();

    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bg,
      resizeToAvoidBottomInset: true,
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: _textPrimary,
            size: 18,
          ),
          onPressed: () => Navigator.of(context).maybePop(),
        ),
        title: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
          decoration: BoxDecoration(
            color: _yellow.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: _yellow.withValues(alpha: 0.45)),
          ),
          child: Text(
            'Day ${widget.day}',
            style: GoogleFonts.outfit(
              color: _yellow,
              fontWeight: FontWeight.w800,
              fontSize: 13,
            ),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: TextButton(
              onPressed: _isSubmitting ? null : _handleSkip,
              style: TextButton.styleFrom(
                foregroundColor: _textSecondary,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: const BorderSide(color: _border),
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
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Short Motivational Brief
              Text(
                'Writing Practice ✍️',
                style: GoogleFonts.outfit(
                  color: _textPrimary,
                  fontSize: 21,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: _cardBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: _border),
                ),
                child: Text(
                  'Writing is one of the best ways to learn English. Don\'t worry about mistakes — write freely in your own words. Every line helps you improve!',
                  style: GoogleFonts.inter(
                    color: _textSecondary,
                    fontSize: 13,
                    height: 1.48,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Question 1: Writing Practice (4 lines)
              Text(
                _writingPrompt,
                style: GoogleFonts.outfit(
                  color: _textPrimary,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  height: 1.35,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _writingCtrl,
                maxLines: 5,
                minLines: 4,
                style: GoogleFonts.inter(
                  color: _textPrimary,
                  fontSize: 14,
                  height: 1.5,
                ),
                decoration: InputDecoration(
                  hintText: 'Write 4 lines about yourself in English...',
                  hintStyle: GoogleFonts.inter(
                    color: _textSecondary.withValues(alpha: 0.65),
                    fontSize: 13,
                  ),
                  filled: true,
                  fillColor: _cardBg,
                  contentPadding: const EdgeInsets.all(14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: _border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: _border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: _yellow, width: 1.5),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Question 2: 2-line App Feedback
              Text(
                'Write 2 lines of feedback about the app:',
                style: GoogleFonts.outfit(
                  color: _textPrimary,
                  fontSize: 14,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _feedbackCtrl,
                maxLines: 3,
                minLines: 2,
                style: GoogleFonts.inter(
                  color: _textPrimary,
                  fontSize: 14,
                  height: 1.5,
                ),
                decoration: InputDecoration(
                  hintText: 'Any improvements, bugs, or what you liked...',
                  hintStyle: GoogleFonts.inter(
                    color: _textSecondary.withValues(alpha: 0.65),
                    fontSize: 13,
                  ),
                  filled: true,
                  fillColor: _cardBg,
                  contentPadding: const EdgeInsets.all(14),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: _border),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: _border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: const BorderSide(color: _yellow, width: 1.5),
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Single Send & Next Button (Poket Mates Yellow)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: _isSubmitting ? null : _handleSendAndNext,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _yellow,
                    foregroundColor: Colors.black,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  icon: _isSubmitting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.black,
                          ),
                        )
                      : const Icon(Icons.send_rounded, size: 18),
                  label: Text(
                    'Send & Next',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.w900,
                      fontSize: 15.5,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // Native Ad at the bottom
              const PocketNativeAdCard(
                placement: PocketAdPlacement.learningStep,
                margin: EdgeInsets.zero,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
