import 'dart:async';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_feedback_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_audio_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/subscription_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_syllabus_repository.dart';
import 'package:pocket_mates_app/custom_code/widgets/arabic_90day/curriculum_data/arabic_days3_to_6_english_ui_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/arabic_90day/curriculum_data/arabic_days7_to_10_english_ui_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/arabic_90day/curriculum_data/arabic_days11_to_14_english_ui_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/arabic_90day/curriculum_data/arabic_days15_to_18_english_ui_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/arabic_90day/curriculum_data/arabic_days19_to_22_english_ui_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/arabic_90day/curriculum_data/arabic_days23_to_26_english_ui_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/arabic_90day/curriculum_data/arabic_days27_to_30_english_ui_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/german_90day/curriculum_data/german_days3_to_6_english_ui_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/german_90day/curriculum_data/german_days7_to_10_english_ui_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/german_90day/curriculum_data/german_days11_to_14_english_ui_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/german_90day/curriculum_data/german_days15_to_18_english_ui_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/german_90day/curriculum_data/german_days19_to_22_english_ui_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/german_90day/curriculum_data/german_days23_to_26_english_ui_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/german_90day/curriculum_data/german_days27_to_30_english_ui_data.dart';
import 'package:record/record.dart';

/// ✍️🎙️ Step 21: Poket Mates Writing Practice -> Speak Practice (2-Phase)
/// - Uses Poket Mates signature Dark + Cyber Yellow (#FFFC00) theme.
/// - Phase 0 (Writing Practice ✍️): Daily prompt + "Next" button silently saves & advances to Speak Practice.
///   Skip on Phase 0 moves directly to Speak Practice (no ad).
/// - Phase 1 (Speak Practice 🎙️): Daily non-repeating bilingual speaking prompt + 1-min auto-stop voice recorder.
///   Uploads voice note to Supabase Storage + `app_feedback` (visible in Admin Panel -> Feedbacks).
///   Skip on Phase 1 shows an Interstitial Ad before completing Step 21.
class PocketDay21WritingFeedbackModal extends StatefulWidget {
  final int day;
  final Future<void> Function() onStepCompleted;
  final bool speakOnly;
  final bool isArabicMode;
  final bool isGermanMode;
  final bool isHindiMode;

  const PocketDay21WritingFeedbackModal({
    super.key,
    required this.day,
    required this.onStepCompleted,
    this.speakOnly = false,
    this.isArabicMode = false,
    this.isGermanMode = false,
    this.isHindiMode = false,
  });

  static Future<void> showEndOfDayBriefPreview(
    BuildContext context, {
    int day = 1,
    bool isArabicMode = false,
    bool isGermanMode = false,
    bool isHindiMode = false,
  }) {
    return _showEndOfDayBriefDialogImpl(
      context,
      day: day,
      isArabicMode: isArabicMode,
      isGermanMode: isGermanMode,
      isHindiMode: isHindiMode,
      forceShowVipCard: true,
    );
  }

  static String _resolveNextDayTopic(
    int nextDay, {
    required bool isArabicMode,
    required bool isGermanMode,
    bool isHindiMode = false,
  }) {
    if (isHindiMode) {
      if (nextDay == 2) {
        return 'Hindi Numbers (1–10), Family & Possession (मेरे पास)';
      }
      if (nextDay == 3) {
        return 'Hindi Questions (क्या / कहाँ / कौन) & Polite Directions';
      }
      return 'Hindi Day $nextDay Fluency & Speaking Track';
    }
    if (isArabicMode) {
      if (nextDay == 2) {
        return 'Arabic Numbers (1–10), Family & Everyday Objects';
      }
      final bundle = ArabicDays3To6EnglishUiData.forDay(nextDay) ??
          ArabicDays7To10EnglishUiData.forDay(nextDay) ??
          ArabicDays11To14EnglishUiData.forDay(nextDay) ??
          ArabicDays15To18EnglishUiData.forDay(nextDay) ??
          ArabicDays19To22EnglishUiData.forDay(nextDay) ??
          ArabicDays23To26EnglishUiData.forDay(nextDay) ??
          ArabicDays27To30EnglishUiData.forDay(nextDay);
      if (bundle != null) {
        return '${bundle.step1Title} • ${bundle.step3Title}';
      }
      return 'Arabic Day $nextDay Fluency & Speaking Track';
    }
    if (isGermanMode) {
      if (nextDay == 2) {
        return 'German Numbers (1–20), Pronouns & Articles (der/die/das)';
      }
      final bundle = GermanDays3To6EnglishUiData.forDay(nextDay) ??
          GermanDays7To10EnglishUiData.forDay(nextDay) ??
          GermanDays11To14EnglishUiData.forDay(nextDay) ??
          GermanDays15To18EnglishUiData.forDay(nextDay) ??
          GermanDays19To22EnglishUiData.forDay(nextDay) ??
          GermanDays23To26EnglishUiData.forDay(nextDay) ??
          GermanDays27To30EnglishUiData.forDay(nextDay);
      if (bundle != null) {
        return '${bundle.step1Title} • ${bundle.step3Title}';
      }
      return 'Deutsch Tag $nextDay Fluency & Grammar Track';
    }
    final milestones = PocketSyllabusRepository.getTrack(LearnerLevel.middle).milestones;
    if (milestones.isNotEmpty) {
      final m = milestones[(nextDay - 1) % milestones.length];
      return '${m.titleEn} • ${m.focusAreaEn}';
    }
    return 'Day $nextDay English Speaking & Fluency Practice';
  }

  static ({String price, String countryLabel, String chaiLine})
      _localizedChaiOffer() {
    final locale = WidgetsBinding.instance.platformDispatcher.locale;
    final cc = (locale.countryCode ?? '').toUpperCase();
    if (cc == 'IN' || cc.isEmpty) {
      return (
        price: '₹99/month',
        countryLabel: '🇮🇳 India Special',
        chaiLine:
            'If you loved today’s lesson, just ₹99 (the price of a cup of chai & snack ☕) helps our small team keep building all 90 days—and unlocks zero midnight wait + zero ads for you!',
      );
    }
    if (cc == 'AE') {
      return (
        price: 'AED 5/month',
        countryLabel: '🇦🇪 UAE Offer',
        chaiLine:
            'If you loved today’s lesson, just AED 5 (one karak chai ☕) supports our small team and unlocks all 90 days with zero midnight wait & zero ads!',
      );
    }
    if (cc == 'SA') {
      return (
        price: 'SAR 5/month',
        countryLabel: '🇸🇦 KSA Offer',
        chaiLine:
            'If you loved today’s lesson, just SAR 5 (one cup of chai ☕) supports our small team and unlocks all 90 days with zero midnight wait & zero ads!',
      );
    }
    return (
      price: '\$1.99/month',
      countryLabel: '🌍 Global Supporter',
      chaiLine:
          'If you loved today’s lesson, less than a cup of coffee ☕ supports our indie team and unlocks all 90 days with zero midnight wait & zero ads!',
    );
  }

