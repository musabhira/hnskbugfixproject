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

            // Main Content (Clean Standard Premium UI)
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 62, 20, 20),
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        children: [
                          // Subtle refined gold premium emblem (clean, standard)
                          Container(
                            width: 60,
                            height: 60,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: const Color(0xFFFFD700)
                                    .withValues(alpha: 0.65),
                                width: 1.5,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: const Color(0xFFFFD700)
                                      .withValues(alpha: 0.16),
                                  blurRadius: 20,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.workspace_premium_rounded,
                              color: Color(0xFFFFD700),
                              size: 30,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            'POKET VIP',
                            style: GoogleFonts.outfit(
                              color: const Color(0xFFFFD700),
                              fontSize: 12,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 2.2,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Go Ad-Free & Unlock\nEverything for ₹99/mo',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 26,
                              fontWeight: FontWeight.w900,
                              height: 1.15,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'One membership for English, German, Arabic & Kerala PSC — zero ads, zero waiting.',
                            textAlign: TextAlign.center,
                            style: GoogleFonts.inter(
                              color: Colors.white70,
                              fontSize: 13.5,
                              height: 1.45,
                            ),
                          ),
                          const SizedBox(height: 18),

                          // Detailed ₹99 Premium Benefits Card
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 14),
                            decoration: BoxDecoration(
                              color: const Color(0xFF151E2E),
                              borderRadius: BorderRadius.circular(18),
                              border:
                                  Border.all(color: const Color(0xFF243047)),
                            ),
                            child: Column(
                              children: [
                                _benefitItem(
                                  icon: Icons.block_rounded,
                                  color: const Color(0xFFEF4444),
                                  title: '100% Ad-Free Everywhere',
                                  subtitle:
                                      'Remove all video, banner & interstitial ads',
                                ),
                                const SizedBox(height: 11),
                                _benefitItem(
                                  icon: Icons.school_rounded,
                                  color: const Color(0xFF34D399),
                                  title:
                                      'English, German, Arabic & Kerala PSC',
                                  subtitle:
                                      'Instant 90-Day Open-World access with no wait',
                                ),
                                const SizedBox(height: 11),
                                _benefitItem(
                                  icon: Icons.headphones_rounded,
                                  color: const Color(0xFF38BDF8),
                                  title: '35+ Library Books & Audio Hearing',
                                  subtitle:
                                      'Unlock all stories, speaking keys & hearing tracks',
                                ),
                                const SizedBox(height: 11),
                                _benefitItem(
                                  icon: Icons.videogame_asset_rounded,
                                  color: const Color(0xFFA855F7),
                                  title: 'All Arcade, Quest & 3D World Games',
                                  subtitle:
                                      'Play every open-world adventure & word game freely',
                                ),
                                const SizedBox(height: 11),
                                _benefitItem(
                                  icon: Icons.verified_rounded,
                                  color: const Color(0xFFFFD700),
                                  title: 'Golden Tick & Direct President Chat',
                                  subtitle:
                                      '2-way President support + Gold badge in Ranking',
                                ),
                                const SizedBox(height: 11),
                                _benefitItem(
                                  icon: Icons.shield_rounded,
                                  color: const Color(0xFFF59E0B),
                                  title: 'VIP Escort Shield & +250 PS Daily',
                                  subtitle:
                                      'Extra Citadel defense + daily Pocket Score bonus',
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  // Primary CTA -> Opens SubscriptionPage
                  SizedBox(
                    width: double.infinity,
                    height: 52,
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
                        'Unlock Poket VIP • ₹99/mo ➔',
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w900,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 6),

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

  Widget _benefitItem({
    required IconData icon,
    required Color color,
    required String title,
    required String subtitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: color, size: 17),
        ),
        const SizedBox(width: 11),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 1.5),
              Text(
                subtitle,
                style: GoogleFonts.inter(
                  color: Colors.white60,
                  fontSize: 11.5,
                  height: 1.3,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
