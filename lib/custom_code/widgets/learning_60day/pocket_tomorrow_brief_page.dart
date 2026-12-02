import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_feedback_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_kids_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_president_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_retention_localization.dart';

/// 🎬 Next Episode: Tomorrow's Learning Brief + President Red Feedback Box
/// Shown when Step 20 completes so users leave Day N curious for Day N+1.
class PocketTomorrowBriefPage extends StatefulWidget {
  final int completedDay;
  final String? userId;

  const PocketTomorrowBriefPage({
    super.key,
    required this.completedDay,
    this.userId,
  });

  static Future<bool?> show(
    BuildContext context, {
    required int completedDay,
    String? userId,
  }) {
    return Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => PocketTomorrowBriefPage(
          completedDay: completedDay,
          userId: userId,
        ),
      ),
    );
  }

  @override
  State<PocketTomorrowBriefPage> createState() =>
      _PocketTomorrowBriefPageState();
}

class _PocketTomorrowBriefPageState extends State<PocketTomorrowBriefPage> {
  final TextEditingController _feedbackCtrl = TextEditingController();
  bool _showFeedbackBox = false;
  bool _feedbackSent = false;
  bool _isSending = false;
  String _goalType = 'job';

  @override
  void initState() {
    super.initState();
    _initGoalAndNotify();
  }

  Future<void> _initGoalAndNotify() async {
    final prefs = await SharedPreferences.getInstance();
    final savedGoal = (prefs.getString('pm_learning_goal') ?? '').toLowerCase();
    String resolved = 'job';
    if (PocketKidsService.isKidAccount || savedGoal.contains('exam') || savedGoal.contains('school')) {
      resolved = 'exam';
    } else if (savedGoal.contains('spoken') || savedGoal.contains('daily')) {
      resolved = 'spoken';
    }
    if (mounted) setState(() => _goalType = resolved);

    final uid = widget.userId ?? SupaFlow.client.auth.currentUser?.id ?? '';
    await PocketPresidentService.sendDailyFeedbackAndBriefHook(
      userId: uid,
      completedDay: widget.completedDay,
      goalType: resolved,
    );
  }

