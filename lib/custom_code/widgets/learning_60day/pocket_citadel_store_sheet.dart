import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_citadel_store_service.dart';
import 'package:pocket_mates_app/custom_code/services/luxury_home_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/painters/luxury_home_painter.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/luxury_home_deed_sheet.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/poket_cosmos_allocation_service.dart';
import 'package:pocket_mates_app/custom_code/services/poket_cosmos_distance_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/poket_cosmos/poket_cosmos_models.dart';
import 'package:pocket_mates_app/custom_code/widgets/poket_cosmos/poket_cosmos_navigator_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/poket_cosmos/poket_cosmos_resident_island_view.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/flame_english_house_game.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/painters/citadel_scenic_landscape_painter.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_citadel_attack_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_world_street_page.dart';

/// ⚔️ Full-Page Pocket Store:
/// - Minimal Header (`POCKET STORE` + PS Balance)
/// - `+400 PS` Reward Video
/// - Story-Card Planet Showcase (Atmosphere + User's Level House)
/// - Segmented Tabs ABOVE Search Bar: `🪐 Plots & Islands` | `🛡️ Defenses`
/// - Free Plots FIRST (`Free` | `Claimed` | `All`)
class PocketCitadelStoreSheet extends StatefulWidget {
  final VoidCallback? onPurchased;
  final int initialCategoryIndex; // 1 = Planets/Plots (Default), 0 = Defenses

  const PocketCitadelStoreSheet({
    super.key,
    this.onPurchased,
    this.initialCategoryIndex = 1,
  });

