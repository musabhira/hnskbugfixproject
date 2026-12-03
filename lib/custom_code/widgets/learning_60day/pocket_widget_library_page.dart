import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_home_widget_service.dart';

class PocketWidgetLibraryPage extends StatefulWidget {
  const PocketWidgetLibraryPage({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const PocketWidgetLibraryPage()),
    );
  }

  @override
  State<PocketWidgetLibraryPage> createState() =>
      _PocketWidgetLibraryPageState();
}

class _PocketWidgetLibraryPageState extends State<PocketWidgetLibraryPage> {
  final _service = PocketHomeWidgetService.instance;
  late bool _showIosSteps;
  BannerAd? _bannerAd;
  bool _isBannerLoaded = false;

  @override
  void initState() {
    super.initState();
    _showIosSteps = Platform.isIOS;
    _service.init();
    _loadBannerAd();
  }

  void _loadBannerAd() {
    if (PocketAdMobService.instance.isUserVipSync()) return;
    if (!PocketAdMobService.enableLearningBannerAds) return;
    final banner = BannerAd(
      adUnitId: PocketAdMobService.instance.bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          if (mounted) setState(() => _isBannerLoaded = true);
        },
        onAdFailedToLoad: (ad, _) {
          ad.dispose();
        },
      ),
    );
    banner.load();
    _bannerAd = banner;
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  Future<void> _selectMode(String mode) async {
    HapticFeedback.selectionClick();
    if (mode == 'psc_core' && !_service.hasProPackNotifier.value) {
      await PocketAdMobService.instance.showRewardedAd(
        context: context,
        onUserEarnedReward: (_) {
          _service.unlockProPack().then((_) => _service.setWidgetMode(mode));
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('PSC Core Widget Pack unlocked for 7 days!'),
                backgroundColor: Color(0xFF10B981),
              ),
            );
          }
        },
      );
      return;
    }

    await _service.setWidgetMode(mode);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            mode == 'psc_core'
                ? 'PSC Maths, English & Malayalam Widget synced!'
                : 'Daily Vocabulary Shuffler Widget synced!',
          ),
          backgroundColor: const Color(0xFF10B981),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF070B12),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1120),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Widget Library',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: 18,
          ),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(16, 14, 16, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'LIVE HOME SCREEN PREVIEW',
                    style: GoogleFonts.outfit(
                      color: const Color(0xFFFFD700),
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.0,
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (Platform.isIOS)
                    Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF38BDF8).withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color:
                              const Color(0xFF38BDF8).withValues(alpha: 0.45),
                        ),
                      ),
                      child: Row(
                        children: [
                          const Text('📱', style: TextStyle(fontSize: 18)),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Android Home Screen Widget is live now! iOS Home Screen Widget support is coming soon in a future update.',
                              style: GoogleFonts.inter(
                                color: const Color(0xFFBAE6FD),
                                fontSize: 11.5,
                                height: 1.35,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  _buildLiveWidgetPreview(),
                  const SizedBox(height: 20),
                  Text(
                    'CHOOSE WIDGET PACK',
                    style: GoogleFonts.outfit(
                      color: Colors.white70,
                      fontSize: 11,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.0,
                    ),
                  ),
                  const SizedBox(height: 10),
                  ValueListenableBuilder<String>(
                    valueListenable: _service.activeModeNotifier,
                    builder: (context, activeMode, _) {
                      return ValueListenableBuilder<bool>(
                        valueListenable: _service.hasProPackNotifier,
                        builder: (context, hasPro, _) {
                          return Column(
                            children: [
                              _buildPackCard(
                                mode: 'vocab',
                                emoji: '🔤',
                                title: 'Daily Vocabulary Shuffler',
                                subtitle:
                                    'Auto-shuffling English words, Malayalam meaning & usage examples.',
                                badge: 'FREE',
                                badgeColor: const Color(0xFF10B981),
                                isSelected: activeMode == 'vocab',
                              ),
                              const SizedBox(height: 10),
                              _buildPackCard(
                                mode: 'psc_core',
                                emoji: '📚',
                                title: 'PSC Core: Maths, English & മലയാളം',
                                subtitle:
                                    'High-priority Maths shortcuts, English grammar, Malayalam & Weekly updates.',
                                badge: hasPro ? 'UNLOCKED' : 'WATCH AD / VIP',
                                badgeColor: hasPro
                                    ? const Color(0xFF10B981)
                                    : const Color(0xFFFFD700),
                                isSelected: activeMode == 'psc_core',
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                  const SizedBox(height: 22),
                  _buildStepByStepGuide(),
                ],
              ),
            ),
          ),
          if (_isBannerLoaded && _bannerAd != null)
            Container(
              color: Colors.black,
              width: _bannerAd!.size.width.toDouble(),
              height: _bannerAd!.size.height.toDouble(),
              child: AdWidget(ad: _bannerAd!),
            ),
        ],
      ),
    );
  }

  Widget _buildLiveWidgetPreview() {
    return ValueListenableBuilder<PocketHomeWidgetCardItem>(
      valueListenable: _service.previewItemNotifier,
      builder: (context, item, _) {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1A2238), Color(0xFF0F172A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: const Color(0xFFFFFC00).withValues(alpha: 0.65),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFFFC00).withValues(alpha: 0.12),
                blurRadius: 18,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFC00),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      'POKETMATES • ${item.badge}',
                      style: GoogleFonts.outfit(
                        color: Colors.black,
                        fontSize: 9.5,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      HapticFeedback.lightImpact();
                      _service.shufflePreviewAndSync();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.10),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.white24),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.shuffle_rounded,
                              color: Color(0xFFFFFC00), size: 14),
                          const SizedBox(width: 4),
                          Text(
                            'Shuffle',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Text(
                item.title,
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                item.subtitle,
                style: GoogleFonts.inter(
                  color: const Color(0xFFCBD5E1),
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildPackCard({
    required String mode,
    required String emoji,
    required String title,
    required String subtitle,
    required String badge,
    required Color badgeColor,
    required bool isSelected,
  }) {
    return GestureDetector(
      onTap: () => _selectMode(mode),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF10B981).withValues(alpha: 0.14)
              : Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF10B981)
                : Colors.white.withValues(alpha: 0.12),
            width: isSelected ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 28)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 2),
                        decoration: BoxDecoration(
                          color: badgeColor.withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: badgeColor),
                        ),
                        child: Text(
                          badge,
                          style: GoogleFonts.outfit(
                            color: badgeColor,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      color: Colors.white70,
                      fontSize: 11.5,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepByStepGuide() {
    final androidSteps = [
      '1. നിങ്ങളുടെ ഫോണിന്റെ Home Screen-ൽ ഒഴിഞ്ഞ സ്ഥലത്ത് Long-Press ചെയ്യുക.',
      '2. താഴെ വരുന്ന "Widgets" എന്ന ഓപ്ഷൻ ടാപ്പ് ചെയ്യുക.',
      '3. ലിസ്റ്റിൽ നിന്ന് "PoketMates" തിരഞ്ഞെടുത്ത് Home Screen-ലേക്ക് വലിച്ചിടുക.',
      '4. ഓട്ടോ-ഷഫിൾ കൃത്യമായി കിട്ടാൻ Settings → Apps → PoketMates → Battery → "Unrestricted" ആക്കുക.',
    ];
    final iosSteps = [
      '1. iPhone Home Screen-ൽ ഒഴിഞ്ഞ സ്ഥലത്ത് icon-കൾ jiggle ചെയ്യുന്നത് വരെ Long-Press ചെയ്യുക.',
      '2. മുകളിലുള്ള "+" (അല്ലെങ്കിൽ Edit → Add Widget) ടാപ്പ് ചെയ്യുക.',
      '3. Search-ൽ "PoketMates" എന്ന് തിരഞ്ഞ് Medium Widget തിരഞ്ഞെടുത്ത് "Add Widget" അമർത്തുക.',
      '4. Settings → PoketMates → Background App Refresh "ON" ആണെന്ന് ഉറപ്പാക്കുക.',
    ];

    final steps = _showIosSteps ? iosSteps : androidSteps;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.04),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'STEP-BY-STEP SETUP GUIDE',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.8,
                ),
              ),
              const Spacer(),
              _osToggle('Android', !_showIosSteps,
                  () => setState(() => _showIosSteps = false)),
              const SizedBox(width: 6),
              _osToggle('iOS', _showIosSteps,
                  () => setState(() => _showIosSteps = true)),
            ],
          ),
          const SizedBox(height: 12),
          ...steps.map(
            (s) => Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                s,
                style: GoogleFonts.inter(
                  color: Colors.white70,
                  fontSize: 12.5,
                  height: 1.4,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _osToggle(String label, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: active
              ? const Color(0xFFFFFC00)
              : Colors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          label,
          style: GoogleFonts.outfit(
            color: active ? Colors.black : Colors.white70,
            fontSize: 11,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
    );
  }
}
