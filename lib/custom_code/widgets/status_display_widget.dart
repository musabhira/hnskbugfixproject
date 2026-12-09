// Automatic FlutterFlow imports
import '/backend/supabase/supabase.dart';
import 'package:flutter/material.dart';

// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:pocket_mates_app/custom_code/widgets/verified_switch_page.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';
import 'package:shimmer/shimmer.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:image_picker/image_picker.dart';
import 'package:pocket_mates_app/custom_code/widgets/gallery_profile_search_page.dart'; // Import for Gallery Detail Page
import 'package:video_compress/video_compress.dart';
import 'package:image/image.dart' as img;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'dart:io' as io;
import 'dart:math' as math;
import 'package:video_player/video_player.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/widgets/share_content_screen.dart';
import 'package:pocket_mates_app/custom_code/widgets/poster_designer/template_gallery_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/poki_games_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/nearby_users_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/chess_game_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/president/president_top10_vibe_cards.dart';
import 'package:pocket_mates_app/custom_code/widgets/thread_feed_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/courses_widget.dart';
import 'package:pocket_mates_app/custom_code/widgets/story/snapchat_story_creator_page.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_snap_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_audio_service.dart';
import 'package:flutter_tts/flutter_tts.dart';

import 'package:pocket_mates_app/custom_code/widgets/avatar/vector_avatar_config.dart';
import 'package:pocket_mates_app/custom_code/widgets/avatar/vector_avatar_widget.dart';
import 'package:pocket_mates_app/custom_code/widgets/ads/pocket_ad_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/ads/pocket_house_ad_widget.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_meta_ads_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_robot_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_mate_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/report_dailoge.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/pocket_reels_content_engine.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_language_service.dart';
import 'package:pocket_mates_app/custom_code/services/vibes_seen_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_president_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_tutorial_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/tutorial_chat_page.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_kids_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/avatar/president_avatar_widget.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_fortress_defense_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_score_level_engine.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/pocket_homes_reels_feed_widget.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/pocket_thought_game_card.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/pocket_reels_game_engine.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_citadel_attack_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/president/presidential_security_forces.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/flame_english_house_game.dart';
import 'package:pocket_mates_app/custom_code/widgets/pocket_mates_suggested_grid_card.dart';
import 'dart:async';

class StatusDisplayWidget extends StatefulWidget {
  final String currentUserId;
  final String currentProfileId;
  final double? width;
  final double? height;
  final bool isVertical;
  final VoidCallback? onStatusUploaded;
  final VoidCallback? onStatusWatched;

  final String searchQuery;
  final ValueNotifier<String>? filterNotifier;
  final bool? isKidMode;

  const StatusDisplayWidget({
    super.key,
    required this.currentUserId,
    required this.currentProfileId,
    this.width,
    this.height,
    this.isVertical = false,
    this.onStatusUploaded,
    this.onStatusWatched,
    this.searchQuery = '',
    this.filterNotifier,
    this.isKidMode,
  });

  @override
  State<StatusDisplayWidget> createState() => _StatusDisplayWidgetState();
}

