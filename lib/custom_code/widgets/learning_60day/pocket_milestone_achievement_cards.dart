import 'dart:math' as math;
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_top_rank_theme.dart';

enum AchievementCardStyle { shield, rings, sunburst, flame, diamond, rankCrown }

class MilestoneAchievementTier {
  final int day;
  final int? globalRank;
  final String title;
  final String subtitle;
  final String dateLabel;
  final String badge;
  final Color primary;
  final Color secondary;
  final List<Color>? gradientColors;
  final AchievementCardStyle style;
  final String summaryMl;

  const MilestoneAchievementTier({
    required this.day,
    this.globalRank,
    required this.title,
    required this.subtitle,
    this.dateLabel = '',
    required this.badge,
    required this.primary,
    required this.secondary,
    this.gradientColors,
    required this.style,
    required this.summaryMl,
  });

  static List<MilestoneAchievementTier> get allTiers {
    final now = DateTime.now();
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'
    ];
    final prevMonthIdx = now.month == 1 ? 11 : now.month - 2;
    final prevYear = now.month == 1 ? now.year - 1 : now.year;
    final monthTag = '${months[prevMonthIdx]} $prevYear';

    final list = <MilestoneAchievementTier>[
      const MilestoneAchievementTier(
        day: 21,
        title: 'DAY 21',
        subtitle: 'Learned English',
        dateLabel: 'Completed ✓',
        badge: '🏁',
        primary: Color(0xFF10B981),
        secondary: Color(0xFFFFD700),
        style: AchievementCardStyle.shield,
        summaryMl:
            '21 ദിവസം കൊണ്ട് നിങ്ങൾ ഇംഗ്ലീഷ് പഠനം വിജയകരമായി പൂർത്തിയാക്കി!',
      ),
      const MilestoneAchievementTier(
        day: 30,
        title: 'DAY 30',
        subtitle: 'Expert Level 1',
        dateLabel: 'Completed ✓',
        badge: '⭐',
        primary: Color(0xFF38BDF8),
        secondary: Color(0xFFE2E8F0),
        style: AchievementCardStyle.rings,
        summaryMl:
            '30 ദിവസം പൂർത്തിയാക്കി Expert Level 1 നേടി — ആത്മവിശ്വാസത്തോടെ സംസാരിക്കുന്നു!',
      ),
      const MilestoneAchievementTier(
        day: 60,
        title: 'DAY 60',
        subtitle: 'High Expert',
        dateLabel: 'Completed ✓',
        badge: '💼',
        primary: Color(0xFFFFD700),
        secondary: Color(0xFFF59E0B),
        style: AchievementCardStyle.sunburst,
        summaryMl:
            '60 ദിവസം പൂർത്തിയാക്കി High Expert നേടി — ഇന്റർവ്യൂ & പ്രൊഫഷണൽ ഇംഗ്ലീഷ്!',
      ),
      const MilestoneAchievementTier(
        day: 75,
        title: 'DAY 75',
        subtitle: 'Diamond Master',
        dateLabel: 'Completed ✓',
        badge: '💎',
        primary: Color(0xFFF43F5E),
        secondary: Color(0xFFFB923C),
        style: AchievementCardStyle.flame,
        summaryMl:
            '75 ദിവസം പൂർത്തിയാക്കി Diamond Master നേടി — അഡ്വാൻസ്ഡ് ഇംഗ്ലീഷ് ഫ്ലുവൻസി!',
      ),
      const MilestoneAchievementTier(
        day: 90,
        title: 'DAY 90',
        subtitle: 'Champion',
        dateLabel: 'Completed ✓',
        badge: '👑',
        primary: Color(0xFFA855F7),
        secondary: Color(0xFF38BDF8),
        style: AchievementCardStyle.diamond,
        summaryMl:
            '90 ദിവസം പൂർത്തിയാക്കി Poket Mates Champion & Graduation Certificate നേടി!',
      ),
    ];

