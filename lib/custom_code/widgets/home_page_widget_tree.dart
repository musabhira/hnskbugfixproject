import 'package:cached_network_image/cached_network_image.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_voice_call_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/discover_real_mates_strip.dart';
import 'package:pocket_mates_app/custom_code/widgets/notification_permission_banner.dart';
import 'package:pocket_mates_app/custom_code/services/poket_cosmos_allocation_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_president_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_tutorial_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/tutorial_chat_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/native_webrtc_call_screen.dart' show NativeWebRTCCallScreen;
import 'package:pocket_mates_app/custom_code/services/pocket_psc_exam_catalog.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_action_chat_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_citadel_attack_page.dart';
import 'package:pocket_mates_app/flutter_flow/flutter_flow_util.dart';
import 'package:pocket_mates_app/flutter_flow/flutter_flow_theme.dart';
import '/custom_code/widgets/index.dart';
import 'dart:async';
import 'dart:ui' as ui;
import 'dart:convert';
import 'dart:async' as async;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/custom_code/widgets/settings_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/contacts_sync_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart' as material;
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/whats_app_groups_provider.dart'
    as groups_provider;
import 'package:pocket_mates_app/custom_code/widgets/active_users_provider.dart';
import 'package:pocket_mates_app/custom_code/widgets/new_user_onboarding_dialog.dart';
import 'package:pocket_mates_app/custom_code/widgets/teams/teams_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/status_display_widget.dart';
import 'dart:io' as io;
import 'package:pocket_mates_app/custom_code/services/pocket_language_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/german_90day/german_tasks_master_hub.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_tasks_master_hub.dart';
import 'package:pocket_mates_app/custom_code/widgets/arabic_90day/arabic_tasks_master_hub.dart';
import 'package:pocket_mates_app/custom_code/widgets/hindi_21day/hindi_tasks_master_hub.dart';
import 'package:pocket_mates_app/custom_code/widgets/arabic_90day/curriculum_data/arabic_90day_curriculum_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_exam_selector_sheet.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_global_rank_list_view.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:math' as math;
import 'package:pocket_mates_app/custom_code/widgets/conversation_tile.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/english_learning_group_chat.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/audio_space/pocket_floating_audio_bar.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_audio_learning_library.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/audio_space/pocket_coffee_table_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/doodle_background_painter.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_mission_timer_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/admin_auth_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_mate_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_snap_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_home_navigation_controller.dart';
import 'package:pocket_mates_app/custom_code/widgets/snap/snap_view_dialog.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_robot_service.dart';
import 'package:pocket_mates_app/custom_code/services/contacts_name_service.dart';
import 'package:pocket_mates_app/custom_code/services/vibes_seen_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_connectivity_guard_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_fortress_defense_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_score_level_engine.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_trophy_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_citadel_fight_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_citadel_fight_dialog.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_talk_engine.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_audio_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/english_match/pocket_talk_card_swiper_dialog.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_vibes_upload_manager.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_kids_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_ranking_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/kids/pocket_kids_home_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/kids/pocket_pure_kids_home_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/kids/pocket_world_mode_selection_dialog.dart';
import 'package:pocket_mates_app/custom_code/widgets/pocketgang/pocket_spend_page.dart';
import 'package:pocket_mates_app/custom_code/services/app_store_review_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/ads/pocket_vip_promo_interstitial_dialog.dart';
import 'chat/pocket_homes_reels_feed_widget.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_world_ranking_trail_widget.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/english_hub_level_group_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_app_update_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/ads/admob_dual_engine_inspector_sheet.dart';
import 'package:pocket_mates_app/custom_code/widgets/subscription_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/pocketgang/poket_focus_page.dart';

// Aliases for WhatsApp Groups Provider to avoid naming conflicts
typedef ChatConversation = groups_provider.ChatConversation;
final conversationsProvider = groups_provider.conversationsProvider;

class HomePageWidgetTree extends ConsumerStatefulWidget {
  const HomePageWidgetTree({
    super.key,
    this.width,
    this.height,
  });

  final double? width;
  final double? height;

  // Hardcoded Color Palette
  static Color primaryColor = const Color(0xFFFFFC00);
  static Color secondaryColor = const Color(0xFFFFFC00);
  static Color accentColor = const Color(0xFFFFFC00);
  static const Color backgroundColor = material.Colors.black;
  static const Color textPrimary = Color(0xFFFFFFFF);
  static const Color textSecondary = Color(0xFF94A3B8);

  @override
  ConsumerState<HomePageWidgetTree> createState() => _HomePageWidgetTreeState();
}

class _HomePageWidgetTreeState extends ConsumerState<HomePageWidgetTree> {
  final supabase = SupaFlow.client;
  // final scaffoldKey = GlobalKey<ScaffoldState>(); // Removed ScaffoldKey
  // 5-Item Navigation: 0 = Homes, 1 = Community Hub, 2 = Target (Center Default), 3 = Chat, 4 = Profile
  int _currentIndex = 2;
  String? profileId;
  bool _isVerified = false;
  bool _isLoading = true;

  String? _currentUserId;
  // Preloaded Data for Profile
  Map<String, dynamic>? _preloadedProfile;
  String _followersCount = '0';
  String _followingCount = '0';
  List<Map<String, dynamic>> _userThreads = [];

  final _searchController = TextEditingController();
  String _searchQuery = '';
  int _chatTabIndex = 0;
  int _refreshKeyCount = 0;
  late PageController _pageController;
  int _searchTabIndex = 0; // 0 for People, 1 for Products
  int _searchPeopleFilterIndex =
      0; // 0: All, 1: Humans, 2: Robots, 3: Pocket Talk
  Set<String> _pocketTalkPeerIds = {};
  Set<String> _pocketTalkActivePeerIds = {};
  Set<String> _pocketTalkPendingPeerIds = {};
  Set<String> _pocketTalkPendingSentPeerIds = {};
  Set<String> _localMateIds = {};
  List<Map<String, dynamic>> _poketTalkLocalSent = [];
  int _pocketTalkSubTabIndex =
      0; // 0: Received (First/Main), 1: Sent, 2: Active / Accepted (4-Day Pacts)
  bool _isCongestedSearch = false; // Toggle for Congested / Compact View
  int _searchPeopleOffset = 0;
  bool _hasMorePeopleSearch = true;
  bool _isLoadingMorePeopleSearch = false;
  int _searchProductsOffset = 0;
  bool _hasMoreProductsSearch = true;
  bool _isLoadingMoreProductsSearch = false;

  // Auto-hide bottom navigation bar on scroll down (Home/Chat & Target tabs only)
  final ValueNotifier<bool> _isBottomNavVisibleNotifier =
      ValueNotifier<bool>(true);
  Timer? _navScrollIdleTimer;

  bool _handleScrollNotification(ScrollNotification notification) {
    // Only auto-hide on Target (_currentIndex == 2) and Chat (_currentIndex == 3)
    if (_currentIndex != 2 && _currentIndex != 3) {
      if (!_isBottomNavVisibleNotifier.value) {
        _isBottomNavVisibleNotifier.value = true;
      }
      return false;
    }
    if (notification.metrics.axis != Axis.vertical) return false;

    if (notification is ScrollUpdateNotification) {
      final delta = notification.scrollDelta ?? 0.0;
      if (delta > 2.5) {
        if (_isBottomNavVisibleNotifier.value) {
          _isBottomNavVisibleNotifier.value = false;
        }
      } else if (delta < -2.5) {
        if (!_isBottomNavVisibleNotifier.value) {
          _isBottomNavVisibleNotifier.value = true;
        }
      }
      _navScrollIdleTimer?.cancel();
      _navScrollIdleTimer = Timer(const Duration(milliseconds: 950), () {
        if (mounted && !_isBottomNavVisibleNotifier.value) {
          _isBottomNavVisibleNotifier.value = true;
        }
      });
    } else if (notification is ScrollEndNotification) {
      _navScrollIdleTimer?.cancel();
      _navScrollIdleTimer = Timer(const Duration(milliseconds: 850), () {
        if (mounted && !_isBottomNavVisibleNotifier.value) {
          _isBottomNavVisibleNotifier.value = true;
        }
      });
    }
    return false;
  }

  Future<void> _refreshPocketTalkPeers() async {
    final uid = _currentUserId ?? supabase.auth.currentUser?.id ?? '';
    if (uid.isEmpty) return;
    try {
      final activeIds =
          await PocketTrophyService.getAllActiveAcceptedPactUserIds(uid);
      final pendingIds =
          await PocketTrophyService.getAllPendingPactUserIds(uid);
      final sentPendingIds =
          await PocketTrophyService.getAllPendingSentPactUserIds(uid);
      final allIds = {...activeIds, ...pendingIds, ...sentPendingIds};

      // Also read locally cached sent pact requests
      List<Map<String, dynamic>> localSent = [];
      try {
        final prefs = await SharedPreferences.getInstance();
        final rawSent =
            prefs.getStringList('poket_talk_sent_candidates_$uid') ?? [];
        localSent = rawSent
            .map((s) {
              try {
                return Map<String, dynamic>.from(jsonDecode(s));
              } catch (_) {
                return <String, dynamic>{};
              }
            })
            .where((m) => m.isNotEmpty)
            .toList();
        final localMates = prefs.getStringList('pocket_mates_$uid') ?? [];
        final Set<String> mergedMates = localMates.toSet();
        try {
          final myFollows = await supabase
              .from('follows')
              .select('followed_id')
              .eq('follower_id', uid);
          for (final row in (myFollows as List)) {
            final fid = row['followed_id']?.toString() ?? '';
            if (fid.isNotEmpty) mergedMates.add(fid);
          }
          final acceptedNotifs = await supabase
              .from('notifications')
              .select('user_id, sender_id')
              .eq('type', 'mate_request')
              .eq('status', 'accepted')
              .or('user_id.eq.$uid,sender_id.eq.$uid');
          for (final row in (acceptedNotifs as List)) {
            final u1 = row['user_id']?.toString() ?? '';
            final u2 = row['sender_id']?.toString() ?? '';
            if (u1 == uid && u2.isNotEmpty) mergedMates.add(u2);
            if (u2 == uid && u1.isNotEmpty) mergedMates.add(u1);
          }
          if (mergedMates.length > localMates.length) {
            await prefs.setStringList(
                'pocket_mates_$uid', mergedMates.toList());
          }
        } catch (_) {}
        if (mounted) {
          safeSetState(() {
            _localMateIds = mergedMates;
          });
        }
      } catch (_) {}

      if (mounted) {
        safeSetState(() {
          _pocketTalkActivePeerIds = activeIds;
          _pocketTalkPendingPeerIds = pendingIds;
          _pocketTalkPendingSentPeerIds = sentPendingIds;
          _pocketTalkPeerIds = allIds;
          _poketTalkLocalSent = localSent;
        });
      }
      // Guarantee each user has up to 3 active 4-day speaking pairs!
      if (activeIds.length < PocketTrophyService.kMaxActivePacts &&
          pendingIds.length < 5) {
        await PocketTalkEngine.autoRefillPocketTalkPacts(uid);
        final updatedPending =
            await PocketTrophyService.getAllPendingPactUserIds(uid);
        final updatedSentPending =
            await PocketTrophyService.getAllPendingSentPactUserIds(uid);
        if (mounted) {
          safeSetState(() {
            _pocketTalkPendingPeerIds = updatedPending;
            _pocketTalkPendingSentPeerIds = updatedSentPending;
            _pocketTalkPeerIds = {
              ..._pocketTalkActivePeerIds,
              ...updatedPending,
              ...updatedSentPending,
            };
          });
        }
      }
    } catch (_) {}
  }

  List<Map<String, dynamic>> get _filteredPersonSearchResults {
    if (_searchPeopleFilterIndex == 1) {
      return _personSearchResults.where((p) {
        final id = p['user_id']?.toString() ?? p['id']?.toString() ?? '';
        return !PocketRobotService.isRobotId(id);
      }).toList();
    } else if (_searchPeopleFilterIndex == 2) {
      return _personSearchResults.where((p) {
        final id = p['user_id']?.toString() ?? p['id']?.toString() ?? '';
        return PocketRobotService.isRobotId(id);
      }).toList();
    } else if (_searchPeopleFilterIndex == 3) {
      return _personSearchResults.where((p) {
        final id = p['user_id']?.toString() ?? p['id']?.toString() ?? '';
        return _pocketTalkPeerIds.contains(id);
      }).toList();
    }
    return _personSearchResults;
  }

  List<Map<String, dynamic>> _personSearchResults = [];
  List<Map<String, dynamic>> _productSearchResults = [];
  bool _isSearchingPeople = false;
  bool _isSearchingProducts = false;
  async.Timer? _searchDebounce;
  final ValueNotifier<String> _vibesFilterNotifier =
      ValueNotifier<String>('Public');

  int _chatCategoryFilterIndex =
      0; // 0: All, 1: Unread, 2: Requests, 3: Mates, 4: Groups
  List<Map<String, dynamic>> _pendingRequests = [];
  List<Map<String, dynamic>> _sentRequests = [];
  List<PocketTalkPact> _pendingIncomingPacts = [];
  List<CitadelFightChallenge> _pendingFightChallenges = [];
  List<Map<String, dynamic>> _pendingAttacks = [];
  List<Map<String, dynamic>> _sentAttacks = [];
  int _requestsSubTab =
      0; // 0: All, 1: Mates, 2: PocketTalk, 3: Fight, 4: Attack
  bool _isLoadingRequests = false;
  int _userPocketScore = 0;
  int _userPocketStage = 1;
  bool _showTopNotificationTooltip = true;

  Future<void> _loadUserPocketScore() async {
    final uid = _currentUserId ?? supabase.auth.currentUser?.id;
    if (uid == null || uid.isEmpty) return;
    try {
      final score = await PocketFortressDefenseService.getUnifiedScore(uid);
      final prefs = await SharedPreferences.getInstance();
      // 📚 Course stage/level is strictly determined by actual course progress (learning_day), NEVER score!
      final day = (_preloadedProfile?['learning_day'] as num?)?.toInt() ??
          (_preloadedProfile?['learning_stage'] as num?)?.toInt() ??
          prefs.getInt('learning_day_$uid') ??
          1;
      if (mounted) {
        safeSetState(() {
          _userPocketScore = score;
          _userPocketStage = day.clamp(1, 90);
        });
      }
    } catch (_) {}
  }

  Future<void> _loadPendingRequests() async {
    final uid = _currentUserId ?? supabase.auth.currentUser?.id;
    if (uid == null || uid.isEmpty) return;
    if (mounted) setState(() => _isLoadingRequests = true);
    try {
      await PocketRobotService.ensureIncomingRobotRequests(uid, 1);
      await PocketRobotService.runAutonomousHumanEngine(uid);
      final reqs = await PocketMateService.getPendingRequests(uid);
      final sentReqs = await PocketMateService.getSentRequests(uid);
      final incomingPacts =
          await PocketTrophyService.getPendingIncomingPacts(uid);
      final fightChallenges =
          await PocketCitadelFightService.getPendingChallenges(uid);
      final pendingAttacks =
          await PocketActionChatService.getPendingAttacks(uid);
      final sentAttacks = await PocketActionChatService.getSentAttacks(uid);
      if (mounted) {
        setState(() {
          _pendingRequests = reqs;
          _sentRequests = sentReqs;
          _pendingIncomingPacts = incomingPacts;
          _pendingFightChallenges = fightChallenges;
          _pendingAttacks = pendingAttacks;
          _sentAttacks = sentAttacks;
          _isLoadingRequests = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isLoadingRequests = false);
      }
    }
  }

  @override
  void initState() {
    super.initState();
    // Voice-call visibility comes from the server-side admin flag (default hidden).
    PocketAudioCallFeatureService.refresh();
    PocketGameAudioService.instance.stop();
    _pageController = PageController(initialPage: _chatTabIndex);
    PocketHomeNavigationController.switchToHomes = () {
      PocketGameAudioService.instance.stop();
      if (mounted) setState(() => _currentIndex = 0);
    };
    PocketHomeNavigationController.switchToChat = () {
      PocketGameAudioService.instance.stop();
      if (mounted) setState(() => _currentIndex = 3);
    };
    PocketHomeNavigationController.switchToTarget = () {
      PocketGameAudioService.instance.stop();
      if (mounted) setState(() => _currentIndex = 2);
    };
    PocketHomeNavigationController.switchToHub = () {
      PocketGameAudioService.instance.stop();
      if (mounted) setState(() => _currentIndex = 1);
    };
    ContactsNameService().initialize();
    PocketKidsService.isKidAccountNotifier
        .addListener(_onKidAccountModeChanged);
    PocketKidsService.initialize().then((_) {
      if (mounted && PocketKidsService.isKidAccount) {
        safeSetState(() {});
      }
    });
    final uid = _currentUserId ?? supabase.auth.currentUser?.id ?? '';
    if (uid.isNotEmpty) {
      VibesSeenService.init(uid);
      PocketMateService.ensureAdminMateAndWelcome(uid).then((_) {
        if (mounted) {
          ref.read(conversationsProvider.notifier).refreshNow();
        }
      });
    }
    VibesSeenService.seenEpochNotifier.addListener(_onVibesSeenSync);
    PocketActionChatService.attackSyncNotifier.addListener(_onAttackSync);
    _loadCachedData();
    _loadAllUserData();
    _loadPendingRequests();
    _refreshPocketTalkPeers();
    _searchController.addListener(_onSearchChanged);

    // Add post frame callback to check for updates after initial render
    WidgetsBinding.instance.addPostFrameCallback((_) {
      PocketGameAudioService.instance.stop();
      if (mounted) {
        PocketRankingService.applyDailyInactivityDecayIfNeeded(
            context: context);
      }
      _checkAppUpdate();
      _checkEulaAndRedirect();
      _loadVibesFilterInitial();
      _checkOnboarding();
      AppStoreReviewService.fetchRemoteReviewConfig();
      PocketConnectivityGuardService.ensureConnected(context,
          isBlocking: false);
      () async {
        final showedContactsPrompt = await _promptSyncContactsOnce();
        if (showedContactsPrompt || !mounted) return;
        await Future.delayed(const Duration(seconds: 4));
        if (!mounted) return;
        final uid = supabase.auth.currentUser?.id;
        if (uid != null) {
          final prefs = await SharedPreferences.getInstance();
          final eulaOk = prefs.getBool('eula_accepted_$uid') ?? false;
          final firstVisitDone =
              prefs.getBool('pocket_contacts_first_visit_seen_$uid') ?? false;
          if (!eulaOk || !firstVisitDone) return;
        }
        if (mounted) {
          PocketVipPromoInterstitialDialog.maybeShowOnHome(context);
        }
      }();
    });
  }

  Future<bool> _promptSyncContactsOnce() async {
    final uid = supabase.auth.currentUser?.id;
    if (uid == null) return false;
    try {
      final prefs = await SharedPreferences.getInstance();
      // Never stack on top of EULA or show on the user's very first entry
      final eulaAccepted = prefs.getBool('eula_accepted_$uid') ?? false;
      if (!eulaAccepted) {
        await prefs.setBool('pocket_contacts_first_visit_seen_$uid', true);
        return false;
      }
      if (prefs.getBool('pocket_contacts_first_visit_seen_$uid') != true) {
        await prefs.setBool('pocket_contacts_first_visit_seen_$uid', true);
        return false;
      }
      if (prefs.getBool('pocket_contacts_sync_prompted_$uid') == true) {
        return false;
      }
      final alreadySynced =
          await ContactsNameService().hasContactsSyncedOrPermitted();
      if (alreadySynced) {
        await prefs.setBool('pocket_contacts_sync_prompted_$uid', true);
        return false;
      }
      await prefs.setBool('pocket_contacts_sync_prompted_$uid', true);
      await Future.delayed(const Duration(seconds: 2));
      if (!mounted) return false;
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: const Color(0xFF141824),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Row(
            children: [
              const Icon(Icons.contacts_rounded, color: Color(0xFFFFD700)),
              const SizedBox(width: 8),
              Text(
                'Find Friends',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          content: Text(
            'Sync your phone contacts to quickly connect with friends already on Pocket Mates.',
            style: GoogleFonts.inter(color: Colors.white70, fontSize: 13),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child:
                  const Text('Later', style: TextStyle(color: Colors.white54)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFD700),
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                Navigator.pop(ctx);
                setState(() => _chatCategoryFilterIndex = 7);
              },
              child: Text(
                'Sync Contacts',
                style: GoogleFonts.outfit(fontWeight: FontWeight.w800),
              ),
            ),
          ],
        ),
      );
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> _checkOnboarding() async {
    final user = supabase.auth.currentUser;
    if (user != null) {
      try {
        final prefs = await SharedPreferences.getInstance();
        final completed =
            prefs.getBool('profile_setup_completed_${user.id}') ?? false;
        final prompted =
            prefs.getBool('profile_setup_prompted_${user.id}') ?? false;
        final justCreated =
            prefs.getBool('just_created_account_${user.id}') ?? false;

        // Check if user has an existing valid profile name in state or cache
        String? profileName = _preloadedProfile?['name']?.toString().trim();
        String? profileAvatar =
            _preloadedProfile?['profile_image_url']?.toString();

        if (profileName == null || profileName.isEmpty) {
          final cachedStr = prefs.getString('cached_profile_${user.id}');
          if (cachedStr != null && cachedStr.isNotEmpty) {
            try {
              final cachedMap = jsonDecode(cachedStr) as Map<String, dynamic>;
              profileName = cachedMap['name']?.toString().trim();
              profileAvatar = cachedMap['profile_image_url']?.toString();
            } catch (_) {}
          }
        }

        if (profileName == null || profileName.isEmpty) {
          try {
            final directRes = await supabase
                .from('profile')
                .select('name, bio, profile_image_url')
                .or('id.eq.${user.id},user_id.eq.${user.id}')
                .maybeSingle();
            if (directRes != null) {
              profileName = directRes['name']?.toString().trim();
              profileAvatar = directRes['profile_image_url']?.toString();
            }
          } catch (_) {}
        }

        // If the user already has a valid profile name in Supabase, mark setup as completed
        if (profileName != null &&
            profileName.isNotEmpty &&
            profileName != 'Pocket Mate') {
          await prefs.setBool('profile_setup_completed_${user.id}', true);
          await prefs.setBool('profile_setup_prompted_${user.id}', true);
          await prefs.remove('just_created_account_${user.id}');

          // 🌌 Guarantee every registered citizen has a Pocket Cosmos plot!
          // If they missed born address or ceremony, auto-allocate a free plot in the active wave (out of 375).
          await PoketCosmosAllocationService.instance
              .ensureUserHasAllocatedPlot(
            defaultName: profileName,
            defaultAvatar: profileAvatar,
          );
          return;
        }

        // If profile setup has NOT been completed (e.g., closed app on phone number or DOB step during onboarding)
        // Resume onboarding immediately so they finish profile setup and claim their Pocket Cosmos plot!
        if (mounted) {
          context.pushNamed(ProfileCreateCustomWidget.routeName);
          return;
        }
      } catch (e) {
        debugPrint('Profile setup check error: $e');
      }
    }

    if (mounted) {
      bool allowNewUserDialog = true;
      if (user != null) {
        final prefs = await SharedPreferences.getInstance();
        final eulaAccepted = prefs.getBool('eula_accepted_${user.id}') ?? false;
        final firstVisitDone =
            prefs.getBool('pocket_contacts_first_visit_seen_${user.id}') ??
                false;
        allowNewUserDialog = eulaAccepted && firstVisitDone;
      }
      if (allowNewUserDialog && mounted) {
        await NewUserOnboardingDialog.checkAndShow(
          context,
          userId: user?.id,
          onStartCall: () {
            _showMatchmakingModal(context, profileId ?? '');
          },
        );
      }
    }
  }

  Future<void> _loadVibesFilterInitial() async {
    final prefs = await SharedPreferences.getInstance();
    final saved = prefs.getString('vibes_filter_selection') ?? 'Public';
    _vibesFilterNotifier.value = saved;
  }

  void _onSearchChanged() {
    final query = _searchController.text;
    setState(() {
      _searchQuery = query;
    });

    if (_searchDebounce?.isActive ?? false) _searchDebounce!.cancel();
    _searchDebounce = async.Timer(const Duration(milliseconds: 500), () {
      if (mounted) {
        _performSearch(query);
      }
    });
  }

  Future<void> _checkEulaAndRedirect() async {
    final user = supabase.auth.currentUser;
    if (user != null) {
      try {
        final prefs = await SharedPreferences.getInstance();
        final hasSeenEulaLocally =
            prefs.getBool('eula_accepted_${user.id}') ?? false;

        if (!hasSeenEulaLocally) {
          // If not seen locally, we MUST show it
          _showEulaDialog();
          return;
        }

        // Optional: Also check DB as a secondary verification
        final profile = await supabase
            .from('profile')
            .select('eula_accepted')
            .eq('user_id', user.id)
            .single();

        if (profile['eula_accepted'] != true) {
          _showEulaDialog();
        }
      } catch (e) {
        // If error, ignore for now
      }
    }
  }

  void _showEulaDialog() {
    if (!mounted) return;
    material.showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => EulaComplianceDialog(
        onAccepted: () {
          material.Navigator.pop(context);
        },
      ),
    );
  }

  Future<void> _performSearch(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) {
      safeSetState(() {
        _personSearchResults = [];
        _productSearchResults = [];
        _isSearchingPeople = false;
        _isSearchingProducts = false;
        _searchPeopleOffset = 0;
        _searchProductsOffset = 0;
        _hasMorePeopleSearch = true;
        _hasMoreProductsSearch = true;
      });
      return;
    }

    safeSetState(() {
      _isSearchingPeople = true;
      _isSearchingProducts = true;
      _searchPeopleOffset = 0;
      _searchProductsOffset = 0;
      _hasMorePeopleSearch = true;
      _hasMoreProductsSearch = true;
    });

    try {
      // 1. Search People (with robot inclusions)
      final peopleResponse = await supabase
          .from('profile')
          .select()
          .or('name.ilike.%$trimmed%,slug.ilike.%$trimmed%')
          .range(0, 14);

      // 2. Search Products (Gallery & Services)
      final galleryResults = await supabase
          .from('gallery')
          .select('*, profile(name, verified, profile_image_url)')
          .ilike('title', '%$trimmed%')
          .range(0, 14);

      safeSetState(() {
        _personSearchResults = List<Map<String, dynamic>>.from(peopleResponse);
        _hasMorePeopleSearch = _personSearchResults.length >= 15;

        // Map gallery results for products (marking services appropriately)
        List<Map<String, dynamic>> products = [];
        for (var item in galleryResults) {
          final isService = item['is_service'] == true;
          products.add({...item, 'type': isService ? 'service' : 'gallery'});
        }
        _productSearchResults = products;
        _hasMoreProductsSearch = products.length >= 15;

        _isSearchingPeople = false;
        _isSearchingProducts = false;
      });
    } catch (e) {
      debugPrint('Search error: $e');
      safeSetState(() {
        _isSearchingPeople = false;
        _isSearchingProducts = false;
      });
    }
  }

