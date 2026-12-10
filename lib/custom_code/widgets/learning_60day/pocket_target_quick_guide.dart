import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 10-Second 3-Step Quick Guide shown once on first visit to the Target Page
/// and accessible anytime via the top-bar ❓ Help button.
class PocketTargetQuickGuide {
  PocketTargetQuickGuide._();

  static const String _seenKey = 'pm_target_quickstart_seen_v1';

  static Future<void> showIfFirstTime(
    BuildContext context, {
    VoidCallback? onStartDay,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (prefs.getBool(_seenKey) == true) return;
      await prefs.setBool(_seenKey, true);
      if (!context.mounted) return;
      await show(context, onStartDay: onStartDay);
    } catch (_) {}
  }

  static Future<void> show(
    BuildContext context, {
    VoidCallback? onStartDay,
  }) async {
    if (!context.mounted) return;
    await showDialog<void>(
      context: context,
      builder: (dlgCtx) => AlertDialog(
        backgroundColor: const Color(0xFF131823),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
          side: const BorderSide(color: Color(0xFF10B981), width: 1.4),
        ),
        title: Row(
          children: [
            const Text('🧭', style: TextStyle(fontSize: 22)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Quick Start Guide',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _stepRow(
              '1️⃣',
              'Start Learning',
              'Tap "▶ Learn Day 1" at the bottom center (or House 1) to begin today\'s short steps.',
            ),
            const SizedBox(height: 12),
            _stepRow(
              '2️⃣',
              'Pass the Gate',
              'Finish all steps & pass "Day 1 Gate" to unlock Day 2 and climb the ranks.',
            ),
            const SizedBox(height: 12),
            _stepRow(
              '3️⃣',
              'Music On / Off',
              'Tap "Music Off" under VIP Bonus (or the top speaker) anytime to mute all background music.',
            ),
          ],
        ),
        actionsPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        actions: [
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                HapticFeedback.mediumImpact();
                Navigator.pop(dlgCtx);
                onStartDay?.call();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF10B981),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: Text(
                'Got it, Start Learning 🚀',
                style: GoogleFonts.outfit(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Widget _stepRow(String emoji, String title, String desc) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 18)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.outfit(
                    color: const Color(0xFFFFD700),
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  desc,
                  style: GoogleFonts.inter(
                    color: Colors.white70,
                    fontSize: 12,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
