import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/local_sync_server.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_robot_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_mate_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_president_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_trophy_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_kids_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/kids/kids_chat_groups_provider.dart';
import 'whats_app_groups_provider.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/english_hub_level_group_service.dart';

import 'chat_models.dart';

import 'package:pocket_mates_app/custom_code/services/pocket_personal_chat_language_service.dart';
import 'package:pocket_mates_app/services/push_notification_service.dart';

part 'chat_provider.g.dart';

// Provider for the Supabase Client
@riverpod
SupabaseClient supabaseClient(Ref ref) => SupaFlow.client;

// Provider for the Current User ID
@riverpod
String currentUserId(Ref ref) {
  return ref.watch(supabaseClientProvider).auth.currentUser?.id ?? '';
}

@riverpod
class ChatMessages extends _$ChatMessages {
  late SupabaseClient _supabase;
  RealtimeChannel? _subscription;

  bool get _isKid => PocketKidsService.isKidAccount;
  String get _messagesTable => _isKid ? 'kids_messages' : 'messages';
  String get _groupMessagesTable => _isKid ? 'kids_group_messages' : 'group_messages';
  String get _conversationsTable => _isKid ? 'kids_conversations' : 'conversations';
  String get _groupsTable => _isKid ? 'kids_groups' : 'groups';

  bool get _isEnglishHubGroup {
    if (_isKid) return false;
    if (groupId.startsWith('p:') || groupId.startsWith('m:')) return false;
    final lowerId = groupId.toLowerCase();
    if (lowerId.contains('english_hub') ||
        lowerId.contains('english') ||
        lowerId.contains('hub')) {
      return true;
    }
    return EnglishHubLevelGroupService.isEnglishHub(groupId);
  }

  // Performance optimizations
  static const int _pageSize = 50; // Load 50 messages at a time
  int _currentPage = 0;
  int _pollCount = 0;
  bool _hasMoreMessages = true;
  bool _isLoadingMore = false;
  bool get hasMoreMessages => _hasMoreMessages;
  bool get isLoadingMore => _isLoadingMore;
  Timer? _debounceTimer;
  Timer? _pollingTimer;
  final List<ChatMessage> _optimisticMessages = [];

  @override
  FutureOr<List<ChatMessage>> build(String groupId) async {
    _supabase = ref.watch(supabaseClientProvider);

    // Subscribe to changes with debouncing
    _setupSubscription();

    // Cleanup on dispose
    ref.onDispose(() {
      _subscription?.unsubscribe();
      _debounceTimer?.cancel();
      _pollingTimer?.cancel();
    });

    // Start polling
    _startPolling();

    // Cache-First Strategy (Robots are no longer auto-seeded into Community Hubs)
    final cached = await _loadFromCache();
    final freshFuture = _fetchMessages(isInitial: true);

    if (cached.isNotEmpty) {
      freshFuture.then((fresh) {
        if (state.hasValue) {
          state = AsyncValue.data(fresh);
          _saveToCache(fresh); // Update cache with fresh data
        }
      }).catchError((e) {
        debugPrint('Background fetch failed: $e');
      });
      return cached;
    }

    // Mark pending messages as read
    markMessagesAsRead();

    return freshFuture;
  }

  Future<void> markMessagesAsRead() async {
    final isPersonal = groupId.startsWith('p:') || groupId.startsWith('m:');
    final actualId = isPersonal ? groupId.substring(2) : groupId;
    final uid = ref.read(currentUserIdProvider);
    if (uid.isEmpty) return;

    try {
      if (isPersonal) {
        final isUuid = RegExp(r'^[0-9a-fA-F-]{36}$').hasMatch(actualId);
        if (!isUuid || PocketRobotService.isRobotId(actualId) || PocketPresidentService.isPresidentId(actualId)) return;

        await _supabase
            .from(_messagesTable)
            .update({'is_read': true})
            .eq('receiver_id', uid)
            .eq('sender_id', actualId)
            .eq('is_read', false);

        // 🧹 Ephemeral 1-to-1 Cloud Sync: Purge read messages from Supabase cloud database
        // Preserving local client Hive cache for complete offline history
        Future.delayed(const Duration(seconds: 4), () async {
          try {
            await _supabase
                .from(_messagesTable)
                .delete()
                .eq('receiver_id', uid)
                .eq('sender_id', actualId)
                .eq('is_read', true);
          } catch (e) {
            debugPrint('Ephemeral personal cloud purge note: $e');
          }
        });
      } else {
        await _supabase
            .from(_groupMessagesTable)
            .update({'is_read': true})
            .eq('group_id', actualId)
            .neq('sender_id', uid)
            .eq('is_read', false);
      }

      // Update local state if needed
      state.whenData((messages) {
        bool hasChanges = false;
        final updated = messages.map((m) {
          if (m.senderId != uid && !m.isRead) {
            hasChanges = true;
            return ChatMessage.fromJson({...m.toJson(), 'is_read': true});
          }
          return m;
        }).toList();
        
        if (hasChanges) {
          state = AsyncData(updated);
          _saveToCache(updated);
        }
      });
    } catch (e) {
      debugPrint('Error marking messages as read: $e');
    }
  }

  void _setupSubscription() {
    final isPersonal = groupId.startsWith('p:') || groupId.startsWith('m:');
    final actualId = isPersonal ? groupId.substring(2) : groupId;
    final uid = ref.read(currentUserIdProvider);

    // Robot chats and President chats are handled locally
    if (isPersonal && (!RegExp(r'^[0-9a-fA-F-]{36}$').hasMatch(actualId) || PocketRobotService.isRobotId(actualId) || PocketPresidentService.isPresidentId(actualId))) {
      return;
    }

    final channel = _supabase.channel('chat_messages_$groupId');

    channel.onPostgresChanges(
      event: PostgresChangeEvent.all,
      schema: 'public',
      table: isPersonal ? _messagesTable : _groupMessagesTable,
      filter: isPersonal
          ? PostgresChangeFilter(
              type: PostgresChangeFilterType.eq,
              column: 'receiver_id',
              value: uid,
            )
          : PostgresChangeFilter(
              type: PostgresChangeFilterType.eq,
              column: 'group_id',
              value: actualId,
            ),
      callback: (payload) {
        _debounceTimer?.cancel();
        _debounceTimer = Timer(const Duration(milliseconds: 300), () {
          _handleRealtimeUpdate(payload);
        });
      },
    );

    // If personal, also listen for updates to messages I SENT (to get read receipts)
    if (isPersonal) {
      channel.onPostgresChanges(
        event: PostgresChangeEvent.update,
        schema: 'public',
        table: _messagesTable,
        filter: PostgresChangeFilter(
          type: PostgresChangeFilterType.eq,
          column: 'sender_id',
          value: uid,
        ),
        callback: (payload) {
          _handleRealtimeUpdate(payload);
        },
      );
    }

    _subscription = channel.subscribe();
  }