  Future<void> _loadMoreSearchPeople() async {
    if (_isLoadingMorePeopleSearch ||
        !_hasMorePeopleSearch ||
        _searchQuery.trim().isEmpty) return;
    setState(() => _isLoadingMorePeopleSearch = true);
    try {
      final nextOffset = _searchPeopleOffset + 15;
      final query = _searchQuery.trim();
      final peopleResponse = await supabase
          .from('profile')
          .select()
          .or('name.ilike.%$query%,slug.ilike.%$query%')
          .range(nextOffset, nextOffset + 14);
      final newPeople = List<Map<String, dynamic>>.from(peopleResponse);
      if (mounted) {
        safeSetState(() {
          _personSearchResults.addAll(newPeople);
          _searchPeopleOffset = nextOffset;
          _hasMorePeopleSearch = newPeople.length >= 15;
          _isLoadingMorePeopleSearch = false;
        });
      }
    } catch (e) {
      debugPrint('Load more people error: $e');
      if (mounted) safeSetState(() => _isLoadingMorePeopleSearch = false);
    }
  }

  Future<void> _loadMoreSearchProducts() async {
    if (_isLoadingMoreProductsSearch ||
        !_hasMoreProductsSearch ||
        _searchQuery.trim().isEmpty) return;
    setState(() => _isLoadingMoreProductsSearch = true);
    try {
      final nextOffset = _searchProductsOffset + 15;
      final query = _searchQuery.trim();
      final galleryResults = await supabase
          .from('gallery')
          .select('*, profile(name, verified, profile_image_url)')
          .ilike('title', '%$query%')
          .range(nextOffset, nextOffset + 14);

      List<Map<String, dynamic>> products = [];
      for (var item in galleryResults) {
        final isService = item['is_service'] == true;
        products.add({...item, 'type': isService ? 'service' : 'gallery'});
      }
      if (mounted) {
        safeSetState(() {
          _productSearchResults.addAll(products);
          _searchProductsOffset = nextOffset;
          _hasMoreProductsSearch = products.length >= 15;
          _isLoadingMoreProductsSearch = false;
        });
      }
    } catch (e) {
      debugPrint('Load more products error: $e');
      if (mounted) safeSetState(() => _isLoadingMoreProductsSearch = false);
    }
  }

  bool _onSearchScrollNotification(ScrollNotification notification) {
    if (notification.metrics.pixels >=
        notification.metrics.maxScrollExtent - 250) {
      if (_searchQuery.trim().isNotEmpty) {
        if (_searchTabIndex == 0 &&
            !_isLoadingMorePeopleSearch &&
            _hasMorePeopleSearch) {
          _loadMoreSearchPeople();
        } else if (_searchTabIndex == 1 &&
            !_isLoadingMoreProductsSearch &&
            _hasMoreProductsSearch) {
          _loadMoreSearchProducts();
        }
      }
    }
    return false;
  }

  @override
  void dispose() {
    PocketHomeNavigationController.switchToHomes = null;
    PocketHomeNavigationController.switchToChat = null;
    PocketHomeNavigationController.switchToTarget = null;
    PocketHomeNavigationController.switchToHub = null;
    PocketKidsService.isKidAccountNotifier
        .removeListener(_onKidAccountModeChanged);
    VibesSeenService.seenEpochNotifier.removeListener(_onVibesSeenSync);
    PocketActionChatService.attackSyncNotifier.removeListener(_onAttackSync);
    _pageController.dispose();
    _searchController.dispose();
    _vibesFilterNotifier.dispose();
    if (_searchDebounce?.isActive ?? false) _searchDebounce!.cancel();
    _navScrollIdleTimer?.cancel();
    _isBottomNavVisibleNotifier.dispose();
    super.dispose();
  }

  void _onAttackSync() {
    if (!mounted) return;
    ref.read(conversationsProvider.notifier).refreshNow();
    _loadPendingRequests();
  }