class _StatusDisplayWidgetState extends State<StatusDisplayWidget>
    with TickerProviderStateMixin {
  final supabase = Supabase.instance.client;
  List<Map<String, dynamic>> _statuses = [];
  List<Map<String, dynamic>> _followingStatuses = [];
  List<Map<String, dynamic>> _publicStatuses = [];
  bool _isLoading = true;
  TabController? _tabController;
  late final AnimationController _vibeAuraController = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 3600),
  )..repeat();
  String _vibesFilter = 'Public'; // Default to Public
  final Set<String> _seenGroupIds = {};
  int _currentUserLevel = 1;

  Future<void> _loadSeenStatuses() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final seen =
          prefs.getStringList('seen_story_groups_${widget.currentUserId}') ??
              [];
      if (mounted) {
        setState(() {
          _seenGroupIds.clear();
          _seenGroupIds.addAll(seen);
        });
      }
    } catch (e) {
      debugPrint('Error loading seen statuses: $e');
    }
  }

  Future<void> _markGroupAsSeen(String groupId) async {
    if (groupId.isEmpty) return;
    _seenGroupIds.add(groupId);
    VibesSeenService.markSeen(
      currentUserId: widget.currentUserId,
      userId: groupId,
      profileId: groupId,
      groupId: groupId,
    );
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setStringList(
          'seen_story_groups_${widget.currentUserId}', _seenGroupIds.toList());
    } catch (_) {}
    if (mounted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() {});
      });
    }
  }

  bool _isUuid(String id) {
    return RegExp(
            r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$')
        .hasMatch(id);
  }

  Future<void> _addFriend(String followedId) async {
    try {
      if (PocketRobotService.isRobotId(followedId) || !_isUuid(followedId)) {
        await PocketRobotService.acceptRobotRequest(
          myId: widget.currentUserId,
          robotId: followedId,
        );
        _loadStatusesOptimized();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('✨ Added robot to your Poket Mates!'),
              backgroundColor: Color(0xFF10B981),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
        return;
      }

      await supabase.from('follows').insert({
        'follower_id': widget.currentUserId,
        'followed_id': followedId,
      });
      _loadStatusesOptimized();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Added as friend!'),
            backgroundColor: Color(0xFFFFFC00),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      debugPrint('Error adding friend: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, initialIndex: 1, vsync: this);
    _tabController!.addListener(() {
      if (!_tabController!.indexIsChanging) {
        setState(() {});
      }
    });
    _loadSeenStatuses();
    SharedPreferences.getInstance().then((prefs) {
      final day = prefs.getInt('learning_day_${widget.currentUserId}') ?? 1;
      if (mounted) setState(() => _currentUserLevel = day.clamp(1, 90));
    });
    _loadVibesFilter().then((_) {
      _loadCachedStatuses();
      _loadStatusesOptimized();
    });
    widget.filterNotifier?.addListener(_handleFilterChange);
  }

  void _handleFilterChange() {
    if (widget.filterNotifier != null) {
      _saveVibesFilter(widget.filterNotifier!.value);
    }
  }

  Future<void> _loadVibesFilter() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      setState(() {
        _vibesFilter = prefs.getString('vibes_filter_selection') ?? 'Public';
      });
    } catch (e) {
      debugPrint('Error loading vibes filter: $e');
    }
  }

  Future<void> _saveVibesFilter(String selection) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('vibes_filter_selection', selection);
      setState(() {
        _vibesFilter = selection;
        _statuses =
            (selection == 'Public') ? _publicStatuses : _followingStatuses;
      });
    } catch (e) {
      debugPrint('Error saving vibes filter: $e');
    }
  }

  @override
  void dispose() {
    _vibeAuraController.dispose();
    _tabController?.dispose();
    widget.filterNotifier?.removeListener(_handleFilterChange);
    super.dispose();
  }

  Future<void> _loadCachedStatuses() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final cachedString =
          prefs.getString('cached_statuses_${widget.currentUserId}');
      if (cachedString != null) {
        final List<dynamic> decoded = jsonDecode(cachedString);
        setState(() {
          _followingStatuses = List<Map<String, dynamic>>.from(decoded);
          // Assuming public might be similar, or we can just populate both for offline
          _publicStatuses = List<Map<String, dynamic>>.from(decoded);
          _statuses =
              (_vibesFilter == 'Public') ? _publicStatuses : _followingStatuses;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading cached statuses: $e');
    }
  }

  Future<void> _saveStatusesToCache(List<Map<String, dynamic>> statuses) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
          'cached_statuses_${widget.currentUserId}', jsonEncode(statuses));
    } catch (e) {
      debugPrint('Error saving statuses to cache: $e');
    }
  }

  Future<void> _checkAndDeleteExpiredStatuses() async {
    try {
      final now = DateTime.now().toIso8601String();

      final expiredStatuses = await supabase
          .from('statuses')
          .select('id, media_url, profile_id')
          .lt('expires_at', now)
          .eq('is_active', true);

      for (var status in expiredStatuses) {
        try {
          final statusId = status['id'];
          final mediaUrl = status['media_url'];
          final profileId = status['profile_id'];

          // Extract file path from media URL
          final fileName = mediaUrl.split('/').last;
          final filePath = '$profileId/$fileName';

          // Delete from storage
          await supabase.storage.from('statuses').remove([filePath]);

          // Delete from statuses table (cascades delete)
          await supabase.from('statuses').delete().eq('id', statusId);

          debugPrint('Auto-deleted expired status: $statusId');
        } catch (e) {
          debugPrint('Error deleting expired status: $e');
        }
      }
    } catch (e) {
      debugPrint('Error checking expired statuses: $e');
    }
  }

  Future<void> _loadStatusesOptimized() async {
    try {
      _checkAndDeleteExpiredStatuses(); // Run in background to not block loading

      // 1. Fetch user's groups to filter group mentions
      final myGroupsRes = widget.currentProfileId.trim().isNotEmpty &&
              widget.currentProfileId != 'null'
          ? await supabase
              .from('group_members')
              .select('group_id, groups(id, name, group_image_url)')
              .eq('profile_id', widget.currentProfileId)
          : <Map<String, dynamic>>[];
      final myGroupIds =
          List<String>.from(myGroupsRes.map((e) => e['group_id'].toString()));
      final groupsMap = {
        for (var g in myGroupsRes) g['group_id'].toString(): g['groups']
      };

      // 2. Fetch following list using Auth ID + local robot mates
      final followingRes = await supabase
          .from('follows')
          .select('followed_id')
          .eq('follower_id', widget.currentUserId);
      final followingIds = List<String>.from(
          followingRes.map((e) => e['followed_id'].toString()));
      final prefs = await SharedPreferences.getInstance();
      final day = prefs.getInt('learning_day_${widget.currentUserId}') ?? 1;
      _currentUserLevel = day.clamp(1, 90);
      final robotMates =
          prefs.getStringList('pocket_mates_${widget.currentUserId}') ?? [];
      final Set<String> allFollowingIds = {...followingIds, ...robotMates};

      var query = supabase
          .from('statuses')
          .select(
              '*, profile:profile_id(id, name, profile_image_url, user_id, learning_day, avatar_config, pocket_score), thought:thought_id(*, user:users!user_id(profile:profile!user_id(name, profile_image_url, learning_day, avatar_config)))')
          .eq('is_active', true)
          .gt('expires_at', DateTime.now().toIso8601String());

      final bool isKid = widget.isKidMode ?? PocketKidsService.isKidAccount;
      if (isKid) {
        query = query.eq('is_kid', true);
      } else {
        query = query.or('is_kid.is.null,is_kid.eq.false');
      }

      final response = await query
          .order('created_at', ascending: false) // Latest active statuses first
          .limit(100);

      final List<Map<String, dynamic>> data =
          List<Map<String, dynamic>>.from(response)
            ..sort((a, b) {
              final at = DateTime.tryParse(a['created_at']?.toString() ?? '') ??
                  DateTime(0);
              final bt = DateTime.tryParse(b['created_at']?.toString() ?? '') ??
                  DateTime(0);
              return at.compareTo(bt);
            });

      // 3.5 Fetch viewed status IDs for the current user
      Set<String> viewedStatusIds = {};
      if (_isUuid(widget.currentUserId)) {
        try {
          final viewsRes = await supabase
              .from('status_views')
              .select('status_id')
              .eq('viewer_user_id', widget.currentUserId);
          viewedStatusIds =
              Set<String>.from(viewsRes.map((e) => e['status_id'].toString()));
        } catch (_) {}
      }

      // 3.6 Load hidden user IDs for stories (Instagram-style Hide)
      final hiddenUserIds =
          (prefs.getStringList('hidden_vibe_user_ids') ?? []).toSet();

      // 4. Grouping logic
      final Map<String, Map<String, dynamic>> followingGroups = {};
      final Map<String, Map<String, dynamic>> publicGroups = {};
      final Map<String, Map<String, dynamic>> communityVibeBuckets = {};

      for (var status in data) {
        final profile = status['profile'];
        final profileId = status['profile_id'];
        final profUserId = profile['user_id']?.toString();
        final gid = status['mentioned_group_id'];

        if (profile == null) continue;

        final bool isOwn = profUserId == widget.currentUserId ||
            profileId == widget.currentProfileId;
        if (isOwn) {
          profile['learning_day'] = _currentUserLevel;
        }

        final bool isFollowing = followingIds.contains(profUserId) ||
            profUserId == widget.currentUserId;

        final rawMeta = status['metadata'];
        final metadata = rawMeta is Map ? rawMeta : null;
        final bool isPrivate = metadata != null &&
            (metadata['is_private'] == true ||
                metadata['is_private'] == 'true');
        final String statusPrivacy = metadata?['status_privacy']?.toString() ??
            (isPrivate ? 'my_contacts' : 'public');
        final List<dynamic> excludedList =
            metadata?['excluded_user_ids'] is List
                ? metadata!['excluded_user_ids']
                : [];
        final List<dynamic> includedList =
            metadata?['included_user_ids'] is List
                ? metadata!['included_user_ids']
                : [];

        // 🚫 Instagram-style Hide Story Check:
        if (!isOwn &&
            profUserId != null &&
            hiddenUserIds.contains(profUserId)) {
          continue;
        }

        // 🔒 Status Privacy Check:
        if (!isOwn) {
          if (statusPrivacy == 'contacts_except' &&
              excludedList.contains(widget.currentUserId)) {
            continue; // Excluded from viewing this status
          }
          if (statusPrivacy == 'only_share_with' &&
              !includedList.contains(widget.currentUserId)) {
            continue; // Not in the permitted viewer list
          }
        }

        // 1. Friends/Following & Contacts Status List
        final bool canShowInFollowing = isFollowing ||
            (statusPrivacy == 'only_share_with' &&
                (isOwn || includedList.contains(widget.currentUserId)));

        if (canShowInFollowing) {
          if (!followingGroups.containsKey(profileId)) {
            followingGroups[profileId] = {
              'profile': profile,
              'statuses': [],
              'is_own': isOwn,
              'is_group': false,
            };
          }
          followingGroups[profileId]!['statuses'].add(status);
        }

        // 2. Public Explore Vibes shows only public statuses
        final bool isPublicExplore = statusPrivacy == 'public' ||
            (!isPrivate &&
                statusPrivacy != 'only_share_with' &&
                statusPrivacy != 'contacts_except');

        if (isPublicExplore) {
          if (!publicGroups.containsKey(profileId)) {
            publicGroups[profileId] = {
              'profile': profile,
              'statuses': [],
              'is_own': isOwn,
              'is_group': false,
            };
          }
          publicGroups[profileId]!['statuses'].add(status);
        }

        // 2. Process as Community Mention (if applicable)
        if (gid != null) {
          final gidStr = gid.toString();
          if (myGroupIds.contains(gidStr)) {
            if (!communityVibeBuckets.containsKey(gidStr)) {
              final groupData = groupsMap[gidStr];
              communityVibeBuckets[gidStr] = {
                'profile': {
                  'id': gidStr,
                  'name': groupData?['name'] ?? 'Unnamed Group',
                  'profile_image_url': groupData?['group_image_url'],
                },
                'statuses': [],
                'is_own': false,
                'is_group': true,
              };
            }
            communityVibeBuckets[gidStr]!['statuses'].add(status);
          }
        }
      }

      // 4.2 Robot Vibes (Animal Companions in Kids Mode, and Robots + Animal Companions in Adult Mode)
      if (PocketKidsService.isKidAccount) {
        // 🐾 Kids Mode: Clean educational English story vibes from Animal Companions
        final kidAnimalVibes = _getStaticAnimalVibes();

        for (final v in kidAnimalVibes) {
          final rId = v['profile_id']?.toString() ?? '';
          final rProfile =
              v['profile'] ?? {'id': rId, 'name': 'Animal Companion'};
          if (!publicGroups.containsKey(rId)) {
            publicGroups[rId] = {
              'profile': rProfile,
              'statuses': [],
              'is_own': false,
              'is_group': false,
              'is_robot': true,
            };
          }
          (publicGroups[rId]!['statuses'] as List).add(v);
          followingGroups[rId] = publicGroups[rId]!;
        }
      } else {
        // Adult Autonomous Robot Engine Vibes & Animal Companion Vibes (User Audio Directive)
        try {
          final robotVibes = await PocketRobotService.getAllActiveRobotVibes();
          final animalVibes = _getStaticAnimalVibes();
          final combinedBotVibes = [...robotVibes, ...animalVibes];

          for (final v in combinedBotVibes) {
            final rId = v['profile_id']?.toString() ?? '';
            final rProfile = v['profile'] ??
                {
                  'id': rId,
                  'name': 'Pocket Mate',
                  'profile_image_url': v['media_url'],
                };
            if (!publicGroups.containsKey(rId)) {
              publicGroups[rId] = {
                'profile': rProfile,
                'statuses': [],
                'is_own': false,
                'is_group': false,
                'is_robot': true,
              };
            }
            (publicGroups[rId]!['statuses'] as List).add(v);

            // If robot/animal is in following/mates, also add to followingGroups
            if (allFollowingIds.contains(rId)) {
              if (!followingGroups.containsKey(rId)) {
                followingGroups[rId] = {
                  'profile': rProfile,
                  'statuses': [],
                  'is_own': false,
                  'is_group': false,
                  'is_robot': true,
                };
              }
              (followingGroups[rId]!['statuses'] as List).add(v);
            }
          }
        } catch (e) {
          debugPrint('Error loading robot/animal vibes: $e');
        }
      }

      // 4.3 Include President / King Lion Vibes (Top priority with Golden Aura & Golden Tick)
      try {
        final presVibes =
            await PocketPresidentService.getActivePresidentVibes();
        if (presVibes.isNotEmpty) {
          final presId = PocketPresidentService.presidentId;
          final presProfile = {
            'id': presId,
            'user_id': presId,
            'name': PocketKidsService.isKidAccount ? 'King Lion' : 'President',
            'profile_image_url': PocketKidsService.isKidAccount
                ? 'https://images.unsplash.com/photo-1546182990-dffeafbe841d?w=800&q=80'
                : PocketPresidentService.presidentAvatarUrl,
            'is_president': true,
            'golden_tick': true,
          };
          final presGroup = {
            'profile': presProfile,
            'statuses': presVibes,
            'is_own': false,
            'is_group': false,
            'is_president': true,
            'golden_tick': true,
          };
          publicGroups[presId] = presGroup;
          followingGroups[presId] = presGroup;
        }
      } catch (e) {
        debugPrint('Error loading president vibes: $e');
      }

      // 4.4 Include 24-Hour Official Tutorial Vibes (Verified Tick)
      try {
        final tutVibes = await PocketTutorialService.getActiveTutorialVibes();
        if (tutVibes.isNotEmpty) {
          final tutId = PocketTutorialService.tutorialId;
          final tutProfile = {
            'id': tutId,
            'user_id': tutId,
            'name': PocketTutorialService.tutorialName,
            'profile_image_url': PocketTutorialService.tutorialAvatarUrl,
            'is_tutorial': true,
            'golden_tick': true,
          };
          final tutGroup = {
            'profile': tutProfile,
            'statuses': tutVibes,
            'is_own': false,
            'is_group': false,
            'is_tutorial': true,
            'golden_tick': true,
          };
          publicGroups[tutId] = tutGroup;
          followingGroups[tutId] = tutGroup;
        }
      } catch (e) {
        debugPrint('Error loading tutorial vibes: $e');
      }

      // 4.5 Compute is_fully_watched for each group
      void computeWatched(Map<String, Map<String, dynamic>> groups) {
        for (var group in groups.values) {
          final profile = group['profile'];
          final gId = profile != null
              ? (profile['id']?.toString() ?? '')
              : (group['id']?.toString() ?? '');
          final statuses = group['statuses'] as List;
          bool fullyWatched = statuses.isNotEmpty;
          for (var s in statuses) {
            if (!viewedStatusIds.contains(s['id'].toString())) {
              fullyWatched = false;
              break;
            }
          }
          group['is_fully_watched'] =
              fullyWatched || _seenGroupIds.contains(gId);
        }
      }

      computeWatched(followingGroups);
      computeWatched(publicGroups);
      computeWatched(communityVibeBuckets);

      // 5. Combine and Sort: Unseen ALWAYS in front, Watched/Seen ALWAYS at the END
      final List<Map<String, dynamic>> followingList = [
        ...followingGroups.values,
        ...communityVibeBuckets.values
      ];
      final List<Map<String, dynamic>> publicList =
          publicGroups.values.toList();

      bool isGroupWatched(Map<String, dynamic> group) {
        final profile = group['profile'];
        final gId = profile != null
            ? (profile['id']?.toString() ?? '')
            : (group['id']?.toString() ?? '');
        return group['is_fully_watched'] == true || _seenGroupIds.contains(gId);
      }

      int sortingFunc(Map<String, dynamic> a, Map<String, dynamic> b) {
        if (a['is_own'] == true && b['is_own'] != true) return -1;
        if (a['is_own'] != true && b['is_own'] == true) return 1;

        // 🏛️ President Vibes always at the top, followed immediately by Tutorial Vibes!
        final aIsPres =
            a['is_president'] == true || a['profile']?['is_president'] == true;
        final bIsPres =
            b['is_president'] == true || b['profile']?['is_president'] == true;
        if (aIsPres && !bIsPres) return -1;
        if (!aIsPres && bIsPres) return 1;

        final aIsTut =
            a['is_tutorial'] == true || a['profile']?['is_tutorial'] == true;
        final bIsTut =
            b['is_tutorial'] == true || b['profile']?['is_tutorial'] == true;
        if (aIsTut && !bIsTut) return -1;
        if (!aIsTut && bIsTut) return 1;

        final bool aWatched = isGroupWatched(a);
        final bool bWatched = isGroupWatched(b);
        // Unseen always comes before seen!
        if (!aWatched && bWatched) return -1;
        if (aWatched && !bWatched) return 1;

        // Since we fetch ascending: true, statuses.last is the NEWEST
        final aStatuses = a['statuses'] as List? ?? [];
        final bStatuses = b['statuses'] as List? ?? [];
        if (aStatuses.isEmpty) return 1;
        if (bStatuses.isEmpty) return -1;
        final aTime = aStatuses.last['created_at'];
        final bTime = bStatuses.last['created_at'];
        final aDt = DateTime.tryParse(aTime.toString()) ??
            DateTime.fromMillisecondsSinceEpoch(0);
        final bDt = DateTime.tryParse(bTime.toString()) ??
            DateTime.fromMillisecondsSinceEpoch(0);
        return bDt.compareTo(aDt);
      }

      followingList.sort(sortingFunc);

      // For public list: President stays at the very top (right after own vibes if any), then unseen, then seen
      final presPublic = publicList
          .where((p) =>
              p['is_president'] == true ||
              p['profile']?['is_president'] == true)
          .toList();
      final tutPublic = publicList
          .where((p) =>
              p['is_tutorial'] == true ||
              p['profile']?['is_tutorial'] == true)
          .toList();
      final otherPublic = publicList
          .where((p) =>
              p['is_president'] != true &&
              p['profile']?['is_president'] != true &&
              p['is_tutorial'] != true &&
              p['profile']?['is_tutorial'] != true)
          .toList();
      final unseenPublic = otherPublic.where((p) => !isGroupWatched(p)).toList()
        ..shuffle();
      final seenPublic = otherPublic.where((p) => isGroupWatched(p)).toList()
        ..sort(sortingFunc);
      final sortedPublicList = [
        ...presPublic,
        ...tutPublic,
        ...unseenPublic,
        ...seenPublic,
      ];

      // Cache the following list (primary view)
      _saveStatusesToCache(followingList);

      if (mounted) {
        setState(() {
          _followingStatuses = followingList;
          _publicStatuses = sortedPublicList;
          _statuses =
              (_vibesFilter == 'Public') ? sortedPublicList : followingList;
          _isLoading = false;
        });
        _precacheAllStatuses();
      }
    } catch (e) {
      debugPrint('Error loading statuses: $e');
      if (mounted) {
        setState(() {
          _isLoading = false;
        });
      }
    }
  }

  static List<Map<String, dynamic>> _getStaticAnimalVibes() {
    return [
      {
        'profile_id': 'kid_bot_1',
        'profile': {
          'id': 'kid_bot_1',
          'name': 'Sparky Tiger 🐯',
          'avatar': '🐯',
          'profile_image_url':
              'https://images.unsplash.com/photo-1538099130811-745e64318258?w=800&q=80',
        },
        'media_url':
            'https://images.unsplash.com/photo-1538099130811-745e64318258?w=800&q=80',
        'media_type': 'image',
        'caption':
            '🐾 Phonics Fun! Letter "T" is for Tiger! Can you say: Tiger, Tree, Treasure? 🌟',
        'created_at': DateTime.now().toIso8601String(),
        'id': 'kid_vibe_st_1',
      },
      {
        'profile_id': 'kid_bot_2',
        'profile': {
          'id': 'kid_bot_2',
          'name': 'Pandy Panda 🐼',
          'avatar': '🐼',
          'profile_image_url':
              'https://images.unsplash.com/photo-1564349683136-77e08dba1ef7?w=800&q=80',
        },
        'media_url':
            'https://images.unsplash.com/photo-1564349683136-77e08dba1ef7?w=800&q=80',
        'media_type': 'image',
        'caption':
            '✨ Manners Matter! Always say "Please" and "Thank You" with a smile! 🎋',
        'created_at': DateTime.now().toIso8601String(),
        'id': 'kid_vibe_pp_1',
      },
      {
        'profile_id': 'kid_bot_3',
        'profile': {
          'id': 'kid_bot_3',
          'name': 'Bouncy Bunny 🐰',
          'avatar': '🐰',
          'profile_image_url':
              'https://images.unsplash.com/photo-1585110396000-c9ffd4e4b308?w=800&q=80',
        },
        'media_url':
            'https://images.unsplash.com/photo-1585110396000-c9ffd4e4b308?w=800&q=80',
        'media_type': 'image',
        'caption':
            '🥕 Word Quest: "An apple a day keeps the doctor away!" Hop into English learning! 🍎',
        'created_at': DateTime.now().toIso8601String(),
        'id': 'kid_vibe_bb_1',
      },
    ];
  }

  void _precacheAllStatuses() {
    // Lightly precache the first visible image thumbnails with bounded dimensions
    int cachedCount = 0;
    for (var group in _statuses) {
      if (cachedCount >= 8) break;
      final statuses = group['statuses'] as List?;
      if (statuses != null && statuses.isNotEmpty) {
        final firstStatus = statuses.first;
        final url = firstStatus['media_url'];
        if (url is String && firstStatus['media_type'] == 'image') {
          try {
            if (mounted) {
              precacheImage(
                CachedNetworkImageProvider(url, maxWidth: 300, maxHeight: 300),
                context,
              );
              cachedCount++;
            }
          } catch (_) {}
        }
      }
    }
  }

  void _openStatusViewer(int initialIndex, List<Map<String, dynamic>> list) {
    if (list.isEmpty) return;
    final safeIndex = initialIndex.clamp(0, list.length - 1);
    final grp = list[safeIndex];
    final statuses = grp['statuses'] as List?;
    if (statuses == null || statuses.isEmpty) return;

    HapticFeedback.lightImpact();

    final profile = grp['profile'];
    final pId = profile?['id']?.toString() ?? grp['id']?.toString() ?? '';
    final uId = profile?['user_id']?.toString();
    final sIds = statuses
        .map((s) => s['id']?.toString() ?? '')
        .where((id) => id.isNotEmpty)
        .toList();

    _markGroupAsSeen(pId);
    if (uId != null && uId.isNotEmpty) _markGroupAsSeen(uId);

    VibesSeenService.markSeen(
      currentUserId: widget.currentUserId,
      userId: uId,
      profileId: pId,
      groupId: grp['is_group'] == true ? pId : null,
      statusIds: sIds,
    );

    Navigator.push(
      context,
      PageRouteBuilder(
        transitionDuration: const Duration(milliseconds: 220),
        reverseTransitionDuration: const Duration(milliseconds: 200),
        pageBuilder: (context, animation, secondaryAnimation) =>
            StatusViewerWrapper(
          allStatusGroups: list,
          initialGroupIndex: safeIndex,
          currentUserId: widget.currentUserId,
          currentProfileId: widget.currentProfileId,
          onGroupWatched: (groupId) {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (mounted) {
                _markGroupAsSeen(groupId);
                widget.onStatusWatched?.call();
              }
            });
          },
        ),
        transitionsBuilder: (context, animation, secondaryAnimation, child) {
          return FadeTransition(
            opacity:
                CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
            child: child,
          );
        },
      ),
    ).then((_) {
      widget.onStatusWatched?.call();
      if (mounted) {
        _loadStatusesOptimized();
      }
    });
  }

  void _openStatusUpload() async {
    if (widget.currentUserId.isEmpty || supabase.auth.currentUser == null) {
      final isAuth = await AuthAlertBox.checkAuthAndShowAlert(
        context: context,
        customMessage: "Please login to share your Vibe story",
      );
      if (!isAuth) return;
    }

    if (!mounted) return;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SnapchatStoryCreatorPage(
          userId: widget.currentUserId,
          profileId: widget.currentProfileId,
          onStatusUploaded: () {
            _loadStatusesOptimized();
            widget.onStatusUploaded?.call();
          },
        ),
      ),
    ).then((res) {
      if (res == true && mounted) {
        _loadStatusesOptimized();
        widget.onStatusUploaded?.call();
      }
    });
  }

  void _showAddVibeBottomSheet() {
    HapticFeedback.lightImpact();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFF10131D),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            border: Border.all(
              color: Colors.white.withValues(alpha: 0.1),
              width: 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.7),
                blurRadius: 28,
                offset: const Offset(0, -6),
              ),
            ],
          ),
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 14,
            bottom: MediaQuery.of(ctx).padding.bottom + 22,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Drag Handle
              Center(
                child: Container(
                  width: 44,
                  height: 4.5,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Header
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFFC00).withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.add_photo_alternate_rounded,
                        color: Color(0xFFFFFC00), size: 20),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Add to Vibes',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Share a photo, video or thought with mates',
                          style: GoogleFonts.outfit(
                            color: Colors.white54,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    icon:
                        const Icon(Icons.close_rounded, color: Colors.white54),
                    onPressed: () => Navigator.pop(ctx),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              // Clean Instagram/Snapchat-style Story Creation Grid
              Row(
                children: [
                  Expanded(
                    child: _buildStoryOptionCard(
                      icon: Icons.camera_alt_rounded,
                      label: 'Camera',
                      sublabel: 'Photo or clip',
                      color: const Color(0xFFFFFC00),
                      iconColor: Colors.black,
                      bgGradient: const [Color(0xFF2A2610), Color(0xFF19170E)],
                      onTap: () {
                        Navigator.pop(ctx);
                        PocketSnapService.launchSnapWorkflow(
                          context,
                          userId: widget.currentUserId,
                          profileId: widget.currentProfileId,
                          onUploaded: () {
                            _loadStatusesOptimized();
                            widget.onStatusUploaded?.call();
                          },
                        );
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStoryOptionCard(
                      icon: Icons.photo_library_rounded,
                      label: 'Gallery Photo',
                      sublabel: 'From library',
                      color: const Color(0xFFEC4899),
                      iconColor: Colors.white,
                      bgGradient: const [Color(0xFF2E1220), Color(0xFF1B0B13)],
                      onTap: () {
                        Navigator.pop(ctx);
                        _pickImageForStory();
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _buildStoryOptionCard(
                      icon: Icons.videocam_rounded,
                      label: 'Video Story',
                      sublabel: '10s Slicing • 60s max',
                      color: const Color(0xFFFF9800),
                      iconColor: Colors.black,
                      bgGradient: const [Color(0xFF331D08), Color(0xFF1E1004)],
                      onTap: () {
                        Navigator.pop(ctx);
                        _pickVideoForStory();
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _buildStoryOptionCard(
                      icon: Icons.mic_rounded,
                      label: 'Voice Vibe',
                      sublabel: 'English / Audio',
                      color: const Color(0xFF10B981),
                      iconColor: Colors.white,
                      bgGradient: const [Color(0xFF0C271E), Color(0xFF071813)],
                      onTap: () {
                        Navigator.pop(ctx);
                        _navigateToStatusUpload(initialType: 'thought');
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: _buildStoryOptionCard(
                      icon: Icons.text_fields_rounded,
                      label: 'Text Story',
                      sublabel: 'Color status & quote',
                      color: const Color(0xFF38BDF8),
                      iconColor: Colors.white,
                      bgGradient: const [Color(0xFF0F2236), Color(0xFF0B1420)],
                      onTap: () {
                        Navigator.pop(ctx);
                        _navigateToStatusUpload(initialType: 'thought');
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStoryOptionCard({
    required IconData icon,
    required String label,
    required String sublabel,
    required Color color,
    required Color iconColor,
    required List<Color> bgGradient,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: bgGradient,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: color.withValues(alpha: 0.35),
            width: 1.2,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: color,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    label,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    sublabel,
                    style: GoogleFonts.inter(
                      color: Colors.white60,
                      fontSize: 11,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickImageForStory() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 95,
      );

      if (image != null && mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SnapchatStoryCreatorPage(
              userId: widget.currentUserId,
              profileId: widget.currentProfileId,
              initialFile: image,
              initialMediaType: 'image',
              onStatusUploaded: () {
                _loadStatusesOptimized();
                widget.onStatusUploaded?.call();
              },
            ),
          ),
        ).then((res) {
          if (res == true && mounted) {
            _loadStatusesOptimized();
            widget.onStatusUploaded?.call();
          }
        });
      } else if (image == null && mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SnapchatStoryCreatorPage(
              userId: widget.currentUserId,
              profileId: widget.currentProfileId,
              onStatusUploaded: () {
                _loadStatusesOptimized();
                widget.onStatusUploaded?.call();
              },
            ),
          ),
        ).then((res) {
          if (res == true && mounted) {
            _loadStatusesOptimized();
            widget.onStatusUploaded?.call();
          }
        });
      }
    } catch (e) {
      debugPrint('Error picking image for story: $e');
      if (mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SnapchatStoryCreatorPage(
              userId: widget.currentUserId,
              profileId: widget.currentProfileId,
              onStatusUploaded: () {
                _loadStatusesOptimized();
                widget.onStatusUploaded?.call();
              },
            ),
          ),
        );
      }
    }
  }

  Future<void> _pickVideoForStory() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? video = await picker.pickVideo(
        source: ImageSource.gallery,
        maxDuration: const Duration(minutes: 1),
      );

      if (video != null && mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SnapchatStoryCreatorPage(
              userId: widget.currentUserId,
              profileId: widget.currentProfileId,
              initialFile: video,
              initialMediaType: 'video',
              onStatusUploaded: () {
                _loadStatusesOptimized();
                widget.onStatusUploaded?.call();
              },
            ),
          ),
        ).then((res) {
          if (res == true && mounted) {
            _loadStatusesOptimized();
            widget.onStatusUploaded?.call();
          }
        });
      }
    } catch (e) {
      debugPrint('Error picking video for story: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error selecting video: $e'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }

  void _navigateToStatusUpload({String? initialType}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => StatusUploadWidget(
          userId: widget.currentUserId,
          profileId: widget.currentProfileId,
          initialPicker: initialType,
        ),
      ),
    ).then((res) {
      if (res == true && mounted) {
        _loadStatusesOptimized();
        widget.onStatusUploaded?.call();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final combined = _getCombinedHorizontalStatuses();
    final onlyGroups = combined.whereType<Map<String, dynamic>>().toList();

    if (widget.isVertical) {
      return Material(
        color: Colors.transparent,
        child: Container(
          constraints: BoxConstraints(
            minHeight: 200,
            maxHeight: MediaQuery.of(context).size.height,
          ),
          child: _buildStatusList(combined, isGrid: false),
        ),
      );
    }

    return Material(
      color: Colors.transparent,
      child: Container(
        height: 102,
        alignment: Alignment.center,
        child: _isLoading
            ? _buildShimmerLoading()
            : ListView.builder(
                scrollDirection: Axis.horizontal,
                cacheExtent: 400,
                addAutomaticKeepAlives: true,
                addRepaintBoundaries: true,
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
                itemCount: combined.length + 1, // Add 1 for "Add"
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return RepaintBoundary(
                      key: const ValueKey('add_status_btn'),
                      child: _buildAddStatusButton(),
                    );
                  }

                  final item = combined[index - 1];
                  if (item is String && item == 'DIVIDER') {
                    return RepaintBoundary(
                      key: const ValueKey('status_divider'),
                      child: _buildMiniDivider(),
                    );
                  }

                  final statusGroup = item as Map<String, dynamic>;
                  final actualMapIndex = onlyGroups.indexOf(statusGroup);
                  final profileId =
                      statusGroup['profile']?['id']?.toString() ?? '$index';

                  final vibeWidget = RepaintBoundary(
                    key: ValueKey('status_h_$profileId'),
                    child: _buildStatusItem(statusGroup, actualMapIndex, true,
                        listOverride: onlyGroups),
                  );

                  return vibeWidget;
                },
              ),
      ),
    );
  }

  List<dynamic> _getCombinedHorizontalStatuses() {
    bool isWatched(dynamic item) {
      if (item is! Map<String, dynamic>) return false;
      final profile = item['profile'];
      final gId = profile != null
          ? (profile['id']?.toString() ?? '')
          : (item['id']?.toString() ?? '');
      return item['is_fully_watched'] == true || _seenGroupIds.contains(gId);
    }

    // Partition Following: My Vibe first -> Unseen Following -> Seen Following at the end
    final own = _followingStatuses.where((s) => s['is_own'] == true).toList();
    final unseenFollowing = _followingStatuses
        .where((s) => s['is_own'] != true && !isWatched(s))
        .toList();
    final seenFollowing = _followingStatuses
        .where((s) => s['is_own'] != true && isWatched(s))
        .toList();
    final followingSorted = [...own, ...unseenFollowing, ...seenFollowing];

    // Explore Public Vibes: Unseen first -> Seen at the end
    final publicRemaining = _publicStatuses
        .where((p) => !_followingStatuses
            .any((f) => f['profile']?['id'] == p['profile']?['id']))
        .toList();
    final unseenPublic = publicRemaining.where((p) => !isWatched(p)).toList();
    final seenPublic = publicRemaining.where((p) => isWatched(p)).toList();
    final publicSorted = [...unseenPublic, ...seenPublic];

    if (publicSorted.isEmpty) return followingSorted;
    if (followingSorted.isEmpty) return publicSorted;

    return [...followingSorted, 'DIVIDER', ...publicSorted];
  }

  Widget _buildMiniDivider() {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 20),
        width: 2,
        height: 44,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(2),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.white.withValues(alpha: 0.05),
              const Color(0xFFFFFC00).withValues(alpha: 0.5),
              Colors.white.withValues(alpha: 0.05),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatusList(List<dynamic> statusData, {required bool isGrid}) {
    final filteredData = statusData.where((item) {
      if (item is! Map<String, dynamic>) return true; // Keep dividers
      if (widget.searchQuery.isEmpty) return true;
      final name = item['profile']?['name']?.toString().toLowerCase() ?? '';
      return name.contains(widget.searchQuery.toLowerCase());
    }).toList();

    // In vertical mode, we only want groups for viewing, but we want the full list for building
    final onlyGroups = filteredData.whereType<Map<String, dynamic>>().toList();

    if (_isLoading) return _buildVerticalShimmer();
    if (filteredData.isEmpty && !widget.isVertical) {
      return const SizedBox.shrink();
    }

    if (isGrid && widget.isVertical) {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 16, left: 16, right: 16),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                          color: Colors.white.withValues(alpha: 0.12)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.trending_up,
                            color: Colors.blueAccent, size: 24),
                        const SizedBox(height: 8),
                        Text('Trending',
                            style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold)),
                        Text('Viral Vibes',
                            style: GoogleFonts.outfit(
                                color: Colors.white54, fontSize: 12)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                          color: Colors.white.withValues(alpha: 0.12)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.location_on,
                            color: Colors.greenAccent, size: 24),
                        const SizedBox(height: 8),
                        Text('Nearby',
                            style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 16,
                                fontWeight: FontWeight.bold)),
                        Text('Local Vibes',
                            style: GoogleFonts.outfit(
                                color: Colors.white54, fontSize: 12)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              cacheExtent: 400,
              addAutomaticKeepAlives: true,
              addRepaintBoundaries: true,
              physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics()),
              itemCount: onlyGroups.length, // Use onlyGroups for grid
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 16,
                crossAxisSpacing: 16,
                childAspectRatio: 0.8,
              ),
              itemBuilder: (context, index) {
                final statusGroup = onlyGroups[index];
                final profileId =
                    statusGroup['profile']?['id']?.toString() ?? '$index';
                return RepaintBoundary(
                  key: ValueKey('grid_status_${profileId}_$index'),
                  child: _buildGridStatusItem(statusGroup, index, onlyGroups),
                );
              },
            ),
          ),
        ],
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 8),
      cacheExtent: 400,
      addAutomaticKeepAlives: true,
      addRepaintBoundaries: true,
      physics:
          const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
      itemCount: filteredData.length,
      itemBuilder: (context, index) {
        if (widget.isVertical && index == 0) {
          if (widget.searchQuery.isNotEmpty) return const SizedBox.shrink();

          final item = filteredData[0];
          if (item is String)
            return const SizedBox
                .shrink(); // Should not happen with current logic

          final statusGroup = item as Map<String, dynamic>;
          final viewerIndex = onlyGroups.indexOf(statusGroup);

          return RepaintBoundary(
            key: const ValueKey('vertical_my_vibes'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildVerticalSectionHeader('My Vibes'),
                _buildStatusItem(statusGroup, viewerIndex, false,
                    listOverride: onlyGroups),
              ],
            ),
          );
        }

        final item = filteredData[index];

        if (item is String && item == 'DIVIDER') {
          return RepaintBoundary(
            key: const ValueKey('vertical_vibes_divider'),
            child: _buildVerticalSectionHeader('Explore Public Vibes 🌐'),
          );
        }

        final statusGroup = item as Map<String, dynamic>;
        // Calculate index among Map items for the viewer
        final viewerIndex = onlyGroups.indexOf(statusGroup);
        final profileId = statusGroup['profile']?['id']?.toString() ?? '$index';

        final statusItem = RepaintBoundary(
          key: ValueKey('vertical_status_${profileId}_$index'),
          child: _buildStatusItem(statusGroup, viewerIndex, false,
              listOverride: onlyGroups),
        );

        // 📢 Native Ad Card & 4-Mates Grid ("Instagram Follow-style") inserted between vibes for non-VIP users
        if (widget.isVertical && index > 0 && (index + 1) % 3 == 0) {
          final isAdSlot = ((index + 1) ~/ 3) % 2 == 1;
          // ⚡ Preload upcoming native ad 2 cards ahead of scroll
          PocketAdPreloadManager.instance
              .preloadForPlacement(PocketAdPlacement.vibes);
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              statusItem,
              if (isAdSlot && !PocketAdMobService.instance.isUserVipSync())
                PocketUnifiedDualNativeAdWidget(
                  slotIndex: ((index + 1) ~/ 3) - 1,
                  placement: PocketAdPlacement.vibes,
                  margin:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                )
              else if (!PocketAdMobService.instance.isUserVipSync()) ...[
                PocketMatesSuggestedGridCard(
                  currentUserId: widget.currentUserId,
                ),
                const PocketHouseAdWidget(
                  compact: true,
                  margin: EdgeInsets.fromLTRB(14, 2, 14, 10),
                ),
              ],
            ],
          );
        }

        // 📓 Daily English Phrases Scrapbook Card interleaved in Vibes (No-Repeat)
        if (widget.isVertical &&
            (index == 1 || (index > 2 && index % 4 == 1))) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              statusItem,
              _VibesDailyEnglishScrapbookCard(slotOffset: index ~/ 4),
            ],
          );
        }

        return statusItem;
      },
    );
  }

  Widget _buildVerticalSectionHeader(String label) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 12, left: 16),
      child: Text(
        label,
        style: GoogleFonts.outfit(
          color: Colors.white.withValues(alpha: 0.4),
          fontSize: 13,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildGridStatusItem(Map<String, dynamic> statusGroup, int index,
      List<Map<String, dynamic>> list) {
    final profile = statusGroup['profile'];
    final statuses = statusGroup['statuses'] as List;
    final lastStatus = statuses.last; // Show newest update in preview
    final mediaUrl = lastStatus['media_url'];
    final mediaType = lastStatus['media_type'];
    final thumbnailUrl = lastStatus['thumbnail_url'];

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _openStatusViewer(index, list),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          fit: StackFit.expand,
          children: [
            // Media Preview
            if (mediaType == 'image')
              CachedNetworkImage(
                imageUrl: mediaUrl,
                fit: BoxFit.cover,
              )
            else if (mediaType == 'video' && thumbnailUrl != null)
              CachedNetworkImage(
                imageUrl: thumbnailUrl,
                fit: BoxFit.cover,
              )
            else if (mediaType == 'thought')
              Container(
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Colors.black, Colors.black],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.format_quote_rounded,
                        color: Colors.yellow, size: 24),
                    const SizedBox(height: 8),
                    Text(
                      lastStatus['caption'] ?? '',
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              )
            else if (mediaType == 'global_rank_top10_graph')
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF250D3E), Color(0xFF461775)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                padding: const EdgeInsets.all(10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.leaderboard_rounded,
                        color: Color(0xFFFFD700), size: 22),
                    const SizedBox(height: 6),
                    Text(
                      "TODAY'S GLOBAL\nRANK TOP 10",
                      textAlign: TextAlign.center,
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              )
            else if (mediaType == 'text')
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF7C3AED), Color(0xFFDB2777)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                padding: const EdgeInsets.all(12),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.auto_awesome,
                        color: Color(0xFFFFFC00), size: 20),
                    const SizedBox(height: 6),
                    Text(
                      lastStatus['caption'] ?? '',
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.center,
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              )
            else
              Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF7C3AED), Color(0xFFDB2777)],
                  ),
                ),
                child: const Icon(Icons.text_format, color: Colors.white70),
              ),
            // Gradient Overlay
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.2),
                    Colors.black.withValues(alpha: 0.7),
                  ],
                ),
              ),
            ),
            // Profile Info
            Positioned(
              bottom: 10,
              left: 10,
              right: 10,
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 12,
                    backgroundImage: profile['profile_image_url'] != null
                        ? CachedNetworkImageProvider(
                            profile['profile_image_url'])
                        : null,
                    child: profile['profile_image_url'] == null
                        ? const Icon(Icons.person, size: 12)
                        : null,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      profile['name'] ?? 'Unknown',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildVerticalShimmer() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 6,
      itemBuilder: (context, index) => Padding(
        padding: const EdgeInsets.only(bottom: 20),
        child: Shimmer.fromColors(
          baseColor: Colors.white.withValues(alpha: 0.05),
          highlightColor: Colors.white.withValues(alpha: 0.1),
          child: Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: const BoxDecoration(
                    color: Colors.white, shape: BoxShape.circle),
              ),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 140,
                    height: 14,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(7)),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    width: 80,
                    height: 10,
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(5)),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildShimmerLoading() {
    return ListView.builder(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      itemCount: 6,
      itemBuilder: (context, index) => Container(
        width: 80,
        margin: const EdgeInsets.only(right: 16),
        child: Shimmer.fromColors(
          baseColor: Colors.white.withValues(alpha: 0.05),
          highlightColor: Colors.white.withValues(alpha: 0.1),
          child: Column(
            children: [
              Container(
                width: 72,
                height: 72,
                decoration: const BoxDecoration(
                    color: Colors.white, shape: BoxShape.circle),
              ),
              const SizedBox(height: 8),
              Container(
                width: 50,
                height: 10,
                decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(5)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildAddStatusButton() {
    if (PocketKidsService.isKidAccount) {
      return const SizedBox.shrink();
    }
    if (widget.isVertical) {
      return InkWell(
        onTap: _openStatusUpload,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 4),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
                color: const Color(0xFFFFFC00).withValues(alpha: 0.3),
                width: 1),
            color: const Color(0xFFFFFC00).withValues(alpha: 0.05),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.add_circle_outline_rounded,
                  color: Color(0xFFFFFC00), size: 18),
              const SizedBox(width: 8),
              Text(
                'Add Vibe',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return GestureDetector(
      onTap: _openStatusUpload,
      onLongPress: _openStatusUpload,
      child: Container(
        width: 80,
        margin: const EdgeInsets.only(right: 16),
        child: Column(
          children: [
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: const Color(0xFFFFFC00).withValues(alpha: 0.85),
                  width: 1.6,
                ),
                color: const Color(0xFF141824),
              ),
              child: const Center(
                child:
                    Icon(Icons.add_rounded, size: 30, color: Color(0xFFFFFC00)),
              ),
            ),
            const SizedBox(height: 5),
            Text(
              'Add Vibe',
              style: GoogleFonts.outfit(
                color: Colors.white.withValues(alpha: 0.85),
                fontSize: 12.0,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusItem(Map<String, dynamic> statusGroup, int index,
      bool isHorizontal, // Added parameter
      {List<Map<String, dynamic>>? listOverride}) {
    final profile = statusGroup['profile'];
    final isOwn = statusGroup['is_own'] ?? false;
    final isGroup = statusGroup['is_group'] ?? false;
    final groupId = profile != null
        ? (profile['id']?.toString() ?? '')
        : (statusGroup['id']?.toString() ?? '');
    final isFullyWatched = statusGroup['is_fully_watched'] == true ||
        _seenGroupIds.contains(groupId);
    final name = profile != null ? (profile['name'] ?? 'Unknown') : 'Unknown';
    final profileImageUrl =
        profile != null ? profile['profile_image_url'] : null;
    final statuses = (statusGroup['statuses'] as List?) ?? [];
    final lastStatus = statuses.isNotEmpty ? statuses.first : null;
    final createdAt = lastStatus != null && lastStatus['created_at'] != null
        ? DateTime.tryParse(lastStatus['created_at'].toString()) ??
            DateTime.now()
        : DateTime.now();
    final timeString = timeago.format(createdAt, locale: 'en_short');
    final activeList =
        listOverride ?? (isHorizontal ? _followingStatuses : _statuses);

    final mediaUrl = lastStatus != null ? lastStatus['media_url'] : null;
    final mediaType = lastStatus != null ? lastStatus['media_type'] : null;
    final thumbnailUrl =
        lastStatus != null ? lastStatus['thumbnail_url'] : null;
    final String? vibePreviewUrl =
        (mediaType == 'video' && thumbnailUrl != null)
            ? thumbnailUrl
            : ((mediaUrl != null && mediaUrl.toString().isNotEmpty)
                ? mediaUrl.toString()
                : null);

    final avatarConfigMap = profile != null && profile['avatar_config'] is Map
        ? Map<String, dynamic>.from(profile['avatar_config'])
        : null;

    final isPresident = statusGroup['is_president'] == true ||
        profile?['is_president'] == true ||
        PocketPresidentService.isPresidentId(groupId);
    final isTutorial = statusGroup['is_tutorial'] == true ||
        profile?['is_tutorial'] == true ||
        PocketTutorialService.isTutorialId(groupId);
    final isRobot = statusGroup['is_robot'] == true ||
        profile?['is_robot'] == true ||
        PocketRobotService.isRobotId(groupId);
    final presidentTitle =
        PocketKidsService.isKidAccount ? 'King Lion' : 'President';

    if (!isHorizontal) {
      return Container(
        margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 4.5),
        decoration: BoxDecoration(
          color: const Color(0xFF131B26).withValues(alpha: 0.7),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.white.withValues(alpha: 0.06),
            width: 1,
          ),
        ),
        child: InkWell(
          onTap: () => _openStatusViewer(index, activeList),
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                _buildAvatarWithRing(
                  profileImageUrl,
                  isPresident ? presidentTitle : name,
                  52,
                  isGroup: isGroup,
                  isWatched: isFullyWatched,
                  vibePreviewUrl: vibePreviewUrl,
                  avatarConfigMap: avatarConfigMap,
                  profile: profile,
                  onTap: () => _openStatusViewer(index, activeList),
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
                              isOwn
                                  ? 'My Vibes'
                                  : (isPresident ? presidentTitle : name),
                              style: GoogleFonts.outfit(
                                color: isFullyWatched
                                    ? Colors.white70
                                    : Colors.white,
                                fontSize: 15.5,
                                fontWeight: FontWeight.w600,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          if (isPresident || isTutorial) ...[
                            const SizedBox(width: 4.5),
                            const Icon(Icons.verified_rounded,
                                color: Color(0xFFFFD700), size: 16),
                          ] else if (isRobot) ...[
                            const SizedBox(width: 4.5),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 5, vertical: 1.5),
                              decoration: BoxDecoration(
                                color: const Color(0xFF06B6D4)
                                    .withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(4),
                                border: Border.all(
                                    color: const Color(0xFF06B6D4)
                                        .withValues(alpha: 0.4),
                                    width: 0.8),
                              ),
                              child: Text('🤖 Robot',
                                  style: GoogleFonts.outfit(
                                      color: const Color(0xFF06B6D4),
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.bold)),
                            ),
                          ],
                        ],
                      ),
                      const SizedBox(height: 2),
                      Text(
                          isGroup
                              ? 'Community Update • $timeString'
                              : (isOwn ? 'Tap to see your vibes' : timeString),
                          style: GoogleFonts.outfit(
                              color: Colors.white.withValues(alpha: 0.45),
                              fontSize: 13.0)),
                    ],
                  ),
                ),
                if (!isOwn)
                  if (!_followingStatuses
                          .any((f) => f['profile']?['id'] == profile?['id']) &&
                      !isGroup)
                    TextButton.icon(
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.white.withValues(alpha: 0.08),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 2),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(16)),
                      ),
                      icon: const Icon(Icons.person_add,
                          color: Color(0xFFFFFC00), size: 14),
                      label: Text('Friend',
                          style: GoogleFonts.outfit(
                              color: const Color(0xFFFFFC00),
                              fontSize: 11,
                              fontWeight: FontWeight.bold)),
                      onPressed: () =>
                          _addFriend(profile?['id']?.toString() ?? ''),
                    )
                  else
                    const Icon(Icons.chevron_right_rounded,
                        color: Colors.white24, size: 20),
              ],
            ),
          ),
        ),
      );
    }

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => _openStatusViewer(index, activeList),
      child: Container(
        width: 80,
        margin: const EdgeInsets.only(right: 16),
        child: Column(
          children: [
            _buildAvatarWithRing(
              profileImageUrl,
              isPresident ? presidentTitle : name,
              72,
              isGroup: isGroup,
              isWatched: isFullyWatched,
              vibePreviewUrl: vibePreviewUrl,
              avatarConfigMap: avatarConfigMap,
              profile: profile,
              onTap: () => _openStatusViewer(index, activeList),
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Flexible(
                  child: Text(
                    isOwn ? 'My Vibes' : (isPresident ? presidentTitle : name),
                    style: GoogleFonts.outfit(
                      color: isFullyWatched ? Colors.white60 : Colors.white,
                      fontSize: 12.5,
                      fontWeight:
                          isFullyWatched ? FontWeight.w400 : FontWeight.w600,
                    ),
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                  ),
                ),
                if (isPresident || isTutorial) ...[
                  const SizedBox(width: 3),
                  const Icon(Icons.verified_rounded,
                      color: Color(0xFFFFD700), size: 12),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAvatarWithRing(
    String? url,
    String name,
    double size, {
    bool isGroup = false,
    bool isWatched = false,
    String? vibePreviewUrl,
    Map<String, dynamic>? avatarConfigMap,
    Map<String, dynamic>? profile,
    VoidCallback? onTap,
  }) {
    final profileId = profile != null
        ? (profile['id']?.toString() ?? profile['user_id']?.toString() ?? '')
        : '';

    VectorAvatarConfig avatarConfig = const VectorAvatarConfig();

    int displayDay = 1;
    // 1. If it's a Pocket Robot, always use their exact dynamic looped level evolution avatar
    if (PocketRobotService.isRobotId(profileId)) {
      final robot = PocketRobotService.getRobotById(profileId) ??
          PocketRobotService.getRobotByLevel(1);
      displayDay = PocketRobotService.getDynamicLevel(robot);
      avatarConfig = VectorAvatarConfig.getEvolutionAvatarForStage(displayDay);
    } else if (profileId == widget.currentProfileId ||
        (profile != null &&
            profile['user_id']?.toString() == widget.currentUserId)) {
      displayDay = _currentUserLevel;
      avatarConfig = VectorAvatarConfig.getEvolutionAvatarForStage(displayDay);
    } else if (avatarConfigMap != null) {
      try {
        final stage = avatarConfigMap['stage'] ??
            avatarConfigMap['learning_day'] ??
            avatarConfigMap['day'] ??
            avatarConfigMap['level'];
        if (stage != null && stage is num && stage > 0) {
          displayDay = stage.toInt();
          avatarConfig =
              VectorAvatarConfig.getEvolutionAvatarForStage(displayDay);
        } else {
          avatarConfig = VectorAvatarConfig.fromMap(avatarConfigMap);
        }
      } catch (_) {
        avatarConfig = const VectorAvatarConfig();
      }
    } else {
      int stage = 1;
      if (profile != null) {
        final st = profile['learning_day'] ??
            profile['learning_stage'] ??
            profile['level'];
        if (st is num && st > 0) {
          stage = st.toInt();
        }
      }
      displayDay = stage;
      avatarConfig = VectorAvatarConfig.getEvolutionAvatarForStage(stage);
    }

    final isPresAvatar = PocketPresidentService.isPresidentId(profileId) ||
        profile?['is_president'] == true;
    final isTutAvatar = PocketTutorialService.isTutorialId(profileId) ||
        profile?['is_tutorial'] == true;

    final Widget avatarInner = Container(
      padding: const EdgeInsets.all(2),
      decoration:
          const BoxDecoration(color: Colors.black, shape: BoxShape.circle),
      child: ClipOval(
        child: isGroup
            ? Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)],
                  ),
                ),
                child: Center(
                  child: Icon(
                    Icons.groups_rounded,
                    color: Colors.white,
                    size: size * 0.5,
                  ),
                ),
              )
            : (isPresAvatar
                ? IgnorePointer(
                    ignoring: true,
                    child: PresidentAvatarWidget(
                      size: size * 0.85,
                      showGlow: false,
                    ),
                  )
                : (isTutAvatar
                    ? IgnorePointer(
                        ignoring: true,
                        child: TeacherAvatarWidget(
                          size: size * 0.85,
                          showGlow: false,
                        ),
                      )
                    : IgnorePointer(
                        ignoring: true,
                        child: VectorAvatarWidget(
                          config: avatarConfig,
                          size: size * 0.85,
                          showAura: false,
                          useFlame: true,
                        ),
                      ))),
      ),
    );

    Widget ringWidget;
    if (isPresAvatar || isTutAvatar) {
      ringWidget = Container(
        width: size,
        height: size,
        padding: const EdgeInsets.all(2.5),
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: SweepGradient(
            colors: [
              Color(0xFFFFD700), // Gold
              Color(0xFFFFA500), // Amber
              Color(0xFFFFE082), // Light Gold
              Color(0xFFFFD700),
            ],
          ),
        ),
        child: avatarInner,
      );
    } else if (isWatched) {
      ringWidget = Container(
        width: size,
        height: size,
        padding: const EdgeInsets.all(2.5),
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: LinearGradient(
            colors: [
              Color(0xFF475569),
              Color(0xFF334155)
            ], // Dimmed sleek slate gray for viewed
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: avatarInner,
      );
    } else {
      ringWidget = AnimatedBuilder(
        animation: _vibeAuraController,
        builder: (context, child) {
          final animVal = _vibeAuraController.value;
          return Container(
            width: size,
            height: size,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: isGroup
                  ? SweepGradient(
                      colors: const [
                        Color(0xFF833AB4), // Purple
                        Color(0xFFF77737), // Orange
                        Color(0xFFFCAF45), // Yellow
                        Color(0xFFE1306C), // Magenta
                        Color(0xFF833AB4), // Purple loop
                      ],
                      transform: GradientRotation(animVal * 2 * math.pi),
                    )
                  : SweepGradient(
                      colors: const [
                        Color(0xFFFFFC00), // Vibrant Yellow
                        Color(0xFFFF8906), // Vivid Orange
                        Color(0xFFFF2E93), // Neon Pink/Rose
                        Color(0xFFFFFC00), // Yellow loop
                      ],
                      transform: GradientRotation(animVal * 2 * math.pi),
                    ),
            ),
            child: child,
          );
        },
        child: avatarInner,
      );
    }

    final Widget fullAvatarWidget =
        (!isGroup && !isPresAvatar && !isTutAvatar && size >= 50)
        ? Stack(
            clipBehavior: Clip.none,
            alignment: Alignment.center,
            children: [
              ringWidget,
              Positioned(
                bottom: -2,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F141C),
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: const Color(0xFFFF8906),
                      width: 0.9,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.5),
                        blurRadius: 3,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Text(
                    'D$displayDay',
                    style: GoogleFonts.outfit(
                      color: const Color(0xFFFFFC00),
                      fontSize: 8.5,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
              ),
            ],
          )
        : ringWidget;

    if (onTap != null) {
      return GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: fullAvatarWidget,
      );
    }
    return fullAvatarWidget;
  }
}

