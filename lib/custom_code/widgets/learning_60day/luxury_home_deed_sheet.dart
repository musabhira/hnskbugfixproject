import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/luxury_home_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/painters/luxury_home_painter.dart';

class LuxuryHomeDeedSheet extends StatefulWidget {
  final LuxuryHomeModel home;
  final bool allowBuy;
  final bool allowAttack;
  final Future<void> Function(LuxuryHomeModel home)? onBuyTap;
  final VoidCallback? onAttackTap;
  final void Function(String userId, String userName)? onOpenUserProfile;

  const LuxuryHomeDeedSheet({
    super.key,
    required this.home,
    this.allowBuy = true,
    this.allowAttack = true,
    this.onBuyTap,
    this.onAttackTap,
    this.onOpenUserProfile,
  });

  static Future<void> show(
    BuildContext context, {
    required LuxuryHomeModel home,
    bool allowBuy = true,
    bool allowAttack = true,
    Future<void> Function(LuxuryHomeModel home)? onBuyTap,
    VoidCallback? onAttackTap,
    void Function(String userId, String userName)? onOpenUserProfile,
  }) {
    HapticFeedback.mediumImpact();
    return showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => LuxuryHomeDeedSheet(
        home: home,
        allowBuy: allowBuy,
        allowAttack: allowAttack,
        onBuyTap: onBuyTap,
        onAttackTap: onAttackTap,
        onOpenUserProfile: onOpenUserProfile,
      ),
    );
  }

  @override
  State<LuxuryHomeDeedSheet> createState() => _LuxuryHomeDeedSheetState();
}

class _LuxuryHomeDeedSheetState extends State<LuxuryHomeDeedSheet> {
  late LuxuryHomeModel _home;
  List<LuxuryHomeDeedModel> _deeds = [];
  bool _loading = true;
  bool _buying = false;

  @override
  void initState() {
    super.initState();
    _home = widget.home;
    _loadDeeds();
  }