  void _onKidAccountModeChanged() {
    if (mounted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          safeSetState(() {});
        }
      });
    }
  }

  void _onVibesSeenSync() {
    if (mounted) {
      ref.read(conversationsProvider.notifier).refreshNow();
      safeSetState(() {});
    }
  }

  void safeSetState(VoidCallback fn) {
    if (mounted) {
      setState(fn);
    }
  }

  void _onPageChanged(int index) {
    setState(() {
      _chatTabIndex = index;
    });
    if (index != 1) {
      PocketGameAudioService.instance.stop();
    }
  }

  void _onTabTapped(int index) {
    if (index != 1) {
      PocketGameAudioService.instance.stop();
    }
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  Future<void> _loadCachedData() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) return;

      final cachedProfile = prefs.getString('cached_profile_$userId');
      final cachedStats = prefs.getString('cached_stats_$userId');

      final initialTab = prefs.getInt('initial_home_tab_$userId') ??
          prefs.getInt('initial_home_tab_global');
      if (initialTab != null) {
        safeSetState(() {
          // Map tab indices to 5-item bottom navigation:
          // 0=Homes, 1=Community Hub, 2=Target (Default Center), 3=Chat, 4=Profile
          if (initialTab == 0) {
            _currentIndex = 0; // Homes
          } else if (initialTab == 1) {
            _currentIndex = 1; // Community Hub
          } else if (initialTab == 3) {
            _currentIndex = 3; // Chat
          } else if (initialTab >= 4) {
            _currentIndex = 4; // Profile
          } else {
            _currentIndex = 2; // Default to Center Target
          }
        });
        await prefs.remove('initial_home_tab_$userId');
        await prefs.remove('initial_home_tab_global');
      }

      if (cachedProfile != null) {
        final profileMap = jsonDecode(cachedProfile);
        safeSetState(() {
          _preloadedProfile = profileMap;
          profileId = profileMap['id']?.toString();
          final tier = (profileMap['subscription_tier'] ?? '')
              .toString()
              .toLowerCase()
              .trim();
          final bool isSub =
              tier.isNotEmpty && tier != 'free' && tier != 'none';
          _isVerified = (profileMap['verified'] == true) || isSub;
          _isLoading = false; // Show UI immediately from cache
        });
      }

      final cachedScore = prefs.getInt('user_pocket_score_$userId') ?? 0;
      final cachedDay = prefs.getInt('learning_day_$userId') ?? 1;
      safeSetState(() {
        _userPocketScore = cachedScore;
        _userPocketStage = cachedDay.clamp(1, 90);
      });

      if (cachedStats != null) {
        final statsMap = jsonDecode(cachedStats);
        safeSetState(() {
          _followersCount = statsMap['followers'] ?? '0';
          _followingCount = statsMap['following'] ?? '0';
        });
      }
    } catch (e) {
      debugPrint('Cache error: $e');
    }
  }

  Future<void> _loadAllUserData() async {
    try {
      final userId = supabase.auth.currentUser?.id;
      if (userId == null) {
        safeSetState(() => _isLoading = false);
        return;
      }
      _currentUserId = userId;

      // Fetch everything in parallel
      final results = await Future.wait<dynamic>([
        supabase.from('profile').select().eq('user_id', userId).maybeSingle(),
        supabase.from('follows').select('id').eq('followed_id', userId),
        supabase.from('follows').select('id').eq('follower_id', userId),
        supabase
            .from('users')
            .select('followers')
            .eq('id', userId)
            .maybeSingle(),
        supabase
            .from('threads_view')
            .select()
            .eq('user_id', userId)
            .order('created_at', ascending: false),
      ]);

      Map<String, dynamic>? profileResponse =
          results[0] as Map<String, dynamic>?;
      final followers = results[1] as List;
      final following = results[2] as List;
      final userResponse = results[3] as Map<String, dynamic>?;
      final threads = results[4] as List;

      // Auto-heal missing users record
      if (userResponse == null) {
        async.unawaited(supabase.from('users').upsert({
          'id': userId,
          'email': supabase.auth.currentUser?.email ?? '',
        }, onConflict: 'id'));
      }

      // Auto-heal missing profile record
      if (profileResponse == null) {
        try {
          final emailPrefix =
              (supabase.auth.currentUser?.email ?? '').split('@').first;
          final displayName =
              emailPrefix.isNotEmpty ? emailPrefix : 'Pocket Mate';
          final base =
              displayName.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
          final baseSlug = base.isNotEmpty ? base : 'mate';
          final shortUid = userId
              .replaceAll('-', '')
              .substring(0, math.min(5, userId.replaceAll('-', '').length))
              .toLowerCase();
          final cleanSlug = '$baseSlug-$shortUid';
          final fallbackProfile = {
            'id': userId,
            'user_id': userId,
            'name': displayName,
            'shop_name': displayName.toLowerCase().replaceAll(' ', '-'),
            'slug': cleanSlug,
            'learning_day': 1,
            'learning_stage': 1,
            'learning_points': 0,
            'xp': 0,
            'native_language': PocketLanguageService.currentLanguage,
            'english_level': 'Beginner (A1-A2)',
            'learning_goal': 'Daily Fluency & Speaking',
          };
          try {
            await supabase
                .from('profile')
                .upsert(fallbackProfile, onConflict: 'user_id');
          } catch (upsertErr) {
            if (upsertErr.toString().contains('slug') ||
                upsertErr.toString().contains('23505') ||
                upsertErr.toString().contains('unique')) {
              fallbackProfile['slug'] =
                  '$cleanSlug-${DateTime.now().millisecondsSinceEpoch % 100000}';
              await supabase
                  .from('profile')
                  .upsert(fallbackProfile, onConflict: 'user_id');
            } else {
              rethrow;
            }
          }
          profileResponse = fallbackProfile;
        } catch (healErr) {
          debugPrint('Profile auto-heal in HomePage error: $healErr');
        }
      }

      if (profileResponse != null) {
        await PocketLanguageService.syncWithUserProfile(profileResponse,
            userId: userId);
        await PocketLearningTrackService.init(force: true, userId: userId);
        if (PocketLearningTrackService.isPsc) {
          final checkPrefs = await SharedPreferences.getInstance();
          final examConfirmed =
              checkPrefs.getBool('pm_psc_exam_confirmed_$userId') ?? false;
          if (!examConfirmed && mounted) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!mounted) return;
              PscExamSelectorSheet.show(
                context,
                userId: userId,
                onSaved: (_) async {
                  final p = await SharedPreferences.getInstance();
                  await p.setBool('pm_psc_exam_confirmed_$userId', true);
                },
              ).then((selected) async {
                if (selected == null) {
                  await PocketPscExamCatalog.setSelectedExam(
                    PocketPscExamCatalog.currentExam,
                    userId: userId,
                  );
                  final p = await SharedPreferences.getInstance();
                  await p.setBool('pm_psc_exam_confirmed_$userId', true);
                }
              });
            });
          }
        }
      }

      safeSetState(() {
        _preloadedProfile = profileResponse;
        profileId = profileResponse?['id']?.toString() ?? userId;
        final tier = (profileResponse?['subscription_tier'] ?? '')
            .toString()
            .toLowerCase()
            .trim();
        final bool isSub = tier.isNotEmpty && tier != 'free' && tier != 'none';
        _isVerified = (profileResponse?['verified'] == true) || isSub;

        final int followersCount = followers.length +
            ((userResponse?['followers'] as num?)?.toInt() ?? 0);
        _followersCount = _formatCount(followersCount);
        _followingCount = _formatCount(following.length);

        _userThreads = List<Map<String, dynamic>>.from(threads);

        _isLoading = false;
      });

      // Cache the fresh data
      final prefs = await SharedPreferences.getInstance();
      if (profileResponse != null) {
        await prefs.setString(
            'cached_profile_$userId', jsonEncode(profileResponse));
        await PocketLanguageService.syncWithUserProfile(profileResponse,
            userId: userId);
        final day = (profileResponse['learning_day'] as num?)?.toInt() ??
            (profileResponse['learning_stage'] as num?)?.toInt() ??
            prefs.getInt('learning_day_$userId') ??
            1;
        PocketMissionTimerService.instance.initForDay(day.clamp(1, 90));
      }

      final statsMap = {
        'followers': _followersCount,
        'following': _followingCount
      };
      await prefs.setString('cached_stats_$userId', jsonEncode(statsMap));
      await _loadUserPocketScore();
    } catch (e) {
      debugPrint('User data load error: $e');
      safeSetState(() => _isLoading = false);
    }
  }

  String _formatCount(int count) {
    if (count >= 1000000) {
      return '${(count / 1000000).toStringAsFixed(1).replaceAll('.0', '')}M';
    }
    if (count >= 1000) {
      return '${(count / 1000).toStringAsFixed(1).replaceAll('.0', '')}k';
    }
    return count.toString();
  }

  Future<void> _checkAppUpdate() async {
    try {
      await PocketAppUpdateService.checkForUpdate(context);
      final uid = SupaFlow.client.auth.currentUser?.id;
      if (uid != null && uid.isNotEmpty) {
        await PocketPresidentService.checkAndDeliverInstalledReleaseNotes(uid);
        await PocketPresidentService.checkAndDeliverFeedbackPrompt(uid);
        await PocketPresidentService.checkAndDeliverBirthdayWish(uid);
        final isVip = await PocketAdMobService.instance.isUserVip();
        await PocketPresidentService.checkAndDeliverVipPromoMessage(
          uid,
          isUserVip: isVip,
        );
      }
    } catch (e) {
      debugPrint('Update check error: $e');
    }
  }

  bool _shouldUpdate(String current, String store) {
    try {
      final currentParts = current.split('.');
      final storeParts = store.split('.');
      for (var i = 0;
          i < math.min(currentParts.length, storeParts.length);
          i++) {
        final currentPart = int.parse(currentParts[i]);
        final storePart = int.parse(storeParts[i]);
        if (storePart > currentPart) return true;
        if (storePart < currentPart) return false;
      }
      return storeParts.length > currentParts.length;
    } catch (_) {
      return false;
    }
  }

  void _showUpdateDialog(Map<String, dynamic> updateData, String? appStoreLink,
      String storeVersion) {
    final title = updateData['title'] ?? 'New Update Available';
    final description = updateData['description'] ??
        'A new version with exciting features is available now.';
    final features = List<String>.from(updateData['features'] ?? []);
    final isMandatory = updateData['is_mandatory'] ?? false;

    showDialog(
      context: context,
      barrierDismissible: !isMandatory,
      builder: (context) => material.BackdropFilter(
        filter: ui.ImageFilter.blur(sigmaX: 5, sigmaY: 5),
        child: material.Dialog(
          backgroundColor: material.Colors.transparent,
          insetPadding:
              const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
          child: Container(
            constraints: const BoxConstraints(maxWidth: 400),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(
                  color: const Color(0xFFFFFC00).withValues(alpha: 0.2),
                  width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFFFFC00).withValues(alpha: 0.1),
                  blurRadius: 40,
                  offset: const Offset(0, 10),
                )
              ],
            ),
            child: material.Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFC00).withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(material.Icons.system_update_rounded,
                          color: Color(0xFFFFFC00), size: 28),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFC00),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        'v$storeVersion',
                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  title,
                  style: GoogleFonts.outfit(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: material.Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  description,
                  style: TextStyle(
                    color: material.Colors.white.withValues(alpha: 0.7),
                    height: 1.5,
                    fontSize: 15,
                  ),
                ),
                if (features.isNotEmpty) ...[
                  const SizedBox(height: 20),
                  const Text(
                    "What's New:",
                    style: TextStyle(
                      color: Color(0xFFF59E0B),
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 12),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 180),
                    child: material.ListView.builder(
                      shrinkWrap: true,
                      itemCount: features.length,
                      itemBuilder: (context, i) => Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("•",
                                style: TextStyle(color: Color(0xFFFFFC00))),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                features[i],
                                style: TextStyle(
                                    color: material.Colors.white
                                        .withValues(alpha: 0.8),
                                    fontSize: 13),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 32),
                Row(
                  children: [
                    if (!isMandatory)
                      Expanded(
                        child: material.TextButton(
                          onPressed: () => Navigator.pop(context),
                          style: material.TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 16),
                          ),
                          child: Text(
                            'Later',
                            style: TextStyle(
                                color: material.Colors.white
                                    .withValues(alpha: 0.5)),
                          ),
                        ),
                      ),
                    if (!isMandatory) const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: material.ElevatedButton(
                        style: material.ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFFFC00),
                          foregroundColor: material.Colors.black,
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                        onPressed: () async {
                          if (appStoreLink != null) {
                            final url = Uri.parse(appStoreLink);
                            if (await canLaunchUrl(url)) {
                              await launchUrl(url,
                                  mode: LaunchMode.externalApplication);
                            }
                          }
                          if (!mounted) return;
                          if (!isMandatory) {
                            Navigator.pop(context);
                          }
                        },
                        child: const Text(
                          'Update Now',
                          style: TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _handleSettings() {
    Navigator.of(context).push(
      material.MaterialPageRoute(
        builder: (context) => const SettingsPage(),
      ),
    );
  }

  void _navigateToTool(String title) {
    material.Widget? page;
    int? initialTab;

    switch (title) {
      case 'Admin Panel':
      case 'Admin Studio':
      case 'Admin Dashboard':
        AdminAuthService.authenticateAndOpen(context);
        return;
      case 'Drawing Tool':
        page = const DrawingPage();
        break;
      case 'Schedule':
        initialTab = 0;
        break;
      case 'Tasks':
        initialTab = 1;
        break;
      case 'Challenges':
        initialTab = 2;
        break;
      case 'Diagrams':
        page = const DiagramListScreen();
        break;
      case 'Teams':
        page = const TeamsDedicatedPage();
        break;
      case 'Poket Spend':
      case 'Pocket Spend':
      case 'Split & Wish':
        page = const PocketSpendPage();
        break;
      case 'Poket Focus':
      case 'Pocket Focus':
      case 'Habit Tracker':
      case 'Goal & Habit Vault':
      case 'Quick Poll':
        page = const PoketFocusPage(initialTab: 0);
        break;
      case 'Study Timer':
        page = const PoketFocusPage(initialTab: 1);
        break;
      case 'Study & Exams':
        page = const PoketFocusPage(initialTab: 2);
        break;
      case 'Flashcards':
      case 'Memory Vault':
        page = const PoketFocusPage(initialTab: 3);
        break;
      case 'AI Tools':
        initialTab = 5;
        break;
      case 'Poster Maker':
        page = const TemplateGalleryPage();
        break;
      case 'Poki Games':
        page = const PokiGamesPage();
        break;
      case 'Crazy Games':
        page = const CrazyGamesPage();
        break;
      case 'Travel Radar':
        page = const NearbyUsersPage();
        break;
      case 'Chess Match':
        page = const ChessMatchmakingPage();
        break;
      case 'Password Pro':
        page = const PasswordGeneratorPage();
        break;
      case 'WhatsApp Web':
        page = const DynamicWebViewPage(
            title: 'WhatsApp Web', url: 'https://web.whatsapp.com');
        break;
      case 'English Hub':
      case 'Voice Speaking Sprint':
        page = const EnglishLearningHubPage();
        break;
      case 'German Learning Tasks':
      case '90-Day German Tasks':
      case 'German Tasks':
        final uid = _currentUserId ?? supabase.auth.currentUser?.id;
        PocketLearningTrackService.setTrack(
          PocketLearningTrackService.trackGerman,
          userId: uid,
        );
        page = GermanTasksMasterHubPage(userId: uid);
        break;
      case '90-Day English Tasks':
      case 'English Tasks':
      case 'English Learning Tasks':
      case '90-Day Tasks':
        final uid = _currentUserId ?? supabase.auth.currentUser?.id;
        page = PocketLearningTrackService.isPsc
            ? PscTasksMasterHubPage(userId: uid)
            : (PocketLearningTrackService.isGerman
                ? GermanTasksMasterHubPage(userId: uid)
                : (PocketLearningTrackService.isArabic
                    ? ArabicTasksMasterHubPage(userId: uid)
                    : (PocketLearningTrackService.isHindi
                        ? HindiTasksMasterHubPage(userId: uid)
                        : EnglishTasksMasterHubPage(userId: uid))));
        break;
      case '1-on-1 English Match':
      case 'Stage Match':
        page = const StagePeerMatchmakerPage();
        break;
      case 'Pocket Library':
        page = const PocketLibraryPage();
        break;
      case 'Avatar Studio & NFT':
        page = const VectorAvatarStudioPage();
        break;
      case 'Avatar Network':
        page = const AvatarNetworkExplorerPage();
        break;
      case 'POS Tool':
      case 'POS & Billing':
        page = const BusinessPOSPage();
        break;
      case 'Test Feature':
        page = const TestFeaturePage();
        break;
      case 'Dynamic Web App':
      case 'QR & Barcode':
      case 'World Clock':
      case 'Web Search':
        page = ToolsPage(onFavoriteToggled: _handleRefresh);
        break;
    }

    if (initialTab != null) {
      page = ToolsPage(
        onFavoriteToggled: _handleRefresh,
        initialTab: initialTab,
      );
    }

    if (page != null) {
      Navigator.push(
          context, material.MaterialPageRoute(builder: (_) => page!));
    }
  }

  @override
  Widget build(BuildContext context) {
    if (PocketKidsService.isKidsWorld) {
      return const PocketPureKidsHomePage();
    }

    final conversationsAsync = ref.watch(conversationsProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final gradientColors = const [Color(0xFF111B21), Color(0xFF0B141A)];

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: gradientColors,
          ),
        ),
        child: Stack(
          children: [
            Positioned.fill(
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: PocketDoodleBackgroundPainter(
                    color: const Color(0xFFFFFC00),
                    isDark: isDark,
                    opacityMultiplier: 0.5,
                  ),
                ),
              ),
            ),
            material.Scaffold(
              backgroundColor: material.Colors.transparent,
              bottomNavigationBar: ValueListenableBuilder<bool>(
                valueListenable: _isBottomNavVisibleNotifier,
                builder: (context, isVisible, child) {
                  final show =
                      (_currentIndex != 2 && _currentIndex != 3) || isVisible;
                  return ClipRect(
                    child: AnimatedAlign(
                      alignment: Alignment.topCenter,
                      heightFactor: show ? 1.0 : 0.0,
                      duration: Duration(milliseconds: show ? 520 : 220),
                      curve: Curves.easeOutCubic,
                      child: child,
                    ),
                  );
                },
                child: _buildBottomNavigationBar(context),
              ),
              floatingActionButton: _currentIndex == 3
                  ? material.Material(
                      color: const Color(0xFFFFFC00),
                      elevation: 6,
                      borderRadius: BorderRadius.circular(10),
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            material.InkWell(
                              borderRadius: const BorderRadius.horizontal(
                                left: Radius.circular(10),
                              ),
                              onTap: () {
                                HapticFeedback.lightImpact();
                                Navigator.push(
                                  context,
                                  material.MaterialPageRoute(
                                    builder: (context) => const SearchPage(),
                                  ),
                                );
                              },
                              child: const Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                child: Icon(
                                  Icons.search_rounded,
                                  color: material.Colors.black,
                                  size: 22,
                                ),
                              ),
                            ),
                            Container(
                              width: 1.2,
                              height: 24,
                              color:
                                  material.Colors.black.withValues(alpha: 0.22),
                            ),
                            material.InkWell(
                              borderRadius: const BorderRadius.horizontal(
                                right: Radius.circular(10),
                              ),
                              onTap: _startQuickLiveFight,
                              child: const Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 12,
                                ),
                                child: Icon(
                                  Icons.flash_on_rounded,
                                  color: material.Colors.black,
                                  size: 22,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  : null,
              body: NotificationListener<ScrollNotification>(
                onNotification: _handleScrollNotification,
                child: material.ColoredBox(
                  color: material.Colors.transparent,
                child: _isLoading
                    ? Center(
                        child: material.CircularProgressIndicator(
                          color: isDark
                              ? const Color(0xFFFFFC00)
                              : const Color(0xFFFFFC00),
                        ),
                      )
                    : _currentIndex == 0
                        ? PocketHomesReelsFeedWidget(
                            key:
                                const ValueKey('adult_active_homes_reels_root'),
                            onBackToChat: () =>
                                setState(() => _currentIndex = 3),
                          )
                        : _currentIndex == 1
                            ? ValueListenableBuilder<String>(
                                valueListenable: PocketLearningTrackService
                                    .activeTrackNotifier,
                                builder: (context, track, _) =>
                                    EnglishLearningGroupChatWidget(
                                  key: ValueKey('hub_$track'),
                                  onCancel: () =>
                                      setState(() => _currentIndex = 2),
                                ),
                              )
                            : _currentIndex == 2
                                ? ValueListenableBuilder<String>(
                                    valueListenable: PocketLearningTrackService
                                        .activeTrackNotifier,
                                    builder: (context, track, _) {
                                      final uid = _currentUserId ??
                                          supabase.auth.currentUser?.id;
                                      final isDe = track ==
                                          PocketLearningTrackService
                                              .trackGerman;
                                      final isPsc = track ==
                                          PocketLearningTrackService.trackPsc;
                                      final isAr = track ==
                                          PocketLearningTrackService
                                              .trackArabic;
                                      final isHi = track ==
                                          PocketLearningTrackService.trackHindi;
                                      return AnimatedSwitcher(
                                        duration:
                                            const Duration(milliseconds: 450),
                                        switchInCurve: Curves.easeOutCubic,
                                        switchOutCurve: Curves.easeInCubic,
                                        transitionBuilder: (child, anim) =>
                                            FadeTransition(
                                          opacity: anim,
                                          child: ScaleTransition(
                                            scale: Tween<double>(
                                                    begin: 0.96, end: 1.0)
                                                .animate(anim),
                                            child: child,
                                          ),
                                        ),
                                        child: isPsc
                                            ? PscTasksMasterHubPage(
                                                key: const ValueKey(
                                                    'psc_master_hub'),
                                                userId: uid,
                                              )
                                            : isDe
                                                ? GermanTasksMasterHubPage(
                                                    key: const ValueKey(
                                                        'german_master_hub'),
                                                    userId: uid,
                                                  )
                                                : isAr
                                                    ? ArabicTasksMasterHubPage(
                                                        key: const ValueKey(
                                                            'arabic_master_hub'),
                                                        userId: uid,
                                                      )
                                                    : isHi
                                                        ? HindiTasksMasterHubPage(
                                                            key: const ValueKey(
                                                                'hindi_master_hub'),
                                                            userId: uid,
                                                          )
                                                        : EnglishTasksMasterHubPage(
                                                            key: const ValueKey(
                                                                'english_master_hub'),
                                                            userId: uid,
                                                          ),
                                      );
                                    },
                                  )
                                : PocketSnapFlameRefresh(
                                    onRefresh: _handleRefresh,
                                    triggerDistance: 85.0,
                                    maxPullDistance: 210.0,
                                    restingHeight: 150.0,
                                    child: material.NestedScrollView(
                                      physics: const BouncingScrollPhysics(
                                          parent:
                                              AlwaysScrollableScrollPhysics()),
                                      headerSliverBuilder:
                                          (context, innerBoxIsScrolled) {
                                        return [
                                          // Unified Coordinated Header
                                          SliverPersistentHeader(
                                            pinned: true,
                                            delegate: _HomeMainHeaderDelegate(
                                              topPadding: MediaQuery.of(context)
                                                  .padding
                                                  .top,
                                              currentUserId: supabase
                                                      .auth.currentUser?.id ??
                                                  '',
                                              currentProfileId: profileId ?? '',
                                              statusRefreshKey:
                                                  _refreshKeyCount,
                                              activeUsersRef: ref.watch(
                                                  activeUsersProvider(
                                                      profileId ?? '')),
                                              onTapVideo: () =>
                                                  _handleStrangerMatch(
                                                context,
                                                ref,
                                                'Video',
                                                profileId ?? '',
                                              ),
                                              onTapFriends: () {
                                                _showMatchmakingModal(
                                                    context, profileId ?? '');
                                              },
                                              onTapCall: () =>
                                                  _handleStrangerMatch(
                                                context,
                                                ref,
                                                'Voice',
                                                profileId ?? '',
                                              ),
                                              onTapText: () =>
                                                  _handleStrangerMatch(
                                                context,
                                                ref,
                                                'Text',
                                                profileId ?? '',
                                              ),
                                              onTapSettings: _handleSettings,
                                              onTapAdd: () =>
                                                  _showAddBottomSheet(context),
                                              onRefresh: _handleRefresh,
                                              // Tab Bar params
                                              selectedIndex: _chatTabIndex,
                                              onTabTap: _onTabTapped,
                                              // Search params
                                              searchController:
                                                  _searchController,
                                              searchQuery: _searchQuery,
                                              isSearching: _isSearchingPeople,
                                              vibesFilterNotifier:
                                                  _vibesFilterNotifier,
                                              pendingRequestsCount:
                                                  _pendingRequests.length,
                                            ),
                                          ),
                                        ];
                                      },
                                      body: material.Builder(
                                        builder: (context) => material.Material(
                                          color: material.Colors.transparent,
                                          child: PageView(
                                            controller: _pageController,
                                            onPageChanged: _onPageChanged,
                                            children: [
                                              material.NotificationListener<
                                                  ScrollNotification>(
                                                onNotification:
                                                    _onSearchScrollNotification,
                                                child:
                                                    material.CustomScrollView(
                                                  cacheExtent: 400,
                                                  physics:
                                                      const BouncingScrollPhysics(
                                                          parent:
                                                              AlwaysScrollableScrollPhysics()),
                                                  slivers: [
                                                    _buildChatListSliver(
                                                        conversationsAsync),
                                                  ],
                                                ),
                                              ),
                                              _buildVibesSection(),
                                              ToolsPage(
                                                onFavoriteToggled:
                                                    _handleRefresh,
                                                externalSearchQuery:
                                                    _chatTabIndex == 2
                                                        ? _searchQuery
                                                        : null,
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                ),
              ),
            ),
            // 🔴 Instagram-Style Red Speech Bubble Tooltip pointing UP to Bell Icon (User Audio Directive & Screenshot)
            if (_showTopNotificationTooltip) ...[
              // Full-screen transparent dismiss barrier: tapping anywhere outside dismisses tooltip
              Positioned.fill(
                child: GestureDetector(
                  behavior: HitTestBehavior.translucent,
                  onTap: () {
                    setState(() {
                      _showTopNotificationTooltip = false;
                    });
                  },
                  child: const SizedBox.expand(),
                ),
              ),
              // Positioned directly below top-right Bell Icon
              Positioned(
                top: MediaQuery.of(context).padding.top + 50,
                right: 14,
                child: material.Material(
                  type: material.MaterialType.transparency,
                  child: GestureDetector(
                    onTap: () {
                      HapticFeedback.mediumImpact();
                      setState(() {
                        _showTopNotificationTooltip = false;
                      });
                      Navigator.push(
                        context,
                        material.MaterialPageRoute(
                          builder: (context) => const NotificationsPage(),
                        ),
                      );
                    },
                    child: CustomPaint(
                      painter: const InstagramBellTooltipPainter(
                        color: Color(0xFFED4956),
                        arrowCenterFromRight: 50.0,
                      ),
                      child: Container(
                        padding: const EdgeInsets.only(
                          left: 14,
                          right: 14,
                          top: 15, // accounts for arrow height
                          bottom: 9,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.chat_bubble_rounded,
                                color: Colors.white, size: 16),
                            const SizedBox(width: 5),
                            Text(
                              '${conversationsAsync.asData?.value.where((c) => c.unreadCount > 0).length ?? 0}',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.none,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Icon(Icons.favorite_rounded,
                                color: Colors.white, size: 16),
                            const SizedBox(width: 5),
                            Text(
                              '${_pendingRequests.isNotEmpty ? _pendingRequests.length : 1}',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.none,
                              ),
                            ),
                            const SizedBox(width: 12),
                            const Icon(Icons.person_rounded,
                                color: Colors.white, size: 17),
                            const SizedBox(width: 5),
                            Text(
                              '${_pendingRequests.length}',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.none,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _handleRefresh() async {
    // Refresh all main data providers across the app
    try {
      setState(() {
        _refreshKeyCount++;
        _showTopNotificationTooltip = true;
      });
      await Future.wait([
        ref.read(conversationsProvider.notifier).refreshNow(),
        ref.refresh(conversationsProvider.future),
        ref.refresh(activeUsersProvider(profileId.toString()).future),
        _loadPendingRequests(),
        _loadAllUserData(),
      ]);
      if (mounted) safeSetState(() {});
    } catch (e) {
      debugPrint('Refresh error: $e');
    }
  }

  Widget _buildVibesSection() {
    return StatusDisplayWidget(
      key: ValueKey('vibes_list_$_refreshKeyCount'),
      currentUserId: _currentUserId ?? '',
      currentProfileId: profileId ?? '',
      searchQuery: _chatTabIndex == 1 ? _searchQuery : '',
      filterNotifier: _vibesFilterNotifier,
      isVertical: true,
      onStatusWatched: () {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted) {
            ref.read(conversationsProvider.notifier).refreshNow();
            safeSetState(() {});
          }
        });
      },
    );
  }

  Future<void> _acceptMateRequest(Map<String, dynamic> req) async {
    HapticFeedback.mediumImpact();
    final uid = _currentUserId ?? supabase.auth.currentUser?.id ?? '';
    final senderId =
        req['sender_id']?.toString() ?? req['source_id']?.toString() ?? '';
    final notifId = req['id']?.toString() ?? '';

    if (req['type'] == 'couple_spend_invite') {
      final prefs = await SharedPreferences.getInstance();
      final senderName = req['sender_name']?.toString() ?? 'Partner';
      final senderAvatar = req['avatar_url']?.toString();
      await prefs.setString('pocket_spend_partner_id_$uid', senderId);
      await prefs.setString('pocket_spend_partner_name_$uid', senderName);
      if (senderAvatar != null && senderAvatar.isNotEmpty) {
        await prefs.setString('pocket_spend_partner_avatar_$uid', senderAvatar);
      }
      String myName = 'Partner';
      try {
        final prof = await supabase
            .from('profile')
            .select('display_name, name')
            .eq('user_id', uid)
            .maybeSingle();
        final cand = prof?['display_name'] ?? prof?['name'];
        if (cand != null && cand.toString().trim().isNotEmpty) {
          myName = cand.toString().trim();
        }
        final groupRes = await supabase
            .from('groups')
            .insert({
              'name': '💑 $myName & $senderName',
              'description': 'Private Poket Couple Space',
              'created_by': uid,
            })
            .select('id')
            .single();
        final gid = groupRes['id'].toString();
        await supabase.from('group_members').insert([
          {'group_id': gid, 'user_id': uid, 'role': 'admin', 'is_active': true},
          {
            'group_id': gid,
            'user_id': senderId,
            'role': 'admin',
            'is_active': true
          },
        ]);
        await prefs.setString('pocket_spend_couple_group_$uid', gid);
        await supabase.from('notifications').insert({
          'user_id': senderId,
          'sender_id': uid,
          'source_id': uid,
          'type': 'couple_spend_accepted',
          'message': '$myName accepted your Poket Couple Mode invite!',
          'status': 'unread',
        });
        if (notifId.isNotEmpty) {
          await supabase.from('notifications').delete().eq('id', notifId);
        }
      } catch (_) {}
      setState(() {
        _pendingRequests.removeWhere((r) => r['id'] == notifId);
      });
      _handleRefresh();
      return;
    }

    final success = await PocketMateService.acceptMateRequest(
      notificationId: notifId,
      myId: uid,
      senderId: senderId,
    );

    if (success) {
      setState(() {
        _pendingRequests.removeWhere((r) => r['id'] == notifId);
        if (senderId.isNotEmpty) {
          _localMateIds = {..._localMateIds, senderId};
        }
      });
      _refreshPocketTalkPeers();
      _handleRefresh();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle_rounded,
                    color: Color(0xFF10B981), size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    '✨ ${req['sender_name'] ?? 'User'} is now your Pocket Mate! Added to active chats.',
                    style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                ),
              ],
            ),
            backgroundColor: const Color(0xFF1E293B),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Future<void> _declineMateRequest(Map<String, dynamic> req) async {
    HapticFeedback.lightImpact();
    final uid = _currentUserId ?? supabase.auth.currentUser?.id ?? '';
    final notifId = req['id']?.toString() ?? '';
    final senderId =
        req['sender_id']?.toString() ?? req['source_id']?.toString() ?? '';

    await PocketMateService.declineMateRequest(
      notificationId: notifId,
      myId: uid,
      senderId: senderId,
    );

    setState(() {
      _pendingRequests.removeWhere((r) => r['id'] == notifId);
    });
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Request declined',
            style: GoogleFonts.outfit(color: Colors.white),
          ),
          backgroundColor: const Color(0xFF334155),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> _acceptPocketTalkPact(PocketTalkPact pact) async {
    HapticFeedback.mediumImpact();
    final uid = _currentUserId ?? supabase.auth.currentUser?.id ?? '';
    final peerId = pact.user1Id == uid ? pact.user2Id : pact.user1Id;
    await PocketTrophyService.acceptPact(myId: uid, otherUserId: peerId);
    await _refreshPocketTalkPeers();
    await _loadPendingRequests();
    ref.read(conversationsProvider.notifier).refreshNow();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            '🤝 Pocket Talk 4-Day Spoken English Pact Accepted! Day 1 is now active.',
            style: GoogleFonts.outfit(
                fontWeight: FontWeight.bold, color: Colors.white),
          ),
          backgroundColor: const Color(0xFF1E293B),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Future<void> _declinePocketTalkPact(PocketTalkPact pact) async {
    HapticFeedback.lightImpact();
    final uid = _currentUserId ?? supabase.auth.currentUser?.id ?? '';
    final peerId = pact.user1Id == uid ? pact.user2Id : pact.user1Id;
    await PocketTrophyService.swapOrDeclinePartner(
        myId: uid, otherUserId: peerId);
    await _refreshPocketTalkPeers();
    await _loadPendingRequests();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Pocket Talk invite declined.',
            style: GoogleFonts.outfit(color: Colors.white),
          ),
          backgroundColor: const Color(0xFF334155),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  Future<void> _acceptAndStartFight(CitadelFightChallenge challenge) async {
    HapticFeedback.heavyImpact();
    final uid = _currentUserId ?? supabase.auth.currentUser?.id ?? '';
    await PocketCitadelFightService.acceptFightChallenge(challenge.id, uid);
    await _loadPendingRequests();
    if (mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (arenaCtx) => PocketCitadelFightArenaDialog(
          challenge: challenge,
          opponentDay: 1,
          questionCount: challenge.questionCount,
          isKidMode: false,
          isOpponentRun: true,
        ),
      );
    }
  }

  Future<void> _declineFightChallenge(CitadelFightChallenge challenge) async {
    HapticFeedback.lightImpact();
    final uid = _currentUserId ?? supabase.auth.currentUser?.id ?? '';
    await PocketCitadelFightService.declineFightChallenge(challenge.id, uid);
    await _loadPendingRequests();
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Fight challenge declined.',
            style: GoogleFonts.outfit(color: Colors.white),
          ),
          backgroundColor: const Color(0xFF334155),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  String _getPactPeerName(String peerId) {
    if (PocketRobotService.isRobotId(peerId)) {
      return PocketRobotService.getRobotById(peerId)?.name ?? 'Pocket Robot';
    }
    final contactName =
        ContactsNameService().getDisplayName(userId: peerId, fallbackName: '');
    if (contactName.isNotEmpty &&
        contactName != 'Learner' &&
        !contactName.startsWith('Learner ')) {
      return contactName;
    }
    try {
      final convs = ref.read(conversationsProvider).asData?.value;
      if (convs != null) {
        for (final c in convs) {
          if (c.id == peerId &&
              c.name.isNotEmpty &&
              c.name != 'Learner' &&
              !c.name.startsWith('Learner ')) {
            return c.name;
          }
        }
      }
    } catch (_) {}
    return PocketMateService.resolveRealUserName(userId: peerId);
  }

  String? _getPactPeerAvatar(String peerId) {
    try {
      final convs = ref.read(conversationsProvider).asData?.value;
      if (convs != null) {
        for (final c in convs) {
          if (c.id == peerId && c.imageUrl != null && c.imageUrl!.isNotEmpty) {
            return c.imageUrl;
          }
        }
      }
    } catch (_) {}
    return null;
  }

  void _showConversationActionSheet(ChatConversation conversation) {
    HapticFeedback.heavyImpact();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF161B26) : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
          border: Border.all(
            color: isDark ? Colors.white12 : Colors.black12,
            width: 1,
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.only(bottom: 16),
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            Row(
              children: [
                CircleAvatar(
                  radius: 20,
                  backgroundColor:
                      const Color(0xFFFFFC00).withValues(alpha: 0.2),
                  backgroundImage: (conversation.imageUrl != null &&
                          conversation.imageUrl!.startsWith('http'))
                      ? NetworkImage(conversation.imageUrl!)
                      : null,
                  onBackgroundImageError: (conversation.imageUrl != null &&
                          conversation.imageUrl!.startsWith('http'))
                      ? (_, __) {}
                      : null,
                  child: (conversation.imageUrl == null ||
                          !conversation.imageUrl!.startsWith('http'))
                      ? Text(
                          conversation.name.isNotEmpty
                              ? conversation.name[0].toUpperCase()
                              : '?',
                          style: const TextStyle(
                            color: Color(0xFFFFFC00),
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      : null,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        conversation.name,
                        style: GoogleFonts.outfit(
                          color: isDark ? Colors.white : Colors.black87,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        conversation.isPinned
                            ? 'Pinned Chat 📌'
                            : 'Pocket Mate Chat',
                        style: GoogleFonts.outfit(
                          color: isDark ? Colors.white54 : Colors.black54,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            // Pin / Unpin
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFC00).withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  conversation.isPinned
                      ? Icons.push_pin_outlined
                      : Icons.push_pin_rounded,
                  color: const Color(0xFFFFFC00),
                  size: 20,
                ),
              ),
              title: Text(
                conversation.isPinned ? 'Unpin from Top' : 'Pin to Top',
                style: GoogleFonts.outfit(
                  color: isDark ? Colors.white : Colors.black87,
                  fontWeight: FontWeight.w600,
                ),
              ),
              subtitle: Text(
                conversation.isPinned
                    ? 'Remove from top of chats list'
                    : 'Keep this chat at the very top of your inbox',
                style: GoogleFonts.outfit(
                  color: isDark ? Colors.white54 : Colors.black54,
                  fontSize: 12,
                ),
              ),
              onTap: () async {
                final wasPinned = conversation.isPinned;
                Navigator.pop(context);
                final uid =
                    _currentUserId ?? supabase.auth.currentUser?.id ?? '';
                final isNowPinned =
                    await PocketMateService.togglePinConversation(
                        uid, conversation.id);
                _handleRefresh();
                if (mounted) {
                  final hitLimit = !wasPinned && !isNowPinned;
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        hitLimit
                            ? 'You can pin up to 5 chats. Unpin one first.'
                            : (isNowPinned
                                ? '📌 Pinned to top (max 5)'
                                : 'Chat unpinned'),
                        style: GoogleFonts.outfit(color: Colors.white),
                      ),
                      backgroundColor: const Color(0xFF1E293B),
                      behavior: SnackBarBehavior.floating,
                      duration: const Duration(seconds: 2),
                    ),
                  );
                }
              },
            ),
            // Send Snap
            if (!conversation.isGroup &&
                !conversation.isTool &&
                !conversation.isNotification)
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFEF4444).withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.camera_alt_rounded,
                    color: Color(0xFFEF4444),
                    size: 20,
                  ),
                ),
                title: Text(
                  'Send Pocket Snap ⚡',
                  style: GoogleFonts.outfit(
                    color: isDark ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                subtitle: Text(
                  'Instantly shoot a quick photo/video snap',
                  style: GoogleFonts.outfit(
                    color: isDark ? Colors.white54 : Colors.black54,
                    fontSize: 12,
                  ),
                ),
                onTap: () {
                  Navigator.pop(context);
                  PocketSnapService.launchSnapWorkflow(
                    context,
                    userId: _currentUserId ?? '',
                    profileId: _currentUserId ?? '',
                    preselectedRecipientId: conversation.id,
                    onUploaded: _handleRefresh,
                  );
                },
              ),
            // Mark as Read / Unread
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  conversation.unreadCount > 0
                      ? Icons.mark_chat_read_rounded
                      : Icons.mark_chat_unread_rounded,
                  color: Colors.blueAccent,
                  size: 20,
                ),
              ),
              title: Text(
                conversation.unreadCount > 0
                    ? 'Mark as Read'
                    : 'Mark as Unread',
                style: GoogleFonts.outfit(
                  color: isDark ? Colors.white : Colors.black87,
                  fontWeight: FontWeight.w600,
                ),
              ),
              onTap: () {
                Navigator.pop(context);
                ref
                    .read(conversationsProvider.notifier)
                    .markAsRead(conversation.id, conversation.isGroup);
                _handleRefresh();
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChatCategoryFilterChips(List<ChatConversation> conversations) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final robotsCount =
        conversations.where((c) => PocketRobotService.isRobotId(c.id)).length;
    final robotsUnreadCount = conversations
        .where((c) => PocketRobotService.isRobotId(c.id) && c.unreadCount > 0)
        .fold<int>(0, (sum, c) => sum + c.unreadCount);
    final toolsCount = conversations
        .where((c) =>
            c.isTool ||
            c.isActiveTimer ||
            PocketTutorialService.isTutorialId(c.id))
        .length;
    final humansCount = conversations.where((c) {
      if (PocketRobotService.isRobotId(c.id) ||
          c.isGroup ||
          c.isTool ||
          c.isNotification ||
          c.isActiveTimer) {
        return false;
      }
      return _localMateIds.contains(c.id) ||
          _pocketTalkActivePeerIds.contains(c.id) ||
          PocketPresidentService.isPresidentId(c.id);
    }).length;
    final unreadCount = conversations.where((c) => c.unreadCount > 0).length;
    final groupsCount = conversations.where((c) => c.isGroup).length;
// Poket Talk category removed as requested

    final validPendingRequests = _pendingRequests.where((r) {
      final sId =
          r['sender_id']?.toString() ?? r['source_id']?.toString() ?? '';
      return sId.isNotEmpty && !_localMateIds.contains(sId);
    }).length;

    final totalIncomingRequests = validPendingRequests +
        _pendingIncomingPacts.length +
        _pendingFightChallenges.length +
        _pendingAttacks.length;

    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 2, 14, 6),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        child: Row(
          children: [
            _buildCategoryChipItem(
              title: 'Humans',
              index: 0,
              count: humansCount > 0 ? humansCount : null,
              icon: Icons.person_rounded,
              isDark: isDark,
            ),
            const SizedBox(width: 6),
            _buildCategoryChipItem(
              title: 'Requests',
              index: 3,
              count: totalIncomingRequests > 0 ? totalIncomingRequests : null,
              icon: Icons.person_add_alt_1_rounded,
              highlightBadge: totalIncomingRequests > 0,
              isDark: isDark,
            ),
            const SizedBox(width: 6),
            _buildCategoryChipItem(
              title: 'Robots',
              index: 1,
              count: robotsUnreadCount > 0 ? robotsUnreadCount : robotsCount,
              icon: Icons.smart_toy_rounded,
              highlightBadge: robotsUnreadCount > 0,
              isDark: isDark,
            ),
            const SizedBox(width: 6),
            _buildCategoryChipItem(
              title: 'Tools',
              index: 9,
              count: toolsCount > 0 ? toolsCount : null,
              icon: Icons.build_rounded,
              isDark: isDark,
            ),
            const SizedBox(width: 6),
            _buildCategoryChipItem(
              title: 'Unread',
              index: 4,
              count: unreadCount,
              icon: Icons.mark_chat_unread_rounded,
              isDark: isDark,
            ),
            const SizedBox(width: 6),
            _buildCategoryChipItem(
              title: 'Groups',
              index: 5,
              count: groupsCount,
              icon: Icons.groups_rounded,
              isDark: isDark,
            ),
            const SizedBox(width: 6),
            _buildCategoryChipItem(
              title: 'Invite',
              index: 7,
              icon: Icons.person_add_rounded,
              isDark: isDark,
            ),
            const SizedBox(width: 6),
            _buildCategoryChipItem(
              title: 'Mates Rank',
              index: 8,
              icon: Icons.emoji_events_rounded,
              isDark: isDark,
            ),
            const SizedBox(width: 6),
            _buildCategoryChipItem(
              title: 'All',
              index: 10,
              icon: Icons.all_inbox_rounded,
              isDark: isDark,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryChipItem({
    required String title,
    required int index,
    int? count,
    required IconData icon,
    bool highlightBadge = false,
    required bool isDark,
  }) {
    final isSelected = _chatCategoryFilterIndex == index;
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        setState(() {
          _chatCategoryFilterIndex = index;
        });
        ref.read(conversationsProvider.notifier).refreshNow();
        _loadPendingRequests();
        _refreshPocketTalkPeers();
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFFFFC00)
              : (isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9)),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFFFFC00)
                : (isDark ? Colors.white10 : Colors.black12),
            width: 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: const Color(0xFFFFFC00).withValues(alpha: 0.25),
                    blurRadius: 6,
                    offset: const Offset(0, 1.5),
                  )
                ]
              : null,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 13,
              color: isSelected
                  ? Colors.black
                  : (isDark ? Colors.white70 : Colors.black87),
            ),
            const SizedBox(width: 5),
            Text(
              title,
              style: GoogleFonts.outfit(
                color: isSelected
                    ? Colors.black
                    : (isDark ? Colors.white : Colors.black87),
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
            if (count != null && count > 0) ...[
              const SizedBox(width: 5),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.black
                      : (highlightBadge
                          ? const Color(0xFFEF4444)
                          : const Color(0xFFFFFC00)),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$count',
                  style: GoogleFonts.outfit(
                    color: isSelected
                        ? const Color(0xFFFFFC00)
                        : (highlightBadge ? Colors.white : Colors.black),
                    fontSize: 9.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildAllTabChatActionButtons(bool isDark) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 2, 14, 8),
        child: Row(
          children: [
            // Button 1: Poket Talk (Opens 3D Swipable Cards)
            Expanded(
              child: GestureDetector(
                onTap: () async {
                  HapticFeedback.mediumImpact();
                  await PocketTalkCardSwiperDialog.show(context);
                  await _refreshPocketTalkPeers();
                  await _loadPendingRequests();
                  ref.read(conversationsProvider.notifier).refreshNow();
                  if (mounted) setState(() {});
                },
                child: Container(
                  height: 42,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFFFB300),
                        Color(0xFFFFFC00),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(13),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFFB300).withValues(alpha: 0.28),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      'Poket Cards',
                      style: GoogleFonts.outfit(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),

            // Button 2: Premium (Opens SubscriptionPage, minimal label)
            Expanded(
              child: GestureDetector(
                onTap: () {
                  HapticFeedback.selectionClick();
                  Navigator.push(
                    context,
                    material.MaterialPageRoute(
                      builder: (context) => const SubscriptionPage(),
                    ),
                  );
                },
                child: Container(
                  height: 42,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFFFB300),
                        Color(0xFFFFFC00),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(13),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFFFFB300).withValues(alpha: 0.28),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      'Get Premium',
                      style: GoogleFonts.outfit(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMinimalHomeCategoryBar(
      bool isDark, List<ChatConversation> conversations) {
    final robotsUnreadCount = conversations
        .where((c) => PocketRobotService.isRobotId(c.id) && c.unreadCount > 0)
        .fold<int>(0, (sum, c) => sum + c.unreadCount);

    final validPendingRequests = _pendingRequests.where((r) {
      final sId =
          r['sender_id']?.toString() ?? r['source_id']?.toString() ?? '';
      return sId.isNotEmpty && !_localMateIds.contains(sId);
    }).length;
    final totalIncomingRequests = validPendingRequests +
        _pendingIncomingPacts.length +
        _pendingFightChallenges.length +
        _pendingAttacks.length;

    Widget buildMinimalPill({
      required String label,
      required int index,
      int badgeCount = 0,
    }) {
      final isSelected = _chatCategoryFilterIndex == index;
      return GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          setState(() {
            _chatCategoryFilterIndex = index;
          });
          ref.read(conversationsProvider.notifier).refreshNow();
          _loadPendingRequests();
          _refreshPocketTalkPeers();
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 6.5, horizontal: 12),
          decoration: BoxDecoration(
            color: isSelected
                ? const Color(0xFFFFFC00)
                : (isDark
                    ? const Color(0xFF1A1D24)
                    : const Color(0xFFF3F4F6)),
            borderRadius: BorderRadius.circular(11),
            border: Border.all(
              color: isSelected
                  ? const Color(0xFFFFFC00)
                  : (isDark ? Colors.white10 : Colors.black12),
              width: 0.9,
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                maxLines: 1,
                style: GoogleFonts.outfit(
                  color: isSelected
                      ? Colors.black
                      : (isDark ? Colors.white70 : Colors.black87),
                  fontSize: 12,
                  fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
                ),
              ),
              if (badgeCount > 0) ...[
                const SizedBox(width: 5),
                Container(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 5, vertical: 1),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.black : const Color(0xFFEF4444),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    '$badgeCount',
                    style: GoogleFonts.outfit(
                      color: isSelected
                          ? const Color(0xFFFFFC00)
                          : Colors.white,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      );
    }

    final groupsCount = conversations.where((c) => c.isGroup).length;
    final unreadCount = conversations.where((c) => c.unreadCount > 0).length;
    final bool isMasterAdmin =
        (_currentUserId ?? supabase.auth.currentUser?.id) ==
            PocketMateService.masterAdminUserId;

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 0, 14, 8),
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          child: Row(
            children: [
              buildMinimalPill(label: 'Humans', index: 0),
              if (isMasterAdmin) ...[
                const SizedBox(width: 6),
                buildMinimalPill(label: 'Automation', index: 11),
              ],
              const SizedBox(width: 6),
              buildMinimalPill(
                label: 'Requests',
                index: 3,
                badgeCount: totalIncomingRequests,
              ),
              const SizedBox(width: 6),
              buildMinimalPill(
                label: 'Robots',
                index: 1,
                badgeCount: robotsUnreadCount,
              ),
              const SizedBox(width: 6),
              buildMinimalPill(label: 'Tools', index: 9),
              const SizedBox(width: 6),
              buildMinimalPill(
                label: 'Groups',
                index: 5,
                badgeCount: groupsCount,
              ),
              const SizedBox(width: 6),
              buildMinimalPill(
                label: 'Unread',
                index: 4,
                badgeCount: unreadCount,
              ),
              const SizedBox(width: 6),
              buildMinimalPill(label: 'Invite', index: 7),
              const SizedBox(width: 6),
              buildMinimalPill(label: 'Mates Rank', index: 8),
              const SizedBox(width: 6),
              buildMinimalPill(label: 'All', index: 10),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAppUpdateChatTile(bool isDark) {
    return ValueListenableBuilder<({String version, String storeUrl})?>(
      valueListenable: PocketAppUpdateService.availableUpdateNotifier,
      builder: (context, updateInfo, _) {
        if (updateInfo == null) {
          return const SliverToBoxAdapter(child: SizedBox.shrink());
        }
        return SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 2, 14, 8),
            child: PocketAppUpdateChatTile(
              storeUrl: updateInfo.storeUrl,
              isDark: isDark,
            ),
          ),
        );
      },
    );
  }

  Widget _buildVibeUploadStatusTile(bool isDark) {
    return ValueListenableBuilder<VibeUploadTask?>(
      valueListenable: PocketVibesUploadManager.instance.activeTask,
      builder: (context, task, _) {
        if (task == null)
          return const SliverToBoxAdapter(child: SizedBox.shrink());

        return SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(14, 2, 14, 8),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color:
                    isDark ? const Color(0xFF1E2129) : const Color(0xFFF3F4F6),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: task.isError
                      ? Colors.redAccent.withValues(alpha: 0.5)
                      : task.isCompleted
                          ? Colors.greenAccent.withValues(alpha: 0.5)
                          : const Color(0xFFFFB300).withValues(alpha: 0.4),
                  width: 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 36,
                        height: 36,
                        child: CircularProgressIndicator(
                          value: task.isCompleted
                              ? 1.0
                              : (task.progress > 0 ? task.progress : null),
                          strokeWidth: 3,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            task.isError
                                ? Colors.redAccent
                                : task.isCompleted
                                    ? Colors.green
                                    : const Color(0xFFFFB300),
                          ),
                          backgroundColor:
                              isDark ? Colors.white12 : Colors.black12,
                        ),
                      ),
                      if (task.thumbnailFile != null &&
                          task.thumbnailFile!.existsSync())
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.file(
                            task.thumbnailFile!,
                            width: 26,
                            height: 26,
                            fit: BoxFit.cover,
                          ),
                        )
                      else
                        Icon(
                          task.isCompleted
                              ? Icons.check_circle_rounded
                              : task.isError
                                  ? Icons.error_outline_rounded
                                  : Icons.cloud_upload_rounded,
                          size: 18,
                          color: task.isError
                              ? Colors.redAccent
                              : task.isCompleted
                                  ? Colors.green
                                  : const Color(0xFFFFB300),
                        ),
                    ],
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          task.title,
                          style: GoogleFonts.outfit(
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            color: isDark ? Colors.white : Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          task.subtitle,
                          style: GoogleFonts.outfit(
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            color: isDark ? Colors.white60 : Colors.black54,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ),
                  ),
                  if (task.isCompleted)
                    const Icon(Icons.check, color: Colors.green, size: 20)
                  else if (task.isUploading)
                    Text(
                      '${(task.progress * 100).toInt()}%',
                      style: GoogleFonts.outfit(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFFFFB300),
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildInviteFriendsQuickTile(bool isDark) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 2, 14, 8),
        child: GestureDetector(
          onTap: () {
            HapticFeedback.selectionClick();
            setState(() {
              _chatCategoryFilterIndex = 7;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [const Color(0xFF1E293B), const Color(0xFF0F172A)]
                    : [const Color(0xFFEFF6FF), const Color(0xFFDBEAFE)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: const Color(0xFFFFFC00).withValues(alpha: 0.35),
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFC00),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: const Icon(
                    Icons.person_add_rounded,
                    color: Colors.black,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Invite Friends to Learn English',
                        style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold,
                          fontSize: 13.5,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      Text(
                        'Practice together and improve speaking skills',
                        style: GoogleFonts.outfit(
                          fontSize: 11.5,
                          color: isDark ? Colors.white60 : Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFC00),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    'Invite',
                    style: GoogleFonts.outfit(
                      color: Colors.black,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAnonymousLiveMatchBanner(bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 0, 0, 10),
      child: GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const AnonymousEnglishChatPage(),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? [const Color(0xFF1E2235), const Color(0xFF141724)]
                  : [const Color(0xFFF8FAFC), const Color(0xFFE2E8F0)],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: const Color(0xFFFFFC00).withValues(alpha: 0.3),
              width: 1.0,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFFFFC00).withValues(alpha: 0.15),
                  border: Border.all(color: const Color(0xFFFFFC00), width: 1),
                ),
                child: const Center(
                  child: Text('🎭', style: TextStyle(fontSize: 16)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Row(
                  children: [
                    Text(
                      'Random Match',
                      style: GoogleFonts.outfit(
                        color: isDark ? Colors.white : Colors.black87,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      width: 5,
                      height: 5,
                      decoration: const BoxDecoration(
                        color: Color(0xFF10B981),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 3),
                    Text(
                      'LIVE',
                      style: GoogleFonts.inter(
                        color: const Color(0xFF10B981),
                        fontSize: 8.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFC00),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.flash_on_rounded,
                        size: 12, color: Colors.black),
                    const SizedBox(width: 2),
                    Text(
                      'Connect',
                      style: GoogleFonts.outfit(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                      ),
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

  Widget _buildCoffeeTableBanner(bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 0, 0, 10),
      child: GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const PocketCoffeeTablePage(),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? [const Color(0xFF141D2E), const Color(0xFF0C1220)]
                  : [const Color(0xFFF8FAFC), const Color(0xFFE9F0F7)],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: const Color(0xFFFFFC00).withValues(alpha: 0.22),
              width: 1.0,
            ),
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFFFFC00).withValues(alpha: 0.12),
                  border: Border.all(
                      color: const Color(0xFFFFFC00).withValues(alpha: 0.35),
                      width: 1),
                ),
                child: const Center(
                    child: Text('☕', style: TextStyle(fontSize: 15))),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Row(
                  children: [
                    Text(
                      'Coffee Table',
                      style: GoogleFonts.outfit(
                        color: isDark ? Colors.white : Colors.black87,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      width: 5,
                      height: 5,
                      decoration: const BoxDecoration(
                        color: Color(0xFF10B981),
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 3),
                    Text(
                      'OPEN',
                      style: GoogleFonts.inter(
                        color: const Color(0xFF10B981),
                        fontSize: 8.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '4 seats · voice',
                style: GoogleFonts.outfit(
                  color: isDark ? Colors.white54 : Colors.black54,
                  fontSize: 11.5,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFC00),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.add_rounded,
                        size: 12, color: Colors.black),
                    const SizedBox(width: 2),
                    Text(
                      'Join',
                      style: GoogleFonts.outfit(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                      ),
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

  Widget _buildRequestsSubTabToggle(bool isDark) {
    final validPendingRequests = _pendingRequests.where((r) {
      final sId =
          r['sender_id']?.toString() ?? r['source_id']?.toString() ?? '';
      return sId.isNotEmpty && !_localMateIds.contains(sId);
    }).length;

    final totalCount = validPendingRequests +
        _pendingIncomingPacts.length +
        _pendingFightChallenges.length +
        _pendingAttacks.length;

    final subTabs = [
      {'label': 'All', 'count': totalCount},
      {'label': '🤝 Mates', 'count': validPendingRequests},
      {'label': '🎙️ PocketTalk', 'count': _pendingIncomingPacts.length},
      {'label': '🥊 Fight', 'count': _pendingFightChallenges.length},
      {'label': '⚔️ Attack', 'count': _pendingAttacks.length},
    ];

    return SliverToBoxAdapter(
      child: Container(
        height: 44,
        margin: const EdgeInsets.only(top: 8, bottom: 8),
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: subTabs.length,
          separatorBuilder: (_, __) => const SizedBox(width: 8),
          itemBuilder: (context, index) {
            final tab = subTabs[index];
            final isSelected = _requestsSubTab == index;
            final count = tab['count'] as int;

            return GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                setState(() => _requestsSubTab = index);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFFFFFC00)
                      : (isDark
                          ? const Color(0xFF1E293B)
                          : const Color(0xFFF1F5F9)),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: isSelected
                        ? const Color(0xFFFFFC00)
                        : (isDark ? Colors.white12 : Colors.black12),
                    width: 1,
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${tab['label']}',
                      style: GoogleFonts.outfit(
                        color: isSelected
                            ? Colors.black
                            : (isDark ? Colors.white70 : Colors.black87),
                        fontWeight: FontWeight.bold,
                        fontSize: 13,
                      ),
                    ),
                    if (count > 0) ...[
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 1.5),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? Colors.black
                              : (isDark ? Colors.white24 : Colors.black12),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          '$count',
                          style: GoogleFonts.outfit(
                            color: isSelected
                                ? const Color(0xFFFFFC00)
                                : (isDark ? Colors.white : Colors.black87),
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildPendingRequestsBanner(bool isDark) {
    if (_pendingRequests.isEmpty)
      return const SliverToBoxAdapter(child: SizedBox.shrink());

    final topReq = _pendingRequests.first;
    final senderName = PocketMateService.resolveRealUserName(
      userId: topReq['sender_id']?.toString() ??
          topReq['user_id']?.toString() ??
          '',
      preferredName: topReq['sender_name'],
    );
    final msg = topReq['message'] ?? 'wants to connect as your Mate';
    final hasMultiple = _pendingRequests.length > 1;

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? [
                      const Color(0xFF1E1B4B).withValues(alpha: 0.8),
                      const Color(0xFF1E293B)
                    ]
                  : [const Color(0xFFEEF2FF), Colors.white],
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFFFFFC00).withValues(alpha: 0.5),
              width: 1.1,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFFFC00).withValues(alpha: 0.12),
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  HapticFeedback.selectionClick();
                  setState(() => _chatCategoryFilterIndex = 3);
                },
                child: Container(
                  padding: const EdgeInsets.all(7),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFC00).withValues(alpha: 0.18),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.mark_email_unread_rounded,
                    color: Color(0xFFFFFC00),
                    size: 18,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    setState(() => _chatCategoryFilterIndex = 3);
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              senderName,
                              style: GoogleFonts.outfit(
                                color: isDark ? Colors.white : Colors.black87,
                                fontSize: 13.5,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (hasMultiple) ...[
                            const SizedBox(width: 5),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 6, vertical: 1.5),
                              decoration: BoxDecoration(
                                color: const Color(0xFF6366F1)
                                    .withValues(alpha: 0.3),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '+${_pendingRequests.length - 1} more',
                                style: GoogleFonts.outfit(
                                  color: const Color(0xFFA5B4FC),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                        msg,
                        style: GoogleFonts.inter(
                          color: isDark ? Colors.white70 : Colors.black54,
                          fontSize: 11.5,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Instant Accept button directly on top of "All" chats list
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFFC00),
                  foregroundColor: Colors.black,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  minimumSize: const Size(62, 32),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(9),
                  ),
                  elevation: 0,
                ),
                onPressed: () => _acceptMateRequest(topReq),
                child: Text(
                  'Accept',
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.w900,
                    fontSize: 12,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPocketTalkHubHeader(bool isDark) {
    final activeCount = _pocketTalkActivePeerIds.length;
    final isCapReached = activeCount >= 4;

    return SliverToBoxAdapter(
      child: Container(
        margin: const EdgeInsets.fromLTRB(14, 4, 14, 10),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: isDark
                ? [
                    const Color(0xFF1E170A),
                    const Color(0xFF131B26),
                  ]
                : [
                    const Color(0xFFFFFBEA),
                    const Color(0xFFF0FDF4),
                  ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFFFFB300).withValues(alpha: 0.45),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFFB300).withValues(alpha: 0.12),
              blurRadius: 10,
              spreadRadius: 0.5,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFB300).withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Text('⚡', style: TextStyle(fontSize: 16)),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Poket Talk 4-Day Spoken Pacts',
                        style: GoogleFonts.outfit(
                          color: isDark ? Colors.white : Colors.black87,
                          fontSize: 14.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'Chat daily in English • Win Gold Trophies 🏆',
                        style: GoogleFonts.inter(
                          color: const Color(0xFFFFB300),
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3.5),
                  decoration: BoxDecoration(
                    color: isCapReached
                        ? const Color(0xFF10B981).withValues(alpha: 0.2)
                        : const Color(0xFFFFB300).withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: isCapReached
                          ? const Color(0xFF10B981)
                          : const Color(0xFFFFB300),
                      width: 1,
                    ),
                  ),
                  child: Text(
                    '$activeCount/4 Agreements',
                    style: GoogleFonts.outfit(
                      color: isCapReached
                          ? const Color(0xFF10B981)
                          : const Color(0xFFFFB300),
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              isCapReached
                  ? '🎯 You have 4/4 active speaking agreements! Complete your 4-day pacts to mint Trophies and unlock new companion slots.'
                  : '🤝 Every user can have up to 4 concurrent speaking agreements. Missing chat days forfeits streak and deducts trophies!',
              style: GoogleFonts.inter(
                color: isDark ? Colors.white70 : Colors.black54,
                fontSize: 11.5,
                height: 1.35,
              ),
            ),
            const SizedBox(height: 12),
            // 🌟 User Audio Directive: Tabs for Received (first/main), Sent, and Active
            Container(
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: isDark
                    ? Colors.black.withValues(alpha: 0.4)
                    : Colors.black.withValues(alpha: 0.06),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  _buildPocketTalkSubTabItem(
                    label: 'Received',
                    icon: Icons.inbox_rounded,
                    index: 0,
                    isDark: isDark,
                  ),
                  _buildPocketTalkSubTabItem(
                    label: 'Sent',
                    icon: Icons.send_rounded,
                    index: 1,
                    isDark: isDark,
                  ),
                  _buildPocketTalkSubTabItem(
                    label: 'Active ($activeCount/4)',
                    icon: Icons.handshake_rounded,
                    index: 2,
                    isDark: isDark,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPocketTalkSubTabItem({
    required String label,
    required IconData icon,
    required int index,
    required bool isDark,
  }) {
    final isSelected = _pocketTalkSubTabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          HapticFeedback.selectionClick();
          safeSetState(() {
            _pocketTalkSubTabIndex = index;
          });
        },
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 6.5),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFFFFC00) : Colors.transparent,
            borderRadius: BorderRadius.circular(9),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 13,
                color: isSelected
                    ? Colors.black
                    : (isDark ? Colors.white70 : Colors.black54),
              ),
              const SizedBox(width: 5),
              Text(
                label,
                style: GoogleFonts.outfit(
                  fontSize: 11.5,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
                  color: isSelected
                      ? Colors.black
                      : (isDark ? Colors.white70 : Colors.black54),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<_UnifiedRequestItem> _getUnifiedRequests() {
    final List<_UnifiedRequestItem> items = [];

    // Mate requests (show under All or Mates tab)
    if (_requestsSubTab == 0 || _requestsSubTab == 1) {
      for (final req in _pendingRequests) {
        final sId =
            req['sender_id']?.toString() ?? req['source_id']?.toString() ?? '';
        // If already a mate, they belong to 'All' category, not Requests page
        if (sId.isNotEmpty && _localMateIds.contains(sId)) {
          continue;
        }
        final id = req['id']?.toString() ?? UniqueKey().toString();
        final dt = DateTime.tryParse(req['created_at']?.toString() ?? '') ??
            DateTime.now();
        items.add(_UnifiedRequestItem(
            id: id, type: 'mate', createdAt: dt, data: req));
      }
      for (final sReq in _sentRequests) {
        final id = sReq['id']?.toString() ?? UniqueKey().toString();
        final dt = DateTime.tryParse(sReq['created_at']?.toString() ?? '') ??
            DateTime.now();
        final map = Map<String, dynamic>.from(sReq);
        final recId = sReq['receiver_id']?.toString() ??
            sReq['user_id']?.toString() ??
            '';
        map['is_sent'] = true;
        map['sender_name'] = PocketMateService.resolveRealUserName(
          userId: recId,
          preferredName: map['receiver_name'],
        );
        map['sender_profile_image'] =
            map['receiver_profile_image'] ?? map['receiver_avatar'];
        map['avatar_url'] =
            map['receiver_profile_image'] ?? map['receiver_avatar'];
        map['message'] = 'Sent • Waiting for acceptance ⏳';
        items.add(_UnifiedRequestItem(
            id: 'sent_$id', type: 'mate', createdAt: dt, data: map));
      }
    }

    // PocketTalk pacts (show under All or PocketTalk tab)
    if (_requestsSubTab == 0 || _requestsSubTab == 2) {
      for (final pact in _pendingIncomingPacts) {
        items.add(_UnifiedRequestItem(
          id: pact.pactId,
          type: 'pact',
          createdAt: pact.startedAt,
          data: pact,
        ));
      }
      // Sent PocketTalk pact requests (candidates)
      for (final sPt in _poketTalkLocalSent) {
        final recId =
            sPt['user_id']?.toString() ?? sPt['receiver_id']?.toString() ?? '';
        if (recId.isNotEmpty) {
          final dt = DateTime.tryParse(sPt['created_at']?.toString() ?? '') ??
              DateTime.now();
          final map = Map<String, dynamic>.from(sPt);
          map['is_sent'] = true;
          map['peer_id'] = recId;
          map['peer_name'] = map['receiver_name'] ?? _getPactPeerName(recId);
          map['peer_avatar'] =
              map['receiver_avatar'] ?? _getPactPeerAvatar(recId);
          items.add(_UnifiedRequestItem(
            id: 'sent_pt_$recId',
            type: 'pact',
            createdAt: dt,
            data: map,
          ));
        }
      }
    }

    // Citadel Fight challenges (show under All or Fight tab)
    if (_requestsSubTab == 0 || _requestsSubTab == 3) {
      for (final fight in _pendingFightChallenges) {
        items.add(_UnifiedRequestItem(
          id: fight.id,
          type: 'fight',
          createdAt: fight.createdAt,
          data: fight,
        ));
      }
    }

    // Citadel Attacks (show under All or Attack tab)
    if (_requestsSubTab == 0 || _requestsSubTab == 4) {
      for (final atk in _pendingAttacks) {
        final dt = DateTime.tryParse(atk['created_at']?.toString() ?? '') ??
            DateTime.now();
        items.add(_UnifiedRequestItem(
          id: atk['id']?.toString() ??
              'atk_${DateTime.now().millisecondsSinceEpoch}',
          type: 'attack',
          createdAt: dt,
          data: atk,
        ));
      }
      for (final atk in _sentAttacks) {
        final dt = DateTime.tryParse(atk['created_at']?.toString() ?? '') ??
            DateTime.now();
        final map = Map<String, dynamic>.from(atk);
        map['is_sent'] = true;
        items.add(_UnifiedRequestItem(
          id: 'sent_${atk['id']}',
          type: 'attack',
          createdAt: dt,
          data: map,
        ));
      }
    }

    // Sort newest at the top (maalek maalek vannaal mathi)
    items.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return items;
  }

  Widget _buildEmptyRequestsState(bool isDark) {
    String title = 'No Pending Requests';
    String desc =
        'Incoming Mate requests, PocketTalk pacts, Citadel Fight duels, and attacks will appear here.';
    IconData icon = Icons.mark_email_read_rounded;

    if (_requestsSubTab == 1) {
      title = 'No Mate Requests';
      desc = 'New friend and connection requests will appear here.';
      icon = Icons.person_search_rounded;
    } else if (_requestsSubTab == 2) {
      title = 'No PocketTalk Pacts';
      desc =
          'Invitations for 4-day spoken English agreements will appear here.';
      icon = Icons.mic_none_rounded;
    } else if (_requestsSubTab == 3) {
      title = 'No Fight Challenges';
      desc = '20-question speed duel challenges from mates will appear here.';
      icon = Icons.sports_mma_rounded;
    } else if (_requestsSubTab == 4) {
      title = 'No Citadel Attacks';
      desc = 'Citadel raid attacks and breach reports will appear here.';
      icon = Icons.shield_outlined;
    }

    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: const Color(0xFFFFFC00).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Icon(icon, size: 32, color: const Color(0xFFFFFC00)),
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: GoogleFonts.outfit(
                color: isDark ? Colors.white : Colors.black87,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              desc,
              textAlign: TextAlign.center,
              style: GoogleFonts.outfit(
                color: isDark ? Colors.white54 : Colors.black54,
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRequestTypeBadge(String type, dynamic data) {
    if (type == 'mate') {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
        decoration: BoxDecoration(
          color: const Color(0xFF10B981).withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
              color: const Color(0xFF10B981).withValues(alpha: 0.35)),
        ),
        child: Text(
          '🤝 MATE REQUEST',
          style: GoogleFonts.outfit(
            color: const Color(0xFF10B981),
            fontWeight: FontWeight.w800,
            fontSize: 10,
          ),
        ),
      );
    } else if (type == 'pact') {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
        decoration: BoxDecoration(
          color: const Color(0xFFFFB300).withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
              color: const Color(0xFFFFB300).withValues(alpha: 0.45)),
        ),
        child: Text(
          '🎙️ POCKET TALK (4-DAY PACT)',
          style: GoogleFonts.outfit(
            color: const Color(0xFFFFB300),
            fontWeight: FontWeight.w800,
            fontSize: 10,
          ),
        ),
      );
    } else if (type == 'attack') {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
        decoration: BoxDecoration(
          color: const Color(0xFFEF4444).withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
              color: const Color(0xFFEF4444).withValues(alpha: 0.45)),
        ),
        child: Text(
          '⚔️ CITADEL ATTACK',
          style: GoogleFonts.outfit(
            color: const Color(0xFFEF4444),
            fontWeight: FontWeight.w800,
            fontSize: 10,
          ),
        ),
      );
    } else {
      final fight = data as CitadelFightChallenge;
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
        decoration: BoxDecoration(
          color: const Color(0xFFEF4444).withValues(alpha: 0.18),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
              color: const Color(0xFFEF4444).withValues(alpha: 0.45)),
        ),
        child: Text(
          '🥊 CITADEL FIGHT (${fight.questionCount} Qs WAR MODE)',
          style: GoogleFonts.outfit(
            color: const Color(0xFFEF4444),
            fontWeight: FontWeight.w800,
            fontSize: 10,
          ),
        ),
      );
    }
  }

  String _formatRequestTime(DateTime dt) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inHours < 1) return '${diff.inMinutes}m ago';
    if (diff.inDays < 1) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }

  Widget _buildMateRequestRow(Map<String, dynamic> req, bool isDark) {
    final senderId = req['sender_id']?.toString() ?? '';
    final isRobot =
        req['is_robot'] == true || PocketRobotService.isRobotId(senderId);
    final imgUrl = req['sender_profile_image'] ?? req['avatar_url'];
    VectorAvatarConfig? avatarConfig;
    if (isRobot) {
      final robot = PocketRobotService.getRobotById(senderId);
      final lvl = robot?.level ?? req['learning_stage'] ?? req['level'] ?? 1;
      avatarConfig = VectorAvatarConfig.getEvolutionAvatarForStage(
          lvl is num ? lvl.toInt() : 1);
    } else if (req['avatar_config'] != null) {
      try {
        avatarConfig = req['avatar_config'] is String
            ? VectorAvatarConfig.fromJson(req['avatar_config'])
            : VectorAvatarConfig.fromMap(
                Map<String, dynamic>.from(req['avatar_config']));
      } catch (_) {}
    }

    return Row(
      children: [
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color:
                  isRobot ? const Color(0xFF06B6D4) : const Color(0xFFFFFC00),
              width: 1.5,
            ),
          ),
          child: ClipOval(
            child: isRobot
                ? VectorAvatarWidget(
                    config: avatarConfig ??
                        VectorAvatarConfig.getEvolutionAvatarForStage(1),
                    size: 46)
                : (imgUrl != null && imgUrl.toString().isNotEmpty)
                    ? Image.network(
                        imgUrl.toString(),
                        fit: BoxFit.cover,
                        errorBuilder: (_, __, ___) => avatarConfig != null
                            ? VectorAvatarWidget(config: avatarConfig, size: 46)
                            : Container(
                                color: const Color(0xFFFFFC00)
                                    .withValues(alpha: 0.2),
                                alignment: Alignment.center,
                                child: Text(
                                  (req['sender_name'] ?? 'M')[0].toUpperCase(),
                                  style: const TextStyle(
                                      color: Color(0xFFFFFC00),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16),
                                ),
                              ),
                      )
                    : (avatarConfig != null
                        ? VectorAvatarWidget(config: avatarConfig, size: 46)
                        : Container(
                            color:
                                const Color(0xFFFFFC00).withValues(alpha: 0.2),
                            alignment: Alignment.center,
                            child: Text(
                              (req['sender_name'] ?? 'M')[0].toUpperCase(),
                              style: const TextStyle(
                                  color: Color(0xFFFFFC00),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16),
                            ),
                          )),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Flexible(
                    child: Text(
                      PocketMateService.resolveRealUserName(
                        userId: req['sender_id']?.toString() ??
                            req['user_id']?.toString() ??
                            '',
                        preferredName: req['sender_name'],
                      ),
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: isDark ? Colors.white : Colors.black87,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (isRobot) ...[
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5, vertical: 1.5),
                      decoration: BoxDecoration(
                        color: const Color(0xFF06B6D4).withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: const Color(0xFF06B6D4)),
                      ),
                      child: Text(
                        '🤖 Lvl ${req['stage'] ?? 1}',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFF06B6D4),
                          fontWeight: FontWeight.w900,
                          fontSize: 9,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 3),
              Text(
                req['message'] ?? 'wants to connect as your Mate',
                style: GoogleFonts.inter(
                  fontSize: 12,
                  color: isDark ? Colors.white54 : Colors.black54,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        if (req['is_sent'] == true)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFC00).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                  color: const Color(0xFFFFFC00).withValues(alpha: 0.35)),
            ),
            child: Text(
              'Sent ⏳',
              style: GoogleFonts.outfit(
                color: const Color(0xFFFFFC00),
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
          )
        else
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFFC00),
                  foregroundColor: Colors.black,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  minimumSize: const Size(60, 32),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  elevation: 0,
                ),
                onPressed: () => _acceptMateRequest(req),
                child: Text(
                  'Accept',
                  style: GoogleFonts.outfit(
                      fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ),
              const SizedBox(width: 6),
              IconButton(
                icon: const Icon(Icons.close_rounded,
                    size: 18, color: Colors.grey),
                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                padding: EdgeInsets.zero,
                onPressed: () => _declineMateRequest(req),
                tooltip: 'Decline',
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildPocketTalkPactRow(dynamic pactData, String uid, bool isDark) {
    String peerId = '';
    String peerName = '';
    String? peerAvatar;
    bool isSent = false;
    PocketTalkPact? pact;

    if (pactData is PocketTalkPact) {
      pact = pactData;
      peerId = pact.user1Id == uid ? pact.user2Id : pact.user1Id;
      peerName = _getPactPeerName(peerId);
      peerAvatar = _getPactPeerAvatar(peerId);
    } else if (pactData is Map<String, dynamic>) {
      peerId = pactData['peer_id']?.toString() ??
          pactData['user_id']?.toString() ??
          pactData['receiver_id']?.toString() ??
          '';
      peerName = pactData['peer_name']?.toString() ??
          pactData['receiver_name']?.toString() ??
          _getPactPeerName(peerId);
      peerAvatar = pactData['peer_avatar']?.toString() ??
          pactData['receiver_avatar']?.toString() ??
          _getPactPeerAvatar(peerId);
      isSent = pactData['is_sent'] == true;
    }

    return Row(
      children: [
        CircleAvatar(
          radius: 23,
          backgroundColor: const Color(0xFFFFB300).withValues(alpha: 0.2),
          backgroundImage: (peerAvatar != null && peerAvatar.startsWith('http'))
              ? NetworkImage(peerAvatar)
              : null,
          onBackgroundImageError:
              (peerAvatar != null && peerAvatar.startsWith('http'))
                  ? (_, __) {}
                  : null,
          child: (peerAvatar == null || !peerAvatar.startsWith('http'))
              ? Text(
                  peerName.isNotEmpty ? peerName[0].toUpperCase() : 'P',
                  style: const TextStyle(
                    color: Color(0xFFFFB300),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                )
              : null,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                peerName,
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: isDark ? Colors.white : Colors.black87,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 3),
              Text(
                isSent
                    ? 'Sent • Waiting for acceptance ⏳ (4-Day Pact)'
                    : 'Chat daily for 4 days • 1 Attack & 1 Fight for 🥈 Silver Trophy',
                style: GoogleFonts.inter(
                  fontSize: 11.5,
                  color: const Color(0xFFFFB300),
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        if (isSent)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFFFB300).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                  color: const Color(0xFFFFB300).withValues(alpha: 0.45)),
            ),
            child: Text(
              'Sent ⏳',
              style: GoogleFonts.outfit(
                color: const Color(0xFFFFB300),
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
          )
        else
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFB300),
                  foregroundColor: Colors.black,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  minimumSize: const Size(64, 32),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                  elevation: 0,
                ),
                onPressed: () {
                  if (pact != null) _acceptPocketTalkPact(pact);
                },
                child: Text(
                  'Accept Pact 🤝',
                  style: GoogleFonts.outfit(
                      fontWeight: FontWeight.bold, fontSize: 11.5),
                ),
              ),
              const SizedBox(width: 6),
              IconButton(
                icon: const Icon(Icons.close_rounded,
                    size: 18, color: Colors.grey),
                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                padding: EdgeInsets.zero,
                onPressed: () {
                  if (pact != null) _declinePocketTalkPact(pact);
                },
                tooltip: 'Decline',
              ),
            ],
          ),
      ],
    );
  }

  Widget _buildFightChallengeRow(CitadelFightChallenge fight, bool isDark) {
    return Row(
      children: [
        CircleAvatar(
          radius: 23,
          backgroundColor: const Color(0xFFEF4444).withValues(alpha: 0.2),
          backgroundImage: fight.challengerAvatar.startsWith('http')
              ? NetworkImage(fight.challengerAvatar)
              : null,
          onBackgroundImageError:
              fight.challengerAvatar.startsWith('http') ? (_, __) {} : null,
          child: !fight.challengerAvatar.startsWith('http')
              ? Text(
                  fight.challengerAvatar.isNotEmpty
                      ? fight.challengerAvatar
                      : (fight.challengerName.isNotEmpty
                          ? fight.challengerName[0].toUpperCase()
                          : 'C'),
                  style: TextStyle(
                    color: const Color(0xFFEF4444),
                    fontWeight: FontWeight.bold,
                    fontSize: fight.challengerAvatar.isNotEmpty ? 20 : 16,
                  ),
                )
              : null,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                fight.challengerName,
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: isDark ? Colors.white : Colors.black87,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 3),
              Text(
                '${fight.gameTitle} • ${fight.questionCount} Questions Duel • Winner gets 🏆 Gold Trophy',
                style: GoogleFonts.inter(
                  fontSize: 11.5,
                  color: isDark
                      ? const Color(0xFFFCA5A5)
                      : const Color(0xFFDC2626),
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFEF4444),
                foregroundColor: Colors.white,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                minimumSize: const Size(64, 32),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8)),
                elevation: 0,
              ),
              onPressed: () => _acceptAndStartFight(fight),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('🥊', style: TextStyle(fontSize: 12)),
                  const SizedBox(width: 4),
                  Text(
                    'Fight Now',
                    style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            IconButton(
              icon:
                  const Icon(Icons.close_rounded, size: 18, color: Colors.grey),
              constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              padding: EdgeInsets.zero,
              onPressed: () => _declineFightChallenge(fight),
              tooltip: 'Decline',
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAttackRow(Map<String, dynamic> attack, bool isDark) {
    final isSent = attack['is_sent'] == true;
    final peerName = isSent
        ? (attack['defender_name']?.toString() ?? 'Opponent')
        : (attack['attacker_name']?.toString() ?? 'Attacker');
    final peerAvatar = isSent
        ? attack['defender_avatar']?.toString()
        : attack['attacker_avatar']?.toString();
    final targetId = isSent
        ? (attack['defender_id']?.toString() ?? '')
        : (attack['attacker_id']?.toString() ?? '');
    final damage = attack['damage'] ?? 0;
    final weapon = attack['weapon_name']?.toString() ?? 'Attack Raid';

    return Row(
      children: [
        CircleAvatar(
          radius: 23,
          backgroundColor: const Color(0xFFEF4444).withValues(alpha: 0.2),
          backgroundImage: (peerAvatar != null && peerAvatar.startsWith('http'))
              ? NetworkImage(peerAvatar)
              : null,
          onBackgroundImageError:
              (peerAvatar != null && peerAvatar.startsWith('http'))
                  ? (_, __) {}
                  : null,
          child: (peerAvatar == null || !peerAvatar.startsWith('http'))
              ? Text(
                  peerName.isNotEmpty ? peerName[0].toUpperCase() : '⚔️',
                  style: const TextStyle(
                    color: Color(0xFFEF4444),
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                )
              : null,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                peerName,
                style: GoogleFonts.outfit(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: isDark ? Colors.white : Colors.black87,
                ),
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 3),
              Text(
                isSent
                    ? 'Target breached: -$damage HP with $weapon'
                    : 'Attacked your citadel! -$damage HP with $weapon',
                style: GoogleFonts.inter(
                  fontSize: 11.5,
                  color: isDark
                      ? const Color(0xFFFCA5A5)
                      : const Color(0xFFDC2626),
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        if (isSent)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFFEF4444).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(
                  color: const Color(0xFFEF4444).withValues(alpha: 0.45)),
            ),
            child: Text(
              'Sent ⚔️',
              style: GoogleFonts.outfit(
                color: const Color(0xFFEF4444),
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
          )
        else
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              minimumSize: const Size(64, 32),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8)),
              elevation: 0,
            ),
            onPressed: () {
              if (targetId.isNotEmpty) {
                PocketCitadelAttackPage.openForUser(
                  context,
                  userId: targetId,
                  targetName: peerName,
                  isRevenge: true,
                ).then((_) {
                  _loadPendingRequests();
                  ref.read(conversationsProvider.notifier).refreshNow();
                });
              }
            },
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('⚔️', style: TextStyle(fontSize: 12)),
                const SizedBox(width: 4),
                Text(
                  'Revenge',
                  style: GoogleFonts.outfit(
                      fontWeight: FontWeight.bold, fontSize: 12),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildPendingRequestsSliver() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (_isLoadingRequests) {
      return const ChatListShimmer();
    }

    final unified = _getUnifiedRequests();
    if (unified.isEmpty) {
      return _buildEmptyRequestsState(isDark);
    }

    final uid = _currentUserId ?? supabase.auth.currentUser?.id ?? '';

    // Convert unified items to standard ChatConversation models so they render using the exact same ConversationTile as the All category
    final conversations = unified
        .map((item) {
          String peerId = '';
          String peerName = '';
          String? peerAvatar;
          Map<String, dynamic>? avatarConfig;
          String lastMsg = '';
          DateTime lastTime = item.createdAt;

          if (item.type == 'mate') {
            final req = item.data as Map<String, dynamic>;
            final isSent = req['is_sent'] == true;
            if (isSent) {
              peerId = req['receiver_id']?.toString() ??
                  req['target_id']?.toString() ??
                  req['user_id']?.toString() ??
                  '';
              peerName = PocketMateService.resolveRealUserName(
                userId: peerId,
                preferredName: req['receiver_name']?.toString() ??
                    req['sender_name']?.toString(),
              );
              peerAvatar = req['receiver_profile_image']?.toString() ??
                  req['receiver_avatar']?.toString() ??
                  req['avatar_url']?.toString();
              lastMsg = req['message']?.toString() ??
                  'Sent Mates Request • Waiting for acceptance ⏳';
            } else {
              peerId = req['sender_id']?.toString() ??
                  req['source_id']?.toString() ??
                  '';
              peerName = PocketMateService.resolveRealUserName(
                userId: peerId,
                preferredName: req['sender_name']?.toString(),
              );
              peerAvatar = req['sender_profile_image']?.toString() ??
                  req['sender_avatar']?.toString() ??
                  req['avatar_url']?.toString();
              lastMsg = req['message']?.toString() ??
                  '$peerName sent you a Mates Request';
            }
            if (req['avatar_config'] != null) {
              try {
                avatarConfig = Map<String, dynamic>.from(req['avatar_config']);
              } catch (_) {}
            }
          } else if (item.type == 'pact') {
            if (item.data is PocketTalkPact) {
              final pact = item.data as PocketTalkPact;
              final isMe = pact.user1Id == uid;
              peerId = isMe ? pact.user2Id : pact.user1Id;
              peerName = _getPactPeerName(peerId);
              peerAvatar = _getPactPeerAvatar(peerId);
              lastMsg = isMe
                  ? 'Sent PocketTalk Request (4-Day Pact) ⏳'
                  : '$peerName sent you a PocketTalk Request (4-Day Pact)';
            } else if (item.data is Map<String, dynamic>) {
              final map = item.data as Map<String, dynamic>;
              final isSent = map['is_sent'] == true;
              peerId = map['peer_id']?.toString() ??
                  map['user_id']?.toString() ??
                  map['receiver_id']?.toString() ??
                  '';
              peerName = map['peer_name']?.toString() ??
                  map['receiver_name']?.toString() ??
                  _getPactPeerName(peerId);
              peerAvatar = map['peer_avatar']?.toString() ??
                  map['receiver_avatar']?.toString() ??
                  _getPactPeerAvatar(peerId);
              lastMsg = isSent
                  ? 'Sent PocketTalk Request (4-Day Pact) ⏳'
                  : '$peerName sent you a PocketTalk Request (4-Day Pact)';
            }
          } else if (item.type == 'fight') {
            final duel = item.data as CitadelFightChallenge;
            peerId = duel.challengerId;
            peerName = PocketMateService.resolveRealUserName(
              userId: peerId,
              preferredName: duel.challengerName,
            );
            peerAvatar = duel.challengerAvatar;
            lastMsg =
                '🥊 Citadel Fight Challenge (${duel.questionCount} Questions)';
          } else if (item.type == 'attack') {
            final atk = item.data as Map<String, dynamic>;
            final isSent = atk['is_sent'] == true;
            peerId = isSent
                ? (atk['defender_id']?.toString() ?? '')
                : (atk['attacker_id']?.toString() ?? '');
            final rawName = isSent
                ? (atk['defender_name']?.toString() ?? '')
                : (atk['attacker_name']?.toString() ?? '');
            peerName = PocketMateService.resolveRealUserName(
              userId: peerId,
              preferredName: rawName,
            );
            peerAvatar = isSent
                ? atk['defender_avatar']?.toString()
                : atk['attacker_avatar']?.toString();
            lastMsg = isSent
                ? '⚔️ You attacked Citadel defenses (${atk['weapon_name'] ?? 'Weapon'})'
                : '⚔️ $peerName attacked your Citadel (${atk['weapon_name'] ?? 'Weapon'})';
          }

          if (peerName.isEmpty) {
            peerName = PocketMateService.resolveRealUserName(userId: peerId);
          }

          return ChatConversation(
            id: peerId,
            name: peerName,
            imageUrl: peerAvatar,
            avatarConfig: avatarConfig,
            lastMessage: lastMsg,
            lastMessageTime: lastTime,
            unreadCount: 1,
            otherUnreadCount: 0,
            isGroup: false,
            lastSenderId: peerId,
            isOnline: false,
          );
        })
        .where((c) => c.id.isNotEmpty)
        .toList();

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          final conversation = conversations[index];
          return RepaintBoundary(
            key: ValueKey('req_conv_' + conversation.id),
            child: ConversationTile(
              key: ValueKey('req_conv_' + conversation.id),
              conversation: conversation,
              currentUserId: uid,
              onFavoriteToggle: () {
                ref.read(conversationsProvider.notifier).refreshNow();
                _handleRefresh();
              },
              onTap: () async {
                if (_currentUserId == null || _currentUserId!.isEmpty) {
                  final isAuth = await AuthAlertBox.checkAuthAndShowAlert(
                    context: context,
                    customMessage:
                        'Please login to chat with ' + conversation.name,
                  );
                  if (!isAuth) return;
                }

                // Mark as read in provider
                ref
                    .read(conversationsProvider.notifier)
                    .markAsRead(conversation.id, false);

                // Open 1-on-1 personal chat screen
                await Navigator.push(
                  context,
                  material.MaterialPageRoute(
                    builder: (context) => WhatsAppGroupChat(
                      groupId: 'p:' + conversation.id,
                      groupName: conversation.name,
                      groupImage: conversation.imageUrl,
                      avatarConfig: conversation.avatarConfig,
                    ),
                  ),
                );

                _loadPendingRequests();
                ref.read(conversationsProvider.notifier).refreshNow();
                if (mounted) setState(() {});
              },
              onLongPress: () => _showConversationActionSheet(conversation),
            ),
          );
        },
        childCount: conversations.length,
        addAutomaticKeepAlives: true,
        addRepaintBoundaries: true,
      ),
    );
  }

  Widget _buildChatListSliver(
      AsyncValue<List<ChatConversation>> conversationsAsync) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return conversationsAsync.when(
      data: (conversations) {
        // 🏝️ Deduplicate Island Neighbors groups: ensure at most ONE island group is shown
        final seenIslandGroups = <String>{};
        final chatConversations = <ChatConversation>[];
        for (final c in conversations) {
          if (c.isNotification) continue;
          final lowerName = c.name.toLowerCase();
          if (lowerName.contains('english hub') ||
              lowerName.contains('english learning') ||
              lowerName.contains('english practice') ||
              lowerName.contains('arabic hub') ||
              lowerName.contains('german hub') ||
              lowerName.contains('psc hub') ||
              lowerName.contains('hindi hub')) {
            continue;
          }
          if (lowerName.contains('island neighbors') ||
              (c.isGroup && lowerName.contains('neighbors'))) {
            if (seenIslandGroups.isNotEmpty) continue; // Skip duplicate!
            seenIslandGroups.add(c.id);
          }
          chatConversations.add(c);
        }
        List<ChatConversation> combined = [...chatConversations];

        // Sort by pinned status then last message time
        combined.sort((a, b) {
          if (a.isPinned && !b.isPinned) return -1;
          if (!a.isPinned && b.isPinned) return 1;

          final aTime = a.lastMessageTime ?? DateTime(0);
          final bTime = b.lastMessageTime ?? DateTime(0);
          return bTime.compareTo(aTime);
        });

        final filteredConversations = combined.where((conversation) {
          final lowerName = conversation.name.toLowerCase();
          if (lowerName.contains('english hub') ||
              lowerName.contains('english learning') ||
              lowerName.contains('english practice') ||
              lowerName.contains('arabic hub') ||
              lowerName.contains('german hub') ||
              lowerName.contains('psc hub') ||
              lowerName.contains('hindi hub')) {
            return false;
          }
          if (_searchQuery.isNotEmpty &&
              !lowerName.contains(_searchQuery.toLowerCase())) {
            return false;
          }
          return true;
        }).toList();

        return SliverMainAxisGroup(
          slivers: [
            const SliverToBoxAdapter(child: SizedBox(height: 8)),
            if (_searchQuery.isNotEmpty) ...[
              // Search Tabs (People / Products) + Congested View Toggle
              SliverToBoxAdapter(
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                  child: Row(
                    children: [
                      _buildSearchTabItem('People', 0),
                      const SizedBox(width: 10),
                      _buildSearchTabItem('Products', 1),
                      const Spacer(),
                      material.InkWell(
                        onTap: () {
                          safeSetState(() {
                            _isCongestedSearch = !_isCongestedSearch;
                          });
                        },
                        borderRadius: BorderRadius.circular(16),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: _isCongestedSearch
                                ? const Color(0xFFFFFC00)
                                    .withValues(alpha: 0.18)
                                : material.Colors.white.withValues(alpha: 0.06),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: _isCongestedSearch
                                  ? const Color(0xFFFFFC00)
                                      .withValues(alpha: 0.6)
                                  : material.Colors.white
                                      .withValues(alpha: 0.1),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                _isCongestedSearch
                                    ? material.Icons.grid_view_rounded
                                    : material.Icons.view_agenda_outlined,
                                size: 13,
                                color: _isCongestedSearch
                                    ? const Color(0xFFFFFC00)
                                    : material.Colors.white70,
                              ),
                              const SizedBox(width: 4),
                              Text(
                                _isCongestedSearch ? 'Congested' : 'Normal',
                                style: GoogleFonts.outfit(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w600,
                                  color: _isCongestedSearch
                                      ? const Color(0xFFFFFC00)
                                      : material.Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              if (_searchTabIndex == 0) ...[
                // Sub-filter chips for People (All, Humans, Robots)
                SliverToBoxAdapter(
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
                    child: SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          _buildSearchFilterChip(
                            label: 'All',
                            isSelected: _searchPeopleFilterIndex == 0,
                            onTap: () => safeSetState(
                                () => _searchPeopleFilterIndex = 0),
                          ),
                          const SizedBox(width: 8),
                          _buildSearchFilterChip(
                            label: 'Humans',
                            icon: material.Icons.person_rounded,
                            isSelected: _searchPeopleFilterIndex == 1,
                            onTap: () => safeSetState(
                                () => _searchPeopleFilterIndex = 1),
                          ),
                          const SizedBox(width: 8),
                          _buildSearchFilterChip(
                            label: 'Robots',
                            icon: material.Icons.smart_toy_rounded,
                            isSelected: _searchPeopleFilterIndex == 2,
                            onTap: () => safeSetState(
                                () => _searchPeopleFilterIndex = 2),
                          ),
                          const SizedBox(width: 8),
                          _buildSearchFilterChip(
                            label: 'Poket Talk ⚡',
                            icon: material.Icons.bolt_rounded,
                            isSelected: _searchPeopleFilterIndex == 3,
                            onTap: () async {
                              safeSetState(() => _searchPeopleFilterIndex = 3);
                              await _refreshPocketTalkPeers();
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // 🔔 Ask for notification permission in context (only if not granted)
                const SliverToBoxAdapter(child: NotificationPermissionBanner()),

                // 👥 Real humans only (no bots / system accounts), most recently active first
                if (_searchQuery.trim().isEmpty)
                  const SliverToBoxAdapter(child: DiscoverRealMatesStrip()),

                // People: Filtered Active Conversations first
                Builder(
                  builder: (context) {
                    final displayActiveConversations =
                        filteredConversations.where((c) {
                      if (_searchPeopleFilterIndex == 1) {
                        return !PocketRobotService.isRobotId(c.id);
                      } else if (_searchPeopleFilterIndex == 2) {
                        return PocketRobotService.isRobotId(c.id);
                      } else if (_searchPeopleFilterIndex == 3) {
                        if (PocketRobotService.isRobotId(c.id) ||
                            PocketPresidentService.isPresidentId(c.id) ||
                            c.isGroup) {
                          return false;
                        }
                        return _pocketTalkPeerIds.contains(c.id) ||
                            (c.lastMessage?.contains('PocketTalk') == true ||
                                c.lastMessage?.contains('Pocket Talk') == true);
                      }
                      return true;
                    }).toList();

                    if (displayActiveConversations.isEmpty) {
                      return SliverToBoxAdapter(
                        child: Container(
                          margin: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 12),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: const Color(0xFF11141D),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                              color: const Color(0xFFFFFC00)
                                  .withValues(alpha: 0.2),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFFC00)
                                      .withValues(alpha: 0.15),
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  material.Icons.people_outline_rounded,
                                  color: Color(0xFFFFFC00),
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'No Active Mates Yet',
                                      style: GoogleFonts.outfit(
                                        color: material.Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      'Find mates or practice with AI!',
                                      style: GoogleFonts.inter(
                                        color: material.Colors.white60,
                                        fontSize: 11.5,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 8),
                              material.TextButton(
                                style: material.TextButton.styleFrom(
                                  backgroundColor: const Color(0xFFFFFC00),
                                  foregroundColor: material.Colors.black,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 12, vertical: 6),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                ),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    material.MaterialPageRoute(
                                      builder: (context) => const SearchPage(),
                                    ),
                                  );
                                },
                                child: const Text(
                                  '+ Find Mates',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 12),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }

                    return SliverMainAxisGroup(
                      slivers: [
                        SliverToBoxAdapter(
                          child: _buildDailyEnglishChallengeBanner(),
                        ),
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
                            child: Text(
                              'Active Chats',
                              style: GoogleFonts.outfit(
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                color: material.Colors.white
                                    .withValues(alpha: 0.4),
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ),
                        SliverList(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) {
                              final conversation =
                                  displayActiveConversations[index];
                              final tileWidget = RepaintBoundary(
                                key: ValueKey(conversation.id),
                                child: ConversationTile(
                                  key: ValueKey(conversation.id),
                                  conversation: conversation,
                                  currentUserId: _currentUserId ?? '',
                                  onFavoriteToggle: () {
                                    ref
                                        .read(conversationsProvider.notifier)
                                        .refreshNow();
                                    _handleRefresh();
                                  },
                                  onTap: () async {
                                    if (conversation.isTool) {
                                      _navigateToTool(
                                          conversation.toolTitle ?? '');
                                      return;
                                    }

                                    if (PocketTutorialService.isTutorialId(
                                        conversation.id)) {
                                      TutorialChatPage.open(context);
                                      return;
                                    }

                                    if (conversation.isNotification) {
                                      _showNotificationDetails(
                                          context, conversation);
                                      return;
                                    }

                                    if (_currentUserId == null ||
                                        _currentUserId!.isEmpty) {
                                      final isAuth = await AuthAlertBox
                                          .checkAuthAndShowAlert(
                                        context: context,
                                        customMessage: conversation.isGroup
                                            ? "Please login to access this Group Chat"
                                            : "Please login to chat with ${conversation.name}",
                                      );
                                      if (!isAuth) return;
                                    }

                                    if (conversation.isActiveTimer) {
                                      if (conversation.teamData != null) {
                                        try {
                                          final team = Team.fromJson(
                                              conversation.teamData!);
                                          Navigator.push(
                                            context,
                                            material.MaterialPageRoute(
                                              builder: (context) =>
                                                  TeamDetailPage(team: team),
                                            ),
                                          );
                                        } catch (e) {
                                          debugPrint('Team error: $e');
                                        }
                                      }
                                    } else if (conversation.isGroup) {
                                      await Navigator.push(
                                        context,
                                        material.MaterialPageRoute(
                                          builder: (context) =>
                                              WhatsAppGroupChat(
                                            groupId: conversation.id,
                                            groupName: conversation.name,
                                            groupImage: conversation.imageUrl,
                                          ),
                                        ),
                                      );
                                      ref
                                          .read(conversationsProvider.notifier)
                                          .refreshNow();
                                      if (mounted) setState(() {});
                                    } else {
                                      ref
                                          .read(conversationsProvider.notifier)
                                          .markAsRead(conversation.id, false);

                                      await Navigator.push(
                                        context,
                                        material.MaterialPageRoute(
                                          builder: (context) =>
                                              WhatsAppGroupChat(
                                            groupId: 'p:${conversation.id}',
                                            groupName: conversation.name,
                                            groupImage: conversation.imageUrl,
                                            avatarConfig:
                                                conversation.avatarConfig,
                                          ),
                                        ),
                                      );
                                      ref
                                          .read(conversationsProvider.notifier)
                                          .refreshNow();
                                      if (mounted) setState(() {});
                                    }
                                  },
                                  onLongPress: () =>
                                      _showConversationActionSheet(
                                          conversation),
                                  onSnapCameraTap: () async {
                                    if (_currentUserId == null ||
                                        _currentUserId!.isEmpty) {
                                      final isAuth = await AuthAlertBox
                                          .checkAuthAndShowAlert(
                                        context: context,
                                        customMessage:
                                            "Please login to send snaps",
                                      );
                                      if (!isAuth) return;
                                    }
                                    PocketSnapService.launchSnapWorkflow(
                                      context,
                                      userId: _currentUserId ?? '',
                                      profileId: _currentUserId ?? '',
                                      preselectedRecipientId: conversation.id,
                                      onUploaded: _handleRefresh,
                                    );
                                  },
                                  onSnapViewTap: () {
                                    SnapViewDialog.show(
                                      context: context,
                                      mediaUrl: conversation.snapMediaUrl ??
                                          conversation.imageUrl ??
                                          '',
                                      caption: conversation.snapCaption,
                                      senderName: conversation.name,
                                      isMe: false,
                                      onBurned: () {
                                        ref
                                            .read(
                                                conversationsProvider.notifier)
                                            .markAsRead(conversation.id, false);
                                        if (PocketRobotService.isRobotId(
                                            conversation.id)) {
                                          PocketRobotService
                                              .markRobotSnapAsRead(
                                                  _currentUserId ?? '',
                                                  conversation.id);
                                        }
                                        _handleRefresh();
                                      },
                                    );
                                  },
                                  onStatusTap: () {
                                    if (conversation.hasStatus &&
                                        conversation.statusData != null) {
                                      VibesSeenService.markSeen(
                                        currentUserId: _currentUserId ?? '',
                                        userId: conversation.id,
                                        profileId: conversation.id,
                                        groupId: conversation.isGroup
                                            ? conversation.id
                                            : null,
                                        statusIds: conversation.statusData!
                                            .map((s) =>
                                                s['id']?.toString() ?? '')
                                            .where((id) => id.isNotEmpty)
                                            .toList(),
                                      );
                                      Navigator.push(
                                        context,
                                        material.MaterialPageRoute(
                                          builder: (context) =>
                                              StatusViewerWrapper(
                                            allStatusGroups: [
                                              {
                                                'profile': {
                                                  'id': conversation.id,
                                                  'user_id': conversation.id,
                                                  'name': conversation.name,
                                                  'profile_image_url':
                                                      conversation.imageUrl,
                                                },
                                                'statuses':
                                                    conversation.statusData,
                                                'is_own': false,
                                              }
                                            ],
                                            initialGroupIndex: 0,
                                            currentUserId: _currentUserId ?? '',
                                            currentProfileId: profileId ?? '',
                                            isFromGroup: true,
                                            onGroupWatched: (gId) {
                                              VibesSeenService.markSeen(
                                                currentUserId:
                                                    _currentUserId ?? '',
                                                userId: conversation.id,
                                                profileId: gId,
                                                groupId: conversation.isGroup
                                                    ? conversation.id
                                                    : null,
                                              );
                                            },
                                          ),
                                        ),
                                      ).then((_) {
                                        VibesSeenService.markSeen(
                                          currentUserId: _currentUserId ?? '',
                                          userId: conversation.id,
                                          profileId: conversation.id,
                                          groupId: conversation.isGroup
                                              ? conversation.id
                                              : null,
                                        );
                                        ref
                                            .read(
                                                conversationsProvider.notifier)
                                            .refreshNow();
                                        safeSetState(() {});
                                      });
                                    }
                                  },
                                ),
                              );
                              if ((index + 1) % 8 == 0) {
                                return Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    tileWidget,
                                    const PocketTrueNativeAdWidget(
                                      placement: PocketAdPlacement.home,
                                    ),
                                  ],
                                );
                              }
                              return tileWidget;
                            },
                            childCount: displayActiveConversations.length,
                            addAutomaticKeepAlives: true,
                            addRepaintBoundaries: true,
                          ),
                        ),
                      ],
                    );
                  },
                ),

                // Directory / Global Search Results
                Builder(
                  builder: (context) {
                    final peopleResults = _filteredPersonSearchResults;
                    if (peopleResults.isEmpty && !_isSearchingPeople) {
                      return SliverToBoxAdapter(
                        child: filteredConversations.isEmpty
                            ? Padding(
                                padding: const EdgeInsets.only(top: 60),
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      material.Icons.search_rounded,
                                      size: 56,
                                      color: material.Colors.white
                                          .withValues(alpha: 0.1),
                                    ),
                                    const SizedBox(height: 12),
                                    Text(
                                      'No results for "$_searchQuery"',
                                      style: GoogleFonts.outfit(
                                        fontSize: 15,
                                        color: material.Colors.white
                                            .withValues(alpha: 0.3),
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            : const SizedBox.shrink(),
                      );
                    }

                    if (peopleResults.isEmpty) {
                      return const SliverToBoxAdapter(child: SizedBox.shrink());
                    }

                    return SliverMainAxisGroup(
                      slivers: [
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                            child: Row(
                              children: [
                                Icon(
                                  _searchPeopleFilterIndex == 2
                                      ? material.Icons.smart_toy_rounded
                                      : (_searchPeopleFilterIndex == 3
                                          ? material.Icons.bolt_rounded
                                          : material.Icons.people_rounded),
                                  size: 16,
                                  color: const Color(0xFFFFFC00),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  _searchPeopleFilterIndex == 1
                                      ? 'HUMANS (${peopleResults.length})'
                                      : (_searchPeopleFilterIndex == 2
                                          ? 'ROBOTS (${peopleResults.length})'
                                          : (_searchPeopleFilterIndex == 3
                                              ? 'POKET TALK (${peopleResults.length})'
                                              : 'PEOPLE (${peopleResults.length})')),
                                  style: GoogleFonts.outfit(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.bold,
                                    color: const Color(0xFFFFFC00),
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        if (_isCongestedSearch)
                          SliverPadding(
                            padding: const EdgeInsets.symmetric(horizontal: 14),
                            sliver: SliverGrid(
                              gridDelegate:
                                  const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 3,
                                mainAxisSpacing: 8,
                                crossAxisSpacing: 8,
                                childAspectRatio: 0.88,
                              ),
                              delegate: SliverChildBuilderDelegate(
                                (context, index) {
                                  final person = peopleResults[index];
                                  final name = person['name'] ?? 'Unknown';
                                  final avatarUrl = person['profile_image_url'];
                                  final userId =
                                      person['user_id']?.toString() ??
                                          person['id']?.toString() ??
                                          '';
                                  final isRobot =
                                      PocketRobotService.isRobotId(userId);

                                  return RepaintBoundary(
                                    key: ValueKey(
                                        'person_grid_${userId}_$index'),
                                    child: GestureDetector(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          material.MaterialPageRoute(
                                            builder: (context) =>
                                                WhatsAppGroupChat(
                                              groupId: 'p:$userId',
                                              groupName: name,
                                              groupImage: avatarUrl,
                                            ),
                                          ),
                                        ).then((_) {
                                          ref.invalidate(conversationsProvider);
                                        });
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 6, vertical: 8),
                                        decoration: BoxDecoration(
                                          color: isDark
                                              ? const Color(0xFF131B26)
                                              : material.Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(14),
                                          border: Border.all(
                                            color: isRobot
                                                ? const Color(0xFFFFFC00)
                                                    .withValues(alpha: 0.35)
                                                : (isDark
                                                    ? material.Colors.white
                                                        .withValues(alpha: 0.08)
                                                    : material.Colors.black
                                                        .withValues(
                                                            alpha: 0.06)),
                                            width: 1,
                                          ),
                                        ),
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Stack(
                                              alignment: Alignment.bottomRight,
                                              children: [
                                                CircleAvatar(
                                                  radius: 20,
                                                  backgroundColor:
                                                      const Color(0xFFFFFC00)
                                                          .withValues(
                                                              alpha: 0.15),
                                                  backgroundImage: (avatarUrl !=
                                                              null &&
                                                          avatarUrl.isNotEmpty)
                                                      ? CachedNetworkImageProvider(
                                                          avatarUrl)
                                                      : null,
                                                  child: (avatarUrl == null ||
                                                          avatarUrl.isEmpty)
                                                      ? Text(
                                                          name.isNotEmpty
                                                              ? name[0]
                                                                  .toUpperCase()
                                                              : '?',
                                                          style: GoogleFonts
                                                              .outfit(
                                                            color: const Color(
                                                                0xFFFFFC00),
                                                            fontSize: 14,
                                                            fontWeight:
                                                                FontWeight.bold,
                                                          ),
                                                        )
                                                      : null,
                                                ),
                                                if (isRobot)
                                                  Positioned(
                                                    right: -2,
                                                    bottom: -2,
                                                    child: Container(
                                                      padding:
                                                          const EdgeInsets.all(
                                                              2),
                                                      decoration:
                                                          const BoxDecoration(
                                                        color:
                                                            Color(0xFFFFFC00),
                                                        shape: BoxShape.circle,
                                                      ),
                                                      child: const Icon(
                                                          material.Icons
                                                              .smart_toy_rounded,
                                                          size: 10,
                                                          color: material
                                                              .Colors.black),
                                                    ),
                                                  ),
                                              ],
                                            ),
                                            const SizedBox(height: 6),
                                            Text(
                                              name,
                                              style: GoogleFonts.outfit(
                                                color: isDark
                                                    ? material.Colors.white
                                                        .withValues(alpha: 0.9)
                                                    : material.Colors.black87,
                                                fontSize: 11,
                                                fontWeight: FontWeight.w600,
                                              ),
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              textAlign: TextAlign.center,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  );
                                },
                                childCount: peopleResults.length,
                                addAutomaticKeepAlives: true,
                                addRepaintBoundaries: true,
                              ),
                            ),
                          )
                        else
                          SliverList(
                            delegate: SliverChildBuilderDelegate(
                              (context, index) {
                                final person = peopleResults[index];
                                final name = person['name'] ?? 'Unknown';
                                final avatarUrl = person['profile_image_url'];
                                final userId = person['user_id']?.toString() ??
                                    person['id']?.toString() ??
                                    '';
                                final isRobot =
                                    PocketRobotService.isRobotId(userId);
                                final bio = person['bio'] ??
                                    (isRobot ? 'AI Companion' : '');

                                return RepaintBoundary(
                                  key: ValueKey('person_list_${userId}_$index'),
                                  child: Container(
                                    margin: const EdgeInsets.symmetric(
                                        horizontal: 14, vertical: 3.5),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 10),
                                    decoration: BoxDecoration(
                                      color: isDark
                                          ? const Color(0xFF131B26)
                                          : material.Colors.white,
                                      borderRadius: BorderRadius.circular(14),
                                      border: Border.all(
                                        color: isDark
                                            ? material.Colors.white
                                                .withValues(alpha: 0.08)
                                            : material.Colors.black
                                                .withValues(alpha: 0.06),
                                        width: 1,
                                      ),
                                    ),
                                    child: Row(
                                      children: [
                                        Stack(
                                          clipBehavior: Clip.none,
                                          children: [
                                            CircleAvatar(
                                              radius: 22,
                                              backgroundImage: (avatarUrl !=
                                                          null &&
                                                      avatarUrl.isNotEmpty)
                                                  ? CachedNetworkImageProvider(
                                                      avatarUrl)
                                                  : null,
                                              backgroundColor:
                                                  const Color(0xFFFFFC00),
                                              child: (avatarUrl == null ||
                                                      avatarUrl.isEmpty)
                                                  ? Text(
                                                      name.isNotEmpty
                                                          ? name[0]
                                                              .toUpperCase()
                                                          : '?',
                                                      style: const TextStyle(
                                                        color: material
                                                            .Colors.black,
                                                        fontSize: 13,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    )
                                                  : null,
                                            ),
                                            if (isRobot)
                                              Positioned(
                                                bottom: -2,
                                                right: -2,
                                                child: Container(
                                                  padding:
                                                      const EdgeInsets.all(2),
                                                  decoration:
                                                      const BoxDecoration(
                                                    color: Color(0xFFFFFC00),
                                                    shape: BoxShape.circle,
                                                  ),
                                                  child: const Icon(
                                                      material.Icons
                                                          .smart_toy_rounded,
                                                      size: 10,
                                                      color: material
                                                          .Colors.black),
                                                ),
                                              ),
                                          ],
                                        ),
                                        const SizedBox(width: 12),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Row(
                                                children: [
                                                  Flexible(
                                                    child: Text(
                                                      name,
                                                      style: GoogleFonts.outfit(
                                                        fontSize: 15,
                                                        fontWeight:
                                                            FontWeight.w600,
                                                        color: isDark
                                                            ? material
                                                                .Colors.white
                                                            : material
                                                                .Colors.black87,
                                                      ),
                                                      maxLines: 1,
                                                      overflow:
                                                          TextOverflow.ellipsis,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                              if (bio.isNotEmpty) ...[
                                                const SizedBox(height: 2),
                                                Text(
                                                  bio,
                                                  style: GoogleFonts.inter(
                                                    fontSize: 12,
                                                    color: isDark
                                                        ? material.Colors.white
                                                            .withValues(
                                                                alpha: 0.5)
                                                        : material
                                                            .Colors.black54,
                                                  ),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                ),
                                              ],
                                            ],
                                          ),
                                        ),
                                        material.InkWell(
                                          onTap: () {
                                            Navigator.push(
                                              context,
                                              material.MaterialPageRoute(
                                                builder: (context) =>
                                                    WhatsAppGroupChat(
                                                  groupId: 'p:$userId',
                                                  groupName: name,
                                                  groupImage: avatarUrl,
                                                ),
                                              ),
                                            ).then((_) {
                                              ref.invalidate(
                                                  conversationsProvider);
                                            });
                                          },
                                          borderRadius:
                                              BorderRadius.circular(10),
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 14, vertical: 7),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFFFFC00),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                const Icon(
                                                  material.Icons
                                                      .chat_bubble_outline_rounded,
                                                  size: 13,
                                                  color: material.Colors.black,
                                                ),
                                                const SizedBox(width: 4),
                                                Text(
                                                  'Chat',
                                                  style: GoogleFonts.outfit(
                                                    fontSize: 12,
                                                    fontWeight: FontWeight.bold,
                                                    color:
                                                        material.Colors.black,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                              childCount: peopleResults.length,
                              addAutomaticKeepAlives: true,
                              addRepaintBoundaries: true,
                            ),
                          ),
                      ],
                    );
                  },
                ),

                // People lazy loading spinner
                if (_isLoadingMorePeopleSearch)
                  const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Center(
                        child: SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                                Color(0xFFFFFC00)),
                          ),
                        ),
                      ),
                    ),
                  ),
              ] else ...[
                // Products Search Results
                if (_productSearchResults.isEmpty && !_isSearchingProducts)
                  const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.all(40),
                      child: Center(
                          child: Text('No products found',
                              style:
                                  TextStyle(color: material.Colors.white70))),
                    ),
                  )
                else if (_isCongestedSearch)
                  SliverPadding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    sliver: SliverGrid(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 3,
                        mainAxisSpacing: 8,
                        crossAxisSpacing: 8,
                        childAspectRatio: 0.78,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final product = _productSearchResults[index];
                          final prodId = product['id']?.toString() ?? '$index';
                          return RepaintBoundary(
                            key: ValueKey('prod_grid_${prodId}_$index'),
                            child: _buildCongestedProductCard(product),
                          );
                        },
                        childCount: _productSearchResults.length,
                        addAutomaticKeepAlives: true,
                        addRepaintBoundaries: true,
                      ),
                    ),
                  )
                else
                  SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final product = _productSearchResults[index];
                        final prodId = product['id']?.toString() ?? '$index';
                        return RepaintBoundary(
                          key: ValueKey('prod_list_${prodId}_$index'),
                          child: _buildProductResultTile(product),
                        );
                      },
                      childCount: _productSearchResults.length,
                      addAutomaticKeepAlives: true,
                      addRepaintBoundaries: true,
                    ),
                  ),

                // Products lazy loading spinner
                if (_isLoadingMoreProductsSearch)
                  const SliverToBoxAdapter(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 20),
                      child: Center(
                        child: SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            valueColor: AlwaysStoppedAnimation<Color>(
                                Color(0xFFFFFC00)),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            ] else ...[
              // Standard View (No Search Query)
              _buildAllTabChatActionButtons(isDark),
              _buildMinimalHomeCategoryBar(isDark, combined),

              if (_chatCategoryFilterIndex == 3) ...[
                // Requests View (Strangers, Marketplace inquiries, Anonymous chat requests)
                _buildRequestsSubTabToggle(isDark),
                _buildPendingRequestsSliver(),
              ] else if (_chatCategoryFilterIndex == 7) ...[
                // 👥 Dedicated Invite Friends & Contacts Sync View
                SliverToBoxAdapter(
                  child:
                      ContactsSyncWidget(currentUserId: _currentUserId ?? ''),
                ),
              ] else if (_chatCategoryFilterIndex == 8) ...[
                // 🏆 Dedicated Mates Rank Leaderboard on Home Page
                SliverFillRemaining(
                  hasScrollBody: true,
                  child: PocketGlobalRankListView(
                    currentUserId: _currentUserId,
                    isMatesOnly: true,
                  ),
                ),
              ] else ...[
                if (_chatCategoryFilterIndex == 0 ||
                    _chatCategoryFilterIndex == 1 ||
                    _chatCategoryFilterIndex == 9 ||
                    _chatCategoryFilterIndex == 10) ...[
                  _buildVibeUploadStatusTile(isDark),
                  _buildAppUpdateChatTile(isDark),
                ],
                if (_pendingRequests.isNotEmpty &&
                    (_chatCategoryFilterIndex == 0 ||
                        _chatCategoryFilterIndex == 10))
                  _buildPendingRequestsBanner(isDark),
                if (_chatCategoryFilterIndex == 6)
                  _buildPocketTalkHubHeader(isDark),
                // Active Conversations List
                Builder(
                  builder: (context) {
                    final pendingSenderIds = _pendingRequests
                        .map((r) => r['sender_id']?.toString())
                        .whereType<String>()
                        .toSet();
                    final bool isMasterAdmin = _currentUserId ==
                        PocketMateService.masterAdminUserId;
                    List<ChatConversation> activeFiltered = isMasterAdmin
                        ? filteredConversations.toList()
                        : filteredConversations
                            .where((c) => !pendingSenderIds.contains(c.id))
                            .toList();
                    if (_chatCategoryFilterIndex == 0 ||
                        _chatCategoryFilterIndex == 10) {
                      final bool includeRobots =
                          _chatCategoryFilterIndex == 10;
                      final sentPendingIds = _sentRequests
                          .map((r) =>
                              r['user_id']?.toString() ??
                              r['receiver_id']?.toString())
                          .whereType<String>()
                          .toSet();

                      activeFiltered = activeFiltered.where((c) {
                        if (!includeRobots &&
                            PocketRobotService.isRobotId(c.id)) {
                          return false;
                        }
                        if (PocketPresidentService.isPresidentId(c.id) ||
                            PocketTutorialService.isTutorialId(c.id) ||
                            c.isGroup ||
                            c.isTool ||
                            c.isNotification ||
                            c.isActiveTimer) {
                          return true;
                        }

                        if (isMasterAdmin &&
                            c.lastMessage != null &&
                            c.lastMessage!.trim().isNotEmpty) {
                          if (_chatCategoryFilterIndex == 0) {
                            final isUnrepliedAutomation = c.lastSenderId ==
                                    PocketMateService.masterAdminUserId &&
                                (c.lastMessageType ==
                                        'admin_community_welcome' ||
                                    ((c.lastMessage?.contains('VIP') == true ||
                                            c.lastMessage?.contains('PoketMates') ==
                                                true) &&
                                        c.lastMessage?.contains('99') == true));
                            if (isUnrepliedAutomation) return false;
                          }
                          return true;
                        }

                        final isMate =
                            c.id == PocketMateService.masterAdminUserId ||
                                _localMateIds.contains(c.id) ||
                                (c.lastMessage?.contains('You are now Mates') ??
                                    false);
                        final isActivePact =
                            _pocketTalkActivePeerIds.contains(c.id);
                        final isAttackChat =
                            (c.lastMessage?.contains('⚔️') ?? false);

                        // Exclude any pending sent requests (unless already Mates)
                        if (!isMate &&
                            (sentPendingIds.contains(c.id) ||
                                _pocketTalkPendingSentPeerIds.contains(c.id) ||
                                _poketTalkLocalSent.any((r) =>
                                    (r['user_id'] == c.id ||
                                        r['receiver_id'] == c.id)))) {
                          return false;
                        }

                        // Exclude any pending incoming requests (unless already Mates)
                        if (!isMate &&
                            (pendingSenderIds.contains(c.id) ||
                                _pocketTalkPendingPeerIds.contains(c.id))) {
                          return false;
                        }

                        return isMate || isActivePact || isAttackChat;
                      }).toList();
                    } else if (_chatCategoryFilterIndex == 11 &&
                        isMasterAdmin) {
                      activeFiltered = activeFiltered
                          .where((c) =>
                              !c.isGroup &&
                              !PocketRobotService.isRobotId(c.id) &&
                              !PocketPresidentService.isPresidentId(c.id) &&
                              !c.isTool &&
                              !c.isNotification &&
                              !c.isActiveTimer &&
                              (c.hasAdminAutomation ||
                                  c.lastMessageType ==
                                      'admin_community_welcome'))
                          .toList()
                        ..sort((a, b) {
                          final aTime = a.lastMessageTime;
                          final bTime = b.lastMessageTime;
                          if (aTime != null && bTime != null) {
                            return bTime.compareTo(aTime);
                          }
                          if (aTime != null) return -1;
                          if (bTime != null) return 1;
                          return 0;
                        });
                    } else if (_chatCategoryFilterIndex == 9) {
                      activeFiltered = activeFiltered
                          .where((c) =>
                              c.isTool ||
                              c.isActiveTimer ||
                              PocketTutorialService.isTutorialId(c.id))
                          .toList();
                    } else if (_chatCategoryFilterIndex == 1) {
                      activeFiltered = activeFiltered
                          .where((c) => PocketRobotService.isRobotId(c.id))
                          .toList();
                    } else if (_chatCategoryFilterIndex == 2) {
                      activeFiltered = activeFiltered.where((c) {
                        if (PocketRobotService.isRobotId(c.id) ||
                            c.isGroup ||
                            c.isTool ||
                            c.isNotification ||
                            c.isActiveTimer) {
                          return false;
                        }
                        return _localMateIds.contains(c.id) ||
                            _pocketTalkActivePeerIds.contains(c.id) ||
                            PocketPresidentService.isPresidentId(c.id);
                      }).toList();
                    } else if (_chatCategoryFilterIndex == 4) {
                      activeFiltered = activeFiltered
                          .where((c) => c.unreadCount > 0)
                          .toList();
                    } else if (_chatCategoryFilterIndex == 5) {
                      activeFiltered = activeFiltered.where((c) {
                        if (!c.isGroup) return false;
                        final lowerName = c.name.toLowerCase();
                        return !lowerName.contains('english hub') &&
                            !lowerName.contains('english learning') &&
                            !lowerName.contains('english practice') &&
                            !lowerName.contains('arabic hub') &&
                            !lowerName.contains('german hub') &&
                            !lowerName.contains('psc hub') &&
                            !lowerName.contains('hindi hub');
                      }).toList();
                    } else if (_chatCategoryFilterIndex == 6) {
                      // 🌟 User Audio Directive: Pocket Talk sub-tabs (Received first/main, Sent, Active 4-Day Pacts)
                      final myUid =
                          _currentUserId ?? supabase.auth.currentUser?.id ?? '';
                      activeFiltered = activeFiltered.where((c) {
                        if (c.isGroup) return false;
                        if (PocketRobotService.isRobotId(c.id) ||
                            PocketPresidentService.isPresidentId(c.id)) {
                          return false; // Robots do not participate in Pocket Talk
                        }
                        final isPT = _pocketTalkPeerIds.contains(c.id) ||
                            (c.lastMessage?.contains('PocketTalk') == true ||
                                c.lastMessage?.contains('Pocket Talk') ==
                                    true ||
                                c.lastMessage
                                        ?.contains('Spoken English Pact') ==
                                    true);
                        if (!isPT) return false;

                        final isActive =
                            _pocketTalkActivePeerIds.contains(c.id);
                        if (_pocketTalkSubTabIndex == 0) {
                          // 📥 Received (First / Priority): Incoming requests sent by others
                          return !isActive &&
                              (c.lastSenderId != myUid &&
                                  !_pocketTalkPendingSentPeerIds
                                      .contains(c.id));
                        } else if (_pocketTalkSubTabIndex == 1) {
                          // 📤 Sent: Outgoing requests initiated by current user
                          return !isActive &&
                              (c.lastSenderId == myUid ||
                                  _pocketTalkPendingSentPeerIds.contains(c.id));
                        } else {
                          // 🤝 Active / Accepted: Agreed 4-Day Spoken Pacts
                          return isActive;
                        }
                      }).toList();

                      // If in Sent tab, ensure all sent Poketalk requests from _sentRequests and _poketTalkLocalSent are present
                      if (_pocketTalkSubTabIndex == 1) {
                        final existingIds =
                            activeFiltered.map((c) => c.id).toSet();
                        for (final req in _sentRequests) {
                          final recId = req['user_id']?.toString() ??
                              req['receiver_id']?.toString() ??
                              '';
                          final ctxType = req['context_type']?.toString() ?? '';
                          final msg = req['message']?.toString() ?? '';
                          final isPtReq = ctxType == 'pocket_talk' ||
                              _pocketTalkPendingSentPeerIds.contains(recId) ||
                              _pocketTalkPendingPeerIds.contains(recId) ||
                              msg.contains('Spoken English Pact') ||
                              msg.contains('Pocket Talk') ||
                              msg.contains('Poketalk');
                          if (recId.isNotEmpty &&
                              isPtReq &&
                              !existingIds.contains(recId)) {
                            existingIds.add(recId);
                            final sentAt = req['created_at'] != null
                                ? DateTime.tryParse(
                                        req['created_at'].toString()) ??
                                    DateTime.now()
                                : DateTime.now();
                            activeFiltered.add(
                              ChatConversation(
                                id: recId,
                                name: req['receiver_name']?.toString() ??
                                    'Poketalk Partner',
                                imageUrl:
                                    req['receiver_profile_image']?.toString() ??
                                        req['receiver_avatar']?.toString(),
                                lastMessage:
                                    '⚡ Challenged to a 4-Day Spoken English Pact (Pending)',
                                lastMessageTime: sentAt,
                                unreadCount: 0,
                                otherUnreadCount: 0,
                                isGroup: false,
                                lastSenderId: myUid,
                                isOnline: false,
                              ),
                            );
                          }
                        }

                        // Also include any locally cached Poketalk pact requests
                        for (final localReq in _poketTalkLocalSent) {
                          final recId = localReq['user_id']?.toString() ??
                              localReq['receiver_id']?.toString() ??
                              '';
                          if (recId.isNotEmpty &&
                              !existingIds.contains(recId)) {
                            existingIds.add(recId);
                            final sentAt = localReq['created_at'] != null
                                ? DateTime.tryParse(
                                        localReq['created_at'].toString()) ??
                                    DateTime.now()
                                : DateTime.now();
                            activeFiltered.add(
                              ChatConversation(
                                id: recId,
                                name: localReq['receiver_name']?.toString() ??
                                    'Poketalk Partner',
                                imageUrl:
                                    localReq['receiver_avatar']?.toString(),
                                lastMessage:
                                    '⚡ Challenged to a 4-Day Spoken English Pact (Pending)',
                                lastMessageTime: sentAt,
                                unreadCount: 0,
                                otherUnreadCount: 0,
                                isGroup: false,
                                lastSenderId: myUid,
                                isOnline: false,
                              ),
                            );
                          }
                        }
                      }
                    }

                    if (activeFiltered.isNotEmpty) {
                      return SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) {
                            final conversation = activeFiltered[index];
                            return RepaintBoundary(
                              key: ValueKey(conversation.id),
                              child: ConversationTile(
                                key: ValueKey(conversation.id),
                                conversation: conversation,
                                currentUserId: _currentUserId ?? '',
                                onFavoriteToggle: () {
                                  ref
                                      .read(conversationsProvider.notifier)
                                      .refreshNow();
                                  _handleRefresh();
                                },
                                onTap: () async {
                                  if (conversation.isTool) {
                                    _navigateToTool(
                                        conversation.toolTitle ?? '');
                                    return;
                                  }

                                  if (PocketTutorialService.isTutorialId(
                                      conversation.id)) {
                                    TutorialChatPage.open(context);
                                    return;
                                  }

                                  if (conversation.isNotification) {
                                    _showNotificationDetails(
                                        context, conversation);
                                    return;
                                  }

                                  if (_currentUserId == null ||
                                      _currentUserId!.isEmpty) {
                                    final isAuth = await AuthAlertBox
                                        .checkAuthAndShowAlert(
                                      context: context,
                                      customMessage: conversation.isGroup
                                          ? "Please login to access this Group Chat"
                                          : "Please login to chat with ${conversation.name}",
                                    );
                                    if (!isAuth) return;
                                  }

                                  if (conversation.isActiveTimer) {
                                    if (conversation.teamData != null) {
                                      try {
                                        final team = Team.fromJson(
                                            conversation.teamData!);
                                        Navigator.push(
                                          context,
                                          material.MaterialPageRoute(
                                            builder: (context) =>
                                                TeamDetailPage(team: team),
                                          ),
                                        );
                                      } catch (e) {
                                        debugPrint('Team error: $e');
                                      }
                                    }
                                  } else if (conversation.isGroup) {
                                    String targetGid = conversation.id;
                                    String targetGname = conversation.name;

                                    if (EnglishHubLevelGroupService
                                        .isEnglishHub(conversation.id,
                                            groupName: conversation.name)) {
                                      if (_currentUserId != null &&
                                          _currentUserId!.isNotEmpty) {
                                        final activeHub =
                                            await EnglishHubLevelGroupService
                                                .getOrAssignEnglishHubGroup(
                                          userId: _currentUserId!,
                                          isStudentMode:
                                              PocketKidsService.isStudentWorld,
                                          isPscMode:
                                              PocketLearningTrackService.isPsc,
                                          isGermanMode:
                                              PocketLearningTrackService
                                                  .isGerman,
                                        );
                                        targetGid = activeHub.groupId;
                                        targetGname = activeHub.groupName;
                                      }
                                    }

                                    await Navigator.push(
                                      context,
                                      material.MaterialPageRoute(
                                        builder: (context) => WhatsAppGroupChat(
                                          groupId: targetGid,
                                          groupName: targetGname,
                                          groupImage: conversation.imageUrl,
                                          avatarConfig:
                                              conversation.avatarConfig,
                                        ),
                                      ),
                                    );
                                    ref
                                        .read(conversationsProvider.notifier)
                                        .refreshNow();
                                    if (mounted) setState(() {});
                                  } else {
                                    // Mark as read
                                    ref
                                        .read(conversationsProvider.notifier)
                                        .markAsRead(conversation.id, false);

                                    await Navigator.push(
                                      context,
                                      material.MaterialPageRoute(
                                        builder: (context) => WhatsAppGroupChat(
                                          groupId: 'p:${conversation.id}',
                                          groupName: conversation.name,
                                          groupImage: conversation.imageUrl,
                                          avatarConfig:
                                              conversation.avatarConfig,
                                        ),
                                      ),
                                    );
                                    ref
                                        .read(conversationsProvider.notifier)
                                        .refreshNow();
                                    if (mounted) setState(() {});
                                  }
                                },
                                onLongPress: () =>
                                    _showConversationActionSheet(conversation),
                                onSnapCameraTap: () async {
                                  if (_currentUserId == null ||
                                      _currentUserId!.isEmpty) {
                                    final isAuth = await AuthAlertBox
                                        .checkAuthAndShowAlert(
                                      context: context,
                                      customMessage:
                                          "Please login to send snaps",
                                    );
                                    if (!isAuth) return;
                                  }
                                  PocketSnapService.launchSnapWorkflow(
                                    context,
                                    userId: _currentUserId ?? '',
                                    profileId: _currentUserId ?? '',
                                    preselectedRecipientId: conversation.id,
                                    onUploaded: _handleRefresh,
                                  );
                                },
                                onSnapViewTap: () {
                                  SnapViewDialog.show(
                                    context: context,
                                    mediaUrl: conversation.snapMediaUrl ??
                                        conversation.imageUrl ??
                                        '',
                                    caption: conversation.snapCaption,
                                    senderName: conversation.name,
                                    isMe: false,
                                    onBurned: () {
                                      ref
                                          .read(conversationsProvider.notifier)
                                          .markAsRead(conversation.id, false);
                                      if (PocketRobotService.isRobotId(
                                          conversation.id)) {
                                        PocketRobotService.markRobotSnapAsRead(
                                            _currentUserId ?? '',
                                            conversation.id);
                                      }
                                      _handleRefresh();
                                    },
                                  );
                                },
                                onStatusTap: () {
                                  if (conversation.hasStatus &&
                                      conversation.statusData != null) {
                                    VibesSeenService.markSeen(
                                      currentUserId: _currentUserId ?? '',
                                      userId: conversation.id,
                                      profileId: conversation.id,
                                      groupId: conversation.isGroup
                                          ? conversation.id
                                          : null,
                                      statusIds: conversation.statusData!
                                          .map((s) => s['id']?.toString() ?? '')
                                          .where((id) => id.isNotEmpty)
                                          .toList(),
                                    );
                                    Navigator.push(
                                      context,
                                      material.MaterialPageRoute(
                                        builder: (context) =>
                                            StatusViewerWrapper(
                                          allStatusGroups: [
                                            {
                                              'profile': {
                                                'id': conversation.id,
                                                'user_id': conversation.id,
                                                'name': conversation.name,
                                                'profile_image_url':
                                                    conversation.imageUrl,
                                              },
                                              'statuses':
                                                  conversation.statusData,
                                              'is_own': false,
                                            }
                                          ],
                                          initialGroupIndex: 0,
                                          currentUserId: _currentUserId ?? '',
                                          currentProfileId: profileId ?? '',
                                          isFromGroup: true,
                                          onGroupWatched: (gId) {
                                            VibesSeenService.markSeen(
                                              currentUserId:
                                                  _currentUserId ?? '',
                                              userId: conversation.id,
                                              profileId: gId,
                                              groupId: conversation.isGroup
                                                  ? conversation.id
                                                  : null,
                                            );
                                          },
                                        ),
                                      ),
                                    ).then((_) {
                                      VibesSeenService.markSeen(
                                        currentUserId: _currentUserId ?? '',
                                        userId: conversation.id,
                                        profileId: conversation.id,
                                        groupId: conversation.isGroup
                                            ? conversation.id
                                            : null,
                                      );
                                      ref
                                          .read(conversationsProvider.notifier)
                                          .refreshNow();
                                      if (mounted) setState(() {});
                                    });
                                  }
                                },
                              ),
                            );
                          },
                          childCount: activeFiltered.length,
                          addAutomaticKeepAlives: true,
                          addRepaintBoundaries: true,
                        ),
                      );
                    }

                    return SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 80),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              material.Icons.chat_bubble_rounded,
                              size: 64,
                              color:
                                  material.Colors.white.withValues(alpha: 0.1),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              _chatCategoryFilterIndex == 1
                                  ? 'No Pocket Robots yet'
                                  : (_chatCategoryFilterIndex == 9
                                      ? 'No tools or pinned items yet'
                                      : (_chatCategoryFilterIndex == 2 ||
                                              _chatCategoryFilterIndex == 0
                                          ? 'No human mates yet. Connect from Anonymous Chat or Requests!'
                                          : (_chatCategoryFilterIndex == 4
                                          ? 'No unread messages'
                                          : (_chatCategoryFilterIndex == 5
                                              ? 'No groups joined yet'
                                              : (_chatCategoryFilterIndex == 6
                                                  ? (_pocketTalkSubTabIndex == 0
                                                      ? 'No incoming Pocket Talk requests right now 📥'
                                                      : (_pocketTalkSubTabIndex ==
                                                              1
                                                          ? 'No pending requests sent. Tap Pocket Talk on cards above! 📤'
                                                          : 'No active 4-day agreements yet 🤝'))
                                                  : 'No conversations yet'))))),
                              style: GoogleFonts.outfit(
                                fontSize: 16,
                                color: material.Colors.white
                                    .withValues(alpha: 0.3),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ],

            // 📢 Native Ad at the very bottom of the chat list (User Audio Directive)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.only(top: 14, bottom: 40),
                child: PocketTrueNativeAdWidget(
                  placement: PocketAdPlacement.home,
                ),
              ),
            ),
          ],
        );
      },
      loading: () => const ChatListShimmer(),
      error: (error, stack) => SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Center(
            child: Text(
              'Chat error: $error',
              style: const material.TextStyle(color: material.Colors.red),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _startQuickLiveFight() async {
    HapticFeedback.heavyImpact();
    final myId = _currentUserId ?? supabase.auth.currentUser?.id ?? '';
    String oppId = '';
    String oppName = 'Challenger';
    String oppAvatar = '🥊';
    int oppDay = 1;

    try {
      final humans = await PocketRankingService.fetchHumansOnlyLeaderboard(
        limit: 40,
      );
      final others = humans.where((u) => u.userId != myId).toList();
      if (others.isNotEmpty && math.Random().nextBool()) {
        final pick = others[math.Random().nextInt(others.length)];
        oppId = pick.userId;
        oppName = pick.name;
        oppAvatar = pick.profileImageUrl ?? '🥊';
        oppDay = pick.level;
      }
    } catch (_) {}

    if (oppId.isEmpty) {
      final robots = PocketRobotService.getAllRobots();
      if (robots.isNotEmpty) {
        final r = robots[math.Random().nextInt(robots.length)];
        oppId = r.id;
        // Present naturally without exposing robot status
        oppName = r.name.replaceAll('Bot', '').replaceAll('Robot', '').trim();
        if (oppName.isEmpty) oppName = 'Alex';
        oppAvatar = r.avatarUrl;
        oppDay = PocketRobotService.getDynamicLevel(r);
      }
    }

    if (!mounted || oppId.isEmpty) return;
    final pickedMode = await PocketLearningTrackService.showAttackModeDialog(
      context,
      title: 'CHOOSE FIGHT MODE',
      subtitle: 'Battle $oppName · Level $oppDay',
    );
    if (!mounted || pickedMode == null) return;
    if (pickedMode == 'arabic') {
      await Arabic90DayCurriculumData.ensureLoaded();
      if (!mounted) return;
    }
    PocketCitadelFightModal.show(
      context,
      opponentId: oppId,
      opponentName: oppName,
      opponentAvatar: oppAvatar,
      opponentDay: oppDay,
      attackMode: pickedMode,
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    final rawBottomPadding = material.MediaQuery.of(context).padding.bottom;
    // Android navigation bar protection: If device has 0 or negligible inset (e.g. 3-button nav bar),
    // provide a minimum 8px bottom clearance and comfortable 64px base height so icons never feel cramped.
    final effectiveBottomPadding =
        rawBottomPadding > 0 ? rawBottomPadding : 8.0;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final navBgColor =
        isDark ? const Color(0xFF0B0D13) : const Color(0xFFFFFFFF);
    final borderColor = isDark
        ? material.Colors.white.withValues(alpha: 0.08)
        : material.Colors.black.withValues(alpha: 0.08);
    final shadowColor = isDark
        ? material.Colors.black.withValues(alpha: 0.4)
        : material.Colors.grey.withValues(alpha: 0.1);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const PocketAudioLearningMiniPlayer(),
        const PocketFloatingAudioBar(),
        _buildDailyPracticeTimerStrip(context),
        Container(
          height: 64 + effectiveBottomPadding,
          padding: EdgeInsets.only(bottom: effectiveBottomPadding),
          decoration: BoxDecoration(
            color: navBgColor,
            border: Border(
              top: BorderSide(
                color: borderColor,
                width: 1.0,
              ),
            ),
            boxShadow: [
              BoxShadow(
                color: shadowColor,
                blurRadius: 16,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          child: material.Material(
            color: Colors.transparent,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // 1. Homes (Reels vertical scroll feed)
                _buildNavItem(
                  icon: material.Icons.cottage_rounded,
                  isSelected: _currentIndex == 0,
                  onTap: () {
                    PocketGameAudioService.instance.stop();
                    setState(() => _currentIndex = 0);
                    PocketAdMobService.instance.showAppOpenAd(
                      placement: PocketAdPlacement.appOpenLaunch,
                    );
                  },
                ),

                // 2. Community Hub (English / Arabic / German / PSC Hub)
                _buildNavItem(
                  icon: material.Icons.group_rounded,
                  isSelected: _currentIndex == 1,
                  onTap: () async {
                    PocketGameAudioService.instance.stop();
                    if (_currentUserId == null || _currentUserId!.isEmpty) {
                      final isAuth = await AuthAlertBox.checkAuthAndShowAlert(
                        context: context,
                        customMessage:
                            "Please login to join Group Chats and English Hub",
                      );
                      if (isAuth && mounted) {
                        setState(() => _currentIndex = 1);
                      }
                    } else {
                      setState(() => _currentIndex = 1);
                    }
                  },
                ),

                // 3. Target (Center tab, Default on app launch!)
                _buildNavItem(
                  icon: material.Icons.track_changes_rounded,
                  isSelected: _currentIndex == 2,
                  onTap: () async {
                    if (_currentUserId == null || _currentUserId!.isEmpty) {
                      final isAuth = await AuthAlertBox.checkAuthAndShowAlert(
                        context: context,
                        customMessage:
                            "Please login to access your Daily Missions and Progress",
                      );
                      if (isAuth && mounted) {
                        setState(() => _currentIndex = 2);
                      }
                    } else {
                      setState(() => _currentIndex = 2);
                      PocketAdMobService.instance.showAppOpenAd(
                        placement: PocketAdPlacement.appOpenLaunch,
                      );
                    }
                  },
                ),

                // 4. Chat (Mates & Conversations Home)
                _buildNavItem(
                  icon: material.Icons.chat_bubble_rounded,
                  isSelected: _currentIndex == 3,
                  onTap: () {
                    PocketGameAudioService.instance.stop();
                    setState(() => _currentIndex = 3);
                  },
                ),

                // 5. Profile
                _buildProfileNavItem(),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// ⏱️ Persistent In-App Daily Practice Timer Strip
  /// Allows learners to see their 60-min practice progress while using chats, calls, or games.
  Widget _buildDailyPracticeTimerStrip(BuildContext context) {
    return ListenableBuilder(
      listenable: PocketMissionTimerService.instance,
      builder: (context, _) {
        final timer = PocketMissionTimerService.instance;
        if (timer.elapsedSeconds == 0 && !timer.isRunning) {
          return const SizedBox.shrink();
        }

        final isRunning = timer.isRunning;
        final isTargetMet = timer.hasReachedTarget;

        return GestureDetector(
          onTap: () {
            HapticFeedback.selectionClick();
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isTargetMet
                    ? const [Color(0xFF064E3B), Color(0xFF0F172A)]
                    : (isRunning
                        ? const [Color(0xFF1E1B4B), Color(0xFF0F172A)]
                        : const [Color(0xFF1E293B), Color(0xFF0F172A)]),
              ),
              border: Border(
                top: BorderSide(
                  color: isTargetMet
                      ? const Color(0xFF10B981)
                      : (isRunning ? const Color(0xFFFFD700) : Colors.white24),
                  width: 1.0,
                ),
                bottom: BorderSide(
                  color: isTargetMet
                      ? const Color(0xFF10B981).withValues(alpha: 0.3)
                      : (isRunning
                          ? const Color(0xFFFFD700).withValues(alpha: 0.3)
                          : Colors.white12),
                  width: 0.5,
                ),
              ),
            ),
            child: Row(
              children: [
                Text(
                  isTargetMet ? '🏆' : (isRunning ? '🔥' : '⏸️'),
                  style: const TextStyle(fontSize: 14),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Row(
                    children: [
                      Text(
                        'Day ${timer.day}: ',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFFFFFC00),
                          fontSize: 11.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        timer.formatTime(),
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 13,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        ' / ${timer.formatTime(timer.targetSeconds)}',
                        style: GoogleFonts.inter(
                          color: Colors.white54,
                          fontSize: 10.5,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 5, vertical: 1.5),
                        decoration: BoxDecoration(
                          color: isRunning
                              ? Colors.green.withValues(alpha: 0.25)
                              : (isTargetMet
                                  ? const Color(0xFF10B981)
                                      .withValues(alpha: 0.25)
                                  : Colors.white10),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          isRunning
                              ? 'RECORDING'
                              : (isTargetMet ? 'GOAL MET' : 'PAUSED'),
                          style: TextStyle(
                            color: isRunning
                                ? Colors.greenAccent
                                : (isTargetMet
                                    ? const Color(0xFF10B981)
                                    : Colors.white60),
                            fontSize: 8.5,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  padding: EdgeInsets.zero,
                  constraints:
                      const BoxConstraints(minWidth: 28, minHeight: 28),
                  icon: Icon(
                    isRunning
                        ? Icons.pause_circle_filled_rounded
                        : (isTargetMet
                            ? Icons.check_circle_rounded
                            : Icons.play_circle_fill_rounded),
                    color: isTargetMet
                        ? const Color(0xFF10B981)
                        : const Color(0xFFFFFC00),
                    size: 20,
                  ),
                  onPressed: () {
                    HapticFeedback.lightImpact();
                    if (!isTargetMet) {
                      timer.toggleTimer();
                    }
                  },
                ),
                const SizedBox(width: 4),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFC00),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    'MISSION ➔',
                    style: GoogleFonts.outfit(
                      color: Colors.black,
                      fontSize: 9,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  int _getEffectiveNavDay() {
    // 📚 Course stage/level is strictly determined by actual course progress (learning_day), NEVER score!
    final profileDay = (_preloadedProfile?['learning_day'] as num?)?.toInt() ??
        (_preloadedProfile?['learning_stage'] as num?)?.toInt();
    if (profileDay != null && profileDay > 0) return profileDay.clamp(1, 90);
    if (_userPocketStage > 0) return _userPocketStage.clamp(1, 90);
    return 1;
  }

  VectorAvatarConfig _getNavAvatarConfig() {
    final day = _getEffectiveNavDay();
    final talismanId = _preloadedProfile?['equipped_talisman']?.toString() ??
        _preloadedProfile?['talisman_id']?.toString();
    return VectorAvatarConfig.getEvolutionAvatarForStage(day,
        talismanId: talismanId);
  }

  Widget _buildProfileNavItem() {
    final day = _getEffectiveNavDay();
    final isSelected = _currentIndex == 4;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () async {
        HapticFeedback.selectionClick();
        PocketGameAudioService.instance.stop();
        final isAuthenticated = await AuthAlertBox.checkAuthAndShowAlert(
          context: context,
          customMessage: "Please login to view your profile",
        );
        if (isAuthenticated && mounted) {
          Navigator.push(
            context,
            PageRouteBuilder(
              pageBuilder: (context, animation, secondaryAnimation) =>
                  ProfileSwitchPage(
                width: double.infinity,
                height: double.infinity,
                preloadedProfile: _preloadedProfile,
                followersCount: _followersCount,
                followingCount: _followingCount,
                userThreads: _userThreads,
              ),
              transitionsBuilder:
                  (context, animation, secondaryAnimation, child) {
                const begin = Offset(1.0, 0.0);
                const end = Offset.zero;
                const curve = Curves.easeInOut;
                final tween = Tween(begin: begin, end: end)
                    .chain(CurveTween(curve: curve));
                return SlideTransition(
                  position: animation.drive(tween),
                  child: child,
                );
              },
            ),
          ).then((_) {
            if (mounted) {
              _loadAllUserData();
            }
          });
        }
      },
      onLongPress: () async {
        final isAuthenticated = await AuthAlertBox.checkAuthAndShowAlert(
          context: context,
          customMessage: "Please login to view your profile",
        );
        if (isAuthenticated && mounted) {
          final loggedInUser = supabase.auth.currentUser;
          if (loggedInUser != null) {
            Navigator.push(
              context,
              material.MaterialPageRoute(
                builder: (context) =>
                    VerfiedSwitchPage(userId: loggedInUser.id),
              ),
            );
          }
        }
      },
      child: material.SizedBox(
        height: 58,
        width: 62,
        child: IgnorePointer(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              AnimatedScale(
                scale: isSelected ? 1.08 : 1.0,
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOutCubic,
                child: Stack(
                  clipBehavior: Clip.none,
                  alignment: Alignment.center,
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFFFFFC00)
                              : Colors.white24,
                          width: isSelected ? 2.0 : 1.2,
                        ),
                      ),
                      padding: const EdgeInsets.all(1.5),
                      child: Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF0F172A),
                        ),
                        child: ClipOval(
                          child: VectorAvatarWidget(
                            config: _getNavAvatarConfig(),
                            size: 32.0,
                            useFlame: true,
                            showAura: true,
                            isInteractive: false,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: -3,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 4, vertical: 1),
                        decoration: BoxDecoration(
                          color: const Color(0xFF0F172A),
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFFFFFC00)
                                : const Color(0xFFFFD700),
                            width: 0.8,
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Colors.black45,
                              blurRadius: 3,
                            ),
                          ],
                        ),
                        child: Text(
                          'D$day',
                          style: TextStyle(
                            color: isSelected
                                ? const Color(0xFFFFFC00)
                                : Colors.white70,
                            fontSize: 7.5,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.2,
                          ),
                        ),
                      ),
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

  Widget _buildNavItem({
    required IconData icon,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    const themeYellow = Color(0xFFFFFC00);
    final unselectedColor = isDark
        ? material.Colors.white.withValues(alpha: 0.40)
        : material.Colors.black.withValues(alpha: 0.40);

    return material.InkWell(
      onTap: () {
        HapticFeedback.selectionClick();
        onTap();
      },
      borderRadius: BorderRadius.circular(16),
      child: SizedBox(
        height: 62,
        width: 62,
        child: Center(
          child: AnimatedScale(
            scale: isSelected ? 1.08 : 1.0,
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeOutCubic,
            child: Icon(
              icon,
              color: isSelected ? themeYellow : unselectedColor,
              size: 25,
            ),
          ),
        ),
      ),
    );
  }

  void _showAddBottomSheet(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    material.showModalBottomSheet(
      context: context,
      backgroundColor:
          isDark ? const Color(0xFF121218) : const Color(0xFFF4F4F9),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Add New Content',
                style: GoogleFonts.outfit(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color:
                      isDark ? material.Colors.white : material.Colors.black87,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: material.InkWell(
                        onTap: () async {
                          Navigator.pop(context);
                          final isAuthenticated =
                              await AuthAlertBox.checkAuthAndShowAlert(
                            context: context,
                            customMessage: "Please login to add a Doubt",
                          );
                          if (isAuthenticated && mounted) {
                            final posted = await Navigator.push(
                                context,
                                material.MaterialPageRoute(
                                    builder: (_) => CreateThreadPage(
                                        userId: _currentUserId ?? '')));
                            if (posted != null && mounted) {
                              _onTabTapped(2);
                              _handleRefresh();
                            }
                          }
                        },
                        child: Container(
                            height: 100,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  FlutterFlowTheme.of(context)
                                      .primary
                                      .withValues(alpha: 0.8),
                                  FlutterFlowTheme.of(context)
                                      .secondary
                                      .withValues(alpha: 0.8),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(14.0),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(material.Icons.lightbulb_rounded,
                                    color: Colors.white, size: 30),
                                const SizedBox(height: 8),
                                Text('Add\nDoubt',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.poppins(
                                        color: Colors.white, fontSize: 12)),
                              ],
                            )),
                      ),
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: material.InkWell(
                        onTap: () async {
                          Navigator.pop(context);
                          final isAuthenticated =
                              await AuthAlertBox.checkAuthAndShowAlert(
                            context: context,
                            customMessage:
                                "Please login to create a PocketGang",
                          );
                          if (isAuthenticated && mounted) {
                            showDialog(
                              context: context,
                              builder: (context) => CreateGroupDialog(
                                onGroupCreated: () => _handleRefresh(),
                              ),
                            );
                          }
                        },
                        child: Container(
                            height: 100,
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [
                                  Color(0xFFFF8906),
                                  Color(0xFFFF2A6D),
                                ],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              ),
                              borderRadius: BorderRadius.circular(14.0),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(material.Icons.groups_rounded,
                                    color: Colors.white, size: 30),
                                const SizedBox(height: 8),
                                Text('Create\nPocketGang',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.poppins(
                                        color: Colors.white,
                                        fontSize: 12,
                                        fontWeight: FontWeight.w600)),
                              ],
                            )),
                      ),
                    ),
                  ),
                ],
              ),
              if (_isVerified) ...[
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: material.InkWell(
                          onTap: () async {
                            Navigator.pop(context);
                            final isAuthenticated =
                                await AuthAlertBox.checkAuthAndShowAlert(
                              context: context,
                              customMessage: "Please login to add Event",
                            );
                            if (isAuthenticated && mounted) {
                              Navigator.push(
                                  context,
                                  material.MaterialPageRoute(
                                      builder: (_) => const EventCreatePage()));
                            }
                          },
                          child: Container(
                              height: 100,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    FlutterFlowTheme.of(context)
                                        .primary
                                        .withValues(alpha: 0.8),
                                    FlutterFlowTheme.of(context)
                                        .secondary
                                        .withValues(alpha: 0.8),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                                borderRadius: BorderRadius.circular(14.0),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(
                                      material.Icons.calendar_month_rounded,
                                      color: Colors.white,
                                      size: 30),
                                  const SizedBox(height: 8),
                                  Text('Add\nEvent',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.poppins(
                                          color: Colors.white, fontSize: 12)),
                                ],
                              )),
                        ),
                      ),
                    ),
                    const Expanded(child: SizedBox.shrink()),
                  ],
                ),
              ],
              const SizedBox(height: 20),
              material.SizedBox(
                width: double.infinity,
                child: material.OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  style: material.OutlinedButton.styleFrom(
                    side: BorderSide(
                        color: isDark
                            ? material.Colors.white.withValues(alpha: 0.2)
                            : material.Colors.black.withValues(alpha: 0.2)),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Text('Cancel',
                      style: TextStyle(
                          color: isDark
                              ? material.Colors.white70
                              : material.Colors.black87)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showMatchmakingModal(BuildContext context, String currentProfileId) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    material.showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? const Color(0xFF0B0D13) : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFC00).withValues(alpha: 0.18),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(material.Icons.flash_on_rounded,
                        color: Color(0xFFFFFC00), size: 24),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Instant Mate Match',
                        style: GoogleFonts.outfit(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white : Colors.black87,
                        ),
                      ),
                      Text(
                        'Connect with real practice partners online',
                        style: GoogleFonts.inter(
                          fontSize: 12,
                          color: isDark ? Colors.white60 : Colors.black54,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              if (PocketAudioCallFeatureService.canShowAudioCall()) ...[
                _buildQuickMatchTile(
                  icon: material.Icons.phone_in_talk_rounded,
                  title: '1-on-1 Voice Call Match',
                  subtitle: 'Instant spoken English audio call with live peers',
                  color: const Color(0xFFFFFC00),
                  onTap: () {
                    Navigator.pop(ctx);
                    _handleStrangerMatch(
                        context, ref, 'Voice', currentProfileId);
                  },
                ),
                const SizedBox(height: 10),
              ],
              _buildQuickMatchTile(
                icon: material.Icons.smart_toy_rounded,
                title: 'Pocket Robot AI Partner',
                subtitle: 'Practice English 24/7 without waiting',
                color: const Color(0xFFFFFC00),
                textColor: isDark ? Colors.white : Colors.black,
                onTap: () {
                  Navigator.pop(ctx);
                  Navigator.push(
                    context,
                    material.MaterialPageRoute(
                      builder: (context) => const WhatsAppGroupChat(
                        groupName: 'Pocket Robot AI',
                        groupId: 'pocket_robot_ai',
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildQuickMatchTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    Color? textColor,
    required VoidCallback onTap,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return material.InkWell(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF161B26) : const Color(0xFFF1F5F9),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: color.withValues(alpha: 0.3),
            width: 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: GoogleFonts.outfit(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color:
                          textColor ?? (isDark ? Colors.white : Colors.black87),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      fontSize: 11.5,
                      color: isDark ? Colors.white60 : Colors.black54,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              material.Icons.chevron_right_rounded,
              color: isDark ? Colors.white38 : Colors.black38,
            ),
          ],
        ),
      ),
    );
  }

  void _handleStrangerMatch(
    BuildContext context,
    WidgetRef ref,
    String mode,
    String currentProfileId,
  ) async {
    if (_currentUserId == null || _currentUserId!.isEmpty) {
      await AuthAlertBox.checkAuthAndShowAlert(
        context: context,
        customMessage: "Please login to connect and match with mates",
      );
      return;
    }

    // Matching is done by the server queue (match_random_voice_user), so no
    // client-side active-user pre-check is needed.
    // 4. Initiate Call Directly
    if (mode == 'Text') {
      if (mounted) {
        Navigator.push(
          context,
          material.MaterialPageRoute(
            builder: (context) => const AnonymousEnglishChatPage(),
          ),
        );
      }
      return;
    }

    // Voice (and legacy Video) matching goes through the single gated entry point.
    if (mounted) {
      await NativeWebRTCCallScreen.launch(context);
    }
  }

  Widget _buildDailyEnglishChallengeBanner() {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF161C2C), Color(0xFF0F1420)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFFFFC00).withValues(alpha: 0.3),
          width: 1.1,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFFFC00).withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFFFFC00).withValues(alpha: 0.15),
              shape: BoxShape.circle,
              border: Border.all(
                color: const Color(0xFFFFFC00).withValues(alpha: 0.5),
              ),
            ),
            child: const Text('🇬🇧', style: TextStyle(fontSize: 18)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Text(
                      'DAILY ENGLISH WORD',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFFFFFC00),
                        fontSize: 10.5,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.8,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 5, vertical: 1.5),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFD700).withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        '+10 🪙',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFFFFD700),
                          fontSize: 9.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 3),
                Text(
                  '"Resilient" — Recover quickly from difficulties',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                Text(
                  'Use in any chat today to earn Pocket Score',
                  style: GoogleFonts.inter(
                    color: Colors.white54,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          material.InkWell(
            borderRadius: BorderRadius.circular(10),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                      '💡 Tip: Type "I am feeling resilient today!" to a friend in chat for +10 score.'),
                  behavior: SnackBarBehavior.floating,
                  backgroundColor: Color(0xFF1E2435),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFC00),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'Try Word',
                style: GoogleFonts.outfit(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 11.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationsTile(int count) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor = isDark
        ? Colors.white.withValues(alpha: 0.07)
        : Colors.black.withValues(alpha: 0.05);
    final primaryTextColor = isDark ? Colors.white : Colors.black87;
    final secondaryTextColor = isDark
        ? Colors.white.withValues(alpha: 0.4)
        : Colors.black.withValues(alpha: 0.45);

    return material.Material(
      color: Colors.transparent,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 3.5),
        decoration: BoxDecoration(
          color: isDark
              ? const Color(0xFF131B26).withValues(alpha: 0.75)
              : Colors.white.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: borderColor,
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: isDark ? 0.15 : 0.03),
              blurRadius: 6,
              offset: const Offset(0, 1.5),
            ),
          ],
        ),
        child: material.InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () => Navigator.push(
            context,
            material.MaterialPageRoute(
              builder: (context) => const NotificationsListPage(),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            child: Row(
              children: [
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFC00).withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFFFFC00).withValues(alpha: 0.4),
                          width: 1.2,
                        ),
                      ),
                      child: const Center(
                        child: Icon(
                          material.Icons.notifications_rounded,
                          color: Color(0xFFFFFC00),
                          size: 20,
                        ),
                      ),
                    ),
                    if (count > 0)
                      Positioned(
                        right: -2,
                        top: -2,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 5, vertical: 1.5),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF2A55),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: isDark
                                  ? const Color(0xFF131B26)
                                  : const Color(0xFFFFFFFF),
                              width: 1.5,
                            ),
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 16,
                            minHeight: 16,
                          ),
                          child: Text(
                            count > 99 ? '99+' : count.toString(),
                            style: const TextStyle(
                              color: material.Colors.white,
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                  ],
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: material.CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Notifications',
                        style: GoogleFonts.outfit(
                          color: primaryTextColor,
                          fontSize: 14.5,
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.1,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        count > 0
                            ? '$count new update${count > 1 ? 's' : ''}'
                            : 'No new notifications',
                        style: GoogleFonts.outfit(
                          color: count > 0
                              ? const Color(0xFFFFFC00).withValues(alpha: 0.85)
                              : secondaryTextColor,
                          fontSize: 12.5,
                          fontWeight:
                              count > 0 ? FontWeight.w500 : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  color: secondaryTextColor.withValues(alpha: 0.4),
                  size: 16,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSearchTabItem(String label, int index) {
    final isSelected = _searchTabIndex == index;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return material.InkWell(
      onTap: () => safeSetState(() => _searchTabIndex = index),
      borderRadius: BorderRadius.circular(25),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected
              ? (isDark ? const Color(0xFFFFFC00) : const Color(0xFFFFFC00))
              : material.Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(25),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: (isDark
                            ? const Color(0xFFFFFC00)
                            : const Color(0xFFFFFC00))
                        .withValues(alpha: 0.3),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  )
                ]
              : null,
        ),
        child: Text(
          label,
          style: GoogleFonts.outfit(
            color: isSelected ? material.Colors.black : material.Colors.white,
            fontSize: 14,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildProductResultTile(Map<String, dynamic> product) {
    final profile = product['profile'] as Map<String, dynamic>?;
    final bool isService = product['type'] == 'service';
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return material.Material(
      color: material.Colors.transparent,
      child: material.InkWell(
        onTap: () {
          Navigator.push(
            context,
            material.MaterialPageRoute(
              builder: (context) => MainProfileWidget(
                userId: product['user_id'] ?? '',
              ),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
          decoration: BoxDecoration(
            color: isDark
                ? material.Colors.white.withValues(alpha: 0.02)
                : material.Colors.black.withValues(alpha: 0.02),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark
                  ? material.Colors.white.withValues(alpha: 0.05)
                  : material.Colors.black.withValues(alpha: 0.05),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              Hero(
                tag: 'search_result_${product['id']}',
                child: Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    image: DecorationImage(
                      image: (product['image_url'] != null &&
                              product['image_url']
                                  .toString()
                                  .startsWith('http'))
                          ? CachedNetworkImageProvider(
                              product['image_url'].toString())
                          : const material.AssetImage(
                                  'assets/images/pocket_mates_logo.png')
                              as material.ImageProvider,
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: material.Colors.black.withValues(alpha: 0.2),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 2),
                      decoration: BoxDecoration(
                        color: (isService
                                ? material.Colors.blue
                                : material.Colors.purple)
                            .withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        isService ? 'SERVICE' : 'GALLERY',
                        style: GoogleFonts.outfit(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: isService
                              ? material.Colors.blue.shade300
                              : material.Colors.purple.shade300,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      product['title'] ?? 'Product',
                      style: GoogleFonts.outfit(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: material.Colors.white,
                        letterSpacing: 0.2,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'by ${profile?['name'] ?? 'Unknown'}',
                      style: GoogleFonts.inter(
                        fontSize: 12,
                        color: material.Colors.white.withValues(alpha: 0.4),
                      ),
                    ),
                  ],
                ),
              ),
              if (product['price'] != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      '₹${product['price']}',
                      style: GoogleFonts.outfit(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isDark
                            ? const Color(0xFFFFFC00)
                            : const Color(0xFFFFFC00),
                      ),
                    ),
                    Text(
                      'Best Price',
                      style: GoogleFonts.outfit(
                        fontSize: 10,
                        color: material.Colors.white.withValues(alpha: 0.3),
                      ),
                    ),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchFilterChip({
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
    IconData? icon,
  }) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return material.InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFFFFFC00)
              : (isDark
                  ? material.Colors.white.withValues(alpha: 0.05)
                  : material.Colors.black.withValues(alpha: 0.04)),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFFFFC00)
                : (isDark
                    ? material.Colors.white.withValues(alpha: 0.08)
                    : material.Colors.black.withValues(alpha: 0.06)),
            width: 1,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 13,
                color: isSelected
                    ? material.Colors.black
                    : material.Colors.white70,
              ),
              const SizedBox(width: 4),
            ],
            Text(
              label,
              style: GoogleFonts.outfit(
                color: isSelected
                    ? material.Colors.black
                    : material.Colors.white.withValues(alpha: 0.7),
                fontSize: 11.5,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCongestedProductCard(Map<String, dynamic> product) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bool isService = product['type'] == 'service';
    final imageUrl = product['image_url'];
    final title = product['title'] ?? 'Product';
    final price = product['price'];

    return material.Material(
      color: material.Colors.transparent,
      child: material.InkWell(
        onTap: () {
          Navigator.push(
            context,
            material.MaterialPageRoute(
              builder: (context) => MainProfileWidget(
                userId: product['user_id'] ?? '',
              ),
            ),
          );
        },
        borderRadius: BorderRadius.circular(14),
        child: Container(
          decoration: BoxDecoration(
            color: isDark ? const Color(0xFF131B26) : material.Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isDark
                  ? material.Colors.white.withValues(alpha: 0.08)
                  : material.Colors.black.withValues(alpha: 0.06),
              width: 1,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius:
                      const BorderRadius.vertical(top: Radius.circular(13)),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      imageUrl != null
                          ? CachedNetworkImage(
                              imageUrl: imageUrl,
                              fit: BoxFit.cover,
                              placeholder: (context, url) => Container(
                                color:
                                    material.Colors.grey.withValues(alpha: 0.1),
                              ),
                              errorWidget: (context, url, error) => Container(
                                color:
                                    material.Colors.grey.withValues(alpha: 0.1),
                                child: const Icon(
                                    material.Icons.image_not_supported_rounded,
                                    size: 20,
                                    color: material.Colors.grey),
                              ),
                            )
                          : Container(
                              color:
                                  material.Colors.grey.withValues(alpha: 0.1),
                              child: const Icon(
                                  material.Icons.inventory_2_rounded,
                                  size: 24,
                                  color: material.Colors.grey),
                            ),
                      Positioned(
                        top: 4,
                        right: 4,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 5, vertical: 2),
                          decoration: BoxDecoration(
                            color: (isService
                                    ? material.Colors.blue
                                    : material.Colors.purple)
                                .withValues(alpha: 0.85),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            isService ? 'SRV' : 'ITEM',
                            style: GoogleFonts.outfit(
                              fontSize: 8,
                              fontWeight: FontWeight.bold,
                              color: material.Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(6.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.outfit(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        color: isDark
                            ? material.Colors.white
                            : material.Colors.black87,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (price != null)
                      Text(
                        '₹$price',
                        style: GoogleFonts.outfit(
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFFFFFC00),
                        ),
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

  void _showNotificationDetails(
      BuildContext context, ChatConversation notification) {
    showDialog(
      context: context,
      builder: (context) => material.AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        title: Row(
          children: [
            const Icon(material.Icons.notifications_active,
                color: Color(0xFFFFFC00), size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                'Notification',
                style: GoogleFonts.outfit(
                  color: material.Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: material.MainAxisSize.min,
          crossAxisAlignment: material.CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 8),
            Text(
              notification.lastMessage ?? 'No details',
              style: GoogleFonts.inter(
                color: material.Colors.white.withValues(alpha: 0.9),
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
        actions: [
          if (notification.notificationType == 'project_invite' &&
              notification.sourceId != null) ...[
            material.TextButton(
              onPressed: () async {
                Navigator.pop(context);
                await TeamsService().declineInvite(notification.sourceId!);
                await ref
                    .read(conversationsProvider.notifier)
                    .dismissNotification(notification.id);
              },
              child: const Text('Decline',
                  style: material.TextStyle(color: material.Colors.red)),
            ),
            material.ElevatedButton(
              onPressed: () async {
                Navigator.pop(context);
                await TeamsService().acceptInvite(notification.sourceId!);
                await ref
                    .read(conversationsProvider.notifier)
                    .dismissNotification(notification.id);
                if (mounted) {
                  material.ScaffoldMessenger.of(context).showSnackBar(
                    const material.SnackBar(
                        content: Text('Invitation accepted!')),
                  );
                }
              },
              style: material.ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFFC00),
                foregroundColor: material.Colors.black,
              ),
              child: const Text('Accept',
                  style: material.TextStyle(fontWeight: FontWeight.bold)),
            ),
          ] else ...[
            material.ElevatedButton(
              onPressed: () async {
                Navigator.pop(context);
                await ref
                    .read(conversationsProvider.notifier)
                    .dismissNotification(notification.id);
              },
              style: material.ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFFC00),
                foregroundColor: material.Colors.black,
              ),
              child: const Text('Dismiss',
                  style: material.TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ],
      ),
    );
  }
}

class _HomeMainHeaderDelegate extends SliverPersistentHeaderDelegate {
  final double topPadding;
  final String currentUserId;
  final String currentProfileId;
  final AsyncValue<ActiveUsersData> activeUsersRef;
  final VoidCallback onTapVideo;
  final VoidCallback onTapFriends;
  final VoidCallback onTapCall;
  final VoidCallback onTapText;
  final VoidCallback onTapSettings;
  final VoidCallback onTapAdd;
  final int statusRefreshKey;
  final VoidCallback onRefresh;

  // Tab Bar fields
  final int selectedIndex;
  final ValueChanged<int> onTabTap;

  // Search fields
  final TextEditingController searchController;
  final String searchQuery;
  final bool isSearching;
  final ValueNotifier<String> vibesFilterNotifier;
  final int pendingRequestsCount;

  _HomeMainHeaderDelegate({
    required this.topPadding,
    required this.currentUserId,
    required this.currentProfileId,
    required this.activeUsersRef,
    required this.onTapVideo,
    required this.onTapFriends,
    required this.onTapCall,
    required this.onTapText,
    required this.onTapSettings,
    required this.onTapAdd,
    required this.statusRefreshKey,
    required this.onRefresh,
    required this.selectedIndex,
    required this.onTabTap,
    required this.searchController,
    required this.searchQuery,
    required this.isSearching,
    required this.vibesFilterNotifier,
    required this.pendingRequestsCount,
  });

  static const double topBarHeight = 44.0;
  static const double statusWidgetHeight = 102.0;
  static const double tabBarHeight = 42.0;
  static const double searchBarHeight = 48.0;

  double get scrollableHeight => topBarHeight + statusWidgetHeight;
  double get stickyHeight => tabBarHeight + searchBarHeight;

  @override
  double get maxExtent => topPadding + scrollableHeight + stickyHeight;

  @override
  double get minExtent => topPadding + stickyHeight;

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    final double scrollProgress =
        (shrinkOffset / scrollableHeight).clamp(0.0, 1.0);
    const headerColor = Color(0xFF0B0D13);

    return material.Material(
      color: headerColor,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // 1. Scrollable Section (Top App Bar + Status Story Row)
          Positioned(
            top: topPadding - shrinkOffset,
            left: 0,
            right: 0,
            height: scrollableHeight,
            child: IgnorePointer(
              ignoring: scrollProgress >= 0.85,
              child: Opacity(
                opacity: (1.0 - scrollProgress * 1.3).clamp(0.0, 1.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Top App Bar (Pocket Mates title + Action Icons)
                    Container(
                      height: topBarHeight,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Row(
                        children: [
                          GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () {
                              HapticFeedback.lightImpact();
                              PocketHomeNavigationController.scrollToHomes();
                            },
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: material.Image.asset(
                                    'assets/images/pocket_mates_logo.png',
                                    width: 28,
                                    height: 28,
                                    fit: BoxFit.contain,
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Text(
                                  'PoketMates',
                                  style: GoogleFonts.outfit(
                                    color: material.Colors.white,
                                    fontSize: 20.0,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: -0.2,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Spacer(),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              // 🌐 Switch World Mode Quick Action (Kids / Student / Adult) - Hidden when Review Mode is active
                              ValueListenableBuilder<bool>(
                                valueListenable: AppStoreReviewService
                                    .worldSwitchVisibleNotifier,
                                builder: (context, isVisible, _) {
                                  if (!isVisible ||
                                      !AppStoreReviewService
                                          .isWorldSwitchVisible)
                                    return const SizedBox.shrink();
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 6),
                                    child: _buildHeaderIconButton(
                                      context,
                                      icon: material.Icons.child_care_rounded,
                                      iconColor: const Color(0xFFFFD700),
                                      onTap: () =>
                                          PocketWorldModeSelectionDialog.show(
                                              context),
                                    ),
                                  );
                                },
                              ),
                              // 📞 Random Voice Call (primary entry; hidden unless the
                              // Admin Panel switch is ON)
                              ListenableBuilder(
                                listenable:
                                    PocketAudioCallFeatureService.listenable,
                                builder: (context, _) {
                                  if (!PocketAudioCallFeatureService
                                      .canShowAudioCall()) {
                                    return const SizedBox.shrink();
                                  }
                                  return Padding(
                                    padding: const EdgeInsets.only(right: 6),
                                    child: _buildHeaderIconButton(
                                      context,
                                      icon: material.Icons.call_rounded,
                                      iconColor: const Color(0xFF10B981),
                                      onTap: onTapCall,
                                    ),
                                  );
                                },
                              ),
                              // Search
                              _buildHeaderIconButton(
                                context,
                                icon: material.Icons.search_rounded,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    material.MaterialPageRoute(
                                      builder: (context) => const SearchPage(),
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(width: 6),
                              // Notifications (Consolidated, single bell icon with badge)
                              _buildHeaderIconButton(
                                context,
                                icon: material.Icons.notifications_outlined,
                                badgeCount: pendingRequestsCount,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    material.MaterialPageRoute(
                                      builder: (context) =>
                                          const NotificationsPage(),
                                    ),
                                  );
                                },
                              ),
                              const SizedBox(width: 6),
                              // Create Group
                              _buildHeaderIconButton(
                                context,
                                icon: material.Icons.person_add_rounded,
                                onTap: () async {
                                  final auth =
                                      await AuthAlertBox.checkAuthAndShowAlert(
                                          context: context);
                                  if (auth && context.mounted) {
                                    showDialog(
                                        context: context,
                                        builder: (context) => CreateGroupDialog(
                                            onGroupCreated: onRefresh));
                                  }
                                },
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    // Status Story Row (Comfortable Instagram-Style sizing)
                    SizedBox(
                      height: statusWidgetHeight,
                      child: StatusDisplayWidget(
                        key: ValueKey('status_display_$statusRefreshKey'),
                        currentUserId: currentUserId,
                        currentProfileId: currentProfileId,
                        onStatusUploaded: onRefresh,
                        onStatusWatched: () {
                          WidgetsBinding.instance.addPostFrameCallback((_) {
                            onRefresh();
                          });
                        },
                        filterNotifier: vibesFilterNotifier,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 2. Sticky Section (Tabs + Search Bar)
          Positioned(
            top: topPadding + math.max(0.0, scrollableHeight - shrinkOffset),
            left: 0,
            right: 0,
            height: stickyHeight,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Tab Bar (Chats, Vibes, Tools) - Modern Segmented Capsule
                Container(
                  height: tabBarHeight,
                  color: headerColor,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 3),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF131722),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: material.Colors.white.withValues(alpha: 0.07),
                        width: 1,
                      ),
                    ),
                    padding: const EdgeInsets.all(2.5),
                    child: Row(
                      children: [
                        _buildTabItem(context, 'Chats', 0),
                        _buildTabItem(context, 'Vibes', 1),
                        _buildTabItem(context, 'Tools', 2),
                      ],
                    ),
                  ),
                ),
                // Search Bar (Compact & Sleek)
                Container(
                  height: searchBarHeight,
                  color: headerColor,
                  padding: const EdgeInsets.fromLTRB(14, 2, 14, 6),
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF131722),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: material.Colors.white.withValues(alpha: 0.07),
                        width: 1,
                      ),
                    ),
                    child: material.TextField(
                      controller: searchController,
                      style: GoogleFonts.outfit(
                        color: material.Colors.white,
                        fontSize: 13,
                      ),
                      cursorColor: const Color(0xFFFFFC00),
                      decoration: material.InputDecoration(
                        isDense: true,
                        hintText: selectedIndex == 2
                            ? 'Search tools, games, or features...'
                            : selectedIndex == 1
                                ? 'Search vibes...'
                                : 'Search chats, mates, tools...',
                        hintStyle: GoogleFonts.outfit(
                          color: material.Colors.white.withValues(alpha: 0.35),
                          fontSize: 13,
                        ),
                        prefixIcon: Padding(
                          padding:
                              const EdgeInsets.only(left: 10.0, right: 8.0),
                          child: Icon(
                            material.Icons.search_rounded,
                            color:
                                const Color(0xFFFFFC00).withValues(alpha: 0.7),
                            size: 17,
                          ),
                        ),
                        prefixIconConstraints: const BoxConstraints(
                          minWidth: 32,
                          minHeight: 32,
                        ),
                        suffixIcon: Row(
                          mainAxisSize: MainAxisSize.min,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            if (isSearching)
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8.0),
                                child: SizedBox(
                                  width: 14,
                                  height: 14,
                                  child: material.CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: const Color(0xFFFFFC00),
                                  ),
                                ),
                              ),
                            if (searchQuery.isNotEmpty)
                              material.Material(
                                color: material.Colors.transparent,
                                child: material.IconButton(
                                  padding: EdgeInsets.zero,
                                  constraints: const BoxConstraints(
                                      minWidth: 28, minHeight: 28),
                                  icon: const Icon(
                                    material.Icons.clear_rounded,
                                    color: material.Colors.white38,
                                    size: 16,
                                  ),
                                  onPressed: () => searchController.clear(),
                                ),
                              ),
                          ],
                        ),
                        border: material.InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(vertical: 8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTabItem(BuildContext context, String label, int index) {
    final isSelected = selectedIndex == index;
    const themeYellow = Color(0xFFFFFC00);
    final textUnselected = material.Colors.white.withValues(alpha: 0.55);

    return Expanded(
      child: material.Material(
        color: material.Colors.transparent,
        child: material.InkWell(
          borderRadius: BorderRadius.circular(9),
          onTap: () => onTabTap(index),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOutCubic,
            decoration: BoxDecoration(
              color: isSelected
                  ? const Color(0xFF22283A)
                  : material.Colors.transparent,
              borderRadius: BorderRadius.circular(9),
            ),
            alignment: Alignment.center,
            child: Text(
              label,
              style: GoogleFonts.outfit(
                color: isSelected ? themeYellow : textUnselected,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                fontSize: 13.0,
                letterSpacing: 0.1,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeaderIconButton(BuildContext context,
      {required IconData icon,
      required VoidCallback onTap,
      int badgeCount = 0,
      Color? iconColor}) {
    final bgColor = material.Colors.white.withValues(alpha: 0.08);
    final borderColor = material.Colors.white.withValues(alpha: 0.05);
    final effectiveIconColor = iconColor ?? material.Colors.white;

    return material.Material(
      color: material.Colors.transparent,
      child: material.InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        child: Container(
          padding: const EdgeInsets.all(8.0),
          decoration: BoxDecoration(
            color: bgColor,
            shape: BoxShape.circle,
            border: Border.all(
              color: borderColor,
              width: 1,
            ),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Icon(icon, color: effectiveIconColor, size: 20),
              if (badgeCount > 0)
                Positioned(
                  top: -4,
                  right: -4,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF2A55),
                      shape: BoxShape.circle,
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFF2A55).withValues(alpha: 0.6),
                          blurRadius: 4,
                          spreadRadius: 1,
                        ),
                      ],
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 14,
                      minHeight: 14,
                    ),
                    child: Center(
                      child: Text(
                        badgeCount > 99 ? '99+' : '$badgeCount',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 8.5,
                          fontWeight: FontWeight.w900,
                        ),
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

  @override
  bool shouldRebuild(covariant _HomeMainHeaderDelegate oldDelegate) {
    return oldDelegate.topPadding != topPadding ||
        oldDelegate.selectedIndex != selectedIndex ||
        oldDelegate.searchQuery != searchQuery ||
        oldDelegate.isSearching != isSearching ||
        oldDelegate.statusRefreshKey != statusRefreshKey ||
        oldDelegate.activeUsersRef != activeUsersRef ||
        oldDelegate.vibesFilterNotifier != vibesFilterNotifier ||
        oldDelegate.pendingRequestsCount != pendingRequestsCount;
  }
}

class CircularProfileImage extends StatelessWidget {
  final String? profileImageUrl;
  final double radius;
  final Color borderColor;
  final double borderWidth;
  final bool isVerified;

  const CircularProfileImage({
    super.key,
    required this.profileImageUrl,
    this.radius = 16.0,
    this.borderColor = const Color(0xFFFFFC00),
    this.borderWidth = 1.0,
    this.isVerified = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: radius * 2,
      height: radius * 2,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: borderColor.withValues(alpha: 0.5),
          width: borderWidth,
        ),
        boxShadow: [
          BoxShadow(
            color: material.Colors.black.withValues(alpha: 0.3),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: profileImageUrl != null
            ? CachedNetworkImage(
                imageUrl: profileImageUrl!,
                fit: BoxFit.cover,
                placeholder: (context, url) => Container(
                  color: material.Colors.grey.withValues(alpha: 0.1),
                ),
                errorWidget: (context, url, error) => Icon(
                    material.Icons.person_rounded,
                    color: material.Colors.grey,
                    size: radius),
              )
            : Icon(material.Icons.person_rounded,
                color: material.Colors.grey, size: radius),
      ),
    );
  }
}

// --- Original delegates removed, merged into _HomeMainHeaderDelegate ---

/// 🔔 Instagram-Style Red Speech Bubble Tooltip pointing UP to Bell Icon
class InstagramBellTooltipPainter extends CustomPainter {
  final Color color;
  final double arrowCenterFromRight;

  const InstagramBellTooltipPainter({
    required this.color,
    this.arrowCenterFromRight = 50.0,
  });

  @override
  void paint(Canvas canvas, Size size) {
    const double arrowHeight = 9.0;
    const double arrowWidth = 14.0;
    final double arrowX = (size.width - arrowCenterFromRight)
        .clamp(arrowWidth, size.width - arrowWidth);

    final path = Path();
    final bubbleRect = RRect.fromRectAndRadius(
      Rect.fromLTWH(0, arrowHeight, size.width, size.height - arrowHeight),
      const Radius.circular(16),
    );
    path.addRRect(bubbleRect);

    final arrowPath = Path();
    arrowPath.moveTo(arrowX - arrowWidth / 2, arrowHeight);
    arrowPath.lineTo(arrowX, 0); // Tip pointing UP to the Bell icon
    arrowPath.lineTo(arrowX + arrowWidth / 2, arrowHeight);
    arrowPath.close();

    path.addPath(arrowPath, Offset.zero);

    // Draw shadow
    canvas.drawShadow(
        path, material.Colors.black.withValues(alpha: 0.35), 8.0, false);

    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant InstagramBellTooltipPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.arrowCenterFromRight != arrowCenterFromRight;
}

/// 📦 Model for unified requests list (Mates, PocketTalk 4-Day Pacts, Citadel Fight Duels)
class _UnifiedRequestItem {
  final String id;
  final String type; // 'mate', 'pact', 'fight'
  final DateTime createdAt;
  final dynamic data;

  _UnifiedRequestItem({
    required this.id,
    required this.type,
    required this.createdAt,
    required this.data,
  });
}