class StatusViewerWrapper extends StatefulWidget {
  final List<Map<String, dynamic>> allStatusGroups;
  final int initialGroupIndex;
  final String currentUserId;
  final String currentProfileId;
  final bool isFromGroup;
  final ValueChanged<String>? onGroupWatched;

  const StatusViewerWrapper({
    super.key,
    required this.allStatusGroups,
    required this.initialGroupIndex,
    required this.currentUserId,
    required this.currentProfileId,
    this.isFromGroup = false,
    this.onGroupWatched,
  });

  @override
  State<StatusViewerWrapper> createState() => _StatusViewerWrapperState();
}

class _StatusViewerWrapperState extends State<StatusViewerWrapper> {
  late int _currentGroupIndex;
  late List<Map<String, dynamic>> _groups;
  bool _showingAd = false;
  int _groupsWatchedSinceAd = 0;
  bool _isSubscribed = false;

  @override
  void initState() {
    super.initState();
    _groups = List<Map<String, dynamic>>.from(widget.allStatusGroups);
    _currentGroupIndex = widget.initialGroupIndex;
    _injectRobotDailyEnglishPhraseVibe();
    if (_currentGroupIndex >= 0 && _currentGroupIndex < _groups.length) {
      final grp = _groups[_currentGroupIndex];
      final gId =
          grp['profile']?['id']?.toString() ?? grp['id']?.toString() ?? '';
      final uId = grp['profile']?['user_id']?.toString();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        widget.onGroupWatched?.call(gId);
        if (uId != null && uId.isNotEmpty && uId != gId) {
          widget.onGroupWatched?.call(uId);
        }
      });
    }
    _checkVipStatus();
    _preloadAdjacentGroups();
    // ⚡ Preload story ad upfront immediately upon entering Vibes story viewer!
    PocketAdMobService.instance.isUserVip().then((vip) {
      if (!vip) {
        PocketAdPreloadManager.instance
            .preloadForPlacement(PocketAdPlacement.vibes);
      }
    });
  }

  Future<void> _injectRobotDailyEnglishPhraseVibe() async {
    await PocketReelsContentEngine.init();
    final deck = PocketReelsContentEngine.getVibesUnseenDeck(slotOffset: 1);
    if (deck == null || deck.phrases.isEmpty) return;

    final robots = PocketRobotService.getAllRobots();
    final robot = robots.isNotEmpty
        ? robots[DateTime.now().minute % robots.length]
        : null;
    final robotId = robot?.id ?? 'robot_aria_mentor';
    final robotName = robot?.name ?? 'Aria Mentor';
    final robotAvatar = robot?.avatarUrl ?? '';

    final now = DateTime.now();
    final robotPhraseGroup = <String, dynamic>{
      'id': 'vibe_phrases_grp_${deck.id}',
      'is_robot': true,
      'profile': {
        'id': robotId,
        'user_id': robotId,
        'name': robotName,
        'profile_image_url': robotAvatar,
        'level': 24,
        'learning_day': 24,
        'is_robot': true,
      },
      'statuses': [
        {
          'id': 'vibe_phrases_${deck.id}',
          'media_type': 'text',
          'media_url': '',
          'caption': deck.word,
          'created_at': now.toIso8601String(),
          'expires_at': now.add(const Duration(hours: 12)).toIso8601String(),
          'profile_id': robotId,
          'is_active': true,
          'is_robot': true,
          'metadata': {
            'item_type': 'daily_english_phrases',
            'deck_id': deck.id,
            'deck_title': deck.word,
            'phrases': deck.phrases,
            'hide_caption': true,
          },
          'profile': {
            'id': robotId,
            'name': robotName,
            'profile_image_url': robotAvatar,
            'level': 24,
            'learning_day': 24,
            'is_robot': true,
          },
        }
      ],
    };

    if (mounted) {
      setState(() {
        final insertIdx = math.min(_currentGroupIndex + 1, _groups.length);
        _groups.insert(insertIdx, robotPhraseGroup);
      });
    }
  }

  Future<void> _checkVipStatus() async {
    final vip = await PocketAdMobService.instance.isUserVip();
    final sub = await PocketAdService().isUserSubscribed();
    if (mounted) setState(() => _isSubscribed = vip || sub);
  }

  void _preloadAdjacentGroups() {
    // Pre-cache images/videos for next and previous groups
    if (_currentGroupIndex < _groups.length - 1) {
      _preCacheFirstStatusOfGroup(_currentGroupIndex + 1);
    }
    if (_currentGroupIndex > 0) {
      _preCacheFirstStatusOfGroup(_currentGroupIndex - 1);
    }
  }

  void _preCacheFirstStatusOfGroup(int index) {
    try {
      final statuses = _groups[index]['statuses'] as List;
      if (statuses.isNotEmpty) {
        final firstStatus = statuses.first;
        if (firstStatus['media_type'] == 'image') {
          precacheImage(
              CachedNetworkImageProvider(firstStatus['media_url']), context);
        } else if (firstStatus['media_type'] == 'video') {
          // Warm up the video by initializing it in background
          final controller = VideoPlayerController.networkUrl(
              Uri.parse(firstStatus['media_url']));
          controller.initialize().then((_) {
            // Once initialized, it's in the underlying OS cache for this URL
            controller.dispose();
          });
        }
      }
    } catch (e) {
      debugPrint('Pre-cache error: $e');
    }
  }

  void _goToNextGroup() {
    _groupsWatchedSinceAd++;

    // Insert clean story ad after watching 2 status groups (bypassed if VIP)
    // ⚡ ZERO-LAG & NO BLANK SCREEN:
    // Only pause to show an ad IF an ad is ALREADY preloaded & instantly ready!
    // If not ready, do NOT show an empty "Next Vibe" waiting screen - seamlessly show the next story
    // and trigger background preloading for the next slot!
    if (!_isSubscribed && _groupsWatchedSinceAd >= 2 && !_showingAd) {
      final bool hasAdReady = PocketAdPreloadManager.instance
          .hasPreloadedAd(PocketAdPlacement.vibes);
      if (hasAdReady) {
        setState(() {
          _showingAd = true;
          _groupsWatchedSinceAd = 0;
        });
        // Preload next story ad in background while this one renders
        PocketAdPreloadManager.instance
            .preloadForPlacement(PocketAdPlacement.vibes);
        return;
      } else {
        // Preload in background so it's ready next time, but do not interrupt the story experience!
        PocketAdPreloadManager.instance
            .preloadForPlacement(PocketAdPlacement.vibes);
      }
    }

    if (_currentGroupIndex < _groups.length - 1) {
      setState(() {
        _showingAd = false;
        _currentGroupIndex++;
      });
      final grp = _groups[_currentGroupIndex];
      final gId =
          grp['profile']?['id']?.toString() ?? grp['id']?.toString() ?? '';
      final uId = grp['profile']?['user_id']?.toString();
      widget.onGroupWatched?.call(gId);
      if (uId != null && uId.isNotEmpty && uId != gId) {
        widget.onGroupWatched?.call(uId);
      }
      _preloadAdjacentGroups();
    } else {
      Navigator.pop(context);
    }
  }

  void _goToPreviousGroup() {
    if (_showingAd) {
      setState(() => _showingAd = false);
      return;
    }

    if (_currentGroupIndex > 0) {
      setState(() {
        _currentGroupIndex--;
      });
      _preloadAdjacentGroups();
    } else {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_showingAd) {
      return PocketVibesStoryAdWidget(
        onNext: () {
          // Preload next story ad in background
          PocketAdPreloadManager.instance
              .preloadForPlacement(PocketAdPlacement.vibes);
          if (_currentGroupIndex < _groups.length - 1) {
            setState(() {
              _showingAd = false;
              _currentGroupIndex++;
            });
            _preloadAdjacentGroups();
          } else {
            Navigator.pop(context);
          }
        },
        onPrevious: () {
          setState(() => _showingAd = false);
        },
      );
    }

    return StatusViewerScreen(
      key: ValueKey(_currentGroupIndex),
      statusGroup: _groups[_currentGroupIndex],
      currentUserId: widget.currentUserId,
      currentProfileId: widget.currentProfileId,
      onNextGroup: _goToNextGroup,
      onPreviousGroup: _goToPreviousGroup,
    );
  }
}

class StatusViewerScreen extends StatefulWidget {
  final Map<String, dynamic> statusGroup;
  final String currentUserId;
  final String currentProfileId;
  final VoidCallback onNextGroup;
  final VoidCallback onPreviousGroup;

  const StatusViewerScreen({
    super.key,
    required this.statusGroup,
    required this.currentUserId,
    required this.currentProfileId,
    required this.onNextGroup,
    required this.onPreviousGroup,
  });

  @override
  State<StatusViewerScreen> createState() => _StatusViewerScreenState();
}

