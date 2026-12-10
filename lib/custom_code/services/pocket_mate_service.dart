import 'pocket_pinned_conversations_service.dart';
import 'package:pocket_mates_app/custom_code/services/contacts_name_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/kids/pocket_kids_robots_data.dart';
import 'dart:async';
import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_robot_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_president_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_action_chat_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_score_level_engine.dart';

/// 🤝 PocketMateService: Central service for managing Snapchat-style Mates,
/// connection requests, connection pinning, and 100% private interactions.
class PocketMateService {
  static final PocketMateService _instance = PocketMateService._internal();
  factory PocketMateService() => _instance;
  PocketMateService._internal();

  static final _supabase = SupaFlow.client;

  /// Resolves the real username/display name for a user, never falling back to generic 'Learner' or 'Pocket Mate'
  static String resolveRealUserName({
    required String userId,
    String? preferredName,
    Map<String, dynamic>? profileMap,
  }) {
    if (preferredName != null) {
      final p = preferredName.trim();
      if (p.isNotEmpty &&
          p != 'Pocket Mate' &&
          p != 'Poket Mate' &&
          p != 'User' &&
          p != 'Mate' &&
          p != 'Learner' &&
          !p.startsWith('Learner ') &&
          p != 'Challenger' &&
          p != 'Attacker' &&
          p != 'Opponent') {
        return p;
      }
    }
    // Check animal mentor
    final animal = PocketKidsRobotsData.getAnimalById(userId);
    if (animal != null && animal.name.isNotEmpty) {
      return animal.name;
    }
    // Check AI Robot
    if (PocketRobotService.isRobotId(userId)) {
      final bot = PocketRobotService.getRobotById(userId);
      if (bot != null && bot.name.isNotEmpty) {
        return bot.name;
      }
    }
    // Check President
    if (PocketPresidentService.isPresidentId(userId)) {
      return 'The President 🏛️';
    }
    // Check user phone contacts sync
    final fromContacts = ContactsNameService().getDisplayName(userId: userId, fallbackName: '');
    if (fromContacts.isNotEmpty &&
        fromContacts != 'Pocket Mate' &&
        fromContacts != 'Poket Mate' &&
        fromContacts != 'User' &&
        fromContacts != 'Learner' &&
        !fromContacts.startsWith('Learner ') &&
        fromContacts != 'Mate') {
      return fromContacts;
    }
    // Check profile map
    if (profileMap != null) {
      final dn = (profileMap['display_name'] ??
              profileMap['name'] ??
              profileMap['first_name'] ??
              profileMap['username'] ??
              profileMap['shop_name'] ??
              '')
          .toString()
          .trim();
      if (dn.isNotEmpty &&
          dn != 'Pocket Mate' &&
          dn != 'Poket Mate' &&
          dn != 'User' &&
          dn != 'Mate' &&
          dn != 'Learner' &&
          !dn.startsWith('Learner ')) {
        return dn;
      }
    }
    if (userId.length >= 4) {
      return 'Mate #${userId.substring(0, 4).toUpperCase()}';
    }
    return 'Mate';
  }

