import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_citadel_store_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/poket_cosmos_allocation_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/poket_cosmos/poket_cosmos_models.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/flame_english_house_game.dart';

/// ⚔️ Full-Page Pocket Store (Citadel Defenses + Cosmic Planet Plot Buying)
///
/// Features:
/// - Full-page experience with bottom category bar (`Defenses` & `Plot Buying`)
/// - Citadel Defense Armory (Iron Dome, Gatling Turrets, Tesla Barrier, etc.)
/// - Horizontal Planet Homes Preview across all 15 celestial worlds with Sample View
/// - Live Island Plot Grid (Free vs Filled) with dynamic wave pricing & instant relocation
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
  int _selectedCategory = 0; // 0 = Defenses, 1 = Plot Buying
  int _currentPS = 0;
  List<String> _ownedDefenses = [];
  List<String> _equippedDefenses = [];
  int _totalGates = 0;
  bool _isLoading = true;
  int _rewardedRemaining = 5;
  bool _isWatchingAd = false;

  // 🪐 Plot Buying State
  int _userLevel = 1;
  CitizenPlot? _currentUserPlot;
  CelestialColonyInfo _selectedColony =
      PoketCosmosAllocationService.colonies.first;
  int _selectedWave = 1;
  bool _isPlotsLoading = false;
  bool _isBuyingPlot = false;
  Map<int, CitizenPlot> _occupiedByLocalPlot = {};

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategoryIndex.clamp(0, 1);
    _loadStoreData();
    _initPlotState();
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

      if (mounted) {
        setState(() {
          _userLevel = level.clamp(1, 90);
          _currentUserPlot = myPlot;
          _selectedWave = activeWave < 1 ? 1 : activeWave;
        });
      }
      await _loadSelectedColonyPlots();
    } catch (_) {
      await _loadSelectedColonyPlots();
    }
  }

  Future<void> _loadSelectedColonyPlots({bool forceRefresh = false}) async {
    if (mounted) {
      setState(() => _isPlotsLoading = true);
    }
    try {
      if (forceRefresh) {
        PoketCosmosAllocationService.instance.clearPlotCaches();
      }
      final occupied =
          await PoketCosmosAllocationService.instance.getOccupiedPlotsForColony(
        _selectedColony,
        wave: _selectedWave,
      );
      final Map<int, CitizenPlot> byLocal = {};
      for (final p in occupied) {
        final localNum =
            p.plotNumber <= PoketCosmosAllocationService.maxPlotsPerIsland
                ? p.plotNumber
                : ((p.plotNumber - 1) %
                        PoketCosmosAllocationService.maxPlotsPerIsland) +
                    1;
        byLocal[localNum] = p;
      }
      if (mounted) {
        setState(() {
          _occupiedByLocalPlot = byLocal;
          _isPlotsLoading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isPlotsLoading = false);
      }
    }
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
                    Text('+50 Pocket Score granted! 🛡️',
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
            label: '📺 +50 PS',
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

  void _openPlanetSampleView(CelestialColonyInfo colony) {
    HapticFeedback.selectionClick();
    final islandName = _selectedWave == 1
        ? colony.islandName
        : PoketCosmosAllocationService.generateInfiniteIslandName(
            colony.code, _selectedWave, _selectedWave);
    final stageTitle = FlameEnglishHouseWidget.getEstateStageTitle(_userLevel);

    showDialog(
      context: context,
      builder: (dialogCtx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                colony.waterColor.withValues(alpha: 0.95),
                const Color(0xFF0B0F19),
                colony.landColor.withValues(alpha: 0.45),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: colony.landColor.withValues(alpha: 0.8),
              width: 1.5,
            ),
          ),
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${colony.planetName} · Sample View',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$islandName · ${colony.climate}',
                          style: GoogleFonts.inter(
                            color: Colors.white70,
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(dialogCtx).pop(),
                    icon:
                        const Icon(Icons.close_rounded, color: Colors.white70),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Container(
                height: 240,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  gradient: RadialGradient(
                    colors: [
                      colony.landColor.withValues(alpha: 0.35),
                      colony.waterColor.withValues(alpha: 0.85),
                      const Color(0xFF060911),
                    ],
                    radius: 0.95,
                  ),
                  border: Border.all(color: Colors.white24),
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  children: [
                    Positioned.fill(
                      child: FlameEnglishHouseWidget(
                        currentDay: _userLevel,
                        streak: 1,
                      ),
                    ),
                    Positioned(
                      top: 10,
                      left: 10,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.65),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: const Color(0xFFFFD700)
                                  .withValues(alpha: 0.6)),
                        ),
                        child: Text(
                          'Lv.$_userLevel · $stageTitle',
                          style: GoogleFonts.outfit(
                            color: const Color(0xFFFFD700),
                            fontSize: 11,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Your Level $_userLevel home inside ${colony.planetName} atmosphere.',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  color: Colors.white70,
                  fontSize: 11.5,
                ),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(dialogCtx).pop();
                  setState(() => _selectedColony = colony);
                  _loadSelectedColonyPlots();
                },
                icon: const Icon(Icons.grid_view_rounded, size: 18),
                label: Text(
                  'View Free Plots on ${colony.planetName}',
                  style: GoogleFonts.outfit(fontWeight: FontWeight.w800),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF38BDF8),
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _confirmAndBuyPlot(int localPlot, int price) async {
    if (_isBuyingPlot) return;
    if (_currentPS < price) {
      HapticFeedback.heavyImpact();
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '⚠️ Need ${price - _currentPS} more PS for Plot #$localPlot on ${_selectedColony.planetName}!',
            style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
          ),
          backgroundColor: const Color(0xFFEF4444),
          behavior: SnackBarBehavior.floating,
          action: SnackBarAction(
            label: '📺 +50 PS',
            textColor: const Color(0xFFFFD700),
            onPressed: _watchRewardedAd,
          ),
        ),
      );
      return;
    }

    final islandName = _selectedWave == 1
        ? _selectedColony.islandName
        : PoketCosmosAllocationService.generateInfiniteIslandName(
            _selectedColony.code, _selectedWave, _selectedWave);
    final waveStr = _selectedWave.toString().padLeft(2, '0');
    final plotStr = localPlot.toString().padLeft(2, '0');
    final newPin = 'PKT-W$waveStr-${_selectedColony.code}-I$waveStr-P$plotStr';

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF111827),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: BorderSide(color: _selectedColony.landColor, width: 1.4),
        ),
        title: Text(
          'Buy Plot #$localPlot?',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontWeight: FontWeight.w900,
          ),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${_selectedColony.planetName} · $islandName (Wave $_selectedWave)',
              style: GoogleFonts.inter(
                color: const Color(0xFF38BDF8),
                fontWeight: FontWeight.w700,
                fontSize: 12.5,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'New Cosmic Pin: $newPin',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Price: 🪙 $price PS  •  Balance: 🪙 $_currentPS PS',
                    style: GoogleFonts.outfit(
                      color: const Color(0xFFFFD700),
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Purchasing will relocate your Pocket Home to this plot and update your island group immediately.',
              style: GoogleFonts.inter(
                color: Colors.white70,
                fontSize: 11.5,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(false),
            child: Text(
              'Cancel',
              style: GoogleFonts.outfit(color: Colors.white60),
            ),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF10B981),
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
            child: Text(
              'Buy & Relocate',
              style: GoogleFonts.outfit(fontWeight: FontWeight.w900),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    setState(() => _isBuyingPlot = true);
    try {
      final success =
          await PoketCosmosAllocationService.instance.buyAndSwitchPlot(
        context: context,
        targetPlanetCode: _selectedColony.code,
        targetPlotNumber: localPlot,
        targetWave: _selectedWave,
      );
      if (success) {
        final uid = SupaFlow.client.auth.currentUser?.id;
        CitizenPlot? updatedPlot;
        if (uid != null && uid.isNotEmpty) {
          updatedPlot = await PoketCosmosAllocationService.instance
              .getUserPlot(userId: uid);
        }
        await _loadStoreData();
        await _loadSelectedColonyPlots(forceRefresh: true);
        if (mounted) {
          setState(() => _currentUserPlot = updatedPlot);
        }
        widget.onPurchased?.call();
      }
    } finally {
      if (mounted) {
        setState(() => _isBuyingPlot = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B0F19),
      body: SafeArea(
        child: Column(
          children: [
            _buildTopHeader(),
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

  Widget _buildTopHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 10, 14, 10),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        border: Border(
          bottom: BorderSide(
            color: const Color(0xFF38BDF8).withValues(alpha: 0.25),
          ),
        ),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(Icons.arrow_back_ios_new_rounded,
                color: Colors.white, size: 19),
            tooltip: 'Close Store',
            padding: const EdgeInsets.all(6),
            constraints: const BoxConstraints(),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      _selectedCategory == 0 ? '🏰' : '🪐',
                      style: const TextStyle(fontSize: 16),
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        _selectedCategory == 0
                            ? 'POCKET STORE · DEFENSES'
                            : 'POCKET STORE · PLOT BUYING',
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 0.6,
                        ),
                      ),
                    ),
                  ],
                ),
                Text(
                  _selectedCategory == 0
                      ? 'Equip defense upgrades for your Citadel'
                      : 'Preview planets & relocate to any free plot',
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    color: const Color(0xFF38BDF8),
                    fontSize: 10.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          GestureDetector(
            onTap: (_isWatchingAd || _rewardedRemaining <= 0)
                ? null
                : _watchRewardedAd,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4.5),
              decoration: BoxDecoration(
                color: _rewardedRemaining > 0
                    ? const Color(0xFF10B981).withValues(alpha: 0.18)
                    : Colors.white10,
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: _rewardedRemaining > 0
                      ? const Color(0xFF10B981).withValues(alpha: 0.6)
                      : Colors.white24,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('📺', style: TextStyle(fontSize: 11)),
                  const SizedBox(width: 3),
                  Text(
                    _rewardedRemaining > 0 ? '+50 PS' : '5/5 Done',
                    style: GoogleFonts.outfit(
                      color: _rewardedRemaining > 0
                          ? const Color(0xFF34D399)
                          : Colors.white54,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4.5),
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
                const SizedBox(width: 3),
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

  Widget _buildBottomCategoryBar() {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        border: Border(
          top: BorderSide(
            color: const Color(0xFF38BDF8).withValues(alpha: 0.25),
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
                  label: 'Plot Buying',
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
        // 🛡️ Active Fortification Status Card
        Container(
          margin: const EdgeInsets.fromLTRB(16, 10, 16, 4),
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

        // 📺 Prominent Rewarded Video Card
        Container(
          margin: const EdgeInsets.fromLTRB(16, 4, 16, 6),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF065F46), Color(0xFF0F172A)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: _rewardedRemaining > 0
                  ? const Color(0xFF10B981)
                  : Colors.white24,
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
                      'Watch Video · +50 PS Free',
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
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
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
                        _rewardedRemaining > 0 ? 'CLAIM +50' : 'CLAIMED',
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w800,
                          fontSize: 11,
                        ),
                      ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 6),

        // List of Defense Weapons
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

  Widget _buildPlotBuyingTab() {
    final colonies = PoketCosmosAllocationService.colonies;
    final currentUid = SupaFlow.client.auth.currentUser?.id;
    final stageTitle = FlameEnglishHouseWidget.getEstateStageTitle(_userLevel);
    final selectedIslandName = _selectedWave == 1
        ? _selectedColony.islandName
        : PoketCosmosAllocationService.generateInfiniteIslandName(
            _selectedColony.code, _selectedWave, _selectedWave);

    int filledCount = 0;
    for (int i = 1; i <= PoketCosmosAllocationService.maxPlotsPerIsland; i++) {
      if (_occupiedByLocalPlot.containsKey(i)) filledCount++;
    }
    final freeCount =
        PoketCosmosAllocationService.maxPlotsPerIsland - filledCount;

    return Stack(
      children: [
        CustomScrollView(
          slivers: [
            // Current Home Summary Banner
            SliverToBoxAdapter(
              child: Container(
                margin: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
                  ),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                      color: const Color(0xFF38BDF8).withValues(alpha: 0.35)),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF38BDF8).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Text('🏡', style: TextStyle(fontSize: 18)),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _currentUserPlot != null
                                ? 'Home: ${_currentUserPlot!.planetName} · Plot #${_currentUserPlot!.plotNumber}'
                                : 'Your Home: Lv.$_userLevel $stageTitle',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 12.5,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            _currentUserPlot != null
                                ? '${_currentUserPlot!.postalPinCode} · Lv.$_userLevel $stageTitle'
                                : 'Select any planet below to preview & buy a plot',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF93C5FD),
                              fontSize: 10.5,
                              fontWeight: FontWeight.w500,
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
            ),

            // 🌌 Horizontal Planet Homes Preview (15 Planets)
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'PLANET HOMES PREVIEW (15 WORLDS)',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.7,
                      ),
                    ),
                    Text(
                      'Tap Sample or Plots',
                      style: GoogleFonts.inter(
                        color: Colors.white54,
                        fontSize: 10.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: SizedBox(
                height: 164,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: colonies.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 10),
                  itemBuilder: (context, index) {
                    final colony = colonies[index];
                    final isSelected = _selectedColony.code == colony.code;
                    return GestureDetector(
                      onTap: () {
                        HapticFeedback.selectionClick();
                        setState(() => _selectedColony = colony);
                        _loadSelectedColonyPlots();
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        width: 158,
                        padding: const EdgeInsets.all(11),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              colony.waterColor.withValues(alpha: 0.75),
                              const Color(0xFF0F172A),
                              colony.landColor.withValues(alpha: 0.45),
                            ],
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                          ),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFFFFD700)
                                : colony.landColor.withValues(alpha: 0.5),
                            width: isSelected ? 2.0 : 1.0,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    colony.planetName,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ),
                                if (isSelected)
                                  const Icon(Icons.check_circle_rounded,
                                      color: Color(0xFFFFD700), size: 15),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(
                              colony.islandName,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.inter(
                                color: Colors.white70,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 7, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.35),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.white12),
                              ),
                              child: Row(
                                children: [
                                  const Text('🏠',
                                      style: TextStyle(fontSize: 12)),
                                  const SizedBox(width: 5),
                                  Expanded(
                                    child: Text(
                                      'Lv.$_userLevel House',
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.outfit(
                                        color: const Color(0xFFFFD700),
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Spacer(),
                            Row(
                              children: [
                                Expanded(
                                  child: OutlinedButton(
                                    onPressed: () =>
                                        _openPlanetSampleView(colony),
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.white,
                                      side: const BorderSide(
                                          color: Colors.white30),
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 6),
                                      minimumSize: Size.zero,
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: Text(
                                      'Sample',
                                      style: GoogleFonts.outfit(
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: ElevatedButton(
                                    onPressed: () {
                                      setState(() => _selectedColony = colony);
                                      _loadSelectedColonyPlots();
                                    },
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: isSelected
                                          ? const Color(0xFFFFD700)
                                          : const Color(0xFF38BDF8),
                                      foregroundColor: Colors.black,
                                      elevation: 0,
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 6),
                                      minimumSize: Size.zero,
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                    ),
                                    child: Text(
                                      'Plots',
                                      style: GoogleFonts.outfit(
                                        fontSize: 10.5,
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
                    );
                  },
                ),
              ),
            ),

            // Selected Planet Plot Grid Header + Wave Selector
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${_selectedColony.planetName} · $selectedIslandName',
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w900,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              Text(
                                'Free: $freeCount  •  Filled: $filledCount / ${PoketCosmosAllocationService.maxPlotsPerIsland}',
                                style: GoogleFonts.inter(
                                  color: const Color(0xFF34D399),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        IconButton(
                          onPressed: () =>
                              _loadSelectedColonyPlots(forceRefresh: true),
                          icon: const Icon(Icons.refresh_rounded,
                              color: Color(0xFF38BDF8), size: 20),
                          tooltip: 'Refresh Plots',
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 30,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: 5,
                        separatorBuilder: (_, __) => const SizedBox(width: 6),
                        itemBuilder: (context, idx) {
                          final waveNum = idx + 1;
                          final active = _selectedWave == waveNum;
                          return ChoiceChip(
                            label: Text(
                              'Wave $waveNum',
                              style: GoogleFonts.outfit(
                                color: active ? Colors.black : Colors.white70,
                                fontWeight: FontWeight.w800,
                                fontSize: 11,
                              ),
                            ),
                            selected: active,
                            selectedColor: const Color(0xFF38BDF8),
                            backgroundColor: Colors.white10,
                            onSelected: (_) {
                              setState(() => _selectedWave = waveNum);
                              _loadSelectedColonyPlots();
                            },
                            visualDensity: VisualDensity.compact,
                            materialTapTargetSize:
                                MaterialTapTargetSize.shrinkWrap,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // 25-Plot Island Grid (Free vs Filled)
            if (_isPlotsLoading)
              const SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: CircularProgressIndicator(color: Color(0xFF38BDF8)),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.92,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      final localPlot = index + 1;
                      final occupant = _occupiedByLocalPlot[localPlot];
                      final isFilled = occupant != null;
                      final isMine = isFilled &&
                          currentUid != null &&
                          occupant.userId == currentUid;
                      final price =
                          PoketCosmosAllocationService.calculatePlotMarketPrice(
                        wave: _selectedWave,
                        planetCode: _selectedColony.code,
                        localPlotNumber: localPlot,
                      );
                      final canAfford = _currentPS >= price;

                      return GestureDetector(
                        onTap: isFilled
                            ? () {
                                ScaffoldMessenger.of(context)
                                    .hideCurrentSnackBar();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      isMine
                                          ? '🏡 This is your current plot (#$localPlot)!'
                                          : 'Plot #$localPlot is filled by ${occupant.userName}. Tap any Free plot to buy!',
                                      style: GoogleFonts.outfit(
                                          fontWeight: FontWeight.bold),
                                    ),
                                    backgroundColor: const Color(0xFF1E293B),
                                    behavior: SnackBarBehavior.floating,
                                  ),
                                );
                              }
                            : () => _confirmAndBuyPlot(localPlot, price),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: isMine
                                ? const Color(0xFF065F46)
                                    .withValues(alpha: 0.55)
                                : isFilled
                                    ? const Color(0xFF161B22)
                                    : const Color(0xFF0F172A),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: isMine
                                  ? const Color(0xFF34D399)
                                  : isFilled
                                      ? Colors.white12
                                      : (canAfford
                                          ? const Color(0xFF38BDF8)
                                              .withValues(alpha: 0.7)
                                          : Colors.white24),
                              width: isMine ? 1.6 : 1.0,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'P#$localPlot',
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
                                      color: isMine
                                          ? const Color(0xFF10B981)
                                          : isFilled
                                              ? Colors.redAccent
                                                  .withValues(alpha: 0.2)
                                              : const Color(0xFF10B981)
                                                  .withValues(alpha: 0.2),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      isMine
                                          ? 'YOURS'
                                          : isFilled
                                              ? 'FILLED'
                                              : 'FREE',
                                      style: GoogleFonts.outfit(
                                        color: isMine
                                            ? Colors.black
                                            : isFilled
                                                ? const Color(0xFFFCA5A5)
                                                : const Color(0xFF34D399),
                                        fontSize: 8.5,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              if (isFilled) ...[
                                Center(
                                  child: Text(
                                    occupant.userAvatar.startsWith('http')
                                        ? '🏠'
                                        : occupant.userAvatar,
                                    style: const TextStyle(fontSize: 20),
                                  ),
                                ),
                                Text(
                                  occupant.userName,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.inter(
                                    color: Colors.white70,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ] else ...[
                                Center(
                                  child: Text(
                                    localPlot <= 6 ? '🏖️' : '🪐',
                                    style: const TextStyle(fontSize: 20),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 4),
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
                                      color: canAfford
                                          ? Colors.black
                                          : Colors.white54,
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                    childCount: PoketCosmosAllocationService.maxPlotsPerIsland,
                  ),
                ),
              ),
          ],
        ),
        if (_isBuyingPlot)
          Container(
            color: Colors.black.withValues(alpha: 0.65),
            child: const Center(
              child: CircularProgressIndicator(color: Color(0xFF10B981)),
            ),
          ),
      ],
    );
  }
}
