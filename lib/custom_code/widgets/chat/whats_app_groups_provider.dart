import 'package:pocket_mates_app/custom_code/services/pocket_pinned_conversations_service.dart';
import 'package:pocket_mates_app/custom_code/services/in_app_notification_service.dart';
import 'dart:async';
import 'dart:convert';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';

import 'package:shared_preferences/shared_preferences.dart';

import 'package:flutter/foundation.dart';
import 'package:pocket_mates_app/custom_code/services/local_sync_server.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_robot_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_president_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_tutorial_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_mate_service.dart';
import 'package:pocket_mates_app/custom_code/services/vibes_seen_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_island_group_service.dart';
import 'package:pocket_mates_app/custom_code/services/poket_cosmos_allocation_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocketgang_tools_service.dart';

part 'whats_app_groups_provider.g.dart';

// Models
class ChatConversation {
  final String id;
  final String name;
  final String? imageUrl;
  final String? lastMessage;
  final DateTime? lastMessageTime;
  final int unreadCount;
  final int otherUnreadCount;
  final bool isGroup;
  final String? lastSenderId;
  final String? lastMessageType;
  final bool hasAdminAutomation;
  final bool isOnline;
  final DateTime? lastSeen;
  final bool isNotification;
  final String? notificationType;
  final String? sourceId;
  final String? notificationStatus;
  final bool hasStatus;
  final bool hasUnwatchedStatus;
  final List<Map<String, dynamic>>? statusData;
  final bool isTool;
  final String? toolTitle;
  final bool isPinned;
  final bool isActiveTimer;
  final String? taskTitle;
  final String? teamName;
  final DateTime? timerStartTime;
  final Map<String, dynamic>? teamData;
  final Map<String, dynamic>? avatarConfig;
  final String? snapMediaUrl;
  final String? snapCaption;

  ChatConversation({
    required this.id,
    required this.name,
    this.imageUrl,
    this.lastMessage,
    this.lastMessageTime,
    this.unreadCount = 0,
    this.otherUnreadCount = 0,
    required this.isGroup,
    this.lastSenderId,
    this.lastMessageType,
    this.hasAdminAutomation = false,
    this.isOnline = false,
    this.lastSeen,
    this.isNotification = false,
    this.notificationType,
    this.sourceId,
    this.notificationStatus,
    this.hasStatus = false,
    this.hasUnwatchedStatus = false,
    this.statusData,
    this.isTool = false,
    this.toolTitle,
    this.isPinned = false,
    this.isActiveTimer = false,
    this.taskTitle,
    this.teamName,
    this.timerStartTime,
    this.teamData,
    this.avatarConfig,
    this.snapMediaUrl,
    this.snapCaption,
  });

  factory ChatConversation.fromActiveTimer(Map<String, dynamic> json) {
    return ChatConversation(
      id: 'timer_${json['id']}',
      name: json['teams']?['name'] ?? 'Task Timer',
      taskTitle: json['title'],
      teamName: json['teams']?['name'],
      timerStartTime: json['timer_started_at'] != null
          ? DateTime.parse(json['timer_started_at']).toLocal()
          : null,
      teamData: json['teams'],
      lastMessage: 'Live Tracking: ${json['title']}',
      lastMessageTime: json['timer_started_at'] != null
          ? DateTime.parse(json['timer_started_at'])
          : DateTime.now(),
      unreadCount: 0,
      isGroup: false,
      isActiveTimer: true,
      isPinned: true, // Show at top
    );
  }

  factory ChatConversation.fromGroupJson(Map<String, dynamic> json,
      {bool isPinned = false}) {
    // This expects the 'groups' join result from group_members select
    final groupData = json['groups'] ?? json;
    return ChatConversation(
      id: groupData['id'] ?? '',
      name: groupData['name'] ?? 'Unnamed Group',
      imageUrl: groupData['group_image_url'],
      lastMessage: groupData['last_message'],
      lastMessageTime: groupData['last_message_time'] != null
          ? DateTime.parse(groupData['last_message_time'])
          : null,
      unreadCount: 0, // Fetched dynamically
      isGroup: true,
      isPinned: isPinned,
    );
  }

  factory ChatConversation.fromPersonalJson(
    Map<String, dynamic> json, {
    required String currentUserId,
    required Map<String, dynamic>? otherProfile,
    bool hasStatus = false,
    bool hasUnwatchedStatus = false,
    List<Map<String, dynamic>>? statusData,
    bool isPinned = false,
  }) {
    Map<String, dynamic>? avatarCfg;
    if (otherProfile != null) {
      final score = (otherProfile['pocket_score'] as num?)?.toInt() ??
          (otherProfile['learning_points'] as num?)?.toInt() ??
          (otherProfile['xp'] as num?)?.toInt() ??
          0;
      final stage = (otherProfile['learning_day'] as num?)?.toInt() ??
          (otherProfile['learning_stage'] as num?)?.toInt() ??
          (otherProfile['stage'] as num?)?.toInt() ??
          (otherProfile['level'] as num?)?.toInt() ??
          1;
      final talisman = otherProfile['equipped_talisman']?.toString() ??
          otherProfile['talisman_id']?.toString();
      if (otherProfile['avatar_config'] != null &&
          otherProfile['avatar_config'] is Map) {
        avatarCfg = Map<String, dynamic>.from(otherProfile['avatar_config']);
        avatarCfg['stage'] = stage;
        if (talisman != null) avatarCfg['talismanId'] = talisman;
      } else {
        avatarCfg = {
          'stage': stage,
          if (talisman != null) 'talismanId': talisman,
        };
      }
    }

    // This expects a row from the 'conversations' table
    return ChatConversation(
      id: otherProfile?['user_id'] ??
          (json['user1_id'] == currentUserId
              ? json['user2_id']
              : json['user1_id']) ??
          '',
      name: otherProfile?['name'] ?? 'Unknown User',
      imageUrl: otherProfile?['profile_image_url'],
      lastMessage: json['last_message'],
      lastMessageTime: json['last_message_time'] != null
          ? DateTime.parse(json['last_message_time']).toLocal()
          : json['updated_at'] != null
              ? DateTime.parse(json['updated_at']).toLocal()
              : null,
      unreadCount: (json['last_sender_id'] == currentUserId)
          ? 0
          : (json['unread_count'] ?? 0),
      otherUnreadCount: (json['last_sender_id'] == currentUserId)
          ? (json['unread_count'] ?? 0)
          : 0,
      isGroup: false,
      lastSenderId: json['last_sender_id'] as String?,
      hasStatus: hasStatus,
      hasUnwatchedStatus: hasUnwatchedStatus,
      statusData: statusData,
      isPinned: isPinned,
      avatarConfig: avatarCfg,
    );
  }

  factory ChatConversation.fromNotification(Map<String, dynamic> json) {
    return ChatConversation(
      id: json['id'] ?? '',
      name: 'Notification',
      lastMessage: json['message'],
      lastMessageTime: json['created_at'] != null
          ? DateTime.parse(json['created_at']).toLocal()
          : DateTime.now(),
      unreadCount: 1,
      isGroup: false,
      isNotification: true,
      notificationType: json['type'],
      sourceId: json['sender_id'] ?? json['source_id'],
      notificationStatus: json['status'] ?? 'pending',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'lastMessage': lastMessage,
      'lastMessageTime': lastMessageTime?.toIso8601String(),
      'unreadCount': unreadCount,
      'otherUnreadCount': otherUnreadCount,
      'isGroup': isGroup,
      'lastSenderId': lastSenderId,
      'lastMessageType': lastMessageType,
      'hasAdminAutomation': hasAdminAutomation,
      'isOnline': isOnline,
      'lastSeen': lastSeen?.toIso8601String(),
      'isNotification': isNotification,
      'notificationType': notificationType,
      'sourceId': sourceId,
      'notificationStatus': notificationStatus,
      'hasStatus': hasStatus,
      'hasUnwatchedStatus': hasUnwatchedStatus,
      'statusData': statusData,
      'isTool': isTool,
      'toolTitle': toolTitle,
      'isPinned': isPinned,
      'snapMediaUrl': snapMediaUrl,
      'snapCaption': snapCaption,
    };
  }

