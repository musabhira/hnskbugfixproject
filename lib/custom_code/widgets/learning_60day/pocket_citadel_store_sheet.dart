import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_citadel_store_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/poket_cosmos_allocation_service.dart';
import 'package:pocket_mates_app/custom_code/services/poket_cosmos_distance_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/poket_cosmos/poket_cosmos_models.dart';
import 'package:pocket_mates_app/custom_code/widgets/poket_cosmos/poket_cosmos_navigator_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/flame_english_house_game.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/painters/citadel_scenic_landscape_painter.dart';

/// ⚔️ Full-Page Pocket Store (Minimal Header, Defenses & Story-Card Planet Showcase)
class PocketCitadelStoreSheet extends StatefulWidget {
  final VoidCallback? onPurchased;
  final int initialCategoryIndex;

  const PocketCitadelStoreSheet({
    super.key,
    this.onPurchased,
    this.initialCategoryIndex = 0,
  });

  static Future<void> show(
    BuildContext context, {
    VoidCallback? onPurchased,
    int initialCategoryIndex = 0,
  }) {
    HapticFeedback.mediumImpact();
    return Navigator.of(context).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => PocketCitadelStoreSheet(
          onPurchased: onPurchased,
          initialCategoryIndex: initialCategoryIndex,
        ),
      ),
    );
  }

  @override
  State<PocketCitadelStoreSheet> createState() =>
      _PocketCitadelStoreSheetState();
}

class _PocketCitadelStoreSheetState extends State<PocketCitadelStoreSheet> {
  int _selectedCategory = 0; // 0 = Defenses, 1 = Planets
  int _currentPS = 0;
  List<String> _ownedDefenses = [];
  List<String> _equippedDefenses = [];
  int _totalGates = 0;
  bool _isLoading = true;
  int _rewardedRemaining = 5;
  bool _isWatchingAd = false;

