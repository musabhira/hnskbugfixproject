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

/// Minimal Scrapbook Story-Card style "Today's Global Rank" Top 10 Card
/// Uses the signature Kraft paper texture + cream notebook card + PocketTopRankTheme colors (1-10).
class PresidentTop10GraphCard extends StatefulWidget {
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
  State<PresidentTop10GraphCard> createState() =>
      _PresidentTop10GraphCardState();
}

class _PresidentTop10GraphCardState extends State<PresidentTop10GraphCard> {
  List<PresidentTop10Entry>? _liveEntries;

  @override
  void initState() {
    super.initState();
    _fetchLiveTop10();
  }

  Future<void> _fetchLiveTop10() async {
    try {
      final ranked = await PocketRankingService.fetchGlobalLeaderboard(
        limit: 20,
        forceRefresh: true,
      );
      if (!mounted || ranked.isEmpty) return;
      final live = <PresidentTop10Entry>[];
      for (int i = 0; i < ranked.length && i < 10; i++) {
        live.add(PresidentTop10Entry.fromRankedUser(ranked[i], i + 1));
      }
      setState(() => _liveEntries = live);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final top10 = (_liveEntries ?? widget.entries).take(10).toList();
    final int maxScore = top10.isNotEmpty
        ? top10
            .map((e) => e.pocketScore)
            .reduce((a, b) => a > b ? a : b)
            .clamp(1, 999999999)
        : 1;
    final rank1Theme = PocketTopRankTheme.getThemeForRank(1)!;

    return Container(
      width: double.infinity,
      height: double.infinity,
      color: const Color(0xFFDFCFB7),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CustomPaint(painter: _Top10KraftPaperTexturePainter()),
          SafeArea(
            child: Padding(
              padding:
                  widget.padding ?? const EdgeInsets.fromLTRB(14, 62, 14, 78),
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFDF9),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.16),
                      blurRadius: 14,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Stack(
                  children: [
                    // Notebook binder holes (Story Card aesthetic)
                    Positioned(
                      left: 6,
                      top: 14,
                      bottom: 14,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: List.generate(
                          12,
                          (_) => Container(
                            width: 7,
                            height: 7,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFFE2E8F0),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(22, 12, 12, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Minimal Single-Line Header (never overflows)
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: Text(
                              "Today's Global Rank",
                              style: GoogleFonts.outfit(
                                color: const Color(0xFF1E293B),
                                fontSize: 18,
                                fontWeight: FontWeight.w900,
                                letterSpacing: -0.2,
                              ),
                            ),
                          ),
                          const SizedBox(height: 6),
                          Container(
                            height: 1.2,
                            color: const Color(0xFFE2E8F0),
                          ),
                          const SizedBox(height: 6),

                          // 10 Clean Stepped Rows (Rank + Bar with Name & Score below Name)
                          Expanded(
                            child: top10.isEmpty
                                ? Center(
                                    child: Text(
                                      'Loading...',
                                      style: GoogleFonts.inter(
                                          color: const Color(0xFF64748B)),
                                    ),
                                  )
                                : Column(
                                    children:
                                        List.generate(top10.length, (index) {
                                      final entry = top10[index];
                                      final rank = entry.globalRank;
                                      final theme =
                                          PocketTopRankTheme.getThemeForRank(
                                                  rank) ??
                                              rank1Theme;
                                      final ratio = (entry.pocketScore /
                                              maxScore)
                                          .clamp(0.55, 1.0);
                                      final isFirst = rank == 1;

                                      return Expanded(
                                        child: Padding(
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 2.2),
                                          child: GestureDetector(
                                            onTap: () {
                                              HapticFeedback.selectionClick();
                                              widget.onUserTap?.call(entry);
                                            },
                                            child: Row(
                                              children: [
                                                // Rank Holding Number (1..10)
                                                Container(
                                                  width: 26,
                                                  height: double.infinity,
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                    color: isFirst
                                                        ? rank1Theme.accentColor
                                                        : theme.gradientColors[
                                                            1],
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            7),
                                                  ),
                                                  child: Text(
                                                    '$rank',
                                                    style: GoogleFonts.outfit(
                                                      color: isFirst
                                                          ? Colors.black
                                                          : Colors.white,
                                                      fontSize: 11.5,
                                                      fontWeight:
                                                          FontWeight.w900,
                                                    ),
                                                  ),
                                                ),
                                                const SizedBox(width: 6),
                                                // Stepped Colored Bar with Name + Pocket Score stacked below
                                                Expanded(
                                                  child: LayoutBuilder(
                                                    builder:
                                                        (ctx, constraints) {
                                                      final barWidth =
                                                          (constraints.maxWidth *
                                                                  ratio)
                                                              .clamp(
                                                        constraints.maxWidth *
                                                            0.58,
                                                        constraints.maxWidth,
                                                      );
                                                      return Align(
                                                        alignment:
                                                            Alignment.centerLeft,
                                                        child: Container(
                                                          width: barWidth,
                                                          height:
                                                              double.infinity,
                                                          padding:
                                                              const EdgeInsets
                                                                  .symmetric(
                                                            horizontal: 9,
                                                            vertical: 2,
                                                          ),
                                                          decoration:
                                                              BoxDecoration(
                                                            gradient:
                                                                LinearGradient(
                                                              begin: Alignment
                                                                  .centerLeft,
                                                              end: Alignment
                                                                  .centerRight,
                                                              colors: [
                                                                theme
                                                                    .gradientColors[
                                                                        1],
                                                                theme
                                                                    .primaryColor,
                                                              ],
                                                            ),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        8),
                                                            border: isFirst
                                                                ? Border.all(
                                                                    color: rank1Theme
                                                                        .accentColor,
                                                                    width: 1.2,
                                                                  )
                                                                : null,
                                                          ),
                                                          child: FittedBox(
                                                            fit: BoxFit
                                                                .scaleDown,
                                                            alignment: Alignment
                                                                .centerLeft,
                                                            child: Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              mainAxisSize:
                                                                  MainAxisSize
                                                                      .min,
                                                              children: [
                                                                Text(
                                                                  entry.name,
                                                                  maxLines: 1,
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                  style: GoogleFonts
                                                                      .outfit(
                                                                    color: Colors
                                                                        .white,
                                                                    fontSize:
                                                                        11.5,
                                                                    height:
                                                                        1.05,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w800,
                                                                  ),
                                                                ),
                                                                Text(
                                                                  '${entry.pocketScore} PS',
                                                                  maxLines: 1,
                                                                  style: GoogleFonts
                                                                      .inter(
                                                                    color: isFirst
                                                                        ? rank1Theme
                                                                            .accentColor
                                                                        : Colors
                                                                            .white
                                                                            .withValues(alpha: 0.90),
                                                                    fontSize:
                                                                        9.5,
                                                                    height: 1.1,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w700,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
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
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Top10KraftPaperTexturePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFF7A5C3D).withValues(alpha: 0.05)
      ..strokeWidth = 1;

    const spacing = 28.0;
    for (double x = 4; x < size.width; x += spacing) {
      for (double y = 6; y < size.height; y += spacing) {
        final offset = (x * 7 + y * 13) % 9;
        canvas.drawCircle(Offset(x + offset, y + (offset / 2)), 0.7, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
