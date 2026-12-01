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
      'How is your family doing today? Write 4 warm lines about someone you love.',
      'What made you smile recently? Write 4 simple lines about that moment.',
      'No stress, no tension — you are doing great! Write 4 lines about your day.',
      'Who is your favorite person to talk to? Write 4 lines about them.',
      'What is your favorite food at home? Write 4 lines about why you like it.',
      'Write 4 lines about a good friend who always supports you.',
      'What is one small thing you are grateful for today? Write 4 lines.',
      'How do you relax after a busy day? Write 4 simple lines.',
      'What is one dream you want to achieve this year? Write 4 lines about it.',
      'Write 4 lines about your morning routine today.',
      'What kind of music or song makes you feel happy? Write 4 lines.',
      'Tell us about a happy childhood memory in 4 simple lines.',
      'Who taught you something important in life? Write 4 lines about them.',
      'What is your favorite place in your hometown? Write 4 lines about it.',
      'Write 4 lines about a recent weekend you enjoyed.',
      'What makes your mother or father special to you? Write 4 lines.',
      'If you had one free day with no worries, what would you do? Write 4 lines.',
      'Write 4 lines about a skill you are proud of learning.',
      'What is one nice thing someone did for you recently? Write 4 lines.',
      'Do you like mornings or nights more? Write 4 lines explaining why.',
      'Write 4 lines about your favorite festival or celebration with family.',
      'What is one habit that keeps you positive? Write 4 lines.',
      'Write 4 lines about a movie or story you really enjoyed.',
      'Who makes you laugh the most? Write 4 lines about them.',
      'What is your favorite drink — tea, coffee, or juice? Write 4 lines.',
      'Write 4 lines about how you feel after 25+ days of learning.',
      'What is one place you would love to visit with your family? Write 4 lines.',
      'Write 4 lines about a goal you are working on step by step.',
      'You finished 30 days! Write 4 proud lines about your progress so far.',
      'What is your favorite weather (rainy, sunny, cool)? Write 4 lines.',
      'Write 4 lines about a meal you shared with friends or family.',
      'What helps you stay calm when you feel tired? Write 4 lines.',
      'Write 4 lines about your favorite hobby or free-time activity.',
      'Who is someone you want to say "Thank you" to today? Write 4 lines.',
      'Write 4 lines about a funny moment you remember.',
      'What is your favorite subject or topic to learn? Write 4 lines.',
      'Write 4 lines about your evening walk or favorite outdoor spot.',
      'What is one kind thing you did for someone else? Write 4 lines.',
      'Write 4 lines about a book, video, or lesson that inspired you.',
      'What does a perfect Sunday look like for you? Write 4 lines.',
      'Write 4 lines about your favorite color and why you like it.',
      'How do you celebrate small wins in your life? Write 4 lines.',
      'Write 4 lines about a neighbor, teacher, or colleague you respect.',
      'Halfway to 90 days! Write 4 encouraging lines to yourself.',
      'What is something new you noticed today? Write 4 lines.',
      'Write 4 lines about your favorite snack or dessert.',
      'Who encourages you whenever you feel low? Write 4 lines about them.',
      'Write 4 lines about a trip or journey you remember fondly.',
      'What is one English word or phrase you enjoyed learning? Write 4 lines.',
      'Write 4 lines about how your family celebrates birthdays.',
      'What makes your home feel warm and comfortable? Write 4 lines.',
      'Write 4 lines about a game or sport you like to play or watch.',
      'What is one thing you want to tell your future self? Write 4 lines.',
      'Write 4 lines about a peaceful morning or sunset you saw.',
      'What is a simple joy that never fails to cheer you up? Write 4 lines.',
      'Write 4 lines about someone in your family who works very hard.',
      'What is your favorite season of the year? Write 4 lines.',
      'Write 4 lines about a time you helped a friend or family member.',
      '60 days strong! Write 4 lines about how your confidence has grown.',
      'What is one thing you love about your culture or traditions? Write 4 lines.',
      'Write 4 lines about your favorite animal or pet.',
      'How do you spend time with your loved ones on holidays? Write 4 lines.',
      'Write 4 lines about a teacher who made a difference in your life.',
      'What is one worry you can let go of today? Write 4 calming lines.',
      'Write 4 lines about a dish you know how to cook or want to learn.',
      'Who is the kindest person you know? Write 4 lines about them.',
      'Write 4 lines about something that made you proud this month.',
      'What do you enjoy most about learning with Poket Mates? Write 4 lines.',
      'Write 4 lines about a dream job or project you are excited about.',
      'What is your favorite time of day to study? Write 4 lines.',
      'Write 4 lines about a gift you received and still remember.',
      'How do you cheer up a friend who is sad? Write 4 lines.',
      'Write 4 lines about a quiet place where you feel at peace.',
      '75 days! Write 4 lines celebrating how far you have come.',
      'What is one thing you learned from a mistake? Write 4 lines.',
      'Write 4 lines about a festival dish your family loves.',
      'Who would you like to travel with and where? Write 4 lines.',
      'Write 4 lines about a small goal for tomorrow.',
      'What makes you feel most energetic and happy? Write 4 lines.',
      'Write 4 lines about a memory with your siblings or cousins.',
      'What is one good habit you built during this challenge? Write 4 lines.',
      'Write 4 lines about your favorite photo or memory.',
      'If you could learn any extra skill next, what would it be? Write 4 lines.',
      'Write 4 lines thanking yourself for never giving up.',
      'What is one happy plan you have for next week? Write 4 lines.',
      'Write 4 lines about a person you want to make proud.',
      'Almost at Day 90! Write 4 lines about what English means to you now.',
      'One step before graduation! Write 4 lines about your favorite day so far.',
      'Day 90 Graduation! Write 4 proud lines about your 90-day journey.',
    ];
    final idx = (widget.day - 1).clamp(0, prompts.length - 1);
    return prompts[idx];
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
      'Prompt: $_writingPrompt',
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