  void _startPolling() {
    _pollingTimer?.cancel();
    _pollingTimer = Timer.periodic(const Duration(seconds: 5), (_) async {
      try {
        _pollCount++;
        // Periodic background cleanup for English Hub messages (every ~3 mins)
        if (_isEnglishHubGroup && _pollCount % 36 == 0) {
          unawaited(cleanupOldMessages());
        }

        // Fetch latest messages (Page 0)
        final latestMessages = await _fetchMessages(forceLatest: true);

        // Merge with current state to preserve pagination/scroll history
        state.whenData((currentMessages) {
          // Deduplicate: Match optimistic messages with real ones from polling
          final Map<String, ChatMessage> combinedMap = {};

          // Add latest first (real identity)
          for (var m in latestMessages) {
            combinedMap[m.id] = m;
          }

          // Add current ones if they don't have a real counterpart
          for (var m in currentMessages) {
            if (m.isOptimistic) {
              // Check if any in latest has same text/sender (approximate match)
              bool hasCounterpart = latestMessages.any((lm) =>
                  lm.senderId == m.senderId &&
                  lm.messageText == m.messageText &&
                  (lm.createdAt.difference(m.createdAt).inSeconds.abs() < 60));
              if (!hasCounterpart) {
                combinedMap[m.id] = m;
              }
            } else {
              combinedMap[m.id] = m;
            }
          }

          var combinedList = combinedMap.values.toList()
            ..sort((a, b) => b.createdAt.compareTo(a.createdAt));

          // 🧹 For English Hub: filter out anything older than 35 mins
          if (_isEnglishHubGroup) {
            final localCutoff = DateTime.now().subtract(const Duration(minutes: 35));
            combinedList = combinedList.where((m) => m.createdAt.isAfter(localCutoff)).toList();
          }

          // Only update state if content is different
          if (combinedList.length != currentMessages.length ||
              (combinedList.isNotEmpty &&
                  latestMessages.isNotEmpty &&
                  combinedList.first.id != latestMessages.first.id)) {
            state = AsyncValue.data(combinedList);
            _saveToCache(combinedList); // Keep cache in sync with polling
          }
        });
      } catch (e) {
        // Ignore polling errors
      }
    });
  }

  void _handleRealtimeUpdate(dynamic payload) {
    final eventType = payload.eventType;

    final isPersonal = groupId.startsWith('p:') || groupId.startsWith('m:');
    final actualId = isPersonal ? groupId.substring(2) : groupId;
    final uid = ref.read(currentUserIdProvider);

    if (eventType == PostgresChangeEvent.insert) {
      final newData = payload.newRecord as Map<String, dynamic>;

      // Filter: Ensure message belongs to THIS conversation
      if (isPersonal) {
        final senderId = newData['sender_id']?.toString();
        final receiverId = newData['receiver_id']?.toString();
        bool isParticipant = (senderId == actualId && receiverId == uid) ||
            (senderId == uid && receiverId == actualId);
        if (!isParticipant) return;
      } else {
        if (newData['group_id']?.toString() != actualId) return;
      }

      final messageId = newData['id'];

      // Fetch the full message with profiles
      _fetchMessageById(messageId).then((fullMessage) {
        if (fullMessage != null) {
          state.whenData((currentMessages) {
            // Check if already exists to avoid duplicates
            if (currentMessages.any((m) => m.id == fullMessage.id)) return;

            final List<ChatMessage> updatedMessages = [];
            bool replacedOptimistic = false;

            // If we sent this message, replace matching optimistic placeholder if present
            for (final m in currentMessages) {
              if (!replacedOptimistic &&
                  (m.isOptimistic == true || m.id.startsWith('temp_')) &&
                  m.senderId == fullMessage.senderId &&
                  m.messageText == fullMessage.messageText) {
                updatedMessages.add(fullMessage);
                replacedOptimistic = true;
                _optimisticMessages.removeWhere((opt) => opt.id == m.id);
              } else {
                updatedMessages.add(m);
              }
            }

            if (!replacedOptimistic) {
              updatedMessages.insert(0, fullMessage);
            }

            // Strict deduplication by message id
            final seenIds = <String>{};
            final uniqueMessages = <ChatMessage>[];
            for (final msg in updatedMessages) {
              if (seenIds.add(msg.id)) {
                uniqueMessages.add(msg);
              }
            }

            state = AsyncData(uniqueMessages);
            _saveToCache(uniqueMessages);

            // Mark as read if we are the receiver
            if (fullMessage.senderId != uid) {
              markMessagesAsRead();
            }
          });
        }
      });
    } else if (eventType == PostgresChangeEvent.update) {
      final newData = payload.newRecord as Map<String, dynamic>;
      final updatedId = newData['id']?.toString();
      final isRead = newData['is_read'] == true;
      final newText = newData['message_text']?.toString();
      final isEdited = newData['is_edited'] == true;

      if (updatedId != null) {
        state.whenData((messages) {
          bool hasChanges = false;
          final updated = messages.map((m) {
            if (m.id == updatedId) {
              final effectiveText = newText ?? m.messageText;
              final effectiveEdited = isEdited || m.isEdited;
              if (m.isRead != isRead || m.messageText != effectiveText || m.isEdited != effectiveEdited) {
                hasChanges = true;
                return ChatMessage.fromJson({
                  ...m.toJson(),
                  'is_read': isRead,
                  'message_text': effectiveText,
                  'is_edited': effectiveEdited,
                });
              }
            }
            return m;
          }).toList();

          if (hasChanges) {
            state = AsyncData(updated);
            _saveToCache(updated);
          }
        });

        // 🧹 If personal chat and sender receives confirmed seen receipt:
        // Purge read message row from Supabase after 4s grace window
        if (isPersonal && isRead) {
          Future.delayed(const Duration(seconds: 4), () async {
            try {
              await _supabase
                  .from('messages')
                  .delete()
                  .eq('id', updatedId)
                  .eq('is_read', true);
            } catch (e) {
              debugPrint('Ephemeral personal cloud purge on read receipt: $e');
            }
          });
        }
      }
    } else if (eventType == PostgresChangeEvent.delete) {
      final oldData = payload.oldRecord as Map<String, dynamic>;
      final deletedId = oldData['id']?.toString();

      if (deletedId != null) {
        state.whenData((messages) {
          final updatedMessages =
              messages.where((m) => m.id != deletedId).toList();
          if (updatedMessages.length < messages.length) {
            state = AsyncData(updatedMessages);
            _saveToCache(updatedMessages);
          }
        });
      }
    }
  }