  static Future<void> _showEndOfDayBriefDialogImpl(
    BuildContext context, {
    required int day,
    required bool isArabicMode,
    required bool isGermanMode,
    bool isHindiMode = false,
    bool forceShowVipCard = false,
  }) async {
    if (!context.mounted) return;
    final isVip =
        forceShowVipCard ? false : await PocketAdMobService.instance.isUserVip();
    if (!context.mounted) return;
    final nextDay = (day + 1).clamp(1, 90);
    final nextTopic = _resolveNextDayTopic(
      nextDay,
      isArabicMode: isArabicMode,
      isGermanMode: isGermanMode,
      isHindiMode: isHindiMode,
    );
    final offer = _localizedChaiOffer();

    await showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (dlgCtx) {
        String? likedChoice;
        return StatefulBuilder(
          builder: (ctx, setDlgState) {
            return Dialog(
              backgroundColor: const Color(0xFF0E1524),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
                side: BorderSide(
                  color: const Color(0xFFFFD700).withValues(alpha: 0.45),
                  width: 1.4,
                ),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(9),
                          decoration: BoxDecoration(
                            color:
                                const Color(0xFF10B981).withValues(alpha: 0.16),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Text('🎉',
                              style: TextStyle(fontSize: 22)),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Day $day Completed!',
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              Text(
                                'Real Tomorrow Study Brief',
                                style: GoogleFonts.inter(
                                  color: const Color(0xFF34D399),
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(13),
                      decoration: BoxDecoration(
                        color: const Color(0xFF151E2E),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: Colors.white.withValues(alpha: 0.1)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'TOMORROW • DAY $nextDay (12:00 AM UNLOCK)',
                            style: GoogleFonts.outfit(
                              color: const Color(0xFFFFFC00),
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.5,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            nextTopic,
                            style: GoogleFonts.inter(
                              color: Colors.white,
                              fontSize: 13.5,
                              fontWeight: FontWeight.w600,
                              height: 1.35,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Did you like today’s lesson?',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              backgroundColor: likedChoice == 'yes'
                                  ? const Color(0xFF10B981)
                                      .withValues(alpha: 0.2)
                                  : Colors.transparent,
                              side: BorderSide(
                                color: likedChoice == 'yes'
                                    ? const Color(0xFF34D399)
                                    : Colors.white24,
                              ),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                            onPressed: () {
                              HapticFeedback.selectionClick();
                              setDlgState(() => likedChoice = 'yes');
                            },
                            child: Text(
                              '😍 Loved it!',
                              style: GoogleFonts.inter(
                                  color: Colors.white, fontSize: 12),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              backgroundColor: likedChoice == 'ok'
                                  ? const Color(0xFF38BDF8)
                                      .withValues(alpha: 0.2)
                                  : Colors.transparent,
                              side: BorderSide(
                                color: likedChoice == 'ok'
                                    ? const Color(0xFF38BDF8)
                                    : Colors.white24,
                              ),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12)),
                            ),
                            onPressed: () {
                              HapticFeedback.selectionClick();
                              setDlgState(() => likedChoice = 'ok');
                            },
                            child: Text(
                              '👍 Good',
                              style: GoogleFonts.inter(
                                  color: Colors.white, fontSize: 12),
                            ),
                          ),
                        ),
                      ],
                    ),
                    if (!isVip) ...[
                      const SizedBox(height: 14),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              const Color(0xFFFFD700).withValues(alpha: 0.16),
                              const Color(0xFFF59E0B).withValues(alpha: 0.08),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color:
                                const Color(0xFFFFD700).withValues(alpha: 0.55),
                          ),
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
                                    color: const Color(0xFFFFD700),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    offer.countryLabel,
                                    style: GoogleFonts.outfit(
                                      color: Colors.black,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  offer.price,
                                  style: GoogleFonts.outfit(
                                    color: const Color(0xFFFFD700),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            Text(
                              offer.chaiLine,
                              style: GoogleFonts.inter(
                                color: Colors.white.withValues(alpha: 0.9),
                                fontSize: 12.2,
                                height: 1.45,
                              ),
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFFFFD700),
                                  foregroundColor: Colors.black,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 12),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                onPressed: () {
                                  Navigator.of(dlgCtx).pop();
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                        builder: (_) =>
                                            const SubscriptionPage()),
                                  );
                                },
                                child: Text(
                                  'Support with ${offer.price} & Unlock VIP ☕👑',
                                  style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.w900,
                                    fontSize: 12.5,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                    const SizedBox(height: 10),
                    Center(
                      child: TextButton(
                        onPressed: () => Navigator.of(dlgCtx).pop(),
                        child: Text(
                          'See You Tomorrow 🌙',
                          style: GoogleFonts.inter(
                            color: Colors.white60,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  static Future<void> show(
    BuildContext context, {
    required int day,
    required Future<void> Function() onStepCompleted,
    bool speakOnly = false,
    bool isArabicMode = false,
    bool isGermanMode = false,
    bool isHindiMode = false,
  }) {
    return Navigator.of(context).push<void>(
      MaterialPageRoute(
        builder: (_) => PocketDay21WritingFeedbackModal(
          day: day,
          onStepCompleted: onStepCompleted,
          speakOnly: speakOnly,
          isArabicMode: isArabicMode,
          isGermanMode: isGermanMode,
          isHindiMode: isHindiMode,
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
  static const Color _green = Color(0xFF10B981);
  static const Color _textPrimary = Color(0xFFF8FAFC);
  static const Color _textSecondary = Color(0xFF94A3B8);
  static const int _maxRecordSeconds = 60;

  // 0 = Writing Practice, 1 = Speak Practice
  int _phase = 0;

  final TextEditingController _writingCtrl = TextEditingController();
  final TextEditingController _feedbackCtrl = TextEditingController();
  bool _isSubmitting = false;

  // Voice recording state (Phase 1)
  final AudioRecorder _audioRecorder = AudioRecorder();
  bool _isRecording = false;
  bool _isUploadingVoice = false;
  bool _voiceSent = false;
  int _attemptCount = 0;
  int _recordSeconds = 0;
  int _lastSentDuration = 0;
  String? _motivatingReply;
  String _userName = '______';
  bool _isBgmMuted = false;
  Timer? _recordTimer;

  @override
  void initState() {
    super.initState();
    if (widget.speakOnly) {
      _phase = 1;
    }
    _isBgmMuted = PocketGameAudioService.instance.isMuted;
    _loadUserName();
  }

  Future<void> _loadUserName() async {
    final user = SupaFlow.client.auth.currentUser;
    if (user == null) return;
    try {
      final res = await SupaFlow.client
          .from('profile')
          .select('display_name, name, first_name')
          .eq('user_id', user.id)
          .maybeSingle();
      final candidate = (res?['display_name'] ??
              res?['name'] ??
              res?['first_name'] ??
              '')
          .toString()
          .trim();
      if (candidate.isNotEmpty && mounted) {
        setState(() => _userName = candidate);
        return;
      }
      final userRes = await SupaFlow.client
          .from('users')
          .select('display_name, name, username')
          .eq('id', user.id)
          .maybeSingle();
      final fallback = (userRes?['display_name'] ??
              userRes?['name'] ??
              userRes?['username'] ??
              user.email?.split('@').first ??
              '')
          .toString()
          .trim();
      if (fallback.isNotEmpty && mounted) {
        setState(() => _userName = fallback);
      }
    } catch (_) {}
  }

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
      'How was your morning today? Write 4 short lines in your own words.',
      'Write 4 lines about a place you would love to visit one day.',
      'What hobby or activity makes you feel relaxed? Write 4 lines.',
      'Write 4 lines about your dream for the next 6 months.',
      'Who inspires you the most in your life? Write 4 lines about them.',
      'What is a funny memory you still laugh about? Write 4 lines.',
      'Write 4 lines about a movie, song, or story you really enjoyed.',
      'How do you spend a peaceful Sunday? Write 4 lines.',
      'What is one new English word or phrase you liked today? Write 4 lines.',
      'Write 4 lines about someone who helped you when you needed it.',
      'What makes your hometown special to you? Write 4 lines.',
      'Write 4 lines encouraging yourself — you are almost at Day 21!',
      '21 days strong! Write 4 proud lines about how your confidence feels now.',
      'What kind of weather do you enjoy most? Write 4 lines about it.',
      'Write 4 lines about a childhood game you used to love.',
      'If you had a free afternoon today, what would you do? Write 4 lines.',
      'Write 4 lines about a skill you want to master this year.',
      'What is one nice thing someone told you recently? Write 4 lines.',
      'Write 4 lines describing your favorite evening snack and tea/coffee time.',
      'Who is a neighbor or colleague you appreciate? Write 4 lines.',
      'Write 4 lines about a festival or celebration you look forward to.',
      '30 days! Write 4 lines about what changed in your English since Day 1.',
      'What makes a good friend? Write 4 simple lines.',
      'Write 4 lines about a book, video, or podcast that taught you something.',
      'How do you stay calm on a busy day? Write 4 lines.',
      'Write 4 lines about your favorite season of the year.',
      'What is one promise you want to keep to yourself this week? Write 4 lines.',
      'Write 4 lines about a journey by bus, train, or car you enjoyed.',
      'Who in your family makes the best jokes? Write 4 lines.',
      'Write 4 lines about something new you learned this week.',
      'What is your favorite time of the week and why? Write 4 lines.',
      'Write 4 lines thanking someone in your life silently.',
      'What does success mean to you in simple words? Write 4 lines.',
      'Write 4 lines about a small win you had recently.',
      'How do you feel when you speak English now? Write 4 lines.',
      'Write 4 lines about your favorite music or singer.',
      'Halfway! Write 4 lines celebrating your 45-day consistency.',
      'What is one healthy habit you want to try? Write 4 lines.',
      'Write 4 lines about a pet or animal you like.',
      'If you could invite a friend for tea today, what would you talk about? Write 4 lines.',
      'Write 4 lines about a photo on your phone that makes you happy.',
      'What is one thing you are looking forward to next month? Write 4 lines.',
      'Write 4 lines about your favorite color and where you see it.',
      'How do you greet people warmly in English? Write 4 lines.',
      'Write 4 lines about a rainy day memory.',
      'What is one advice you would give to a Day 1 learner? Write 4 lines.',
      'Write 4 lines about a shop, café, or street you like.',
      'What helps you remember new English words? Write 4 lines.',
      'Write 4 lines about a proud moment for your family.',
      'If you could learn from anyone for one day, who would it be? Write 4 lines.',
      'Write 4 lines about what keeps you motivated every morning.',
      '60 days! Write 4 lines about your journey so far.',
      'What is a simple English sentence you now use without thinking? Write 4 lines.',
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

  /// Non-repeating daily speaking prompts (Malayalam + English) for Days 1–90.
  ({String ml, String en}) get _speakPrompt {
    if (widget.isHindiMode) {
      return (
        ml: 'നിങ്ങൾ ഒരാളെ പുതുതായി പരിചയപ്പെടുകയാണ് — നിങ്ങളുടെ പേര് (Mera naam ... hai), സ്ഥലം (Main ... se hoon), വിശേഷങ്ങൾ (Main theek hoon) എന്നൊക്കെ പറഞ്ഞ് നിങ്ങൾക്ക് അറിയാവുന്ന രീതിയിൽ ഒരു ചെറിയ Self-Introduction ഹിന്ദിയിൽ പറയൂ! മിസ്റ്റേക്ക് വന്നാൽ ഒരു കുഴപ്പവുമില്ല.',
        en: 'Imagine you are meeting someone new. Introduce yourself in Hindi — say your name (Namaste, mera naam ... hai), where you are from (Main ... se hoon), and how you are (Main theek hoon)!'
      );
    }
    if (widget.isGermanMode) {
      return (
        ml: 'നിങ്ങൾ ഒരാളെ പുതുതായി പരിചയപ്പെടുകയാണ് — നിങ്ങളുടെ പേര് (Ich heiße...), സ്ഥലം (Ich komme aus...), വിശേഷങ്ങൾ (Mir geht es gut) എന്നൊക്കെ പറഞ്ഞ് നിങ്ങൾക്ക് അറിയാവുന്ന രീതിയിൽ ഒരു ചെറിയ Self-Introduction ജർമ്മനിൽ പറയൂ! മിസ്റ്റേക്ക് വന്നാൽ ഒരു കുഴപ്പവുമില്ല.',
        en: 'Imagine you are meeting someone new. Introduce yourself in German — say your name (Ich heiße...), where you are from (Ich komme aus...), and how you are (Mir geht es gut)!'
      );
    }
    if (widget.isArabicMode) {
      return (
        ml: 'നിങ്ങൾ ഒരാളെ പുതുതായി പരിചയപ്പെടുകയാണ് — നിങ്ങളുടെ പേര് (اِسْمِي...), സ്ഥലം (أَنَا مِنْ...), വിശേഷങ്ങൾ (أَنَا بِخَيْر) എന്നൊക്കെ പറഞ്ഞ് നിങ്ങൾക്ക് അറിയാവുന്ന രീതിയിൽ ഒരു ചെറിയ Self-Introduction അറബിയിൽ പറയൂ! മിസ്റ്റേക്ക് വന്നാൽ ഒരു കുഴപ്പവുമില്ല.',
        en: 'Imagine you are meeting someone new. Introduce yourself in Arabic — say your name (Ismi...), where you are from (Ana min...), and how you are (Ana bikhair)!'
      );
    }
    const prompts = [
      (
        ml: 'നിങ്ങൾ ഒരാളെ പുതുതായി പരിചയപ്പെടുകയാണ് — നിങ്ങളുടെ പേര്, സ്ഥലം, എന്താണ് ചെയ്യുന്നത് എന്നൊക്കെ പറഞ്ഞ് നിങ്ങൾക്ക് അറിയാവുന്ന രീതിയിൽ ഒരു ചെറിയ Self-Introduction ഇംഗ്ലീഷിൽ പറയൂ! മിസ്റ്റേക്ക് വന്നാൽ ഒരു കുഴപ്പവുമില്ല.',
        en: 'Imagine you are meeting someone new. Tell them your name, where you are from, and what you do — speak freely in your own words!'
      ),
      (
        ml: 'കുറെ കാലങ്ങൾക്ക് ശേഷം നിങ്ങൾ ഒരു പഴയ സുഹൃത്തിനെ കാണുകയാണ് — ആ സുഹൃത്തിനോട് എന്തായിരിക്കും പറയുക? ഇംഗ്ലീഷിൽ സംസാരിച്ച് ഒരു വോയിസ് ഇടുക!',
        en: 'You are meeting an old friend after a long time — what would you say to them? Speak in English and send a voice note!'
      ),
      (
        ml: 'ഒരു ഹോട്ടലിലോ കഫേയിലോ ചെന്നാൽ നിങ്ങളുടെ ഇഷ്ടമുള്ള ഭക്ഷണം എങ്ങനെ ഓർഡർ ചെയ്യും? ഇംഗ്ലീഷിൽ പറയൂ!',
        en: 'Imagine you are at a café or restaurant. How would you order your favorite food politely in English?'
      ),
      (
        ml: 'ഇന്ന് രാവിലെ എഴുന്നേറ്റത് മുതൽ ഇതുവരെ ചെയ്ത കാര്യങ്ങൾ ചെറിയ വാചകങ്ങളിൽ ഇംഗ്ലീഷിൽ പറയൂ.',
        en: 'Talk about your day from the moment you woke up until now using simple English sentences.'
      ),
      (
        ml: 'നിങ്ങളുടെ കുടുംബത്തിലെ ഏറ്റവും ഇഷ്ടപ്പെട്ട ഒരാളെ കുറിച്ച് 30 സെക്കൻഡ് ഇംഗ്ലീഷിൽ സംസാരിക്കൂ.',
        en: 'Speak for 30 seconds in English about one person in your family whom you love the most.'
      ),
      (
        ml: 'ഒരു കടയിൽ ചെന്ന് ഒരു ഷർട്ട് അല്ലെങ്കിൽ ചെരുപ്പ് വാങ്ങുമ്പോൾ കടക്കാരനോട് എന്ത് ചോദിക്കും?',
        en: 'You are in a shop buying a shirt or shoes — how would you ask the shopkeeper about size and price?'
      ),
      (
        ml: 'നിങ്ങളുടെ ഏറ്റവും നല്ല സുഹൃത്തിനെ കുറിച്ച് ഇംഗ്ലീഷിൽ പറയൂ — നിങ്ങൾ ഒരുമിച്ച് എന്ത് ചെയ്യാറുണ്ട്?',
        en: 'Describe your best friend in English — what do you both usually do together?'
      ),
      (
        ml: 'വഴിയിൽ വെച്ച് ഒരു പുതിയ ആൾ വഴി ചോദിച്ചാൽ നിങ്ങൾ എങ്ങനെ സഹായിക്കും? ഇംഗ്ലീഷിൽ പറയൂ.',
        en: 'Someone asks you for directions to the nearest bus stand or hospital. Guide them in English!'
      ),
      (
        ml: 'നിങ്ങൾക്ക് ഏറ്റവും ഇഷ്ടപ്പെട്ട ഒരു സിനിമ അല്ലെങ്കിൽ പാട്ട് ഏതാണ്? അതിനെ കുറിച്ച് ഇംഗ്ലീഷിൽ പറയൂ.',
        en: 'Talk about your favorite movie or song in English and why you like it.'
      ),
      (
        ml: 'ഫോണിലൂടെ ഒരു സുഹൃത്തിനെ ചായ കുടിക്കാനോ സിനിമയ്ക്കോ ക്ഷണിക്കുന്നത് എങ്ങനെയായിരിക്കും?',
        en: 'Call your friend on the phone and invite them for tea or a movie in friendly English!'
      ),
      (
        ml: 'നിങ്ങളുടെ നാടിനെ കുറിച്ചോ നഗരത്തെ കുറിച്ചോ മറ്റൊരാൾക്ക് ഇംഗ്ലീഷിൽ പരിചയപ്പെടുത്തി കൊടുക്കൂ.',
        en: 'Describe your hometown or city to a visitor in simple English.'
      ),
      (
        ml: 'നിങ്ങളുടെ സ്വപ്ന ജോലി അല്ലെങ്കിൽ ഭാവിയിലെ ലക്ഷ്യം എന്താണ്? ഇംഗ്ലീഷിൽ സംസാരിക്കൂ.',
        en: 'What is your dream job or goal for the future? Share it in English!'
      ),
      (
        ml: 'ചെറിയ തലവേദനയോ പനിയോ വന്നാൽ ഡോക്ടറോട് നിങ്ങളുടെ ബുദ്ധിമുട്ട് ഇംഗ്ലീഷിൽ എങ്ങനെ പറയും?',
        en: 'You have a mild fever or headache — explain how you feel to a doctor in English.'
      ),
      (
        ml: 'ഒരു ദിവസം നിങ്ങൾക്ക് ഫ്രീ ടൈം കിട്ടിയാൽ എങ്ങനെ ചെലവഴിക്കാൻ ആഗ്രഹിക്കുന്നു?',
        en: 'If you get a completely free Sunday, how would you spend it? Speak in English.'
      ),
      (
        ml: 'നിങ്ങളുടെ കുട്ടിക്കാലത്തെ ഏറ്റവും സന്തോഷമുള്ള ഒരു ഓർമ്മ ഇംഗ്ലീഷിൽ പങ്കുവെക്കൂ.',
        en: 'Share one happy childhood memory in English — speak naturally without worrying about grammar!'
      ),
      (
        ml: 'ഓഫീസിലോ ക്ലാസ്സിലോ 10 മിനിറ്റ് വൈകി എത്തിയാൽ സോറി പറഞ്ഞ് എങ്ങനെ സംസാരിക്കും?',
        en: 'You arrived 10 minutes late to office or class — apologize politely and explain in English.'
      ),
      (
        ml: 'നിങ്ങൾക്ക് ഏറ്റവും ഇഷ്ടപ്പെട്ട ഭക്ഷണം വീട്ടിൽ എങ്ങനെയാണ് ഉണ്ടാക്കുന്നത്? ലളിതമായി ഇംഗ്ലീഷിൽ പറയൂ.',
        en: 'Talk about your favorite homemade dish and how it tastes in simple English.'
      ),
      (
        ml: 'ഒരു സുഹൃത്ത് സങ്കടപ്പെട്ടിരിക്കുമ്പോൾ അവരെ സമാധാനിപ്പിക്കാൻ ഇംഗ്ലീഷിൽ എന്ത് പറയും?',
        en: 'Your friend is feeling sad today — cheer them up with kind words in English.'
      ),
      (
        ml: 'നിങ്ങൾ യാത്ര ചെയ്യാൻ ആഗ്രഹിക്കുന്ന ഒരു സ്ഥലവും അവിടെ പോയി ചെയ്യാൻ ആഗ്രഹിക്കുന്ന കാര്യങ്ങളും പറയൂ.',
        en: 'Talk about a dream place you want to travel to and what you want to see there.'
      ),
      (
        ml: 'ഇതുവരെയുള്ള 20 ദിവസത്തെ പഠനത്തിൽ നിങ്ങൾക്ക് ഏറ്റവും ഉപകാരപ്പെട്ട കാര്യം എന്താണ്?',
        en: 'Share what helped you the most in your learning journey so far in English!'
      ),
      (
        ml: '21 ദിവസം പൂർത്തിയാക്കിയതിന്റെ സന്തോഷം! നിങ്ങളുടെ ആത്മവിശ്വാസത്തെ കുറിച്ച് ഇംഗ്ലീഷിൽ സംസാരിക്കൂ!',
        en: '21 Days Milestone! Speak proudly in English about how your confidence has grown!'
      ),
      (
        ml: 'മഴ പെയ്യുന്ന ഒരു വൈകുന്നേരം നിങ്ങൾക്ക് എങ്ങനെ തോന്നുന്നു? ഇംഗ്ലീഷിൽ വിവരിക്കൂ.',
        en: 'Describe a rainy evening and how it makes you feel in English.'
      ),
      (
        ml: 'ഒരു ഇന്റർവ്യൂവിൽ "Tell me about yourself" എന്ന് ചോദിച്ചാൽ നിങ്ങൾ എന്ത് ഉത്തരം പറയും?',
        en: 'Practice answering "Tell me about yourself" in a confident interview tone!'
      ),
      (
        ml: 'നിങ്ങളുടെ ഫോണിലെ ഏറ്റവും ഇഷ്ടപ്പെട്ട ഒരു ഫോട്ടോയെ കുറിച്ച് ഇംഗ്ലീഷിൽ പറയൂ.',
        en: 'Pick a favorite photo in your gallery in your mind and describe it in English.'
      ),
      (
        ml: 'രാവിലെ ഉണർന്ന് പുറത്തേക്ക് ഇറങ്ങുമ്പോൾ കാണുന്ന കാഴ്ചകൾ ഇംഗ്ലീഷിൽ വിവരിക്കൂ.',
        en: 'Describe what you see outside your home in the morning in simple English.'
      ),
      (
        ml: 'നിങ്ങളുടെ അധ്യാപകനെയോ മെന്ററെയോ കുറിച്ച് നന്ദിയോടെ 30 സെക്കൻഡ് സംസാരിക്കൂ.',
        en: 'Speak thankfully for 30 seconds about a teacher or mentor who inspired you.'
      ),
      (
        ml: 'ഒരു ഓൺലൈൻ ഡെലിവറി അല്ലെങ്കിൽ ടാക്സി ഡ്രൈവറോട് ഫോണിൽ ലൊക്കേഷൻ എങ്ങനെ പറഞ്ഞു കൊടുക്കും?',
        en: 'Guide a delivery partner or cab driver to your location over a phone call in English.'
      ),
      (
        ml: 'നിങ്ങൾ ഈ ആഴ്ച പഠിച്ച ഒരു പുതിയ ഇംഗ്ലീഷ് വാക്ക് ഉപയോഗിച്ച് 3 വാചകങ്ങൾ പറയൂ.',
        en: 'Pick any new English word you learned this week and speak 3 sentences using it!'
      ),
      (
        ml: 'ഒരു പുതിയ ഹോബി അല്ലെങ്കിൽ സ്കിൽ പഠിക്കാൻ ആഗ്രഹമുണ്ടോ? അതിനെ കുറിച്ച് സംസാരിക്കൂ.',
        en: 'Talk about one new hobby or skill you would love to learn this year.'
      ),
      (
        ml: '30 ദിവസം പൂർത്തിയായി! ഒരു തുടക്കക്കാരനോട് നിങ്ങൾ എന്ത് ഉപദേശമായിരിക്കും നൽകുക?',
        en: '30 Days complete! What advice would you give to someone starting Day 1 today?'
      ),
    ];
    final idx = (widget.day - 1) % prompts.length;
    return prompts[idx];
  }

  String _buildMotivatingReply(int seconds) {
    const replies = [
      'You are improving! 🌟 നിങ്ങളുടെ ധൈര്യം സൂപ്പർ ആണ് — ഇതേപോലെ തുടരൂ!',
      'Excellent effort! 🔥 Voice വ്യക്തമായിരുന്നു. നാളെ ഇതിലും നന്നായി സംസാരിക്കാം!',
      'സൂപ്പർ ആയിട്ടുണ്ട്! 👏 Speaking without fear is the fastest way to fluency!',
      'Amazing confidence! 🎙️ Every second you speak rewires your brain for English!',
      'Great job! ✨ Mistakes matter zero — your confidence is growing every single day!',
      'Bravo! 🚀 Keep talking like this daily and English will feel natural very soon!',
      'നന്നായിട്ടുണ്ട്! 💪 Your tone sounded natural and clear. Keep going!',
      'Fantastic! 🌟 Speaking out loud is 10x stronger than silent reading!',
      'Proud of you! 🏆 One more step closer to fearless English speaking!',
      'Superb flow! 🎧 Short, clear, and confident — exactly what you need!',
      'Keep shining! ✨ Tomorrow’s AI syllabus will adapt right to your pace!',
      'Well done! 🙌 You finished today’s voice challenge like a champion!',
      'ക്ലാസ്സ് ആയിട്ടുണ്ട്! 💥 Consistency beats perfection every single time!',
      'Awesome energy! ⚡ Your pronunciation and rhythm are getting sharper!',
      'Way to go! 🌈 Speaking daily for even 20 seconds builds real-life fluency!',
      'Unstoppable! 🔥 You showed up and spoke today — that is real progress!',
    ];
    final seed = (widget.day + seconds) % replies.length;
    if (seconds >= 25) {
      return 'Wow, ${seconds}s of pure English practice! ${replies[seed]}';
    }
    return replies[seed];
  }

  @override
  void dispose() {
    _recordTimer?.cancel();
    _audioRecorder.dispose();
    _writingCtrl.dispose();
    _feedbackCtrl.dispose();
    super.dispose();
  }

  ({String title, String pattern, String hintMl}) get _speakPatternInfo {
    if (widget.isGermanMode) {
      const germanPatterns = [
        'Hallo, ich bin ______. Ich komme aus ______.\nIch lerne Deutsch und wohne in ______.\nFreut mich, dich kennenzulernen! Danke!',
        'Guten Tag! Wie geht es dir? Mir geht es ______, danke!',
        'Entschuldigung, ich möchte bitte ______ und ein Glas Wasser. Vielen Dank!',
        'Heute bin ich um ______ aufgestanden und habe ______ gelernt.',
        'Meine Familie wohnt in ______. Ich liebe ______ sehr!',
        'Wie viel kostet ______? Ich möchte das bitte kaufen.',
        'Mein bester Freund heißt ______. Wir sprechen oft über ______.',
        'Gehen Sie geradeaus und dann links. Dort sehen Sie ______.',
        'Mein Lieblingsessen ist ______, weil es sehr lecker ist.',
        'Hast du heute Abend Zeit für ______? Bis bald!',
      ];
      final idx = (widget.day - 1).clamp(0, germanPatterns.length - 1);
      final chosenGerman = widget.day == 1
          ? 'Hallo, ich bin $_userName. Ich komme aus ______.\nIch lerne Deutsch und wohne in ______.\nFreut mich, dich kennenzulernen! Danke!'
          : (widget.day <= germanPatterns.length
              ? germanPatterns[idx]
              : 'Meiner Meinung nach ist ______ sehr wichtig, weil ______. Danke!');
      return (
        title: '✨ German Natural Reply Pattern (Tag ${widget.day})',
        pattern: chosenGerman,
        hintMl:
            'ഈ ജർമ്മൻ പാറ്റേണിൽ ______ എന്ന ഭാഗത്ത് നിങ്ങളുടെ വിവരങ്ങൾ ചേർത്ത് താഴെയുള്ള മൈക്കിൽ ഒന്നുകൂടി ജർമ്മനിൽ പറഞ്ഞു നോക്കൂ — അല്ലെങ്കിൽ Skip ചെയ്യാം!',
      );
    }
    if (widget.isHindiMode) {
      const hindiPatterns = [
        'नमस्ते, मेरा नाम ______ है। मैं ______ से हूँ।\nमैं हिंदी सीख रहा/रही हूँ। आपसे मिलकर खुशी हुई! धन्यवाद!',
        'नमस्ते! आप कैसे हैं? मैं ठीक हूँ। मेरे पास ______ है।',
        'कृपया मुझे ______ और एक गिलास पानी दीजिए। धन्यवाद!',
        'मेरा नाम ______ है। कृपया मुझे रास्ता बताइए।',
      ];
      final idx = (widget.day - 1).clamp(0, hindiPatterns.length - 1);
      final chosenHindi = widget.day == 1
          ? 'नमस्ते, मेरा नाम $_userName है। मैं ______ से हूँ।\n(Namaste, mera naam $_userName hai. Main ______ se hoon. Main theek hoon, dhanyavaad!)'
          : hindiPatterns[idx];
      return (
        title: '✨ Hindi Speaking Practice Pattern (Day ${widget.day})',
        pattern: chosenHindi,
        hintMl:
            'ഈ ഹിന്ദി പാറ്റേണിൽ ______ എന്ന ഭാഗത്ത് നിങ്ങളുടെ വിവരങ്ങൾ ചേർത്ത് താഴെയുള്ള മൈക്കിൽ ഹിന്ദിയിൽ പറഞ്ഞു നോക്കൂ — അല്ലെങ്കിൽ Skip ചെയ്യാം!',
      );
    }
    if (widget.isArabicMode) {
      const arabicPatterns = [
        'مَرْحَبًا، أَنَا ______. أَنَا مِنْ ______.\nأَتَعَلَّمُ اللُّغَةَ العَرَبِيَّةَ وَأَسْكُنُ فِي ______.\nتَشَرَّفْتُ بِمَعْرِفَتِكَ! شُكْرًا!',
        'السَّلَامُ عَلَيْكُمْ! كَيْفَ حَالُكَ؟ أَنَا بِخَيْرٍ وَالحَمْدُ لِلَّهِ، أَسْكُنُ فِي ______.',
        'مِنْ فَضْلِكَ، أُرِيدُ ______ وَكَأْسَ مَاءٍ. شُكْرًا جَزِيلًا!',
        'اليَوْمَ اسْتَيْقَظْتُ فِي السَّاعَةِ ______ وَبَدَأْتُ دِرَاسَةَ ______.',
        'عَائِلَتِي تَسْكُنُ فِي ______. أُحِبُّ ______ كَثِيرًا!',
        'بِكَمْ هَذَا ______؟ أُرِيدُ شِرَاءَهُ مِنْ فَضْلِكَ.',
        'صَدِيقِي المُفَضَّلُ اسْمُهُ ______. نَتَحَدَّثُ دَائِمًا عَنْ ______.',
        'اذْهَبْ مُبَاشَرَةً ثُمَّ اتَّجِهْ يَسَارًا، وَسَتَرَى ______.',
        'طَعَامِي المُفَضَّلُ هُوَ ______ لِأَنَّهُ لَذِيذٌ جِدًّا.',
        'هَلْ أَنْتَ مَشْغُولٌ اليَوْمَ؟ نَلْتَقِي فِي ______ قَرِيبًا!',
      ];
      final idx = (widget.day - 1).clamp(0, arabicPatterns.length - 1);
      final chosenArabic = widget.day == 1
          ? 'مَرْحَبًا، أَنَا $_userName. أَنَا مِنْ ______.\nأَتَعَلَّمُ اللُّغَةَ العَرَبِيَّةَ وَأَسْكُنُ فِي ______.\nتَشَرَّفْتُ بِمَعْرِفَتِكَ! شُكْرًا!'
          : (widget.day <= arabicPatterns.length
              ? arabicPatterns[idx]
              : 'فِي رَأْيِي، ______ مُهِمٌّ جِدًّا لِأَنَّ ______. شُكْرًا!');
      return (
        title: '✨ Arabic Natural Reply Pattern (Day ${widget.day})',
        pattern: chosenArabic,
        hintMl:
            'ഈ അറബിക് പാറ്റേണിൽ ______ എന്ന ഭാഗത്ത് നിങ്ങളുടെ വിവരങ്ങൾ ചേർത്ത് താഴെയുള്ള മൈക്കിൽ ഒന്നുകൂടി അറബിയിൽ പറഞ്ഞു നോക്കൂ — അല്ലെങ്കിൽ Skip ചെയ്യാം!',
      );
    }
    if (widget.day == 1 && !widget.isArabicMode && !widget.isGermanMode) {
      return (
        title: '✨ Interview Self-Introduction Pattern',
        pattern:
            'Hello, I am $_userName. I am from ______.\n'
            'I completed my ______ / Currently I am ______.\n'
            'My strengths are ______ and ______, and I enjoy learning new skills.\n'
            'In my free time, I like ______. My goal is to grow in ______. Thank you!',
        hintMl:
            'ഈ "I am ..." പാറ്റേണിൽ നിങ്ങളുടെ സ്ഥലവും പഠനവും ജോലിയും ലക്ഷ്യവും ചേർത്ത് താഴെയുള്ള മൈക്കിൽ ഒന്നുകൂടി പറഞ്ഞു നോക്കൂ — അല്ലെങ്കിൽ Skip ചെയ്യാം!',
      );
    }
    const dayPatterns = [
      'Hello, my name is ______. I am from ______. Nice to meet you!',
      'Hey! It has been so long! How have you been? Let us catch up over tea soon!',
      'Excuse me, could I please have ______ and a glass of water? Thank you!',
      'Today I woke up at ______, had breakfast, and started working on ______.',
      'My favorite person in my family is ______. They are very kind and always support me.',
      'Excuse me, do you have this in size ______? How much does it cost?',
      'My best friend’s name is ______. We usually ______ and talk together.',
      'Go straight ahead, turn ______ at the junction, and you will see it on your ______.',
      'My favorite movie is ______. I really like it because ______.',
      'Hey! Are you free this evening? Would you like to join me for ______?',
      'My hometown is ______. It is famous for ______ and the people are very friendly.',
      'My dream is to become ______. I am learning new skills every day to achieve it.',
      'Doctor, I have had a mild ______ since yesterday. Could you please check?',
      'On a free Sunday, I love to relax, spend time with ______, and do ______.',
      'One happy childhood memory I always remember is when we ______.',
    ];
    final idx = (widget.day - 1).clamp(0, dayPatterns.length - 1);
    final chosenPattern = widget.day <= dayPatterns.length
        ? dayPatterns[idx]
        : 'In my view, ______. First, ______. Also, ______. That is why I feel ______!';
    return (
      title: '✨ Natural Reply Pattern (Day ${widget.day})',
      pattern: chosenPattern,
      hintMl:
          'സാധാരണ ഒരാൾ ഇങ്ങനെയാണ് മറുപടി പറയുക — ഈ പാറ്റേൺ നോക്കി നിങ്ങളുടെ സ്വന്തം വാക്കുകളിൽ ഒന്നുകൂടി പറഞ്ഞു നോക്കൂ!',
    );
  }

  Future<void> _handleSkip() async {
    if (_isSubmitting || _isUploadingVoice) return;
    HapticFeedback.lightImpact();

    if (_phase == 0) {
      // Phase 0 Skip -> go straight to Phase 1 (Speak Practice), no ad.
      FocusScope.of(context).unfocus();
      setState(() => _phase = 1);
      return;
    }

    // Phase 1 Skip -> stop any active recording cleanly, show Interstitial Ad, then complete Step 21.
    if (_isRecording) {
      _recordTimer?.cancel();
      try {
        await _audioRecorder.stop();
      } catch (_) {}
      if (mounted) setState(() => _isRecording = false);
    }

    if (!mounted) return;
    setState(() => _isSubmitting = true);
    await PocketAdMobService.instance.showInterstitialAd(
      context: context,
      placement: PocketAdPlacement.learningStep,
      onDismissed: () async {
        await widget.onStepCompleted();
        if (mounted) {
          await PocketDay21WritingFeedbackModal._showEndOfDayBriefDialogImpl(
            context,
            day: widget.day,
            isArabicMode: widget.isArabicMode,
            isGermanMode: widget.isGermanMode,
            isHindiMode: widget.isHindiMode,
          );
        }
        if (mounted) Navigator.of(context).pop();
      },
    );
  }

  Future<void> _handleWritingNext() async {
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
      if (appFeedback.isNotEmpty) 'Notes: $appFeedback',
    ].join('\n');

    // Silently submit writing in background and advance to Speak Practice.
    unawaited(
      PocketFeedbackService.instance.submitFeedback(
        text: combinedText,
        suggestedStep: 'Day ${widget.day} Writing Practice',
        dayNumber: widget.day,
        type: 'english_writing',
        language: 'en',
      ),
    );

    if (!mounted) return;
    setState(() {
      _isSubmitting = false;
      _phase = 1;
    });
  }

  Future<void> _toggleRecording() async {
    if (_isUploadingVoice || _isSubmitting) return;

    if (_isRecording) {
      await _stopAndSendVoice();
      return;
    }

    final status = await Permission.microphone.request();
    if (!status.isGranted) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Microphone permission is needed for Speak Practice.',
            style: GoogleFonts.inter(fontWeight: FontWeight.w500),
          ),
          backgroundColor: const Color(0xFFEF4444),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    try {
      // Auto-mute background music before recording voice so mic stays 100% clean
      await PocketGameAudioService.instance.pause();
      await PocketGameAudioService.instance.setMuted(true, persist: false);
      if (mounted) setState(() => _isBgmMuted = true);

      final dir = await getTemporaryDirectory();
      final filePath =
          '${dir.path}/speak_day_${widget.day}_${DateTime.now().millisecondsSinceEpoch}.m4a';

      await _audioRecorder.start(
        const RecordConfig(encoder: AudioEncoder.aacLc),
        path: filePath,
      );

      HapticFeedback.mediumImpact();
      _recordTimer?.cancel();
      setState(() {
        _isRecording = true;
        _recordSeconds = 0;
      });

      _recordTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (!mounted || !_isRecording) {
          timer.cancel();
          return;
        }
        final nextSec = _recordSeconds + 1;
        setState(() => _recordSeconds = nextSec);
        if (nextSec >= _maxRecordSeconds) {
          timer.cancel();
          _stopAndSendVoice();
        }
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not start microphone: $e'),
          backgroundColor: const Color(0xFFEF4444),
        ),
      );
    }
  }

  Future<void> _stopAndSendVoice() async {
    _recordTimer?.cancel();
    final durationSec = _recordSeconds.clamp(1, _maxRecordSeconds);
    String? recordedPath;
    try {
      recordedPath = await _audioRecorder.stop();
    } catch (_) {}

    if (!mounted) return;
    setState(() {
      _isRecording = false;
      _isUploadingVoice = true;
    });

    String? publicUrl;
    if (recordedPath != null && File(recordedPath).existsSync()) {
      try {
        final uid = SupaFlow.client.auth.currentUser?.id ?? 'anon';
        final storagePath =
            'voice_feedbacks/day_${widget.day}_${uid}_${DateTime.now().millisecondsSinceEpoch}.m4a';
        await SupaFlow.client.storage
            .from('ephemeral_media')
            .upload(storagePath, File(recordedPath));
        publicUrl = SupaFlow.client.storage
            .from('ephemeral_media')
            .getPublicUrl(storagePath);
      } catch (e) {
        debugPrint('Voice feedback upload error: $e');
      }
    }

    final nextAttempt = _attemptCount + 1;
    await PocketFeedbackService.instance.submitFeedback(
      text:
          'Speak Prompt: ${_speakPrompt.en}\nAttempt: $nextAttempt\nDuration: ${durationSec}s',
      suggestedStep:
          'Day ${widget.day} Speak Practice • Attempt $nextAttempt (${durationSec}s)',
      dayNumber: widget.day,
      type: 'voice_speak',
      language: 'en',
      audioUrl: publicUrl,
    );

    if (!mounted) return;
    HapticFeedback.heavyImpact();
    setState(() {
      _isUploadingVoice = false;
      _voiceSent = true;
      _attemptCount = nextAttempt;
      _lastSentDuration = durationSec;
      _motivatingReply = _buildMotivatingReply(durationSec);
    });
  }

  Future<void> _handleSpeakNext() async {
    if (_isSubmitting || _isUploadingVoice) return;
    if (_isRecording) {
      await _stopAndSendVoice();
      return;
    }
    if (!_voiceSent) {
      HapticFeedback.lightImpact();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Tap the Mic button to speak a short voice note (or tap Skip above).',
            style: GoogleFonts.inter(fontWeight: FontWeight.w500),
          ),
          backgroundColor: _cardBg,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }
    if (widget.day == 1 && _attemptCount == 1) {
      HapticFeedback.lightImpact();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'ഇനി താഴെയുള്ള മൈക്കിൽ ടാപ്പ് ചെയ്ത് Attempt 2 കൂടി പറഞ്ഞു നോക്കൂ (അല്ലെങ്കിൽ മുകളിൽ Skip ചെയ്യാം)!',
            style: GoogleFonts.notoSansMalayalam(fontWeight: FontWeight.w600),
          ),
          backgroundColor: _cardBg,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
      return;
    }

    setState(() => _isSubmitting = true);
    HapticFeedback.mediumImpact();
    await widget.onStepCompleted();
    if (mounted) {
      await PocketDay21WritingFeedbackModal._showEndOfDayBriefDialogImpl(
        context,
        day: widget.day,
        isArabicMode: widget.isArabicMode,
        isGermanMode: widget.isGermanMode,
        isHindiMode: widget.isHindiMode,
      );
    }
    if (mounted) Navigator.of(context).pop();
  }

  String _formatSeconds(int sec) {
    final m = (sec ~/ 60).toString().padLeft(2, '0');
    final s = (sec % 60).toString().padLeft(2, '0');
    return '$m:$s';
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
          onPressed: () {
            if (!widget.speakOnly &&
                _phase == 1 &&
                !_isRecording &&
                !_isUploadingVoice) {
              setState(() => _phase = 0);
            } else {
              Navigator.of(context).maybePop();
            }
          },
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
          IconButton(
            tooltip: _isBgmMuted ? 'Unmute Music' : 'Mute Music',
            icon: Icon(
              _isBgmMuted ? Icons.volume_off_rounded : Icons.volume_up_rounded,
              color: _isBgmMuted ? Colors.white54 : _yellow,
              size: 20,
            ),
            onPressed: () async {
              HapticFeedback.lightImpact();
              final nextMuted = !_isBgmMuted;
              setState(() => _isBgmMuted = nextMuted);
              await PocketGameAudioService.instance
                  .setMuted(nextMuted, persist: false);
              if (nextMuted) {
                await PocketGameAudioService.instance.pause();
              }
            },
          ),
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: TextButton(
              onPressed:
                  (_isSubmitting || _isUploadingVoice) ? null : _handleSkip,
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
          child: _phase == 0 ? _buildWritingPhase() : _buildSpeakPhase(),
        ),
      ),
    );
  }

  Widget _buildWritingPhase() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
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
        Text(
          'Any extra thoughts or questions? (Optional)',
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
            hintText: 'Share a quick note or anything you want to learn...',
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
        const SizedBox(height: 18),
        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton.icon(
            onPressed: _isSubmitting ? null : _handleWritingNext,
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
                : const Icon(Icons.arrow_forward_rounded, size: 19),
            label: Text(
              'Next',
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.w900,
                fontSize: 15.5,
              ),
            ),
          ),
        ),
        const SizedBox(height: 20),
        const PocketNativeAdCard(
          placement: PocketAdPlacement.learningStep,
          margin: EdgeInsets.zero,
        ),
      ],
    );
  }

  Widget _buildSpeakPhase() {
    final prompt = _speakPrompt;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Speak Practice 🎙️',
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
            'No problem for mistakes! Speak freely — AI will adapt your future syllabus to your level.',
            style: GoogleFonts.inter(
              color: _textSecondary,
              fontSize: 13,
              height: 1.48,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        const SizedBox(height: 16),

        // Daily Real-Life Prompt (Malayalam + English)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF172554), Color(0xFF151E2E)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: _yellow.withValues(alpha: 0.45)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                prompt.ml,
                style: GoogleFonts.notoSansMalayalam(
                  color: _textPrimary,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w700,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                prompt.en,
                style: GoogleFonts.inter(
                  color: const Color(0xFFBAE6FD),
                  fontSize: 13,
                  height: 1.45,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),

        // Big Center Mic Recorder
        Center(
          child: Column(
            children: [
              GestureDetector(
                onTap: _toggleRecording,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  width: _isRecording ? 104 : 92,
                  height: _isRecording ? 104 : 92,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _isRecording
                        ? const Color(0xFFEF4444)
                        : _voiceSent
                            ? _green
                            : _yellow,
                    boxShadow: [
                      BoxShadow(
                        color: (_isRecording
                                ? const Color(0xFFEF4444)
                                : _voiceSent
                                    ? _green
                                    : _yellow)
                            .withValues(alpha: 0.38),
                        blurRadius: _isRecording ? 28 : 18,
                        spreadRadius: _isRecording ? 4 : 1,
                      ),
                    ],
                  ),
                  child: _isUploadingVoice
                      ? const Center(
                          child: SizedBox(
                            width: 30,
                            height: 30,
                            child: CircularProgressIndicator(
                              strokeWidth: 3,
                              color: Colors.black,
                            ),
                          ),
                        )
                      : Icon(
                          _isRecording
                              ? Icons.stop_rounded
                              : _voiceSent
                                  ? Icons.mic_rounded
                                  : Icons.mic_none_rounded,
                          size: 42,
                          color: _isRecording ? Colors.white : Colors.black,
                        ),
                ),
              ),
              const SizedBox(height: 14),
              if (_isRecording) ...[
                Text(
                  'Recording... ${_formatSeconds(_recordSeconds)} / 01:00',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFFFCA5A5),
                    fontSize: 14.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: 210,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: _recordSeconds / _maxRecordSeconds,
                      minHeight: 6,
                      backgroundColor: _border,
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Color(0xFFEF4444),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  'Tap again to send now (auto-stops at 1 min)',
                  style: GoogleFonts.inter(
                    color: _textSecondary,
                    fontSize: 11.5,
                  ),
                ),
              ] else if (_isUploadingVoice) ...[
                Text(
                  'Sending your voice note...',
                  style: GoogleFonts.outfit(
                    color: _yellow,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ] else ...[
                Text(
                  _voiceSent
                      ? (widget.day == 1 && _attemptCount == 1
                          ? 'Tap mic to try again with the sample (Attempt 2)'
                          : 'Tap mic to record another try (up to 1 min)')
                      : 'Tap the Mic to speak in English (max 1 min)',
                  style: GoogleFonts.outfit(
                    color: _textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ],
          ),
        ),

        if (_voiceSent && _motivatingReply != null) ...[
          const SizedBox(height: 22),
          // Sent Voice Bubble
          Align(
            alignment: Alignment.centerRight,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: _green.withValues(alpha: 0.18),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: _green.withValues(alpha: 0.6)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.graphic_eq_rounded,
                      color: _green, size: 18),
                  const SizedBox(width: 8),
                  Text(
                    'Attempt $_attemptCount sent • ${_formatSeconds(_lastSentDuration)}',
                    style: GoogleFonts.outfit(
                      color: _textPrimary,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          // Day-specific Sample Reply Pattern Card (Days 1..90)
          Builder(
            builder: (context) {
              final info = _speakPatternInfo;
              return Container(
                width: double.infinity,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F172A),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: const Color(0xFF38BDF8).withValues(alpha: 0.5),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      info.title,
                      style: GoogleFonts.outfit(
                        color: const Color(0xFF7DD3FC),
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      info.pattern,
                      style: GoogleFonts.inter(
                        color: _textPrimary,
                        fontSize: 13,
                        height: 1.55,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _attemptCount == 1
                          ? info.hintMl
                          : 'സൂപ്പർ! നിങ്ങളുടെ രണ്ട് ശ്രമങ്ങളും മികച്ചതായിട്ടുണ്ട്.',
                      style: GoogleFonts.notoSansMalayalam(
                        color: _textSecondary,
                        fontSize: 11.5,
                        height: 1.45,
                      ),
                    ),
                    if (_attemptCount == 1) ...[
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: _toggleRecording,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: _isRecording
                                ? const Color(0xFFEF4444)
                                : _yellow,
                            foregroundColor:
                                _isRecording ? Colors.white : Colors.black,
                            padding: const EdgeInsets.symmetric(vertical: 11),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          icon: Icon(
                            _isRecording
                                ? Icons.stop_rounded
                                : Icons.mic_rounded,
                            size: 20,
                          ),
                          label: Text(
                            _isRecording
                                ? 'Stop & Send (${_formatSeconds(_recordSeconds)})'
                                : (_isUploadingVoice
                                    ? 'Sending...'
                                    : '🎙️ Speak Attempt 2'),
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.w900,
                              fontSize: 13.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 10),
          // Motivating AI Reply Bubble
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: _cardBg,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: _yellow.withValues(alpha: 0.5)),
            ),
            child: Text(
              _motivatingReply!,
              style: GoogleFonts.inter(
                color: _textPrimary,
                fontSize: 13.5,
                height: 1.45,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],

        const SizedBox(height: 22),

        SizedBox(
          width: double.infinity,
          height: 50,
          child: ElevatedButton.icon(
            onPressed:
                (_isSubmitting || _isUploadingVoice) ? null : _handleSpeakNext,
            style: ElevatedButton.styleFrom(
              backgroundColor: _voiceSent ? _yellow : _cardBg,
              foregroundColor: _voiceSent ? Colors.black : _textPrimary,
              elevation: 0,
              side: _voiceSent ? null : const BorderSide(color: _border),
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
                : const Icon(Icons.check_circle_outline_rounded, size: 19),
            label: Text(
              'Next',
              style: GoogleFonts.outfit(
                fontWeight: FontWeight.w900,
                fontSize: 15.5,
              ),
            ),
          ),
        ),

        const SizedBox(height: 20),
        const PocketNativeAdCard(
          placement: PocketAdPlacement.learningStep,
          margin: EdgeInsets.zero,
        ),
      ],
    );
  }
}
