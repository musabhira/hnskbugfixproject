import 'dart:math' as math;
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';

class MilestoneAchievementTier {
  final int day;
  final String title;
  final String subtitle;
  final String badge;
  final Color primary;
  final Color secondary;
  final String summaryMl;

  const MilestoneAchievementTier({
    required this.day,
    required this.title,
    required this.subtitle,
    required this.badge,
    required this.primary,
    required this.secondary,
    required this.summaryMl,
  });

  static List<MilestoneAchievementTier> get allTiers {
    final now = DateTime.now();
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    final monthTag = '${months[now.month - 1]} ${now.year}';
    return [
      const MilestoneAchievementTier(
        day: 21,
        title: '21 DAYS',
        subtitle: 'Learned English',
        badge: '🏁',
        primary: Color(0xFF10B981),
        secondary: Color(0xFFFFD700),
        summaryMl:
            '21 ദിവസം കൊണ്ട് ഇംഗ്ലീഷ് പഠനം പൂർത്തിയാക്കി! ഇനി Expert ലെവലിലേക്ക്.',
      ),
      const MilestoneAchievementTier(
        day: 30,
        title: '30 DAYS',
        subtitle: 'Expert Level 1',
        badge: '⭐',
        primary: Color(0xFF38BDF8),
        secondary: Color(0xFFE2E8F0),
        summaryMl:
            '30 ദിവസത്തെ Expert Level 1 നേടി ആത്മവിശ്വാസത്തോടെ സംസാരിക്കുന്നു!',
      ),
      const MilestoneAchievementTier(
        day: 60,
        title: '60 DAYS',
        subtitle: 'Expert Level 2',
        badge: '💼',
        primary: Color(0xFFFFD700),
        secondary: Color(0xFFF59E0B),
        summaryMl:
            '60 ദിവസത്തെ Expert Level 2 — ഇന്റർവ്യൂ & പ്രൊഫഷണൽ ഇംഗ്ലീഷ് മാസ്റ്റർ!',
      ),
      const MilestoneAchievementTier(
        day: 75,
        title: '75 DAYS',
        subtitle: 'Expert Level 3',
        badge: '🔥',
        primary: Color(0xFFF43F5E),
        secondary: Color(0xFFFB923C),
        summaryMl:
            '75 ദിവസത്തെ Expert Level 3 — അഡ്വാൻസ്ഡ് ഇംഗ്ലീഷ് ഫ്ലുവൻസി നേടി!',
      ),
      const MilestoneAchievementTier(
        day: 90,
        title: '90 DAYS',
        subtitle: 'Peak Expert',
        badge: '👑',
        primary: Color(0xFFA855F7),
        secondary: Color(0xFF38BDF8),
        summaryMl:
            '90-Day Peak Expert & Official Graduation Certificate അർഹത നേടി!',
      ),
      MilestoneAchievementTier(
        day: 0,
        title: 'TOP 10',
        subtitle: 'Global Rank',
        badge: '🏆',
        primary: const Color(0xFFF59E0B),
        secondary: const Color(0xFFFFFC00),
        summaryMl:
            '$monthTag Global Rank Top 10 Holder — പ്രസിഡന്റ് സ്റ്റോറി വൈബ്സ് അർഹൻ!',
      ),
    ];
  }
}

/// 🔥 Lightweight Flame-powered shimmering ember backdrop for Grand Achievement Cards
class _FlameCardEmberGame extends FlameGame {
  final Color primaryColor;
  final Color secondaryColor;
  final List<_EmberDot> _dots = [];
  double _t = 0;

  _FlameCardEmberGame({
    required this.primaryColor,
    required this.secondaryColor,
  });

  @override
  Color backgroundColor() => Colors.transparent;