class _StatusViewerScreenState extends State<StatusViewerScreen>
    with TickerProviderStateMixin {
  int _currentIndex = 0;
  late AnimationController _progressController;
  late AnimationController _transitionController;
  final supabase = Supabase.instance.client;

  VideoPlayerController? _currentVideoController;
  VideoPlayerController? _preloadedVideoController;
  bool _isPreloadedVideoReady = false;
  bool _isCurrentVideoReady = false;
  bool _isPaused = false;
  double _dragPosition = 0.0;

  int _currentViewCount = 0;
  List<Map<String, dynamic>> _currentViewers = [];
  bool _isLiked = false;
  int _likeCount = 0;
  bool _isAuthorMate = true;
  bool _isMateRequestSent = false;
  int _currentUserLevel = 1;
  FlutterTts? _vibeTts;

  Future<void> _speakVibeText(String text) async {
    try {
      _vibeTts ??= FlutterTts();
      await _vibeTts!.setLanguage("en-US");
      await _vibeTts!.setSpeechRate(0.48);
      await _vibeTts!.setPitch(1.0);
      await _vibeTts!.speak(text);
    } catch (e) {
      debugPrint('Vibe TTS Error: $e');
    }
  }

  Future<void> _speakFullDialogue(String q, String a) async {
    try {
      _vibeTts ??= FlutterTts();
      await _vibeTts!.setLanguage("en-US");
      await _vibeTts!.setSpeechRate(0.46);
      await _vibeTts!.setPitch(1.0);
      await _vibeTts!.speak('$q. ... $a');
    } catch (e) {
      debugPrint('Vibe TTS Dialogue Error: $e');
    }
  }

  Widget _buildViewerAvatar(Map<String, dynamic>? profile,
      {double size = 36.0}) {
    final profileId = profile != null
        ? (profile['id']?.toString() ?? profile['user_id']?.toString() ?? '')
        : '';

    final isPresAvatar = PocketPresidentService.isPresidentId(profileId) ||
        profile?['is_president'] == true;
    final isTutAvatar = PocketTutorialService.isTutorialId(profileId) ||
        profile?['is_tutorial'] == true;

    if (isPresAvatar) {
      return Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: const Color(0xFFFFD700), width: 1.5),
        ),
        child: ClipOval(
          child: PresidentAvatarWidget(size: size * 0.85, showGlow: false),
        ),
      );
    }

    if (isTutAvatar) {
      return TeacherAvatarWidget(size: size);
    }

    if (widget.statusGroup['is_group'] == true) {
      return Container(
        width: size,
        height: size,
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient:
              LinearGradient(colors: [Color(0xFF4F46E5), Color(0xFF7C3AED)]),
        ),
        child: Center(
          child:
              Icon(Icons.groups_rounded, color: Colors.white, size: size * 0.5),
        ),
      );
    }

    VectorAvatarConfig avatarConfig = const VectorAvatarConfig();
    int displayDay = 1;

    if (PocketRobotService.isRobotId(profileId)) {
      final robot = PocketRobotService.getRobotById(profileId) ??
          PocketRobotService.getRobotByLevel(1);
      displayDay = PocketRobotService.getDynamicLevel(robot);
      avatarConfig = VectorAvatarConfig.getEvolutionAvatarForStage(displayDay);
    } else if (profileId == widget.currentProfileId ||
        (profile != null &&
            profile['user_id']?.toString() == widget.currentUserId)) {
      displayDay = _currentUserLevel;
      avatarConfig = VectorAvatarConfig.getEvolutionAvatarForStage(displayDay);
    } else if (profile?['avatar_config'] != null) {
      try {
        final avatarConfigMap =
            Map<String, dynamic>.from(profile!['avatar_config']);
        final stage = avatarConfigMap['stage'] ??
            avatarConfigMap['learning_day'] ??
            avatarConfigMap['day'] ??
            avatarConfigMap['level'];
        if (stage != null && stage is num && stage > 0) {
          displayDay = stage.toInt();
          avatarConfig =
              VectorAvatarConfig.getEvolutionAvatarForStage(displayDay);
        } else {
          avatarConfig = VectorAvatarConfig.fromMap(avatarConfigMap);
        }
      } catch (_) {
        avatarConfig = const VectorAvatarConfig();
      }
    } else {
      int stage = 1;
      if (profile != null) {
        final st = profile['learning_day'] ??
            profile['learning_stage'] ??
            profile['level'];
        if (st is num && st > 0) {
          stage = st.toInt();
        }
      }
      displayDay = stage;
      avatarConfig = VectorAvatarConfig.getEvolutionAvatarForStage(stage);
    }

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFFFFC00), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFF8906).withValues(alpha: 0.35),
            blurRadius: 6,
          ),
        ],
      ),
      child: ClipOval(
        child: VectorAvatarWidget(
          config: avatarConfig,
          size: size * 0.85,
          showAura: true,
          useFlame: true,
        ),
      ),
    );
  }

  final TextEditingController _replyController = TextEditingController();
  final FocusNode _replyFocusNode = FocusNode();
  bool _showEmojiPicker = false;

  final List<_VibeReactionBurst> _reactionBursts = [];

  void _spawnFloatingReaction(String emoji) {
    HapticFeedback.mediumImpact();
    final randomX = 0.15 + (math.Random().nextDouble() * 0.7);
    final burst = _VibeReactionBurst(
      id: UniqueKey().toString(),
      emoji: emoji,
      normalizedX: randomX,
    );
    if (mounted) {
      setState(() {
        _reactionBursts.add(burst);
      });
    }
    Future.delayed(const Duration(milliseconds: 1400), () {
      if (mounted) {
        setState(() {
          _reactionBursts.removeWhere((b) => b.id == burst.id);
        });
      }
    });
  }

  void _onTapQuickReaction(String emoji) {
    _spawnFloatingReaction(emoji);
    _replyController.text = emoji;
    if (mounted) {
      setState(() => _showEmojiPicker = false);
    }
    _sendReply();
  }

  Future<void> _checkMateStatus() async {
    final statuses = widget.statusGroup['statuses'] as List;
    if (_currentIndex < statuses.length) {
      final status = statuses[_currentIndex];
      final authorUserId = status['user_id']?.toString() ??
          widget.statusGroup['profile']?['user_id']?.toString() ??
          '';
      if (authorUserId.isNotEmpty && authorUserId != widget.currentUserId) {
        final isMate =
            await PocketMateService.isMate(widget.currentUserId, authorUserId);
        final prefs = await SharedPreferences.getInstance();
        final sentList =
            prefs.getStringList('sent_mate_requests_${widget.currentUserId}') ??
                [];
        if (mounted) {
          setState(() {
            _isAuthorMate = isMate;
            _isMateRequestSent = sentList.contains(authorUserId);
          });
        }
      } else {
        if (mounted) {
          setState(() {
            _isAuthorMate = true;
          });
        }
      }
    }
  }

  Future<void> _sendAddMateFromStatus() async {
    final statuses = widget.statusGroup['statuses'] as List;
    if (_currentIndex >= statuses.length) return;
    final status = statuses[_currentIndex];
    final authorUserId = status['user_id']?.toString() ??
        widget.statusGroup['profile']?['user_id']?.toString() ??
        '';
    if (authorUserId.isEmpty || authorUserId == widget.currentUserId) return;

    final name = status['profile']?['name'] ??
        widget.statusGroup['profile']?['name'] ??
        'Mate';
    setState(() => _isMateRequestSent = true);

    await PocketMateService.sendMateRequest(
      senderId: widget.currentUserId,
      receiverId: authorUserId,
      contextType: 'vibe_public',
      message: 'Saw your Vibe and wants to connect as your Pocket Mate!',
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Friend request sent to $name! 🌟'),
          backgroundColor: const Color(0xFFFFFC00),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    );
    _transitionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    _replyFocusNode.addListener(() {
      if (_replyFocusNode.hasFocus) {
        if (!_isPaused) _togglePause();
      }
    });

    _replyController.addListener(() {
      if (mounted) setState(() {});
    });

    SharedPreferences.getInstance().then((prefs) {
      final day = prefs.getInt('learning_day_${widget.currentUserId}') ?? 1;
      if (mounted) setState(() => _currentUserLevel = day.clamp(1, 90));
    });

    _initializeViewer();
  }

  Future<void> _initializeViewer() async {
    await _loadWatchProgress();
    _startCurrentStatus();
  }

  Future<void> _saveWatchProgress() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final targetProfileId =
          widget.statusGroup['profile']?['id']?.toString() ??
              widget.statusGroup['id']?.toString() ??
              '';
      if (targetProfileId.isEmpty) return;
      final key = 'status_progress_${widget.currentUserId}_$targetProfileId';
      await prefs.setInt(key, _currentIndex);
    } catch (e) {
      debugPrint('Error saving watch progress: $e');
    }
  }

  Future<void> _loadWatchProgress() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final targetProfileId =
          widget.statusGroup['profile']?['id']?.toString() ??
              widget.statusGroup['id']?.toString() ??
              '';
      if (targetProfileId.isEmpty) return;
      final key = 'status_progress_${widget.currentUserId}_$targetProfileId';
      final savedIndex = prefs.getInt(key);
      if (savedIndex != null) {
        final statuses = widget.statusGroup['statuses'] as List?;
        if (statuses != null && savedIndex < statuses.length) {
          if (mounted) {
            setState(() {
              _currentIndex = savedIndex;
            });
          }
        }
      }
    } catch (e) {
      debugPrint('Error loading watch progress: $e');
    }
  }

  @override
  void dispose() {
    _preloadedVideoController?.dispose();
    _progressController.dispose();
    _transitionController.dispose();
    _currentVideoController?.dispose();
    _replyController.dispose();
    _replyFocusNode.dispose();
    PocketGameAudioService.instance.stop();
    _vibeTts?.stop();
    super.dispose();
  }

  bool _isUuid(String id) {
    return RegExp(
            r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$')
        .hasMatch(id);
  }

  void _showPresidentFeedbackBottomSheet(BuildContext context) {
    final TextEditingController feedbackCtrl = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          padding: EdgeInsets.only(
            left: 20,
            right: 20,
            top: 20,
            bottom: MediaQuery.of(ctx).viewInsets.bottom + 24,
          ),
          decoration: const BoxDecoration(
            color: Color(0xFF18181B),
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Container(
                    width: 38,
                    height: 38,
                    decoration: const BoxDecoration(
                      color: Color(0xFFFFD700),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.account_balance_rounded,
                        color: Colors.black, size: 22),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Presidential Citizen Feedback 🏛️',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Help us improve app quality & English learning experience',
                          style: GoogleFonts.inter(
                            color: Colors.white60,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              TextField(
                controller: feedbackCtrl,
                maxLines: 4,
                autofocus: true,
                style: const TextStyle(color: Colors.white, fontSize: 14),
                decoration: InputDecoration(
                  hintText:
                      'Share your feedback, report an issue, or suggest improvements...',
                  hintStyle:
                      const TextStyle(color: Colors.white38, fontSize: 13),
                  filled: true,
                  fillColor: const Color(0xFF27272A),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide.none,
                  ),
                  contentPadding: const EdgeInsets.all(16),
                ),
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFD700),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 0,
                  ),
                  onPressed: () async {
                    final text = feedbackCtrl.text.trim();
                    if (text.isEmpty) return;
                    Navigator.pop(ctx);
                    await PocketPresidentService.submitCitizenFeedback(
                      userId: widget.currentUserId,
                      feedback: text,
                    );
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text(
                            '✨ Thank you! Your feedback has been sent directly to The President.',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          backgroundColor: Color(0xFF10B981),
                          duration: Duration(seconds: 3),
                        ),
                      );
                      if (_isPaused) _togglePause();
                    }
                  },
                  child: Text(
                    'Submit Feedback ✍️',
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    ).then((_) {
      if (mounted && _isPaused) _togglePause();
    });
  }

  Future<void> _loadLikeStatus(String statusId) async {
    if (!_isUuid(statusId)) {
      try {
        final prefs = await SharedPreferences.getInstance();
        final liked = prefs.getBool(
                'vibe_local_liked_${statusId}_${widget.currentUserId}') ??
            false;
        final count = prefs.getInt('vibe_local_likes_$statusId') ?? 14;
        if (mounted) {
          setState(() {
            _isLiked = liked;
            _likeCount = count;
          });
        }
      } catch (e) {
        debugPrint('Error loading local like status: $e');
      }
      return;
    }

    try {
      final response = await supabase
          .from('status_likes')
          .select()
          .eq('status_id', statusId)
          .eq('user_id', widget.currentUserId)
          .maybeSingle();

      final likesCount = await supabase
          .from('status_likes')
          .select()
          .eq('status_id', statusId)
          .count(CountOption.exact);

      if (mounted) {
        setState(() {
          _isLiked = response != null;
          _likeCount = likesCount.count;
        });
      }
    } catch (e) {
      debugPrint('Error loading like status: $e');
    }
  }

  Future<void> _toggleLike(String statusId) async {
    if (!_isUuid(statusId)) {
      try {
        final prefs = await SharedPreferences.getInstance();
        final newLiked = !_isLiked;
        final newCount = (_likeCount + (newLiked ? 1 : -1)).clamp(0, 999999);
        await prefs.setBool(
            'vibe_local_liked_${statusId}_${widget.currentUserId}', newLiked);
        await prefs.setInt('vibe_local_likes_$statusId', newCount);
        if (mounted) {
          setState(() {
            _isLiked = newLiked;
            _likeCount = newCount;
          });
        }
      } catch (e) {
        debugPrint('Error toggling local like: $e');
      }
      return;
    }

    try {
      if (_isLiked) {
        await supabase
            .from('status_likes')
            .delete()
            .eq('status_id', statusId)
            .eq('user_id', widget.currentUserId);
      } else {
        await supabase.from('status_likes').insert({
          'status_id': statusId,
          'user_id': widget.currentUserId,
          'profile_id': widget.currentProfileId,
        });

        // 🔔 Dispatch in-app notification for vibe like
        try {
          final statuses = widget.statusGroup['statuses'] as List;
          final status = statuses[_currentIndex];
          final ownerId = status['user_id']?.toString() ??
              status['profile']?['user_id']?.toString();
          if (ownerId != null &&
              ownerId.isNotEmpty &&
              ownerId != widget.currentUserId) {
            final senderProfile = await supabase
                .from('profile')
                .select('name')
                .eq('user_id', widget.currentUserId)
                .maybeSingle();
            final senderName = senderProfile?['name'] ?? 'A mate';
            await supabase.from('notifications').insert({
              'user_id': ownerId,
              'sender_id': widget.currentUserId,
              'type': 'vibe_like',
              'title': 'Vibe Liked ❤️',
              'message': '$senderName liked your Vibe!',
            });
          }
        } catch (_) {}
      }

      if (mounted) {
        setState(() {
          _isLiked = !_isLiked;
          _likeCount += _isLiked ? 1 : -1;
        });
      }
    } catch (e) {
      debugPrint('Error toggling like: $e');
    }
  }

  Future<void> _sendReply() async {
    final text = _replyController.text.trim();
    if (text.isEmpty) return;

    final statuses = widget.statusGroup['statuses'] as List;
    final status = statuses[_currentIndex];
    final profile = status['profile'] ??
        widget.statusGroup['profile'] ??
        widget.statusGroup;

    // Robustly determine the real receiver auth user_id
    String receiverUserId = '';
    if (status['user_id'] != null && status['user_id'].toString().isNotEmpty) {
      receiverUserId = status['user_id'].toString();
    }
    if (receiverUserId.isEmpty &&
        status['profile'] is Map &&
        status['profile']['user_id'] != null) {
      receiverUserId = status['profile']['user_id'].toString();
    }
    if (receiverUserId.isEmpty &&
        widget.statusGroup['profile'] is Map &&
        widget.statusGroup['profile']['user_id'] != null) {
      receiverUserId = widget.statusGroup['profile']['user_id'].toString();
    }
    if (receiverUserId.isEmpty &&
        status['thought'] is Map &&
        status['thought']['user_id'] != null) {
      receiverUserId = status['thought']['user_id'].toString();
    }
    if (receiverUserId.isEmpty) {
      final pid = status['profile_id']?.toString() ??
          (status['profile'] is Map
              ? status['profile']['id']?.toString()
              : null) ??
          (widget.statusGroup['profile'] is Map
              ? widget.statusGroup['profile']['id']?.toString()
              : null);
      if (pid != null && pid.isNotEmpty) {
        if (PocketRobotService.isRobotId(pid) ||
            PocketPresidentService.isPresidentId(pid)) {
          receiverUserId = pid;
        } else {
          try {
            final pRow = await supabase
                .from('profile')
                .select('user_id')
                .eq('id', pid)
                .maybeSingle();
            if (pRow != null && pRow['user_id'] != null) {
              receiverUserId = pRow['user_id'].toString();
            }
          } catch (_) {}
        }
      }
    }

    if (receiverUserId.isEmpty || receiverUserId == widget.currentUserId)
      return;

    try {
      final originalText = text;
      _replyController.clear();
      _replyFocusNode.unfocus();
      HapticFeedback.lightImpact();

      final authorName = profile?['name'] ?? 'User';
      final vibeReplySummary = 'Replied to Vibe: "$originalText"';
      final nowIso = DateTime.now().toIso8601String();

      final areMates =
          await PocketMateService.isMate(widget.currentUserId, receiverUserId);

      // 1. Always record the message in Supabase messages table
      try {
        await supabase.from('messages').insert({
          'sender_id': widget.currentUserId,
          'receiver_id': receiverUserId,
          'message_text': vibeReplySummary,
          'message_type': 'text',
          'metadata': {
            'replied_to_status_id': status['id'],
            'status_media_url': status['media_url'],
            'status_media_type': status['media_type'],
            'reply_type': 'status_reply',
            'status_caption': status['caption'],
            'user_reply': originalText,
            'is_request': !areMates,
          }
        });
      } catch (msgErr) {
        debugPrint('Error inserting vibe reply message: $msgErr');
      }

      // 2. Always update or create the conversation record so it appears in Chat List for both users (WhatsApp-style)
      try {
        final existingConv = await supabase
            .from('conversations')
            .select('id, unread_count')
            .or('and(user1_id.eq.${widget.currentUserId},user2_id.eq.$receiverUserId),and(user1_id.eq.$receiverUserId,user2_id.eq.${widget.currentUserId})')
            .maybeSingle();

        if (existingConv != null) {
          await supabase.from('conversations').update({
            'last_message': vibeReplySummary,
            'last_message_time': nowIso,
            'last_sender_id': widget.currentUserId,
            'unread_count': (existingConv['unread_count'] ?? 0) + 1,
            'updated_at': nowIso,
          }).eq('id', existingConv['id']);
        } else {
          await supabase.from('conversations').insert({
            'user1_id': widget.currentUserId,
            'user2_id': receiverUserId,
            'last_message': vibeReplySummary,
            'last_message_time': nowIso,
            'last_sender_id': widget.currentUserId,
            'unread_count': 1,
            'updated_at': nowIso,
            'is_group': false,
          });
        }
      } catch (convErr) {
        debugPrint('Error updating conversation for vibe reply: $convErr');
      }

      // 3. Dispatch in-app notification for vibe reply
      try {
        final senderProfile = await supabase
            .from('profile')
            .select('name')
            .eq('user_id', widget.currentUserId)
            .maybeSingle();
        final senderName = senderProfile?['name'] ?? 'A mate';
        await supabase.from('notifications').insert({
          'user_id': receiverUserId,
          'sender_id': widget.currentUserId,
          'type': 'vibe_reply',
          'title': 'New Vibe Reply 💬',
          'message': '$senderName replied to your Vibe: "$originalText"',
        });
      } catch (notifErr) {
        debugPrint('Error inserting vibe reply notification: $notifErr');
      }

      // 4. Target-specific handlers
      if (PocketRobotService.isRobotId(receiverUserId)) {
        await PocketRobotService.handleUserStatusReply(
          userId: widget.currentUserId,
          robotId: receiverUserId,
          userReply: originalText,
          statusId: status['id']?.toString() ?? '',
          statusMediaUrl: status['media_url']?.toString(),
          statusMediaType: status['media_type']?.toString(),
          statusCaption: status['caption']?.toString(),
        );
      } else if (PocketPresidentService.isPresidentId(receiverUserId)) {
        if (status['is_feedback_vibe'] == true ||
            status['id'] == 'pres_vibe_feedback_prompt') {
          await PocketPresidentService.submitCitizenFeedback(
            userId: widget.currentUserId,
            feedback: originalText,
          );
        } else {
          await PocketPresidentService.sendUserMessageToPresident(
            userId: widget.currentUserId,
            messageText: vibeReplySummary,
            messageType: 'text',
            metadata: {
              'reply_type': 'status_reply',
              'replied_to_status_id': status['id'],
              'status_media_url': status['media_url'],
              'status_media_type': status['media_type'],
              'status_caption': status['caption'],
              'user_reply': originalText,
            },
          );
        }
      } else if (!areMates) {
        // Non-Mates: also send mate request
        await PocketMateService.sendMateRequest(
          senderId: widget.currentUserId,
          receiverId: receiverUserId,
          contextType: 'vibe_reply',
          message: vibeReplySummary,
        );
        setState(() => _isMateRequestSent = true);
      }

      // Award interactive activity score
      try {
        await PocketFortressDefenseService.recordActivityPoints('group_chat');
      } catch (_) {}

      if (mounted) {
        if (_isPaused) _togglePause();

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                const Icon(Icons.check_circle_rounded,
                    color: Colors.white, size: 16),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    areMates
                        ? 'Reply sent to $authorName!'
                        : 'Reply sent as Message Request to $authorName! 📩',
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
            backgroundColor:
                areMates ? const Color(0xFF10B981) : const Color(0xFF6366F1),
            duration: const Duration(seconds: 2),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      debugPrint('Error sending status reply: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to send reply')),
        );
      }
    }
  }

  Future<void> _startCurrentStatus() async {
    final statuses = widget.statusGroup['statuses'] as List;
    if (_currentIndex >= statuses.length) return;

    final status = statuses[_currentIndex];

    // If we have a preloaded video for this status, use it
    if (status['media_type'] == 'video' &&
        _preloadedVideoController != null &&
        _isPreloadedVideoReady) {
      await _currentVideoController?.dispose();
      _currentVideoController = _preloadedVideoController;
      _isCurrentVideoReady = true;
      _preloadedVideoController = null;
      _isPreloadedVideoReady = false;
    } else {
      // Normal initialization
      await _currentVideoController?.dispose();
      _currentVideoController = null;
      _isCurrentVideoReady = false;

      if (status['media_type'] == 'video') {
        final videoUrl = status['media_url']?.toString() ?? '';
        if (videoUrl.isNotEmpty) {
          try {
            // Check local disk cache for instant zero-buffering playback at original heavy clarity
            final fileInfo =
                await DefaultCacheManager().getFileFromCache(videoUrl);
            if (fileInfo != null && await fileInfo.file.exists()) {
              _currentVideoController =
                  VideoPlayerController.file(fileInfo.file);
            } else {
              _currentVideoController = VideoPlayerController.networkUrl(
                Uri.parse(videoUrl),
              );
              // Asynchronously download into local cache for repeated views
              unawaited(DefaultCacheManager()
                  .downloadFile(videoUrl)
                  .then((_) {}, onError: (e) {
                debugPrint('Background video cache error: $e');
              }));
            }
            await _currentVideoController!.initialize();
            if (mounted) {
              setState(() {
                _isCurrentVideoReady = true;
              });
            }
          } catch (e) {
            debugPrint('Video stream error: $e');
          }
        }
      }
    }

    _progressController.reset();

    // 🎵 Play BGM for vibes: ONLY Robots and President have background music! (User Audio Directive: Humans stories must NOT play background music)
    if (status['media_type'] != 'video') {
      final rawMeta = status['metadata'];
      final meta = rawMeta is Map ? rawMeta : {};
      final targetProfileId =
          widget.statusGroup['profile']?['id']?.toString() ??
              widget.statusGroup['id']?.toString() ??
              '';
      final userId = (status['user_id'] ??
              status['userId'] ??
              widget.statusGroup['user_id'] ??
              targetProfileId)
          .toString();
      final isRobot = PocketRobotService.isRobotId(userId) ||
          PocketRobotService.isRobotId(targetProfileId) ||
          widget.statusGroup['is_robot'] == true ||
          widget.statusGroup['profile']?['is_robot'] == true ||
          meta['is_robot'] == true;
      final isPresident = PocketPresidentService.isPresidentId(userId) ||
          PocketPresidentService.isPresidentId(targetProfileId) ||
          widget.statusGroup['is_president'] == true ||
          widget.statusGroup['profile']?['is_president'] == true ||
          meta['is_president'] == true;

      if (isRobot || isPresident) {
        PocketGameAudioService.instance.playNextShuffleTrack(mood: 'happy');
      } else {
        // Strictly NO background music for human stories
        PocketGameAudioService.instance.stop();
      }
    } else {
      PocketGameAudioService.instance.stop();
    }

    if (status['media_type'] == 'video' && _currentVideoController != null) {
      await _currentVideoController!.play();
      final duration = _currentVideoController!.value.duration;
      _progressController.duration = duration;
      _progressController.forward(from: 0);
      _currentVideoController!.addListener(_onVideoProgress);
    } else {
      final duration = status['duration'] ?? 5;
      _progressController.duration = Duration(seconds: duration);
      _progressController.forward(from: 0);
    }

    _progressController.addListener(_onProgressUpdate);

    unawaited(Future.wait([
      _markStatusAsViewed(status['id']),
      _loadViewCount(status['id'],
          createdAtStr: status['created_at']?.toString()),
      _loadLikeStatus(status['id']),
      _checkMateStatus(),
    ]));

    // 🤖 Robot Social Simulation: robots view user's status and send encouraging replies
    final authorUserId = status['user_id']?.toString() ??
        widget.statusGroup['profile']?['user_id']?.toString();
    if (authorUserId == widget.currentUserId) {
      PocketRobotService.simulateRobotVibeReplies(
        userId: widget.currentUserId,
        statusId: status['id']?.toString() ?? '',
        statusCaption: status['caption']?.toString(),
      );
    }

    // Preload next status
    _preloadNextStatus();
  }

  Future<void> _preloadNextStatus() async {
    final statuses = widget.statusGroup['statuses'] as List;

    // Clean up existing preloaded video
    await _preloadedVideoController?.dispose();
    _preloadedVideoController = null;
    _isPreloadedVideoReady = false;

    if (_currentIndex + 1 < statuses.length) {
      final nextStatus = statuses[_currentIndex + 1];
      if (nextStatus['media_type'] == 'video') {
        final nextVideoUrl = nextStatus['media_url']?.toString() ?? '';
        if (nextVideoUrl.isNotEmpty) {
          try {
            final fileInfo =
                await DefaultCacheManager().getFileFromCache(nextVideoUrl);
            if (fileInfo != null && await fileInfo.file.exists()) {
              _preloadedVideoController =
                  VideoPlayerController.file(fileInfo.file);
            } else {
              _preloadedVideoController = VideoPlayerController.networkUrl(
                Uri.parse(nextVideoUrl),
              );
              unawaited(DefaultCacheManager()
                  .downloadFile(nextVideoUrl)
                  .then((_) {}, onError: (_) {}));
            }
            await _preloadedVideoController!.initialize();
            _isPreloadedVideoReady = true;
          } catch (e) {
            debugPrint('Error preloading next video: $e');
            _isPreloadedVideoReady = false;
          }
        }
      } else if (nextStatus['media_type'] == 'image') {
        if (mounted) {
          precacheImage(
            CachedNetworkImageProvider(nextStatus['media_url']),
            context,
          );
        }
      }
    }

    // Also precache the 2nd next image if possible for even faster transitions
    if (_currentIndex + 2 < statuses.length) {
      final nextNextStatus = statuses[_currentIndex + 2];
      if (nextNextStatus['media_type'] == 'image') {
        if (mounted) {
          precacheImage(
            CachedNetworkImageProvider(nextNextStatus['media_url']),
            context,
          );
        }
      }
    }
  }

  void _onVideoProgress() {
    if (_currentVideoController != null &&
        _currentVideoController!.value.position >=
            _currentVideoController!.value.duration) {
      _goToNext();
    }
  }

  void _onProgressUpdate() {
    if (_progressController.status == AnimationStatus.completed &&
        _currentVideoController == null) {
      _goToNext();
    }
  }

  Future<void> _markStatusAsViewed(String statusId) async {
    // 🛡️ UUID Guard: robot/animal/bot IDs are not real UUIDs — skip Supabase calls to avoid 22P02 errors
    if (!_isUuid(statusId)) return;
    try {
      // Check if already viewed
      final existingView = await supabase
          .from('status_views')
          .select()
          .eq('status_id', statusId)
          .eq('viewer_user_id', widget.currentUserId)
          .maybeSingle();

      // Only insert if not already viewed
      if (existingView == null) {
        await supabase.from('status_views').insert({
          'status_id': statusId,
          'viewer_user_id': widget.currentUserId,
          'viewer_profile_id': widget.currentProfileId,
        });

        // Increment view count
        await supabase.rpc('increment_status_views', params: {
          'status_id': statusId,
        });
      }
    } catch (e) {
      debugPrint('Error marking viewed: $e');
    }
  }

  Future<void> _loadViewCount(String statusId, {String? createdAtStr}) async {
    // 🛡️ UUID Guard: robot/animal/bot IDs are not real UUIDs — skip Supabase calls to avoid 22P02 errors
    if (!_isUuid(statusId)) {
      DateTime? dt;
      if (createdAtStr != null) dt = DateTime.tryParse(createdAtStr);
      final robotViews = PocketRobotService.getSimulatedRobotViewers(statusId,
              statusCreatedAt: dt)
          .length;
      if (mounted) setState(() => _currentViewCount = robotViews);
      return;
    }
    try {
      // Get view count
      final response = await supabase
          .from('statuses')
          .select('views_count')
          .eq('id', statusId)
          .single();

      final baseCount = (response['views_count'] as num?)?.toInt() ?? 0;
      DateTime? dt;
      if (createdAtStr != null) dt = DateTime.tryParse(createdAtStr);
      final robotViews = PocketRobotService.getSimulatedRobotViewers(statusId,
              statusCreatedAt: dt)
          .length;

      setState(() {
        _currentViewCount = baseCount + robotViews;
      });
    } catch (e) {
      debugPrint('Error loading view count: $e');
    }
  }

  Future<void> _loadViewers(String statusId, {String? createdAtStr}) async {
    try {
      DateTime? dt;
      if (createdAtStr != null) {
        dt = DateTime.tryParse(createdAtStr);
      } else {
        final statuses = widget.statusGroup['statuses'] as List?;
        if (statuses != null && _currentIndex < statuses.length) {
          final s = statuses[_currentIndex];
          if (s['created_at'] != null) {
            dt = DateTime.tryParse(s['created_at'].toString());
          }
        }
      }

      // 🛡️ UUID Guard: For simulated robot / animal vibes, show simulated viewers without Supabase query
      if (!_isUuid(statusId)) {
        final robotViewers = PocketRobotService.getSimulatedRobotViewers(
          statusId,
          statusCreatedAt: dt,
        );
        setState(() {
          _currentViewers = robotViewers;
          _currentViewCount = _currentViewers.length;
        });
        _showViewersSheet(statusId, <String>{});
        return;
      }

      // Get all viewers with their profile info
      final response = await supabase.from('status_views').select('''
          created_at,
          viewer_profile_id,
          profile!status_views_viewer_profile_id_fkey (
            id,
            name,
            profile_image_url,
            user_id
          )
        ''').eq('status_id', statusId).order('created_at', ascending: false);

      // Get all likes for this status
      final likesResponse = await supabase
          .from('status_likes')
          .select('profile_id')
          .eq('status_id', statusId);

      final likedProfileIds =
          likesResponse.map((like) => like['profile_id'] as String).toSet();

      final robotViewers = PocketRobotService.getSimulatedRobotViewers(
        statusId,
        statusCreatedAt: dt,
      );

      setState(() {
        _currentViewers = [
          ...List<Map<String, dynamic>>.from(response),
          ...robotViewers,
        ];
        _currentViewCount = _currentViewers.length;
      });

      // Show viewers bottom sheet with likes info
      _showViewersSheet(statusId, likedProfileIds);
    } catch (e) {
      debugPrint('Error loading viewers: $e');
    }
  }

  void _showViewersSheet(String statusId, Set<String> likedProfileIds) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey[700],
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Viewed by $_currentViewCount ${_currentViewCount == 1 ? 'person' : 'people'}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              Flexible(
                child: _currentViewers.isEmpty
                    ? const Center(
                        child: Text(
                          'No views yet',
                          style: TextStyle(color: Colors.grey),
                        ),
                      )
                    : ListView.builder(
                        shrinkWrap: true,
                        itemCount: _currentViewers.length,
                        itemBuilder: (context, index) {
                          final viewer = _currentViewers[index];
                          final profile = viewer['profile'] ?? {};
                          final isRobot = profile['is_robot'] == true ||
                              viewer['is_robot'] == true;
                          final viewerProfileId = viewer['viewer_profile_id'];
                          final isLiked = isRobot
                              ? (viewer['is_liked'] == true)
                              : likedProfileIds.contains(viewerProfileId);
                          final timeAgo = _getTimeAgo(viewer['created_at']);

                          return ListTile(
                            onTap: () {
                              if (isRobot) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                        '${profile['name'] ?? 'Robot'} is your AI English Mate 🤖'),
                                    duration: const Duration(seconds: 2),
                                  ),
                                );
                                return;
                              }
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => VerfiedSwitchPage(
                                    userId: profile['user_id'] ?? '',
                                  ),
                                ),
                              );
                            },
                            leading: isRobot
                                ? VectorAvatarWidget(
                                    config: VectorAvatarConfig
                                        .getEvolutionAvatarForStage(
                                            (profile['level'] as num?)
                                                    ?.toInt() ??
                                                1),
                                    size: 40,
                                    showAura: false,
                                  )
                                : CircleAvatar(
                                    backgroundColor: Colors.grey[800],
                                    backgroundImage:
                                        profile['profile_image_url'] != null
                                            ? CachedNetworkImageProvider(
                                                profile['profile_image_url'])
                                            : null,
                                    child: profile['profile_image_url'] == null
                                        ? Text(
                                            (profile['name'] ?? 'U')[0]
                                                .toUpperCase(),
                                            style: const TextStyle(
                                                color: Colors.white),
                                          )
                                        : null,
                                  ),
                            title: Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    profile['name'] ?? 'Unknown',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                            subtitle: Text(
                              timeAgo,
                              style: TextStyle(
                                color: Colors.grey[400],
                                fontSize: 12,
                              ),
                            ),
                            trailing: isLiked
                                ? const Icon(
                                    Icons.favorite,
                                    color: Colors.red,
                                    size: 20,
                                  )
                                : null,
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

  void _goToNext() {
    final statuses = widget.statusGroup['statuses'] as List;

    _currentVideoController?.removeListener(_onVideoProgress);
    _progressController.removeListener(_onProgressUpdate);

    if (_currentIndex < statuses.length - 1) {
      setState(() {
        _currentIndex++;
      });
      _saveWatchProgress();
      _startCurrentStatus();
    } else {
      widget.onNextGroup();
    }
  }

  void _goToPrevious() {
    _currentVideoController?.removeListener(_onVideoProgress);
    _progressController.removeListener(_onProgressUpdate);

    if (_currentIndex > 0) {
      setState(() {
        _currentIndex--;
      });
      _saveWatchProgress();
      _startCurrentStatus();
    } else {
      widget.onPreviousGroup();
    }
  }

  void _togglePause() {
    setState(() {
      _isPaused = !_isPaused;
    });

    if (_currentVideoController != null && _isCurrentVideoReady) {
      if (_isPaused) {
        _currentVideoController!.pause();
        _progressController.stop();
      } else {
        _currentVideoController!.play();
        _progressController.forward();
      }
    } else {
      if (_isPaused) {
        _progressController.stop();
      } else {
        _progressController.forward();
      }
    }
  }

  void _openInteractiveVibeChallenge({
    required Map<String, dynamic>? meta,
    required String? gameId,
    required String prompt,
    required String category,
    required List<String> options,
  }) {
    if (!_isPaused) {
      _togglePause();
    }
    // 1. Try to find existing curated card
    ReelGameCard? card = (gameId != null && gameId.isNotEmpty)
        ? PocketReelsGameEngine.findGameById(gameId)
        : null;

    // 2. If not found in curated list, construct a real ReelGameCard from meta
    card ??= ReelGameCard(
      id: gameId ?? 'vibe_challenge_${DateTime.now().millisecondsSinceEpoch}',
      gameType: ReelGameType.gapFill,
      category: category,
      prompt: prompt,
      options: options.isNotEmpty ? options : ['Yes', 'No'],
      correctOptionIndex: (meta?['correct_option_index'] is int)
          ? (meta!['correct_option_index'] as int)
          : 0,
      nativeExplanations: {
        'Malayalam': meta?['explanation']?.toString() ??
            'Master spoken English with daily practice!',
        'English': meta?['explanation']?.toString() ??
            'Master spoken English with daily practice!',
      },
      contextHint:
          meta?['context_hint']?.toString() ?? 'Spoken English Practice',
    );

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (modalCtx) {
        return Container(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
          decoration: const BoxDecoration(
            color: Color(0xFF0F172A),
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            border: Border(
              top: BorderSide(color: Color(0xFFFFFC00), width: 1.5),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 44,
                height: 4,
                margin: const EdgeInsets.only(bottom: 14),
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.sports_esports_rounded,
                          color: Color(0xFFFFFC00), size: 20),
                      const SizedBox(width: 8),
                      Text(
                        'English Challenge 🎯',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  IconButton(
                    icon:
                        const Icon(Icons.close_rounded, color: Colors.white60),
                    onPressed: () => Navigator.pop(modalCtx),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              PocketThoughtGameCard(
                card: card!,
                authorName: widget.statusGroup['name']?.toString() ??
                    widget.statusGroup['profile']?['name']?.toString() ??
                    'Robot Mate',
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton.icon(
                    onPressed: () => Navigator.pop(modalCtx),
                    icon: const Icon(Icons.check_circle_outline_rounded,
                        size: 18, color: Color(0xFFFFFC00)),
                    label: Text(
                      'Done',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFFFFFC00),
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    ).then((_) {
      if (mounted && _isPaused) {
        _togglePause();
      }
    });
  }

  void _openAuthorCitadel(Map<String, dynamic>? authorProfile) {
    final statuses = widget.statusGroup['statuses'] as List;
    final curStatus =
        _currentIndex < statuses.length ? statuses[_currentIndex] : null;
    final rawMeta = curStatus?['metadata'];
    final meta = rawMeta is Map ? rawMeta : null;
    final authorUserId = meta?['house_id']?.toString() ??
        meta?['target_user_id']?.toString() ??
        curStatus?['user_id']?.toString() ??
        authorProfile?['user_id']?.toString() ??
        authorProfile?['id']?.toString() ??
        '';
    if (authorUserId.isEmpty) return;

    if (!_isPaused) {
      _togglePause();
    }
    PocketCitadelAttackPage.openForUser(
      context,
      userId: authorUserId,
      preloadedProfile: authorProfile,
    ).then((_) {
      if (mounted && _isPaused) {
        _togglePause();
      }
    });
  }

  Future<void> _deleteStatus(String statusId, String mediaUrl) async {
    try {
      // Extract file path from media URL
      final fileName = mediaUrl.split('/').last;
      final filePath = '${widget.currentProfileId}/$fileName';

      // Delete from storage
      await supabase.storage.from('statuses').remove([filePath]);

      // Delete from statuses table (cascades to status_views and status_likes)
      await supabase.from('statuses').delete().eq('id', statusId);

      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Status deleted')),
        );
      }
    } catch (e) {
      debugPrint('Error deleting status: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to delete status')),
        );
      }
    }
  }

  void _showDeleteConfirmation(String statusId, String mediaUrl) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: const Text(
          'Delete Status?',
          style: TextStyle(color: Colors.white),
        ),
        content: const Text(
          'This status will be permanently deleted.',
          style: TextStyle(color: Colors.grey),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _deleteStatus(statusId, mediaUrl);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  void _showStatusOptionsMenu(
      Map<String, dynamic> status, Map<String, dynamic>? profile, bool isOwn) {
    if (!_isPaused) _togglePause();

    final statusId = status['id']?.toString() ?? '';
    final mediaUrl = status['media_url']?.toString() ?? '';
    final authorUserId = status['user_id']?.toString() ??
        profile?['user_id']?.toString() ??
        profile?['id']?.toString() ??
        '';
    final authorName = profile?['name']?.toString() ?? 'User';

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (sheetCtx) => Container(
        decoration: const BoxDecoration(
          color: Color(0xFF161922),
          borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          border: Border(top: BorderSide(color: Colors.white12, width: 1)),
        ),
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            if (isOwn) ...[
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.redAccent.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.delete_forever_rounded,
                      color: Colors.redAccent),
                ),
                title: Text(
                  'Delete Vibe',
                  style: GoogleFonts.outfit(
                      color: Colors.redAccent, fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  'Permanently remove this status',
                  style: GoogleFonts.inter(color: Colors.white54, fontSize: 12),
                ),
                onTap: () {
                  Navigator.pop(sheetCtx);
                  _showDeleteConfirmation(statusId, mediaUrl);
                },
              ),
            ] else ...[
              // 1. Hide Vibe / Hide User's Story (Instagram style)
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.orangeAccent.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.visibility_off_rounded,
                      color: Colors.orangeAccent),
                ),
                title: Text(
                  'Hide $authorName\'s Stories',
                  style: GoogleFonts.outfit(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  'Don\'t show vibes and stories from this user',
                  style: GoogleFonts.inter(color: Colors.white54, fontSize: 12),
                ),
                onTap: () async {
                  Navigator.pop(sheetCtx);
                  await _hideUserStories(authorUserId, authorName);
                },
              ),
              const Divider(color: Colors.white10, height: 16),
              // 2. Report Vibe
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.redAccent.withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child:
                      const Icon(Icons.flag_rounded, color: Colors.redAccent),
                ),
                title: Text(
                  'Report Vibe',
                  style: GoogleFonts.outfit(
                      color: Colors.redAccent, fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  'Report inappropriate, abusive, or offensive content',
                  style: GoogleFonts.inter(color: Colors.white54, fontSize: 12),
                ),
                onTap: () {
                  Navigator.pop(sheetCtx);
                  _reportStatus(statusId, authorName);
                },
              ),
              const Divider(color: Colors.white10, height: 16),
              // 3. Block User (Apple App Store Guideline 1.2 UGC mandate)
              ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.block_rounded, color: Colors.red),
                ),
                title: Text(
                  'Block $authorName',
                  style: GoogleFonts.outfit(
                      color: Colors.red, fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  'Block this user from messaging you or seeing your profile',
                  style: GoogleFonts.inter(color: Colors.white54, fontSize: 12),
                ),
                onTap: () {
                  Navigator.pop(sheetCtx);
                  _confirmBlockUser(authorUserId, authorName);
                },
              ),
            ],
          ],
        ),
      ),
    ).then((_) {
      if (mounted && _isPaused) {
        _togglePause();
      }
    });
  }

  void _confirmBlockUser(String authorUserId, String authorName) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF161922),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text('Block $authorName?',
            style: GoogleFonts.outfit(
                color: Colors.white, fontWeight: FontWeight.bold)),
        content: Text(
          'They will not be able to send you messages or view your vibes. You won\'t see their content anywhere on Poket Mates.',
          style: GoogleFonts.inter(color: Colors.white70, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              Navigator.pop(ctx);
              try {
                await supabase.from('blocks').insert({
                  'blocker_id': widget.currentUserId,
                  'blocked_id': authorUserId,
                });
                await _hideUserStories(authorUserId, authorName);
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('$authorName has been blocked.'),
                      backgroundColor: Colors.redAccent,
                      behavior: SnackBarBehavior.floating,
                    ),
                  );
                }
              } catch (e) {
                debugPrint('Error blocking user: $e');
              }
            },
            child: const Text('Block',
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Future<void> _hideUserStories(String authorUserId, String authorName) async {
    if (authorUserId.isEmpty) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final hiddenList = prefs.getStringList('hidden_vibe_user_ids') ?? [];
      if (!hiddenList.contains(authorUserId)) {
        hiddenList.add(authorUserId);
        await prefs.setStringList('hidden_vibe_user_ids', hiddenList);
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Stories from $authorName will now be hidden.'),
            backgroundColor: const Color(0xFF1E2230),
            behavior: SnackBarBehavior.floating,
          ),
        );
        widget.onNextGroup();
      }
    } catch (e) {
      debugPrint('Error hiding user stories: $e');
    }
  }

  void _reportStatus(String statusId, String authorName) {
    showDialog(
      context: context,
      builder: (ctx) => ReportDialog(
        contentType: 'vibe',
        contentId: statusId,
        contentTitle: 'Vibe by $authorName',
        onReportSubmitted: () {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Thank you. We have received your report.'),
                backgroundColor: Color(0xFF10B981),
                behavior: SnackBarBehavior.floating,
              ),
            );
          }
        },
      ),
    ).then((_) {
      if (mounted && _isPaused) {
        _togglePause();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final statuses = widget.statusGroup['statuses'] as List;
    final currentStatus = statuses[_currentIndex];
    final profile = widget.statusGroup['profile'];
    final isOwnStatus = widget.statusGroup['is_own'] ?? false;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: Colors.black,
      body: GestureDetector(
        onHorizontalDragUpdate: (details) {
          setState(() {
            _dragPosition += details.primaryDelta! / size.width;
            _dragPosition = _dragPosition.clamp(-1.0, 1.0);
          });
        },
        onHorizontalDragEnd: (details) {
          if (_dragPosition > 0.3) {
            _goToPrevious();
          } else if (_dragPosition < -0.3) {
            _goToNext();
          }
          setState(() {
            _dragPosition = 0.0;
          });
        },
        onVerticalDragEnd: (details) {
          final velocity = details.primaryVelocity ?? 0;
          if (velocity < -200) {
            // Swipe UP: Open Instagram-style story viewers list!
            if (isOwnStatus && currentStatus['id'] != null) {
              HapticFeedback.lightImpact();
              _loadViewers(
                currentStatus['id'],
                createdAtStr: currentStatus['created_at']?.toString(),
              );
            }
          } else if (velocity > 350) {
            // Swipe DOWN: Dismiss story!
            Navigator.of(context).pop();
          }
        },
        onTapUp: (details) {
          final tapX = details.globalPosition.dx;
          // Side tapping navigation (Instagram style)
          if (tapX < size.width * 0.33) {
            _goToPrevious();
          } else if (tapX > size.width * 0.66) {
            _goToNext();
          } else {
            _togglePause();
          }
        },
        child: Stack(
          children: [
            // Status Content with Swipe Effect
            Transform(
              transform: Matrix4.identity()
                ..setEntry(3, 2, 0.001)
                ..rotateY(_dragPosition * 0.5),
              alignment: Alignment.center,
              child: Container(
                color: Colors.black,
                child: Center(
                  child: _buildMediaContent(currentStatus),
                ),
              ),
            ),

            // 👆 Fast Left/Right Tap Zones (Instagram-style Story Jump)
            Positioned(
              top: MediaQuery.of(context).padding.top + 70,
              bottom: 110,
              left: 0,
              width: size.width * 0.33,
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: _goToPrevious,
              ),
            ),
            Positioned(
              top: MediaQuery.of(context).padding.top + 70,
              bottom: 110,
              right: 0,
              width: size.width * 0.33,
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: _goToNext,
              ),
            ),

            // Drag Indicator
            if (_dragPosition.abs() > 0.1)
              Positioned.fill(
                child: Container(
                  color:
                      Colors.black.withValues(alpha: 0.3 * _dragPosition.abs()),
                  child: Center(
                    child: Icon(
                      _dragPosition > 0
                          ? Icons.arrow_back_ios_rounded
                          : Icons.arrow_forward_ios_rounded,
                      color: Colors.white.withValues(alpha: 0.7),
                      size: 60,
                    ),
                  ),
                ),
              ),

            // Top Bar
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.8),
                      Colors.transparent,
                    ],
                  ),
                ),
                padding: EdgeInsets.only(
                  top: MediaQuery.of(context).padding.top + 8,
                  left: 12,
                  right: 12,
                  bottom: 8,
                ),
                child: Column(
                  children: [
                    // Progress Bars
                    Row(
                      children: List.generate(statuses.length, (index) {
                        return Expanded(
                          child: Container(
                            height: 3,
                            margin: const EdgeInsets.symmetric(horizontal: 2),
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(2),
                            ),
                            child: AnimatedBuilder(
                              animation: _progressController,
                              builder: (context, child) {
                                double value = 0.0;
                                if (index < _currentIndex) {
                                  value = 1.0;
                                } else if (index == _currentIndex) {
                                  value = _progressController.value;
                                }
                                return FractionallySizedBox(
                                  alignment: Alignment.centerLeft,
                                  widthFactor: value,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  ),
                                );
                              },
                            ),
                          ),
                        );
                      }),
                    ),
                    const SizedBox(height: 12),
                    // Profile Info with View Count
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () => _openAuthorCitadel(
                              currentStatus['profile'] ?? profile),
                          child: _buildViewerAvatar(
                              currentStatus['profile'] ?? profile,
                              size: 36),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                children: [
                                  if (widget.statusGroup['is_group'] ==
                                      true) ...[
                                    Flexible(
                                      child: Text(
                                        profile['name'] ?? 'Group',
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 13,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    const Padding(
                                      padding:
                                          EdgeInsets.symmetric(horizontal: 4),
                                      child: Icon(Icons.chevron_right,
                                          color: Colors.white38, size: 14),
                                    ),
                                  ],
                                  Flexible(
                                    child: GestureDetector(
                                      onTap: () => _openAuthorCitadel(
                                          currentStatus['profile'] ?? profile),
                                      child: Text(
                                        currentStatus['profile']?['name'] ??
                                            'Unknown',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 15,
                                          letterSpacing: -0.2,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                  if (currentStatus['profile']
                                          ?['is_verified'] ==
                                      true) ...[
                                    const SizedBox(width: 4),
                                    const Icon(Icons.verified,
                                        color: Color(0xFF38BDF8), size: 14),
                                  ],
                                ],
                              ),
                              const SizedBox(height: 3),
                              Row(
                                children: [
                                  Text(
                                    _getTimeAgo(currentStatus['created_at']),
                                    style: TextStyle(
                                      color:
                                          Colors.white.withValues(alpha: 0.65),
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  Builder(
                                    builder: (context) {
                                      final rawMeta = currentStatus['metadata'];
                                      final meta =
                                          rawMeta is Map ? rawMeta : null;
                                      final bool isPriv = meta != null &&
                                          (meta['is_private'] == true ||
                                              meta['is_private'] == 'true');
                                      return Container(
                                        width: 6.5,
                                        height: 6.5,
                                        decoration: BoxDecoration(
                                          color: isPriv
                                              ? const Color(0xFF38BDF8)
                                              : const Color(0xFF10B981),
                                          shape: BoxShape.circle,
                                          boxShadow: [
                                            BoxShadow(
                                              color: (isPriv
                                                      ? const Color(0xFF38BDF8)
                                                      : const Color(0xFF10B981))
                                                  .withValues(alpha: 0.8),
                                              blurRadius: 4,
                                              spreadRadius: 0.5,
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                  if (!isOwnStatus &&
                                      !_isAuthorMate &&
                                      currentStatus['is_tutorial'] != true &&
                                      currentStatus['media_type'] !=
                                          'youtube_tutorial' &&
                                      currentStatus['user_id'] !=
                                          PocketTutorialService.tutorialId) ...[
                                    const SizedBox(width: 8),
                                    GestureDetector(
                                      onTap: _isMateRequestSent
                                          ? null
                                          : _sendAddMateFromStatus,
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 7, vertical: 2.5),
                                        decoration: BoxDecoration(
                                          color: _isMateRequestSent
                                              ? Colors.white
                                                  .withValues(alpha: 0.18)
                                              : const Color(0xFFFFFC00),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(
                                              _isMateRequestSent
                                                  ? Icons.check
                                                  : Icons.person_add_rounded,
                                              size: 10,
                                              color: _isMateRequestSent
                                                  ? Colors.white70
                                                  : Colors.black,
                                            ),
                                            const SizedBox(width: 3),
                                            Text(
                                              _isMateRequestSent
                                                  ? 'Requested'
                                                  : 'Add Mate',
                                              style: TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                                color: _isMateRequestSent
                                                    ? Colors.white70
                                                    : Colors.black,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              if (currentStatus['mentioned_group_id'] != null ||
                                  currentStatus['mentioned_profile_id'] != null)
                                Padding(
                                  padding: const EdgeInsets.only(top: 2),
                                  child: Row(
                                    children: [
                                      if (currentStatus['mentioned_group_id'] !=
                                          null)
                                        FutureBuilder(
                                          future: supabase
                                              .from('groups')
                                              .select('name')
                                              .eq(
                                                  'id',
                                                  currentStatus[
                                                      'mentioned_group_id'])
                                              .maybeSingle(),
                                          builder: (context, snapshot) {
                                            if (!snapshot.hasData ||
                                                snapshot.data == null) {
                                              return const SizedBox.shrink();
                                            }
                                            final gName =
                                                snapshot.data!['name'] ?? '';
                                            return Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 2, right: 6),
                                              child: _buildMentionTag(
                                                  gName, Icons.groups_rounded,
                                                  isUnderName: true),
                                            );
                                          },
                                        ),
                                      if (currentStatus[
                                              'mentioned_profile_id'] !=
                                          null)
                                        FutureBuilder(
                                          future: supabase
                                              .from('profile')
                                              .select('name')
                                              .eq(
                                                  'id',
                                                  currentStatus[
                                                      'mentioned_profile_id'])
                                              .maybeSingle(),
                                          builder: (context, snapshot) {
                                            if (!snapshot.hasData ||
                                                snapshot.data == null) {
                                              return const SizedBox.shrink();
                                            }
                                            final pName =
                                                snapshot.data!['name'] ?? '';
                                            return Padding(
                                              padding: const EdgeInsets.only(
                                                  top: 2, right: 6),
                                              child: _buildMentionTag(
                                                  pName, Icons.person,
                                                  isUnderName: true),
                                            );
                                          },
                                        ),
                                    ],
                                  ),
                                ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 8),
                        // View Count (Only show for own status)
                        if (isOwnStatus) ...[
                          GestureDetector(
                            onTap: () => _loadViewers(
                              currentStatus['id'],
                              createdAtStr:
                                  currentStatus['created_at']?.toString(),
                            ),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 5,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.4),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.15),
                                ),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  const Icon(
                                    Icons.visibility_rounded,
                                    color: Colors.white,
                                    size: 14,
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '$_currentViewCount',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(width: 6),
                        ],
                        // Only show background music mute button for Robot and President vibes
                        Builder(
                          builder: (context) {
                            final statusAuthorId = (currentStatus['user_id'] ??
                                    currentStatus['profile_id'] ??
                                    (currentStatus['profile'] ??
                                        profile)?['id'] ??
                                    widget.statusGroup['user_id'] ??
                                    '')
                                .toString();
                            final statusAuthorMeta =
                                currentStatus['metadata'] is Map
                                    ? currentStatus['metadata'] as Map
                                    : null;
                            final isRobotAuthor = currentStatus['is_robot'] ==
                                    true ||
                                (currentStatus['profile'] ??
                                        profile)?['is_robot'] ==
                                    true ||
                                widget.statusGroup['is_robot'] == true ||
                                (statusAuthorMeta?['is_robot'] == true) ||
                                PocketRobotService.isRobotId(statusAuthorId);
                            final isPresidentAuthor = PocketPresidentService
                                    .isPresidentId(statusAuthorId) ||
                                (statusAuthorMeta?['is_president'] == true) ||
                                widget.statusGroup['is_president'] == true ||
                                (currentStatus['profile'] ??
                                        profile)?['is_president'] ==
                                    true;

                            if (!isRobotAuthor && !isPresidentAuthor) {
                              return const SizedBox.shrink();
                            }

                            return Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                ValueListenableBuilder<bool>(
                                  valueListenable: PocketGameAudioService
                                      .instance.isMutedNotifier,
                                  builder: (context, isMuted, _) {
                                    return GestureDetector(
                                      onTap: () {
                                        HapticFeedback.lightImpact();
                                        PocketGameAudioService.instance
                                            .toggleMute();
                                      },
                                      child: Container(
                                        width: 32,
                                        height: 32,
                                        decoration: BoxDecoration(
                                          color: Colors.black
                                              .withValues(alpha: 0.35),
                                          shape: BoxShape.circle,
                                        ),
                                        alignment: Alignment.center,
                                        child: Icon(
                                          isMuted
                                              ? Icons.volume_off_rounded
                                              : Icons.volume_up_rounded,
                                          color: isMuted
                                              ? Colors.white70
                                              : const Color(0xFFFFFC00),
                                          size: 18,
                                        ),
                                      ),
                                    );
                                  },
                                ),
                                const SizedBox(width: 6),
                              ],
                            );
                          },
                        ),
                        GestureDetector(
                          onTap: () => _showStatusOptionsMenu(
                              currentStatus, profile, isOwnStatus),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.35),
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.more_vert_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                        const SizedBox(width: 6),
                        GestureDetector(
                          onTap: () => Navigator.pop(context),
                          child: Container(
                            width: 32,
                            height: 32,
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.35),
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.close_rounded,
                              color: Colors.white,
                              size: 18,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // Floating Reaction Bursts
            ..._reactionBursts.map((b) =>
                _AnimatedFloatingReactionItem(key: ValueKey(b.id), burst: b)),

            // Caption (Audio directive: never duplicate/clash captions over rich cards or spoken dialogues)
            if (currentStatus['caption'] != null &&
                currentStatus['caption'].toString().isNotEmpty &&
                currentStatus['media_type'] != 'text' &&
                currentStatus['media_type'] != 'thought' &&
                currentStatus['media_type'] != 'tool' &&
                currentStatus['media_type'] != 'spoken_dialogue' &&
                currentStatus['media_type'] != 'preposition_rule' &&
                currentStatus['media_type'] != 'citadel_fortress' &&
                currentStatus['media_type'] != 'global_rank_top10_graph' &&
                currentStatus['media_type'] != 'global_rank_top_profiles' &&
                currentStatus['metadata']?['item_type'] != 'spoken_dialogue' &&
                currentStatus['metadata']?['item_type'] != 'preposition_rule' &&
                currentStatus['metadata']?['item_type'] != 'home_showcase' &&
                currentStatus['metadata']?['item_type'] != 'game_challenge' &&
                currentStatus['metadata']?['item_type'] != 'vocab_snap' &&
                currentStatus['metadata']?['item_type'] != 'tool_share' &&
                currentStatus['metadata']?['hide_caption'] != true)
              Positioned(
                bottom: MediaQuery.of(context).padding.bottom +
                    (!isOwnStatus ? 116 : 72),
                left: 16,
                right: 16,
                child: Container(
                  constraints: BoxConstraints(
                    maxHeight: MediaQuery.of(context).size.height * 0.22,
                  ),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.68),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.12),
                      width: 0.8,
                    ),
                  ),
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Text(
                      currentStatus['caption'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w500,
                        height: 1.3,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),

            // Quick Floating Reaction Bar (Shown on-demand via reaction toggle button)
            if (!isOwnStatus && _showEmojiPicker)
              Positioned(
                bottom: MediaQuery.of(context).padding.bottom + 68,
                left: 14,
                right: 14,
                child: Center(
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.75),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.25),
                        width: 0.8,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.5),
                          blurRadius: 12,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children:
                          ['🔥', '❤️', '😂', '👏', '😮', '💯'].map((emoji) {
                        return InkWell(
                          onTap: () => _onTapQuickReaction(emoji),
                          borderRadius: BorderRadius.circular(16),
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 7, vertical: 3),
                            child: Text(
                              emoji,
                              style: const TextStyle(fontSize: 21),
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ),
            // Bottom Action Bar (Reply, Like, Share)
            Positioned(
              bottom: MediaQuery.of(context).padding.bottom + 12,
              left: 12,
              right: 12,
              child: Row(
                children: [
                  // Reply Field (Only for others' statuses)
                  if (!isOwnStatus)
                    Expanded(
                      child: Container(
                        height: 48,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.4),
                            width: 1,
                          ),
                          color: Colors.black.withValues(alpha: 0.25),
                        ),
                        child: Row(
                          children: [
                            IconButton(
                              icon: Icon(
                                _showEmojiPicker
                                    ? Icons.close_rounded
                                    : Icons.add_reaction_outlined,
                                color: _showEmojiPicker
                                    ? const Color(0xFFFFFC00)
                                    : Colors.white70,
                                size: 20,
                              ),
                              splashRadius: 18,
                              onPressed: () {
                                HapticFeedback.lightImpact();
                                setState(
                                    () => _showEmojiPicker = !_showEmojiPicker);
                              },
                            ),
                            Expanded(
                              child: TextField(
                                controller: _replyController,
                                focusNode: _replyFocusNode,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                                decoration: InputDecoration(
                                  hintText:
                                      'Reply to ${currentStatus['profile']?['name'] ?? 'status'}...',
                                  hintStyle: TextStyle(
                                    color: Colors.white.withValues(alpha: 0.6),
                                    fontSize: 14,
                                  ),
                                  contentPadding:
                                      const EdgeInsets.symmetric(horizontal: 8),
                                  border: InputBorder.none,
                                  enabledBorder: InputBorder.none,
                                  focusedBorder: InputBorder.none,
                                ),
                                onSubmitted: (_) => _sendReply(),
                              ),
                            ),
                            if (_replyController.text.trim().isNotEmpty)
                              IconButton(
                                icon: const Icon(Icons.send_rounded,
                                    color: Colors.yellow, size: 24),
                                onPressed: _sendReply,
                              ),
                          ],
                        ),
                      ),
                    ),

                  if (!isOwnStatus) const SizedBox(width: 12),
                  if (isOwnStatus) const Spacer(),

                  // Like Icon
                  GestureDetector(
                    onTap: () => _toggleLike(currentStatus['id']),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.black.withValues(alpha: 0.4),
                      ),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Icon(
                            _isLiked ? Icons.favorite : Icons.favorite_border,
                            color: _isLiked ? Colors.red : Colors.white,
                            size: 24,
                          ),
                          if (_likeCount > 0)
                            Positioned(
                              top: 6,
                              right: 6,
                              child: Container(
                                padding: const EdgeInsets.all(2),
                                decoration: const BoxDecoration(
                                  color: Colors.red,
                                  shape: BoxShape.circle,
                                ),
                                constraints: const BoxConstraints(
                                  minWidth: 14,
                                  minHeight: 14,
                                ),
                                child: Text(
                                  '$_likeCount',
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  if (_replyController.text.trim().isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(left: 10),
                      child: GestureDetector(
                        onTap: () {
                          _togglePause(); // Pause while sharing
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ShareContentScreen(
                                contentToShare: currentStatus['media_type'] ==
                                            'text' ||
                                        currentStatus['media_type'] == 'thought'
                                    ? (currentStatus['caption'] ?? '')
                                    : (currentStatus['media_url'] ?? ''),
                                contentId:
                                    currentStatus['thought_id']?.toString() ??
                                        currentStatus['gallery_id']?.toString(),
                                contentType: currentStatus['thought_id'] != null
                                    ? 'thought'
                                    : (currentStatus['gallery_id'] != null
                                        ? 'gallery'
                                        : (currentStatus['media_type'] ==
                                                'image'
                                            ? 'image'
                                            : (currentStatus['media_type'] ==
                                                    'video'
                                                ? 'video'
                                                : 'text'))),
                                currentUserId: widget.currentUserId,
                              ),
                            ),
                          ).then((_) {
                            _togglePause(); // Resume when returning
                          });
                        },
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black.withValues(alpha: 0.4),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.ios_share_rounded,
                              color: Colors.white,
                              size: 22,
                            ),
                          ),
                        ),
                      ),
                    ),
                  if (isOwnStatus)
                    Padding(
                      padding: const EdgeInsets.only(left: 20),
                      child: GestureDetector(
                        onTap: () => _showDeleteConfirmation(
                          currentStatus['id'],
                          currentStatus['media_url'],
                        ),
                        child: Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: Colors.black.withValues(alpha: 0.4),
                          ),
                          child: const Center(
                            child: Icon(
                              Icons.delete,
                              color: Colors.red,
                              size: 22,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
            // Pause Overlay
            if (_isPaused)
              Center(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.pause,
                    color: Colors.white,
                    size: 50,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildMediaContent(Map<String, dynamic> status) {
    Widget content;

    final rawMetadata = status['metadata'];
    final Map<String, dynamic>? meta = rawMetadata is Map<String, dynamic>
        ? rawMetadata
        : (rawMetadata is Map ? Map<String, dynamic>.from(rawMetadata) : null);
    final itemType = meta?['item_type']?.toString();

    // 💬 Check if this is a Spoken Dialogue or Preposition Rule Chat Bubble Vibe
    final bool isSpokenDialogue = status['media_type'] == 'spoken_dialogue' ||
        status['media_type'] == 'preposition_rule' ||
        itemType == 'spoken_dialogue' ||
        itemType == 'preposition_rule' ||
        meta?['dialogue_question'] != null;

    if (isSpokenDialogue) {
      return _buildSpokenDialogueVibeCard(status, meta);
    }

    if (status['media_type'] == 'thought') {
      final thoughtData = status['thought'];
      final String? profileId =
          (status['profile_id'] ?? status['user_id'])?.toString();
      final isRobot = status['is_robot'] == true ||
          (profileId != null && PocketRobotService.isRobotId(profileId));

      final profile = (thoughtData != null &&
              thoughtData['user']?['profile'] is List &&
              (thoughtData['user']['profile'] as List).isNotEmpty)
          ? thoughtData['user']['profile'][0]
          : (thoughtData != null && thoughtData['profile'] is Map
              ? thoughtData['profile']
              : (status['profile'] is Map ? status['profile'] : {}));

      String authorName = profile['name'] ?? status['user_name'] ?? '';
      if (authorName.isEmpty || authorName == 'User') {
        if (isRobot && profileId != null) {
          final r = PocketRobotService.getRobotById(profileId);
          if (r != null) authorName = r.name;
        }
        if (authorName.isEmpty) authorName = isRobot ? 'Pocket Mate' : 'User';
      }

      int robotLevel = 1;
      if (isRobot) {
        if (profileId != null) {
          final r = PocketRobotService.getRobotById(profileId);
          if (r != null) robotLevel = PocketRobotService.getDynamicLevel(r);
        }
        if (robotLevel == 1 && profile['level'] is num) {
          robotLevel = (profile['level'] as num).toInt();
        }
      }

      final String? authorAvatar =
          profile['profile_image_url'] ?? status['user_avatar'];
      final thoughtContent =
          (thoughtData != null && thoughtData['content'] != null)
              ? thoughtData['content']
              : (status['caption'] ?? status['content'] ?? '');

      final rawMetadata = status['metadata'];
      final Map<String, dynamic>? meta = rawMetadata is Map<String, dynamic>
          ? rawMetadata
          : (rawMetadata is Map
              ? Map<String, dynamic>.from(rawMetadata)
              : null);
      final itemType = meta?['item_type']?.toString();

      if (itemType == 'home_showcase') {
        final residentName = meta?['resident_name']?.toString() ?? 'Learner';
        final int residentDay =
            int.tryParse(meta?['resident_day']?.toString() ?? '1') ?? 1;
        final int residentStreak =
            int.tryParse(meta?['resident_streak']?.toString() ?? '1') ?? 1;
        final residentRank = meta?['resident_rank']?.toString() ?? 'Explorer';
        final houseId = meta?['house_id']?.toString() ?? 'resident';
        final String? paletteId = meta?['palette_id']?.toString();
        final isDamaged = meta?['is_damaged'] == true;
        final isPresident =
            houseId == 'pocket_president' || meta?['is_president'] == true;
        final bool isVip = isPresident ||
            meta?['is_vip'] == true ||
            residentRank.toLowerCase().contains('sovereign') ||
            residentRank.toLowerCase().contains('c2') ||
            residentRank.toLowerCase().contains('master') ||
            residentRank.toLowerCase().contains('legend') ||
            residentDay >= 60;

        // 🌟 Full-Screen Immersive Citadel Home Story
        content = Container(
          width: double.infinity,
          height: double.infinity,
          color: const Color(0xFF070B0D),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // 🌄 1. Full-bleed Living Citadel Scenery Backdrop
              Positioned.fill(
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFF0F172A), // Deep navy starry sky
                        Color(0xFF1E293B), // Twilight horizon
                        Color(0xFF1B4D3E), // Emerald foothills
                        Color(0xFF0B251E), // Lush lawn ground
                      ],
                      stops: [0.0, 0.38, 0.65, 1.0],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ),

              // 🌿 2. Subtle ambient hills glow at bottom
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                height: MediaQuery.of(context).size.height * 0.45,
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF10B981).withValues(alpha: 0.15),
                        const Color(0xFF064E3B).withValues(alpha: 0.4),
                        const Color(0xFF022C22).withValues(alpha: 0.85),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(36),
                      topRight: Radius.circular(36),
                    ),
                  ),
                ),
              ),

              // 🏷️ 3. Top Resident Profile Header Pill (Clear of top progress bar)
              Positioned(
                top: MediaQuery.of(context).padding.top + 52,
                left: 16,
                right: 16,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.18),
                      width: 1.2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.4),
                        blurRadius: 14,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 38,
                        height: 38,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF0F172A),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(19),
                          child: VectorAvatarWidget(
                            config:
                                VectorAvatarConfig.getEvolutionAvatarForStage(
                                    residentDay),
                            size: 38,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              '$residentName\'s Citadel',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              '🔥 Day $residentDay • $residentRank',
                              style: GoogleFonts.outfit(
                                color: const Color(0xFFFFFC00),
                                fontSize: 11.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          _togglePause();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => PocketHomesReelsFeedWidget(
                                initialHouseId: houseId,
                              ),
                            ),
                          ).then((_) => _togglePause());
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 9, vertical: 4),
                          decoration: BoxDecoration(
                            color:
                                const Color(0xFFFFFC00).withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(0xFFFFFC00)
                                  .withValues(alpha: 0.5),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.touch_app_rounded,
                                  color: Color(0xFFFFFC00), size: 13),
                              const SizedBox(width: 4),
                              Text(
                                'Explore',
                                style: GoogleFonts.outfit(
                                  color: const Color(0xFFFFFC00),
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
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

              // 🛡️ Top VIP Protection Banner (Per User Directive)
              if (isVip)
                Positioned(
                  top: MediaQuery.of(context).padding.top + 108,
                  left: 20,
                  right: 20,
                  child: Center(
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            const Color(0xFF1E293B).withValues(alpha: 0.95),
                            const Color(0xFF0F172A).withValues(alpha: 0.95),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: const Color(0xFF38BDF8),
                          width: 1.4,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color:
                                const Color(0xFF0284C7).withValues(alpha: 0.35),
                            blurRadius: 14,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text('🛡️', style: TextStyle(fontSize: 13)),
                          const SizedBox(width: 6),
                          Text(
                            'VIP CITADEL • HIGH SECURITY ZONE',
                            style: GoogleFonts.outfit(
                              color: const Color(0xFF7DD3FC),
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.6,
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Text('🪖', style: TextStyle(fontSize: 13)),
                        ],
                      ),
                    ),
                  ),
                ),

              // 🏠 4. Full & Prominent FlameEnglishHouseWidget in screen center
              Positioned(
                top: MediaQuery.of(context).padding.top + 105,
                bottom: MediaQuery.of(context).padding.bottom + 140,
                left: 12,
                right: 12,
                child: Center(
                  child: SizedBox(
                    width: MediaQuery.of(context).size.width * 0.94,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        IgnorePointer(
                          child: FlameEnglishHouseWidget(
                            currentDay: residentDay,
                            streak: residentStreak,
                            isDamaged: isDamaged,
                            houseId: houseId,
                            paletteId: paletteId,
                            isPresident: isPresident,
                          ),
                        ),
                        // 🛡️ VIP Protective Dome Perimeter
                        if (isVip)
                          IgnorePointer(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(36),
                                border: Border.all(
                                  color: const Color(0xFF38BDF8)
                                      .withValues(alpha: 0.45),
                                  width: 2.0,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFF0284C7)
                                        .withValues(alpha: 0.22),
                                    blurRadius: 28,
                                    spreadRadius: 2,
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),

              // 🪖 Soldiers Surrounding VIP Home ("പട്ടാളക്കാരെ ചുറ്റും കാണിക്കണം")
              if (isVip) ...[
                // Left Army Soldier
                Positioned(
                  bottom: MediaQuery.of(context).padding.bottom + 142,
                  left: 16,
                  child: const ArmySoldierGuardWidget(
                    isLeft: false,
                    vocalText: 'VIP PROTOCOL 🪖',
                  ),
                ),
                // Right Army Soldier
                Positioned(
                  bottom: MediaQuery.of(context).padding.bottom + 142,
                  right: 16,
                  child: const ArmySoldierGuardWidget(
                    isLeft: true,
                    vocalText: 'ARMED DEFENSE 🛑',
                  ),
                ),
              ],

              // 🏠 5. Bottom "Visit Home" Button ONLY (Per User Directive: Title removed completely)
              Positioned(
                bottom: MediaQuery.of(context).padding.bottom + 68,
                left: 20,
                right: 20,
                child: Center(
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      _togglePause();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => PocketHomesReelsFeedWidget(
                            initialHouseId: houseId,
                          ),
                        ),
                      ).then((_) => _togglePause());
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 32, vertical: 13),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFFFC00), Color(0xFFFFB700)],
                        ),
                        borderRadius: BorderRadius.circular(28),
                        boxShadow: [
                          BoxShadow(
                            color:
                                const Color(0xFFFFFC00).withValues(alpha: 0.45),
                            blurRadius: 18,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.home_work_rounded,
                              color: Colors.black, size: 20),
                          const SizedBox(width: 9),
                          Text(
                            'Visit Home',
                            style: GoogleFonts.outfit(
                              color: Colors.black,
                              fontSize: 15,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.3,
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Icon(Icons.arrow_forward_rounded,
                              color: Colors.black87, size: 16),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      } else if (itemType == 'daily_english_phrases') {
        final deckId = meta?['deck_id']?.toString() ?? '';
        final deckTitle = meta?['deck_title']?.toString() ?? 'Daily English';
        final rawPhrases = meta?['phrases'];
        final List<Map<String, dynamic>> phrases = rawPhrases is List
            ? rawPhrases
                .map((e) => Map<String, dynamic>.from(e as Map))
                .toList()
            : [];
        if (deckId.isNotEmpty) {
          PocketReelsContentEngine.markVibesContentViewed(deckId);
        }
        final activeLang = PocketLanguageService.currentLanguage.isNotEmpty
            ? PocketLanguageService.currentLanguage
            : 'Malayalam';

        content = Container(
          width: double.infinity,
          height: double.infinity,
          color: const Color(0xFFDECDB4),
          child: SafeArea(
            child: Center(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 68, 16, 84),
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 420),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFAF7F0),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.22),
                        blurRadius: 18,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      Positioned(
                        left: 8,
                        top: 16,
                        bottom: 16,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: List.generate(
                            11,
                            (_) => Container(
                              width: 9,
                              height: 9,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: const Color(0xFFDECDB4),
                                border: Border.all(
                                  color: const Color(0xFFB8A082),
                                  width: 1,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(26, 16, 16, 14),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 8, horizontal: 10),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                border:
                                    Border.all(color: const Color(0xFFE2D6C5)),
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    PocketLearningTrackService.isPsc
                                        ? 'DAILY PSC UPDATES'
                                        : (PocketLearningTrackService.isGerman
                                            ? 'DAILY GERMAN PHRASES'
                                            : (PocketLearningTrackService
                                                    .isArabic
                                                ? 'DAILY ARABIC PHRASES'
                                                : (PocketLearningTrackService
                                                        .isHindi
                                                    ? 'DAILY HINDI PHRASES'
                                                    : 'DAILY ENGLISH PHRASES'))),
                                    style: GoogleFonts.outfit(
                                      fontSize: 15,
                                      fontWeight: FontWeight.w900,
                                      color: const Color(0xFF1E140F),
                                      letterSpacing: 1.1,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Learn with PoketMates',
                                    style: GoogleFonts.outfit(
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF786550),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 8),
                            Center(
                              child: Text(
                                'English - $activeLang • $deckTitle',
                                style: GoogleFonts.outfit(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: const Color(0xFF5A4838),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            ...phrases.take(8).map((p) {
                              final enText = p['en']?.toString() ?? '';
                              final nativeText = (p[activeLang] ??
                                      p['Malayalam'] ??
                                      p['Hindi'] ??
                                      p['Tamil'] ??
                                      enText)
                                  .toString();
                              return Padding(
                                padding:
                                    const EdgeInsets.symmetric(vertical: 2.5),
                                child: Row(
                                  children: [
                                    Expanded(
                                      flex: 5,
                                      child: Row(
                                        children: [
                                          const Text('• ',
                                              style: TextStyle(
                                                  color: Color(0xFF8B2500),
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.bold)),
                                          Expanded(
                                            child: Text(
                                              enText,
                                              style: GoogleFonts.outfit(
                                                fontSize: 12.5,
                                                fontWeight: FontWeight.w800,
                                                color: const Color(0xFF1E140F),
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    Container(
                                      height: 20,
                                      width: 1,
                                      color: const Color(0xFFD4A373)
                                          .withValues(alpha: 0.5),
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 6),
                                    ),
                                    Expanded(
                                      flex: 5,
                                      child: Text(
                                        nativeText,
                                        style: TextStyle(
                                          fontSize: 12.5,
                                          fontWeight: FontWeight.w700,
                                          color: const Color(0xFF8B2500),
                                          fontFamily: activeLang == 'Malayalam'
                                              ? 'NotoSansMalayalam'
                                              : null,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              );
                            }),
                            const SizedBox(height: 10),
                            Center(
                              child: Text(
                                'PoketMates • Speak English Every Day',
                                style: GoogleFonts.outfit(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w600,
                                  color: const Color(0xFF8A7662),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        top: -8,
                        left: 22,
                        child: Container(
                          width: 16,
                          height: 34,
                          decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                                color: const Color(0xFF94A3B8), width: 2.2),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      } else if (itemType == 'game_challenge') {
        final category = meta?['category']?.toString() ?? 'CHALLENGE 🎯';
        final prompt = meta?['prompt']?.toString() ?? thoughtContent;
        final gameId = meta?['game_id']?.toString();
        final rawOptions = meta?['options'];
        final List<String> options = rawOptions is List
            ? rawOptions.map((e) => e.toString()).toList()
            : [];

        // 🎯 Full-Screen Immersive Game Challenge Story
        content = Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF0A0F1E),
                Color(0xFF131D33),
                Color(0xFF0F172A),
                Color(0xFF070B0D),
              ],
              stops: [0.0, 0.35, 0.70, 1.0],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Ambient Radial Glow
              Positioned(
                top: -80,
                right: -80,
                child: Container(
                  width: 260,
                  height: 260,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFFFFC00).withValues(alpha: 0.08),
                  ),
                ),
              ),
              Positioned(
                bottom: 60,
                left: -60,
                child: Container(
                  width: 260,
                  height: 260,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF6366F1).withValues(alpha: 0.12),
                  ),
                ),
              ),

              // Main Game Card Content in Center
              Center(
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 16),
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(26),
                    border: Border.all(
                      color: const Color(0xFFFFFC00).withValues(alpha: 0.45),
                      width: 1.8,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.65),
                        blurRadius: 30,
                        offset: const Offset(0, 14),
                      ),
                      BoxShadow(
                        color: const Color(0xFFFFFC00).withValues(alpha: 0.12),
                        blurRadius: 20,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Category Pill
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          _openInteractiveVibeChallenge(
                            meta: meta,
                            gameId: gameId,
                            prompt: prompt,
                            category: category,
                            options: options,
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 7),
                          decoration: BoxDecoration(
                            color:
                                const Color(0xFFFFFC00).withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: const Color(0xFFFFFC00)
                                  .withValues(alpha: 0.6),
                              width: 1.2,
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.sports_esports_rounded,
                                  color: Color(0xFFFFFC00), size: 15),
                              const SizedBox(width: 6),
                              Text(
                                category,
                                style: GoogleFonts.outfit(
                                  color: const Color(0xFFFFFC00),
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 18),

                      // Prompt Container
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 18, vertical: 16),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.4),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.1),
                          ),
                        ),
                        child: Text(
                          prompt,
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 16.5,
                            fontWeight: FontWeight.bold,
                            height: 1.4,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),

                      // Options preview if available
                      if (options.isNotEmpty) ...[
                        const SizedBox(height: 14),
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 8,
                          runSpacing: 8,
                          children: options.take(4).map((opt) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: const Color(0xFF334155)
                                    .withValues(alpha: 0.6),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: Colors.white.withValues(alpha: 0.15),
                                ),
                              ),
                              child: Text(
                                opt,
                                style: GoogleFonts.inter(
                                  color: Colors.white.withValues(alpha: 0.9),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],

                      const SizedBox(height: 20),

                      // Play Game Button
                      GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: () {
                          _openInteractiveVibeChallenge(
                            meta: meta,
                            gameId: gameId,
                            prompt: prompt,
                            category: category,
                            options: options,
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 24, vertical: 11),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFFFC00), Color(0xFFFFB700)],
                            ),
                            borderRadius: BorderRadius.circular(24),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFFFFC00)
                                    .withValues(alpha: 0.35),
                                blurRadius: 14,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(Icons.play_arrow_rounded,
                                  color: Colors.black, size: 20),
                              const SizedBox(width: 6),
                              Text(
                                'Play Challenge',
                                style: GoogleFonts.outfit(
                                  color: Colors.black,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.3,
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
            ],
          ),
        );
      } else {
        content = Container(
          width: double.infinity,
          height: double.infinity,
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0F172A), Color(0xFF070B14)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: Center(
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 24),
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B).withValues(alpha: 0.85),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.12),
                  width: 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.4),
                    blurRadius: 24,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 44,
                        height: 44,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isRobot
                                ? const Color(0xFF06B6D4)
                                : const Color(0xFFFFFC00)
                                    .withValues(alpha: 0.6),
                            width: 1.5,
                          ),
                        ),
                        child: ClipOval(
                          child: isRobot
                              ? VectorAvatarWidget(
                                  config: VectorAvatarConfig
                                      .getEvolutionAvatarForStage(robotLevel),
                                  size: 44,
                                  showAura: false,
                                )
                              : (authorAvatar != null && authorAvatar.isNotEmpty
                                  ? CachedNetworkImage(
                                      imageUrl: authorAvatar,
                                      fit: BoxFit.cover,
                                      errorWidget: (_, __, ___) => Container(
                                        color: const Color(0xFF0F172A),
                                        alignment: Alignment.center,
                                        child: Text(
                                          authorName.isNotEmpty
                                              ? authorName[0].toUpperCase()
                                              : 'M',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ),
                                    )
                                  : Container(
                                      color: const Color(0xFF0F172A),
                                      alignment: Alignment.center,
                                      child: Text(
                                        authorName.isNotEmpty
                                            ? authorName[0].toUpperCase()
                                            : 'M',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16,
                                        ),
                                      ),
                                    )),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              authorName,
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              isRobot
                                  ? 'AI Companion • Shared thought'
                                  : 'Shared a thought',
                              style: GoogleFonts.inter(
                                color: const Color(0xFF94A3B8),
                                fontSize: 11.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        Icons.format_quote_rounded,
                        color: isRobot
                            ? const Color(0xFF06B6D4)
                            : const Color(0xFFFFFC00),
                        size: 24,
                      ),
                      const SizedBox(width: 8),
                      // Direct Like on Card
                      GestureDetector(
                        onTap: () => _toggleLike(status['id']),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.05),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            _isLiked ? Icons.favorite : Icons.favorite_border,
                            color: _isLiked ? Colors.red : Colors.white70,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),
                  Text(
                    thoughtContent,
                    maxLines: 7,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.inter(
                      color: const Color(0xFFF1F5F9),
                      fontSize: 16.5,
                      height: 1.5,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 24),
                  Center(
                    child: InkWell(
                      onTap: () {
                        final tid = status['thought_id'] ??
                            status['thought']?['id'] ??
                            (isRobot
                                ? 'thread_${profileId ?? 'robot'}_1'
                                : null);
                        if (tid == null) return;
                        _togglePause(); // Pause status while viewing thought
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ThreadCommentsPage(
                              threadId: tid.toString(),
                              threadContent: thoughtContent,
                              threadData: thoughtData is Map<String, dynamic>
                                  ? thoughtData
                                  : (thoughtData is Map
                                      ? Map<String, dynamic>.from(thoughtData)
                                      : null),
                            ),
                          ),
                        ).then((_) {
                          _togglePause(); // Resume when returning
                        });
                      },
                      borderRadius: BorderRadius.circular(20),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          color: const Color(0xFF334155).withValues(alpha: 0.6),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.15),
                            width: 1,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.chat_bubble_outline_rounded,
                              color: Color(0xFF38BDF8),
                              size: 16,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              'View Discussion',
                              style: GoogleFonts.inter(
                                color: const Color(0xFF38BDF8),
                                fontWeight: FontWeight.w600,
                                fontSize: 13,
                              ),
                            ),
                          ],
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
    } else if (status['media_type'] == 'course') {
      final metadata = status['metadata'] ?? {};
      final title = metadata['course_title'] ?? 'Course';
      final description = metadata['course_description'] ?? '';
      final thumbnail = metadata['course_thumbnail'];

      content = Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1E3A8A), Color(0xFF000000)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: GestureDetector(
            onTap: () => _showQuickActionDialog(status),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 40),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                    color: Colors.indigo.withValues(alpha: 0.3), width: 1.5),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    alignment: Alignment.topRight,
                    children: [
                      if (thumbnail != null)
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                              top: Radius.circular(30)),
                          child: CachedNetworkImage(
                            imageUrl: thumbnail,
                            height: 200,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        )
                      else
                        Container(
                          height: 200,
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Colors.indigo.withValues(alpha: 0.2),
                            borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(30)),
                          ),
                          child: const Icon(Icons.school_rounded,
                              color: Colors.white54, size: 64),
                        ),
                      // Direct Like on Card
                      Positioned(
                        top: 10,
                        right: 10,
                        child: GestureDetector(
                          onTap: () => _toggleLike(status['id']),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.black.withValues(alpha: 0.4),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              _isLiked ? Icons.favorite : Icons.favorite_border,
                              color: _isLiked ? Colors.red : Colors.white70,
                              size: 18,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.all(24.0),
                    child: Column(
                      children: [
                        Text(
                          title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        if (description.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          Text(
                            description,
                            maxLines: 4,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.6),
                              fontSize: 15,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                        const SizedBox(height: 32),
                        InkWell(
                          onTap: () {
                            _togglePause(); // Pause the status timer
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => CourseDetailPage(
                                  courseData:
                                      Map<String, dynamic>.from(metadata),
                                ),
                              ),
                            ).then((_) {
                              if (mounted) {
                                _togglePause(); // Resume after returning
                              }
                            });
                          },
                          borderRadius: BorderRadius.circular(20),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 24, vertical: 12),
                            decoration: BoxDecoration(
                              color: Colors.indigoAccent,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.indigo.withValues(alpha: 0.3),
                                  blurRadius: 12,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.play_circle_fill_rounded,
                                    color: Colors.white, size: 18),
                                SizedBox(width: 8),
                                Text(
                                  'Start Learning',
                                  style: TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14),
                                ),
                              ],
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
        ),
      );
    } else if (status['media_type'] == 'tool') {
      final metadata = status['metadata'] ?? {};
      final title = metadata['title'] ?? 'Tool';
      final description = metadata['description'] ?? '';

      content = Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF000000), Color(0xFF000000)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: GestureDetector(
            onTap: () => _showQuickActionDialog(status),
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 40),
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                    color: Colors.yellow.withValues(alpha: 0.3), width: 1.5),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Stack(
                    alignment: Alignment.topRight,
                    children: [
                      Center(
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: const BoxDecoration(
                            color: Colors.yellow,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.apps,
                              color: Colors.black, size: 40),
                        ),
                      ),
                      // Direct Like on Card
                      GestureDetector(
                        onTap: () => _toggleLike(status['id']),
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.05),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            _isLiked ? Icons.favorite : Icons.favorite_border,
                            color: _isLiked ? Colors.red : Colors.white70,
                            size: 18,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  if (description.isNotEmpty) ...[
                    const SizedBox(height: 12),
                    Text(
                      description,
                      maxLines: 4,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.6),
                        fontSize: 15,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                  const SizedBox(height: 32),
                  InkWell(
                    onTap: () async {
                      _togglePause(); // Pause the status timer
                      await _navigateToToolFromStatus(title);
                      if (mounted) {
                        _togglePause(); // Resume after returning
                      }
                    },
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 24, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.yellow,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.yellow.withValues(alpha: 0.3),
                            blurRadius: 12,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.open_in_new_rounded,
                              color: Colors.black, size: 18),
                          SizedBox(width: 8),
                          Text(
                            'Open Tool',
                            style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 14),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    } else if (status['media_type'] == 'text') {
      final metadata =
          status['metadata'] is Map ? status['metadata'] as Map : {};
      final category = metadata['tag'] ??
          metadata['category'] ??
          (status['is_robot'] == true
              ? '🤖 Robot English Vibe'
              : '✨ Pocket Vibe');
      final List<dynamic>? gradientList = metadata['gradient_colors'];
      final List<Color> bgColors =
          (gradientList != null && gradientList.length >= 2)
              ? gradientList
                  .map((c) => Color(int.tryParse(c.toString()) ?? 0xFF7C3AED))
                  .toList()
              : const [Color(0xFF7C3AED), Color(0xFFDB2777)];

      content = Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: bgColors,
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 48),
        alignment: Alignment.center,
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: Colors.white24, width: 1),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.auto_awesome,
                          color: Color(0xFFFFFC00), size: 14),
                      const SizedBox(width: 6),
                      Text(
                        category.toString(),
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 28),
                Text(
                  status['caption'] ?? '',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.w700,
                    height: 1.45,
                    shadows: [
                      Shadow(
                        color: Colors.black.withValues(alpha: 0.5),
                        blurRadius: 16,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      );
    } else if (status['media_type'] == 'citadel_fortress') {
      final metadata =
          status['metadata'] is Map ? status['metadata'] as Map : {};
      final targetUserId = metadata['target_user_id']?.toString() ??
          status['user_id']?.toString() ??
          '';
      final targetUserName = metadata['target_user_name']?.toString() ??
          (status['profile']?['name']?.toString() ?? 'Hero');
      final bool isPresident = metadata['is_president'] == true ||
          PocketPresidentService.isPresidentId(targetUserId) ||
          targetUserId == 'pocket_president';
      final int level = (metadata['day'] as num?)?.toInt() ?? 1;
      final String rank = metadata['cefr_rank']?.toString() ?? 'A1';
      final String paletteId = metadata['palette_id']?.toString() ?? 'slate';

      content = Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: isPresident
                ? const [
                    Color(0xFF0F172A),
                    Color(0xFF1E1B4B),
                    Color(0xFF030712)
                  ]
                : const [
                    Color(0xFF021B35),
                    Color(0xFF0B192C),
                    Color(0xFF030712)
                  ],
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            // Living Citadel Fortress inside Pinch-to-Zoom InteractiveViewer (IgnorePointer for rapid story advance)
            IgnorePointer(
              child: InteractiveViewer(
                minScale: 0.6,
                maxScale: 3.5,
                boundaryMargin: const EdgeInsets.all(120),
                child: Center(
                  child: SizedBox(
                    width: isPresident ? 440 : 360,
                    height: isPresident ? 380 : 320,
                    child: FlameEnglishHouseWidget(
                      currentDay: isPresident ? 90 : level,
                      streak: isPresident ? 90 : level,
                      paletteId: isPresident ? 'royal_gold' : paletteId,
                      isPresident: isPresident,
                    ),
                  ),
                ),
              ),
            ),

            // Top Citadel Title Card (Tappable to enter Citadel / Palace)
            Positioned(
              top: MediaQuery.of(context).padding.top + 75,
              left: 20,
              right: 20,
              child: GestureDetector(
                onTap: () {
                  _togglePause();
                  PocketCitadelAttackPage.openForUser(
                    context,
                    userId: targetUserId,
                  ).then((_) {
                    if (mounted && _isPaused) _togglePause();
                  });
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.68),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: isPresident
                          ? const Color(0xFFFFD700).withValues(alpha: 0.5)
                          : const Color(0xFF38BDF8).withValues(alpha: 0.4),
                      width: 1.2,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.45),
                        blurRadius: 16,
                      ),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Flexible(
                            child: Text(
                              isPresident
                                  ? (PocketKidsService.isKidAccount
                                      ? '🦁 King Lion Palace'
                                      : '🏛️ Sovereign Citadel')
                                  : '🏰 $targetUserName\'s Citadel',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: isPresident
                                  ? const Color(0xFFFFD700)
                                      .withValues(alpha: 0.25)
                                  : const Color(0xFF0284C7)
                                      .withValues(alpha: 0.3),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              'LV $level • $rank',
                              style: TextStyle(
                                color: isPresident
                                    ? const Color(0xFFFFD700)
                                    : const Color(0xFF38BDF8),
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.touch_app_rounded,
                            color: isPresident
                                ? const Color(0xFFFFD700)
                                : const Color(0xFF38BDF8),
                            size: 13,
                          ),
                          const SizedBox(width: 5),
                          Text(
                            isPresident
                                ? 'Tap to Visit Sovereign Palace 🏛️'
                                : 'Tap to Raid / Visit Citadel ⚔️',
                            style: GoogleFonts.inter(
                              color: isPresident
                                  ? const Color(0xFFFFD700)
                                  : const Color(0xFF38BDF8),
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            if (isPresident &&
                (status['is_feedback_vibe'] == true ||
                    status['id'] == 'pres_vibe_feedback_prompt'))
              Positioned(
                bottom: MediaQuery.of(context).padding.bottom + 115,
                child: GestureDetector(
                  onTap: () {
                    _togglePause();
                    _showPresidentFeedbackBottomSheet(context);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 22, vertical: 12),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFFD700), Color(0xFFF59E0B)],
                      ),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color:
                              const Color(0xFFFFD700).withValues(alpha: 0.55),
                          blurRadius: 18,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.rate_review_rounded,
                            color: Colors.black, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          '✍️ GIVE APP FEEDBACK & SUGGESTIONS',
                          style: GoogleFonts.outfit(
                            color: Colors.black,
                            fontWeight: FontWeight.w900,
                            fontSize: 13,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else
              // Bottom Glowing Action Button: "⚔️ Enter Battle / Visit Citadel"
              Positioned(
                bottom: MediaQuery.of(context).padding.bottom + 115,
                child: GestureDetector(
                  onTap: () {
                    _togglePause();
                    PocketCitadelAttackPage.openForUser(
                      context,
                      userId: targetUserId,
                    ).then((_) {
                      if (mounted && _isPaused) _togglePause();
                    });
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 12),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: isPresident
                            ? const [Color(0xFFFFD700), Color(0xFFF59E0B)]
                            : const [Color(0xFFEF4444), Color(0xFFDC2626)],
                      ),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: (isPresident
                                  ? const Color(0xFFFFD700)
                                  : const Color(0xFFEF4444))
                              .withValues(alpha: 0.5),
                          blurRadius: 18,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.shield_rounded,
                            color: Colors.white, size: 20),
                        const SizedBox(width: 8),
                        Text(
                          isPresident
                              ? '⚔️ VISIT SOVEREIGN PALACE'
                              : '⚔️ RAID / VISIT CITADEL',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 14,
                            letterSpacing: 0.6,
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
    } else if (status['media_type'] == 'global_rank_top10_graph') {
      final metadata =
          status['metadata'] is Map ? status['metadata'] as Map : {};
      final entries = PresidentTop10Entry.parseList(metadata['top10']);
      content = PresidentTop10GraphCard(
        entries: entries,
        onUserTap: (entry) {
          if (entry.userId.isEmpty) return;
          if (!_isPaused) _togglePause();
          PocketCitadelAttackPage.openForUser(
            context,
            userId: entry.userId,
          ).then((_) {
            if (mounted && _isPaused) _togglePause();
          });
        },
      );
    } else if (status['media_type'] == 'youtube_tutorial') {
      final vid = (status['video_id'] ?? '').toString();
      final ytUrl = (status['youtube_url'] ?? '').toString();
      final title = (status['caption'] ?? 'Tutorial Video').toString();
      final thumb = (status['media_url'] ?? '').toString();
      content = Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF0A0F1D), Color(0xFF0B141A)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  if (!_isPaused) _togglePause();
                  TutorialYoutubePlayerPage.open(
                    context,
                    item: TutorialVideoItem(
                      id: (status['id'] ?? '').toString(),
                      title: title,
                      youtubeUrl: ytUrl,
                      videoId: vid,
                      category: 'all',
                      createdAt: DateTime.now(),
                    ),
                  ).then((_) {
                    if (mounted && _isPaused) _togglePause();
                  });
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(18),
                      child: AspectRatio(
                        aspectRatio: 16 / 9,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            if (thumb.isNotEmpty)
                              CachedNetworkImage(
                                imageUrl: thumb,
                                fit: BoxFit.cover,
                              )
                            else
                              Container(color: Colors.black54),
                            Container(color: Colors.black26),
                            Center(
                              child: Container(
                                width: 68,
                                height: 46,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFF0000),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Icon(
                                  Icons.play_arrow_rounded,
                                  color: Colors.white,
                                  size: 32,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 18, vertical: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFF0000),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.play_circle_fill_rounded,
                              color: Colors.white, size: 18),
                          const SizedBox(width: 6),
                          Text(
                            'WATCH TUTORIAL',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontWeight: FontWeight.w900,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Text(
                title,
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 18,
                ),
              ),
            ],
          ),
        ),
      );
    } else if (status['media_type'] == 'image') {
      content = CachedNetworkImage(
        imageUrl: status['media_url'],
        fit: BoxFit.contain,
        width: double.infinity,
        height: double.infinity,
        memCacheWidth: 1080, // Optimized for status viewing
        placeholder: (context, url) => Container(
          color: Colors.black,
          child: const Center(
            child: CircularProgressIndicator(
              color: Colors.white,
              strokeWidth: 2,
            ),
          ),
        ),
        errorWidget: (context, url, error) => const Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.error_outline, color: Colors.white, size: 50),
              SizedBox(height: 8),
              Text('Failed to load image',
                  style: TextStyle(color: Colors.white)),
            ],
          ),
        ),
      );
    } else {
      // Video
      if (_currentVideoController != null && _isCurrentVideoReady) {
        content = Container(
          color: Colors.black,
          child: Center(
            child: AspectRatio(
              aspectRatio: _currentVideoController!.value.aspectRatio,
              child: VideoPlayer(_currentVideoController!),
            ),
          ),
        );
      } else {
        return const Center(
          child: CircularProgressIndicator(
            color: Colors.white,
            strokeWidth: 2,
          ),
        );
      }
    }

    // Wrap with Gallery Link logic if applicable
    if (status['gallery_id'] != null) {
      return Stack(
        fit: StackFit.expand,
        children: [
          content,
          Positioned(
            bottom: 120, // Above caption/reply area
            left: 0,
            right: 0,
            child: Center(
              child: GestureDetector(
                onTap: () => _navigateToGalleryDetail(status['gallery_id']),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.yellow.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'View Details',
                        style: TextStyle(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.bold),
                      ),
                      SizedBox(width: 8),
                      Icon(Icons.arrow_forward_ios_rounded,
                          color: Colors.black, size: 14),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      );
    }

    return content;
  }

  /// 💬 WhatsApp/iMessage Style Chat Bubble Card for Spoken English Dialogues & Preposition Rules
  /// Audio Directive:
  /// "ഇതിൽ ഇങ്ങനെ ചാറ്റിന്റെ ബബിൾ ആക്കി കൊടുക്കുക! ഇവിടെ ഇങ്ങനെ ചോദിക്കുന്നു, ഇതിന് ഉത്തരം കൊടുക്കുന്നു...
  /// ആൾക്കാർക്ക് കുറച്ചും കൂടി സ്പോക്കൺ ഇംഗ്ലീഷ് ബേസ് ചെയ്തിട്ടുള്ള കാര്യങ്ങൾ പഠിക്കാൻ പറ്റും.
  /// സ്പോക്കൺ ഇംഗ്ലീഷിനാണ് ആൾക്കാർ വരുന്നത്! മിനിമൽ ആയിട്ട് അയക്കുക, ടെക്സ്റ്റ് കൊളാഷ് ആവരുത്."
  Widget _buildSpokenDialogueVibeCard(
      Map<String, dynamic> status, Map<String, dynamic>? meta) {
    final rawColors = meta?['gradient_colors'];
    List<Color> bgColors = const [Color(0xFF4F46E5), Color(0xFF7C3AED)];
    if (rawColors is List && rawColors.length >= 2) {
      try {
        bgColors = rawColors
            .map((c) => Color(int.tryParse(c.toString()) ?? 0xFF4F46E5))
            .toList();
      } catch (_) {}
    }

    final tag = meta?['tag']?.toString() ?? '💬 Daily Spoken English';
    final question = meta?['dialogue_question']?.toString() ??
        status['caption']?.toString() ??
        'How are you doing today?';
    final answer =
        meta?['dialogue_answer']?.toString() ?? 'I am doing great, thank you!';
    final rawAlts = meta?['dialogue_alternatives'];
    final List<String> alternatives =
        (rawAlts is List) ? rawAlts.map((e) => e.toString()).toList() : [];
    final preposition = meta?['preposition']?.toString();
    final ruleTitle = meta?['rule_title']?.toString();
    final rawCollocations = meta?['collocations'];
    final List<String> collocations = (rawCollocations is List)
        ? rawCollocations.map((e) => e.toString()).toList()
        : [];
    final malayalamNote = meta?['malayalam_note']?.toString() ?? '';

    final String? profileId =
        (status['profile_id'] ?? status['user_id'])?.toString();
    final isRobot = status['is_robot'] == true ||
        (profileId != null && PocketRobotService.isRobotId(profileId));

    String robotName = meta?['speaker_a_name']?.toString() ??
        status['profile']?['name']?.toString() ??
        status['user_name']?.toString() ??
        'Pocket Mate 🤖';
    if (isRobot && profileId != null) {
      final r = PocketRobotService.getRobotById(profileId);
      if (r != null) robotName = r.name;
    }

    final int level = (meta?['level'] as num?)?.toInt() ??
        (status['profile']?['level'] as num?)?.toInt() ??
        1;

    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            bgColors.first,
            bgColors.length > 1 ? bgColors[1] : bgColors.first,
            const Color(0xFF070B14),
          ],
          stops: const [0.0, 0.45, 1.0],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Background ambient radial glowing circles
          Positioned(
            top: -60,
            right: -60,
            child: Container(
              width: 280,
              height: 280,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.12),
              ),
            ),
          ),
          Positioned(
            bottom: 80,
            left: -50,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: bgColors.first.withValues(alpha: 0.25),
              ),
            ),
          ),

          // Main Scrollable Interactive Chat Conversation Card
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 32),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // 1. Interactive Spoken Dialogue Card

                  // 2. Preposition Rule Banner (If Preposition Rule)
                  if (preposition != null && preposition.isNotEmpty) ...[
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 12),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.45),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: const Color(0xFFFFFC00).withValues(alpha: 0.4),
                          width: 1.2,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFFC00),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  'RULE',
                                  style: GoogleFonts.outfit(
                                    color: Colors.black,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  ruleTitle ??
                                      'Words that ALWAYS pair with "$preposition":',
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (collocations.isNotEmpty) ...[
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 6,
                              runSpacing: 6,
                              children: collocations.map((coll) {
                                return Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withValues(alpha: 0.12),
                                    borderRadius: BorderRadius.circular(12),
                                    border: Border.all(
                                      color:
                                          Colors.white.withValues(alpha: 0.2),
                                      width: 0.8,
                                    ),
                                  ),
                                  child: Text(
                                    coll,
                                    style: GoogleFonts.inter(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],

                  // 3. Chat Dialogue Bubbles Card (WhatsApp / iMessage layout)
                  Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 18),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F172A).withValues(alpha: 0.75),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.15),
                        width: 1,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.45),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // --- Speaker A (Robot Question Bubble - Left Aligned) ---
                        Align(
                          alignment: Alignment.centerLeft,
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth:
                                  MediaQuery.of(context).size.width * 0.76,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                // Robot Avatar
                                Container(
                                  width: 34,
                                  height: 34,
                                  margin:
                                      const EdgeInsets.only(right: 8, top: 4),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF06B6D4)
                                        .withValues(alpha: 0.2),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: const Color(0xFF06B6D4),
                                        width: 1.2),
                                  ),
                                  child: const Center(
                                    child: Text('🤖',
                                        style: TextStyle(fontSize: 16)),
                                  ),
                                ),
                                Flexible(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14, vertical: 10),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF1E293B)
                                          .withValues(alpha: 0.95),
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(4),
                                        topRight: Radius.circular(18),
                                        bottomLeft: Radius.circular(18),
                                        bottomRight: Radius.circular(18),
                                      ),
                                      border: Border.all(
                                        color: const Color(0xFF38BDF8)
                                            .withValues(alpha: 0.4),
                                        width: 1,
                                      ),
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          robotName,
                                          style: GoogleFonts.outfit(
                                            color: const Color(0xFF38BDF8),
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          question,
                                          style: GoogleFonts.outfit(
                                            color: Colors.white,
                                            fontSize: 15.5,
                                            fontWeight: FontWeight.w600,
                                            height: 1.35,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        GestureDetector(
                                          onTap: () => _speakVibeText(question),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              const Icon(
                                                  Icons.volume_up_rounded,
                                                  color: Color(0xFF38BDF8),
                                                  size: 14),
                                              const SizedBox(width: 4),
                                              Text(
                                                'Tap to listen',
                                                style: GoogleFonts.inter(
                                                  color: const Color(0xFF38BDF8)
                                                      .withValues(alpha: 0.8),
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
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 14),

                        // --- Speaker B (User Answer Bubble - Right Aligned) ---
                        Align(
                          alignment: Alignment.centerRight,
                          child: ConstrainedBox(
                            constraints: BoxConstraints(
                              maxWidth:
                                  MediaQuery.of(context).size.width * 0.76,
                            ),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.end,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Flexible(
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14, vertical: 10),
                                    decoration: BoxDecoration(
                                      gradient: const LinearGradient(
                                        colors: [
                                          Color(0xFF059669),
                                          Color(0xFF10B981)
                                        ],
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                      ),
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(18),
                                        topRight: Radius.circular(4),
                                        bottomLeft: Radius.circular(18),
                                        bottomRight: Radius.circular(18),
                                      ),
                                      boxShadow: [
                                        BoxShadow(
                                          color: const Color(0xFF10B981)
                                              .withValues(alpha: 0.3),
                                          blurRadius: 10,
                                          offset: const Offset(0, 3),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.end,
                                      children: [
                                        Text(
                                          'You (Natural Reply) 👤',
                                          style: GoogleFonts.outfit(
                                            color: Colors.white
                                                .withValues(alpha: 0.85),
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        const SizedBox(height: 3),
                                        Text(
                                          answer,
                                          style: GoogleFonts.outfit(
                                            color: Colors.white,
                                            fontSize: 15.5,
                                            fontWeight: FontWeight.bold,
                                            height: 1.35,
                                          ),
                                          textAlign: TextAlign.right,
                                        ),
                                        const SizedBox(height: 4),
                                        GestureDetector(
                                          onTap: () => _speakVibeText(answer),
                                          child: Row(
                                            mainAxisSize: MainAxisSize.min,
                                            children: [
                                              const Icon(
                                                  Icons.volume_up_rounded,
                                                  color: Colors.white,
                                                  size: 14),
                                              const SizedBox(width: 4),
                                              Text(
                                                'Tap to pronounce',
                                                style: GoogleFonts.inter(
                                                  color: Colors.white
                                                      .withValues(alpha: 0.9),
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
                                Container(
                                  width: 34,
                                  height: 34,
                                  margin:
                                      const EdgeInsets.only(left: 8, top: 4),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF10B981)
                                        .withValues(alpha: 0.25),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: const Color(0xFF10B981),
                                        width: 1.2),
                                  ),
                                  child: const Center(
                                    child: Text('👤',
                                        style: TextStyle(fontSize: 16)),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),

                  // 4. Malayalam Learning Insight Pill
                  if (malayalamNote.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color:
                              const Color(0xFFFFD700).withValues(alpha: 0.35),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Padding(
                            padding: EdgeInsets.only(top: 2),
                            child: Icon(Icons.lightbulb_rounded,
                                color: Color(0xFFFFD700), size: 16),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              malayalamNote,
                              style: GoogleFonts.inter(
                                color: Colors.white.withValues(alpha: 0.95),
                                fontSize: 12.5,
                                height: 1.45,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],

                  const SizedBox(height: 18),

                  // 5. Audio Action Bar
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        onPressed: () {
                          HapticFeedback.lightImpact();
                          _speakFullDialogue(question, answer);
                        },
                        icon: const Icon(Icons.volume_up_rounded,
                            color: Colors.black, size: 18),
                        label: Text(
                          'Listen Dialogue',
                          style: GoogleFonts.outfit(
                            color: Colors.black,
                            fontSize: 13.5,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFFFC00),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 18, vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                          elevation: 6,
                        ),
                      ),
                      const SizedBox(width: 12),
                      OutlinedButton.icon(
                        onPressed: () {
                          HapticFeedback.mediumImpact();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                '🗣️ Speak out loud: "$answer"!',
                                style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.bold),
                              ),
                              backgroundColor: const Color(0xFF10B981),
                              duration: const Duration(seconds: 3),
                            ),
                          );
                        },
                        icon: const Icon(Icons.mic_rounded,
                            color: Colors.white, size: 18),
                        label: Text(
                          'Practice Aloud',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(
                              color: Colors.white38, width: 1.2),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 10),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _navigateToToolFromStatus(String title) async {
    // Implement navigation matching WhatsAppGroupChat
    Widget? page;
    switch (title) {
      case 'Poster Designer':
        page = const TemplateGalleryPage();
        break;
      case 'Poki Games':
        page = const PokiGamesPage();
        break;
      // case 'Drawing Academy':
      //   page = const DrawingAcademyHomePage();
      //   break;
      case 'Travel Radar':
        page = const NearbyUsersPage();
        break;
      case 'Nearby Profiles':
        page = const NearbyUsersPage();
        break;
      case 'Chess':
        page = const ChessMatchmakingPage();
        break;
    }
    if (page != null) {
      await Navigator.push(context, MaterialPageRoute(builder: (_) => page!));
    }
  }

  Future<void> _navigateToGalleryDetail(String galleryId) async {
    try {
      // Fetch gallery item details
      final response = await supabase
          .from('gallery_with_comments_view') // content_view logic
          .select()
          .eq('gallery_id', galleryId)
          .single(); // Assuming ID exists

      if (!mounted) return;

      final item = Map<String, dynamic>.from(response);

      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => GalleryDetailsprofilePage(
            item: item,
            allItems: [item], // Single item list
            initialIndex: 0,
            bgColor: Colors.black,
            bgtextcolor: Colors.white,
            buttoncolorcode: const Color(0xFFF58529), // Example theme
            buttontextcolor: Colors.white,
            userid: widget.currentUserId,
          ),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Could not load post: $e')),
      );
    }
  }

  String _getTimeAgo(String dateTimeStr) {
    final dateTime = DateTime.parse(dateTimeStr);
    final now = DateTime.now();
    final difference = now.difference(dateTime);

    if (difference.inSeconds < 60) {
      return 'Just now';
    } else if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h';
    } else {
      return '${difference.inDays}d';
    }
  }

  void _showQuickActionDialog(Map<String, dynamic> status) {
    if (!_isPaused) _togglePause();

    final mediaType = status['media_type'];
    final isThought = mediaType == 'thought';
    final isTool = mediaType == 'tool';
    final isCourse = mediaType == 'course';

    showDialog(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.8),
      builder: (context) => Center(
        child: Material(
          color: Colors.transparent,
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 40),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: Colors.white10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.5),
                  blurRadius: 30,
                  spreadRadius: 5,
                )
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon Header
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.yellow.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isThought
                        ? Icons.lightbulb
                        : (isCourse ? Icons.school_rounded : Icons.apps),
                    color: Colors.yellow,
                    size: 32,
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  isThought
                      ? 'Action on Thought'
                      : (isCourse ? 'Action on Course' : 'Action on Tool'),
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 24),
                // Action Buttons
                _buildQuickActionItem(
                  icon: Icons.remove_red_eye_outlined,
                  label: isThought
                      ? 'View Thread'
                      : (isCourse ? 'Open Course' : 'Open Tool'),
                  onTap: () {
                    Navigator.pop(context);
                    if (isThought) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ThreadCommentsPage(
                            threadId: status['thought_id'].toString(),
                            threadContent:
                                status['caption'] ?? status['content'] ?? '',
                          ),
                        ),
                      ).then((_) {
                        if (mounted) _togglePause();
                      });
                    } else if (isCourse) {
                      final metadata = status['metadata'] ?? {};
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => CourseDetailPage(
                            courseData: Map<String, dynamic>.from(metadata),
                          ),
                        ),
                      ).then((_) {
                        if (mounted) _togglePause();
                      });
                    } else if (isTool) {
                      final metadata = status['metadata'] ?? {};
                      _navigateToToolFromStatus(metadata['title'] ?? 'Tool')
                          .then((_) {
                        if (mounted) _togglePause();
                      });
                    }
                  },
                ),
                const Divider(color: Colors.white10, height: 1),
                _buildQuickActionItem(
                  icon: _isLiked ? Icons.favorite : Icons.favorite_border,
                  label: _isLiked ? 'Unlike Vibe' : 'Like Vibe',
                  iconColor: _isLiked ? Colors.red : Colors.white,
                  onTap: () {
                    Navigator.pop(context);
                    _toggleLike(status['id']);
                    _togglePause(); // Resume
                  },
                ),
                const Divider(color: Colors.white10, height: 1),
                _buildQuickActionItem(
                  icon: Icons.send_rounded,
                  label: 'Share Vibe',
                  onTap: () {
                    Navigator.pop(context);
                    // Keep status paused while in share screen
                    String contentToShare = '';
                    String contentType = 'gallery';
                    String? contentId;
                    Map<String, dynamic>? metadataToShare;

                    if (isThought) {
                      contentToShare = status['caption'] ?? '';
                      contentType = 'thought';
                      contentId = status['thought_id']?.toString();
                    } else if (isCourse) {
                      contentToShare = status['media_url'] ?? '';
                      contentType = 'course';
                      contentId = status['metadata']?['course_id']?.toString();
                    } else if (isTool) {
                      contentToShare = status['media_url'] ?? '';
                      contentType = 'tool';
                    } else {
                      if (status['gallery_id'] != null) {
                        contentToShare = status['media_url'] ?? '';
                        contentType = 'gallery';
                        contentId = status['gallery_id']?.toString();
                      } else {
                        contentToShare = status['caption'] ?? '';
                        contentType = 'status_mention';
                        contentId = status['id']?.toString();
                        metadataToShare = {
                          'status_media_url': status['media_url'],
                          'media_type': status['media_type'],
                          'sender_name':
                              status['profile']?['name'] ?? 'Someone',
                        };
                      }
                    }

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ShareContentScreen(
                          contentToShare: contentToShare,
                          contentId: contentId,
                          contentType: contentType,
                          currentUserId: widget.currentUserId,
                          metadata: metadataToShare,
                        ),
                      ),
                    ).then((_) {
                      if (mounted) _togglePause();
                    });
                  },
                ),
                const SizedBox(height: 16),
                TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    _togglePause(); // Resume
                  },
                  child: const Text('Cancel',
                      style: TextStyle(color: Colors.white38)),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildQuickActionItem({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color iconColor = Colors.white,
  }) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 8),
        child: Row(
          children: [
            Icon(icon, color: iconColor, size: 20),
            const SizedBox(width: 16),
            Text(
              label,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w500),
            ),
            const Spacer(),
            const Icon(Icons.chevron_right_rounded,
                color: Colors.white24, size: 16),
          ],
        ),
      ),
    );
  }
}