  /// Check if two users are mutual Mates
  static Future<bool> isMate(String myId, String otherUserId) async {
    if (myId.isEmpty || otherUserId.isEmpty || myId == otherUserId) return true;
    // 🏛️ The President is an official Mate of every citizen in Pocket World
    if (PocketPresidentService.isPresidentId(otherUserId) ||
        otherUserId == 'pocket_president' ||
        PocketPresidentService.isPresidentId(myId) ||
        myId == 'pocket_president') {
      return true;
    }
    try {
      final prefs = await SharedPreferences.getInstance();
      final list = prefs.getStringList('pocket_mates_$myId') ?? [];
      if (list.contains(otherUserId)) return true;

      // If other user is a robot, check local list only (robots don't exist in Supabase follows table)
      if (PocketRobotService.isRobotId(otherUserId) ||
          !RegExp(r'^[0-9a-fA-F-]{36}$').hasMatch(otherUserId)) {
        return false;
      }

      // Check follows / friendships in DB
      final res = await _supabase
          .from('follows')
          .select('id')
          .eq('follower_id', myId)
          .eq('followed_id', otherUserId)
          .maybeSingle();

      if (res != null) {
        list.add(otherUserId);
        await prefs.setStringList('pocket_mates_$myId', list);
        return true;
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  /// Add a user or entity to local mates list
  static Future<void> addMateLocally(String myId, String otherUserId) async {
    if (myId.isEmpty || otherUserId.isEmpty) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final list = prefs.getStringList('pocket_mates_$myId') ?? [];
      if (!list.contains(otherUserId)) {
        list.add(otherUserId);
        await prefs.setStringList('pocket_mates_$myId', list);
      }
    } catch (_) {}
  }

  /// Remove a user or entity from local mates list
  static Future<void> removeMateLocally(String myId, String otherUserId) async {
    if (myId.isEmpty || otherUserId.isEmpty) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final list = prefs.getStringList('pocket_mates_$myId') ?? [];
      if (list.contains(otherUserId)) {
        list.remove(otherUserId);
        await prefs.setStringList('pocket_mates_$myId', list);
      }
    } catch (_) {}
  }

  /// Send a Mate Request (writes to Supabase notifications table)
  static Future<bool> sendMateRequest({
    required String senderId,
    required String receiverId,
    String? senderName,
    String? receiverName,
    String? receiverAvatarUrl,
    String? message,
    String? contextType, // 'anonymous_chat', 'gallery_market', 'stranger_match', 'pocket_talk'
  }) async {
    if (senderId.isEmpty || receiverId.isEmpty) return false;
    try {
      // If sending to a robot or local candidate, enqueue with human-like response delay
      if (PocketRobotService.isRobotId(receiverId) ||
          !RegExp(r'^[0-9a-fA-F-]{36}$').hasMatch(receiverId)) {
        await PocketRobotService.enqueueUserRequestToRobot(
            userId: senderId, robotId: receiverId);
        final prefs = await SharedPreferences.getInstance();
        final sentList =
            prefs.getStringList('sent_mate_requests_$senderId') ?? [];
        if (!sentList.contains(receiverId)) {
          sentList.add(receiverId);
          await prefs.setStringList('sent_mate_requests_$senderId', sentList);
        }

        // Cache full sent request for instant display in Sent tab
        try {
          final cacheStr = prefs.getString('sent_requests_cache_$senderId');
          List<Map<String, dynamic>> cache = [];
          if (cacheStr != null && cacheStr.isNotEmpty) {
            cache = List<Map<String, dynamic>>.from(json.decode(cacheStr));
          }
          cache.removeWhere((x) =>
              x['user_id'] == receiverId || x['receiver_id'] == receiverId);
          cache.insert(0, {
            'id': 'sent_${DateTime.now().millisecondsSinceEpoch}',
            'user_id': receiverId,
            'receiver_id': receiverId,
            'sender_id': senderId,
            'receiver_name': receiverName ??
                (PocketRobotService.getRobotById(receiverId)?.name ??
                    resolveRealUserName(userId: receiverId)),
            'receiver_profile_image': receiverAvatarUrl ??
                PocketRobotService.getRobotById(receiverId)?.avatarUrl,
            'type': 'mate_request',
            'context_type': contextType ?? 'mate_request',
            'message': message ?? 'Challenged to Pocket Talk',
            'status': 'pending',
            'created_at': DateTime.now().toIso8601String(),
          });
          await prefs.setString('sent_requests_cache_$senderId',
              json.encode(cache.take(50).toList()));
        } catch (_) {}

        return true;
      }

      // Get sender name if not passed
      String name = senderName ?? '';
      if (name.isEmpty || name == 'Pocket Mate' || name == 'Poket Mate') {
        name = resolveRealUserName(userId: senderId);
      }
      if (name.isEmpty || name == 'Learner') {
        final profileRes = await _supabase
            .from('profile')
            .select('name, display_name, shop_name')
            .eq('user_id', senderId)
            .maybeSingle();
        name = resolveRealUserName(
          userId: senderId,
          preferredName: name,
          profileMap: profileRes,
        );
      }

      final notifType = (contextType == 'pocket_talk' || contextType == 'poket_talk')
          ? 'pocket_talk'
          : 'mate_request';
      final defaultMsg = contextType == 'gallery_market'
          ? '$name inquired about your market item. Wants to connect as your Mate!'
          : (contextType == 'pocket_talk' || contextType == 'poket_talk')
              ? '$name challenged you to a 4-Day Spoken English Pact ⚡ (15 mins/day). Check your Poketalk tab!'
              : '$name matched from Anonymous English Chat! Wants to become your Pocket Mate.';

      await _supabase.from('notifications').insert({
        'user_id': receiverId,
        'sender_id': senderId,
        'source_id': senderId,
        'type': notifType,
        'message': message ?? defaultMsg,
        'status': 'pending',
        'created_at': DateTime.now().toIso8601String(),
      });

      // Also record in SharedPreferences for rapid local sync
      final prefs = await SharedPreferences.getInstance();
      final sentList =
          prefs.getStringList('sent_mate_requests_$senderId') ?? [];
      if (!sentList.contains(receiverId)) {
        sentList.add(receiverId);
        await prefs.setStringList('sent_mate_requests_$senderId', sentList);
      }

      // Cache full sent request for instant display in Sent tab
      try {
        final cacheStr = prefs.getString('sent_requests_cache_$senderId');
        List<Map<String, dynamic>> cache = [];
        if (cacheStr != null && cacheStr.isNotEmpty) {
          cache = List<Map<String, dynamic>>.from(json.decode(cacheStr));
        }
        cache.removeWhere((x) =>
            x['user_id'] == receiverId || x['receiver_id'] == receiverId);
        cache.insert(0, {
          'id': 'sent_${DateTime.now().millisecondsSinceEpoch}',
          'user_id': receiverId,
          'receiver_id': receiverId,
          'sender_id': senderId,
          'receiver_name': receiverName,
          'receiver_profile_image': receiverAvatarUrl,
          'type': 'mate_request',
          'context_type': contextType ?? 'mate_request',
          'message': message ?? defaultMsg,
          'status': 'pending',
          'created_at': DateTime.now().toIso8601String(),
        });
        await prefs.setString('sent_requests_cache_$senderId',
            json.encode(cache.take(50).toList()));
      } catch (_) {}

      // Automatically create system mate_request chat message & update conversation
      unawaited(PocketActionChatService.sendMateRequestActionMessage(
        senderId: senderId,
        receiverId: receiverId,
        senderName: name,
        senderAvatar: receiverAvatarUrl,
        message: message ?? defaultMsg,
      ));

      return true;
    } catch (e) {
      debugPrint('Error sending mate request: $e');
      return false;
    }
  }

  /// Accept a Mate Request:
  /// 1. Updates notification status to 'accepted'
  /// 2. Adds mutual follow in 'follows' table
  /// 3. Ensures conversation exists in 'conversations'
  /// 4. Adds to local Mates lists for 0ms perceptible delay
  static Future<bool> acceptMateRequest({
    required String notificationId,
    required String myId,
    required String senderId,
  }) async {
    try {
      if (PocketRobotService.isRobotId(senderId) ||
          senderId.startsWith('robot_')) {
        await PocketRobotService.acceptRobotRequest(
            myId: myId, robotId: senderId);
        await addMateLocally(myId, senderId);
        await addMateLocally(senderId, myId);

        // Clear any pending sent request tracking for this robot
        try {
          final prefs = await SharedPreferences.getInstance();
          final sentList =
              prefs.getStringList('sent_mate_requests_$myId') ?? [];
          if (sentList.contains(senderId)) {
            sentList.remove(senderId);
            await prefs.setStringList('sent_mate_requests_$myId', sentList);
          }
        } catch (_) {}

        if (notificationId.isNotEmpty &&
            !notificationId.startsWith('local_') &&
            !notificationId.startsWith('robot_')) {
          try {
            await _supabase
                .from('notifications')
                .update({'status': 'accepted'}).eq('id', notificationId);
          } catch (_) {}
        }
        return true;
      }

      // 1. Update notification in DB
      if (notificationId.isNotEmpty &&
          !notificationId.startsWith('local_') &&
          !notificationId.startsWith('robot_')) {
        try {
          await _supabase
              .from('notifications')
              .update({'status': 'accepted'}).eq('id', notificationId);
        } catch (_) {}
      }

      // 2. Add mutual follows in DB
      try {
        await _supabase.from('follows').upsert([
          {
            'follower_id': myId,
            'followed_id': senderId,
            'created_at': DateTime.now().toIso8601String(),
          },
          {
            'follower_id': senderId,
            'followed_id': myId,
            'created_at': DateTime.now().toIso8601String(),
          }
        ]);
      } catch (_) {}

      // 3. Ensure conversation row exists in 'conversations'
      try {
        final existingConv = await _supabase
            .from('conversations')
            .select('id')
            .or('and(user1_id.eq.$myId,user2_id.eq.$senderId),and(user1_id.eq.$senderId,user2_id.eq.$myId)')
            .maybeSingle();

        String? convId;
        if (existingConv == null) {
          final newConv = await _supabase.from('conversations').insert({
            'user1_id': myId,
            'user2_id': senderId,
            'last_message': '🤝 You are now Mates! Say hi!',
            'last_message_time': DateTime.now().toIso8601String(),
            'updated_at': DateTime.now().toIso8601String(),
            'unread_count': 0,
            'is_group': false,
          }).select('id').maybeSingle();
          convId = newConv?['id']?.toString();
        } else {
          convId = existingConv['id']?.toString();
          if (convId != null) {
            await _supabase.from('conversations').update({
              'last_message': '🤝 You are now Mates! Say hi!',
              'last_message_time': DateTime.now().toIso8601String(),
              'updated_at': DateTime.now().toIso8601String(),
            }).eq('id', convId);
          }
        }

        if (myId.isNotEmpty && senderId.isNotEmpty) {
          try {
            await _supabase.from('messages').insert({
              'sender_id': myId,
              'receiver_id': senderId,
              'content': '🎉 You are now Mates! Let\'s practice English!',
              'message_text': '🎉 You are now Mates! Let\'s practice English!',
              'message_type': 'text',
              'created_at': DateTime.now().toIso8601String(),
            });
          } catch (_) {}
        }
      } catch (_) {}

      // 4. Update local SharedPreferences
      final prefs = await SharedPreferences.getInstance();
      final myMatesKey = 'pocket_mates_$myId';
      final list = prefs.getStringList(myMatesKey) ?? [];
      if (!list.contains(senderId)) {
        list.add(senderId);
        await prefs.setStringList(myMatesKey, list);
      }

      // 5. Notify sender that request was accepted
      try {
        final myProfile = await _supabase
            .from('profile')
            .select('name')
            .eq('user_id', myId)
            .maybeSingle();
        final myName = myProfile?['name'] ?? 'A Mate';

        await _supabase.from('notifications').insert({
          'user_id': senderId,
          'sender_id': myId,
          'source_id': myId,
          'type': 'mate_accepted',
          'message':
              '✨ $myName accepted your Mate Request! You are now Mates.',
          'status': 'unread',
          'created_at': DateTime.now().toIso8601String(),
        });
      } catch (_) {}

      return true;
    } catch (e) {
      debugPrint('Error accepting mate request: $e');
      return false;
    }
  }

  /// Decline / reject a Mate Request
  static Future<bool> declineMateRequest({
    required String notificationId,
    required String myId,
    String? senderId,
  }) async {
    try {
      if (senderId != null && PocketRobotService.isRobotId(senderId)) {
        await PocketRobotService.declineRobotRequest(
            myId: myId, robotId: senderId);
        if (notificationId.isNotEmpty &&
            !notificationId.startsWith('local_') &&
            !notificationId.startsWith('robot_')) {
          try {
            await _supabase
                .from('notifications')
                .update({'status': 'declined'}).eq('id', notificationId);
          } catch (_) {}
        }
        return true;
      }

      if (notificationId.isNotEmpty &&
          !notificationId.startsWith('local_') &&
          !notificationId.startsWith('robot_')) {
        try {
          await _supabase
              .from('notifications')
              .update({'status': 'declined'}).eq('id', notificationId);
        } catch (_) {}
      }
      return true;
    } catch (e) {
      debugPrint('Error declining mate request: $e');
      return false;
    }
  }

  /// Check whether there is an outgoing pending request sent from senderId to receiverId
  static Future<bool> hasPendingSentRequest(
      String senderId, String receiverId) async {
    if (senderId.isEmpty || receiverId.isEmpty) return false;
    // Robots and President are never locked behind pending requests
    if (PocketRobotService.isRobotId(receiverId) ||
        receiverId.startsWith('robot_') ||
        PocketPresidentService.isPresidentId(receiverId) ||
        receiverId == 'pocket_president') {
      try {
        final prefs = await SharedPreferences.getInstance();
        final list = prefs.getStringList('pocket_mates_$senderId') ?? [];
        if (list.contains(receiverId)) {
          final sentList =
              prefs.getStringList('sent_mate_requests_$senderId') ?? [];
          if (sentList.contains(receiverId)) {
            sentList.remove(receiverId);
            await prefs.setStringList('sent_mate_requests_$senderId', sentList);
          }
          return false;
        }
      } catch (_) {}
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final sentList =
          prefs.getStringList('sent_mate_requests_$senderId') ?? [];
      if (sentList.contains(receiverId)) return true;

      final res = await _supabase
          .from('notifications')
          .select('id')
          .eq('sender_id', senderId)
          .eq('user_id', receiverId)
          .inFilter('type', ['mate_request', 'pocket_talk', 'poket_talk'])
          .eq('status', 'pending')
          .maybeSingle();

      if (res != null) {
        sentList.add(receiverId);
        await prefs.setStringList('sent_mate_requests_$senderId', sentList);
        return true;
      }
      return false;
    } catch (_) {
      return false;
    }
  }

  /// Get pending incoming request received by receiverId from senderId if any
  static Future<Map<String, dynamic>?> getPendingIncomingRequest(
      String receiverId, String senderId) async {
    if (receiverId.isEmpty || senderId.isEmpty) return null;
    try {
      final res = await _supabase
          .from('notifications')
          .select('*')
          .eq('user_id', receiverId)
          .eq('sender_id', senderId)
          .inFilter('type', ['mate_request', 'pocket_talk', 'poket_talk'])
          .eq('status', 'pending')
          .maybeSingle();

      if (res != null) return Map<String, dynamic>.from(res);

      if (PocketRobotService.isRobotId(senderId)) {
        final prefs = await SharedPreferences.getInstance();
        final localStr = prefs.getString('pending_pocket_requests_$receiverId');
        if (localStr != null && localStr.isNotEmpty) {
          final localReqs =
              List<Map<String, dynamic>>.from(json.decode(localStr));
          final found = localReqs.firstWhere(
            (x) => x['senderId'] == senderId,
            orElse: () => {},
          );
          if (found.isNotEmpty) {
            return {
              'id': found['id'],
              'sender_id': found['senderId'],
              'sender_name': found['senderName'],
              'message': found['message'],
              'status': 'pending',
              'is_robot': true,
            };
          }
        }
      }
      return null;
    } catch (_) {
      return null;
    }
  }

  /// Get set of all user IDs where currentUser has sent a pending mate request
  static Future<Set<String>> getPendingSentRequestUserIds(String myId) async {
    if (myId.isEmpty) return {};
    try {
      final prefs = await SharedPreferences.getInstance();
      final sentList = prefs.getStringList('sent_mate_requests_$myId') ?? [];
      final set = Set<String>.from(sentList);

      final res = await _supabase
          .from('notifications')
          .select('user_id')
          .eq('sender_id', myId)
          .inFilter('type', ['mate_request', 'pocket_talk', 'poket_talk'])
          .eq('status', 'pending');
      for (final r in (res as List)) {
        if (r['user_id'] != null) set.add(r['user_id'].toString());
      }
      return set;
    } catch (_) {
      return {};
    }
  }

  /// Check if a user ID is a Pocket Robot
  static bool isRobot(String userId) {
    return userId.startsWith('pocket_robot_') || userId.startsWith('robot_');
  }

  /// Fetch all sent requests by currentUser (both pending and recent)
  static Future<List<Map<String, dynamic>>> getSentRequests(String myId) async {
    if (myId.isEmpty) return [];
    final List<Map<String, dynamic>> sentRequests = [];
    final Set<String> seenReceiverIds = {};

    try {
      final response = await _supabase
          .from('notifications')
          .select('*')
          .eq('sender_id', myId)
          .inFilter('type', ['mate_request', 'pocket_talk', 'poket_talk'])
          .order('created_at', ascending: false);

      for (final r in (response as List)) {
        final req = Map<String, dynamic>.from(r);
        final receiverId = req['user_id']?.toString() ?? req['receiver_id']?.toString() ?? '';
        if (receiverId.isNotEmpty) {
          seenReceiverIds.add(receiverId);

          if (PocketRobotService.isRobotId(receiverId)) {
            final bot = PocketRobotService.getRobotById(receiverId);
            req['receiver_name'] = bot?.name ?? 'Robot Mate';
            req['receiver_profile_image'] = bot?.avatarUrl;
          } else {
            try {
              final resolvedName = ContactsNameService().getDisplayName(userId: receiverId, fallbackName: '');
              final profileRes = await _supabase
                  .from('profile')
                  .select('name, display_name, shop_name, profile_image_url')
                  .or('user_id.eq.$receiverId,id.eq.$receiverId')
                  .maybeSingle();

              req['receiver_name'] = resolveRealUserName(
                userId: receiverId,
                preferredName: resolvedName,
                profileMap: profileRes,
              );

              if (profileRes != null) {
                req['receiver_profile_image'] = profileRes['profile_image_url'];
              }
            } catch (_) {
              req['receiver_name'] = resolveRealUserName(userId: receiverId);
            }
          }
        }
        sentRequests.add(req);
      }
    } catch (e) {
      debugPrint('Error fetching sent requests from DB: $e');
    }

    // Merge with locally cached sent requests
    try {
      final prefs = await SharedPreferences.getInstance();
      final cacheStr = prefs.getString('sent_requests_cache_$myId');
      if (cacheStr != null && cacheStr.isNotEmpty) {
        final localList =
            List<Map<String, dynamic>>.from(json.decode(cacheStr));
        for (final item in localList) {
          final recId = item['user_id']?.toString() ??
              item['receiver_id']?.toString() ??
              '';
          if (recId.isNotEmpty && !seenReceiverIds.contains(recId)) {
            seenReceiverIds.add(recId);
            sentRequests.add(item);
          }
        }
      }
    } catch (_) {}

    return sentRequests;
  }

  /// Fetch all pending connection requests for a user (combining Supabase & Local Robot requests)
  static Future<List<Map<String, dynamic>>> getPendingRequests(
      String userId) async {
    if (userId.isEmpty) return [];
    final List<Map<String, dynamic>> requests = [];
    final prefs = await SharedPreferences.getInstance();
    final matesList = prefs.getStringList('pocket_mates_$userId') ?? [];

    try {
      final response = await _supabase
          .from('notifications')
          .select('*')
          .eq('user_id', userId)
          .inFilter('type', [
            'mate_request',
            'pocket_talk',
            'poket_talk',
            'couple_spend_invite',
            'follow_request',
            'friend_request',
            'citadel_fight',
            'citadel_attack'
          ])
          .or('status.eq.pending,status.eq.unread,status.is.null')
          .order('created_at', ascending: false);

      for (final item in (response as List)) {
        final map = Map<String, dynamic>.from(item);
        final senderId = map['sender_id']?.toString() ?? '';
        final itemType = map['type']?.toString() ?? '';

        // Exclude if already connected as a Pocket Mate (except Couple invites!)
        if (itemType != 'couple_spend_invite' &&
            senderId.isNotEmpty &&
            matesList.contains(senderId)) {
          continue;
        }

        if (senderId.isNotEmpty && PocketRobotService.isRobotId(senderId)) {
          final robot = PocketRobotService.getRobotById(senderId) ??
              PocketRobotService.getRobotByLevel(1);
          map['sender_name'] = robot.name;
          map['sender_profile_image'] = robot.avatarUrl;
          map['avatar_url'] = robot.avatarUrl;
          map['is_robot'] = true;
          map['stage'] = robot.level;
          map['archetype'] = robot.archetype.name;
        } else if (senderId.isNotEmpty) {
          try {
            // 1. Query 'profile' table first (primary Supabase profile table)
            final prof = await _supabase
                .from('profile')
                .select(
                    'name, display_name, profile_image_url, avatar_config, day, learning_day, level, pocket_score')
                .or('user_id.eq.$senderId,id.eq.$senderId')
                .maybeSingle();
            if (prof != null) {
              map['sender_name'] = resolveRealUserName(
                userId: senderId,
                preferredName: map['sender_name'],
                profileMap: prof,
              );
              map['sender_profile_image'] = prof['profile_image_url'];
              map['avatar_url'] = prof['profile_image_url'];
              map['avatar_config'] = prof['avatar_config'];
              final rawDay = (prof['day'] as num?)?.toInt() ??
                  (prof['learning_day'] as num?)?.toInt() ??
                  (prof['level'] as num?)?.toInt() ??
                  1;
              final score = (prof['pocket_score'] as num?)?.toInt() ?? 0;
              map['stage'] = PocketScoreLevelEngine.calculateEffectiveLevel(
                day: rawDay,
                pocketScore: score,
              );
              map['pocket_score'] = score;
            } else {
              // 2. Secondary fallback to 'users' table
              try {
                final userRes = await _supabase
                    .from('users')
                    .select('id, display_name, name, username, photo_url, avatar_url, avatar_config, level, learning_day')
                    .eq('id', senderId)
                    .maybeSingle();
                if (userRes != null) {
                  final dName = userRes['display_name'] ?? userRes['name'] ?? userRes['username'];
                  if (dName != null && dName.toString().trim().isNotEmpty) {
                    map['sender_name'] = dName.toString().trim();
                  }
                  map['sender_profile_image'] = userRes['photo_url'] ?? userRes['avatar_url'];
                  map['avatar_url'] = userRes['avatar_url'] ?? userRes['photo_url'];
                  map['avatar_config'] = userRes['avatar_config'];
                  final rawDay = (userRes['learning_day'] as num?)?.toInt() ?? (userRes['level'] as num?)?.toInt() ?? 1;
                  map['stage'] = rawDay;
                }
              } catch (_) {}
            }
          } catch (_) {}

          if (map['sender_name'] == null ||
              map['sender_name'].toString().trim().isEmpty ||
              map['sender_name'] == 'Learner' ||
              map['sender_name'].toString().startsWith('Learner ')) {
            map['sender_name'] = resolveRealUserName(
              userId: senderId,
              preferredName: map['sender_name'],
            );
          }
        }
        requests.add(map);
      }
    } catch (e) {
      debugPrint('Error fetching pending notifications from Supabase: $e');
    }

    // Merge with local robot requests
    try {
      await PocketRobotService.ensureIncomingRobotRequests(userId, 1);
      final localStr = prefs.getString('pending_pocket_requests_$userId');
      if (localStr != null && localStr.isNotEmpty) {
        final localReqs =
            List<Map<String, dynamic>>.from(json.decode(localStr));
        for (final lr in localReqs) {
          final senderId =
              lr['senderId']?.toString() ?? lr['id']?.toString() ?? '';
          if (senderId.isNotEmpty && matesList.contains(senderId)) {
            continue;
          }
          final robot = PocketRobotService.getRobotById(senderId) ??
              PocketRobotService.getRobotByLevel(1);
          if (!requests.any((x) =>
              x['id'] == lr['id'] || (x['sender_id'] == senderId))) {
            requests.add({
              'id': lr['id'],
              'sender_id': senderId,
              'sender_name': lr['senderName'] ?? robot.name,
              'sender_profile_image': robot.avatarUrl,
              'avatar_url': robot.avatarUrl,
              'avatar_config': lr['avatarConfig'],
              'message': lr['message'],
              'created_at': lr['time'] ?? DateTime.now().toIso8601String(),
              'is_robot': true,
              'stage': robot.level,
              'archetype': lr['archetype'] ?? robot.archetype.name,
            });
          }
        }
      }
    } catch (_) {}

    return requests;
  }

  /// Toggle Pinned Conversation status
  static Future<bool> togglePinConversation(
      String userId, String conversationId) async {
    return await PocketPinnedConversationsService.instance.togglePinConversation(
      userId: userId,
      conversationId: conversationId,
    );
  }

  /// Get list of pinned conversation IDs
  static Future<List<String>> getPinnedConversations(String userId) async {
    return await PocketPinnedConversationsService.instance.getPinnedConversationIds(userId);
  }

  /// Get list of all local Mate IDs (President is always present for all citizens)
  static Future<List<String>> getMatesList(String userId) async {
    if (userId.isEmpty) return [PocketPresidentService.presidentId];
    try {
      final prefs = await SharedPreferences.getInstance();
      final list = prefs.getStringList('pocket_mates_$userId') ?? [];
      if (!list.contains(PocketPresidentService.presidentId)) {
        list.insert(0, PocketPresidentService.presidentId);
        await prefs.setStringList('pocket_mates_$userId', list);
      }
      return list;
    } catch (_) {
      return [PocketPresidentService.presidentId];
    }
  }

  /// Add user directly to Mates list
  static Future<void> addMate(String userId, String mateId) async {
    if (userId.isEmpty || mateId.isEmpty) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = 'pocket_mates_$userId';
      final list = prefs.getStringList(key) ?? [];
      if (!list.contains(mateId)) {
        list.add(mateId);
        await prefs.setStringList(key, list);
      }
    } catch (_) {}
  }

