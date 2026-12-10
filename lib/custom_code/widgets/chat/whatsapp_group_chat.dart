import 'package:pocket_mates_app/custom_code/services/pocket_pinned_group_messages_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/admin_auth_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/admin_whatsapp_connect_sheet.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart' show DefaultCacheManager;
import 'package:pocket_mates_app/custom_code/widgets/pocketgang/pocket_diagram_studio_editor_page.dart';
// Automatic FlutterFlow imports

import '/backend/supabase/supabase.dart';
import 'package:flutter/material.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'chat_provider.dart';
import 'chat_models.dart';
import 'hub_automation_content_bank.dart';
import 'voice_player.dart';
import 'voice_recorder.dart';
import 'package:pocket_mates_app/custom_code/widgets/report_dailoge.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/whats_app_groups_provider.dart'
    hide supabaseClientProvider;
import 'package:pocket_mates_app/custom_code/services/pocket_robot_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_president_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_citadel_attack_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/avatar/president_avatar_widget.dart';
import 'package:pocket_mates_app/custom_code/widgets/avatar/pocket_privacy_avatar_flip_widget.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_audio_service.dart';
import 'package:pocket_mates_app/custom_code/services/in_app_notification_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_snap_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_trophy_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_kids_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_kids_avatar_system.dart';
import 'package:pocket_mates_app/custom_code/services/contacts_name_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_ranking_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_citadel_fight_service.dart';
import 'package:pocket_mates_app/services/push_notification_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_tutorial_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/tutorial_chat_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/english_hub_level_group_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/native_webrtc_call_screen.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_citadel_fight_dialog.dart';

// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:async';
import 'dart:math' as math;
import 'package:pocket_mates_app/custom_code/services/pocket_island_group_service.dart';
import 'package:pocket_mates_app/custom_code/services/poket_cosmos_allocation_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/poket_cosmos/poket_cosmos_island_inspector_modal.dart';
import 'package:pocket_mates_app/custom_code/widgets/poket_cosmos/poket_cosmos_resident_island_view.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_talk_engine.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_language_guard_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_gang_group_language_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/pocketgang/pocketgang_language_picker.dart';
import 'package:pocket_mates_app/custom_code/widgets/pocketgang/pocketgang_models.dart';
import 'package:pocket_mates_app/custom_code/widgets/pocketgang/poket_focus_page.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:emoji_picker_flutter/emoji_picker_flutter.dart';
import 'package:google_fonts/google_fonts.dart' hide Config;
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart' show kIsWeb, ValueListenable;
import 'package:image/image.dart' as img;
import 'dart:io';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_language_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_mate_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_action_chat_service.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shimmer/shimmer.dart';
import 'package:video_compress/video_compress.dart';
import 'package:video_player/video_player.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:pocket_mates_app/custom_code/widgets/avatar/vector_avatar_config.dart';
import 'package:pocket_mates_app/custom_code/widgets/avatar/vector_avatar_widget.dart';
import '../image_viewer.dart';
import 'package:pocket_mates_app/custom_code/widgets/ai_prompt_service.dart'
    show AIService;
import 'package:pocket_mates_app/custom_code/widgets/gallery_search_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/verified_switch_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/thread_feed_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/doodle_background_painter.dart';
import 'package:pocket_mates_app/custom_code/widgets/kids/pocket_kids_nature_scenery_background.dart';
import 'package:pocket_mates_app/custom_code/widgets/kids/pocket_world_mode_selection_dialog.dart';
import 'package:pocket_mates_app/custom_code/services/app_store_review_service.dart';

import 'package:pocket_mates_app/custom_code/widgets/poster_designer/template_gallery_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/poki_games_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/nearby_users_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/chess_game_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/teams/user_search_dialog.dart';
import 'package:pocket_mates_app/custom_code/widgets/teams/teams_service.dart';
import 'live_task_tile.dart';
import 'package:pocket_mates_app/custom_code/widgets/courses_widget.dart';
import 'package:pocket_mates_app/custom_code/widgets/english_learning_hub_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/pocketgang/pocketgang_team_management_widget.dart';
import 'package:pocket_mates_app/custom_code/widgets/pocketgang/pocketgang_dashboard_widget.dart';
import 'package:pocket_mates_app/custom_code/widgets/pocketgang/pocketgang_diagram_hub_widget.dart';
import 'package:pocket_mates_app/custom_code/widgets/pocketgang/pocketgang_modular_plus_sheet.dart';
import 'package:pocket_mates_app/custom_code/widgets/pocketgang/pocketgang_todo_widget.dart';
import 'package:pocket_mates_app/custom_code/widgets/pocketgang/pocketgang_ideas_board_widget.dart';
import 'package:pocket_mates_app/custom_code/widgets/pocketgang/pocketgang_calendar_widget.dart';
import 'package:pocket_mates_app/custom_code/widgets/pocketgang/pocket_spend_page.dart';
import 'package:pocket_mates_app/custom_code/services/pocketgang_tools_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocketgang_task_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/snap/snap_view_dialog.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/english_hub_level_group_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/chat_ranking_trail_widget.dart';
import 'package:pocket_mates_app/flutter_flow/flutter_flow_theme.dart';
import 'package:pocket_mates_app/auth/auth_helper.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_fortress_defense_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_score_level_engine.dart';
import 'package:pocket_mates_app/custom_code/widgets/main_profile_widget.dart';
import 'package:pocket_mates_app/custom_code/widgets/kids/pocket_kids_robots_data.dart';

class WhatsAppGroupChat extends ConsumerStatefulWidget {
  final double? width;
  final double? height;
  final String groupId;
  final String groupName;
  final String? groupImage;
  final bool showBackButton;
  final bool isAdminView;
  final Map<String, dynamic>? avatarConfig;

  const WhatsAppGroupChat({
    super.key,
    this.width,
    this.height,
    required this.groupId,
    required this.groupName,
    this.groupImage,
    this.showBackButton = true,
    this.isAdminView = false,
    this.avatarConfig,
  });

  @override
  ConsumerState<WhatsAppGroupChat> createState() => _WhatsAppGroupChatState();
}

class _WhatsAppGroupChatState extends ConsumerState<WhatsAppGroupChat>
    with TickerProviderStateMixin {
  final Set<String> _pendingRankFetchUserIds = {};
  void _fetchUserRankAsync(String targetId) {
    if (targetId.isEmpty || _pendingRankFetchUserIds.contains(targetId)) return;
    if (PocketRobotService.isRobotId(targetId) ||
        PocketPresidentService.isPresidentId(targetId)) return;
    _pendingRankFetchUserIds.add(targetId);
    PocketRankingService.fetchUserGlobalRank(targetId)
        .then((rank) {
          if (rank > 0) {
            _userGlobalRankCache[targetId] = rank;
            if (mounted) safeSetState(() {});
          }
        })
        .catchError((_) {})
        .whenComplete(() {
          _pendingRankFetchUserIds.remove(targetId);
        });
  }

  static const Color accentColor = Color(0xFFFFFC00);
  static const Color appBarColor = Color(0xFF121B22);
  final _supabase = Supabase.instance.client;
  String get _groupMessagesTable =>
      PocketKidsService.isKidAccount ? 'kids_group_messages' : 'group_messages';
  final _teamsService = TeamsService();
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();
  final _focusNode = FocusNode();
  final _imagePicker = ImagePicker();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final stt.SpeechToText _speechToText = stt.SpeechToText();
  bool _isSttListening = false;

  // PocketScore Avatar Caches to ensure instant & accurate display
  static final Map<String, VectorAvatarConfig> _userAvatarConfigCache = {};
  static final Map<String, int> _userPocketScoreCache = {};
  static final Map<String, int> _userPocketStageCache = {};
  static final Map<String, int> _userGlobalRankCache = {};
  static final Map<String, String?> _userPhotoUrlCache = {};
  static final Map<String, bool> _userIsPrivateCache = {};
  final Set<String> _fetchingAvatarUserIds = {};

  late String _currentUserId;
  bool _isRecording = false;
  List<Map<String, dynamic>> _groupMembers = [];
  String? _userRole; // 'admin' or 'member'
  bool _isSending = false;
  bool _isCorrectingText = false;
  bool _showEmojiPicker = false;
  Map<String, dynamic>? _replyMessage;
  bool _showScrollToBottom = false;
  List<Map<String, dynamic>> _filteredMembers = [];
  bool _showMentionSuggestions = false;
  String? _mentionQuery;

  // 🏆 Segmented Chat / Ranking Trail View State
  int _activeChatTabIndex = 0; // 0 = Chat, 1 = Ranking Trail
  late final PageController _chatTabPageController;

  // Mate Fluency Streak & Conversation Starters
  int _mateStreakDays = 1;
  bool _isCoupledPartner = false;
  int _selectedTopicIndex = 0;

  // Editing state
  bool _isEditing = false;
  String? _editingMessageId;

  // AI analysis state
  final Map<String, String> _aiAnalyses = {};
  final Set<String> _loadingAnalysisMessageIds = {};

  // Active group identity (supports in-place instant shuffling without route replacement!)
  late String _currentGroupId;
  late String _currentGroupName;
  bool _isShuffling = false;

  bool _isAdminBlockedFromHub = false;
  bool _isAdminOnlyChat = false;

  bool get _isPersonalChat =>
      _currentGroupId.startsWith('p:') ||
      _currentGroupId.startsWith('m:') ||
      PocketRobotService.isRobotId(_currentGroupId) ||
      PocketPresidentService.isPresidentId(_currentGroupId);

  String get _personalPeerId {
    if (_currentGroupId.startsWith('p:') || _currentGroupId.startsWith('m:')) {
      return _currentGroupId.substring(2);
    }
    return _currentGroupId;
  }

  bool get _isKidMode =>
      PocketKidsService.isKidAccount ||
      _currentGroupId.startsWith('kid_') ||
      _currentGroupId.startsWith('p:kid_') ||
      (_isPersonalChat &&
          PocketKidsService.isAllowedKidMateId(_personalPeerId));

  bool get _isCurrentUserAdmin =>
      widget.isAdminView ||
      (_userRole?.toLowerCase() ?? '') == 'admin' ||
      AdminAuthService.isCurrentMasterAdmin();

  bool get _isAnnouncementOrPublicGroup {
    final name = _currentGroupName.toLowerCase().trim();
    return name.contains('announcement') || name.contains('public group');
  }

  bool get _isEnglishHubGroup {
    if (_isKidMode)
      return false; // Strict separation: Kids mode has NO English Hub!
    if (_isAnnouncementOrPublicGroup) {
      return false; // Announcement Group is Admin-only broadcast — NEVER trigger robots!
    }
    final name = _currentGroupName.toLowerCase().trim();
    final id = _currentGroupId.toLowerCase();
    return name.contains('english hub') ||
        name.contains('english learning') ||
        name.contains('english practice') ||
        name.contains('psc hub') ||
        name.contains('german hub') ||
        name.contains('hub') ||
        name.contains('english') ||
        id.contains('english') ||
        id.contains('hub');
  }

  /// 💑 Detects if the current conversation is the Private Poket Couple Group
  bool get _isPocketCoupleGroup {
    final lower = _currentGroupName.toLowerCase();
    return _currentGroupId == 'pocket_couple_default' ||
        lower == 'poket couple' ||
        lower == 'pocket couple' ||
        _currentGroupName.startsWith('💑 ');
  }

  /// 🏝️ Detects if the current conversation is an Island Neighbors Group
  bool get _isIslandNeighborsGroup {
    return PocketIslandGroupService.isIslandGroup(
        _currentGroupId, _currentGroupName);
  }

  /// Resolves the Celestial Colony for the current Island Neighbors Group
  CelestialColonyInfo? get _islandColonyInfo {
    if (!_isIslandNeighborsGroup) return null;
    final planetName =
        PocketIslandGroupService.extractPlanetName(_currentGroupName);
    final byName =
        PoketCosmosAllocationService.instance.getColonyByPlanetName(planetName);
    if (byName.code != 'EP' || planetName.toLowerCase().contains('earth')) {
      return byName;
    }
    // Fallback: Check user's own birth plot colony if group name is generic "Island Neighbors"
    final userPlot = PoketCosmosAllocationService.instance
            .getCachedUserPlot(_currentUserId) ??
        PoketCosmosAllocationService.instance.currentBirthPlot;
    if (userPlot != null) {
      return PoketCosmosAllocationService.instance
          .getColonyByPlanetName(userPlot.planetName);
    }
    return byName;
  }

  /// Navigates directly to the user's specific island in PoketCosmosResidentIslandView
  void _openIslandMapDirectly() {
    HapticFeedback.mediumImpact();
    final colony = _islandColonyInfo;
    if (colony != null) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => PoketCosmosResidentIslandView(
            targetPlanetCode: colony.code,
            targetWave: 1,
            userId: _currentUserId,
          ),
        ),
      );
    } else {
      PoketCosmosIslandInspectorModal.show(context);
    }
  }

  // 🤖 English Hub Autonomous Robot Simulation Timers & Rate Limiters
  Timer? _hubRobotIdleConversationTimer;
  Timer? _hubRobotReplyCooldownTimer;
  Timer? _hubCloudCleanupTimer;
  Timer? _hubAdminIdleEngagementTimer;
  bool _isEnglishHubRobotsEnabled = true;
  bool _isHubAdminAutomationEnabled = true;
  bool _isRobotReplyingToHuman = false;
  int _hubMinLevel = 1;
  int _hubMaxLevel = 90;

  // Instagram-style Mate Request & Inquiry state
  bool _isMate = false;
  bool _isOutgoingPendingRequest = false;
  Map<String, dynamic>? _incomingPendingRequest;

  // 🏆 PocketTalk 4-Day Spoken Pact State
  PocketTalkPact? _activePocketTalkPact;
  // ignore: unused_field
  int _userTrophyCount = 0;
  Timer? _pactActiveTimer;
  DateTime? _lastPactMinuteLogTime;

  // 🛠️ PocketGang Modular Tools & Dynamic Tabs State
  List<String> _gangInstalledTools = ['team_mgmt'];
  List<PocketGangTask> _gangTasks = [];
  RealtimeChannel? _gangToolsSubscription;

  // 🌐 PocketGang Allowed Languages State (Group-Wide)
  List<String> _gangAllowedLanguages = ['en', 'ml'];
  RealtimeChannel? _gangLanguagesSubscription;
  List<PinnedGroupMessage> _gangPinnedMessages = [];
  RealtimeChannel? _gangPinsSubscription;
  String? _highlightedMessageId;

  bool get _isEligibleForPocketGangWorkspace {
    if (_isKidMode) return false;
    return PocketGangToolsService.isEligibleForPocketGangTools(
      groupId: _currentGroupId,
      groupName: _currentGroupName,
    );
  }

  Future<void> _toggleEnglishSpeechDictation() async {
    if (_isSttListening) {
      await _speechToText.stop();
      safeSetState(() => _isSttListening = false);
      HapticFeedback.mediumImpact();
      return;
    }

    final available = await _speechToText.initialize(
      onError: (val) => safeSetState(() => _isSttListening = false),
      onStatus: (val) {
        if (val == 'done' || val == 'notListening') {
          safeSetState(() => _isSttListening = false);
        }
      },
    );

    if (available) {
      safeSetState(() => _isSttListening = true);
      HapticFeedback.mediumImpact();
      _speechToText.listen(
        onResult: (val) {
          safeSetState(() {
            _messageController.text = val.recognizedWords;
          });
        },
        listenOptions: stt.SpeechListenOptions(
          listenMode: stt.ListenMode.dictation,
          pauseFor: const Duration(seconds: 3),
        ),
      );
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Microphone or Speech Recognition not available'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    }
  }

  void _showEnglishTopicStartersModal() {
    final topics = [
      '🌟 What is the most exciting goal you are working towards this year?',
      '🎬 If you could only rewatch one movie for the rest of your life, which one and why?',
      '🌍 What is the most interesting place you have ever visited or dream of exploring?',
      '💡 What is a valuable lesson you learned recently that changed your thinking?',
      '☕ Are you a morning person or a night owl? What does your ideal productive day look like?',
      '🚀 If you were given \$1,000,000 to start any business tomorrow, what would you build?',
      '📚 What is an English idiom or phrase you recently discovered and found fascinating?',
      '🎧 What music, podcast, or creator inspires you the most when studying or working?',
      '🍲 What is your absolute favorite comfort food, and what memories does it bring back?',
      '🏆 What is an accomplishment you are proud of, whether big or small?',
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) => Container(
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                width: 38,
                height: 4,
                decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(2)),
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                const Text('💡', style: TextStyle(fontSize: 20)),
                const SizedBox(width: 8),
                Text(
                  'ENGLISH TOPIC STARTERS',
                  style: GoogleFonts.outfit(
                    color: Colors.amberAccent,
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.5,
                  ),
                ),
                const Spacer(),
                Text(
                  'Tap to insert',
                  style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.5), fontSize: 11),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Flexible(
              child: ListView.separated(
                shrinkWrap: true,
                itemCount: topics.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, i) {
                  final t = topics[i];
                  return InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () {
                      Navigator.pop(ctx);
                      safeSetState(() {
                        _messageController.text = t;
                      });
                      _focusNode.requestFocus();
                      HapticFeedback.lightImpact();
                    },
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white12),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              t,
                              style: GoogleFonts.inter(
                                color: Colors.white,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Icon(Icons.arrow_forward_ios_rounded,
                              color: Colors.amberAccent, size: 12),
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
    );
  }

  Widget _buildPocketGangHeaderRibbon() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFFEF3C7),
            Color(0xFFEFF6FF),
          ],
        ),
        border: Border(
          bottom: BorderSide(
            color: const Color(0xFFFFD700).withValues(alpha: 0.5),
            width: 1.2,
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2.5),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFFD700), Color(0xFFFF9800)],
              ),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('🏰', style: TextStyle(fontSize: 11)),
                const SizedBox(width: 4),
                Text(
                  'POCKET GANG',
                  style: GoogleFonts.outfit(
                    color: Colors.black,
                    fontWeight: FontWeight.w900,
                    fontSize: 10,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              '🎮 Play, chat & conquer quests together!',
              style: GoogleFonts.outfit(
                color: const Color(0xFF1E293B),
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          GestureDetector(
            onTap: () {
              final targetId = widget.groupId.startsWith('p:')
                  ? widget.groupId.substring(2)
                  : widget.groupId;
              PocketCitadelAttackPage.openForUser(
                context,
                userId: targetId,
                preferredPlanetCode: _islandColonyInfo?.code,
                preferredPlanetName: _islandColonyInfo?.planetName,
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
              decoration: BoxDecoration(
                color: const Color(0xFFFFD700),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text('⚔️', style: TextStyle(fontSize: 10)),
                  const SizedBox(width: 2),
                  Text(
                    'Citadel',
                    style: GoogleFonts.outfit(
                      color: Colors.black,
                      fontWeight: FontWeight.w800,
                      fontSize: 10,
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

  Widget _buildEnglishHubHeaderRibbon() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF0D1520),
        border: Border(
          bottom: BorderSide(
            color: const Color(0xFFFFD700).withValues(alpha: 0.25),
            width: 1.0,
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      child: Row(
        children: [
          // Minimal English Hub Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: const Color(0xFFFFD700).withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(5),
              border: Border.all(
                  color: const Color(0xFFFFD700).withValues(alpha: 0.4),
                  width: 0.8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('🇬🇧', style: TextStyle(fontSize: 10.5)),
                const SizedBox(width: 4),
                Text(
                  widget.groupName.contains('Lvl')
                      ? widget.groupName.replaceAll('English Hub', '').trim()
                      : 'ENGLISH HUB',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFFFFD700),
                    fontWeight: FontWeight.w800,
                    fontSize: 9.5,
                    letterSpacing: 0.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 6),
          // Tool items in a compact scrollable row
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                children: [
                  _buildHubRibbonChip(
                    icon: Icons.lightbulb_outline_rounded,
                    label: 'Topics',
                    color: const Color(0xFFFFD700),
                    onTap: _showEnglishTopicStartersModal,
                  ),
                  const SizedBox(width: 5),
                  _buildHubRibbonChip(
                    icon: Icons.psychology_alt_rounded,
                    label: 'AI Tutor',
                    color: const Color(0xFF38BDF8),
                    onTap: () {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: Colors.transparent,
                        builder: (context) => const AIEnglishTutorSheet(),
                      );
                    },
                  ),
                  const SizedBox(width: 5),
                  _buildHubRibbonChip(
                    icon: _isSttListening
                        ? Icons.mic_rounded
                        : Icons.mic_none_rounded,
                    label: _isSttListening ? 'Listening...' : 'Dictate',
                    color: _isSttListening
                        ? Colors.redAccent
                        : const Color(0xFF10B981),
                    onTap: _toggleEnglishSpeechDictation,
                  ),
                  const SizedBox(width: 5),
                  _buildHubRibbonChip(
                    icon: Icons.record_voice_over_rounded,
                    label: 'Drills',
                    color: const Color(0xFFA855F7),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const EnglishLearningHubPage()),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHubRibbonChip({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        onTap();
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: color.withValues(alpha: 0.35), width: 0.8),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 12),
            const SizedBox(width: 3.5),
            Text(
              label,
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _checkEnglishHubAdminBlock() async {
    if (!_isEnglishHubGroup) return;
    try {
      final res = await _supabase
          .from('user_tool_permissions')
          .select('is_blocked')
          .eq('user_id', _currentUserId)
          .eq('tool_name', 'English Hub')
          .maybeSingle();
      if (res != null && res['is_blocked'] == true) {
        safeSetState(() {
          _isAdminBlockedFromHub = true;
        });
      }
    } catch (_) {}
  }

  // UI related methods
  void safeSetState(VoidCallback fn) {
    if (mounted) setState(fn);
  }

  @override
  void initState() {
    super.initState();
    _currentGroupId = widget.groupId;
    _currentGroupName = widget.groupName;
    _chatTabPageController = PageController(initialPage: 0);
    InAppNotificationService.currentActiveChatId = _currentGroupId;
    // Audio Directive: Chat conversations should be silent (no game BGM)
    PocketGameAudioService.instance.stop();
    PocketAudioCallFeatureService.refresh();
    _currentUserId = _supabase.auth.currentUser?.id ?? ''; // Original line
    // Seed avatar cache from widget argument if provided
    if (widget.avatarConfig != null && _currentGroupId.startsWith('p:')) {
      final targetId = widget.groupId.substring(2);
      final cfg = widget.avatarConfig!;
      final stage = cfg['stage'] ?? cfg['learning_day'] ?? cfg['level'];
      final talisman = cfg['talismanId']?.toString();
      if (stage != null && stage is num && stage > 0) {
        _userAvatarConfigCache[targetId] =
            VectorAvatarConfig.getEvolutionAvatarForStage(
          stage.toInt().clamp(1, 90),
          talismanId: talisman,
        );
      }
    }
    // Assuming currentUserIdProvider is defined elsewhere if needed, otherwise keep original
    // _currentUserId = ref.read(currentUserIdProvider); // New line from user's snippet, commented out to avoid compile error if not defined
    _messageController.addListener(_onMessageChanged);
    // _setupSystemColor(); // New line from user's snippet, commented out to avoid compile error if not defined
    _fetchMembers();
    _loadMateStreak();
    _checkEnglishHubAdminBlock();
    _checkMateStatus();
    _startPactActiveTracker();

    // Do NOT auto-focus keyboard on chat entry (User Audio Directive: avoids obscuring messages)

    _scrollController.addListener(() {
      if (_scrollController.hasClients) {
        // Show FAB when scrolled away from bottom (bottom is offset 0 in reverse)
        final show = _scrollController.offset > 300;
        if (show != _showScrollToBottom) {
          safeSetState(() => _showScrollToBottom = show);
        }

        // Pagination Trigger: Call loadMoreMessages when reaching the top of scrollable area
        // In reverse: true, maxScrollExtent is the "top" (older messages)
        if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 250) {
          final notifier =
              ref.read(chatMessagesProvider(widget.groupId).notifier);
          if (notifier.hasMoreMessages && !notifier.isLoadingMore) {
            notifier.loadMoreMessages();
          }
        }
      }
    });

    _focusNode.addListener(() {
      if (!_focusNode.hasFocus) {
        safeSetState(() => _showEmojiPicker = false);
      }
    });

    // Cleanup trigger
    Future.microtask(() => ref
        .read(chatMessagesProvider(widget.groupId).notifier)
        .cleanupOldMessages());

    // 🤖 Initialize Hub Autonomous Robot Participation & Admin Community Engagement
    if (_isEnglishHubGroup) {
      _initEnglishHubRobotParticipation();
      _initHubAdminEngagementAutomation();
    }

    // 🛠️ Initialize PocketGang Group-Wide Tools & Tasks
    if (_isEligibleForPocketGangWorkspace) {
      _initPocketGangToolsAndTasks();
    }
  }

  Future<void> _initPocketGangToolsAndTasks() async {
    final tools = await PocketGangToolsService.instance
        .getInstalledTools(_currentGroupId);
    final tasks =
        await PocketGangTaskService.instance.getTasks(_currentGroupId);
    final languages = await PocketGangGroupLanguageService.instance
        .getAllowedLanguageCodes(_currentGroupId);
    if (mounted) {
      safeSetState(() {
        _gangInstalledTools = tools;
        _gangTasks = tasks;
        _gangAllowedLanguages = languages;
      });
    }
    _gangToolsSubscription = PocketGangToolsService.instance.subscribeToTools(
      groupId: _currentGroupId,
      onToolsChanged: () async {
        final updatedTools = await PocketGangToolsService.instance
            .getInstalledTools(_currentGroupId);
        final updatedTasks =
            await PocketGangTaskService.instance.getTasks(_currentGroupId);
        if (mounted) {
          safeSetState(() {
            _gangInstalledTools = updatedTools;
            _gangTasks = updatedTasks;
          });
        }
      },
    );
    _gangLanguagesSubscription =
        PocketGangGroupLanguageService.instance.subscribeToGangLanguages(
      groupId: _currentGroupId,
      onLanguagesChanged: () async {
        final updatedLangs = await PocketGangGroupLanguageService.instance
            .getAllowedLanguageCodes(_currentGroupId);
        if (mounted) {
          safeSetState(() {
            _gangAllowedLanguages = updatedLangs;
          });
        }
      },
    );

    // Initialize Group Pinned Messages
    if (!widget.groupId.startsWith('p:')) {
      final initialPins = await PocketPinnedGroupMessagesService.instance
          .getPinnedMessages(_currentGroupId);
      if (mounted) {
        safeSetState(() => _gangPinnedMessages = initialPins);
      }
      _gangPinsSubscription =
          PocketPinnedGroupMessagesService.instance.subscribeToPinnedMessages(
        groupId: _currentGroupId,
        onPinsChanged: () async {
          final updatedPins = await PocketPinnedGroupMessagesService.instance
              .getPinnedMessages(_currentGroupId);
          if (mounted) {
            safeSetState(() => _gangPinnedMessages = updatedPins);
          }
        },
      );
    }
  }

  Future<void> _initHubAdminEngagementAutomation() async {
    if (_isAnnouncementOrPublicGroup) {
      return; // Never automate inside Public / Announcement group
    }
    try {
      final prefs = await SharedPreferences.getInstance();
      _isHubAdminAutomationEnabled =
          prefs.getBool('hub_admin_automation_enabled_${widget.groupId}') ??
              true;
    } catch (_) {}
    if (!_isHubAdminAutomationEnabled) return;

    Future.delayed(const Duration(seconds: 3), () {
      if (mounted && _isHubAdminAutomationEnabled) {
        _sendHubAdminSelfIntroIfNeeded();
      }
    });
    _scheduleHubAdminIdleEngagement();
  }

  String _resolveHubTrackLabel() {
    final lower = _currentGroupName.toLowerCase();
    if (lower.contains('arabic')) return 'Arabic';
    if (lower.contains('german')) return 'German';
    if (lower.contains('psc')) return 'Kerala PSC';
    if (lower.contains('hindi')) return 'Hindi';
    return 'English';
  }

  Future<void> _sendHubAdminSelfIntroIfNeeded() async {
    try {
      final uid = SupaFlow.client.auth.currentUser?.id ?? '';
      if (uid.isEmpty || uid == PocketMateService.masterAdminUserId) return;

      final prefs = await SharedPreferences.getInstance();
      final introKey = 'hub_admin_intro_prompted_${widget.groupId}_$uid';
      if (prefs.getBool(introKey) == true) return;
      await prefs.setBool(introKey, true);

      final track = _resolveHubTrackLabel();
      String userName = 'Friend';
      try {
        final prof = await SupaFlow.client
            .from('profile')
            .select('name')
            .eq('user_id', uid)
            .maybeSingle();
        final n = prof?['name']?.toString().trim() ?? '';
        if (n.isNotEmpty) userName = n;
      } catch (_) {}

      final String introPrompt;
      if (track == 'Arabic') {
        introPrompt =
            '👋 Marhaban $userName! Welcome to the Arabic Hub! 🇸🇦\n\nPlease introduce yourself in 2–3 lines — your name, where you are from, and why you want to learn Arabic! 💬✨';
      } else if (track == 'German') {
        introPrompt =
            '👋 Hallo $userName! Welcome to the German Hub! 🇩🇪\n\nPlease introduce yourself in 2–3 lines — your name, city, and your German learning goal! 💬✨';
      } else if (track == 'Hindi') {
        introPrompt =
            '👋 Namaste $userName! Welcome to the Hindi Hub! 🇮🇳\n\nPlease introduce yourself in 2–3 lines — your name, where you are from, and practice saying "Mera naam ... hai"! 💬✨';
      } else if (track == 'Kerala PSC') {
        introPrompt =
            '👋 Welcome $userName to the Kerala PSC Hub! 🏛️\n\nPlease introduce yourself — your name, district, and which PSC exam you are preparing for! 💬✨';
      } else {
        introPrompt =
            '👋 Welcome $userName to the English Hub! 🇬🇧\n\nPlease give a quick Self-Introduction in English (2–3 lines: your name, where you are from, and your goal). Don\'t worry about mistakes — let\'s practice together! 💬✨';
      }

      await _postAdminHubAutomationMessage(
        content: introPrompt,
        type: 'self_intro_prompt',
      );
    } catch (_) {}
  }

  void _scheduleHubAdminIdleEngagement() {
    // 24/7 Hub automation is handled server-side by Supabase pg_cron (`admin_hub_auto_engagement`)
    // so there is zero client-side entry glitch and messages keep running even when Admin's phone is off.
    _hubAdminIdleEngagementTimer?.cancel();
  }

  Future<void> _showHubAutomationControlDialog() async {
    bool enabled = _isHubAdminAutomationEnabled;
    int intervalMins = 2;
    try {
      final row = await _supabase
          .from('admin_automation_config')
          .select('hub_auto_enabled, hub_auto_interval_minutes')
          .eq('id', 1)
          .maybeSingle();
      if (row != null) {
        enabled = row['hub_auto_enabled'] != false;
        intervalMins =
            (row['hub_auto_interval_minutes'] as num?)?.toInt() ?? 2;
      }
    } catch (_) {}
    if (!mounted) return;
    await showDialog<void>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setM) => AlertDialog(
          backgroundColor: const Color(0xFF111827),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
          title: Text(
            '⚡ 24/7 Hub Automation',
            style: GoogleFonts.outfit(
                color: Colors.white, fontWeight: FontWeight.w800),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                activeColor: const Color(0xFF10B981),
                title: const Text('All 5 Hubs Auto-Active',
                    style: TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w700)),
                subtitle: Text(
                  enabled
                      ? 'ON (Runs 24/7 on server even when offline)'
                      : 'OFF (Paused)',
                  style: const TextStyle(color: Colors.white60, fontSize: 12),
                ),
                value: enabled,
                onChanged: (v) => setM(() => enabled = v),
              ),
              const SizedBox(height: 12),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Message Gap (mins):',
                      style: TextStyle(color: Colors.white70, fontSize: 13)),
                  Row(
                    children: [
                      IconButton(
                        onPressed: intervalMins > 1
                            ? () => setM(() => intervalMins--)
                            : null,
                        icon: const Icon(Icons.remove_circle_outline,
                            color: Color(0xFFFFD600)),
                      ),
                      Text(
                        '${intervalMins}m',
                        style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 16),
                      ),
                      IconButton(
                        onPressed: intervalMins < 60
                            ? () => setM(() => intervalMins++)
                            : null,
                        icon: const Icon(Icons.add_circle_outline,
                            color: Color(0xFF10B981)),
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            ElevatedButton(
              onPressed: () async {
                Navigator.pop(ctx);
                safeSetState(() => _isHubAdminAutomationEnabled = enabled);
                try {
                  await _supabase.from('admin_automation_config').upsert({
                    'id': 1,
                    'hub_auto_enabled': enabled,
                    'hub_auto_interval_minutes': intervalMins,
                    'updated_at': DateTime.now().toUtc().toIso8601String(),
                  });
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.setBool(
                      'hub_admin_automation_enabled_${widget.groupId}',
                      enabled);
                } catch (_) {}
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(enabled
                          ? '⚡ Hub Automation ON (${intervalMins}m gap)'
                          : '⏸️ Hub Automation OFF'),
                      backgroundColor: enabled
                          ? const Color(0xFF059669)
                          : const Color(0xFF475569),
                    ),
                  );
                }
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF10B981),
                foregroundColor: Colors.black,
              ),
              child: const Text('Save'),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _checkAndSendHubAdminIdleLesson() async {
    try {
      if (_isAnnouncementOrPublicGroup) {
        return;
      }

      if (!_isHubAdminAutomationEnabled) return;

      final now = DateTime.now();

      final prefs = await SharedPreferences.getInstance();
      final lastKey = 'hub_admin_idle_last_ts_$_currentGroupId';
      final lastIdxKey = 'hub_admin_idle_idx_$_currentGroupId';
      final lastMs = prefs.getInt(lastKey) ?? 0;
      final nowMs = now.millisecondsSinceEpoch;
      if (nowMs - lastMs < const Duration(seconds: 9).inMilliseconds) {
        return;
      }

      final idx = prefs.getInt(lastIdxKey) ?? 0;
      await prefs.setInt(lastKey, nowMs);
      await prefs.setInt(lastIdxKey, idx + 1);

      final track = _resolveHubTrackLabel();
      final lessons = _getHubAdminIdleLessons(track);
      final slot = (idx % lessons.length) + 1;
      const greetings = [
        'Hi everyone! 👋 How are you all doing today?',
        'Hello mates! 😊 Ready to practice together?',
        'Hey team! ✨ Drop a quick message or question below!',
        'Good going everyone! 💪 Keep the streak alive!',
      ];
      final lesson = (idx % 4 == 0)
          ? greetings[(idx ~/ 4) % greetings.length]
          : _getHubAdmin30DayLesson(track, slot);

      await _postAdminHubAutomationMessage(
        content: lesson,
        type: 'idle_grammar_phrase_day_$slot',
      );

      // Auto-trim hub messages in background once total reaches 500+
      await EnglishHubLevelGroupService.trimHubMessagesIfOverLimit(
          _currentGroupId);
    } catch (_) {}
  }

  String _getHubAdmin30DayLesson(String track, int daySlot) {
    final lessons = _getHubAdminIdleLessons(track);
    final base = lessons[(daySlot - 1) % lessons.length];
    return '📅 Day $daySlot/30 Practice:\n$base';
  }

  Future<void> _maybeSendAdminMentionWelcome(String uid) async {
    try {
      if (!_isHubAdminAutomationEnabled) return;
      if (uid.isEmpty || uid == PocketMateService.masterAdminUserId) return;
      if (_isAnnouncementOrPublicGroup) {
        return;
      }
      final prefs = await SharedPreferences.getInstance();
      final mentionKey = 'hub_admin_mention_prompted_${widget.groupId}_$uid';
      if (prefs.getBool(mentionKey) == true) return;
      await prefs.setBool(mentionKey, true);

      String userName = 'Friend';
      try {
        final prof = await SupaFlow.client
            .from('profile')
            .select('name')
            .eq('user_id', uid)
            .maybeSingle();
        final n = prof?['name']?.toString().trim() ?? '';
        if (n.isNotEmpty) userName = n;
      } catch (_) {}

      final track = _resolveHubTrackLabel();
      final String msg;
      if (track == 'Arabic') {
        msg =
            '@$userName مَرْحَبًا بِكَ! أَهْلًا وَسَهْلًا فِيكَ!\n(Meaning: Welcome! Please share a short Arabic greeting or introduce yourself!)';
      } else if (track == 'German') {
        msg =
            '@$userName Hallo! Schön, dass du da bist! 👋\n(Meaning: Nice that you are here! Try saying "Ich heiße $userName"!)';
      } else if (track == 'Hindi') {
        msg =
            '@$userName नमस्ते! बहुत बढ़िया! 🙏\n(Meaning: Hello, great! Try replying with 1 Hindi sentence!)';
      } else if (track == 'Kerala PSC') {
        msg =
            '@$userName Welcome to Kerala PSC Hub! 🏛️\nKeep sharing daily GK questions & answers with everyone!';
      } else {
        msg =
            '@$userName Great to see you here! 👋\nPlease share a short English self-intro or reply to today\'s topic so everyone can practice together!';
      }

      await _postAdminHubAutomationMessage(
        content: msg,
        type: 'admin_mention_welcome',
      );
    } catch (_) {}
  }

  List<String> _getHubAdminIdleLessons(String track) {
    return HubAutomationContentBank.getAdminLessons(track);
  }

  Future<void> _postAdminHubAutomationMessage({
    required String content,
    required String type,
  }) async {
    try {
      final now = DateTime.now();
      final meta = {
        'is_admin_hub_automation': true,
        'automation_type': type,
        'sender_name': 'Musab Hira (Admin)',
        'admin_avatar': true,
      };
      try {
        await SupaFlow.client.from(_groupMessagesTable).insert({
          'group_id': _currentGroupId,
          'sender_id': PocketMateService.masterAdminUserId,
          'message_text': content,
          'message_type': 'text',
          'created_at': now.toIso8601String(),
          'metadata': meta,
        });
      } catch (_) {
        // Fallback when RLS requires sender_id == auth.uid() or null for non-admin clients
        await SupaFlow.client.from(_groupMessagesTable).insert({
          'group_id': _currentGroupId,
          'sender_id': null,
          'message_text': content,
          'message_type': 'text',
          'created_at': now.toIso8601String(),
          'metadata': meta,
        });
      }
      if (mounted) {
        ref
            .read(chatMessagesProvider(_currentGroupId).notifier)
            .addIncomingMessage(
              ChatMessage(
                id: 'hub_admin_${now.millisecondsSinceEpoch}',
                groupId: _currentGroupId,
                senderId: PocketMateService.masterAdminUserId,
                messageText: content,
                messageType: 'text',
                createdAt: now,
                isRead: true,
                senderProfile: const {
                  'name': 'Musab Hira (Admin)',
                  'role': 'admin',
                },
                metadata: meta,
              ),
            );
      }
    } catch (e) {
      debugPrint('Hub admin automation error: $e');
    }
  }

  Future<void> _initEnglishHubRobotParticipation() async {
    // 0. Load robot toggle preference
    try {
      final prefs = await SharedPreferences.getInstance();
      if (mounted) {
        safeSetState(() {
          _isEnglishHubRobotsEnabled =
              prefs.getBool('pocket_english_hub_robots_enabled') ?? true;
        });
      }
    } catch (_) {}

    // 1. Resolve level bracket from groupName e.g., 'English Hub (Lvl 6 - 11)'
    final bracketMatch =
        RegExp(r'lvl\s*(\d+)\s*-\s*(\d+)', caseSensitive: false)
            .firstMatch(widget.groupName);
    if (bracketMatch != null) {
      _hubMinLevel = int.tryParse(bracketMatch.group(1) ?? '1') ?? 1;
      _hubMaxLevel = int.tryParse(bracketMatch.group(2) ?? '90') ?? 90;
    }

    // 2. Schedule natural multi-robot combo dialogues if enabled
    if (_isEnglishHubRobotsEnabled) {
      _scheduleEnglishHubIdleRobotCheck(initial: true);
    }
  }

  void _scheduleEnglishHubIdleRobotCheck({bool initial = false}) {
    _hubRobotIdleConversationTimer?.cancel();
    if (!_isEnglishHubRobotsEnabled && _activeChatTabIndex != 1) return;
    final isRobotTab = _activeChatTabIndex == 1;
    // ⏱️ Start within 1-2 seconds on first open!
    // On Robot tab, robots continuously converse back and forth every 10-18 seconds!
    // On other tabs, steady background cadence every 35-50 seconds.
    final delaySeconds = initial
        ? (1 + math.Random().nextInt(2)) // 1 to 2 seconds instant kick-off
        : (isRobotTab
            ? (10 + math.Random().nextInt(8)) // 10 to 18 seconds
            : (35 + math.Random().nextInt(15))); // 35 to 50 seconds
    _hubRobotIdleConversationTimer =
        Timer(Duration(seconds: delaySeconds), () async {
      if (!mounted || !_isEnglishHubGroup) return;
      if (!_isEnglishHubRobotsEnabled && _activeChatTabIndex != 1) return;
      await _postAutonomousRobotComboDialogueIfIdle();
      if (mounted && _isEnglishHubGroup) {
        _scheduleEnglishHubIdleRobotCheck(initial: false);
      }
    });
  }

  /// 🤖 Trigger quick robot dialogue if the user specifically navigated to the Robot tab
  void _triggerImmediateRobotDialogueIfQuiet() {
    _hubRobotIdleConversationTimer?.cancel();
    _hubRobotIdleConversationTimer =
        Timer(const Duration(milliseconds: 600), () async {
      if (!mounted || !_isEnglishHubGroup || _activeChatTabIndex != 1) return;
      await _postAutonomousRobotComboDialogueIfIdle();
      if (mounted && _isEnglishHubGroup) {
        _scheduleEnglishHubIdleRobotCheck(initial: false);
      }
    });
  }

  List<EnglishHubDialogueTurn> _generateTrackHubRobotDialogueCombo(
      String track) {
    if (track == 'English') {
      return PocketRobotService.generateEnglishHubDialogueCombo(
        minLevel: _hubMinLevel,
        maxLevel: _hubMaxLevel,
      );
    }
    final robots = PocketRobotService.getRobotsForLevelBracket(
      _hubMinLevel,
      _hubMaxLevel,
    );
    if (robots.length < 2) {
      return PocketRobotService.generateEnglishHubDialogueCombo(
        minLevel: _hubMinLevel,
        maxLevel: _hubMaxLevel,
      );
    }
    final rng = math.Random();
    final r1 = robots[rng.nextInt(robots.length)];
    var r2 = robots[rng.nextInt(robots.length)];
    if (r2.id == r1.id && robots.length > 1) {
      r2 = robots[(robots.indexOf(r1) + 1) % robots.length];
    }

    final pairs = HubAutomationContentBank.getRobotDialoguePairs(track);

    final chosen = pairs[rng.nextInt(pairs.length)];
    return [
      EnglishHubDialogueTurn(
        robot: r1,
        text: chosen[0],
        typingDurationMs: 1100,
        pauseBeforeNextTurnMs: 2200,
      ),
      EnglishHubDialogueTurn(
        robot: r2,
        text: chosen[1],
        typingDurationMs: 1400,
        pauseBeforeNextTurnMs: 2600,
        replyToRobotName: r1.name,
        replyToText: chosen[0],
      ),
    ];
  }

  /// 🤖 Posts a natural gentle robot conversation (single topic turn) with real typing indicators
  Future<void> _postAutonomousRobotComboDialogueIfIdle() async {
    try {
      if (!mounted || !_isEnglishHubGroup) return;
      if (!_isEnglishHubRobotsEnabled && _activeChatTabIndex != 1) return;
      // Yield floor only if currently actively generating a direct tutor reply to human
      if (_isRobotReplyingToHuman) return;

      final track = _resolveHubTrackLabel();
      final turns = _generateTrackHubRobotDialogueCombo(track);
      if (turns.isEmpty) return;

      // Deliver each turn sequentially with a visible typing indicator
      for (int i = 0; i < turns.length; i++) {
        if (!mounted || !_isEnglishHubGroup) break;
        if (!_isEnglishHubRobotsEnabled && _activeChatTabIndex != 1) break;
        final turn = turns[i];

        // 1. Show live typing indicator for this specific robot
        PocketRobotService.setTyping(turn.robot.id, true);
        await Future.delayed(Duration(milliseconds: turn.typingDurationMs));
        if (!mounted || !_isEnglishHubGroup) {
          PocketRobotService.setTyping(turn.robot.id, false);
          break;
        }
        PocketRobotService.setTyping(turn.robot.id, false);

        // 2. Deliver message
        final msgTime = DateTime.now();
        final robotMsg = ChatMessage(
          id: 'hub_robot_${turn.robot.id}_${msgTime.millisecondsSinceEpoch}',
          groupId: _currentGroupId,
          senderId: turn.robot.id,
          messageText: turn.text,
          messageType: 'text',
          createdAt: msgTime,
          isRead: true,
          senderProfile: {
            'name': turn.robot.name,
            'profile_image_url': turn.robot.avatarUrl,
            'is_robot': true,
            'level': turn.robot.level,
          },
          replyToMessage: turn.replyToRobotName != null
              ? {
                  'sender_name': turn.replyToRobotName,
                  'message_text': turn.replyToText ?? '',
                }
              : null,
          metadata: {
            'is_robot': true,
            'robot_id': turn.robot.id,
            'robot_name': turn.robot.name,
            'robot_avatar': turn.robot.avatarUrl,
            'robot_level': turn.robot.level,
            'sender_name': turn.robot.name,
            if (turn.replyToRobotName != null) ...{
              'reply_to': {
                'sender_name': turn.replyToRobotName,
                'message_text': turn.replyToText ?? '',
              },
            },
          },
        );

        // Persist to Supabase group_messages so it syncs across users
        // NOTE: sender_id must be null because sender_id in group_messages is a UUID referencing users(id)
        try {
          await _supabase.from(_groupMessagesTable).insert({
            'group_id': _currentGroupId,
            'sender_id': null,
            'message_text': turn.text,
            'message_type': 'text',
            'created_at': msgTime.toIso8601String(),
            'metadata': {
              'is_robot': true,
              'robot_id': turn.robot.id,
              'robot_name': turn.robot.name,
              'robot_avatar': turn.robot.avatarUrl,
              'robot_level': turn.robot.level,
              'sender_name': turn.robot.name,
              if (turn.replyToRobotName != null) ...{
                'reply_to': {
                  'sender_name': turn.replyToRobotName,
                  'message_text': turn.replyToText ?? '',
                },
              },
            },
          });
        } catch (e) {
          debugPrint('Error persisting robot dialogue to Supabase: $e');
        }

        if (i == 0) {
          PushNotificationService.dispatchChatMessagePushNotification(
            senderId: turn.robot.id,
            senderName: turn.robot.name,
            messageText: turn.text,
            groupId: _currentGroupId,
            groupName: widget.groupName,
            isRobot: true,
          );
        }

        // Add to local chat provider state
        ref
            .read(chatMessagesProvider(_currentGroupId).notifier)
            .addIncomingMessage(robotMsg);

        // Natural pause before next robot chimes in
        if (i < turns.length - 1) {
          await Future.delayed(
              Duration(milliseconds: turn.pauseBeforeNextTurnMs));
        }
      }
    } catch (e) {
      debugPrint('Error posting autonomous hub dialogue combo: $e');
    }
  }

  /// 🤝 When a human learner speaks in English Hub, allow a relevant robot to respond
  /// politely after a natural delay (with live typing indicator), directly answering their input!
  void _triggerPoliteRobotReplyToHuman({
    required String humanText,
    required String senderName,
  }) {
    if (!_isEnglishHubGroup) return;
    if (!_isEnglishHubRobotsEnabled && _activeChatTabIndex != 1) return;
    if (_isRobotReplyingToHuman) return;

    _isRobotReplyingToHuman = true;
    _hubRobotReplyCooldownTimer?.cancel();

    // Fast, natural human reading delay: 500ms before robot starts typing
    Timer(const Duration(milliseconds: 500), () async {
      try {
        if (!mounted || !_isEnglishHubGroup) {
          _isRobotReplyingToHuman = false;
          return;
        }

        final track = _resolveHubTrackLabel();
        Map<String, dynamic>? reply;
        if (track == 'English') {
          reply = await PocketRobotService.generateEnglishHubRobotReply(
            minLevel: _hubMinLevel,
            maxLevel: _hubMaxLevel,
            humanMessageText: humanText,
            humanSenderName: senderName,
          );
        } else {
          final robots = PocketRobotService.getRobotsForLevelBracket(
            _hubMinLevel,
            _hubMaxLevel,
          );
          if (robots.isNotEmpty) {
            final chosenRobot = robots[math.Random().nextInt(robots.length)];
            final String replyText;
            if (track == 'Arabic') {
              replyText =
                  'أَهْلًا $senderName! مُمْتَازٌ جِدًّا! وَاصِلِ التَّعَلُّمَ كُلَّ يَوْمٍ.\n(Welcome $senderName! Very good! Keep learning every day!)';
            } else if (track == 'German') {
              replyText =
                  'Super, $senderName! Weiter so! Wie läuft dein Deutsch heute?\n(Great, $senderName! Keep it up! How is your German today?)';
            } else if (track == 'Hindi') {
              replyText =
                  'बहुत बढ़िया, $senderName! ऐसे ही रोज़ अभ्यास करते रहें!\n(Bahut badhiya, $senderName! Keep practicing like this every day!)';
            } else {
              replyText =
                  'Great point, $senderName! Keep practicing PSC PYQs daily — consistency wins the rank! 🏛️';
            }
            reply = {'robot': chosenRobot, 'text': replyText};
          }
        }

        if (reply == null || !mounted) {
          _isRobotReplyingToHuman = false;
          return;
        }

        final robot = reply['robot'] as PocketRobot;

        // Show live typing indicator for the replying robot (1.2s typing)
        PocketRobotService.setTyping(robot.id, true);
        await Future.delayed(const Duration(milliseconds: 1200));
        if (!mounted) {
          PocketRobotService.setTyping(robot.id, false);
          _isRobotReplyingToHuman = false;
          return;
        }
        PocketRobotService.setTyping(robot.id, false);

        final now = DateTime.now();
        final robotReplyMsg = ChatMessage(
          id: 'hub_reply_${robot.id}_${now.millisecondsSinceEpoch}',
          groupId: _currentGroupId,
          senderId: robot.id,
          messageText: reply['text'] as String,
          messageType: 'text',
          createdAt: now,
          isRead: true,
          senderProfile: {
            'name': robot.name,
            'profile_image_url': robot.avatarUrl,
            'is_robot': true,
            'level': robot.level,
          },
          replyToMessage: {
            'sender_name': senderName,
            'message_text': humanText,
          },
          metadata: {
            'is_robot': true,
            'robot_id': robot.id,
            'robot_name': robot.name,
            'robot_avatar': robot.avatarUrl,
            'robot_level': robot.level,
            'sender_name': robot.name,
            'reply_to': {
              'sender_name': senderName,
              'message_text': humanText,
            },
          },
        );

        // Persist to Supabase group_messages with null sender_id so UUID constraint passes
        try {
          await _supabase.from(_groupMessagesTable).insert({
            'group_id': _currentGroupId,
            'sender_id': null,
            'message_text': reply['text'],
            'message_type': 'text',
            'created_at': now.toIso8601String(),
            'metadata': {
              'is_robot': true,
              'robot_id': robot.id,
              'robot_name': robot.name,
              'robot_avatar': robot.avatarUrl,
              'robot_level': robot.level,
              'sender_name': robot.name,
              'reply_to': {
                'sender_name': senderName,
                'message_text': humanText,
              },
            },
          });
        } catch (e) {
          debugPrint('Error persisting robot reply to Supabase: $e');
        }

        PushNotificationService.dispatchChatMessagePushNotification(
          senderId: robot.id,
          senderName: robot.name,
          messageText: (reply['text'] ?? '').toString(),
          groupId: _currentGroupId,
          groupName: widget.groupName,
          isRobot: true,
        );

        // Add to local state cleanly
        ref
            .read(chatMessagesProvider(_currentGroupId).notifier)
            .addIncomingMessage(robotReplyMsg);
      } catch (e) {
        debugPrint('Error generating polite robot reply in hub: $e');
      } finally {
        // Enforce short 2-second cooldown in Robot tab so human can continuously chat & learn,
        // or 10 seconds in general tab.
        final cooldownSeconds = (_activeChatTabIndex == 1) ? 2 : 10;
        _hubRobotReplyCooldownTimer =
            Timer(Duration(seconds: cooldownSeconds), () {
          _isRobotReplyingToHuman = false;
        });
      }
    });
  }

  bool _isPresidentReplying = false;

  /// 🏛️ Trigger autonomous dignified reply from The President of Pocket World
  void _triggerPresidentialReplyToHuman({
    required String humanText,
    required String senderName,
  }) {
    if (_isPresidentReplying) return;
    _isPresidentReplying = true;

    Timer(const Duration(milliseconds: 700), () async {
      try {
        if (!mounted) {
          _isPresidentReplying = false;
          return;
        }

        // Show typing indicator for The President
        PocketRobotService.setTyping(PocketPresidentService.presidentId, true);
        await Future.delayed(const Duration(milliseconds: 1400));
        if (!mounted) {
          PocketRobotService.setTyping(
              PocketPresidentService.presidentId, false);
          _isPresidentReplying = false;
          return;
        }
        PocketRobotService.setTyping(PocketPresidentService.presidentId, false);

        // Formulate dignified presidential reply
        final replyText =
            await PocketPresidentService.generatePresidentRobotReply(
          userMessage: humanText,
          userName: senderName,
          currentUserId: _currentUserId,
        );

        final now = DateTime.now();
        final presMsg = ChatMessage(
          id: 'pres_reply_${now.millisecondsSinceEpoch}',
          groupId: _currentGroupId,
          senderId: PocketPresidentService.presidentId,
          messageText: replyText,
          messageType: 'text',
          createdAt: now,
          isRead: false,
          senderProfile: {
            'name': 'The President',
            'profile_image_url': PocketPresidentService.presidentAvatarUrl,
            'is_president': true,
            'golden_tick': true,
          },
          metadata: {
            'is_official': true,
            'is_president': true,
            'golden_tick': true,
            'president_title': 'Head of Poket World',
          },
        );

        // Also persist to PocketPresidentService & LocalSyncServer
        await PocketPresidentService.sendPresidentReplyToUser(
          targetUserId: _currentUserId,
          replyText: replyText,
          adminName: 'Presidential AI Desk',
          existingMessageId: presMsg.id,
        );

        // Add to local state cleanly
        ref
            .read(chatMessagesProvider(_currentGroupId).notifier)
            .addIncomingMessage(presMsg);
      } catch (e) {
        debugPrint('Error triggering presidential reply: $e');
      } finally {
        PocketRobotService.setTyping(PocketPresidentService.presidentId, false);
        _isPresidentReplying = false;
      }
    });
  }

  void _onMessageChanged() {
    final text = _messageController.text;
    if (text.contains('@')) {
      final lastAt = text.lastIndexOf('@');
      final query = text.substring(lastAt + 1);
      if (!query.contains(' ')) {
        safeSetState(() {
          _showMentionSuggestions = true;
          _mentionQuery = query;
          _filteredMembers = _groupMembers.where((m) {
            final profile = _safeGet(m['profile']);
            final name = (profile?['name'] ?? '').toString().toLowerCase();
            return name.contains(_mentionQuery!.toLowerCase());
          }).toList();
        });
      } else {
        safeSetState(() => _showMentionSuggestions = false);
      }
    } else {
      safeSetState(() => _showMentionSuggestions = false);
    }

    // Note: Rebuild swap was moved to ValueListenableBuilder in _buildInputArea
  }

  @override
  void dispose() {
    if (InAppNotificationService.currentActiveChatId == widget.groupId) {
      InAppNotificationService.currentActiveChatId = null;
    }
    _hubRobotIdleConversationTimer?.cancel();
    _hubRobotReplyCooldownTimer?.cancel();
    _hubCloudCleanupTimer?.cancel();
    _hubAdminIdleEngagementTimer?.cancel();
    PocketRobotService.clearAllTyping();
    _pactActiveTimer?.cancel();
    _messageController.removeListener(_onMessageChanged);
    _gangPinsSubscription?.unsubscribe();
    _messageController.dispose();
    _scrollController.dispose();
    _focusNode.dispose();
    _chatTabPageController.dispose();
    _gangToolsSubscription?.unsubscribe();
    super.dispose();
  }

  bool get _isEnglishHub {
    final name = widget.groupName.toLowerCase();
    return name.contains('english hub') ||
        name.contains('english learning') ||
        name.contains('english practice');
  }

  // Staged content for previews
  String? _stagedGalleryId;
  String? _stagedGalleryTitle;
  String? _stagedGalleryImage;
  String? _stagedThoughtId;
  String? _stagedThoughtText;
  Map<String, dynamic>? _stagedTool;
  String? _stagedVideoPath;
  String? _stagedDocumentPath;
  String? _stagedAudioPath;

  static final RegExp _uuidRegex = RegExp(
    r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
  );

  Future<void> _fetchUserAvatarConfigAsync(String targetId) async {
    if (targetId.isEmpty ||
        !_uuidRegex.hasMatch(targetId) ||
        PocketRobotService.isRobotId(targetId) ||
        PocketPresidentService.isPresidentId(targetId) ||
        targetId == 'mentor_animal_king_lion' ||
        targetId.startsWith('kid_bot_') ||
        PocketKidsService.isAllowedKidMateId(targetId) ||
        _fetchingAvatarUserIds.contains(targetId) ||
        _userAvatarConfigCache.containsKey(targetId)) {
      return;
    }

    _fetchingAvatarUserIds.add(targetId);
    try {
      final prefs = await SharedPreferences.getInstance();
      final cachedScore = prefs.getInt('user_pocket_score_$targetId');
      final cachedStage = prefs.getInt('user_pocket_stage_$targetId');
      if (cachedStage != null && cachedStage > 0) {
        final stage = cachedStage;
        final cfg =
            VectorAvatarConfig.getEvolutionAvatarForStage(stage.clamp(1, 90));
        _userAvatarConfigCache[targetId] = cfg;
        if (mounted) safeSetState(() {});
      }

      final profileRes = await _supabase
          .from('profile')
          .select(
              'pocket_score, learning_points, xp, day, learning_day, learning_stage, stage, level, avatar_config, equipped_talisman, talisman_id, profile_image_url, is_private')
          .eq('user_id', targetId)
          .maybeSingle();

      if (profileRes != null) {
        final score = (profileRes['pocket_score'] as num?)?.toInt() ??
            (profileRes['learning_points'] as num?)?.toInt() ??
            (profileRes['xp'] as num?)?.toInt() ??
            0;
        final rawDay = (profileRes['learning_day'] as num?)?.toInt() ??
            (profileRes['learning_stage'] as num?)?.toInt() ??
            (profileRes['stage'] as num?)?.toInt() ??
            (profileRes['level'] as num?)?.toInt() ??
            1;
        final stage = PocketScoreLevelEngine.calculateEffectiveLevel(
          day: rawDay,
          pocketScore: score,
        );
        final talismanId = profileRes['equipped_talisman']?.toString() ??
            profileRes['talisman_id']?.toString();

        final cfg = VectorAvatarConfig.getEvolutionAvatarForStage(
          stage.clamp(1, 90),
          talismanId: talismanId,
        );

        _userAvatarConfigCache[targetId] = cfg;
        _userPocketScoreCache[targetId] = score;
        _userPocketStageCache[targetId] = stage;
        _userPhotoUrlCache[targetId] =
            profileRes['profile_image_url']?.toString();
        _userIsPrivateCache[targetId] =
            PocketPrivacyAvatarFlipWidget.isProfilePrivate(profileRes);

        await prefs.setInt('user_pocket_score_$targetId', score);
        await prefs.setInt('user_pocket_stage_$targetId', stage);

        if (mounted) safeSetState(() {});
      }
    } catch (e) {
      debugPrint('Error fetching avatar config for $targetId: $e');
    } finally {
      _fetchingAvatarUserIds.remove(targetId);
    }
  }

  VectorAvatarConfig _getPersonalAvatarConfig(String targetId) {
    if (targetId == 'mentor_animal_king_lion' || targetId == 'kid_bot_100') {
      return PocketKidsAvatarSystem.getAvatarConfigForDay(100);
    }
    if (targetId.startsWith('kid_bot_')) {
      final d = int.tryParse(targetId.replaceFirst('kid_bot_', '')) ?? 1;
      return PocketKidsAvatarSystem.getAvatarConfigForDay(d);
    }
    if (PocketPresidentService.isPresidentId(targetId)) {
      return VectorAvatarConfig.getEvolutionAvatarForStage(90);
    }
    if (PocketRobotService.isRobotId(targetId)) {
      final robot = PocketRobotService.getRobotById(targetId) ??
          PocketRobotService.getRobotByLevel(1);
      final dynLvl = PocketRobotService.getDynamicLevel(robot);
      return VectorAvatarConfig.getEvolutionAvatarForStage(dynLvl);
    }

    // 1. Check in-memory avatar config cache
    if (_userAvatarConfigCache.containsKey(targetId)) {
      return _userAvatarConfigCache[targetId]!;
    }

    // 2. Check group members if available
    final member = _groupMembers.firstWhere(
      (m) => m['user_id'] == targetId,
      orElse: () => {},
    );
    final profile = member['profile'];
    if (profile != null) {
      final score = (profile['pocket_score'] as num?)?.toInt() ??
          (profile['learning_points'] as num?)?.toInt() ??
          (profile['xp'] as num?)?.toInt() ??
          0;
      final rawDay = (profile['day'] as num?)?.toInt() ??
          (profile['learning_day'] as num?)?.toInt() ??
          (profile['learning_stage'] as num?)?.toInt() ??
          (profile['stage'] as num?)?.toInt() ??
          (profile['level'] as num?)?.toInt() ??
          1;
      final lvl = PocketScoreLevelEngine.calculateEffectiveLevel(
        day: rawDay,
        pocketScore: score,
      );
      final talismanId = profile['equipped_talisman']?.toString() ??
          profile['talisman_id']?.toString();
      final cfg = VectorAvatarConfig.getEvolutionAvatarForStage(
        lvl.clamp(1, 90),
        talismanId: talismanId,
      );
      _userAvatarConfigCache[targetId] = cfg;
      return cfg;
    }

    // 3. Trigger asynchronous background fetch for targetId
    _fetchUserAvatarConfigAsync(targetId);

    // Default stage 1 Genesis (consistent evolution stage instead of random hash)
    return VectorAvatarConfig.getEvolutionAvatarForStage(1);
  }

  Future<void> _fetchMembers() async {
    if (_isPersonalChat) return;
    if (_currentGroupId == 'pocket_couple_default') {
      final uid = _currentUserId ?? '';
      Map<String, dynamic> myProf = {'name': 'You'};
      if (uid.isNotEmpty) {
        try {
          final supabase = ref.read(supabaseClientProvider);
          final p = await supabase
              .from('profile')
              .select('name, profile_image_url, pocket_score, learning_points, xp, learning_day, learning_stage, stage, level, avatar_config')
              .eq('user_id', uid)
              .maybeSingle();
          if (p != null) {
            myProf = Map<String, dynamic>.from(p);
          }
        } catch (_) {}
      }
      if (mounted) {
        setState(() {
          _groupMembers = [
            {
              'user_id': uid,
              'role': 'admin',
              'is_active': true,
              'profile': myProf,
            }
          ];
          _userRole = 'admin';
        });
      }
      return;
    }
    try {
      final supabase = ref.read(supabaseClientProvider);
      final List rawMembers = [];
      int offset = 0;
      while (offset < 5000) {
        final page = await supabase
            .from('group_members')
            .select('''
              *,
              profile:profile!profile_id(name, profile_image_url, pocket_score, learning_points, xp, learning_day, learning_stage, stage, level, avatar_config, equipped_talisman, talisman_id)
            ''')
            .eq('group_id', _currentGroupId)
            .eq('is_active', true)
            .range(offset, offset + 999);
        final batch = page as List;
        rawMembers.addAll(batch);
        if (batch.length < 1000) break;
        offset += 1000;
      }
      final members = rawMembers.map((m) {
        final profileData = _safeGet(m['profile']);
        return {
          ...Map<String, dynamic>.from(m),
          'profile': profileData,
        };
      }).toList();

      // Ensure members whose profile!profile_id join was null still get their real name & avatar from profile table
      final missingIds = members
          .where((m) {
            final p = m['profile'];
            final uid = m['user_id']?.toString() ?? '';
            return uid.isNotEmpty &&
                !uid.startsWith('pioneer_') &&
                !uid.startsWith('robot_') &&
                (p == null ||
                    p['name'] == null ||
                    p['name'].toString().trim().isEmpty);
          })
          .map((m) => m['user_id'].toString())
          .toSet()
          .toList();

      if (missingIds.isNotEmpty) {
        try {
          final fetched = await supabase
              .from('profile')
              .select(
                  'id, user_id, name, profile_image_url, pocket_score, learning_day, learning_stage, stage, level, bio, avatar_config, equipped_talisman, talisman_id')
              .inFilter('user_id', missingIds);
          final Map<String, Map<String, dynamic>> byUserId = {};
          for (final row in (fetched as List)) {
            final r = Map<String, dynamic>.from(row);
            final u = r['user_id']?.toString();
            if (u != null && u.isNotEmpty) byUserId[u] = r;
          }
          for (final m in members) {
            final uid = m['user_id']?.toString() ?? '';
            if (byUserId.containsKey(uid)) {
              m['profile'] = byUserId[uid];
            }
          }
        } catch (e) {
          debugPrint('Error hydrating missing member profiles: $e');
        }
      }

      // 🏝️ If this is an Island Neighbors group, show ONLY the 25 plot residents of THIS island!
      if (_isIslandNeighborsGroup) {
        final colony = _islandColonyInfo;
        if (colony != null) {
          try {
            final occupiedPlots = await PoketCosmosAllocationService.instance
                .getOccupiedPlotsForColony(colony, wave: 1);
            final Map<String, Map<String, dynamic>> existingByUid = {
              for (final m in members)
                if ((m['user_id']?.toString() ?? '').isNotEmpty)
                  m['user_id'].toString(): m,
            };
            final List<Map<String, dynamic>> islandOnly = [];
            for (final plot in occupiedPlots.take(25)) {
              if (plot.userId.isEmpty) continue;
              final existing = existingByUid[plot.userId];
              final existingProfile = existing?['profile'] is Map
                  ? Map<String, dynamic>.from(existing!['profile'] as Map)
                  : <String, dynamic>{};
              final plotAvatar = plot.userAvatar.isNotEmpty &&
                      !plot.userAvatar.startsWith('assets')
                  ? plot.userAvatar
                  : null;
              islandOnly.add({
                'group_id': _currentGroupId,
                'user_id': plot.userId,
                'role': existing?['role'] ?? (plot.isPresident ? 'admin' : 'member'),
                'is_active': true,
                'joined_at': existing?['joined_at'] ?? DateTime.now().toIso8601String(),
                'profile': {
                  ...existingProfile,
                  'name': (existingProfile['name']?.toString().trim().isNotEmpty == true)
                      ? existingProfile['name']
                      : plot.userName,
                  'profile_image_url':
                      (existingProfile['profile_image_url']?.toString().trim().isNotEmpty == true)
                          ? existingProfile['profile_image_url']
                          : plotAvatar,
                  'pocket_score': existingProfile['pocket_score'] ?? plot.pocketScore,
                  'learning_stage': existingProfile['learning_stage'] ?? plot.day.clamp(1, 90),
                  'stage': existingProfile['stage'] ?? plot.day.clamp(1, 90),
                  'level': existingProfile['level'] ?? plot.day.clamp(1, 90),
                  'plot_number': plot.plotNumber,
                  'is_pioneer': plot.userId.startsWith('pioneer_') ||
                      plot.userName.contains('Pioneer'),
                },
              });
            }
            members
              ..clear()
              ..addAll(islandOnly);
          } catch (e) {
            debugPrint('Error populating island neighbors in chat: $e');
          }
        }
      }

      final myMember = members.firstWhere((m) => m['user_id'] == _currentUserId,
          orElse: () => {});

      safeSetState(() {
        _groupMembers = members;
        _userRole = myMember['role'] ?? 'member';
      });
      await _fetchGroupAdminZoneLock();
    } catch (e) {
      debugPrint('Error fetching members: $e');
    }
  }

  bool _isEnglishOnly(String text) {
    for (int i = 0; i < text.length; i++) {
      final char = text[i];
      if (RegExp(r'\p{L}', unicode: true).hasMatch(char)) {
        if (!RegExp(r'[a-zA-Z]').hasMatch(char)) {
          return false;
        }
      }
    }
    return true;
  }

  Future<void> _loadMateStreak() async {
    if (!widget.groupId.startsWith('p:')) return;
    final mateUserId = widget.groupId.substring(2);
    try {
      if (mateUserId == 'mentor_animal_king_lion' ||
          mateUserId == 'kid_bot_100') {
        safeSetState(() {
          _mateStreakDays = 100;
        });
        return;
      }
      if (mateUserId.startsWith('kid_bot_')) {
        final dynLvl =
            int.tryParse(mateUserId.replaceFirst('kid_bot_', '')) ?? 1;
        safeSetState(() {
          _mateStreakDays = dynLvl;
        });
        return;
      }
      final isUuid = RegExp(r'^[0-9a-fA-F-]{36}$').hasMatch(mateUserId);
      if (!isUuid || PocketRobotService.isRobotId(mateUserId)) {
        final robot = PocketRobotService.getRobotById(mateUserId) ??
            PocketRobotService.getRobotByLevel(1);
        final dynLvl = PocketRobotService.getDynamicLevel(robot);
        safeSetState(() {
          _mateStreakDays = dynLvl;
        });
        return;
      }

      final prefs = await SharedPreferences.getInstance();
      final couplePartnerId =
          prefs.getString('pocket_spend_partner_id_$_currentUserId');
      if (couplePartnerId != null && couplePartnerId == mateUserId) {
        if (mounted) safeSetState(() => _isCoupledPartner = true);
      }
      final cachedStreak = prefs.getInt('mate_streak_${widget.groupId}');
      if (cachedStreak != null && cachedStreak > 0) {
        safeSetState(() {
          _mateStreakDays = cachedStreak;
        });
      }

      // Check cached score/stage first for instant UI response
      final cachedScore = prefs.getInt('user_pocket_score_$mateUserId');
      final cachedStage = prefs.getInt('user_pocket_stage_$mateUserId');
      if (cachedStage != null && cachedStage > 0) {
        final stage = cachedStage;
        _userPocketScoreCache[mateUserId] = cachedScore ?? 0;
        _userPocketStageCache[mateUserId] = stage;
        _userAvatarConfigCache[mateUserId] =
            VectorAvatarConfig.getEvolutionAvatarForStage(stage.clamp(1, 90));
        safeSetState(() {});
      }

      final profileRes = await _supabase
          .from('profile')
          .select(
              'daily_streak, day, learning_day, learning_stage, stage, level, pocket_score, learning_points, xp, avatar_config, equipped_talisman, talisman_id')
          .eq('user_id', mateUserId)
          .maybeSingle();

      if (profileRes != null) {
        final streak = (profileRes['daily_streak'] as num?)?.toInt() ?? 1;
        await prefs.setInt('mate_streak_${widget.groupId}', streak);

        final score = (profileRes['pocket_score'] as num?)?.toInt() ??
            (profileRes['learning_points'] as num?)?.toInt() ??
            (profileRes['xp'] as num?)?.toInt() ??
            0;

        final rawDay = (profileRes['learning_day'] as num?)?.toInt() ??
            (profileRes['learning_stage'] as num?)?.toInt() ??
            (profileRes['stage'] as num?)?.toInt() ??
            (profileRes['level'] as num?)?.toInt() ??
            1;

        final stage = PocketScoreLevelEngine.calculateEffectiveLevel(
          day: rawDay,
          pocketScore: score,
        );

        final talismanId = profileRes['equipped_talisman']?.toString() ??
            profileRes['talisman_id']?.toString();

        final config = VectorAvatarConfig.getEvolutionAvatarForStage(
          stage.clamp(1, 90),
          talismanId: talismanId,
        );

        _userAvatarConfigCache[mateUserId] = config;
        _userPocketScoreCache[mateUserId] = score;
        _userPocketStageCache[mateUserId] = stage;

        await prefs.setInt('user_pocket_score_$mateUserId', score);
        await prefs.setInt('user_pocket_stage_$mateUserId', stage);

        safeSetState(() {
          _mateStreakDays = streak;
        });
      }
    } catch (e) {
      debugPrint('Error loading mate profile & avatar: $e');
    }
  }

  Future<void> _checkMateStatus() async {
    if (!widget.groupId.startsWith('p:')) return;
    final otherUserId = widget.groupId.substring(2);
    final uid = _supabase.auth.currentUser?.id ?? '';
    if (uid.isEmpty || otherUserId.isEmpty) return;

    // 🤖 Robots & Presidents do NOT have PocketTalk Pacts / Streaks
    if (PocketRobotService.isRobotId(otherUserId) ||
        PocketPresidentService.isPresidentId(otherUserId) ||
        otherUserId.startsWith('robot_') ||
        otherUserId.startsWith('president_')) {
      if (mounted) {
        safeSetState(() {
          _activePocketTalkPact = null;
          _isMate = true;
          _isOutgoingPendingRequest = false;
          _incomingPendingRequest = null;
        });
      }
      return;
    }

    try {
      final evalResult = await PocketTrophyService.checkAndEvaluatePact(
          myId: uid, otherUserId: otherUserId);
      final pact = evalResult?.pact;
      final trophies = await PocketTrophyService.getTrophyCount(uid);
      if (mounted) {
        safeSetState(() {
          _activePocketTalkPact = pact;
          _userTrophyCount = trophies;
        });

        if (evalResult != null &&
            evalResult.didBreach &&
            evalResult.deductedTrophy) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.warning_amber_rounded,
                      color: Colors.white, size: 20),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      evalResult.message,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 12),
                    ),
                  ),
                ],
              ),
              backgroundColor: Colors.redAccent,
              duration: const Duration(seconds: 5),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }

      final mate = await PocketMateService.isMate(uid, otherUserId);
      if (mate) {
        if (mounted) {
          safeSetState(() {
            _isMate = true;
            _isOutgoingPendingRequest = false;
            _incomingPendingRequest = null;
          });
        }
        return;
      }

      final outgoing =
          await PocketMateService.hasPendingSentRequest(uid, otherUserId);
      final incoming =
          await PocketMateService.getPendingIncomingRequest(uid, otherUserId);

      // Restore / ensure any historical Mate Request appears as a chat bubble without duplicates
      unawaited(PocketActionChatService.syncHistoricalMateRequestMessage(
        myId: uid,
        otherUserId: otherUserId,
      ));
      unawaited(PocketActionChatService.syncHistoricalPocketTalkRequestMessage(
        myId: uid,
        otherUserId: otherUserId,
      ));

      if (mounted) {
        safeSetState(() {
          _isMate = false;
          _isOutgoingPendingRequest = outgoing;
          _incomingPendingRequest = incoming;
        });
      }
    } catch (e) {
      debugPrint('Error checking mate & pact status: $e');
    }
  }

  void _startPactActiveTracker() {
    if (!widget.groupId.startsWith('p:')) return;
    _pactActiveTimer?.cancel();
    // Every 60s of active presence in personal pact chat, log 1 minute towards today's 15 mins
    _pactActiveTimer = Timer.periodic(const Duration(seconds: 60), (_) {
      if (mounted && widget.groupId.startsWith('p:')) {
        _logPactMinute(1);
      }
    });
  }

  Future<void> _logPactMinute(int mins) async {
    if (!widget.groupId.startsWith('p:') || _currentUserId.isEmpty) return;
    final otherUserId = widget.groupId.substring(2);
    if (otherUserId.isEmpty) return;

    final now = DateTime.now();
    if (_lastPactMinuteLogTime != null &&
        now.difference(_lastPactMinuteLogTime!).inSeconds < 15) {
      return; // Throttle
    }
    _lastPactMinuteLogTime = now;

    try {
      final res = await PocketTrophyService.recordActiveChatMinutes(
        myId: _currentUserId,
        otherUserId: otherUserId,
        minutesToAdd: mins,
      );

      if (res.pact == null) return;

      final trophies = await PocketTrophyService.getTrophyCount(_currentUserId);

      if (mounted) {
        safeSetState(() {
          _activePocketTalkPact = res.pact;
          _userTrophyCount = trophies;
        });

        if (res.didUnlockTrophy) {
          _showTrophyUnlockDialog();
        } else if (res.didCompleteDayQuota) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Text('🎉', style: TextStyle(fontSize: 18)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Day ${res.pact!.streakDays} Goal Achieved! (15 mins done today) 🏆 Keep it up tomorrow!',
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 12.5),
                    ),
                  ),
                ],
              ),
              backgroundColor: const Color(0xFF10B981),
              duration: const Duration(seconds: 4),
              behavior: SnackBarBehavior.floating,
            ),
          );
        }
      }
    } catch (e) {
      debugPrint('Error logging pact minute: $e');
    }
  }

  void _showTrophyUnlockDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0F172A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Color(0xFFFFD700), width: 1.5),
        ),
        title: Column(
          children: [
            const Text('🏆', style: TextStyle(fontSize: 48)),
            const SizedBox(height: 8),
            Text(
              'PACT COMPLETED!',
              style: GoogleFonts.outfit(
                color: const Color(0xFFFFD700),
                fontWeight: FontWeight.w900,
                fontSize: 20,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Congratulations! You and your partner completed 15 minutes of English speaking every day for 4 consecutive days (1 Hour Total)!',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                  color: Colors.white, fontSize: 13, height: 1.4),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              decoration: BoxDecoration(
                color: const Color(0xFFFFD700).withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                    color: const Color(0xFFFFD700).withValues(alpha: 0.4)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.emoji_events_rounded,
                      color: Color(0xFFFFD700), size: 24),
                  const SizedBox(width: 8),
                  Text(
                    '+1 Spoken Trophy Earned! 🏆',
                    style: GoogleFonts.outfit(
                      color: const Color(0xFFFFD700),
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Pocket Talk trial completed! Choose whether to graduate to permanent Pocket Mates or find your next speaking partner.',
              textAlign: TextAlign.center,
              style: GoogleFonts.inter(
                  color: Colors.white70,
                  fontSize: 12,
                  fontWeight: FontWeight.w500),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFD700),
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    onPressed: () async {
                      Navigator.pop(ctx);
                      final otherUserId = widget.groupId.startsWith('p:')
                          ? widget.groupId.substring(2)
                          : '';
                      if (otherUserId.isNotEmpty) {
                        await PocketTrophyService.graduatePactToMates(
                          myId: _currentUserId,
                          otherUserId: otherUserId,
                        );
                        safeSetState(() {
                          _isMate = true;
                        });
                        await _sendMessage(
                          text:
                              '🤝 We graduated to Permanent Pocket Mates! 🏆✨',
                          messageType: 'text',
                        );
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                  '🤝 Connected as permanent Pocket Mates! Profiles unlocked.'),
                              backgroundColor: Color(0xFF10B981),
                            ),
                          );
                        }
                      }
                      _checkMateStatus();
                    },
                    child: Text(
                      'Become Permanent Pocket Mates 🤝',
                      style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: BorderSide(
                          color: Colors.white.withValues(alpha: 0.2)),
                      foregroundColor: Colors.white70,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      padding: const EdgeInsets.symmetric(vertical: 10),
                    ),
                    onPressed: () async {
                      Navigator.pop(ctx);
                      final otherUserId = widget.groupId.startsWith('p:')
                          ? widget.groupId.substring(2)
                          : '';
                      if (otherUserId.isNotEmpty) {
                        await PocketTrophyService.expirePact(
                          myId: _currentUserId,
                          otherUserId: otherUserId,
                        );
                        safeSetState(() {
                          _activePocketTalkPact = null;
                        });
                        if (mounted) {
                          Navigator.pop(context);
                        }
                      }
                    },
                    child: Text(
                      'Find Next Speaking Partner ⚡',
                      style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w600, fontSize: 12),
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

  Future<void> _acceptIncomingRequest() async {
    if (_incomingPendingRequest == null) return;
    final notifId = _incomingPendingRequest!['id']?.toString() ?? '';
    final senderId = widget.groupId.substring(2);
    final uid = _supabase.auth.currentUser?.id ?? '';

    HapticFeedback.mediumImpact();
    final success = await PocketMateService.acceptMateRequest(
      notificationId: notifId,
      myId: uid,
      senderId: senderId,
    );

    if (success && mounted) {
      safeSetState(() {
        _isMate = true;
        _incomingPendingRequest = null;
        _isOutgoingPendingRequest = false;
      });

      ref.read(conversationsProvider.notifier).refreshNow();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const Text('🎉', style: TextStyle(fontSize: 18)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'You and ${widget.groupName} are now Poket Mates! Chat unlocked.',
                  style: const TextStyle(
                      fontWeight: FontWeight.w600, color: Colors.black),
                ),
              ),
            ],
          ),
          backgroundColor: const Color(0xFFFFFC00),
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
        ),
      );
    }
  }

  Future<void> _declineIncomingRequest() async {
    if (_incomingPendingRequest == null) return;
    final notifId = _incomingPendingRequest!['id']?.toString() ?? '';
    final senderId = widget.groupId.substring(2);
    final uid = _supabase.auth.currentUser?.id ?? '';

    HapticFeedback.lightImpact();
    await PocketMateService.declineMateRequest(
      notificationId: notifId,
      myId: uid,
      senderId: senderId,
    );

    ref.read(conversationsProvider.notifier).refreshNow();

    if (mounted) {
      Navigator.pop(context);
    }
  }

  void _showMateFluencyStreakSheet(BuildContext context) {
    if (_isPocketCoupleGroup || _isCoupledPartner) return;
    HapticFeedback.mediumImpact();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        return Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            border: Border.all(
                color: const Color(0xFFFF8A00).withValues(alpha: 0.3)),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFFFF8A00).withValues(alpha: 0.15),
                blurRadius: 20,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 44,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF8A00), Color(0xFFE52E71)],
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFF8A00).withValues(alpha: 0.4),
                      blurRadius: 14,
                    ),
                  ],
                ),
                child: const Text('🔥', style: TextStyle(fontSize: 34)),
              ),
              const SizedBox(height: 14),
              Text(
                '$_mateStreakDays Day Fluency Streak!',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'You and ${widget.groupName} are building conversational mastery.',
                textAlign: TextAlign.center,
                style: GoogleFonts.inter(
                  color: Colors.white70,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white10),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.check_circle_rounded,
                            color: Color(0xFF22C55E), size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Daily English Chat Active (+15 XP)',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const Divider(color: Colors.white10, height: 20),
                    Row(
                      children: [
                        const Icon(Icons.shield_rounded,
                            color: Color(0xFF38BDF8), size: 20),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            'Citadel Streak Freeze Insurance Active 🛡️',
                            style: GoogleFonts.outfit(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(ctx),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFFC00),
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  child: Text(
                    'Keep Practicing English 💬',
                    style: GoogleFonts.outfit(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// 🌟 Friendship & Connection Emotional Dashboard (User Audio Directive: Right-swipe or tap opens connection dashboard)
  void _showFriendshipDashboardSheet(BuildContext context) {
    HapticFeedback.mediumImpact();
    final messages = ref.read(chatMessagesProvider(widget.groupId)).value ?? [];
    final otherUserId = widget.groupId.startsWith('p:')
        ? widget.groupId.substring(2)
        : widget.groupId;
    final mateName = widget.groupName;

    // 1. Calculate stats from local messages
    final myMsgs = messages.where((m) => m.senderId == _currentUserId).length;
    final mateMsgs = messages.where((m) => m.senderId != _currentUserId).length;
    final totalMsgs = myMsgs + mateMsgs;

    int wordsSpoken = 0;
    for (final m in messages) {
      if (m.messageText != null && m.messageText!.isNotEmpty) {
        wordsSpoken += m.messageText!
            .split(RegExp(r'\s+'))
            .where((w) => w.isNotEmpty)
            .length;
      }
    }

    // 2. Dynamic Connection / Friendship Score (0 - 100)
    int score = 25;
    score += (totalMsgs * 3).clamp(0, 35);
    score += (wordsSpoken > 50 ? 20 : (wordsSpoken * 0.4).toInt());
    if (myMsgs > 0 && mateMsgs > 0) score += 12; // Mutual exchange bonus
    score += (_mateStreakDays * 2).clamp(0, 15);
    score = score.clamp(15, 100);

    // Save to local storage without touching database
    SharedPreferences.getInstance().then((prefs) {
      prefs.setInt('friendship_score_${_currentUserId}_$otherUserId', score);
    });

    final String tierTitle;
    final Color tierColor;
    final IconData tierIcon;
    if (score >= 85) {
      tierTitle = 'Soul Mates ⚡';
      tierColor = const Color(0xFFFFD600);
      tierIcon = Icons.bolt_rounded;
    } else if (score >= 60) {
      tierTitle = 'Close Mates 🔥';
      tierColor = const Color(0xFFFF8A00);
      tierIcon = Icons.local_fire_department_rounded;
    } else if (score >= 35) {
      tierTitle = 'Growing Bond 🌱';
      tierColor = const Color(0xFF10B981);
      tierIcon = Icons.eco_rounded;
    } else {
      tierTitle = 'Sparking Friendship ✨';
      tierColor = const Color(0xFF38BDF8);
      tierIcon = Icons.auto_awesome_rounded;
    }

    final myRatio = totalMsgs > 0 ? ((myMsgs / totalMsgs) * 100).round() : 50;
    final mateRatio = 100 - myRatio;

    final dashTheme = _isPocketCoupleGroup
        ? PocketSpendPage.getCoupleTheme(
            PocketSpendPage.coupleThemeNotifier.value)
        : PocketSpendPage.getGroupTheme(
            PocketSpendPage.getGroupThemeNotifier(_currentGroupId).value);

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        return Container(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
          decoration: BoxDecoration(
            color: dashTheme.cardColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
            border: Border.all(
                color: tierColor.withValues(alpha: 0.35), width: 1.2),
            boxShadow: [
              BoxShadow(
                color: tierColor.withValues(alpha: 0.18),
                blurRadius: 24,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: dashTheme.subTextColor.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(tierIcon, color: tierColor, size: 22),
                  const SizedBox(width: 8),
                  Text(
                    'Friendship & Connection Dashboard',
                    style: GoogleFonts.outfit(
                      color: dashTheme.textColor,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                'Emotional bond & English practice with $mateName',
                style: GoogleFonts.inter(
                  color: Colors.white60,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 20),

              // Animated Circular Score Gauge
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 120,
                    height: 120,
                    child: CircularProgressIndicator(
                      value: score / 100.0,
                      strokeWidth: 8,
                      backgroundColor: Colors.white10,
                      valueColor: AlwaysStoppedAnimation<Color>(tierColor),
                    ),
                  ),
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '$score%',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        tierTitle,
                        style: GoogleFonts.outfit(
                          color: tierColor,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 22),

              // Message Balance Bar (You vs Mate)
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white10),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Message Exchange Ratio',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        Text(
                          '$totalMsgs total messages',
                          style: GoogleFonts.inter(
                            color: Colors.white60,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: Row(
                        children: [
                          Expanded(
                            flex: myRatio.clamp(5, 95),
                            child: Container(
                              height: 10,
                              color: const Color(0xFF10B981),
                            ),
                          ),
                          Expanded(
                            flex: mateRatio.clamp(5, 95),
                            child: Container(
                              height: 10,
                              color: const Color(0xFFFFD600),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                    color: Color(0xFF10B981),
                                    shape: BoxShape.circle)),
                            const SizedBox(width: 5),
                            Text('You: $myMsgs ($myRatio%)',
                                style: GoogleFonts.inter(
                                    color: Colors.white70, fontSize: 11)),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                                width: 8,
                                height: 8,
                                decoration: const BoxDecoration(
                                    color: Color(0xFFFFD600),
                                    shape: BoxShape.circle)),
                            const SizedBox(width: 5),
                            Text('$mateName: $mateMsgs ($mateRatio%)',
                                style: GoogleFonts.inter(
                                    color: Colors.white70, fontSize: 11)),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),

              // Two Info Cards: Words Spoken & 4-Day Spoken Pact
              Row(
                children: [
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.white10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.record_voice_over_rounded,
                              color: Color(0xFF38BDF8), size: 18),
                          const SizedBox(height: 6),
                          Text(
                            '$wordsSpoken Words',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Spoken in English',
                            style: GoogleFonts.inter(
                                color: Colors.white60, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(color: Colors.white10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.handshake_rounded,
                              color: Color(0xFFFFD600), size: 18),
                          const SizedBox(height: 6),
                          Text(
                            _activePocketTalkPact?.isAccepted == true
                                ? 'Day $_mateStreakDays/4'
                                : 'Active Pact',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            _activePocketTalkPact?.isAccepted == true
                                ? '4-Day Spoken Pact'
                                : 'Daily Practice',
                            style: GoogleFonts.inter(
                                color: Colors.white60, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(ctx),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFFC00),
                    foregroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                    padding: const EdgeInsets.symmetric(vertical: 13),
                  ),
                  child: Text(
                    'Close Dashboard',
                    style: GoogleFonts.outfit(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// 🌟 Right-to-Left Swipe Friendship & Compatibility Dashboard Drawer
  /// (User Audio Directive: Swiping right-to-left reveals full friendship, compatibility,
  /// love score, spoken streak & mate analytics dashboard. Dragging halfway snaps back to chat.)
  Widget _buildFriendshipDashboardDrawer(BuildContext context) {
    final messages =
        ref.watch(chatMessagesProvider(widget.groupId)).value ?? [];
    final otherUserId = widget.groupId.startsWith('p:')
        ? widget.groupId.substring(2)
        : widget.groupId;
    final mateName = ContactsNameService().getDisplayName(
      userId: otherUserId,
      fallbackName: widget.groupName,
    );

    // 1. Calculate stats from messages
    final myMsgs = messages.where((m) => m.senderId == _currentUserId).length;
    final mateMsgs = messages.where((m) => m.senderId != _currentUserId).length;
    final totalMsgs = myMsgs + mateMsgs;

    int wordsSpoken = 0;
    for (final m in messages) {
      if (m.messageText != null && m.messageText!.isNotEmpty) {
        wordsSpoken += m.messageText!
            .split(RegExp(r'\s+'))
            .where((w) => w.isNotEmpty)
            .length;
      }
    }

    // 2. Calculate dynamic Compatibility / Friendship Score (0 - 100)
    int score = 32;
    score += (totalMsgs * 3).clamp(0, 30);
    score += (wordsSpoken > 50 ? 20 : (wordsSpoken * 0.4).toInt());
    if (myMsgs > 0 && mateMsgs > 0) score += 12; // Mutual exchange bonus
    score += (_mateStreakDays * 2).clamp(0, 15);
    score = score.clamp(20, 100);

    final String tierTitle;
    final Color tierColor;
    final IconData tierIcon;
    final String tierSubtitle;
    if (score >= 85) {
      tierTitle = 'Soul Mates ⚡';
      tierColor = const Color(0xFFFFD600);
      tierIcon = Icons.bolt_rounded;
      tierSubtitle = 'Deep mutual connection & regular English practice';
    } else if (score >= 60) {
      tierTitle = 'Close Companions 🔥';
      tierColor = const Color(0xFFFF8A00);
      tierIcon = Icons.local_fire_department_rounded;
      tierSubtitle = 'High compatibility & active spoken conversation';
    } else if (score >= 40) {
      tierTitle = 'Growing Bond 🌱';
      tierColor = const Color(0xFF10B981);
      tierIcon = Icons.eco_rounded;
      tierSubtitle = 'Consistent progress & daily conversation exchange';
    } else {
      tierTitle = 'Sparking Friendship ✨';
      tierColor = const Color(0xFF38BDF8);
      tierIcon = Icons.auto_awesome_rounded;
      tierSubtitle =
          'Start speaking and sharing daily moments to grow your bond';
    }

    final myRatio = totalMsgs > 0 ? ((myMsgs / totalMsgs) * 100).round() : 50;
    final mateRatio = 100 - myRatio;
    final mateStage = _userPocketStageCache[otherUserId] ?? 1;

    final dashTheme = _isPocketCoupleGroup
        ? PocketSpendPage.getCoupleTheme(
            PocketSpendPage.coupleThemeNotifier.value)
        : PocketSpendPage.getGroupTheme(
            PocketSpendPage.getGroupThemeNotifier(_currentGroupId).value);

    return Drawer(
      width: MediaQuery.of(context).size.width * 0.88,
      backgroundColor: dashTheme.bgGradient.first,
      child: SafeArea(
        child: Column(
          children: [
            // Header: Title & Close Action
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: Colors.white10)),
              ),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_ios_new_rounded,
                        color: Colors.white70, size: 18),
                    onPressed: () => Navigator.of(context).pop(),
                    tooltip: 'Back to Chat',
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Friendship & Connection',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Compatibility & Mate Analytics',
                          style: GoogleFonts.inter(
                            color: Colors.white54,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: tierColor.withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                      border:
                          Border.all(color: tierColor.withValues(alpha: 0.4)),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(tierIcon, color: tierColor, size: 14),
                        const SizedBox(width: 4),
                        Text(
                          '$score%',
                          style: GoogleFonts.outfit(
                            color: tierColor,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Scrollable Content
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // 1. Dual Avatars Connection Card
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF131B2E),
                          Color(0xFF0F172A),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: tierColor.withValues(alpha: 0.3), width: 1.2),
                      boxShadow: [
                        BoxShadow(
                          color: tierColor.withValues(alpha: 0.12),
                          blurRadius: 16,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            // My Avatar
                            Column(
                              children: [
                                Container(
                                  width: 52,
                                  height: 52,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: const Color(0xFF10B981),
                                        width: 2),
                                  ),
                                  child: ClipOval(
                                    child: VectorAvatarWidget(
                                      config: _getPersonalAvatarConfig(
                                          _currentUserId),
                                      size: 52,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'You',
                                  style: GoogleFonts.outfit(
                                    color: Colors.white70,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),

                            // Glowing Connecting Line & Heart/Bolt
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 14),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width: 28,
                                        height: 2,
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              const Color(0xFF10B981),
                                              tierColor,
                                            ],
                                          ),
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.all(6),
                                        decoration: BoxDecoration(
                                          color:
                                              tierColor.withValues(alpha: 0.2),
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                              color: tierColor, width: 1.5),
                                        ),
                                        child: Icon(tierIcon,
                                            color: tierColor, size: 16),
                                      ),
                                      Container(
                                        width: 28,
                                        height: 2,
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              tierColor,
                                              const Color(0xFFFFFC00),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    tierTitle,
                                    style: GoogleFonts.outfit(
                                      color: tierColor,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Mate Avatar
                            Column(
                              children: [
                                Container(
                                  width: 52,
                                  height: 52,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: const Color(0xFFFFFC00),
                                        width: 2),
                                  ),
                                  child: ClipOval(
                                    child: VectorAvatarWidget(
                                      config:
                                          _getPersonalAvatarConfig(otherUserId),
                                      size: 52,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 6),
                                ConstrainedBox(
                                  constraints:
                                      const BoxConstraints(maxWidth: 70),
                                  child: Text(
                                    mateName,
                                    style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),
                        Text(
                          tierSubtitle,
                          style: GoogleFonts.inter(
                            color: Colors.white60,
                            fontSize: 11.5,
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // 2. Key Metrics Grid (2x2)
                  Row(
                    children: [
                      // Spoken Practice Streak
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF131826),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.white10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Text('🔥',
                                      style: TextStyle(fontSize: 18)),
                                  const Spacer(),
                                  Text(
                                    '${_mateStreakDays}d',
                                    style: GoogleFonts.outfit(
                                      color: const Color(0xFFFF8A00),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Practice Streak',
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '$_mateStreakDays consecutive days',
                                style: GoogleFonts.inter(
                                  color: Colors.white54,
                                  fontSize: 10.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // Chat Depth / Words Spoken
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF131826),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.white10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.record_voice_over_rounded,
                                      color: Color(0xFF38BDF8), size: 18),
                                  const Spacer(),
                                  Text(
                                    '$wordsSpoken',
                                    style: GoogleFonts.outfit(
                                      color: const Color(0xFF38BDF8),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Chat Depth',
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                '$wordsSpoken words exchanged',
                                style: GoogleFonts.inter(
                                  color: Colors.white54,
                                  fontSize: 10.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 10),

                  Row(
                    children: [
                      // Level Alignment
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF131826),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.white10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.psychology_rounded,
                                      color: Color(0xFFA855F7), size: 18),
                                  const Spacer(),
                                  Text(
                                    'Stage $mateStage',
                                    style: GoogleFonts.outfit(
                                      color: const Color(0xFFA855F7),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Fluency Match',
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                'Stage $mateStage Spoken English',
                                style: GoogleFonts.inter(
                                  color: Colors.white54,
                                  fontSize: 10.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      // 4-Day Spoken Pact
                      Expanded(
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF131826),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.white10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.handshake_rounded,
                                      color: Color(0xFFFFD600), size: 18),
                                  const Spacer(),
                                  Text(
                                    '${_mateStreakDays.clamp(1, 4)}/4',
                                    style: GoogleFonts.outfit(
                                      color: const Color(0xFFFFD600),
                                      fontWeight: FontWeight.bold,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '4-Day Pact',
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                'Mutual commitment active',
                                style: GoogleFonts.inter(
                                  color: Colors.white54,
                                  fontSize: 10.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 14),

                  // 3. Message Exchange Ratio
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF131826),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Conversation Balance',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            Text(
                              '$totalMsgs total messages',
                              style: GoogleFonts.inter(
                                color: Colors.white54,
                                fontSize: 11,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: Row(
                            children: [
                              Expanded(
                                flex: myRatio.clamp(5, 95),
                                child: Container(
                                  height: 8,
                                  color: const Color(0xFF10B981),
                                ),
                              ),
                              Expanded(
                                flex: mateRatio.clamp(5, 95),
                                child: Container(
                                  height: 8,
                                  color: const Color(0xFFFFD600),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Container(
                                  width: 7,
                                  height: 7,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF10B981),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  'You: $myMsgs ($myRatio%)',
                                  style: GoogleFonts.inter(
                                    color: Colors.white70,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Container(
                                  width: 7,
                                  height: 7,
                                  decoration: const BoxDecoration(
                                    color: Color(0xFFFFD600),
                                    shape: BoxShape.circle,
                                  ),
                                ),
                                const SizedBox(width: 5),
                                Text(
                                  '$mateName: $mateMsgs ($mateRatio%)',
                                  style: GoogleFonts.inter(
                                    color: Colors.white70,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 14),

                  // 4. Common Interests & Topics Alignment
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF131826),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: Colors.white10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '🎯 Matched Practice Topics',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: [
                            'Daily Routines',
                            'Work & Career',
                            'Travel Dreams',
                            'English Slang',
                            'Confidence Drills'
                          ].map((topic) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.06),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                    color: Colors.white.withValues(alpha: 0.1)),
                              ),
                              child: Text(
                                topic,
                                style: GoogleFonts.inter(
                                  color: Colors.white70,
                                  fontSize: 11,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Return to chat button
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.arrow_back_rounded,
                          color: Colors.white70, size: 16),
                      label: Text(
                        'Return to Chat',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.white24),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14)),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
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

  static const List<Map<String, String>> _icebreakerTopics = [
    {
      'cat': '🧠 Deep & Fun',
      'emoji': '✨',
      'en':
          'If you could travel anywhere in the world tomorrow, which destination would you pick and why?',
      'hint': 'Talk about places you have always dreamed of visiting.'
    },
    {
      'cat': '🎬 Entertainment',
      'emoji': '🍿',
      'en':
          'What is the most memorable movie or show you have watched recently? What made it so good?',
      'hint': 'Describe the story or your favorite character.'
    },
    {
      'cat': '🚀 Ambition',
      'emoji': '🎯',
      'en':
          'What is one major skill or habit you are determined to master this year?',
      'hint': 'Share your learning or career goal.'
    },
    {
      'cat': '🍕 Food & Taste',
      'emoji': '🍳',
      'en':
          'If you could only eat one cuisine or favorite comfort food forever, what would it be?',
      'hint': 'Describe the taste and why it is special to you.'
    },
    {
      'cat': '⚡ Fast Debate',
      'emoji': '🔥',
      'en':
          'Do you prefer early mornings with quiet peace or late nights with high focus?',
      'hint': 'Explain when you feel most productive and creative.'
    },
    {
      'cat': '💡 Inspiration',
      'emoji': '🌟',
      'en':
          'What is the most useful piece of advice someone has ever given you?',
      'hint': 'Explain how that advice helped you in life.'
    },
    {
      'cat': '🎧 Hobbies',
      'emoji': '🎵',
      'en': 'What song or playlist always lifts your mood no matter what?',
      'hint': 'Tell why music plays an important role in your day.'
    },
    {
      'cat': '🏰 Superpowers',
      'emoji': '🦸',
      'en':
          'If you could have any superpower for 24 hours, how would you spend that day?',
      'hint': 'Think about flying, teleportation, or invisibility!'
    },
  ];

  void _showDailyIcebreakerModal() {
    HapticFeedback.mediumImpact();
    int currentIndex = _selectedTopicIndex;

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final topic =
                _icebreakerTopics[currentIndex % _icebreakerTopics.length];
            return Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius:
                    const BorderRadius.vertical(top: Radius.circular(28)),
                border: Border.all(
                    color: const Color(0xFFFFFC00).withValues(alpha: 0.3)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.7),
                    blurRadius: 20,
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 44,
                    height: 4,
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color:
                              const Color(0xFFFFFC00).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                              color: const Color(0xFFFFFC00)
                                  .withValues(alpha: 0.4)),
                        ),
                        child: Text(
                          '${topic['emoji']} ${topic['cat']}',
                          style: GoogleFonts.outfit(
                            color: const Color(0xFFFFFC00),
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: 'Shuffle Topic 🎲',
                        icon: const Icon(Icons.shuffle_rounded,
                            color: Color(0xFFFFFC00)),
                        onPressed: () {
                          HapticFeedback.lightImpact();
                          setModalState(() {
                            currentIndex =
                                (currentIndex + 1) % _icebreakerTopics.length;
                            _selectedTopicIndex = currentIndex;
                          });
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFF1E293B),
                          Color(0xFF0F172A),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                          color: Colors.white.withValues(alpha: 0.08)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '\"${topic['en']}\"',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            height: 1.4,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            const Icon(Icons.lightbulb_outline,
                                color: Color(0xFFFFD600), size: 14),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                topic['hint'] ?? '',
                                style: GoogleFonts.inter(
                                  color: Colors.white54,
                                  fontSize: 12,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: () {
                            HapticFeedback.lightImpact();
                            setModalState(() {
                              currentIndex =
                                  (currentIndex + 1) % _icebreakerTopics.length;
                              _selectedTopicIndex = currentIndex;
                            });
                          },
                          icon: const Icon(Icons.casino_outlined, size: 18),
                          label: const Text('🎲 Shuffle'),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: Colors.white,
                            side: const BorderSide(color: Colors.white24),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        flex: 2,
                        child: ElevatedButton.icon(
                          onPressed: () {
                            HapticFeedback.mediumImpact();
                            Navigator.pop(ctx);
                            _messageController.text = topic['en']!;
                            _messageController.selection =
                                TextSelection.fromPosition(
                              TextPosition(
                                  offset: _messageController.text.length),
                            );
                            _focusNode.requestFocus();
                          },
                          icon: const Icon(Icons.send_rounded, size: 18),
                          label: const Text('Insert into Chat 💬'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFFFC00),
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showInstantEnglishStarters() {
    HapticFeedback.lightImpact();
    const starters = [
      "Hey! How is your day going so far? 😊",
      "What exciting projects or tasks are you working on today?",
      "I was just thinking about our English practice goal!",
      "Any good movie, podcast, or series recommendations?",
      "Hope you are having an awesome and productive day!",
      "Quick question: What is your favorite way to unwind on weekends?",
      "Just checking in! How has your week been treating you?",
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
            border: Border.all(
                color: const Color(0xFFFFFC00).withValues(alpha: 0.3)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Text('✨', style: TextStyle(fontSize: 20)),
                  const SizedBox(width: 8),
                  Text(
                    'Instant English Starters',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              Text(
                'Tap any opener to insert it directly into your chat:',
                style: GoogleFonts.inter(color: Colors.white60, fontSize: 13),
              ),
              const SizedBox(height: 14),
              Flexible(
                child: ListView.separated(
                  shrinkWrap: true,
                  itemCount: starters.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 8),
                  itemBuilder: (context, i) {
                    final s = starters[i];
                    return InkWell(
                      onTap: () {
                        HapticFeedback.lightImpact();
                        Navigator.pop(ctx);
                        _messageController.text = s;
                        _messageController.selection =
                            TextSelection.fromPosition(
                          TextPosition(offset: _messageController.text.length),
                        );
                        _focusNode.requestFocus();
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 12),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.05),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: Colors.white10),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.chat_bubble_outline_rounded,
                                color: Color(0xFFFFFC00), size: 16),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                s,
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                            const Icon(Icons.arrow_forward_ios_rounded,
                                color: Colors.white30, size: 12),
                          ],
                        ),
                      ),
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

  Future<void> _polishEnglishDraft() async {
    final draft = _messageController.text.trim();
    if (draft.isEmpty) {
      _showInstantEnglishStarters();
      return;
    }

    safeSetState(() => _isCorrectingText = true);
    HapticFeedback.lightImpact();

    try {
      final prompt =
          '''You are an elite English fluency and communication assistant.
Transform the following draft message into natural, friendly, confident native English suitable for chatting with a friend or mate.
Keep the original meaning, intent, and casual/friendly tone intact.
Output ONLY the final polished sentence with NO explanations, NO markdown quotes, NO introductory greetings, and NO filler text.

Draft: "$draft"''';

      final res = await AIService().generateText(prompt: prompt);
      if (res.isSuccess && res.data != null && res.data!.trim().isNotEmpty) {
        final polished = res.data!.trim();
        _messageController.text = polished;
        _messageController.selection = TextSelection.fromPosition(
          TextPosition(offset: _messageController.text.length),
        );
        HapticFeedback.mediumImpact();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: const [
                  Text('✨ ', style: TextStyle(fontSize: 16)),
                  Expanded(
                    child: Text(
                      'Polished to Fluent English!',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
              backgroundColor: const Color(0xFF14532D),
              duration: const Duration(seconds: 2),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
          );
        }
      } else {
        throw Exception(res.error ?? 'Failed to polish text');
      }
    } catch (e) {
      debugPrint('Polish English error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Could not polish: $e'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    } finally {
      safeSetState(() => _isCorrectingText = false);
    }
  }

  Future<void> _explainOrCorrectMessage(ChatMessage message) async {
    final textToAnalyze = message.messageText;
    if (textToAnalyze == null || textToAnalyze.isEmpty) return;

    final messageId = message.id;

    // Toggle collapse if already analyzed
    if (_aiAnalyses.containsKey(messageId)) {
      safeSetState(() {
        _aiAnalyses.remove(messageId);
      });
      return;
    }

    // Toggle cancel if loading
    if (_loadingAnalysisMessageIds.contains(messageId)) {
      return;
    }

    safeSetState(() {
      _loadingAnalysisMessageIds.add(messageId);
    });

    try {
      final response = await AIService().generateText(
        prompt:
            'Analyze the following sentence written by a user learning English: "$textToAnalyze".\n'
            '1. Check for grammar, spelling, and phrasing errors.\n'
            '2. Provide the corrected sentence.\n'
            '3. Briefly explain the correction or suggest a better/more natural way to phrase it.\n'
            'Keep it very brief, friendly, and under 80 words.',
      );

      safeSetState(() {
        _loadingAnalysisMessageIds.remove(messageId);
        if (response.isSuccess && response.data != null) {
          _aiAnalyses[messageId] = response.data!;
        } else {
          _aiAnalyses[messageId] = 'Failed to analyze text. Please try again.';
        }
      });
    } catch (e) {
      safeSetState(() {
        _loadingAnalysisMessageIds.remove(messageId);
        _aiAnalyses[messageId] = 'Error: $e';
      });
    }
  }

  Future<String?> _sendMessage({
    String? text,
    String messageType = 'text',
    String? fileUrl,
    int? voiceDuration,
    String? galleryId,
    String? thoughtId,
    Map<String, dynamic>? metadata,
  }) async {
    if (_isSending) return null;
    if (_currentUserId.isEmpty) {
      AuthAlertBox.checkAuthAndShowAlert(context: context);
      return null;
    }

    // Filter out truly empty messages
    bool isEmpty = (text == null || text.trim().isEmpty) &&
        fileUrl == null &&
        galleryId == null &&
        thoughtId == null &&
        metadata == null;

    if (isEmpty && messageType == 'text') return null;

    final replyId = _replyMessage?['id'];
    _isSending = true;
    _messageController.clear();
    _focusNode.unfocus();
    FocusScope.of(context).unfocus();
    safeSetState(() {
      _replyMessage = null;
      _stagedGalleryId = null;
      _stagedThoughtId = null;
      _stagedTool = null;
      _stagedVideoPath = null;
      _stagedDocumentPath = null;
      _stagedAudioPath = null;
    });
    _scrollToBottom();

    // 🏷️ English Hub: Strict channel isolation (Tab 0: Human, Tab 1: Robot)
    if (_isEnglishHubGroup) {
      metadata = Map<String, dynamic>.from(metadata ?? {});
      final channel = _activeChatTabIndex == 1 ? 'robot' : 'human';
      metadata['hub_channel'] = channel;
    }

    try {
      final message = await ref
          .read(chatMessagesProvider(_currentGroupId).notifier)
          .sendMessage(
            text: text ?? '',
            messageType: messageType,
            fileUrl: fileUrl,
            voiceDuration: voiceDuration,
            replyToId: replyId,
            galleryId: galleryId,
            thoughtId: thoughtId,
            metadata: metadata,
          );

      if (_currentGroupId.startsWith('p:') && _currentUserId.isNotEmpty) {
        final otherUid = _currentGroupId.substring(2);
        PocketTrophyService.recordUserDailyChatActivity(
          senderId: _currentUserId,
          receiverId: otherUid,
        ).then((act) {
          if (act.didUnlockTrophy && mounted) {
            _showTrophyUnlockDialog();
          }
        });
        if (messageType == 'voice') {
          final voiceSecs = voiceDuration ?? 30;
          final mins = (voiceSecs / 60).ceil().clamp(1, 5);
          _logPactMinute(mins);
        } else {
          // 💬 Interactive text chatting also increments spoken/chat engagement (throttled by _logPactMinute)
          _logPactMinute(1);
        }
      }

      if (_isEnglishHubGroup && message != null) {
        _maybeSendAdminMentionWelcome(_currentUserId);
        final prefs = await SharedPreferences.getInstance();
        int currentPoints = prefs.getInt('english_hub_points') ?? 0;
        int pointsToAdd = messageType == 'voice' ? 5 : 1;
        await prefs.setInt('english_hub_points', currentPoints + pointsToAdd);

        // 📝 Track daily message count for 15-message verification
        final now = DateTime.now();
        final key =
            'english_hub_msgs_${_currentUserId}_${now.year}_${now.month}_${now.day}';
        int count = prefs.getInt(key) ?? 0;
        await prefs.setInt(key, count + 1);

        // Award unified Pocket Score for English group conversation
        await PocketFortressDefenseService.awardPoints(pointsToAdd);

        // 🤖 When human learner posts in English Hub ROBOT TAB (Tab 1), invite 1 level-bracket robot to reply politely
        if (_activeChatTabIndex == 1 &&
            text != null &&
            text.trim().isNotEmpty) {
          final myMember = _groupMembers.firstWhere(
            (m) => m['user_id'] == _currentUserId,
            orElse: () => {},
          );
          final myProfile = _safeGet(myMember['profile']);
          final senderName = (myProfile?['name'] ?? 'Friend').toString();
          _triggerPoliteRobotReplyToHuman(
            humanText: text.trim(),
            senderName: senderName,
          );
        }
      }

      if (message != null) {
        PocketFortressDefenseService.recordActivityPoints('group_chat');
      }

      // 🗣️ ASYNC REGIONAL LANGUAGE DETECTION & PRESIDENTIAL WARNING
      // Note: Normal PocketGang groups allow multi-language communication as selected upon creation.
      // Language enforcement strictly applies to English Hub, Pocket Talk pacts, and Direct 1-on-1 English learning chats.
      if (text != null &&
          text.trim().isNotEmpty &&
          !PocketPresidentService.isPresidentId(widget.groupId) &&
          !_isEligibleForPocketGangWorkspace) {
        final langCheck = PocketLanguageGuardService.checkMessage(text);
        if (!langCheck.isValid || !_isEnglishOnly(text)) {
          final detectedLang = langCheck.detectedWord ?? 'Regional Language';
          PocketLanguageGuardService.dispatchPresidentialWarning(
            userId: _currentUserId,
            detectedLanguage: detectedLang,
            messageSnippet: text,
            contextId: widget.groupId,
          ).then((sent) {
            if (sent && mounted) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: const Color(0xFF0F172A),
                  behavior: SnackBarBehavior.floating,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side:
                        const BorderSide(color: Color(0xFFFFD700), width: 1.2),
                  ),
                  content: Row(
                    children: [
                      const Text('🏛️', style: TextStyle(fontSize: 18)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'President Notice: Detected $detectedLang. Speak in English to earn Trophies!',
                          style: GoogleFonts.outfit(
                            color: const Color(0xFFFFD700),
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  duration: const Duration(seconds: 4),
                ),
              );
            }
          });
        }
      }

      if (widget.groupId.startsWith('p:')) {
        _logPactMinute(1);
        final otherUserId = widget.groupId.substring(2);
        final isRobotOrPres = PocketRobotService.isRobotId(otherUserId) ||
            PocketPresidentService.isPresidentId(otherUserId) ||
            otherUserId.startsWith('robot_') ||
            otherUserId.startsWith('president_');

        if (isRobotOrPres) {
          if (!_isMate) {
            safeSetState(() {
              _isMate = true;
              _isOutgoingPendingRequest = false;
            });
            PocketMateService.addMateLocally(_currentUserId, otherUserId);
          }

          // 🏛️ If communicating with The President, log inquiry and trigger autonomous dignified reply!
          if (PocketPresidentService.isPresidentId(otherUserId)) {
            final myName = ContactsNameService().getDisplayName(
                userId: _currentUserId, fallbackName: 'Learner');
            PocketPresidentService.sendUserMessageToPresident(
              userId: _currentUserId,
              messageText: text ??
                  (messageType == 'image'
                      ? '[Educational Photo/Card]'
                      : '[Message]'),
              messageType: messageType,
              fileUrl: fileUrl,
            );

            _triggerPresidentialReplyToHuman(
              humanText: text ?? '',
              senderName: myName,
            );
          }
        } else if (!_isMate) {
          // If a request was not yet sent, trigger it in the background without blocking message flow
          if (!_isOutgoingPendingRequest) {
            PocketMateService.sendMateRequest(
              senderId: _currentUserId,
              receiverId: otherUserId,
              message: text ?? 'Sent you a message request',
            ).then((_) {
              if (mounted) {
                safeSetState(() {
                  _isOutgoingPendingRequest = true;
                });
              }
            }).catchError((err) {
              debugPrint('Background mate request send: $err');
            });
          }
        }
      }

      return message?.id;
    } catch (e) {
      debugPrint('SendMessage Error: $e');
      _showErrorSnackBar('Failed to send: $e');
      return null;
    } finally {
      _isSending = false;
    }
  }

  void _confirmDelete(String messageId) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1F2C34),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text('Delete Message',
            style: TextStyle(color: Colors.white, fontSize: 18)),
        content: const Text('Are you sure you want to delete this message?',
            style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              ref
                  .read(chatMessagesProvider(widget.groupId).notifier)
                  .deleteMessage(messageId);
            },
            child: const Text('Delete',
                style: TextStyle(
                    color: Colors.redAccent, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _handleEditAction(ChatMessage message) {
    safeSetState(() {
      _isEditing = true;
      _editingMessageId = message.id;
      _messageController.text = message.messageText ?? '';
      _focusNode.requestFocus();
    });
  }

  void _cancelEditing() {
    safeSetState(() {
      _isEditing = false;
      _editingMessageId = null;
      _messageController.clear();
      _focusNode.unfocus();
    });
  }

  void _showBlockUserDialog(String otherUserId, String otherUserName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: Text('Block $otherUserName?',
            style: const TextStyle(color: Colors.white)),
        content: Text(
          'Are you sure you want to block $otherUserName? They will no longer be able to message you, and you will not see their content.',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await _blockUser(otherUserId);
            },
            child:
                const Text('Block', style: TextStyle(color: Colors.redAccent)),
          ),
        ],
      ),
    );
  }

  void _showUserOptionsDialog(String userId, String name) {
    if (userId == _currentUserId) return;

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1F2C34),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),
          Text(name,
              style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18)),
          const SizedBox(height: 24),
          ListTile(
            leading: const Icon(Icons.person_outline, color: Colors.blue),
            title: const Text('View Profile',
                style: TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.pop(context);
              PocketCitadelAttackPage.openForUser(
                context,
                userId: userId,
                targetName: name,
                targetDay: _userPocketStageCache[userId],
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.flag_outlined, color: Colors.orange),
            title: const Text('Report User',
                style: TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.pop(context);
              ReportHelper.showReportDialog(
                context: context,
                contentType: 'user',
                contentId: userId,
                contentTitle: name,
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.block, color: Colors.red),
            title:
                const Text('Block User', style: TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.pop(context);
              _showBlockUserDialog(userId, name);
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Future<void> _blockUser(String blockedId) async {
    try {
      await _supabase.from('blocks').insert({
        'blocker_id': _currentUserId,
        'blocked_id': blockedId,
      });

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('${widget.groupName} has been blocked.')),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error blocking user: $e')),
        );
      }
    }
  }

  void _showAdminHubBlockDialog(String otherUserId, String otherUserName) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title: Text('Admin Block: $otherUserName',
            style: const TextStyle(color: Colors.redAccent)),
        content: const Text(
          'Block this user from sending messages in the English Hub?',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(context);
              await _adminBlockUserFromHub(otherUserId);
            },
            child: const Text('Block User',
                style: TextStyle(
                    color: Colors.redAccent, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Future<void> _adminBlockUserFromHub(String blockedId) async {
    try {
      await _supabase.from('user_tool_permissions').upsert({
        'user_id': blockedId,
        'tool_name': 'English Hub',
        'is_blocked': true,
      }, onConflict: 'user_id, tool_name');

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('User successfully blocked from English Hub.'),
              backgroundColor: Colors.green),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Error blocking user: $e'),
              backgroundColor: Colors.red),
        );
      }
    }
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _handleRefresh() async {
    try {
      ref.invalidate(chatMessagesProvider(widget.groupId));
      ref.invalidate(conversationsProvider);
      await ref.read(chatMessagesProvider(widget.groupId).future);
      await _fetchMembers();
    } catch (e) {
      debugPrint('Refresh error: $e');
      _showSnackBar('Refresh failed: $e');
    }
  }

  Widget _buildShimmerLoading() {
    return Shimmer.fromColors(
      baseColor: const Color(0xFF1E293B),
      highlightColor: const Color(0xFF334155),
      child: ListView.builder(
        reverse: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 14,
        padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
        itemBuilder: (context, index) {
          final isMe = index % 2 == 0;
          final bubbleWidths = [
            170.0,
            240.0,
            130.0,
            210.0,
            280.0,
            150.0,
            220.0
          ];
          final bubbleWidth = bubbleWidths[index % bubbleWidths.length];
          final bubbleHeight =
              (index % 3 == 0) ? 56.0 : ((index % 3 == 1) ? 40.0 : 48.0);

          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 5),
            child: Row(
              mainAxisAlignment:
                  isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (!isMe) ...[
                  Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      color: Color(0xFF1E293B),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                Container(
                  width: bubbleWidth,
                  height: bubbleHeight,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(16),
                      topRight: const Radius.circular(16),
                      bottomLeft: isMe
                          ? const Radius.circular(16)
                          : const Radius.circular(4),
                      bottomRight: isMe
                          ? const Radius.circular(4)
                          : const Radius.circular(16),
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // --- 🏆 POCKET TALK: 4-DAY SPOKEN PACT & TROPHY HEADER RIBBON ---
  Widget _buildPocketTalkPactHeaderRibbon() {
    final pact = _activePocketTalkPact;
    if (pact == null || (pact.isCompleted && _isMate)) {
      return const SizedBox.shrink();
    }

    if (!widget.groupId.startsWith('p:')) {
      return const SizedBox.shrink();
    }

    final otherUserId = widget.groupId.substring(2);
    if (PocketRobotService.isRobotId(otherUserId) ||
        PocketPresidentService.isPresidentId(otherUserId) ||
        otherUserId.startsWith('robot_') ||
        otherUserId.startsWith('president_')) {
      return const SizedBox.shrink();
    }

    // ⚡ If pending request, show accept / waiting invite ribbon
    if (!pact.isAccepted) {
      final isSender = _currentUserId == pact.initiatorId;
      if (isSender) {
        // User Audio Directive: Don't show top pact banner until recipient accepts
        return const SizedBox.shrink();
      } else {
        return Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF1E1B4B), Color(0xFF0F172A)],
            ),
            border: Border(
              bottom: BorderSide(
                color: const Color(0xFF38BDF8).withValues(alpha: 0.5),
                width: 1.2,
              ),
            ),
          ),
          child: Row(
            children: [
              const Text('⚡', style: TextStyle(fontSize: 16)),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'PoketTalk 4-Day Spoken Request',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFF38BDF8),
                        fontSize: 11.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Chat daily for 4 days • English only • +1 Silver Trophy 🥈',
                      style: GoogleFonts.inter(
                        color: Colors.white60,
                        fontSize: 9.5,
                      ),
                    ),
                  ],
                ),
              ),
              TextButton(
                onPressed: () async {
                  HapticFeedback.lightImpact();
                  final success =
                      await PocketTrophyService.swapOrDeclinePartner(
                    myId: _currentUserId,
                    otherUserId: otherUserId,
                    reason: 'declined_request',
                  );
                  if (mounted && success) {
                    safeSetState(() {
                      _activePocketTalkPact = null;
                    });
                    unawaited(PocketTalkEngine.autoRefillPocketTalkPacts(
                        _currentUserId));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Poket Talk request declined'),
                        backgroundColor: Colors.grey,
                      ),
                    );
                    Navigator.pop(context);
                  }
                },
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white60,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                ),
                child: Text(
                  'Decline',
                  style: GoogleFonts.outfit(
                    fontSize: 11,
                    color: Colors.white70,
                  ),
                ),
              ),
              const SizedBox(width: 4),
              ElevatedButton(
                onPressed: () async {
                  HapticFeedback.mediumImpact();
                  final accepted = await PocketTrophyService.acceptPact(
                    myId: _currentUserId,
                    otherUserId: otherUserId,
                  );
                  if (mounted && accepted != null) {
                    safeSetState(() {
                      _activePocketTalkPact = accepted;
                    });
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                            '🤝 PoketTalk 4-Day Pact Accepted! Day 1 starts now.'),
                        backgroundColor: Color(0xFF10B981),
                      ),
                    );
                  }
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFFC00),
                  foregroundColor: Colors.black,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8)),
                ),
                child: Text(
                  'Accept 🤝',
                  style: GoogleFonts.outfit(
                    fontWeight: FontWeight.bold,
                    fontSize: 11.5,
                  ),
                ),
              ),
            ],
          ),
        );
      }
    }

    final myCompletedDays =
        (pact.user1Id == _currentUserId) ? pact.user1Days : pact.user2Days;
    final currentStreak =
        myCompletedDays > 0 ? myCompletedDays : pact.streakDays;
    final hasAttacked = pact.hasAttacked;
    final hasFought = pact.hasFought;
    final isCompleted =
        pact.isCompleted || (currentStreak >= 4 && hasAttacked && hasFought);
    final isMates = _isMate || pact.isMatesNow;

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: isCompleted
              ? [
                  const Color(0xFF0F172A),
                  const Color(0xFF1E293B),
                ]
              : [
                  const Color(0xFF0F172A),
                  const Color(0xFF1A1F36),
                ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border(
          bottom: BorderSide(
            color: isCompleted
                ? const Color(0xFF94A3B8).withValues(alpha: 0.6)
                : const Color(0xFFFFD700).withValues(alpha: 0.4),
            width: 1.0,
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // Top Row: Minimal Header, Trophy Badge & Rules Action
          Row(
            children: [
              Text(
                isCompleted
                    ? '🥈 POKETTALK MASTERED'
                    : '⚡ POKETTALK 4-DAY PACT',
                style: GoogleFonts.outfit(
                  color: isCompleted
                      ? const Color(0xFFE2E8F0)
                      : const Color(0xFFFFD700),
                  fontSize: 10.5,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 0.3,
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
                decoration: BoxDecoration(
                  color: isMates
                      ? Colors.green.withValues(alpha: 0.2)
                      : Colors.amber.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  isMates ? 'MATES 🤝' : 'SILVER TROPHY 🥈',
                  style: GoogleFonts.inter(
                    color: isMates
                        ? const Color(0xFF4ADE80)
                        : const Color(0xFFFBBF24),
                    fontSize: 8.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const Spacer(),
              // Rules button
              InkWell(
                onTap: _showPocketTalkRulesModal,
                borderRadius: BorderRadius.circular(6),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2.5),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: Colors.white24, width: 0.8),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.info_outline_rounded,
                          color: Colors.white70, size: 10),
                      const SizedBox(width: 3),
                      Text(
                        'RULES',
                        style: GoogleFonts.outfit(
                          color: Colors.white70,
                          fontSize: 8.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (currentStreak <= 1 && !isCompleted) ...[
                const SizedBox(width: 5),
                InkWell(
                  onTap: () => _showDay1SwapPartnerDialog(otherUserId),
                  borderRadius: BorderRadius.circular(6),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 5, vertical: 2.5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF6366F1).withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(
                          color: const Color(0xFF818CF8).withValues(alpha: 0.5),
                          width: 0.8),
                    ),
                    child: Text(
                      'SWAP 🔄',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFFA5B4FC),
                        fontSize: 8.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 5),

          // 📊 Interactive Step-by-Step Row: Day 1-4, Raid, Fight
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                // 4 Day Chat Ticks
                ...List.generate(4, (i) {
                  final dayNum = i + 1;
                  final isDone = currentStreak >= dayNum;
                  return Container(
                    margin: const EdgeInsets.only(right: 4),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 6, vertical: 2.5),
                    decoration: BoxDecoration(
                      color: isDone
                          ? const Color(0xFF10B981).withValues(alpha: 0.22)
                          : Colors.white.withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(
                        color:
                            isDone ? const Color(0xFF10B981) : Colors.white24,
                        width: 0.8,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          isDone
                              ? Icons.check_circle_rounded
                              : Icons.radio_button_unchecked_rounded,
                          size: 10,
                          color:
                              isDone ? const Color(0xFF10B981) : Colors.white54,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          'Day $dayNum',
                          style: GoogleFonts.outfit(
                            color: isDone ? Colors.white : Colors.white60,
                            fontWeight:
                                isDone ? FontWeight.bold : FontWeight.w500,
                            fontSize: 9.5,
                          ),
                        ),
                      ],
                    ),
                  );
                }),

                // Citadel Attack Tick (Interactive: Tapping navigates to Citadel Raid!)
                InkWell(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    final pName = ContactsNameService().getDisplayName(
                      userId: otherUserId,
                      fallbackName: _currentGroupName,
                    );
                    final pDay = _userPocketStageCache[otherUserId];
                    PocketCitadelAttackPage.openForUser(
                      context,
                      userId: otherUserId,
                      targetName: pName.isNotEmpty ? pName : null,
                      targetDay: (pDay != null && pDay > 0) ? pDay : null,
                    );
                  },
                  borderRadius: BorderRadius.circular(5),
                  child: Container(
                    margin: const EdgeInsets.only(right: 4),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 6, vertical: 2.5),
                    decoration: BoxDecoration(
                      color: hasAttacked
                          ? const Color(0xFF10B981).withValues(alpha: 0.22)
                          : const Color(0xFFEF4444).withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(
                        color: hasAttacked
                            ? const Color(0xFF10B981)
                            : const Color(0xFFEF4444).withValues(alpha: 0.7),
                        width: 0.8,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('⚔️', style: TextStyle(fontSize: 9.5)),
                        const SizedBox(width: 3),
                        Text(
                          hasAttacked ? 'Raid Done ✓' : '1 Raid Needed ➔',
                          style: GoogleFonts.outfit(
                            color: hasAttacked
                                ? const Color(0xFF4ADE80)
                                : const Color(0xFFFCA5A5),
                            fontWeight: FontWeight.bold,
                            fontSize: 9.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Citadel Fight Tick (Interactive: Tapping navigates to Citadel Fight!)
                InkWell(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    final pName = ContactsNameService().getDisplayName(
                      userId: otherUserId,
                      fallbackName: _currentGroupName,
                    );
                    final pDay = _userPocketStageCache[otherUserId];
                    PocketCitadelAttackPage.openForUser(
                      context,
                      userId: otherUserId,
                      targetName: pName.isNotEmpty ? pName : null,
                      targetDay: (pDay != null && pDay > 0) ? pDay : null,
                    );
                  },
                  borderRadius: BorderRadius.circular(5),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 6, vertical: 2.5),
                    decoration: BoxDecoration(
                      color: hasFought
                          ? const Color(0xFF10B981).withValues(alpha: 0.22)
                          : const Color(0xFFF59E0B).withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(
                        color: hasFought
                            ? const Color(0xFF10B981)
                            : const Color(0xFFF59E0B).withValues(alpha: 0.7),
                        width: 0.8,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('🥊', style: TextStyle(fontSize: 9.5)),
                        const SizedBox(width: 3),
                        Text(
                          hasFought ? 'Fight Done ✓' : '1 Fight Needed ➔',
                          style: GoogleFonts.outfit(
                            color: hasFought
                                ? const Color(0xFF4ADE80)
                                : const Color(0xFFFCD34D),
                            fontWeight: FontWeight.bold,
                            fontSize: 9.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),

          // Bottom Dashboard Summary text + Live Friendship Score
          Text(
            isCompleted
                ? '🥈 4-Day Spoken Pact Mastered! Silver Trophy awarded to your profile.'
                : currentStreak >= 4
                    ? '🥈 4 Days Chat Done! Silver Trophy unlocked • Keep chatting to boost Friendship Score!'
                    : '💬 Day $currentStreak/4 English Chat • Talk 4 days to earn 🥈 Silver Trophy!',
            style: GoogleFonts.inter(
              color: isCompleted
                  ? const Color(0xFFE2E8F0)
                  : const Color(0xFF94A3B8),
              fontSize: 9.0,
              fontWeight: isCompleted ? FontWeight.bold : FontWeight.normal,
            ),
          ),
          FutureBuilder<int>(
            future: PocketTrophyService.getFriendshipScore(
                _currentUserId, otherUserId),
            builder: (context, fSnap) {
              final fScore = fSnap.data ?? 0;
              final tierLabel =
                  PocketTrophyService.getFriendshipTierLabel(fScore);
              return Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  '🤝 Friendship Score: $fScore pts • $tierLabel',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF38BDF8),
                    fontSize: 9.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              );
            },
          ),

          if (isCompleted && !isMates) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF10B981).withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: const Color(0xFF10B981).withValues(alpha: 0.4),
                  width: 1,
                ),
              ),
              child: Row(
                children: [
                  const Text('🎉', style: TextStyle(fontSize: 14)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Pact Finished! Graduate to permanent Pocket Mates?',
                      style: GoogleFonts.inter(
                        color: Colors.white,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  ElevatedButton(
                    onPressed: () async {
                      HapticFeedback.mediumImpact();
                      final success =
                          await PocketTrophyService.graduatePactToMates(
                        myId: _currentUserId,
                        otherUserId: otherUserId,
                      );
                      if (mounted && success) {
                        safeSetState(() {
                          _isMate = true;
                        });
                        await _sendMessage(
                          text:
                              '🤝 We graduated to Permanent Pocket Mates! 🏆✨',
                          messageType: 'text',
                        );
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                  '🤝 Connected as permanent Pocket Mates! Profiles unlocked.'),
                              backgroundColor: Color(0xFF10B981),
                            ),
                          );
                        }
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFD700),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    child: Text(
                      'Become Mates 🤝',
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 11,
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                  TextButton(
                    onPressed: () async {
                      HapticFeedback.lightImpact();
                      await PocketTrophyService.expirePact(
                        myId: _currentUserId,
                        otherUserId: otherUserId,
                      );
                      if (mounted) {
                        safeSetState(() {
                          _activePocketTalkPact = null;
                        });
                        Navigator.pop(context);
                      }
                    },
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 6),
                      foregroundColor: Colors.white60,
                    ),
                    child: Text(
                      'Next Partner ⚡',
                      style: GoogleFonts.outfit(
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  void _showPocketTalkRulesModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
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
                const Text('🏆', style: TextStyle(fontSize: 24)),
                const SizedBox(width: 8),
                Text(
                  PocketLanguageService.localize(
                    en: 'PocketTalk 4-Day Spoken Pact',
                    ml: 'പോക്കറ്റ്ടോക്ക് 4-ഡേ സ്പോക്കൺ പാക്ട്',
                    ta: 'பாக்கெட்டாக் 4-நாள் பேசும் உடன்படிக்கை',
                    hi: 'पॉकेटटॉक 4-दिवसीय स्पोकन पैक्ट',
                  ),
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              PocketLanguageService.localize(
                en: 'A serious mutual agreement to build real conversational fluency in English.',
                ml: 'ഇംഗ്ലീഷ് സംസാരിക്കാനുള്ള കഴിവ് വളർത്തിയെടുക്കാനുള്ള പരസ്പര പ്രതിജ്ഞ.',
                ta: 'ஆங்கிலத்தில் பேசும் திறனை வளர்ப்பதற்கான பரஸ்பர உடன்படிக்கை.',
                hi: 'अंग्रेजी में वास्तविक बातचीत का प्रवाह बनाने के लिए एक गंभीर आपसी समझौता।',
              ),
              style: GoogleFonts.inter(color: Colors.white60, fontSize: 12.5),
            ),
            const SizedBox(height: 16),
            _buildRuleItem(
              icon: Icons.timer_outlined,
              title: PocketLanguageService.localize(
                en: '15 Minutes Daily (1 Hour Total)',
                ml: 'പ്രതിദിനം 15 മിനിറ്റ് (ആകെ 1 മണിക്കൂർ)',
                ta: 'தினசரி 15 நிமிடங்கள் (மொத்தம் 1 மணிநேரம்)',
                hi: 'प्रतिदिन 15 मिनट (कुल 1 घंटा)',
              ),
              desc: PocketLanguageService.localize(
                en: 'Speak or chat for at least 15 minutes each day for 4 consecutive days (15m x 4 = 60 mins total).',
                ml: 'തുടർച്ചയായി 4 ദിവസങ്ങളിൽ പ്രതിദിനം കുറഞ്ഞത് 15 മിനിറ്റ് ഇംഗ്ലീഷിൽ സംസാരിക്കുക അല്ലെങ്കിൽ ചാറ്റ് ചെയ്യുക (ആകെ 60 മിനിറ്റ്).',
                ta: 'தொடர்ந்து 4 நாட்களுக்கு தினமும் குறைந்தது 15 நிமிடங்கள் பேசவும் அல்லது அரட்டையடிக்கவும் (மொத்தம் 60 நிமிடங்கள்).',
                hi: 'लगातार 4 दिनों तक प्रतिदिन कम से कम 15 मिनट बोलें या चैट करें (कुल 60 मिनट)।',
              ),
              color: const Color(0xFF38BDF8),
            ),
            const SizedBox(height: 12),
            _buildRuleItem(
              icon: Icons.trending_down_rounded,
              title: PocketLanguageService.localize(
                en: 'Loss Aversion: Trophy Penalty',
                ml: 'ട്രോഫി പെനാൽറ്റി (കമ്മിയാവും)',
                ta: 'கோப்பை அபராதம் (குறைக்கப்படும்)',
                hi: 'ट्रॉफी पेनल्टी (नुकसान)',
              ),
              desc: PocketLanguageService.localize(
                en: 'If either person misses a day or stops chatting before completing 15 mins, the pact breaks and 1 Trophy is deducted from your profile!',
                ml: 'ആരെങ്കിലും ഒരു ദിവസം നഷ്ടപ്പെടുത്തുകയോ 15 മിനിറ്റ് തികയ്ക്കാതിരിക്കുകയോ ചെയ്താൽ പാക്ട് റദ്ദാകുകയും പ്രൊഫൈലിൽ നിന്ന് 1 ട്രോഫി കമ്മിയാവുകയും ചെയ്യും!',
                ta: 'யாராவது ஒரு நாளை தவறவிட்டால் அல்லது 15 நிமிடங்களை முடிப்பதற்குள் அரட்டையை நிறுத்தினால், ஒப்பந்தம் முறிந்து 1 கோப்பை கழிக்கப்படும்!',
                hi: 'यदि कोई भी व्यक्ति एक दिन छोड़ देता है या 15 मिनट पूरा करने से पहले चैट बंद कर देता है, तो पैक्ट टूट जाता है और 1 ट्रॉफी काट ली जाती है!',
              ),
              color: Colors.redAccent,
            ),
            const SizedBox(height: 12),
            _buildRuleItem(
              icon: Icons.g_translate_rounded,
              title: PocketLanguageService.localize(
                en: 'Strict English Only',
                ml: 'ഇംഗ്ലീഷ് മാത്രം സംസാരിക്കുക',
                ta: 'கண்டிப்பான ஆங்கிலம் மட்டுமே',
                hi: 'केवल सख्त अंग्रेजी',
              ),
              desc: PocketLanguageService.localize(
                en: 'All messages must be in English. Speaking other languages can be reported via AI check, resetting streak and deducting 50 Pocket Score.',
                ml: 'എല്ലാ സന്ദേശങ്ങളും ഇംഗ്ലീഷിൽ മാത്രമായിരിക്കണം. മറ്റ് ഭാഷകൾ ഉപയോഗിച്ചാൽ AI ചെക്ക് വഴി 50 പോക്കറ്റ് സ്കോർ കുറയുന്നതാണ്.',
                ta: 'அனைத்து செய்திகளும் ஆங்கிலத்தில் மட்டுமே இருக்க வேண்டும். பிற மொழிகளைப் பயன்படுத்தினால் 50 பாக்கெட் மதிப்பெண் கழிக்கப்படலாம்.',
                hi: 'सभी संदेश अंग्रेजी में होने चाहिए। अन्य भाषाओं में बोलने पर AI चेक द्वारा 50 पॉकेट स्कोर काटा जा सकता है।',
              ),
              color: Colors.amberAccent,
            ),
            const SizedBox(height: 12),
            _buildRuleItem(
              icon: Icons.emoji_events_rounded,
              title: PocketLanguageService.localize(
                en: '150-Trophy Master Graduation',
                ml: '150-ട്രോഫി മാസ്റ്റർ ഗ്രാജ്വേഷൻ',
                ta: '150-கோப்பை மாஸ்டர் பட்டமளிப்பு',
                hi: '150-ट्रॉफी मास्टर ग्रेजुएशन',
              ),
              desc: PocketLanguageService.localize(
                en: 'Completing all 4 days awards 1 Spoken Trophy 🏆 and unlocks mutual full profiles. Reach 150 Trophies to graduate at Level 90!',
                ml: '4 ദിവസവും വിജയകരമായി പൂർത്തിയാക്കിയാൽ 1 സിൽവർ ട്രോഫിയും 🏆 ഫുൾ പ്രൊഫൈൽ അൺലോക്കും ലഭിക്കും. ലെവൽ 90-ൽ ഗ്രാജ്വേറ്റ് ചെയ്യാൻ 150 ട്രോഫികൾ നേടുക!',
                ta: '4 நாட்களையும் முடித்தால் 1 பேசும் கோப்பை 🏆 மற்றும் முழு சுயவிவரம் திறக்கப்படும். நிலை 90 இல் தேர்ச்சி பெற 150 கோப்பைகளை அடையுங்கள்!',
                hi: 'सभी 4 दिन पूरे करने पर 1 स्पोकन ट्रॉफी 🏆 मिलती है और पूर्ण प्रोफाइल अनलॉक होती है। लेवल 90 पर स्नातक होने के लिए 150 ट्रॉफियां हासिल करें!',
              ),
              color: const Color(0xFFFFD700),
            ),
            const SizedBox(height: 12),
            _buildRuleItem(
              icon: Icons.swap_horiz_rounded,
              title: PocketLanguageService.localize(
                en: 'Day 1 Safe Swap Grace Period',
                ml: 'ഡേ 1 സേഫ് സ്വാപ്പ് ഗ്രേസ് പിരീഡ്',
                ta: 'நாள் 1 பாதுகாப்பான மாற்ற சலுகைக் காலம்',
                hi: 'डे 1 सुरक्षित स्वैप छूट अवधि',
              ),
              desc: PocketLanguageService.localize(
                en: 'Not feeling the vibe or partner inactive on Day 1? Swap partners with zero Trophy penalty! Automatic match refills ensure you never get stuck.',
                ml: 'ഡേ 1-ൽ പങ്കാളി സജീവമല്ലെങ്കിലോ മാറ്റം വേണമെങ്കിലോ ട്രോഫി നഷ്ടമില്ലാതെ പാർട്ണറെ മാറ്റാം!',
                ta: 'நாள் 1 இல் பார்ட்னர் செயல்படவில்லையா? எந்தக் கோப்பை அபராதமும் இல்லாமல் பார்ட்னரை மாற்றிக் கொள்ளுங்கள்!',
                hi: 'डे 1 पर पार्टनर सक्रिय नहीं है? बिना किसी ट्रॉफी पेनल्टी के पार्टनर बदलें!',
              ),
              color: const Color(0xFF818CF8),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRuleItem({
    required IconData icon,
    required String title,
    required String desc,
    required Color color,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.15),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Icon(icon, color: color, size: 18),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                desc,
                style: GoogleFonts.inter(
                  color: Colors.white70,
                  fontSize: 11.5,
                  height: 1.35,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showReportNonEnglishDialog() {
    final otherUserId =
        widget.groupId.startsWith('p:') ? widget.groupId.substring(2) : '';
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0F172A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: Colors.redAccent.withValues(alpha: 0.3)),
        ),
        title: Row(
          children: [
            const Icon(Icons.security_rounded,
                color: Colors.redAccent, size: 20),
            const SizedBox(width: 8),
            Text(
              'English Guard AI Report',
              style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'PocketTalk strictly enforces English-only speaking to build real fluency. Paste the non-English sentence or message below for immediate AI scanning:',
              style: GoogleFonts.inter(color: Colors.white70, fontSize: 12),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: controller,
              style: const TextStyle(color: Colors.white, fontSize: 13),
              decoration: InputDecoration(
                hintText: 'e.g. Enthoke vishesham... or Malayalam voice text',
                hintStyle: const TextStyle(color: Colors.white30, fontSize: 12),
                filled: true,
                fillColor: Colors.black26,
                border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                    borderSide: const BorderSide(color: Colors.white12)),
              ),
              maxLines: 2,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () async {
              final text = controller.text.trim();
              Navigator.pop(ctx);
              if (text.isEmpty || otherUserId.isEmpty) return;

              final didDetect =
                  await PocketTrophyService.reportNonEnglishMessage(
                reporterId: _currentUserId,
                violatorId: otherUserId,
                messageText: text,
              );

              if (!mounted) return;
              if (didDetect) {
                _checkMateStatus();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                        '🚨 Non-English confirmed! 50 Pocket Score deducted from offender and streak reset to Day 1.'),
                    backgroundColor: Colors.red,
                  ),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                        'AI scan did not detect non-English violation in the provided text.'),
                    backgroundColor: Colors.grey,
                  ),
                );
              }
            },
            child: const Text('AI Spot Check',
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _showDay1SwapPartnerDialog(String otherUserId) {
    String selectedReason = 'Not active / slow replies';
    final reasons = [
      'Not active / slow replies',
      'Speaking level mismatch',
      'Incompatible conversation style',
      'Looking for a different topic focus',
      '🚨 Inappropriate behavior (Report & Swap)',
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0F172A),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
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
                const SizedBox(height: 14),
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6366F1).withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(
                        Icons.swap_horiz_rounded,
                        color: Color(0xFFA5B4FC),
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Day 1 Safe Swap (Zero Penalty)',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Exchange partner today without losing any Trophies 🛡️',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF4ADE80),
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'Why would you like to swap speaking partners?',
                  style: GoogleFonts.inter(
                    color: Colors.white70,
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(height: 10),
                ...reasons.map((r) {
                  final isSelected = selectedReason == r;
                  final isReport = r.startsWith('🚨');
                  return InkWell(
                    onTap: () {
                      setModalState(() {
                        selectedReason = r;
                      });
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 6),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 9),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? (isReport
                                ? Colors.red.withValues(alpha: 0.2)
                                : const Color(0xFF6366F1)
                                    .withValues(alpha: 0.25))
                            : Colors.white.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: isSelected
                              ? (isReport
                                  ? Colors.redAccent
                                  : const Color(0xFF818CF8))
                              : Colors.white12,
                          width: isSelected ? 1.2 : 0.8,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isSelected
                                ? Icons.radio_button_checked
                                : Icons.radio_button_off,
                            color: isSelected
                                ? (isReport
                                    ? Colors.redAccent
                                    : const Color(0xFF818CF8))
                                : Colors.white38,
                            size: 17,
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              r,
                              style: GoogleFonts.inter(
                                color: isReport && isSelected
                                    ? Colors.redAccent
                                    : Colors.white,
                                fontSize: 12,
                                fontWeight: isSelected
                                    ? FontWeight.w600
                                    : FontWeight.normal,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: Text(
                          'Keep Partner',
                          style: GoogleFonts.inter(color: Colors.white54),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      flex: 2,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: selectedReason.startsWith('🚨')
                              ? Colors.redAccent
                              : const Color(0xFF6366F1),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                        ),
                        onPressed: () async {
                          Navigator.pop(ctx);
                          HapticFeedback.mediumImpact();

                          if (selectedReason.startsWith('🚨')) {
                            ReportHelper.showReportDialog(
                              context: context,
                              contentType: 'user',
                              contentId: otherUserId,
                              contentTitle: widget.groupName,
                            );
                          }

                          // Capture context-dependent objects before the async gap
                          final messenger = ScaffoldMessenger.of(context);
                          final navigator = Navigator.of(context);

                          final success =
                              await PocketTrophyService.swapOrDeclinePartner(
                            myId: _currentUserId,
                            otherUserId: otherUserId,
                            reason: selectedReason,
                          );

                          if (mounted && success) {
                            safeSetState(() {
                              _activePocketTalkPact = null;
                            });
                            unawaited(
                                PocketTalkEngine.autoRefillPocketTalkPacts(
                                    _currentUserId));

                            messenger.showSnackBar(
                              const SnackBar(
                                content: Text(
                                    '🔄 Partner swapped safely (0 Trophy penalty). Matching new speaking companion! ⚡'),
                                backgroundColor: Color(0xFF10B981),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                            navigator.pop();
                          }
                        },
                        child: Text(
                          selectedReason.startsWith('🚨')
                              ? 'Report & Swap 🔄'
                              : 'Confirm Swap (0 Penalty) 🔄',
                          style: GoogleFonts.outfit(
                            fontWeight: FontWeight.bold,
                            fontSize: 12.5,
                          ),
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

  @override
  Widget build(BuildContext context) {
    final ValueListenable<int> themeListenable = _isPocketCoupleGroup
        ? PocketSpendPage.coupleThemeNotifier
        : PocketSpendPage.getGroupThemeNotifier(
            _currentGroupId,
            defaultIndex: 0,
          );
    return ValueListenableBuilder<int>(
      valueListenable: themeListenable,
      builder: (context, activeThemeIdx, _) {
        final PocketSpendCoupleTheme? coupleTheme = _isPocketCoupleGroup
            ? PocketSpendPage.getCoupleTheme(activeThemeIdx)
            : (!_isPersonalChat
                ? PocketSpendPage.getGroupTheme(activeThemeIdx)
                : null);
        final backgroundColor = coupleTheme != null
            ? coupleTheme.bgGradient.first
            : const Color(0xFF070B0D);
        final appBarColor = coupleTheme != null
            ? coupleTheme.cardColor
            : const Color(0xFF121B22);
        final accentColor =
            coupleTheme != null ? coupleTheme.accent : const Color(0xFFFFD600);
        final appBarTextColor =
            coupleTheme != null ? coupleTheme.textColor : Colors.white;
        final appBarSubTextColor =
            coupleTheme != null ? coupleTheme.subTextColor : Colors.white60;

        final chatMessagesAsync = _currentGroupId == 'pocket_couple_default'
            ? const AsyncValue<List<ChatMessage>>.data([])
            : ref.watch(chatMessagesProvider(_currentGroupId));

        return Theme(
          data: (coupleTheme != null && !coupleTheme.isDark
                  ? ThemeData.light()
                  : ThemeData.dark())
              .copyWith(
            scaffoldBackgroundColor: backgroundColor,
            canvasColor: appBarColor,
            primaryColor: accentColor,
          ),
          child: Scaffold(
            key: _scaffoldKey,
            endDrawerEnableOpenDragGesture: false,
            endDrawer: _isPersonalChat
                ? _buildFriendshipDashboardDrawer(context)
                : null,
            backgroundColor: backgroundColor,
            appBar: AppBar(
              primary: widget.showBackButton,
              backgroundColor: appBarColor,
              foregroundColor: appBarTextColor,
              iconTheme: IconThemeData(color: appBarTextColor),
              elevation: 0,
              toolbarHeight: 56,
              leadingWidth: widget.showBackButton ? 48 : 12,
              titleSpacing: 0,
              leading: widget.showBackButton
                  ? IconButton(
                      icon: Icon(Icons.arrow_back_ios_new_rounded,
                          color: appBarTextColor, size: 20),
                      padding: const EdgeInsets.only(left: 6),
                      constraints:
                          const BoxConstraints(minWidth: 44, minHeight: 44),
                      splashRadius: 22,
                      onPressed: () => Navigator.pop(context),
                      tooltip: 'Back',
                    )
                  : null,
              title: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      if (_isPersonalChat) {
                        final targetId = _personalPeerId;
                        if (targetId.isNotEmpty) {
                          final displayName =
                              ContactsNameService().getDisplayName(
                            userId: targetId,
                            fallbackName: _currentGroupName.isNotEmpty
                                ? _currentGroupName
                                : widget.groupName,
                          );
                          final userStage = _userPocketStageCache[targetId] ??
                              (widget.avatarConfig?['stage'] as num?)
                                  ?.toInt() ??
                              (widget.avatarConfig?['learning_day'] as num?)
                                  ?.toInt() ??
                              (widget.avatarConfig?['level'] as num?)
                                  ?.toInt() ??
                              1;
                          PocketCitadelAttackPage.openForUser(
                            context,
                            userId: targetId,
                            targetName:
                                displayName.isNotEmpty ? displayName : null,
                            targetDay: userStage > 0 ? userStage : null,
                            preloadedProfile: {
                              'id': targetId,
                              'user_id': targetId,
                              'name': displayName,
                              'learning_day': userStage,
                              'level': userStage,
                              'avatar_config': widget.avatarConfig,
                            },
                          );
                        }
                        return;
                      }
                      if (widget.groupImage != null) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => ImageViewer(
                              imageUrl: widget.groupImage!,
                              title: widget.groupName,
                            ),
                          ),
                        );
                      }
                    },
                    child: Hero(
                      tag: 'group_avatar_${widget.groupId}',
                      child: _isPersonalChat
                          ? (PocketPresidentService.isPresidentId(
                                  _personalPeerId)
                              ? const PresidentAvatarWidget(size: 34)
                              : Stack(
                                  clipBehavior: Clip.none,
                                  children: [
                                    Container(
                                      width: 34,
                                      height: 34,
                                      decoration: const BoxDecoration(
                                        shape: BoxShape.circle,
                                      ),
                                      child: PocketPrivacyAvatarFlipWidget(
                                        avatarConfig: _getPersonalAvatarConfig(
                                          _personalPeerId,
                                        ),
                                        profileImageUrl:
                                            _userPhotoUrlCache[_personalPeerId],
                                        size: 34,
                                        isPrivate: _userIsPrivateCache[
                                                _personalPeerId] ??
                                            false,
                                        isMate: true,
                                        enableTapPeekFlip: true,
                                      ),
                                    ),
                                    Positioned(
                                      right: 0,
                                      bottom: 0,
                                      child: Container(
                                        width: 9,
                                        height: 9,
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF22C55E),
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: const Color(0xFF121B22),
                                            width: 1.5,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ))
                          : (_isEnglishHubGroup
                              ? Container(
                                  width: 34,
                                  height: 34,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: const Color(0xFFFFD600),
                                      width: 1.2,
                                    ),
                                  ),
                                  child: ClipOval(
                                    child: VectorAvatarWidget(
                                      config: EnglishHubLevelGroupService
                                          .getEnglishHubAvatarConfig(
                                              _currentGroupName),
                                      size: 34,
                                      showAura: true,
                                    ),
                                  ),
                                )
                              : (_isPocketCoupleGroup
                                  ? Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Container(
                                          width: 34,
                                          height: 34,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFEF4444)
                                                .withValues(alpha: 0.2),
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: const Color(0xFFFF4D8D),
                                              width: 1.3,
                                            ),
                                          ),
                                          child: const Icon(
                                            Icons.favorite_rounded,
                                            color: Color(0xFFFF4D8D),
                                            size: 19,
                                          ),
                                        ),
                                        if (_groupMembers.length >= 2) ...[
                                          const SizedBox(width: 4),
                                          const CircleAvatar(
                                            radius: 14,
                                            backgroundColor: Color(0xFF450A2A),
                                            child: Icon(
                                              Icons.person_rounded,
                                              color: Color(0xFFFFB3C6),
                                              size: 16,
                                            ),
                                          ),
                                        ],
                                      ],
                                    )
                                  : (_isIslandNeighborsGroup
                                      ? Container(
                                          width: 34,
                                          height: 34,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            border: Border.all(
                                              color: PocketIslandGroupService
                                                  .getPlanetThemeColor(
                                                      _currentGroupName),
                                              width: 1.2,
                                            ),
                                          ),
                                          child: ClipOval(
                                            child: VectorAvatarWidget(
                                              config: PocketIslandGroupService
                                                  .getIslandGroupAvatarConfig(
                                                      _currentGroupName),
                                              size: 34,
                                              showAura: true,
                                            ),
                                          ),
                                        )
                                      : (_currentGroupName.trim().toLowerCase() ==
                                                  'announcement group' ||
                                              _currentGroupName
                                                      .trim()
                                                      .toLowerCase() ==
                                                  'public group')
                                          ? ClipOval(
                                              child: Image.asset(
                                                'assets/images/pocket_mates_logo.png',
                                                width: 34,
                                                height: 34,
                                                fit: BoxFit.cover,
                                              ),
                                            )
                                          : (widget.groupImage != null &&
                                                  widget.groupImage!
                                                      .startsWith('http')
                                          ? CircleAvatar(
                                              radius: 17,
                                              backgroundColor: Colors.grey[800],
                                              backgroundImage: NetworkImage(
                                                  widget.groupImage!),
                                              onBackgroundImageError: (_, __) {},
                                            )
                                          : Container(
                                              width: 34,
                                              height: 34,
                                              decoration: const BoxDecoration(
                                                shape: BoxShape.circle,
                                                gradient: LinearGradient(
                                                  colors: [
                                                    Color(0xFF4F46E5),
                                                    Color(0xFF7C3AED)
                                                  ],
                                                ),
                                              ),
                                              child: const Center(
                                                child: Icon(
                                                    Icons.groups_rounded,
                                                    color: Colors.white,
                                                    size: 18),
                                              ),
                                            ))))),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: InkWell(
                      onTap: () {
                        if (_isPersonalChat && !_isPocketCoupleGroup) {
                          final targetId = _personalPeerId;
                          if (targetId.isNotEmpty) {
                            final displayName =
                                ContactsNameService().getDisplayName(
                              userId: targetId,
                              fallbackName: _currentGroupName.isNotEmpty
                                  ? _currentGroupName
                                  : widget.groupName,
                            );
                            final userStage = _userPocketStageCache[targetId] ??
                                (widget.avatarConfig?['stage'] as num?)
                                    ?.toInt() ??
                                (widget.avatarConfig?['learning_day'] as num?)
                                    ?.toInt() ??
                                (widget.avatarConfig?['level'] as num?)
                                    ?.toInt() ??
                                1;
                            PocketCitadelAttackPage.openForUser(
                              context,
                              userId: targetId,
                              targetName:
                                  displayName.isNotEmpty ? displayName : null,
                              targetDay: userStage > 0 ? userStage : null,
                              preloadedProfile: {
                                'id': targetId,
                                'user_id': targetId,
                                'name': displayName,
                                'learning_day': userStage,
                                'level': userStage,
                                'avatar_config': widget.avatarConfig,
                              },
                            );
                          }
                        } else {
                          _showGroupInfo();
                        }
                      },
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Builder(
                            builder: (context) {
                              final targetId = _personalPeerId;
                              final isPresident =
                                  PocketPresidentService.isPresidentId(
                                      targetId);
                              final isKidKing =
                                  targetId == 'mentor_animal_king_lion' ||
                                      targetId == 'kid_bot_100';
                              final rank =
                                  PocketRankingService.getCachedGlobalRank(
                                      targetId);
                              final isTopRank =
                                  rank != null && rank > 0 && rank <= 10;
                              final isVip = isPresident ||
                                  isKidKing ||
                                  isTopRank ||
                                  _currentGroupName
                                      .toLowerCase()
                                      .contains('vip');

                              return Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Flexible(
                                    child: Text(
                                      isPresident
                                          ? 'President'
                                          : (isKidKing
                                              ? 'King'
                                              : (_isPersonalChat
                                                  ? ContactsNameService()
                                                      .getDisplayName(
                                                      userId: targetId,
                                                      fallbackName:
                                                          _currentGroupName,
                                                    )
                                                  : _currentGroupName)),
                                      style: TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: appBarTextColor,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  if (isVip)
                                    Container(
                                      margin: const EdgeInsets.only(left: 5),
                                      child: const Icon(
                                        Icons.verified_rounded,
                                        color: Color(0xFFFFD700),
                                        size: 14.5,
                                      ),
                                    )
                                  else if (_isPersonalChat)
                                    Container(
                                      margin: const EdgeInsets.only(left: 6),
                                      width: 7,
                                      height: 7,
                                      decoration: const BoxDecoration(
                                        color: Color(0xFF22C55E),
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                ],
                              );
                            },
                          ),
                          ValueListenableBuilder<Map<String, bool>>(
                            valueListenable:
                                PocketRobotService.typingStatusNotifier,
                            builder: (context, typingMap, _) {
                              final targetId = _personalPeerId;
                              String? activeTypingId;
                              if (_isPersonalChat) {
                                if (typingMap[targetId] == true) {
                                  activeTypingId = targetId;
                                }
                              } else {
                                if (typingMap[widget.groupId] == true) {
                                  activeTypingId = widget.groupId;
                                } else {
                                  for (final entry in typingMap.entries) {
                                    if (entry.value == true &&
                                        PocketRobotService.isRobotId(
                                            entry.key)) {
                                      activeTypingId = entry.key;
                                      break;
                                    }
                                  }
                                }
                              }

                              if (activeTypingId != null) {
                                final isRobot = PocketRobotService.isRobotId(
                                    activeTypingId);
                                final robot = isRobot
                                    ? PocketRobotService.getRobotById(
                                        activeTypingId)
                                    : null;
                                final namePrefix = robot != null
                                    ? '🤖 ${robot.name}'
                                    : (isRobot
                                        ? (PocketRobotService.getRobotById(
                                                    activeTypingId)
                                                ?.name ??
                                            widget.groupName)
                                        : widget.groupName);
                                return Padding(
                                  padding: const EdgeInsets.only(top: 1.5),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        '$namePrefix is typing...',
                                        style: const TextStyle(
                                          fontSize: 11,
                                          color: Color(0xFF25D366),
                                          fontWeight: FontWeight.bold,
                                          fontStyle: FontStyle.italic,
                                        ),
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ],
                                  ),
                                );
                              }

                              final isPresident =
                                  PocketPresidentService.isPresidentId(
                                      targetId);
                              final isKidKing =
                                  targetId == 'mentor_animal_king_lion' ||
                                      targetId == 'kid_bot_100';
                              if (isKidKing) {
                                return const Padding(
                                  padding: EdgeInsets.only(top: 1.5),
                                  child: Text(
                                    'Supreme Animal King • Kids Mentor',
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      color: Color(0xFFFFD700),
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                );
                              }
                              if (isPresident) {
                                return const Padding(
                                  padding: EdgeInsets.only(top: 1.5),
                                  child: Text(
                                    'Official Presidential Desk',
                                    style: TextStyle(
                                      fontSize: 10.5,
                                      color: Color(0xFFFFD700),
                                      fontWeight: FontWeight.w600,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                );
                              }
                              final isRobot =
                                  PocketRobotService.isRobotId(targetId);
                              if (isRobot) {
                                final robot =
                                    PocketRobotService.getRobotById(targetId);
                                final dynLvl = robot != null
                                    ? PocketRobotService.getDynamicLevel(robot)
                                    : 1;
                                final trophies = robot != null
                                    ? PocketRobotService.getTrophiesForRobot(
                                        robot)
                                    : 0;
                                final trophyBadge =
                                    trophies > 0 ? ' • 🏆x$trophies' : '';
                                return Padding(
                                  padding: const EdgeInsets.only(top: 1.5),
                                  child: Text(
                                    'Pocket Robot • Lvl $dynLvl$trophyBadge',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Color(0xFF38BDF8),
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                );
                              }
                              if (_isPersonalChat) {
                                final stage =
                                    _userPocketStageCache[targetId] ?? 1;
                                final rank =
                                    PocketRankingService.getCachedGlobalRank(
                                        targetId);
                                if (rank == null && targetId.isNotEmpty) {
                                  _fetchUserRankAsync(targetId);
                                }
                                final isStudent =
                                    PocketKidsService.isKidAccount;
                                final rankPrefix =
                                    isStudent ? 'Student Rank' : 'Global Rank';
                                final rankText = rank != null && rank > 0
                                    ? '$rankPrefix #$rank'
                                    : '$rankPrefix #--';
                                return Padding(
                                  padding: const EdgeInsets.only(top: 1.5),
                                  child: Text(
                                    '${PocketLearningTrackService.shortTrackTag} • Lvl $stage • $rankText',
                                    style: const TextStyle(
                                      fontSize: 11,
                                      color: Color(0xFF38BDF8),
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                );
                              }
                              if (_isIslandNeighborsGroup) {
                                final neighborCount = _groupMembers.length;
                                final islandName =
                                    _islandColonyInfo?.planetName ??
                                        _currentGroupName;
                                return Padding(
                                  padding: const EdgeInsets.only(top: 1.5),
                                  child: Text(
                                    neighborCount > 0
                                        ? '$islandName • $neighborCount/25 Neighbors'
                                        : '$islandName • Island Neighbors',
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: appBarSubTextColor,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                );
                              }
                              final hubRobots = _isEnglishHubGroup
                                  ? PocketRobotService.getRobotsForLevelBracket(
                                      _hubMinLevel, _hubMaxLevel)
                                  : <PocketRobot>[];
                              final totalCount =
                                  _groupMembers.length + hubRobots.length;
                              return Padding(
                                padding: const EdgeInsets.only(top: 1.5),
                                child: Text(
                                  totalCount > 0
                                      ? (_isEnglishHubGroup &&
                                              hubRobots.isNotEmpty
                                          ? '$totalCount members (${_groupMembers.length} Learners • ${hubRobots.length} AI Mates)'
                                          : '$totalCount members')
                                      : 'Group',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: appBarSubTextColor,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              actions: [
                if (_isPersonalChat &&
                    !PocketRobotService.isRobotId(_personalPeerId) &&
                    !PocketPresidentService.isPresidentId(_personalPeerId))
                  ValueListenableBuilder<bool>(
                    valueListenable:
                        PocketAudioCallFeatureService.enabledNotifier,
                    builder: (context, _, __) {
                      if (!PocketAudioCallFeatureService.canShowAudioCall()) {
                        return const SizedBox.shrink();
                      }
                      return IconButton(
                        icon: const Icon(Icons.call_rounded,
                            color: Color(0xFF10B981), size: 22),
                        tooltip: 'Free Audio Call',
                        onPressed: () {
                          HapticFeedback.mediumImpact();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => NativeWebRTCCallScreen(
                                mode: 'Voice',
                                targetUserId: _personalPeerId,
                                targetUserName: _currentGroupName,
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                if (_isPocketCoupleGroup) ...[
                  if (_groupMembers.length < 2)
                    IconButton(
                      icon: Icon(Icons.person_add_alt_1_rounded,
                          color: accentColor, size: 22),
                      tooltip: 'Add People 💑',
                      onPressed: () =>
                          _showCoupleAddPeopleSheet(coupleTheme: coupleTheme),
                    ),
                  IconButton(
                    icon: Icon(Icons.account_balance_wallet_rounded,
                        color: accentColor, size: 22),
                    tooltip: 'Open Poket Spend 💰',
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const PocketSpendPage()),
                      );
                    },
                  ),
                ],
                if (_isKidMode)
                  IconButton(
                    icon: const Icon(Icons.shield_rounded,
                        color: Color(0xFFFFD700), size: 22),
                    tooltip: 'Citadel Challenge 🏰',
                    onPressed: () {
                      final targetId = _personalPeerId;
                      final displayName = ContactsNameService().getDisplayName(
                        userId: targetId,
                        fallbackName: _currentGroupName.isNotEmpty
                            ? _currentGroupName
                            : widget.groupName,
                      );
                      final userStage = _userPocketStageCache[targetId] ??
                          (widget.avatarConfig?['stage'] as num?)?.toInt() ??
                          (widget.avatarConfig?['learning_day'] as num?)
                              ?.toInt() ??
                          (widget.avatarConfig?['level'] as num?)?.toInt() ??
                          1;
                      PocketCitadelAttackPage.openForUser(
                        context,
                        userId: targetId,
                        targetName: displayName.isNotEmpty ? displayName : null,
                        targetDay: userStage > 0 ? userStage : null,
                        preloadedProfile: {
                          'id': targetId,
                          'user_id': targetId,
                          'name': displayName,
                          'learning_day': userStage,
                          'level': userStage,
                          'avatar_config': widget.avatarConfig,
                        },
                      );
                    },
                  ),
                if (!_isKidMode &&
                    !PocketPresidentService.isPresidentId(_personalPeerId) &&
                    !_isPocketCoupleGroup &&
                    !_isCoupledPartner) ...[
                  if (_isPersonalChat) ...[
                    IconButton(
                      icon: const Text('🔥', style: TextStyle(fontSize: 18)),
                      tooltip: 'Fluency Streak 🔥',
                      onPressed: () => _showMateFluencyStreakSheet(context),
                    ),
                    IconButton(
                      icon: const Icon(Icons.favorite_outline_rounded,
                          color: Color(0xFFF43F5E), size: 20),
                      tooltip: 'Friendship Dashboard ❤️',
                      onPressed: () => _showFriendshipDashboardSheet(context),
                    ),
                  ],
                ],
                if (_isCurrentUserAdmin &&
                    !widget.groupId.startsWith('p:') &&
                    widget.groupName.trim().toLowerCase() != 'public group' &&
                    widget.groupName.trim().toLowerCase() !=
                        'announcement group' &&
                    widget.groupName.trim().toLowerCase() != 'announcement')
                  IconButton(
                    icon: Icon(
                      _isAdminOnlyChat
                          ? Icons.lock_rounded
                          : Icons.lock_open_rounded,
                      color: _isAdminOnlyChat
                          ? const Color(0xFFFFFC00)
                          : Colors.white70,
                      size: 20,
                    ),
                    tooltip: _isAdminOnlyChat
                        ? 'Unlock Chat (Admin Zone ON)'
                        : 'Lock Chat (Admin Zone)',
                    onPressed: _toggleAdminZoneLock,
                  ),
                if (_isIslandNeighborsGroup)
                  IconButton(
                    icon: const Icon(Icons.public_rounded,
                        color: Color(0xFF38BDF8), size: 22),
                    tooltip: 'Island Map 🗺️',
                    onPressed: _openIslandMapDirectly,
                  ),
                PopupMenuButton<String>(
                  icon: Icon(Icons.more_vert, color: appBarTextColor),
                  color: appBarColor,
                  onSelected: (value) async {
                    if (value == 'refresh') _handleRefresh();
                    if (value == 'info') _showGroupInfo();
                    if (value == 'topics') {
                      _showDailyIcebreakerModal();
                    }
                    if (value == 'ai_tutor') {
                      showModalBottomSheet(
                        context: context,
                        isScrollControlled: true,
                        backgroundColor: const Color(0xFF0B0D13),
                        shape: const RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.vertical(top: Radius.circular(20)),
                        ),
                        builder: (context) {
                          return const AIEnglishTutorSheet();
                        },
                      );
                    }
                    if (value == 'toggle_admin_automation') {
                      await _showHubAutomationControlDialog();
                    }
                    if (value == 'toggle_robots') {
                      final newState = !_isEnglishHubRobotsEnabled;
                      safeSetState(() {
                        _isEnglishHubRobotsEnabled = newState;
                      });
                      try {
                        final prefs = await SharedPreferences.getInstance();
                        await prefs.setBool(
                            'pocket_english_hub_robots_enabled', newState);
                      } catch (_) {}

                      if (!newState) {
                        _hubRobotIdleConversationTimer?.cancel();
                        _hubRobotReplyCooldownTimer?.cancel();
                        PocketRobotService.clearAllTyping();
                      } else {
                        _scheduleEnglishHubIdleRobotCheck(initial: true);
                      }

                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Row(
                              children: [
                                Text(newState ? '🤖' : '⏸️',
                                    style: const TextStyle(fontSize: 16)),
                                const SizedBox(width: 8),
                                Text(
                                  newState
                                      ? 'Robots: ON (Active in group)'
                                      : 'Robots: OFF (Silenced in group)',
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                            backgroundColor: newState
                                ? const Color(0xFF059669)
                                : const Color(0xFF475569),
                            duration: const Duration(seconds: 2),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      }
                    }
                    if (value == 'hub_page') {
                      if (mounted) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) =>
                                const EnglishLearningHubPage(),
                          ),
                        );
                      }
                    }
                    if (value == 'leave') _showLeaveGroupDialog();
                    if (value == 'report') {
                      if (mounted) {
                        ReportHelper.showReportDialog(
                          context: context,
                          contentType: 'user',
                          contentId: _currentGroupId.startsWith('p:')
                              ? _currentGroupId.substring(2)
                              : _currentGroupId,
                          contentTitle: _currentGroupName,
                        );
                      }
                    }
                    if (value == 'block') {
                      final otherUserId = _personalPeerId;
                      if (otherUserId.isNotEmpty) {
                        _showBlockUserDialog(otherUserId, _currentGroupName);
                      }
                    }
                    if (value == 'clear') {
                      _clearChat();
                    }
                    if (value == 'whatsapp_connect' &&
                        AdminAuthService.isCurrentMasterAdmin()) {
                      final otherUserId = _personalPeerId;
                      if (otherUserId.isNotEmpty && mounted) {
                        AdminWhatsAppConnectSheet.show(
                          context,
                          targetUserId: otherUserId,
                          targetUserName: _currentGroupName,
                        );
                      }
                    }
                  },
                  itemBuilder: (context) {
                    final isPersonalChat = _isPersonalChat;
                    return [
                      if (!isPersonalChat)
                        PopupMenuItem(
                          value: 'info',
                          child: Row(
                            children: [
                              Icon(Icons.info_outline_rounded,
                                  color: appBarSubTextColor, size: 18),
                              const SizedBox(width: 10),
                              Text('Group Info',
                                  style: TextStyle(color: appBarTextColor)),
                            ],
                          ),
                        ),
                      if (_isEnglishHubGroup) ...[
                        const PopupMenuItem(
                          value: 'topics',
                          child: Row(
                            children: [
                              Icon(Icons.lightbulb_outline_rounded,
                                  color: Color(0xFFFFD600), size: 18),
                              SizedBox(width: 10),
                              Text('Daily Topic Starters',
                                  style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'ai_tutor',
                          child: Row(
                            children: [
                              Icon(Icons.psychology_alt_rounded,
                                  color: Color(0xFF38BDF8), size: 18),
                              SizedBox(width: 10),
                              Text('AI English Tutor',
                                  style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ),
                        if (_isCurrentUserAdmin)
                          PopupMenuItem(
                            value: 'toggle_admin_automation',
                            child: Row(
                              children: [
                                Icon(
                                  _isHubAdminAutomationEnabled
                                      ? Icons.auto_awesome_rounded
                                      : Icons.auto_awesome_outlined,
                                  color: _isHubAdminAutomationEnabled
                                      ? const Color(0xFFFFD700)
                                      : Colors.white60,
                                  size: 18,
                                ),
                                const SizedBox(width: 10),
                                Text(
                                  _isHubAdminAutomationEnabled
                                      ? 'Admin Automation: ON'
                                      : 'Admin Automation: OFF',
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ],
                            ),
                          ),
                        if (_isCurrentUserAdmin)
                          PopupMenuItem(
                            value: 'toggle_robots',
                          child: Row(
                            children: [
                              Icon(
                                _isEnglishHubRobotsEnabled
                                    ? Icons.smart_toy_rounded
                                    : Icons.smart_toy_outlined,
                                color: _isEnglishHubRobotsEnabled
                                    ? const Color(0xFF34D399)
                                    : Colors.white60,
                                size: 18,
                              ),
                              const SizedBox(width: 10),
                              Text(
                                _isEnglishHubRobotsEnabled
                                    ? 'AI Mates: ON'
                                    : 'AI Mates: OFF',
                                style: const TextStyle(color: Colors.white),
                              ),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'hub_page',
                          child: Row(
                            children: [
                              Icon(Icons.hub_outlined,
                                  color: Colors.lightBlueAccent, size: 18),
                              SizedBox(width: 10),
                              Text('English Hub Activities',
                                  style: TextStyle(color: Colors.white)),
                            ],
                          ),
                        ),
                      ],
                      PopupMenuItem(
                        value: 'refresh',
                        child: Row(
                          children: [
                            Icon(Icons.refresh_rounded,
                                color: appBarSubTextColor, size: 18),
                            const SizedBox(width: 10),
                            Text('Refresh Chat',
                                style: TextStyle(color: appBarTextColor)),
                          ],
                        ),
                      ),
                      if (!isPersonalChat && !_isEnglishHubGroup)
                        const PopupMenuItem(
                          value: 'leave',
                          child: Row(
                            children: [
                              Icon(Icons.exit_to_app_rounded,
                                  color: Colors.red, size: 18),
                              SizedBox(width: 10),
                              Text('Leave Group',
                                  style: TextStyle(color: Colors.red)),
                            ],
                          ),
                        ),
                      if (!isPersonalChat)
                        const PopupMenuItem(
                          value: 'report',
                          child: Row(
                            children: [
                              Icon(Icons.flag_outlined,
                                  color: Colors.orange, size: 18),
                              SizedBox(width: 10),
                              Text('Report Group',
                                  style: TextStyle(color: Colors.orange)),
                            ],
                          ),
                        ),
                      if (isPersonalChat) ...[
                        const PopupMenuItem(
                          value: 'clear',
                          child: Row(
                            children: [
                              Icon(Icons.delete_outline_rounded,
                                  color: Colors.red, size: 18),
                              SizedBox(width: 10),
                              Text('Clear Chat',
                                  style: TextStyle(color: Colors.red)),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'report',
                          child: Row(
                            children: [
                              Icon(Icons.flag_outlined,
                                  color: Colors.orange, size: 18),
                              SizedBox(width: 10),
                              Text('Report User',
                                  style: TextStyle(color: Colors.orange)),
                            ],
                          ),
                        ),
                        const PopupMenuItem(
                          value: 'block',
                          child: Row(
                            children: [
                              Icon(Icons.block_rounded,
                                  color: Colors.red, size: 18),
                              SizedBox(width: 10),
                              Text('Block User',
                                  style: TextStyle(color: Colors.red)),
                            ],
                          ),
                        ),
                        if (AdminAuthService.isCurrentMasterAdmin())
                          const PopupMenuItem(
                            value: 'whatsapp_connect',
                            child: Row(
                              children: [
                                Icon(Icons.chat_rounded,
                                    color: Color(0xFF4ADE80), size: 18),
                                SizedBox(width: 10),
                                Text('WhatsApp Connect',
                                    style: TextStyle(color: Color(0xFF4ADE80))),
                              ],
                            ),
                          ),
                      ],
                    ];
                  },
                ),
              ],
            ),
            body: Container(
              decoration: BoxDecoration(
                gradient: coupleTheme != null
                    ? LinearGradient(
                        colors: coupleTheme.bgGradient,
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                      )
                    : PocketKidsService.isKidAccount
                        ? const LinearGradient(
                            colors: [
                              Color(0xFF0284C7),
                              Color(0xFF0369A1),
                              Color(0xFF0F172A)
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          )
                        : const LinearGradient(
                            colors: [Color(0xFF0B1015), Color(0xFF070B0E)],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                          ),
              ),
              child: Stack(
                children: [
                  // Refined wallpaper: Kids Nature Scenery or Adult Doodle Wallpaper
                  Positioned.fill(
                    child: PocketKidsService.isKidAccount
                        ? const PocketKidsNatureSceneryBackground(
                            showSun: false,
                            showTrees: true,
                            hillHeightFraction: 0.28,
                            glassOverlayOpacity: 0.20,
                          )
                        : CustomPaint(
                            painter: PocketDoodleBackgroundPainter(
                              color: coupleTheme != null
                                  ? coupleTheme.accent
                                  : Colors.white,
                              isDark: coupleTheme != null
                                  ? coupleTheme.isDark
                                  : true,
                              opacityMultiplier:
                                  (coupleTheme != null && !coupleTheme.isDark)
                                      ? 0.12
                                      : 0.22,
                            ),
                          ),
                  ),
                  Column(
                    children: [
                      // 📌 Minimal Responsive Segmented Tab Bar (Chat | Tools... | Ranking | +)
                      _buildChatHeaderTabs(coupleTheme: coupleTheme),

                      // 📱 Dynamic View Controller (Page 0: Chat, 1..N: Tools, N+1: Ranking)
                      Expanded(
                        child: PageView(
                          controller: _chatTabPageController,
                          onPageChanged: (index) {
                            if (mounted && _activeChatTabIndex != index) {
                              safeSetState(() => _activeChatTabIndex = index);
                              if (index == 1 && _isEnglishHubGroup) {
                                _triggerImmediateRobotDialogueIfQuiet();
                              }
                            }
                          },
                          children: [
                            if (_isEnglishHubGroup) ...[
                              // Page 0: Human Chat (Humans Only)
                              _buildMainChatConversationView(chatMessagesAsync,
                                  englishHubFilter: 'human'),
                              // Page 1: Robot Chat (Autonomous AI Robots dialogue combo + User)
                              _buildMainChatConversationView(chatMessagesAsync,
                                  englishHubFilter: 'robot'),
                              // Page 2: Ranking Trail
                              ChatRankingTrailWidget(
                                groupId: widget.groupId,
                                groupName: widget.groupName,
                                currentUserId: _currentUserId,
                                initialMembers: _groupMembers,
                              ),
                            ] else ...[
                              // Page 0: Always Chat
                              _buildMainChatConversationView(
                                chatMessagesAsync,
                                coupleTheme: coupleTheme,
                              ),

                              // If Eligible for PocketGang Workspace, dynamically mount installed tools
                              if (_isEligibleForPocketGangWorkspace) ...[
                                for (final toolKey in _gangInstalledTools) ...[
                                  if (toolKey == 'team_mgmt')
                                    PocketGangTeamManagementWidget(
                                      groupId: widget.groupId,
                                      groupName: widget.groupName,
                                      currentUserId: _currentUserId,
                                      groupMembers: _groupMembers,
                                      isAdmin: _userRole == 'admin',
                                      tasks: _gangTasks,
                                      coupleTheme: coupleTheme,
                                      onTasksChanged: () async {
                                        final tasks =
                                            await PocketGangTaskService.instance
                                                .getTasks(widget.groupId);
                                        if (mounted) {
                                          safeSetState(
                                              () => _gangTasks = tasks);
                                        }
                                      },
                                    )
                                  else if (toolKey == 'dashboard')
                                    PocketGangDashboardWidget(
                                      groupId: widget.groupId,
                                      groupName: widget.groupName,
                                      tasks: _gangTasks,
                                      coupleTheme: coupleTheme,
                                      contributions: PocketGangTaskService
                                          .instance
                                          .calculateContributions(
                                        groupMembers: _groupMembers,
                                        tasks: _gangTasks,
                                      ),
                                    )
                                  else if (toolKey == 'diagram_studio' ||
                                      toolKey == 'whiteboard')
                                    PocketGangDiagramHubWidget(
                                      groupId: widget.groupId,
                                      groupName: widget.groupName,
                                      currentUserId: _currentUserId,
                                      coupleTheme: coupleTheme,
                                    )
                                  else if (toolKey == 'todo')
                                    PocketGangTodoWidget(
                                      groupId: widget.groupId,
                                      groupName: widget.groupName,
                                      currentUserId: _currentUserId,
                                      groupMembers: _groupMembers,
                                      isAdmin: _userRole == 'admin',
                                      tasks: _gangTasks,
                                      coupleTheme: coupleTheme,
                                      onTasksChanged: () async {
                                        final tasks =
                                            await PocketGangTaskService.instance
                                                .getTasks(widget.groupId);
                                        if (mounted) {
                                          safeSetState(
                                              () => _gangTasks = tasks);
                                        }
                                      },
                                    )
                                  else if (toolKey == 'ideas_board')
                                    PocketGangIdeasBoardWidget(
                                      groupId: widget.groupId,
                                      groupName: widget.groupName,
                                      currentUserId: _currentUserId,
                                      coupleTheme: coupleTheme,
                                      onTaskCreated: () async {
                                        final tasks =
                                            await PocketGangTaskService.instance
                                                .getTasks(widget.groupId);
                                        if (mounted) {
                                          safeSetState(
                                              () => _gangTasks = tasks);
                                        }
                                      },
                                    )
                                  else if (toolKey == 'calendar')
                                    PocketGangCalendarWidget(
                                      groupId: widget.groupId,
                                      groupName: widget.groupName,
                                      currentUserId: _currentUserId,
                                      coupleTheme: coupleTheme,
                                    )
                                  else if (toolKey == 'expense_tracker' ||
                                      toolKey == 'split_wishlist')
                                    PocketSpendPage(
                                      groupId: widget.groupId,
                                      groupName: widget.groupName,
                                      embeddedInGroup: true,
                                    )
                                  else if (toolKey == 'poket_focus' ||
                                      toolKey == 'study_timer' ||
                                      toolKey == 'exam_tracker' ||
                                      toolKey == 'flashcards' ||
                                      toolKey == 'habit_tracker' ||
                                      toolKey == 'memory_vault' ||
                                      toolKey == 'quick_poll')
                                    PoketFocusPage(
                                      groupId: widget.groupId,
                                      groupName: widget.groupName,
                                      embeddedInGroup: true,
                                      coupleTheme: coupleTheme,
                                      initialTab: toolKey == 'study_timer'
                                          ? 1
                                          : toolKey == 'exam_tracker'
                                              ? 2
                                              : (toolKey == 'flashcards' ||
                                                      toolKey == 'memory_vault')
                                                  ? 3
                                                  : 0,
                                    )
                                ],
                              ],

                              // Final Tab: Ranking Trail
                              ChatRankingTrailWidget(
                                groupId: widget.groupId,
                                groupName: widget.groupName,
                                currentUserId: _currentUserId,
                                initialMembers: _groupMembers,
                                coupleTheme: coupleTheme,
                              ),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildChatHeaderTabs({PocketSpendCoupleTheme? coupleTheme}) {
    final isKid = PocketKidsService.isKidAccount;

    // 🇬🇧 Dedicated English Hub Segmented 3-Tab Bar (Chat | Robot | Ranking)
    if (_isEnglishHubGroup) {
      return Container(
        width: double.infinity,
        height: 44,
        decoration: BoxDecoration(
          color: const Color(0xFF121B22),
          border: Border(
            bottom: BorderSide(
              color: Colors.white.withValues(alpha: 0.08),
              width: 1.0,
            ),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
        child: Container(
          decoration: BoxDecoration(
            color: const Color(0xFF070B0E),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: Colors.white12,
              width: 0.8,
            ),
          ),
          child: Row(
            children: [
              // Tab 0: Chat (Humans Only)
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    _chatTabPageController.animateToPage(
                      0,
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOutCubic,
                    );
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    decoration: BoxDecoration(
                      color: _activeChatTabIndex == 0
                          ? const Color(0xFFFFD600)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.chat_bubble_rounded,
                          size: 13,
                          color: _activeChatTabIndex == 0
                              ? Colors.black
                              : Colors.white70,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          'Chat',
                          style: GoogleFonts.outfit(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                            color: _activeChatTabIndex == 0
                                ? Colors.black
                                : Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Tab 1: Robot (Robot Autonomous Chat)
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    _chatTabPageController.animateToPage(
                      1,
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOutCubic,
                    );
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    decoration: BoxDecoration(
                      color: _activeChatTabIndex == 1
                          ? const Color(0xFF38BDF8)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Robot',
                          style: GoogleFonts.outfit(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                            color: _activeChatTabIndex == 1
                                ? Colors.black
                                : Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Tab 2: Ranking Trail
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    _chatTabPageController.animateToPage(
                      2,
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOutCubic,
                    );
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    decoration: BoxDecoration(
                      color: _activeChatTabIndex == 2
                          ? const Color(0xFFFFD600)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Ranking',
                          style: GoogleFonts.outfit(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                            color: _activeChatTabIndex == 2
                                ? Colors.black
                                : Colors.white70,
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
      );
    }

    // If NOT eligible for PocketGang workspace (Kids mode, or Personal 1-on-1 chat):
    // Strictly preserve standard 2-tab view: Chat | Ranking (NO Plus button, NO tools, NO workspace)
    if (!_isEligibleForPocketGangWorkspace) {
      return Container(
        width: double.infinity,
        height: 44,
        decoration: BoxDecoration(
          color: isKid ? const Color(0xFF0F172A) : const Color(0xFF121B22),
          border: Border(
            bottom: BorderSide(
              color: Colors.white.withValues(alpha: 0.08),
              width: 1.0,
            ),
          ),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
        child: Container(
          decoration: BoxDecoration(
            color: isKid ? const Color(0xFF1E293B) : const Color(0xFF070B0E),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isKid
                  ? const Color(0xFF38BDF8).withValues(alpha: 0.4)
                  : Colors.white12,
              width: 0.8,
            ),
          ),
          child: Row(
            children: [
              // Tab 1: Chat
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    _chatTabPageController.animateToPage(
                      0,
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOutCubic,
                    );
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    decoration: BoxDecoration(
                      color: _activeChatTabIndex == 0
                          ? (isKid
                              ? const Color(0xFF38BDF8)
                              : const Color(0xFFFFD600))
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.chat_bubble_rounded,
                          size: 13,
                          color: _activeChatTabIndex == 0
                              ? (isKid ? Colors.white : Colors.black)
                              : Colors.white70,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          isKid ? 'Student Chat' : 'Chat',
                          style: GoogleFonts.outfit(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                            color: _activeChatTabIndex == 0
                                ? (isKid ? Colors.white : Colors.black)
                                : Colors.white70,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Tab 2: Ranking Trail
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    _chatTabPageController.animateToPage(
                      1,
                      duration: const Duration(milliseconds: 250),
                      curve: Curves.easeOutCubic,
                    );
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    decoration: BoxDecoration(
                      color: _activeChatTabIndex == 1
                          ? const Color(0xFFFFD600)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    alignment: Alignment.center,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          isKid
                              ? '🏅'
                              : (_activeChatTabIndex == 1 ? '👑' : '🏆'),
                          style: const TextStyle(fontSize: 13),
                        ),
                        const SizedBox(width: 5),
                        Text(
                          isKid ? 'Trail Ranking' : 'Ranking',
                          style: GoogleFonts.outfit(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w800,
                            color: _activeChatTabIndex == 1
                                ? Colors.black
                                : Colors.white70,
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
      );
    }

    // 🌟 NORMAL POCKETGANG GROUP: Horizontally scrollable minimal strip
    // Tab Order: Chat (0) | Tool 1 (1) ... Tool N (N) | Ranking (N+1) | + (Button)
    final rankingTabIndex = _gangInstalledTools.length + 1;

    return Container(
      width: double.infinity,
      height: 44,
      decoration: BoxDecoration(
        color: coupleTheme != null
            ? coupleTheme.cardColor
            : const Color(0xFF121B22),
        border: Border(
          bottom: BorderSide(
            color: coupleTheme != null
                ? coupleTheme.borderColor
                : Colors.white.withValues(alpha: 0.08),
            width: 1.0,
          ),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      child: Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              child: Row(
                children: [
                  // Tab 0: Chat
                  _buildModularGangTab(
                    index: 0,
                    title: 'Chat',
                    coupleTheme: coupleTheme,
                  ),
                  const SizedBox(width: 6),

                  // Installed Tool Tabs (indices 1 .. N)
                  for (int i = 0; i < _gangInstalledTools.length; i++) ...[
                    _buildDynamicGangToolTab(
                      toolKey: _gangInstalledTools[i],
                      tabIndex: i + 1,
                      coupleTheme: coupleTheme,
                    ),
                    const SizedBox(width: 6),
                  ],

                  // Last Tab: Ranking
                  _buildModularGangTab(
                    index: rankingTabIndex,
                    title: 'Ranking',
                    coupleTheme: coupleTheme,
                  ),
                ],
              ),
            ),
          ),

          // Small circular '+' button pinned at right
          GestureDetector(
            onTap: () async {
              HapticFeedback.selectionClick();
              final updatedTools = await PocketGangModularPlusSheet.show(
                context,
                groupId: widget.groupId,
                userId: _currentUserId,
                currentInstalledTools: _gangInstalledTools,
              );
              if (updatedTools != null && mounted) {
                safeSetState(() {
                  _gangInstalledTools = updatedTools;
                });
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '✨ Gang workspace updated (${updatedTools.length} tools active)',
                      style: GoogleFonts.outfit(
                          color: Colors.black, fontWeight: FontWeight.bold),
                    ),
                    backgroundColor: const Color(0xFFFFD600),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              }
            },
            child: Container(
              margin: const EdgeInsets.only(left: 8),
              padding: const EdgeInsets.all(7),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: (coupleTheme != null
                        ? coupleTheme.accent
                        : const Color(0xFFFFD600))
                    .withValues(alpha: 0.15),
                border: Border.all(
                  color: coupleTheme != null
                      ? coupleTheme.accent
                      : const Color(0xFFFFD600),
                  width: 1.2,
                ),
              ),
              child: Icon(
                Icons.add,
                color: coupleTheme != null
                    ? coupleTheme.accent
                    : const Color(0xFFFFD600),
                size: 14,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDynamicGangToolTab({
    required String toolKey,
    required int tabIndex,
    PocketSpendCoupleTheme? coupleTheme,
  }) {
    String title = 'Tool';
    if (toolKey == 'team_mgmt') {
      title = 'Team';
    } else if (toolKey == 'dashboard') {
      title = 'Dashboard';
    } else if (toolKey == 'diagram_studio') {
      title = 'Diagram Studio';
    } else if (toolKey == 'whiteboard') {
      title = 'Whiteboard';
    } else if (toolKey == 'todo') {
      title = 'To-do List';
    } else if (toolKey == 'ideas_board') {
      title = 'Ideas Board';
    } else if (toolKey == 'calendar') {
      title = 'Calendar';
    } else if (toolKey == 'expense_tracker' || toolKey == 'split_wishlist') {
      title = 'Poket Spend';
    } else if (toolKey == 'poket_focus' ||
        toolKey == 'study_timer' ||
        toolKey == 'exam_tracker' ||
        toolKey == 'flashcards' ||
        toolKey == 'habit_tracker' ||
        toolKey == 'memory_vault' ||
        toolKey == 'quick_poll') {
      title = 'Poket Focus';
    }

    return _buildModularGangTab(
      index: tabIndex,
      title: title,
      coupleTheme: coupleTheme,
    );
  }

  Widget _buildModularGangTab({
    required int index,
    Widget? iconWidget,
    required String title,
    PocketSpendCoupleTheme? coupleTheme,
  }) {
    final isSelected = _activeChatTabIndex == index;
    final activeBg =
        coupleTheme != null ? coupleTheme.accent : const Color(0xFFFFD600);
    final inactiveBg = coupleTheme != null
        ? coupleTheme.surfaceAltColor
        : const Color(0xFF070B0E);
    final activeFg =
        coupleTheme != null ? coupleTheme.onAccentTextColor : Colors.black;
    final inactiveFg = coupleTheme != null
        ? coupleTheme.textColor.withValues(alpha: 0.85)
        : Colors.white70;
    final inactiveBorder =
        coupleTheme != null ? coupleTheme.borderColor : Colors.white12;

    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        _chatTabPageController.animateToPage(
          index,
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeOutCubic,
        );
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? activeBg : inactiveBg,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: isSelected ? activeBg : inactiveBorder,
            width: 0.8,
          ),
        ),
        alignment: Alignment.center,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (iconWidget != null) ...[
              IconTheme(
                data: IconThemeData(
                  color: isSelected ? activeFg : inactiveFg,
                  size: 13,
                ),
                child: iconWidget,
              ),
              const SizedBox(width: 5),
            ],
            Text(
              title,
              style: GoogleFonts.outfit(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: isSelected ? activeFg : inactiveFg,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainChatConversationView(
    AsyncValue<List<ChatMessage>> chatMessagesAsync, {
    String? englishHubFilter,
    PocketSpendCoupleTheme? coupleTheme,
  }) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      behavior: HitTestBehavior.translucent,
      child: Stack(
        children: [
          Column(
            children: [
              if (_isKidMode && !widget.groupId.startsWith('p:'))
                _buildPocketGangHeaderRibbon(),
              if (_isEnglishHubGroup) _buildEnglishHubHeaderRibbon(),
              if (widget.groupId.startsWith('p:'))
                _buildPocketTalkPactHeaderRibbon(),
              LiveTaskTile(service: _teamsService),
              _buildPinnedMessagesBanner(),
              Expanded(
                child: Builder(
                  builder: (context) {
                    final rawMessages = chatMessagesAsync.value ?? [];
                    final messages = _isAnnouncementOrPublicGroup
                        ? rawMessages
                            .where((m) =>
                                !PocketRobotService.isRobotId(m.senderId) &&
                                m.metadata?['is_robot'] != true)
                            .toList()
                        : rawMessages;
                    final isLoadingInitial = chatMessagesAsync.isLoading &&
                        !chatMessagesAsync.hasValue;
                    final isErrorInitial = chatMessagesAsync.hasError &&
                        !chatMessagesAsync.hasValue;

                    if (_isShuffling || isLoadingInitial)
                      return _buildShimmerLoading();

                    if (isErrorInitial) {
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.error_outline,
                                color: Colors.red, size: 48),
                            const SizedBox(height: 16),
                            Text('Error: ${chatMessagesAsync.error}',
                                style: const TextStyle(color: Colors.white)),
                            TextButton(
                              onPressed: () {
                                ref.invalidate(
                                    chatMessagesProvider(_currentGroupId));
                              },
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      );
                    }

                    final rawFiltered = messages.where((m) {
                      if (_isPocketCoupleGroup) {
                        final isBot =
                            PocketRobotService.isRobotId(m.senderId) ||
                                m.metadata?['is_robot'] == true ||
                                m.senderProfile?['is_robot'] == true;
                        if (isBot) return false;
                      }
                      final hasContent = m.isOptimistic ||
                          (m.messageText != null &&
                              m.messageText!.isNotEmpty) ||
                          (m.fileUrl != null && m.fileUrl!.isNotEmpty) ||
                          (m.messageType != 'text' &&
                              m.messageType != 'system');
                      if (!hasContent) return false;

                      if (_isEnglishHubGroup && englishHubFilter != null) {
                        final isRobot =
                            PocketRobotService.isRobotId(m.senderId) ||
                                m.metadata?['is_robot'] == true ||
                                m.senderProfile?['is_robot'] == true;
                        final hubChannel =
                            m.metadata?['hub_channel']?.toString();

                        if (englishHubFilter == 'human') {
                          // Tab 0: Humans only. Robots NEVER appear.
                          // User messages sent specifically in Robot tab NEVER appear.
                          if (isRobot) return false;
                          if (hubChannel == 'robot') return false;
                          return true;
                        } else if (englishHubFilter == 'robot') {
                          // Tab 1: Robots + User messages sent specifically in Robot tab.
                          // Human-to-human messages (hubChannel == 'human') NEVER appear.
                          if (_resolveHubTrackLabel() == 'Arabic' &&
                              isRobot &&
                              !RegExp(r'[\u0600-\u06FF]')
                                  .hasMatch(m.messageText ?? '')) {
                            return false;
                          }
                          if (isRobot) return true;
                          if (hubChannel == 'robot') return true;
                          return false;
                        }
                      }
                      return true;
                    }).toList();

                    final filteredMessages =
                        List<ChatMessage>.from(rawFiltered);

                    if (_isPersonalChat) {
                      final targetUserId = widget.groupId.startsWith('p:')
                          ? widget.groupId.substring(2)
                          : widget.groupId;

                      // 1. Synthesize Pocket Talk bubble if pact exists but message is absent
                      final hasPtMessage = filteredMessages.any((m) =>
                          m.messageType == 'pocket_talk_request' ||
                          m.metadata?['is_pocket_talk'] == true);
                      if (!hasPtMessage &&
                          _activePocketTalkPact != null &&
                          !_activePocketTalkPact!.isForfeited) {
                        filteredMessages.add(ChatMessage(
                          id: 'synth_pt_${_activePocketTalkPact!.pactId}',
                          senderId: _activePocketTalkPact!.initiatorId,
                          receiverId: (_activePocketTalkPact!.initiatorId ==
                                  _currentUserId)
                              ? targetUserId
                              : _currentUserId,
                          messageText:
                              '⚡ Pocket Talk Challenge: Invited you to a 4-Day Spoken English Pact! Tap to accept and start Day 1.',
                          messageType: 'pocket_talk_request',
                          createdAt: _activePocketTalkPact!.startedAt,
                          metadata: {
                            'is_pocket_talk': true,
                            'type': 'pocket_talk_request',
                            'pact_id': _activePocketTalkPact!.pactId,
                            'sender_id': _activePocketTalkPact!.initiatorId,
                            'receiver_id':
                                (_activePocketTalkPact!.initiatorId ==
                                        _currentUserId)
                                    ? targetUserId
                                    : _currentUserId,
                            'status': _activePocketTalkPact!.isAccepted
                                ? 'accepted'
                                : 'pending',
                            'timestamp': _activePocketTalkPact!.startedAt
                                .toIso8601String(),
                          },
                        ));
                      }

                      // 2. Synthesize Mate Request bubble if request is pending but message is absent
                      final hasMateMessage = filteredMessages.any((m) =>
                          m.messageType == 'mate_request' ||
                          m.metadata?['is_mate_request'] == true ||
                          m.metadata?['type'] == 'mate_request');
                      if (!hasMateMessage &&
                          (_incomingPendingRequest != null ||
                              _isOutgoingPendingRequest)) {
                        final senderId = _incomingPendingRequest != null
                            ? targetUserId
                            : _currentUserId;
                        final receiverId = _incomingPendingRequest != null
                            ? _currentUserId
                            : targetUserId;
                        filteredMessages.add(ChatMessage(
                          id: 'synth_mate_${senderId}_$receiverId',
                          senderId: senderId,
                          receiverId: receiverId,
                          messageText:
                              '🤝 Pocket Mate Request: Sent you a Mate connection request!',
                          messageType: 'mate_request',
                          createdAt: DateTime.now(),
                          metadata: {
                            'is_mate_request': true,
                            'type': 'mate_request',
                            'status': 'pending',
                            'sender_id': senderId,
                            'receiver_id': receiverId,
                            'timestamp': DateTime.now().toIso8601String(),
                          },
                        ));
                      }
                    }

                    if (filteredMessages.isEmpty) {
                      if (_isPocketCoupleGroup) {
                        final coupleActiveColor =
                            coupleTheme?.accent ?? const Color(0xFFFF4D8D);
                        final coupleFgColor = coupleTheme?.onAccentTextColor ??
                            Colors.white;
                        final coupleTitleColor =
                            coupleTheme?.textColor ?? Colors.white;
                        final coupleSubColor =
                            coupleTheme?.subTextColor ?? Colors.white70;
                        return Center(
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Container(
                                  width: 74,
                                  height: 74,
                                  decoration: BoxDecoration(
                                    color: coupleActiveColor.withValues(
                                        alpha: 0.16),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: coupleActiveColor.withValues(
                                          alpha: 0.55),
                                      width: 1.5,
                                    ),
                                  ),
                                  child: Icon(
                                    Icons.favorite_rounded,
                                    color: coupleActiveColor,
                                    size: 38,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Poket Couple',
                                  style: GoogleFonts.outfit(
                                    color: coupleTitleColor,
                                    fontSize: 20,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Add your partner to start a private couple chat, shared expenses & whispers.',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                      color: coupleSubColor, fontSize: 13),
                                ),
                                const SizedBox(height: 18),
                                ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: coupleActiveColor,
                                    foregroundColor: coupleFgColor,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20, vertical: 12),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                  ),
                                  onPressed: () => _showCoupleAddPeopleSheet(
                                    coupleTheme: coupleTheme,
                                  ),
                                  icon: const Icon(
                                      Icons.person_add_alt_1_rounded,
                                      size: 18),
                                  label: Text(
                                    'Add People',
                                    style: GoogleFonts.outfit(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      }
                      return Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.chat_bubble_outline,
                                color: Colors.white12, size: 64),
                            const SizedBox(height: 16),
                            Text(
                              englishHubFilter == 'human'
                                  ? 'No human learner messages yet.\nSay hello to your fellow learners! 🇬🇧'
                                  : (englishHubFilter == 'robot'
                                      ? 'AI Mates are tuning in...\nSay hello to start practicing English!'
                                      : 'No messages yet'),
                              textAlign: TextAlign.center,
                              style: const TextStyle(color: Colors.white38),
                            ),
                          ],
                        ),
                      );
                    }

                    return ValueListenableBuilder<Map<String, bool>>(
                      valueListenable: PocketRobotService.typingStatusNotifier,
                      builder: (context, typingMap, _) {
                        String? activeTypingId;
                        if (widget.groupId.startsWith('p:')) {
                          final targetId = widget.groupId.substring(2);
                          if (typingMap[targetId] == true) {
                            activeTypingId = targetId;
                          }
                        } else {
                          if (typingMap[widget.groupId] == true) {
                            activeTypingId = widget.groupId;
                          } else {
                            for (final entry in typingMap.entries) {
                              if (entry.value == true &&
                                  PocketRobotService.isRobotId(entry.key)) {
                                if (englishHubFilter != 'human') {
                                  activeTypingId = entry.key;
                                  break;
                                }
                              }
                            }
                          }
                        }

                        final isTyping = activeTypingId != null;
                        final extraCount = isTyping ? 2 : 1;

                        return RefreshIndicator(
                          onRefresh: _handleRefresh,
                          color: accentColor,
                          backgroundColor: appBarColor,
                          child: ListView.builder(
                            controller: _scrollController,
                            physics: const AlwaysScrollableScrollPhysics(
                                parent: BouncingScrollPhysics()),
                            reverse: true,
                            cacheExtent: 400,
                            addAutomaticKeepAlives: true,
                            addRepaintBoundaries: true,
                            padding: const EdgeInsets.only(bottom: 8, top: 8),
                            itemCount: filteredMessages.length + extraCount,
                            itemBuilder: (context, index) {
                              // Typing indicator bubble at index 0 (bottom of reversed list)
                              if (isTyping && index == 0) {
                                return _buildTypingBubble(activeTypingId!);
                              }

                              final msgIndex = isTyping ? index - 1 : index;

                              if (msgIndex == filteredMessages.length) {
                                return chatMessagesAsync.isLoading
                                    ? const Padding(
                                        padding:
                                            EdgeInsets.symmetric(vertical: 20),
                                        child: Center(
                                          child: CircularProgressIndicator(
                                            color: Colors.yellow,
                                            strokeWidth: 2,
                                          ),
                                        ),
                                      )
                                    : const SizedBox(height: 20);
                              }

                              final message = filteredMessages[msgIndex];
                              final isMe = message.senderId == _currentUserId;

                              bool showDate = true;
                              if (msgIndex < filteredMessages.length - 1) {
                                final nextMessage =
                                    filteredMessages[msgIndex + 1];
                                showDate = !_isSameDay(
                                    message.createdAt, nextMessage.createdAt);
                              }

                              // 📢 Minimal Banner Ad under receiver messages every 6 messages
                              final showNativeAd = msgIndex > 0 &&
                                  (msgIndex + 1) % 6 == 0 &&
                                  !isMe;

                              return RepaintBoundary(
                                key: ValueKey('msg_bubble_${message.id}'),
                                child: Column(
                                  children: [
                                    if (showDate)
                                      _buildDateSeparator(message.createdAt),
                                    _buildMessageTile(message, isMe,
                                        coupleTheme: coupleTheme),
                                    if (showNativeAd)
                                      const PocketChatBubbleAdWidget(),
                                  ],
                                ),
                              );
                            },
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
              if (_replyMessage != null) _buildReplyPreview(_replyMessage!),
              if (_isEditing) _buildEditPreview(),
              if (_stagedGalleryId != null ||
                  _stagedThoughtId != null ||
                  _stagedTool != null ||
                  _stagedVideoPath != null ||
                  _stagedDocumentPath != null ||
                  _stagedAudioPath != null)
                _buildStagedPreview(),
              if (_showMentionSuggestions) _buildMentionSuggestions(),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: _messageController,
                builder: (context, value, child) {
                  if (value.text.trim().isNotEmpty) {
                    return _buildAIHelperPill();
                  }
                  return const SizedBox.shrink();
                },
              ),
              _buildInputArea(coupleTheme: coupleTheme),
              if (_showEmojiPicker) _buildEmojiPicker(),
            ],
          ),
          if (_showScrollToBottom)
            Positioned(
              bottom: 90,
              right: 16,
              child: FloatingActionButton.small(
                onPressed: _scrollToBottom,
                backgroundColor: const Color(0xFF1F2C34),
                foregroundColor: accentColor,
                child: const Icon(Icons.keyboard_arrow_down),
              ),
            ),
        ],
      ),
    );
  }

  bool _isSameDay(DateTime d1, DateTime d2) {
    return d1.year == d2.year && d1.month == d2.month && d1.day == d2.day;
  }

  void _scrollToMessage(String targetId) {
    HapticFeedback.selectionClick();
    final messages = ref.read(chatMessagesProvider(widget.groupId)).value ?? [];
    final filtered = messages.where((m) {
      return m.isOptimistic ||
          (m.messageText != null && m.messageText!.isNotEmpty) ||
          (m.fileUrl != null && m.fileUrl!.isNotEmpty) ||
          (m.messageType != 'text' && m.messageType != 'system');
    }).toList();

    final index = filtered.indexWhere((m) => m.id == targetId);
    if (index != -1 && _scrollController.hasClients) {
      final targetOffset =
          (index * 76.0).clamp(0.0, _scrollController.position.maxScrollExtent);
      _scrollController.animateTo(
        targetOffset,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );

      safeSetState(() => _highlightedMessageId = targetId);
      Future.delayed(const Duration(milliseconds: 1800), () {
        if (mounted && _highlightedMessageId == targetId) {
          safeSetState(() => _highlightedMessageId = null);
        }
      });
    } else {
      _showSnackBar('Message is higher in chat history');
    }
  }

  Widget _buildPinnedMessagesBanner() {
    if (_gangPinnedMessages.isEmpty) return const SizedBox.shrink();
    final topPin = _gangPinnedMessages.first;
    final totalCount = _gangPinnedMessages.length;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF161924),
        border: Border(
          bottom: BorderSide(
            color: const Color(0xFFFFD700).withValues(alpha: 0.25),
            width: 1,
          ),
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: const Color(0xFFFFD700).withValues(alpha: 0.15),
              shape: BoxShape.circle,
            ),
            child:
                const Icon(Icons.push_pin, color: Color(0xFFFFD700), size: 14),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: GestureDetector(
              onTap: () => _scrollToMessage(topPin.messageId),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Text(
                        'PINNED MESSAGE ${totalCount > 1 ? "(1 of $totalCount)" : ""}',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFFFFD700),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 0.6,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Text(
                        '• by ${topPin.pinnedByName}',
                        style: const TextStyle(
                            color: Colors.white38, fontSize: 9.5),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${topPin.senderName}: ${topPin.messageText}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                  ),
                ],
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, color: Colors.white38, size: 16),
            tooltip: 'Unpin Message',
            onPressed: () async {
              HapticFeedback.lightImpact();
              await PocketPinnedGroupMessagesService.instance.unpinMessage(
                groupId: _currentGroupId,
                userId: _currentUserId,
                messageId: topPin.messageId,
              );
              final updated = await PocketPinnedGroupMessagesService.instance
                  .getPinnedMessages(_currentGroupId);
              if (mounted) safeSetState(() => _gangPinnedMessages = updated);
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTypingBubble(String targetId) {
    final isRobot = PocketRobotService.isRobotId(targetId);
    final robot = isRobot ? PocketRobotService.getRobotById(targetId) : null;
    final name = robot?.name ??
        (widget.groupId.startsWith('p:') ? widget.groupName : 'Friend');

    return Padding(
      padding: const EdgeInsets.only(left: 12, bottom: 8, top: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: isRobot
                  ? [
                      BoxShadow(
                        color: const Color(0xFFFFFC00).withValues(alpha: 0.35),
                        blurRadius: 6,
                      )
                    ]
                  : null,
            ),
            child: PocketPresidentService.isPresidentId(targetId)
                ? const PresidentAvatarWidget(size: 28, showGlow: true)
                : VectorAvatarWidget(
                    config: _getPersonalAvatarConfig(targetId),
                    size: 28,
                    showAura: isRobot,
                  ),
          ),
          const SizedBox(width: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: const Color(0xFF1F2C34),
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(16),
                topRight: Radius.circular(16),
                bottomRight: Radius.circular(16),
                bottomLeft: Radius.circular(4),
              ),
              border: Border.all(
                color: isRobot
                    ? const Color(0xFF38BDF8).withValues(alpha: 0.3)
                    : Colors.white10,
                width: 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  '$name is typing',
                  style: GoogleFonts.outfit(
                    color: Colors.white70,
                    fontSize: 12,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(width: 6),
                _AnimatedTypingDots(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateSeparator(DateTime date) {
    return Center(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 12),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: const Color(0xFF1F2C34).withValues(alpha: 0.6),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.white10),
        ),
        child: Text(
          _formatDate(date),
          style: const TextStyle(
              color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final msgDate = DateTime(date.year, date.month, date.day);

    if (msgDate == today) return 'Today';
    if (msgDate == yesterday) return 'Yesterday';
    return '${date.day}/${date.month}/${date.year}';
  }

  /// 🏅 Minimal Level & Rank Badge above message bubbles (Audio Directive)
  Widget _buildSenderLevelAndRankBadge(ChatMessage message) {
    final senderId = message.senderId;
    final isPresident = PocketPresidentService.isPresidentId(senderId);
    if (isPresident) {
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
        decoration: BoxDecoration(
          color: const Color(0xFFFFD700).withValues(alpha: 0.15),
          borderRadius: BorderRadius.circular(4),
          border: Border.all(
              color: const Color(0xFFFFD700).withValues(alpha: 0.4),
              width: 0.6),
        ),
        child: Text(
          'President',
          style: GoogleFonts.outfit(
            color: const Color(0xFFFFD700),
            fontSize: 10,
            fontWeight: FontWeight.w700,
          ),
        ),
      );
    }

    final animal = PocketKidsRobotsData.getAnimalById(senderId);
    if (animal != null) {
      final lvl = animal.dayLevel;
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${PocketLearningTrackService.shortTrackTag} Lvl $lvl',
              style: GoogleFonts.outfit(
                color: const Color(0xFF38BDF8),
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: 1,
              height: 8,
              color: Colors.white24,
            ),
            Text(
              'Animal Rank #$lvl',
              style: GoogleFonts.outfit(
                color: const Color(0xFFFFD700),
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      );
    }

    // 🤖 AI Robot Check: ONLY true robots or explicitly flagged robot messages!
    final isUuid = _uuidRegex.hasMatch(senderId);
    final robot = isUuid ? null : PocketRobotService.getRobotById(senderId);
    final isRobotFlagged = message.metadata?['is_robot'] == true ||
        message.senderProfile?['is_robot'] == true;
    final isRobot = !isUuid &&
        (robot != null ||
            PocketRobotService.isRobotId(senderId) ||
            isRobotFlagged);

    if (isRobot) {
      final lvl = robot != null
          ? PocketRobotService.getDynamicLevel(robot)
          : ((message.senderProfile?['level'] as num?)?.toInt() ?? 1);
      final cachedRank = _userGlobalRankCache[senderId] ??
          PocketRankingService.getCachedGlobalRank(senderId);
      final rankStr =
          cachedRank != null && cachedRank > 0 ? '$cachedRank' : '$lvl';
      return Container(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(4),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              '${PocketLearningTrackService.shortTrackTag} Lvl $lvl',
              style: GoogleFonts.outfit(
                color: const Color(0xFF38BDF8),
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 4),
              width: 1,
              height: 8,
              color: Colors.white24,
            ),
            Text(
              'Robot Rank #$rankStr',
              style: GoogleFonts.outfit(
                color: const Color(0xFFFFD700),
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      );
    }

    // 👤 Real Human user: ALWAYS Global Rank, NEVER Robot Rank!
    int level = 1;
    int? rank;

    // 1. Try directly from message.senderProfile
    final msgProf = message.senderProfile;
    if (msgProf != null && msgProf.isNotEmpty) {
      final rawDay = (msgProf['learning_day'] as num?)?.toInt() ??
          (msgProf['learning_stage'] as num?)?.toInt() ??
          (msgProf['stage'] as num?)?.toInt() ??
          (msgProf['level'] as num?)?.toInt();
      final score = (msgProf['pocket_score'] as num?)?.toInt() ??
          (msgProf['learning_points'] as num?)?.toInt() ??
          (msgProf['xp'] as num?)?.toInt();

      if (rawDay != null || score != null) {
        final calcLvl = PocketScoreLevelEngine.calculateEffectiveLevel(
          day: rawDay ?? 1,
          pocketScore: score ?? 0,
        );
        if (calcLvl > 0) level = calcLvl;
      }
      rank = (msgProf['global_rank'] as num?)?.toInt();
    }

    // 2. Try ranking cache and personal cache
    if (rank == null || rank <= 0) {
      rank = _userGlobalRankCache[senderId] ??
          PocketRankingService.getCachedGlobalRank(senderId);
    }

    if (senderId == _currentUserId) {
      final cached = PocketRankingService.getCachedUser(_currentUserId);
      if (cached != null) {
        if (level <= 1) level = cached.level;
        rank ??= cached.globalRank;
      }
    } else {
      final cached = PocketRankingService.getCachedUser(senderId);
      if (cached != null) {
        if (level <= 1) level = cached.level;
        rank ??= cached.globalRank;
      }
    }

    // 3. Fallback: check _groupMembers profile data
    if (level <= 1 || rank == null) {
      final member = _groupMembers.firstWhere(
        (m) => m['user_id'] == senderId || m['id'] == senderId,
        orElse: () => {},
      );
      if (member.isNotEmpty) {
        final rawProf = member['profile'];
        final prof = rawProf is Map ? rawProf : member;
        final rawDay = (prof['learning_day'] as num?)?.toInt() ??
            (prof['learning_stage'] as num?)?.toInt() ??
            (prof['stage'] as num?)?.toInt() ??
            (prof['level'] as num?)?.toInt() ??
            (member['day_level'] as num?)?.toInt() ??
            1;
        final score = (prof['pocket_score'] as num?)?.toInt() ??
            (prof['learning_points'] as num?)?.toInt() ??
            (prof['xp'] as num?)?.toInt() ??
            0;
        final calcLvl = PocketScoreLevelEngine.calculateEffectiveLevel(
          day: rawDay,
          pocketScore: score,
        );
        if (calcLvl > 0 && level <= 1) level = calcLvl;
        if (rank == null || rank <= 0) {
          rank = (prof['global_rank'] as num?)?.toInt() ??
              (member['global_rank'] as num?)?.toInt();
        }
      }
    }

    // 4. Fallback: check cached personal stage from profile table cache
    if (level <= 1 && _userPocketStageCache.containsKey(senderId)) {
      level = _userPocketStageCache[senderId] ?? 1;
    }

    // 5. Asynchronously fetch level/profile if missing for this human user
    if (level <= 1 &&
        senderId.isNotEmpty &&
        _uuidRegex.hasMatch(senderId) &&
        !_userPocketStageCache.containsKey(senderId)) {
      _fetchUserAvatarConfigAsync(senderId);
    }

    // 6. Asynchronously fetch rank if not cached
    if ((rank == null || rank <= 0) && senderId.isNotEmpty) {
      _fetchUserRankAsync(senderId);
    }

    final isStudent = PocketKidsService.isKidAccount;
    final rankPrefix = isStudent ? 'Student Rank' : 'Global Rank';
    final String rankStr;
    if (rank != null && rank > 0) {
      if (rank >= 10000) {
        rankStr = '#${(rank / 1000).toStringAsFixed(1)}k';
      } else {
        rankStr = '#$rank';
      }
    } else {
      rankStr = '#--';
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1.5),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Lvl $level',
            style: GoogleFonts.outfit(
              color: const Color(0xFF38BDF8),
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            width: 1,
            height: 8,
            color: Colors.white24,
          ),
          Text(
            '$rankPrefix $rankStr',
            style: GoogleFonts.outfit(
              color: const Color(0xFFFFD700),
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }

  void _openCitadelForMessageSender(ChatMessage message) {
    final senderId = message.senderId;
    if (senderId.isEmpty) return;

    // Check _groupMembers for accurate metadata
    final member = _groupMembers.firstWhere(
      (m) => m['user_id'] == senderId || m['id'] == senderId,
      orElse: () => {},
    );
    final rawMemberProf = member['profile'];
    final Map<String, dynamic> memberProf = rawMemberProf is Map
        ? Map<String, dynamic>.from(rawMemberProf)
        : member;

    final targetName = message.senderName ??
        memberProf['name'] ??
        memberProf['first_name'] ??
        (message.metadata?['sender_name'] as String?) ??
        (message.metadata?['robot_name'] as String?) ??
        'User';

    final effectiveProfile =
        (message.senderProfile != null && message.senderProfile!.isNotEmpty)
            ? message.senderProfile
            : (memberProf.isNotEmpty ? memberProf : null);

    // Calculate effective day/level
    final rawDay = (effectiveProfile?['learning_day'] as num?)?.toInt() ??
        (effectiveProfile?['learning_stage'] as num?)?.toInt() ??
        (effectiveProfile?['stage'] as num?)?.toInt() ??
        (effectiveProfile?['level'] as num?)?.toInt() ??
        _userPocketStageCache[senderId] ??
        1;

    PocketCitadelAttackPage.openForUser(
      context,
      userId: senderId,
      targetName: targetName,
      preloadedProfile: effectiveProfile,
      targetDay: rawDay > 0 ? rawDay : null,
    );
  }

  Widget _buildMessageTile(ChatMessage message, bool isMe,
      {PocketSpendCoupleTheme? coupleTheme}) {
    final bubbleBg = coupleTheme != null
        ? (isMe
            ? (coupleTheme.isDark
                ? (Color.lerp(
                        coupleTheme.cardColor, coupleTheme.accent, 0.28) ??
                    coupleTheme.cardColor)
                : coupleTheme.accent)
            : coupleTheme.cardColor)
        : (isMe ? const Color(0xFF2B3038) : const Color(0xFF22262C));
    final bubbleTextColor = coupleTheme != null
        ? (isMe
            ? (coupleTheme.isDark
                ? coupleTheme.textColor
                : coupleTheme.onAccentTextColor)
            : coupleTheme.textColor)
        : Colors.white;
    final bubbleSubTextColor = coupleTheme != null
        ? (isMe
            ? (coupleTheme.isDark
                ? coupleTheme.subTextColor
                : coupleTheme.onAccentTextColor.withValues(alpha: 0.8))
            : coupleTheme.subTextColor)
        : Colors.white.withValues(alpha: 0.55);
    final bubbleBorderColor = coupleTheme != null
        ? coupleTheme.borderColor
        : Colors.white.withValues(alpha: 0.08);
    final senderAccentColor =
        coupleTheme != null ? coupleTheme.accent : const Color(0xFFFFFC00);

    if (message.messageType == 'system') {
      return Center(
        child: Container(
          margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 32),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: coupleTheme != null
                ? coupleTheme.cardColor.withValues(alpha: 0.92)
                : const Color(0xFF1F2C34).withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            message.messageText ?? '',
            textAlign: TextAlign.center,
            style: TextStyle(
                color: coupleTheme != null
                    ? coupleTheme.subTextColor
                    : Colors.white60,
                fontSize: 12),
          ),
        ),
      );
    }

    return Row(
      mainAxisAlignment: isMe ? MainAxisAlignment.end : MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (isMe && message.messageType == 'text') ...[
          Padding(
            padding: const EdgeInsets.only(bottom: 6, right: 3),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => _explainOrCorrectMessage(message),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Icon(
                    Icons.auto_awesome,
                    color: _aiAnalyses.containsKey(message.id)
                        ? senderAccentColor
                        : senderAccentColor.withValues(alpha: 0.65),
                    size: 15,
                  ),
                ),
              ),
            ),
          ),
        ],
        if (!isMe)
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () {
              HapticFeedback.selectionClick();
              _openCitadelForMessageSender(message);
            },
            onLongPress: () => _showUserOptionsDialog(
                message.senderId, message.senderName ?? 'User'),
            child: Padding(
              padding: const EdgeInsets.only(left: 6, bottom: 4, right: 4),
              child: () {
                final isPres =
                    PocketPresidentService.isPresidentId(message.senderId) ||
                        (widget.groupId.startsWith('p:') &&
                            PocketPresidentService.isPresidentId(
                                widget.groupId.substring(2)));
                if (isPres) {
                  return const PresidentAvatarWidget(size: 28, showGlow: true);
                }
                final isRobot = PocketRobotService.isRobotId(message.senderId);
                if (!isRobot &&
                    !_userPhotoUrlCache.containsKey(message.senderId)) {
                  _fetchUserAvatarConfigAsync(message.senderId);
                }
                final photoUrl = (_userPhotoUrlCache[message.senderId]
                            ?.trim()
                            .isNotEmpty ==
                        true)
                    ? _userPhotoUrlCache[message.senderId]
                    : message.senderProfile?['profile_image_url']?.toString();
                final hasPhoto = photoUrl?.trim().isNotEmpty == true;
                return Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: isRobot
                        ? [
                            BoxShadow(
                              color: const Color(0xFFFFFC00)
                                  .withValues(alpha: 0.35),
                              blurRadius: 6,
                            )
                          ]
                        : null,
                  ),
                  child: PocketPrivacyAvatarFlipWidget(
                    avatarConfig: _getPersonalAvatarConfig(message.senderId),
                    profileImageUrl: photoUrl,
                    size: 28,
                    showAura: isRobot,
                    isPrivate: _userIsPrivateCache[message.senderId] ?? false,
                    isMate: true,
                    enableTapPeekFlip: false,
                    startWithPhoto: hasPhoto &&
                        (!(_userIsPrivateCache[message.senderId] ?? false) ||
                            _isAdmin(message.senderId) ||
                            message.senderId ==
                                PocketMateService.masterAdminUserId),
                  ),
                );
              }(),
            ),
          ),
        Flexible(
          child: Container(
            margin: EdgeInsets.only(
              top: 2,
              bottom: 2,
              left: isMe ? 28 : 2,
              right: isMe ? 4 : 28,
            ),
            child: Column(
              crossAxisAlignment:
                  isMe ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                if (!isMe)
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () {
                      HapticFeedback.selectionClick();
                      _openCitadelForMessageSender(message);
                    },
                    onLongPress: () => _showUserOptionsDialog(
                        message.senderId, message.senderName ?? 'User'),
                    child: Padding(
                      padding: const EdgeInsets.only(left: 4, bottom: 4),
                      child: Wrap(
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 6,
                        runSpacing: 2,
                        children: [
                          Text(
                            message.senderName ?? 'User',
                            style: TextStyle(
                              color: senderAccentColor,
                              fontSize: 13,
                              fontWeight: FontWeight.bold,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          _buildSenderLevelAndRankBadge(message),
                          if (_isIslandNeighborsGroup) ...[
                            Builder(builder: (context) {
                              final memberMatch = _groupMembers.cast<Map<String, dynamic>?>().firstWhere(
                                    (m) => m?['user_id'] == message.senderId,
                                    orElse: () => null,
                                  );
                              final plotNum = memberMatch?['profile']?['plot_number'];
                              if (plotNum == null) return const SizedBox.shrink();
                              return Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 5, vertical: 1.5),
                                decoration: BoxDecoration(
                                  color: senderAccentColor.withValues(alpha: 0.14),
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(
                                    color: senderAccentColor.withValues(alpha: 0.45),
                                    width: 0.5,
                                  ),
                                ),
                                child: Text(
                                  'Plot #$plotNum',
                                  style: TextStyle(
                                    color: senderAccentColor,
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              );
                            }),
                          ],
                          if (_isAdmin(message.senderId)) ...[
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 5, vertical: 1.5),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFFC00)
                                    .withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(4),
                                border: Border.all(
                                    color: const Color(0xFFFFFC00), width: 0.5),
                              ),
                              child: const Text(
                                'Admin',
                                style: TextStyle(
                                    color: Color(0xFFFFFC00),
                                    fontSize: 9.5,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                Dismissible(
                  key: Key('reply_swipe_${message.id}'),
                  direction: DismissDirection.startToEnd,
                  movementDuration: const Duration(milliseconds: 200),
                  dismissThresholds: const {
                    DismissDirection.startToEnd: 0.22,
                  },
                  confirmDismiss: (direction) async {
                    _triggerReplyToMessage(message);
                    return false; // Never dismiss the item from the list, only trigger reply action
                  },
                  background: Container(
                    alignment: Alignment.centerLeft,
                    padding: const EdgeInsets.only(left: 14.0),
                    child: Container(
                      padding: const EdgeInsets.all(7),
                      decoration: BoxDecoration(
                        color: const Color(0xFF38BDF8).withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFF38BDF8).withValues(alpha: 0.5),
                          width: 1,
                        ),
                      ),
                      child: const Icon(
                        Icons.reply,
                        size: 18,
                        color: Color(0xFF38BDF8),
                      ),
                    ),
                  ),
                  child: GestureDetector(
                    onLongPress: () {
                      HapticFeedback.mediumImpact();
                      _showMessageContextMenu(message, isMe);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: _highlightedMessageId == message.id
                            ? const Color(0xFFFFD700).withValues(alpha: 0.35)
                            : bubbleBg,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: bubbleBorderColor,
                          width: 0.8,
                        ),
                      ),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4, vertical: 2),
                      child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                                left: 2, right: 2, top: 1, bottom: 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (message.replyToMessage != null ||
                                    message.metadata?['reply_type'] ==
                                        'status_reply' ||
                                    message.metadata?['reply_to'] != null)
                                  _buildReplyInBubble(message, isMe),
                                if (message.messageType == 'image')
                                  _buildImageMessage(message),
                                if (message.messageType == 'snap')
                                  _buildSnapMessage(message, isMe),
                                if (message.messageType ==
                                        'pocket_talk_request' ||
                                    message.metadata?['is_pocket_talk'] == true)
                                  _buildPocketTalkRequestMessage(message, isMe),
                                if ((message.messageType == 'mate_request' ||
                                        message.metadata?['type'] ==
                                            'mate_request' ||
                                        message.metadata?['is_mate_request'] ==
                                            true) &&
                                    message.senderId !=
                                        PocketMateService.masterAdminUserId &&
                                    message.receiverId !=
                                        PocketMateService.masterAdminUserId)
                                  _buildMateRequestMessage(message, isMe),
                                if (message.messageType == 'citadel_fight' ||
                                    message.metadata?['fight_id'] != null)
                                  _buildCitadelFightMessage(message, isMe),
                                if (message.messageType == 'citadel_attack' ||
                                    message.metadata?['is_citadel_attack'] ==
                                        true)
                                  _buildCitadelAttackMessage(message, isMe),
                                if (message.messageType == 'voice' &&
                                    message.fileUrl != null)
                                  _buildVoiceMessage(message),
                                if (message.messageType == 'robot_voice')
                                  _buildRobotVoiceMessage(message, isMe),
                                if (message.messageType == 'thought' &&
                                    message.thought != null)
                                  _buildThoughtMessage(message.thought!, isMe),
                                if (message.messageType == 'gallery' ||
                                    message.metadata?['source'] ==
                                        'gallery_market' ||
                                    message.metadata?['gallery_title'] !=
                                        null) ...[
                                  if (message.gallery != null)
                                    _buildGalleryMessage(message.gallery!, isMe)
                                  else if (message.metadata != null)
                                    _buildGalleryMessage({
                                      'id': message.metadata!['gallery_id'] ??
                                          message.metadata!['id'],
                                      'title':
                                          message.metadata!['gallery_title'] ??
                                              message.metadata!['title'],
                                      'price':
                                          message.metadata!['gallery_price'] ??
                                              message.metadata!['price'],
                                      'image_url': message
                                              .metadata!['gallery_image_url'] ??
                                          message.metadata!['image_url'],
                                      'description': message.metadata![
                                              'gallery_description'] ??
                                          message.metadata!['description'],
                                      'category': message
                                              .metadata!['gallery_category'] ??
                                          message.metadata!['category'] ??
                                          'MARKET',
                                      'user_id': message.senderId,
                                      'name': message.senderName,
                                    }, isMe),
                                ],
                                if (message.messageType == 'status_mention')
                                  _buildStatusMentionMessage(message, isMe),
                                if (message.messageType == 'video')
                                  _buildVideoMessage(message),
                                if (message.messageType == 'tutorial' &&
                                    message.metadata?['tutorial_item'] != null)
                                  _buildTutorialMessage(
                                      message.metadata!, isMe),
                                if (message.messageType == 'tool' &&
                                    message.metadata != null)
                                  _buildToolMessage(message.metadata!, isMe),
                                if (message.messageType == 'gang_share' &&
                                    message.metadata != null)
                                  _buildGangShareMessage(
                                      message.metadata!, isMe),
                                if (message.messageType == 'document')
                                  _buildDocumentMessage(message, isMe),
                                if (message.messageType == 'course' &&
                                    message.metadata != null)
                                  _buildCourseMessage(message.metadata!, isMe),
                                if (message.messageText != null &&
                                    message.messageText!.isNotEmpty &&
                                    message.messageType != 'robot_voice' &&
                                    message.messageType != 'voice' &&
                                    message.messageType != 'snap' &&
                                    message.messageType != 'mate_request' &&
                                    message.messageType != 'citadel_fight' &&
                                    message.messageType != 'citadel_attack' &&
                                    message.messageType != 'tutorial' &&
                                    message.messageType !=
                                        'pocket_talk_request' &&
                                    message.metadata?['is_pocket_talk'] !=
                                        true &&
                                    message.metadata?['is_mate_request'] !=
                                        true &&
                                    message.metadata?['fight_id'] == null &&
                                    message.metadata?['is_citadel_attack'] !=
                                        true)
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 8, right: 8, top: 4, bottom: 4),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        if ((message.messageType ==
                                                    'admin_community_welcome' ||
                                                message.metadata?[
                                                        'is_admin_community_welcome'] ==
                                                    true) &&
                                            ((message.fileUrl
                                                        ?.trim()
                                                        .isNotEmpty ==
                                                    true) ||
                                                (message.metadata?['image_url']
                                                        ?.toString()
                                                        .trim()
                                                        .isNotEmpty ==
                                                    true))) ...[
                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            child: Image.network(
                                              (message.fileUrl
                                                          ?.trim()
                                                          .isNotEmpty ==
                                                      true)
                                                  ? message.fileUrl!.trim()
                                                  : message
                                                      .metadata!['image_url']
                                                      .toString()
                                                      .trim(),
                                              width: double.infinity,
                                              height: 160,
                                              fit: BoxFit.cover,
                                              errorBuilder: (_, __, ___) =>
                                                  const SizedBox.shrink(),
                                            ),
                                          ),
                                          const SizedBox(height: 8),
                                        ],
                                        _buildLinkedMessageText(
                                          message.messageText!,
                                          baseStyle: GoogleFonts.inter(
                                            color: bubbleTextColor,
                                            fontSize: 14.5,
                                            fontWeight: FontWeight.w400,
                                            height: 1.35,
                                            letterSpacing: 0.1,
                                          ),
                                        ),
                                        if (message.metadata?[
                                                'is_admin_review_card'] ==
                                            true) ...[
                                          const SizedBox(height: 10),
                                          SizedBox(
                                            width: double.infinity,
                                            child: ElevatedButton.icon(
                                              onPressed: () async {
                                                HapticFeedback.lightImpact();
                                                final storeUrl = Platform.isIOS
                                                    ? 'https://apps.apple.com/in/app/poketmates/id6757978594'
                                                    : 'https://play.google.com/store/apps/details?id=com.poketmates.app';
                                                final uri = Uri.parse(storeUrl);
                                                if (await canLaunchUrl(uri)) {
                                                  await launchUrl(uri,
                                                      mode: LaunchMode
                                                          .externalApplication);
                                                }
                                              },
                                              icon: const Icon(
                                                  Icons.star_rounded,
                                                  size: 18),
                                              label: Text(
                                                'Rate on Store ⭐',
                                                style: GoogleFonts.outfit(
                                                  fontSize: 13.5,
                                                  fontWeight: FontWeight.w800,
                                                ),
                                              ),
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                    const Color(0xFFFFD600),
                                                foregroundColor:
                                                    const Color(0xFF0B141A),
                                                elevation: 0,
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                  horizontal: 14,
                                                  vertical: 10,
                                                ),
                                                shape: RoundedRectangleBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                ),
                                              ),
                                            ),
                                          ),
                                        ],
                                        if (message.messageType ==
                                                'admin_community_welcome' ||
                                            message.metadata?[
                                                    'is_admin_community_welcome'] ==
                                                true) ...[
                                          if (message.metadata?[
                                                  'show_vip_button'] !=
                                              false) ...[
                                            const SizedBox(height: 10),
                                            SizedBox(
                                              width: double.infinity,
                                              child: ElevatedButton.icon(
                                                onPressed: () {
                                                  HapticFeedback.lightImpact();
                                                  _showAdminVipConnectSheet(
                                                    context,
                                                    nativeLang: message
                                                            .metadata?[
                                                                'native_lang']
                                                            ?.toString() ??
                                                        '',
                                                  );
                                                },
                                                icon: const Icon(
                                                  Icons
                                                      .workspace_premium_rounded,
                                                  size: 18,
                                                ),
                                                label: Text(
                                                  'Just ₹99',
                                                  style: GoogleFonts.outfit(
                                                    fontSize: 13.5,
                                                    fontWeight: FontWeight.w800,
                                                  ),
                                                ),
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor:
                                                      const Color(0xFFFFD600),
                                                  foregroundColor:
                                                      const Color(0xFF0B141A),
                                                  elevation: 0,
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                    horizontal: 14,
                                                    vertical: 10,
                                                  ),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                          if (message.metadata?[
                                                  'show_community_button'] !=
                                              false) ...[
                                            const SizedBox(height: 8),
                                            SizedBox(
                                              width: double.infinity,
                                              child: ElevatedButton.icon(
                                                onPressed: () async {
                                                  HapticFeedback.lightImpact();
                                                  final rawUrl = message
                                                          .metadata?[
                                                              'community_url']
                                                          ?.toString() ??
                                                      'https://chat.whatsapp.com/HqRgqeHEQVm6LoZ7L8dO6r';
                                                  final uri =
                                                      Uri.tryParse(rawUrl);
                                                  if (uri != null) {
                                                    await launchUrl(
                                                      uri,
                                                      mode: LaunchMode
                                                          .externalApplication,
                                                    );
                                                  }
                                                },
                                                icon: const Icon(
                                                  Icons.groups_rounded,
                                                  size: 20,
                                                ),
                                                label: Text(
                                                  'Join Community',
                                                  style: GoogleFonts.outfit(
                                                    fontSize: 14.5,
                                                    fontWeight: FontWeight.w800,
                                                  ),
                                                ),
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor:
                                                      const Color(0xFF25D366),
                                                  foregroundColor:
                                                      const Color(0xFF0B141A),
                                                  elevation: 0,
                                                  padding: const EdgeInsets
                                                      .symmetric(
                                                    horizontal: 16,
                                                    vertical: 13,
                                                  ),
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ],
                                        if (_loadingAnalysisMessageIds
                                            .contains(message.id))
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(top: 8.0),
                                            child: SizedBox(
                                              width: 14,
                                              height: 14,
                                              child: CircularProgressIndicator(
                                                strokeWidth: 2,
                                                color: isMe
                                                    ? Colors.black87
                                                    : const Color(0xFFFFFC00),
                                              ),
                                            ),
                                          )
                                        else if (_aiAnalyses
                                            .containsKey(message.id)) ...[
                                          Container(
                                            margin:
                                                const EdgeInsets.only(top: 8),
                                            padding: const EdgeInsets.all(10),
                                            decoration: BoxDecoration(
                                              color: isMe
                                                  ? Colors.black
                                                      .withValues(alpha: 0.08)
                                                  : const Color(0xFF131722),
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              border: Border.all(
                                                color: isMe
                                                    ? Colors.black
                                                        .withValues(alpha: 0.15)
                                                    : const Color(0xFFFFFC00)
                                                        .withValues(
                                                            alpha: 0.25),
                                              ),
                                            ),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Row(
                                                  children: [
                                                    Icon(
                                                      Icons.psychology,
                                                      color: isMe
                                                          ? Colors.black87
                                                          : const Color(
                                                              0xFFFFFC00),
                                                      size: 16,
                                                    ),
                                                    const SizedBox(width: 6),
                                                    Text(
                                                      'AI Tutor Feedback',
                                                      style: GoogleFonts.outfit(
                                                        color: isMe
                                                            ? Colors.black87
                                                            : const Color(
                                                                0xFFFFFC00),
                                                        fontSize: 12,
                                                        fontWeight:
                                                            FontWeight.bold,
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                                const SizedBox(height: 6),
                                                SelectableText(
                                                  _aiAnalyses[message.id]!,
                                                  style: GoogleFonts.outfit(
                                                    color: isMe
                                                        ? Colors.black87
                                                        : Colors.white,
                                                    fontSize: 13,
                                                    height: 1.35,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                        if (message.isEdited)
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(top: 2),
                                            child: Text(
                                              'edited',
                                              style: TextStyle(
                                                color: bubbleSubTextColor,
                                                fontSize: 9,
                                                fontStyle: FontStyle.italic,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          Positioned(
                            bottom: 2,
                            right: 6,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (message.messageText != null &&
                                    message.messageText!.isNotEmpty) ...[
                                  InkWell(
                                    onTap: () async {
                                      await Clipboard.setData(ClipboardData(
                                          text: message.messageText!));
                                      _showSnackBar('Copied');
                                    },
                                    child: Icon(
                                      Icons.copy,
                                      size: 11,
                                      color: bubbleSubTextColor,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                ],
                                Text(
                                  _formatTime(message.createdAt),
                                  style: GoogleFonts.inter(
                                    color: coupleTheme != null
                                        ? bubbleSubTextColor
                                        : const Color(0xFF4ADE80)
                                            .withValues(alpha: 0.85),
                                    fontSize: 10,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                if (isMe) ...[
                                  const SizedBox(width: 4),
                                  Icon(
                                    (message.isOptimistic || message.isPending)
                                        ? Icons.access_time
                                        : Icons.done_all,
                                    size: 13,
                                    color: (message.isOptimistic ||
                                            message.isPending)
                                        ? bubbleSubTextColor
                                        : (message.isRead
                                            ? (coupleTheme != null &&
                                                    !coupleTheme.isDark
                                                ? bubbleTextColor
                                                : const Color(0xFF4ADE80))
                                            : bubbleSubTextColor),
                                  ),
                                ]
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                // ⚠️ Inline Language Warning (Below Message Bubble)
                if (message.metadata?['language_warning'] != null &&
                    message.metadata!['language_warning']
                            ['has_language_warning'] ==
                        true) ...[
                  Padding(
                    padding: const EdgeInsets.only(
                        top: 4, left: 6, right: 6, bottom: 2),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1F2937).withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: const Color(0xFFFFD700).withValues(alpha: 0.4),
                          width: 0.8,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text('⚠️ ', style: TextStyle(fontSize: 11)),
                              Flexible(
                                child: Text(
                                  message.metadata!['language_warning']
                                          ['warning_text'] ??
                                      'Please communicate in English in Personal Chat.',
                                  style: GoogleFonts.inter(
                                    color: Colors.white,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (message.metadata!['language_warning']
                                  ['detected_language'] !=
                              null) ...[
                            const SizedBox(height: 2),
                            Text(
                              'Detected language: ${message.metadata!['language_warning']['detected_language']}',
                              style: GoogleFonts.inter(
                                color: const Color(0xFFFFD700),
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        if (!isMe && message.messageType == 'text') ...[
          Padding(
            padding: const EdgeInsets.only(bottom: 6, left: 3),
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: () => _explainOrCorrectMessage(message),
                child: Padding(
                  padding: const EdgeInsets.all(4.0),
                  child: Icon(
                    Icons.auto_awesome,
                    color: _aiAnalyses.containsKey(message.id)
                        ? const Color(0xFFFFFC00)
                        : Colors.white.withValues(alpha: 0.4),
                    size: 15,
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  /// 🔗 Helper to render message text with clickable, light blue URLs
  Widget _buildLinkedMessageText(String text, {required TextStyle baseStyle}) {
    final urlRegex = RegExp(
      r'((?:https?:\/\/|www\.)[^\s]+)',
      caseSensitive: false,
    );
    final matches = urlRegex.allMatches(text).toList();

    if (matches.isEmpty) {
      return Text(text, style: baseStyle);
    }

    final spans = <InlineSpan>[];
    int currentIndex = 0;

    for (final match in matches) {
      if (match.start > currentIndex) {
        spans.add(TextSpan(
          text: text.substring(currentIndex, match.start),
          style: baseStyle,
        ));
      }

      final rawUrl = match.group(0)!;
      final parsedUrl =
          rawUrl.startsWith('http://') || rawUrl.startsWith('https://')
              ? rawUrl
              : 'https://$rawUrl';

      spans.add(
        TextSpan(
          text: rawUrl,
          style: baseStyle.copyWith(
            color: const Color(0xFF38BDF8),
            decoration: TextDecoration.underline,
            decorationColor: const Color(0xFF38BDF8),
            fontWeight: FontWeight.w600,
          ),
          recognizer: TapGestureRecognizer()
            ..onTap = () async {
              try {
                final uri = Uri.parse(parsedUrl);
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              } catch (e) {
                debugPrint('Error launching URL ($parsedUrl): $e');
              }
            },
        ),
      );

      currentIndex = match.end;
    }

    if (currentIndex < text.length) {
      spans.add(TextSpan(
        text: text.substring(currentIndex),
        style: baseStyle,
      ));
    }

    return RichText(
      text: TextSpan(children: spans),
    );
  }

  Widget _buildStatusMentionMessage(ChatMessage message, bool isMe) {
    final metadata = message.metadata ?? {};
    final senderName = metadata['sender_name'] ?? 'Someone';
    final mediaUrl = metadata['status_media_url'];
    final mediaType = metadata['media_type'] ?? 'image';
    final caption = message.messageText ?? '';

    return Container(
      width: 220,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isMe
            ? Colors.black.withValues(alpha: 0.1)
            : Colors.yellow.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(16),
        border:
            Border.all(color: Colors.yellow.withValues(alpha: 0.2), width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(6),
                decoration: BoxDecoration(
                  color: Colors.yellow.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  mediaType == 'video' ? Icons.videocam : Icons.image,
                  color: Colors.yellow,
                  size: 16,
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'Shared Vibe',
                style: TextStyle(
                  color: Colors.yellow,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            '$senderName shared a Vibe:',
            style: const TextStyle(
              color: Colors.yellow,
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 8),
          if (mediaUrl != null && mediaType != 'text')
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: CachedNetworkImage(
                imageUrl: mediaUrl,
                height: 120,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
          if (mediaType == 'text')
            Container(
              height: 120,
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFCC2B5E), Color(0xFF753A88)],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(10),
              alignment: Alignment.center,
              child: Text(
                mediaUrl ?? '',
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.white, fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ),
          const SizedBox(height: 12),
          Text(
            caption,
            style: TextStyle(
              color: isMe ? Colors.black87 : Colors.white,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () {
                if (mediaUrl != null && mediaUrl.isNotEmpty) {
                  if (mediaType == 'video') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => VideoPlayerPage(
                          videoUrl: mediaUrl,
                          title: '$senderName\'s Vibe',
                        ),
                      ),
                    );
                  } else if (mediaType == 'image') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => ImageViewer(
                          imageUrl: mediaUrl,
                          title: '$senderName\'s Vibe',
                        ),
                      ),
                    );
                  }
                } else {
                  _showSnackBar('Opening Vibe...');
                }
              },
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Colors.yellow, width: 1),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              child: const Text(
                'View Vibe',
                style: TextStyle(color: Colors.yellow, fontSize: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }

  String _formatTime(DateTime date) {
    final local = date.toLocal();
    final hour =
        local.hour > 12 ? local.hour - 12 : (local.hour == 0 ? 12 : local.hour);
    final period = local.hour >= 12 ? 'PM' : 'AM';
    return '${hour.toString().padLeft(2, '0')}:${local.minute.toString().padLeft(2, '0')} $period';
  }

  Widget _buildThoughtMessage(Map<String, dynamic> thoughtData, bool isMe) {
    final String content = thoughtData['content'] ?? '';
    final profile = thoughtData['user']?['profile'] is List &&
            (thoughtData['user']['profile'] as List).isNotEmpty
        ? thoughtData['user']['profile'][0]
        : thoughtData['profile'] ?? {};

    final String name = profile['name'] ?? 'User';
    final String? avatar = profile['profile_image_url'];

    final mainTextTheme = isMe ? Colors.black87 : Colors.white;
    final subTextTheme =
        isMe ? Colors.black54 : Colors.white.withValues(alpha: 0.7);
    final linkTheme =
        isMe ? Colors.black : const Color(0xFFFFFC00).withValues(alpha: 0.9);
    final iconTheme = isMe ? Colors.black87 : const Color(0xFFFFFC00);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => ThreadCommentsPage(
              threadId: thoughtData['id'].toString(),
              threadContent: content,
            ),
          ),
        );
      },
      child: Container(
        width: 260,
        margin: const EdgeInsets.only(top: 4, bottom: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: isMe
              ? Colors.black.withValues(alpha: 0.05)
              : Colors.black.withValues(alpha: 0.4),
          border: Border.all(
              color: isMe
                  ? Colors.black.withValues(alpha: 0.1)
                  : Colors.white.withValues(alpha: 0.1),
              width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 14,
                    backgroundImage: (avatar != null && avatar.startsWith('http'))
                        ? NetworkImage(avatar)
                        : null,
                    onBackgroundImageError:
                        (avatar != null && avatar.startsWith('http'))
                            ? (_, __) {}
                            : null,
                    backgroundColor: Colors.grey[800],
                    child: (avatar == null || !avatar.startsWith('http'))
                        ? const Icon(Icons.person, size: 14)
                        : null,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      name,
                      style: TextStyle(
                        color: mainTextTheme,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(Icons.forum_outlined, color: iconTheme, size: 16),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    content.length > 150
                        ? '${content.substring(0, 150)}...'
                        : content,
                    style: TextStyle(
                      color: subTextTheme,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Read more...',
                    style: TextStyle(
                      color: linkTheme,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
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

  Widget _buildGalleryMessage(Map<String, dynamic> galleryData, bool isMe) {
    final galleryItem = {
      'gallery_id': galleryData['id'] ?? galleryData['gallery_id'],
      'gallery_title': galleryData['title'] ?? galleryData['gallery_title'],
      'gallery_description':
          galleryData['description'] ?? galleryData['gallery_description'],
      'gallery_image_url':
          galleryData['image_url'] ?? galleryData['gallery_image_url'],
      'gallery_price': galleryData['price'] ?? galleryData['gallery_price'],
      'price': galleryData['price'] ?? galleryData['gallery_price'],
      'user_id': galleryData['user_id'],
      'name': galleryData['name'] ??
          (galleryData['user']?['profile'] is List &&
                  (galleryData['user']['profile'] as List).isNotEmpty
              ? galleryData['user']['profile'][0]['name']
              : 'Poket Mate'),
      'profile_image_url': galleryData['profile_image_url'] ??
          (galleryData['user']?['profile'] is List &&
                  (galleryData['user']['profile'] as List).isNotEmpty
              ? galleryData['user']['profile'][0]['profile_image_url']
              : null),
    };

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => GalleryDetailsPage(
              item: galleryItem,
              allItems: [galleryItem],
              initialIndex: 0,
            ),
          ),
        );
      },
      child: Container(
        width: 260,
        margin: const EdgeInsets.only(top: 4, bottom: 4),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: FlutterFlowTheme.of(context).secondaryBackground,
          border: Border.all(
              color: FlutterFlowTheme.of(context).alternate, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                if (galleryData['user_id'] != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => VerfiedSwitchPage(
                        userId: galleryData['user_id'],
                      ),
                    ),
                  );
                }
              },
              child: Padding(
                padding: const EdgeInsets.all(10),
                child: Row(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: accentColor, width: 1),
                      ),
                      child: CircleAvatar(
                        radius: 14,
                        backgroundColor: Colors.grey[800],
                        backgroundImage: () {
                          if (galleryData['profile_image_url'] != null &&
                              galleryData['profile_image_url']
                                  .toString()
                                  .startsWith('http')) {
                            return NetworkImage(
                                galleryData['profile_image_url'].toString());
                          }
                          final profileList = galleryData['user']?['profile'];
                          if (profileList is List && profileList.isNotEmpty) {
                            final url = profileList[0]['profile_image_url'];
                            if (url is String && url.startsWith('http')) {
                              return NetworkImage(url);
                            }
                          }
                          return null;
                        }(),
                        child: const Icon(Icons.person,
                            size: 14, color: Colors.white70),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            () {
                              if (galleryData['name'] != null &&
                                  galleryData['name'].toString().isNotEmpty) {
                                return galleryData['name'].toString();
                              }
                              final profileList =
                                  galleryData['user']?['profile'];
                              if (profileList is List &&
                                  profileList.isNotEmpty) {
                                final name = profileList[0]['name'];
                                if (name is String) {
                                  return name;
                                }
                              }
                              return 'Poket Mate';
                            }(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 13,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                          Text(
                            galleryData['price'] != null
                                ? 'Marketplace Product'
                                : 'Shared a gallery',
                            style: const TextStyle(
                              color: Colors.white54,
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios,
                        size: 12, color: Colors.white30),
                  ],
                ),
              ),
            ),
            Stack(
              children: [
                if (galleryData['image_url'] != null)
                  CachedNetworkImage(
                    imageUrl: galleryData['image_url'],
                    width: double.infinity,
                    height: 180,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                      color: Colors.grey[850],
                      height: 180,
                      child: const Center(
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: accentColor,
                        ),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
                      color: Colors.grey[850],
                      height: 180,
                      child: const Icon(Icons.image_not_supported,
                          color: Colors.white24, size: 40),
                    ),
                  ),
                if (galleryData['price'] != null)
                  Positioned(
                    bottom: 8,
                    right: 8,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.7),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: accentColor, width: 0.5),
                      ),
                      child: Text(
                        '\$${galleryData['price']}',
                        style: const TextStyle(
                          color: accentColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (galleryData['category'] != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 6, vertical: 2),
                      margin: const EdgeInsets.only(bottom: 4),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        galleryData['category'].toString().toUpperCase(),
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 9,
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                  Text(
                    galleryData['title'] ?? 'Untitled',
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      height: 1.2,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (galleryData['description'] != null &&
                      galleryData['description'].toString().isNotEmpty) ...[
                    const SizedBox(height: 4),
                    Text(
                      galleryData['description'],
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.6),
                        fontSize: 12,
                        height: 1.3,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildImageMessage(ChatMessage message) {
    final url = message.fileUrl;
    final localPath = message.metadata?['local_path'];

    return GestureDetector(
      onTap: () {
        if (url != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ImageViewer(
                imageUrl: url,
                title: widget.groupName,
              ),
            ),
          );
        }
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxHeight: 300),
            child: Stack(
              children: [
                if (localPath != null && File(localPath).existsSync())
                  Image.file(File(localPath),
                      fit: BoxFit.cover, width: double.infinity, height: 200)
                else if (url != null)
                  CachedNetworkImage(
                    imageUrl: url,
                    fit: BoxFit.cover,
                    placeholder: (context, url) => Container(
                        height: 200,
                        width: 200,
                        color: Colors.black12,
                        child:
                            const Center(child: CircularProgressIndicator())),
                    errorWidget: (context, url, error) =>
                        const Icon(Icons.error),
                  )
                else
                  Container(
                      height: 200,
                      width: 200,
                      color: Colors.black12,
                      child: const Icon(Icons.image, color: Colors.white24)),
                if (message.isOptimistic)
                  const Positioned.fill(
                    child: Center(
                      child: CircularProgressIndicator(color: Colors.yellow),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSnapMessage(ChatMessage message, bool isMe) {
    final url = message.fileUrl;
    final metadata = message.metadata ?? {};
    final isBurned = metadata['is_burned'] == true;

    final Color snapAccentColor =
        isMe ? const Color(0xFFF43F5E) : const Color(0xFFFFFC00);

    return InkWell(
      onTap: isBurned
          ? null
          : () {
              HapticFeedback.lightImpact();
              final effectiveUrl =
                  (url != null && url.isNotEmpty) ? url : 'vibe_text';
              SnapViewDialog.show(
                context: context,
                mediaUrl: effectiveUrl,
                senderName: message.senderName ?? 'Mate',
                caption: message.messageText,
                isMe: isMe,
                onBurned: () async {
                  await PocketSnapService.burnSnapMessage(
                    messageId: message.id,
                    mediaUrl: effectiveUrl,
                    currentMetadata: metadata,
                    currentUserId: _currentUserId,
                    chatId: widget.groupId.startsWith('p:')
                        ? widget.groupId.substring(2)
                        : widget.groupId,
                  );
                },
              );
            },
      borderRadius: BorderRadius.circular(14),
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
        decoration: BoxDecoration(
          color: isBurned
              ? Colors.white.withValues(alpha: 0.04)
              : snapAccentColor.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isBurned
                ? Colors.white12
                : snapAccentColor.withValues(alpha: 0.5),
            width: 1.2,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                borderRadius: BorderRadius.circular(8),
                color: isBurned
                    ? Colors.white.withValues(alpha: 0.06)
                    : snapAccentColor.withValues(alpha: 0.2),
                border: Border.all(
                  color: isBurned ? Colors.white30 : snapAccentColor,
                  width: isBurned ? 1.5 : 2.0,
                ),
              ),
              child: Icon(
                isBurned
                    ? Icons
                        .crop_square_rounded // Classic Snapchat hollow square for Opened
                    : (isMe
                        ? Icons.arrow_outward_rounded
                        : Icons.local_fire_department_rounded),
                size: 16,
                color: isBurned
                    ? Colors.white54
                    : (isMe ? Colors.white : Colors.black),
              ),
            ),
            const SizedBox(width: 10),
            Flexible(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Flexible(
                        child: Text(
                          isBurned
                              ? 'Opened'
                              : (isMe ? 'Delivered Snap' : 'Snap 🔥'),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.outfit(
                            color: isBurned ? Colors.white54 : Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 5, vertical: 1.5),
                        decoration: BoxDecoration(
                          color: isBurned
                              ? Colors.transparent
                              : Colors.redAccent.withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(6),
                          border: isBurned
                              ? null
                              : Border.all(
                                  color:
                                      Colors.redAccent.withValues(alpha: 0.5)),
                        ),
                        child: Text(
                          isBurned ? 'OPENED' : 'VIEW ONCE',
                          style: GoogleFonts.inter(
                            color: isBurned ? Colors.white38 : Colors.redAccent,
                            fontSize: 8,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  Text(
                    isBurned
                        ? 'Opened • Storage purged'
                        : (isMe
                            ? 'Tap to view • Self-destructs'
                            : 'Tap to view (Burns on seen)'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.inter(
                      color: isBurned ? Colors.white38 : Colors.white70,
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

  Widget _buildPocketTalkRequestMessage(ChatMessage message, bool isMe) {
    final metadata = message.metadata ?? {};
    final isAcceptedFromMeta = metadata['status'] == 'accepted';
    final otherUserId = widget.groupId.startsWith('p:')
        ? widget.groupId.substring(2)
        : message.senderId;

    bool rulesExpanded = false;

    return StatefulBuilder(
      builder: (context, setBubbleState) {
        return FutureBuilder<PocketTalkPact?>(
          future: PocketTrophyService.getPact(_currentUserId, otherUserId),
          builder: (context, snapshot) {
            final pact = snapshot.data;
            final accepted = isAcceptedFromMeta ||
                (pact != null && pact.isAccepted && !pact.isForfeited);
            final streakDays = pact?.streakDays ?? 1;
            final talkLang =
                metadata['language']?.toString().trim().isNotEmpty == true
                    ? metadata['language'].toString().trim()
                    : 'English';

            return Container(
              width: 275,
              margin: const EdgeInsets.symmetric(vertical: 6),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: accepted
                    ? const Color(0xFF062016)
                    : const Color(0xFF131722),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: accepted
                      ? const Color(0xFF10B981)
                      : const Color(0xFF00E5FF).withValues(alpha: 0.35),
                  width: accepted ? 1.8 : 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: accepted
                        ? const Color(0xFF10B981).withValues(alpha: 0.18)
                        : Colors.black.withValues(alpha: 0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Minimal Clean Header
                  Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: accepted
                                ? [
                                    const Color(0xFF059669),
                                    const Color(0xFF10B981)
                                  ]
                                : [
                                    const Color(0xFF00B4D8),
                                    const Color(0xFF00E5FF)
                                  ],
                          ),
                        ),
                        child: const Center(
                          child: Text('⚡', style: TextStyle(fontSize: 18)),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Pocket Talk',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              accepted
                                  ? 'Active • $talkLang'
                                  : 'Language: $talkLang',
                              style: GoogleFonts.inter(
                                color: accepted
                                    ? const Color(0xFF34D399)
                                    : const Color(0xFF38BDF8),
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 7, vertical: 3),
                        decoration: BoxDecoration(
                          color: accepted
                              ? const Color(0xFF10B981).withValues(alpha: 0.2)
                              : const Color(0xFF38BDF8).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(
                            color: accepted
                                ? const Color(0xFF10B981)
                                : const Color(0xFF38BDF8),
                            width: 0.8,
                          ),
                        ),
                        child: Text(
                          accepted ? 'Day $streakDays/4 🤝' : 'Pending',
                          style: GoogleFonts.outfit(
                            color: accepted
                                ? const Color(0xFF10B981)
                                : const Color(0xFF38BDF8),
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),

                  // Minimal Rule Info & Tap-to-Expand
                  InkWell(
                    borderRadius: BorderRadius.circular(10),
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setBubbleState(() {
                        rulesExpanded = !rulesExpanded;
                      });
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 7),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: Colors.white.withValues(alpha: 0.08),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Text('📜', style: TextStyle(fontSize: 12)),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  rulesExpanded
                                      ? 'Pocket Talk Rules (Tap to collapse)'
                                      : 'Tap to view 2 Pocket Talk Rules',
                                  style: GoogleFonts.inter(
                                    color: const Color(0xFFFFD700),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              Icon(
                                rulesExpanded
                                    ? Icons.keyboard_arrow_up_rounded
                                    : Icons.keyboard_arrow_down_rounded,
                                color: const Color(0xFFFFD700),
                                size: 16,
                              ),
                            ],
                          ),
                          if (rulesExpanded) ...[
                            const SizedBox(height: 8),
                            const Divider(color: Colors.white12, height: 1),
                            const SizedBox(height: 8),
                            // Rule 1
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('1️⃣ ',
                                    style: TextStyle(fontSize: 11)),
                                Expanded(
                                  child: Text(
                                    'Speak in English for 15 mins daily during all 4 days. Practicing in English activates your natural fluency.',
                                    style: GoogleFonts.inter(
                                      color:
                                          Colors.white.withValues(alpha: 0.9),
                                      fontSize: 11,
                                      height: 1.35,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 6),
                            // Rule 2
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text('2️⃣ ',
                                    style: TextStyle(fontSize: 11)),
                                Expanded(
                                  child: Text(
                                    'Complete the 4-day spoken streak to earn +1 Gold Trophy on your profile and master fluency!',
                                    style: GoogleFonts.inter(
                                      color: const Color(0xFFFDE047),
                                      fontSize: 11,
                                      height: 1.35,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 10),

                  // Action Row: Accept Button (User B) or Status
                  if (!accepted) ...[
                    if (!isMe)
                      GestureDetector(
                        onTap: () async {
                          HapticFeedback.heavyImpact();
                          await PocketTrophyService.acceptPact(
                            myId: _currentUserId,
                            otherUserId: otherUserId,
                          );
                          await _sendMessage(
                            text:
                                '🤝 Accepted Pocket Talk! 4-day spoken pact is ON! 🏆',
                            messageType: 'text',
                          );
                          safeSetState(() {});
                        },
                        child: Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 9),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF059669), Color(0xFF10B981)],
                            ),
                            borderRadius: BorderRadius.circular(10),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFF10B981)
                                    .withValues(alpha: 0.35),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Center(
                            child: Text(
                              'Accept 4-Day Pact 🤝',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                      )
                    else
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 4),
                        child: Center(
                          child: Text(
                            'Waiting for mate to accept ⏳',
                            style: GoogleFonts.inter(
                              color: Colors.white54,
                              fontSize: 11,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                      ),
                  ] else ...[
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color:
                              const Color(0xFF10B981).withValues(alpha: 0.35),
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          const Text('🛡️', style: TextStyle(fontSize: 13)),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              'Pact Active: Day $streakDays of 4 (Speak daily in English!)',
                              style: GoogleFonts.inter(
                                color: const Color(0xFF34D399),
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildMateRequestMessage(ChatMessage message, bool isMe) {
    final metadata = message.metadata ?? {};
    final otherUserId =
        widget.groupId.startsWith('m:') || widget.groupId.startsWith('p:')
            ? widget.groupId.substring(2)
            : (isMe
                ? (metadata['receiver_id']?.toString() ?? '')
                : message.senderId);
    final reqId =
        metadata['request_id']?.toString() ?? metadata['id']?.toString() ?? '';
    final isAcceptedFromMeta = metadata['status'] == 'accepted';

    return StatefulBuilder(
      builder: (context, setBubbleState) {
        return FutureBuilder<bool>(
          future: PocketMateService.isMate(_currentUserId, otherUserId),
          builder: (context, snapshot) {
            final isMate = snapshot.data == true || isAcceptedFromMeta;

            return Container(
              width: 275,
              margin: const EdgeInsets.symmetric(vertical: 6),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color:
                    isMate ? const Color(0xFF062016) : const Color(0xFF131722),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: isMate
                      ? const Color(0xFF10B981)
                      : const Color(0xFFFFFC00).withValues(alpha: 0.5),
                  width: isMate ? 1.8 : 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: isMate
                        ? const Color(0xFF10B981).withValues(alpha: 0.18)
                        : Colors.black.withValues(alpha: 0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: LinearGradient(
                            colors: isMate
                                ? [
                                    const Color(0xFF059669),
                                    const Color(0xFF10B981)
                                  ]
                                : [
                                    const Color(0xFFFFB300),
                                    const Color(0xFFFFFC00)
                                  ],
                          ),
                        ),
                        child: const Center(
                          child: Text('🤝', style: TextStyle(fontSize: 18)),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Pocket Mate Request',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              isMate
                                  ? 'Connected Mates ✨'
                                  : 'Mutual Connection',
                              style: GoogleFonts.inter(
                                color: isMate
                                    ? const Color(0xFF34D399)
                                    : const Color(0xFFFFFC00),
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    isMate
                        ? '✨ You and ${isMe ? 'opponent' : message.senderName} are now official Mates! Chat is active in All Chats.'
                        : (isMe
                            ? 'You sent a Mates Request 🤝 • You can chat anytime!'
                            : '${message.senderName} sent you a Mates Request 🤝'),
                    style: GoogleFonts.inter(
                      color: isMate ? const Color(0xFFD1FAE5) : Colors.white70,
                      fontSize: 12.5,
                      height: 1.35,
                    ),
                  ),
                  if (!isMate && !isMe) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () async {
                              HapticFeedback.mediumImpact();
                              await PocketMateService.acceptMateRequest(
                                notificationId: reqId,
                                myId: _currentUserId,
                                senderId: otherUserId,
                              );
                              await PocketTrophyService.ensurePact(
                                myId: _currentUserId,
                                otherUserId: otherUserId,
                              );
                              ref
                                  .read(conversationsProvider.notifier)
                                  .refreshNow();
                              setBubbleState(() {});
                              _showSnackBar(
                                  '✨ Connected as Mates! Moved to All Chats.');
                            },
                            child: Container(
                              height: 36,
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFFC00),
                                borderRadius: BorderRadius.circular(10),
                                boxShadow: [
                                  BoxShadow(
                                    color: const Color(0xFFFFFC00)
                                        .withValues(alpha: 0.3),
                                    blurRadius: 6,
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Text(
                                  'Accept Mate 🤝',
                                  style: GoogleFonts.outfit(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 12.5,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        GestureDetector(
                          onTap: () async {
                            HapticFeedback.lightImpact();
                            await PocketMateService.declineMateRequest(
                              notificationId: reqId,
                              myId: _currentUserId,
                              senderId: otherUserId,
                            );
                            ref
                                .read(conversationsProvider.notifier)
                                .refreshNow();
                            setBubbleState(() {});
                          },
                          child: Container(
                            height: 36,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: Colors.white10,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Center(
                              child: Text(
                                'Decline',
                                style: GoogleFonts.inter(
                                  color: Colors.white60,
                                  fontWeight: FontWeight.w600,
                                  fontSize: 12,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ],
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildCitadelFightMessage(ChatMessage message, bool isMe) {
    final metadata = message.metadata ?? {};
    final fightId = metadata['fight_id']?.toString() ?? message.id;
    final qCount = (metadata['question_count'] as num?)?.toInt() ?? 10;
    final seconds = (metadata['challenger_seconds'] as num?)?.toInt() ?? 0;
    final timeSec = (metadata['challenger_time_seconds'] as num?)?.toDouble() ??
        seconds.toDouble();
    final score = (metadata['challenger_score'] as num?)?.toInt() ?? 0;
    final correct = (metadata['challenger_correct'] as num?)?.toInt() ?? 0;
    final chalAvatar = metadata['challenger_avatar']?.toString() ?? '⚔️';
    final timeStr = timeSec > 0 ? timeSec.toStringAsFixed(1) : '$seconds';
    final correctStr = correct > 0 ? '$correct/$qCount correct' : '$score pts';

    return Container(
      width: 280,
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF131722),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFEF4444).withValues(alpha: 0.6),
          width: 1.4,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFEF4444).withValues(alpha: 0.15),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF1E293B),
                ),
                child: Center(
                  child: Text(chalAvatar, style: const TextStyle(fontSize: 18)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isMe ? 'Fight Initiated 🥊' : 'Fight Challenge 🥊',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      'Citadel Speed Duel • $qCount Qs',
                      style: GoogleFonts.inter(
                        color: const Color(0xFFFCA5A5),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            isMe
                ? (seconds == 0 && score == 0
                    ? 'You initiated a Citadel Fight! Waiting for opponent to duel! ⏳'
                    : 'You finished the duel in ${timeStr}s • $correctStr. Waiting for opponent to fight back! ⏳')
                : (seconds == 0 && score == 0
                    ? '${(message.senderName != null && message.senderName!.isNotEmpty) ? message.senderName : "Opponent"} started a Fight challenge with you! Can you win the duel? ⚔️'
                    : '${(message.senderName != null && message.senderName!.isNotEmpty) ? message.senderName : "Opponent"} initiated a Fight and finished in ${timeStr}s • $correctStr. Can you beat their time & score? ⚔️'),
            style: GoogleFonts.inter(
              color: Colors.white70,
              fontSize: 12.5,
              height: 1.35,
            ),
          ),
          if (!isMe) ...[
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () {
                HapticFeedback.heavyImpact();
                final duel = CitadelFightChallenge(
                  id: fightId,
                  challengerId: message.senderId,
                  challengerName: message.senderName ?? 'Challenger',
                  challengerAvatar: chalAvatar,
                  opponentId: _currentUserId,
                  opponentName: 'You',
                  opponentAvatar: '🥊',
                  gameFormat: 'citadel_speed_duel',
                  gameTitle: 'Citadel Speed Duel',
                  scheduledTime: 'Instant',
                  questionCount: qCount,
                  challengerScore: score,
                  challengerSeconds: seconds,
                  challengerCorrect: correct,
                  challengerTimeSeconds: timeSec,
                  duelSeed:
                      (metadata['duel_seed'] as num?)?.toInt() ?? 20240607,
                  createdAt: DateTime.now(),
                );
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => PocketCitadelFightArenaDialog(
                      challenge: duel,
                      opponentDay: 1,
                      isOpponentRun: true,
                    ),
                  ),
                );
              },
              child: Container(
                height: 38,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFDC2626), Color(0xFFB91C1C)],
                  ),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFDC2626).withValues(alpha: 0.35),
                      blurRadius: 6,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    'FIGHT BACK NOW ⚔️',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildCitadelAttackMessage(ChatMessage message, bool isMe) {
    final metadata = message.metadata ?? {};
    final otherUserId =
        widget.groupId.startsWith('m:') || widget.groupId.startsWith('p:')
            ? widget.groupId.substring(2)
            : message.senderId;
    final damage = metadata['damage'] ?? '100%';
    final weapon = metadata['weapon'] ?? '⚡ Laser Strike';
    final lootedCoins = metadata['coins_looted'] ?? 15;

    return Container(
      width: 280,
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF131722),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFDC2626).withValues(alpha: 0.6),
          width: 1.4,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFDC2626).withValues(alpha: 0.15),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF1E293B),
                ),
                child: const Center(
                  child: Text('🏰', style: TextStyle(fontSize: 18)),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isMe
                          ? 'Attack Successful ⚔️'
                          : 'House Intrusion Alert 💥',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.w800,
                        fontSize: 14,
                      ),
                    ),
                    Text(
                      isMe ? 'House Breached' : 'House Attack Report',
                      style: GoogleFonts.inter(
                        color: const Color(0xFFFCA5A5),
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            isMe
                ? 'You successfully attacked ${metadata['defender_name'] ?? 'your rival'}\'s house!'
                : '${(message.senderName != null && message.senderName!.isNotEmpty) ? message.senderName : (metadata['attacker_name'] ?? 'User')} successfully attacked your house!',
            style: GoogleFonts.inter(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 13,
              height: 1.35,
            ),
          ),
          if (!isMe) ...[
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () {
                HapticFeedback.heavyImpact();
                PocketCitadelAttackPage.openForUser(
                  context,
                  userId: otherUserId,
                  targetName: message.senderName ?? 'Defender',
                  attackerDay: 1,
                );
              },
              child: Container(
                height: 38,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFDC2626), Color(0xFF991B1B)],
                  ),
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFDC2626).withValues(alpha: 0.35),
                      blurRadius: 6,
                    ),
                  ],
                ),
                child: Center(
                  child: Text(
                    'REVENGE ATTACK ⚔️',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.w900,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _sendPocketTalkInvite() async {
    if (!AuthHelper.checkLoggedIn(context)) return;
    if (!widget.groupId.startsWith('p:')) return;
    final otherUserId = widget.groupId.substring(2);

    final existingPact =
        await PocketTrophyService.getPact(_currentUserId, otherUserId);
    if (existingPact != null) {
      if (existingPact.isAccepted && !existingPact.isForfeited) {
        _showSnackBar(
            'Active 4-Day Pocket Talk already in progress! Day ${existingPact.streakDays}/4 🔥');
        return;
      } else if (!existingPact.isAccepted && !existingPact.isForfeited) {
        _showSnackBar(
            'Pocket Talk invite already sent! Waiting for acceptance ⏳');
        return;
      }
    }

    HapticFeedback.mediumImpact();
    final chosenLang = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF111827),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: Text(
          '⚡ Poket Talk Language',
          style: GoogleFonts.outfit(
              color: Colors.white, fontWeight: FontWeight.w800, fontSize: 17),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'Select the language you both want to chat & practice in:',
              style: TextStyle(color: Colors.white70, fontSize: 12.5),
            ),
            const SizedBox(height: 12),
            for (final (emoji, lang) in [
              ('🇬🇧', 'English'),
              ('🇩🇪', 'German'),
              ('🇮🇳', 'Malayalam'),
              ('🇸🇦', 'Arabic'),
              ('🇮🇳', 'Hindi'),
            ])
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () => Navigator.pop(ctx, lang),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1F2937),
                      foregroundColor: Colors.white,
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 11),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(
                          color: const Color(0xFF00E5FF).withValues(alpha: 0.4),
                        ),
                      ),
                    ),
                    child: Text(
                      '$emoji  $lang',
                      style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w700, fontSize: 14),
                    ),
                  ),
                ),
              ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
        ],
      ),
    );
    if (chosenLang == null || !mounted) return;

    final pact = await PocketTrophyService.requestPact(
      myId: _currentUserId,
      otherUserId: otherUserId,
      autoAccept: false,
    );

    await _sendMessage(
      text: '⚡ Poket Talk Request ($chosenLang)',
      messageType: 'pocket_talk_request',
      metadata: {
        'is_pocket_talk': true,
        'language': chosenLang,
        'pact_id': pact?.pactId,
        'sender_id': _currentUserId,
        'status': 'pending',
        'streak_days': 1,
      },
    );
    if (mounted) {
      FocusScope.of(context).unfocus();
    }
  }

  Widget _buildDocumentMessage(ChatMessage message, bool isMe) {
    final url = message.fileUrl;
    final localPath = message.metadata?['local_path'];
    final mainColor = isMe ? Colors.black87 : const Color(0xFFFFFC00);
    final subColor = isMe ? Colors.black54 : Colors.grey;
    final borderColor = isMe
        ? Colors.black.withValues(alpha: 0.1)
        : const Color(0xFFFFFC00).withValues(alpha: 0.2);
    final iconBgColor = isMe
        ? Colors.white.withValues(alpha: 0.4)
        : const Color(0xFFFFFC00).withValues(alpha: 0.2);

    return GestureDetector(
      onTap: () {
        if (url != null) {
          try {
            final uri = Uri.parse(url);
            launchUrl(uri, mode: LaunchMode.externalApplication);
          } catch (e) {
            _showErrorSnackBar('Could not open document: $e');
          }
        } else if (localPath != null) {
          _showSnackBar('Document is still sending...');
        }
      },
      child: Container(
        width: 220,
        padding: const EdgeInsets.all(12),
        margin: const EdgeInsets.only(bottom: 4),
        decoration: BoxDecoration(
          color: isMe
              ? Colors.black.withValues(alpha: 0.05)
              : Colors.yellow.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: borderColor),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: iconBgColor,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.insert_drive_file, color: mainColor, size: 24),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Document',
                      style: TextStyle(
                          color: mainColor,
                          fontWeight: FontWeight.bold,
                          fontSize: 14)),
                  Text(message.isOptimistic ? 'Sending...' : 'Tap to view file',
                      style: TextStyle(color: subColor, fontSize: 11)),
                ],
              ),
            ),
            if (message.isOptimistic)
              const SizedBox(
                  width: 20,
                  height: 20,
                  child: CircularProgressIndicator(
                      strokeWidth: 2, color: Colors.yellow))
            else
              Icon(Icons.open_in_new, color: mainColor, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildTutorialMessage(Map<String, dynamic> metadata, bool isMe) {
    final rawItem = metadata['tutorial_item'];
    if (rawItem is! Map) return const SizedBox.shrink();
    final item =
        TutorialVideoItem.fromJson(Map<String, dynamic>.from(rawItem));

    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact();
        if (item.isScreenshotTutorial) {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => Scaffold(
                backgroundColor: Colors.black,
                appBar: AppBar(
                  backgroundColor: Colors.black,
                  foregroundColor: Colors.white,
                  title: Text(
                    item.title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.outfit(
                        fontSize: 15, fontWeight: FontWeight.w700),
                  ),
                ),
                body: Column(
                  children: [
                    Expanded(
                      child: PageView.builder(
                        itemCount: item.imageUrls.length,
                        itemBuilder: (_, idx) => InteractiveViewer(
                          child: Center(
                            child: CachedNetworkImage(
                              imageUrl: item.imageUrls[idx],
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                    ),
                    if (item.guideText.isNotEmpty)
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(16),
                        color: const Color(0xFF0B1120),
                        child: Text(
                          item.guideText,
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontSize: 13,
                            height: 1.45,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        } else {
          TutorialYoutubePlayerPage.open(context, item: item);
        }
      },
      child: Container(
        width: 250,
        margin: const EdgeInsets.only(bottom: 4),
        decoration: BoxDecoration(
          color: const Color(0xFF0E1621),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFF10B981).withValues(alpha: 0.5),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(11)),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  AspectRatio(
                    aspectRatio: 16 / 9,
                    child: item.thumbnailUrl.isNotEmpty
                        ? CachedNetworkImage(
                            imageUrl: item.thumbnailUrl,
                            fit: BoxFit.cover,
                            errorWidget: (_, __, ___) => Container(
                              color: const Color(0xFF141C2B),
                              child: const Icon(Icons.ondemand_video_rounded,
                                  color: Colors.white38, size: 36),
                            ),
                          )
                        : Container(
                            color: const Color(0xFF141C2B),
                            child: const Icon(Icons.ondemand_video_rounded,
                                color: Colors.white38, size: 36),
                          ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.65),
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: const Color(0xFF10B981), width: 1.5),
                    ),
                    child: const Icon(Icons.play_arrow_rounded,
                        color: Colors.white, size: 26),
                  ),
                  Positioned(
                    top: 6,
                    left: 6,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 7, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.school_rounded,
                              color: Colors.white, size: 11),
                          const SizedBox(width: 4),
                          Text(
                            'TUTORIAL',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 9.5,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 8, 10, 9),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        item.categoryLabel,
                        style: GoogleFonts.inter(
                          color: const Color(0xFF34D399),
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        'Tap to watch ▶',
                        style: GoogleFonts.inter(
                          color: const Color(0xFFFFFC00),
                          fontSize: 10.5,
                          fontWeight: FontWeight.w700,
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
    );
  }

  Widget _buildVideoMessage(ChatMessage message) {
    final url = message.fileUrl;
    final localPath = message.metadata?['local_path'];

    return GestureDetector(
      onTap: () {
        if (url != null) {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => VideoPlayerPage(
                videoUrl: url,
                title: widget.groupName,
              ),
            ),
          );
        }
      },
      child: Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Stack(
            alignment: Alignment.center,
            children: [
              ConstrainedBox(
                constraints:
                    const BoxConstraints(maxHeight: 300, minHeight: 150),
                child: localPath != null && File(localPath).existsSync()
                    ? FutureBuilder<String?>(
                        future: VideoCompress.getFileThumbnail(localPath)
                            .then((f) => f.path),
                        builder: (context, snapshot) {
                          return snapshot.hasData
                              ? Image.file(File(snapshot.data!),
                                  fit: BoxFit.cover)
                              : Container(color: Colors.black26);
                        })
                    : (url != null
                        ? FutureBuilder<String?>(
                            future: VideoCompress.getFileThumbnail(url)
                                .then((f) => f.path),
                            builder: (context, snapshot) {
                              if (snapshot.hasData && snapshot.data != null) {
                                return Image.file(File(snapshot.data!),
                                    fit: BoxFit.cover);
                              }
                              return Container(
                                  height: 200,
                                  width: 200,
                                  color: Colors.black12,
                                  child: const Icon(Icons.videocam,
                                      color: Colors.white24, size: 40));
                            },
                          )
                        : Container(color: Colors.black26)),
              ),
              if (message.isOptimistic)
                const CircularProgressIndicator(color: Colors.yellow)
              else
                const CircleAvatar(
                  backgroundColor: Colors.black45,
                  radius: 24,
                  child: Icon(Icons.play_arrow, color: Colors.white, size: 30),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildGangShareMessage(Map<String, dynamic> metadata, bool isMe) {
    final String shareKind = metadata['share_kind'] ?? '';
    final String title = metadata['title'] ?? 'Item';
    final isDiagram = shareKind == 'gang_diagram';

    return GestureDetector(
      onTap: () {
        if (isDiagram) {
          final diagId = metadata['diagram_id']?.toString() ?? '';
          final template = metadata['template']?.toString() ?? 'flowchart';
          PocketDiagramStudioEditorPage.open(
            context,
            diagramId: diagId,
            diagramTitle: title,
            templateKey: template,
            groupName: widget.groupName,
            groupId: widget.groupId,
            userId: _currentUserId,
          );
        } else {
          // Switch tab to Team Management
          safeSetState(() {
            _activeChatTabIndex = 1;
          });
        }
      },
      child: Container(
        width: 250,
        margin: const EdgeInsets.symmetric(vertical: 4),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: const Color(0xFF1E293B),
          border: Border.all(
            color:
                isDiagram ? const Color(0xFF38BDF8) : const Color(0xFFFFD700),
            width: 1.2,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: (isDiagram
                        ? const Color(0xFF38BDF8)
                        : const Color(0xFFFFD700))
                    .withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(isDiagram ? '📐' : '📋',
                  style: const TextStyle(fontSize: 22)),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    isDiagram ? 'GANG DIAGRAM' : 'GANG TASK',
                    style: GoogleFonts.outfit(
                      color: isDiagram
                          ? const Color(0xFF38BDF8)
                          : const Color(0xFFFFD700),
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.5,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        isDiagram ? 'Tap to view & edit' : 'Tap to open tasks',
                        style: const TextStyle(
                            color: Colors.white54, fontSize: 10),
                      ),
                      const SizedBox(width: 4),
                      const Icon(Icons.arrow_forward_rounded,
                          size: 10, color: Colors.white54),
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

  Widget _buildToolMessage(Map<String, dynamic> metadata, bool isMe) {
    final String title = metadata['title'] ?? 'Tool';
    final String? description = metadata['description'];

    final titleColor = isMe ? Colors.black87 : Colors.white;
    final subColor =
        isMe ? Colors.black54 : Colors.white.withValues(alpha: 0.6);
    final bgColor = isMe
        ? Colors.black.withValues(alpha: 0.05)
        : Colors.white.withValues(alpha: 0.05);
    final borderColor = isMe
        ? Colors.black.withValues(alpha: 0.1)
        : Colors.yellow.withValues(alpha: 0.3);
    final iconColor = isMe ? Colors.black : Colors.yellow;

    return GestureDetector(
      onTap: () {
        final String toolName = title;
        _navigateToTool(toolName);
      },
      child: Container(
        width: 240,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: bgColor,
          border: Border.all(color: borderColor, width: 1),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isMe ? Colors.black87 : Colors.yellow,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _getToolIcon(title),
                color: isMe ? Colors.white : Colors.black,
                size: 24,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: titleColor,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  if (description != null)
                    Text(
                      description,
                      style: TextStyle(
                        color: subColor,
                        fontSize: 12,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 12, color: iconColor),
          ],
        ),
      ),
    );
  }

  IconData _getToolIcon(String title) {
    switch (title) {
      case 'Poster Designer':
        return Icons.palette;
      case 'Poki Games':
        return Icons.games;
      case 'Drawing Academy':
        return Icons.draw;
      case 'Travel Radar':
        return Icons.location_on;
      default:
        return Icons.apps;
    }
  }

  Widget _buildCourseMessage(Map<String, dynamic> metadata, bool isMe) {
    final String title = metadata['course_title'] ?? 'Course';
    final String? description = metadata['course_description'];
    final String? thumbnail = metadata['course_thumbnail'];

    final titleColor = isMe ? Colors.black87 : Colors.white;
    final subColor =
        isMe ? Colors.black54 : Colors.white.withValues(alpha: 0.6);
    final bgColor = isMe
        ? Colors.black.withValues(alpha: 0.05)
        : Colors.black.withValues(alpha: 0.4);
    final borderColor = isMe
        ? Colors.black.withValues(alpha: 0.1)
        : Colors.indigo.withValues(alpha: 0.3);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => CourseDetailPage(
              courseData: Map<String, dynamic>.from(metadata),
            ),
          ),
        );
      },
      child: Container(
        width: 250,
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          color: bgColor,
          border: Border.all(color: borderColor, width: 1),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (thumbnail != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  imageUrl: thumbnail,
                  height: 120,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              )
            else
              Container(
                height: 120,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.indigo.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.school, color: Colors.indigo, size: 48),
              ),
            const SizedBox(height: 12),
            Text(
              title,
              style: TextStyle(
                color: titleColor,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            if (description != null) ...[
              const SizedBox(height: 4),
              Text(
                description,
                style: TextStyle(
                  color: subColor,
                  fontSize: 12,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8),
              width: double.infinity,
              decoration: BoxDecoration(
                color: isMe ? Colors.black87 : Colors.indigo,
                borderRadius: BorderRadius.circular(12),
              ),
              alignment: Alignment.center,
              child: const Text(
                'View Course',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToTool(String title) {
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
      Navigator.push(context, MaterialPageRoute(builder: (_) => page!));
    }
  }

  void _showSnackBar(String message, {bool isError = false}) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message, style: const TextStyle(color: Colors.white)),
        backgroundColor: isError ? Colors.redAccent : const Color(0xFF1F2C34),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  void _showErrorSnackBar(String message) =>
      _showSnackBar(message, isError: true);

  void _triggerReplyToMessage(ChatMessage message) {
    HapticFeedback.selectionClick();
    final senderDisplayName = message.senderName ??
        (message.senderProfile?['name'] ??
            (message.metadata?['robot_name'] ??
                (message.metadata?['sender_name'] ?? 'Mate')));
    safeSetState(() {
      _replyMessage = {
        'id': message.id,
        'message_text': message.messageText ??
            (message.messageType == 'voice' ? '🎤 Voice note' : '📷 Media'),
        'sender_id': message.senderId,
        'sender_name': senderDisplayName,
        'metadata': message.metadata,
        'message_type': message.messageType,
        'file_url': message.fileUrl,
      };
    });
    _focusNode.requestFocus();
    if (_messageController.text.trim().isEmpty) {
      _messageController.text = '@$senderDisplayName ';
      _messageController.selection = TextSelection.fromPosition(
        TextPosition(offset: _messageController.text.length),
      );
    }
  }

  void _showMessageContextMenu(ChatMessage message, bool isMe) {
    if (message.isOptimistic || message.isPending) return;

    final canDelete = isMe || _isCurrentUserAdmin;
    final canEdit = isMe && message.messageType == 'text';

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1F2C34),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 8),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 10),
          // Flame & Gamified Quick Reactions Bar
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF131A21),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                  color: const Color(0xFFFFFC00).withValues(alpha: 0.2)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: ['🔥', '⚡', '🏆', '💯', '❤️', '👏', '🎯'].map((emoji) {
                return InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: () {
                    Navigator.pop(context);
                    HapticFeedback.lightImpact();
                    _sendMessage(
                      text: emoji,
                      messageType: 'text',
                      metadata: {
                        'reply_to': {
                          'id': message.id,
                          'message_text': message.messageText,
                          'sender_id': message.senderId,
                          'sender_name': message.senderName,
                        },
                        'reaction_emoji': emoji,
                      },
                    );
                  },
                  child: Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 5, vertical: 2),
                    child: Text(
                      emoji,
                      style: const TextStyle(fontSize: 21),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 6),
          if (!widget.groupId.startsWith('p:'))
            Builder(
              builder: (ctx) {
                final isAlreadyPinned =
                    _gangPinnedMessages.any((p) => p.messageId == message.id);
                return ListTile(
                  leading: Icon(
                    isAlreadyPinned ? Icons.push_pin_outlined : Icons.push_pin,
                    color: const Color(0xFFFFD700),
                  ),
                  title: Text(
                    isAlreadyPinned ? 'Unpin Message' : 'Pin Message',
                    style: const TextStyle(
                        color: Colors.white, fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    isAlreadyPinned
                        ? 'Remove from top of group chat'
                        : 'Keep easily visible to group members',
                    style: const TextStyle(color: Colors.white38, fontSize: 11),
                  ),
                  onTap: () async {
                    Navigator.pop(ctx);
                    HapticFeedback.mediumImpact();
                    if (isAlreadyPinned) {
                      await PocketPinnedGroupMessagesService.instance
                          .unpinMessage(
                        groupId: _currentGroupId,
                        userId: _currentUserId,
                        messageId: message.id,
                      );
                      final updated = await PocketPinnedGroupMessagesService
                          .instance
                          .getPinnedMessages(_currentGroupId);
                      if (mounted)
                        safeSetState(() => _gangPinnedMessages = updated);
                      _showSnackBar('📌 Message unpinned');
                    } else {
                      final currentSenderName = message.senderName ??
                          (message.senderProfile?['name'] ?? 'Member');
                      await PocketPinnedGroupMessagesService.instance
                          .pinMessage(
                        groupId: _currentGroupId,
                        userId: _currentUserId,
                        userName: () {
                          final me = _groupMembers.firstWhere(
                            (m) => m['user_id'] == _currentUserId,
                            orElse: () => {},
                          );
                          return (me['profile']?['name'] ??
                                  me['name'] ??
                                  'Admin')
                              .toString();
                        }(),
                        messageId: message.id,
                        messageText: message.messageText ??
                            (message.messageType == 'voice'
                                ? '🎤 Voice message'
                                : '📷 Media'),
                        senderId: message.senderId,
                        senderName: currentSenderName,
                        messageType: message.messageType,
                        fileUrl: message.fileUrl,
                      );
                      final updated = await PocketPinnedGroupMessagesService
                          .instance
                          .getPinnedMessages(_currentGroupId);
                      if (mounted)
                        safeSetState(() => _gangPinnedMessages = updated);
                      _showSnackBar('📌 Message pinned to group!');
                    }
                  },
                );
              },
            ),
          ListTile(
            leading: const Icon(Icons.reply, color: Color(0xFF38BDF8)),
            title: const Text('Reply',
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.w600)),
            onTap: () {
              Navigator.pop(context);
              _triggerReplyToMessage(message);
            },
          ),
          if ((_isCurrentUserAdmin || !_isEnglishHubGroup) &&
              message.messageType != 'snap' &&
              message.messageType != 'system')
            ListTile(
              leading:
                  const Icon(Icons.forward_rounded, color: Color(0xFFFFFC00)),
              title: const Text('Forward to Hub / Group',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w600)),
              subtitle: const Text(
                'Share this message, video or tutorial with another Hub',
                style: TextStyle(color: Colors.white38, fontSize: 11),
              ),
              onTap: () {
                Navigator.pop(context);
                _showForwardTargetSheet(message);
              },
            ),
          if (message.messageText != null)
            ListTile(
              leading: const Icon(Icons.copy, color: Colors.green),
              title: const Text('Copy Text',
                  style: TextStyle(color: Colors.white)),
              onTap: () async {
                Navigator.pop(context);
                await Clipboard.setData(
                    ClipboardData(text: message.messageText!));
                _showSnackBar('Copied to clipboard');
              },
            ),
          if (canEdit)
            ListTile(
              leading: const Icon(Icons.edit, color: Colors.orange),
              title: const Text('Edit Message',
                  style: TextStyle(color: Colors.white)),
              onTap: () {
                Navigator.pop(context);
                _handleEditAction(message);
              },
            ),
          ListTile(
            leading:
                const Icon(Icons.flag_outlined, color: Colors.orangeAccent),
            title: const Text('Report', style: TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.pop(context);
              ReportHelper.showReportDialog(
                context: context,
                contentType: 'message',
                contentId: message.id,
                contentTitle: message.messageText ?? 'Media Message',
              );
            },
          ),
          ListTile(
            leading:
                const Icon(Icons.security_rounded, color: Colors.amberAccent),
            title: const Text('Report Non-English',
                style: TextStyle(color: Colors.white)),
            onTap: () {
              Navigator.pop(context);
              _showReportNonEnglishDialog();
            },
          ),
          if (!isMe &&
              message.senderId.isNotEmpty &&
              message.senderId != _currentUserId)
            ListTile(
              leading: const Icon(Icons.block, color: Colors.redAccent),
              title: const Text('Block User',
                  style: TextStyle(color: Colors.redAccent)),
              onTap: () {
                Navigator.pop(context);
                final senderDisplayName = message.senderName ??
                    (message.senderProfile?['name'] ??
                        (message.metadata?['robot_name'] ??
                            (message.metadata?['sender_name'] ?? 'User')));
                _showBlockUserDialog(message.senderId, senderDisplayName);
              },
            ),
          if (canDelete)
            ListTile(
              leading:
                  const Icon(Icons.delete_outline, color: Colors.redAccent),
              title: const Text('Delete Message',
                  style: TextStyle(color: Colors.redAccent)),
              onTap: () {
                Navigator.pop(context);
                _confirmDelete(message.id);
              },
            ),
          if (widget.isAdminView)
            ListTile(
              leading: const Icon(Icons.gavel, color: Colors.redAccent),
              title: const Text('Admin: Block User',
                  style: TextStyle(
                      color: Colors.redAccent, fontWeight: FontWeight.bold)),
              onTap: () {
                Navigator.pop(context);
                _showAdminHubBlockDialog(
                    message.senderId, message.senderName ?? 'User');
              },
            ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  Widget _buildEditPreview() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      color: const Color(0xFF1F2C34),
      child: Row(
        children: [
          const Icon(Icons.edit, color: Colors.yellow, size: 18),
          const SizedBox(width: 12),
          const Expanded(
            child: Text(
              'Editing message',
              style: TextStyle(
                  color: Colors.yellow,
                  fontWeight: FontWeight.bold,
                  fontSize: 13),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, size: 18, color: Colors.white54),
            onPressed: _cancelEditing,
          ),
        ],
      ),
    );
  }

  Widget _buildVoiceMessage(ChatMessage message) {
    return VoiceMessagePlayer(
      fileUrl: message.fileUrl!,
      duration: message.voiceDuration ?? 0,
      isFromCurrentUser: message.senderId == _currentUserId,
    );
  }

  Widget _buildRobotVoiceMessage(ChatMessage message, bool isMe) {
    final shouldAutoPlay = !isMe && message.metadata?['auto_play'] == true;
    return RobotVoiceMessagePlayer(
      messageText: message.messageText ?? '',
      durationSeconds: message.voiceDuration ?? 5,
      isFromCurrentUser: isMe,
      metadata: message.metadata,
      autoPlay: shouldAutoPlay,
    );
  }

  Widget _buildAIHelperPill() {
    return Container(
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 14, bottom: 4),
      child: Material(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: _isCorrectingText ? null : _polishEnglishDraft,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4.5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white24, width: 0.8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (_isCorrectingText)
                  const SizedBox(
                    width: 11,
                    height: 11,
                    child: CircularProgressIndicator(
                      strokeWidth: 1.4,
                      valueColor:
                          AlwaysStoppedAnimation<Color>(Color(0xFFFFD600)),
                    ),
                  )
                else
                  const Icon(Icons.auto_fix_high_rounded,
                      color: Color(0xFFFFD600), size: 13),
                const SizedBox(width: 4.5),
                Text(
                  _isCorrectingText ? 'Polishing...' : 'Polish English',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildInputArea({PocketSpendCoupleTheme? coupleTheme}) {
    if (widget.isAdminView) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        color: const Color(0xFF1F2C34),
        child: const Text(
          'Admin View (Read-Only)',
          textAlign: TextAlign.center,
          style: TextStyle(
              color: Colors.white54, fontSize: 16, fontStyle: FontStyle.italic),
        ),
      );
    }

    if (_isAdminBlockedFromHub) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        color: const Color(0xFF2C1414),
        child: const Text(
          'You have been blocked from sending messages in this group.',
          textAlign: TextAlign.center,
          style: TextStyle(
              color: Colors.redAccent,
              fontSize: 16,
              fontWeight: FontWeight.bold),
        ),
      );
    }

    // 📢 Announcement Group: Only Master Admin (musabthonippadam@gmail.com) can type/send messages, images & tools.
    // All other users see a clean read-only announcement footer (NO lock icon).
    final String lowerGroupName = widget.groupName.trim().toLowerCase();
    final bool isPublicBroadcastGroup =
        lowerGroupName == 'announcement group' ||
            lowerGroupName == 'public group' ||
            lowerGroupName == 'announcement';
    if (isPublicBroadcastGroup && !AdminAuthService.isCurrentMasterAdmin()) {
      return SafeArea(
        top: false,
        bottom: true,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: const BoxDecoration(
            color: Color(0xFF0A0F14),
            border: Border(top: BorderSide(color: Colors.white12)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('📢', style: TextStyle(fontSize: 16)),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  'Announcement • Only Admin can send messages',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    color: Colors.white70,
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    if (!widget.groupId.startsWith('p:') &&
        _isAdminOnlyChat &&
        !_isCurrentUserAdmin) {
      return SafeArea(
        top: false,
        bottom: true,
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          color: const Color(0xFF0E1621),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.lock_rounded,
                  color: Color(0xFFFFFC00), size: 17),
              const SizedBox(width: 8),
              Text(
                'Admin Zone — Only Admins can send messages',
                style: GoogleFonts.outfit(
                  color: const Color(0xFFFFFC00),
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      );
    }

    // Instagram-style messaging: Users can send messages freely even if Mates Request is pending

    final inputOuterBg =
        coupleTheme != null ? coupleTheme.cardColor : const Color(0xFF070B0D);
    final inputPillBg = coupleTheme != null
        ? coupleTheme.surfaceAltColor
        : const Color(0xFF121B22);
    final inputTextColor =
        coupleTheme != null ? coupleTheme.textColor : Colors.white;
    final inputHintColor = coupleTheme != null
        ? coupleTheme.subTextColor.withValues(alpha: 0.7)
        : Colors.white38;
    final inputIconColor =
        coupleTheme != null ? coupleTheme.subTextColor : Colors.white70;
    final inputBorderColor = coupleTheme != null
        ? coupleTheme.borderColor
        : Colors.white.withValues(alpha: 0.08);

    return SafeArea(
      top: false,
      bottom: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          color: inputOuterBg,
          border: Border(
              top: BorderSide(
                  color: coupleTheme != null
                      ? coupleTheme.borderColor
                      : Colors.white.withValues(alpha: 0.05),
                  width: 1)),
        ),
        child: Row(
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: inputPillBg,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: inputBorderColor, width: 0.5),
                ),
                child: Row(
                  children: [
                    IconButton(
                      iconSize: 20,
                      constraints:
                          const BoxConstraints(minWidth: 36, minHeight: 36),
                      icon: Icon(
                          _showEmojiPicker
                              ? Icons.keyboard
                              : Icons.emoji_emotions_outlined,
                          color: inputIconColor),
                      onPressed: () {
                        safeSetState(
                            () => _showEmojiPicker = !_showEmojiPicker);
                        if (_showEmojiPicker) FocusScope.of(context).unfocus();
                      },
                    ),
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        focusNode: _focusNode,
                        style: TextStyle(color: inputTextColor, fontSize: 14.5),
                        textInputAction: TextInputAction.send,
                        onSubmitted: (_) {
                          if (_isEditing) {
                            _submitEdit();
                          } else {
                            _handleSendAction();
                          }
                          FocusScope.of(context).unfocus();
                        },
                        decoration: InputDecoration(
                          hintText: (_isEnglishHubGroup ||
                                  widget.groupId.startsWith('p:'))
                              ? 'Type in English only... 🇬🇧'
                              : 'Type a message...',
                          hintStyle:
                              TextStyle(color: inputHintColor, fontSize: 14),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 8),
                        ),
                        minLines: 1,
                        maxLines: 5,
                      ),
                    ),
                    ValueListenableBuilder<TextEditingValue>(
                      valueListenable: _messageController,
                      builder: (context, value, child) {
                        if (!_isRecording && value.text.isEmpty) {
                          return Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              if (!_isEnglishHubGroup || _isCurrentUserAdmin)
                                IconButton(
                                  iconSize: 20,
                                  constraints: const BoxConstraints(
                                      minWidth: 32, minHeight: 36),
                                  padding: EdgeInsets.zero,
                                  tooltip: 'Attach file',
                                  icon: Icon(Icons.attach_file,
                                      color: inputIconColor),
                                  onPressed: () => _showAttachmentBottomSheet(),
                                ),
                              if (widget.groupId.startsWith('p:') &&
                                  !PocketRobotService.isRobotId(
                                      widget.groupId.substring(2)) &&
                                  !PocketPresidentService.isPresidentId(
                                      widget.groupId.substring(2)))
                                IconButton(
                                  iconSize: 22,
                                  constraints: const BoxConstraints(
                                      minWidth: 34, minHeight: 36),
                                  padding: EdgeInsets.zero,
                                  tooltip: 'Pocket Talk ⚡',
                                  icon: const Icon(Icons.bolt_rounded,
                                      color: Color(0xFF00E5FF)),
                                  onPressed: _sendPocketTalkInvite,
                                ),
                              const SizedBox(width: 4),
                            ],
                          );
                        } else if (!_isRecording) {
                          return Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                iconSize: 20,
                                constraints: const BoxConstraints(
                                    minWidth: 32, minHeight: 36),
                                padding: EdgeInsets.zero,
                                tooltip: 'Polish My English ✨',
                                icon: _isCorrectingText
                                    ? const SizedBox(
                                        width: 14,
                                        height: 14,
                                        child: CircularProgressIndicator(
                                          strokeWidth: 1.5,
                                          color: Color(0xFFFFFC00),
                                        ),
                                      )
                                    : const Icon(Icons.auto_awesome,
                                        color: Color(0xFFFFFC00), size: 19),
                                onPressed: _isCorrectingText
                                    ? null
                                    : _polishEnglishDraft,
                              ),
                              if (!_isEnglishHubGroup || _isCurrentUserAdmin)
                                IconButton(
                                  iconSize: 20,
                                  constraints: const BoxConstraints(
                                      minWidth: 32, minHeight: 36),
                                  padding: EdgeInsets.zero,
                                  icon: const Icon(Icons.attach_file,
                                      color: Colors.white70),
                                  onPressed: () => _showAttachmentBottomSheet(),
                                ),
                              const SizedBox(width: 4),
                            ],
                          );
                        }
                        return const SizedBox.shrink();
                      },
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 6),
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: _messageController,
              builder: (context, value, child) {
                final showSend = value.text.isNotEmpty ||
                    _stagedGalleryId != null ||
                    _stagedThoughtId != null ||
                    _stagedTool != null ||
                    _stagedVideoPath != null ||
                    _stagedDocumentPath != null ||
                    _stagedAudioPath != null;

                if (showSend) {
                  return GestureDetector(
                    onTap: () {
                      if (_isEditing) {
                        _submitEdit();
                      } else {
                        _handleSendAction();
                      }
                      FocusScope.of(context).unfocus();
                    },
                    child: const CircleAvatar(
                      backgroundColor: Color(0xFFFFD600),
                      radius: 20,
                      child: Icon(Icons.send, color: Colors.black, size: 18),
                    ),
                  );
                } else if (widget.groupId.startsWith('p:') &&
                    PocketRobotService.isRobotId(
                        widget.groupId.substring(2))) {
                  // Pocket Robots 1-on-1: Direct Voice-To-English Speech-To-Text Transcriber
                  return GestureDetector(
                    onTap: _toggleEnglishSpeechDictation,
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: _isSttListening
                              ? [
                                  const Color(0xFFEF4444),
                                  const Color(0xFFFF8906)
                                ]
                              : [
                                  const Color(0xFF10B981),
                                  const Color(0xFFFFD700)
                                ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: (_isSttListening
                                    ? Colors.redAccent
                                    : const Color(0xFF10B981))
                                .withValues(alpha: 0.5),
                            blurRadius: _isSttListening ? 12 : 6,
                            spreadRadius: _isSttListening ? 2 : 0,
                          ),
                        ],
                      ),
                      child: Icon(
                        _isSttListening
                            ? Icons.mic_rounded
                            : Icons.mic_none_rounded,
                        color: Colors.black,
                        size: 20,
                      ),
                    ),
                  );
                } else {
                  return VoiceMessageRecorder(
                    onSendMessage: (path, duration) =>
                        _handleVoiceMessage(path, duration),
                    onRecordingStateChanged: (recording) {
                      safeSetState(() => _isRecording = recording);
                    },
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmojiPicker() {
    return SizedBox(
      height: 250,
      child: EmojiPicker(
        onEmojiSelected: (category, emoji) {
          _messageController.text += emoji.emoji;
        },
        config: const Config(
          height: 256,
          checkPlatformCompatibility: true,
          emojiViewConfig: EmojiViewConfig(
            columns: 7,
            emojiSizeMax: 32,
            backgroundColor: Color(0xFF1F2C34),
            recentsLimit: 28,
          ),
          categoryViewConfig: CategoryViewConfig(
            initCategory: Category.RECENT,
            backgroundColor: Color(0xFF1F2C34),
            indicatorColor: Colors.yellow,
            iconColor: Colors.grey,
            iconColorSelected: Colors.yellow,
            backspaceColor: Colors.yellow,
            dividerColor: Color(0xFF1F2C34),
          ),
          bottomActionBarConfig: BottomActionBarConfig(
            enabled: false,
            backgroundColor: Color(0xFF1F2C34),
            buttonColor: Color(0xFF1F2C34),
            buttonIconColor: Colors.grey,
          ),
          searchViewConfig: SearchViewConfig(
            backgroundColor: Color(0xFF1F2C34),
            buttonIconColor: Colors.grey,
          ),
        ),
      ),
    );
  }

  void _showAttachmentBottomSheet() {
    if (!AuthHelper.checkLoggedIn(context)) return;
    FocusScope.of(context).unfocus();
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return Container(
          margin: const EdgeInsets.all(10),
          padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF121B22),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: Colors.yellow.withValues(alpha: 0.15)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.6),
                blurRadius: 15,
                spreadRadius: 2,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 6),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                  if (!_isEnglishHubGroup)
                    _buildAttachOption(Icons.local_fire_department_rounded,
                        const Color(0xFFFF8A00), 'Snap 🔥', () {
                      Navigator.pop(ctx);
                      _pickAndSendSnap();
                    }),
                  if (!_isEnglishHubGroup || _isCurrentUserAdmin)
                    _buildAttachOption(Icons.camera_alt_rounded,
                        const Color(0xFFE1306C), 'Camera', () {
                      Navigator.pop(ctx);
                      _pickAndUploadImage(ImageSource.camera);
                    }),
                  if (!_isEnglishHubGroup || _isCurrentUserAdmin)
                    _buildAttachOption(Icons.photo_library_rounded,
                        Colors.purpleAccent, 'Gallery', () {
                      Navigator.pop(ctx);
                      _pickAndUploadImage(ImageSource.gallery);
                    }),
                  if (!_isEnglishHubGroup || _isCurrentUserAdmin)
                    _buildAttachOption(Icons.videocam_rounded,
                        const Color(0xFF10B981), 'Video', () {
                      Navigator.pop(ctx);
                      _pickAndUploadVideo();
                    }),
                  if (_isCurrentUserAdmin)
                    _buildAttachOption(Icons.ondemand_video_rounded,
                        const Color(0xFFFFFC00), 'Tutorial', () {
                      Navigator.pop(ctx);
                      _showTutorialForwardPicker();
                    }),
                  if (_isCurrentUserAdmin ||
                      AdminAuthService.isCurrentMasterAdmin())
                    _buildAttachOption(Icons.star_rate_rounded,
                        const Color(0xFFF59E0B), 'Review Card ⭐', () {
                      Navigator.pop(ctx);
                      _sendMessage(
                        text:
                            '⭐ Enjoying PoketMates? Tap below to leave a quick rating on the Store! Your review helps thousands of learners. 💛',
                        metadata: const {'is_admin_review_card': true},
                      );
                    }),
                  if (!_isEnglishHubGroup)
                    _buildAttachOption(Icons.construction_rounded,
                        Colors.deepOrangeAccent, 'Tool', () {
                      Navigator.pop(ctx);
                      _showToolPicker();
                    }),
                  if (!_isEnglishHubGroup &&
                      widget.groupId.startsWith('p:') &&
                      !PocketRobotService.isRobotId(
                          widget.groupId.substring(2)) &&
                      !PocketPresidentService.isPresidentId(
                          widget.groupId.substring(2)))
                    _buildAttachOption(Icons.bolt_rounded,
                        const Color(0xFF00E5FF), 'Pocket Talk ⚡', () {
                      Navigator.pop(ctx);
                      _sendPocketTalkInvite();
                    }),
                ],
              ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildStagedPreview() {
    String label = '';
    IconData icon = Icons.insert_drive_file;
    if (_stagedGalleryId != null) {
      label = _stagedGalleryTitle ?? 'Gallery Item';
      icon = Icons.grid_view_rounded;
    } else if (_stagedThoughtId != null) {
      label = _stagedThoughtText ?? 'Thought';
      icon = Icons.lightbulb_outline;
    } else if (_stagedTool != null) {
      label = _stagedTool!['title'] ?? 'Tool';
      icon = _getToolIcon(label);
    } else if (_stagedVideoPath != null) {
      label = 'Video Ready';
      icon = Icons.videocam;
    } else if (_stagedAudioPath != null) {
      label = 'Audio Ready';
      icon = Icons.audiotrack;
    } else if (_stagedDocumentPath != null) {
      label = 'Document Ready';
      icon = Icons.insert_drive_file;
    }

    return Container(
      padding: const EdgeInsets.all(12),
      margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF242F35),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.yellow.withValues(alpha: 0.3)),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Colors.yellow.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.yellow, size: 20),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Sharing $label',
                    style: const TextStyle(
                        color: Colors.yellow,
                        fontSize: 12,
                        fontWeight: FontWeight.bold)),
                if (_stagedThoughtText != null)
                  Text(_stagedThoughtText!,
                      style: const TextStyle(color: Colors.grey, fontSize: 11),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis),
              ],
            ),
          ),
          IconButton(
            icon: const Icon(Icons.close, size: 18, color: Colors.grey),
            onPressed: () {
              safeSetState(() {
                _stagedGalleryId = null;
                _stagedThoughtId = null;
                _stagedTool = null;
                _stagedVideoPath = null;
                _stagedAudioPath = null;
                _stagedDocumentPath = null;
              });
            },
          ),
        ],
      ),
    );
  }

  Future<void> _handleSendAction() async {
    if (!AuthHelper.checkLoggedIn(context)) return;
    _focusNode.unfocus();
    FocusScope.of(context).unfocus();
    final text = _messageController.text;
    final mentions = _extractMentions(text);
    final metadata = mentions.isNotEmpty ? {'mentions': mentions} : null;

    if (_stagedGalleryId != null) {
      final galleryMetadata = {
        'title': _stagedGalleryTitle,
        'image_url': _stagedGalleryImage,
        if (mentions.isNotEmpty) 'mentions': mentions,
      };
      await _sendMessage(
          text: text,
          messageType: 'gallery',
          galleryId: _stagedGalleryId,
          metadata: galleryMetadata);
    } else if (_stagedThoughtId != null) {
      await _sendMessage(
          text: text,
          messageType: 'thought',
          thoughtId: _stagedThoughtId,
          metadata: metadata);
    } else if (_stagedTool != null) {
      final toolMetadata = Map<String, dynamic>.from(_stagedTool!);
      if (mentions.isNotEmpty) toolMetadata['mentions'] = mentions;
      await _sendMessage(
          text: text, messageType: 'tool', metadata: toolMetadata);
    } else if (_stagedVideoPath != null) {
      await _uploadStagedVideo(
          text); // This also needs to handle metadata if we want
    } else if (_stagedDocumentPath != null) {
      await _uploadStagedFile(text, _stagedDocumentPath!, 'document');
    } else if (_stagedAudioPath != null) {
      await _uploadStagedFile(text, _stagedAudioPath!, 'voice');
    } else {
      await _sendMessage(text: text, metadata: metadata);
    }
  }

  List<String> _extractMentions(String text) {
    if (widget.groupId.startsWith('p:')) return [];
    final mentions = <String>[];
    for (final member in _groupMembers) {
      final name = member['profile']?['name'];
      if (name != null && text.contains('@$name')) {
        mentions.add(member['user_id']);
      }
    }
    return mentions;
  }

  Future<void> _submitEdit() async {
    if (_editingMessageId == null) return;
    final newText = _messageController.text.trim();
    if (newText.isEmpty) {
      _cancelEditing();
      return;
    }

    try {
      final msgId = _editingMessageId!;
      _cancelEditing();
      await ref
          .read(chatMessagesProvider(widget.groupId).notifier)
          .editMessage(msgId, newText);
      _showSnackBar('Message updated');
    } catch (e) {
      _showErrorSnackBar('Failed to update: $e');
    }
  }

  Future<void> _uploadStagedFile(
      String? caption, String path, String type) async {
    // 1. Immediate optimistic send
    final messageId = await _sendMessage(
      text: caption ?? (type == 'document' ? 'Document 📁' : 'Audio 🎵'),
      messageType: type,
      metadata: {'local_path': path}, // Store local path for preview
    );

    // 2. Perform upload in background
    _performBackgroundUpload(messageId, path, type, caption);

    safeSetState(() {
      _stagedDocumentPath = null;
      _stagedAudioPath = null;
    });
  }

  Future<File?> _compressVideo(String path) async {
    try {
      final info = await VideoCompress.compressVideo(
        path,
        quality: VideoQuality.MediumQuality,
        deleteOrigin: false,
        includeAudio: true,
      );
      return info?.file;
    } catch (e) {
      debugPrint('Video compression error: $e');
      return null;
    }
  }

  Future<Uint8List?> _compressImage(String path) async {
    try {
      // Decode image
      final bytes = await File(path).readAsBytes();
      final decodedImage = img.decodeImage(bytes);
      if (decodedImage == null) return null;

      var finalImage = decodedImage;
      // Resize if too large
      if (decodedImage.width > 1200 || decodedImage.height > 1200) {
        finalImage = img.copyResize(decodedImage, width: 1200);
      }

      // Encode with compression
      return Uint8List.fromList(img.encodeJpg(finalImage, quality: 75));
    } catch (e) {
      debugPrint('Image compression error: $e');
      return null;
    }
  }

  Future<void> _performBackgroundUpload(
      String? messageId, String path, String type, String? caption) async {
    if (messageId == null) return;
    try {
      File file = File(path);
      final String bucket =
          type == 'voice' ? 'voice-messages' : 'ephemeral_media';
      final extension = path.split('.').last;
      final fileName =
          '${type}_${DateTime.now().millisecondsSinceEpoch}.$extension';
      final storagePath = '${widget.groupId}/$fileName';

      if (type == 'image') {
        final compressedBytes = await _compressImage(path);
        if (compressedBytes != null) {
          await _supabase.storage
              .from(bucket)
              .uploadBinary(storagePath, compressedBytes);
        } else {
          await _supabase.storage.from(bucket).upload(storagePath, file);
        }
      } else {
        await _supabase.storage.from(bucket).upload(storagePath, file);
      }

      final url = _supabase.storage.from(bucket).getPublicUrl(storagePath);

      // Update the EXISTING record instead of sending a new one
      await ref
          .read(chatMessagesProvider(widget.groupId).notifier)
          .updateMessageFileUrl(
            messageId,
            url,
          );
    } catch (e) {
      debugPrint('Background upload error: $e');
      _showErrorSnackBar('Failed to deliver $type: $e');
    }
  }

  Future<void> _pickAndUploadVideo() async {
    try {
      final XFile? video = await _imagePicker.pickVideo(
        source: ImageSource.gallery,
        maxDuration: const Duration(minutes: 5),
      );
      if (video == null) return;
      safeSetState(() {
        _stagedVideoPath = video.path;
      });
      _showSnackBar('Video ready! Add a note or tap Send 📹');
    } catch (e) {
      debugPrint('Error picking video: $e');
      _showErrorSnackBar('Failed to pick video: $e');
    }
  }

  Future<void> _showTutorialForwardPicker() async {
    final tutorials =
        await PocketTutorialService.fetchTutorials(adminAll: true);
    if (!mounted) return;
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0B1120),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Column(
        mainAxisSize: MainAxisSize.min,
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
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: Row(
              children: [
                const Icon(Icons.ondemand_video_rounded,
                    color: Color(0xFFFFFC00), size: 20),
                const SizedBox(width: 8),
                Text(
                  'Forward Tutorial to Hub',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          const Divider(color: Colors.white12, height: 1),
          Flexible(
            child: tutorials.isEmpty
                ? Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      'No tutorials available yet.',
                      style: GoogleFonts.inter(color: Colors.white54),
                    ),
                  )
                : ListView.separated(
                    shrinkWrap: true,
                    padding: const EdgeInsets.all(14),
                    itemCount: tutorials.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (_, idx) {
                      final item = tutorials[idx];
                      return ListTile(
                        tileColor: const Color(0xFF141C2B),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: const BorderSide(color: Colors.white12),
                        ),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: item.thumbnailUrl.isNotEmpty
                              ? CachedNetworkImage(
                                  imageUrl: item.thumbnailUrl,
                                  width: 64,
                                  height: 44,
                                  fit: BoxFit.cover,
                                )
                              : const SizedBox(
                                  width: 64,
                                  height: 44,
                                  child: Icon(Icons.play_circle_fill,
                                      color: Color(0xFF10B981)),
                                ),
                        ),
                        title: Text(
                          item.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        subtitle: Text(
                          item.categoryLabel,
                          style: GoogleFonts.inter(
                            color: const Color(0xFF34D399),
                            fontSize: 11,
                          ),
                        ),
                        trailing: const Icon(Icons.send_rounded,
                            color: Color(0xFFFFFC00), size: 19),
                        onTap: () async {
                          Navigator.pop(ctx);
                          await _sendMessage(
                            text: '🎓 Tutorial: ${item.title}',
                            messageType: 'tutorial',
                            metadata: {
                              'tutorial_item': item.toJson(),
                              'forwarded': true,
                            },
                          );
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Future<void> _showForwardTargetSheet(ChatMessage message) async {
    final hubs = await EnglishHubLevelGroupService.getAllTrackHubsDirectory(
      currentUserId: _currentUserId,
    );
    if (!mounted) return;
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0B1120),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Column(
        mainAxisSize: MainAxisSize.min,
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
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: Row(
              children: [
                const Icon(Icons.forward_rounded,
                    color: Color(0xFFFFFC00), size: 20),
                const SizedBox(width: 8),
                Text(
                  'Forward to Community Hub',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
          const Divider(color: Colors.white12, height: 1),
          Flexible(
            child: hubs.isEmpty
                ? Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      'No target Hubs found.',
                      style: GoogleFonts.inter(color: Colors.white54),
                    ),
                  )
                : ListView.separated(
                    shrinkWrap: true,
                    padding: const EdgeInsets.all(14),
                    itemCount: hubs.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (_, idx) {
                      final h = hubs[idx];
                      final targetId = h['groupId']?.toString() ?? '';
                      final targetName = h['groupName']?.toString() ?? '';
                      final emoji = h['emoji']?.toString() ?? '🌐';
                      final count = (h['memberCount'] as int?) ?? 0;
                      return ListTile(
                        tileColor: const Color(0xFF141C2B),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                          side: const BorderSide(color: Colors.white12),
                        ),
                        leading:
                            Text(emoji, style: const TextStyle(fontSize: 22)),
                        title: Text(
                          targetName,
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        subtitle: Text(
                          '👥 $count members',
                          style: GoogleFonts.inter(
                              color: Colors.white54, fontSize: 11),
                        ),
                        trailing: const Icon(Icons.send_rounded,
                            color: Color(0xFFFFFC00), size: 19),
                        onTap: () async {
                          Navigator.pop(ctx);
                          if (targetId.isEmpty) return;
                          final fwdMeta = Map<String, dynamic>.from(
                              message.metadata ?? {});
                          fwdMeta['forwarded'] = true;
                          fwdMeta['forwarded_from'] = _currentGroupName;
                          fwdMeta['hub_channel'] = 'human';
                          String? fwdGalleryId;
                          if (message.messageType == 'gallery') {
                            final meta = message.metadata;
                            fwdGalleryId =
                                (meta?['gallery_id'] ?? meta?['id'])?.toString();
                          }
                          String? fwdThoughtId;
                          if (message.messageType == 'thought') {
                            fwdThoughtId =
                                message.metadata?['thought_id']?.toString();
                          }
                          await ref
                              .read(chatMessagesProvider(targetId).notifier)
                              .sendMessage(
                                text: message.messageText ?? '',
                                messageType: message.messageType,
                                fileUrl: message.fileUrl,
                                voiceDuration: message.voiceDuration,
                                galleryId: fwdGalleryId,
                                thoughtId: fwdThoughtId,
                                metadata: fwdMeta,
                              );
                          if (mounted) {
                            _showSnackBar('Forwarded to $targetName ✅');
                          }
                        },
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Future<void> _uploadStagedVideo(String? caption) async {
    if (_stagedVideoPath == null) return;
    final path = _stagedVideoPath!;

    // 1. Immediate optimistic send
    final messageId = await _sendMessage(
      text: caption ?? 'Video 📹',
      messageType: 'video',
      metadata: {'local_path': path},
    );

    // 2. Clear staged path to allow new picking
    safeSetState(() => _stagedVideoPath = null);

    // 3. Perform processing and upload in background
    _performBackgroundVideoUpload(messageId, path, caption);
  }

  Future<void> _performBackgroundVideoUpload(
      String? messageId, String path, String? caption) async {
    if (messageId == null) return;
    try {
      File fileToUpload = File(path);

      // Video Compression
      final compressed = await _compressVideo(path);
      if (compressed != null) {
        fileToUpload = compressed;
        debugPrint('Video compressed: ${fileToUpload.lengthSync()} bytes');
      }

      final fileName = 'video_${DateTime.now().millisecondsSinceEpoch}.mp4';
      final storagePath = '${widget.groupId}/$fileName';

      await _supabase.storage
          .from('ephemeral_media')
          .upload(storagePath, fileToUpload);
      final url =
          _supabase.storage.from('ephemeral_media').getPublicUrl(storagePath);

      // Update the EXISTING record instead of sending a new one
      await ref
          .read(chatMessagesProvider(widget.groupId).notifier)
          .updateMessageFileUrl(
            messageId,
            url,
          );

      if (compressed != null) {
        VideoCompress.deleteAllCache();
      }
    } catch (e) {
      debugPrint('Background video upload error: $e');
      _showErrorSnackBar('Failed to deliver video: $e');
    }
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
      backgroundColor: const Color(0xFF121B22),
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
                leading: Icon(_getToolIcon(t['title']!), color: Colors.yellow),
                title: Text(t['title']!,
                    style: const TextStyle(color: Colors.white)),
                subtitle: Text(t['description']!,
                    style: const TextStyle(color: Colors.grey)),
                onTap: () {
                  safeSetState(() {
                    _stagedTool = t;
                  });
                  Navigator.pop(context);
                },
              )),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  Future<void> _pickAndUploadImage(ImageSource source) async {
    try {
      XFile? image;
      final isDesktop = !kIsWeb &&
          (Platform.isWindows || Platform.isLinux || Platform.isMacOS);
      if (source == ImageSource.camera && isDesktop) {
        image = await _imagePicker.pickImage(
          source: ImageSource.gallery,
          maxWidth: 1600,
          maxHeight: 1600,
          imageQuality: 85,
        );
      } else {
        try {
          image = await _imagePicker.pickImage(
            source: source,
            maxWidth: 1600,
            maxHeight: 1600,
            imageQuality: 85,
          );
        } catch (camErr) {
          if (source == ImageSource.camera) {
            image = await _imagePicker.pickImage(
              source: ImageSource.gallery,
              maxWidth: 1600,
              maxHeight: 1600,
              imageQuality: 85,
            );
          } else {
            rethrow;
          }
        }
      }
      if (image == null) return;

      final path = image.path;
      const type = 'image';

      // 1. Immediate optimistic send
      final messageId = await _sendMessage(
        text: '',
        messageType: type,
        metadata: {'local_path': path},
      );

      // 2. Perform upload in background
      _performBackgroundUpload(messageId, path, type, '');

    } catch (e) {
      debugPrint('Error picking/uploading image: $e');
      _showErrorSnackBar('Error: $e');
    }
  }

  Future<void> _pickAndSendSnap() async {
    try {
      XFile? image;
      final isDesktop = !kIsWeb &&
          (Platform.isWindows || Platform.isLinux || Platform.isMacOS);
      if (isDesktop) {
        // Desktop does not implement CameraDelegate, pick from files/gallery cleanly
        image = await _imagePicker.pickImage(
          source: ImageSource.gallery,
          maxWidth: 1080,
          maxHeight: 1920,
          imageQuality: 80,
        );
      } else {
        try {
          image = await _imagePicker.pickImage(
            source: ImageSource.camera,
            maxWidth: 1080,
            maxHeight: 1920,
            imageQuality: 80,
          );
        } catch (camErr) {
          debugPrint(
              'Camera delegate unavailable, falling back to gallery: $camErr');
          image = await _imagePicker.pickImage(
            source: ImageSource.gallery,
            maxWidth: 1080,
            maxHeight: 1920,
            imageQuality: 80,
          );
        }
      }
      if (image == null) return;

      final path = image.path;
      const type = 'snap';

      // 1. Immediate optimistic send
      final messageId = await _sendMessage(
        text: '🔥 12h Disappearing Snap',
        messageType: type,
        metadata: {
          'local_path': path,
          'is_burned': false,
          'view_once': true,
          'disappearing_12h': true,
          'expires_at':
              DateTime.now().add(const Duration(hours: 12)).toIso8601String(),
        },
      );

      // 2. Perform upload in background
      _performBackgroundUpload(messageId, path, 'image', '');

      safeSetState(() {
        _showEmojiPicker = false;
      });
      _showSnackBar('Snap sent! 🔥 (12h Disappearing)');
    } catch (e) {
      debugPrint('Error capturing snap: $e');
      _showErrorSnackBar('Error capturing snap: $e');
    }
  }

  Widget _buildAttachOption(
      IconData icon, Color color, String label, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircleAvatar(
            backgroundColor: color,
            radius: 28,
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(height: 8),
          Text(label,
              style: const TextStyle(color: Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }

  Widget _buildReplyInBubble(ChatMessage message, bool isMe) {
    // Check if it's a message reply or a status reply
    final reply = message.replyToMessage ?? message.metadata?['reply_to'];
    final metadata = message.metadata;
    final isStatusReply = metadata?['reply_type'] == 'status_reply' ||
        metadata?['replied_to_status_id'] != null ||
        message.messageText?.startsWith('Replied to Vibe:') == true;

    if (isStatusReply) {
      final statusMediaUrl = metadata?['status_media_url']?.toString() ??
          metadata?['media_url']?.toString();
      final statusMediaType = metadata?['status_media_type']?.toString();
      final statusCaption = metadata?['status_caption']?.toString() ??
          metadata?['caption']?.toString() ??
          'Vibe Story';

      return Container(
        margin: const EdgeInsets.fromLTRB(4, 4, 4, 8),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isMe
              ? Colors.black.withValues(alpha: 0.25)
              : Colors.white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(10),
          border: Border(
            left: BorderSide(
              color: isMe ? const Color(0xFF25D366) : const Color(0xFFFFD200),
              width: 3.5,
            ),
          ),
        ),
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.auto_awesome_rounded,
                          size: 13,
                          color: isMe
                              ? const Color(0xFF25D366)
                              : const Color(0xFFFFD200),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'Replied to Vibe',
                          style: TextStyle(
                            color: isMe
                                ? const Color(0xFF25D366)
                                : const Color(0xFFFFD200),
                            fontSize: 11.5,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    Text(
                      statusCaption,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              if (statusMediaUrl != null && statusMediaUrl.isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: statusMediaType == 'text'
                        ? Container(
                            width: 44,
                            height: 44,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFFCC2B5E), Color(0xFF753A88)],
                              ),
                            ),
                            alignment: Alignment.center,
                            child: const Icon(Icons.text_fields,
                                color: Colors.white, size: 16),
                          )
                        : CachedNetworkImage(
                            imageUrl: statusMediaUrl,
                            width: 44,
                            height: 44,
                            fit: BoxFit.cover,
                            placeholder: (_, __) => Container(
                              width: 44,
                              height: 44,
                              color: Colors.white10,
                            ),
                            errorWidget: (_, __, ___) => Container(
                              width: 44,
                              height: 44,
                              color: Colors.white12,
                              child: const Icon(Icons.broken_image,
                                  size: 16, color: Colors.white38),
                            ),
                          ),
                  ),
                ),
            ],
          ),
        ),
      );
    }

    if (reply == null) return const SizedBox.shrink();

    final replyText = reply['message_text']?.toString() ?? 'Media';
    final rawReplyMeta = reply['metadata'];
    final replyMetadata = rawReplyMeta is Map ? rawReplyMeta : null;
    final isReplyToStatus = replyMetadata?['reply_type'] == 'status_reply';
    final replyStatusMediaUrl = replyMetadata?['status_media_url'];
    final replyStatusMediaType = replyMetadata?['status_media_type'];

    final senderData = reply['sender'];
    final senderProfile = senderData?['profile'];
    final profile = senderProfile is List
        ? (senderProfile.isNotEmpty ? senderProfile.first : null)
        : senderProfile;
    final senderName = profile?['name']?.toString() ??
        reply['sender_name']?.toString() ??
        replyMetadata?['robot_name']?.toString() ??
        replyMetadata?['sender_name']?.toString() ??
        'User';

    final targetId = reply['id']?.toString() ?? message.replyToMessageId;

    return GestureDetector(
      onTap: targetId != null && targetId.isNotEmpty
          ? () {
              HapticFeedback.selectionClick();
              final messages =
                  ref.read(chatMessagesProvider(widget.groupId)).value ?? [];
              final index = messages.indexWhere((m) => m.id == targetId);
              if (index != -1 && _scrollController.hasClients) {
                final targetOffset = (index * 72.0)
                    .clamp(0.0, _scrollController.position.maxScrollExtent);
                _scrollController.animateTo(
                  targetOffset,
                  duration: const Duration(milliseconds: 320),
                  curve: Curves.easeOutCubic,
                );
              }
            }
          : null,
      child: Container(
        margin: const EdgeInsets.fromLTRB(4, 4, 4, 8),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: isMe
              ? Colors.black.withValues(alpha: 0.2)
              : Colors.white.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(8),
          border: Border(
            left: BorderSide(
              color: isMe ? const Color(0xFF25D366) : const Color(0xFFFFD200),
              width: 3.5,
            ),
          ),
        ),
        child: IntrinsicHeight(
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      isReplyToStatus ? 'Replied to Vibe' : senderName,
                      style: TextStyle(
                        color: isMe
                            ? const Color(0xFF25D366)
                            : const Color(0xFFFFD200),
                        fontSize: 11.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      replyText,
                      style: TextStyle(
                        color: Colors.white.withValues(alpha: 0.9),
                        fontSize: 12,
                        height: 1.25,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              if (isReplyToStatus && replyStatusMediaUrl != null)
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: replyStatusMediaType == 'text'
                        ? Container(
                            width: 34,
                            height: 34,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFFCC2B5E), Color(0xFF753A88)],
                              ),
                            ),
                            alignment: Alignment.center,
                            child: const Icon(Icons.text_fields,
                                color: Colors.white, size: 14),
                          )
                        : CachedNetworkImage(
                            imageUrl: replyStatusMediaUrl,
                            width: 34,
                            height: 34,
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
              if (reply['message_type'] == 'image' && reply['file_url'] != null)
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: CachedNetworkImage(
                      imageUrl: reply['file_url'],
                      width: 34,
                      height: 34,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildReplyPreview(Map<String, dynamic> message) {
    final rawMeta = message['metadata'];
    final metadata = rawMeta is Map ? rawMeta : null;
    final isStatusReply = metadata?['reply_type'] == 'status_reply';
    final statusMediaUrl = metadata?['status_media_url'];
    final statusMediaType = metadata?['status_media_type'];

    return Container(
      padding: const EdgeInsets.all(8),
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF1F2C34),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Stack(
        children: [
          Row(
            children: [
              Container(
                width: 4,
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.yellow,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      isStatusReply
                          ? 'Replying to Vibe'
                          : (message['sender_name'] ?? 'Message'),
                      style: const TextStyle(
                        color: Colors.yellow,
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      message['message_text'] ??
                          (isStatusReply ? 'Vibe Reaction' : 'Media'),
                      style:
                          const TextStyle(color: Colors.white70, fontSize: 12),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              if (isStatusReply && statusMediaUrl != null)
                Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: statusMediaType == 'text'
                        ? Container(
                            width: 40,
                            height: 40,
                            decoration: const BoxDecoration(
                              gradient: LinearGradient(
                                colors: [Color(0xFFCC2B5E), Color(0xFF753A88)],
                              ),
                            ),
                            alignment: Alignment.center,
                            child: const Icon(Icons.text_fields,
                                color: Colors.white, size: 16),
                          )
                        : CachedNetworkImage(
                            imageUrl: statusMediaUrl,
                            width: 40,
                            height: 40,
                            fit: BoxFit.cover,
                          ),
                  ),
                ),
              const SizedBox(width: 32), // Space for close icon
            ],
          ),
          Positioned(
            top: -10,
            right: -10,
            child: IconButton(
              icon: const Icon(Icons.close, size: 18, color: Colors.white54),
              onPressed: () => safeSetState(() => _replyMessage = null),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildParticipantAvatar(Map<String, dynamic>? profile,
      {double size = 44}) {
    final avatarConfigMap = profile?['avatar_config'];
    final profileImgUrl = profile?['profile_image_url']?.toString();
    final stage = (profile?['learning_day'] ??
                profile?['stage'] ??
                profile?['learning_stage'] ??
                profile?['level'] as num?)
            ?.toInt() ??
        1;

    VectorAvatarConfig config;
    if (avatarConfigMap is Map<String, dynamic>) {
      config = VectorAvatarConfig.fromMap(avatarConfigMap);
    } else if (avatarConfigMap is Map) {
      config = VectorAvatarConfig.fromMap(
          Map<String, dynamic>.from(avatarConfigMap));
    } else if (avatarConfigMap is String && avatarConfigMap.isNotEmpty) {
      config = VectorAvatarConfig.fromJson(avatarConfigMap);
    } else if (profileImgUrl != null && profileImgUrl.isNotEmpty) {
      config = VectorAvatarConfig(imageUrl: profileImgUrl);
    } else {
      config =
          VectorAvatarConfig.getEvolutionAvatarForStage(stage.clamp(1, 90));
    }

    return SizedBox(
      width: size,
      height: size,
      child: PocketPrivacyAvatarFlipWidget(
        profileImageUrl: profileImgUrl,
        avatarConfig: config,
        size: size,
        isPrivate: false,
        isMate: true,
        showAura: false,
      ),
    );
  }

  // ... (Keep existing helper methods like _showGroupInfo, _pickAndSendImage)
  Future<void> _fetchGroupAdminZoneLock() async {
    if (widget.groupId.startsWith('p:')) return;
    try {
      final row = await _supabase
          .from('groups')
          .select('is_admin_only_chat')
          .eq('id', _currentGroupId)
          .maybeSingle();
      if (row != null && mounted) {
        safeSetState(() {
          _isAdminOnlyChat = row['is_admin_only_chat'] == true;
        });
      }
    } catch (_) {}
  }

  Future<void> _toggleAdminZoneLock() async {
    if (!_isCurrentUserAdmin || widget.groupId.startsWith('p:')) return;
    HapticFeedback.mediumImpact();
    final nextVal = !_isAdminOnlyChat;
    safeSetState(() => _isAdminOnlyChat = nextVal);
    try {
      await _supabase
          .from('groups')
          .update({'is_admin_only_chat': nextVal})
          .eq('id', _currentGroupId);
      _showSnackBar(nextVal
          ? '🔒 Admin Zone ON — Only Admins can send messages'
          : '🔓 Chat Unlocked — Members can send messages');
    } catch (e) {
      safeSetState(() => _isAdminOnlyChat = !nextVal);
      _showErrorSnackBar('Failed to update Admin Zone: $e');
    }
  }

  void _showGroupInfo() {
    if (widget.groupId.startsWith('p:') && !_isPocketCoupleGroup) {
      final rawTarget = widget.groupId.substring(2);
      String targetId = rawTarget;

      // 🏛️ If this is The President of Pocket World, open the Royal Palace!
      if (PocketPresidentService.isPresidentId(targetId) ||
          PocketPresidentService.isPresidentId(rawTarget) ||
          targetId == 'pocket_president' ||
          rawTarget == 'pocket_president') {
        PocketCitadelAttackPage.openForUser(
          context,
          userId: PocketPresidentService.presidentId,
        );
        return;
      }

      // Only split if it's a composite 2-UUID string (e.g. uuid1_uuid2)
      if (rawTarget.contains('_') && !PocketRobotService.isRobotId(rawTarget)) {
        final parts = rawTarget.split('_');
        if (parts.length == 2 &&
            parts[0].length >= 32 &&
            parts[1].length >= 32) {
          targetId = parts.firstWhere((id) => id != _currentUserId,
              orElse: () => rawTarget);
        }
      }

      // If this is a robot or matches robot name, ensure exact robot ID resolution
      if (PocketRobotService.isRobotId(targetId) ||
          PocketRobotService.isRobotId(rawTarget)) {
        final robot = PocketRobotService.getRobotById(targetId) ??
            PocketRobotService.getRobotById(rawTarget) ??
            PocketRobotService.getAllRobots()
                .where((r) => widget.groupName.contains(r.name))
                .firstOrNull;
        if (robot != null) {
          targetId = robot.id;
        }
      }

      if (targetId.isNotEmpty) {
        final displayName = ContactsNameService().getDisplayName(
          userId: targetId,
          fallbackName: _currentGroupName.isNotEmpty
              ? _currentGroupName
              : widget.groupName,
        );
        final userStage = _userPocketStageCache[targetId] ??
            (widget.avatarConfig?['stage'] as num?)?.toInt() ??
            (widget.avatarConfig?['learning_day'] as num?)?.toInt() ??
            (widget.avatarConfig?['level'] as num?)?.toInt() ??
            1;
        PocketCitadelAttackPage.openForUser(
          context,
          userId: targetId,
          targetName: displayName.isNotEmpty ? displayName : null,
          targetDay: userStage > 0 ? userStage : null,
          preferredPlanetCode: _islandColonyInfo?.code,
          preferredPlanetName: _islandColonyInfo?.planetName,
          preloadedProfile: {
            'id': targetId,
            'user_id': targetId,
            'name': displayName,
            'learning_day': userStage,
            'level': userStage,
            'avatar_config': widget.avatarConfig,
          },
        );
      }
      return;
    }
    bool showAllMembers = false;
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ValueListenableBuilder<int>(
          valueListenable: _isPocketCoupleGroup
              ? PocketSpendPage.coupleThemeNotifier
              : PocketSpendPage.getGroupThemeNotifier(
                  _currentGroupId,
                  defaultIndex: 0,
                ),
          builder: (context, activeThemeIdx, _) {
            final infoTheme = _isPocketCoupleGroup
                ? PocketSpendPage.getCoupleTheme(activeThemeIdx)
                : PocketSpendPage.getGroupTheme(activeThemeIdx);
            return Scaffold(
              backgroundColor: infoTheme.bgGradient.first,
              appBar: AppBar(
                backgroundColor: infoTheme.cardColor,
                foregroundColor: infoTheme.textColor,
                iconTheme: IconThemeData(color: infoTheme.textColor),
                elevation: 0,
                title: Text(
                  'Group Info',
                  style: GoogleFonts.outfit(
                    color: infoTheme.textColor,
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                  ),
                ),
              ),
              body: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: infoTheme.bgGradient,
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: ListView(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  children: [
                    // Group Header
                    Center(
                      child: Column(
                        children: [
                          Hero(
                            tag: 'group_avatar_info_${widget.groupId}',
                            child: _isIslandNeighborsGroup
                                ? Container(
                                    width: 100,
                                    height: 100,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      border: Border.all(
                                        color: PocketIslandGroupService
                                            .getPlanetThemeColor(
                                                _currentGroupName),
                                        width: 2.5,
                                      ),
                                    ),
                                    child: ClipOval(
                                      child: VectorAvatarWidget(
                                        config: PocketIslandGroupService
                                            .getIslandGroupAvatarConfig(
                                                _currentGroupName),
                                        size: 100,
                                        showAura: true,
                                      ),
                                    ),
                                  )
                                : _isAnnouncementOrPublicGroup
                                    ? ClipOval(
                                        child: Image.asset(
                                          'assets/images/pocket_mates_logo.png',
                                          width: 100,
                                          height: 100,
                                          fit: BoxFit.cover,
                                        ),
                                      )
                                    : CircleAvatar(
                                    radius: 50,
                                    backgroundColor: Colors.grey[800],
                                    backgroundImage:
                                        widget.groupImage != null &&
                                                widget.groupImage!
                                                    .startsWith('http')
                                            ? NetworkImage(widget.groupImage!)
                                            : null,
                                    onBackgroundImageError:
                                        widget.groupImage != null &&
                                                widget.groupImage!
                                                    .startsWith('http')
                                            ? (_, __) {}
                                            : null,
                                    child: (widget.groupImage == null ||
                                            !widget.groupImage!
                                                .startsWith('http'))
                                        ? const Icon(Icons.group,
                                            color: Colors.white, size: 50)
                                        : null,
                                  ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _isIslandNeighborsGroup
                                ? (_islandColonyInfo?.planetName ??
                                    widget.groupName)
                                : widget.groupName,
                            style: TextStyle(
                                color: infoTheme.textColor,
                                fontSize: 22,
                                fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 8),
                          Builder(builder: (context) {
                            if (_isIslandNeighborsGroup) {
                              final neighborCount = _groupMembers.length;
                              final islandName =
                                  _islandColonyInfo?.planetName ??
                                      _currentGroupName;
                              return Padding(
                                padding: const EdgeInsets.only(top: 1.5),
                                child: Text(
                                  neighborCount > 0
                                      ? '$islandName • $neighborCount/25 Neighbors'
                                      : '$islandName • Island Neighbors',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: infoTheme.accent,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              );
                            }
                            final hubRobots = _isEnglishHubGroup
                                ? PocketRobotService.getRobotsForLevelBracket(
                                    _hubMinLevel, _hubMaxLevel)
                                : <PocketRobot>[];
                            final totalCount =
                                _groupMembers.length + hubRobots.length;
                            return Text(
                              'Group · $totalCount members${hubRobots.isNotEmpty ? ' (${_groupMembers.length} Learners · ${hubRobots.length} AI Mates)' : ''}',
                              style: TextStyle(color: infoTheme.subTextColor),
                            );
                          }),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),

                    // 🏝️ Celestial Island Map Card for Neighbors Groups
                    if (_isIslandNeighborsGroup) ...[
                      Container(
                        margin: const EdgeInsets.only(bottom: 16),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: infoTheme.cardColor,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                              color: infoTheme.accent.withValues(alpha: 0.4),
                              width: 1.2),
                          boxShadow: [
                            BoxShadow(
                                color: infoTheme.isDark
                                    ? Colors.black38
                                    : infoTheme.accent.withValues(alpha: 0.08),
                                blurRadius: 10,
                                offset: const Offset(0, 3)),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                const Text('🏝️',
                                    style: TextStyle(fontSize: 20)),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Celestial Island Map',
                                        style: GoogleFonts.outfit(
                                          color: infoTheme.textColor,
                                          fontSize: 15,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        'View your 25-resident island, neighbors & territory',
                                        style: GoogleFonts.plusJakartaSans(
                                          color: infoTheme.subTextColor,
                                          fontSize: 11.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            SizedBox(
                              width: double.infinity,
                              child: ElevatedButton.icon(
                                onPressed: () {
                                  Navigator.pop(context);
                                  _openIslandMapDirectly();
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: infoTheme.accent,
                                  foregroundColor: infoTheme.onAccentTextColor,
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 10),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                ),
                                icon:
                                    const Icon(Icons.public_rounded, size: 18),
                                label: Text(
                                  'Explore Island Map 🗺️',
                                  style: GoogleFonts.outfit(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],

                    // Participants Section (Shortened with More button)
                    StatefulBuilder(builder: (context, setExpandState) {
                      final hubRobots = _isEnglishHubGroup
                          ? PocketRobotService.getRobotsForLevelBracket(
                              _hubMinLevel, _hubMaxLevel)
                          : <PocketRobot>[];
                      final visibleMembers = showAllMembers
                          ? _groupMembers
                          : _groupMembers.take(8).toList();
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (_isCurrentUserAdmin &&
                              !widget.groupId.startsWith('p:')) ...[
                            Container(
                              margin: const EdgeInsets.only(bottom: 12),
                              decoration: BoxDecoration(
                                color: infoTheme.cardColor,
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                  color: _isAdminOnlyChat
                                      ? const Color(0xFFFFFC00)
                                      : Colors.white12,
                                ),
                              ),
                              child: SwitchListTile(
                                activeThumbColor: const Color(0xFFFFFC00),
                                title: Text(
                                  '🔒 Admin Zone (Lock Chat)',
                                  style: GoogleFonts.outfit(
                                    color: infoTheme.textColor,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 14,
                                  ),
                                ),
                                subtitle: Text(
                                  _isAdminOnlyChat
                                      ? 'Locked: Text, mic & tools hidden for members'
                                      : 'Unlocked: All members can send messages',
                                  style: GoogleFonts.inter(
                                    color: infoTheme.subTextColor,
                                    fontSize: 11.5,
                                  ),
                                ),
                                value: _isAdminOnlyChat,
                                onChanged: (_) async {
                                  await _toggleAdminZoneLock();
                                  setExpandState(() {});
                                },
                              ),
                            ),
                          ],
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                _isIslandNeighborsGroup
                                    ? 'Island Neighbors (${_groupMembers.length}/25)'
                                    : (hubRobots.isNotEmpty
                                        ? 'Learners (${_groupMembers.length})'
                                        : '${_groupMembers.length} members'),
                                style: TextStyle(
                                    color: infoTheme.subTextColor,
                                    fontWeight: FontWeight.bold),
                              ),
                              if (_isCurrentUserAdmin)
                                IconButton(
                                  icon: Icon(Icons.search,
                                      color: infoTheme.subTextColor),
                                  onPressed: () => _showMemberSearchDialog(),
                                ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          if (_userRole == 'admin' &&
                              !(_isPocketCoupleGroup &&
                                  _groupMembers.length >= 2))
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: CircleAvatar(
                                backgroundColor: infoTheme.accent,
                                child: Icon(Icons.person_add,
                                    color: infoTheme.onAccentTextColor),
                              ),
                              title: Text('Add members',
                                  style: TextStyle(color: infoTheme.textColor)),
                              onTap: () {
                                Navigator.pop(context);
                                _showAddMemberDialog();
                              },
                            ),
                          ...visibleMembers.map((member) {
                            final profile = member['profile'];
                            final isMemberAdmin = member['role'] == 'admin';
                            final isMe = member['user_id'] == _currentUserId;
                            final rawDay = (profile?['day'] ??
                                        profile?['learning_day'] ??
                                        profile?['stage'] ??
                                        profile?['learning_stage'] ??
                                        profile?['level'] as num?)
                                    ?.toInt() ??
                                1;
                            final score =
                                (profile?['pocket_score'] as num?)?.toInt() ??
                                    0;
                            final stage =
                                PocketScoreLevelEngine.calculateEffectiveLevel(
                              day: rawDay,
                              pocketScore: score,
                            );

                            return ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading:
                                  _buildParticipantAvatar(profile, size: 44),
                              title: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      isMe
                                          ? 'You'
                                          : (profile?['name'] ?? 'Unknown'),
                                      style:
                                          TextStyle(color: infoTheme.textColor),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  if (profile?['plot_number'] != null)
                                    Container(
                                      margin: const EdgeInsets.only(left: 6),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 5, vertical: 1.5),
                                      decoration: BoxDecoration(
                                        color: infoTheme.accent
                                            .withValues(alpha: 0.15),
                                        borderRadius: BorderRadius.circular(4),
                                        border: Border.all(
                                            color: infoTheme.accent,
                                            width: 0.8),
                                      ),
                                      child: Text(
                                        'Plot #${profile?['plot_number']}',
                                        style: TextStyle(
                                          color: infoTheme.accent,
                                          fontSize: 9.5,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                              subtitle: Text(
                                'Level $stage · ${profile?['bio'] ?? 'Active in Pocket World'}',
                                style: TextStyle(color: infoTheme.subTextColor),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              trailing: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  if (isMemberAdmin)
                                    Container(
                                      margin: const EdgeInsets.only(right: 6),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        border:
                                            Border.all(color: infoTheme.accent),
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Text('Group Admin',
                                          style: TextStyle(
                                              color: infoTheme.accent,
                                              fontSize: 10)),
                                    ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: infoTheme.accent
                                          .withValues(alpha: 0.15),
                                      border: Border.all(
                                          color: infoTheme.accent, width: 1),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Text(
                                      'Lvl $stage',
                                      style: TextStyle(
                                        color: infoTheme.accent,
                                        fontSize: 11,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  if (_userRole == 'admin' && !isMe)
                                    IconButton(
                                      icon: const Icon(
                                          Icons.remove_circle_outline,
                                          color: Colors.red,
                                          size: 20),
                                      onPressed: () =>
                                          _removeMember(member['user_id']),
                                    ),
                                ],
                              ),
                              onTap: () {
                                if (member['user_id'] != null) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => VerfiedSwitchPage(
                                        userId: member['user_id'].toString(),
                                      ),
                                    ),
                                  );
                                }
                              },
                            );
                          }),
                          if (!showAllMembers && _groupMembers.length > 8)
                            Padding(
                              padding: const EdgeInsets.only(top: 6),
                              child: SizedBox(
                                width: double.infinity,
                                child: TextButton.icon(
                                  onPressed: () {
                                    HapticFeedback.selectionClick();
                                    setExpandState(() => showAllMembers = true);
                                  },
                                  icon: const Icon(Icons.expand_more_rounded,
                                      size: 16),
                                  label: Text(
                                    'View more (${_groupMembers.length - 8})',
                                    style: GoogleFonts.outfit(
                                        fontWeight: FontWeight.w700,
                                        fontSize: 12),
                                  ),
                                  style: TextButton.styleFrom(
                                    foregroundColor: infoTheme.accent,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 6),
                                    minimumSize: Size.zero,
                                    tapTargetSize:
                                        MaterialTapTargetSize.shrinkWrap,
                                  ),
                                ),
                              ),
                            ),

                          // 🤖 AI Mates Section for English Hub
                          if (hubRobots.isNotEmpty) ...[
                            const SizedBox(height: 24),
                            Row(
                              children: [
                                const Icon(Icons.smart_toy_rounded,
                                    color: Color(0xFF38BDF8), size: 18),
                                const SizedBox(width: 8),
                                Text(
                                  'AI Mates · ${hubRobots.length} (Level $_hubMinLevel - $_hubMaxLevel)',
                                  style: const TextStyle(
                                    color: Color(0xFF38BDF8),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            ...hubRobots.map((robot) {
                              final dynLvl =
                                  PocketRobotService.getDynamicLevel(robot);
                              return ListTile(
                                contentPadding: EdgeInsets.zero,
                                leading: Container(
                                  width: 44,
                                  height: 44,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                        color: robot.archetype.color, width: 2),
                                    boxShadow: [
                                      BoxShadow(
                                        color: robot.archetype.color
                                            .withValues(alpha: 0.3),
                                        blurRadius: 6,
                                      ),
                                    ],
                                  ),
                                  child: ClipOval(
                                    child: VectorAvatarWidget(
                                      config: VectorAvatarConfig
                                          .getEvolutionAvatarForStage(dynLvl),
                                      size: 44,
                                      showAura: true,
                                    ),
                                  ),
                                ),
                                title: Row(
                                  children: [
                                    Text(
                                      robot.name,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                        fontSize: 15,
                                      ),
                                    ),
                                    const SizedBox(width: 6),
                                    Text(robot.archetype.icon,
                                        style: const TextStyle(fontSize: 13)),
                                  ],
                                ),
                                subtitle: Text(
                                  'Level ${robot.level} · ${robot.cefrRank} · ${robot.archetype.label}',
                                  style: const TextStyle(
                                      color: Colors.white70, fontSize: 12),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                trailing: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: robot.archetype.color
                                        .withValues(alpha: 0.15),
                                    border: Border.all(
                                        color: robot.archetype.color, width: 1),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Text(
                                    'Lvl ${robot.level}',
                                    style: TextStyle(
                                      color: robot.archetype.color,
                                      fontSize: 11,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                onTap: () {
                                  Navigator.pop(context);
                                  PocketCitadelAttackPage.openForUser(
                                    context,
                                    userId: robot.id,
                                    preferredPlanetCode:
                                        _islandColonyInfo?.code,
                                    preferredPlanetName:
                                        _islandColonyInfo?.planetName,
                                  );
                                },
                              );
                            }),
                          ],
                        ],
                      );
                    }),
                    const SizedBox(height: 32),

                    if (!widget.groupId.startsWith('p:') && !_isEnglishHub) ...[
                      // Exit Group Button
                      ListTile(
                        contentPadding: EdgeInsets.zero,
                        leading: const Icon(Icons.logout, color: Colors.red),
                        title: const Text('Exit group',
                            style: TextStyle(color: Colors.red)),
                        onTap: () {
                          Navigator.pop(context);
                          _showLeaveGroupDialog();
                        },
                      ),
                      if ((_userRole?.toLowerCase() ?? '') == 'admin') ...[
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.delete_sweep_outlined,
                              color: Colors.yellow),
                          title: const Text('Clear all messages',
                              style: TextStyle(color: Colors.yellow)),
                          onTap: () {
                            Navigator.pop(context);
                            _clearChat();
                          },
                        ),
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(Icons.delete_forever,
                              color: Colors.red),
                          title: const Text('Delete group',
                              style: TextStyle(color: Colors.red)),
                          onTap: () {
                            Navigator.pop(context);
                            _deleteGroup();
                          },
                        ),
                      ],
                    ],
                    const SizedBox(height: 24),
                    // 🎨 Group Color Theme Picker
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: infoTheme.cardColor,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: infoTheme.borderColor),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Icon(Icons.palette_outlined,
                                  color: infoTheme.accent, size: 18),
                              const SizedBox(width: 8),
                              Text(
                                'Group Color Theme',
                                style: GoogleFonts.outfit(
                                  color: infoTheme.textColor,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Changes chat, bubbles, Team & Diagram Studio colors',
                            style: TextStyle(
                              color: infoTheme.subTextColor,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Builder(
                            builder: (context) {
                              final themesList = _isPocketCoupleGroup
                                  ? PocketSpendPage.allCoupleThemes
                                  : PocketSpendPage.groupThemes;
                              return Wrap(
                                spacing: 10,
                                runSpacing: 10,
                                children:
                                    List.generate(themesList.length, (idx) {
                                  final t = themesList[idx];
                                  final isSelected =
                                      activeThemeIdx % themesList.length == idx;
                                  return GestureDetector(
                                    onTap: () async {
                                      HapticFeedback.selectionClick();
                                      if (_isPocketCoupleGroup) {
                                        await PocketSpendPage.setCoupleTheme(
                                            idx);
                                      } else {
                                        await PocketSpendPage.setGroupTheme(
                                            _currentGroupId, idx);
                                      }
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: t.cardColor,
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(
                                          color: isSelected
                                              ? t.accent
                                              : t.borderColor,
                                          width: isSelected ? 2 : 1,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Container(
                                            width: 14,
                                            height: 14,
                                            decoration: BoxDecoration(
                                              color: t.accent,
                                              shape: BoxShape.circle,
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          Text(
                                            t.name,
                                            style: GoogleFonts.outfit(
                                              color: t.textColor,
                                              fontSize: 12,
                                              fontWeight: isSelected
                                                  ? FontWeight.w700
                                                  : FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 48),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void _showMemberSearchDialog() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1A2433),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setModalState) {
            final controller = TextEditingController();
            var filtered = List<Map<String, dynamic>>.from(_groupMembers);

            void onSearch(String query) {
              final q = query.trim().toLowerCase();
              setModalState(() {
                filtered = q.isEmpty
                    ? List.from(_groupMembers)
                    : _groupMembers.where((m) {
                        final name = (m['profile']?['name'] ?? '')
                            .toString()
                            .toLowerCase();
                        return name.contains(q);
                      }).toList();
              });
            }

            return Padding(
              padding:
                  EdgeInsets.only(bottom: MediaQuery.of(ctx).viewInsets.bottom),
              child: Container(
                constraints: BoxConstraints(
                  maxHeight: MediaQuery.of(ctx).size.height * 0.6,
                ),
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // Handle
                    Container(
                      width: 36,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 12),
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    // Search field
                    TextField(
                      controller: controller,
                      autofocus: true,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: 'Search members…',
                        hintStyle: const TextStyle(color: Colors.white38),
                        prefixIcon:
                            const Icon(Icons.search, color: Colors.white38),
                        filled: true,
                        fillColor: Colors.white.withValues(alpha: 0.07),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onChanged: onSearch,
                    ),
                    const SizedBox(height: 8),
                    // Results
                    Flexible(
                      child: StatefulBuilder(
                        builder: (_, __) => ListView.builder(
                          shrinkWrap: true,
                          itemCount: filtered.length,
                          itemBuilder: (_, i) {
                            final m = filtered[i];
                            final profile = m['profile'];
                            final name = profile?['name'] ?? 'Unknown';
                            final rawDay = ((profile?['day'] ??
                                        profile?['learning_day'] ??
                                        profile?['stage'] ??
                                        profile?['learning_stage'] ??
                                        profile?['level'] as num?) ??
                                    1)
                                .toInt();
                            final score =
                                (profile?['pocket_score'] as num?)?.toInt() ??
                                    0;
                            final stage =
                                PocketScoreLevelEngine.calculateEffectiveLevel(
                              day: rawDay,
                              pocketScore: score,
                            );
                            final isMe = m['user_id'] == _currentUserId;
                            return ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading:
                                  _buildParticipantAvatar(profile, size: 40),
                              title: Text(
                                isMe ? 'You' : name,
                                style: const TextStyle(color: Colors.white),
                              ),
                              subtitle: Text(
                                'Level $stage · ${profile?['bio'] ?? 'Pocket World'}',
                                style: const TextStyle(
                                    color: Colors.grey, fontSize: 12),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              onTap: () {
                                Navigator.pop(ctx);
                                if (m['user_id'] != null) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => VerfiedSwitchPage(
                                        userId: m['user_id'].toString(),
                                      ),
                                    ),
                                  );
                                }
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  Future<void> _removeMember(String userId) async {
    try {
      final supabase = ref.read(supabaseClientProvider);
      await supabase
          .from('group_members')
          .update({'is_active': false})
          .eq('group_id', widget.groupId)
          .eq('user_id', userId);

      _fetchMembers();
      if (mounted) Navigator.pop(context);
    } catch (e) {
      debugPrint('Error removing member: $e');
    }
  }

  void _showCoupleAddPeopleSheet({PocketSpendCoupleTheme? coupleTheme}) {
    final uid = _supabase.auth.currentUser?.id;
    if (uid == null || uid.isEmpty) return;

    final themeIdx = PocketSpendPage.coupleThemeNotifier.value;
    final t = coupleTheme ?? PocketSpendPage.getCoupleTheme(themeIdx);
    final searchCtrl = TextEditingController();
    List<Map<String, dynamic>> results = [];
    bool searching = true;
    bool didInitLoad = false;
    final Set<String> sendingToIds = {};
    final Set<String> sentToIds = {};

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          Future<void> runSearch(String query) async {
            if (!ctx.mounted) return;
            setSheet(() => searching = true);
            try {
              final trimmed = query.trim();
              final res = trimmed.isEmpty
                  ? await _supabase
                      .from('profile')
                      .select(
                          'user_id, name, display_name, profile_image_url, learning_stage, stage')
                      .neq('user_id', uid)
                      .limit(12)
                  : await _supabase
                      .from('profile')
                      .select(
                          'user_id, name, display_name, profile_image_url, learning_stage, stage')
                      .or('name.ilike.%$trimmed%,display_name.ilike.%$trimmed%')
                      .neq('user_id', uid)
                      .limit(15);
              if (ctx.mounted) {
                setSheet(() {
                  results = List<Map<String, dynamic>>.from(res as List);
                  searching = false;
                });
              }
            } catch (e) {
              debugPrint('Error searching couple users: $e');
              if (ctx.mounted) setSheet(() => searching = false);
            }
          }

          if (!didInitLoad) {
            didInitLoad = true;
            Future.microtask(() => runSearch(''));
          }

          return Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: t.bgGradient,
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(26)),
              border: Border(top: BorderSide(color: t.borderColor, width: 1.2)),
            ),
            padding: EdgeInsets.fromLTRB(
              20,
              12,
              20,
              MediaQuery.of(ctx).viewInsets.bottom + 24,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 40,
                    height: 4,
                    margin: const EdgeInsets.only(bottom: 14),
                    decoration: BoxDecoration(
                      color: t.textColor.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Icon(Icons.favorite_rounded, color: t.accent, size: 22),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Add People • Poket Couple',
                        style: GoogleFonts.outfit(
                          color: t.textColor,
                          fontSize: 18,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Search by name and send a partner request directly to their Notifications.',
                  style: GoogleFonts.plusJakartaSans(
                    color: t.subTextColor,
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: searchCtrl,
                  style: TextStyle(color: t.textColor),
                  decoration: InputDecoration(
                    hintText: 'Search partner name...',
                    hintStyle: TextStyle(color: t.subTextColor),
                    prefixIcon: Icon(Icons.search_rounded, color: t.accent),
                    suffixIcon: searchCtrl.text.isNotEmpty
                        ? IconButton(
                            icon: Icon(Icons.close_rounded,
                                color: t.subTextColor, size: 18),
                            onPressed: () {
                              searchCtrl.clear();
                              runSearch('');
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: t.cardColor,
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: t.borderColor),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                      borderSide: BorderSide(color: t.accent, width: 1.4),
                    ),
                  ),
                  onChanged: runSearch,
                ),
                const SizedBox(height: 12),
                if (searching)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 28),
                    child: Center(
                      child: CircularProgressIndicator(color: t.accent),
                    ),
                  )
                else if (results.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Center(
                      child: Text(
                        'No users found matching your search.',
                        style: GoogleFonts.inter(
                            color: t.subTextColor, fontSize: 13),
                      ),
                    ),
                  )
                else
                  ConstrainedBox(
                    constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(ctx).size.height * 0.42,
                    ),
                    child: ListView.separated(
                      shrinkWrap: true,
                      itemCount: results.length,
                      separatorBuilder: (_, __) => Divider(
                        height: 1,
                        color: t.borderColor.withValues(alpha: 0.4),
                      ),
                      itemBuilder: (_, i) {
                        final u = results[i];
                        final targetId = u['user_id']?.toString() ?? '';
                        final rawName =
                            u['display_name']?.toString().trim().isNotEmpty ==
                                    true
                                ? u['display_name'].toString().trim()
                                : (u['name']?.toString().trim() ?? 'Poket User');
                        final img = u['profile_image_url']?.toString();
                        final stage = ((u['learning_stage'] ??
                                    u['stage'] ??
                                    1) as num)
                                .toInt();
                        final isSending = sendingToIds.contains(targetId);
                        final isSent = sentToIds.contains(targetId);

                        return ListTile(
                          contentPadding: const EdgeInsets.symmetric(
                              horizontal: 4, vertical: 4),
                          leading: CircleAvatar(
                            radius: 21,
                            backgroundColor: t.cardColor,
                            backgroundImage:
                                (img != null && img.startsWith('http'))
                                    ? NetworkImage(img)
                                    : null,
                            onBackgroundImageError:
                                (img != null && img.startsWith('http'))
                                    ? (_, __) {}
                                    : null,
                            child: (img == null || !img.startsWith('http'))
                                ? ClipOval(
                                    child: VectorAvatarWidget(
                                      config: VectorAvatarConfig
                                          .getEvolutionAvatarForStage(
                                              stage.clamp(1, 90)),
                                      size: 42,
                                      showAura: false,
                                    ),
                                  )
                                : null,
                          ),
                          title: Text(
                            rawName,
                            style: GoogleFonts.outfit(
                              color: t.textColor,
                              fontWeight: FontWeight.w700,
                              fontSize: 14.5,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                          subtitle: Text(
                            'Level ${stage.clamp(1, 90)}',
                            style: GoogleFonts.inter(
                              color: t.subTextColor,
                              fontSize: 11.5,
                            ),
                          ),
                          trailing: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: isSent
                                  ? t.cardColor
                                  : t.accent,
                              foregroundColor: isSent
                                  ? t.accent
                                  : t.onAccentTextColor,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 8),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                                side: isSent
                                    ? BorderSide(color: t.accent)
                                    : BorderSide.none,
                              ),
                            ),
                            onPressed: (targetId.isEmpty || isSending || isSent)
                                ? null
                                : () async {
                                    setSheet(() => sendingToIds.add(targetId));
                                    try {
                                      String myName = 'Your Mate';
                                      try {
                                        final myProf = await _supabase
                                            .from('profile')
                                            .select('display_name, name')
                                            .eq('user_id', uid)
                                            .maybeSingle();
                                        final cand = myProf?['display_name'] ??
                                            myProf?['name'];
                                        if (cand != null &&
                                            cand
                                                .toString()
                                                .trim()
                                                .isNotEmpty) {
                                          myName = cand.toString().trim();
                                        }
                                      } catch (_) {}

                                      await _supabase
                                          .from('notifications')
                                          .insert({
                                        'user_id': targetId,
                                        'sender_id': uid,
                                        'source_id': uid,
                                        'type': 'couple_spend_invite',
                                        'message':
                                            '$myName invited you to Poket Couple Mode!',
                                        'status': 'unread',
                                      });

                                      if (ctx.mounted) {
                                        setSheet(() {
                                          sendingToIds.remove(targetId);
                                          sentToIds.add(targetId);
                                        });
                                        Navigator.pop(ctx);
                                      }
                                      if (mounted) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              '💑 Couple request sent to $rawName!',
                                              style: GoogleFonts.outfit(
                                                color: t.onAccentTextColor,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            backgroundColor: t.accent,
                                            behavior: SnackBarBehavior.floating,
                                          ),
                                        );
                                      }
                                    } catch (e) {
                                      debugPrint(
                                          'Error sending Poket Couple request: $e');
                                      if (ctx.mounted) {
                                        setSheet(() =>
                                            sendingToIds.remove(targetId));
                                      }
                                      if (mounted) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                                'Could not send request. Please try again.'),
                                            backgroundColor: Colors.redAccent,
                                            behavior: SnackBarBehavior.floating,
                                          ),
                                        );
                                      }
                                    }
                                  },
                            child: isSending
                                ? SizedBox(
                                    width: 14,
                                    height: 14,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: t.onAccentTextColor,
                                    ),
                                  )
                                : Text(
                                    isSent ? 'Sent ✓' : 'Send',
                                    style: GoogleFonts.outfit(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 12.5,
                                    ),
                                  ),
                          ),
                        );
                      },
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showAddMemberDialog() {
    if (_isPocketCoupleGroup) {
      _showCoupleAddPeopleSheet();
      return;
    }
    showDialog(
      context: context,
      builder: (context) => UserSearchDialog(
        multipleSelection: true,
        onUsersSelected: (selectedUsers) async {
          if (selectedUsers.isNotEmpty) {
            await _addMembers(selectedUsers);
          }
        },
      ),
    );
  }

  Future<void> _addMembers(List<UserResult> users) async {
    try {
      final supabase = ref.read(supabaseClientProvider);
      for (var user in users) {
        await supabase.from('group_members').upsert({
          'group_id': widget.groupId,
          'user_id': user.userId,
          'role': 'member',
          'is_active': true,
        });

        await _sendMessage(
          text: 'Added ${user.name} to the group',
          messageType: 'system',
        );
      }
      _fetchMembers();
    } catch (e) {
      debugPrint('Error adding members: $e');
    }
  }

  Future<void> _deleteGroup() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1F2C34),
        title:
            const Text('Delete Group', style: TextStyle(color: Colors.white)),
        content: const Text(
          'Are you sure you want to delete this group? This action cannot be undone and all messages will be lost.',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white70)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    try {
      final supabase = ref.read(supabaseClientProvider);

      // Delete group image if exists
      if (widget.groupImage != null && widget.groupImage!.isNotEmpty) {
        try {
          // Attempt to extract filename from URL.
          // Standard Supabase URL: .../storage/v1/object/public/[bucket]/[filename]
          // We assume filename is the last segment.
          final uri = Uri.parse(widget.groupImage!);
          final fileName = uri.pathSegments.last;

          await supabase.storage
              .from('group-profileimagesorginal')
              .remove([fileName]);
        } catch (e) {
          debugPrint('Error deleting group image: $e');
        }
      }

      // Delete group (Cascade should handle members and messages)
      await supabase.from('groups').delete().eq('id', widget.groupId);

      if (mounted) {
        Navigator.pop(context); // Close chat screen
      }
    } catch (e) {
      debugPrint('Error deleting group: $e');
      _showSnackBar('Error deleting group: $e', isError: true);
    }
  }

  Future<void> _clearChat() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1F2C34),
        title: const Text('Clear Chat', style: TextStyle(color: Colors.white)),
        content: const Text(
          'Are you sure you want to clear all messages in this group? This action cannot be undone and will affect everyone.',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white70)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Clear All', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        final supabase = ref.read(supabaseClientProvider);
        await supabase
            .from(_groupMessagesTable)
            .delete()
            .eq('group_id', widget.groupId);
        // Refresh the messages list
        ref.invalidate(chatMessagesProvider(widget.groupId));
        if (mounted) _showSnackBar('Chat cleared successfully');
      } catch (e) {
        debugPrint('Error clearing chat: $e');
        if (mounted) _showSnackBar('Failed to clear chat', isError: true);
      }
    }
  }

  // Helper for safe data extraction from Supabase joins
  Map<String, dynamic>? _safeGet(dynamic input) {
    if (input == null) return null;
    if (input is Map) return Map<String, dynamic>.from(input);
    if (input is List && input.isNotEmpty) {
      final first = input.first;
      if (first is Map) return Map<String, dynamic>.from(first);
    }
    return null;
  }

  bool _isAdmin(String userId) {
    return _groupMembers.any((m) =>
        m['user_id'] == userId &&
        (m['role']?.toString().toLowerCase() ?? '') == 'admin');
  }

  void _showLeaveGroupDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1F2C34),
        title: const Text('Leave Group', style: TextStyle(color: Colors.white)),
        content: const Text('Are you sure you want to leave this group?',
            style: TextStyle(color: Colors.white70)),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              _leaveGroup();
            },
            child: const Text('Leave', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Future<void> _leaveGroup() async {
    try {
      final supabase = ref.read(supabaseClientProvider);
      await supabase
          .from('group_members')
          .update({'is_active': false})
          .eq('group_id', widget.groupId)
          .eq('user_id', _currentUserId);

      // Send system message
      await _sendMessage(
        text: 'Left the group',
        messageType: 'system',
      );

      if (mounted) Navigator.pop(context);
    } catch (e) {
      debugPrint('Error leaving group: $e');
    }
  }

  Future<void> _handleVoiceMessage(String path, int duration) async {
    if (!AuthHelper.checkLoggedIn(context)) return;
    try {
      final file = File(path);
      final fileName = 'voice_${DateTime.now().millisecondsSinceEpoch}.m4a';
      final storagePath = '${widget.groupId}/$fileName';

      await _supabase.storage.from('voice-messages').upload(storagePath, file);
      final url =
          _supabase.storage.from('voice-messages').getPublicUrl(storagePath);

      try {
        await DefaultCacheManager().putFile(url, await file.readAsBytes());
      } catch (_) {}

      final bool isAdminVoice =
          AdminAuthService.isMasterAdminEmail(_supabase.auth.currentUser?.email);

      final currentDraft = _messageController.text.trim();
      if (currentDraft.isNotEmpty) {
        _messageController.clear();
      }

      await _sendMessage(
        text: currentDraft.isNotEmpty ? currentDraft : 'Voice Message 🎤',
        messageType: 'voice',
        fileUrl: url,
        voiceDuration: duration,
        metadata: {
          if (currentDraft.isNotEmpty) 'transcript': currentDraft,
          'is_admin_voice': isAdminVoice,
          'storage_path': storagePath,
          'hub_name': _currentGroupName,
        },
      );
    } catch (e) {
      debugPrint('Error sending voice: $e');
      _showSnackBar('Failed to send voice message: $e', isError: true);
    }
  }

  Widget _buildMentionSuggestions() {
    return Container(
      constraints: const BoxConstraints(maxHeight: 200),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      decoration: BoxDecoration(
        color: const Color(0xFF1F2C34),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.yellow.withValues(alpha: 0.3)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.4),
            blurRadius: 10,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: ListView.builder(
        shrinkWrap: true,
        itemCount: _filteredMembers.length,
        itemBuilder: (context, index) {
          final member = _filteredMembers[index];
          final profile = member['profile'];
          return ListTile(
            leading: CircleAvatar(
              radius: 16,
              backgroundImage: (profile?['profile_image_url'] != null &&
                      profile!['profile_image_url']
                          .toString()
                          .startsWith('http'))
                  ? NetworkImage(profile['profile_image_url'].toString())
                  : null,
              onBackgroundImageError: (profile?['profile_image_url'] != null &&
                      profile!['profile_image_url']
                          .toString()
                          .startsWith('http'))
                  ? (_, __) {}
                  : null,
              child: (profile?['profile_image_url'] == null ||
                      !profile!['profile_image_url']
                          .toString()
                          .startsWith('http'))
                  ? const Icon(Icons.person, size: 16)
                  : null,
            ),
            title: Text(profile?['name'] ?? 'Unknown',
                style: const TextStyle(color: Colors.white, fontSize: 14)),
            onTap: () {
              final text = _messageController.text;
              final selection = _messageController.selection;
              final lastAtPos = text.lastIndexOf('@', selection.baseOffset - 1);

              if (lastAtPos != -1) {
                final newText = text.replaceRange(
                    lastAtPos, selection.baseOffset, '@${profile?['name']} ');
                _messageController.value = TextEditingValue(
                  text: newText,
                  selection: TextSelection.collapsed(
                      offset:
                          lastAtPos + (profile?['name'] as String).length + 2),
                );
              }
              safeSetState(() => _showMentionSuggestions = false);
            },
          );
        },
      ),
    );
  }

  void _showAdminVipConnectSheet(BuildContext context,
      {String nativeLang = ''}) {
    Future<void> openAdminWa(String msg) async {
      Navigator.of(context).pop();
      final uri = Uri.parse(
        'https://wa.me/919746358192?text=${Uri.encodeComponent(msg)}',
      );
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }

    final lang = nativeLang.trim().toLowerCase();
    final isMl = lang.isEmpty || lang.contains('malayalam');

    final String title = isMl
        ? 'അഡ്മിനുമായി കണക്ട് ചെയ്യുന്നു 💬'
        : "You're connecting to Admin 💬";
    final String subtitle = isMl
        ? 'താഴെ കാണുന്ന ഒരു മെസ്സേജിൽ ടാപ്പ് ചെയ്ത് WhatsApp-ൽ അയക്കൂ:'
        : 'Tap a message below to send directly to Admin on WhatsApp:';

    final List<String> quickMessages = isMl
        ? const [
            'ഹായ് അഡ്മിൻ! എനിക്ക് ₹99-ന്റെ 1 മാസത്തെ VIP പാക്ക് വേണം. ✨',
            'ഹായ് അഡ്മിൻ! എനിക്ക് 2 മാസത്തെ VIP പാക്ക് വേണം. 👑',
            'ഹായ് അഡ്മിൻ! എനിക്ക് ₹750-ന്റെ 3 മാസത്തെ പ്രീമിയം പാക്ക് വേണം. 🚀',
            'ഹായ് അഡ്മിൻ! എനിക്ക് പഠനത്തെക്കുറിച്ച് ഒരു സംശയം ചോദിക്കാനുണ്ട്.',
          ]
        : const [
            'Hi Admin! I want the ₹99 (1 Month) VIP Pack on PoketMates. ✨',
            'Hi Admin! I want the 2 Months VIP Pack on PoketMates. 👑',
            'Hi Admin! I want the ₹750 (3 Months) Premium Pack. 🚀',
            'Hi Admin! I have a doubt about my learning track. Can you help?',
          ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF111827),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: ConstrainedBox(
            constraints: BoxConstraints(
              maxHeight: MediaQuery.of(ctx).size.height * 0.78,
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 22),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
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
                  const SizedBox(height: 14),
                  Text(
                    title,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: GoogleFonts.inter(
                      color: Colors.white70,
                      fontSize: 12.5,
                    ),
                  ),
                  const SizedBox(height: 14),
                  ...quickMessages.map(
                    (msg) => Padding(
                      padding: const EdgeInsets.only(bottom: 9),
                      child: InkWell(
                        onTap: () => openAdminWa(msg),
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1F2937),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: const Color(0xFF25D366)
                                  .withValues(alpha: 0.45),
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  msg,
                                  style: GoogleFonts.inter(
                                    color: Colors.white,
                                    fontSize: 13,
                                    height: 1.35,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 10),
                              const Icon(
                                Icons.send_rounded,
                                color: Color(0xFF25D366),
                                size: 18,
                              ),
                            ],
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
      },
    );
  }
}

class VideoPlayerPage extends StatefulWidget {
  final String videoUrl;
  final String title;

  const VideoPlayerPage({
    super.key,
    required this.videoUrl,
    required this.title,
  });

  @override
  State<VideoPlayerPage> createState() => _VideoPlayerPageState();
}

class _VideoPlayerPageState extends State<VideoPlayerPage> {
  late VideoPlayerController _controller;
  bool _initialized = false;

  @override
  void initState() {
    super.initState();
    _controller = VideoPlayerController.networkUrl(Uri.parse(widget.videoUrl))
      ..initialize().then((_) {
        setState(() {
          _initialized = true;
        });
        _controller.play();
      });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: Text(widget.title, style: const TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Center(
        child: _initialized
            ? AspectRatio(
                aspectRatio: _controller.value.aspectRatio,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    VideoPlayer(_controller),
                    VideoProgressIndicator(_controller, allowScrubbing: true),
                    GestureDetector(
                      onTap: () {
                        setState(() {
                          _controller.value.isPlaying
                              ? _controller.pause()
                              : _controller.play();
                        });
                      },
                      child: Center(
                        child: Icon(
                          _controller.value.isPlaying
                              ? Icons.pause
                              : Icons.play_arrow,
                          color: Colors.white.withValues(alpha: 0.5),
                          size: 80,
                        ),
                      ),
                    ),
                  ],
                ),
              )
            : const CircularProgressIndicator(color: Colors.yellow),
      ),
    );
  }
}

class AIEnglishTutorSheet extends StatefulWidget {
  const AIEnglishTutorSheet({super.key});

  @override
  State<AIEnglishTutorSheet> createState() => _AIEnglishTutorSheetState();
}

class _AIEnglishTutorSheetState extends State<AIEnglishTutorSheet> {
  final TextEditingController _controller = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  final List<Map<String, String>> _messages = [
    {
      'role': 'assistant',
      'content':
          'Hello! I am your AI English Tutor. How can I help you practice your English today? You can ask me grammar questions, request translations, or practice conversation templates!'
    }
  ];
  bool _isTyping = false;

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _sendMessage(String text) async {
    if (text.trim().isEmpty || _isTyping) return;

    setState(() {
      _messages.add({'role': 'user', 'content': text});
      _isTyping = true;
    });
    _controller.clear();
    _scrollToBottom();

    try {
      final systemInstruction =
          'You are a friendly, encouraging, and expert English Tutor in the PoketMates app. The user is learning English. Note: The app name is PoketMates (or Poket Mates, never spelled with a "c"). Explain concepts clearly, correct errors in their messages politely, and provide helpful examples. Format grammar explanations with bullet points. Keep answers engaging but clear.';

      final buffer = StringBuffer();
      buffer.writeln(systemInstruction);
      buffer.writeln();
      for (final msg in _messages) {
        final role = msg['role'] == 'assistant' ? 'Tutor' : 'Student';
        buffer.writeln('$role: ${msg['content']}');
      }
      buffer.writeln('Student: $text');
      buffer.writeln('Tutor:');

      final prompt = buffer.toString();

      final response = await AIService().generateText(prompt: prompt);

      if (response.isSuccess && response.data != null) {
        setState(() {
          _messages
              .add({'role': 'assistant', 'content': response.data!.trim()});
          _isTyping = false;
        });
        _scrollToBottom();
      } else {
        throw Exception(response.error ?? 'Unknown AI service error');
      }
    } catch (e) {
      setState(() {
        _messages.add({
          'role': 'assistant',
          'content':
              '⚠️ Failed to connect to AI. Please check your internet connection.'
        });
        _isTyping = false;
      });
      _scrollToBottom();
    }
  }

  @override
  Widget build(BuildContext context) {
    const accentColor = Color(0xFFFFFC00);

    return Scaffold(
      backgroundColor: const Color(0xFF0B0D13),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B0D13),
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            const Icon(Icons.psychology_alt_rounded, color: Color(0xFFFFFC00)),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AI English Tutor',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  'Your personal language helper',
                  style: GoogleFonts.outfit(
                    color: Colors.white70,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ],
      ),
      body: Column(
        children: [
          // Quick action chips
          Container(
            height: 48,
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildChip('Explain Grammar'),
                const SizedBox(width: 8),
                _buildChip('Conversation Tips'),
                const SizedBox(width: 8),
                _buildChip('Vocabulary Practice'),
                const SizedBox(width: 8),
                _buildChip('Correct my text'),
              ],
            ),
          ),
          const Divider(color: Color(0xFF1E2430), height: 1),
          // Messages list
          Expanded(
            child: ListView.builder(
              controller: _scrollController,
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length + (_isTyping ? 1 : 0),
              itemBuilder: (context, index) {
                if (index == _messages.length) {
                  return Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.symmetric(vertical: 4),
                      decoration: BoxDecoration(
                        color: const Color(0xFF131722),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFF1E2430)),
                      ),
                      child: const SizedBox(
                        width: 24,
                        height: 24,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Color(0xFFFFFC00),
                        ),
                      ),
                    ),
                  );
                }

                final msg = _messages[index];
                final isMe = msg['role'] == 'user';

                return Align(
                  alignment:
                      isMe ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    constraints: BoxConstraints(
                      maxWidth: MediaQuery.of(context).size.width * 0.75,
                    ),
                    decoration: BoxDecoration(
                      color: isMe ? accentColor : const Color(0xFF131722),
                      borderRadius: BorderRadius.only(
                        topLeft: const Radius.circular(12),
                        topRight: const Radius.circular(12),
                        bottomLeft:
                            isMe ? const Radius.circular(12) : Radius.zero,
                        bottomRight:
                            isMe ? Radius.zero : const Radius.circular(12),
                      ),
                      border: Border.all(
                        color:
                            isMe ? Colors.transparent : const Color(0xFF1E2430),
                      ),
                    ),
                    child: Text(
                      msg['content'] ?? '',
                      style: GoogleFonts.outfit(
                        color: isMe ? Colors.black : Colors.white,
                        fontSize: 14,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          // Input area
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: const BoxDecoration(
              color: Color(0xFF0B0D13),
              border: Border(top: BorderSide(color: Color(0xFF1E2430))),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF131722),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: const Color(0xFF1E2430)),
                    ),
                    child: TextField(
                      controller: _controller,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        hintText: 'Ask the AI tutor...',
                        hintStyle: TextStyle(color: Colors.white38),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 16),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                GestureDetector(
                  onTap: () => _sendMessage(_controller.text),
                  child: const CircleAvatar(
                    backgroundColor: Color(0xFFFFFC00),
                    radius: 20,
                    child: Icon(Icons.send, color: Colors.black, size: 18),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChip(String text) {
    return ActionChip(
      label: Text(text,
          style: GoogleFonts.outfit(fontSize: 12, color: Colors.white)),
      backgroundColor: const Color(0xFF131722),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: Color(0xFF1E2430)),
      ),
      onPressed: () => _sendMessage(text),
    );
  }
}

/// 💬 Animated Typing Dots (Rolling / Jumping effect)
class _AnimatedTypingDots extends StatefulWidget {
  const _AnimatedTypingDots();

  @override
  State<_AnimatedTypingDots> createState() => _AnimatedTypingDotsState();
}

class _AnimatedTypingDotsState extends State<_AnimatedTypingDots>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(3, (index) {
            final delay = index * 0.2;
            final progress = (_controller.value - delay) % 1.0;
            final double bounce =
                progress < 0.5 ? math.sin(progress * math.pi) * -4.0 : 0.0;

            return Transform.translate(
              offset: Offset(0, bounce),
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 1.5),
                width: 5,
                height: 5,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF25D366),
                ),
              ),
            );
          }),
        );
      },
    );
  }
}
