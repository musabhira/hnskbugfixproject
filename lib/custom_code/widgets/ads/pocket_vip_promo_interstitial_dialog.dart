import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/subscription_page.dart';

/// 👑 YouTube-Premium-Style Full-Screen ₹99 Go Ad-Free Promo Popup
/// - Shown occasionally (e.g. once every 24h) on Home Page for non-VIP users.
/// - Big top-right 'X' button dismisses immediately.
/// - Primary 'Get ₹99 Premium' button opens SubscriptionPage directly.
class PocketVipPromoInterstitialDialog extends StatelessWidget {
  const PocketVipPromoInterstitialDialog({super.key});

  static const String _kLastShownMsKey = 'pocket_vip_promo_last_shown_ms';
  static const Duration _cooldown = Duration(hours: 24);
  static bool _hasShownInSession = false;

  /// Show occasionally on Home Page for non-VIP users (max once per 24h & once per session)
  static Future<void> maybeShowOnHome(BuildContext context) async {
    if (_hasShownInSession) return;
    final vip = await PocketAdMobService.instance.isUserVip();
    if (vip || !context.mounted) return;

    final prefs = await SharedPreferences.getInstance();
    final lastMs = prefs.getInt(_kLastShownMsKey) ?? 0;
    final nowMs = DateTime.now().millisecondsSinceEpoch;
    if (nowMs - lastMs < _cooldown.inMilliseconds) return;

    _hasShownInSession = true;
    await prefs.setInt(_kLastShownMsKey, nowMs);
    if (!context.mounted) return;
    await show(context);
  }

  /// Force-show immediately (also used by Admin Panel Design & Marketing test button)
  static Future<void> show(BuildContext context) {
    return showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Close',
      barrierColor: Colors.black87,
      transitionDuration: const Duration(milliseconds: 260),
      pageBuilder: (ctx, _, __) => const PocketVipPromoInterstitialDialog(),
      transitionBuilder: (ctx, anim, _, child) => FadeTransition(
        opacity: anim,
        child: ScaleTransition(
          scale: Tween<double>(begin: 0.94, end: 1.0).animate(
            CurvedAnimation(parent: anim, curve: Curves.easeOutCubic),
          ),
          child: child,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0F14),
      body: SafeArea(
        child: Stack(
          children: [
            // Subtle top-to-bottom dark glow
            Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF151E2E),
                    Color(0xFF0A0F14),
                    Color(0xFF090D16),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),

            // Main Content
            Padding(
              padding: const EdgeInsets.fromLTRB(24, 68, 24, 28),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Spacer(),

                  // Crown Icon Badge
                  Container(
                    width: 86,
                    height: 86,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFC00).withValues(alpha: 0.14),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: const Color(0xFFFFFC00),
                        width: 2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color:
                              const Color(0xFFFFFC00).withValues(alpha: 0.25),
                          blurRadius: 28,
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Text('👑', style: TextStyle(fontSize: 42)),
                    ),
                  ),

                  const SizedBox(height: 22),

                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFC00).withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: const Color(0xFFFFFC00).withValues(alpha: 0.5),
                      ),
                    ),
                    child: Text(
                      'POKET VIP • AD-FREE OFFER',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFFFFFC00),
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  Text(
                    'Remove All Ads\nfor Just ₹99/mo',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 30,
                      fontWeight: FontWeight.w900,
                      height: 1.15,
                    ),
                  ),

                  const SizedBox(height: 14),

                  Text(
                    'Learn English & PSC without interruptions. Unlock all 90 Days, Unlimited Poket Talk & Direct President Chat.',
                    textAlign: TextAlign.center,
                    style: GoogleFonts.inter(
                      color: Colors.white70,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Offer Highlights Card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: const Color(0xFF151E2E),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: const Color(0xFF243047)),
                    ),
                    child: Column(
                      children: [
                        _benefitRow('🚫', '100% Ad-Free Everywhere'),
                        const SizedBox(height: 10),
                        _benefitRow('⚡', 'Instant 90-Day Access (No Waiting)'),
                        const SizedBox(height: 10),
                        _benefitRow('💬', 'Unlimited Poket Talk & Fight'),
                      ],
                    ),
                  ),

                  const Spacer(),

                  // Primary CTA -> Opens SubscriptionPage
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: () {
                        HapticFeedback.heavyImpact();
                        Navigator.of(context).pop();
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => const SubscriptionPage(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFFC00),
                        foregroundColor: Colors.black,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Text(
                        'Get Subscription • ₹99/mo ➔',
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w900,
                          fontSize: 16.5,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: Text(
                      'No thanks, continue with ads',
                      style: GoogleFonts.inter(
                        color: Colors.white54,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Big Top-Right Close ('X') Button like YouTube Premium Promo
            Positioned(
              top: 12,
              right: 14,
              child: GestureDetector(
                onTap: () {
                  HapticFeedback.lightImpact();
                  Navigator.of(context).pop();
                },
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.25),
                    ),
                  ),
                  child: const Icon(
                    Icons.close_rounded,
                    color: Colors.white,
                    size: 26,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _benefitRow(String emoji, String text) {
    return Row(
      children: [
        Text(emoji, style: const TextStyle(fontSize: 18)),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.inter(
              color: Colors.white,
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}
