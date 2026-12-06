import 'dart:async';
import 'package:flutter/gestures.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_web_plugins/url_strategy.dart';

import 'auth/supabase_auth/supabase_user_provider.dart';
import 'auth/supabase_auth/auth_util.dart';

import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'custom_code/services/local_sync_server.dart';
import 'package:firebase_core/firebase_core.dart';
import 'services/push_notification_service.dart';
import 'custom_code/services/pocket_robot_service.dart';
import 'custom_code/services/in_app_notification_service.dart';
import 'custom_code/services/pocket_kids_service.dart';
import 'custom_code/services/pocket_language_service.dart';
import 'custom_code/services/pocket_learning_track_service.dart';
import 'custom_code/services/app_store_review_service.dart';
import 'services/iap_service.dart';
import 'custom_code/services/pocket_admob_service.dart';
import 'custom_code/services/pocket_mate_service.dart';
import 'custom_code/services/contacts_name_service.dart';
import 'custom_code/services/pocket_saved_account_service.dart';
import 'custom_code/services/pocket_personal_chat_language_service.dart';
import 'custom_code/services/poket_cosmos_allocation_service.dart';

void main() {
  runZonedGuarded(() async {
    WidgetsFlutterBinding.ensureInitialized();

    // Lock mobile app strictly to portrait mode
    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);

    // Catch synchronous framework-level errors
    FlutterError.onError = (FlutterErrorDetails details) {
      final exceptionStr = details.exceptionAsString();
      // Suppress known benign framework debug assertion on desktop mouse pointer tracking
      if (exceptionStr.contains('mouse_tracker.dart') &&
          exceptionStr.contains('_debugDuringDeviceUpdate')) {
        return;
      }
      // Suppress known transient framework layout hit-test assertion during scaffold/FAB route transitions
      if (exceptionStr.contains(
              'Cannot hit test a render box that has never been laid out') ||
          (exceptionStr.contains('hitTest()') &&
              exceptionStr.contains('floatingActionButton'))) {
        debugPrint(
            'Main: Handled transient FAB hit test transition assertion: $exceptionStr');
        return;
      }
      FlutterError.presentError(details);
      debugPrint('Main: FlutterError caught: $exceptionStr');
    };

    // Catch asynchronous uncaught errors and prevent process termination
    PlatformDispatcher.instance.onError = (error, stack) {
      debugPrint(
          'Main: PlatformDispatcher caught uncaught error: $error\n$stack');
      return true; // Mark as handled to prevent native app crash dialog
    };

    if (kIsWeb) {
      usePathUrlStrategy();
    }

    // Initialize critical core services required for immediate UI mount
    try {
      debugPrint('Main: Starting ultra-fast core service initialization...');
      // 1. SupaFlow MUST be initialized first before anything accesses Supabase
      await SupaFlow.initialize()
          .then((_) => debugPrint('Main: SupaFlow initialized.'));

      // 2. Initialize Theme
      await FlutterFlowTheme.initialize()
          .then((_) => debugPrint('Main: FlutterFlowTheme initialized.'));

      // 3. Initialize Pocket Native Language & Learning Track services
      try {
        await PocketLanguageService.init();
        await PocketLearningTrackService.init();
      } catch (e) {
        debugPrint('Main: PocketLanguageService initialization error: $e');
      }

      debugPrint(
          'Main: Critical initialization complete. Mounting UI immediately.');
    } catch (e) {
      debugPrint('Core service initialization error: $e');
    }

    // 🚀 Non-blocking Background Service Initialization
    // Prevents iOS Launch Screen freeze / white-screen hang caused by synchronous StoreKit, AdMob & network calls
    unawaited(() async {
      try {
        // 4. Initialize LocalSyncServer & Notifications
        await LocalSyncServer().initialize();
        InAppNotificationService.startListening();
      } catch (e) {
        debugPrint('Main: LocalSyncServer initialization error: $e');
      }

      try {
        // 5. Initialize IAPService (In-App Purchases for Google Play & Apple StoreKit)
        await IAPService().initialize();
      } catch (e) {
        debugPrint('Main: IAPService initialization error: $e');
      }

      try {
        // 6. Initialize Google Mobile Ads (AdMob 100% exclusive priority)
        await PocketAdMobService.instance.initialize();
        PocketAdMobService.instance.preloadAppOpenAds();
      } catch (e) {
        debugPrint('Main: Ads service initialization error: $e');
      }

      try {
        // 7. Initialize Pocket Robot, Kids Mode & App Store Review Guard
        await PocketRobotService.getGlobalElapsedDays();
        await PocketKidsService.initialize();
        await AppStoreReviewService.initialize();
      } catch (e) {
        debugPrint('Main: Robot/Kids initialization error: $e');
      }

      try {
        // 8. Initialize Background Language Check Worker & Cosmos Allocation
        PocketPersonalChatLanguageService.instance.startBackgroundWorker();
        PoketCosmosAllocationService.instance.ensureUserHasAllocatedPlot();
        PoketCosmosAllocationService.instance.loadAllRegisteredProfiles();
      } catch (e) {
        debugPrint('Main: Cosmos/Chat service error: $e');
      }
    }());

    // Initialize Firebase in the background safely without blocking the UI
    final isFirebaseSupported = !kIsWeb &&
        (defaultTargetPlatform == TargetPlatform.android ||
            defaultTargetPlatform == TargetPlatform.iOS ||
            defaultTargetPlatform == TargetPlatform.macOS);

    if (isFirebaseSupported) {
      unawaited(() async {
        try {
          if (Firebase.apps.isEmpty) {
            await Firebase.initializeApp();
            debugPrint('Main: Firebase core initialized.');
          }
          await PushNotificationService.initialize();
        } catch (e) {
          debugPrint(
              'Main: Firebase/Notification core initialization error: $e');
        }
      }());
    } else {
      debugPrint(
          'Firebase is not supported on this platform ($defaultTargetPlatform). Skipping initialization.');
    }

    runApp(const MyApp());
  }, (error, stackTrace) {
    debugPrint(
        'Main: Global runZonedGuarded caught unhandled error: $error\n$stackTrace');
  });
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  State<MyApp> createState() => MyAppState();

  static MyAppState of(BuildContext context) =>
      context.findAncestorStateOfType<MyAppState>()!;
}