  /// Get detailed list of all Mates (Humans, Robots, President) with profiles
  static Future<List<Map<String, dynamic>>> getDetailedMatesList(String userId) async {
    if (userId.isEmpty) return [];
    final List<Map<String, dynamic>> detailedMates = [];
    final Set<String> seenIds = {};

    try {
      final mateIds = await getMatesList(userId);
      for (final mateId in mateIds) {
        if (mateId == userId || seenIds.contains(mateId)) continue;
        seenIds.add(mateId);

        // 1. The President
        if (PocketPresidentService.isPresidentId(mateId) || mateId == 'pocket_president') {
          detailedMates.add({
            'id': mateId,
            'user_id': mateId,
            'name': 'The President',
            'avatar_url': 'https://images.unsplash.com/photo-1534528741775-53994a69daeb?auto=format&fit=crop&w=400&q=80',
            'is_robot': false,
            'is_president': true,
            'stage': 90,
            'subtitle': 'Sovereign of Pocket World 🏛️',
          });
          continue;
        }

        // 2. Robot Mate
        if (PocketRobotService.isRobotId(mateId)) {
          final bot = PocketRobotService.getRobotById(mateId);
          detailedMates.add({
            'id': mateId,
            'user_id': mateId,
            'name': bot?.name ?? 'Companion Bot',
            'avatar_url': bot?.avatarUrl,
            'is_robot': true,
            'is_president': false,
            'stage': bot?.level ?? 1,
            'subtitle': 'Companion Robot • Level ${bot?.level ?? 1} 🤖',
          });
          continue;
        }

        // 3. Human Mate
        try {
          final resolvedName = ContactsNameService().getDisplayName(userId: mateId, fallbackName: '');
          final profileRes = await _supabase
              .from('profile')
              .select('name, display_name, profile_image_url, day, learning_day, level, pocket_score')
              .or('user_id.eq.$mateId,id.eq.$mateId')
              .maybeSingle();

          String displayName = resolveRealUserName(
            userId: mateId,
            preferredName: resolvedName,
            profileMap: profileRes,
          );
          String? avatarUrl = profileRes?['profile_image_url'];
          final rawDay = (profileRes?['day'] as num?)?.toInt() ??
              (profileRes?['learning_day'] as num?)?.toInt() ??
              (profileRes?['level'] as num?)?.toInt() ??
              1;
          final score = (profileRes?['pocket_score'] as num?)?.toInt() ?? 0;
          final level = PocketScoreLevelEngine.calculateEffectiveLevel(
            day: rawDay,
            pocketScore: score,
          );

          detailedMates.add({
            'id': mateId,
            'user_id': mateId,
            'name': displayName,
            'avatar_url': avatarUrl,
            'is_robot': false,
            'is_president': false,
            'stage': level,
            'subtitle': 'Day $level Learner 🌟',
          });
        } catch (_) {
          detailedMates.add({
            'id': mateId,
            'user_id': mateId,
            'name': resolveRealUserName(userId: mateId),
            'avatar_url': null,
            'is_robot': false,
            'is_president': false,
            'stage': 1,
            'subtitle': 'Day 1 Learner 🌟',
          });
        }
      }
    } catch (e) {
      debugPrint('Error getting detailed mates: $e');
    }

    return detailedMates;
  }