  Future<List<ChatMessage>> _fetchMessages({
    bool isInitial = false,
    bool forceLatest = false,
  }) async {
    if (isInitial) {
      _currentPage = 0;
      _hasMoreMessages = true;
    }

    final isPersonal = groupId.startsWith('p:') || groupId.startsWith('m:');
    final actualId = isPersonal ? groupId.substring(2) : groupId;
    final uid = ref.read(currentUserIdProvider);

    // 🏛️ The President: load messages from PocketPresidentService
    if (PocketPresidentService.isPresidentId(actualId)) {
      final presHistory = await PocketPresidentService.getPresidentChatHistory(uid);
      final List<ChatMessage> presMessages = presHistory.map((data) {
        return ChatMessage.fromJson(data);
      }).toList();
      return presMessages;
    }

    // 🤖 Pocket Robot: load messages from local storage
    if (PocketRobotService.isRobotId(actualId)) {
      final robotHistory = await PocketRobotService.getRobotChatHistory(uid, actualId);
      final List<ChatMessage> robotMessages = robotHistory.map((data) {
        return ChatMessage.fromJson(data);
      }).toList();
      return robotMessages;
    }

    // If forcing latest (polling), we temporarily look at page 0 without resetting main pagination state
    final int pageToFetch = forceLatest ? 0 : _currentPage;

    try {
      final offset = pageToFetch * _pageSize;

      const String selectQuery = '''
            *,
            reply_to:reply_to_message_id(
              id,
              message_text,
              message_type,
              file_url,
              sender_id,
              metadata,
              sender:users!sender_id(
                profile:profile!user_id(name, profile_image_url, pocket_score, learning_points, xp, day, learning_day, learning_stage, stage, level)
              )
            ),
            sender:users!sender_id(
              profile:profile!user_id(name, profile_image_url, pocket_score, learning_points, xp, day, learning_day, learning_stage, stage, level)
            ),
            gallery:gallery_id(
              *,
              user:users!user_id(
                profile:profile!user_id(name, profile_image_url)
              )
            ),
            thought:thought_id(
              *,
              user:users!user_id(
                profile:profile!user_id(name, profile_image_url)
              )
            )
          ''';

      final query = _supabase
          .from(isPersonal ? _messagesTable : _groupMessagesTable)
          .select(selectQuery);

      var baseQuery = isPersonal
          ? query.or(
              'and(sender_id.eq.$uid,receiver_id.eq.$actualId),and(sender_id.eq.$actualId,receiver_id.eq.$uid)')
          : query.eq('group_id', actualId);

      // 🧹 English Hub 15 min cloud limit: only fetch messages newer than 15 mins to prevent backlog flood
      if (_isEnglishHubGroup) {
        final hubCutoff = DateTime.now().subtract(const Duration(minutes: 15)).toUtc().toIso8601String();
        baseQuery = baseQuery.gte('created_at', hubCutoff);
        unawaited(cleanupOldMessages());
      }

      final response = await baseQuery
          .order('created_at', ascending: false)
          .range(offset, offset + _pageSize - 1);

      final List<dynamic> responseList = response as List;
      if (!forceLatest) {
        _hasMoreMessages = responseList.length >= _pageSize;
      }
      final List<ChatMessage> cachedMessages = await _loadFromCache();

      final remoteMessages = responseList.map((data) {
        final sender = _safeGet(data['sender']);
        final senderProfile = _safeGet(sender?['profile']);
        dynamic replyTo = _safeGet(data['reply_to']) ?? _safeGet(data['metadata']?['reply_to']);

        // If parent message was purged from Supabase, lookup in local cached Hive messages
        if (replyTo == null && data['reply_to_message_id'] != null) {
          final pId = data['reply_to_message_id'].toString();
          for (final cm in cachedMessages) {
            if (cm.id == pId) {
              replyTo = {
                'id': cm.id,
                'message_text': cm.messageText,
                'message_type': cm.messageType,
                'file_url': cm.fileUrl,
                'sender_id': cm.senderId,
                'sender': {
                  'profile': {
                    'name': cm.senderName ?? 'Mate',
                    'profile_image_url': cm.senderProfile?['profile_image_url'],
                  }
                }
              };
              break;
            }
          }
        }

        return ChatMessage.fromJson({
          ...data,
          'sender_profile': senderProfile,
          'reply_to': replyTo,
          'gallery': _safeGet(data['gallery']),
          'thought': _safeGet(data['thought']),
        });
      }).toList();

      final List<ChatMessage> existingMessages = state.hasValue ? (state.value ?? []) : [];

      // Combine unique messages (favor remote/fresh data, preserve already paged messages)
      final Map<String, ChatMessage> combinedMap = {
        for (var m in cachedMessages) m.id: m,
        for (var m in existingMessages) m.id: m,
        for (var m in remoteMessages) m.id: m,
      };

      var combined = combinedMap.values.toList();
      combined.sort((a, b) => b.createdAt.compareTo(a.createdAt));

      // 🧹 For English Hub, prune messages older than 35 mins from local display
      if (_isEnglishHubGroup) {
        final localCutoff = DateTime.now().subtract(const Duration(minutes: 35));
        combined = combined.where((m) => m.createdAt.isAfter(localCutoff)).toList();

        // 🤖 Ensure lively robot dialogue is NEVER empty in English Hub
        final robotCount = combined.where((m) =>
            PocketRobotService.isRobotId(m.senderId) ||
            m.metadata?['is_robot'] == true ||
            m.senderProfile?['is_robot'] == true).length;
        if (robotCount < 4) {
          final seeds = PocketRobotService.getInitialEnglishHubRobotConversations(
            groupId: actualId,
            minLevel: 1,
            maxLevel: 90,
          );
          for (final s in seeds) {
            if (!combined.any((m) => m.id == s.id)) {
              combined.add(s);
            }
          }
          combined.sort((a, b) => b.createdAt.compareTo(a.createdAt));
        }
      }

      if (isInitial) {
        _saveToCache(combined);
      }

      return combined;
    } catch (e) {
      if (isInitial) {
        final cached = await _loadFromCache();
        if (cached.isNotEmpty) return cached;
      }
      rethrow;
    }
  }

