import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/widgets/subscription_page.dart';
import 'pocket_admob_service.dart';
import 'pocket_feedback_service.dart';
import 'pocket_retention_localization.dart';

/// Reusable top-right Skip button + 1-Tap Reason + Optional Feedback Box.
/// Awards 0 points, logs silent analytics, and shows an ad for free users.
class PocketStepSkipHelper {
  static Widget buildSkipAppBarAction({
    required BuildContext context,
    required int day,
    required int stepIndex,
    required String stepName,
    String? userId,
    required VoidCallback onSkipped,
  }) {
    return TextButton(
      onPressed: () => showSkipDialog(
        context: context,
        day: day,
        stepIndex: stepIndex,
        stepName: stepName,
        userId: userId,
        onSkipped: onSkipped,
      ),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      child: Text(
        'Skip',
        style: GoogleFonts.outfit(
          color: Colors.white70,
          fontSize: 12.5,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  static Future<void> showSkipDialog({
    required BuildContext context,
    required int day,
    required int stepIndex,
    required String stepName,
    String? userId,
    required VoidCallback onSkipped,
  }) async {
    HapticFeedback.lightImpact();
    final isVip = await PocketAdMobService.instance.isUserVip();
    if (!context.mounted) return;
    String selectedReason = 'boring';
    final feedbackCtrl = TextEditingController();

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setModalState) {
          final reasons = [
            ('boring', PocketRetentionLocalization.t('skip_reason_boring')),
            ('time', PocketRetentionLocalization.t('skip_reason_time')),
            ('hard', PocketRetentionLocalization.t('skip_reason_hard')),
            ('know', PocketRetentionLocalization.t('skip_reason_know')),
          ];
          return Dialog(
            backgroundColor: Colors.transparent,
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF334155), width: 1.4),
              ),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      PocketRetentionLocalization.t('skip_title'),
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 17,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      PocketRetentionLocalization.t('skip_subtitle'),
                      style: GoogleFonts.inter(
                        color: Colors.white60,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 12),
                    for (final (key, label) in reasons) ...[
                      InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () => setModalState(() => selectedReason = key),
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            color: selectedReason == key
                                ? const Color(0xFF1E293B)
                                : const Color(0xFF131D2D),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: selectedReason == key
                                  ? const Color(0xFF38BDF8)
                                  : const Color(0xFF334155),
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  label,
                                  style: GoogleFonts.inter(
                                    color: Colors.white,
                                    fontSize: 13,
                                    fontWeight: selectedReason == key
                                        ? FontWeight.w600
                                        : FontWeight.w400,
                                  ),
                                ),
                              ),
                              if (selectedReason == key)
                                const Icon(Icons.check_circle_rounded,
                                    color: Color(0xFF38BDF8), size: 18),
                            ],
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 6),
                    TextField(
                      controller: feedbackCtrl,
                      maxLines: 2,
                      style:
                          GoogleFonts.inter(color: Colors.white, fontSize: 12.5),
                      decoration: InputDecoration(
                        hintText:
                            PocketRetentionLocalization.t('skip_feedback_hint'),
                        hintStyle: GoogleFonts.inter(
                            color: Colors.white38, fontSize: 12),
                        filled: true,
                        fillColor: const Color(0xFF131D2D),
                        contentPadding: const EdgeInsets.all(10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              const BorderSide(color: Color(0xFF334155)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide:
                              const BorderSide(color: Color(0xFF334155)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    if (!isVip) ...[
                      InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () {
                          Navigator.pop(ctx, false);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const SubscriptionPage(),
                            ),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 10),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF2B2110), Color(0xFF1E1B16)],
                            ),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(0xFFFBBF24)
                                  .withValues(alpha: 0.6),
                            ),
                          ),
                          child: Row(
                            children: [
                              const Icon(Icons.workspace_premium_rounded,
                                  color: Color(0xFFFBBF24), size: 20),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Skip Ads & Go VIP',
                                      style: GoogleFonts.outfit(
                                        color: const Color(0xFFFDE68A),
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    Text(
                                      'Unlock ad-free learning & all days',
                                      style: GoogleFonts.inter(
                                        color: Colors.white70,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFBBF24),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  'PRO',
                                  style: GoogleFonts.outfit(
                                    color: Colors.black,
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                    ],
                    Row(
                      children: [
                        Expanded(
                          child: TextButton(
                            onPressed: () => Navigator.pop(ctx, false),
                            child: Text(
                              PocketRetentionLocalization.t('cancel_btn'),
                              style: GoogleFonts.outfit(
                                color: Colors.white70,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFEF4444),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                            onPressed: () => Navigator.pop(ctx, true),
                            child: Text(
                              PocketRetentionLocalization.t('skip_confirm_btn'),
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 12.5,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );

    if (confirmed != true || !context.mounted) return;

    final uid = userId ?? SupaFlow.client.auth.currentUser?.id;
    final prefs = await SharedPreferences.getInstance();
    if (uid != null && uid.isNotEmpty) {
      await prefs.setBool('pocket_day_${uid}_${day}_step_${stepIndex}_done', true);
    }
    await prefs.setBool('pocket_day_guest_${day}_step_${stepIndex}_done', true);
    await prefs.setBool('pm_day_had_skip_$day', true);

    // Silent analytics log (best effort)
    final extraNote = feedbackCtrl.text.trim();
    try {
      await PocketFeedbackService.instance.submitFeedback(
        text:
            'Day $day Step $stepIndex ($stepName) skipped | reason=$selectedReason${extraNote.isNotEmpty ? ' | note=$extraNote' : ''}',
        suggestedStep: stepName,
        dayNumber: day,
        rating: selectedReason == 'know' ? 4 : 2,
        type: 'step_skip',
        language: PocketRetentionLocalization.activeLangCode,
      );
    } catch (_) {}

    // Show Interstitial Ad on skip for free users (VIP users skip ad-free)
    if (context.mounted) {
      try {
        await PocketAdMobService.instance.showInterstitialAd(
          context: context,
          placement: PocketAdPlacement.learningStep,
        );
      } catch (_) {}
    }

    onSkipped();
    if (context.mounted) {
      Navigator.pop(context);
    }
  }

  /// Shows a policy-safe Happy-Moment Review & Direct Admin Feedback dialog
  /// once per device, only when the user completes a Day without skipping any step.
  static Future<void> maybeShowHappyMomentReviewDialog(
    BuildContext context, {
    required int day,
  }) async {
    if (day < 1 || !context.mounted) return;
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool('pm_day_had_skip_$day') == true) return;
    if (prefs.getBool('pm_happy_review_prompted_v1') == true) return;
    await prefs.setBool('pm_happy_review_prompted_v1', true);
    if (!context.mounted) return;

    await showDialog<void>(
      context: context,
      builder: (dialogCtx) => AlertDialog(
        backgroundColor: const Color(0xFF181C24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Color(0xFFFFD54F), width: 1.5),
        ),
        title: Text(
          'Day $day Completed! 🎉',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.w700,
          ),
        ),
        content: Text(
          'Great job finishing Day $day without skipping any step!\n\n'
          'Enjoying PoketMates? You can leave a quick rating on the Store, '
          'or share any pronunciation/feature feedback directly with our Admin.',
          style: GoogleFonts.poppins(
            color: Colors.white70,
            fontSize: 13.5,
            height: 1.45,
          ),
        ),
        actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogCtx),
            child: Text(
              'Later',
              style: GoogleFonts.poppins(color: Colors.white54),
            ),
          ),
          OutlinedButton.icon(
            onPressed: () {
              Navigator.pop(dialogCtx);
              PocketFeedbackService.showFeedbackBottomSheet(
                context,
                dayNumber: day,
              );
            },
            icon: const Icon(Icons.chat_bubble_outline, size: 16),
            label: Text(
              'Tell Admin',
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600),
            ),
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF64B5F6),
              side: const BorderSide(color: Color(0xFF64B5F6)),
            ),
          ),
          ElevatedButton.icon(
            onPressed: () async {
              Navigator.pop(dialogCtx);
              final storeUrl = Platform.isIOS
                  ? 'https://apps.apple.com/in/app/poketmates/id6757978594'
                  : 'https://play.google.com/store/apps/details?id=com.poketmates.app';
              final uri = Uri.parse(storeUrl);
              if (await canLaunchUrl(uri)) {
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              }
            },
            icon: const Icon(Icons.star_rounded, size: 18),
            label: Text(
              'Rate on Store',
              style: GoogleFonts.poppins(fontWeight: FontWeight.w700),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFFD54F),
              foregroundColor: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