    // Individual Global Rank #1 to #10 Medal Cards (Validated on 1st of each month)
    for (int rank = 1; rank <= 10; rank++) {
      final isTop3 = rank <= 3;
      final rankTheme = PocketTopRankTheme.getThemeForRank(rank);
      final String medalLabel = rank == 1
          ? 'Gold Medal'
          : (rank == 2
              ? 'Silver Medal'
              : (rank == 3 ? 'Bronze Medal' : 'Rank #$rank Medal'));
      list.add(
        MilestoneAchievementTier(
          day: 0,
          globalRank: rank,
          title: 'GLOBAL #$rank',
          subtitle: medalLabel,
          dateLabel: monthTag,
          badge: rank == 1
              ? '🥇'
              : (rank == 2 ? '🥈' : (rank == 3 ? '🥉' : '🏅')),
          primary: rankTheme?.primaryColor ??
              (isTop3 ? const Color(0xFFF59E0B) : const Color(0xFF0284C7)),
          secondary: rankTheme?.accentColor ??
              (isTop3 ? const Color(0xFFFFFC00) : const Color(0xFF38BDF8)),
          gradientColors: rankTheme?.gradientColors,
          style: AchievementCardStyle.rankCrown,
          summaryMl:
              '$monthTag മാസത്തിൽ Global Rank #$rank മെഡൽ നേടി! (എല്ലാ മാസവും 1-ാം തീയതിയാണ് വാലിഡേഷൻ)',
        ),
      );
    }

    return list;
  }

  static MilestoneAchievementTier forDay(int day) {
    return allTiers.firstWhere(
      (t) => t.day == day,
      orElse: () => allTiers.first,
    );
  }
}

/// 🎨 Distinct CustomPainter & Flame Art per Achievement Card Style
class _AchievementArtPainter extends CustomPainter {
  final AchievementCardStyle style;
  final Color primary;
  final Color secondary;

  _AchievementArtPainter({
    required this.style,
    required this.primary,
    required this.secondary,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    final p = Paint()
      ..color = primary.withValues(alpha: 0.16)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.6;

    switch (style) {
      case AchievementCardStyle.shield:
        final shield = Path()
          ..moveTo(w * 0.78, h * 0.18)
          ..lineTo(w * 0.92, h * 0.25)
          ..lineTo(w * 0.89, h * 0.62)
          ..lineTo(w * 0.78, h * 0.76)
          ..lineTo(w * 0.67, h * 0.62)
          ..lineTo(w * 0.64, h * 0.25)
          ..close();
        canvas.drawPath(shield, p);
        break;
      case AchievementCardStyle.rings:
        canvas.drawCircle(Offset(w * 0.82, h * 0.30), 18, p);
        canvas.drawCircle(Offset(w * 0.82, h * 0.30), 29, p);
        break;
      case AchievementCardStyle.sunburst:
        final c = Offset(w * 0.82, h * 0.28);
        for (int i = 0; i < 8; i++) {
          final a = (i * math.pi) / 4;
          canvas.drawLine(
            Offset(c.dx + math.cos(a) * 10, c.dy + math.sin(a) * 10),
            Offset(c.dx + math.cos(a) * 26, c.dy + math.sin(a) * 26),
            p,
          );
        }
        break;
      case AchievementCardStyle.diamond:
        final d = Path()
          ..moveTo(w * 0.80, h * 0.15)
          ..lineTo(w * 0.93, h * 0.38)
          ..lineTo(w * 0.80, h * 0.70)
          ..lineTo(w * 0.67, h * 0.38)
          ..close();
        canvas.drawPath(d, p);
        break;
      case AchievementCardStyle.rankCrown:
        final ribbon = Paint()
          ..color = secondary.withValues(alpha: 0.12)
          ..style = PaintingStyle.fill;
        canvas.drawRect(Rect.fromLTWH(w * 0.72, 0, 14, h), ribbon);
        break;
      case AchievementCardStyle.flame:
        break;
    }
  }

  @override
  bool shouldRepaint(covariant _AchievementArtPainter oldDelegate) =>
      oldDelegate.style != style;
}

/// 🔥 Flame Ember Game used specifically for Flame-tier card
class _FlameCardEmberGame extends FlameGame {
  final Color primaryColor;
  final Color secondaryColor;
  final List<_EmberDot> _dots = [];

  _FlameCardEmberGame({
    required this.primaryColor,
    required this.secondaryColor,
  });

  @override
  Color backgroundColor() => Colors.transparent;