  factory ChatConversation.fromJson(Map<dynamic, dynamic> jsonMap) {
    final json = Map<String, dynamic>.from(jsonMap);
    return ChatConversation(
      id: json['id'],
      name: json['name'],
      imageUrl: json['imageUrl'],
      lastMessage: json['lastMessage'],
      lastMessageTime: json['lastMessageTime'] != null
          ? DateTime.parse(json['lastMessageTime'])
          : null,
      unreadCount: json['unreadCount'] ?? 0,
      otherUnreadCount: json['otherUnreadCount'] ?? 0,
      isGroup: json['isGroup'] ?? false,
      lastSenderId: json['lastSenderId'],
      lastMessageType: json['lastMessageType'],
      hasAdminAutomation: json['hasAdminAutomation'] ?? false,
      isOnline: json['isOnline'] ?? false,
      lastSeen:
          json['lastSeen'] != null ? DateTime.parse(json['lastSeen']) : null,
      isNotification: json['isNotification'] ?? false,
      notificationType: json['notificationType'],
      sourceId: json['sourceId'],
      notificationStatus: json['notificationStatus'],
      hasStatus: json['hasStatus'] ?? false,
      hasUnwatchedStatus: json['hasUnwatchedStatus'] ?? false,
      statusData: json['statusData'] != null
          ? (json['statusData'] as List)
              .map((e) => Map<String, dynamic>.from(e))
              .toList()
          : null,
      isTool: json['isTool'] ?? false,
      toolTitle: json['toolTitle'],
      isPinned: json['isPinned'] ?? false,
      snapMediaUrl: json['snapMediaUrl'],
      snapCaption: json['snapCaption'],
    );
  }
}

// Provider for Supabase Client
@riverpod
SupabaseClient supabaseClient(Ref ref) => SupaFlow.client;

// Provider for Current User ID
@riverpod
String currentUserId(Ref ref) {
  return ref.watch(supabaseClientProvider).auth.currentUser?.id ?? '';
}

@riverpod
Future<String?> currentProfileId(Ref ref) async {
  final userId = ref.watch(currentUserIdProvider);
  if (userId.isEmpty) return null;

  final supabase = ref.watch(supabaseClientProvider);
  try {
    final response = await supabase
        .from('profile')
        .select('id')
        .eq('user_id', userId)
        .maybeSingle();
    return response?['id'] as String?;
  } catch (e) {
    return null;
  }
}

// Combined Conversations Provider
@riverpod
class Conversations extends _$Conversations {
  late SupabaseClient _supabase;
  RealtimeChannel? _combinedChannel;
  Timer? _debounceTimer;

  @override
  FutureOr<List<ChatConversation>> build() async {
    _supabase = ref.watch(supabaseClientProvider);
    final userId = ref.watch(currentUserIdProvider);

    if (userId.isEmpty) return [];

    // Setup real-time subscriptions
    _setupRealtimeSubscriptions(userId);

    // Cleanup on dispose
    ref.onDispose(() {
      _combinedChannel?.unsubscribe();
      _debounceTimer?.cancel();
    });

    List<ChatConversation> cached = [];
    try {
      // Fetch initial data
      final profileId = await ref.watch(currentProfileIdProvider.future);

      // Try to load from cache first for instant display
      try {
        cached = await _loadFromCache(userId);
      } catch (e) {
        debugPrint('Cache load failed: $e');
      }

      if (cached.isNotEmpty) {
        // Fetch fresh data in background
        _fetchConversations(userId, profileId).then((fresh) {
          if (ref.mounted) {
            state = AsyncValue.data(fresh);
          }
        }).catchError((e) {
          debugPrint('Error fetching background conversations: $e');
        });
        return cached;
      }

      return await _fetchConversations(userId, profileId);
    } catch (e) {
      debugPrint('Unhandled error in Conversations build: $e');
      if (cached.isNotEmpty) return cached;
      return [];
    }
  }

  Future<List<ChatConversation>> _loadFromCache(String userId) async {
    return LocalSyncServer().getCachedConversations(userId, prefix: 'adult_');
  }

  Future<void> _saveToCache(String userId, List<ChatConversation> list) async {
    await LocalSyncServer().saveConversations(userId, list, prefix: 'adult_');
  }