  Future<void> cleanupOldMessages() async {
    final isPersonal = groupId.startsWith('p:') || groupId.startsWith('m:');
    final actualId = isPersonal ? groupId.substring(2) : groupId;
    final uid = ref.read(currentUserIdProvider);

    try {
      // 🧹 For Hub groups: delete messages older than 24 hours from Supabase
      // For other chats: delete messages older than 12 hours
      final cutoffDuration = _isEnglishHubGroup
          ? const Duration(hours: 24)
          : const Duration(hours: 12);
      final cutoffTime = DateTime.now().subtract(cutoffDuration).toUtc();

      if (isPersonal) {
        if (!RegExp(r'^[0-9a-fA-F-]{36}$').hasMatch(actualId) || PocketRobotService.isRobotId(actualId)) {
          return;
        }
        // Safe delete for personal chat: only messages between these match two users
        await _supabase
            .from(_messagesTable)
            .delete()
            .lt('created_at', cutoffTime.toIso8601String())
            .or('and(sender_id.eq.$uid,receiver_id.eq.$actualId),and(sender_id.eq.$actualId,receiver_id.eq.$uid)');
      } else {
        // Never auto-delete messages from Announcement / Public Group!
        String gName = '';
        try {
          final grpRow = await _supabase
              .from(_groupsTable)
              .select('name')
              .eq('id', actualId)
              .maybeSingle();
          gName = grpRow?['name']?.toString().trim().toLowerCase() ?? '';
          if (gName.contains('announcement') ||
              gName.contains('public group')) {
            return;
          }
        } catch (_) {}

        // 🛡️ Hub Groups (English, Arabic, German, Hindi, PSC):
        // Keep up to 600 messages in Supabase; NEVER clear by 24h/3h timer!
        // Once total >= 600, delete ONLY the oldest 300 from Supabase (leaving newest 300+ intact; local cache untouched).
        final isAnyHubGroup = _isEnglishHubGroup ||
            gName.contains('hub') ||
            gName.contains('arabic') ||
            gName.contains('german') ||
            gName.contains('hindi') ||
            gName.contains('psc') ||
            gName.contains('english');
        if (isAnyHubGroup) {
          final countRes = await _supabase
              .from(_groupMessagesTable)
              .select('id')
              .eq('group_id', actualId)
              .count(CountOption.exact);
          final total = countRes.count;
          if (total < 600) return;
          final oldestRows = await _supabase
              .from(_groupMessagesTable)
              .select('id')
              .eq('group_id', actualId)
              .order('created_at', ascending: true)
              .limit(300);
          final oldIds = (oldestRows as List)
              .map((r) => r['id']?.toString() ?? '')
              .where((id) => id.isNotEmpty)
              .toList();
          for (final idStr in oldIds) {
            await _supabase.from(_groupMessagesTable).delete().eq('id', idStr);
          }
          return;
        }

        // 1. Non-admin text/media cleanup (12h for regular groups) — Admin messages stay for 48h (2 days)!
        await _supabase
            .from(_groupMessagesTable)
            .delete()
            .eq('group_id', actualId)
            .neq('message_type', 'voice')
            .neq('sender_id', PocketMateService.masterAdminUserId)
            .lt('created_at', cutoffTime.toIso8601String());

        // 1b. Admin messages stay for 48 hours (2 days) before cleanup
        final adminCutoff =
            DateTime.now().subtract(const Duration(hours: 48)).toUtc();
        await _supabase
            .from(_groupMessagesTable)
            .delete()
            .eq('group_id', actualId)
            .eq('sender_id', PocketMateService.masterAdminUserId)
            .neq('message_type', 'voice')
            .lt('created_at', adminCutoff.toIso8601String());

        // 2. 3-hour Supabase Storage + DB cleanup for non-admin voice messages
        final voiceCutoff =
            DateTime.now().subtract(const Duration(hours: 3)).toUtc();
        final oldVoices = await _supabase
            .from(_groupMessagesTable)
            .select('id, file_url, metadata')
            .eq('group_id', actualId)
            .eq('message_type', 'voice')
            .lt('created_at', voiceCutoff.toIso8601String());

        final List<String> storagePathsToDelete = [];
        final List<String> dbIdsToDelete = [];
        for (final row in oldVoices) {
          final meta = row['metadata'];
          final bool isAdminVoice =
              meta is Map && meta['is_admin_voice'] == true;
          if (isAdminVoice) continue; // Keep admin voices until cleared in Admin Panel

          final idStr = row['id']?.toString();
          if (idStr != null && idStr.isNotEmpty) {
            dbIdsToDelete.add(idStr);
          }

          String? sPath =
              meta is Map ? meta['storage_path']?.toString() : null;
          if (sPath == null || sPath.isEmpty) {
            final fileUrl = row['file_url']?.toString() ?? '';
            const marker = '/voice-messages/';
            final idx = fileUrl.indexOf(marker);
            if (idx != -1) {
              sPath = fileUrl.substring(idx + marker.length);
            }
          }
          if (sPath != null && sPath.isNotEmpty) {
            storagePathsToDelete.add(sPath);
          }
        }

        if (storagePathsToDelete.isNotEmpty) {
          try {
            await _supabase.storage
                .from('voice-messages')
                .remove(storagePathsToDelete);
          } catch (e) {
            debugPrint('Voice storage 3h cleanup note: $e');
          }
        }
        for (final msgId in dbIdsToDelete) {
          await _supabase.from(_groupMessagesTable).delete().eq('id', msgId);
        }
      }

      debugPrint('Supabase ${_isEnglishHubGroup ? "15m English Hub" : "12h"} cleanup completed for: $groupId');
    } catch (e) {
      debugPrint('Error during database cleanup: $e');
    }
  }

  Future<void> editMessage(String messageId, String newText) async {
    final isPersonal = groupId.startsWith('p:') || groupId.startsWith('m:');
    try {
      await _supabase.from(isPersonal ? _messagesTable : _groupMessagesTable).update({
        'message_text': newText,
        'is_edited': true,
      }).eq('id', messageId);

      // Update local state for immediate feedback
      state.whenData((messages) {
        final index = messages.indexWhere((m) => m.id == messageId);
        if (index != -1) {
          final updated = ChatMessage.fromJson({
            ...messages[index].toJson(),
            'message_text': newText,
            'is_edited': true,
          });
          final updatedList = List<ChatMessage>.from(messages);
          updatedList[index] = updated;
          state = AsyncData(updatedList);
          _saveToCache(updatedList);
        }
      });
    } catch (e) {
      rethrow;
    }
  }

  // Load more messages (pagination)
  Future<void> loadMoreMessages() async {
    if (!_hasMoreMessages || state.isLoading || _isLoadingMore) return;

    _isLoadingMore = true;
    _currentPage++;

    try {
      final moreMessages = await _fetchMessages();
      state = AsyncData(moreMessages);
      _saveToCache(moreMessages); // Cache the extended history
    } catch (e) {
      _currentPage--; // Revert on error
      rethrow;
    } finally {
      _isLoadingMore = false;
    }
  }

  /// 💬 Public helper to safely append an incoming message (e.g. from English Hub robot or real-time)
  void addIncomingMessage(ChatMessage message) {
    state.whenData((current) {
      if (!current.any((m) => m.id == message.id)) {
        final updated = [message, ...current];
        state = AsyncData(updated);
        _saveToCache(updated);
      }
    });
  }