  static const String masterAdminUserId =
      '188d1b93-1d15-436e-b6ed-455d91ec8bd6';

  static const String _appStoreReviewUid =
      'bf63ed4e-552a-406d-a678-0c0c8edd3da3';

  static const String defaultCommunityUrl =
      'https://chat.whatsapp.com/HqRgqeHEQVm6LoZ7L8dO6r';

  static String buildLocalizedAutomationMessage({
    required String userName,
    required String nativeLang,
    required bool isIndianPhone,
    required String primarySubject,
    required bool isNewUser,
    String? customOverride,
  }) {
    if (customOverride != null && customOverride.trim().isNotEmpty) {
      return customOverride
          .trim()
          .replaceAll('{name}', userName)
          .replaceAll('{track}', primarySubject);
    }
    final lang = nativeLang.trim().toLowerCase();
    if (lang.contains('tamil')) {
      final greeting = isNewUser
          ? 'வணக்கம் $userName! 👋 PoketMates-க்கு வரவேற்கிறோம்! 🎉'
          : 'ஹலோ $userName! 👋 மீண்டும் வரவேற்கிறோம்! 😊';
      return '$greeting\n\n'
          'உங்கள் $primarySubject பயிற்சிக்கான தினசரி அப்டேட்களும் டாஸ்க்குகளும் தொடர்ந்து கிடைக்கும். ஏதேனும் சந்தேகங்கள் (Doubts) இருந்தால் எப்போது வேண்டுமானாலும் கேட்கலாம்.\n\n'
          '🎁 $primarySubject இலவசமாக (Ads உடன்) கற்றுக்கொள்ளலாம். விளம்பரங்கள் இல்லாத VIP பிரீமியம் வெறும் ₹99 மட்டுமே! ✨';
    } else if (lang.contains('telugu')) {
      final greeting = isNewUser
          ? 'నమస్కారం $userName! 👋 PoketMates కు స్వాగతం! 🎉'
          : 'హలో $userName! 👋 మళ్ళీ స్వాగతం! 😊';
      return '$greeting\n\n'
          'మీ $primarySubject అభ్యాసానికి ప్రతిరోజూ డైలీ అప్‌డేట్స్ మరియు టాస్క్‌లు లభిస్తాయి. ఏవైనా సందేహాలు (Doubts) ఉంటే ఎప్పుడైనా అడగవచ్చు.\n\n'
          '🎁 $primarySubject ను ఉచితంగా (Ads తో) నేర్చుకోవచ్చు. Ads లేని VIP ప్రీమియం కేవలం ₹99 మాత్రమే! ✨';
    } else if (lang.contains('hindi')) {
      final greeting = isNewUser
          ? 'नमस्ते $userName! 👋 PoketMates में आपका स्वागत है! 🎉'
          : 'हेलो $userName! 👋 वापस स्वागत है! 😊';
      return '$greeting\n\n'
          'आपको अपनी $primarySubject की तैयारी के लिए रोज़ाना डेली अपडेट्स और टास्क मिलेंगे। कोई भी सवाल (Doubts) हो तो आप कभी भी पूछ सकते हैं।\n\n'
          '🎁 आप $primarySubject को Ads के साथ मुफ्त में सीख सकते हैं, या सिर्फ ₹99 में Ad-Free VIP प्रीमियम ले सकते हैं! ✨';
    } else if (lang.contains('malayalam') ||
        (!lang.contains('english') && isIndianPhone)) {
      final greeting = isNewUser
          ? 'നമസ്കാരം $userName! 👋 PoketMates-ലേക്ക് സ്വാഗതം! 🎉'
          : 'ഹലോ $userName! 👋 വെൽക്കം ബാക്ക്! സുഖമല്ലേ? 😊';
      return '$greeting\n\n'
          'നിങ്ങളുടെ $primarySubject പഠനത്തിന് എല്ലാ ദിവസവും ഡെയിലി അപ്‌ഡേറ്റ്സും ടാസ്ക്കുകളും ലഭിക്കുന്നതാണ്. എന്തെങ്കിലും സംശയങ്ങളോ (Doubts) സഹായമോ ആവശ്യമുണ്ടെങ്കിൽ ഇവിടെ ചോദിക്കാവുന്നതാണ്.\n\n'
          '🎁 $primarySubject സൗജന്യമായി (Ads-ഓടെ) പഠിക്കാം.\n'
          '👑 VIP പ്രീമിയം (വെറും ₹99 മുതൽ) എടുത്താൽ:\n'
          '• 100% പരസ്യങ്ങളില്ലാത്ത (Ad-Free) പഠനം\n'
          '• എല്ലാ 90-ദിവസത്തെ സ്റ്റെപ്പുകളും ടൂളുകളും അൺലോക്ക്\n'
          '• AI സ്പീക്കിംഗ് പ്രാക്ടീസ് + അഡ്മിൻ സപ്പോർട്ട് + സർട്ടിഫിക്കറ്റ്! ✨';
    } else {
      final greeting = isNewUser
          ? 'Hi $userName! 👋 Welcome to PoketMates! 🎉'
          : 'Hello $userName! 👋 Welcome back! How are you doing? 😊';
      return '$greeting\n\n'
          'You will receive daily updates and tasks for your $primarySubject learning journey. Feel free to ask any doubts or questions anytime!\n\n'
          '🎁 Learn $primarySubject for free with ads.\n'
          '👑 Upgrade to VIP Premium (starting at just ₹99) for:\n'
          '• 100% Ad-Free fast learning\n'
          '• All 90-Day Steps & Tools unlocked\n'
          '• AI Speaking Practice + Priority Admin Support + Certificate! ✨';
    }
  }