Widget _buildMentionTag(String name, IconData icon,
    {bool isUnderName = false}) {
  return Container(
    margin: EdgeInsets.only(left: isUnderName ? 0 : 8),
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: Colors.yellow.withValues(alpha: 0.2),
      borderRadius: BorderRadius.circular(12),
      border:
          Border.all(color: Colors.yellow.withValues(alpha: 0.4), width: 0.5),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, color: Colors.yellow, size: 14),
        const SizedBox(width: 4),
        Text(
          name,
          style: const TextStyle(
              color: Colors.yellow, fontSize: 11, fontWeight: FontWeight.bold),
        ),
      ],
    ),
  );
}

class _VibeReactionBurst {
  final String id;
  final String emoji;
  final double normalizedX;

  _VibeReactionBurst({
    required this.id,
    required this.emoji,
    required this.normalizedX,
  });
}

class _AnimatedFloatingReactionItem extends StatefulWidget {
  final _VibeReactionBurst burst;
  const _AnimatedFloatingReactionItem({super.key, required this.burst});

  @override
  State<_AnimatedFloatingReactionItem> createState() =>
      _AnimatedFloatingReactionItemState();
}

class _AnimatedFloatingReactionItemState
    extends State<_AnimatedFloatingReactionItem>
    with SingleTickerProviderStateMixin {
  late AnimationController _anim;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..forward();
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final leftPos = widget.burst.normalizedX * (size.width - 60);

    return AnimatedBuilder(
      animation: _anim,
      builder: (context, child) {
        final progress = _anim.value;
        final dy =
            (1.0 - progress) * (size.height * 0.45) + (size.height * 0.35);
        final opacity = (1.0 - (progress * 1.1)).clamp(0.0, 1.0);
        final scale = 0.8 + (math.sin(progress * math.pi) * 0.7);

        return Positioned(
          left: leftPos,
          top: dy,
          child: Opacity(
            opacity: opacity,
            child: Transform.scale(
              scale: scale,
              child: Text(
                widget.burst.emoji,
                style: const TextStyle(fontSize: 40),
              ),
            ),
          ),
        );
      },
    );
  }
}

