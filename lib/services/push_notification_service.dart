import 'dart:async';
import 'dart:convert';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_timezone/flutter_timezone.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter/material.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/in_app_notification_service.dart';
import 'package:pocket_mates_app/flutter_flow/nav/nav.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/whatsapp_group_chat.dart';
import 'package:pocket_mates_app/custom_code/services/contacts_name_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_language_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_teaching_notification_data.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_mate_service.dart';

class PushNotificationService {
  static final FlutterLocalNotificationsPlugin _localNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  static const String channelId = 'high_importance_channel';
  static const String channelName = 'High Importance Notifications';
  static const String channelDescription =
      'This channel is used for important notifications, daily missions, and chats.';

  static const AndroidNotificationChannel _androidChannel =
      AndroidNotificationChannel(
    channelId,
    channelName,
    description: channelDescription,
    importance: Importance.max,
    playSound: true,
    enableVibration: true,
  );

  static const AndroidNotificationChannel _alarmChannel =
      AndroidNotificationChannel(
    'alarm_reminder_channel',
    'Study Alarms & Reminders',
    description: 'Daily study alarms and scheduled learning reminders',
    importance: Importance.max,
    playSound: true,
    enableVibration: true,
  );

  static const AndroidNotificationDetails _androidNotificationDetails =
      AndroidNotificationDetails(
    channelId,
    channelName,
    channelDescription: channelDescription,
    icon: '@mipmap/launcher_icon',
    importance: Importance.max,
    priority: Priority.high,
    playSound: true,
    enableVibration: true,
  );

  static const AndroidNotificationDetails _androidAlarmNotificationDetails =
      AndroidNotificationDetails(
    'alarm_reminder_channel',
    'Study Alarms & Reminders',
    channelDescription: 'Daily study alarms and scheduled learning reminders',
    icon: '@mipmap/launcher_icon',
    importance: Importance.max,
    priority: Priority.max,
    playSound: true,
    enableVibration: true,
    audioAttributesUsage: AudioAttributesUsage.alarm,
    category: AndroidNotificationCategory.alarm,
    fullScreenIntent: true,
  );

  static bool _isInitialized = false;

  // Deduplication & anti-spam rate limiters for FCM & group chats
  static final Map<String, DateTime> _recentFcmDedup = {};
  static final Map<String, DateTime> _lastGroupFcmShownAt = {};
  static final Map<String, DateTime> _recentOutboundPushDedup = {};
  static final Map<String, DateTime> _lastOutboundGroupPushAt = {};

  static void _pruneMap(Map<String, DateTime> map, Duration maxAge) {
    if (map.length < 100) return;
    final cutoff = DateTime.now().subtract(maxAge);
    map.removeWhere((_, ts) => ts.isBefore(cutoff));
  }

  static bool _shouldSkipIncomingFcm(
      RemoteMessage message, String title, String body) {
    final now = DateTime.now();
    _pruneMap(_recentFcmDedup, const Duration(minutes: 5));
    _pruneMap(_lastGroupFcmShownAt, const Duration(minutes: 10));

    final data = message.data;
    final String? groupId = data['group_id']?.toString();
    final String? senderId = data['sender_id']?.toString();
    final String? chatId =
        (groupId != null && groupId.isNotEmpty) ? groupId : senderId;

    // 1. Skip if user is already viewing this exact chat/group
    if (chatId != null &&
        chatId.isNotEmpty &&
        InAppNotificationService.currentActiveChatId == chatId) {
      return true;
    }

    // 2. Deduplicate identical messageId or content within 30s
    final String msgId =
        message.messageId ?? data['record_id']?.toString() ?? '';
    if (msgId.isNotEmpty) {
      final prev = _recentFcmDedup['id:$msgId'];
      if (prev != null && now.difference(prev) < const Duration(seconds: 30)) {
        return true;
      }
      _recentFcmDedup['id:$msgId'] = now;
    }

    final String contentKey = 'c:${chatId ?? ''}|$title|$body';
    final bool isAdminSender = senderId == PocketMateService.masterAdminUserId;
    final Duration contentDedupWindow =
        isAdminSender ? const Duration(seconds: 2) : const Duration(seconds: 30);
    final prevContent = _recentFcmDedup[contentKey];
    if (prevContent != null &&
        now.difference(prevContent) < contentDedupWindow) {
      return true;
    }
    _recentFcmDedup[contentKey] = now;

    // 3. Rate-limit group chats (English Hub, etc.) so burst messages never spam/hang
    if (groupId != null && groupId.isNotEmpty) {
      final bool isRobot =
          data['is_robot'] == 'true' || data['is_robot'] == true;
      final Duration cooldown =
          isRobot ? const Duration(seconds: 180) : const Duration(seconds: 45);
      final lastGroupAt = _lastGroupFcmShownAt[groupId];
      if (lastGroupAt != null && now.difference(lastGroupAt) < cooldown) {
        return true;
      }
      _lastGroupFcmShownAt[groupId] = now;
    }

    return false;
  }

  /// Main initialization for Local Notifications and Firebase Cloud Messaging
  static Future<void> initialize() async {
    // Skip on unsupported desktop platforms
    if (!kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.windows ||
            defaultTargetPlatform == TargetPlatform.linux)) {
      debugPrint(
          'PushNotificationService: Skipping on unsupported platform: $defaultTargetPlatform');
      return;
    }

    if (_isInitialized) {
      debugPrint('PushNotificationService: Already initialized.');
      return;
    }

    try {
      // 1. Initialize Firebase Core safely if not yet initialized
      if (Firebase.apps.isEmpty) {
        await Firebase.initializeApp();
      }

      // 2. Configure Local Timezones for persistent scheduled alarms
      await _configureLocalTimeZone();

      // 3. Initialize Local Notifications Plugin
      const AndroidInitializationSettings initializationSettingsAndroid =
          AndroidInitializationSettings('@mipmap/launcher_icon');
      const DarwinInitializationSettings initializationSettingsIOS =
          DarwinInitializationSettings(
        requestAlertPermission: false,
        requestBadgePermission: false,
        requestSoundPermission: false,
      );
      const InitializationSettings initializationSettings =
          InitializationSettings(
        android: initializationSettingsAndroid,
        iOS: initializationSettingsIOS,
      );

      try {
        await _localNotificationsPlugin.initialize(
          settings: initializationSettings,
          onDidReceiveNotificationResponse: _onNotificationTap,
        );
      } catch (localInitError) {
        debugPrint(
            'PushNotificationService: Local notifications init error: $localInitError');
      }

      // 4. Create Android High Importance & Alarm Notification Channels
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
        try {
          final androidImpl =
              _localNotificationsPlugin.resolvePlatformSpecificImplementation<
                  AndroidFlutterLocalNotificationsPlugin>();
          await androidImpl?.createNotificationChannel(_androidChannel);
          await androidImpl?.createNotificationChannel(_alarmChannel);
        } catch (channelError) {
          debugPrint(
              'PushNotificationService: Channel creation error: $channelError');
        }
      }

      // 5. Access FCM instance
      final FirebaseMessaging fcm = FirebaseMessaging.instance;

      // Request notification permission (Android 13+ POST_NOTIFICATIONS & iOS)
      try {
        NotificationSettings settings = await fcm.requestPermission(
          alert: true,
          badge: true,
          sound: true,
          provisional: false,
        );
        if (defaultTargetPlatform == TargetPlatform.iOS) {
          await fcm.setForegroundNotificationPresentationOptions(
            alert: true,
            badge: true,
            sound: true,
          );
        }
        debugPrint(
            'PushNotificationService: Permission status: ${settings.authorizationStatus}');
      } catch (permError) {
        debugPrint(
            'PushNotificationService: Permission request note: $permError');
      }

      // 6. Register background handler early
      try {
        FirebaseMessaging.onBackgroundMessage(
            _firebaseMessagingBackgroundHandler);
      } catch (bgError) {
        debugPrint(
            'PushNotificationService: Background handler note: $bgError');
      }

      // 7. Token management & Supabase sync
      try {
        if (defaultTargetPlatform == TargetPlatform.iOS) {
          String? apnsToken = await fcm.getAPNSToken();
          for (int attempt = 0; attempt < 3 && apnsToken == null; attempt++) {
            await Future.delayed(const Duration(seconds: 2));
            apnsToken = await fcm.getAPNSToken();
          }
        }
        String? token = await fcm.getToken();
        if (token != null) {
          debugPrint('PushNotificationService: FCM Token: $token');
          await _saveTokenToSupabase(token);
        }
        fcm.onTokenRefresh.listen((newToken) async {
          await _saveTokenToSupabase(newToken);
          try {
            await fcm.subscribeToTopic('all_users');
          } catch (_) {}
        });
      } catch (tokenError) {
        debugPrint(
            'PushNotificationService: FCM Token retrieval note: $tokenError');
      }

      // 8. Subscribe to general broadcast topic for free marketing & announcements
      try {
        await fcm.subscribeToTopic('all_users');
        debugPrint('PushNotificationService: Subscribed to topic all_users');
      } catch (topicError) {
        debugPrint(
            'PushNotificationService: Topic subscription note: $topicError');
      }