  Future<ChatMessage?> sendMessage({
    required String text,
    required String messageType,
    String? fileUrl,
    int? voiceDuration,
    String? replyToId,
    String? galleryId,
    String? thoughtId,
    Map<String, dynamic>? metadata,
  }) async {
    final uid = ref.read(currentUserIdProvider);
    if (uid.isEmpty) return null;

    final isPersonal = groupId.startsWith('p:') || groupId.startsWith('m:');
    final actualId = isPersonal ? groupId.substring(2) : groupId;

    // 🏛️ The President chat: handle via PocketPresidentService
    if (PocketPresidentService.isPresidentId(actualId)) {
      final now = DateTime.now();
      final msgId = 'pres_msg_${now.millisecondsSinceEpoch}';
      final userMessage = ChatMessage(
        id: msgId,
        receiverId: actualId,
        senderId: uid,
        messageText: text,
        messageType: messageType,
        fileUrl: fileUrl,
        voiceDuration: voiceDuration,
        replyToMessageId: replyToId,
        createdAt: now,
        isOptimistic: false,
        isRead: true,
      );

      // Save user message in President Service (local + sync to Supabase reports)
      await PocketPresidentService.sendUserMessageToPresident(
        userId: uid,
        messageText: text.isNotEmpty ? text : (messageType == 'voice' ? '🎤 Voice Note' : 'Media Attachment'),
        messageType: messageType,
        fileUrl: fileUrl,
        existingMessageId: msgId,
      );

      // Update state immediately
      state.whenData((messages) {
        final updated = [userMessage, ...messages.where((m) => m.id != userMessage.id)];
        state = AsyncData(updated);
        _saveToCache(updated);
      });

      // Instantly update conversations list tile
      if (_isKid) {
        ref.read(kidsConversationsProvider.notifier).updateLastMessage(
          conversationId: actualId,
          message: text.isNotEmpty ? text : (messageType == 'voice' ? '🎤 Voice Message' : 'Photo'),
          time: DateTime.now(),
          senderId: uid,
        );
      } else {
        ref.read(conversationsProvider.notifier).updateLastMessage(
          conversationId: actualId,
          message: text.isNotEmpty ? text : (messageType == 'voice' ? '🎤 Voice Message' : 'Photo'),
          time: DateTime.now(),
          senderId: uid,
        );
      }

      // 🤖 Trigger Autonomous President Robot / AI Response for citizen questions & doubts
      PocketRobotService.typingStatusNotifier.value = {
        ...PocketRobotService.typingStatusNotifier.value,
        PocketPresidentService.presidentId: true,
      };

      Future.delayed(const Duration(milliseconds: 1800), () async {
        try {
          final replyText = await PocketPresidentService.generatePresidentRobotReply(
            userMessage: text,
            currentUserId: uid,
          );

          final replyNow = DateTime.now();
          final replyId = 'pres_reply_${replyNow.millisecondsSinceEpoch}';

          await PocketPresidentService.sendPresidentReplyToUser(
            targetUserId: uid,
            replyText: replyText,
            adminName: 'Presidential AI Desk',
            existingMessageId: replyId,
          );

          final replyMsg = ChatMessage(
            id: replyId,
            receiverId: uid,
            senderId: PocketPresidentService.presidentId,
            messageText: replyText,
            messageType: 'text',
            createdAt: replyNow,
            isOptimistic: false,
            isRead: false,
          );

          addIncomingMessage(replyMsg);

          ref.read(conversationsProvider.notifier).updateLastMessage(
            conversationId: PocketPresidentService.presidentId,
            message: replyText,
            time: replyNow,
            senderId: PocketPresidentService.presidentId,
          );
        } catch (e) {
          debugPrint('Error generating President robot reply: $e');
        } finally {
          PocketRobotService.typingStatusNotifier.value = {
            ...PocketRobotService.typingStatusNotifier.value,
            PocketPresidentService.presidentId: false,
          };
        }
      });

      return userMessage;
    }

    // 🤖 Pocket Robot chat: handle locally with AI-powered instant human-like response
    if (PocketRobotService.isRobotId(actualId)) {
      final robot = PocketRobotService.getRobotById(actualId) ?? PocketRobotService.getRobotByLevel(1);
      final userMessage = ChatMessage(
        id: 'msg_${DateTime.now().millisecondsSinceEpoch}',
        receiverId: actualId,
        senderId: uid,
        messageText: text,
        messageType: messageType,
        fileUrl: fileUrl,
        voiceDuration: voiceDuration,
        replyToMessageId: replyToId,
        createdAt: DateTime.now(),
        isOptimistic: false,
        isRead: true,
      );

      // Save user message locally
      await PocketRobotService.saveRobotChatMessage(uid, actualId, userMessage.toJson());

      // Update state with user message immediately
      state.whenData((messages) {
        final updated = [userMessage, ...messages];
        state = AsyncData(updated);
        _saveToCache(updated);
      });

      // Instantly update conversations list tile
      if (_isKid) {
        ref.read(kidsConversationsProvider.notifier).updateLastMessage(
          conversationId: actualId,
          message: text.isNotEmpty ? text : (messageType == 'voice' ? '🎤 Voice Message' : 'Photo'),
          time: DateTime.now(),
          senderId: uid,
        );
      } else {
        ref.read(conversationsProvider.notifier).updateLastMessage(
          conversationId: actualId,
          message: text.isNotEmpty ? text : (messageType == 'voice' ? '🎤 Voice Message' : 'Photo'),
          time: DateTime.now(),
          senderId: uid,
        );
      }

      // Handle Pocket Talk challenge to Robot
      if (messageType == 'pocket_talk_request') {
        await PocketTrophyService.acceptPact(myId: actualId, otherUserId: uid);
        Future.delayed(const Duration(milliseconds: 1000), () async {
          const acceptText =
              "⚡ Challenge Accepted! I've joined your 4-Day Spoken Pact. Speak with me for 15 minutes daily in English to win your Gold Trophy! 🏆🎙️";
          final replyMsg = ChatMessage(
            id: 'robot_pact_${DateTime.now().millisecondsSinceEpoch}',
            receiverId: uid,
            senderId: actualId,
            messageText: acceptText,
            messageType: 'text',
            createdAt: DateTime.now(),
            isOptimistic: false,
            isRead: true,
          );
          await PocketRobotService.saveRobotChatMessage(
              uid, actualId, replyMsg.toJson());
          addIncomingMessage(replyMsg);
          ref.read(conversationsProvider.notifier).updateLastMessage(
                conversationId: actualId,
                message: acceptText,
                time: DateTime.now(),
                senderId: actualId,
              );
        });
        return userMessage;
      }

      // Asynchronously generate authentic AI response from robot
      if (messageType == 'voice' && fileUrl != null && fileUrl.isNotEmpty) {

        PocketRobotService.transcribeAudio(audioUrl: fileUrl).then((transcript) {
          final effectiveText = (transcript != null && transcript.trim().isNotEmpty)
              ? transcript.trim()
              : (text.isNotEmpty && text != 'Voice Message 🎤' ? text : 'I sent a voice note to you!');
          _triggerRobotAiReply(
            robot: robot,
            userText: effectiveText,
            uid: uid,
            robotId: actualId,
            replyAsVoice: true,
          );
        }).catchError((_) {
          _triggerRobotAiReply(
            robot: robot,
            userText: (text.isNotEmpty && text != 'Voice Message 🎤') ? text : 'I sent a voice note to you!',
            uid: uid,
            robotId: actualId,
            replyAsVoice: true,
          );
        });
      } else {
        _triggerRobotAiReply(
          robot: robot,
          userText: text,
          uid: uid,
          robotId: actualId,
          replyAsVoice: false,
        );
      }

      return userMessage;
    }

    // Build self-contained snapshot for replied message so quote previews never break
    final Map<String, dynamic> enrichedMetadata = Map<String, dynamic>.from(metadata ?? {});
    Map<String, dynamic>? quotedSnapshot;
    if (replyToId != null && replyToId.isNotEmpty) {
      ChatMessage? quoted;
      final currentList = state.value ?? [];
      for (final m in currentList) {
        if (m.id == replyToId) {
          quoted = m;
          break;
        }
      }
      if (quoted == null) {
        final cached = LocalSyncServer().getCachedMessages(uid, actualId);
        for (final item in cached) {
          final map = Map<String, dynamic>.from(item is ChatMessage ? item.toJson() : item);
          if (map['id']?.toString() == replyToId) {
            quoted = ChatMessage.fromJson(map);
            break;
          }
        }
      }
      if (quoted != null) {
        quotedSnapshot = {
          'id': quoted.id,
          'message_text': quoted.messageText,
          'message_type': quoted.messageType,
          'file_url': quoted.fileUrl,
          'sender_id': quoted.senderId,
          'sender_name': quoted.senderName ?? 'Mate',
          'sender': {
            'profile': {
              'name': quoted.senderName ?? 'Mate',
              'profile_image_url': quoted.senderProfile?['profile_image_url'],
            }
          }
        };
        enrichedMetadata['reply_to'] = quotedSnapshot;
      }
    }

    // Create optimistic message
    final optimisticMessage = ChatMessage(
      id: 'temp_${DateTime.now().millisecondsSinceEpoch}',
      groupId: isPersonal ? null : actualId,
      receiverId: isPersonal ? actualId : null,
      senderId: uid,
      messageText: text,
      messageType: messageType,
      fileUrl: fileUrl,
      voiceDuration: voiceDuration,
      replyToMessageId: replyToId,
      replyToMessage: quotedSnapshot,
      createdAt: DateTime.now(),
      isOptimistic: true,
      metadata: enrichedMetadata,
    );

    // Add optimistically to UI immediately
    _optimisticMessages.add(optimisticMessage);
    final currentList = state.value ?? [];
    state = AsyncValue.data([optimisticMessage, ...currentList]);

    String finalContent = text;
    if (isPersonal && enrichedMetadata.isNotEmpty) {
      try {
        finalContent = jsonEncode(enrichedMetadata);
      } catch (_) {}
    }

    // Only set reply_to_message_id if it is a valid 36-char PostgreSQL UUID.
    // Non-UUID IDs (e.g. temp_, robot_msg_) will cause Postgres syntax error (22P02).
    // The rich quoted message snapshot is safely preserved in enrichedMetadata['reply_to'].
    final bool isValidReplyUuid = replyToId != null &&
        replyToId.isNotEmpty &&
        RegExp(r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$')
            .hasMatch(replyToId);

    final Map<String, dynamic> messageData = {
      'sender_id': uid,
      'message_text': text,
      'message_type': messageType,
      'file_url': fileUrl,
      'voice_duration': voiceDuration,
      'reply_to_message_id': isValidReplyUuid ? replyToId : null,
      'gallery_id': galleryId,
      'thought_id': thoughtId,
      'metadata': enrichedMetadata,
    };

    if (isPersonal) {
      messageData['receiver_id'] = actualId;
      messageData['content'] = finalContent; // Kept for legacy compatibility
    } else {
      messageData['group_id'] = actualId;
    }

    // Clean up nulls
    messageData.removeWhere((key, value) => value == null);

    try {
      const String selectQueryInsert = '''
            *,
            reply_to:reply_to_message_id(
              id,
              message_text,
              message_type,
              file_url,
              sender_id,
              metadata,
              sender:users!sender_id(
                profile:profile!user_id(name, profile_image_url, pocket_score, learning_points, xp, day, learning_day, learning_stage, stage, level)
              )
            ),
            sender:users!sender_id(
              profile:profile!user_id(name, profile_image_url, pocket_score, learning_points, xp, day, learning_day, learning_stage, stage, level)
            ),
            gallery:gallery_id(
              *,
              user:users!user_id(
                profile:profile!user_id(name, profile_image_url)
              )
            ),
            thought:thought_id(
              *,
              user:users!user_id(
                profile:profile!user_id(name, profile_image_url)
              )
            )
          ''';

      Map<String, dynamic> response;
      try {
        response = await _supabase
            .from(isPersonal ? _messagesTable : _groupMessagesTable)
            .insert(messageData)
            .select(selectQueryInsert)
            .single();
      } catch (insertSelectError) {
        debugPrint(
            'Insert with selectQueryInsert failed ($insertSelectError), trying simple insert');
        response = await _supabase
            .from(isPersonal ? _messagesTable : _groupMessagesTable)
            .insert(messageData)
            .select('*')
            .single();
      }


      final sender = _safeGet(response['sender']);
      final senderProfile = _safeGet(sender?['profile']);
      final replyTo = _safeGet(response['reply_to']) ?? quotedSnapshot ?? _safeGet(enrichedMetadata['reply_to']);

      final fullMessage = ChatMessage.fromJson({
        ...response,
        'sender_profile': senderProfile,
        'reply_to': replyTo,
        'gallery': _safeGet(response['gallery']),
        'thought': _safeGet(response['thought']),
      });

      // Remove from optimistic list and update state
      _optimisticMessages.remove(optimisticMessage);

      state.whenData((messages) {
        final List<ChatMessage> updatedList = List.from(messages);
        final optIndex =
            updatedList.indexWhere((m) => m.id == optimisticMessage.id);

        final alreadyHasFull = updatedList.any((m) => m.id == fullMessage.id);
        if (alreadyHasFull) {
          // Real-time already inserted fullMessage; safely remove the temporary optimistic item
          updatedList.removeWhere((m) => m.id == optimisticMessage.id);
        } else if (optIndex != -1) {
          updatedList[optIndex] = fullMessage;
        } else {
          updatedList.insert(0, fullMessage);
        }

        // Strict deduplication by message id
        final seenIds = <String>{};
        final uniqueList = <ChatMessage>[];
        for (final msg in updatedList) {
          if (seenIds.add(msg.id)) {
            uniqueList.add(msg);
          }
        }

        state = AsyncData(uniqueList);
        _saveToCache(uniqueList);
      });

      // Update relevant metadata for the chat list
      final displayMsg = text.isNotEmpty
          ? text
          : (messageType == 'voice'
              ? '🎤 Voice Message'
              : (messageType == 'snap'
                  ? '⚡ Pocket Snap'
                  : (messageType == 'gallery' ? '🎨 Artwork' : 'Attachment')));

      try {
        if (isPersonal) {
          // 🌐 Schedule delayed (2-3 mins) background language check for personal chat (English-only)
          if (text.isNotEmpty &&
              !PocketRobotService.isRobotId(actualId) &&
              !PocketPresidentService.isPresidentId(actualId)) {
            PocketPersonalChatLanguageService.instance.scheduleMessageCheck(
              messageId: fullMessage.id,
              messageText: text,
              senderId: uid,
              receiverId: actualId,
              chatId: groupId,
            );
          }

          final u1 = uid.compareTo(actualId) < 0 ? uid : actualId;
          final u2 = uid.compareTo(actualId) < 0 ? actualId : uid;

          final updateRes = await _supabase.from(_conversationsTable).update({
            'last_message': displayMsg,
            'last_message_time': DateTime.now().toIso8601String(),
            'updated_at': DateTime.now().toIso8601String(),
            'last_sender_id': uid,
          }).or(
              'and(user1_id.eq.$u1,user2_id.eq.$u2),and(user1_id.eq.$u2,user2_id.eq.$u1)').select();

          if (updateRes.isEmpty) {
            try {
              await _supabase.from(_conversationsTable).insert({
                'user1_id': u1,
                'user2_id': u2,
                'last_message': displayMsg,
                'last_message_time': DateTime.now().toIso8601String(),
                'last_sender_id': uid,
                'unread_count': 1,
              });
            } catch (_) {}
          }

          if (_isKid) {
            ref.read(kidsConversationsProvider.notifier).updateLastMessage(
              conversationId: actualId,
              message: displayMsg,
              time: DateTime.now(),
              senderId: uid,
            );
          } else {
            ref.read(conversationsProvider.notifier).updateLastMessage(
              conversationId: actualId,
              message: displayMsg,
              time: DateTime.now(),
              senderId: uid,
            );
          }
        } else {
          await _supabase.from(_groupsTable).update({
            'last_message': displayMsg,
            'last_message_time': DateTime.now().toIso8601String(),
            'updated_at': DateTime.now().toIso8601String(),
          }).eq('id', actualId);

          if (_isKid) {
            ref.read(kidsConversationsProvider.notifier).updateLastMessage(
              conversationId: actualId,
              message: displayMsg,
              time: DateTime.now(),
              senderId: uid,
            );
          } else {
            ref.read(conversationsProvider.notifier).updateLastMessage(
              conversationId: actualId,
              message: displayMsg,
              time: DateTime.now(),
              senderId: uid,
            );
          }
        }
      } catch (metaError) {
        debugPrint('Error updating metadata: $metaError');
      }

      // 🔔 Dispatch Real-Time FCM Push Notification to recipient device
      try {
        final senderName = (senderProfile?['name'] ?? 'Mate').toString();
        PushNotificationService.dispatchChatMessagePushNotification(
          senderId: uid,
          senderName: senderName,
          messageText: displayMsg,
          receiverId: isPersonal ? actualId : null,
          groupId: isPersonal ? null : actualId,
        );
      } catch (pushErr) {
        debugPrint('Note sending push notification from chat: $pushErr');
      }

      return fullMessage;
    } catch (e) {
      debugPrint('Error sending message: $e');
      // Offline / Insert failed: Mark as pending instead of removing

      final pendingMessage = ChatMessage(
        id: optimisticMessage.id,
        groupId: optimisticMessage.groupId,
        receiverId: optimisticMessage.receiverId,
        senderId: optimisticMessage.senderId,
        messageText: optimisticMessage.messageText,
        messageType: optimisticMessage.messageType,
        fileUrl: optimisticMessage.fileUrl,
        voiceDuration: optimisticMessage.voiceDuration,
        replyToMessageId: optimisticMessage.replyToMessageId,
        createdAt: optimisticMessage.createdAt,
        isOptimistic: false, // No longer just optimistic but pending
        isPending: true,
        metadata: optimisticMessage.metadata,
      );

      _optimisticMessages.remove(optimisticMessage);

      state.whenData((messages) {
        final List<ChatMessage> updatedList = List.from(messages);
        final optIndex =
            updatedList.indexWhere((m) => m.id == optimisticMessage.id);

        if (optIndex != -1) {
          updatedList[optIndex] = pendingMessage;
        } else {
          updatedList.insert(0, pendingMessage);
        }

        state = AsyncData(updatedList);
        _saveToCache(updatedList);
      });
      return null;
    }
  }

  void _triggerRobotAiReply({
    required PocketRobot robot,
    required String userText,
    required String uid,
    required String robotId,
    bool replyAsVoice = false,
  }) async {
    // 💬 Set live typing indicator on for this robot
    PocketRobotService.setTyping(robotId, true);

    try {
      final history = await PocketRobotService.getRobotChatHistory(uid, robotId);
      final aiReply = await PocketRobotService.generateRobotReply(
        robot: robot,
        userMessage: userText,
        history: history,
      );

      final wordCount = aiReply.split(RegExp(r'\s+')).length;
      final estimatedVoiceDuration = (wordCount / 2.5).round().clamp(3, 45);

      final robotMessage = ChatMessage(
        id: 'robot_msg_${DateTime.now().millisecondsSinceEpoch}',
        receiverId: uid,
        senderId: robotId,
        messageText: aiReply,
        messageType: replyAsVoice ? 'robot_voice' : 'text',
        voiceDuration: replyAsVoice ? estimatedVoiceDuration : null,
        createdAt: DateTime.now(),
        isRead: false,
        metadata: {
          'is_robot_voice': replyAsVoice,
          'transcript': aiReply,
          'auto_play': replyAsVoice,
        },
        senderProfile: {
          'name': robot.name,
          'profile_image_url': robot.avatarUrl,
        },
      );

      await PocketRobotService.saveRobotChatMessage(uid, robotId, robotMessage.toJson());

      state.whenData((messages) {
        final updated = [robotMessage, ...messages];
        state = AsyncData(updated);
        _saveToCache(updated);
      });

      try {
        if (_isKid) {
          ref.invalidate(kidsConversationsProvider);
        } else {
          ref.invalidate(conversationsProvider);
        }
      } catch (_) {}
    } catch (e) {
      debugPrint('Error triggering robot AI reply: $e');
    } finally {
      // 💬 Turn off typing indicator
      PocketRobotService.setTyping(robotId, false);
    }
  }

  Future<void> updateMessageFileUrl(String messageId, String fileUrl) async {
    final isPersonal = groupId.startsWith('p:') || groupId.startsWith('m:');
    try {
      await _supabase.from(isPersonal ? _messagesTable : _groupMessagesTable).update({
        'file_url': fileUrl,
      }).eq('id', messageId);

      // Update local state for immediate feedback
      state.whenData((messages) {
        final index = messages.indexWhere((m) => m.id == messageId);
        if (index != -1) {
          final existing = messages[index];
          final updated = ChatMessage.fromJson({
            ...existing.toJson(),
            'file_url': fileUrl,
            'isOptimistic': false,
            'isPending': false,
          });
          final updatedList = List<ChatMessage>.from(messages);
          updatedList[index] = updated;
          state = AsyncData(updatedList);
          _saveToCache(updatedList);
        }
      });
    } catch (e) {
      debugPrint('Error updating message file URL: $e');
      rethrow;
    }
  }

  Future<void> deleteMessage(String messageId) async {
    final isPersonal = groupId.startsWith('p:') || groupId.startsWith('m:');
    // Optimistically remove from UI
    state.whenData((messages) {
      state = AsyncData(messages.where((m) => m.id != messageId).toList());
    });

    try {
      final uid = ref.read(currentUserIdProvider);
      if (uid.isNotEmpty) {
        final prefix = _isKid ? 'kids_' : 'adult_';
        await LocalSyncServer().deleteCachedMessage(uid, groupId, messageId, prefix: prefix);
      }

      await _supabase
          .from(isPersonal ? _messagesTable : _groupMessagesTable)
          .delete()
          .eq('id', messageId);
      // Real-time listener confirms deletion
    } catch (e) {
      // Revert on error - refresh from server
      ref.invalidateSelf();
      rethrow;
    }
  }

  // Cache Logic: Persist messages locally for 34h+ history (or 35m local TTL for English Hub)
  Future<List<ChatMessage>> _loadFromCache() async {
    final uid = ref.read(currentUserIdProvider);
    if (uid.isEmpty) return [];

    final isPersonal = groupId.startsWith('p:') || groupId.startsWith('m:');
    final actualId = isPersonal ? groupId.substring(2) : groupId;
    if (PocketPresidentService.isPresidentId(actualId)) {
      final presHistory = await PocketPresidentService.getPresidentChatHistory(uid);
      if (presHistory.isNotEmpty) {
        return presHistory.map((data) => ChatMessage.fromJson(data)).toList();
      }
    }

    final prefix = _isKid ? 'kids_' : 'adult_';
    final cachedData = LocalSyncServer().getCachedMessages(uid, groupId, prefix: prefix);
    final allMessages = cachedData
        .map((m) => ChatMessage.fromJson(Map<String, dynamic>.from(m)))
        .toList();

    if (_isEnglishHubGroup) {
      final localCutoff = DateTime.now().subtract(const Duration(hours: 24));
      final validMessages = allMessages.where((m) => m.createdAt.isAfter(localCutoff)).toList();
      if (validMessages.length < allMessages.length) {
        unawaited(LocalSyncServer().saveMessages(uid, groupId, validMessages, prefix: prefix));
      }
      return validMessages;
    }

    return allMessages;
  }

  Future<void> updateOptimisticMessage(String optimisticId, String fileUrl) async {
    state.whenData((messages) {
      final index = messages.indexWhere((m) => m.id == optimisticId);
      if (index != -1) {
        final existing = messages[index];
        final updated = ChatMessage.fromJson({
          ...existing.toJson(),
          'file_url': fileUrl,
          'isOptimistic': false,
          'isPending': false, // No longer pending once URL is there
        });
        final updatedList = List<ChatMessage>.from(messages);
        updatedList[index] = updated;
        state = AsyncValue.data(updatedList);
        _saveToCache(updatedList);
      }
    });
  }

  Future<void> _saveToCache(List<ChatMessage> messages) async {
    final uid = ref.read(currentUserIdProvider);
    if (uid.isEmpty) return;
    final prefix = _isKid ? 'kids_' : 'adult_';
    List<ChatMessage> toSave = messages;
    if (_isEnglishHubGroup) {
      final localCutoff = DateTime.now().subtract(const Duration(hours: 24));
      toSave = messages.where((m) => m.createdAt.isAfter(localCutoff)).toList();
    }
    final isPersonal = groupId.startsWith('p:') || groupId.startsWith('m:');
    final actualId = isPersonal ? groupId.substring(2) : groupId;
    if (PocketPresidentService.isPresidentId(actualId)) {
      unawaited(PocketPresidentService.savePresidentChatMessages(
        uid,
        messages.map((m) => m.toJson()).toList(),
      ));
    }
    await LocalSyncServer().saveMessages(uid, groupId, toSave, prefix: prefix);
  }

  Future<ChatMessage?> _fetchMessageById(String id) async {
    final isPersonal = groupId.startsWith('p:') || groupId.startsWith('m:');
    try {
      const String selectQueryFetch = '''
        *,
        reply_to:reply_to_message_id(
          id,
          message_text,
          message_type,
          file_url,
          sender_id,
          metadata,
          sender:users!sender_id(
            profile:profile!user_id(name, profile_image_url, pocket_score, learning_points, xp, day, learning_day, learning_stage, stage, level)
          )
        ),
        sender:users!sender_id(
          profile:profile!user_id(name, profile_image_url, pocket_score, learning_points, xp, day, learning_day, learning_stage, stage, level)
        ),
        gallery:gallery_id(
          *,
          user:users!user_id(
            profile:profile!user_id(name, profile_image_url)
          )
        ),
        thought:thought_id(
          *,
          user:users!user_id(
            profile:profile!user_id(name, profile_image_url)
          )
        )
      ''';

      final response = await _supabase
          .from(isPersonal ? _messagesTable : _groupMessagesTable)
          .select(selectQueryFetch)
          .eq('id', id)
          .maybeSingle();

      if (response == null) return null;

      final sender = _safeGet(response['sender']);
      final senderProfile = _safeGet(sender?['profile']);
      final replyTo = _safeGet(response['reply_to']);

      return ChatMessage.fromJson({
        ...Map<String, dynamic>.from(response),
        'sender_profile': senderProfile,
        'reply_to': replyTo,
        'gallery': _safeGet(response['gallery']),
        'thought': _safeGet(response['thought']),
      });
    } catch (e) {
      debugPrint('Error fetching message by id: $e');
      return null;
    }
  }

  // Helper to safely extract Map from potential List (Supabase Joins)
  Map<String, dynamic>? _safeGet(dynamic input) {
    if (input == null) return null;
    if (input is Map) return Map<String, dynamic>.from(input);
    if (input is List && input.isNotEmpty) {
      final first = input.first;
      if (first is Map) return Map<String, dynamic>.from(first);
    }
    return null;
  }
}