class MyAppScrollBehavior extends ScrollBehavior {
  @override
  Set<PointerDeviceKind> get dragDevices => {
        PointerDeviceKind.touch,
        PointerDeviceKind.mouse,
      };
}

class MyAppState extends State<MyApp> with WidgetsBindingObserver {
  ThemeMode _themeMode = ThemeMode.dark;
  Key _key = UniqueKey();
  bool _hasTriggeredColdLaunchAppOpen = false;

  void restartApp() {
    safeSetState(() {
      _key = UniqueKey();
    });
  }

  late AppStateNotifier _appStateNotifier;
  late GoRouter _router;
  String getRoute([RouteMatchBase? routeMatch]) {
    final RouteMatchBase lastMatch =
        routeMatch ?? _router.routerDelegate.currentConfiguration.last;
    final RouteMatchList matchList = lastMatch is ImperativeRouteMatch
        ? lastMatch.matches
        : _router.routerDelegate.currentConfiguration;
    return matchList.uri.toString();
  }

  List<String> getRouteStack() =>
      _router.routerDelegate.currentConfiguration.matches
          .map((e) => getRoute(e))
          .toList();
  late Stream<BaseAuthUser> userStream;
  bool _wasPausedInBackground = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    _appStateNotifier = AppStateNotifier.instance;
    _router = createRouter(_appStateNotifier);
    final splashStartTime = DateTime.now();

    void dismissSplashSmoothly() {
      final elapsed = DateTime.now().difference(splashStartTime).inMilliseconds;
      final remaining = 900 - elapsed;
      if (remaining > 0) {
        Future.delayed(Duration(milliseconds: remaining), () {
          if (_appStateNotifier.showSplashImage) {
            _appStateNotifier.stopShowingSplashImage();
          }
        });
      } else {
        _appStateNotifier.stopShowingSplashImage();
      }
    }

    // Safety fallback: Ensure splash is dismissed smoothly without prolonged delay
    Future.delayed(const Duration(milliseconds: 2500), () {
      if (_appStateNotifier.showSplashImage) {
        debugPrint(
            'Main: Forcing splash dismissal after 2.5s fallback timeout.');
        _appStateNotifier.stopShowingSplashImage();
      }
    });