  @override
  Future<void> onLoad() async {
    final rng = math.Random(primaryColor.toARGB32());
    for (int i = 0; i < 10; i++) {
      _dots.add(_EmberDot(
        x: rng.nextDouble(),
        y: rng.nextDouble(),
        r: 1.3 + rng.nextDouble() * 1.8,
        speed: 0.14 + rng.nextDouble() * 0.2,
        isSecondary: i % 2 == 0,
      ));
    }
  }

  @override
  void update(double dt) {
    super.update(dt);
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
  final double horizontalPadding;
  final List<({int rank, String monthLabel})> lifetimeRankBadges;

  const PocketMilestoneAchievementCarousel({
    super.key,
    this.currentDay = 1,
    this.previewAllForTesting = false,
    this.horizontalPadding = 16.0,
    this.lifetimeRankBadges = const [],
  });

  @override
  Widget build(BuildContext context) {
    final List<MilestoneAchievementTier> tiers;
    if (previewAllForTesting) {
      tiers = MilestoneAchievementTier.allTiers;
    } else {
      final earned = <MilestoneAchievementTier>[
        for (final t in MilestoneAchievementTier.allTiers)
          if (t.day > 0 && currentDay >= t.day) t,
      ];
      for (final b in lifetimeRankBadges) {
        if (b.rank >= 1 && b.rank <= 10) {
          final isTop3 = b.rank <= 3;
          final rankTheme = PocketTopRankTheme.getThemeForRank(b.rank);
          final medalLabel = b.rank == 1
              ? 'Gold Medal'
              : (b.rank == 2
                  ? 'Silver Medal'
                  : (b.rank == 3 ? 'Bronze Medal' : 'Rank #${b.rank} Medal'));
          earned.add(
            MilestoneAchievementTier(
              day: 0,
              globalRank: b.rank,
              title: 'GLOBAL #${b.rank}',
              subtitle: medalLabel,
              dateLabel: b.monthLabel,
              badge: b.rank == 1
                  ? '🥇'
                  : (b.rank == 2 ? '🥈' : (b.rank == 3 ? '🥉' : '🏅')),
              primary: rankTheme?.primaryColor ??
                  (isTop3
                      ? const Color(0xFFF59E0B)
                      : const Color(0xFF0284C7)),
              secondary: rankTheme?.accentColor ??
                  (isTop3
                      ? const Color(0xFFFFFC00)
                      : const Color(0xFF38BDF8)),
              gradientColors: rankTheme?.gradientColors,
              style: AchievementCardStyle.rankCrown,
              summaryMl:
                  '${b.monthLabel} മാസത്തിൽ Global Rank #${b.rank} മെഡൽ നേടി!',
            ),
          );
        }
      }
      tiers = earned;
    }

    if (tiers.isEmpty) {
      return const SizedBox.shrink();
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.fromLTRB(
              horizontalPadding, 12, horizontalPadding, 8),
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
          height: 112,
          width: double.infinity,
          child: OverflowBox(
            maxWidth: MediaQuery.sizeOf(context).width,
            minWidth: MediaQuery.sizeOf(context).width,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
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
        ),
      ],
    );
  }

