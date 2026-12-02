import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_language_service.dart';

/// 🎁 Share & Earn +400 Pocket Score (PS)
/// - Unlimited shares (no cooldown)
/// - Validates that the user actually picked an app (`ShareResultStatus.success`)
///   and spent >= 2.5s away if the app paused (e.g. WhatsApp) before returning.
class PocketShareEarnService {
  PocketShareEarnService._();

  static const int shareRewardAmount = 400;
  static const String playStoreUrl =
      'https://play.google.com/store/apps/details?id=com.poketmates.app';
  static const String appStoreUrl =
      'https://apps.apple.com/in/app/poketmates/id6757978594';

  static String buildShareMessage() {
    final String nativeNote;
    if (PocketLanguageService.isHindi) {
      nativeNote =
          'Poket Mates ऐप से मुफ़्त में English और PSC सीखें — अपनी भाषा में रोज़ के छोटे-छोटे गेम्स और स्पीकिंग प्रैक्टिस के साथ!';
    } else if (PocketLanguageService.isTamil) {
      nativeNote =
          'Poket Mates ஆப் மூலம் இலவசமாக English மற்றும் PSC கற்றுக்கொள்ளுங்கள் — உங்கள் தாய்மொழியில் தினசரி பயிற்சியுடன்!';
    } else if (PocketLanguageService.isArabic) {
      nativeNote =
          'تعلّم الإنجليزية وPSC مجاناً مع تطبيق Poket Mates — بتمارين يومية ممتعة بلغتك!';
    } else {
      nativeNote =
          'Poket Mates വഴി സൗജന്യമായി English-ഉം PSC-യും പഠിക്കാം! നിങ്ങളുടെ സ്വന്തം ഭാഷയിൽ രസകരമായ ഗെയിമുകളും സ്പീക്കിംഗ് പ്രാക്ടീസും!';
    }

    return '$nativeNote\n\n'
        'Learn English & PSC for FREE with Poket Mates! 🚀\n\n'
        '📲 Android (Play Store):\n$playStoreUrl\n\n'
        '🍎 iPhone (App Store):\n$appStoreUrl\n\n'
        'Tap the link above to download & start Day 1 today!';
  }

  static Future<void> showShareAndEarnDialog(
    BuildContext context, {
    VoidCallback? onRewarded,
  }) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 24),
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
          decoration: BoxDecoration(
            color: const Color(0xFF0D1322),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: const Color(0xFFFFD700).withValues(alpha: 0.75),
              width: 1.5,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🎁', style: TextStyle(fontSize: 40)),
              const SizedBox(height: 8),
              Text(
                'Share & Earn +$shareRewardAmount PS',
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  color: const Color(0xFFFFD700),
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'സുഹൃത്തുക്കൾക്ക് Poket Mates ഷെയർ ചെയ്യൂ — WhatsApp വഴി ഷെയർ ചെയ്ത് ആപ്പിലേക്ക് തിരികെ വരുമ്പോൾ +$shareRewardAmount Pocket Score ലഭിക്കും!',
                textAlign: TextAlign.center,
                style: GoogleFonts.notoSansMalayalam(
                  color: Colors.white.withValues(alpha: 0.88),
                  fontSize: 13,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 10),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: const Color(0xFF10B981).withValues(alpha: 0.5),
                  ),
                ),
                child: Text(
                  '✨ Unlimited Shares • Free English & PSC',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF6EE7B7),
                    fontSize: 11.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Navigator.pop(ctx, false),
                      child: Text(
                        'Cancel',
                        style: GoogleFonts.outfit(
                          color: Colors.white54,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 2,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFFC00),
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 11),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: () => Navigator.pop(ctx, true),
                      icon: const Icon(Icons.share_rounded, size: 18),
                      label: Text(
                        'Share Now',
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
          ),
        ),
      ),
    );

    if (confirmed != true || !context.mounted) return;
    await _executeValidatedShare(context, onRewarded: onRewarded);
  }

  static Future<void> _executeValidatedShare(
    BuildContext context, {
    VoidCallback? onRewarded,
  }) async {
    final observer = _ShareLifecycleObserver();
    WidgetsBinding.instance.addObserver(observer);

    ShareResult result;
    try {
      result = await SharePlus.instance.share(
        ShareParams(text: buildShareMessage()),
      );
    } finally {
      WidgetsBinding.instance.removeObserver(observer);
    }

    if (!context.mounted) return;

    final bool wasCancelled = result.status == ShareResultStatus.dismissed;
    final bool bouncedTooFast =
        observer.pausedAt != null && observer.awayDurationMs < 2500;

    if (wasCancelled || bouncedTooFast) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF1E293B),
          behavior: SnackBarBehavior.floating,
          content: Text(
            'WhatsApp-ലോ മറ്റോ ഷെയർ പൂർത്തിയാക്കി തിരികെ വന്നാൽ +$shareRewardAmount PS ലഭിക്കും!',
            style: GoogleFonts.notoSansMalayalam(
              color: Colors.white,
              fontSize: 12.5,
            ),
          ),
        ),
      );
      return;
    }

    HapticFeedback.heavyImpact();
    final newTotal =
        await PocketAdMobService.instance.grantPocketScore(shareRewardAmount);
    onRewarded?.call();

    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFF065F46),
        behavior: SnackBarBehavior.floating,
        content: Text(
          '🎉 Shared! +$shareRewardAmount PS added (Total: $newTotal PS)',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }
}

class _ShareLifecycleObserver with WidgetsBindingObserver {
  DateTime? pausedAt;
  int awayDurationMs = 0;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      pausedAt ??= DateTime.now();
    } else if (state == AppLifecycleState.resumed && pausedAt != null) {
      awayDurationMs += DateTime.now().difference(pausedAt!).inMilliseconds;
      pausedAt = null;
    }
  }
}