  void _setupRealtimeSubscriptions(String userId) {
    // Single robust channel for all conversation-related updates
    _combinedChannel = _supabase
        .channel('public:conversations_updates')
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'groups',
          callback: (payload) => _debouncedRefresh(),
        )
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'conversations',
          callback: (payload) => _debouncedRefresh(),
        )
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'messages',
          callback: (payload) {
            try {
              final rec = payload.newRecord;
              if (rec.isNotEmpty) {
                final sId = rec['sender_id']?.toString() ?? '';
                final rId = rec['receiver_id']?.toString() ?? '';
                if (sId == userId || rId == userId) {
                  final partnerId = (sId == userId) ? rId : sId;
                  var msgText =
                      (rec['message_text'] ?? rec['content'])?.toString() ?? '';
                  if (msgText.trim().isEmpty) {
                    final type = rec['message_type']?.toString() ?? '';
                    msgText = type == 'voice'
                        ? '🎤 Voice Message'
                        : (type == 'snap'
                            ? '⚡ Pocket Snap'
                            : (type == 'gallery'
                                ? '🎨 Artwork'
                                : ((rec['file_url'] ?? '').toString().isNotEmpty
                                    ? '📎 Attachment'
                                    : '')));
                  }
                  final dt = DateTime.tryParse(
                          rec['created_at']?.toString() ?? '') ??
                      DateTime.now();
                  if (partnerId.isNotEmpty && msgText.isNotEmpty) {
                    updateLastMessage(
                      conversationId: partnerId,
                      message: msgText,
                      time: dt,
                      senderId: sId,
                    );
                  }
                }
              }
            } catch (_) {}
            _debouncedRefresh();
          },
        )
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'statuses',
          callback: (payload) => _debouncedRefresh(),
        )
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'notifications', // Listen to notifications table
          callback: (payload) => _debouncedRefresh(),
        )
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'group_messages',
          callback: (payload) {
            // Rolling-window trims emit bursts of DELETE events; they never
            // change the latest preview, so don't refetch the whole list.
            if (payload.eventType == PostgresChangeEvent.delete) return;
            try {
              final rec = payload.newRecord;
              if (payload.eventType == PostgresChangeEvent.insert &&
                  rec.isNotEmpty) {
                final gId = rec['group_id']?.toString() ?? '';
                final sId = rec['sender_id']?.toString() ?? '';
                final type = rec['message_type']?.toString() ?? 'text';
                var text = rec['message_text']?.toString() ?? '';
                if (text.isEmpty) {
                  text = type == 'voice'
                      ? '🎤 Voice Message'
                      : (type == 'snap'
                          ? '⚡ Pocket Snap'
                          : (type == 'gallery' ? '🎨 Artwork' : 'Attachment'));
                }
                final dt =
                    DateTime.tryParse(rec['created_at']?.toString() ?? '') ??
                        DateTime.now();
                if (gId.isNotEmpty) {
                  updateGroupLastMessage(
                    groupId: gId,
                    message: text,
                    time: dt,
                    senderId: sId,
                  );
                }
              }
            } catch (_) {}
            _debouncedRefresh();
          },
        )
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'team_tasks', // Listen for timer start/stop
          callback: (payload) => _debouncedRefresh(),
        )
        .subscribe();
  }

  void _debouncedRefresh() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 150), () async {
      if (ref.mounted) {
        // Manually refresh instead of invalidating to prevent loading flash
        final userId = ref.read(currentUserIdProvider);
        if (userId.isEmpty) return;

        try {
          final profileId = await ref.read(currentProfileIdProvider.future);
          final fresh = await _fetchConversations(userId, profileId);
          state = AsyncValue.data(fresh);
        } catch (e) {
          debugPrint('Error refreshing conversations: $e');
        }
      }
    });
  }

  /// Immediately fetches and updates conversations state without debounce delay
  Future<void> refreshNow() async {
    _debounceTimer?.cancel();
    final userId = ref.read(currentUserIdProvider);
    if (userId.isEmpty) return;

    try {
      final profileId = await ref.read(currentProfileIdProvider.future);
      final fresh = await _fetchConversations(userId, profileId);
      state = AsyncValue.data(fresh);
    } catch (e) {
      debugPrint('Error in refreshNow conversations: $e');
    }
  }

  /// Instantly updates the conversation tile in-memory when a message is sent or received
  void updateLastMessage({
    required String conversationId,
    required String message,
    required DateTime time,
    required String senderId,
  }) {
    state.whenData((conversations) {
      final updatedList = conversations.map((c) {
        if (c.id == conversationId) {
          return ChatConversation(
            id: c.id,
            name: c.name,
            imageUrl: c.imageUrl,
            lastMessage: message,
            lastMessageTime: time,
            // Incoming message from this contact -> unread +1, unless the chat is
            // currently open on screen (then it is read immediately).
            unreadCount: (senderId == c.id)
                ? (InAppNotificationService.currentActiveChatId == c.id
                    ? 0
                    : c.unreadCount + 1)
                : 0,
            otherUnreadCount: (senderId != c.id) ? 1 : 0,
            isGroup: c.isGroup,
            lastSenderId: senderId,
            isOnline: c.isOnline,
            lastSeen: c.lastSeen,
            isNotification: c.isNotification,
            notificationType: c.notificationType,
            sourceId: c.sourceId,
            notificationStatus: c.notificationStatus,
            hasStatus: c.hasStatus,
            statusData: c.statusData,
            isTool: c.isTool,
            toolTitle: c.toolTitle,
            isPinned: c.isPinned,
            isActiveTimer: c.isActiveTimer,
            taskTitle: c.taskTitle,
            teamName: c.teamName,
            timerStartTime: c.timerStartTime,
            teamData: c.teamData,
            avatarConfig: c.avatarConfig,
            snapMediaUrl: c.snapMediaUrl,
            snapCaption: c.snapCaption,
          );
        }
        return c;
      }).toList();

      final uid = ref.read(currentUserIdProvider);
      updatedList.sort((a, b) => _compareConversations(a, b, uid));

      state = AsyncValue.data(updatedList);
    });
  }

  /// Instantly updates a community/group card (preview, time, unread/activity
  /// dot) when a message is inserted by ANYONE (realtime) — no refetch needed.
  void updateGroupLastMessage({
    required String groupId,
    required String message,
    required DateTime time,
    required String senderId,
  }) {
    final uid = ref.read(currentUserIdProvider);
    state.whenData((conversations) {
      var changed = false;
      final updatedList = conversations.map((c) {
        if (!c.isGroup || c.id != groupId) return c;
        // Ignore out-of-order/older events so the preview never goes backwards.
        final cur = c.lastMessageTime;
        if (cur != null && time.isBefore(cur)) return c;
        changed = true;
        final isMine = senderId == uid;
        return ChatConversation(
          id: c.id,
          name: c.name,
          imageUrl: c.imageUrl,
          lastMessage: message,
          lastMessageTime: time,
          unreadCount: (isMine ||
                  InAppNotificationService.currentActiveChatId == c.id)
              ? c.unreadCount
              : c.unreadCount + 1,
          otherUnreadCount: c.otherUnreadCount,
          isGroup: c.isGroup,
          lastSenderId: senderId,
          isOnline: c.isOnline,
          lastSeen: c.lastSeen,
          isNotification: c.isNotification,
          notificationType: c.notificationType,
          sourceId: c.sourceId,
          notificationStatus: c.notificationStatus,
          hasStatus: c.hasStatus,
          hasUnwatchedStatus: c.hasUnwatchedStatus,
          statusData: c.statusData,
          isTool: c.isTool,
          toolTitle: c.toolTitle,
          isPinned: c.isPinned,
          isActiveTimer: c.isActiveTimer,
          taskTitle: c.taskTitle,
          teamName: c.teamName,
          timerStartTime: c.timerStartTime,
          teamData: c.teamData,
          avatarConfig: c.avatarConfig,
          snapMediaUrl: c.snapMediaUrl,
          snapCaption: c.snapCaption,
        );
      }).toList();
      if (!changed) return;
      updatedList.sort((a, b) => _compareConversations(a, b, uid));
      state = AsyncValue.data(updatedList);
    });
  }

  static bool _isAdminPriorityUserChat(ChatConversation c) {
    return !c.isGroup &&
        !c.isTool &&
        !c.isNotification &&
        !c.isActiveTimer &&
        !PocketRobotService.isRobotId(c.id) &&
        !PocketPresidentService.isPresidentId(c.id) &&
        !PocketTutorialService.isTutorialId(c.id) &&
        c.lastMessage != null &&
        c.lastMessage!.trim().isNotEmpty;
  }

  static int _compareConversations(
      ChatConversation a, ChatConversation b, String userId) {
    if (userId == PocketMateService.masterAdminUserId) {
      final aUser = _isAdminPriorityUserChat(a);
      final bUser = _isAdminPriorityUserChat(b);
      if (aUser && !bUser) return -1;
      if (!aUser && bUser) return 1;
      if (aUser && bUser) {
        final aTime = a.lastMessageTime;
        final bTime = b.lastMessageTime;
        if (aTime != null && bTime != null) return bTime.compareTo(aTime);
        if (aTime != null) return -1;
        if (bTime != null) return 1;
      }
    } else {
      // Put Master Admin above President when Admin has an unread/newer message
      if (a.id == PocketMateService.masterAdminUserId &&
          PocketPresidentService.isPresidentId(b.id)) {
        if (a.lastMessageTime != null &&
            (a.unreadCount > 0 ||
                b.lastMessageTime == null ||
                a.lastMessageTime!.isAfter(b.lastMessageTime!))) {
          return -1;
        }
      }
      if (b.id == PocketMateService.masterAdminUserId &&
          PocketPresidentService.isPresidentId(a.id)) {
        if (b.lastMessageTime != null &&
            (b.unreadCount > 0 ||
                a.lastMessageTime == null ||
                b.lastMessageTime!.isAfter(a.lastMessageTime!))) {
          return 1;
        }
      }
    }
    if (a.isPinned && !b.isPinned) return -1;
    if (!a.isPinned && b.isPinned) return 1;
    final aTime = a.lastMessageTime;
    final bTime = b.lastMessageTime;
    if (aTime == null && bTime == null) return 0;
    if (aTime == null) return 1;
    if (bTime == null) return -1;
    return bTime.compareTo(aTime);
  }

  Future<List<ChatConversation>> _fetchConversations(
      String userId, String? profileId) async {
    try {
      debugPrint('Fetching conversations for user: $userId');
      // Fetch groups and personal chats in parallel
      final groupsFuture = _fetchGroups(userId, profileId);
      final personalFuture = _fetchPersonalChats(userId);
      final notificationsFuture =
          _fetchNotifications(userId); // Fetch notifications
      final timersFuture = _fetchActiveTimers(userId);

      final results = await Future.wait(
          [groupsFuture, personalFuture, notificationsFuture, timersFuture]);

      final List<ChatConversation> groups = results[0];
      final List<ChatConversation> personal = results[1];
      final List<ChatConversation> notifications = results[2];
      final List<ChatConversation> activeTimers = results[3];

      debugPrint(
          'Fetched ${groups.length} groups, ${personal.length} personal chats, ${notifications.length} notifications');

      final prefs = await SharedPreferences.getInstance();

      // Load Pinned Status (Cloud synchronized + offline cached)
      final pinnedIds = await PocketPinnedConversationsService.instance
          .getPinnedConversationIds(userId);

      // Default-pin Poket Focus for all learners once (long-press can unpin anytime)
      const flagshipTitle = 'Poket Focus';
      const flagshipPinnedId = 'tool_Poket Focus';
      if (prefs.getBool('poket_focus_default_pinned_done_$userId') != true) {
        await prefs.setBool('poket_focus_default_pinned_done_$userId', true);
        if (!pinnedIds.contains(flagshipPinnedId)) {
          await PocketPinnedConversationsService.instance.togglePinConversation(
            userId: userId,
            conversationId: flagshipPinnedId,
          );
          pinnedIds.add(flagshipPinnedId);
        }
      }

      // Load Favorited Tools (Ensure Schedule & flagship tool are ready)
      var favoritedToolsRaw = prefs.getString('favorited_tools_$userId');
      if (favoritedToolsRaw == null || favoritedToolsRaw == '[]') {
        favoritedToolsRaw = prefs.getString('favorited_tools_guest');
      }
      List favoritedTools;
      if (favoritedToolsRaw == null || favoritedToolsRaw == '[]') {
        favoritedTools = [
          {'title': 'Schedule', 'timeAdded': DateTime.now().toIso8601String()},
          {
            'title': flagshipTitle,
            'timeAdded': DateTime.now()
                .subtract(const Duration(seconds: 10))
                .toIso8601String()
          },
        ];
        await prefs.setString(
            'favorited_tools_$userId', jsonEncode(favoritedTools));
        await prefs.setString(
            'favorited_tools_guest', jsonEncode(favoritedTools));
      } else {
        try {
          favoritedTools = jsonDecode(favoritedToolsRaw) as List;
        } catch (_) {
          favoritedTools = [];
        }

        // Purge deleted / legacy / boring micro-tools & normalize naming
        const blockedTitles = {
          'zoyarex',
          'zoyarex admin',
          'zoyarex business',
          'pos tool',
          'pos & billing',
          '1-on-1 english match',
          'voice speaking sprint',
          'test feature',
          'quick poll',
          'split & wish',
        };
        const legacyStudyTitles = {
          'study timer',
          'study & exams',
          'flashcards',
          'goal & habit vault',
          'memory vault',
          'habit tracker',
        };
        final beforeLen = favoritedTools.length;
        bool normalized = false;
        final List<Map<String, dynamic>> cleaned = [];
        final seenTitles = <String>{};
        for (final t in favoritedTools) {
          if (t is! Map) {
            normalized = true;
            continue;
          }
          var rawTitle = (t['title']?.toString() ?? '').trim();
          final lowerTitle = rawTitle.toLowerCase();
          if (rawTitle.isEmpty ||
              lowerTitle.contains('zoyarex') ||
              blockedTitles.contains(lowerTitle)) {
            normalized = true;
            continue;
          }
          if (rawTitle == 'Pocket Spend') {
            rawTitle = 'Poket Spend';
            normalized = true;
          } else if (rawTitle == 'Pocket Focus' ||
              legacyStudyTitles.contains(lowerTitle)) {
            rawTitle = 'Poket Focus';
            normalized = true;
          }
          if (seenTitles.contains(rawTitle)) {
            normalized = true;
            continue;
          }
          seenTitles.add(rawTitle);
          cleaned.add({
            ...Map<String, dynamic>.from(t),
            'title': rawTitle,
          });
        }
        favoritedTools = cleaned;

        final hasSchedule =
            favoritedTools.any((t) => t is Map && t['title'] == 'Schedule');
        if (!hasSchedule) {
          favoritedTools.insert(0, {
            'title': 'Schedule',
            'timeAdded': DateTime.now().toIso8601String(),
          });
        }
        final hasFlagship = favoritedTools.any((t) =>
            t is Map &&
            (t['title'] == flagshipTitle || t['title'] == 'Poket Focus'));
        if (!hasFlagship) {
          favoritedTools.insert(
            favoritedTools.isNotEmpty ? 1 : 0,
            {
              'title': flagshipTitle,
              'timeAdded': DateTime.now()
                  .subtract(const Duration(seconds: 10))
                  .toIso8601String(),
            },
          );
        }
        if (favoritedTools.length != beforeLen ||
            normalized ||
            !hasSchedule ||
            !hasFlagship) {
          await prefs.setString(
              'favorited_tools_$userId', jsonEncode(favoritedTools));
          await prefs.setString(
              'favorited_tools_guest', jsonEncode(favoritedTools));
        }
      }

      final toolChats = favoritedTools.map((t) {
        final timeAddedStr = t['timeAdded'];
        final timeAdded = timeAddedStr != null
            ? DateTime.parse(timeAddedStr)
            : DateTime(2000);
        final titleStr = (t['title'] ?? 'Tool').toString();

        return ChatConversation(
          id: 'tool_$titleStr',
          name: titleStr,
          lastMessage: 'Tap to open your favorited tool',
          lastMessageTime: timeAdded,
          unreadCount: 0,
          isGroup: false,
          isTool: true,
          toolTitle: titleStr,
          isPinned: pinnedIds.contains('tool_$titleStr') ||
              (titleStr == 'Poket Spend' &&
                  pinnedIds.contains('tool_Pocket Spend')),
        );
      }).toList();

      // Update isPinned for groups and strictly keep at most ONE Poket Couple group
      final coupleGroupId =
          prefs.getString('pocket_spend_couple_group_$userId');
      final couplePartnerName =
          prefs.getString('pocket_spend_partner_name_$userId');
      bool addedCoupleGroup = false;
      final List<ChatConversation> updatedGroups = [];
      // Prefer the active coupleGroupId if multiple 💑 groups exist
      final sortedGroups = [...groups]..sort((a, b) {
          if (a.id == coupleGroupId && b.id != coupleGroupId) return -1;
          if (b.id == coupleGroupId && a.id != coupleGroupId) return 1;
          return 0;
        });

      for (final c in sortedGroups) {
        final isCoupleSpace = c.name.startsWith('💑 ') ||
            c.name == 'Poket Couple' ||
            c.id == coupleGroupId;
        if (isCoupleSpace) {
          if (addedCoupleGroup) continue;
          addedCoupleGroup = true;
        }
        updatedGroups.add(
          ChatConversation(
            id: c.id,
            name: isCoupleSpace ? 'Poket Couple' : c.name,
            imageUrl: c.imageUrl,
            lastMessage: isCoupleSpace && couplePartnerName != null
                ? '💑 Private chat with $couplePartnerName'
                : (isCoupleSpace
                    ? '❤️ Tap to add your Couple Partner'
                    : c.lastMessage),
            lastMessageTime: c.lastMessageTime,
            unreadCount: c.unreadCount,
            isGroup: c.isGroup,
            lastSenderId: c.lastSenderId,
            isOnline: c.isOnline,
            lastSeen: c.lastSeen,
            isNotification: c.isNotification,
            notificationType: c.notificationType,
            sourceId: c.sourceId,
            hasStatus: c.hasStatus,
            hasUnwatchedStatus: c.hasUnwatchedStatus,
            statusData: c.statusData,
            isTool: c.isTool,
            toolTitle: c.toolTitle,
            isPinned: pinnedIds.contains(c.id),
          ),
        );
      }

      if (!addedCoupleGroup) {
        updatedGroups.add(
          ChatConversation(
            id: coupleGroupId ?? 'pocket_couple_default',
            name: 'Poket Couple',
            lastMessage: couplePartnerName != null
                ? '💑 Private chat with $couplePartnerName'
                : '❤️ Tap to add your Couple Partner',
            lastMessageTime: DateTime(2024, 1, 1),
            unreadCount: 0,
            isGroup: true,
            isPinned:
                pinnedIds.contains(coupleGroupId ?? 'pocket_couple_default'),
          ),
        );
      }

      final List<ChatConversation> updatedPersonal = personal.map((c) {
        return ChatConversation(
          id: c.id,
          name: c.name,
          imageUrl: c.imageUrl,
          lastMessage: c.lastMessage,
          lastMessageTime: c.lastMessageTime,
          unreadCount: c.unreadCount,
          isGroup: c.isGroup,
          lastSenderId: c.lastSenderId,
          isOnline: c.isOnline,
          lastSeen: c.lastSeen,
          isNotification: c.isNotification,
          notificationType: c.notificationType,
          sourceId: c.sourceId,
          hasStatus: c.hasStatus,
          hasUnwatchedStatus: c.hasUnwatchedStatus,
          statusData: c.statusData,
          isTool: c.isTool,
          toolTitle: c.toolTitle,
          isPinned: pinnedIds.contains(c.id),
          snapMediaUrl: c.snapMediaUrl,
          snapCaption: c.snapCaption,
        );
      }).toList();

      // Include accepted Pocket Robot Mates & trigger occasional snaps
      try {
        PocketRobotService.checkAndTriggerOccasionalRobotSnaps(userId);

        final prefs = await SharedPreferences.getInstance();
        final matesList = prefs.getStringList('pocket_mates_$userId') ?? [];
        final robotMates =
            matesList.where((id) => PocketRobotService.isRobotId(id)).toList();
        for (final robotId in robotMates) {
          final robot = PocketRobotService.getRobotById(robotId);
          if (robot != null) {
            final history =
                await PocketRobotService.getRobotChatHistory(userId, robotId);
            final lastMsgObj = history.isNotEmpty ? history.first : null;
            final isSnap = lastMsgObj != null &&
                (lastMsgObj['message_type'] == 'snap' ||
                    lastMsgObj['metadata']?['is_snap'] == true ||
                    lastMsgObj['message_text']?.toString().contains('Snap') ==
                        true);

            final snapUrl = isSnap
                ? (lastMsgObj['content'] ??
                        lastMsgObj['file_url'] ??
                        lastMsgObj['media_url'])
                    ?.toString()
                : null;
            final snapCaption = isSnap
                ? (lastMsgObj['metadata']?['caption'] ??
                        lastMsgObj['message_text'])
                    ?.toString()
                : null;

            final isUnread = lastMsgObj != null &&
                lastMsgObj['sender_id'] == robot.id &&
                (lastMsgObj['is_read'] == false ||
                    lastMsgObj['metadata']?['is_read'] == false);

            final lastMsg = isSnap
                ? (isUnread ? '⚡ New Snap • Tap to view' : 'Opened Snap')
                : (lastMsgObj != null
                    ? lastMsgObj['message_text']?.toString()
                    : robot.openingMessage);

            final lastTime =
                lastMsgObj != null && lastMsgObj['created_at'] != null
                    ? DateTime.tryParse(lastMsgObj['created_at'].toString()) ??
                        DateTime.now()
                    : DateTime.now();

            final robotVibes =
                await PocketRobotService.getActiveRobotVibes(robot.id);
            final hasStatus = robotVibes.isNotEmpty;
            final isSeen = hasStatus &&
                VibesSeenService.isWatched(
                  currentUserId: userId,
                  userId: robot.id,
                  profileId: robot.id,
                  statuses: robotVibes,
                );
            final hasUnwatchedStatus = hasStatus && !isSeen;

            updatedPersonal.add(ChatConversation(
              id: robot.id,
              name: robot.name,
              imageUrl: robot.avatarUrl,
              snapMediaUrl: snapUrl,
              snapCaption: snapCaption,
              lastMessage: lastMsg,
              lastMessageTime: lastTime,
              lastSenderId: lastMsgObj?['sender_id']?.toString(),
              unreadCount: isUnread ? 1 : 0,
              isGroup: false,
              isOnline: true,
              isPinned: pinnedIds.contains(robot.id),
              hasStatus: hasStatus,
              hasUnwatchedStatus: hasUnwatchedStatus,
              statusData: hasStatus ? robotVibes : null,
            ));
          }
        }
      } catch (e) {
        debugPrint('Error loading robot mates: $e');
      }

      // 🏛️ Official President of Pocket World & Pocket Mates
      try {
        final presInfo =
            await PocketPresidentService.getLastPresidentMessage(userId);
        final presVibes =
            await PocketPresidentService.getActivePresidentVibes();
        final hasStatus = presVibes.isNotEmpty;
        final isSeen = hasStatus &&
            VibesSeenService.isWatched(
              currentUserId: userId,
              userId: PocketPresidentService.presidentId,
              profileId: PocketPresidentService.presidentId,
              statuses: presVibes,
            );
        final hasUnwatchedStatus = hasStatus && !isSeen;

        final lastTime = presInfo['created_at'] is DateTime
            ? presInfo['created_at'] as DateTime
            : (DateTime.tryParse(presInfo['created_at']?.toString() ?? '') ??
                DateTime(2024, 1, 1));

        updatedPersonal.add(ChatConversation(
          id: PocketPresidentService.presidentId,
          name: PocketPresidentService.presidentName,
          imageUrl: PocketPresidentService.presidentAvatarUrl,
          lastMessage: presInfo['message_text']?.toString(),
          lastMessageTime: lastTime,
          unreadCount: (presInfo['unread_count'] as num?)?.toInt() ?? 0,
          isGroup: false,
          isOnline: true,
          isPinned: pinnedIds.contains(PocketPresidentService.presidentId),
          hasStatus: hasStatus,
          hasUnwatchedStatus: hasUnwatchedStatus,
          statusData: hasStatus ? presVibes : null,
        ));
      } catch (e) {
        debugPrint('Error adding President conversation: $e');
      }

      // 🎓 Official Tutorial Channel (Category-matched + Public YouTube Tutorials)
      try {
        final tutInfo = await PocketTutorialService.getLastTutorialMessage();
        final tutVibes = await PocketTutorialService.getActiveTutorialVibes();
        final hasStatus = tutVibes.isNotEmpty;
        final isSeen = hasStatus &&
            VibesSeenService.isWatched(
              currentUserId: userId,
              userId: PocketTutorialService.tutorialId,
              profileId: PocketTutorialService.tutorialId,
              statuses: tutVibes,
            );
        final hasUnwatchedStatus = hasStatus && !isSeen;
        final lastTime = tutInfo['created_at'] is DateTime
            ? tutInfo['created_at'] as DateTime
            : DateTime(2024, 1, 1);

        updatedPersonal.add(ChatConversation(
          id: PocketTutorialService.tutorialId,
          name: PocketTutorialService.tutorialName,
          imageUrl: PocketTutorialService.tutorialAvatarUrl,
          lastMessage: tutInfo['message_text']?.toString(),
          lastMessageTime: lastTime,
          unreadCount: (tutInfo['unread_count'] as num?)?.toInt() ?? 0,
          isGroup: false,
          isOnline: true,
          isPinned: pinnedIds.contains(PocketTutorialService.tutorialId),
          hasStatus: hasStatus,
          hasUnwatchedStatus: hasUnwatchedStatus,
          statusData: hasStatus ? tutVibes : null,
        ));
      } catch (e) {
        debugPrint('Error adding Tutorial conversation: $e');
      }

      // 👑 Master Admin (PoketMates Official) — Always present in All / Chat list for every user
      if (userId != PocketMateService.masterAdminUserId) {
        try {
          const adminUid = PocketMateService.masterAdminUserId;
          final existingAdminIdx =
              updatedPersonal.indexWhere((c) => c.id == adminUid);

          final adminProf = await _supabase
              .from('profile')
              .select('name, profile_image_url')
              .eq('user_id', adminUid)
              .maybeSingle();
          final adminName =
              (adminProf?['name']?.toString().trim().isNotEmpty == true)
                  ? adminProf!['name'].toString().trim()
                  : 'Poketmates';
          final adminImg = adminProf?['profile_image_url']?.toString();

          String lastMsg =
              'Hello! Welcome to PoketMates! 👋 We are the PoketMates Team.';
          DateTime lastTime = DateTime(2024, 1, 1);
          String? lastSid;
          String? lastMtype;
          int adminUnread = 0;
          bool fetchedLatestAdminMsg = false;
          try {
            final msgRow = await _supabase
                .from('messages')
                .select(
                    'sender_id, message_type, message_text, content, created_at, is_read')
                .or('and(sender_id.eq.$adminUid,receiver_id.eq.$userId),and(sender_id.eq.$userId,receiver_id.eq.$adminUid)')
                .order('created_at', ascending: false)
                .limit(1)
                .maybeSingle();
            if (msgRow != null) {
              fetchedLatestAdminMsg = true;
              final t = (msgRow['message_text'] ?? msgRow['content'])
                  ?.toString();
              if (t != null && t.isNotEmpty) lastMsg = t;
              final dt = DateTime.tryParse(
                  msgRow['created_at']?.toString() ?? '');
              if (dt != null) lastTime = dt;
              lastSid = msgRow['sender_id']?.toString();
              lastMtype = msgRow['message_type']?.toString();
              if (lastSid == adminUid && msgRow['is_read'] == false) {
                adminUnread = 1;
              }
            }
          } catch (_) {}

          if (existingAdminIdx == -1) {
            updatedPersonal.add(ChatConversation(
              id: adminUid,
              name: adminName,
              imageUrl: adminImg,
              lastMessage: lastMsg,
              lastMessageTime: lastTime,
              unreadCount: adminUnread,
              lastSenderId: lastSid,
              lastMessageType: lastMtype,
              isGroup: false,
              isOnline: true,
              isPinned: pinnedIds.contains(adminUid),
            ));
          } else {
            final cur = updatedPersonal[existingAdminIdx];
            updatedPersonal[existingAdminIdx] = ChatConversation(
              id: cur.id,
              name: adminName,
              imageUrl: (adminImg != null && adminImg.isNotEmpty)
                  ? adminImg
                  : cur.imageUrl,
              lastMessage: fetchedLatestAdminMsg ? lastMsg : cur.lastMessage,
              lastMessageTime:
                  fetchedLatestAdminMsg ? lastTime : cur.lastMessageTime,
              unreadCount: fetchedLatestAdminMsg ? adminUnread : cur.unreadCount,
              lastSenderId: fetchedLatestAdminMsg ? lastSid : cur.lastSenderId,
              lastMessageType:
                  fetchedLatestAdminMsg ? lastMtype : cur.lastMessageType,
              isGroup: cur.isGroup,
              isOnline: true,
              isPinned: cur.isPinned,
              hasStatus: cur.hasStatus,
              hasUnwatchedStatus: cur.hasUnwatchedStatus,
              statusData: cur.statusData,
            );
          }
        } catch (e) {
          debugPrint('Error adding Master Admin conversation: $e');
        }
      } else {
        // 👑 Master Admin Inbox Sync: ensure every user who messaged Admin appears in All / Automation list
        try {
          final recentMsgs = await _supabase
              .from('messages')
              .select(
                  'sender_id, receiver_id, message_type, metadata, message_text, content, created_at, is_read')
              .or('receiver_id.eq.$userId,sender_id.eq.$userId')
              .order('created_at', ascending: false)
              .limit(2000);
          final Map<String, Map<String, dynamic>> latestByPartner = {};
          final Set<String> automationPartners = {};
          for (final row in (recentMsgs as List)) {
            final sId = row['sender_id']?.toString() ?? '';
            final rId = row['receiver_id']?.toString() ?? '';
            final partnerId = (sId == userId) ? rId : sId;
            if (partnerId.isEmpty || partnerId == userId) continue;
            if (row['message_type']?.toString() == 'admin_community_welcome' ||
                (row['metadata'] is Map &&
                    row['metadata']['is_admin_community_welcome'] == true)) {
              automationPartners.add(partnerId);
            }
            latestByPartner.putIfAbsent(
                partnerId, () => Map<String, dynamic>.from(row as Map));
          }
          for (int i = 0; i < updatedPersonal.length; i++) {
            final cur = updatedPersonal[i];
            final latest = latestByPartner[cur.id];
            final hasAuto = automationPartners.contains(cur.id);
            if (latest != null || hasAuto) {
              final latestText =
                  (latest?['message_text'] ?? latest?['content'])?.toString();
              final latestDt = DateTime.tryParse(
                  latest?['created_at']?.toString() ?? '');
              updatedPersonal[i] = ChatConversation(
                id: cur.id,
                name: cur.name,
                imageUrl: cur.imageUrl,
                lastMessage: (latestText != null && latestText.isNotEmpty)
                    ? latestText
                    : cur.lastMessage,
                lastMessageTime: latestDt ?? cur.lastMessageTime,
                unreadCount: cur.unreadCount,
                otherUnreadCount: cur.otherUnreadCount,
                isGroup: cur.isGroup,
                lastSenderId:
                    latest?['sender_id']?.toString() ?? cur.lastSenderId,
                lastMessageType: (latest?['metadata'] is Map &&
                        latest?['metadata']['is_admin_community_welcome'] ==
                            true)
                    ? 'admin_community_welcome'
                    : (latest?['message_type']?.toString() ??
                        cur.lastMessageType),
                hasAdminAutomation: hasAuto || cur.hasAdminAutomation,
                isOnline: cur.isOnline,
                lastSeen: cur.lastSeen,
                isPinned: cur.isPinned,
                hasStatus: cur.hasStatus,
                hasUnwatchedStatus: cur.hasUnwatchedStatus,
                statusData: cur.statusData,
              );
            }
          }
          final missingIds = latestByPartner.keys
              .where((pid) => !updatedPersonal.any((c) => c.id == pid))
              .toList();
          if (missingIds.isNotEmpty) {
            final profRows = await _supabase
                .from('profile')
                .select('user_id, name, profile_image_url')
                .inFilter('user_id', missingIds);
            final Map<String, Map<String, dynamic>> profByUid = {
              for (final p in (profRows as List))
                (p['user_id']?.toString() ?? ''):
                    Map<String, dynamic>.from(p as Map),
            };
            for (final pid in missingIds) {
              final msg = latestByPartner[pid]!;
              final prof = profByUid[pid];
              final name =
                  (prof?['name']?.toString().trim().isNotEmpty == true)
                      ? prof!['name'].toString().trim()
                      : 'Pocket Mate';
              final img = prof?['profile_image_url']?.toString();
              final text =
                  (msg['message_text'] ?? msg['content'])?.toString() ?? '';
              final dt = DateTime.tryParse(
                      msg['created_at']?.toString() ?? '') ??
                  DateTime.now();
              final unread = (msg['sender_id']?.toString() == pid &&
                      msg['is_read'] == false)
                  ? 1
                  : 0;
              updatedPersonal.add(ChatConversation(
                id: pid,
                name: name,
                imageUrl: img,
                lastMessage: text,
                lastMessageTime: dt,
                unreadCount: unread,
                lastSenderId: msg['sender_id']?.toString(),
                lastMessageType: (msg['metadata'] is Map &&
                        msg['metadata']['is_admin_community_welcome'] == true)
                    ? 'admin_community_welcome'
                    : msg['message_type']?.toString(),
                hasAdminAutomation: automationPartners.contains(pid),
                isGroup: false,
                isPinned: pinnedIds.contains(pid),
              ));
            }
          }
        } catch (e) {
          debugPrint('Error syncing Admin inbox messages: $e');
        }
      }

      // 🏝️ Cosmos Island Neighbors Group (Guaranteed in Chat List for Citizen's Island)
      try {
        String? pin = prefs.getString('cosmos_user_relocated_pin_$userId') ??
            prefs.getString('cosmos_user_pin_$userId') ??
            prefs.getString('user_cosmos_pin') ??
            prefs.getString('cosmos_pin');

        if (pin == null || pin.isEmpty) {
          final plot =
              PoketCosmosAllocationService.instance.getCachedUserPlot(userId) ??
                  PoketCosmosAllocationService.instance.currentBirthPlot;
          if (plot != null) {
            pin = plot.postalPinCode;
          }
        }

        if (pin != null && pin.isNotEmpty) {
          final match =
              RegExp(r'PKT-W(\d+)-([A-Z]+)-I\d+-P(\d+)').firstMatch(pin);
          if (match != null) {
            final wave = int.tryParse(match.group(1) ?? '1') ?? 1;
            final code = match.group(2) ?? 'EP';
            final colony =
                PoketCosmosAllocationService.instance.getColonyByCode(code);
            final islandGroupId =
                PocketIslandGroupService.instance.getIslandGroupId(
              planetCode: code,
              wave: wave,
            );
            final islandGroupName =
                PocketIslandGroupService.instance.getIslandGroupName(
              planetName: colony.planetName,
              wave: wave,
              islandName: colony.islandName,
            );

            // 🏝️ Strict Single-Island Group Enforcement (Prevent Duplicate Island Neighbors groups)
            final existingIslandIdx = updatedGroups.indexWhere((g) =>
                g.id == islandGroupId ||
                PocketIslandGroupService.isIslandGroup(g.id, g.name));

            if (existingIslandIdx != -1) {
              final existing = updatedGroups[existingIslandIdx];
              updatedGroups.removeAt(existingIslandIdx);
              // Remove any other duplicate island groups that might have existed
              updatedGroups.removeWhere(
                  (g) => PocketIslandGroupService.isIslandGroup(g.id, g.name));
              updatedGroups.insert(
                0,
                ChatConversation(
                  id: islandGroupId,
                  name: islandGroupName,
                  imageUrl: existing.imageUrl ??
                      'assets/images/pocket_mates_logo.png',
                  lastMessage: existing.lastMessage ??
                      'Official Neighborhood Group for ${colony.planetName} Island',
                  lastMessageTime: existing.lastMessageTime ?? DateTime.now(),
                  unreadCount: existing.unreadCount,
                  isGroup: true,
                  isPinned:
                      existing.isPinned || pinnedIds.contains(islandGroupId),
                ),
              );
            } else {
              // Also ensure no lingering island groups before inserting
              updatedGroups.removeWhere(
                  (g) => PocketIslandGroupService.isIslandGroup(g.id, g.name));
              updatedGroups.insert(
                0,
                ChatConversation(
                  id: islandGroupId,
                  name: islandGroupName,
                  imageUrl: 'assets/images/pocket_mates_logo.png',
                  lastMessage:
                      'Official Neighborhood Group for ${colony.planetName} Island',
                  lastMessageTime: DateTime(2024, 1, 1),
                  unreadCount: 0,
                  isGroup: true,
                  isPinned: pinnedIds.contains(islandGroupId),
                ),
              );
            }
          }
        }
      } catch (e) {
        debugPrint('Error ensuring user island neighbors group in chat: $e');
      }

      // Combine and sort
      final combined = [
        ...notifications,
        ...activeTimers,
        ...updatedGroups,
        ...updatedPersonal,
        ...toolChats
      ];

      // 🏝️ Guaranteed Single Island Neighbors Group Deduplication in combined list
      bool hasEncounteredIsland = false;
      combined.removeWhere((c) {
        if (PocketIslandGroupService.isIslandGroup(c.id, c.name)) {
          if (hasEncounteredIsland) return true; // Drop any duplicate
          hasEncounteredIsland = true;
          return false;
        }
        return false;
      });

      // Inject default welcoming chat item for Muss'ab 'Ab Hira if combined is empty
      if (combined.isEmpty) {
        String mussabUserId = '188d1b93-1d15-436e-b6ed-455d91ec8bd6';
        String mussabName = "Mus'ab hira";
        String? mussabAvatar =
            'https://gswhynuabdspnwudltth.supabase.co/storage/v1/object/public/profile/188d1b93-1d15-436e-b6ed-455d91ec8bd6/1781195183004.jpg';

        try {
          final profileQuery = await _supabase
              .from('profile')
              .select('user_id, name, profile_image_url')
              .eq('user_id', '188d1b93-1d15-436e-b6ed-455d91ec8bd6')
              .maybeSingle();
          if (profileQuery != null) {
            mussabUserId = profileQuery['user_id'] ?? mussabUserId;
            mussabName = profileQuery['name'] ?? mussabName;
            mussabAvatar = profileQuery['profile_image_url'] ?? mussabAvatar;
          }
        } catch (_) {}

        combined.add(ChatConversation(
          id: mussabUserId,
          name: mussabName,
          imageUrl: mussabAvatar,
          lastMessage:
              'Hi! Welcome to Pocket Mates. Tap here to chat with me instantly!',
          lastMessageTime: DateTime.now(),
          unreadCount: 0,
          isGroup: false,
        ));
      }
      combined.sort((a, b) => _compareConversations(a, b, userId));

      // Save to cache
      _saveToCache(userId, combined);

      return combined;
    } catch (e) {
      print('Error fetching conversations: $e');
      rethrow;
    }
  }

  Future<List<ChatConversation>> _fetchGroups(
      String userId, String? profileId) async {
    try {
      // 🏝️ Proactively ensure current user's Cosmos Island Group is enrolled
      _syncUserCosmosIslandGroup(userId);

      // Get groups where user is a member
      var query = _supabase.from('group_members').select('''
            group_id,
            last_read_at,
            groups!inner (
              id,
              name,
              group_image_url,
              last_message,
              last_message_time,
              created_at,
              updated_at
            )
          ''');

      if (profileId != null) {
        query = query.or('user_id.eq.$userId,profile_id.eq.$profileId');
      } else {
        query = query.eq('user_id', userId);
      }

      final response = await query.eq('is_active', true).order(
          'last_message_time',
          referencedTable: 'groups',
          ascending: false);

      final groupList = (response as List)
          .map((item) => Map<String, dynamic>.from(item))
          .toList();

      if (groupList.isEmpty) return [];

      // Fetch statuses for ALL groups in one go
      final groupIds =
          groupList.map((item) => item['group_id'].toString()).toList();
      final allStatuses = await _getAllGroupsStatuses(groupIds);

      final statusMap = <String, List<Map<String, dynamic>>>{};
      for (var status in allStatuses) {
        final gId = status['mentioned_group_id']?.toString();
        if (gId != null) {
          statusMap.putIfAbsent(gId, () => []).add(status);
        }
      }

      // Fetch all unread counts in parallel (still separate, but we removed one query per group)
      final List<Future<ChatConversation?>> conversationFutures =
          groupList.map((item) async {
        final groupData = _safeGet(item['groups']);
        if (groupData == null) return null;

        final gId = groupData['id'];
        final lastReadTime = item['last_read_at'];

        final unreadCount =
            await _getGroupUnreadCountOnly(gId, userId, lastReadTime);
        final statusList = statusMap[gId] ?? [];
        final hasStatus = statusList.isNotEmpty;
        final isSeen = hasStatus &&
            VibesSeenService.isWatched(
              currentUserId: userId,
              groupId: gId,
              statuses: statusList,
            );
        final hasUnwatchedStatus = hasStatus && !isSeen;

        final lastMsgTime = groupData['last_message_time'] != null
            ? DateTime.tryParse(groupData['last_message_time'].toString())
            : (groupData['created_at'] != null
                ? DateTime.tryParse(groupData['created_at'].toString())
                : null);

        String rawGroupName = groupData['name'] ?? 'Unnamed Group';
        if (rawGroupName.toLowerCase().contains('neighbors')) {
          rawGroupName =
              rawGroupName.replaceAll(RegExp(r'\(Wave \d+\)'), '').trim();
        }

        return ChatConversation(
          id: gId,
          name: rawGroupName,
          imageUrl: groupData['group_image_url'],
          lastMessage: groupData['last_message'],
          lastMessageTime: lastMsgTime,
          unreadCount: unreadCount,
          isGroup: true,
          hasStatus: hasStatus,
          hasUnwatchedStatus: hasUnwatchedStatus,
          statusData: statusList,
        );
      }).toList();

      final List<ChatConversation?> conversations =
          await Future.wait(conversationFutures);
      final isHiraUser =
          _supabase.auth.currentUser?.email?.toLowerCase().trim() ==
              'hira@gmail.com';
      return conversations.whereType<ChatConversation>().where((c) {
        final n = c.name.toLowerCase();
        if (isHiraUser &&
            (n.contains('announcement') || n == 'public group')) {
          return false;
        }
        // Completely hide ALL Track Hub groups (English / Arabic / German / PSC / Hindi) from regular Chat tiles
        // (Public Group is allowed in Chat tiles when Admin posts announcements)
        if (n.contains('english hub') ||
            n.contains('english learning') ||
            n.contains('english practice') ||
            n.contains('arabic hub') ||
            n.contains('german hub') ||
            n.contains('psc hub') ||
            n.contains('hindi hub')) {
          return false;
        }
        return true;
      }).toList();
    } catch (e) {
      rethrow;
    }
  }

  void _syncUserCosmosIslandGroup(String userId) {
    if (userId.isEmpty) return;
    SharedPreferences.getInstance().then((prefs) async {
      String? pin = prefs.getString('cosmos_user_relocated_pin_$userId') ??
          prefs.getString('cosmos_user_pin_$userId') ??
          prefs.getString('user_cosmos_pin') ??
          prefs.getString('cosmos_pin');

      if (pin == null || pin.isEmpty) {
        final plot =
            PoketCosmosAllocationService.instance.getCachedUserPlot(userId) ??
                PoketCosmosAllocationService.instance.currentBirthPlot;
        if (plot != null) {
          pin = plot.postalPinCode;
        }
      }

      if (pin != null && pin.isNotEmpty) {
        final match =
            RegExp(r'PKT-W(\d+)-([A-Z]+)-I\d+-P(\d+)').firstMatch(pin);
        if (match != null) {
          final wave = int.tryParse(match.group(1) ?? '1') ?? 1;
          final code = match.group(2) ?? 'EP';
          final colony =
              PoketCosmosAllocationService.instance.getColonyByCode(code);
          await PocketIslandGroupService.instance.ensureIslandGroupAndMember(
            planetCode: code,
            planetName: colony.planetName,
            wave: wave,
            userId: userId,
            islandName: colony.islandName,
          );

          // Populate 25 island neighbors into group_members
          final allPlots = await PoketCosmosAllocationService.instance
              .getOccupiedPlotsForColony(colony, wave: wave);
          await PocketIslandGroupService.instance.syncAllIslandResidents(
            planetCode: code,
            planetName: colony.planetName,
            wave: wave,
            plots: allPlots,
            islandName: colony.islandName,
          );
        }
      }
    }).catchError((_) {});
  }

  Future<List<Map<String, dynamic>>> _getAllGroupsStatuses(
      List<String> groupIds) async {
    if (groupIds.isEmpty) return [];
    try {
      final now = DateTime.now().toIso8601String();
      final response = await _supabase
          .from('statuses')
          .select('*, profile:profile_id(*)')
          .inFilter('mentioned_group_id', groupIds)
          .eq('is_active', true)
          .gt('expires_at', now)
          .order('created_at', ascending: true);
      return (response as List)
          .map((item) => Map<String, dynamic>.from(item))
          .toList();
    } catch (e) {
      return [];
    }
  }

  Future<int> _getGroupUnreadCountOnly(
      String groupId, String userId, String? lastReadTime) async {
    try {
      var query = _supabase
          .from('group_messages')
          .select('id')
          .eq('group_id', groupId)
          .neq('sender_id', userId);

      if (lastReadTime != null && lastReadTime.isNotEmpty) {
        query = query.gt('created_at', lastReadTime);
      }

      final res = await query.count(CountOption.exact);
      return res.count;
    } catch (e) {
      debugPrint('Error getting unread count: $e');
      return 0;
    }
  }

  Future<List<ChatConversation>> _fetchPersonalChats(String userId) async {
    try {
      // Get conversations from conversations table
      final response = await _supabase
          .from('conversations')
          .select('*')
          .or('user1_id.eq.$userId,user2_id.eq.$userId')
          .order('updated_at', ascending: false)
          .limit(50);

      if (response.isEmpty) return [];

      final userIds = <String>{};
      for (final conv in response) {
        userIds.add(conv['user1_id']);
        userIds.add(conv['user2_id']);
      }

      // Fetch user profiles for all participants
      final profilesResponse = await _supabase
          .from('profile')
          .select(
              'id, user_id, name, profile_image_url, pocket_score, learning_points, xp, learning_day, learning_stage, stage, level, avatar_config, equipped_talisman, talisman_id')
          .inFilter('user_id', userIds.toList());

      final profileMap = <String, Map<String, dynamic>>{};
      for (final profile in profilesResponse) {
        profileMap[profile['user_id']] = Map<String, dynamic>.from(profile);
      }

      // Fetch statuses for these profiles
      final profileIds = profileMap.values
          .map((p) => p['id']?.toString())
          .whereType<String>()
          .toList();

      final statusMap = <String, List<Map<String, dynamic>>>{};
      if (profileIds.isNotEmpty) {
        final now = DateTime.now().toIso8601String();
        final statusesResponse = await _supabase
            .from('statuses')
            .select('*, profile:profile_id(*)')
            .inFilter('profile_id', profileIds)
            .eq('is_active', true)
            .gt('expires_at', now)
            .order('created_at', ascending: true);

        for (final status in statusesResponse) {
          final pid = status['profile_id'].toString();
          statusMap
              .putIfAbsent(pid, () => [])
              .add(Map<String, dynamic>.from(status));
        }
      }

      final chats = <ChatConversation>[];
      for (var item in response) {
        final otherUserId =
            item['user1_id'] == userId ? item['user2_id'] : item['user1_id'];
        final otherProfile = profileMap[otherUserId];
        final otherProfileId = otherProfile?['id']?.toString();

        final userStatusData =
            otherProfileId != null ? statusMap[otherProfileId] : null;
        final hasStatus = userStatusData?.isNotEmpty ?? false;
        final isSeen = hasStatus &&
            VibesSeenService.isWatched(
              currentUserId: userId,
              userId: otherUserId,
              profileId: otherProfileId,
              statuses: userStatusData,
            );
        final hasUnwatchedStatus = hasStatus && !isSeen;

        chats.add(ChatConversation.fromPersonalJson(
          Map<String, dynamic>.from(item),
          currentUserId: userId,
          otherProfile: otherProfile,
          hasStatus: hasStatus,
          hasUnwatchedStatus: hasUnwatchedStatus,
          statusData: userStatusData,
        ));
      }

      // Filter out any kid animal bots or mentors so they never clash with adult chats
      chats.removeWhere((c) =>
          c.id == 'mentor_animal_king_lion' ||
          c.id == 'king_lion' ||
          c.id.startsWith('kid_bot_') ||
          c.id.startsWith('mate_day_'));

      return chats;
    } catch (e) {
      rethrow;
    }
  }

  Future<List<ChatConversation>> _fetchNotifications(String userId) async {
    try {
      final response = await _supabase
          .from('notifications')
          .select('*')
          .eq('user_id', userId)
          .order('created_at', ascending: false);

      final data = response as List<dynamic>;
      return data
          .map((json) => ChatConversation.fromNotification(
              Map<String, dynamic>.from(json)))
          .toList();
    } catch (e) {
      rethrow;
    }
  }

  Future<List<ChatConversation>> _fetchActiveTimers(String userId) async {
    try {
      final response = await _supabase
          .from('team_tasks')
          .select('*, teams(id, name)')
          .eq('assigned_to', userId)
          .not('timer_started_at', 'is', null);

      final data = response as List<dynamic>;
      return data
          .map((json) =>
              ChatConversation.fromActiveTimer(Map<String, dynamic>.from(json)))
          .toList();
    } catch (e) {
      debugPrint('Error fetching active timers: $e');
      return [];
    }
  }

  // Mark conversation as read
  Future<void> markAsRead(String conversationId, bool isGroup) async {
    try {
      final userId = ref.read(currentUserIdProvider);
      if (userId.isEmpty) return;

      // Optimistically update memory state so unread badge disappears instantly
      state.whenData((currentList) {
        final updatedList = currentList.map((c) {
          if (c.id == conversationId) {
            return ChatConversation(
              id: c.id,
              name: c.name,
              imageUrl: c.imageUrl,
              lastMessage: c.lastMessage,
              lastMessageTime: c.lastMessageTime,
              unreadCount: 0, // Reset badge immediately
              isGroup: c.isGroup,
              lastSenderId: c.lastSenderId,
              isOnline: c.isOnline,
              lastSeen: c.lastSeen,
              isNotification: c.isNotification,
              notificationType: c.notificationType,
              sourceId: c.sourceId,
              hasStatus: c.hasStatus,
              statusData: c.statusData,
              isTool: c.isTool,
              toolTitle: c.toolTitle,
              isPinned: c.isPinned,
              snapMediaUrl: c.snapMediaUrl,
              snapCaption: c.snapCaption,
            );
          }
          return c;
        }).toList();
        state = AsyncValue.data(updatedList);
      });

      if (PocketPresidentService.isPresidentId(conversationId)) {
        await PocketPresidentService.markPresidentChatAsRead(userId);
      } else if (PocketRobotService.isRobotId(conversationId)) {
        await PocketRobotService.markRobotChatAsRead(userId, conversationId);
      } else if (isGroup) {
        await _supabase
            .from('group_members')
            .update({'last_read_at': DateTime.now().toIso8601String()})
            .eq('group_id', conversationId)
            .eq('user_id', userId);
      } else {
        // conversationId here is the other user's ID
        await _supabase.from('conversations').update({'unread_count': 0}).or(
            'and(user1_id.eq.$userId,user2_id.eq.$conversationId),and(user1_id.eq.$conversationId,user2_id.eq.$userId)');
      }
      _debouncedRefresh();
    } catch (e) {
      debugPrint('Error marking as read: $e');
    }
  }

  Future<void> togglePin(String conversationId) async {
    try {
      final userId = ref.read(currentUserIdProvider);
      if (userId.isEmpty) return;

      await PocketPinnedConversationsService.instance.togglePinConversation(
        userId: userId,
        conversationId: conversationId,
      );

      // Refresh to update UI
      _debouncedRefresh();
    } catch (e) {
      debugPrint('Error toggling pin: $e');
    }
  }

  Future<void> dismissNotification(String notificationId) async {
    try {
      await _supabase.from('notifications').delete().eq('id', notificationId);
      _debouncedRefresh();
    } catch (e) {
      print('Error dismissing notification: $e');
    }
  }

  // Helper for safe data extraction from Supabase joins
  Map<String, dynamic>? _safeGet(dynamic input) {
    if (input == null) return null;
    if (input is Map) return Map<String, dynamic>.from(input);
    if (input is List && input.isNotEmpty) {
      if (input.first is Map) return Map<String, dynamic>.from(input.first);
    }
    return null;
  }
}