      // 9. Foreground notification listener: show heads-up floating banner when app is open
      FirebaseMessaging.onMessage.listen((RemoteMessage message) {
        debugPrint(
            'PushNotificationService: Foreground message received: ${message.messageId}');
        RemoteNotification? notification = message.notification;
        final title = notification?.title ??
            message.data['title']?.toString() ??
            'New Message';
        final body = notification?.body ??
            message.data['body']?.toString() ??
            message.data['message']?.toString() ??
            '';

        if (_shouldSkipIncomingFcm(message, title, body)) {
          debugPrint(
              'PushNotificationService: Skipped duplicate/throttled foreground FCM.');
          return;
        }

        if (body.isNotEmpty) {
          InAppNotificationService.show(
            title: title,
            message: body,
            avatarUrl: message.data['avatar_url']?.toString(),
            isRobot: message.data['is_robot'] == 'true' ||
                message.data['is_robot'] == true,
            onTap: () {
              _handleNotificationPayload(message.data);
            },
          );
        }

        // Only show OS tray notification if not already shown by in-app banner,
        // and use deterministic group/message ID so Android collapses instead of duplicating.
        if (notification != null && !kIsWeb && body.isEmpty) {
          final String? groupId = message.data['group_id']?.toString();
          final int stableId = (groupId != null && groupId.isNotEmpty)
              ? groupId.hashCode
              : (message.messageId ?? '$title|$body').hashCode;
          _localNotificationsPlugin.show(
            id: stableId,
            title: notification.title,
            body: notification.body,
            notificationDetails: const NotificationDetails(
              android: _androidNotificationDetails,
              iOS: DarwinNotificationDetails(
                presentAlert: true,
                presentBadge: true,
                presentSound: true,
              ),
            ),
            payload: jsonEncode(message.data),
          );
        }
      });