  @override
  Future<void> onLoad() async {
    final rng = math.Random(primaryColor.toARGB32());
    for (int i = 0; i < 12; i++) {
      _dots.add(_EmberDot(
        x: rng.nextDouble(),
        y: rng.nextDouble(),
        r: 1.2 + rng.nextDouble() * 2.0,
        speed: 0.12 + rng.nextDouble() * 0.2,
        isSecondary: i % 2 == 0,
      ));
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
    _t += dt;
    for (final d in _dots) {
      d.y -= d.speed * dt;
      if (d.y < -0.05) d.y = 1.05;
    }
  }

  @override
  void render(Canvas canvas) {
    super.render(canvas);
    final w = size.x;
    final h = size.y;
    if (w <= 0 || h <= 0) return;

    final ringPaint = Paint()
      ..color = primaryColor.withValues(alpha: 0.12 + 0.05 * math.sin(_t * 2))
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4;
    canvas.drawCircle(Offset(w * 0.82, h * 0.24), 24, ringPaint);
    canvas.drawCircle(Offset(w * 0.82, h * 0.24), 35, ringPaint);

    for (final d in _dots) {
      final p = Paint()
        ..color = (d.isSecondary ? secondaryColor : primaryColor)
            .withValues(alpha: 0.55);
      canvas.drawCircle(Offset(d.x * w, d.y * h), d.r, p);
    }
  }
}

class _EmberDot {
  double x;
  double y;
  final double r;
  final double speed;
  final bool isSecondary;
  _EmberDot({
    required this.x,
    required this.y,
    required this.r,
    required this.speed,
    required this.isSecondary,
  });
}

/// 🏆 Minimal Horizontal Achievement Cards Carousel for Main Profile
class PocketMilestoneAchievementCarousel extends StatelessWidget {
  final int currentDay;
  final bool previewAllForTesting;

  const PocketMilestoneAchievementCarousel({
    super.key,
    this.currentDay = 1,
    this.previewAllForTesting = true,
  });

  @override
  Widget build(BuildContext context) {
    final tiers = MilestoneAchievementTier.allTiers;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 12, bottom: 8),
          child: Row(
            children: [
              const Text('🏆', style: TextStyle(fontSize: 13)),
              const SizedBox(width: 6),
              Text(
                'ACHIEVEMENTS',
                style: GoogleFonts.outfit(
                  color: const Color(0xFFFFD700),
                  fontSize: 11,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.8,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 106,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            itemCount: tiers.length,
            separatorBuilder: (_, __) => const SizedBox(width: 10),
            itemBuilder: (context, idx) {
              final tier = tiers[idx];
              final isUnlocked = previewAllForTesting ||
                  (tier.day > 0 && currentDay >= tier.day);
              return _GrandAchievementCard(
                tier: tier,
                isUnlocked: isUnlocked,
                onTap: () {
                  HapticFeedback.mediumImpact();
                  _showAchievementDetail(context, tier);
                },
              );
            },
          ),
        ),
      ],
    );
  }

  void _showAchievementDetail(
      BuildContext context, MilestoneAchievementTier tier) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: const Color(0xFF0D1322),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: tier.secondary.withValues(alpha: 0.7), width: 1.5),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(tier.badge, style: const TextStyle(fontSize: 38)),
              const SizedBox(height: 8),
              Text(
                '${tier.title} • ${tier.subtitle}',
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  color: tier.secondary,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                tier.summaryMl,
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  color: Colors.white70,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: tier.secondary,
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () => Navigator.pop(ctx),
                  child: Text(
                    'Awesome!',
                    style: GoogleFonts.outfit(fontWeight: FontWeight.w900),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GrandAchievementCard extends StatelessWidget {
  final MilestoneAchievementTier tier;
  final bool isUnlocked;
  final VoidCallback onTap;

  const _GrandAchievementCard({
    required this.tier,
    required this.isUnlocked,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 152,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              const Color(0xFF0F172A),
              tier.primary.withValues(alpha: isUnlocked ? 0.28 : 0.10),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isUnlocked
                ? tier.secondary.withValues(alpha: 0.75)
                : Colors.white12,
            width: 1.4,
          ),
        ),
        child: Stack(
          children: [
            if (isUnlocked)
              Positioned.fill(
                child: IgnorePointer(
                  child: GameWidget(
                    game: _FlameCardEmberGame(
                      primaryColor: tier.primary,
                      secondaryColor: tier.secondary,
                    ),
                  ),
                ),
              ),
            Padding(
              padding: const EdgeInsets.all(11),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 7, vertical: 2.5),
                        decoration: BoxDecoration(
                          color: tier.primary.withValues(alpha: 0.22),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                            color: tier.primary.withValues(alpha: 0.6),
                          ),
                        ),
                        child: Text(
                          tier.title,
                          style: GoogleFonts.outfit(
                            color: tier.secondary,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                      Text(
                        isUnlocked ? tier.badge : '🔒',
                        style: const TextStyle(fontSize: 17),
                      ),
                    ],
                  ),
                  Text(
                    tier.subtitle,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
