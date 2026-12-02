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
import 'package:pocket_mates_app/custom_code/widgets/tools_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/english_tasks_master_hub.dart';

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

        if (body.isNotEmpty) {
          InAppNotificationService.show(
            title: title,
            message: body,
            avatarUrl: message.data['avatar_url']?.toString(),
            isRobot: message.data['is_robot'] == 'true' ||
                message.data['is_robot'] == true,
            onTap: () {
              _handleNotificationPayload(
                  message.data['type']?.toString() ?? 'chat');
            },
          );
        }

        if (notification != null && !kIsWeb) {
          _localNotificationsPlugin.show(
            id: notification.hashCode,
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
            payload: message.data['type']?.toString() ?? 'chat',
          );
        }
      });

      // 10. Background tap listener (when app is in background and user clicks notification)
      FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
        debugPrint(
            'PushNotificationService: App opened from notification: ${message.data}');
        _handleNotificationPayload(message.data['type']?.toString());
      });

      // 11. Terminated tap listener (when app was closed and launched via notification tap)
      fcm.getInitialMessage().then((RemoteMessage? message) {
        if (message != null) {
          debugPrint(
              'PushNotificationService: App opened from terminated via notification: ${message.data}');
          _handleNotificationPayload(message.data['type']?.toString());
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
  static void _handleNotificationPayload(String? payload) {
    if (payload == null || payload.isEmpty) return;
    try {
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

  /// Save FCM token to user profile in Supabase
  static Future<void> _saveTokenToSupabase(String token) async {
    try {
      final user = SupaFlow.client.auth.currentUser;
      if (user != null) {
        await SupaFlow.client
            .from('profile')
            .update({'fcm_token': token}).eq('user_id', user.id);
        debugPrint('PushNotificationService: FCM Token synced with Supabase.');
      }
    } catch (e) {
      debugPrint(
          'PushNotificationService: Failed to sync token with Supabase: $e');
    }
  }

  /// Public method to sync token whenever user logs in
  static Future<void> syncCurrentUserToken() async {
    if (kIsWeb) return;
    try {
      final token = await FirebaseMessaging.instance.getToken();
      if (token != null) {
        await _saveTokenToSupabase(token);
      }
      await FirebaseMessaging.instance.subscribeToTopic('all_users');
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
  }) {
    if (kIsWeb) return;

    // Do not dispatch push notifications for robots or system IDs
    if (receiverId != null &&
        (receiverId.startsWith('robot_') || receiverId == 'the_president_ai')) {
      return;
    }

    Future.microtask(() async {
      try {
        final Map<String, dynamic> payload = {};

        if (receiverId != null && receiverId.isNotEmpty) {
          // 1-on-1 direct message
          payload['table'] = 'messages';
          payload['record'] = {
            'sender_id': senderId,
            'receiver_id': receiverId,
            'message_text': messageText,
          };
        } else if (groupId != null && groupId.isNotEmpty) {
          // Group message
          payload['table'] = 'group_messages';
          payload['record'] = {
            'sender_id': senderId,
            'group_id': groupId,
            'message_text': messageText,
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

      // If today's target time has already passed, schedule for tomorrow
      if (scheduledDate.isBefore(now)) {
        scheduledDate = scheduledDate.add(const Duration(days: 1));
      }

      // AndroidScheduleMode.inexactAllowWhileIdle guarantees NO crash on Android 12/14+
      await _localNotificationsPlugin.zonedSchedule(
        id: id,
        title: title,
        body: body,
        scheduledDate: scheduledDate,
        notificationDetails: NotificationDetails(
          android: isAlarm
              ? _androidAlarmNotificationDetails
              : _androidNotificationDetails,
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
    int targetHour = 8,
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
    await scheduleDailyNotification(
      id: 9000,
      title: '🌅 Day $day Mission Ready!',
      body:
          "Good morning! Day $day English challenge is unlocked. Complete it to build fluency and protect your streak!",
      hour: targetHour,
      minute: targetMinute,
      payload: 'mission_$day',
    );
  }

  /// 🚀 Schedules 21-Day English Challenge local marketing reminders every 3-4 hours
  /// (10:00 AM, 2:00 PM, 6:00 PM, 9:30 PM) on both Android & iOS.
  static Future<void> schedule21DayMarketingLoop() async {
    if (kIsWeb) return;
    final slots = <({int id, int hour, int minute, String title, String body})>[
      (
        id: 9101,
        hour: 10,
        minute: 0,
        title: '🚀 21 ദിവസം കൊണ്ട് ഇംഗ്ലീഷ് സംസാരിക്കാം!',
        body:
            '21-Day Challenge: ഇന്നത്തെ 10 മിനിറ്റ് പ്രാക്ടീസും Secret Code-ഉം മിസ്സ് ആക്കരുത്!',
      ),
      (
        id: 9102,
        hour: 14,
        minute: 0,
        title: '🔐 ഇന്നത്തെ Secret Code Box തുറന്നോ?',
        body:
            'Unlock today\'s English Secret Key! 21 ദിവസം കൊണ്ട് പ്രോ ആകാൻ ഇപ്പോൾ തന്നെ കളിക്കൂ.',
      ),
      (
        id: 9103,
        hour: 18,
        minute: 0,
        title: '⚡ Evening English Boost (21-Day Pack)',
        body:
            'വേഗത്തിൽ ഇംഗ്ലീഷ് പഠിക്കാൻ 15 മിനിറ്റ് മാറ്റി വെക്കൂ — നിങ്ങളുടെ സ്കോർ ഉയർത്തൂ!',
      ),
      (
        id: 9104,
        hour: 21,
        minute: 30,
        title: '🏁 Day 21 Finish Line കാത്തിരിക്കുന്നു!',
        body:
            'ഉറങ്ങുന്നതിന് മുമ്പ് ഇന്നത്തെ ടാസ്ക് പൂർത്തിയാക്കി നിങ്ങളുടെ സ്ട്രീക്ക് സേഫ് ആക്കൂ! 🔥',
      ),
    ];

    for (final s in slots) {
      await scheduleDailyNotification(
        id: s.id,
        title: s.title,
        body: s.body,
        hour: s.hour,
        minute: s.minute,
        payload: 'marketing_21day_${s.id}',
        isAlarm: false,
      );
    }
  }

  /// ⏰ Multi-Slot Dynamic Daily Reminders across 24 hours (every ~3.5-4h)
  /// Adapts to the user's real [currentDay] & stage:
  /// 1-21: 21-Day Challenge | 22-30: 30-Day Expert | 31-60: 60-Day Pro | 61-75: 75-Day High Expert | 76-90: 90-Day Master
  static Future<void> scheduleMultiSlotDailyReminders({
    required int currentDay,
  }) async {
    if (kIsWeb) return;

    final String phaseTag;
    final String phaseGoalMl;
    if (currentDay <= 21) {
      phaseTag = '21-Day English Challenge';
      phaseGoalMl = '21 ദിവസം കൊണ്ട് ഇംഗ്ലീഷ് സംസാരിക്കാം!';
    } else if (currentDay <= 30) {
      phaseTag = '30-Day Expert Level';
      phaseGoalMl = '30 ദിവസത്തിൽ ഇംഗ്ലീഷ് Expert ആകൂ!';
    } else if (currentDay <= 60) {
      phaseTag = '60-Day Pro Fluency';
      phaseGoalMl = '60 ദിവസത്തിൽ Career & Pro Fluency നേടൂ!';
    } else if (currentDay <= 75) {
      phaseTag = '75-Day High Expert';
      phaseGoalMl = '75-Day High Expert ലെവലിലേക്ക് മുന്നേറൂ!';
    } else {
      phaseTag = '90-Day Master & Certificate';
      phaseGoalMl = '90-Day Peak Master സർട്ടിഫിക്കറ്റ് സ്വന്തമാക്കൂ!';
    }

    final slots = <({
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
        title: '🌅 Day $currentDay Ready • $phaseTag',
        body: 'Good morning! $phaseGoalMl Day $currentDay ഇപ്പോൾ തുടങ്ങൂ 🔥',
        isAlarm: true,
      ),
      (
        id: 9102,
        hour: 11,
        minute: 30,
        title: '⚡ Day $currentDay • $phaseTag',
        body:
            '$phaseGoalMl ഇന്നത്തെ 5 മിനിറ്റ് പ്രാക്ടീസ് മിസ്സ് ആക്കരുത്!',
        isAlarm: false,
      ),
      (
        id: 9103,
        hour: 15,
        minute: 30,
        title: '☕ Day $currentDay • Afternoon Spoken Boost',
        body:
            'വെറും 10 മിനിറ്റ് കൊണ്ട് Day $currentDay പൂർത്തിയാക്കി Day ${currentDay + 1}-ലേക്ക് അടുക്കൂ! 🎙️',
        isAlarm: false,
      ),
      (
        id: 9104,
        hour: 19,
        minute: 30,
        title: '🚀 $phaseTag (Day $currentDay)',
        body:
            'നിങ്ങളുടെ ഇന്നത്തെ ലെവൽ (Day $currentDay) പൂർത്തിയാക്കി സ്ട്രീക്ക് നിലനിർത്തൂ!',
        isAlarm: false,
      ),
      (
        id: 9105,
        hour: 22,
        minute: 0,
        title: '🏁 Day $currentDay Night Check-In!',
        body:
            'ഉറങ്ങുന്നതിന് മുമ്പ് Day $currentDay കംപ്ലീറ്റ് ചെയ്ത് നാളെ Day ${currentDay + 1} അൺലോക്ക് ആക്കൂ! 🔥',
        isAlarm: false,
      ),
    ];

    for (final s in slots) {
      await scheduleDailyNotification(
        id: s.id,
        title: s.title,
        body: s.body,
        hour: s.hour,
        minute: s.minute,
        payload: 'mission_$currentDay',
        isAlarm: s.isAlarm,
      );
    }

    debugPrint(
        'PushNotificationService: Scheduled 5 multi-slot study reminders for Day $currentDay across 24h.');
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
