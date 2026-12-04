import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_ranking_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_top_rank_theme.dart';

/// Lightweight serializable entry for President's Daily Global Rank Top 10 Vibes
class PresidentTop10Entry {
  final String userId;
  final String name;
  final String? avatarUrl;
  final int pocketScore;
  final int globalRank;
  final int level;
  final bool isVip;
  final bool isVerified;

  const PresidentTop10Entry({
    required this.userId,
    required this.name,
    this.avatarUrl,
    required this.pocketScore,
    required this.globalRank,
    this.level = 1,
    this.isVip = false,
    this.isVerified = false,
  });

  factory PresidentTop10Entry.fromRankedUser(PocketRankedUser u, int rank) {
    return PresidentTop10Entry(
      userId: u.userId,
      name: u.name,
      avatarUrl: u.profileImageUrl,
      pocketScore: u.pocketScore,
      globalRank: rank,
      level: u.level,
      isVip: u.isVip,
      isVerified: u.isVerified,
    );
  }

  factory PresidentTop10Entry.fromMap(
      Map<String, dynamic> map, int fallbackRank) {
    return PresidentTop10Entry(
      userId: map['user_id']?.toString() ?? '',
      name: map['name']?.toString() ?? 'Player',
      avatarUrl: map['avatar_url']?.toString(),
      pocketScore: (map['pocket_score'] as num?)?.toInt() ?? 0,
      globalRank: (map['global_rank'] as num?)?.toInt() ?? fallbackRank,
      level: (map['level'] as num?)?.toInt() ?? 1,
      isVip: map['is_vip'] == true,
      isVerified: map['is_verified'] == true,
    );
  }

  Map<String, dynamic> toMap() => {
        'user_id': userId,
        'name': name,
        'avatar_url': avatarUrl,
        'pocket_score': pocketScore,
        'global_rank': globalRank,
        'level': level,
        'is_vip': isVip,
        'is_verified': isVerified,
      };

  static List<PresidentTop10Entry> parseList(dynamic raw) {
    if (raw is! List) return const [];
    final List<PresidentTop10Entry> out = [];
    for (int i = 0; i < raw.length; i++) {
      final item = raw[i];
      if (item is Map) {
        out.add(PresidentTop10Entry.fromMap(
            Map<String, dynamic>.from(item), i + 1));
      }
    }
    return out;
  }
}

/// Spotify Recap 2026-inspired "TODAY'S GLOBAL RANK TOP 10" Stepped Bar Graph Card
/// Uses official PocketTopRankTheme colors (Ranks 1-10) from Main Profile Widget.
class PresidentTop10GraphCard extends StatelessWidget {
  final List<PresidentTop10Entry> entries;
  final ValueChanged<PresidentTop10Entry>? onUserTap;
  final EdgeInsetsGeometry? padding;

  const PresidentTop10GraphCard({
    super.key,
    required this.entries,
    this.onUserTap,
    this.padding,
  });