  Future<void> _loadDeeds() async {
    setState(() => _loading = true);
    final deeds = await LuxuryHomeService.instance.fetchDeedsForHome(_home.id);
    if (!mounted) return;
    setState(() {
      _deeds = deeds;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final myUid = SupaFlow.client.auth.currentUser?.id ?? '';
    final isMine = myUid.isNotEmpty && _home.currentOwnerId == myUid;

    return DraggableScrollableSheet(
      initialChildSize: 0.66,
      minChildSize: 0.45,
      maxChildSize: 0.90,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Color(0xFF0B1120),
            borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
            border: Border(
              top: BorderSide(color: Color(0xFFF59E0B), width: 1.2),
            ),
          ),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              // Minimal Header
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 12, 18, 10),
                child: Row(
                  children: [
                    SizedBox(
                      width: 42,
                      height: 42,
                      child: LuxuryHomeArtworkWidget(slug: _home.slug),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _home.name,
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 17,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          Text(
                            '🪙 ${_home.currentPricePs} PS  •  ⚔️ +${_home.extraQuestions} Qs',
                            style: GoogleFonts.inter(
                              color: const Color(0xFFFDE047),
                              fontSize: 11.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close_rounded,
                          color: Colors.white54, size: 20),
                    ),
                  ],
                ),
              ),
              // Minimal 2-Option Action Row: Attack OR Buy
              if (!isMine && (widget.allowBuy || widget.allowAttack))
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 0, 18, 12),
                  child: Row(
                    children: [
                      if (widget.allowAttack && widget.onAttackTap != null)
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () {
                              Navigator.of(context).pop();
                              widget.onAttackTap!();
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFDC2626),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(vertical: 11),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(11),
                              ),
                            ),
                            child: Text(
                              '⚔️ ATTACK',
                              style: GoogleFonts.outfit(
                                fontWeight: FontWeight.w900,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                      if (widget.allowBuy &&
                          widget.onBuyTap != null &&
                          widget.allowAttack &&
                          widget.onAttackTap != null)
                        const SizedBox(width: 10),
                      if (widget.allowBuy && widget.onBuyTap != null)
                        Expanded(
                          child: ElevatedButton(
                            onPressed: _buying
                                ? null
                                : () async {
                                    final navigator = Navigator.of(context);
                                    setState(() => _buying = true);
                                    await widget.onBuyTap!(_home);
                                    if (mounted) {
                                      setState(() => _buying = false);
                                      navigator.pop();
                                    }
                                  },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFF59E0B),
                              foregroundColor: const Color(0xFF0F172A),
                              padding: const EdgeInsets.symmetric(vertical: 11),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(11),
                              ),
                            ),
                            child: _buying
                                ? const SizedBox(
                                    width: 15,
                                    height: 15,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Color(0xFF0F172A),
                                    ),
                                  )
                                : Text(
                                    '🪙 BUY (${_home.currentPricePs} PS)',
                                    style: GoogleFonts.outfit(
                                      fontWeight: FontWeight.w900,
                                      fontSize: 13,
                                    ),
                                  ),
                          ),
                        ),
                    ],
                  ),
                ),
              const Divider(color: Colors.white12, height: 1),
              // Minimal Silsila Chain (Current Owner at top -> Upward Arrows -> 1st Owner at bottom)
              Expanded(
                child: _loading
                    ? const Center(
                        child: CircularProgressIndicator(
                          color: Color(0xFFF59E0B),
                        ),
                      )
                    : _deeds.isEmpty
                        ? Center(
                            child: Text(
                              'No owners yet — be the 1st Owner!',
                              style: GoogleFonts.inter(
                                color: Colors.white60,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          )
                        : ListView.builder(
                            controller: scrollController,
                            padding: const EdgeInsets.fromLTRB(18, 12, 18, 24),
                            itemCount: _deeds.length,
                            itemBuilder: (context, index) {
                              final deed = _deeds[index];
                              final isCurrent = index == 0;
                              final isAttack =
                                  deed.acquisitionType == 'attack_capture';
                              final hasNextBelow = index < _deeds.length - 1;
                              final int ownerOrder = _deeds.length - index;
                              final String ordinalLabel = _ordinalOwner(ownerOrder);
                              final displayName = deed.toUserName;

                              return Column(
                                children: [
                                  GestureDetector(
                                    onTap: widget.onOpenUserProfile == null
                                        ? null
                                        : () {
                                            HapticFeedback.lightImpact();
                                            Navigator.of(context).pop();
                                            widget.onOpenUserProfile!(
                                              deed.toUserId,
                                              displayName,
                                            );
                                          },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 10),
                                      decoration: BoxDecoration(
                                        color: isCurrent
                                            ? const Color(0xFFF59E0B)
                                                .withValues(alpha: 0.12)
                                            : Colors.white
                                                .withValues(alpha: 0.04),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: isCurrent
                                              ? const Color(0xFFF59E0B)
                                                  .withValues(alpha: 0.65)
                                              : Colors.white12,
                                        ),
                                      ),
                                      child: Row(
                                        children: [
                                          CircleAvatar(
                                            radius: 17,
                                            backgroundColor:
                                                const Color(0xFF1E293B),
                                            backgroundImage:
                                                (deed.toUserAvatar != null &&
                                                        deed.toUserAvatar!
                                                            .isNotEmpty)
                                                    ? NetworkImage(
                                                        deed.toUserAvatar!)
                                                    : null,
                                            child: (deed.toUserAvatar == null ||
                                                    deed.toUserAvatar!.isEmpty)
                                                ? Text(
                                                    displayName.isNotEmpty
                                                        ? displayName[0]
                                                            .toUpperCase()
                                                        : 'P',
                                                    style: GoogleFonts.outfit(
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.w800,
                                                      fontSize: 13,
                                                    ),
                                                  )
                                                : null,
                                          ),
                                          const SizedBox(width: 11),
                                          Expanded(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Flexible(
                                                      child: Text(
                                                        displayName,
                                                        maxLines: 1,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        style:
                                                            GoogleFonts.outfit(
                                                          color: Colors.white,
                                                          fontSize: 14,
                                                          fontWeight:
                                                              FontWeight.w800,
                                                        ),
                                                      ),
                                                    ),
                                                    const SizedBox(width: 8),
                                                    Text(
                                                      ordinalLabel,
                                                      style: GoogleFonts.inter(
                                                        color: Colors.white54,
                                                        fontSize: 10.5,
                                                        fontWeight:
                                                            FontWeight.w700,
                                                      ),
                                                    ),
                                                    if (isCurrent) ...[
                                                      const SizedBox(width: 6),
                                                      Text(
                                                        'Current Owner',
                                                        style:
                                                            GoogleFonts.outfit(
                                                          color: const Color(
                                                              0xFFFACC15),
                                                          fontSize: 11,
                                                          fontWeight:
                                                              FontWeight.w900,
                                                        ),
                                                      ),
                                                    ],
                                                  ],
                                                ),
                                                const SizedBox(height: 2),
                                                Text(
                                                  isAttack
                                                      ? '⚔️ Captured in Attack'
                                                      : '🪙 ${deed.pricePs} PS',
                                                  style: GoogleFonts.inter(
                                                    color: Colors.white60,
                                                    fontSize: 11.5,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                          const Icon(
                                            Icons.arrow_forward_ios_rounded,
                                            color: Colors.white30,
                                            size: 13,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  if (hasNextBelow)
                                    const Padding(
                                      padding: EdgeInsets.symmetric(vertical: 4),
                                      child: Icon(
                                        Icons.arrow_upward_rounded,
                                        color: Color(0xFFF59E0B),
                                        size: 16,
                                      ),
                                    ),
                                ],
                              );
                            },
                          ),
              ),
            ],
          ),
        );
      },
    );
  }

  String _ordinalOwner(int n) {
    if (n % 100 >= 11 && n % 100 <= 13) return '${n}th Owner';
    switch (n % 10) {
      case 1:
        return '${n}st Owner';
      case 2:
        return '${n}nd Owner';
      case 3:
        return '${n}rd Owner';
      default:
        return '${n}th Owner';
    }
  }
}