  static Future<void> show(
    BuildContext context, {
    VoidCallback? onPurchased,
    int initialCategoryIndex = 1,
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
  int _selectedCategory = 1; // 1 = Planets/Plots (Default), 0 = Defenses
  int _currentPS = 0;
  List<String> _ownedDefenses = [];
  List<String> _equippedDefenses = [];
  int _totalGates = 0;
  bool _isLoading = true;
  int _rewardedRemaining = 5;
  bool _isWatchingAd = false;

  // 🪐 Planet Showcase & Search-style Directory State
  int _userLevel = 1;
  String? _currentPlanetCode;
  int _activeWaveCount = 4;
  late final PageController _planetPageController;
  late final PageController _luxuryPageController;
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';
  int _directorySubTab = 0; // 0 = Plots, 1 = Islands
  String _plotStatusFilter = 'available'; // 'available' (Free) FIRST!
  int _displayedPlotsLimit = 60;
  bool _isBuyingPlot = false;
  List<LuxuryHomeModel> _luxuryHomes = [];
  bool _isBuyingLuxury = false;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategoryIndex.clamp(0, 1);
    _planetPageController = PageController(
      initialPage: 0,
      viewportFraction: 0.86,
    );
    _luxuryPageController = PageController(
      initialPage: 0,
      viewportFraction: 0.86,
    );
    _loadStoreData();
    _initPlotState();
  }

  @override
  void dispose() {
    _planetPageController.dispose();
    _luxuryPageController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  CelestialColonyInfo get _activeUserColony {
    final code = _currentPlanetCode;
    if (code != null && code.isNotEmpty) {
      final match = PoketCosmosAllocationService.colonies
          .where((c) => c.code == code)
          .toList();
      if (match.isNotEmpty) return match.first;
    }
    final ep = PoketCosmosAllocationService.colonies
        .where((c) => c.code == 'EP')
        .toList();
    return ep.isNotEmpty
        ? ep.first
        : PoketCosmosAllocationService.colonies.first;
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
    final luxuryHomes = await LuxuryHomeService.instance
        .fetchAllLuxuryHomes(forceRefresh: true);

    if (mounted) {
      setState(() {
        _currentPS = ps;
        _ownedDefenses = owned;
        _equippedDefenses = equipped;
        _totalGates = totalGates;
        _rewardedRemaining = remaining;
        _luxuryHomes = luxuryHomes;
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

      await PoketCosmosAllocationService.instance.loadAllRegisteredProfiles();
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

  Future<void> _confirmAndBuyPlot({
    required String planetCode,
    required String planetName,
    required int localPlot,
    required int globalPlot,
    required int wave,
    required int price,
  }) async {
    if (_isBuyingPlot) return;
    if (_currentPS < price) {
      HapticFeedback.heavyImpact();
      ScaffoldMessenger.of(context).hideCurrentSnackBar();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '⚠️ Need ${price - _currentPS} more PS for Plot #$globalPlot!',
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

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF111827),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: Color(0xFF38BDF8)),
        ),
        title: Text(
          'Buy Plot #$globalPlot?',
          style: GoogleFonts.outfit(
              color: Colors.white, fontWeight: FontWeight.w900),
        ),
        content: Text(
          '$planetName · Wave $wave (Plot #$localPlot)\nPrice: 🪙 $price PS  •  Balance: 🪙 $_currentPS PS',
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
    setState(() => _isBuyingPlot = true);
    try {
      final ok = await PoketCosmosAllocationService.instance.buyAndSwitchPlot(
        context: context,
        targetPlanetCode: planetCode,
        targetPlotNumber: localPlot,
        targetWave: wave,
      );
      if (ok) {
        await _loadStoreData();
        await _initPlotState();
        widget.onPurchased?.call();
      }
    } finally {
      if (mounted) setState(() => _isBuyingPlot = false);
    }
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
    final colonies = _otherColonies;
    final query = _searchQuery.trim().toLowerCase();

    final allPlots = PoketCosmosAllocationService.getWavePlotsCatalog(
      maxWaves: _activeWaveCount,
    );
    final int totalPlotsCount = allPlots.length;
    int bookedCount = 0;
    for (final p in allPlots) {
      final owner = (p['ownerName']?.toString() ?? 'Available').trim();
      final isOcc = p['isOccupied'] == true ||
          (owner.isNotEmpty && owner.toLowerCase() != 'available');
      if (isOcc) bookedCount++;
    }
    final int availableCount = totalPlotsCount - bookedCount;

    final filteredPlots = allPlots.where((item) {
      final owner = (item['ownerName']?.toString() ?? 'Available').trim();
      final isOccupied = item['isOccupied'] == true ||
          (owner.isNotEmpty && owner.toLowerCase() != 'available');
      if (_plotStatusFilter == 'booked' && !isOccupied) return false;
      if (_plotStatusFilter == 'available' && isOccupied) return false;
      if (query.isNotEmpty) {
        final gNum = item['globalPlotNumber']?.toString() ?? '';
        final lNum = item['localPlotNumber']?.toString() ?? '';
        final planet = item['planetName']?.toString().toLowerCase() ?? '';
        final code = item['planetCode']?.toString().toLowerCase() ?? '';
        return gNum.contains(query) ||
            lNum.contains(query) ||
            planet.contains(query) ||
            code.contains(query) ||
            owner.toLowerCase().contains(query);
      }
      return true;
    }).toList()
      ..sort((a, b) => (b['globalPlotNumber'] as int)
          .compareTo(a['globalPlotNumber'] as int));

    final int plotsToShow =
        math.min(filteredPlots.length, _displayedPlotsLimit);

    final allIslands = PoketCosmosAllocationService.getAllIslandsCatalog(
      maxWaves: _activeWaveCount,
    ).reversed.toList();
    final filteredIslands = allIslands.where((isl) {
      if (query.isEmpty) return true;
      final iName = isl['islandName']?.toString().toLowerCase() ?? '';
      final pName = isl['planetName']?.toString().toLowerCase() ?? '';
      final street = isl['streetName']?.toString().toLowerCase() ?? '';
      return iName.contains(query) ||
          pName.contains(query) ||
          street.contains(query);
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF0B0F19),
      body: SafeArea(
        child: Stack(
          children: [
            Column(
              children: [
                _buildMinimalHeader(),
                Expanded(
                  child: CustomScrollView(
                    slivers: [
                      // 1. +400 PS Reward Video
                      SliverToBoxAdapter(child: _buildRewardVideoCard()),

                      // 2. Story-Card Planet Showcase (Atmosphere + User's Level House)
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: 380,
                          child: PageView.builder(
                            controller: _planetPageController,
                            itemCount: colonies.length,
                            itemBuilder: (context, index) {
                              final colony = colonies[index];
                              return _buildStoryPlanetCard(colony);
                            },
                          ),
                        ),
                      ),

                      // 2B. Luxury Homes Horizontal Shelf (above Planets & Plots | Defenses tabs)
                      SliverToBoxAdapter(
                        child: _buildLuxuryHomesShelf(),
                      ),

                      // 3. Tabs ABOVE Search Bar: `🪐 Planets` | `🛡️ Defenses`
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(16, 4, 16, 10),
                          child: Row(
                            children: [
                              Expanded(
                                child: _buildTopModeTab(
                                  index: 1,
                                  emoji: '🪐',
                                  label: 'Planets & Plots',
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: _buildTopModeTab(
                                  index: 0,
                                  emoji: '🛡️',
                                  label: 'Defenses',
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // 4A. When Planets & Plots Tab is Active: Search Bar + Free/Claimed/All + Grid
                      if (_selectedCategory == 1) ...[
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                            child: Column(
                              children: [
                                TextField(
                                  controller: _searchController,
                                  onChanged: (val) => setState(() {
                                    _searchQuery = val;
                                    _displayedPlotsLimit = 60;
                                  }),
                                  style: GoogleFonts.inter(
                                      color: Colors.white, fontSize: 13),
                                  decoration: InputDecoration(
                                    hintText:
                                        'Search plots, planets, islands, owners...',
                                    hintStyle: GoogleFonts.inter(
                                        color: Colors.white38, fontSize: 12.5),
                                    prefixIcon: const Icon(Icons.search_rounded,
                                        color: Color(0xFF38BDF8), size: 20),
                                    suffixIcon: _searchQuery.isNotEmpty
                                        ? IconButton(
                                            icon: const Icon(
                                                Icons.close_rounded,
                                                color: Colors.white54,
                                                size: 18),
                                            onPressed: () {
                                              _searchController.clear();
                                              setState(() => _searchQuery = '');
                                            },
                                          )
                                        : null,
                                    filled: true,
                                    fillColor: const Color(0xFF161B22),
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 14, vertical: 10),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14),
                                      borderSide: const BorderSide(
                                          color: Colors.white12),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14),
                                      borderSide: const BorderSide(
                                          color: Colors.white12),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14),
                                      borderSide: const BorderSide(
                                          color: Color(0xFF38BDF8)),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Row(
                                  children: [
                                    Expanded(
                                      child: _buildSubTabChip(
                                        label: 'Plots ($totalPlotsCount)',
                                        isSelected: _directorySubTab == 0,
                                        onTap: () => setState(
                                            () => _directorySubTab = 0),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: _buildSubTabChip(
                                        label:
                                            'Islands (${filteredIslands.length})',
                                        isSelected: _directorySubTab == 1,
                                        onTap: () => setState(
                                            () => _directorySubTab = 1),
                                      ),
                                    ),
                                  ],
                                ),
                                if (_directorySubTab == 0) ...[
                                  const SizedBox(height: 10),
                                  // FREE first, CLAIMED second, ALL last!
                                  Row(
                                    children: [
                                      _buildFilterPill(
                                          'available',
                                          'Free ($availableCount)',
                                          const Color(0xFF34D399)),
                                      const SizedBox(width: 6),
                                      _buildFilterPill(
                                          'booked',
                                          'Claimed ($bookedCount)',
                                          const Color(0xFFFCA5A5)),
                                      const SizedBox(width: 6),
                                      _buildFilterPill(
                                          'all',
                                          'All ($totalPlotsCount)',
                                          Colors.white70),
                                    ],
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                        if (_directorySubTab == 0) ...[
                          SliverPadding(
                            padding: const EdgeInsets.fromLTRB(14, 4, 14, 12),
                            sliver: SliverGrid(
                              gridDelegate:
                                  const SliverGridDelegateWithMaxCrossAxisExtent(
                                maxCrossAxisExtent: 118,
                                childAspectRatio: 0.78,
                                crossAxisSpacing: 8,
                                mainAxisSpacing: 8,
                              ),
                              delegate: SliverChildBuilderDelegate(
                                (context, idx) {
                                  final plot = filteredPlots[idx];
                                  final gNum = plot['globalPlotNumber'] as int;
                                  final lNum = plot['localPlotNumber'] as int;
                                  final wave = plot['wave'] as int? ?? 1;
                                  final code = plot['planetCode'] as String;
                                  final planetName =
                                      plot['planetName'] as String;
                                  final ownerName =
                                      (plot['ownerName']?.toString() ??
                                              'Available')
                                          .trim();
                                  final isOccupied =
                                      plot['isOccupied'] == true ||
                                          (ownerName.isNotEmpty &&
                                              ownerName.toLowerCase() !=
                                                  'available');
                                  final price = PoketCosmosAllocationService
                                      .calculatePlotMarketPrice(
                                    wave: wave,
                                    planetCode: code,
                                    localPlotNumber: lNum,
                                  );
                                  final canAfford = _currentPS >= price;

                                  return GestureDetector(
                                    onTap: () {
                                      HapticFeedback.lightImpact();
                                      if (isOccupied) {
                                        final uid =
                                            plot['userId']?.toString() ??
                                                'resident_$gNum';
                                        final myId = Supabase.instance.client
                                            .auth.currentUser?.id;
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                PocketCitadelAttackPage(
                                              neighbor: PocketNeighbor(
                                                id: uid,
                                                name: ownerName,
                                                day:
                                                    (plot['day'] as int?) ?? 10,
                                                streak: 3,
                                                rank: 'Resident',
                                                paletteId: 'gold',
                                                isMe:
                                                    myId != null && uid == myId,
                                                statusMessage:
                                                    '$planetName • Plot #$gNum',
                                                planetCode: code,
                                                planetName: planetName,
                                                plotNumber: gNum,
                                              ),
                                            ),
                                          ),
                                        );
                                      } else {
                                        // Tap on Free Plot card -> Zoom into that plot on the island (just like Search!)
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (_) =>
                                                PoketCosmosResidentIslandView(
                                              targetPlanetCode: code,
                                              targetPlotNumber: gNum,
                                              targetWave: wave,
                                            ),
                                          ),
                                        );
                                      }
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.all(7),
                                      decoration: BoxDecoration(
                                        color: isOccupied
                                            ? const Color(0xFF161B22)
                                            : const Color(0xFF0F172A),
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: isOccupied
                                              ? Colors.white12
                                              : (canAfford
                                                  ? const Color(0xFF10B981)
                                                  : Colors.white24),
                                          width: 0.9,
                                        ),
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                '#$gNum',
                                                style: GoogleFonts.outfit(
                                                  color: Colors.white,
                                                  fontSize: 11.5,
                                                  fontWeight: FontWeight.w900,
                                                ),
                                              ),
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 4,
                                                        vertical: 1.5),
                                                decoration: BoxDecoration(
                                                  color: isOccupied
                                                      ? Colors.redAccent
                                                          .withValues(
                                                              alpha: 0.18)
                                                      : const Color(0xFF10B981)
                                                          .withValues(
                                                              alpha: 0.2),
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                ),
                                                child: Text(
                                                  isOccupied
                                                      ? 'CLAIMED'
                                                      : 'FREE',
                                                  style: GoogleFonts.outfit(
                                                    color: isOccupied
                                                        ? const Color(
                                                            0xFFFCA5A5)
                                                        : const Color(
                                                            0xFF34D399),
                                                    fontSize: 8,
                                                    fontWeight: FontWeight.w900,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                          Text(
                                            '$code · W$wave',
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                            style: GoogleFonts.inter(
                                              color: Colors.white54,
                                              fontSize: 9.5,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          if (isOccupied)
                                            Text(
                                              ownerName,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: GoogleFonts.inter(
                                                color: Colors.white70,
                                                fontSize: 10,
                                                fontWeight: FontWeight.w600,
                                              ),
                                            )
                                          else
                                            GestureDetector(
                                              onTap: () {
                                                HapticFeedback.mediumImpact();
                                                _confirmAndBuyPlot(
                                                  planetCode: code,
                                                  planetName: planetName,
                                                  localPlot: lNum,
                                                  globalPlot: gNum,
                                                  wave: wave,
                                                  price: price,
                                                );
                                              },
                                              child: Container(
                                                width: double.infinity,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 3.5),
                                                decoration: BoxDecoration(
                                                  color: canAfford
                                                      ? const Color(0xFFFFD700)
                                                      : Colors.white10,
                                                  borderRadius:
                                                      BorderRadius.circular(7),
                                                ),
                                                child: Text(
                                                  '🪙 $price',
                                                  textAlign: TextAlign.center,
                                                  style: GoogleFonts.outfit(
                                                    color: canAfford
                                                        ? Colors.black
                                                        : Colors.white54,
                                                    fontSize: 10,
                                                    fontWeight: FontWeight.w900,
                                                  ),
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  );
                                },
                                childCount: plotsToShow,
                              ),
                            ),
                          ),
                          if (plotsToShow < filteredPlots.length)
                            SliverToBoxAdapter(
                              child: Padding(
                                padding:
                                    const EdgeInsets.fromLTRB(16, 4, 16, 24),
                                child: OutlinedButton(
                                  onPressed: () => setState(
                                      () => _displayedPlotsLimit += 60),
                                  style: OutlinedButton.styleFrom(
                                    foregroundColor: const Color(0xFF38BDF8),
                                    side: const BorderSide(
                                        color: Color(0xFF38BDF8)),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: Text(
                                    'Load More Plots (${filteredPlots.length - plotsToShow} remaining)',
                                    style: GoogleFonts.outfit(
                                        fontWeight: FontWeight.w800),
                                  ),
                                ),
                              ),
                            ),
                        ] else ...[
                          SliverPadding(
                            padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                            sliver: SliverList(
                              delegate: SliverChildBuilderDelegate(
                                (context, idx) {
                                  final isl = filteredIslands[idx];
                                  final colony =
                                      isl['colony'] as CelestialColonyInfo;
                                  final islandName =
                                      isl['islandName'] as String;
                                  final planetName =
                                      isl['planetName'] as String;
                                  final climate = isl['climate'] as String;
                                  final street = isl['streetName'] as String;
                                  final wave = isl['wave'] as int? ?? 1;

                                  return Container(
                                    margin: const EdgeInsets.only(bottom: 10),
                                    padding: const EdgeInsets.all(12),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF0F172A)
                                          .withValues(alpha: 0.9),
                                      borderRadius: BorderRadius.circular(16),
                                      border: Border.all(
                                        color: colony.landColor
                                            .withValues(alpha: 0.4),
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Container(
                                          width: 44,
                                          height: 44,
                                          decoration: BoxDecoration(
                                            gradient: LinearGradient(
                                              colors: [
                                                colony.landColor,
                                                colony.waterColor
                                              ],
                                              begin: Alignment.topLeft,
                                              end: Alignment.bottomRight,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(12),
                                          ),
                                          alignment: Alignment.center,
                                          child: Text(
                                            PoketCosmosDistanceService.instance
                                                .getPlanetEmoji(colony.code),
                                            style:
                                                const TextStyle(fontSize: 20),
                                          ),
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                islandName,
                                                style: GoogleFonts.outfit(
                                                  color: Colors.white,
                                                  fontSize: 14.5,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                              Text(
                                                '$planetName • $street',
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                style: GoogleFonts.inter(
                                                  color:
                                                      const Color(0xFF94A3B8),
                                                  fontSize: 11,
                                                ),
                                              ),
                                              Text(
                                                climate,
                                                style: GoogleFonts.inter(
                                                  color:
                                                      const Color(0xFF38BDF8),
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            HapticFeedback.lightImpact();
                                            Navigator.push(
                                              context,
                                              MaterialPageRoute(
                                                builder: (_) =>
                                                    PoketCosmosResidentIslandView(
                                                  targetPlanetCode: colony.code,
                                                  targetWave: wave,
                                                ),
                                              ),
                                            );
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 11, vertical: 7),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFFFFC00),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Text(
                                              'EXPLORE',
                                              style: GoogleFonts.outfit(
                                                color: Colors.black,
                                                fontSize: 10.5,
                                                fontWeight: FontWeight.w900,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                                childCount: filteredIslands.length,
                              ),
                            ),
                          ),
                        ],
                      ] else ...[
                        // 4B. When Defenses Tab is Active (inline below Story Cards!)
                        SliverToBoxAdapter(
                          child: Container(
                            margin: const EdgeInsets.fromLTRB(16, 0, 16, 10),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 9),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: const Color(0xFF38BDF8)
                                    .withValues(alpha: 0.4),
                                width: 1,
                              ),
                            ),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(7),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF38BDF8)
                                        .withValues(alpha: 0.15),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Text('🛡️',
                                      style: TextStyle(fontSize: 16)),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                        ),
                        if (_isLoading)
                          const SliverToBoxAdapter(
                            child: Padding(
                              padding: EdgeInsets.all(32),
                              child: Center(
                                child: CircularProgressIndicator(
                                    color: Color(0xFF38BDF8)),
                              ),
                            ),
                          )
                        else
                          SliverPadding(
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                            sliver: SliverList(
                              delegate: SliverChildBuilderDelegate(
                                (context, index) => _buildDefenseItemCard(
                                    PocketCitadelStoreService.catalog[index]),
                                childCount:
                                    PocketCitadelStoreService.catalog.length,
                              ),
                            ),
                          ),
                      ],
                    ],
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
        ),
      ),
    );
  }

  Widget _buildStoryPlanetCard(CelestialColonyInfo colony) {
    const double worldW = 1800.0;
    const double worldH = 1600.0;
    const double groundY = 920.0;
    const double houseW = 360.0;
    const double houseH = 320.0;

    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 4, 6, 12),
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
          child: Stack(
            children: [
              // Scaled 1800x1600 Attacking-Profile World (Sky + Terrain + User's Level House)
              Positioned.fill(
                child: FittedBox(
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                  child: SizedBox(
                    width: worldW,
                    height: worldH,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: CustomPaint(
                            painter: CitadelInfiniteOceanSkyBackdropPainter(
                              isNight: false,
                              ambientProg: 0.25,
                              planetCode: colony.code,
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: CustomPaint(
                            painter: CitadelScenicLandscapePainter(
                              groundBaseY: groundY,
                              isNight: false,
                              isDay90: _userLevel >= 90,
                              ambientProg: 0.25,
                              planetCode: colony.code,
                            ),
                          ),
                        ),
                        Positioned(
                          left: (worldW - houseW) / 2,
                          top: groundY - 14.0 - houseH,
                          width: houseW,
                          height: houseH,
                          child: IgnorePointer(
                            child: FlameEnglishHouseWidget(
                              currentDay: _userLevel,
                              streak: 1,
                              showTestingControls: false,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                height: 130,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.88),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 16,
                right: 16,
                bottom: 14,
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
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () => _openPlanetSampleView(colony),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              backgroundColor:
                                  Colors.black.withValues(alpha: 0.45),
                              side: const BorderSide(
                                  color: Colors.white70, width: 1.2),
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              'Sample',
                              style: GoogleFonts.outfit(
                                fontSize: 13,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: ElevatedButton(
                            onPressed: () => _openPlanetIslandsDetail(colony),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFFFC00),
                              foregroundColor: Colors.black,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            child: Text(
                              'Islands',
                              style: GoogleFonts.outfit(
                                fontSize: 13,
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
          ),
        ),
      ),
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
              'POKET STORE',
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
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: _rewardedRemaining > 0
              ? const Color(0xFF10B981).withValues(alpha: 0.6)
              : Colors.white12,
          width: 1.0,
        ),
      ),
      child: Row(
        children: [
          const Text('📺', style: TextStyle(fontSize: 16)),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '+400 PS Free',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Text(
                  _rewardedRemaining > 0
                      ? '$_rewardedRemaining/5 left today'
                      : '5/5 claimed today',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.inter(
                    color: _rewardedRemaining > 0
                        ? const Color(0xFF6EE7B7)
                        : Colors.white54,
                    fontSize: 10,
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

  Widget _buildTopModeTab({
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
              : const Color(0xFF161B22),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected ? const Color(0xFF38BDF8) : Colors.white12,
            width: isSelected ? 1.4 : 1.0,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 15)),
            const SizedBox(width: 6),
            Text(
              label,
              style: GoogleFonts.outfit(
                color: isSelected ? const Color(0xFF38BDF8) : Colors.white70,
                fontWeight: FontWeight.w800,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDefenseItemCard(CitadelDefenseItem item) {
    final isRepairKit = item.id == 'fortress_repair';
    final isOwned = _ownedDefenses.contains(item.id);
    final isEquipped = _equippedDefenses.contains(item.id);
    final canAfford = _currentPS >= item.pricePS;

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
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
              child: Text(item.icon, style: const TextStyle(fontSize: 22)),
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
                        color: item.themeColor.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        isRepairKit ? '100% HP' : '+${item.extraGates} Gates',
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
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2.5),
                  decoration: BoxDecoration(
                    color: item.themeColor.withValues(alpha: 0.12),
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
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                          foregroundColor:
                              canAfford ? Colors.black : Colors.white38,
                          elevation: 0,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 13, vertical: 7),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(9),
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
                            borderRadius: BorderRadius.circular(9),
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
                                    : Icons.add_moderator_rounded,
                                size: 13,
                                color:
                                    isEquipped ? Colors.black : Colors.white70,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                isEquipped ? 'EQUIPPED' : 'EQUIP',
                                style: GoogleFonts.outfit(
                                  color:
                                      isEquipped ? Colors.black : Colors.white,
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
  }

  Widget _buildSubTabChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF38BDF8).withValues(alpha: 0.2)
              : const Color(0xFF161B22),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? const Color(0xFF38BDF8) : Colors.white12,
          ),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: GoogleFonts.outfit(
            color: isSelected ? const Color(0xFF38BDF8) : Colors.white70,
            fontSize: 12,
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
    );
  }

  Widget _buildFilterPill(String value, String label, Color activeColor) {
    final selected = _plotStatusFilter == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() {
          _plotStatusFilter = value;
          _displayedPlotsLimit = 60;
        }),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color: selected
                ? activeColor.withValues(alpha: 0.18)
                : const Color(0xFF161B22),
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: selected ? activeColor : Colors.white12,
            ),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: GoogleFonts.outfit(
              color: selected ? activeColor : Colors.white60,
              fontSize: 10.5,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _handleBuyLuxuryHome(LuxuryHomeModel home) async {
    if (_isBuyingLuxury) return;
    setState(() => _isBuyingLuxury = true);

    final res = await LuxuryHomeService.instance.buyLuxuryHome(home);
    if (!mounted) return;

    setState(() => _isBuyingLuxury = false);

    if (res['success'] == true) {
      HapticFeedback.heavyImpact();
      await _loadStoreData();
      widget.onPurchased?.call();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '🏛️ You now own ${home.name}! Next market price: ${res['next_price_ps']} PS',
            style: GoogleFonts.outfit(fontWeight: FontWeight.w700),
          ),
          backgroundColor: const Color(0xFF10B981),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            (res['error'] ?? 'Could not purchase Luxury Home').toString(),
            style: GoogleFonts.outfit(fontWeight: FontWeight.w700),
          ),
          backgroundColor: const Color(0xFFEF4444),
        ),
      );
    }
  }

  Widget _buildLuxuryHomesShelf() {
    final myUid = SupaFlow.client.auth.currentUser?.id ?? '';
    final colony = _activeUserColony;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 6),
          child: Row(
            children: [
              const Text('🏛️', style: TextStyle(fontSize: 16)),
              const SizedBox(width: 6),
              Text(
                'LUXURY HOMES',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.8,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFF59E0B).withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: const Color(0xFFF59E0B).withValues(alpha: 0.6),
                  ),
                ),
                child: Text(
                  '${colony.planetName} • ${_luxuryHomes.length}',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFFFBBF24),
                    fontSize: 9.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                'Tap to Preview',
                style: GoogleFonts.inter(
                  color: Colors.white54,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 380,
          child: _luxuryHomes.isEmpty
              ? Center(
                  child: Text(
                    'Loading Luxury Homes...',
                    style: GoogleFonts.inter(
                      color: Colors.white38,
                      fontSize: 12,
                    ),
                  ),
                )
              : PageView.builder(
                  controller: _luxuryPageController,
                  itemCount: _luxuryHomes.length,
                  itemBuilder: (context, index) {
                    final home = _luxuryHomes[index];
                    final isMine =
                        myUid.isNotEmpty && home.currentOwnerId == myUid;
                    return _buildStoryLuxuryHomeCard(home, colony, isMine);
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildStoryLuxuryHomeCard(
    LuxuryHomeModel home,
    CelestialColonyInfo colony,
    bool isMine,
  ) {
    const double worldW = 1800.0;
    const double worldH = 1600.0;
    const double groundY = 920.0;
    final bool isSkyscraper = home.slug == 'furj_khalifa';
    final bool isLargeLandmark =
        home.slug == 'raj_mahal' || home.slug == 'marina_skycrest';
    final double houseW =
        isSkyscraper ? 500.0 : (isLargeLandmark ? 620.0 : 480.0);
    final double houseH =
        isSkyscraper ? 740.0 : (isLargeLandmark ? 560.0 : 460.0);

    void openSample() {
      HapticFeedback.mediumImpact();
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => _LuxuryHomeSamplePreviewPage(
            home: home,
            colony: colony,
            userLevel: _userLevel,
            isMine: isMine,
            onBuyTap: _handleBuyLuxuryHome,
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 4, 6, 12),
      child: GestureDetector(
        onTap: openSample,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            border: Border.all(
              color: isMine
                  ? const Color(0xFF10B981)
                  : const Color(0xFFF59E0B).withValues(alpha: 0.72),
              width: 1.6,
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
          child: Stack(
            children: [
              // Scaled 1800x1600 Attacking-Profile World (User's Active Planet Atmosphere + Luxury Home)
              Positioned.fill(
                child: FittedBox(
                  fit: BoxFit.cover,
                  alignment: Alignment.center,
                  child: SizedBox(
                    width: worldW,
                    height: worldH,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: CustomPaint(
                            painter: CitadelInfiniteOceanSkyBackdropPainter(
                              isNight: false,
                              ambientProg: 0.25,
                              planetCode: colony.code,
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: CustomPaint(
                            painter: CitadelScenicLandscapePainter(
                              groundBaseY: groundY,
                              isNight: false,
                              isDay90: _userLevel >= 90,
                              ambientProg: 0.25,
                              planetCode: colony.code,
                            ),
                          ),
                        ),
                        Positioned(
                          left: (worldW - houseW) / 2,
                          top: groundY - 14.0 - houseH,
                          width: houseW,
                          height: houseH,
                          child: IgnorePointer(
                            child: LuxuryHomeArtworkWidget(slug: home.slug),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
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
                        Colors.black.withValues(alpha: 0.90),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ),
              // Top badges
              Positioned(
                top: 12,
                left: 12,
                right: 12,
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 9, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: const Color(0xFFF59E0B).withValues(alpha: 0.6),
                        ),
                      ),
                      child: Text(
                        '${colony.planetName} Sample',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 9, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.65),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: const Color(0xFFEF4444).withValues(alpha: 0.7),
                        ),
                      ),
                      child: Text(
                        '⚔️ +${home.extraQuestions} Qs',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFFFCA5A5),
                          fontSize: 10.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Bottom title + owner + Buy / Deed / Test controls
              Positioned(
                left: 14,
                right: 14,
                bottom: 12,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      home.name,
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    Text(
                      '${home.subtitle} • Owner: ${home.isUnclaimed ? 'Unclaimed' : (isMine ? 'You 👑' : home.currentOwnerName)}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.inter(
                        color:
                            isMine ? const Color(0xFF34D399) : Colors.white70,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: isMine || _isBuyingLuxury
                                ? null
                                : () => _handleBuyLuxuryHome(home),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 9),
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: isMine
                                      ? const [
                                          Color(0xFF10B981),
                                          Color(0xFF059669),
                                        ]
                                      : const [
                                          Color(0xFFF59E0B),
                                          Color(0xFFD97706),
                                        ],
                                ),
                                borderRadius: BorderRadius.circular(11),
                              ),
                              child: FittedBox(
                                fit: BoxFit.scaleDown,
                                child: Text(
                                  isMine
                                      ? 'OWNED'
                                      : '🪙 ${home.currentPricePs} PS',
                                  style: GoogleFonts.outfit(
                                    color: isMine
                                        ? Colors.white
                                        : const Color(0xFF0F172A),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        GestureDetector(
                          onTap: openSample,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 9),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFF8B5CF6), Color(0xFF6D28D9)],
                              ),
                              borderRadius: BorderRadius.circular(11),
                              border: Border.all(
                                color: const Color(0xFFC4B5FD),
                              ),
                            ),
                            child: Text(
                              'SAMPLE',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        GestureDetector(
                          onTap: () => LuxuryHomeDeedSheet.show(
                            context,
                            home: home,
                            allowBuy: !isMine,
                            allowAttack: !isMine && !home.isUnclaimed,
                            onBuyTap: _handleBuyLuxuryHome,
                            onAttackTap: () {
                              if (home.currentOwnerId == null) return;
                              PocketCitadelAttackPage.openForUser(
                                context,
                                userId: home.currentOwnerId!,
                                targetName: home.currentOwnerName,
                              );
                            },
                            onOpenUserProfile: (uid, name) {
                              PocketCitadelAttackPage.openForUser(
                                context,
                                userId: uid,
                                targetName: name,
                              );
                            },
                          ),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 11, vertical: 9),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.14),
                              borderRadius: BorderRadius.circular(11),
                              border: Border.all(color: Colors.white30),
                            ),
                            child: const Text(
                              '📜',
                              style: TextStyle(fontSize: 13),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// 🌌 Full-Screen Attacking-Profile Atmosphere Sample View (1800x1600 Interactive World)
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
  final TransformationController _transformationController =
      TransformationController();
  bool _hasInitializedTransform = false;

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
    _transformationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const double worldW = 1800.0;
    const double worldH = 1600.0;
    const double groundY = 920.0;
    const double houseW = 360.0;
    const double houseH = 320.0;
    const double houseLeft = (worldW - houseW) / 2;
    const double houseTop = groundY - 14.0 - houseH;

    const Color skyFallback = Color(0xFF0284C7);

    return Scaffold(
      backgroundColor: skyFallback,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;
          final h = constraints.maxHeight;
          final double baseMinScale = math.max(w / worldW, h / worldH);
          final double minScale = (w <= 0) ? 0.30 : baseMinScale;
          const double maxScale = 3.5;
          final double defaultScale = (w <= 0)
              ? 1.0
              : math.min(maxScale, math.max(minScale, w / (houseW * 1.05)));

          if (!_hasInitializedTransform && w > 0 && h > 0) {
            _hasInitializedTransform = true;
            const double houseCenterX = worldW / 2;
            const double houseCenterY = houseTop + (houseH * 0.52);

            const double maxTx = 0.0;
            final double minTx = -((worldW * defaultScale) - w);
            final double safeMinTx = minTx < maxTx ? minTx : maxTx;
            final double tx = ((w / 2) - (houseCenterX * defaultScale))
                .clamp(safeMinTx, maxTx);

            const double maxTy = 0.0;
            final double minTy = -((worldH * defaultScale) - h);
            final double safeMinTy = minTy < maxTy ? minTy : maxTy;
            final double targetTy =
                ((h * 0.44) - (houseCenterY * defaultScale));
            final double ty = targetTy.clamp(safeMinTy, maxTy);

            final initialMatrix = Matrix4.identity();
            initialMatrix.setEntry(0, 0, defaultScale);
            initialMatrix.setEntry(1, 1, defaultScale);
            initialMatrix.setEntry(0, 3, tx);
            initialMatrix.setEntry(1, 3, ty);
            _transformationController.value = initialMatrix;
          }

          return Stack(
            clipBehavior: Clip.none,
            children: [
              // 1. Infinite Sky & Ocean Backdrop (100% full screen)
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
              // 2. Interactive 1800x1600 Attacking-Profile Estate World
              Positioned.fill(
                child: InteractiveViewer(
                  transformationController: _transformationController,
                  minScale: minScale,
                  maxScale: maxScale,
                  boundaryMargin: EdgeInsets.zero,
                  constrained: false,
                  clipBehavior: Clip.hardEdge,
                  child: SizedBox(
                    width: worldW,
                    height: worldH,
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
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
                        Positioned(
                          left: houseLeft,
                          top: houseTop,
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
                      ],
                    ),
                  ),
                ),
              ),
              // 3. Minimal Top Bar (Pinned cleanly at top)
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  bottom: false,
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
              ),
              // 4. Bottom CTAs: "Buy the Plot" & "Visit the Island"
              Positioned(
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.fromLTRB(
                      16, 18, 16, MediaQuery.of(context).padding.bottom + 14),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.72),
                        Colors.black.withValues(alpha: 0.90),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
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
      maxWaves: math.max(2, widget.activeWaveCount + 1),
    );
    final planetPlots = allPlots.where((item) {
      final code = item['planetCode']?.toString().toUpperCase() ?? '';
      return code == widget.colony.code.toUpperCase();
    }).toList();

    final freePlanetPlots = planetPlots.where((item) {
      final owner = (item['ownerName']?.toString() ?? 'Available').trim();
      final isOccupied = item['isOccupied'] == true ||
          (owner.isNotEmpty && owner.toLowerCase() != 'available');
      return !isOccupied;
    }).toList()
      ..sort((a, b) => (a['globalPlotNumber'] as int)
          .compareTo(b['globalPlotNumber'] as int));

    final claimedPlanetPlots = planetPlots.where((item) {
      final owner = (item['ownerName']?.toString() ?? 'Available').trim();
      final isOccupied = item['isOccupied'] == true ||
          (owner.isNotEmpty && owner.toLowerCase() != 'available');
      return isOccupied;
    }).toList()
      ..sort((a, b) => (a['globalPlotNumber'] as int)
          .compareTo(b['globalPlotNumber'] as int));

    return DefaultTabController(
      length: 2,
      child: Scaffold(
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
            widget.colony.planetName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w900,
            ),
          ),
          bottom: TabBar(
            indicatorColor: const Color(0xFF10B981),
            labelColor: const Color(0xFF10B981),
            unselectedLabelColor: Colors.white60,
            labelStyle:
                GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.w800),
            tabs: [
              Tab(text: 'Free Plots (${freePlanetPlots.length})'),
              Tab(text: 'Claimed (${claimedPlanetPlots.length})'),
            ],
          ),
        ),
        body: Stack(
          children: [
            TabBarView(
              children: [
                // Tab 1: Free Plots
                freePlanetPlots.isEmpty
                    ? Center(
                        child: Text(
                          'No free plots available in current waves.',
                          style: GoogleFonts.outfit(color: Colors.white60),
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.all(14),
                        gridDelegate:
                            const SliverGridDelegateWithMaxCrossAxisExtent(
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
                          final price = PoketCosmosAllocationService
                              .calculatePlotMarketPrice(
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
                                    widget.colony.waterColor
                                        .withValues(alpha: 0.45),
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
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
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
                                          borderRadius:
                                              BorderRadius.circular(6),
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
                              ),
                            ),
                          );
                        },
                      ),
                // Tab 2: Claimed Plots
                claimedPlanetPlots.isEmpty
                    ? Center(
                        child: Text(
                          'No claimed plots on ${widget.colony.planetName} yet.',
                          style: GoogleFonts.outfit(color: Colors.white60),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.all(14),
                        itemCount: claimedPlanetPlots.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 8),
                        itemBuilder: (context, idx) {
                          final plot = claimedPlanetPlots[idx];
                          final gNum = plot['globalPlotNumber'] as int;
                          final lNum = plot['localPlotNumber'] as int;
                          final wave = plot['wave'] as int? ?? 1;
                          final owner =
                              plot['ownerName']?.toString() ?? 'Citizen #$gNum';
                          final uid =
                              plot['userId']?.toString() ?? 'resident_$gNum';
                          final myId =
                              Supabase.instance.client.auth.currentUser?.id;
                          return GestureDetector(
                            onTap: () {
                              HapticFeedback.lightImpact();
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => PocketCitadelAttackPage(
                                    neighbor: PocketNeighbor(
                                      id: uid,
                                      name: owner,
                                      day: (plot['day'] as int?) ?? 10,
                                      streak: 3,
                                      rank: 'Resident',
                                      paletteId: 'gold',
                                      isMe: myId != null && uid == myId,
                                      statusMessage:
                                          '${widget.colony.planetName} • Plot #$gNum',
                                      planetCode: widget.colony.code,
                                      planetName: widget.colony.planetName,
                                      plotNumber: gNum,
                                    ),
                                  ),
                                ),
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 10),
                              decoration: BoxDecoration(
                                color: const Color(0xFF131B2E),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: Colors.white12),
                              ),
                              child: Row(
                                children: [
                                  const Text('🏠',
                                      style: TextStyle(fontSize: 18)),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          owner,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: GoogleFonts.outfit(
                                            color: Colors.white,
                                            fontWeight: FontWeight.w800,
                                            fontSize: 13,
                                          ),
                                        ),
                                        Text(
                                          'Plot #$gNum · Wave $wave (#$lNum)',
                                          style: GoogleFonts.inter(
                                            color: Colors.white54,
                                            fontSize: 11,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color:
                                          Colors.amber.withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      'Claimed',
                                      style: GoogleFonts.outfit(
                                        color: Colors.amberAccent,
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
              ],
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
      ),
    );
  }
}

/// 🏛️ Full-Screen Luxury Home Atmosphere Sample View (1800x1600 Interactive World)
class _LuxuryHomeSamplePreviewPage extends StatefulWidget {
  final LuxuryHomeModel home;
  final CelestialColonyInfo colony;
  final int userLevel;
  final bool isMine;
  final Future<void> Function(LuxuryHomeModel home) onBuyTap;

  const _LuxuryHomeSamplePreviewPage({
    required this.home,
    required this.colony,
    required this.userLevel,
    required this.isMine,
    required this.onBuyTap,
  });

  @override
  State<_LuxuryHomeSamplePreviewPage> createState() =>
      _LuxuryHomeSamplePreviewPageState();
}

class _LuxuryHomeSamplePreviewPageState
    extends State<_LuxuryHomeSamplePreviewPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ambientController;
  final TransformationController _transformationController =
      TransformationController();
  bool _hasInitializedTransform = false;

  @override
  void initState() {
    super.initState();
    _ambientController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 8),
    )..repeat();
  }

  @override
  void dispose() {
    _ambientController.dispose();
    _transformationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const double worldW = 1800.0;
    const double worldH = 1600.0;
    const double groundY = 920.0;
    final bool isSkyscraper = widget.home.slug == 'furj_khalifa';
    final bool isLargeLandmark = widget.home.slug == 'raj_mahal' ||
        widget.home.slug == 'marina_skycrest';
    final double houseW =
        isSkyscraper ? 500.0 : (isLargeLandmark ? 620.0 : 480.0);
    final double houseH =
        isSkyscraper ? 760.0 : (isLargeLandmark ? 560.0 : 460.0);
    final double houseLeft = (worldW - houseW) / 2;
    final double houseTop = groundY - 14.0 - houseH;

    return Scaffold(
      backgroundColor: const Color(0xFF0284C7),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final w = constraints.maxWidth;
          final h = constraints.maxHeight;
          final double baseMinScale = math.max(w / worldW, h / worldH);
          final double minScale = (w <= 0) ? 0.30 : baseMinScale;
          const double maxScale = 3.5;
          final double defaultScale = (w <= 0)
              ? 1.0
              : math.min(maxScale, math.max(minScale, w / (houseW * 1.15)));

          if (!_hasInitializedTransform && w > 0 && h > 0) {
            _hasInitializedTransform = true;
            const double houseCenterX = worldW / 2;
            double houseCenterY = houseTop + (houseH * 0.52);

            const double maxTx = 0.0;
            final double minTx = -((worldW * defaultScale) - w);
            final double safeMinTx = minTx < maxTx ? minTx : maxTx;
            final double tx = ((w / 2) - (houseCenterX * defaultScale))
                .clamp(safeMinTx, maxTx);

            const double maxTy = 0.0;
            final double minTy = -((worldH * defaultScale) - h);
            final double safeMinTy = minTy < maxTy ? minTy : maxTy;
            final double targetTy =
                ((h * 0.44) - (houseCenterY * defaultScale));
            final double ty = targetTy.clamp(safeMinTy, maxTy);

            final initialMatrix = Matrix4.identity();
            initialMatrix.setEntry(0, 0, defaultScale);
            initialMatrix.setEntry(1, 1, defaultScale);
            initialMatrix.setEntry(0, 3, tx);
            initialMatrix.setEntry(1, 3, ty);
            _transformationController.value = initialMatrix;
          }

          return Stack(
            children: [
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
              InteractiveViewer(
                transformationController: _transformationController,
                constrained: false,
                boundaryMargin: EdgeInsets.zero,
                minScale: minScale,
                maxScale: maxScale,
                child: SizedBox(
                  width: worldW,
                  height: worldH,
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: AnimatedBuilder(
                          animation: _ambientController,
                          builder: (context, _) {
                            return CustomPaint(
                              painter: CitadelScenicLandscapePainter(
                                groundBaseY: groundY,
                                isNight: false,
                                isDay90: widget.userLevel >= 90,
                                ambientProg: _ambientController.value,
                                planetCode: widget.colony.code,
                              ),
                            );
                          },
                        ),
                      ),
                      Positioned(
                        left: houseLeft,
                        top: houseTop,
                        width: houseW,
                        height: houseH,
                        child: IgnorePointer(
                          child: AnimatedBuilder(
                            animation: _ambientController,
                            builder: (context, _) {
                              return LuxuryHomeArtworkWidget(
                                slug: widget.home.slug,
                                ambientProg: _ambientController.value,
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: MediaQuery.of(context).padding.top + 10,
                left: 16,
                right: 16,
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.55),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white24),
                        ),
                        child: const Icon(
                          Icons.arrow_back_ios_new_rounded,
                          color: Colors.white,
                          size: 18,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.55),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color:
                                const Color(0xFFF59E0B).withValues(alpha: 0.6),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '${widget.home.name} • ${widget.colony.planetName}',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 13.5,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            Text(
                              'Owner: ${widget.isMine ? 'You 👑' : widget.home.currentOwnerName} • 🪙 ${widget.home.currentPricePs} PS',
                              style: GoogleFonts.inter(
                                color: const Color(0xFFFDE68A),
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                left: 16,
                right: 16,
                bottom: MediaQuery.of(context).padding.bottom + 18,
                child: Row(
                  children: [
                    if (!widget.isMine)
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () async {
                            Navigator.of(context).pop();
                            await widget.onBuyTap(widget.home);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFF59E0B),
                            foregroundColor: const Color(0xFF0F172A),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          icon: const Icon(Icons.shopping_bag_rounded),
                          label: Text(
                            '🪙 ${widget.home.currentPricePs} PS',
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.w900,
                              fontSize: 14,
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