      // 10. Background tap listener (when app is in background and user clicks notification)
      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        debugPrint(
            'PushNotificationService: App opened from notification: ${message.data}');
        _handleNotificationPayload(message.data);
      });

      // 11. Terminated tap listener (when app was closed and launched via notification tap)
      fcm.getInitialMessage().then((RemoteMessage? message) {
        if (message != null) {
          debugPrint(
              'PushNotificationService: App opened from terminated via notification: ${message.data}');
          _handleNotificationPayload(message.data);
        }
      });

      _isInitialized = true;
      debugPrint('PushNotificationService: Successfully initialized.');
    } catch (e) {
      debugPrint('PushNotificationService initialization error: $e');
    }
  }

  /// Explicitly requests notification permissions on Android and iOS
  /// to trigger the native OS permission prompt immediately.
  static Future<bool> requestPermissionExplicitly() async {
    // Skip on unsupported desktop platforms
    if (!kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.windows ||
            defaultTargetPlatform == TargetPlatform.linux)) {
      return false;
    }

    bool granted = false;

    // 1. Directly invoke the native system permission dialog via permission_handler.
    // This triggers the native Android 13+ POST_NOTIFICATIONS dialog & iOS alert prompt reliably!
    try {
      final status = await Permission.notification.request();
      if (status.isGranted || status.isLimited) {
        granted = true;
      }
      debugPrint(
          'PushNotificationService: Permission.notification result: $status');
    } catch (e) {
      debugPrint('PushNotificationService: Permission.notification error: $e');
    }

    // 2. Also request via FlutterLocalNotificationsPlugin platform implementations
    try {
      if (!kIsWeb && defaultTargetPlatform == TargetPlatform.android) {
        final androidImpl =
            _localNotificationsPlugin.resolvePlatformSpecificImplementation<
                AndroidFlutterLocalNotificationsPlugin>();
        final androidGranted =
            await androidImpl?.requestNotificationsPermission();
        if (androidGranted == true) granted = true;
        debugPrint(
            'PushNotificationService: Android local permission: $androidGranted');
      } else if (!kIsWeb && defaultTargetPlatform == TargetPlatform.iOS) {
        final iosImpl =
            _localNotificationsPlugin.resolvePlatformSpecificImplementation<
                IOSFlutterLocalNotificationsPlugin>();
        final iosGranted = await iosImpl?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
        if (iosGranted == true) granted = true;
        debugPrint(
            'PushNotificationService: iOS local permission: $iosGranted');
      }
    } catch (e) {
      debugPrint(
          'PushNotificationService: Local notification permission error: $e');
    }

    // 3. Request Firebase Messaging permission (iOS & Android)
    try {
      if (Firebase.apps.isNotEmpty) {
        final settings = await FirebaseMessaging.instance.requestPermission(
          alert: true,
          announcement: false,
          badge: true,
          carPlay: false,
          criticalAlert: false,
          provisional: false,
          sound: true,
        );
        if (settings.authorizationStatus == AuthorizationStatus.authorized ||
            settings.authorizationStatus == AuthorizationStatus.provisional) {
          granted = true;
        }
        debugPrint(
            'PushNotificationService: FCM permission status: ${settings.authorizationStatus}');
      }
    } catch (e) {
      debugPrint(
          'PushNotificationService: FCM explicit permission request error: $e');
    }

    // 4. Ensure service is initialized
    try {
      await initialize();
    } catch (_) {}

    return granted;
  }

  /// Configure timezone support safely for repeating daily alarms
  static Future<void> _configureLocalTimeZone() async {
    try {
      tz.initializeTimeZones();
      final timezoneInfo = await FlutterTimezone.getLocalTimezone();
      final String currentTimeZone = timezoneInfo.identifier;
      tz.setLocalLocation(tz.getLocation(currentTimeZone));
      debugPrint(
          'PushNotificationService: Local timezone configured: $currentTimeZone');
    } catch (e) {
      debugPrint(
          'PushNotificationService: Timezone config warning: $e. Falling back to UTC.');
      try {
        tz.setLocalLocation(tz.getLocation('UTC'));
      } catch (_) {}
    }
  }

  /// Handle local notification tap
  static void _onNotificationTap(NotificationResponse response) {
    debugPrint(
        'PushNotificationService: Local notification tapped: ${response.payload}');
    _handleNotificationPayload(response.payload);
  }

  /// Centralized routing helper for notification taps
  static void _handleNotificationPayload(dynamic payloadOrData) {
    if (payloadOrData == null) return;
    try {
      Map<String, dynamic>? dataMap;
      String? payloadStr;

      if (payloadOrData is Map) {
        dataMap = Map<String, dynamic>.from(payloadOrData);
      } else if (payloadOrData is String) {
        payloadStr = payloadOrData.trim();
        if (payloadStr.isEmpty) return;
        if (payloadStr.startsWith('{') && payloadStr.endsWith('}')) {
          try {
            final decoded = jsonDecode(payloadStr);
            if (decoded is Map) {
              dataMap = Map<String, dynamic>.from(decoded);
            }
          } catch (_) {}
        }
      }

      if (dataMap != null) {
        final type = dataMap['type']?.toString() ?? '';
        final groupId = dataMap['group_id']?.toString() ?? '';
        final groupName = dataMap['group_name']?.toString() ?? 'English Hub';
        final senderId = dataMap['sender_id']?.toString() ?? '';

        if (type == 'group_chat' && groupId.isNotEmpty) {
          _navigateToGroupChat(groupId, groupName);
          return;
        }
        if (type == 'chat' && senderId.isNotEmpty) {
          _navigateToDirectChat(senderId);
          return;
        }
        if (type.startsWith('mission') || type.startsWith('marketing_21day')) {
          final ctx = appNavigatorKey.currentContext;
          if (ctx != null) {
            Navigator.of(ctx).popUntil((route) => route.isFirst);
          }
          return;
        }
        payloadStr = type;
      }

      final payload = payloadStr ?? '';
      if (payload.isEmpty) return;
      debugPrint('PushNotificationService: Routing for payload: $payload');
      String? targetUserId;
      if (payload.startsWith('chat_p:')) {
        targetUserId = payload.substring(7);
      } else if (payload.startsWith('contact_joined:')) {
        targetUserId = payload.substring(15);
      } else if (payload.startsWith('user:')) {
        targetUserId = payload.substring(5);
      } else if (payload.startsWith('p:')) {
        targetUserId = payload.substring(2);
      } else if (payload.length >= 20 &&
          !payload.contains(' ') &&
          !payload.contains('/')) {
        // Direct UUID or ID
        targetUserId = payload;
      }

      if (targetUserId != null && targetUserId.isNotEmpty) {
        _navigateToDirectChat(targetUserId);
        return;
      }
    } catch (e) {
      debugPrint('PushNotificationService: Error handling payload: $e');
    }
  }

  /// Safe navigation to a group chat (e.g. English Hub), retrying if context is not yet mounted
  static void _navigateToGroupChat(String groupId, String groupName,
      {int retryCount = 0}) {
    final context = appNavigatorKey.currentContext;
    if (context != null) {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => WhatsAppGroupChat(
            groupId: groupId,
            groupName: groupName,
            showBackButton: true,
          ),
        ),
      );
    } else if (retryCount < 10) {
      Future.delayed(const Duration(milliseconds: 300), () {
        _navigateToGroupChat(groupId, groupName, retryCount: retryCount + 1);
      });
    }
  }

  /// Safe navigation to 1-on-1 personal chat, retrying if context is not yet mounted (e.g., cold start)
  static void _navigateToDirectChat(String targetUserId, {int retryCount = 0}) {
    final context = appNavigatorKey.currentContext;
    if (context != null) {
      final displayName = ContactsNameService().getDisplayName(
        userId: targetUserId,
        fallbackName: 'Poket Mate',
      );
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => WhatsAppGroupChat(
            groupId: 'p:$targetUserId',
            groupName: displayName,
            showBackButton: true,
          ),
        ),
      );
    } else if (retryCount < 10) {
      Future.delayed(const Duration(milliseconds: 300), () {
        _navigateToDirectChat(targetUserId, retryCount: retryCount + 1);
      });
    }
  }

  static DateTime? _lastTokenSyncAt;
  static String? _lastSyncedToken;

  /// Save FCM token to user profile in Supabase & local cache
  static Future<void> _saveTokenToSupabase(String token) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('pm_cached_fcm_token', token);

      final user = SupaFlow.client.auth.currentUser;
      if (user != null) {
        await SupaFlow.client
            .from('profile')
            .update({'fcm_token': token}).eq('user_id', user.id);
        _lastSyncedToken = token;
        _lastTokenSyncAt = DateTime.now();
        await prefs.setString('pm_synced_fcm_token_${user.id}', token);
        debugPrint('PushNotificationService: FCM Token synced with Supabase.');
      }
    } catch (e) {
      debugPrint(
          'PushNotificationService: Failed to sync token with Supabase: $e');
    }
  }

  /// Public method to sync token whenever user logs in or app resumes.
  /// Handles token refresh & ensures Supabase `profile.fcm_token` is never stale.
  static Future<void> syncCurrentUserToken({bool force = false}) async {
    if (kIsWeb) return;
    if (!kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.windows ||
            defaultTargetPlatform == TargetPlatform.linux)) {
      return;
    }
    try {
      final user = SupaFlow.client.auth.currentUser;
      if (user == null) return;

      if (!force &&
          _lastTokenSyncAt != null &&
          _lastSyncedToken != null &&
          DateTime.now().difference(_lastTokenSyncAt!) <
              const Duration(minutes: 10)) {
        return;
      }

      final fcm = FirebaseMessaging.instance;
      if (defaultTargetPlatform == TargetPlatform.iOS) {
        String? apnsToken = await fcm.getAPNSToken();
        if (apnsToken == null) {
          await Future.delayed(const Duration(seconds: 2));
          await fcm.getAPNSToken();
        }
      }

      final token = await fcm.getToken();
      if (token != null && token.isNotEmpty) {
        final prefs = await SharedPreferences.getInstance();
        final prev = prefs.getString('pm_synced_fcm_token_${user.id}');
        if (force ||
            prev != token ||
            _lastTokenSyncAt == null ||
            DateTime.now().difference(_lastTokenSyncAt!) >=
                const Duration(hours: 6)) {
          await _saveTokenToSupabase(token);
        }
      }
      await fcm.subscribeToTopic('all_users');
    } catch (e) {
      debugPrint('PushNotificationService: Error syncing user token: $e');
    }
  }

  /// 🚀 Dispatches a background FCM push notification to the receiver or group members
  /// when a message is sent. Runs safely as a non-blocking background task.
  static void dispatchChatMessagePushNotification({
    required String senderId,
    required String senderName,
    required String messageText,
    String? receiverId,
    String? groupId,
    String? groupName,
    bool isRobot = false,
  }) {
    if (kIsWeb) return;

    // Only skip 1-on-1 local robot chats (not English Hub group chats!)
    if (groupId == null &&
        receiverId != null &&
        (receiverId.startsWith('robot_') || receiverId == 'the_president_ai')) {
      return;
    }

    // Deduplicate & rate-limit outbound pushes to prevent 2x duplicates and group spam
    final now = DateTime.now();
    _pruneMap(_recentOutboundPushDedup, const Duration(minutes: 5));
    _pruneMap(_lastOutboundGroupPushAt, const Duration(minutes: 10));

    final bool isAdminSender = senderId == PocketMateService.masterAdminUserId;
    final String targetKey = groupId ?? receiverId ?? '';
    final String dedupKey = '$targetKey|$senderId|$messageText';
    final Duration outboundDedupWindow =
        (isAdminSender && receiverId != null && receiverId.isNotEmpty)
            ? const Duration(seconds: 2)
            : const Duration(seconds: 60);
    final prevSent = _recentOutboundPushDedup[dedupKey];
    if (prevSent != null &&
        now.difference(prevSent) < outboundDedupWindow) {
      return;
    }
    _recentOutboundPushDedup[dedupKey] = now;

    if (groupId != null && groupId.isNotEmpty) {
      final Duration groupCooldown = isRobot
          ? const Duration(seconds: 180)
          : const Duration(seconds: 45);
      final lastGroupSent = _lastOutboundGroupPushAt[groupId];
      if (lastGroupSent != null &&
          now.difference(lastGroupSent) < groupCooldown) {
        return;
      }
      _lastOutboundGroupPushAt[groupId] = now;
    }

    Future.microtask(() async {
      try {
        final Map<String, dynamic> payload = {};

        if (receiverId != null && receiverId.isNotEmpty) {
          // 1-on-1 direct message
          payload['table'] = 'messages';
          payload['sender_name'] = senderName;
          if (isAdminSender) {
            payload['is_admin_message'] = true;
            payload['priority'] = 'high';
          }
          payload['record'] = {
            'sender_id': senderId,
            'receiver_id': receiverId,
            'message_text': messageText,
            'sender_name': senderName,
            if (isAdminSender) 'is_admin_message': true,
          };
        } else if (groupId != null && groupId.isNotEmpty) {
          // Group message (including English Hub Human & Robot messages)
          payload['table'] = 'group_messages';
          payload['is_robot'] = isRobot;
          payload['sender_name'] = senderName;
          if (groupName != null && groupName.isNotEmpty) {
            payload['group_name'] = groupName;
          }
          payload['record'] = {
            'sender_id': isRobot ? null : senderId,
            'group_id': groupId,
            'message_text': messageText,
            'sender_name': senderName,
            'metadata': {
              if (isRobot) 'is_robot': true,
              if (isRobot) 'robot_name': senderName,
              'sender_name': senderName,
            },
          };
        }

        if (payload.isNotEmpty) {
          await SupaFlow.client.functions.invoke(
            'send-push-notification',
            body: payload,
          );
          debugPrint(
              'PushNotificationService: Dispatched FCM push for chat to Edge function.');
        }
      } catch (e) {
        debugPrint(
            'PushNotificationService: Note dispatching push notification: $e');
      }
    });
  }

  /// 🌅 Show instant local notification
  static Future<void> showInstantNotification({
    required int id,
    required String title,
    required String body,
    String? payload,
  }) async {
    if (kIsWeb) return;
    try {
      await _localNotificationsPlugin.show(
        id: id,
        title: title,
        body: body,
        notificationDetails: const NotificationDetails(
          android: _androidNotificationDetails,
          iOS: DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
          ),
        ),
        payload: payload,
      );
    } catch (e) {
      debugPrint(
          'PushNotificationService: Error showing instant notification: $e');
    }
  }

  /// 🌅 Show instant notification when daily mission unlocks
  static Future<void> showMissionUnlockedNotification(
      {required int day}) async {
    await showInstantNotification(
      id: 9000 + day,
      title: '🌅 Day $day Mission Unlocked!',
      body:
          "Today's daily English challenge is ready for you. Keep your streak alive!",
      payload: 'mission_$day',
    );
  }

  /// ⏰ Schedule a DAILY RECURRING notification that repeats at [hour]:[minute] every day!
  /// Survives app closure and device reboot via Android AlarmManager.
  static Future<void> scheduleDailyNotification({
    required int id,
    required String title,
    required String body,
    required int hour,
    required int minute,
    String? payload,
    bool isAlarm = true,
    bool useBigText = false,
  }) async {
    if (kIsWeb) return;
    try {
      await _configureLocalTimeZone();

      final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
      tz.TZDateTime scheduledDate = tz.TZDateTime(
        tz.local,
        now.year,
        now.month,
        now.day,
        hour,
        minute,
      );

      // If today's target time has already passed or is within 5 mins, schedule for tomorrow
      // so app updates/launches never fire a burst of immediate alarms.
      if (!scheduledDate.isAfter(now.add(const Duration(minutes: 5)))) {
        scheduledDate = scheduledDate.add(const Duration(days: 1));
      }

      final AndroidNotificationDetails androidDetails = useBigText
          ? AndroidNotificationDetails(
              channelId,
              channelName,
              channelDescription: channelDescription,
              icon: '@mipmap/launcher_icon',
              importance: Importance.max,
              priority: Priority.high,
              styleInformation: BigTextStyleInformation(
                body,
                contentTitle: title,
              ),
            )
          : (isAlarm
              ? _androidAlarmNotificationDetails
              : _androidNotificationDetails);

      // AndroidScheduleMode.inexactAllowWhileIdle guarantees NO crash on Android 12/14+
      await _localNotificationsPlugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: scheduledDate,
        notificationDetails: NotificationDetails(
          android: androidDetails,
          iOS: const DarwinNotificationDetails(
            presentAlert: true,
            presentBadge: true,
            presentSound: true,
            interruptionLevel: InterruptionLevel.timeSensitive,
          ),
        ),
        androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
        matchDateTimeComponents:
            DateTimeComponents.time, // Repeats daily at specified time
        payload: payload,
      );

      debugPrint(
        'PushNotificationService: Daily recurring notification set [ID $id] at $scheduledDate (repeats daily)',
      );
    } catch (e) {
      debugPrint(
          'PushNotificationService: Error scheduling daily recurring notification: $e');
    }
  }

  /// ⏰ Schedule morning mission reminder (default: 8:30 AM every day)
  /// Cancels any previous day's daily reminder (e.g. Day 1) and uses fixed ID 9000
  /// so advancing to Day 10 replaces Day 1 cleanly.
  static Future<void> scheduleMorningMissionNotification({
    required int day,
    int targetHour = 9,
    int targetMinute = 30,
  }) async {
    if (!kIsWeb) {
      try {
        // Clear legacy per-day IDs (9001..9095) so Day 1 never repeats when on Day 10
        for (int oldDay = 1; oldDay <= 95; oldDay++) {
          if (oldDay != day) {
            await _localNotificationsPlugin.cancel(id: 9000 + oldDay);
          }
        }
      } catch (_) {}
    }
    final String trackLabel = PocketLearningTrackService.isPsc
        ? 'Kerala PSC'
        : (PocketLearningTrackService.isGerman
            ? 'German'
            : (PocketLearningTrackService.isArabic ? 'Arabic' : 'English'));
    await scheduleDailyNotification(
      id: 9000,
      title: '🌅 Day $day $trackLabel Mission Ready!',
      body: PocketLearningTrackService.isPsc
          ? "Good morning! Day $day Kerala PSC PYQ & GK mission is unlocked. Revise now to boost your rank!"
          : (PocketLearningTrackService.isArabic
              ? "صباح الخير! Day $day Arabic (Alif-Baa & Spoken) mission is unlocked. Practice 5 mins to protect your streak!"
              : (PocketLearningTrackService.isGerman
                  ? "Guten Morgen! Day $day German mission is unlocked. Practice 5 mins to build fluency!"
                  : "Good morning! Day $day English challenge is unlocked. Complete it to build fluency and protect your streak!")),
      hour: targetHour,
      minute: targetMinute,
      payload: 'mission_$day',
    );
  }

  /// 🚀 Schedules 21-Day English Challenge local marketing reminders
  /// using the active user's native language (NO Hindi) & pain-point marketing.
  static Future<void> schedule21DayMarketingLoop({int currentDay = 1}) async {
    await scheduleMultiSlotDailyReminders(currentDay: currentDay);
  }

  /// ⏰ Multi-Slot Dynamic Daily Reminders across 24 hours (every ~3.5-4h)
  /// Automatically uses the user's native language (Malayalam, Tamil, Kannada, Telugu, or English — NO Hindi).
  /// Highlights their current level (Day X) & 21-Day countdown ("X Days Left") with emotional pain-point marketing.
  static Future<void> scheduleMultiSlotDailyReminders({
    required int currentDay,
    bool forceReschedule = false,
  }) async {
    if (kIsWeb) return;
    if (!kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.windows ||
            defaultTargetPlatform == TargetPlatform.linux)) {
      return;
    }

    await PocketLanguageService.init();
    await PocketLearningTrackService.init();

    // Ensure iOS local notification permissions are requested if not yet granted
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      try {
        final iosImpl = _localNotificationsPlugin
            .resolvePlatformSpecificImplementation<
                IOSFlutterLocalNotificationsPlugin>();
        await iosImpl?.requestPermissions(
          alert: true,
          badge: true,
          sound: true,
        );
      } catch (_) {}
    }

    final track = PocketLearningTrackService.currentTrack;

    // Never show Hindi in automated local notifications; use user's selected native language or Malayalam/English.
    final lang = PocketLanguageService.activeLanguageNotifier.value
        .toLowerCase()
        .trim();
    final bool isMl = lang.contains('malayalam') || lang == 'ml';
    final bool isTa = lang.contains('tamil') || lang == 'ta';
    final bool isKn = lang.contains('kannada') || lang == 'kn';
    final bool isTe = lang.contains('telugu') || lang == 'te';

    final int safeDay = currentDay.clamp(1, 90);
    final int daysLeft = (21 - safeDay + 1).clamp(1, 21);

    // Guard against re-scheduling the exact same 5 reminders multiple times on app update/launch
    try {
      final prefs = await SharedPreferences.getInstance();
      final sig = '$track|$safeDay|$lang';
      final prevSig = prefs.getString('pm_last_reminder_sig');
      final prevAtMs = prefs.getInt('pm_last_reminder_at') ?? 0;
      final elapsed = DateTime.now().millisecondsSinceEpoch - prevAtMs;
      if (!forceReschedule &&
          prevSig == sig &&
          elapsed < const Duration(hours: 12).inMilliseconds) {
        debugPrint(
            'PushNotificationService: Skipping duplicate reminder scheduling for ($sig).');
        return;
      }
      await prefs.setString('pm_last_reminder_sig', sig);
      await prefs.setInt(
          'pm_last_reminder_at', DateTime.now().millisecondsSinceEpoch);
    } catch (_) {}

    String localizeMsg({
      required String ml,
      required String ta,
      required String kn,
      required String te,
      required String en,
    }) {
      if (isMl) return ml;
      if (isTa) return ta;
      if (isKn) return kn;
      if (isTe) return te;
      return en;
    }

    final String levelLabel = safeDay <= 21
        ? (daysLeft == 1
            ? 'Day $safeDay/21 • Final Day'
            : 'Day $safeDay/21 • $daysLeft Days Left')
        : (safeDay <= 30
            ? 'Day $safeDay • 30-Day Expert'
            : safeDay <= 60
                ? 'Day $safeDay • 60-Day Pro'
                : 'Day $safeDay • 90-Day Master');

    final List<({
      int id,
      int hour,
      int minute,
      String title,
      String body,
      bool isAlarm,
    })> slots;

    if (PocketLearningTrackService.isPsc) {
      slots = [
        (
          id: 9101,
          hour: 7,
          minute: 30,
          title: '🏛️ കേരള PSC റാങ്ക് മിഷൻ • $levelLabel',
          body:
              'സുപ്രഭാതം! ഇന്നത്തെ മലയാളം, ഇംഗ്ലീഷ്, മാത്‍സ്, ജികെ പിഎസ്‌സി പാഠങ്ങൾ (Day $safeDay) ഇപ്പോൾ തുടങ്ങൂ — റാങ്ക് ലിസ്റ്റിലേക്ക് ഒരു പടി കൂടി!',
          isAlarm: true,
        ),
        (
          id: 9102,
          hour: 11,
          minute: 30,
          title: '📚 PSC Previous Questions • $levelLabel',
          body:
              'ഇന്നത്തെ 10 മിനിറ്റ് PYQ & Memory Code റിവിഷൻ പൂർത്തിയാക്കിയോ? Day $safeDay ഇപ്പോൾ തീർക്കൂ!',
          isAlarm: false,
        ),
        (
          id: 9103,
          hour: 15,
          minute: 30,
          title: '⚡ PSC Speed & Maths Boost • $levelLabel',
          body:
              'നെഗറ്റീവ് മാർക്ക് ഒഴിവാക്കി വേഗത്തിൽ ഉത്തരം കണ്ടെത്താൻ Day $safeDay പിഎസ്‌സി ഡ്രിൽ ഇപ്പോൾ ചെയ്യൂ!',
          isAlarm: false,
        ),
        (
          id: 9104,
          hour: 19,
          minute: 30,
          title: '📰 Current Affairs & GK • $levelLabel',
          body:
              'ഇന്നത്തെ Kerala PSC പ്രധാന ചോദ്യങ്ങളും ആനുകാലിക വിവരങ്ങളും Day $safeDay-ൽ റെഡിയാണ്! 🚀',
          isAlarm: false,
        ),
        (
          id: 9105,
          hour: 22,
          minute: 0,
          title: '🏁 ഉറങ്ങുന്നതിന് മുമ്പ് PSC Day $safeDay തീർക്കൂ!',
          body:
              'ഇന്നത്തെ PSC സ്ട്രീക്ക് നഷ്ടപ്പെടുത്തരുത്! Day $safeDay കംപ്ലീറ്റ് ചെയ്താൽ നാളെ Day ${safeDay + 1} തുറക്കും 🔥',
          isAlarm: false,
        ),
      ];
    } else if (PocketLearningTrackService.isArabic) {
      slots = [
        (
          id: 9101,
          hour: 7,
          minute: 30,
          title: '🇸🇦 21 ദിവസം കൊണ്ട് അറബിക് • $levelLabel',
          body:
              'السَّلَامُ عَلَيْكُمْ! അലിഫ്-ബാഅ്, فَعَلَ ക്രിയാരൂപങ്ങൾ & സംസാര അറബിക് പഠിക്കാൻ Day $safeDay ഇപ്പോൾ തുടങ്ങൂ!',
          isAlarm: true,
        ),
        (
          id: 9102,
          hour: 11,
          minute: 30,
          title: '🗣️ Spoken Arabic & Gulf Fluency • $levelLabel',
          body:
              'ഗൾഫ് ജോലിസ്ഥലത്തും നിത്യജീവിതത്തിലും ആത്മവിശ്വാസത്തോടെ അറബി സംസാരിക്കാൻ Day $safeDay ഇപ്പോൾ പ്രാക്ടീസ് ചെയ്യൂ!',
          isAlarm: false,
        ),
        (
          id: 9103,
          hour: 15,
          minute: 30,
          title: '✍️ فَعَلَ & أ-ت-ي-ن Verb Boost • $levelLabel',
          body:
              'വെറും 5 മിനിറ്റ് കൊണ്ട് ഇന്നത്തെ അറബിക് ക്രിയാരൂപങ്ങളും Secret Code-ഉം മനഃപാഠമാക്കൂ!',
          isAlarm: false,
        ),
        (
          id: 9104,
          hour: 19,
          minute: 30,
          title: '⏳ അറബിക് Day $safeDay ഇപ്പോൾ പൂർത്തിയാക്കൂ!',
          body:
              'ഇനി $daysLeft ദിവസം മാത്രം! Day $safeDay മിഷൻ തീർത്ത് നിങ്ങളുടെ അറബിക് സ്ട്രീക്ക് സംരക്ഷിക്കൂ 🚀',
          isAlarm: false,
        ),
        (
          id: 9105,
          hour: 22,
          minute: 0,
          title: '🏁 ഉറങ്ങുന്നതിന് മുമ്പ് Arabic Day $safeDay തീർക്കൂ!',
          body:
              'Day $safeDay കംപ്ലീറ്റ് ചെയ്താൽ നാളെ Day ${safeDay + 1} തുറക്കും — 21 ദിവസം കൊണ്ട് അറബിക് സ്വന്തമാക്കാം! 🔥',
          isAlarm: false,
        ),
      ];
    } else if (PocketLearningTrackService.isGerman) {
      slots = [
        (
          id: 9101,
          hour: 7,
          minute: 30,
          title: '🇩🇪 21 ദിവസം കൊണ്ട് ജർമൻ A1 • $levelLabel',
          body:
              'Guten Morgen! ഇന്നത്തെ German Day $safeDay പാഠങ്ങളും വാക്കുകളും ഇപ്പോൾ 5 മിനിറ്റിൽ പഠിക്കാം!',
          isAlarm: true,
        ),
        (
          id: 9102,
          hour: 11,
          minute: 30,
          title: '💼 Germany Career & Goethe Prep • $levelLabel',
          body:
              'ജർമ്മൻ സംസാരത്തിലും A1–B2 വ്യാകരണത്തിലും മികവ് നേടാൻ Day $safeDay ഇപ്പോൾ പൂർത്തിയാക്കൂ!',
          isAlarm: false,
        ),
        (
          id: 9103,
          hour: 15,
          minute: 30,
          title: '🎙️ 10-Min Deutsch Speaking • $levelLabel',
          body:
              'വെറും 10 മിനിറ്റ് കൊണ്ട് Day $safeDay ജർമ്മൻ വാചകങ്ങൾ പറഞ്ഞ് പരിശീലിക്കൂ!',
          isAlarm: false,
        ),
        (
          id: 9104,
          hour: 19,
          minute: 30,
          title: '⏳ ഇനി $daysLeft ദിവസം മാത്രം • German Day $safeDay',
          body:
              'നിങ്ങളുടെ German Day $safeDay ലെവൽ ഇപ്പോഴും ബാക്കിയാണ്! ഇപ്പോൾ തന്നെ തീർക്കൂ 🚀',
          isAlarm: false,
        ),
        (
          id: 9105,
          hour: 22,
          minute: 0,
          title: '🏁 ഉറങ്ങുന്നതിന് മുമ്പ് German Day $safeDay തീർക്കൂ!',
          body:
              'Day $safeDay കംപ്ലീറ്റ് ചെയ്താൽ നാളെ Day ${safeDay + 1} തുറക്കും. 21 ദിവസം കൊണ്ട് ജർമൻ A1 സ്വന്തമാക്കാം! 🔥',
          isAlarm: false,
        ),
      ];
    } else {
      slots = <({
      int id,
      int hour,
      int minute,
      String title,
      String body,
      bool isAlarm,
    })>[
      (
        id: 9101,
        hour: 7,
        minute: 30,
        title: localizeMsg(
          ml: '🔥 21 ദിവസം കൊണ്ട് ഇംഗ്ലീഷ് • $levelLabel',
          ta: '🔥 21 நாளில் ஆங்கிலம் • $levelLabel',
          kn: '🔥 21 ದಿನಗಳಲ್ಲಿ ಇಂಗ್ಲಿಷ್ • $levelLabel',
          te: '🔥 21 రోజుల్లో ఇంగ్లీష్ • $levelLabel',
          en: '🔥 21-Day English Plan • $levelLabel',
        ),
        body: localizeMsg(
          ml: safeDay <= 21
              ? '21 ദിവസം കൊണ്ട് ഇംഗ്ലീഷ് പഠിക്കാം! ഇനി $daysLeft ദിവസം ബാക്കി. പേടിയും മടിയും മാറ്റിവെച്ച് ഇപ്പോൾ 5 മിനിറ്റ് തുടങ്ങൂ — നിങ്ങളുടെ സ്വപ്ന ജോലി കാത്തിരിക്കുന്നു!'
              : 'ഇംഗ്ലീഷ് അറിയാത്തതുകൊണ്ട് ഇനി അവസരങ്ങൾ നഷ്ടപ്പെടുത്തരുത്! Day $safeDay ഇപ്പോൾ തുടങ്ങൂ 🔥',
          ta: safeDay <= 21
              ? '21 நாளில் ஆங்கிலம் பேசலாம்! இன்னும் $daysLeft நாட்கள் மட்டுமே. தயக்கத்தை விட்டு இன்று 5 நிமிடம் பயிற்சி செய்யுங்கள்!'
              : 'ஆங்கிலம் தெரியாததால் வாய்ப்புகளை இழக்காதீர்கள்! Day $safeDay இப்போது தொடங்குங்கள் 🔥',
          kn: safeDay <= 21
              ? '21 ದಿನಗಳಲ್ಲಿ ಇಂಗ್ಲಿಷ್ ಮಾತನಾಡಿ! ಇನ್ನೂ $daysLeft ದಿನಗಳು ಬಾಕಿ ಇವೆ. ಭಯ ಬಿಟ್ಟು ಇಂದು 5 ನಿಮಿಷ ಅಭ್ಯಾಸ ಮಾಡಿ!'
              : 'ಇಂಗ್ಲಿಷ್ ಬಾರದೆ ಅವಕಾಶಗಳನ್ನು ಕಳೆದುಕೊಳ್ಳಬೇಡಿ! Day $safeDay ಈಗಲೇ ಪ್ರಾರಂಭಿಸಿ 🔥',
          te: safeDay <= 21
              ? '21 రోజుల్లో ఇంగ్లీష్ మాట్లాడండి! ఇంకా $daysLeft రోజులు మాత్రమే ఉన్నాయి. భయం వదిలి ఈరోజు 5 నిమిషాలు ప్రాక్టీస్ చేయండి!'
              : 'ఇంగ్లీష్ రాకపోవడం వల్ల అవకాశాలు కోల్పోకండి! Day $safeDay ఇప్పుడే ప్రారంభించండి 🔥',
          en: safeDay <= 21
              ? 'Speak English in 21 Days! $daysLeft days left ($levelLabel). Don\'t let hesitation cost you your dream career — take 5 mins right now!'
              : 'Your fluency journey is waiting! Complete Day $safeDay now and protect your momentum 🔥',
        ),
        isAlarm: true,
      ),
      (
        id: 9102,
        hour: 11,
        minute: 30,
        title: localizeMsg(
          ml: '💼 ഇന്റർവ്യൂ & ഓഫീസ് പേടി മാറ്റാം • $levelLabel',
          ta: '💼 நேர்காணல் பயம் போக்கலாம் • $levelLabel',
          kn: '💼 ಇಂಟರ್ವ್ಯೂ ಭಯ ದೂರಮಾಡಿ • $levelLabel',
          te: '💼 ఇంటర్వ్యూ భయం వదిలేయండి • $levelLabel',
          en: '💼 Stop Losing Chances to Fear • $levelLabel',
        ),
        body: localizeMsg(
          ml: safeDay <= 21
              ? 'ഇംഗ്ലീഷ് സംസാരിക്കാൻ മടിയുള്ളതുകൊണ്ട് നല്ല അവസരങ്ങൾ നഷ്ടമാകുന്നുണ്ടോ? 21-Day Plan-ൽ ഇനി $daysLeft ദിവസം മാത്രം — Day $safeDay ഇപ്പോൾ പൂർത്തിയാക്കൂ!'
              : 'മറ്റുള്ളവരുടെ മുന്നിൽ ആത്മവിശ്വാസത്തോടെ ഇംഗ്ലീഷ് സംസാരിക്കാൻ Day $safeDay ഇപ്പോൾ പ്രാക്ടീസ് ചെയ്യൂ 💪',
          ta: 'ஆங்கிலம் பேசத் தயங்குவதால் நல்ல வாய்ப்புகளை இழக்கிறீர்களா? $daysLeft நாட்கள் மட்டுமே — Day $safeDay முடித்து நம்பிக்கையை வளர்த்துக்கொள்ளுங்கள்!',
          kn: 'ಇಂಗ್ಲಿಷ್ ಮಾತನಾಡಲು ಹಿಂಜರಿಯುವುದರಿಂದ ಒಳ್ಳೆಯ ಅವಕಾಶಗಳು ಕೈತಪ್ಪುತ್ತಿವೆಯೇ? $daysLeft ದಿನಗಳು ಬಾಕಿ — Day $safeDay ಈಗಲೇ ಮುಗಿಸಿ!',
          te: 'ఇంగ్లీష్ మాట్లాడటానికి సంకోచించి మంచి అవకాశాలు కోల్పోతున్నారా? $daysLeft రోజులు మాత్రమే — Day $safeDay ఇప్పుడే పూర్తి చేయండి!',
          en: 'Still staying quiet when it\'s your turn to speak? $daysLeft days left in your 21-day sprint — finish Day $safeDay today!',
        ),
        isAlarm: false,
      ),
      (
        id: 9103,
        hour: 15,
        minute: 30,
        title: localizeMsg(
          ml: '🎙️ 10 മിനിറ്റ് സ്പോക്കൺ ബൂസ്റ്റ് • $levelLabel',
          ta: '🎙️ 10 நிமிட ஸ்போக்கன் பூஸ்ட் • $levelLabel',
          kn: '🎙️ 10 ನಿಮಿಷ ಸ್ಪೋಕನ್ ಬೂಸ್ಟ್ • $levelLabel',
          te: '🎙️ 10 నిమిషాల స్పోకెన్ బూస్ట్ • $levelLabel',
          en: '🎙️ 10-Min Spoken Confidence • $levelLabel',
        ),
        body: localizeMsg(
          ml: 'മറ്റുള്ളവരുടെ മുന്നിൽ പേടിയില്ലാതെ ഇംഗ്ലീഷ് സംസാരിക്കണ്ടേ? വെറും 10 മിനിറ്റ് കൊണ്ട് Day $safeDay കംപ്ലീറ്റ് ആക്കൂ — നാളത്തേക്ക് കാത്തിരിക്കരുത്!',
          ta: 'மற்றவர்கள் முன் தயக்கமின்றி ஆங்கிலம் பேச வேண்டுமா? 10 நிமிடத்தில் Day $safeDay முடிக்கவும்!',
          kn: 'ಇತರರ ಮುಂದೆ ಭಯವಿಲ್ಲದೆ ಇಂಗ್ಲಿಷ್ ಮಾತನಾಡಬೇಕೇ? ಕೇವಲ 10 ನಿಮಿಷದಲ್ಲಿ Day $safeDay ಮುಗಿಸಿ!',
          te: 'ఇతరుల ముందు భయం లేకుండా ఇంగ్లీష్ మాట్లాడాలనుకుంటున్నారా? కేవలం 10 నిమిషాల్లో Day $safeDay పూర్తి చేయండి!',
          en: 'Speak without freezing up! Spend just 10 minutes on Day $safeDay right now and feel the difference 🎙️',
        ),
        isAlarm: false,
      ),
      (
        id: 9104,
        hour: 19,
        minute: 30,
        title: localizeMsg(
          ml: '⏳ ഇനി $daysLeft ദിവസം മാത്രം • Day $safeDay',
          ta: '⏳ இன்னும் $daysLeft நாட்கள் மட்டுமே • Day $safeDay',
          kn: '⏳ ಇನ್ನೂ $daysLeft ದಿನಗಳು ಮಾತ್ರ • Day $safeDay',
          te: '⏳ ఇంకా $daysLeft రోజులు మాత్రమే • Day $safeDay',
          en: '⏳ $daysLeft Days Left • Level: Day $safeDay',
        ),
        body: localizeMsg(
          ml: safeDay <= 21
              ? 'നിങ്ങളുടെ ഇന്നത്തെ ലെവൽ (Day $safeDay) ഇപ്പോഴും ബാക്കിയാണ്! 21 ദിവസം കൊണ്ട് ഇംഗ്ലീഷ് നേടാനുള്ള അവസരം കൈവിടരുത് 🚀'
              : 'നിങ്ങളുടെ Day $safeDay ലെവൽ പൂർത്തിയാക്കി സ്ട്രീക്ക് സുരക്ഷിതമാക്കൂ! 🚀',
          ta: 'உங்கள் இன்றைய நிலை (Day $safeDay) இன்னும் முடியவில்லை! 21-Day இலக்கிலிருந்து பின்வாங்காதீர்கள் 🚀',
          kn: 'ನಿಮ್ಮ ಇಂದಿನ ಹಂತ (Day $safeDay) ಇನ್ನೂ ಬಾಕಿ ಇದೆ! 21 ದಿನಗಳ ಗುರಿಯಿಂದ ಹಿಂದೆ ಸರಿಯಬೇಡಿ 🚀',
          te: 'మీ ఈరోజు స్థాయి (Day $safeDay) ఇంకా పూర్తి కాలేదు! 21 రోజుల లక్ష్యం నుండి వెనుకడుగు వేయకండి 🚀',
          en: 'Your Day $safeDay mission is still open! Stay locked in — $daysLeft days left to transform your English 🚀',
        ),
        isAlarm: false,
      ),
      (
        id: 9105,
        hour: 22,
        minute: 0,
        title: localizeMsg(
          ml: '🏁 ഉറങ്ങുന്നതിന് മുമ്പ് Day $safeDay തീർക്കൂ!',
          ta: '🏁 தூங்கும் முன் Day $safeDay முடியுங்கள்!',
          kn: '🏁 ಮಲಗುವ ಮುನ್ನ Day $safeDay ಮುಗಿಸಿ!',
          te: '🏁 నిద్రపోయే ముందు Day $safeDay పూర్తి చేయండి!',
          en: '🏁 Finish Day $safeDay Before Sleep!',
        ),
        body: localizeMsg(
          ml: 'ഇന്നത്തെ ദിവസം വെറുതെ കളയല്ലേ! Day $safeDay കംപ്ലീറ്റ് ചെയ്താൽ നാളെ Day ${safeDay + 1} തുറക്കും. 21 ദിവസം കൊണ്ട് നിങ്ങൾ മാറും! 🔥',
          ta: 'இன்றைய நாளை வீணாக்காதீர்கள்! Day $safeDay முடித்தால் நாளை Day ${safeDay + 1} திறக்கும் 🔥',
          kn: 'ಇಂದಿನ ದಿನವನ್ನು ವ್ಯರ್ಥ ಮಾಡಬೇಡಿ! Day $safeDay ಮುಗಿಸಿದರೆ ನಾಳೆ Day ${safeDay + 1} ತೆರೆಯುತ್ತದೆ 🔥',
          te: 'ఈరోజును వృథా చేయకండి! Day $safeDay పూర్తి చేస్తే రేపు Day ${safeDay + 1} అన్‌లాక్ అవుతుంది 🔥',
          en: 'Don\'t end today with regret! Finish Day $safeDay in 5 mins to unlock Day ${safeDay + 1} tomorrow 🔥',
        ),
        isAlarm: false,
      ),
    ];
    }

    for (final s in slots) {
      await scheduleDailyNotification(
        id: s.id,
        title: s.title,
        body: s.body,
        hour: s.hour,
        minute: s.minute,
        payload: 'mission_$safeDay',
        isAlarm: s.isAlarm,
      );
    }

    debugPrint(
        'PushNotificationService: Scheduled 5 native ($lang) pain-point reminders for Day $safeDay ($daysLeft days left in 21-day plan).');

    await scheduleTeachingNotifications(day: safeDay);
    await scheduleWeeklyAppUpdateNotifications();
  }

  /// 📅 Computes the next occurrence of [weekday] (DateTime.monday..sunday) at [hour]:[minute].
  static tz.TZDateTime _nextInstanceOfWeekdayTime(
      int weekday, int hour, int minute) {
    final tz.TZDateTime now = tz.TZDateTime.now(tz.local);
    tz.TZDateTime scheduled =
        tz.TZDateTime(tz.local, now.year, now.month, now.day, hour, minute);
    while (scheduled.weekday != weekday || !scheduled.isAfter(now)) {
      scheduled = scheduled.add(const Duration(days: 1));
    }
    return scheduled;
  }

  /// 🚀 Schedules weekly marketable App-Update reminders (Android + iOS)
  /// every Monday at 9:00 AM (ID 9301) and Thursday at 8:30 PM (ID 9302),
  /// tailored to the user's highest-level track (EN / DE / AR / PSC) & native language.
  static Future<void> scheduleWeeklyAppUpdateNotifications() async {
    if (kIsWeb) return;
    if (!kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.windows ||
            defaultTargetPlatform == TargetPlatform.linux)) {
      return;
    }

    try {
      await initialize();
      await PocketLanguageService.init();
      await PocketLearningTrackService.init();

      final uid = SupaFlow.client.auth.currentUser?.id ?? '';
      final trackLevels = uid.isNotEmpty
          ? await PocketLearningTrackService.getLocalTrackLevels(uid)
          : <String, int>{};
      final highest = PocketLearningTrackService.getHighestTrackLevel(
        trackLevels,
        fallbackLevel: 1,
      );
      final String trackCode = highest.trackCode;
      final int lvl = highest.level;
      final String lang = PocketLanguageService.currentLanguage;

      String pick({
        required String ml,
        required String ta,
        required String kn,
        required String te,
        required String en,
      }) {
        switch (lang) {
          case 'ml':
            return ml;
          case 'ta':
            return ta;
          case 'kn':
            return kn;
          case 'te':
            return te;
          default:
            return en;
        }
      }

      late final String monTitle;
      late final String monBody;
      late final String thuTitle;
      late final String thuBody;

      if (trackCode == 'PSC') {
        monTitle = pick(
          ml: '🚀 പുതിയ PSC ചോദ്യങ്ങളും ഫീച്ചറുകളും! Please Update App',
          ta: '🚀 புதிய PSC கேள்விகள் & அம்சங்கள்! Please Update App',
          kn: '🚀 ಹೊಸ PSC ಪ್ರಶ್ನೆಗಳು & ಫೀಚರ್‌ಗಳು! Please Update App',
          te: '🚀 కొత్త PSC ప్రశ్నలు & ఫీచర్లు! Please Update App',
          en: '🚀 New PSC Questions & Features Added! Please Update App',
        );
        monBody = pick(
          ml: 'നിങ്ങൾ PSC Level $lvl-ൽ എത്തി! പുതിയ ചോദ്യങ്ങളും അപ്‌ഡേറ്റുകളും ചേർത്തിട്ടുണ്ട് — ഇപ്പോൾ തന്നെ ആപ്പ് അപ്‌ഡേറ്റ് ചെയ്ത് പഠിക്കൂ!',
          ta: 'நீங்கள் PSC Level $lvl-ல் உள்ளீர்கள்! புதிய கேள்விகள் சேர்க்கப்பட்டுள்ளன — இப்போதே செயலியை அப்டேட் செய்யுங்கள்!',
          kn: 'ನೀವು PSC Level $lvl ನಲ್ಲಿದ್ದೀರಿ! ಹೊಸ ಪ್ರಶ್ನೆಗಳನ್ನು ಸೇರಿಸಲಾಗಿದೆ — ಈಗಲೇ ಆ್ಯಪ್ ಅಪ್‌ಡೇಟ್ ಮಾಡಿ!',
          te: 'మీరు PSC Level $lvl లో ఉన్నారు! కొత్త ప్రశ్నలు చేర్చబడ్డాయి — ఇప్పుడే యాప్ అప్‌డేట్ చేయండి!',
          en: 'You are on PSC Level $lvl! Latest PYQs & new features are live — please update the app now!',
        );
        thuTitle = pick(
          ml: '📚 PSC New Questions Ready! പ്ലീസ് ആപ്പ് അപ്‌ഡേറ്റ് ചെയ്യൂ',
          ta: '📚 புதிய PSC கேள்விகள் தயார்! Please Update App',
          kn: '📚 ಹೊಸ PSC ಪ್ರಶ್ನೆಗಳು ಸಿದ್ಧ! Please Update App',
          te: '📚 కొత్త PSC ప్రశ్నలు సిద్ధం! Please Update App',
          en: '📚 Latest PSC Questions Ready! Please Update the App',
        );
        thuBody = pick(
          ml: 'റാങ്ക് ഉയർത്താൻ പുതിയ PSC ചോദ്യങ്ങളും മോക്ക് ടെസ്റ്റുകളും ആഡ് ചെയ്തിട്ടുണ്ട്. ഇപ്പോൾ തന്നെ ആപ്പ് അപ്‌ഡേറ്റ് ചെയ്യൂ!',
          ta: 'உங்கள் தரவரிசையை உயர்த்த புதிய PSC கேள்விகள் சேர்க்கப்பட்டுள்ளன. இப்போதே அப்டேட் செய்யுங்கள்!',
          kn: 'ನಿಮ್ಮ ರ್ಯಾಂಕ್ ಹೆಚ್ಚಿಸಲು ಹೊಸ PSC ಪ್ರಶ್ನೆಗಳನ್ನು ಸೇರಿಸಲಾಗಿದೆ. ಈಗಲೇ ಆ್ಯಪ್ ಅಪ್‌ಡೇಟ್ ಮಾಡಿ!',
          te: 'మీ ర్యాంక్ పెంచుకోవడానికి కొత్త PSC ప్రశ్నలు జోడించాము. ఇప్పుడే యాప్ అప్‌డేట్ చేయండి!',
          en: 'Added latest PSC questions & practice updates for Level $lvl. Please update the app today!',
        );
      } else if (trackCode == 'DE') {
        monTitle = pick(
          ml: '🇩🇪 പുതിയ German ഫീച്ചറുകൾ! Please Update App',
          ta: '🇩🇪 புதிய ஜெர்மன் அம்சங்கள்! Please Update App',
          kn: '🇩🇪 ಹೊಸ ಜರ್ಮನ್ ಫೀಚರ್‌ಗಳು! Please Update App',
          te: '🇩🇪 కొత్త జర్మన్ ఫీచర్లు! Please Update App',
          en: '🇩🇪 New German Features Added! Please Update App',
        );
        monBody = pick(
          ml: 'German Level $lvl — പുതിയ സ്പോക്കൺ പ്രാക്ടീസും ഫീച്ചറുകളും വന്നിട്ടുണ്ട്! ഇപ്പോൾ തന്നെ ആപ്പ് അപ്‌ഡേറ്റ് ചെയ്ത് ജർമൻ പഠിക്കൂ!',
          ta: 'German Level $lvl — புதிய ஜெர்மன் பாடங்கள் சேர்க்கப்பட்டுள்ளன! இப்போதே அப்டேட் செய்து கற்கத் தொடங்குங்கள்!',
          kn: 'German Level $lvl — ಹೊಸ ಜರ್ಮನ್ ಪಾಠಗಳನ್ನು ಸೇರಿಸಲಾಗಿದೆ! ಈಗಲೇ ಆ್ಯಪ್ ಅಪ್‌ಡೇಟ್ ಮಾಡಿ!',
          te: 'German Level $lvl — కొత్త జర్మన్ పాఠాలు చేర్చాము! ఇప్పుడే యాప్ అప్‌డేట్ చేసి నేర్చుకోండి!',
          en: 'German Level $lvl — new spoken lessons & features added! Please update the app and keep learning!',
        );
        thuTitle = pick(
          ml: '✨ German Update Ready! പ്ലീസ് ആപ്പ് അപ്‌ഡേറ്റ് ചെയ്യൂ',
          ta: '✨ ஜெர்மன் அப்டேட் தயார்! Please Update App',
          kn: '✨ ಜರ್ಮನ್ ಅಪ್‌ಡೇಟ್ ಸಿದ್ಧ! Please Update App',
          te: '✨ జర్మన్ అప్‌డేట్ సిద్ధం! Please Update App',
          en: '✨ New German Lessons & Updates! Please Update App',
        );
        thuBody = pick(
          ml: 'പുതിയ ജർമൻ സംഭാഷണങ്ങളും ഗെയിമുകളും ചേർത്തിട്ടുണ്ട്. മിസ്സാക്കാതെ ആപ്പ് അപ്‌ഡേറ്റ് ചെയ്യൂ!',
          ta: 'புதிய ஜெர்மன் உரையாடல்கள் சேர்க்கப்பட்டுள்ளன. இப்போதே செயலியை அப்டேட் செய்யுங்கள்!',
          kn: 'ಹೊಸ ಜರ್ಮನ್ ಸಂಭಾಷಣೆಗಳನ್ನು ಸೇರಿಸಲಾಗಿದೆ. ತಪ್ಪದೇ ಆ್ಯಪ್ ಅಪ್‌ಡೇಟ್ ಮಾಡಿ!',
          te: 'కొత్త జర్మన్ సంభాషణలు చేర్చబడ్డాయి. ఇప్పుడే యాప్ అప్‌డేట్ చేయండి!',
          en: 'Fresh German dialogues & interactive upgrades are waiting for you. Please update the app!',
        );
      } else if (trackCode == 'AR') {
        monTitle = pick(
          ml: '🇦🇪 പുതിയ Arabic ഫീച്ചറുകൾ! Please Update App',
          ta: '🇦🇪 புதிய அரபிக் அம்சங்கள்! Please Update App',
          kn: '🇦🇪 ಹೊಸ ಅರೇಬಿಕ್ ಫೀಚರ್‌ಗಳು! Please Update App',
          te: '🇦🇪 కొత్త అరబిక్ ఫీచర్లు! Please Update App',
          en: '🇦🇪 New Arabic Features Added! Please Update App',
        );
        monBody = pick(
          ml: 'Arabic Level $lvl — പുതിയ അറബിക് പാഠങ്ങളും വോയിസ് ഫീച്ചറുകളും വന്നിട്ടുണ്ട്! ഇപ്പോൾ തന്നെ ആപ്പ് അപ്‌ഡേറ്റ് ചെയ്ത് പഠിക്കൂ!',
          ta: 'Arabic Level $lvl — புதிய அரபிக் பாடங்கள் சேர்க்கப்பட்டுள்ளன! இப்போதே அப்டேட் செய்யுங்கள்!',
          kn: 'Arabic Level $lvl — ಹೊಸ ಅರೇಬಿಕ್ ಪಾಠಗಳನ್ನು ಸೇರಿಸಲಾಗಿದೆ! ಈಗಲೇ ಆ್ಯಪ್ ಅಪ್‌ಡೇಟ್ ಮಾಡಿ!',
          te: 'Arabic Level $lvl — కొత్త అరబిక్ పాఠాలు చేర్చాము! ఇప్పుడే యాప్ అప్‌డేట్ చేయండి!',
          en: 'Arabic Level $lvl — new Arabic lessons & voice features added! Please update the app now!',
        );
        thuTitle = pick(
          ml: '✨ Arabic Update Ready! പ്ലീസ് ആപ്പ് അപ്‌ഡേറ്റ് ചെയ്യൂ',
          ta: '✨ அரபிக் அப்டேட் தயார்! Please Update App',
          kn: '✨ ಅರೇಬಿಕ್ ಅಪ್‌ಡೇಟ್ ಸಿದ್ಧ! Please Update App',
          te: '✨ అరబిక్ అప్‌డేట్ సిద్ధం! Please Update App',
          en: '✨ New Arabic Lessons & Updates! Please Update App',
        );
        thuBody = pick(
          ml: 'പുതിയ അറബിക് സംസാരിക്കാനുള്ള പ്രാക്ടീസും അപ്‌ഡേറ്റുകളും ആഡ് ചെയ്തിട്ടുണ്ട്. ഇപ്പോൾ തന്നെ ആപ്പ് അപ്‌ഡേറ്റ് ചെയ്യൂ!',
          ta: 'புதிய அரபிக் பேச்சுப் பயிற்சிகள் சேர்க்கப்பட்டுள்ளன. இப்போதே செயலியை அப்டேட் செய்யுங்கள்!',
          kn: 'ಹೊಸ ಅರೇಬಿಕ್ ಅಭ್ಯಾಸಗಳನ್ನು ಸೇರಿಸಲಾಗಿದೆ. ಈಗಲೇ ಆ್ಯಪ್ ಅಪ್‌ಡೇಟ್ ಮಾಡಿ!',
          te: 'కొత్త అరబిక్ ప్రాక్టీస్ అప్‌డేట్లు జోడించాము. ఇప్పుడే యాప్ అప్‌డేట్ చేయండి!',
          en: 'New Arabic speaking practice & features are live. Please update the app today!',
        );
      } else {
        monTitle = pick(
          ml: '✨ പുതിയ English ഫീച്ചറുകൾ! Please Update App',
          ta: '✨ புதிய ஆங்கில அம்சங்கள்! Please Update App',
          kn: '✨ ಹೊಸ ಇಂಗ್ಲಿಷ್ ಫೀಚರ್‌ಗಳು! Please Update App',
          te: '✨ కొత్త ఇంగ్లీష్ ఫీచర్లు! Please Update App',
          en: '✨ New Features Added! Please Update App & Learn English',
        );
        monBody = pick(
          ml: 'English Level $lvl — പുതിയ സ്പോക്കൺ ഇംഗ്ലീഷ് ഫീച്ചറുകളും അപ്‌ഡേറ്റുകളും വന്നിട്ടുണ്ട്! ഇപ്പോൾ തന്നെ ആപ്പ് അപ്‌ഡേറ്റ് ചെയ്ത് ഇംഗ്ലീഷ് പഠിക്കൂ!',
          ta: 'English Level $lvl — புதிய ஆங்கிலப் பயிற்சிகள் சேர்க்கப்பட்டுள்ளன! இப்போதே அப்டேட் செய்து ஆங்கிலம் கற்றுக்கொள்ளுங்கள்!',
          kn: 'English Level $lvl — ಹೊಸ ಇಂಗ್ಲಿಷ್ ಫೀಚರ್‌ಗಳನ್ನು ಸೇರಿಸಲಾಗಿದೆ! ಈಗಲೇ ಆ್ಯಪ್ ಅಪ್‌ಡೇಟ್ ಮಾಡಿ!',
          te: 'English Level $lvl — కొత్త ఇంగ్లీష్ ఫీచర్లు చేర్చాము! ఇప్పుడే యాప్ అప్‌డేట్ చేసి నేర్చుకోండి!',
          en: 'English Level $lvl — new spoken features & upgrades added! Please update the app and boost your English!',
        );
        thuTitle = pick(
          ml: '🚀 New English Update Ready! പ്ലീസ് ആപ്പ് അപ്‌ഡേറ്റ് ചെയ്യൂ',
          ta: '🚀 புதிய ஆங்கில அப்டேட் தயார்! Please Update App',
          kn: '🚀 ಹೊಸ ಇಂಗ್ಲಿಷ್ ಅಪ್‌ಡೇಟ್ ಸಿದ್ಧ! Please Update App',
          te: '🚀 కొత్త ఇంగ్లీష్ అప్‌డేట్ సిద్ధం! Please Update App',
          en: '🚀 New English Updates & Features! Please Update App',
        );
        thuBody = pick(
          ml: 'പുതിയ ഫീച്ചറുകളും ചലഞ്ചുകളും ആപ്പിൽ വന്നിട്ടുണ്ട്. ഇപ്പോൾ തന്നെ ആപ്പ് അപ്‌ഡേറ്റ് ചെയ്ത് മുന്നേറൂ!',
          ta: 'புதிய அம்சங்களும் சவால்களும் சேர்க்கப்பட்டுள்ளன. இப்போதே செயலியை அப்டேட் செய்யுங்கள்!',
          kn: 'ಹೊಸ ಫೀಚರ್‌ಗಳು ಮತ್ತು ಸವಾಲುಗಳನ್ನು ಸೇರಿಸಲಾಗಿದೆ. ಈಗಲೇ ಆ್ಯಪ್ ಅಪ್‌ಡೇಟ್ ಮಾಡಿ!',
          te: 'కొత్త ఫీచర్లు మరియు ఛాలెంజ్‌లు చేర్చాము. ఇప్పుడే యాప్ అప్‌డేట్ చేయండి!',
          en: 'Fresh English challenges & improvements are ready for you. Please update the app now!',
        );
      }

      final monDate = _nextInstanceOfWeekdayTime(DateTime.monday, 9, 0);
      final thuDate = _nextInstanceOfWeekdayTime(DateTime.thursday, 20, 30);

      for (final entry in [
        (id: 9301, date: monDate, title: monTitle, body: monBody),
        (id: 9302, date: thuDate, title: thuTitle, body: thuBody),
      ]) {
        await _localNotificationsPlugin.zonedSchedule(
          id: entry.id,
          title: entry.title,
          body: entry.body,
          scheduledDate: entry.date,
          notificationDetails: NotificationDetails(
            android: AndroidNotificationDetails(
              channelId,
              channelName,
              channelDescription: channelDescription,
              importance: Importance.max,
              priority: Priority.high,
              styleInformation: BigTextStyleInformation(
                entry.body,
                contentTitle: entry.title,
              ),
            ),
            iOS: const DarwinNotificationDetails(
              presentAlert: true,
              presentBadge: true,
              presentSound: true,
              interruptionLevel: InterruptionLevel.timeSensitive,
            ),
          ),
          androidScheduleMode: AndroidScheduleMode.inexactAllowWhileIdle,
          matchDateTimeComponents: DateTimeComponents.dayOfWeekAndTime,
          payload: 'app_update_weekly',
        );
      }
      debugPrint(
          'PushNotificationService: Scheduled weekly app-update notifications (Mon 9:00 AM & Thu 8:30 PM) for $trackCode Lvl $lvl ($lang).');
    } catch (e) {
      debugPrint(
          'PushNotificationService: Error scheduling weekly app-update notifications: $e');
    }
  }

  /// 🎓 Schedule 14 daily track-aware & native-language-aware Teaching Notifications
  /// (IDs 9200..9213, Android BigTextStyle + iOS compatible).
  static Future<void> scheduleTeachingNotifications({required int day}) async {
    if (kIsWeb) return;
    final safeDay = day.clamp(1, 90);
    for (int i = 0; i < 20; i++) {
      await cancelNotification(9200 + i);
    }
    const slots = PocketTeachingNotificationData.dailyTeachingSlots;
    for (int i = 0; i < slots.length; i++) {
      final slot = slots[i];
      final card = PocketTeachingNotificationData.getCardForSlot(
        day: safeDay,
        slotIndex: i,
      );
      await scheduleDailyNotification(
        id: 9200 + i,
        title: card.title,
        body: card.body,
        hour: slot.hour,
        minute: slot.minute,
        payload: 'teach_${PocketLearningTrackService.currentTrack}_$safeDay',
        isAlarm: false,
        useBigText: true,
      );
    }
    debugPrint(
        'PushNotificationService: Scheduled ${slots.length} teaching notifications for track=${PocketLearningTrackService.currentTrack} Day $safeDay.');
  }

  /// Cancel a specific notification
  static Future<void> cancelNotification(int id) async {
    try {
      await _localNotificationsPlugin.cancel(id: id);
    } catch (e) {
      debugPrint(
          'PushNotificationService: Error canceling notification $id: $e');
    }
  }

  /// Cancel all scheduled notifications
  static Future<void> cancelAllNotifications() async {
    try {
      await _localNotificationsPlugin.cancelAll();
    } catch (e) {
      debugPrint(
          'PushNotificationService: Error canceling all notifications: $e');
    }
  }
}

/// Top-level background message handler for FCM
@pragma('vm:entry-point')
Future<void> _firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp();
    }
  } catch (_) {}
  debugPrint("Handling a background message: ${message.messageId}");
}
