import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_ranking_service.dart';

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

  factory PresidentTop10Entry.fromMap(Map<String, dynamic> map, int fallbackRank) {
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

  /// Official Global Rank #1 Sovereign Gold color & step gradient
  static const Color rank1Primary = Color(0xFFFFD700);
  static const Color rank1Accent = Color(0xFFF59E0B);

  Color _barColorForRank(int rank) {
    if (rank == 1) return const Color(0xFFFFD700);
    if (rank == 2) return const Color(0xFFFBBF24);
    if (rank == 3) return const Color(0xFFF59E0B);
    if (rank <= 5) return const Color(0xFFD97706);
    return const Color(0xFFB45309);
  }

  @override
  Widget build(BuildContext context) {
    final top10 = entries.take(10).toList();
    final int maxScore = top10.isNotEmpty
        ? top10
            .map((e) => e.pocketScore)
            .reduce((a, b) => a > b ? a : b)
            .clamp(1, 999999999)
        : 1;
    final now = DateTime.now();
    final dateStr =
        '${now.day.toString().padLeft(2, '0')}/${now.month.toString().padLeft(2, '0')}/${now.year}';

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF090B10),
            Color(0xFF14110A),
            Color(0xFF0A0E17),
          ],
        ),
      ),
      child: Stack(
        children: [
          // Spotify-Recap style ambient Gold radial glow
          Positioned(
            top: -80,
            right: -60,
            child: Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    rank1Primary.withValues(alpha: 0.24),
                    rank1Primary.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: -90,
            left: -70,
            child: Container(
              width: 260,
              height: 260,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    rank1Accent.withValues(alpha: 0.16),
                    rank1Accent.withValues(alpha: 0.0),
                  ],
                ),
              ),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: padding ??
                  const EdgeInsets.fromLTRB(16, 68, 16, 86),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Top Recap Header Pill
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: rank1Primary.withValues(alpha: 0.16),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: rank1Primary.withValues(alpha: 0.65),
                              width: 1),
                        ),
                        child: Text(
                          'PRESIDENT RECAP • $dateStr',
                          style: GoogleFonts.outfit(
                            color: rank1Primary,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.0,
                          ),
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.08),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          'TOP 10',
                          style: GoogleFonts.outfit(
                            color: Colors.white70,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    "TODAY'S GLOBAL\nRANK TOP 10",
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 23,
                      height: 1.05,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.4,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Pocket Score leaders • Tap any ranker to view profile',
                    style: GoogleFonts.inter(
                      color: Colors.white60,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // 10 Stepped Graph Rows
                  Expanded(
                    child: top10.isEmpty
                        ? Center(
                            child: Text(
                              'Loading Global Rank Top 10...',
                              style: GoogleFonts.inter(color: Colors.white60),
                            ),
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: List.generate(top10.length, (index) {
                              final entry = top10[index];
                              final rank = entry.globalRank;
                              final ratio = (entry.pocketScore / maxScore)
                                  .clamp(0.28, 1.0);
                              final barColor = _barColorForRank(rank);
                              final isFirst = rank == 1;

                              return Expanded(
                                child: Padding(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 2.5),
                                  child: GestureDetector(
                                    onTap: () {
                                      HapticFeedback.selectionClick();
                                      onUserTap?.call(entry);
                                    },
                                    child: Row(
                                      children: [
                                        // Rank Holding Badge (1..10)
                                        Container(
                                          width: 26,
                                          height: 26,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                            color: isFirst
                                                ? rank1Primary
                                                : Colors.white
                                                    .withValues(alpha: 0.08),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            border: Border.all(
                                              color: isFirst
                                                  ? rank1Primary
                                                  : Colors.white12,
                                            ),
                                          ),
                                          child: Text(
                                            '$rank',
                                            style: GoogleFonts.outfit(
                                              color: isFirst
                                                  ? Colors.black
                                                  : Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w900,
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 8),
                                        // Stepped Horizontal Bar with Avatar, Name & Pocket Score inside
                                        Expanded(
                                          child: LayoutBuilder(
                                            builder: (ctx, constraints) {
                                              final barWidth =
                                                  (constraints.maxWidth * ratio)
                                                      .clamp(
                                                          constraints.maxWidth *
                                                              0.48,
                                                          constraints.maxWidth);
                                              return Align(
                                                alignment: Alignment.centerLeft,
                                                child: Container(
                                                  width: barWidth,
                                                  height: double.infinity,
                                                  padding: const EdgeInsets
                                                      .symmetric(horizontal: 8),
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        barColor,
                                                        barColor.withValues(
                                                            alpha: 0.62),
                                                      ],
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    boxShadow: isFirst
                                                        ? [
                                                            BoxShadow(
                                                              color: rank1Primary
                                                                  .withValues(
                                                                      alpha:
                                                                          0.35),
                                                              blurRadius: 10,
                                                              offset:
                                                                  const Offset(
                                                                      0, 2),
                                                            )
                                                          ]
                                                        : null,
                                                  ),
                                                  child: Row(
                                                    children: [
                                                      _MiniAvatar(
                                                        url: entry.avatarUrl,
                                                        name: entry.name,
                                                        radius: 10,
                                                      ),
                                                      const SizedBox(width: 6),
                                                      Expanded(
                                                        child: Text(
                                                          entry.name,
                                                          maxLines: 1,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          style: GoogleFonts
                                                              .outfit(
                                                            color: isFirst
                                                                ? Colors.black
                                                                : Colors.white,
                                                            fontSize: 12,
                                                            fontWeight:
                                                                FontWeight.w800,
                                                          ),
                                                        ),
                                                      ),
                                                      const SizedBox(width: 6),
                                                      Text(
                                                        '${entry.pocketScore} PS',
                                                        style:
                                                            GoogleFonts.outfit(
                                                          color: isFirst
                                                              ? Colors.black87
                                                              : Colors.white
                                                                  .withValues(
                                                                      alpha:
                                                                          0.95),
                                                          fontSize: 11,
                                                          fontWeight:
                                                              FontWeight.w900,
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

/// Minimal Instagram-Style Follow / Profile Cards for Top 5 Global Rankers
class PresidentTopProfilesCard extends StatelessWidget {
  final List<PresidentTop10Entry> entries;
  final ValueChanged<PresidentTop10Entry>? onUserTap;

  const PresidentTopProfilesCard({
    super.key,
    required this.entries,
    this.onUserTap,
  });

  @override
  Widget build(BuildContext context) {
    final top5 = entries.take(5).toList();
    final first = top5.isNotEmpty ? top5.first : null;
    final rest = top5.length > 1 ? top5.sublist(1) : <PresidentTop10Entry>[];

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFF8FAFC),
            Color(0xFFEFF3F8),
          ],
        ),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 70, 16, 92),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Minimal Header
              Row(
                children: [
                  Text(
                    'GLOBAL RANK LEADERS',
                    style: GoogleFonts.outfit(
                      color: const Color(0xFF0F172A),
                      fontSize: 18,
                      fontWeight: FontWeight.w900,
                      letterSpacing: -0.2,
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F172A),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      'TOP ${top5.length}',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFFFFD700),
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                'Tap any profile card to visit & challenge',
                style: GoogleFonts.inter(
                  color: const Color(0xFF64748B),
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 12),

              // Featured Rank #1 Minimal Instagram Follow Card
              if (first != null)
                _MinimalFollowCard(
                  entry: first,
                  isFeatured: true,
                  onTap: () {
                    HapticFeedback.selectionClick();
                    onUserTap?.call(first);
                  },
                ),

              if (rest.isNotEmpty) const SizedBox(height: 10),

              // Ranks #2 - #5 in clean 2x2 Minimal Grid
              if (rest.isNotEmpty)
                Expanded(
                  child: GridView.builder(
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 0.88,
                    ),
                    itemCount: rest.length,
                    itemBuilder: (_, idx) {
                      final e = rest[idx];
                      return _MinimalFollowCard(
                        entry: e,
                        isFeatured: false,
                        onTap: () {
                          HapticFeedback.selectionClick();
                          onUserTap?.call(e);
                        },
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MinimalFollowCard extends StatelessWidget {
  final PresidentTop10Entry entry;
  final bool isFeatured;
  final VoidCallback onTap;

  const _MinimalFollowCard({
    required this.entry,
    required this.isFeatured,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isFirst = entry.globalRank == 1;
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: EdgeInsets.symmetric(
            horizontal: isFeatured ? 14 : 10,
            vertical: isFeatured ? 12 : 10,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isFirst
                  ? const Color(0xFFFFD700)
                  : const Color(0xFFE2E8F0),
              width: isFirst ? 1.6 : 1.0,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.04),
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: isFeatured
              ? Row(
                  children: [
                    _MiniAvatar(
                      url: entry.avatarUrl,
                      name: entry.name,
                      radius: 24,
                      borderColor: const Color(0xFFFFD700),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 7, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFFBEB),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                  color: const Color(0xFFFDE68A)),
                            ),
                            child: Text(
                              'GLOBAL RANK #1',
                              style: GoogleFonts.outfit(
                                color: const Color(0xFFB45309),
                                fontSize: 9.5,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            entry.name,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.outfit(
                              color: const Color(0xFF0F172A),
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            '${entry.pocketScore} Pocket Score',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF64748B),
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0095F6),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        'Profile',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                )
              : Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'GLOBAL RANK #${entry.globalRank}',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFF334155),
                          fontSize: 9.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    _MiniAvatar(
                      url: entry.avatarUrl,
                      name: entry.name,
                      radius: 22,
                    ),
                    const SizedBox(height: 7),
                    Text(
                      entry.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.outfit(
                        color: const Color(0xFF0F172A),
                        fontSize: 13,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '${entry.pocketScore} PS',
                      style: GoogleFonts.inter(
                        color: const Color(0xFF64748B),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 6),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFF0095F6),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'View Profile',
                        style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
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

class _MiniAvatar extends StatelessWidget {
  final String? url;
  final String name;
  final double radius;
  final Color? borderColor;

  const _MiniAvatar({
    required this.url,
    required this.name,
    required this.radius,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final hasUrl = url != null && url!.trim().isNotEmpty;
    final initial = name.trim().isNotEmpty ? name.trim()[0].toUpperCase() : 'P';
    return Container(
      width: radius * 2,
      height: radius * 2,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: const Color(0xFF1E293B),
        border: borderColor != null
            ? Border.all(color: borderColor!, width: 1.5)
            : null,
      ),
      clipBehavior: Clip.antiAlias,
      child: hasUrl
          ? CachedNetworkImage(
              imageUrl: url!,
              fit: BoxFit.cover,
              errorWidget: (_, __, ___) => Center(
                child: Text(
                  initial,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: radius * 0.85,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            )
          : Center(
              child: Text(
                initial,
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: radius * 0.85,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
    );
  }
}