  /// 🤝 Automatically makes every user mutual Mates with Master Admin (musabthonippadam@gmail.com)
  /// and sends the localized marketable welcome / welcome-back + community link bubble
  static final Set<String> _inFlightWelcomeUids = <String>{};

  /// on signup/first login and for all existing users on app update.
  static Future<void> ensureAdminMateAndWelcome(String uid) async {
    final currentEmail =
        _supabase.auth.currentUser?.email?.toLowerCase().trim() ?? '';
    if (uid.isEmpty ||
        uid == masterAdminUserId ||
        uid == _appStoreReviewUid ||
        currentEmail == 'hira@gmail.com') return;
    if (!_inFlightWelcomeUids.add(uid)) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      String appBuild = 'v4';
      try {
        final info = await PackageInfo.fromPlatform();
        if (info.buildNumber.isNotEmpty) {
          appBuild = info.buildNumber;
        }
      } catch (_) {}
      final doneKey = 'pm_admin_welcome_v4_${appBuild}_$uid';
      if (prefs.getBool(doneKey) == true) return;

      // 0. Read Admin Automation Config from Supabase
      Map<String, dynamic>? cfg;
      try {
        cfg = await _supabase
            .from('admin_automation_config')
            .select('*')
            .eq('id', 1)
            .maybeSingle();
      } catch (_) {}

      final isEnabled = cfg?['is_enabled'] != false;

      // 1. Ensure mutual follows (Mates) with Master Admin
      final existingUserToAdmin = await _supabase
          .from('follows')
          .select('id')
          .eq('follower_id', uid)
          .eq('followed_id', masterAdminUserId)
          .maybeSingle();
      if (existingUserToAdmin == null) {
        await _supabase.from('follows').insert({
          'follower_id': uid,
          'followed_id': masterAdminUserId,
        });
      }

      final existingAdminToUser = await _supabase
          .from('follows')
          .select('id')
          .eq('follower_id', masterAdminUserId)
          .eq('followed_id', uid)
          .maybeSingle();
      if (existingAdminToUser == null) {
        await _supabase.from('follows').insert({
          'follower_id': masterAdminUserId,
          'followed_id': uid,
        });
      }

      if (!isEnabled) return;

      // 2. Fetch user profile to determine VIP status, language/phone and new vs existing user
      final userRow = await _supabase
          .from('profile')
          .select('name, phone_no, native_language, created_at, is_premium, is_vip')
          .eq('user_id', uid)
          .maybeSingle();

      final isVip =
          userRow?['is_premium'] == true || userRow?['is_vip'] == true;
      if (isVip) {
        await prefs.setBool(doneKey, true);
        return;
      }

      final existingMsg = await _supabase
          .from('messages')
          .select('id, message_type')
          .or('and(sender_id.eq.$masterAdminUserId,receiver_id.eq.$uid),and(sender_id.eq.$uid,receiver_id.eq.$masterAdminUserId)')
          .limit(1)
          .maybeSingle();

      final createdAt =
          DateTime.tryParse(userRow?['created_at']?.toString() ?? '');
      final isRecentlyCreated = userRow == null ||
          (createdAt != null &&
              DateTime.now().toUtc().difference(createdAt.toUtc()).inHours <
                  24);
      final isNewUser = existingMsg == null && isRecentlyCreated;

      final rawPhone = userRow?['phone_no']?.toString().trim() ?? '';
      final plainDigits = rawPhone.replaceAll(RegExp(r'[^0-9]'), '');
      final nativeLang =
          userRow?['native_language']?.toString().trim().toLowerCase() ?? '';
      final isIndianPhone = rawPhone.startsWith('+91') ||
          plainDigits.startsWith('91') ||
          (plainDigits.length == 10 &&
              RegExp(r'^[6-9]').hasMatch(plainDigits));
      final userName =
          (userRow?['name']?.toString().trim().isNotEmpty == true)
              ? userRow!['name'].toString().trim()
              : 'Friend';
      final primarySubject =
          prefs.getString('selected_learning_track')?.trim().isNotEmpty == true
              ? prefs.getString('selected_learning_track')!.trim()
              : 'PoketMates';

      final communityLink =
          (cfg?['community_url']?.toString().trim().isNotEmpty == true)
              ? cfg!['community_url'].toString().trim()
              : defaultCommunityUrl;
      final imageUrl = cfg?['image_url']?.toString().trim() ?? '';
      final showVipBtn = cfg?['show_vip_button'] != false;
      final showCommunityBtn = cfg?['show_community_button'] != false;
      final String? customOverride;
      if (isNewUser) {
        customOverride = cfg?['new_user_override']?.toString();
      } else {
        customOverride = cfg?['existing_user_override']?.toString();
      }

      final welcomeText = buildLocalizedAutomationMessage(
        userName: userName,
        nativeLang: nativeLang,
        isIndianPhone: isIndianPhone,
        primarySubject: primarySubject,
        isNewUser: isNewUser,
        customOverride: customOverride,
      );

      await _supabase.from('messages').insert({
        'sender_id': masterAdminUserId,
        'receiver_id': uid,
        'message_type': 'text',
        'message_text': welcomeText,
        'content': welcomeText,
        if (imageUrl.isNotEmpty) 'file_url': imageUrl,
        'metadata': {
          'is_admin_community_welcome': true,
          'community_url': communityLink,
          'is_new_user': isNewUser,
          if (imageUrl.isNotEmpty) 'image_url': imageUrl,
          'show_vip_button': showVipBtn,
          'show_community_button': showCommunityBtn,
          'native_lang': nativeLang,
        },
        'is_read': false,
      });

      await prefs.setBool(doneKey, true);
    } catch (e) {
      debugPrint('ensureAdminMateAndWelcome error: $e');
    } finally {
      _inFlightWelcomeUids.remove(uid);
    }
  }
}