    userStream = pocketMatesAppSupabaseUserStream()
      ..listen((user) {
        debugPrint('Main: Auth state update. Logged in: ${user.loggedIn}');
        _appStateNotifier.update(user);

        if (user.loggedIn) {
          debugPrint('Main: User is logged in. Dismissing splash smoothly.');
          dismissSplashSmoothly();
          InAppNotificationService.startListening();
          // 🚀 Fast ad warmup: Preload AdMob ads right away so ads are ready upon login
          PocketAdMobService.instance.preloadAds();
          try {
            PushNotificationService.initialize();
            PushNotificationService.syncCurrentUserToken();
            // 📱 Initialize Contacts Name Sync & Discover Registered Contacts
            ContactsNameService().initialize();
            // 👤 Automatically cache & save current account to Saved Login Info
            PocketSavedAccountService.saveCurrentLoggedInUser();
            // ⏰ Setup / Refresh multi-slot daily study reminders for active user's current day & native language
            final uid = user.uid;
            if (uid != null && uid.isNotEmpty) {
              unawaited(PocketMateService.ensureAdminMateAndWelcome(uid));
              unawaited(() async {
                try {
                  await PocketLanguageService.init(force: true, userId: uid);
                  final prefs = await SharedPreferences.getInstance();
                  final completedDay =
                      prefs.getInt('learning_last_completed_day_$uid') ?? 0;
                  final currentDay = prefs.getInt('learning_day_$uid') ??
                      prefs.getInt('pocket_learning_user_stage_$uid') ??
                      (completedDay > 0 ? (completedDay + 1).clamp(1, 90) : 1);
                  await PushNotificationService.scheduleMultiSlotDailyReminders(
                      currentDay: currentDay);
                  if (!_hasTriggeredColdLaunchAppOpen) {
                    _hasTriggeredColdLaunchAppOpen = true;
                    final eulaOk =
                        prefs.getBool('eula_accepted_$uid') ?? false;
                    if (eulaOk) {
                      Future.delayed(const Duration(milliseconds: 1800), () {
                        if (mounted && _appStateNotifier.loggedIn) {
                          PocketAdMobService.instance.showAppOpenAd(
                            placement: PocketAdPlacement.appOpenLaunch,
                          );
                        }
                      });
                    }
                  }
                } catch (_) {}
              }());
            }
          } catch (e) {
            debugPrint('Main: PushNotificationService error on login: $e');
          }
        } else {
          InAppNotificationService.stopListening();
          Future.delayed(const Duration(milliseconds: 500), () {
            if (!_appStateNotifier.loggedIn &&
                _appStateNotifier.showSplashImage) {
              debugPrint(
                  'Main: User is confirmed logged out. Dismissing splash smoothly.');
              dismissSplashSmoothly();
            }
          });
        }
      }, onError: (e) {
        debugPrint('Main: User stream error: $e');
        _appStateNotifier.stopShowingSplashImage();
      });
    jwtTokenStream.listen((_) {});

    // Listen for global language changes from Settings, Dialogs, etc.
    PocketLanguageService.activeLanguageNotifier
        .addListener(_onLanguageChanged);
  }

  void _onLanguageChanged() {
    debugPrint(
        'Main: Active language changed globally to: ${PocketLanguageService.currentLanguage}. Rebuilding UI tree.');
    unawaited(() async {
      try {
        final uid = SupaFlow.client.auth.currentUser?.id;
        int currentDay = 1;
        if (uid != null && uid.isNotEmpty) {
          final prefs = await SharedPreferences.getInstance();
          final completedDay =
              prefs.getInt('learning_last_completed_day_$uid') ?? 0;
          currentDay = prefs.getInt('learning_day_$uid') ??
              prefs.getInt('pocket_learning_user_stage_$uid') ??
              (completedDay > 0 ? (completedDay + 1).clamp(1, 90) : 1);
        }
        await PushNotificationService.scheduleMultiSlotDailyReminders(
            currentDay: currentDay);
      } catch (_) {}
    }());
    if (mounted) {
      safeSetState(() {
        _key = UniqueKey();
      });
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      _wasPausedInBackground = true;
    } else if (state == AppLifecycleState.resumed) {
      if (_appStateNotifier.loggedIn) {
        PushNotificationService.syncCurrentUserToken();
      }
      if (_wasPausedInBackground) {
        _wasPausedInBackground = false;
        PocketAdMobService.instance.showAppOpenAd(
          placement: PocketAdPlacement.appOpenLaunch,
        );
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    PocketLanguageService.activeLanguageNotifier
        .removeListener(_onLanguageChanged);
    super.dispose();
  }

  void setThemeMode(ThemeMode mode) => safeSetState(() {
        _themeMode = ThemeMode.dark;
        FlutterFlowTheme.saveThemeMode(ThemeMode.dark);
      });

  @override
  Widget build(BuildContext context) {
    return KeyedSubtree(
      key: _key,
      child: ProviderScope(
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          title: 'PoketMates',
          scrollBehavior: MyAppScrollBehavior(),
          localizationsDelegates: const [
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en', '')],
          theme: ThemeData(
            brightness: Brightness.dark,
            primarySwatch: Colors.blue,
            scaffoldBackgroundColor: Colors.black,
            snackBarTheme: const SnackBarThemeData(
              backgroundColor: Color(0xFF0F172A),
              contentTextStyle: TextStyle(
                color: Colors.white,
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
              ),
              actionTextColor: Color(0xFFFFD700),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
            ),
          ),
          darkTheme: ThemeData(
            brightness: Brightness.dark,
            primarySwatch: Colors.blue,
            scaffoldBackgroundColor: Colors.black,
            snackBarTheme: const SnackBarThemeData(
              backgroundColor: Color(0xFF0F172A),
              contentTextStyle: TextStyle(
                color: Colors.white,
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
              ),
              actionTextColor: Color(0xFFFFD700),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.all(Radius.circular(12)),
              ),
            ),
          ),
          themeMode: _themeMode,
          routerConfig: _router,
          builder: (context, child) {
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.noScaling,
              ),
              child: child ?? const SizedBox.shrink(),
            );
          },
        ),
      ),
    );
  }
}