  @override
  Widget build(BuildContext context) {
    final top10 = entries.take(10).toList();
    final int maxScore = top10.isNotEmpty
        ? top10
            .map((e) => e.pocketScore)
            .reduce((a, b) => a > b ? a : b)
            .clamp(1, 999999999)
        : 1;
    final rank1Theme = PocketTopRankTheme.getThemeForRank(1)!;
    final now = DateTime.now();
    final dateStr =
        '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}';

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: rank1Theme.gradientColors,
        ),
      ),
      child: Stack(
        children: [
          // Editorial Recap ambient glow & subtle decorative rings
          Positioned(
            top: -70,
            right: -60,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    rank1Theme.primaryColor.withValues(alpha: 0.34),
                    rank1Theme.primaryColor.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -90,
            left: -70,
            child: Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    rank1Theme.accentColor.withValues(alpha: 0.18),
                    rank1Theme.accentColor.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: padding ?? const EdgeInsets.fromLTRB(16, 66, 16, 84),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Editorial Header Row
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: rank1Theme.accentColor.withValues(alpha: 0.7),
                            width: 1,
                          ),
                        ),
                        child: Text(
                          'PRESIDENT DAILY • $dateStr',
                          style: GoogleFonts.outfit(
                            color: rank1Theme.accentColor,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 9, vertical: 4),
                        decoration: BoxDecoration(
                          color: rank1Theme.accentColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'LIVE',
                          style: GoogleFonts.outfit(
                            color: Colors.black,
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "TODAY'S GLOBAL RANK",
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 22,
                      height: 1.05,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Top 10 Pocket Score Leaders • Tap name to attack/visit',
                    style: GoogleFonts.inter(
                      color: rank1Theme.secondaryTextColor.withValues(alpha: 0.85),
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 10 Stepped Horizontal Bar Rows (no avatar icons, per-rank theme colors)
                  Expanded(
                    child: top10.isEmpty
                        ? Center(
                            child: Text(
                              'Loading Global Rank Top 10...',
                              style: GoogleFonts.inter(color: Colors.white70),
                            ),
                          )
                        : Column(
                            children: List.generate(top10.length, (index) {
                              final entry = top10[index];
                              final rank = entry.globalRank;
                              final theme =
                                  PocketTopRankTheme.getThemeForRank(rank) ??
                                      rank1Theme;
                              final ratio = (entry.pocketScore / maxScore)
                                  .clamp(0.42, 1.0);
                              final isFirst = rank == 1;

                              return Expanded(
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 3),
                                  child: GestureDetector(
                                    onTap: () {
                                      HapticFeedback.selectionClick();
                                      onUserTap?.call(entry);
                                    },
                                    child: Row(
                                      children: [
                                        // Crisp Rank Number Pill
                                        Container(
                                          width: 30,
                                          height: double.infinity,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: isFirst
                                                ? rank1Theme.accentColor
                                                : theme.primaryColor
                                                    .withValues(alpha: 0.22),
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            border: Border.all(
                                              color: isFirst
                                                  ? rank1Theme.accentColor
                                                  : theme.borderColor
                                                      .withValues(alpha: 0.7),
                                              width: 1.1,
                                            ),
                                          ),
                                          child: Text(
                                            '$rank',
                                            style: GoogleFonts.outfit(
                                              color: isFirst
                                                  ? Colors.black
                                                  : Colors.white,
                                              fontSize: 12.5,
                                              fontWeight: FontWeight.w900,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        // Stepped Bar using that rank's official PocketTopRankTheme colors
                                        Expanded(
                                          child: LayoutBuilder(
                                            builder: (ctx, constraints) {
                                              final barWidth =
                                                  (constraints.maxWidth * ratio)
                                                      .clamp(
                                                          constraints.maxWidth *
                                                              0.52,
                                                          constraints.maxWidth);
                                              return Align(
                                                alignment: Alignment.centerLeft,
                                                child: Container(
                                                  width: barWidth,
                                                  height: double.infinity,
                                                  padding: const EdgeInsets
                                                      .symmetric(horizontal: 12),
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      begin:
                                                          Alignment.centerLeft,
                                                      end:
                                                          Alignment.centerRight,
                                                      colors: [
                                                        theme.gradientColors[1],
                                                        theme.primaryColor
                                                            .withValues(
                                                                alpha: 0.85),
                                                      ],
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            11),
                                                    border: Border.all(
                                                      color: isFirst
                                                          ? rank1Theme
                                                              .accentColor
                                                          : theme.borderColor
                                                              .withValues(
                                                                  alpha: 0.75),
                                                      width: isFirst ? 1.4 : 1.0,
                                                    ),
                                                    boxShadow: [
                                                      BoxShadow(
                                                        color: theme
                                                            .primaryColor
                                                            .withValues(
                                                                alpha: isFirst
                                                                    ? 0.35
                                                                    : 0.15),
                                                        blurRadius:
                                                            isFirst ? 12 : 6,
                                                        offset:
                                                            const Offset(0, 2),
                                                      ),
                                                    ],
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      Expanded(
                                                        child: Text(
                                                          entry.name,
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: GoogleFonts
                                                              .outfit(
                                                            color: Colors.white,
                                                            fontSize: 12.5,
                                                            fontWeight:
                                                                FontWeight.w800,
                                                          ),
                                                        ),
                                                      ),
                                                      const SizedBox(width: 8),
                                                      Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                          horizontal: 7,
                                                          vertical: 2,
                                                        ),
                                                        decoration:
                                                            BoxDecoration(
                                                          color: Colors.black
                                                              .withValues(
                                                                  alpha: 0.28),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(8),
                                                        ),
                                                        child: Text(
                                                          '${entry.pocketScore} PS',
                                                          style: GoogleFonts
                                                              .outfit(
                                                            color: isFirst
                                                                ? rank1Theme
                                                                    .accentColor
                                                                : Colors.white,
                                                            fontSize: 11,
                                                            fontWeight:
                                                                FontWeight.w900,
                                                          ),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              );
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