  // 🪐 Planet Showcase State
  int _userLevel = 1;
  String? _currentPlanetCode;
  int _activeWaveCount = 4;
  late final PageController _planetPageController;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategoryIndex.clamp(0, 1);
    _planetPageController = PageController(
      initialPage: 0,
      viewportFraction: 0.86,
    );
    _loadStoreData();
    _initPlotState();
  }

  @override
  void dispose() {
    _planetPageController.dispose();
    super.dispose();
  }

  List<CelestialColonyInfo> get _otherColonies {
    final code = _currentPlanetCode;
    if (code == null || code.isEmpty) {
      return PoketCosmosAllocationService.colonies;
    }
    final filtered = PoketCosmosAllocationService.colonies
        .where((c) => c.code != code)
        .toList();
    return filtered.isNotEmpty
        ? filtered
        : PoketCosmosAllocationService.colonies;
  }

  Future<void> _loadStoreData() async {
    final ps = await PocketCitadelStoreService.instance.getUserPocketScore();
    final owned = await PocketCitadelStoreService.instance.getOwnedDefenses();
    final equipped =
        await PocketCitadelStoreService.instance.getEquippedDefenses();
    final totalGates =
        await PocketCitadelStoreService.instance.getTotalEquippedGates();
    final eligibility =
        await PocketAdMobService.instance.checkRewardedAdEligibility();
    final remaining = eligibility['remaining'] as int? ?? 10;

    if (mounted) {
      setState(() {
        _currentPS = ps;
        _ownedDefenses = owned;
        _equippedDefenses = equipped;
        _totalGates = totalGates;
        _rewardedRemaining = remaining;
        _isLoading = false;
      });
    }
  }

  Future<void> _initPlotState() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final uid = SupaFlow.client.auth.currentUser?.id;
      int level = prefs.getInt('english_60day_current_day') ??
          prefs.getInt('learning_day') ??
          1;
      if (uid != null && uid.isNotEmpty) {
        try {
          final prof = await SupaFlow.client
              .from('profile')
              .select('learning_day, day, pocket_score')
              .or('id.eq.$uid,user_id.eq.$uid')
              .maybeSingle();
          if (prof != null) {
            final dbDay = (prof['learning_day'] as num?)?.toInt() ??
                (prof['day'] as num?)?.toInt();
            if (dbDay != null && dbDay > 0) level = dbDay;
            final dbScore = (prof['pocket_score'] as num?)?.toInt();
            if (dbScore != null) {
              await prefs.setInt('user_pocket_score', dbScore);
              await prefs.setInt('user_pocket_score_$uid', dbScore);
              if (mounted) {
                setState(() => _currentPS = dbScore);
              }
            }
          }
        } catch (_) {}
      }

      final activeWave =
          await PoketCosmosAllocationService.instance.getActiveWaveIndex();
      CitizenPlot? myPlot;
      if (uid != null && uid.isNotEmpty) {
        myPlot = await PoketCosmosAllocationService.instance
            .getUserPlot(userId: uid);
      }

      String? homePlanetCode;
      if (myPlot != null) {
        homePlanetCode = PoketCosmosDistanceService.instance
            .resolvePlanetCode(myPlot.planetName);
      }

      if (mounted) {
        setState(() {
          _userLevel = level.clamp(1, 90);
          _currentPlanetCode = homePlanetCode;
          _activeWaveCount = activeWave < 1 ? 1 : activeWave;
        });
      }
    } catch (_) {}
  }

  Future<void> _watchRewardedAd() async {
    if (_isWatchingAd) return;
    if (_rewardedRemaining <= 0) {
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
              Text('Daily sponsor video limit (5/5) reached. Resets tomorrow!'),
          backgroundColor: Color(0xFF0F172A),
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    setState(() => _isWatchingAd = true);
    try {
      await PocketAdMobService.instance.showRewardedAd(
        context: context,
        onUserEarnedReward: (reward) async {
          final updatedPS =
              await PocketAdMobService.instance.grantRewardedPocketScore();
          final remaining =
              await PocketAdMobService.instance.getRewardedDailyRemaining();
          if (mounted) {
            setState(() {
              _currentPS = updatedPS;
              _rewardedRemaining = remaining;
            });
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Row(
                  children: [
                    Text('🎉', style: TextStyle(fontSize: 18)),
                    SizedBox(width: 8),
                    Text('+400 Pocket Score granted! 🛡️',
                        style: TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                backgroundColor: Color(0xFF10B981),
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
      );
    } finally {
      if (mounted) {
        setState(() => _isWatchingAd = false);
      }
    }
  }

  Future<void> _buyItem(CitadelDefenseItem item) async {
    if (_currentPS < item.pricePS) {
      HapticFeedback.heavyImpact();
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '⚠️ Need ${item.pricePS - _currentPS} more Pocket Score to unlock this!',
            style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
          ),
          backgroundColor: const Color(0xFFEF4444),
          behavior: SnackBarBehavior.floating,
          action: SnackBarAction(
            label: '📺 +400 PS',
            textColor: const Color(0xFFFFD700),
            onPressed: _watchRewardedAd,
          ),
        ),
      );
      return;
    }

    final success =
        await PocketCitadelStoreService.instance.purchaseDefense(item);
    if (success) {
      widget.onPurchased?.call();
      await _loadStoreData();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Text(item.icon, style: const TextStyle(fontSize: 20)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    item.id == 'fortress_repair'
                        ? 'Citadel 100% Repaired!'
                        : 'Unlocked & Equipped ${item.name}',
                    style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            backgroundColor: const Color(0xFF10B981),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Future<void> _toggleEquip(String id) async {
    await PocketCitadelStoreService.instance.toggleEquipped(id);
    await _loadStoreData();
    widget.onPurchased?.call();
  }

  void _openPlanetIslandsDetail(CelestialColonyInfo colony) {
    HapticFeedback.lightImpact();
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PoketCosmosNavigatorPage(
          initialPlanetCode: colony.code,
          initialScreen: 1,
        ),
      ),
    );
  }

  void _openPlanetFreePlots(CelestialColonyInfo colony) {
    HapticFeedback.lightImpact();
    Navigator.of(context).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => _PlanetFreePlotsPage(
          colony: colony,
          activeWaveCount: _activeWaveCount,
          currentPS: _currentPS,
          onPurchased: () async {
            await _loadStoreData();
            await _initPlotState();
            widget.onPurchased?.call();
          },
        ),
      ),
    );
  }

  void _openPlanetSampleView(CelestialColonyInfo colony) {
    HapticFeedback.selectionClick();
    Navigator.of(context).push(
      MaterialPageRoute(
        fullscreenDialog: true,
        builder: (_) => _PlanetSamplePreviewPage(
          colony: colony,
          userLevel: _userLevel,
          onBuyPlot: () => _openPlanetFreePlots(colony),
          onVisitIsland: () => _openPlanetIslandsDetail(colony),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0F19),
      body: SafeArea(
        child: Column(
          children: [
            _buildMinimalHeader(),
            Expanded(
              child: _selectedCategory == 0
                  ? _buildDefensesTab()
                  : _buildPlotBuyingTab(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomCategoryBar(),
    );
  }

  Widget _buildMinimalHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 14, 10),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        border: Border(
          bottom: BorderSide(
            color: const Color(0xFF38BDF8).withValues(alpha: 0.2),
          ),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back_ios_new_rounded,
                color: Colors.white, size: 18),
            tooltip: 'Back',
            padding: const EdgeInsets.all(6),
            constraints: const BoxConstraints(),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              'POCKET STORE',
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.8,
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: const Color(0xFFFFD700).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                  color: const Color(0xFFFFD700).withValues(alpha: 0.6)),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('🪙', style: TextStyle(fontSize: 12)),
                const SizedBox(width: 4),
                Text(
                  '$_currentPS PS',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFFFFD700),
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRewardVideoCard() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 10, 16, 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF065F46), Color(0xFF0F172A)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color:
              _rewardedRemaining > 0 ? const Color(0xFF10B981) : Colors.white24,
          width: 1.1,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: (_rewardedRemaining > 0
                      ? const Color(0xFF10B981)
                      : Colors.white24)
                  .withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            child: const Text('📺', style: TextStyle(fontSize: 18)),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Watch Video · +400 PS Free',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 12.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  _rewardedRemaining > 0
                      ? 'Daily Reward ($_rewardedRemaining/5 available)'
                      : 'Daily Reward (5/5 Completed)',
                  style: GoogleFonts.inter(
                    color: _rewardedRemaining > 0
                        ? const Color(0xFF6EE7B7)
                        : Colors.white54,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          ElevatedButton(
            onPressed: (_isWatchingAd || _rewardedRemaining <= 0)
                ? null
                : _watchRewardedAd,
            style: ElevatedButton.styleFrom(
              backgroundColor: _rewardedRemaining > 0
                  ? const Color(0xFF10B981)
                  : Colors.white24,
              foregroundColor: Colors.white,
              disabledBackgroundColor: Colors.white12,
              disabledForegroundColor: Colors.white38,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(9),
              ),
            ),
            child: _isWatchingAd
                ? const SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(
                        strokeWidth: 2, color: Colors.white),
                  )
                : Text(
                    _rewardedRemaining > 0 ? 'CLAIM +400' : 'CLAIMED',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.w800,
                      fontSize: 11,
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomCategoryBar() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        border: Border(
          top: BorderSide(
            color: const Color(0xFF38BDF8).withValues(alpha: 0.2),
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Expanded(
                child: _buildCategoryButton(
                  index: 0,
                  emoji: '🛡️',
                  label: 'Defenses',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _buildCategoryButton(
                  index: 1,
                  emoji: '🪐',
                  label: 'Planets',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryButton({
    required int index,
    required String emoji,
    required String label,
  }) {
    final isSelected = _selectedCategory == index;
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        setState(() => _selectedCategory = index);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF38BDF8).withValues(alpha: 0.18)
              : Colors.white.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF38BDF8)
                : Colors.white.withValues(alpha: 0.1),
            width: isSelected ? 1.4 : 1.0,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 16)),
            const SizedBox(width: 7),
            Text(
              label,
              style: GoogleFonts.outfit(
                color: isSelected ? const Color(0xFF38BDF8) : Colors.white70,
                fontWeight: FontWeight.w800,
                fontSize: 13.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDefensesTab() {
    return Column(
      children: [
        _buildRewardVideoCard(),
        Container(
          margin: const EdgeInsets.fromLTRB(16, 4, 16, 6),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: const Color(0xFF38BDF8).withValues(alpha: 0.4),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(7),
                decoration: BoxDecoration(
                  color: const Color(0xFF38BDF8).withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Text('🛡️', style: TextStyle(fontSize: 16)),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Equipped: ${_equippedDefenses.length}/5 • Extra Gates: +$_totalGates',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFFFFD700),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Attackers must break through your equipped defenses.',
                      style: GoogleFonts.inter(
                        color: Colors.white70,
                        fontSize: 10.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: _isLoading
              ? const Center(
                  child: CircularProgressIndicator(color: Color(0xFF38BDF8)))
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                  itemCount: PocketCitadelStoreService.catalog.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 12),
                  itemBuilder: (context, index) {
                    final item = PocketCitadelStoreService.catalog[index];
                    final isRepairKit = item.id == 'fortress_repair';
                    final isOwned = _ownedDefenses.contains(item.id);
                    final isEquipped = _equippedDefenses.contains(item.id);
                    final canAfford = _currentPS >= item.pricePS;

                    return Container(
                      padding: const EdgeInsets.all(13),
                      decoration: BoxDecoration(
                        color: const Color(0xFF161B22),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: isEquipped
                              ? const Color(0xFFFFD700).withValues(alpha: 0.65)
                              : Colors.white.withValues(alpha: 0.08),
                          width: isEquipped ? 1.3 : 1.0,
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.05),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: Colors.white.withValues(alpha: 0.10),
                                width: 1,
                              ),
                            ),
                            child: Center(
                              child: Text(item.icon,
                                  style: const TextStyle(fontSize: 22)),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        item.name,
                                        style: GoogleFonts.outfit(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13.5,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color: item.themeColor
                                            .withValues(alpha: 0.2),
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: Text(
                                        isRepairKit
                                            ? '100% HP'
                                            : '+${item.extraGates} Gates',
                                        style: GoogleFonts.outfit(
                                          color: item.themeColor,
                                          fontWeight: FontWeight.w800,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 2),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2.5),
                                  decoration: BoxDecoration(
                                    color:
                                        item.themeColor.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    '🛡️ ${item.benefitMl}',
                                    style: GoogleFonts.inter(
                                      color: const Color(0xFFBAE6FD),
                                      fontSize: 10,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  item.description,
                                  style: GoogleFonts.inter(
                                    color: Colors.white60,
                                    fontSize: 10.5,
                                    height: 1.3,
                                  ),
                                ),
                                const SizedBox(height: 9),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      'Type: ${item.challengeType}',
                                      style: GoogleFonts.inter(
                                        color: Colors.white38,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                    if (isRepairKit || !isOwned) ...[
                                      ElevatedButton(
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: canAfford
                                              ? const Color(0xFFFFFC00)
                                              : Colors.white12,
                                          foregroundColor: canAfford
                                              ? Colors.black
                                              : Colors.white38,
                                          elevation: 0,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 13, vertical: 7),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(9),
                                          ),
                                        ),
                                        onPressed: () => _buyItem(item),
                                        child: Text(
                                          isRepairKit
                                              ? 'Repair · 🪙 ${item.pricePS} PS'
                                              : 'Buy · 🪙 ${item.pricePS} PS',
                                          style: GoogleFonts.outfit(
                                            fontWeight: FontWeight.w800,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ),
                                    ] else ...[
                                      GestureDetector(
                                        onTap: () => _toggleEquip(item.id),
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12, vertical: 6),
                                          decoration: BoxDecoration(
                                            color: isEquipped
                                                ? const Color(0xFF10B981)
                                                : Colors.white12,
                                            borderRadius:
                                                BorderRadius.circular(9),
                                            border: Border.all(
                                              color: isEquipped
                                                  ? const Color(0xFF34D399)
                                                  : Colors.white24,
                                            ),
                                          ),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              Icon(
                                                isEquipped
                                                    ? Icons.shield_rounded
                                                    : Icons
                                                        .add_moderator_rounded,
                                                size: 13,
                                                color: isEquipped
                                                    ? Colors.black
                                                    : Colors.white70,
                                              ),
                                              const SizedBox(width: 4),
                                              Text(
                                                isEquipped
                                                    ? 'EQUIPPED'
                                                    : 'EQUIP',
                                                style: GoogleFonts.outfit(
                                                  color: isEquipped
                                                      ? Colors.black
                                                      : Colors.white,
                                                  fontWeight: FontWeight.w900,
                                                  fontSize: 10.5,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  /// 🌌 Story-Card-Style Horizontal Planet Showcase (14 other worlds)
  Widget _buildPlotBuyingTab() {
    final colonies = _otherColonies;

    return Column(
      children: [
        _buildRewardVideoCard(),
        const SizedBox(height: 6),
        Expanded(
          child: PageView.builder(
            controller: _planetPageController,
            itemCount: colonies.length,
            itemBuilder: (context, index) {
              final colony = colonies[index];
              return Padding(
                padding: const EdgeInsets.fromLTRB(6, 4, 6, 16),
                child: GestureDetector(
                  onTap: () => _openPlanetSampleView(colony),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(26),
                      border: Border.all(
                        color: colony.landColor.withValues(alpha: 0.65),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.45),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final cardH = constraints.maxHeight;
                        return Stack(
                          children: [
                            // Full-bleed Planet Sky & Ocean Atmosphere
                            Positioned.fill(
                              child: CustomPaint(
                                painter: CitadelInfiniteOceanSkyBackdropPainter(
                                  isNight: false,
                                  ambientProg: 0.25,
                                  planetCode: colony.code,
                                ),
                              ),
                            ),
                            // Full-bleed Planet Living Landscape
                            Positioned.fill(
                              child: CustomPaint(
                                painter: CitadelScenicLandscapePainter(
                                  groundBaseY: cardH * 0.66,
                                  isNight: false,
                                  isDay90: _userLevel >= 90,
                                  ambientProg: 0.25,
                                  planetCode: colony.code,
                                ),
                              ),
                            ),
                            // Subtle bottom gradient only for button legibility
                            Positioned(
                              left: 0,
                              right: 0,
                              bottom: 0,
                              height: 150,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withValues(alpha: 0.85),
                                    ],
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                  ),
                                ),
                              ),
                            ),
                            // Bottom Planet Name + Sample & Islands Buttons
                            Positioned(
                              left: 16,
                              right: 16,
                              bottom: 16,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    colony.planetName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontSize: 22,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: OutlinedButton(
                                          onPressed: () =>
                                              _openPlanetSampleView(colony),
                                          style: OutlinedButton.styleFrom(
                                            foregroundColor: Colors.white,
                                            backgroundColor: Colors.black
                                                .withValues(alpha: 0.45),
                                            side: const BorderSide(
                                                color: Colors.white70,
                                                width: 1.2),
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                          ),
                                          child: Text(
                                            'Sample',
                                            style: GoogleFonts.outfit(
                                              fontSize: 13.5,
                                              fontWeight: FontWeight.w800,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: ElevatedButton(
                                          onPressed: () =>
                                              _openPlanetIslandsDetail(colony),
                                          style: ElevatedButton.styleFrom(
                                            backgroundColor:
                                                const Color(0xFFFFFC00),
                                            foregroundColor: Colors.black,
                                            elevation: 0,
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 12),
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                          ),
                                          child: Text(
                                            'Islands',
                                            style: GoogleFonts.outfit(
                                              fontSize: 13.5,
                                              fontWeight: FontWeight.w900,
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

/// 🌌 Full-Screen Attacking-Profile Atmosphere Sample View + Center House
/// Bottom CTAs: "Buy the Plot" (Free Plots) & "Visit the Island" (Planet Detail)
class _PlanetSamplePreviewPage extends StatefulWidget {
  final CelestialColonyInfo colony;
  final int userLevel;
  final VoidCallback onBuyPlot;
  final VoidCallback onVisitIsland;

  const _PlanetSamplePreviewPage({
    required this.colony,
    required this.userLevel,
    required this.onBuyPlot,
    required this.onVisitIsland,
  });

  @override
  State<_PlanetSamplePreviewPage> createState() =>
      _PlanetSamplePreviewPageState();
}

class _PlanetSamplePreviewPageState extends State<_PlanetSamplePreviewPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ambientController;

  @override
  void initState() {
    super.initState();
    _ambientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _ambientController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF060911),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;
          final h = constraints.maxHeight;
          final groundY = h * 0.62;
          final houseW = (w * 0.72).clamp(220.0, 360.0);
          final houseH = houseW * 0.85;

          return Stack(
            children: [
              // 1. Infinite Sky & Ocean Backdrop (from Attacking Profile)
              Positioned.fill(
                child: AnimatedBuilder(
                  animation: _ambientController,
                  builder: (context, _) {
                    return CustomPaint(
                      painter: CitadelInfiniteOceanSkyBackdropPainter(
                        isNight: false,
                        ambientProg: _ambientController.value,
                        planetCode: widget.colony.code,
                      ),
                    );
                  },
                ),
              ),
              // 2. Living Scenic Landscape & Planet Terrain (from Attacking Profile)
              Positioned.fill(
                child: AnimatedBuilder(
                  animation: _ambientController,
                  builder: (context, _) {
                    return CustomPaint(
                      painter: CitadelScenicLandscapePainter(
                        isDamaged: false,
                        groundBaseY: groundY,
                        isNight: false,
                        isDay90: widget.userLevel >= 90,
                        ambientProg: _ambientController.value,
                        isPresident: false,
                        planetCode: widget.colony.code,
                      ),
                    );
                  },
                ),
              ),
              // 3. User's Current Level House in Center
              Positioned(
                left: (w - houseW) / 2,
                top: groundY - houseH * 0.78,
                width: houseW,
                height: houseH,
                child: IgnorePointer(
                  child: RepaintBoundary(
                    child: FlameEnglishHouseWidget(
                      currentDay: widget.userLevel,
                      streak: 1,
                      showTestingControls: false,
                    ),
                  ),
                ),
              ),
              // 4. Minimal Top Bar (Back + Planet Name)
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 8, 16, 0),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.black.withValues(alpha: 0.55),
                        child: IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(Icons.arrow_back_ios_new_rounded,
                              color: Colors.white, size: 18),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(color: Colors.white24),
                        ),
                        child: Text(
                          widget.colony.planetName,
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              // 5. Bottom 2 CTAs: "Buy the Plot" & "Visit the Island"
              Positioned(
                left: 16,
                right: 16,
                bottom: MediaQuery.of(context).padding.bottom + 18,
                child: Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          widget.onBuyPlot();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF10B981),
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          'Buy the Plot',
                          style: GoogleFonts.outfit(
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.of(context).pop();
                          widget.onVisitIsland();
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFFFC00),
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                        child: Text(
                          'Visit the Island',
                          style: GoogleFonts.outfit(
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// 🪐 Free Plots Page for the selected Planet (copied from Search -> Plots cards)
class _PlanetFreePlotsPage extends StatefulWidget {
  final CelestialColonyInfo colony;
  final int activeWaveCount;
  final int currentPS;
  final Future<void> Function() onPurchased;

  const _PlanetFreePlotsPage({
    required this.colony,
    required this.activeWaveCount,
    required this.currentPS,
    required this.onPurchased,
  });

  @override
  State<_PlanetFreePlotsPage> createState() => _PlanetFreePlotsPageState();
}

class _PlanetFreePlotsPageState extends State<_PlanetFreePlotsPage> {
  late int _ps;
  bool _isBuying = false;

  @override
  void initState() {
    super.initState();
    _ps = widget.currentPS;
  }

  Future<void> _confirmAndBuy({
    required int localPlot,
    required int globalPlot,
    required int wave,
    required int price,
  }) async {
    if (_isBuying) return;
    if (_ps < price) {
      HapticFeedback.heavyImpact();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Need ${price - _ps} more PS for Plot #$globalPlot!',
            style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
          ),
          backgroundColor: const Color(0xFFEF4444),
        ),
      );
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF111827),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: widget.colony.landColor),
        ),
        title: Text(
          'Buy Plot #$globalPlot?',
          style: GoogleFonts.outfit(
              color: Colors.white, fontWeight: FontWeight.w900),
        ),
        content: Text(
          '${widget.colony.planetName} · Wave $wave (Local #$localPlot)\nPrice: 🪙 $price PS',
          style: GoogleFonts.inter(color: Colors.white70, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF10B981),
              foregroundColor: Colors.black,
            ),
            child: Text('Buy & Relocate',
                style: GoogleFonts.outfit(fontWeight: FontWeight.w900)),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;
    setState(() => _isBuying = true);
    try {
      final ok = await PoketCosmosAllocationService.instance.buyAndSwitchPlot(
        context: context,
        targetPlanetCode: widget.colony.code,
        targetPlotNumber: localPlot,
        targetWave: wave,
      );
      if (ok) {
        await widget.onPurchased();
        if (mounted) {
          Navigator.of(context).pop();
        }
      }
    } finally {
      if (mounted) setState(() => _isBuying = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final allPlots = PoketCosmosAllocationService.getWavePlotsCatalog(
      maxWaves: widget.activeWaveCount,
    );
    final freePlanetPlots = allPlots.where((item) {
      final code = item['planetCode']?.toString().toUpperCase() ?? '';
      if (code != widget.colony.code.toUpperCase()) return false;
      final owner = (item['ownerName']?.toString() ?? 'Available').trim();
      final isOccupied = item['isOccupied'] == true ||
          (owner.isNotEmpty && owner.toLowerCase() != 'available');
      return !isOccupied;
    }).toList()
      ..sort((a, b) => (b['globalPlotNumber'] as int)
          .compareTo(a['globalPlotNumber'] as int));

    return Scaffold(
      backgroundColor: const Color(0xFF0B0F19),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: Colors.white, size: 18),
          onPressed: () => Navigator.of(context).pop(),
        ),
        title: Text(
          '${widget.colony.planetName} · Free Plots (${freePlanetPlots.length})',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w900,
          ),
        ),
      ),
      body: Stack(
        children: [
          freePlanetPlots.isEmpty
              ? Center(
                  child: Text(
                    'No free plots available in current waves.',
                    style: GoogleFonts.outfit(color: Colors.white60),
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.all(14),
                  gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    maxCrossAxisExtent: 120,
                    childAspectRatio: 0.78,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10,
                  ),
                  itemCount: freePlanetPlots.length,
                  itemBuilder: (context, idx) {
                    final plot = freePlanetPlots[idx];
                    final gNum = plot['globalPlotNumber'] as int;
                    final lNum = plot['localPlotNumber'] as int;
                    final wave = plot['wave'] as int? ?? 1;
                    final price =
                        PoketCosmosAllocationService.calculatePlotMarketPrice(
                      wave: wave,
                      planetCode: widget.colony.code,
                      localPlotNumber: lNum,
                    );
                    final canAfford = _ps >= price;

                    return GestureDetector(
                      onTap: () => _confirmAndBuy(
                        localPlot: lNum,
                        globalPlot: gNum,
                        wave: wave,
                        price: price,
                      ),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              widget.colony.waterColor.withValues(alpha: 0.45),
                              const Color(0xFF0F172A),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: canAfford
                                ? const Color(0xFF10B981)
                                : Colors.white24,
                            width: 1.0,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  '#$gNum',
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 5, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF10B981)
                                        .withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    'FREE',
                                    style: GoogleFonts.outfit(
                                      color: const Color(0xFF34D399),
                                      fontSize: 8.5,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            Center(
                              child: Text(
                                lNum <= 6 ? '🏖️' : '🪐',
                                style: const TextStyle(fontSize: 22),
                              ),
                            ),
                            Text(
                              'W$wave · P$lNum',
                              style: GoogleFonts.inter(
                                color: Colors.white60,
                                fontSize: 10,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              decoration: BoxDecoration(
                                color: canAfford
                                    ? const Color(0xFFFFD700)
                                    : Colors.white10,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '🪙 $price',
                                textAlign: TextAlign.center,
                                style: GoogleFonts.outfit(
                                  color:
                                      canAfford ? Colors.black : Colors.white54,
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
          if (_isBuying)
            Container(
              color: Colors.black54,
              child: const Center(
                child: CircularProgressIndicator(color: Color(0xFF10B981)),
              ),
            ),
        ],
      ),
    );
  }
}