class StatusUploadWidget extends StatefulWidget {
  final String userId;
  final String profileId;
  final String? sharedContent;
  final String? sharedContentType; // 'text' or 'gallery' (image url)
  final String? sharedContentId; // gallery_id
  final Map<String, dynamic>? sharedMetadata;
  final String? initialPicker;
  final bool? isKidMode;

  const StatusUploadWidget({
    super.key,
    required this.userId,
    required this.profileId,
    this.sharedContent,
    this.sharedContentType,
    this.sharedContentId,
    this.sharedMetadata,
    this.initialPicker,
    this.isKidMode,
  });

  @override
  State<StatusUploadWidget> createState() => _StatusUploadWidgetState();
}

class _StatusUploadWidgetState extends State<StatusUploadWidget> {
  final GlobalKey<ScaffoldMessengerState> _scaffoldMessengerKey =
      GlobalKey<ScaffoldMessengerState>();
  final ImagePicker _picker = ImagePicker();
  final TextEditingController _captionController = TextEditingController();
  bool _isUploading = false;
  bool _isCompressingImage = false;
  double _uploadProgress = 0.0;
  String? _selectedGroupId;
  String? _selectedGroupName;
  String? _selectedProfileId;
  String? _selectedProfileName;
  String? _selectedMentionUserId;
  VideoPlayerController? _videoPreviewController;
  final supabase = Supabase.instance.client;
  bool _isSharingMode = false;