  Future<void> _submitFeedback() async {
    final txt = _feedbackCtrl.text.trim();
    if (txt.isEmpty || _isSending) return;
    HapticFeedback.mediumImpact();
    setState(() => _isSending = true);

    try {
      await PocketFeedbackService.instance.submitFeedback(
        text: '[Day ${widget.completedDay} Brief] $txt',
        suggestedStep: 'Day ${widget.completedDay} Brief Box',
        dayNumber: widget.completedDay,
        rating: 5,
        type: 'day_completion',
        language: PocketRetentionLocalization.activeLangCode,
      );
      final uid = widget.userId ?? SupaFlow.client.auth.currentUser?.id;
      if (uid != null && uid.isNotEmpty) {
        await PocketPresidentService.sendUserMessageToPresident(
          userId: uid,
          messageText: 'Day ${widget.completedDay} Feedback: $txt',
        );
      }
    } catch (_) {}

    if (!mounted) return;
    setState(() {
      _isSending = false;
      _feedbackSent = true;
      _showFeedbackBox = false;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF10B981),
        content: Text(PocketRetentionLocalization.t('feedback_sent_toast')),
      ),
    );
  }

  @override
  void dispose() {
    _feedbackCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isGraduated = widget.completedDay >= 90;
    final nextDay = (widget.completedDay + 1).clamp(1, 90);
    final hookKey = _goalType == 'exam'
        ? 'tomorrow_exam_hook'
        : _goalType == 'spoken'
            ? 'tomorrow_spoken_hook'
            : 'tomorrow_job_hook';

    final previewItems = isGraduated
        ? const [
            ('🏆', '90-Day Master Certificate Unlocked'),
            ('🏛️', 'Official Poket World President Honor'),
            ('💼', 'Full Job & Spoken Fluency Portfolio'),
            ('🌍', 'Ready for German / Next Level Track'),
          ]
        : _goalType == 'exam'
        ? const [
            ('🔤', 'Concept & Grammar Secrets'),
            ('✉️', 'High-Scoring Letter & Notice'),
            ('🎙️', '20-Turn Spoken & Mini Speech'),
            ('🧩', 'Exam Pattern Mastery'),
          ]
        : const [
            ('💼', 'HR Interview Q&A Builder'),
            ('📧', 'Professional Email & WhatsApp Lab'),
            ('🛠️', 'Common Mistakes Fixer'),
            ('🎙️', 'Office & Client Voice Roleplay'),
          ];

    return Scaffold(
      backgroundColor: const Color(0xFF090D16),
      bottomNavigationBar: const SafeArea(
        top: false,
        child: PocketBannerAdWidget(margin: EdgeInsets.symmetric(vertical: 4)),
      ),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: Colors.white70),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          isGraduated
              ? '🏆 Day 90 Graduation!'
              : 'Next Episode • Day $nextDay',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // Episode Cliffhanger Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E1B4B), Color(0xFF0F172A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: const Color(0xFFFFD700).withValues(alpha: 0.6)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Text('🎬', style: TextStyle(fontSize: 24)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          isGraduated
                              ? '🏆 90-Day English Mastery Complete!'
                              : 'Next Episode: Day $nextDay',
                          style: GoogleFonts.outfit(
                            color: const Color(0xFFFFD700),
                            fontSize: 17,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isGraduated
                        ? 'You completed all 90 Days! Claim your Master Certificate in the Hub or start German 90-Day Track next.'
                        : PocketRetentionLocalization.t('tomorrow_brief_subtitle'),
                    style: GoogleFonts.inter(
                      color: Colors.white70,
                      fontSize: 12.5,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    PocketRetentionLocalization.t(hookKey),
                    style: GoogleFonts.inter(
                      color: Colors.white,
                      fontSize: 13.5,
                      height: 1.45,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 14),
                  for (final (emoji, label) in previewItems)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Row(
                        children: [
                          Text(emoji, style: const TextStyle(fontSize: 16)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              label,
                              style: GoogleFonts.outfit(
                                color: const Color(0xFF7DD3FC),
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (!isGraduated) ...[
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFD700).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color:
                              const Color(0xFFFFD700).withValues(alpha: 0.45),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Text('🔐', style: TextStyle(fontSize: 18)),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'നാളത്തെ Secret Code നിങ്ങൾ Day $nextDay-ൽ എത്തുമ്പോൾ അൺലോക്ക് ആകും!',
                              style: GoogleFonts.notoSansMalayalam(
                                color: const Color(0xFFFDE68A),
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                                height: 1.4,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 16),

            // President Daily Feedback Card + Red Feedback Button
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFF131D2D),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                    color: const Color(0xFFEF4444).withValues(alpha: 0.55)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    PocketRetentionLocalization.t(
                      'feedback_ask_title',
                      params: {'day': '${widget.completedDay}'},
                    ),
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 14.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 12),
                  if (!_feedbackSent)
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFEF4444),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () =>
                          setState(() => _showFeedbackBox = !_showFeedbackBox),
                      icon: const Icon(Icons.feedback_rounded,
                          color: Colors.white, size: 18),
                      label: Text(
                        PocketRetentionLocalization.t('feedback_red_btn'),
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 14,
                        ),
                      ),
                    )
                  else
                    Text(
                      PocketRetentionLocalization.t('feedback_sent_toast'),
                      style: GoogleFonts.outfit(
                        color: const Color(0xFF10B981),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  if (_showFeedbackBox && !_feedbackSent) ...[
                    const SizedBox(height: 12),
                    TextField(
                      controller: _feedbackCtrl,
                      maxLines: 3,
                      style:
                          GoogleFonts.inter(color: Colors.white, fontSize: 13),
                      decoration: InputDecoration(
                        hintText:
                            PocketRetentionLocalization.t('feedback_box_hint'),
                        hintStyle: GoogleFonts.inter(
                            color: Colors.white38, fontSize: 12.5),
                        filled: true,
                        fillColor: const Color(0xFF0F172A),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              const BorderSide(color: Color(0xFF334155)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF10B981),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: _isSending ? null : _submitFeedback,
                      child: Text(
                        PocketRetentionLocalization.t('feedback_send_btn'),
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(height: 14),
            const PocketTrueNativeAdWidget(
              placement: PocketAdPlacement.review,
              margin: EdgeInsets.symmetric(vertical: 4),
            ),
            const SizedBox(height: 14),

            SizedBox(
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFFC00),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: () => Navigator.pop(context, true),
                child: Text(
                  isGraduated
                      ? '🏆 Claim Master Certificate ➔'
                      : PocketRetentionLocalization.t(
                          'proceed_next_btn',
                          params: {'nextDay': '$nextDay'},
                        ),
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF090D16),
                    fontWeight: FontWeight.w900,
                    fontSize: 14.5,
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