  void _showAchievementDetail(
      BuildContext context, MilestoneAchievementTier tier) {
    showDialog(
      context: context,
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 28),
        child: Container(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: tier.gradientColors ??
                  [
                    const Color(0xFF0D1322),
                    Color.lerp(const Color(0xFF0D1322), tier.primary, 0.28)!,
                  ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: tier.secondary.withValues(alpha: 0.75),
              width: 1.4,
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(tier.badge, style: const TextStyle(fontSize: 40)),
              const SizedBox(height: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(10),
                  border:
                      Border.all(color: tier.secondary.withValues(alpha: 0.5)),
                ),
                child: Text(
                  tier.title,
                  style: GoogleFonts.outfit(
                    color: tier.secondary,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.6,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                tier.subtitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                tier.summaryMl,
                textAlign: TextAlign.center,
                style: GoogleFonts.notoSansMalayalam(
                  color: Colors.white.withValues(alpha: 0.85),
                  fontSize: 13,
                  height: 1.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: tier.secondary,
                    foregroundColor: Colors.black,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () => Navigator.pop(ctx),
                  child: Text(
                    'ശരി',
                    style: GoogleFonts.notoSansMalayalam(
                      fontWeight: FontWeight.w900,
                      fontSize: 13.5,
                    ),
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

class PocketMilestoneAchievementCard extends StatelessWidget {
  final MilestoneAchievementTier tier;
  final bool isUnlocked;
  final VoidCallback? onTap;

  const PocketMilestoneAchievementCard({
    super.key,
    required this.tier,
    required this.isUnlocked,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 104,
      child: _GrandAchievementCard(
        tier: tier,
        isUnlocked: isUnlocked,
        onTap: onTap ?? () {},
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
        width: 168,
        clipBehavior: Clip.antiAlias,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: tier.gradientColors != null && isUnlocked
                ? tier.gradientColors!
                : [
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
            if (isUnlocked && tier.style == AchievementCardStyle.flame)
              Positioned.fill(
                child: IgnorePointer(
                  child: GameWidget(
                    game: _FlameCardEmberGame(
                      primaryColor: tier.primary,
                      secondaryColor: tier.secondary,
                    ),
                  ),
                ),
              )
            else
              Positioned.fill(
                child: CustomPaint(
                  painter: _AchievementArtPainter(
                    style: tier.style,
                    primary: tier.primary,
                    secondary: tier.secondary,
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
                      Flexible(
                        child: Container(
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
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.outfit(
                              color: tier.secondary,
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        isUnlocked ? tier.badge : '🔒',
                        style: const TextStyle(fontSize: 16),
                      ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (tier.dateLabel.isNotEmpty) ...[
                        Text(
                          tier.dateLabel,
                          style: GoogleFonts.outfit(
                            color: tier.secondary.withValues(alpha: 0.9),
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                          ),
                          maxLines: 1,
                        ),
                        const SizedBox(height: 1),
                      ],
                      Text(
                        tier.subtitle,
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w800,
                        ),
                        maxLines: 1,
                      ),
                    ],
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

/// ⚔️ 80%-Pass Milestone Attack Exam (21, 30, 60, 75 Days)
class PocketMilestoneAttackExamPage extends StatefulWidget {
  final int milestoneDay;
  final VoidCallback onPassed;

  const PocketMilestoneAttackExamPage({
    super.key,
    required this.milestoneDay,
    required this.onPassed,
  });

  static Future<void> open(
    BuildContext context, {
    required int milestoneDay,
    required VoidCallback onPassed,
  }) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => PocketMilestoneAttackExamPage(
          milestoneDay: milestoneDay,
          onPassed: onPassed,
        ),
      ),
    );
  }

  @override
  State<PocketMilestoneAttackExamPage> createState() =>
      _PocketMilestoneAttackExamPageState();
}

class _PocketMilestoneAttackExamPageState
    extends State<PocketMilestoneAttackExamPage> {
  final Map<int, int> _picked = {};
  bool _submitted = false;

  List<({String q, List<String> opts, int ans})> get _questions {
    const bank = <({String q, List<String> opts, int ans})>[
      (q: '1. "___ she work in Kochi?"', opts: ['Does', 'Do', 'Is', 'Are'], ans: 0),
      (q: '2. "Meet me ___ 7 AM."', opts: ['at', 'on', 'in', 'to'], ans: 0),
      (q: '3. "My birthday is ___ Monday."', opts: ['on', 'at', 'in', 'by'], ans: 0),
      (q: '4. "I live ___ Kerala."', opts: ['in', 'at', 'on', 'to'], ans: 0),
      (q: '5. "I didn\'t ___ there yesterday."', opts: ['go', 'went', 'gone', 'going'], ans: 0),
      (q: '6. "___ you finish the task?"', opts: ['Did', 'Does', 'Are', 'Has'], ans: 0),
      (q: '7. "They ___ practicing right now."', opts: ['are', 'is', 'am', 'do'], ans: 0),
      (q: '8. "___ you please help me?" (Polite)', opts: ['Could', 'Do', 'Are', 'Did'], ans: 0),
      (q: '9. "You ___ practice daily to improve."', opts: ['should', 'did', 'are', 'was'], ans: 0),
      (q: '10. "She has ___ her homework."', opts: ['completed', 'complete', 'completing', 'completes'], ans: 0),
      (q: '11. "I have waited ___ 2 hours."', opts: ['for', 'since', 'at', 'on'], ans: 0),
      (q: '12. "He has been here ___ 8 AM."', opts: ['since', 'for', 'from', 'at'], ans: 0),
      (q: '13. "I was tired, ___ I practiced."', opts: ['but', 'because', 'or', 'unless'], ans: 0),
      (q: '14. "I am going ___ start a new job."', opts: ['to', 'for', 'at', 'in'], ans: 0),
      (q: '15. "Tickets are sold ___ ₹100."', opts: ['at', 'on', 'in', 'by'], ans: 0),
      (q: '16. "The book is ___ the table."', opts: ['on', 'in', 'at', 'to'], ans: 0),
      (q: '17. "___ is your favorite subject?"', opts: ['What', 'Who', 'Where', 'When'], ans: 0),
      (q: '18. "He ___ not know the answer."', opts: ['does', 'do', 'is', 'are'], ans: 0),
      (q: '19. "I ___ ready for the challenge!"', opts: ['am', 'is', 'are', 'do'], ans: 0),
      (q: '20. "___ books on that shelf are mine."', opts: ['Those', 'This', 'That', 'It'], ans: 0),
      (q: '21. "Every mistake is a step to ___."', opts: ['fluency', 'fail', 'stop', 'fear'], ans: 0),
    ];
    return bank;
  }

  @override
  Widget build(BuildContext context) {
    final qs = _questions;
    final score = qs
        .asMap()
        .entries
        .where((e) => _picked[e.key] == e.value.ans)
        .length;
    final pct = ((score / qs.length) * 100).round();
    final passed = pct >= 80;

    return Scaffold(
      backgroundColor: const Color(0xFF0A0F1D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F1629),
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        title: Text(
          '⚔️ ${widget.milestoneDay} Days Exam (80% Pass)',
          style: GoogleFonts.outfit(
            color: const Color(0xFFFFD700),
            fontWeight: FontWeight.w900,
            fontSize: 16,
          ),
        ),
      ),
      body: Column(
        children: [
          if (_submitted)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              color: passed
                  ? Colors.green.withValues(alpha: 0.25)
                  : Colors.red.withValues(alpha: 0.25),
              child: Text(
                passed
                    ? '🏆 PASSED! $score/${qs.length} ($pct%) — Achievement Card & Next Track Unlocked!'
                    : '❌ Score: $score/${qs.length} ($pct%) — Need 80% to pass. Review & retry!',
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  color: passed ? Colors.greenAccent : Colors.redAccent,
                  fontWeight: FontWeight.w900,
                  fontSize: 13.5,
                ),
              ),
            ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
              itemCount: qs.length,
              itemBuilder: (context, idx) {
                final item = qs[idx];
                final sel = _picked[idx];
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: const Color(0xFF13192B),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.q,
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...List.generate(item.opts.length, (oIdx) {
                        final isSel = sel == oIdx;
                        final isCorr = oIdx == item.ans;
                        Color border = isSel ? const Color(0xFFFFD700) : Colors.white12;
                        Color bg = isSel
                            ? const Color(0xFFFFD700).withValues(alpha: 0.15)
                            : const Color(0xFF1A2238);
                        if (_submitted) {
                          if (isCorr) {
                            border = Colors.greenAccent;
                            bg = Colors.green.withValues(alpha: 0.22);
                          } else if (isSel) {
                            border = Colors.redAccent;
                            bg = Colors.red.withValues(alpha: 0.22);
                          }
                        }
                        return GestureDetector(
                          onTap: _submitted
                              ? null
                              : () {
                                  HapticFeedback.selectionClick();
                                  setState(() => _picked[idx] = oIdx);
                                },
                          child: Container(
                            width: double.infinity,
                            margin: const EdgeInsets.only(bottom: 6),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 9),
                            decoration: BoxDecoration(
                              color: bg,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: border),
                            ),
                            child: Text(
                              item.opts[oIdx],
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 12.5,
                              ),
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFD700),
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  if (!_submitted) {
                    setState(() => _submitted = true);
                    if (passed) widget.onPassed();
                  } else if (passed) {
                    Navigator.pop(context);
                  } else {
                    setState(() {
                      _picked.clear();
                      _submitted = false;
                    });
                  }
                },
                child: Text(
                  !_submitted
                      ? '⚔️ Submit ${widget.milestoneDay}-Day Attack Exam (${_picked.length}/${qs.length})'
                      : (passed ? 'Claim Achievement & Continue →' : 'Retry Exam 🔄'),
                  style: GoogleFonts.outfit(fontWeight: FontWeight.w900),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