  // Local overrides for picked content
  String? _localSharedContent;
  String? _localSharedContentType;
  String? _localSharedContentId;
  Map<String, dynamic>? _localSharedMetadata;
  XFile? _localPickedFile;
  String? _localPickedMediaType;
  bool _isPrivateStory = true; // Default to Pocket Mates Only (private)

  @override
  void initState() {
    super.initState();
    if (widget.sharedContent != null) {
      _isSharingMode = true;
      // Pre-fill caption if text mode, thought, tool, or course
      if (widget.sharedContentType == 'text' ||
          widget.sharedContentType == 'thought' ||
          widget.sharedContentType == 'tool' ||
          widget.sharedContentType == 'course') {
        _captionController.text = widget.sharedContent!;
      }
    }

    if (widget.initialPicker != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        switch (widget.initialPicker) {
          case 'thought':
            _showThoughtPicker();
            break;
          case 'gallery':
            _showGalleryPicker();
            break;
          case 'tool':
            _showToolPicker();
            break;
          case 'course':
            _showCoursePicker();
            break;
          case 'video':
            _pickVideo();
            break;
          case 'text':
            setState(() {
              _localSharedContent = 'Type something...';
              _localSharedContentType = 'text';
              _isSharingMode = true;
            });
            break;
          case 'elearning':
            _showElearningRequest();
            break;
        }
      });
    }
  }

  @override
  void dispose() {
    _captionController.dispose();
    _videoPreviewController?.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    try {
      final XFile? image = await _picker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 100,
      );

      if (image != null && mounted) {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => SnapchatStoryCreatorPage(
              userId: widget.userId,
              profileId: widget.profileId,
              initialFile: image,
              initialMediaType: 'image',
            ),
          ),
        ).then((res) {
          if (res == true && mounted) Navigator.pop(context, true);
        });
      }
    } catch (e) {
      _showErrorSnackBar('Error picking image: $e');
    }
  }

  Future<void> _pickVideo() async {
    try {
      final XFile? video = await _picker.pickVideo(
        source: ImageSource.gallery,
      );

      if (video != null) {
        await _initVideoPreview(video);
        _showCaptionDialog(video, 'video');
      }
    } catch (e) {
      _showErrorSnackBar('Error picking video: $e');
    }
  }

  Future<void> _initVideoPreview(XFile file) async {
    try {
      if (_videoPreviewController != null) {
        await _videoPreviewController!.dispose();
      }

      if (kIsWeb) {
        _videoPreviewController =
            VideoPlayerController.networkUrl(Uri.parse(file.path));
      } else {
        _videoPreviewController =
            VideoPlayerController.file(io.File(file.path));
      }

      await _videoPreviewController!.initialize();
      await _videoPreviewController!.setLooping(true);
      await _videoPreviewController!.play();
      setState(() {});
    } catch (e) {
      debugPrint('Error initializing video preview: $e');
    }
  }

  void _showThoughtPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1F2C34),
      builder: (context) {
        return FutureBuilder(
          future: supabase
              .from('threads')
              .select()
              .eq('user_id', widget.userId)
              .order('created_at', ascending: false)
              .limit(20),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            final List thoughts = snapshot.data as List? ?? [];
            return Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Share a Thought',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: thoughts.length,
                    itemBuilder: (context, index) {
                      final t = thoughts[index];
                      return ListTile(
                        leading:
                            const Icon(Icons.lightbulb, color: Colors.yellow),
                        title: Text(t['content'] ?? '',
                            maxLines: 2,
                            style: const TextStyle(color: Colors.white)),
                        onTap: () {
                          setState(() {
                            _localSharedContent = t['content'];
                            _localSharedContentType = 'thought';
                            _localSharedContentId = t['id'].toString();
                            _isSharingMode = true;
                            _captionController.text = t['content'];
                          });
                          Navigator.pop(context);
                        },
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showGalleryPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1F2C34),
      builder: (context) {
        return FutureBuilder(
          future: supabase
              .from('gallery')
              .select()
              .eq('user_id', widget.userId)
              .order('created_at', ascending: false)
              .limit(20),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            final List items = snapshot.data as List? ?? [];
            return Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Share from Gallery',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                ),
                Expanded(
                  child: GridView.builder(
                    padding: const EdgeInsets.all(8),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 3,
                            crossAxisSpacing: 8,
                            mainAxisSpacing: 8),
                    itemCount: items.length,
                    itemBuilder: (context, index) {
                      final item = items[index];
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _localSharedContent = item['image_url'];
                            _localSharedContentType = 'gallery';
                            _localSharedContentId = item['id'].toString();
                            _localSharedMetadata = {
                              'title': item['title'],
                              'description': item['description']
                            };
                            _isSharingMode = true;
                          });
                          Navigator.pop(context);
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: CachedNetworkImage(
                            imageUrl: item['image_url'] ?? '',
                            fit: BoxFit.cover,
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showToolPicker() {
    final tools = [
      {'title': 'Poster Designer', 'description': 'Create amazing posters'},
      {'title': 'Poki Games', 'description': 'Play games with mates'},
      // {'title': 'Drawing Academy', 'description': 'Learn to draw'},
      {'title': 'Travel Radar', 'description': 'Explore nearby places'},
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1F2C34),
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('Tools to Share',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold)),
          ),
          ...tools.map((t) => ListTile(
                leading: const Icon(Icons.construction, color: Colors.yellow),
                title: Text(t['title']!,
                    style: const TextStyle(color: Colors.white)),
                subtitle: Text(t['description']!,
                    style: const TextStyle(color: Colors.grey)),
                onTap: () {
                  setState(() {
                    _localSharedContent = t['title'];
                    _localSharedContentType = 'tool';
                    _localSharedMetadata = t;
                    _isSharingMode = true;
                    _captionController.text = t['title']!;
                  });
                  Navigator.pop(context);
                },
              )),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  void _showCoursePicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1F2C34),
      builder: (context) {
        return FutureBuilder(
          future: supabase
              .from('allcourses_tech')
              .select()
              .order('course_created_at', ascending: false)
              .limit(20),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            final List courses = snapshot.data as List? ?? [];
            return Column(
              children: [
                const Padding(
                  padding: EdgeInsets.all(16),
                  child: Text('Share a Course',
                      style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold)),
                ),
                Expanded(
                  child: ListView.builder(
                    itemCount: courses.length,
                    itemBuilder: (context, index) {
                      final c = courses[index];
                      return ListTile(
                        leading: const Icon(Icons.school_rounded,
                            color: Colors.yellow),
                        title: Text(c['course_title'] ?? '',
                            maxLines: 2,
                            style: const TextStyle(color: Colors.white)),
                        subtitle: Text(c['course_description'] ?? '',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(color: Colors.white60)),
                        onTap: () {
                          setState(() {
                            _localSharedContent = c['course_title'];
                            _localSharedContentType = 'course';
                            _localSharedContentId = c['course_id'].toString();
                            _localSharedMetadata = c;
                            _isSharingMode = true;
                            _captionController.text = c['course_title'];
                          });
                          Navigator.pop(context);
                        },
                      );
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  void _showCaptionDialog(XFile file, String mediaType) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        height: MediaQuery.of(context).size.height * 0.9,
        decoration: BoxDecoration(
          color: Colors.black.withValues(alpha: 0.9),
          borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
        ),
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: _buildEditorUI(file: file, mediaType: mediaType, isModal: true),
      ),
    );
  }

  void _showElearningRequest() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E1E24),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(Icons.school, color: Colors.blueAccent),
            const SizedBox(width: 8),
            const Text('B2B E-Learning', style: TextStyle(color: Colors.white)),
          ],
        ),
        content: const Text(
          'Connect your workforce with premium B2B training modules. Our team will reach out with the digital agreement.',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blueAccent,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                      'Request submitted! Our team will contact you shortly.'),
                  backgroundColor: Colors.green,
                ),
              );
            },
            child: const Text('Request Access'),
          ),
        ],
      ),
    );
  }

  Widget _buildEditorUI({
    XFile? file,
    String? mediaType,
    bool isModal = false,
  }) {
    // Local overrides
    final sContent = _localSharedContent ?? widget.sharedContent;
    final sType = _localSharedContentType ?? widget.sharedContentType;
    final sId = _localSharedContentId ?? widget.sharedContentId;
    final sMetadata = _localSharedMetadata ?? widget.sharedMetadata;

    // Determine content widget
    Widget contentWidget;
    if (_localPickedFile != null || file != null) {
      final actualFile = _localPickedFile ?? file;
      final actualType = _localPickedMediaType ?? mediaType;

      contentWidget = FutureBuilder(
        future: actualFile!.readAsBytes(),
        builder: (context, snapshot) {
          if (snapshot.hasData) {
            if (actualType == 'image') {
              return Image.memory(snapshot.data as Uint8List,
                  fit: BoxFit.contain);
            } else {
              if (_videoPreviewController != null &&
                  _videoPreviewController!.value.isInitialized) {
                return Center(
                  child: AspectRatio(
                    aspectRatio: _videoPreviewController!.value.aspectRatio,
                    child: VideoPlayer(_videoPreviewController!),
                  ),
                );
              }
              return const Center(child: CircularProgressIndicator());
            }
          }
          return const Center(child: CircularProgressIndicator());
        },
      );
    } else if (sType == 'thought' && sMetadata != null) {
      final name = sMetadata['name'] ?? 'User';
      final avatar = sMetadata['profile_image_url'];

      contentWidget = Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF000000), Color(0xFF000000)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 32),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: const Color(0xFF262626),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                  color: Colors.yellow.withValues(alpha: 0.2), width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.5),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: Colors.yellow.withValues(alpha: 0.5),
                            width: 1.5),
                      ),
                      child: CircleAvatar(
                        backgroundColor: Colors.black,
                        backgroundImage: avatar != null
                            ? CachedNetworkImageProvider(avatar)
                            : null,
                        child: avatar == null
                            ? Text(name[0].toUpperCase(),
                                style: const TextStyle(
                                    color: Colors.yellow,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16))
                            : null,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          const Text(
                            'Shared a thought',
                            style: TextStyle(
                              color: Colors.white38,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Opacity(
                      opacity: 0.3,
                      child: Icon(Icons.format_quote_rounded,
                          color: Colors.yellow, size: 24),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                Text(
                  sContent!,
                  maxLines: 6,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 32),
                Center(
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    decoration: BoxDecoration(
                      color: Colors.yellow.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: Colors.yellow.withValues(alpha: 0.3)),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.remove_red_eye_outlined,
                            color: Colors.yellow, size: 16),
                        SizedBox(width: 8),
                        Text(
                          'View Details',
                          style: TextStyle(
                              color: Colors.yellow,
                              fontWeight: FontWeight.bold,
                              fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    } else if (sType == 'course') {
      final thumbnail = sMetadata?['course_thumbnail'];
      final title = sMetadata?['course_title'] ?? 'Course';
      final desc = sMetadata?['course_description'] ?? '';

      contentWidget = Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1A237E), Color(0xFF000000)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 32),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                  color: Colors.indigo.withValues(alpha: 0.3), width: 1),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (thumbnail != null)
                  ClipRRect(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(24)),
                    child: CachedNetworkImage(
                      imageUrl: thumbnail,
                      height: 180,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  )
                else
                  Container(
                    height: 180,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.indigo.withValues(alpha: 0.2),
                      borderRadius:
                          const BorderRadius.vertical(top: Radius.circular(24)),
                    ),
                    child: const Icon(Icons.school_rounded,
                        color: Colors.white54, size: 64),
                  ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      Text(
                        title,
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        desc,
                        maxLines: 2,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 20, vertical: 10),
                        decoration: BoxDecoration(
                          color: Colors.indigo,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'View Course',
                          style: TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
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
    } else if (sType == 'course') {
      contentWidget = Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF1E3A8A), Color(0xFF000000)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 40),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                  color: Colors.indigo.withValues(alpha: 0.5), width: 1.5),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (sMetadata?['thumbnail'] != null)
                  ClipRRect(
                    borderRadius: BorderRadius.circular(15),
                    child: CachedNetworkImage(
                      imageUrl: sMetadata!['thumbnail'],
                      height: 120,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  )
                else
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: const BoxDecoration(
                      color: Colors.indigo,
                      shape: BoxShape.circle,
                    ),
                    child:
                        const Icon(Icons.school, color: Colors.white, size: 40),
                  ),
                const SizedBox(height: 20),
                Text(
                  sMetadata?['course_title'] ?? sContent!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Shared Course',
                  maxLines: 1,
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 32),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.indigo,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Start Learning',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    } else if (sType == 'tool') {
      contentWidget = Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF000000), Color(0xFF000000)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 40),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.05),
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                  color: Colors.yellow.withValues(alpha: 0.3), width: 1.5),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: Colors.yellow,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.apps, color: Colors.black, size: 40),
                ),
                const SizedBox(height: 20),
                Text(
                  sContent!,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Shared Tool',
                  maxLines: 1,
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 32),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                  decoration: BoxDecoration(
                    color: Colors.yellow,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Open Tool',
                    style: TextStyle(
                        color: Colors.black, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    } else if (sType == 'gallery') {
      contentWidget = CachedNetworkImage(
        imageUrl: sContent!,
        fit: BoxFit.contain,
        placeholder: (context, url) =>
            const Center(child: CircularProgressIndicator()),
      );
    } else if (sType == 'text') {
      contentWidget = Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFCC2B5E), Color(0xFF753A88)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        alignment: Alignment.center,
        padding: const EdgeInsets.all(32),
        child: Text(
          sContent!,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
      );
    } else if (sContent != null) {
      contentWidget = CachedNetworkImage(
        imageUrl: sContent,
        fit: BoxFit.contain,
      );
    } else {
      contentWidget = const SizedBox();
    }

    return Column(
      children: [
        const SizedBox(height: 12),
        if (isModal)
          Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(2))),
        const SizedBox(height: 20),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: contentWidget,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 4.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: () {
                  final email = SupaFlow.client.auth.currentUser?.email
                          ?.toLowerCase()
                          .trim() ??
                      '';
                  final isAdmin = email == 'musabthonippadam@gmail.com' ||
                      email == 'hira@gmail.com' ||
                      email == 'musabhira@gmail.com' ||
                      email.contains('musabthonippadam') ||
                      email.contains('musabhira');
                  if (!isAdmin) {
                    _scaffoldMessengerKey.currentState?.showSnackBar(
                      SnackBar(
                        content: Text(
                          'Only Admin can post Public Vibes. Your vibes are shared with Poket Mates! 🔒',
                          style:
                              GoogleFonts.outfit(fontWeight: FontWeight.bold),
                        ),
                        backgroundColor: const Color(0xFF1E293B),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                    return;
                  }
                  setState(() {
                    _isPrivateStory = !_isPrivateStory;
                  });
                  HapticFeedback.lightImpact();
                },
                child: Builder(
                  builder: (context) {
                    final email = SupaFlow.client.auth.currentUser?.email
                            ?.toLowerCase()
                            .trim() ??
                        '';
                    final isAdmin = email == 'musabthonippadam@gmail.com' ||
                        email == 'hira@gmail.com' ||
                        email == 'musabhira@gmail.com' ||
                        email.contains('musabthonippadam') ||
                        email.contains('musabhira');
                    final isPrivate = _isPrivateStory || !isAdmin;
                    return Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 7),
                      decoration: BoxDecoration(
                        color: isPrivate
                            ? const Color(0xFF38BDF8).withValues(alpha: 0.16)
                            : const Color(0xFFFFFC00).withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: isPrivate
                              ? const Color(0xFF38BDF8)
                              : const Color(0xFFFFFC00),
                          width: 1.2,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            isPrivate
                                ? Icons.lock_outline_rounded
                                : Icons.public_rounded,
                            color: isPrivate
                                ? const Color(0xFF38BDF8)
                                : const Color(0xFFFFFC00),
                            size: 14,
                          ),
                          const SizedBox(width: 6),
                          Text(
                            isPrivate
                                ? 'Poket Mates (Private) 🔒'
                                : 'Public Vibe 🌟',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 12.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: InkWell(
            onTap: _showMentionSelection,
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color:
                      (_selectedGroupId != null || _selectedProfileId != null)
                          ? Colors.yellow.withValues(alpha: 0.5)
                          : Colors.white10,
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    _selectedGroupId != null
                        ? Icons.groups_rounded
                        : (_selectedProfileId != null
                            ? Icons.person
                            : Icons.alternate_email_rounded),
                    size: 16,
                    color:
                        (_selectedGroupId != null || _selectedProfileId != null)
                            ? Colors.yellow
                            : Colors.white60,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    _selectedGroupName ??
                        (_selectedProfileName ?? 'Mention Mates or Groups'),
                    style: TextStyle(
                      color: (_selectedGroupId != null ||
                              _selectedProfileId != null)
                          ? Colors.yellow
                          : Colors.white60,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (_selectedGroupId != null ||
                      _selectedProfileId != null) ...[
                    const SizedBox(width: 8),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _selectedGroupId = null;
                          _selectedGroupName = null;
                          _selectedProfileId = null;
                          _selectedProfileName = null;
                        });
                      },
                      child: const Icon(Icons.close,
                          size: 14, color: Colors.yellow),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(20.0),
          child: Row(
            children: [
              if (sType != 'text')
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(color: Colors.white12),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TextField(
                      controller: _captionController,
                      style: GoogleFonts.inter(color: Colors.white),
                      decoration: const InputDecoration(
                        hintText: 'Add a vibe caption...',
                        hintStyle:
                            TextStyle(color: Colors.white38, fontSize: 14),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                )
              else
                const Spacer(),
              const SizedBox(width: 12),
              InkWell(
                onTap: () async {
                  if (_localPickedFile != null || file != null) {
                    if (_videoPreviewController != null) {
                      try {
                        await _videoPreviewController!.setVolume(0.0);
                        await _videoPreviewController!.pause();
                      } catch (_) {}
                    }
                    _uploadStatus(_localPickedFile ?? file!,
                        _localPickedMediaType ?? mediaType!);
                  } else if (sContent != null) {
                    _postSharedStatusWithParams(
                        sContent, sType!, sId, sMetadata);
                  } else {
                    // Nothing to send
                  }
                },
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                      color: Colors.yellow, shape: BoxShape.circle),
                  child: const Icon(Icons.send_rounded,
                      color: Colors.black, size: 24),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<Uint8List> _compressImage(Uint8List imageBytes) async {
    try {
      img.Image? originalImage = img.decodeImage(imageBytes);
      if (originalImage == null) {
        throw Exception('Unable to decode image');
      }

      int maxWidth = 1200;
      int maxHeight = 1200;

      int newWidth = originalImage.width;
      int newHeight = originalImage.height;

      if (originalImage.width > maxWidth || originalImage.height > maxHeight) {
        double aspectRatio = originalImage.width / originalImage.height;

        if (originalImage.width > originalImage.height) {
          newWidth = maxWidth;
          newHeight = (maxWidth / aspectRatio).round();
        } else {
          newHeight = maxHeight;
          newWidth = (maxHeight * aspectRatio).round();
        }
      }

      img.Image resizedImage;
      if (newWidth != originalImage.width ||
          newHeight != originalImage.height) {
        resizedImage = img.copyResize(
          originalImage,
          width: newWidth,
          height: newHeight,
          interpolation: img.Interpolation.linear,
        );
      } else {
        resizedImage = originalImage;
      }

      List<int> compressedBytes = img.encodeJpg(
        resizedImage,
        quality: 85,
      );

      return Uint8List.fromList(compressedBytes);
    } catch (e) {
      debugPrint('Error compressing image: $e');
      return imageBytes;
    }
  }

  Future<Uint8List> _compressImageFile(XFile imageFile) async {
    try {
      setState(() {
        _isCompressingImage = true;
      });

      Uint8List fileBytes = await imageFile.readAsBytes();
      final compressedBytes = await _compressImage(fileBytes);

      setState(() {
        _isCompressingImage = false;
      });

      return compressedBytes;
    } catch (e) {
      setState(() {
        _isCompressingImage = false;
      });
      debugPrint('Error compressing image file: $e');
      return await imageFile.readAsBytes();
    }
  }

  Future<void> _showMentionSelection() async {
    String innerSearch = '';

    await showModalBottomSheet(
      context: context,
      backgroundColor: Colors.grey[900],
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return StatefulBuilder(builder: (context, setModalState) {
          return DefaultTabController(
            length: 2,
            child: Container(
              height: MediaQuery.of(context).size.height * 0.75,
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Mention Mates or Groups',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close, color: Colors.white),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Search Bar
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: TextField(
                      style: const TextStyle(color: Colors.white),
                      onChanged: (val) =>
                          setModalState(() => innerSearch = val),
                      decoration: const InputDecoration(
                        hintText: 'Search...',
                        hintStyle: TextStyle(color: Colors.white38),
                        prefixIcon: Icon(Icons.search, color: Colors.white38),
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                  const TabBar(
                    indicatorColor: Colors.yellow,
                    labelColor: Colors.yellow,
                    unselectedLabelColor: Colors.white60,
                    tabs: [
                      Tab(text: 'Groups'),
                      Tab(text: 'Mates'),
                    ],
                  ),
                  Expanded(
                    child: TabBarView(
                      children: [
                        _buildGroupMentionList(innerSearch),
                        _buildPersonMentionList(innerSearch),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        });
      },
    );
  }

  Widget _buildGroupMentionList(String query) {
    return FutureBuilder(
      future: supabase.rpc('get_my_groups_v2', params: {
        'p_user_id': widget.userId,
      }),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        List data = [];
        if (snapshot.hasData && snapshot.data != null) {
          data = snapshot.data as List;
        } else {
          // Fallback to manual query
          return FutureBuilder(
            future: supabase.from('group_members').select('''
              group_id,
              groups!inner (id, name, group_image_url)
            ''').eq('user_id', widget.userId),
            builder: (context, innerSnapshot) {
              if (innerSnapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }
              final innerData = (innerSnapshot.data as List?) ?? [];
              return _buildFilteredGroupList(innerData, query);
            },
          );
        }
        return _buildFilteredGroupList(data, query);
      },
    );
  }

  Widget _buildFilteredGroupList(List data, String query) {
    final filtered = data.where((item) {
      final group = item['groups'] ?? item;
      final name = (group['name'] ?? '').toString().toLowerCase();
      final clean = name.replaceAll(RegExp(r'[\s_\-]+'), '');
      if (clean.contains('englishhub') || clean.contains('englishclub')) {
        return false;
      }
      return name.contains(query.toLowerCase());
    }).toList();

    if (filtered.isEmpty) {
      return const Center(
          child: Text('No matching groups',
              style: TextStyle(color: Colors.white70)));
    }

    return ListView.builder(
      itemCount: filtered.length,
      itemBuilder: (context, index) {
        final item = filtered[index];
        final group = item['groups'] ?? item;
        final groupId = group['id'];
        final groupName = group['name'] ?? 'Unnamed Group';
        final groupImg = group['group_image_url'];

        return ListTile(
          leading: CircleAvatar(
            backgroundImage: groupImg != null ? NetworkImage(groupImg) : null,
            child: groupImg == null ? const Icon(Icons.group) : null,
          ),
          title: Text(groupName, style: const TextStyle(color: Colors.white)),
          trailing: _selectedGroupId == groupId
              ? const Icon(Icons.check_circle, color: Colors.yellow)
              : null,
          onTap: () {
            setState(() {
              _selectedGroupId = groupId;
              _selectedGroupName = groupName;
              _selectedProfileId = null;
              _selectedProfileName = null;
            });
            Navigator.pop(context);
          },
        );
      },
    );
  }

  Widget _buildPersonMentionList(String query) {
    return FutureBuilder(
      future: supabase
          .from('profile')
          .select('id, user_id, name, profile_image_url')
          .neq('id', widget.profileId) // Don't mention yourself
          .ilike('name', '%$query%')
          .limit(20),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        }
        final data = (snapshot.data as List?) ?? [];
        if (data.isEmpty) {
          return const Center(
              child: Text('No mates found',
                  style: TextStyle(color: Colors.white70)));
        }
        return ListView.builder(
          itemCount: data.length,
          itemBuilder: (context, index) {
            final profile = data[index];
            final profileId = profile['id'];
            final name = profile['name'] ?? 'Mate';
            final imgUrl = profile['profile_image_url'];

            return ListTile(
              leading: CircleAvatar(
                backgroundImage: imgUrl != null ? NetworkImage(imgUrl) : null,
                child: imgUrl == null ? const Icon(Icons.person) : null,
              ),
              title: Text(name, style: const TextStyle(color: Colors.white)),
              trailing: _selectedProfileId == profileId
                  ? const Icon(Icons.check_circle, color: Colors.yellow)
                  : null,
              onTap: () {
                setState(() {
                  _selectedProfileId = profileId;
                  _selectedProfileName = name;
                  _selectedMentionUserId = profile['user_id'];
                  _selectedGroupId = null;
                  _selectedGroupName = null;
                });
                Navigator.pop(context);
              },
            );
          },
        );
      },
    );
  }

  Future<io.File?> _compressVideoFile(String filePath) async {
    if (kIsWeb) {
      debugPrint('Video compression not supported on web');
      return null;
    }

    try {
      setState(() {
        _uploadProgress = 0.1;
      });

      final MediaInfo? mediaInfo = await VideoCompress.compressVideo(
        filePath,
        quality: VideoQuality.DefaultQuality,
        deleteOrigin: false,
        includeAudio: true,
      );

      if (mediaInfo != null && mediaInfo.file != null) {
        return mediaInfo.file;
      }
      return io.File(filePath);
    } catch (e) {
      debugPrint('Error compressing video: $e');
      return io.File(filePath);
    }
  }

  Future<io.File?> _generateVideoThumbnail(String videoPath) async {
    if (kIsWeb) {
      return null;
    }

    try {
      final thumbnail = await VideoCompress.getFileThumbnail(
        videoPath,
        quality: 50,
      );
      return thumbnail;
    } catch (e) {
      debugPrint('Error generating thumbnail: $e');
      return null;
    }
  }

  Future<void> _uploadStatus(XFile file, String mediaType) async {
    if (_videoPreviewController != null) {
      try {
        await _videoPreviewController!.setVolume(0.0);
        await _videoPreviewController!.pause();
      } catch (_) {}
    }

    setState(() {
      _isUploading = true;
      _uploadProgress = 0.0;
    });

    try {
      Uint8List bytesToUpload;
      String? thumbnailUrl;
      int duration = 5;

      String fileExt;
      if (file.name.contains('.')) {
        fileExt = file.name.split('.').last.toLowerCase();
      } else {
        fileExt = mediaType == 'image' ? 'jpg' : 'mp4';
      }

      if (mediaType == 'image') {
        bytesToUpload = await _compressImageFile(file);
        fileExt = 'jpg';
        setState(() => _uploadProgress = 0.3);
      } else {
        if (kIsWeb) {
          bytesToUpload = await file.readAsBytes();
        } else {
          final compressedVideo = await _compressVideoFile(file.path);
          if (compressedVideo != null) {
            bytesToUpload = await compressedVideo.readAsBytes();

            final thumbnail =
                await _generateVideoThumbnail(compressedVideo.path);
            if (thumbnail != null) {
              final thumbnailBytes = await thumbnail.readAsBytes();
              thumbnailUrl =
                  await _uploadBytes(thumbnailBytes, 'thumbnail', 'jpg');
            }
          } else {
            bytesToUpload = await file.readAsBytes();
          }
        }

        setState(() => _uploadProgress = 0.5);
      }

      final mediaUrl = await _uploadBytes(bytesToUpload, mediaType, fileExt);

      setState(() => _uploadProgress = 0.8);

      final statusData = {
        'user_id': widget.userId,
        'profile_id': widget.profileId,
        'media_type': mediaType,
        'media_url': mediaUrl,
        'thumbnail_url': thumbnailUrl,
        'caption': _captionController.text.trim().isEmpty
            ? null
            : _captionController.text.trim(),
        'metadata': {'is_private': _isPrivateStory},
        'duration': duration,
        'expires_at':
            DateTime.now().add(const Duration(hours: 12)).toIso8601String(),
        'mentioned_group_id': _selectedGroupId,
        'mentioned_profile_id': _selectedProfileId,
        'is_active': true, // Ensure it's active so it shows up
        'is_kid': widget.isKidMode ?? PocketKidsService.isKidAccount,
      };

      await supabase.from('statuses').insert(statusData);

      // 🤖 Robot Social Simulation: trigger robot mates to view and send vibe comments
      PocketRobotService.simulateRobotVibeReplies(
        userId: widget.userId,
        statusId: DateTime.now().millisecondsSinceEpoch.toString(),
        statusCaption: statusData['caption'] as String?,
      );

      // Post mention notifications
      await _sendMentionNotifications(mediaUrl, mediaType);

      setState(() => _uploadProgress = 1.0);

      _captionController.clear();

      if (mounted) {
        debugPrint('################ STATUS UPLOAD SUCCESS ################');
        _scaffoldMessengerKey.currentState?.showSnackBar(
          const SnackBar(
            content: Text('Status uploaded!'),
            backgroundColor: Colors.yellow,
          ),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      _showErrorSnackBar('Error uploading status: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isUploading = false;
          _uploadProgress = 0.0;
        });
      }
    }
  }

  Future<void> _postSharedStatusWithParams(String content, String type,
      String? contentId, Map<String, dynamic>? metadata) async {
    if (_isUploading) return;

    setState(() {
      _isUploading = true;
      _uploadProgress = 0.5;
    });

    try {
      final mediaType = type == 'thought'
          ? 'thought'
          : (type == 'gallery'
              ? 'image'
              : (type == 'tool'
                  ? 'tool'
                  : (type == 'course' ? 'course' : 'text')));

      String? caption;
      String? mediaUrl;

      if (mediaType == 'text') {
        caption = content;
        mediaUrl = null;
      } else if (mediaType == 'thought') {
        caption = _captionController.text.trim().isNotEmpty
            ? _captionController.text.trim()
            : content;
        mediaUrl = null;
      } else if (mediaType == 'tool' || mediaType == 'course') {
        caption = _captionController.text.trim().isNotEmpty
            ? _captionController.text.trim()
            : content;
        mediaUrl = null;
      } else {
        // Image (Gallery share)
        mediaUrl = content;
        caption = _captionController.text.trim().isEmpty
            ? null
            : _captionController.text.trim();
      }

      final finalMetadata = <String, dynamic>{
        if (metadata != null) ...metadata,
        'is_private': _isPrivateStory,
        if (contentId != null &&
            contentId.isNotEmpty &&
            type != 'thought' &&
            type != 'gallery')
          'content_id': contentId,
        if (type != 'thought' && type != 'gallery' && type.isNotEmpty)
          'content_type': type,
      };

      await supabase.from('statuses').insert({
        'user_id': widget.userId,
        'profile_id': widget.profileId,
        'media_type': mediaType,
        'metadata': finalMetadata.isEmpty ? null : finalMetadata,
        'media_url': mediaUrl,
        'thumbnail_url': null,
        'caption': caption,
        'duration': 5,
        'expires_at':
            DateTime.now().add(const Duration(hours: 12)).toIso8601String(),
        'mentioned_group_id': _selectedGroupId,
        'mentioned_profile_id': _selectedProfileId,
        'is_active': true,
        'is_kid': widget.isKidMode ?? PocketKidsService.isKidAccount,
        if (contentId != null && contentId.isNotEmpty) ...{
          if (type == 'thought')
            'thought_id': int.tryParse(contentId.toString()) ?? contentId
          else if (type == 'gallery')
            'gallery_id': int.tryParse(contentId.toString()) ?? contentId
        }
      });

      // 🤖 Robot Social Simulation: trigger robot mates to view and send vibe comments
      PocketRobotService.simulateRobotVibeReplies(
        userId: widget.userId,
        statusId: DateTime.now().millisecondsSinceEpoch.toString(),
        statusCaption: caption,
      );

      // Post mention notifications
      await _sendMentionNotifications(mediaUrl, mediaType);

      setState(() => _uploadProgress = 1.0);

      if (mounted) {
        debugPrint('################ STATUS UPLOAD SUCCESS ################');
        _scaffoldMessengerKey.currentState?.showSnackBar(
          const SnackBar(
              content: Text('Status uploaded!'),
              backgroundColor: Colors.yellow),
        );
        Navigator.pop(context, true);
      }
    } catch (e) {
      _showErrorSnackBar('Error sharing status: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isUploading = false;
          _uploadProgress = 0.0;
        });
      }
    }
  }

  Future<void> _sendMentionNotifications(
      String? mediaUrl, String mediaType) async {
    if (_selectedGroupId == null && _selectedProfileId == null) return;

    try {
      // Fetch sender name for better notification
      final profileRes = await supabase
          .from('profile')
          .select('name')
          .eq('id', widget.profileId)
          .maybeSingle();
      final senderName = profileRes?['name'] ?? 'Someone';

      final metadata = {
        'status_media_url': mediaUrl,
        'media_type': mediaType,
        'sender_name': senderName,
      };

      final messageText = mediaType == 'thought'
          ? '$senderName shared a new Thought Vibe and mentioned you!'
          : '$senderName shared a new Vibe and mentioned you!';

      // 1. Group Mention
      if (_selectedGroupId != null) {
        await supabase.from('group_messages').insert({
          'group_id': _selectedGroupId,
          'sender_id': widget.userId,
          'message_type': 'status_mention',
          'message_text': messageText,
          'metadata': metadata,
        });
      }

      // 2. Profile Mention (Personal DM)
      if (_selectedProfileId != null && _selectedMentionUserId != null) {
        final Map<String, dynamic> messageData = {
          'sender_id': widget.userId,
          'receiver_id': _selectedMentionUserId,
          'content': messageText,
          'message_text': messageText,
          'updated_at': DateTime.now().toIso8601String(),
          'is_read': false,
          'message_type': 'status_mention',
          'metadata': metadata,
        };

        await supabase.from('messages').insert(messageData);

        // Update conversation record
        final existingConv = await supabase
            .from('conversations')
            .select('id, unread_count')
            .or('and(user1_id.eq.${widget.userId},user2_id.eq.$_selectedMentionUserId),and(user1_id.eq.$_selectedMentionUserId,user2_id.eq.${widget.userId})')
            .maybeSingle();

        if (existingConv != null) {
          await supabase.from('conversations').update({
            'last_message': messageText,
            'last_message_time': DateTime.now().toIso8601String(),
            'last_sender_id': widget.userId,
            'unread_count': (existingConv['unread_count'] ?? 0) + 1,
            'updated_at': DateTime.now().toIso8601String(),
          }).eq('id', existingConv['id']);
        } else {
          await supabase.from('conversations').insert({
            'user1_id': widget.userId,
            'user2_id': _selectedMentionUserId,
            'last_message': messageText,
            'last_message_time': DateTime.now().toIso8601String(),
            'last_sender_id': widget.userId,
            'unread_count': 1,
          });
        }
      }
    } catch (e) {
      debugPrint('Error sending mention notifications: $e');
    }
  }

  Future<String> _uploadBytes(
      Uint8List bytes, String type, String fileExt) async {
    final fileName =
        '${widget.userId}/${DateTime.now().millisecondsSinceEpoch}_$type.$fileExt';

    String contentType;
    if (type == 'image' || type == 'thumbnail') {
      switch (fileExt.toLowerCase()) {
        case 'jpg':
        case 'jpeg':
          contentType = 'image/jpeg';
          break;
        case 'png':
          contentType = 'image/png';
          break;
        case 'gif':
          contentType = 'image/gif';
          break;
        case 'webp':
          contentType = 'image/webp';
          break;
        default:
          contentType = 'image/jpeg';
      }
    } else if (type == 'video') {
      switch (fileExt.toLowerCase()) {
        case 'mp4':
          contentType = 'video/mp4';
          break;
        case 'mov':
          contentType = 'video/quicktime';
          break;
        case 'avi':
          contentType = 'video/x-msvideo';
          break;
        case 'webm':
          contentType = 'video/webm';
          break;
        default:
          contentType = 'video/mp4';
      }
    } else {
      contentType = 'application/octet-stream';
    }

    await supabase.storage.from('statuses').uploadBinary(
          fileName,
          bytes,
          fileOptions: FileOptions(
            contentType: contentType,
          ),
        );

    final url = supabase.storage.from('statuses').getPublicUrl(fileName);
    // Cache original raw bytes locally for instant zero-buffering repeat playback at heavy clarity
    try {
      final ext = fileName.contains('.') ? fileName.split('.').last : 'mp4';
      await DefaultCacheManager().putFile(url, bytes, fileExtension: ext);
    } catch (e) {
      debugPrint('Local disk cache putFile warning: $e');
    }
    return url;
  }

  void _showErrorSnackBar(String message) {
    debugPrint('################ STATUS UPLOAD ERROR ################');
    debugPrint(message);
    debugPrint('#####################################################');
    if (mounted) {
      _scaffoldMessengerKey.currentState?.showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: Colors.red[700],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return ScaffoldMessenger(
        key: _scaffoldMessengerKey,
        child: Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            title: const Text('Add to Vibes',
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.w700)),
            backgroundColor: Colors.black,
            elevation: 0,
            centerTitle: true,
          ),
          body: Stack(
            children: [
              if (_isUploading || _isCompressingImage)
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircularProgressIndicator(
                          value: _isCompressingImage ? null : _uploadProgress,
                          color: Colors.yellow),
                      const SizedBox(height: 20),
                      Text(
                          _isCompressingImage
                              ? 'Optimizing...'
                              : 'Sharing Vibes...',
                          style: const TextStyle(color: Colors.yellow)),
                    ],
                  ),
                )
              else if (_isSharingMode)
                _buildEditorUI()
              else
                SingleChildScrollView(
                  child: Column(
                    children: [
                      const SizedBox(height: 60),
                      const Icon(Icons.auto_awesome,
                          size: 80, color: Colors.yellow),
                      const SizedBox(height: 24),
                      const Text('What\'s on your mind?',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold)),
                      const Padding(
                        padding:
                            EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                        child: Text(
                            'Share a photo, video, thought, tool or course with your mates.',
                            textAlign: TextAlign.center,
                            style:
                                TextStyle(color: Colors.white70, fontSize: 14)),
                      ),
                      const SizedBox(height: 40),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 24.0),
                        child: GridView.count(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisCount: 3,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                          children: [
                            _buildUploadOption(
                              icon: Icons.image_rounded,
                              label: 'Gallery',
                              color: Colors.pink,
                              onTap: _pickImage,
                            ),
                            // 🚫 User Audio Directive: Video Vibes hidden for now
                            _buildUploadOption(
                              icon: Icons.lightbulb_outline,
                              label: 'Thought',
                              color: Color(0xFFFFFC00),
                              onTap: _showThoughtPicker,
                            ),
                            _buildUploadOption(
                              icon: Icons.grid_view_rounded,
                              label: 'Shop',
                              color: Colors.teal,
                              onTap: _showGalleryPicker,
                            ),
                            _buildUploadOption(
                              icon: Icons.construction_rounded,
                              label: 'Tool',
                              color: Colors.deepOrange,
                              onTap: _showToolPicker,
                            ),
                            _buildUploadOption(
                              icon: Icons.text_fields_rounded,
                              label: 'Text',
                              color: Colors.blue,
                              onTap: () {
                                setState(() {
                                  _localSharedContent = 'Type something...';
                                  _localSharedContentType = 'text';
                                  _isSharingMode = true;
                                });
                              },
                            ),
                            _buildUploadOption(
                              icon: Icons.school_rounded,
                              label: 'Course',
                              color: Colors.indigo,
                              onTap: _showCoursePicker,
                            ),
                            _buildUploadOption(
                              icon: Icons.business_center_rounded,
                              label: 'E-Learning',
                              color: Colors.cyan,
                              onTap: _showElearningRequest,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
            ],
          ),
        ));
  }

  Widget _buildUploadOption({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withValues(alpha: 0.3), width: 1),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 28, color: color),
            const SizedBox(height: 6),
            Text(label,
                style: TextStyle(
                    color: color, fontWeight: FontWeight.w600, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}

/// 📓 Aesthetic Scrapbook Torn Notebook Card for Vibes Feed (Strict No-Repeat)
class _VibesDailyEnglishScrapbookCard extends StatefulWidget {
  final int slotOffset;
  const _VibesDailyEnglishScrapbookCard({this.slotOffset = 0});

  @override
  State<_VibesDailyEnglishScrapbookCard> createState() =>
      _VibesDailyEnglishScrapbookCardState();
}

class _VibesDailyEnglishScrapbookCardState
    extends State<_VibesDailyEnglishScrapbookCard> {
  ReelVocabCard? _deck;
  bool _dismissed = false;
  FlutterTts? _tts;

  @override
  void initState() {
    super.initState();
    _loadDeck();
  }

  Future<void> _loadDeck() async {
    await PocketReelsContentEngine.init();
    final deck = PocketReelsContentEngine.getVibesUnseenDeck(
        slotOffset: widget.slotOffset);
    if (mounted) {
      setState(() => _deck = deck);
      if (deck != null) {
        // Automatically mark viewed in Vibes so it never repeats on next visit
        PocketReelsContentEngine.markVibesContentViewed(deck.id);
      }
    }
  }

  Future<void> _speak(String text) async {
    try {
      _tts ??= FlutterTts();
      await _tts!.setLanguage('en-IN');
      await _tts!.setSpeechRate(0.46);
      await _tts!.speak(text);
    } catch (_) {}
  }

  @override
  void dispose() {
    _tts?.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_dismissed || _deck == null || _deck!.phrases.isEmpty) {
      return const SizedBox.shrink();
    }

    final deck = _deck!;
    final activeLang = PocketLanguageService.currentLanguage.isNotEmpty
        ? PocketLanguageService.currentLanguage
        : 'Malayalam';

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFDECDB4),
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.22),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Container(
        decoration: BoxDecoration(
          color: const Color(0xFFFAF7F0),
          borderRadius: BorderRadius.circular(14),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            // Spiral Holes along left edge
            Positioned(
              left: 6,
              top: 14,
              bottom: 14,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: List.generate(
                  9,
                  (_) => Container(
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: const Color(0xFFDECDB4),
                      border: Border.all(
                        color: const Color(0xFFB8A082),
                        width: 1,
                      ),
                    ),
                  ),
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.fromLTRB(22, 14, 14, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Header Banner
                  Container(
                    padding:
                        const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: const Color(0xFFE2D6C5)),
                    ),
                    child: Column(
                      children: [
                        Text(
                          PocketLearningTrackService.isPsc
                              ? 'DAILY PSC UPDATES'
                              : (PocketLearningTrackService.isGerman
                                  ? 'DAILY GERMAN PHRASES'
                                  : (PocketLearningTrackService.isArabic
                                      ? 'DAILY ARABIC PHRASES'
                                      : (PocketLearningTrackService.isHindi
                                          ? 'DAILY HINDI PHRASES'
                                          : 'DAILY ENGLISH PHRASES'))),
                          style: GoogleFonts.outfit(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w900,
                            color: const Color(0xFF1E140F),
                            letterSpacing: 1.0,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        Text(
                          '${PocketLearningTrackService.isPsc ? 'PSC' : (PocketLearningTrackService.isGerman ? 'German' : (PocketLearningTrackService.isArabic ? 'Arabic' : (PocketLearningTrackService.isHindi ? 'Hindi' : 'English')))} - $activeLang • ${deck.word}',
                          style: GoogleFonts.outfit(
                            fontSize: 10.5,
                            fontWeight: FontWeight.w600,
                            color: const Color(0xFF786550),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),

                  ...deck.phrases.take(6).map((phrase) {
                    final enText = phrase['en']?.toString() ?? '';
                    final nativeText = (phrase[activeLang] ??
                            phrase['Malayalam'] ??
                            phrase['Hindi'] ??
                            phrase['Tamil'] ??
                            enText)
                        .toString();
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 2.5),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 5,
                            child: GestureDetector(
                              onTap: () {
                                HapticFeedback.selectionClick();
                                _speak(enText);
                              },
                              child: Row(
                                children: [
                                  const Text('• ',
                                      style: TextStyle(
                                          color: Color(0xFF8B2500),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12.5)),
                                  Expanded(
                                    child: Text(
                                      enText,
                                      style: GoogleFonts.outfit(
                                        fontSize: 12,
                                        fontWeight: FontWeight.w800,
                                        color: const Color(0xFF1E140F),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Container(
                            height: 18,
                            width: 1,
                            color:
                                const Color(0xFFD4A373).withValues(alpha: 0.5),
                            margin: const EdgeInsets.symmetric(horizontal: 6),
                          ),
                          Expanded(
                            flex: 5,
                            child: Text(
                              nativeText,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: const Color(0xFF8B2500),
                                fontFamily: activeLang == 'Malayalam'
                                    ? 'NotoSansMalayalam'
                                    : null,
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  }),

                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'PoketMates • Tap phrase to listen 🔊',
                        style: GoogleFonts.outfit(
                          fontSize: 10,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF8A7662),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          HapticFeedback.lightImpact();
                          setState(() => _dismissed = true);
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E140F),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            'Got it ✓',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Silver Paperclip
            Positioned(
              top: -7,
              left: 18,
              child: Container(
                width: 14,
                height: 30,
                decoration: BoxDecoration(
                  color: Colors.transparent,
                  borderRadius: BorderRadius.circular(7),
                  border:
                      Border.all(color: const Color(0xFF94A3B8), width: 2.0),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
