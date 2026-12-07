import 'dart:convert';
import 'package:image_picker/image_picker.dart';
import 'package:pocket_mates_app/custom_code/services/contacts_name_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/whatsapp_group_chat.dart';
import 'package:pocket_mates_app/custom_code/widgets/native_webrtc_call_screen.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/voice_player.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/english_hub_level_group_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/curriculum_data/pocket_day_curriculum_service.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_robot_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_mate_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/verified_switch_page.dart';
import 'dart:math' as math;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/custom_code/services/monetization_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_audio_service.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/learning_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_fortress_defense_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_president_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_president_poster_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_kids_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/kids/pocket_kids_robots_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/admin/admin_sentence_marketing_studio.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_ranking_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/admin_games_hub_widget.dart';
import 'package:pocket_mates_app/custom_code/widgets/admin_psc_bank_tab.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:pocket_mates_app/custom_code/services/app_store_review_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_release_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_app_update_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_21day_secret_keys_vault.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_21day_memory_codes.dart';
import 'package:pocket_mates_app/custom_code/widgets/german_90day/curriculum_data/german_90day_secret_codes.dart';
import 'package:pocket_mates_app/custom_code/widgets/arabic_90day/curriculum_data/arabic_90day_secret_codes.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_tutorial_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/tutorial_chat_page.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_feedback_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/day90_master_certificate_dialog.dart';
import 'package:pocket_mates_app/custom_code/widgets/admin_ads_management_tab.dart';
import 'package:pocket_mates_app/custom_code/widgets/poket_cosmos/poket_cosmos_navigator_page.dart';
import 'package:pocket_mates_app/custom_code/services/poket_cosmos_allocation_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_language_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/admin_design_posters_tab.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_citadel_attack_page.dart';

class AdminDashboardPage extends StatefulWidget {
  const AdminDashboardPage({super.key});

  @override
  State<AdminDashboardPage> createState() => _AdminDashboardPageState();
}

class _AdminDashboardPageState extends State<AdminDashboardPage>
    with SingleTickerProviderStateMixin {
  final supabase = SupaFlow.client;
  late TabController _tabController;
  final String adminPin = '944797';
  bool isAuthenticated = false;

  // Stats
  int totalUsers = 0;
  int verifiedUsers = 0;
  int pendingCourseAccess = 0;
  int totalReports = 0;
  int pendingDefenseReports = 0;
  int _selectedReportsSubTab = 0; // 0: Standard, 1: 🏛️ Presidential Court
  List<DefenseQuestionReport> _defenseReportsList = [];
  bool _isLoadingDefenseReports = false;
  bool isLoadingStats = true;

  // Filter and Search
  String userSearchQuery = "";
  String _userLanguageFilter = "All";

  String _getLanguageRegionLabel(String lang) {
    switch (lang.toLowerCase()) {
      case 'malayalam':
        return '🌴 Malayalam (കേരളം)';
      case 'tamil':
        return '🦚 Tamil (தமிழ்நாடு)';
      case 'hindi':
        return '🪷 Hindi (North India)';
      case 'kannada':
        return '🌸 Kannada (Karnataka)';
      case 'telugu':
        return '🌺 Telugu (AP/Telangana)';
      case 'english':
        return '🌐 English (Global)';
      default:
        return '🗣️ $lang';
    }
  }
  String authSearchQuery = "";
  String _premiumSearchQuery = "";
  String _premiumFilter = "all";
  String _latestUsersSearchQuery = "";
  int _latestUsersCurrentPage = 0;
  static const int _latestUsersPerPage = 20;
  Map<String, dynamic>? _backendAdTelemetry;
  bool _isLoadingBackendTelemetry = false;
  List<Map<String, dynamic>> allProfiles = [];
  List<Map<String, dynamic>> pendingAccessList = [];
  bool isLoadingUsers = false;
  bool isLoadingAccess = false;
  bool isLoadingAuth = false;
  List<Map<String, dynamic>> allUsers = [];

  // App Update & Releases State
  Map<String, dynamic>? appUpdateData;
  bool isLoadingUpdate = false;
  List<AppReleaseRecord> _allReleases = [];
  String _releaseSearchQuery = '';
  String _releasePlatformFilter = 'android'; // 'android', 'ios'
  String _releaseStatusFilter =
      'all'; // 'all', 'active', 'testing', 'production'
  AppReleaseRecord? _activeAndroidRelease;
  AppReleaseRecord? _activeIosRelease;

  // Tools Visibility
  List<Map<String, dynamic>> allToolConfigs = [];
  bool isLoadingToolConfigs = false;
  String toolUserSearchQuery = "";

  // Cosmos Wave Expansion State
  int _cosmosActiveWave = 1;
  bool _isUnlockingCosmosWave = false;

  // 💡 Startup Feedback & Roadmap Ideas State
  List<AppFeedbackItem> _adminFeedbacks = [];
  bool _isLoadingFeedbacks = false;
  bool _isClearingFeedbacks = false;
  String _feedbackStatusFilter = 'all';
  String _feedbackTypeFilter = 'all';
  String _feedbackSearchQuery = '';
  final AudioPlayer _feedbackAudioPlayer = AudioPlayer();
  String? _playingFeedbackId;
  final Set<String> _selectedFeedbackIds = {};
  String _secretCodeTrackFilter = 'english'; // 'english' | 'psc'
  String _secretCodeSearchQuery = '';

  // E-Learning State
  List<Map<String, dynamic>> allCourses = [];
  bool isLoadingCourses = false;
  Map<String, dynamic>? selectedCourseForCurriculum;
  bool _showCourseRequests = false;
  List<Map<String, dynamic>> courseRequests = [];
  bool isLoadingCourseRequests = false;
  List<Map<String, dynamic>> courseLessons = [];
  bool isLoadingLessons = false;

  // English Hub Level Groups Management State
  List<EnglishHubLevelGroup> _englishHubLevelGroups = [];
  Map<String, int> _hubGroupMemberCounts = {};
  bool _isLoadingHubGroups = false;
  EnglishHubLevelGroup? _selectedHubGroupForAdminChat;
  String _hubGroupSearchQuery = '';
  int _hubStudioSubTab = 0; // 0 = Brackets, 1 = Learner Allocations
  List<Map<String, dynamic>> _hubLearners = [];
  bool _isLoadingHubLearners = false;
  String _hubLearnerSearchQuery = '';
  String _robotSearchQuery = '';
  int _robotDaysElapsed = 0;
  int _activeVibesCount = 0;

  // 📜 Certificates Tab State
  String _certSearchQuery = '';
  List<PocketRankedUser> _certUsers = [];
  bool _isLoadingCerts = false;
  bool _filterDay90Only = false;

  // Monetization & House Ads Management State
  HousePromoCampaign? _adminCampaign;
  bool _isLoadingMonetization = false;
  bool _adminHouseAdsEnabled = true;
  final TextEditingController _promoTitleController = TextEditingController();
  final TextEditingController _promoSubtitleController =
      TextEditingController();
  final TextEditingController _promoBadgeController = TextEditingController();
  final TextEditingController _promoCtaController = TextEditingController();
  final TextEditingController _promoWebUrlController = TextEditingController();
  final TextEditingController _promoMonthlyPriceController =
      TextEditingController();
  final TextEditingController _promoMonthlyRetailPriceController =
      TextEditingController();
  final TextEditingController _promoQuarterlyPriceController =
      TextEditingController();
  final TextEditingController _promoQuarterlyRetailPriceController =
      TextEditingController();
  final TextEditingController _promoYearlyPriceController =
      TextEditingController();
  final TextEditingController _promoYearlyRetailPriceController =
      TextEditingController();
  final TextEditingController _promoCertPriceController =
      TextEditingController();
  final TextEditingController _promoCertRetailPriceController =
      TextEditingController();
  final TextEditingController _promoUpiIdController = TextEditingController();
  String _promoTargetPlatform = 'all';
  bool _promoIsActive = true;

  // English Learning Media Tasks State
  String _mediaTaskSearchQuery = '';
  int _mediaTaskTierFilter = 0; // 0: All, 1: 1-30, 2: 31-60, 3: 61-90
  Map<int, Map<String, dynamic>> _adminMediaOverrides = {};
  bool _isLoadingAdminMedia = true;

  // President Desk State
  int _presidentSubTab =
      0; // 0: Inquiries/Chats, 1: Store/Vault, 2: Vibes, 3: Reports, 4: Notifications
  List<Map<String, dynamic>> _presidentInquiries = [];
  bool _isLoadingPresidentInquiries = false;
  String _presidentInquirySearchQuery = '';
  int _presidentInquiryStatusFilter = 0; // 0: All, 1: Pending, 2: Replied
  String _presidentStoreLanguageFilter = 'all';
  List<PresidentEducationalPoster> _presidentStorePosters = [];
  bool _isLoadingPresidentStore = false;
  final TextEditingController _presidentVibeCaptionController =
      TextEditingController();
  final TextEditingController _presidentVibeMediaUrlController =
      TextEditingController();
  final int _presidentVibeDuration = 10;
  final TextEditingController _presidentAnnouncementTitleController =
      TextEditingController();
  final TextEditingController _presidentAnnouncementContentController =
      TextEditingController();
  final TextEditingController _presidentAnnouncementMediaUrlController =
      TextEditingController();
  String _presidentAnnouncementPriority = 'high';
  final TextEditingController _presidentProtectionTargetController =
      TextEditingController();
  int _presidentProtectionHours = 24;

  // 🔔 FCM Instant Push Notification State
  final TextEditingController _pushNotificationTitleController =
      TextEditingController();
  final TextEditingController _pushNotificationBodyController =
      TextEditingController();
  final TextEditingController _pushNotificationUserIdController =
      TextEditingController();
  String _pushNotificationTarget = 'broadcast'; // 'broadcast' or 'individual'
  bool _isSendingPushNotification = false;

  // 🎯 Targets & Homes Curriculum State (User Audio Directive!)
  int _curriculumSelectedDay = 1;
  final TextEditingController _curriculumJsonController =
      TextEditingController();
  final TextEditingController _topicEnController = TextEditingController();
  final TextEditingController _topicMlController = TextEditingController();
  final TextEditingController _formulaController = TextEditingController();
  final TextEditingController _goldenTipEnController = TextEditingController();
  final TextEditingController _goldenTipMlController = TextEditingController();
  bool _curriculumLoading = false;
  bool _curriculumHasOverride = false;
  String _curriculumStatusMsg = '';
  int _curriculumEditorMode = 0; // 0 = JSON, 1 = Quick Form
  String _curriculumFilterText = '';

  // 🦁 Kids Panel (Lion Desk) State
  int _lionKidsSubTab =
      0; // 0: Chats, 1: 100-Day Progress, 2: Safety Shield, 3: Royal Broadcast, 4: Homies
  List<Map<String, dynamic>> _lionKidsInquiries = [];
  bool _isLoadingLionKidsInquiries = false;
  String _lionKidsInquirySearchQuery = '';
  final TextEditingController _lionBroadcastTitleController =
      TextEditingController();
  final TextEditingController _lionBroadcastContentController =
      TextEditingController();
  final TextEditingController _lionBroadcastMediaUrlController =
      TextEditingController();
  final TextEditingController _lionSafetyBannedWordController =
      TextEditingController();
  final List<String> _lionBannedWords = [
    'abuse',
    'badword',
    'hate',
    'stupid',
    'kill'
  ];

  // 🛡️ App Store & Play Store Review Mode State
  bool _reviewHideOnAndroid = false;
  bool _reviewHideOnIos = false;
  bool _reviewHideForEmail = true;
  final TextEditingController _reviewEmailController =
      TextEditingController(text: 'hira@gmail.com');
  bool _isSavingReviewConfig = false;

  @override
  void initState() {
    super.initState();
    PocketGameAudioService.instance.pause();
    _tabController = TabController(length: 31, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _showPasswordDialog();
      _loadRobotCycleData();
      _loadMonetizationData();
      _loadAdminMediaOverrides();
      _loadPresidentInquiries();
      _loadCurriculumDayData(1);
      _loadLionKidsInquiries();
      _loadReviewModeConfig();
      _loadCertificatesData();
      _loadCosmosAdminStats();
      _loadAdminFeedbacks();
    });
  }

  Future<void> _loadAdminFeedbacks() async {
    setState(() => _isLoadingFeedbacks = true);
    final list = await PocketFeedbackService.instance.fetchFeedbacks(
      status: _feedbackStatusFilter == 'all' ? null : _feedbackStatusFilter,
      type: _feedbackTypeFilter == 'all' ? null : _feedbackTypeFilter,
    );
    if (mounted) {
      setState(() {
        _adminFeedbacks = list;
        _isLoadingFeedbacks = false;
      });
    }
  }

  Future<void> _loadCosmosAdminStats() async {
    final wave =
        await PoketCosmosAllocationService.instance.getActiveWaveIndex();
    if (mounted) {
      setState(() {
        _cosmosActiveWave = wave;
      });
    }
  }

  Future<void> _loadReviewModeConfig() async {
    await AppStoreReviewService.fetchRemoteReviewConfig();
    if (mounted) {
      setState(() {
        _reviewHideOnAndroid = AppStoreReviewService.hideOnAndroid;
        _reviewHideOnIos = AppStoreReviewService.hideOnIos;
        _reviewHideForEmail = AppStoreReviewService.hideForReviewerEmail;
        _reviewEmailController.text = AppStoreReviewService.reviewerEmail;
      });
    }
  }

  Future<void> _loadAdminMediaOverrides() async {
    setState(() => _isLoadingAdminMedia = true);
    final prefs = await SharedPreferences.getInstance();
    final Map<int, Map<String, dynamic>> loaded = {};
    for (int d = 1; d <= 90; d++) {
      final yt = prefs.getString('admin_learning_media_${d}_youtube');
      final movie = prefs.getString('admin_learning_media_${d}_movie');
      final phrases = prefs.getStringList('admin_learning_media_${d}_phrases');
      if (yt != null || movie != null || phrases != null) {
        loaded[d] = {
          if (yt != null) 'youtubeUrl': yt,
          if (movie != null) 'movie': movie,
          if (phrases != null) 'phrases': phrases,
        };
      }
    }
    if (mounted) {
      setState(() {
        _adminMediaOverrides = loaded;
        _isLoadingAdminMedia = false;
      });
    }
  }

  Future<void> _loadRobotCycleData() async {
    final days = await PocketRobotService.getGlobalElapsedDays();
    final vibes = await PocketRobotService.getAllActiveRobotVibes();
    if (mounted) {
      setState(() {
        _robotDaysElapsed = days;
        _activeVibesCount = vibes.length;
      });
    }
  }

  Future<void> _loadMonetizationData() async {
    setState(() => _isLoadingMonetization = true);
    try {
      final campaign = await MonetizationService().getActiveCampaign();
      final enabled = await MonetizationService().isHouseAdsEnabled();
      _adminCampaign = campaign;
      _adminHouseAdsEnabled = enabled;
      _promoTitleController.text = campaign.title;
      _promoSubtitleController.text = campaign.subtitle;
      _promoBadgeController.text = campaign.discountBadge;
      _promoCtaController.text = campaign.ctaText;
      _promoWebUrlController.text = campaign.webCheckoutUrl;
      _promoMonthlyPriceController.text = campaign.inAppMonthlyPrice.toString();
      _promoMonthlyRetailPriceController.text =
          campaign.inAppMonthlyRetailPrice.toString();
      _promoQuarterlyPriceController.text =
          campaign.inAppQuarterlyPrice.toString();
      _promoQuarterlyRetailPriceController.text =
          campaign.inAppQuarterlyRetailPrice.toString();
      _promoYearlyPriceController.text = campaign.inAppYearlyPrice.toString();
      _promoYearlyRetailPriceController.text =
          campaign.inAppYearlyRetailPrice.toString();
      _promoCertPriceController.text =
          campaign.certificateUnlockPrice.toString();
      _promoCertRetailPriceController.text =
          campaign.certificateRetailPrice.toString();
      _promoUpiIdController.text = campaign.upiId;
      _promoTargetPlatform = campaign.targetPlatform;
      _promoIsActive = campaign.isActive;
    } catch (_) {}
    if (mounted) setState(() => _isLoadingMonetization = false);
  }

  Future<void> _saveMonetizationData() async {
    final updated = HousePromoCampaign(
      id: _adminCampaign?.id ?? 'default_pro',
      title: _promoTitleController.text.trim().isEmpty
          ? 'Upgrade to Poket VIP'
          : _promoTitleController.text.trim(),
      subtitle: _promoSubtitleController.text.trim(),
      discountBadge: _promoBadgeController.text.trim(),
      ctaText: _promoCtaController.text.trim().isEmpty
          ? 'Claim Poket VIP Offer'
          : _promoCtaController.text.trim(),
      webCheckoutUrl: _promoWebUrlController.text.trim().isEmpty
          ? 'https://pocketmates.app/premium'
          : _promoWebUrlController.text.trim(),
      inAppMonthlyPrice:
          int.tryParse(_promoMonthlyPriceController.text.trim()) ?? 249,
      inAppMonthlyRetailPrice:
          int.tryParse(_promoMonthlyRetailPriceController.text.trim()) ?? 999,
      inAppQuarterlyPrice:
          int.tryParse(_promoQuarterlyPriceController.text.trim()) ?? 799,
      inAppQuarterlyRetailPrice:
          int.tryParse(_promoQuarterlyRetailPriceController.text.trim()) ??
              4999,
      inAppYearlyPrice:
          int.tryParse(_promoYearlyPriceController.text.trim()) ?? 1699,
      inAppYearlyRetailPrice:
          int.tryParse(_promoYearlyRetailPriceController.text.trim()) ?? 9999,
      certificateUnlockPrice:
          int.tryParse(_promoCertPriceController.text.trim()) ?? 149,
      certificateRetailPrice:
          int.tryParse(_promoCertRetailPriceController.text.trim()) ?? 999,
      upiId: _promoUpiIdController.text.trim().isEmpty
          ? 'pocketmates@upi'
          : _promoUpiIdController.text.trim(),
      targetPlatform: _promoTargetPlatform,
      isActive: _promoIsActive,
    );

    await MonetizationService().saveCampaign(updated);
    await MonetizationService().setHouseAdsEnabled(_adminHouseAdsEnabled);
    setState(() => _adminCampaign = updated);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Monetization & House Ads settings saved! 🚀'),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  void dispose() {
    _feedbackAudioPlayer.dispose();
    _tabController.dispose();
    _promoTitleController.dispose();
    _promoSubtitleController.dispose();
    _promoBadgeController.dispose();
    _promoCtaController.dispose();
    _promoWebUrlController.dispose();
    _promoMonthlyPriceController.dispose();
    _promoMonthlyRetailPriceController.dispose();
    _promoQuarterlyPriceController.dispose();
    _promoQuarterlyRetailPriceController.dispose();
    _promoYearlyPriceController.dispose();
    _promoYearlyRetailPriceController.dispose();
    _promoCertPriceController.dispose();
    _promoCertRetailPriceController.dispose();
    _promoUpiIdController.dispose();
    _presidentVibeCaptionController.dispose();
    _presidentVibeMediaUrlController.dispose();
    _presidentAnnouncementTitleController.dispose();
    _presidentAnnouncementContentController.dispose();
    _presidentAnnouncementMediaUrlController.dispose();
    _presidentProtectionTargetController.dispose();
    _pushNotificationTitleController.dispose();
    _pushNotificationBodyController.dispose();
    _pushNotificationUserIdController.dispose();
    _lionBroadcastTitleController.dispose();
    _lionBroadcastContentController.dispose();
    _lionBroadcastMediaUrlController.dispose();
    _lionSafetyBannedWordController.dispose();
    super.dispose();
  }

  void _showPasswordDialog() {
    final passwordController = TextEditingController();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Admin Access Required',
            style: TextStyle(color: Colors.white)),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
                'Please enter the administrative PIN to unlock this section.',
                style: TextStyle(color: Colors.white70)),
            const SizedBox(height: 20),
            TextField(
              controller: passwordController,
              obscureText: true,
              keyboardType: TextInputType.number,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.grey[850],
                labelText: 'PIN CODE',
                labelStyle: const TextStyle(color: Colors.grey),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Color(0xFFFFFC00),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              if (passwordController.text.trim() == adminPin) {
                setState(() => isAuthenticated = true);
                Navigator.of(context).pop();
                _loadInitialData();
              } else {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('Invalid PIN Code'),
                        backgroundColor: Colors.red),
                  );
                }
              }
            },
            child: const Text('Unlock',
                style: TextStyle(
                    color: Colors.black, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    ).then((_) {
      if (!isAuthenticated && mounted && Navigator.of(context).canPop()) {
        Navigator.pop(context); // Pop page if cancelled
      }
    });
  }

  Future<void> _loadInitialData() async {
    await Future.wait([
      _loadStats(),
      _loadProfiles(),
      _loadPendingAccess(),
      _loadReports(),
      _loadUsersAuth(),
      _loadAppUpdateData(),
      _loadGlobalToolConfigs(),
      _loadCourses(),
      _loadEnglishHubLevelGroups(),
    ]);
  }

  Future<void> _loadStats() async {
    setState(() => isLoadingStats = true);
    try {
      final exactTotalUsers =
          await supabase.from('users').count(CountOption.exact);
      final verifiedRes = await supabase
          .from('profile')
          .select('id')
          .eq('verified', true)
          .count(CountOption.exact);
      final accessRes = await supabase
          .from('user_course_access')
          .select('id')
          .eq('has_paid', false);

      if (mounted) {
        setState(() {
          totalUsers = exactTotalUsers;
          verifiedUsers = verifiedRes.count;
          pendingCourseAccess = accessRes.length;

          isLoadingStats = false;
        });
      }
      _fetchCounts();
    } catch (e) {
      debugPrint('Error loading stats: $e');
      if (mounted) setState(() => isLoadingStats = false);
    }
  }

  Future<void> _fetchCounts() async {
    try {
      final countRes = await supabase.from('reports').select('id');
      if (mounted) setState(() => totalReports = countRes.length);
    } catch (e) {
      debugPrint('Error fetching report count: $e');
    }
  }

  Future<void> _loadProfiles() async {
    setState(() => isLoadingUsers = true);
    try {
      // 1. Paginate profiles so >1000 rows are never truncated by PostgREST
      final List<Map<String, dynamic>> profileList = [];
      int offset = 0;
      const int pageSize = 1000;
      while (true) {
        final batch = await supabase
            .from('profile')
            .select('*')
            .order('created_at', ascending: false)
            .range(offset, offset + pageSize - 1);
        final rows = List<Map<String, dynamic>>.from(batch);
        profileList.addAll(rows);
        if (rows.length < pageSize) break;
        offset += pageSize;
      }

      // 2. Fetch users email mappings in chunks for the loaded profiles
      // (Avoids Supabase PostgREST's 1000-row default cap dropping newest users)
      final profileUids = profileList
          .map((p) => p['user_id']?.toString() ?? p['id']?.toString() ?? '')
          .where((id) => id.isNotEmpty)
          .toSet()
          .toList();

      Map<String, String> emailMap = {};
      try {
        for (int i = 0; i < profileUids.length; i += 200) {
          final chunk = profileUids.sublist(
            i,
            (i + 200) > profileUids.length ? profileUids.length : (i + 200),
          );
          final usersRes = await supabase
              .from('users')
              .select('id, email')
              .inFilter('id', chunk);
          for (var u in usersRes) {
            final uid = u['id']?.toString();
            final email = u['email']?.toString();
            if (uid != null && email != null && email.isNotEmpty) {
              emailMap[uid] = email;
            }
          }
        }
      } catch (err) {
        debugPrint('Could not fetch email mappings: $err');
      }

      final mappedProfiles = profileList.map((p) {
        final uid = p['user_id']?.toString() ?? p['id']?.toString() ?? '';
        final email = emailMap[uid] ?? (p['email']?.toString() ?? 'No Email');
        return {
          ...p,
          'email': email,
        };
      }).toList();

      if (mounted) {
        setState(() {
          allProfiles = mappedProfiles;
          isLoadingUsers = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading profiles: $e');
      if (mounted) setState(() => isLoadingUsers = false);
    }
  }

  Future<void> _loadPendingAccess() async {
    setState(() => isLoadingAccess = true);
    try {
      // First, get the pending requests
      final accessRes = await supabase
          .from('user_course_access')
          .select('id, has_paid, user_id, course_id, created_at')
          .eq('has_paid', false)
          .order('created_at', ascending: false);

      if (accessRes.isEmpty) {
        if (mounted) {
          setState(() {
            pendingAccessList = [];
            isLoadingAccess = false;
          });
        }
        return;
      }

      final requests = List<Map<String, dynamic>>.from(accessRes);
      final userIds =
          requests.map((r) => r['user_id'] as String).toSet().toList();
      final courseIds =
          requests.map((r) => r['course_id'] as String).toSet().toList();

      // Second, fetch profiles and courses for these IDs
      final profilesRes = await supabase
          .from('profile')
          .select('user_id, name, shop_name, phone_no')
          .inFilter('user_id', userIds);

      final coursesRes = await supabase
          .from('courses')
          .select('id, title')
          .inFilter('id', courseIds);

      final profilesMap = {
        for (var p in profilesRes) p['user_id'].toString(): p
      };

      final coursesMap = {for (var c in coursesRes) c['id'].toString(): c};

      // Combine them
      final combined = requests.map((r) {
        return {
          ...r,
          'profile': profilesMap[r['user_id']] ?? {'name': 'Unknown User'},
          'courses': coursesMap[r['course_id']] ?? {'title': 'Unknown Course'}
        };
      }).toList();

      if (mounted) {
        setState(() {
          pendingAccessList = combined;
          isLoadingAccess = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading access requests: $e');
      if (mounted) setState(() => isLoadingAccess = false);
    }
  }

  List<Map<String, dynamic>> reportsList = [];
  bool isLoadingReports = false;

  Future<void> _loadReports() async {
    setState(() {
      isLoadingReports = true;
      _isLoadingDefenseReports = true;
    });
    try {
      final res = await supabase
          .from('reports')
          .select('*')
          .order('created_at', ascending: false);
      final dReports = await PocketFortressDefenseService.getDefenseReports();
      if (mounted) {
        setState(() {
          reportsList = List<Map<String, dynamic>>.from(res);
          _defenseReportsList = dReports;
          pendingDefenseReports =
              dReports.where((r) => r.status == 'pending').length;
          isLoadingReports = false;
          _isLoadingDefenseReports = false;
        });
      }
      _fetchCounts();
    } catch (e) {
      debugPrint('Error loading reports: $e');
      if (mounted) {
        setState(() {
          isLoadingReports = false;
          _isLoadingDefenseReports = false;
        });
      }
    }
  }

  Future<void> _loadUsersAuth() async {
    setState(() => isLoadingAuth = true);
    try {
      // Fetch users (credentials)
      final usersRes = await supabase
          .from('users')
          .select('id, email, password')
          .order('id');

      // Fetch profiles (names)
      final profilesRes =
          await supabase.from('profile').select('id, user_id, name');

      final profileMap = <String, String>{};
      for (var p in profilesRes) {
        final name = (p['name'] ?? '').toString();
        if (p['user_id'] != null) profileMap[p['user_id'].toString()] = name;
        if (p['id'] != null) profileMap[p['id'].toString()] = name;
      }

      if (mounted) {
        setState(() {
          allUsers = usersRes.map((u) {
            return {...u, 'name': profileMap[u['id']] ?? 'Unknown User'};
          }).toList();
          isLoadingAuth = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading auth data: $e');
      if (mounted) setState(() => isLoadingAuth = false);
    }
  }

  Future<void> _updateReportStatus(String reportId, String status) async {
    try {
      await supabase
          .from('reports')
          .update({'status': status}).eq('id', reportId);
      _loadReports();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Report marked as $status'),
              backgroundColor: Colors.blue),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Error updating report: $e'),
              backgroundColor: Colors.red),
        );
      }
    }
  }

  /// 👑 Sets the user's subscription tier directly (Option B Single Source of Truth)
  Future<void> _setUserSubscriptionTier(
      Map<String, dynamic> user, String targetTier) async {
    final oldTier = user['subscription_tier']?.toString() ?? 'free';
    final bool newIsVip = targetTier != 'free';
    final uid = user['user_id']?.toString() ?? user['id']?.toString();
    final profileId = user['id'];

    setState(() {
      user['subscription_tier'] = targetTier;
      user['is_vip'] = newIsVip;
      user['is_premium'] = newIsVip;
      user['is_subscribed'] = newIsVip;
      user['verified'] = newIsVip;
    });

    try {
      final updateData = {
        'subscription_tier': targetTier,
        'is_vip': newIsVip,
        'is_premium': newIsVip,
        'is_subscribed': newIsVip,
        'verified': newIsVip,
        'subscription_status': newIsVip ? 'active' : 'inactive',
        'vip_product_id': newIsVip ? 'manual_admin_$targetTier' : null,
        if (newIsVip) 'has_purchased_c2_certificate': true,
        'updated_at': DateTime.now().toIso8601String(),
      };

      if (uid != null && uid.isNotEmpty) {
        try {
          await supabase.from('profiles').update(updateData).eq('id', uid);
        } catch (_) {}
        try {
          await supabase.from('profile').update(updateData).eq('user_id', uid);
        } catch (_) {}
      }
      if (profileId != null) {
        try {
          await supabase
              .from('profiles')
              .update(updateData)
              .eq('id', profileId);
        } catch (_) {}
        try {
          await supabase.from('profile').update(updateData).eq('id', profileId);
        } catch (_) {}
      }

      // If updating current user, refresh AdMob VIP status immediately
      if (uid == supabase.auth.currentUser?.id ||
          profileId == supabase.auth.currentUser?.id) {
        PocketAdMobService.instance.updateCachedVipStatus(newIsVip);
        PocketAdMobService.instance.isUserVip();
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              newIsVip
                  ? '👑 Plan updated to ${targetTier.toUpperCase()} for ${user['name'] ?? "User"}!'
                  : 'Subscription reset to Free for ${user['name'] ?? "User"}.',
            ),
            backgroundColor: newIsVip ? const Color(0xFFFFD700) : Colors.orange,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      debugPrint('Error updating subscription tier: $e');
      setState(() {
        user['subscription_tier'] = oldTier;
        user['is_vip'] = oldTier != 'free';
        user['is_premium'] = oldTier != 'free';
        user['is_subscribed'] = oldTier != 'free';
        user['verified'] = oldTier != 'free';
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error updating plan: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  /// 👑 Plan Selector Dialog for Admin (Free, Monthly, Yearly, VIP Gold)
  Future<void> _showSubscriptionTierDialog(Map<String, dynamic> user) async {
    final currentTier =
        user['subscription_tier']?.toString().toLowerCase().trim() ?? 'free';
    final selectedTier = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0F172A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Color(0xFFFFD700), width: 1.2),
        ),
        title: Row(
          children: [
            const Icon(Icons.workspace_premium_rounded,
                color: Color(0xFFFFD700), size: 24),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Set Plan: ${user['name'] ?? "User"}',
                style: const TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildTierOptionTile(ctx, 'Free Tier (Ads Active)', 'free',
                Icons.person_outline, Colors.white60, currentTier),
            const SizedBox(height: 8),
            _buildTierOptionTile(
                ctx,
                'Monthly VIP (Ad-Free)',
                'monthly',
                Icons.calendar_month_rounded,
                const Color(0xFF38BDF8),
                currentTier),
            const SizedBox(height: 8),
            _buildTierOptionTile(ctx, 'Yearly VIP (Ad-Free)', 'yearly',
                Icons.star_rounded, const Color(0xFFFFD700), currentTier),
            const SizedBox(height: 8),
            _buildTierOptionTile(ctx, 'VIP Gold (Full Bypass)', 'vip_gold',
                Icons.shield_rounded, const Color(0xFF10B981), currentTier),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
        ],
      ),
    );

    if (selectedTier != null && selectedTier != currentTier) {
      await _setUserSubscriptionTier(user, selectedTier);
    }
  }

  Widget _buildTierOptionTile(BuildContext ctx, String title, String tierValue,
      IconData icon, Color color, String currentTier) {
    final isSelected = currentTier == tierValue;
    return InkWell(
      onTap: () => Navigator.pop(ctx, tierValue),
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: isSelected
              ? color.withValues(alpha: 0.18)
              : Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : Colors.white12,
            width: isSelected ? 1.5 : 1.0,
          ),
        ),
        child: Row(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.white70,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  fontSize: 13,
                ),
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle_rounded, color: color, size: 18),
          ],
        ),
      ),
    );
  }

  /// 👑 Manual VIP Toggle (User Audio Directive: Manual VIP access in Admin Panel)
  Future<void> _toggleUserVip(
      Map<String, dynamic> user, bool currentStatus) async {
    await _showSubscriptionTierDialog(user);
  }

  Future<void> _toggleUserVerification(
      Map<String, dynamic> user, bool currentStatus) async {
    final newStatus = !currentStatus;
    final uid = user['user_id']?.toString();
    final profileId = user['id'];

    setState(() {
      user['verified'] = newStatus;
    });

    try {
      final updateData = {
        'verified': newStatus,
        'updated_at': DateTime.now().toIso8601String(),
      };

      if (uid != null && uid.isNotEmpty) {
        try {
          await supabase.from('profiles').update(updateData).eq('id', uid);
        } catch (_) {}
        try {
          await supabase.from('profile').update(updateData).eq('user_id', uid);
        } catch (_) {}
      }
      if (profileId != null) {
        try {
          await supabase
              .from('profiles')
              .update(updateData)
              .eq('id', profileId);
        } catch (_) {}
        try {
          await supabase.from('profile').update(updateData).eq('id', profileId);
        } catch (_) {}
      }
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(newStatus
                ? '✅ Verification badge granted to ${user['name'] ?? "User"}'
                : 'Verification badge removed from ${user['name'] ?? "User"}'),
            backgroundColor:
                newStatus ? const Color(0xFF38BDF8) : Colors.orange,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      debugPrint('Error updating verification: $e');
      setState(() => user['verified'] = currentStatus);
    }
  }

  Future<void> _approveCourseAccess(String accessId) async {
    try {
      await supabase
          .from('user_course_access')
          .update({'has_paid': true}).eq('id', accessId);
      _loadPendingAccess();
      _loadStats();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Course access granted!'),
              backgroundColor: Colors.green),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Error granting access: $e'),
              backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!isAuthenticated) return const Scaffold(backgroundColor: Colors.black);

    // Human-friendly title lookup for the 20 modules
    final tabTitles = [
      'President Desk 🏛️',
      'Kids Panel (Lion Desk 🦁)',
      'Insight & Stats 📊',
      'Citizens & Users 👥',
      'Course Requests 🎓',
      'Citizen Reports 🛡️',
      'Auth Credentials 🔑',
      'App Releases & Update 🚀',
      'Tool Access Controls ⚙️',
      'E-Learning Academy 📚',
      'English Hub Groups 💬',
      'Media Tasks & Videos 🎬',
      'Zoyarex AI Robots 🤖',
      'Monetization & Plans 💳',
      'Curricula & Targets 🎯',
      'Games Hub 🎮',
      'Store Review Mode 🛡️',
      'Certificates Desk 📜',
      'VIP & Premium Users 👑',
      'AdMob & Ads 📺',
      'Cosmos Islands 🌌',
      'User Feedbacks & Step Ideas 💡',
      'Marketing Studio 🎬',
      'Design Posters 🎨',
      'PSC Question Bank 📚',
      'Secret Codes 🔐',
      'Pocket Score 🪙',
      'Weekly PSC 📰',
    ];

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: Column(
          children: [
            const Text(
              '🏛️ Poket Mates Command Center',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 15.5,
              ),
            ),
            AnimatedBuilder(
              animation: _tabController,
              builder: (context, _) {
                final idx = _tabController.index.clamp(0, tabTitles.length - 1);
                return Text(
                  tabTitles[idx],
                  style: const TextStyle(
                    color: Color(0xFFFFFC00),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                );
              },
            ),
          ],
        ),
        backgroundColor: Colors.black,
        elevation: 0,
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'All Hubs Menu',
            icon: const Icon(Icons.grid_view_rounded, color: Color(0xFFFFFC00)),
            onPressed: () => _showHubsQuickLauncher(context),
          ),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(98),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 1. Quick Category High-Level Filter Bar (Desks, Citizens, Cosmos, Learning, Ads/Controls)
              Container(
                height: 42,
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: const BoxDecoration(
                  color: Color(0xFF0F172A),
                  border: Border(
                      bottom: BorderSide(color: Colors.white12, width: 0.6)),
                ),
                child: AnimatedBuilder(
                  animation: _tabController,
                  builder: (context, _) {
                    final activeCat =
                        _getCategoryForTabIndex(_tabController.index);
                    return SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      child: Row(
                        children: [
                          _buildCategoryPill('🏛️ Desks', 1, activeCat,
                              () => _tabController.animateTo(0)),
                          _buildCategoryPill('👥 Citizens', 2, activeCat,
                              () => _tabController.animateTo(3)),
                          _buildCategoryPill('🌌 Cosmos', 3, activeCat,
                              () => _tabController.animateTo(20)),
                          _buildCategoryPill('📚 Learning', 4, activeCat,
                              () => _tabController.animateTo(9)),
                          _buildCategoryPill('⚙️ Ads & Controls', 5, activeCat,
                              () => _tabController.animateTo(19)),
                          _buildCategoryPill('💡 Feedback', 6, activeCat,
                              () => _tabController.animateTo(21)),
                          _buildCategoryPill('⭐ All Tools (22)', 0, activeCat,
                              () => _showHubsQuickLauncher(context)),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // 2. Modern Segmented TabBar
              Container(
                color: const Color(0xFF0A0F1D),
                child: TabBar(
                  controller: _tabController,
                  labelColor: Colors.black,
                  unselectedLabelColor: Colors.white70,
                  isScrollable: true,
                  indicatorSize: TabBarIndicatorSize.tab,
                  indicator: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: const Color(0xFFFFD700),
                  ),
                  indicatorPadding:
                      const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
                  dividerColor: Colors.transparent,
                  labelStyle: GoogleFonts.outfit(
                      fontWeight: FontWeight.bold, fontSize: 12),
                  unselectedLabelStyle: GoogleFonts.outfit(
                      fontWeight: FontWeight.w500, fontSize: 11.5),
                  tabs: const [
                    Tab(
                        icon: Icon(Icons.account_balance_rounded, size: 16),
                        text: 'President Desk 🏛️'),
                    Tab(
                        icon: Icon(Icons.dashboard_outlined, size: 16),
                        text: 'Insight 📊'),
                    Tab(
                        icon: Icon(Icons.people_outline, size: 16),
                        text: 'Users 👥'),
                    Tab(
                        icon: Icon(Icons.school_outlined, size: 16),
                        text: 'Requests 📬'),
                    Tab(
                        icon: Icon(Icons.report_problem_outlined, size: 16),
                        text: 'Reports 🚨'),
                    Tab(
                        icon: Icon(Icons.security_outlined, size: 16),
                        text: 'Auth 🛡️'),
                    Tab(
                        icon: Icon(Icons.system_update_outlined, size: 16),
                        text: 'Update 🚀'),
                    Tab(
                        icon: Icon(Icons.build_circle_outlined, size: 16),
                        text: 'Tools 🛠️'),
                    Tab(
                        icon:
                            Icon(Icons.collections_bookmark_outlined, size: 16),
                        text: 'E-Learning 📖'),
                    Tab(
                        icon: Icon(Icons.forum_outlined, size: 16),
                        text: 'English Hub 💬'),
                    Tab(
                        icon: Icon(Icons.ondemand_video_rounded, size: 16),
                        text: 'Media Tasks 📺'),
                    Tab(
                        icon: Icon(Icons.smart_toy_outlined, size: 16),
                        text: 'Robots 🤖'),
                    Tab(
                        icon: Icon(Icons.monetization_on_outlined, size: 16),
                        text: 'Monetization 💰'),
                    Tab(
                        icon: Icon(Icons.track_changes_rounded, size: 16),
                        text: 'Targets 🎯'),
                    Tab(
                        icon: Icon(Icons.sports_esports_rounded, size: 16),
                        text: 'Games Hub 🎮'),
                    Tab(
                        icon: Icon(Icons.published_with_changes_rounded,
                            size: 16),
                        text: 'Store Review 🛡️'),
                    Tab(
                        icon: Icon(Icons.workspace_premium_rounded, size: 16),
                        text: 'Certificates 📜'),
                    Tab(
                        icon: Icon(Icons.stars_rounded, size: 16),
                        text: 'VIP Users 👑'),
                    Tab(
                        icon: Icon(Icons.ads_click_rounded, size: 16),
                        text: 'AdMob & Ads 📺'),
                    Tab(
                        icon:
                            Icon(Icons.notifications_active_rounded, size: 16),
                        text: 'Notifications 🔔'),
                    Tab(
                        icon: Icon(Icons.public_rounded, size: 16),
                        text: 'Cosmos 🌌'),
                    Tab(
                        icon: Icon(Icons.lightbulb_rounded, size: 16),
                        text: 'Feedbacks 💡'),
                    Tab(
                        icon: Icon(Icons.movie_creation_rounded, size: 16),
                        text: 'Marketing Studio 🎬'),
                    Tab(
                        icon: Icon(Icons.palette_outlined, size: 16),
                        text: 'Design 🎨'),
                    Tab(
                        icon: Icon(Icons.quiz_rounded, size: 16),
                        text: 'PSC Bank 📚'),
                    Tab(
                        icon: Icon(Icons.vpn_key_rounded, size: 16),
                        text: 'Secret Codes 🔐'),
                    Tab(
                        icon: Icon(Icons.monetization_on_rounded, size: 16),
                        text: 'Pocket Score 🪙'),
                    Tab(
                        icon: Icon(Icons.newspaper_rounded, size: 16),
                        text: 'Weekly PSC 📰'),
                    Tab(
                        icon: Icon(Icons.play_circle_fill_rounded, size: 16),
                        text: 'Tutorial 🎓'),
                    Tab(
                        icon: Icon(Icons.groups_rounded, size: 16),
                        text: 'Hubs & Voices 🎙️'),
                    Tab(
                        icon: Icon(Icons.call_rounded, size: 16),
                        text: 'Audio Call 📞'),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPresidentDeskTab(),
          _buildInsightTab(),
          _buildUserTab(),
          _buildRequestsTab(),
          _buildReportsTab(),
          _buildAuthTab(),
          _buildUpdateTab(),
          _buildToolsTab(),
          _buildELearningTab(),
          _buildEnglishHubTab(),
          _buildMediaTasksTab(),
          _buildRobotsTab(),
          _buildMonetizationTab(),
          _buildCurriculumTargetsTab(),
          const AdminGamesHubWidget(),
          _buildStoreReviewModeTab(),
          _buildCertificatesTab(),
          _buildPremiumUsersTab(),
          const AdminAdsManagementTab(),
          _buildDedicatedNotificationsTab(),
          _buildCosmosAdminTab(),
          _buildFeedbacksTab(),
          const AdminSentenceMarketingStudioTab(),
          const AdminDesignPostersTab(),
          const AdminPscBankTab(),
          _buildSecretCodesAdminTab(),
          const _AdminPocketScoreTab(),
          const _AdminWeeklyPscTab(),
          const _AdminTutorialManagerTab(),
          const _AdminHubsAndVoicesTab(),
          const _AdminAudioCallControlTab(),
        ],
      ),
    ),
    );
  }

  Widget _buildCategoryPill(
      String label, int catId, int activeCat, VoidCallback onTap) {
    final isSelected = activeCat == catId;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFFD700) : const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? const Color(0xFFFFD700) : Colors.white12,
            width: 1,
          ),
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.outfit(
              color: isSelected ? Colors.black : Colors.white70,
              fontSize: 11.5,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  int _getCategoryForTabIndex(int index) {
    if (index == 21) return 6; // Feedbacks & Ideas
    if (index == 0 || index == 1) return 1; // Desks
    if (index == 3 || index == 4 || index == 5 || index == 6 || index == 18)
      return 2; // Citizens
    if (index == 20) return 3; // Cosmos
    if (index == 9 ||
        index == 10 ||
        index == 11 ||
        index == 14 ||
        index == 15 ||
        index == 17) return 4; // Learning
    return 5; // Ads & Controls (2, 7, 8, 12, 13, 16, 19)
  }

  /// 🧭 Quick Hubs Launcher Modal: Solves tab clutter and confusion with a clean 6-Hub category menu
  void _showHubsQuickLauncher(BuildContext context) {
    final hubs = [
      {
        'title': '🏠 Dashboard & Insights',
        'subtitle': 'Platform stats, overview & quick actions',
        'color': const Color(0xFF3B82F6),
        'tabIndex': 2,
        'icon': Icons.dashboard_rounded,
      },
      {
        'title': '👥 Citizens & Community',
        'subtitle': 'Users, VIP status, requests & credentials',
        'color': const Color(0xFF10B981),
        'tabIndex': 3,
        'icon': Icons.people_alt_rounded,
      },
      {
        'title': '👑 President & Palace Hub',
        'subtitle': 'Official decrees, Instagram & inquiries',
        'color': const Color(0xFFFFD700),
        'tabIndex': 0,
        'icon': Icons.account_balance_rounded,
      },
      {
        'title': '🎓 Learning Academy',
        'subtitle': 'Curriculum (Day 1-60), videos & certificates',
        'color': const Color(0xFF8B5CF6),
        'tabIndex': 9,
        'icon': Icons.school_rounded,
      },
      {
        'title': '🎮 Games, Robots & Kids',
        'subtitle': 'Village Battles, AI bots & Kids flame desk',
        'color': const Color(0xFFEC4899),
        'tabIndex': 15,
        'icon': Icons.sports_esports_rounded,
      },
      {
        'title': '⚙️ Controls, Ads & Releases',
        'subtitle': 'AdMob, Store Review Mode, and force updates',
        'color': const Color(0xFFF59E0B),
        'tabIndex': 16,
        'icon': Icons.tune_rounded,
      },
      {
        'title': '🌌 Poket Cosmos Waves & Islands',
        'subtitle': 'Manage 10 planets, wave expansion & 250 plot packs',
        'color': const Color(0xFF38BDF8),
        'tabIndex': 20,
        'icon': Icons.satellite_alt_rounded,
      },
      {
        'title': '💡 Feedbacks & Step Ideas',
        'subtitle': 'Review user suggestions, roadmap ideas & day ratings',
        'color': const Color(0xFF10B981),
        'tabIndex': 21,
        'icon': Icons.lightbulb_rounded,
      },
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF111827),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 44,
                    height: 5,
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    const Icon(Icons.hub_rounded,
                        color: Color(0xFFFFFC00), size: 22),
                    const SizedBox(width: 8),
                    Text(
                      'Admin Command Hubs',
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
                  'Select a unified hub to jump straight to that section:',
                  style: GoogleFonts.inter(color: Colors.white60, fontSize: 12),
                ),
                const SizedBox(height: 16),
                Flexible(
                  child: ListView.separated(
                    shrinkWrap: true,
                    physics: const BouncingScrollPhysics(),
                    itemCount: hubs.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (context, i) {
                      final h = hubs[i];
                      final color = h['color'] as Color;
                      final targetIndex = h['tabIndex'] as int;

                      return InkWell(
                        onTap: () {
                          Navigator.pop(ctx);
                          if (targetIndex == -1) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    const PoketCosmosNavigatorPage(),
                              ),
                            );
                          } else {
                            _tabController.animateTo(targetIndex);
                          }
                        },
                        borderRadius: BorderRadius.circular(14),
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E293B),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: color.withValues(alpha: 0.35),
                              width: 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: color.withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Icon(h['icon'] as IconData,
                                    color: color, size: 22),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      h['title'] as String,
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 14,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      h['subtitle'] as String,
                                      style: const TextStyle(
                                          color: Colors.white54, fontSize: 11),
                                    ),
                                  ],
                                ),
                              ),
                              const Icon(Icons.arrow_forward_ios_rounded,
                                  color: Colors.white30, size: 14),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        );
      },
    );
  }

  // Tools Tab Logic
  String? selectedUserIdForTools;
  List<String> restrictedToolsForSelectedUser = [];
  bool isLoadingPermissions = false;

  final List<String> allToolNames = [
    'Admin Panel',
    'Drawing Tool',
    'Schedule',
    'Tasks',
    'Challenges',
    'Diagrams',
    'Teams',
    'Poster Maker',
    'Bulk Sender',
    'Poki Games',
    'Crazy Games',
    'Dynamic Web App',
    'Chess Match',
    'Travel Radar',
    'Password Pro',
    'QR & Barcode',
    'World Clock',
    'WhatsApp Web',
    'Web Search',
    'Courses',
    'Test Feature',
    'Dual Recorder',
    'quick_account_switch',
  ];

  bool _elearningUnlocked = false;
  bool _printingUnlocked = false;

  Future<void> _loadGlobalToolConfigs() async {
    setState(() => isLoadingToolConfigs = true);
    try {
      final res = await supabase.from('app_tool_configs').select('*');
      final elearningConfig = res.firstWhere(
          (c) => c['tool_name'] == 'elearning_unlocked',
          orElse: () => {
                'tool_name': 'elearning_unlocked',
                'android_active': false,
                'ios_active': false
              });
      final printingConfig = res.firstWhere(
          (c) => c['tool_name'] == 'printing_unlocked',
          orElse: () => {
                'tool_name': 'printing_unlocked',
                'android_active': false,
                'ios_active': false
              });
      if (mounted) {
        setState(() {
          allToolConfigs = List<Map<String, dynamic>>.from(res);
          _elearningUnlocked = elearningConfig['android_active'] == true;
          _printingUnlocked = printingConfig['android_active'] == true;
          isLoadingToolConfigs = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading tool configs: $e');
      if (mounted) setState(() => isLoadingToolConfigs = false);
    }
  }

  Future<void> _toggleElearningUnlock(bool val) async {
    setState(() => _elearningUnlocked = val);
    try {
      await supabase.from('app_tool_configs').upsert({
        'tool_name': 'elearning_unlocked',
        'android_active': val,
        'ios_active': val,
      }, onConflict: 'tool_name');

      _loadGlobalToolConfigs();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(val
                ? 'E-Learning Academy Unlocked!'
                : 'E-Learning set to Coming Soon'),
            backgroundColor: val ? Colors.green : Colors.orange,
          ),
        );
      }
    } catch (e) {
      debugPrint('Error toggling elearning unlock: $e');
      setState(() => _elearningUnlocked = !val); // Revert
    }
  }

  Future<void> _togglePrintingUnlock(bool val) async {
    setState(() => _printingUnlocked = val);
    try {
      await supabase.from('app_tool_configs').upsert({
        'tool_name': 'printing_unlocked',
        'android_active': val,
        'ios_active': val,
      }, onConflict: 'tool_name');

      _loadGlobalToolConfigs();

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(val
                ? 'T-Shirt Printing Shop Unlocked!'
                : 'Printing Shop set to Coming Soon'),
            backgroundColor: val ? Colors.green : Colors.orange,
          ),
        );
      }
    } catch (e) {
      debugPrint('Error toggling printing unlock: $e');
      setState(() => _printingUnlocked = !val); // Revert
    }
  }

  Future<void> _toggleGlobalToolVisibility(
      String toolName, String column, bool value) async {
    try {
      await supabase.from('app_tool_configs').upsert({
        'tool_name': toolName,
        column: value,
      }, onConflict: 'tool_name');
      _loadGlobalToolConfigs();
    } catch (e) {
      debugPrint('Error toggling global tool visibility: $e');
    }
  }

  Future<void> _loadUserPermissions(String userId) async {
    setState(() {
      selectedUserIdForTools = userId;
      isLoadingPermissions = true;
      restrictedToolsForSelectedUser = [];
      grantedPrivateAccessTools = [];
    });

    try {
      final res = await supabase
          .from('user_tool_permissions')
          .select('tool_name, is_blocked, has_private_access')
          .eq('user_id', userId);

      if (mounted) {
        setState(() {
          final list = res as List;
          restrictedToolsForSelectedUser = list
              .where((e) => e['is_blocked'] == true)
              .map((e) => e['tool_name'] as String)
              .toList();
          grantedPrivateAccessTools = list
              .where((e) => e['has_private_access'] == true)
              .map((e) => e['tool_name'] as String)
              .toList();
          isLoadingPermissions = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading user permissions: $e');
      if (mounted) setState(() => isLoadingPermissions = false);
    }
  }

  List<String> grantedPrivateAccessTools = [];

  Future<void> _toggleToolPermission(String toolName,
      {bool? block, bool? privateAccess}) async {
    if (selectedUserIdForTools == null) return;

    final Map<String, dynamic> update = {
      'user_id': selectedUserIdForTools,
      'tool_name': toolName,
    };
    if (block != null) update['is_blocked'] = block;
    if (privateAccess != null) update['has_private_access'] = privateAccess;

    try {
      await supabase
          .from('user_tool_permissions')
          .upsert(update, onConflict: 'user_id, tool_name');

      if (mounted) {
        setState(() {
          if (block != null) {
            if (block) {
              if (!restrictedToolsForSelectedUser.contains(toolName))
                restrictedToolsForSelectedUser.add(toolName);
            } else {
              restrictedToolsForSelectedUser.remove(toolName);
            }
          }
          if (privateAccess != null) {
            if (privateAccess) {
              if (!grantedPrivateAccessTools.contains(toolName))
                grantedPrivateAccessTools.add(toolName);
            } else {
              grantedPrivateAccessTools.remove(toolName);
            }
          }
        });
      }
    } catch (e) {
      debugPrint('Error toggling tool permission: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Error updating permission: $e'),
              backgroundColor: Colors.red),
        );
      }
    }
  }

  Widget _buildToolsTab() {
    return DefaultTabController(
      length: 2,
      child: Column(
        children: [
          TabBar(
            labelColor: Color(0xFFFFFC00),
            unselectedLabelColor: Colors.grey,
            indicatorColor: Color(0xFFFFFC00),
            tabs: [
              Tab(text: "Global Status"),
              Tab(text: "User Access"),
            ],
          ),
          Expanded(
            child: TabBarView(
              children: [
                _buildGlobalToolsTab(),
                _buildUserToolsTab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildGlobalToolsTab() {
    return isLoadingToolConfigs
        ? const Center(child: CircularProgressIndicator())
        : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: allToolNames.length,
            itemBuilder: (context, index) {
              final toolName = allToolNames[index];
              final config = allToolConfigs.firstWhere(
                  (c) => c['tool_name'] == toolName,
                  orElse: () => {
                        'tool_name': toolName,
                        'android_active': true,
                        'ios_active': true
                      });
              final androidActive = config['android_active'] ?? true;
              final iosActive = config['ios_active'] ?? true;

              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.grey[900],
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white10),
                ),
                child: ExpansionTile(
                  iconColor: Color(0xFFFFFC00),
                  collapsedIconColor: Colors.white54,
                  title: Text(toolName,
                      style: const TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold)),
                  subtitle: Text(
                    'Android: ${androidActive ? "ON" : "OFF"} | iOS: ${iosActive ? "ON" : "OFF"}',
                    style: TextStyle(
                        color: (androidActive || iosActive)
                            ? Colors.green
                            : Colors.red,
                        fontSize: 11),
                  ),
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      child: Column(
                        children: [
                          _buildGlobalToggleRow(
                              'Public Android',
                              Icons.android,
                              androidActive,
                              (v) => _toggleGlobalToolVisibility(
                                  toolName, 'android_active', v)),
                          const Divider(color: Colors.white10),
                          _buildGlobalToggleRow(
                              'Public iOS',
                              Icons.apple,
                              iosActive,
                              (v) => _toggleGlobalToolVisibility(
                                  toolName, 'ios_active', v)),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
  }

  Widget _buildGlobalToggleRow(
      String label, IconData icon, bool value, Function(bool) onChanged) {
    return Row(
      children: [
        Icon(icon, size: 18, color: value ? Colors.blue : Colors.grey),
        const SizedBox(width: 12),
        Text(label,
            style: const TextStyle(color: Colors.white70, fontSize: 13)),
        const Spacer(),
        Switch(
          activeThumbColor: Colors.blue,
          value: value,
          onChanged: onChanged,
        ),
      ],
    );
  }

  void _showUserSearchDialog() {
    String searchQuery = "";
    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(builder: (context, setDialogState) {
        final filtered = allProfiles.where((p) {
          final name = p['name']?.toString().toLowerCase() ?? "";
          final shop = p['shop_name']?.toString().toLowerCase() ?? "";
          return name.contains(searchQuery.toLowerCase()) ||
              shop.contains(searchQuery.toLowerCase());
        }).toList();

        return AlertDialog(
          backgroundColor: Colors.grey[900],
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Text('Find User', style: TextStyle(color: Colors.white)),
          content: SizedBox(
            width: double.maxFinite,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  autofocus: true,
                  onChanged: (v) => setDialogState(() => searchQuery = v),
                  style: const TextStyle(color: Colors.white),
                  decoration: InputDecoration(
                    hintText: 'Search by name...',
                    hintStyle: const TextStyle(color: Colors.grey),
                    prefixIcon: const Icon(Icons.search, color: Colors.grey),
                    filled: true,
                    fillColor: Colors.grey[850],
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none),
                  ),
                ),
                const SizedBox(height: 16),
                ConstrainedBox(
                  constraints: BoxConstraints(
                      maxHeight: MediaQuery.of(context).size.height * 0.4),
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: filtered.length,
                    itemBuilder: (context, index) {
                      final p = filtered[index];
                      return ListTile(
                        title: Text(p['name'] ?? 'Unknown',
                            style: const TextStyle(color: Colors.white)),
                        subtitle: Text(p['shop_name'] ?? '',
                            style: const TextStyle(
                                color: Colors.grey, fontSize: 12)),
                        onTap: () {
                          Navigator.pop(context);
                          _loadUserPermissions(
                              p['user_id']?.toString() ?? p['id'].toString());
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }

  Widget _buildUserToolsTab() {
    final selectedUser = selectedUserIdForTools == null
        ? null
        : allProfiles.firstWhere(
            (p) =>
                (p['user_id']?.toString() ?? p['id'].toString()) ==
                selectedUserIdForTools,
            orElse: () => {});

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: InkWell(
            onTap: _showUserSearchDialog,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey[900],
                borderRadius: BorderRadius.circular(16),
                border:
                    Border.all(color: Color(0xFFFFFC00).withValues(alpha: 0.3)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.person_search, color: Color(0xFFFFFC00)),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          selectedUser?['name'] ?? 'Select User to Manage',
                          style: const TextStyle(
                              color: Colors.white, fontWeight: FontWeight.bold),
                        ),
                        if (selectedUser != null)
                          Text(selectedUser['shop_name'] ?? 'No shop info',
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                  ),
                  const Icon(Icons.arrow_drop_down, color: Colors.white54),
                ],
              ),
            ),
          ),
        ),
        if (selectedUserIdForTools != null)
          Expanded(
            child: isLoadingPermissions
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: allToolNames.length,
                    itemBuilder: (context, index) {
                      final toolName = allToolNames[index];
                      final isBlocked =
                          restrictedToolsForSelectedUser.contains(toolName);
                      final hasPrivate =
                          grantedPrivateAccessTools.contains(toolName);

                      final config = allToolConfigs.firstWhere(
                          (c) => c['tool_name'] == toolName,
                          orElse: () => {
                                'tool_name': toolName,
                                'android_active': true,
                                'ios_active': true
                              });
                      final androidActive = config['android_active'] ?? true;
                      final iosActive = config['ios_active'] ?? true;
                      final toolIsPublic = androidActive || iosActive;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        decoration: BoxDecoration(
                          color: Colors.grey[900],
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isBlocked
                                ? Colors.red.withValues(alpha: 0.3)
                                : Colors.white10,
                          ),
                        ),
                        child: Column(
                          children: [
                            ListTile(
                              title: Text(toolName,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold)),
                              subtitle: Text(
                                toolIsPublic
                                    ? (isBlocked
                                        ? 'ACCESS BLOCKED'
                                        : 'Public Access')
                                    : (hasPrivate
                                        ? 'PRIVATE ACCESS GRANTED'
                                        : 'Access Restricted'),
                                style: TextStyle(
                                    color: (toolIsPublic && !isBlocked) ||
                                            (!toolIsPublic && hasPrivate)
                                        ? Colors.green
                                        : Colors.red,
                                    fontSize: 11,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(
                                  left: 16, right: 16, bottom: 8),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  // Block Toggle (only useful if public)
                                  Row(
                                    children: [
                                      const Text('Block',
                                          style: TextStyle(
                                              color: Colors.grey,
                                              fontSize: 12)),
                                      Switch(
                                        activeThumbColor: Colors.red,
                                        value: isBlocked,
                                        onChanged: (val) =>
                                            _toggleToolPermission(toolName,
                                                block: val),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(width: 20),
                                  // Private Access Toggle
                                  Row(
                                    children: [
                                      const Text('Private',
                                          style: TextStyle(
                                              color: Colors.grey,
                                              fontSize: 12)),
                                      Switch(
                                        activeThumbColor: Colors.blue,
                                        value: hasPrivate,
                                        onChanged: (val) =>
                                            _toggleToolPermission(toolName,
                                                privateAccess: val),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          )
        else
          const Expanded(
            child: Center(
              child: Text('Click the search button above to find a user.',
                  style: TextStyle(color: Colors.grey)),
            ),
          ),
      ],
    );
  }

  Widget _buildInsightTab() {
    return RefreshIndicator(
      onRefresh: _loadInitialData,
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text('Platform Statistics',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white70)),
          const SizedBox(height: 15),
          Row(
            children: [
              _buildStatCard('Total Users', totalUsers.toString(), Icons.group,
                  Colors.blue),
              const SizedBox(width: 15),
              _buildStatCard('Verified', verifiedUsers.toString(),
                  Icons.verified_user, Colors.green),
            ],
          ),
          const SizedBox(height: 15),
          Row(
            children: [
              _buildStatCard('Course Requests', pendingCourseAccess.toString(),
                  Icons.pending_actions, Colors.orange),
              const SizedBox(width: 15),
              _buildStatCard('Total Reports', totalReports.toString(),
                  Icons.report, Colors.red),
            ],
          ),
          const SizedBox(height: 30),
          const Text('Quick Actions',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white70)),
          const SizedBox(height: 15),
          _buildQuickActionCard(
              'Broadcast Message',
              'Send a notification to all users',
              Icons.campaign_outlined,
              Colors.blue, () {
            _tabController.animateTo(1); // Go to users
          }),
          _buildQuickActionCard(
              'Manage Subscriptions',
              'View and edit user plans',
              Icons.subscriptions_outlined,
              Colors.indigo,
              () {}),
          _buildQuickActionCard('Support Tickets', 'Resolve user complaints',
              Icons.support_agent_outlined, Colors.teal, () {
            _tabController.animateTo(3); // Go to reports
          }),
        ],
      ),
    );
  }

  Widget _buildStatCard(
      String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 10,
                offset: const Offset(0, 4))
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 12),
            Text(value,
                style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white)),
            Text(label,
                style: const TextStyle(color: Colors.grey, fontSize: 13)),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionCard(String title, String subtitle, IconData icon,
      Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey[900],
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
                color: Colors.black.withValues(alpha: 0.1),
                blurRadius: 8,
                offset: const Offset(0, 2))
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1), shape: BoxShape.circle),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                          color: Colors.white)),
                  Text(subtitle,
                      style: TextStyle(color: Colors.grey[400], fontSize: 13)),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: Colors.grey[600]),
          ],
        ),
      ),
    );
  }

  Widget _buildLangFilterChip(String langKey, String label) {
    final isSelected = _userLanguageFilter == langKey;
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        setState(() => _userLanguageFilter = langKey);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF38BDF8)
              : const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected
                ? const Color(0xFF38BDF8)
                : Colors.white24,
            width: 1,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: isSelected ? Colors.black : Colors.white,
            fontSize: 11.5,
            fontWeight: isSelected ? FontWeight.w900 : FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _buildUserTab() {
    int countMalayalam = 0;
    int countTamil = 0;
    int countHindi = 0;
    int countKannada = 0;
    int countTelugu = 0;
    int countEnglish = 0;

    for (final u in allProfiles) {
      final raw = u['native_language']?.toString().trim();
      final lang = (raw == null || raw.isEmpty)
          ? 'Malayalam'
          : PocketLanguageService.normalize(raw);
      switch (lang.toLowerCase()) {
        case 'malayalam':
          countMalayalam++;
          break;
        case 'tamil':
          countTamil++;
          break;
        case 'hindi':
          countHindi++;
          break;
        case 'kannada':
          countKannada++;
          break;
        case 'telugu':
          countTelugu++;
          break;
        case 'english':
          countEnglish++;
          break;
        default:
          countMalayalam++; // Default to Malayalam
          break;
      }
    }

    final filteredUsers = allProfiles.where((u) {
      final raw = u['native_language']?.toString().trim();
      final lang = (raw == null || raw.isEmpty)
          ? 'Malayalam'
          : PocketLanguageService.normalize(raw);
      if (_userLanguageFilter != 'All') {
        if (lang.toLowerCase() != _userLanguageFilter.toLowerCase()) {
          return false;
        }
      }
      final name = u['name']?.toString().toLowerCase() ?? "";
      final email = u['email']?.toString().toLowerCase() ?? "";
      final shop = u['shop_name']?.toString().toLowerCase() ?? "";
      final phone = u['phone_no']?.toString().toLowerCase() ?? "";
      final q = userSearchQuery.toLowerCase();
      return name.contains(q) ||
          email.contains(q) ||
          shop.contains(q) ||
          phone.contains(q);
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: TextField(
            onChanged: (v) => setState(() => userSearchQuery = v),
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Search users by name, email, or phone...',
              hintStyle: const TextStyle(color: Colors.grey),
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              filled: true,
              fillColor: Colors.grey[900],
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none),
            ),
          ),
        ),

        // 📊 Total Users & Claimed Summary Strip
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 6),
          child: Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: Colors.blue.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(color: Colors.blue.withValues(alpha: 0.45)),
                ),
                child: Text(
                  '👥 Total Users: ${totalUsers > 0 ? totalUsers : allProfiles.length}',
                  style: const TextStyle(
                    color: Colors.lightBlueAccent,
                    fontSize: 11.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: const Color(0xFF10B981).withValues(alpha: 0.45)),
                ),
                child: Text(
                  '✅ Claimed: ${allProfiles.length}',
                  style: const TextStyle(
                    color: Color(0xFF6EE7B7),
                    fontSize: 11.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),

        // 🌐 Language & Demographic Filter Chips
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Row(
            children: [
              _buildLangFilterChip('All', 'All (${allProfiles.length})'),
              const SizedBox(width: 6),
              _buildLangFilterChip(
                  'Malayalam', '🌴 Malayalam ($countMalayalam)'),
              const SizedBox(width: 6),
              _buildLangFilterChip('Tamil', '🦚 Tamil ($countTamil)'),
              const SizedBox(width: 6),
              _buildLangFilterChip('Hindi', '🪷 Hindi ($countHindi)'),
              const SizedBox(width: 6),
              _buildLangFilterChip('Kannada', '🌸 Kannada ($countKannada)'),
              const SizedBox(width: 6),
              _buildLangFilterChip('Telugu', '🌺 Telugu ($countTelugu)'),
              const SizedBox(width: 6),
              _buildLangFilterChip('English', '🌐 English ($countEnglish)'),
            ],
          ),
        ),

        // 📊 Demographic Analytics Banner for Targeted Marketing
        if (allProfiles.isNotEmpty)
          Container(
            margin: const EdgeInsets.fromLTRB(16, 6, 16, 8),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B).withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                  color: const Color(0xFF38BDF8).withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                const Text('📊', style: TextStyle(fontSize: 14)),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Marketing Demographics: 🌴 ${(countMalayalam * 100 / allProfiles.length).toStringAsFixed(0)}% Malayalam • 🦚 ${(countTamil * 100 / allProfiles.length).toStringAsFixed(0)}% Tamil • 🪷 ${(countHindi * 100 / allProfiles.length).toStringAsFixed(0)}% Hindi • 🌸 ${(countKannada * 100 / allProfiles.length).toStringAsFixed(0)}% Kannada • 🌺 ${(countTelugu * 100 / allProfiles.length).toStringAsFixed(0)}% Telugu',
                    style: const TextStyle(
                      color: Color(0xFFBAE6FD),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: _loadProfiles,
            child: isLoadingUsers
                ? const Center(child: CircularProgressIndicator())
                : ListView.builder(
                    itemCount: filteredUsers.length,
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemBuilder: (context, index) {
                      final user = filteredUsers[index];
                      final isVerified = user['verified'] == true;
                      final isVip = user['is_vip'] == true ||
                          user['is_premium'] == true ||
                          user['is_subscribed'] == true ||
                          user['subscription_tier'] == 'vip_gold';

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey[900],
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isVip
                                ? const Color(0xFFFFD700).withValues(alpha: 0.6)
                                : Colors.white10,
                            width: isVip ? 1.4 : 1.0,
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                CircleAvatar(
                                  radius: 24,
                                  backgroundImage:
                                      (user['profile_image_url'] != null)
                                          ? CachedNetworkImageProvider(
                                              user['profile_image_url'])
                                          : null,
                                  backgroundColor: isVip
                                      ? const Color(0xFFFFD700)
                                          .withValues(alpha: 0.2)
                                      : Colors.blue[100],
                                  child: (user['profile_image_url'] == null)
                                      ? Text(user['name']?[0] ?? "?",
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            color: isVip
                                                ? const Color(0xFFFFD700)
                                                : Colors.black,
                                          ))
                                      : null,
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
                                              user['name'] ?? 'Unknown User',
                                              style: const TextStyle(
                                                fontWeight: FontWeight.bold,
                                                color: Colors.white,
                                                fontSize: 15,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          if (isVerified) ...[
                                            const SizedBox(width: 5),
                                            const Icon(Icons.verified,
                                                color: Color(0xFF38BDF8),
                                                size: 16),
                                          ],
                                        ],
                                      ),
                                      const SizedBox(height: 3),
                                      // Email
                                      Row(
                                        children: [
                                          const Icon(Icons.email_outlined,
                                              size: 12, color: Colors.white60),
                                          const SizedBox(width: 4),
                                          Expanded(
                                            child: Text(
                                              (user['email'] != null &&
                                                      user['email']
                                                          .toString()
                                                          .isNotEmpty)
                                                  ? user['email'].toString()
                                                  : 'No email registered',
                                              style: const TextStyle(
                                                  fontSize: 11.5,
                                                  color: Colors.white70),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 2),
                                      // DOB (Date + Age) & Phone
                                      Row(
                                        children: [
                                          const Icon(Icons.cake_outlined,
                                              size: 12,
                                              color: Color(0xFFFFD700)),
                                          const SizedBox(width: 4),
                                          Builder(
                                            builder: (_) {
                                              final d = int.tryParse(user['day']?.toString() ?? '');
                                              final m = int.tryParse(user['month']?.toString() ?? '');
                                              final y = int.tryParse(user['year']?.toString() ?? '');
                                              String dobText = 'Not set';
                                              if (d != null && m != null && y != null && y > 1900) {
                                                final now = DateTime.now();
                                                int age = now.year - y;
                                                if (now.month < m || (now.month == m && now.day < d)) {
                                                  age--;
                                                }
                                                dobText =
                                                    '${d.toString().padLeft(2, '0')}/${m.toString().padLeft(2, '0')}/$y ($age yrs)';
                                              }
                                              return Text(
                                                dobText,
                                                style: const TextStyle(
                                                    fontSize: 11,
                                                    color: Color(0xFFFFD700),
                                                    fontWeight: FontWeight.w600),
                                              );
                                            },
                                          ),
                                          if (user['phone_no'] != null &&
                                              user['phone_no']
                                                  .toString()
                                                  .isNotEmpty) ...[
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: Text(
                                                '• ${user['phone_no']}',
                                                style: const TextStyle(
                                                    fontSize: 11,
                                                    color: Colors.white60),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        children: [
                                          // 🌐 User Native Language Tag (Language name only)
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 6, vertical: 2),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFF10B981)
                                                  .withValues(alpha: 0.2),
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                              border: Border.all(
                                                  color: const Color(0xFF10B981)
                                                      .withValues(alpha: 0.5),
                                                  width: 0.8),
                                            ),
                                            child: Text(
                                              (user['native_language'] != null &&
                                                      user['native_language']
                                                          .toString()
                                                          .trim()
                                                          .isNotEmpty)
                                                  ? user['native_language']
                                                      .toString()
                                                      .trim()
                                                  : 'Malayalam',
                                              style: const TextStyle(
                                                color: Color(0xFF6EE7B7),
                                                fontSize: 10.5,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          if (user['created_at'] != null) ...[
                                            const SizedBox(width: 6),
                                            Text(
                                              user['created_at']
                                                  .toString()
                                                  .split('T')
                                                  .first,
                                              style: const TextStyle(
                                                  fontSize: 10.5,
                                                  color: Colors.white38),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                if (isVip)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFD700)
                                          .withValues(alpha: 0.18),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                          color: const Color(0xFFFFD700),
                                          width: 1.0),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: const [
                                        Text('👑',
                                            style: TextStyle(fontSize: 11)),
                                        SizedBox(width: 3),
                                        Text(
                                          'VIP GOLD',
                                          style: TextStyle(
                                            color: Color(0xFFFFD700),
                                            fontSize: 10,
                                            fontWeight: FontWeight.bold,
                                            letterSpacing: 0.5,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                              ],
                            ),
                            const Divider(color: Colors.white10, height: 18),
                            // Action Controls: VIP Toggle & Verified Toggle
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // 👑 Manual VIP Switch
                                Row(
                                  children: [
                                    const Text('👑 VIP Pass',
                                        style: TextStyle(
                                          color: Color(0xFFFFD700),
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12.5,
                                        )),
                                    const SizedBox(width: 4),
                                    Switch(
                                      value: isVip,
                                      activeColor: const Color(0xFFFFD700),
                                      activeTrackColor: const Color(0xFFFFD700)
                                          .withValues(alpha: 0.4),
                                      onChanged: (val) =>
                                          _toggleUserVip(user, isVip),
                                    ),
                                  ],
                                ),

                                // 🛡️ Verified Switch
                                Row(
                                  children: [
                                    const Text('Verified',
                                        style: TextStyle(
                                            color: Colors.white70,
                                            fontSize: 12)),
                                    const SizedBox(width: 4),
                                    Switch(
                                      value: isVerified,
                                      activeColor: const Color(0xFF38BDF8),
                                      onChanged: (val) =>
                                          _toggleUserVerification(
                                              user, isVerified),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ),
      ],
    );
  }

  Widget _buildRequestsTab() {
    return RefreshIndicator(
      onRefresh: _loadPendingAccess,
      child: isLoadingAccess
          ? const Center(child: CircularProgressIndicator())
          : (pendingAccessList.isEmpty)
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.done_all, size: 64, color: Colors.grey[400]),
                      const SizedBox(height: 16),
                      const Text('All clear!',
                          style: TextStyle(color: Colors.grey, fontSize: 16)),
                      const Text('No pending requests currently.',
                          style: TextStyle(color: Colors.grey, fontSize: 14)),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: pendingAccessList.length,
                  itemBuilder: (context, index) {
                    final req = pendingAccessList[index];
                    final profile = req['profile'] ?? {};
                    final course = req['courses'] ?? {};
                    final date = DateTime.tryParse(
                            req['created_at']?.toString() ?? '') ??
                        DateTime.now();
                    final targetUid = (profile['id'] ??
                            profile['user_id'] ??
                            req['user_id'] ??
                            '')
                        .toString();
                    final citizenPlanet =
                        (profile['country'] ?? 'Earth').toString();
                    final citizenDay =
                        profile['day'] ?? profile['learning_day'] ?? 1;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: Colors.white.withValues(alpha: 0.08)),
                        boxShadow: [
                          BoxShadow(
                              color: Colors.black.withValues(alpha: 0.2),
                              blurRadius: 10,
                              offset: const Offset(0, 4))
                        ],
                      ),
                      child: Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                      color:
                                          Colors.orange.withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(12)),
                                  child: const Icon(Icons.school,
                                      color: Colors.orange, size: 24),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(course['title'] ?? 'Unknown Course',
                                          style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 16,
                                              color: Colors.white)),
                                      const SizedBox(height: 3),
                                      Row(
                                        children: [
                                          Text(
                                              'Request by: ${profile['name'] ?? "User"}',
                                              style: TextStyle(
                                                  color: Colors.grey[300],
                                                  fontSize: 13,
                                                  fontWeight: FontWeight.w600)),
                                          const SizedBox(width: 6),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 6, vertical: 1.5),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFF38BDF8)
                                                  .withValues(alpha: 0.15),
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                            ),
                                            child: Text(
                                              '🪐 $citizenPlanet • Day $citizenDay',
                                              style: const TextStyle(
                                                  color: Color(0xFF38BDF8),
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                Text('${date.day}/${date.month}',
                                    style: const TextStyle(
                                        color: Colors.grey, fontSize: 12)),
                              ],
                            ),
                          ),
                          Divider(
                              height: 1,
                              color: Colors.white.withValues(alpha: 0.1)),
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                            child: Row(
                              children: [
                                Icon(Icons.phone_android,
                                    size: 14, color: Colors.grey[400]),
                                const SizedBox(width: 4),
                                Text(profile['phone_no'] ?? "No Phone",
                                    style: TextStyle(
                                        color: Colors.grey[400], fontSize: 12)),
                                if (targetUid.isNotEmpty) ...[
                                  const SizedBox(width: 8),
                                  ElevatedButton.icon(
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => VerfiedSwitchPage(
                                              userId: targetUid),
                                        ),
                                      );
                                    },
                                    icon: const Icon(
                                        Icons.person_search_rounded,
                                        size: 13,
                                        color: Colors.black),
                                    label: const Text(
                                      'Inspect',
                                      style: TextStyle(
                                          color: Colors.black,
                                          fontSize: 10.5,
                                          fontWeight: FontWeight.bold),
                                    ),
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFFFD700),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 4),
                                      minimumSize: Size.zero,
                                      tapTargetSize:
                                          MaterialTapTargetSize.shrinkWrap,
                                    ),
                                  ),
                                ],
                                const Spacer(),
                                ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.green,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8)),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 18, vertical: 8),
                                  ),
                                  onPressed: () =>
                                      _approveCourseAccess(req['id']),
                                  child: const Text('Grant Access',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold)),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
    );
  }

  Widget _buildReportsTab() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          color: const Color(0xFF0F172A),
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _selectedReportsSubTab = 0),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: _selectedReportsSubTab == 0
                          ? const Color(0xFFFFFC00)
                          : Colors.white10,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        'General Reports (${reportsList.length})',
                        style: GoogleFonts.outfit(
                          color: _selectedReportsSubTab == 0
                              ? Colors.black
                              : Colors.white70,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.5,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _selectedReportsSubTab = 1),
                  child: Container(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    decoration: BoxDecoration(
                      color: _selectedReportsSubTab == 1
                          ? const Color(0xFFDC2626)
                          : Colors.white10,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: pendingDefenseReports > 0
                            ? Colors.redAccent
                            : Colors.transparent,
                        width: 1,
                      ),
                    ),
                    child: Center(
                      child: Text(
                        '🏛️ Presidential Court ($pendingDefenseReports)',
                        style: GoogleFonts.outfit(
                          color: _selectedReportsSubTab == 1
                              ? Colors.white
                              : Colors.white70,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.5,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: _selectedReportsSubTab == 0
              ? _buildGeneralReportsList()
              : _buildPresidentialCourtSubTab(),
        ),
      ],
    );
  }

  Widget _buildGeneralReportsList() {
    return RefreshIndicator(
      onRefresh: _loadReports,
      child: isLoadingReports
          ? const Center(child: CircularProgressIndicator())
          : (reportsList.isEmpty)
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.check_circle_outline,
                          size: 64, color: Colors.grey[600]),
                      const SizedBox(height: 16),
                      Text(
                        'No Citizen Reports Found',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'Citadel and content reports will appear here.',
                        style: TextStyle(color: Colors.white54, fontSize: 12),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: reportsList.length,
                  itemBuilder: (context, index) {
                    final report = reportsList[index];
                    final status = (report['status'] ?? 'pending')
                        .toString()
                        .toLowerCase();
                    final type = report['report_type'] ?? 'other';
                    final contentType = report['content_type'] ?? 'content';
                    final contentId = report['content_id']?.toString() ?? '';
                    final date = DateTime.tryParse(
                            report['created_at']?.toString() ?? '') ??
                        DateTime.now();
                    final reporterId = report['reporter_id']?.toString() ?? '';

                    final reporterProf = allProfiles.firstWhere(
                      (p) =>
                          p['id']?.toString() == reporterId ||
                          p['user_id']?.toString() == reporterId,
                      orElse: () => <String, dynamic>{},
                    );
                    final rawName = reporterProf['name'] ??
                        reporterProf['display_name'] ??
                        reporterProf['username'];
                    final reporterName = (rawName != null &&
                            rawName.toString().trim().isNotEmpty)
                        ? rawName.toString().trim()
                        : (reporterId.isNotEmpty
                            ? ContactsNameService().getDisplayName(
                                userId: reporterId,
                                fallbackName:
                                    'Citizen ${reporterId.length > 6 ? reporterId.substring(0, 6) : reporterId}',
                              )
                            : 'Anonymous Citizen');
                    final reporterPlanet =
                        (reporterProf['country'] ?? 'Earth').toString();
                    final reporterDay = reporterProf['day'] ??
                        reporterProf['learning_day'] ??
                        1;
                    final reporterBio = reporterProf['bio']?.toString() ?? '';
                    final reporterPlot =
                        reporterBio.contains('Plot') ? reporterBio : '';
                    final reporterAvatar = reporterProf['profile_pic'] ??
                        reporterProf['image'] ??
                        reporterProf['profile_image_url'];

                    final isPending = status == 'pending';
                    final isResolved = status == 'resolved';

                    return Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isPending
                              ? const Color(0xFFFF9100).withValues(alpha: 0.6)
                              : isResolved
                                  ? Colors.green.withValues(alpha: 0.4)
                                  : Colors.white12,
                          width: isPending ? 1.5 : 1,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.25),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: ExpansionTile(
                        tilePadding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 6),
                        leading: CircleAvatar(
                          radius: 20,
                          backgroundColor: const Color(0xFF334155),
                          backgroundImage: (reporterAvatar != null &&
                                  reporterAvatar.toString().startsWith('http'))
                              ? CachedNetworkImageProvider(
                                  reporterAvatar.toString())
                              : null,
                          child: (reporterAvatar == null ||
                                  !reporterAvatar.toString().startsWith('http'))
                              ? Text(
                                  reporterName.isNotEmpty
                                      ? reporterName[0].toUpperCase()
                                      : '?',
                                  style: const TextStyle(
                                      color: Color(0xFFFFD700),
                                      fontWeight: FontWeight.bold),
                                )
                              : null,
                        ),
                        title: Row(
                          children: [
                            Expanded(
                              child: Text(
                                reporterName,
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14.5,
                                  color: Colors.white,
                                ),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 7, vertical: 2),
                              decoration: BoxDecoration(
                                color: isResolved
                                    ? Colors.green.withValues(alpha: 0.2)
                                    : isPending
                                        ? Colors.orange.withValues(alpha: 0.2)
                                        : Colors.grey.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  color: isResolved
                                      ? Colors.green
                                      : isPending
                                          ? Colors.orange
                                          : Colors.grey,
                                  width: 0.8,
                                ),
                              ),
                              child: Text(
                                status.toUpperCase(),
                                style: TextStyle(
                                  color: isResolved
                                      ? Colors.green
                                      : isPending
                                          ? Colors.orange
                                          : Colors.grey,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        subtitle: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Wrap(
                            spacing: 6,
                            runSpacing: 4,
                            children: [
                              Text(
                                '🪐 $reporterPlanet',
                                style: const TextStyle(
                                    color: Color(0xFF38BDF8),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600),
                              ),
                              Text(
                                '• Day $reporterDay',
                                style: const TextStyle(
                                    color: Colors.white60, fontSize: 11),
                              ),
                              if (reporterPlot.isNotEmpty)
                                Text(
                                  '• $reporterPlot',
                                  style: const TextStyle(
                                      color: Color(0xFFFFD700), fontSize: 11),
                                ),
                              Text(
                                '• ${date.day}/${date.month} ${date.hour}:${date.minute.toString().padLeft(2, '0')}',
                                style: const TextStyle(
                                    color: Colors.white38, fontSize: 11),
                              ),
                            ],
                          ),
                        ),
                        children: [
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Divider(
                                    color: Colors.white12, height: 16),

                                // Reporter Identification Strip
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF0F172A),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: Colors.white10),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(Icons.badge_rounded,
                                              size: 14,
                                              color: Color(0xFFFFD700)),
                                          const SizedBox(width: 6),
                                          const Text(
                                            'Citizen Details:',
                                            style: TextStyle(
                                                color: Color(0xFFFFD700),
                                                fontSize: 11,
                                                fontWeight: FontWeight.bold),
                                          ),
                                          const Spacer(),
                                          if (reporterId.isNotEmpty)
                                            ElevatedButton.icon(
                                              onPressed: () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (_) =>
                                                        VerfiedSwitchPage(
                                                            userId: reporterId),
                                                  ),
                                                );
                                              },
                                              icon: const Icon(
                                                  Icons.person_search_rounded,
                                                  size: 13,
                                                  color: Colors.black),
                                              label: const Text(
                                                'Inspect Profile',
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 10.5,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                              style: ElevatedButton.styleFrom(
                                                backgroundColor:
                                                    const Color(0xFFFFD700),
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        horizontal: 8,
                                                        vertical: 4),
                                                minimumSize: Size.zero,
                                                tapTargetSize:
                                                    MaterialTapTargetSize
                                                        .shrinkWrap,
                                              ),
                                            ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Row(
                                        children: [
                                          Text(
                                            'Citizen ID: ${reporterId.length > 14 ? "${reporterId.substring(0, 14)}..." : reporterId}',
                                            style: const TextStyle(
                                                color: Colors.white54,
                                                fontSize: 11),
                                          ),
                                          if (reporterId.isNotEmpty)
                                            InkWell(
                                              onTap: () {
                                                Clipboard.setData(ClipboardData(
                                                    text: reporterId));
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  const SnackBar(
                                                      content: Text(
                                                          'Citizen ID copied! 📋'),
                                                      duration: Duration(
                                                          milliseconds: 900)),
                                                );
                                              },
                                              child: const Padding(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 4),
                                                child: Icon(Icons.copy_rounded,
                                                    color: Colors.white38,
                                                    size: 12),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 10),

                                // Target Item Strip
                                Container(
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF0F172A),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(color: Colors.white10),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(
                                              Icons.report_problem_rounded,
                                              size: 14,
                                              color: Color(0xFFEF4444)),
                                          const SizedBox(width: 6),
                                          Text(
                                            'Reported ${contentType.toString().toUpperCase()} • Type: ${type.toString().toUpperCase()}',
                                            style: const TextStyle(
                                                color: Color(0xFFF87171),
                                                fontSize: 11,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ],
                                      ),
                                      if (contentId.isNotEmpty) ...[
                                        const SizedBox(height: 4),
                                        Row(
                                          children: [
                                            Text(
                                              'Content ID: ${contentId.length > 14 ? "${contentId.substring(0, 14)}..." : contentId}',
                                              style: const TextStyle(
                                                  color: Colors.white54,
                                                  fontSize: 11),
                                            ),
                                            InkWell(
                                              onTap: () {
                                                Clipboard.setData(ClipboardData(
                                                    text: contentId));
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  const SnackBar(
                                                      content: Text(
                                                          'Content ID copied! 📋'),
                                                      duration: Duration(
                                                          milliseconds: 900)),
                                                );
                                              },
                                              child: const Padding(
                                                padding: EdgeInsets.symmetric(
                                                    horizontal: 4),
                                                child: Icon(Icons.copy_rounded,
                                                    color: Colors.white38,
                                                    size: 12),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 10),

                                // Description
                                const Text(
                                  'Description / Evidence:',
                                  style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                      fontSize: 12),
                                ),
                                const SizedBox(height: 4),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    color: Colors.black38,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Text(
                                    report['description'] ??
                                        'No description provided.',
                                    style: const TextStyle(
                                        color: Colors.white70, fontSize: 12.5),
                                  ),
                                ),

                                const SizedBox(height: 12),
                                if (status == 'pending' || status == 'reviewed')
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      TextButton.icon(
                                        onPressed: () => _updateReportStatus(
                                            report['id'], 'dismissed'),
                                        icon: const Icon(Icons.close_rounded,
                                            size: 14, color: Colors.grey),
                                        label: const Text('Dismiss',
                                            style: TextStyle(
                                                color: Colors.grey,
                                                fontSize: 12)),
                                      ),
                                      const SizedBox(width: 8),
                                      ElevatedButton.icon(
                                        onPressed: () => _updateReportStatus(
                                            report['id'], 'resolved'),
                                        icon: const Icon(
                                            Icons.check_circle_rounded,
                                            size: 14,
                                            color: Colors.white),
                                        label: const Text('Mark Resolved',
                                            style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 12,
                                                fontWeight: FontWeight.bold)),
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.blueAccent,
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 14, vertical: 8),
                                          shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(8)),
                                        ),
                                      ),
                                    ],
                                  ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
    );
  }

  Widget _buildPresidentialCourtSubTab() {
    return RefreshIndicator(
      onRefresh: _loadReports,
      child: _isLoadingDefenseReports
          ? const Center(child: CircularProgressIndicator())
          : _defenseReportsList.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('⚖️', style: TextStyle(fontSize: 48)),
                      const SizedBox(height: 12),
                      Text(
                        'Presidential Supreme Court is in recess',
                        style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      const Text(
                        'No defense trap violations reported by citadel raiders.',
                        style: TextStyle(color: Colors.white54, fontSize: 12),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.all(16),
                  itemCount: _defenseReportsList.length,
                  itemBuilder: (context, index) {
                    final report = _defenseReportsList[index];
                    final isPending = report.status == 'pending';
                    final isPenalized = report.status == 'penalized';
                    final isBanned = report.status == 'banned';

                    Color statusColor = Colors.orange;
                    if (isPenalized) statusColor = Colors.redAccent;
                    if (isBanned) statusColor = Colors.purpleAccent;
                    if (report.status == 'dismissed') statusColor = Colors.grey;

                    return Container(
                      margin: const EdgeInsets.only(bottom: 14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isPending
                              ? Colors.redAccent.withValues(alpha: 0.6)
                              : Colors.white12,
                          width: isPending ? 1.5 : 1,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: statusColor.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(color: statusColor),
                                  ),
                                  child: Text(
                                    '${report.status.toUpperCase()} ⚖️',
                                    style: TextStyle(
                                        color: statusColor,
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  '${report.reportedAt.day}/${report.reportedAt.month} ${report.reportedAt.hour}:${report.reportedAt.minute.toString().padLeft(2, '0')}',
                                  style: const TextStyle(
                                      color: Colors.white38, fontSize: 11),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'Target Citadel: ${report.houseOwnerName}',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              'House ID: ${report.houseId} • Reported by: ${report.reporterName}',
                              style: const TextStyle(
                                  color: Colors.white54, fontSize: 11),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: const Color(0xFF0F172A),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(color: Colors.white12),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      const Icon(Icons.shield_outlined,
                                          size: 14, color: Color(0xFF38BDF8)),
                                      const SizedBox(width: 6),
                                      Text(
                                        'Violation: ${report.reason.toUpperCase()}',
                                        style: const TextStyle(
                                            color: Color(0xFF38BDF8),
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'Q: ${report.questionText}',
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w600),
                                  ),
                                  const SizedBox(height: 6),
                                  ...List.generate(report.options.length,
                                      (optIdx) {
                                    final isKey = optIdx == report.correctIndex;
                                    return Padding(
                                      padding: const EdgeInsets.only(bottom: 2),
                                      child: Text(
                                        '${String.fromCharCode(65 + optIdx)}. ${report.options[optIdx]} ${isKey ? "👈 (Marked Key)" : ""}',
                                        style: TextStyle(
                                          color: isKey
                                              ? const Color(0xFFF87171)
                                              : Colors.white60,
                                          fontSize: 11,
                                          fontWeight: isKey
                                              ? FontWeight.bold
                                              : FontWeight.normal,
                                        ),
                                      ),
                                    );
                                  }),
                                ],
                              ),
                            ),
                            Builder(
                              builder: (context) {
                                final aiVerdict = PocketFortressDefenseService
                                    .validateQuestion(
                                  report.questionText,
                                  report.options,
                                  report.correctIndex,
                                );
                                return Container(
                                  margin: const EdgeInsets.only(top: 8),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: aiVerdict.isApproved
                                        ? const Color(0xFF10B981)
                                            .withValues(alpha: 0.15)
                                        : (aiVerdict.isBanThreat
                                            ? Colors.redAccent
                                                .withValues(alpha: 0.2)
                                            : Colors.amber
                                                .withValues(alpha: 0.2)),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                      color: aiVerdict.isApproved
                                          ? const Color(0xFF10B981)
                                          : (aiVerdict.isBanThreat
                                              ? Colors.redAccent
                                              : Colors.amber),
                                      width: 0.8,
                                    ),
                                  ),
                                  child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(aiVerdict.sealIcon,
                                          style: const TextStyle(fontSize: 14)),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              '🤖 AI SCAN: ${aiVerdict.title}',
                                              style: TextStyle(
                                                color: aiVerdict.isApproved
                                                    ? const Color(0xFF34D399)
                                                    : (aiVerdict.isBanThreat
                                                        ? Colors.redAccent
                                                        : Colors.amber),
                                                fontSize: 10.5,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            Text(
                                              aiVerdict.feedback,
                                              style: const TextStyle(
                                                  color: Colors.white70,
                                                  fontSize: 10.5),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                );
                              },
                            ),
                            if (report.details.isNotEmpty) ...[
                              const SizedBox(height: 6),
                              Text(
                                'Note: ${report.details}',
                                style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 11.5,
                                    fontStyle: FontStyle.italic),
                              ),
                            ],
                            if (isPending) ...[
                              const SizedBox(height: 12),
                              const Divider(color: Colors.white12, height: 1),
                              const SizedBox(height: 10),
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: [
                                  ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFDC2626),
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 8),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(8)),
                                    ),
                                    icon: const Icon(Icons.gavel_rounded,
                                        size: 16),
                                    label: const Text('Deduct Score 📉',
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold)),
                                    onPressed: () =>
                                        _showSanctionScoreDialog(report),
                                  ),
                                  ElevatedButton.icon(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFF7F1D1D),
                                      foregroundColor: Colors.white,
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 8),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(8)),
                                    ),
                                    icon: const Icon(Icons.restart_alt_rounded,
                                        size: 16),
                                    label: const Text('Wipe to Level 1 ⚡',
                                        style: TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold)),
                                    onPressed: () =>
                                        _confirmResetToLevelOne(report),
                                  ),
                                  OutlinedButton(
                                    style: OutlinedButton.styleFrom(
                                      foregroundColor: Colors.white60,
                                      side: const BorderSide(
                                          color: Colors.white24),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 12, vertical: 8),
                                      shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(8)),
                                    ),
                                    onPressed: () async {
                                      await PocketFortressDefenseService
                                          .dismissReport(report.reportId);
                                      _loadReports();
                                      if (mounted) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                              content:
                                                  Text('Report dismissed.')),
                                        );
                                      }
                                    },
                                    child: const Text('Dismiss',
                                        style: TextStyle(fontSize: 12)),
                                  ),
                                ],
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }

  void _showSanctionScoreDialog(DefenseQuestionReport report) {
    int selectedDeduction = 200;
    final textCtrl = TextEditingController(text: '200');

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlgState) => AlertDialog(
          backgroundColor: const Color(0xFF0F172A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Colors.redAccent),
          ),
          title: Row(
            children: const [
              Text('⚖️', style: TextStyle(fontSize: 22)),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Presidential Score Sanction',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Defender: ${report.houseOwnerName}\nDeducting Pocket Score automatically recalibrates their level and demotes their citadel appearance.',
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
              const SizedBox(height: 14),
              Wrap(
                spacing: 8,
                children: [100, 200, 500].map((val) {
                  final isSel = selectedDeduction == val;
                  return ChoiceChip(
                    label: Text('-$val PTS'),
                    selected: isSel,
                    selectedColor: const Color(0xFFDC2626),
                    backgroundColor: Colors.white10,
                    labelStyle: TextStyle(
                      color: isSel ? Colors.white : Colors.white70,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                    onSelected: (selected) {
                      if (selected) {
                        setDlgState(() {
                          selectedDeduction = val;
                          textCtrl.text = val.toString();
                        });
                      }
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: textCtrl,
                keyboardType: TextInputType.number,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  labelText: 'Custom Score Deduction',
                  labelStyle: const TextStyle(color: Colors.white60),
                  filled: true,
                  fillColor: const Color(0xFF1E293B),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onChanged: (val) {
                  final parsed = int.tryParse(val);
                  if (parsed != null) {
                    setDlgState(() => selectedDeduction = parsed);
                  }
                },
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child:
                  const Text('Cancel', style: TextStyle(color: Colors.white60)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFDC2626)),
              onPressed: () async {
                Navigator.pop(ctx);
                final res = await PocketFortressDefenseService
                    .executePresidentialSanction(
                  reportId: report.reportId,
                  houseId: report.houseId,
                  scoreDeduction: selectedDeduction,
                  verdictNote:
                      'Penalized -$selectedDeduction Pocket Score by Presidential Court.',
                );
                _loadReports();
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        '⚖️ Decreed! Demoted defender from Level ${res['previousLevel']} to Level ${res['newLevel']} (Score: ${res['newScore']}).',
                      ),
                      backgroundColor: const Color(0xFFDC2626),
                    ),
                  );
                }
              },
              child: const Text('Execute Sanction ⚖️',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmResetToLevelOne(DefenseQuestionReport report) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0F172A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Colors.redAccent),
        ),
        title: Row(
          children: const [
            Text('🚨', style: TextStyle(fontSize: 22)),
            SizedBox(width: 8),
            Text('Level 1 Demotion Decree',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.bold)),
          ],
        ),
        content: Text(
          'Are you sure you want to reset ${report.houseOwnerName}\'s Pocket Score to 0 and completely demote their citadel to Level 1?\n\nThis wipes all defensive progression.',
          style: const TextStyle(color: Colors.white70, fontSize: 12.5),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white60)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF7F1D1D)),
            onPressed: () async {
              Navigator.pop(ctx);
              await PocketFortressDefenseService.executePresidentialSanction(
                reportId: report.reportId,
                houseId: report.houseId,
                resetToZero: true,
                verdictNote:
                    'Supreme Presidential Wipeout: Reset to 0 score and demoted to Level 1.',
              );
              _loadReports();
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                        '⚡ Decreed! ${report.houseOwnerName} was wiped to 0 score and demoted to Level 1.'),
                    backgroundColor: const Color(0xFF7F1D1D),
                  ),
                );
              }
            },
            child: const Text('Wipe to Level 1 ⚡',
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildAuthTab() {
    final filteredUsers = allUsers.where((u) {
      final name = u['name']?.toString().toLowerCase() ?? "";
      final email = u['email']?.toString().toLowerCase() ?? "";
      return name.contains(authSearchQuery.toLowerCase()) ||
          email.contains(authSearchQuery.toLowerCase());
    }).toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            onChanged: (v) => setState(() => authSearchQuery = v),
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Search by name or email...',
              hintStyle: const TextStyle(color: Colors.grey),
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
              filled: true,
              fillColor: Colors.grey[900],
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none),
            ),
          ),
        ),
        Expanded(
          child: RefreshIndicator(
            onRefresh: _loadUsersAuth,
            child: isLoadingAuth
                ? const Center(child: CircularProgressIndicator())
                : (filteredUsers.isEmpty)
                    ? const Center(
                        child: Text('No auth data found.',
                            style: TextStyle(color: Colors.grey)))
                    : ListView.builder(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        itemCount: filteredUsers.length,
                        itemBuilder: (context, index) {
                          final user = filteredUsers[index];
                          final email = user['email'] ?? "No Email";
                          final password = user['password'] ?? "";
                          return Container(
                            margin: const EdgeInsets.only(bottom: 12),
                            decoration: BoxDecoration(
                              color: Colors.grey[900],
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(color: Colors.white10),
                            ),
                            child: ListTile(
                              contentPadding: const EdgeInsets.all(12),
                              title: Text(user['name'] ?? 'Unknown',
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold)),
                              subtitle: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const SizedBox(height: 8),
                                  // Email Row
                                  Row(
                                    children: [
                                      const Icon(Icons.email_outlined,
                                          size: 14, color: Colors.grey),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(email,
                                            style: const TextStyle(
                                                color: Colors.white70,
                                                fontSize: 13)),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.copy_rounded,
                                            size: 18, color: Colors.blue),
                                        onPressed: () {
                                          Clipboard.setData(
                                              ClipboardData(text: email));
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                                content: Text('Email copied!'),
                                                duration: Duration(seconds: 1)),
                                          );
                                        },
                                        tooltip: 'Copy Email',
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  // Password Row
                                  Row(
                                    children: [
                                      const Icon(Icons.lock_outline,
                                          size: 14, color: Colors.grey),
                                      const SizedBox(width: 8),
                                      const Expanded(
                                        child: Text('••••••••',
                                            style: TextStyle(
                                                color: Colors.white70,
                                                fontSize: 13,
                                                letterSpacing: 2)),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.content_copy,
                                            size: 18, color: Color(0xFFFFFC00)),
                                        onPressed: () {
                                          Clipboard.setData(
                                              ClipboardData(text: password));
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                                content:
                                                    Text('Password copied!'),
                                                duration: Duration(seconds: 1)),
                                          );
                                        },
                                        tooltip: 'Copy Password',
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              leading: CircleAvatar(
                                backgroundColor:
                                    Color(0xFFFFFC00).withValues(alpha: 0.1),
                                child: const Icon(Icons.lock_person,
                                    color: Color(0xFFFFFC00)),
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ),
      ],
    );
  }

  Widget _buildUpdateTab() {
    if (isLoadingUpdate) {
      return const Center(child: CircularProgressIndicator());
    }

    final isIosSelected = _releasePlatformFilter == 'ios';
    final currentPlatform = isIosSelected ? 'ios' : 'android';
    final activeRelease = isIosSelected ? _activeIosRelease : _activeAndroidRelease;

    // Filter releases for the selected platform
    final platformReleases = _allReleases.where((r) {
      if (r.platform.toLowerCase() != currentPlatform) {
        return false;
      }
      if (_releaseStatusFilter == 'active' && !r.isActiveProduction) {
        return false;
      }
      if (_releaseStatusFilter == 'testing' &&
          (r.isActiveProduction || r.buildType.toLowerCase() == 'production')) {
        return false;
      }
      if (_releaseStatusFilter == 'production' &&
          r.buildType.toLowerCase() != 'production') {
        return false;
      }
      if (_releaseSearchQuery.isNotEmpty) {
        final q = _releaseSearchQuery.toLowerCase();
        final match = r.version.toLowerCase().contains(q) ||
            r.buildNumber.toString().contains(q) ||
            r.releaseTitle.toLowerCase().contains(q) ||
            r.releaseNotes.toLowerCase().contains(q);
        if (!match) return false;
      }
      return true;
    }).toList()
      ..sort((a, b) => b.buildNumber.compareTo(a.buildNumber));

    final androidCount = _allReleases.where((r) => r.platform.toLowerCase() == 'android').length;
    final iosCount = _allReleases.where((r) => r.platform.toLowerCase() == 'ios').length;

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🚀 HEADER SECTION
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'App Update & Release Control',
                      style: GoogleFonts.outfit(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Manage Android & iOS versions independently. Turn ON in-app alert for approved store releases.',
                      style: GoogleFonts.inter(
                        fontSize: 13,
                        color: Colors.white60,
                      ),
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFFC00),
                  foregroundColor: Colors.black,
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.add_rounded, size: 20),
                label: Text(
                  'Add $currentPlatform Release',
                  style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
                ),
                onPressed: () => _showCreateEditReleaseDialog(defaultPlatform: currentPlatform),
              ),
            ],
          ),
          const SizedBox(height: 20),

          // 📱 PLATFORM SEGMENTED TAB SWITCHER
          Container(
            padding: const EdgeInsets.all(4),
            decoration: BoxDecoration(
              color: const Color(0xFF131B26),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white10),
            ),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _releasePlatformFilter = 'android'),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: !isIosSelected
                            ? const Color(0xFF22C55E).withValues(alpha: 0.2)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: !isIosSelected ? const Color(0xFF22C55E) : Colors.transparent,
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.android, color: Color(0xFF22C55E), size: 20),
                          const SizedBox(width: 8),
                          Text(
                            'Android Releases',
                            style: GoogleFonts.outfit(
                              color: !isIosSelected ? Colors.white : Colors.white60,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: !isIosSelected
                                  ? const Color(0xFF22C55E)
                                  : Colors.white12,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '$androidCount',
                              style: GoogleFonts.inter(
                                color: !isIosSelected ? Colors.black : Colors.white70,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _releasePlatformFilter = 'ios'),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: isIosSelected
                            ? const Color(0xFF38BDF8).withValues(alpha: 0.2)
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: isIosSelected ? const Color(0xFF38BDF8) : Colors.transparent,
                          width: 1.5,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.apple, color: Colors.white, size: 20),
                          const SizedBox(width: 8),
                          Text(
                            'iOS Releases',
                            style: GoogleFonts.outfit(
                              color: isIosSelected ? Colors.white : Colors.white60,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: isIosSelected
                                  ? const Color(0xFF38BDF8)
                                  : Colors.white12,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              '$iosCount',
                              style: GoogleFonts.inter(
                                color: isIosSelected ? Colors.black : Colors.white70,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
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
          const SizedBox(height: 20),

          // 📊 ACTIVE PRODUCTION TARGET CARD
          _buildPlatformActiveTargetCard(
            platform: currentPlatform,
            activeRelease: activeRelease,
          ),
          const SizedBox(height: 20),

          // 🔍 SEARCH & BULK ACTIONS
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF131B26),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white10),
            ),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    onChanged: (v) => setState(() => _releaseSearchQuery = v.trim()),
                    style: const TextStyle(color: Colors.white),
                    decoration: InputDecoration(
                      prefixIcon: const Icon(Icons.search, color: Colors.white54, size: 18),
                      hintText: 'Search $currentPlatform versions (e.g. 1.0.2, 501)...',
                      hintStyle: const TextStyle(color: Colors.white38, fontSize: 13),
                      filled: true,
                      fillColor: Colors.black26,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.redAccent,
                    side: BorderSide(color: Colors.redAccent.withValues(alpha: 0.4)),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.delete_sweep_outlined, size: 18),
                  label: Text('Clear Inactive Builds',
                      style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold)),
                  onPressed: () => _confirmClearInactiveReleases(currentPlatform),
                ),
                const SizedBox(width: 8),
                IconButton(
                  tooltip: 'Refresh',
                  icon: const Icon(Icons.refresh, color: Color(0xFFFFFC00)),
                  onPressed: _loadAppUpdateData,
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // 📋 LIST OF RELEASES FOR SELECTED PLATFORM
          if (platformReleases.isEmpty) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 40),
              decoration: BoxDecoration(
                color: const Color(0xFF131B26),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.white10),
              ),
              child: Column(
                children: [
                  const Icon(Icons.layers_clear_rounded, size: 48, color: Colors.white38),
                  const SizedBox(height: 12),
                  Text(
                    'No $currentPlatform releases recorded yet.',
                    style: GoogleFonts.inter(color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap "Add $currentPlatform Release" above to register a new build.',
                    style: GoogleFonts.inter(color: Colors.white38, fontSize: 12),
                  ),
                ],
              ),
            ),
          ] else ...[
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: platformReleases.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (ctx, i) {
                final rel = platformReleases[i];
                return _buildReleaseCard(rel);
              },
            ),
          ],
          const SizedBox(height: 40),

          // 🛡️ KEYSTORE & VAULT CARD
          _buildKeystoreVaultCard(),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildPlatformActiveTargetCard({
    required String platform,
    required AppReleaseRecord? activeRelease,
  }) {
    final bool hasActive = activeRelease != null;
    final isIos = platform == 'ios';
    final accentColor = isIos ? const Color(0xFF38BDF8) : const Color(0xFF22C55E);

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF131B26),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: hasActive ? accentColor.withValues(alpha: 0.6) : Colors.white10,
          width: hasActive ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(isIos ? Icons.apple : Icons.android, color: accentColor, size: 24),
              const SizedBox(width: 10),
              Text(
                '${platform.toUpperCase()} Live In-App Update Target',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              const Spacer(),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: hasActive
                      ? Colors.green.withValues(alpha: 0.2)
                      : Colors.orange.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  hasActive ? 'CITIZEN ALERT LIVE' : 'NO TARGET SET',
                  style: GoogleFonts.outfit(
                    color: hasActive ? Colors.greenAccent : Colors.orangeAccent,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (hasActive) ...[
            Row(
              children: [
                Text(
                  'v${activeRelease.version} (Build #${activeRelease.buildNumber})',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(width: 10),
                if (activeRelease.isMandatory)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.red.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(6),
                      border: Border.all(color: Colors.redAccent.withValues(alpha: 0.4)),
                    ),
                    child: Text('MANDATORY (CANNOT BYPASS)',
                        style: GoogleFonts.outfit(
                            color: Colors.redAccent, fontSize: 10, fontWeight: FontWeight.bold)),
                  )
                else
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                      color: Colors.blue.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text('RECOMMENDED (DISMISSIBLE)',
                        style: GoogleFonts.outfit(
                            color: Colors.lightBlueAccent, fontSize: 10, fontWeight: FontWeight.bold)),
                  ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              activeRelease.releaseTitle.isNotEmpty
                  ? activeRelease.releaseTitle
                  : 'POKET Update Available',
              style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13),
            ),
            if (activeRelease.releaseNotes.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(
                activeRelease.releaseNotes,
                style: GoogleFonts.inter(color: Colors.white70, fontSize: 12),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
            const SizedBox(height: 14),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFFC00),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.visibility_rounded, size: 16),
                  label: Text('Preview In-App Dialog',
                      style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold)),
                  onPressed: () => PocketAppUpdateService.showPreviewDialog(context, activeRelease),
                ),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF38BDF8),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.chat_bubble_outline_rounded, size: 16),
                  label: Text('Preview Chat Tile',
                      style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold)),
                  onPressed: () => PocketAppUpdateService.showChatTilePreview(
                    context,
                    storeUrl: activeRelease.storeUrl,
                  ),
                ),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.white70,
                    side: const BorderSide(color: Colors.white24),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.edit_note_rounded, size: 16),
                  label: Text('Edit Alert Message',
                      style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold)),
                  onPressed: () => _openAlertConfigModal(activeRelease),
                ),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.orangeAccent,
                    side: BorderSide(color: Colors.orangeAccent.withValues(alpha: 0.4)),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.power_settings_new_rounded, size: 16),
                  label: Text('Deactivate Alert',
                      style: GoogleFonts.outfit(fontSize: 12, fontWeight: FontWeight.bold)),
                  onPressed: () => _confirmDeactivatePlatform(platform),
                ),
              ],
            ),
          ] else ...[
            Text(
              'No active store update is currently turned ON for $platform citizens.',
              style: GoogleFonts.inter(color: Colors.white70, fontSize: 13),
            ),
            const SizedBox(height: 4),
            Text(
              'Users with older versions will continue using the app without update prompts.',
              style: GoogleFonts.inter(color: Colors.white38, fontSize: 12),
            ),
            const SizedBox(height: 12),
            Text(
              '💡 To activate: Find the approved store release in the list below and turn ON its toggle.',
              style: GoogleFonts.inter(color: const Color(0xFFFFFC00), fontSize: 12),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildReleaseCard(AppReleaseRecord rel) {
    final isIos = rel.platform.toLowerCase() == 'ios';
    final isProd = rel.buildType.toLowerCase() == 'production';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF131B26),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: rel.isActiveProduction
              ? const Color(0xFFFFFC00).withValues(alpha: 0.8)
              : Colors.white10,
          width: rel.isActiveProduction ? 1.5 : 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(isIos ? Icons.apple : Icons.android,
                  color: isIos ? Colors.white : const Color(0xFF22C55E), size: 20),
              const SizedBox(width: 8),
              Text(
                'v${rel.version} (#${rel.buildNumber})',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 17,
                ),
              ),
              const SizedBox(width: 10),
              // Build Type Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: isProd
                      ? Colors.purple.withValues(alpha: 0.2)
                      : Colors.blue.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  rel.buildType.toUpperCase(),
                  style: GoogleFonts.inter(
                    color: isProd ? Colors.purpleAccent : Colors.lightBlueAccent,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              // Store Status Badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  rel.storeStatus.toUpperCase(),
                  style: GoogleFonts.inter(
                    color: Colors.white70,
                    fontSize: 10,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              if (rel.isMandatory) ...[
                const SizedBox(width: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    'MANDATORY',
                    style: GoogleFonts.inter(
                      color: Colors.redAccent,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
              const Spacer(),
              // 🎛️ IN-APP ALERT TOGGLE SWITCH
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    rel.isActiveProduction ? 'ALERT ON' : 'ALERT OFF',
                    style: GoogleFonts.outfit(
                      color: rel.isActiveProduction ? const Color(0xFFFFFC00) : Colors.white38,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Switch(
                    value: rel.isActiveProduction,
                    activeColor: const Color(0xFFFFFC00),
                    activeTrackColor: const Color(0xFFFFFC00).withValues(alpha: 0.3),
                    inactiveThumbColor: Colors.white38,
                    inactiveTrackColor: Colors.white12,
                    onChanged: (val) {
                      _openAlertConfigModal(rel, forceToggle: val);
                    },
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            rel.releaseTitle,
            style: GoogleFonts.inter(
                color: Colors.white, fontWeight: FontWeight.w600, fontSize: 13),
          ),
          if (rel.releaseNotes.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(
              rel.releaseNotes,
              style: GoogleFonts.inter(color: Colors.white60, fontSize: 12),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
          const SizedBox(height: 12),
          // Actions footer (Wrap prevents RenderFlex overflow on narrow screens)
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              Text(
                'Created: ${rel.createdAt.toLocal().toString().split(' ').first}',
                style: GoogleFonts.inter(color: Colors.white38, fontSize: 11),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Preview Dialog
                  TextButton.icon(
                    icon: const Icon(Icons.remove_red_eye_outlined,
                        size: 15, color: Colors.white70),
                    label: Text('Preview',
                        style: GoogleFonts.inter(
                            color: Colors.white70, fontSize: 11)),
                    onPressed: () =>
                        PocketAppUpdateService.showPreviewDialog(context, rel),
                  ),
                  if (rel.isActiveProduction) ...[
                    const SizedBox(width: 4),
                    TextButton.icon(
                      icon: const Icon(Icons.notifications_off_outlined,
                          size: 15, color: Colors.orangeAccent),
                      label: Text('Turn OFF',
                          style: GoogleFonts.inter(
                              color: Colors.orangeAccent,
                              fontSize: 11,
                              fontWeight: FontWeight.w600)),
                      onPressed: () async {
                        await PocketReleaseService.deactivateProductionRelease(
                            rel.platform);
                        await _loadAppUpdateData();
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                  'Alert turned OFF for ${rel.platform.toUpperCase()} v${rel.version}.'),
                              backgroundColor: Colors.orange,
                            ),
                          );
                        }
                      },
                    ),
                  ],
                  const SizedBox(width: 4),
                  // Edit / Configure Alert
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFFFFC00),
                      side: const BorderSide(color: Color(0xFFFFFC00)),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8)),
                    ),
                    icon:
                        const Icon(Icons.edit_notifications_rounded, size: 15),
                    label: Text(
                        rel.isActiveProduction ? 'Edit Alert' : 'Turn ON Alert',
                        style: GoogleFonts.outfit(
                            fontSize: 11, fontWeight: FontWeight.bold)),
                    onPressed: () => _openAlertConfigModal(rel),
                  ),
                  const SizedBox(width: 4),
                  // Delete button (blocked if active)
                  IconButton(
                    icon: Icon(Icons.delete_outline,
                        color: rel.isActiveProduction
                            ? Colors.white24
                            : Colors.redAccent,
                        size: 18),
                    tooltip: rel.isActiveProduction
                        ? 'Turn OFF alert first to delete'
                        : 'Delete Release',
                    onPressed: rel.isActiveProduction
                        ? null
                        : () => _confirmDeleteRelease(rel),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// 🎛️ Opens the In-App Alert Configuration & Activation Modal
  Future<void> _openAlertConfigModal(AppReleaseRecord rel, {bool? forceToggle}) async {
    final isIos = rel.platform.toLowerCase() == 'ios';
    final defaultStoreUrl = isIos
        ? PocketReleaseService.defaultIosAppStoreUrl
        : PocketReleaseService.defaultAndroidPlayStoreUrl;

    bool isAlertActive = forceToggle ?? rel.isActiveProduction;
    bool isMandatory = rel.isMandatory;
    final titleController = TextEditingController(
      text: rel.releaseTitle.isNotEmpty ? rel.releaseTitle : 'Important Update Available',
    );
    final messageController = TextEditingController(
      text: rel.releaseNotes.isNotEmpty
          ? rel.releaseNotes
          : 'We have launched exciting new features and optimizations! Please update to continue.',
    );
    final storeUrlController = TextEditingController(
      text: (rel.storeUrl != null && rel.storeUrl!.trim().isNotEmpty)
          ? rel.storeUrl!.trim()
          : defaultStoreUrl,
    );

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlgState) => AlertDialog(
          backgroundColor: const Color(0xFF131B26),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Row(
            children: [
              Icon(isIos ? Icons.apple : Icons.android,
                  color: isIos ? const Color(0xFF38BDF8) : const Color(0xFF22C55E)),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Citizen In-App Alert Setup',
                      style: GoogleFonts.outfit(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18),
                    ),
                    Text(
                      '${rel.platform.toUpperCase()} • v${rel.version} (Build #${rel.buildNumber})',
                      style: GoogleFonts.inter(color: Colors.white54, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          content: SizedBox(
            width: 480,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Live Alert Toggle
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: isAlertActive
                          ? const Color(0xFFFFFC00).withValues(alpha: 0.1)
                          : Colors.black26,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isAlertActive ? const Color(0xFFFFFC00) : Colors.white12,
                      ),
                    ),
                    child: SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        'Live In-App Alert Status',
                        style: GoogleFonts.outfit(
                          color: isAlertActive ? const Color(0xFFFFFC00) : Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        isAlertActive
                            ? 'ON — Older app versions will see update dialog on launch'
                            : 'OFF — No update alert will pop up for citizens',
                        style: const TextStyle(color: Colors.white60, fontSize: 11),
                      ),
                      value: isAlertActive,
                      activeColor: const Color(0xFFFFFC00),
                      onChanged: (v) => setDlgState(() => isAlertActive = v),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 2. Mandatory Force Update Toggle
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    decoration: BoxDecoration(
                      color: isMandatory ? Colors.red.withValues(alpha: 0.1) : Colors.black26,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: isMandatory ? Colors.redAccent : Colors.white12,
                      ),
                    ),
                    child: SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(
                        'Mandatory Force Update',
                        style: GoogleFonts.outfit(
                          color: isMandatory ? Colors.redAccent : Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Text(
                        isMandatory
                            ? 'Users CANNOT dismiss without updating from store'
                            : 'Optional: Users can tap "Not Now" and continue',
                        style: const TextStyle(color: Colors.white60, fontSize: 11),
                      ),
                      value: isMandatory,
                      activeColor: Colors.redAccent,
                      onChanged: (v) => setDlgState(() => isMandatory = v),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // 3. Alert Title
                  TextField(
                    controller: titleController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Alert Box Title',
                      labelStyle: TextStyle(color: Colors.white70),
                      filled: true,
                      fillColor: Colors.black26,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 4. Custom In-App Message (What citizens read)
                  TextField(
                    controller: messageController,
                    maxLines: 4,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Custom Alert Message / What\'s New',
                      hintText: 'Describe the new features and reason to update...',
                      labelStyle: TextStyle(color: Colors.white70),
                      filled: true,
                      fillColor: Colors.black26,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 5. Store URL
                  TextField(
                    controller: storeUrlController,
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                    decoration: InputDecoration(
                      labelText: '${rel.platform.toUpperCase()} Store URL',
                      labelStyle: const TextStyle(color: Colors.white70),
                      filled: true,
                      fillColor: Colors.black26,
                    ),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
            ),
            OutlinedButton.icon(
              icon: const Icon(Icons.remove_red_eye, size: 16),
              label: const Text('Preview'),
              style: OutlinedButton.styleFrom(foregroundColor: Colors.white70),
              onPressed: () {
                final previewRel = AppReleaseRecord(
                  id: rel.id,
                  platform: rel.platform,
                  version: rel.version,
                  buildNumber: rel.buildNumber,
                  releaseTitle: titleController.text.trim(),
                  releaseNotes: messageController.text.trim(),
                  isMandatory: isMandatory,
                  storeUrl: storeUrlController.text.trim(),
                );
                PocketAppUpdateService.showPreviewDialog(context, previewRel);
              },
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFFC00),
                foregroundColor: Colors.black,
              ),
              onPressed: () async {
                final updated = AppReleaseRecord(
                  id: rel.id,
                  platform: rel.platform,
                  version: rel.version,
                  buildNumber: rel.buildNumber,
                  shorebirdReleaseId: rel.shorebirdReleaseId,
                  releaseTitle: titleController.text.trim().isNotEmpty
                      ? titleController.text.trim()
                      : 'POKET Update',
                  releaseNotes: messageController.text.trim(),
                  features: rel.features,
                  improvements: rel.improvements,
                  bugFixes: rel.bugFixes,
                  announcementMessage: rel.announcementMessage,
                  buildType: rel.buildType,
                  storeStatus: isAlertActive ? 'live' : rel.storeStatus,
                  isActiveProduction: isAlertActive,
                  isMandatory: isMandatory,
                  storeUrl: storeUrlController.text.trim(),
                  createdAt: rel.createdAt,
                  updatedAt: DateTime.now(),
                );

                Navigator.pop(ctx);
                setState(() => isLoadingUpdate = true);

                try {
                  await PocketReleaseService.saveReleaseRecord(updated);
                  if (isAlertActive) {
                    await PocketReleaseService.setActiveProductionRelease(updated);
                    // 🔔 Auto-dispatch FCM push notification when Update Alert is turned ON
                    try {
                      await SupaFlow.client.functions.invoke(
                        'send-push-notification',
                        body: {
                          'action': 'broadcast',
                          'title': '🚀 New Update Live (v${rel.version})',
                          'body': rel.releaseTitle.isNotEmpty
                              ? rel.releaseTitle
                              : 'PoketMates v${rel.version} is now live! Please update the app.',
                          'data': {
                            'type': 'app_update',
                            'platform': rel.platform,
                            'version': rel.version,
                            'timestamp': DateTime.now().toIso8601String(),
                          },
                        },
                      );
                    } catch (_) {}
                  } else if (rel.isActiveProduction) {
                    await PocketReleaseService.deactivateProductionRelease(rel.platform);
                  }
                  await _loadAppUpdateData();

                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(isAlertActive
                            ? '🚀 v${rel.version} is now LIVE for ${rel.platform.toUpperCase()}! Citizens will see the alert.'
                            : 'Update alert turned OFF for ${rel.platform.toUpperCase()} v${rel.version}.'),
                        backgroundColor: isAlertActive ? Colors.green : Colors.orange,
                      ),
                    );
                  }
                } catch (e) {
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
                    );
                  }
                } finally {
                  if (mounted) setState(() => isLoadingUpdate = false);
                }
              },
              child: Text(
                isAlertActive ? 'Save & Activate Alert' : 'Save Changes',
                style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// 🔌 Deactivate production target for platform
  Future<void> _confirmDeactivatePlatform(String platform) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF131B26),
        title: const Text('Turn OFF Update Alert?',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: Text(
          'This will deactivate the live update target for $platform. Users will no longer be prompted to update.',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.orange),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Deactivate', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() => isLoadingUpdate = true);
      try {
        await PocketReleaseService.deactivateProductionRelease(platform);
        await _loadAppUpdateData();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Update alerts deactivated for $platform'), backgroundColor: Colors.green),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red));
        }
      } finally {
        if (mounted) setState(() => isLoadingUpdate = false);
      }
    }
  }

  /// 🗑️ Clear all inactive builds for platform
  Future<void> _confirmClearInactiveReleases(String platform) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF131B26),
        title: Text('Clear Inactive $platform Builds?',
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: Text(
          'This will delete all older inactive test/draft builds for $platform. The currently active production build will NOT be touched.',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Clear Inactive', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() => isLoadingUpdate = true);
      try {
        final count = await PocketReleaseService.clearInactiveReleases(platform);
        await _loadAppUpdateData();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Successfully cleared $count inactive $platform build records!'), backgroundColor: Colors.green),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red));
        }
      } finally {
        if (mounted) setState(() => isLoadingUpdate = false);
      }
    }
  }

  Future<void> _confirmDeleteRelease(AppReleaseRecord rel) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF131B26),
        title: const Text('Delete Release Record?',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        content: Text(
          'Are you sure you want to permanently delete release ${rel.version} (${rel.buildNumber})? This cannot be undone.',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(ctx, false),
              child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        await PocketReleaseService.deleteReleaseRecord(rel.id);
        await _loadAppUpdateData();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
                content: Text('Release deleted successfully'),
                backgroundColor: Colors.green),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
          );
        }
      }
    }
  }

  Future<void> _showCreateEditReleaseDialog(
      {AppReleaseRecord? existing, String? defaultPlatform}) async {
    final isEditing = existing != null;
    String selectedPlatform = existing?.platform ?? defaultPlatform ?? 'android';
    final versionController =
        TextEditingController(text: existing?.version ?? '1.0.155');
    final buildController =
        TextEditingController(text: existing?.buildNumber.toString() ?? '330');
    final shorebirdController =
        TextEditingController(text: existing?.shorebirdReleaseId ?? '');
    final titleController =
        TextEditingController(text: existing?.releaseTitle ?? 'POKET Update');
    final notesController =
        TextEditingController(text: existing?.releaseNotes ?? '');
    final featuresController =
        TextEditingController(text: existing?.features.join('\n') ?? '');
    final improvementsController =
        TextEditingController(text: existing?.improvements.join('\n') ?? '');
    final bugFixesController =
        TextEditingController(text: existing?.bugFixes.join('\n') ?? '');
    final announcementController =
        TextEditingController(text: existing?.announcementMessage ?? '');
    final storeUrlController =
        TextEditingController(text: existing?.storeUrl ?? '');
    String selectedBuildType = existing?.buildType ?? 'Testing';
    String selectedStoreStatus = existing?.storeStatus ?? 'draft';
    bool isMandatory = existing?.isMandatory ?? false;

    await showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setDlgState) => AlertDialog(
          backgroundColor: const Color(0xFF131B26),
          title: Text(
            isEditing ? 'Edit Release Record' : 'Create New Release Record',
            style: GoogleFonts.outfit(
                color: Colors.white, fontWeight: FontWeight.bold),
          ),
          content: SizedBox(
            width: 500,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Platform selection
                  Row(
                    children: [
                      const Text('Platform:',
                          style: TextStyle(color: Colors.white70)),
                      const SizedBox(width: 12),
                      ChoiceChip(
                        label: const Text('Android'),
                        selected: selectedPlatform == 'android',
                        onSelected: (s) =>
                            setDlgState(() => selectedPlatform = 'android'),
                      ),
                      const SizedBox(width: 8),
                      ChoiceChip(
                        label: const Text('iOS'),
                        selected: selectedPlatform == 'ios',
                        onSelected: (s) =>
                            setDlgState(() => selectedPlatform = 'ios'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  // Version & Build
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: versionController,
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            labelText: 'Version Name (e.g. 1.0.155)',
                            labelStyle: TextStyle(color: Colors.white54),
                            filled: true,
                            fillColor: Colors.black26,
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: buildController,
                          keyboardType: TextInputType.number,
                          style: const TextStyle(color: Colors.white),
                          decoration: const InputDecoration(
                            labelText: 'Build Number (e.g. 330)',
                            labelStyle: TextStyle(color: Colors.white54),
                            filled: true,
                            fillColor: Colors.black26,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Shorebird Release ID
                  TextField(
                    controller: shorebirdController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Shorebird Release ID (Optional)',
                      labelStyle: TextStyle(color: Colors.white54),
                      filled: true,
                      fillColor: Colors.black26,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Title
                  TextField(
                    controller: titleController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Release Title',
                      labelStyle: TextStyle(color: Colors.white54),
                      filled: true,
                      fillColor: Colors.black26,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Release Notes
                  TextField(
                    controller: notesController,
                    maxLines: 3,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Release Notes (Summary)',
                      labelStyle: TextStyle(color: Colors.white54),
                      filled: true,
                      fillColor: Colors.black26,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Features (one per line)
                  TextField(
                    controller: featuresController,
                    maxLines: 2,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'New Features (One per line)',
                      labelStyle: TextStyle(color: Colors.white54),
                      filled: true,
                      fillColor: Colors.black26,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Improvements (one per line)
                  TextField(
                    controller: improvementsController,
                    maxLines: 2,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Improvements (One per line)',
                      labelStyle: TextStyle(color: Colors.white54),
                      filled: true,
                      fillColor: Colors.black26,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Bug Fixes (one per line)
                  TextField(
                    controller: bugFixesController,
                    maxLines: 2,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Bug Fixes (One per line)',
                      labelStyle: TextStyle(color: Colors.white54),
                      filled: true,
                      fillColor: Colors.black26,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Build Type & Store Status
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: selectedBuildType,
                          dropdownColor: const Color(0xFF1E293B),
                          decoration: const InputDecoration(
                            labelText: 'Build Type',
                            filled: true,
                            fillColor: Colors.black26,
                          ),
                          items: const [
                            DropdownMenuItem(
                                value: 'Testing', child: Text('Testing')),
                            DropdownMenuItem(
                                value: 'Internal', child: Text('Internal')),
                            DropdownMenuItem(
                                value: 'TestFlight', child: Text('TestFlight')),
                            DropdownMenuItem(
                                value: 'Production', child: Text('Production')),
                          ],
                          onChanged: (v) {
                            if (v != null)
                              setDlgState(() => selectedBuildType = v);
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: selectedStoreStatus,
                          dropdownColor: const Color(0xFF1E293B),
                          decoration: const InputDecoration(
                            labelText: 'Store Status',
                            filled: true,
                            fillColor: Colors.black26,
                          ),
                          items: const [
                            DropdownMenuItem(
                                value: 'draft', child: Text('Draft')),
                            DropdownMenuItem(
                                value: 'submitted', child: Text('Submitted')),
                            DropdownMenuItem(
                                value: 'in_review', child: Text('In Review')),
                            DropdownMenuItem(
                                value: 'approved', child: Text('Approved')),
                            DropdownMenuItem(
                                value: 'live', child: Text('Live')),
                          ],
                          onChanged: (v) {
                            if (v != null)
                              setDlgState(() => selectedStoreStatus = v);
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  // Store Link
                  TextField(
                    controller: storeUrlController,
                    style: const TextStyle(color: Colors.white),
                    decoration: const InputDecoration(
                      labelText: 'Store URL (Optional override)',
                      labelStyle: TextStyle(color: Colors.white54),
                      filled: true,
                      fillColor: Colors.black26,
                    ),
                  ),
                  const SizedBox(height: 12),
                  // Mandatory Toggle
                  SwitchListTile(
                    title: const Text('Mandatory Force Update',
                        style: TextStyle(color: Colors.white)),
                    subtitle: const Text(
                        'Users cannot dismiss without updating',
                        style: TextStyle(color: Colors.white54, fontSize: 11)),
                    value: isMandatory,
                    onChanged: (v) => setDlgState(() => isMandatory = v),
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child:
                  const Text('Cancel', style: TextStyle(color: Colors.white54)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFFC00),
                foregroundColor: Colors.black,
              ),
              onPressed: () async {
                final v = versionController.text.trim();
                final b = int.tryParse(buildController.text.trim()) ?? 0;
                if (v.isEmpty || b <= 0) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content:
                            Text('Please enter valid Version and Build Number'),
                        backgroundColor: Colors.orange),
                  );
                  return;
                }

                List<String> splitLines(String text) {
                  return text
                      .split('\n')
                      .map((e) => e.trim())
                      .where((e) => e.isNotEmpty)
                      .toList();
                }

                final record = AppReleaseRecord(
                  id: existing?.id ?? 'rel_${selectedPlatform}_${v}_$b',
                  platform: selectedPlatform,
                  version: v,
                  buildNumber: b,
                  shorebirdReleaseId: shorebirdController.text.trim().isNotEmpty
                      ? shorebirdController.text.trim()
                      : null,
                  releaseTitle: titleController.text.trim().isNotEmpty
                      ? titleController.text.trim()
                      : 'POKET Update',
                  releaseNotes: notesController.text.trim(),
                  features: splitLines(featuresController.text),
                  improvements: splitLines(improvementsController.text),
                  bugFixes: splitLines(bugFixesController.text),
                  announcementMessage: announcementController.text.trim(),
                  buildType: selectedBuildType,
                  storeStatus: selectedStoreStatus,
                  isActiveProduction: existing?.isActiveProduction ?? false,
                  productionActivatedAt: existing?.productionActivatedAt,
                  isMandatory: isMandatory,
                  storeUrl: storeUrlController.text.trim().isNotEmpty
                      ? storeUrlController.text.trim()
                      : null,
                  createdAt: existing?.createdAt ?? DateTime.now(),
                  updatedAt: DateTime.now(),
                );

                Navigator.pop(ctx);
                setState(() => isLoadingUpdate = true);
                try {
                  await PocketReleaseService.saveReleaseRecord(record);
                  await _loadAppUpdateData();
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Release $v ($b) saved successfully!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                } catch (e) {
                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                          content: Text('Error saving release: $e'),
                          backgroundColor: Colors.red),
                    );
                  }
                } finally {
                  if (mounted) setState(() => isLoadingUpdate = false);
                }
              },
              child: Text(isEditing ? 'Save Changes' : 'Create Release',
                  style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKeystoreVaultCard() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF131B26),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
            color: const Color(0xFF38BDF8).withValues(alpha: 0.3), width: 1.5),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF0284C7).withValues(alpha: 0.15),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: const Color(0xFF38BDF8).withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.vpn_key_rounded,
                    color: Color(0xFF38BDF8), size: 24),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Android Keystore & Signing Vault',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'Permanent Upload Key Safety & Play Console Recovery',
                      style: GoogleFonts.inter(
                        color: Colors.white60,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFF10B981).withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0xFF10B981), width: 1),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.check_circle_rounded,
                        color: Color(0xFF10B981), size: 12),
                    const SizedBox(width: 4),
                    Text(
                      'ACTIVE',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFF10B981),
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(color: Colors.white12),
          const SizedBox(height: 12),
          _buildVaultRow(
              'Keystore File', 'upload-keystore.jks', Icons.folder_zip_rounded),
          _buildVaultRow('Alias Name', 'upload', Icons.label_rounded),
          _buildVaultRow(
              'Keystore Password', 'pocket123', Icons.lock_outline_rounded),
          _buildVaultRow('Key Password', 'pocket123', Icons.lock_rounded),
          _buildVaultRow('Valid Until', 'Year 2053 (27+ Years Active)',
              Icons.calendar_today_rounded),
          _buildVaultRow(
              'SHA-1 Fingerprint',
              '28:6F:CA:9E:14:18:8A:FF:90:FE:23:34:54:06:B1:D3:AA:54:65:9D',
              Icons.fingerprint_rounded),
          _buildVaultRow(
              'SHA-256 Fingerprint',
              '1A:29:BF:0D:98:36:2C:D0:42:D1:30:FE:9C:E5:6D:C7:13:41:70:8C:B8:1E:80:92:C4:8D:0E:53:20:90:FA:2F',
              Icons.security_rounded),
          const SizedBox(height: 20),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0284C7),
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  Clipboard.setData(const ClipboardData(
                    text:
                        'MIIKdAIBAzCCCh4GCSqGSIb3DQEHAaCCCg8EggoLMIIKBzCCBa4GCSqGSIb3DQEHAaCCBZ8EggWbMIIFlzCCBZMGCyqGSIb3DQEMCgECoIIFQDCCBTwwZgYJKoZIhvcNAQUNMFkwOAYJKoZIhvcNAQUMMCsEFFwNFaIxGpCG/+ejZJY8HvbBemURAgInEAIBIDAMBggqhkiG9w0CCQUAMB0GCWCGSAFlAwQBKgQQX+YwOcaellyjueBO4EbPIwSCBNA0Ru/U6J5q9VpHKJZn5ACFN4Y9xGVFwRe0sGeyvq/nSFU0VG1BHfWrPiGbarxNGerCG2ZLR2nU5W089tuZ8Os3LKHztsov8qX8f7dg1X7qcWdjfPD2v6eZUnV5blaVFMT2zxjL7VdPbAU1a2pYzu3gelIewiUhMa6DjGb3lXUpvDFsTX1r10ulPcv1DfP8mylRXsLu6Eg2d9+A6U0bc+pWeAlbsSf9BJ7KgzyI1vzR2GpYEGuqTgvRUNX8VCZ3ca0gZEB1NtN44PzX1QT86v47RM4Yavuo2xFqn2S99/D/GXlh55NBrv5IMVoIoaozHFQwcIh0IA9CpolaFWNBwnE3KjbqLGrgZ3OyQ/xfRdlI4I+O0N7qtaNBueobZsK9omUR92zyvVJWU8eEsEqH4fBzXDPV//PD3qzKPNGczTqtjOmDSJmW2UfM+d8Md70Bkce01NYFCKxWD4mi72if+zpCgjpW8DzfjVN5uWNQRf6mpM1Hkq6+M5JA4v2Gy0CeQUNYxquP3I011mTa6qF5RYGPJvfSoRcuOXH5+h+dAzuK62I32QHh/tzVlBEoBQiPyIA3bu5v0thNS7O2QBoHHHRcwB/u+GYxNpD+1rDBSB+8PU6ffkI6JC+2yCe/oeuyRD5zHoNBrJYceHO0iOvFXRLdgxu2Yi9sgGPDOQJzrIphVJI5axPbyAh7nj49bZkpEYNl1KhGLO6aLuLKJnSV981yxB34SuEdtnZsqUZHdt5ETkgmG4lLJIRJaLbg8yCRWEY7elph0MxUAJPtTIIsjnHxdPH+W788uDPSyGLWkJIc5M9Bzrnj7/0cbNTtyShqD9/o5xI62HFtiQ2M1gkxY2yvf5ycCop1qhTWyHt0rkQhRIndYtL7+car4Y71GNWekojeGxqX1dQ9tU83fxZd5P/++f4M1QZWEhCy0AXfWBZC4f7BHBffzmeZMpkGuShsamuV+Hvr5Y9T4ngvD72Z2Ol4BDQMMNlU3z21Jm0dKD8i+/Bs2EydfWI3VpgmigNpLptZYVW2dxdtEWdGf6wCXLBZnO5w2MTr4+g0yDPfCBpI+va1W47bPOELO/yUZA51qNWbzqgiprE8CMXSTGPjcEiz+W7jH2sGp9VRSqn6jFzEeMSq56AmSrhopN+JX5KIGkT0KV0P3B43Xg97OzFEdI7YVjQ3GoZpGmkbj4cLOS4EAxYrkp1kVAQW/W/SQSMA/RZBO7Dw3Bf/qfhI4UcMnxWMQqwWnnpbEwkF629alnxIOXxTooBlU3daRyRoHhit9Ni7MRCvoGrV2IdVzBBhYVc36ykH0A6VrrGrGyUdlq1/iu1H5BeliJTovFMNoGG4WLhUZlp4Nh48tRL+DoE0dxE1N567ClqbcojpOG7Yne9Lu+lfbWKpSWKi0vPmK7X0a31vQcSGnyHy2cw9C0w/uoDQxhVtNufYKJnIkvE54XS43TAqCQWv4y3JMR1+999LuYVUm0YSbo69jIjTlczqMd1UsVKkgRyM/oiw/e0/P+n6bFBT4mWUaVbgC2UdN0lUt01iLpWVRW/dzZo+4GuDT5ideKuSL9adkwpNJrLLACh5AGpDq7+MRKCZf9oo8evmNACXFF0t+If/cRid+WgnwxQQQ7PjGDnO1HKop3gTotn85zFAMBsGCSqGSIb3DQEJFDEOHgwAdQBwAGwAbwBhAGQwIQYJKoZIhvcNAQkVMRQEElRpbWUgMTc3NDE3NTEwNTk5OTCCBFEGCSqGSIb3DQEHBqCCBEIwggQ+AgEAMIIENwYJKoZIhvcNAQcBMGYGCSqGSIb3DQEFDTBZMDgGCSqGSIb3DQEFDDArBBRI9CsishKtn8lSIsvhHbyl2pLxzgICJxACASAwDAYIKoZIhvcNAgkFADAdBglghkgBZQMEASoEEJ83lZ0/a6OzLejHMhP/iEuAggPAaiuBlnPJu4soKk66x7CN5XmF8ZDDp4GYXAKjuLvjZMhkgQqBk6KUwsakA5NwYb/9jIvSeK4FsvhNXqEOpErsJ/TSMPZX73fYRvj2r72S/uNzA+tHYvg2kd77SExgDzpog+p0AFX6upOQvmnXpTyag/HdD54uxm1ojms5Mk4b/6p+VEQJ6Ox9SipnqGStI09PAyeAChDPtmaraSCiLVGU7fIgMwLHOv9GFyZ/8gsqLAZIStx/UUxeiKYab0tqg5Pse8af2aPyGfprk1IcpEVnmv4St4juHfUS21EmitEPsb+8ad2CX/M9Lpl5hu4WzhbbW9HvfMCynp/WzTilbG96XilPEiXPL/oYlD5jsVnfQGIf6S+GuALoO+IzG4l/VjqnTmCzCPUvw6xrbJJLV1PUonY95f/+dcye9rAyprEiZJ4iFZNhZ8yYECaPqOjubJkH3u268JR+QtjC5JLI71EEqFgQpCDEdZja88p/H9kr08oqm0FJsB2RmV9Himx7M2h642JcVoT3ipqHphXBQz/Y5KU8afkw9ueshh/LE7ls4M0nLLNHn603kTNeg4rJkaU710sB3z54dRBNE4s6WRHvDYACep7Og6g1yeD8o6PEblCRQlvwFBsIElqIaWqYU58BCQ9vvD8r7VGibCclEbXRtSMCeZfhKkt21a8i6zR/sbMqxUTFdFbW6lyTOaoSU+Az/0nQMRlp+tTmOm3OQZOrpAfB+spN3efTqQOzDE1wX8eEFqvrYXIhL25mEfAvyl2cOD79AeB6NXvN4wopZAjvn6NUQ6EPH0PDruKKbqoF9S/hD3eNRILxMWPgSmWcxU2qrkZfXGT0GifqTx/4XQuGgIsKk0xsuhJQQymOVRyMJYiXU1lEB5PcBcvH+EHutU86LqD86LhGG33CN4e3AZYOLe4QXSVdwyTP0h36D+fWzgFXy50VMEqWqkDt5PC4pr2EkbZF92JalOidSCkywZvu1cZWMtV2U5mpuVwAc0oeR2y/ZCWNdYJgjrrfFturPH5PVXdIIpgkpet8kS8XSX8fW9swP2j7/6DwjAJxxPM3XnICDZeQ3zZp0a3Uo+fMrHZLJFwn98RX49PSnksPSpVUMnIizqM1GlmDslKPtXsnTJklOVjJoUwZE4EUOMQ7+48iBw9vy86HOCx8qC9N1eEQK7xgRkZ8rnvJoLkEct/B/1QHVynNdDZ3Rfae2B4yIlVS4RgQ3FR47idhqWTfMnTIu3ywvmq0qIrJBB6AD9W0tCnsPE3c5h6SeGlKNbb8r2soME0wMTANBglghkgBZQMEAgEFAAQgn4WW4pprqJq2uhtnlmHabWnwIVjTOxITPg5pb1GDrqoEFMNPDa4arI97Ag6x5q8rzSqx0ffzAgInEA==',
                  ));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                          '✅ Full Keystore (.jks) Base64 copied! Save it to your notes/email.'),
                      backgroundColor: Color(0xFF0284C7),
                    ),
                  );
                },
                icon: const Icon(Icons.copy_rounded, size: 16),
                label: const Text('Copy Keystore Base64',
                    style:
                        TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF059669),
                  foregroundColor: Colors.white,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () {
                  Clipboard.setData(const ClipboardData(
                    text: '''-----BEGIN CERTIFICATE-----
MIIDRzCCAi+gAwIBAgIIG26d9uEq/ZkwDQYJKoZIhvcNAQELBQAwUTELMAkGA1UE
BhMCVVMxFTATBgNVBAoTDFBvY2tldCBNYXRlczEUMBIGA1UECxMLRGV2ZWxvcG1l
bnQxFTATBgNVBAMTDFBvY2tldCBNYXRlczAgFw0yNjAzMjIxMDI1MDVaGA8yMDUz
MDgwNzEwMjUwNVowUTELMAkGA1UEBhMCVVMxFTATBgNVBAoTDFBvY2tldCBNYXRl
czEUMBIGA1UECxMLRGV2ZWxvcG1lbnQxFTATBgNVBAMTDFBvY2tldCBNYXRlczCC
ASIwDQYJKoZIhvcNAQEBBQADggEPADCCAQoCggEBAIXnZraLo1DpvC1xy29TwdiE
n6ELyLkCErSTgwTk0z5s/0mvxRPjkNTk5Vwfqyw62LMm6zQz7x1S+osL3+MqPbTX
W8R9Ugg1S/ffeJUZtLHKFF+PS/L/YIRTJGVI2+WCDf70Ky3XshcmjTSmmFfvnc2S
T7u1xcn/Nrb4RDdU2a774c7cCuMTU6SugrqUus0QwlbQADKi85Fo4WDb0R4YoWfu
aiJSkxJC5jiet6xLStq0OqRo9sRxVtIacWxlJhkn1/ADuVCPUqCbZnrci/GCGsDi
c55tXscZFmCyovoj4rhu6g4rzyv7alZtI8zEqOODRVkMkZN++u8BqeSJeRpQg5UC
AwEAAaMhMB8wHQYDVR0OBBYEFIZ8bqmIC2fJ9qmCMN2b2DHyBMzxMA0GCSqGSIb3
DQEBCwUAA4IBAQAClmXsqrbcC5oS1K+UDshu3y0XcezesCI1R1bmC23iGlcbRAuy
ZRY0h782x1wTXP+lciEIX9gjveIfRZjBlhf2WcGfXacrJ+myA9Ak2H+Fc7ToCi9o
4luLmckGvNdxJ2Rf33cf8hZ5E2iO/hwlOopskRYkF8IzEx7ncaKm/NWvdoSuKEai
Xs7pxaO/CGn9GVpNf4Nnckgdog6kmvG2AwsQlsfMbyt5rvP+EN2cu7ylddNsfggv
aUpRSW+tQizv/rHbjpLu0WMehInXOhMouMfrdsD6X88aPsHks4CJpMSDxfRQ9jJh
HCf76OdaDxn0Yw6/ofdmb8do2Jr0iVsekqxS
-----END CERTIFICATE-----''',
                  ));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                          '✅ Play Console Recovery Certificate (.pem) copied!'),
                      backgroundColor: Color(0xFF059669),
                    ),
                  );
                },
                icon: const Icon(Icons.file_download_outlined, size: 16),
                label: const Text('Copy Play Console .pem',
                    style:
                        TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              ),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFFFD700),
                  side: const BorderSide(color: Color(0xFFFFD700), width: 1.2),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () => _showPlayConsoleRecoveryDialog(context),
                icon: const Icon(Icons.help_outline_rounded, size: 16),
                label: const Text('How to Recover if Lost?',
                    style:
                        TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildVaultRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 14, color: const Color(0xFF38BDF8)),
          const SizedBox(width: 8),
          SizedBox(
            width: 120,
            child: Text(
              label,
              style: GoogleFonts.inter(
                  color: Colors.white70,
                  fontSize: 11,
                  fontWeight: FontWeight.w600),
            ),
          ),
          Expanded(
            child: SelectableText(
              value,
              style: const TextStyle(
                  fontFamily: 'monospace',
                  color: Color(0xFFFFD700),
                  fontSize: 10.5),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.copy, size: 13, color: Colors.white38),
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(),
            tooltip: 'Copy $label',
            onPressed: () {
              Clipboard.setData(ClipboardData(text: value));
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                    content: Text('Copied $label: $value'),
                    duration: const Duration(seconds: 1)),
              );
            },
          ),
        ],
      ),
    );
  }

  void _showPlayConsoleRecoveryDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0F172A),
        shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFF38BDF8), width: 1.5)),
        title: Row(
          children: [
            const Icon(Icons.shield_rounded,
                color: Color(0xFF38BDF8), size: 24),
            const SizedBox(width: 8),
            Text('Google Play Key Recovery',
                style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16)),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'കീസ്റ്റോർ നഷ്ടപ്പെട്ടാലും പേടിക്കേണ്ടതില്ല! Google Play App Signing ഉള്ളതിനാൽ താഴെ പറയുന്ന സ്റ്റെപ്പുകൾ വഴി എപ്പോൾ വേണമെങ്കിലും റീസെറ്റ് ചെയ്യാം:',
                style: GoogleFonts.inter(
                    color: Colors.white70, fontSize: 13, height: 1.5),
              ),
              const SizedBox(height: 12),
              _buildRecoveryStep('1',
                  'Google Play Console തുറക്കുക (play.google.com/console).'),
              _buildRecoveryStep('2', 'Pocket Mates ആപ്പ് തിരഞ്ഞെടുക്കുക.'),
              _buildRecoveryStep('3',
                  'ഇടതുവശത്തെ മെനുവിൽ Release -> Setup -> App integrity ക്ലിക്ക് ചെയ്യുക.'),
              _buildRecoveryStep('4',
                  'App Signing tab-ൽ താഴേക്ക് സ്ക്രോൾ ചെയ്ത് "Request upload key reset" ക്ലിക്ക് ചെയ്യുക.'),
              _buildRecoveryStep(
                  '5', 'റീസൺ ആയി "I lost my upload key" തിരഞ്ഞെടുക്കുക.'),
              _buildRecoveryStep('6',
                  'മുകളിൽ നൽകിയിട്ടുള്ള "Copy Play Console .pem" ക്ലിക്ക് ചെയ്തു ലഭിക്കുന്ന upload_certificate.pem ഫയൽ അവിടെ അപ്‌ലോഡ് ചെയ്യുക.'),
              _buildRecoveryStep('7',
                  '24 മുതൽ 48 മണിക്കൂറിനുള്ളിൽ ഗൂഗിൾ നിങ്ങളുടെ കീ അപ്ഡേറ്റ് ചെയ്യും. അതിനുശേഷം പുതിയ അപ്ഡേറ്റുകൾ തടസ്സമില്ലാതെ അപ്‌ലോഡ് ചെയ്യാം!'),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('മനസ്സിലായി (Close)',
                style: GoogleFonts.outfit(
                    color: const Color(0xFFFFD700),
                    fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildRecoveryStep(String num, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: const Color(0xFF38BDF8).withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(num,
                style: GoogleFonts.outfit(
                    color: const Color(0xFF38BDF8),
                    fontSize: 11,
                    fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(text,
                style: GoogleFonts.inter(
                    color: Colors.white, fontSize: 12, height: 1.4)),
          ),
        ],
      ),
    );
  }

  // (Legacy update methods cleaned up in favor of PocketReleaseService)

  // ---------------------------------------------------------------------------
  // 🛡️ STORE REVIEW & WORLD MODE VISIBILITY TAB (Play Store & App Store Approval)
  // ---------------------------------------------------------------------------
  Widget _buildStoreReviewModeTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Banner Card
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1E1B4B), Color(0xFF312E81)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFF818CF8), width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF4F46E5).withValues(alpha: 0.25),
                  blurRadius: 18,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.security_update_good_rounded,
                          color: Color(0xFFA5B4FC), size: 28),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Store Review & Mode Guard',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 19,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Granular controls to hide Kids & Student navigation for App Review approval',
                            style: GoogleFonts.inter(
                              color: const Color(0xFFC7D2FE),
                              fontSize: 11.5,
                              height: 1.3,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.refresh_rounded,
                          color: Colors.white),
                      tooltip: 'Reload from Supabase',
                      onPressed: () async {
                        await _loadReviewModeConfig();
                        if (mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content:
                                  Text('Synced latest settings from Supabase!'),
                              duration: Duration(seconds: 1),
                            ),
                          );
                        }
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.3),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(Icons.info_outline_rounded,
                          color: Color(0xFFFFD700), size: 18),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          'When hidden: The top header Globe icon (🌐 Choose Your World), the Settings "Switch to Student & Kids Mode" tile, and Chat World Switch actions will be completely hidden from Adult mode users.',
                          style: GoogleFonts.inter(
                            color: Colors.white70,
                            fontSize: 11,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Platform Switches Card
          Text('Platform Wide Mode Visibility',
              style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white10),
            ),
            child: Column(
              children: [
                // Android Toggle
                Row(
                  children: [
                    const Icon(Icons.android, color: Colors.green, size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Hide on Android App',
                              style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold)),
                          Text(
                            _reviewHideOnAndroid
                                ? '🔴 Kids & Student entry is HIDDEN on all Android devices'
                                : '🟢 Kids & Student entry is VISIBLE on Android',
                            style: GoogleFonts.inter(
                              color: _reviewHideOnAndroid
                                  ? Colors.orange
                                  : Colors.greenAccent,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: _reviewHideOnAndroid,
                      activeThumbColor: Colors.orange,
                      onChanged: (val) {
                        setState(() => _reviewHideOnAndroid = val);
                      },
                    ),
                  ],
                ),

                const Divider(color: Colors.white10, height: 24),

                // iOS Toggle
                Row(
                  children: [
                    const Icon(Icons.apple, color: Colors.white, size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Hide on iOS App',
                              style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.bold)),
                          Text(
                            _reviewHideOnIos
                                ? '🔴 Kids & Student entry is HIDDEN on all iOS devices'
                                : '🟢 Kids & Student entry is VISIBLE on iOS',
                            style: GoogleFonts.inter(
                              color: _reviewHideOnIos
                                  ? Colors.orange
                                  : Colors.greenAccent,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: _reviewHideOnIos,
                      activeThumbColor: Colors.orange,
                      onChanged: (val) {
                        setState(() => _reviewHideOnIos = val);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Reviewer Account Override Card (User Audio Requirement!)
          Text('Reviewer / Test Account Override',
              style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(
            'Keep public platforms active, but specifically hide Kids & Student modes for the review test credentials you submit to Google Play / Apple.',
            style: GoogleFonts.inter(color: Colors.white54, fontSize: 11),
          ),
          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF131B26),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: _reviewHideForEmail
                    ? const Color(0xFFFFD700).withValues(alpha: 0.5)
                    : Colors.white12,
                width: 1.5,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.mark_email_read_rounded,
                        color: Color(0xFFFFD700), size: 22),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Target Review Account Email',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 14.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Switch(
                      value: _reviewHideForEmail,
                      activeThumbColor: const Color(0xFFFFD700),
                      onChanged: (val) {
                        setState(() => _reviewHideForEmail = val);
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: _reviewEmailController,
                  style: GoogleFonts.inter(color: Colors.white, fontSize: 14),
                  decoration: InputDecoration(
                    hintText: 'e.g. hira@gmail.com',
                    hintStyle: GoogleFonts.inter(color: Colors.white30),
                    prefixIcon: const Icon(Icons.email_outlined,
                        color: Color(0xFFFFD700), size: 20),
                    filled: true,
                    fillColor: Colors.black.withValues(alpha: 0.4),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white24),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                          color: Color(0xFFFFD700), width: 1.5),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _reviewHideForEmail
                      ? '🔒 "${_reviewEmailController.text.trim()}" will NOT see Kids or Student world switch buttons anywhere.'
                      : '🔓 Review account sees all modes normally.',
                  style: GoogleFonts.inter(
                    color: _reviewHideForEmail
                        ? const Color(0xFFFFD700)
                        : Colors.white54,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // Save / Apply Button
          SizedBox(
            width: double.infinity,
            height: 52,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFFC00),
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                elevation: 4,
              ),
              icon: _isSavingReviewConfig
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                          color: Colors.black, strokeWidth: 2.5),
                    )
                  : const Icon(Icons.cloud_done_rounded, color: Colors.black),
              label: Text(
                _isSavingReviewConfig
                    ? 'Syncing Config...'
                    : 'Save & Publish Store Review Rules',
                style: GoogleFonts.outfit(
                    fontSize: 15, fontWeight: FontWeight.bold),
              ),
              onPressed: _isSavingReviewConfig
                  ? null
                  : () async {
                      setState(() => _isSavingReviewConfig = true);
                      await AppStoreReviewService.updateReviewConfig(
                        hideOnAndroid: _reviewHideOnAndroid,
                        hideOnIos: _reviewHideOnIos,
                        hideForReviewerEmail: _reviewHideForEmail,
                        reviewerEmail: _reviewEmailController.text.trim(),
                      );
                      if (mounted) {
                        setState(() => _isSavingReviewConfig = false);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Row(
                              children: [
                                const Icon(Icons.check_circle_rounded,
                                    color: Colors.white),
                                const SizedBox(width: 8),
                                Text(
                                  'Review Mode Rules Updated in Supabase & Local Cache!',
                                  style: GoogleFonts.outfit(
                                      fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            backgroundColor: Colors.green,
                            behavior: SnackBarBehavior.floating,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                          ),
                        );
                      }
                    },
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Future<void> _loadAppUpdateData() async {
    setState(() => isLoadingUpdate = true);
    try {
      final releases = await PocketReleaseService.fetchAllReleases();
      final activeAndroid =
          await PocketReleaseService.fetchActiveProductionRelease('android');
      final activeIos =
          await PocketReleaseService.fetchActiveProductionRelease('ios');

      final res = await supabase
          .from('app_updates')
          .select('*')
          .eq('id', 1)
          .maybeSingle();

      if (mounted) {
        setState(() {
          _allReleases = releases;
          _activeAndroidRelease = activeAndroid;
          _activeIosRelease = activeIos;
          appUpdateData = res;
          isLoadingUpdate = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading app update data: $e');
      if (mounted) setState(() => isLoadingUpdate = false);
    }
  }

  // E-Learning Course and Lesson management helper methods

  Future<void> _loadCourseRequests() async {
    setState(() => isLoadingCourseRequests = true);
    try {
      final response = await supabase
          .from('course_publish_requests')
          .select('*, users!inner(display_name)')
          .order('created_at', ascending: false);
      if (mounted) {
        setState(() {
          courseRequests = List<Map<String, dynamic>>.from(response);
          isLoadingCourseRequests = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading course requests: $e');
      if (mounted) {
        setState(() => isLoadingCourseRequests = false);
        // Table might not exist yet if they haven't run the SQL
      }
    }
  }

  Future<void> _updateCourseRequestStatus(
      String requestId, String status) async {
    try {
      await supabase
          .from('course_publish_requests')
          .update({'status': status}).eq('id', requestId);
      _loadCourseRequests(); // Refresh
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Request marked as $status')));
      }
    } catch (e) {
      debugPrint('Error updating request status: $e');
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  Future<void> _loadCourses() async {
    if (!mounted) return;
    setState(() => isLoadingCourses = true);
    try {
      final res = await supabase
          .from('courses')
          .select()
          .order('created_at', ascending: false);
      if (mounted) {
        setState(() {
          allCourses = List<Map<String, dynamic>>.from(res);
          isLoadingCourses = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading courses: $e');
      if (mounted) setState(() => isLoadingCourses = false);
    }
  }

  Future<void> _loadLessons(String courseId) async {
    if (!mounted) return;
    setState(() => isLoadingLessons = true);
    try {
      final res = await supabase
          .from('lessons')
          .select()
          .eq('course_id', courseId)
          .order('created_at', ascending: true);
      if (mounted) {
        setState(() {
          courseLessons = List<Map<String, dynamic>>.from(res);
          isLoadingLessons = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading lessons: $e');
      if (mounted) setState(() => isLoadingLessons = false);
    }
  }

  // Upload helper using FilePicker.pickFiles
  Future<String?> _uploadFile(
      {required String bucketName, required FileType fileType}) async {
    try {
      final result = await FilePicker.pickFiles(type: fileType);
      if (result.isEmpty || result.first.path == null) {
        return null;
      }

      final pickedFile = result.first;
      final path = pickedFile.path!;
      final file = File(path);
      final name =
          '${DateTime.now().millisecondsSinceEpoch}_${pickedFile.name.replaceAll(RegExp(r'[^a-zA-Z0-9.]'), '_')}';

      if (!mounted) return null;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              const SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                    color: Color(0xFFFFFC00), strokeWidth: 2),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Text(
                  'Uploading file to $bucketName...',
                  style: const TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
          backgroundColor: Colors.black87,
          duration: const Duration(minutes: 5), // Keep open during upload
        ),
      );

      // Perform upload
      await supabase.storage.from(bucketName).upload(name, file);

      // Get URL
      final url = supabase.storage.from(bucketName).getPublicUrl(name);

      if (mounted) {
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Upload successful!'),
              backgroundColor: Colors.green),
        );
      }
      return url;
    } catch (e) {
      debugPrint('File upload error: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Upload failed: $e'), backgroundColor: Colors.red),
        );
      }
      return null;
    }
  }

  // Delete Course
  Future<void> _deleteCourse(String courseId) async {
    try {
      // Show confirmation dialog first
      bool confirm = await showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              backgroundColor: Colors.grey[900],
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              title: const Text('Delete Course?',
                  style: TextStyle(color: Colors.white)),
              content: const Text(
                  'This will delete the course permanently. Lessons associated with this course might also fail or remain orphaned. Are you sure?',
                  style: TextStyle(color: Colors.white70)),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: const Text('Cancel',
                      style: TextStyle(color: Colors.grey)),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(ctx, true),
                  child:
                      const Text('Delete', style: TextStyle(color: Colors.red)),
                ),
              ],
            ),
          ) ??
          false;

      if (!confirm) return;

      setState(() => isLoadingCourses = true);
      await supabase.from('courses').delete().eq('id', courseId);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Course deleted successfully!'),
              backgroundColor: Colors.green),
        );
      }
      _loadCourses();
    } catch (e) {
      debugPrint('Error deleting course: $e');
      if (mounted) {
        setState(() => isLoadingCourses = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Failed to delete course: $e'),
              backgroundColor: Colors.red),
        );
      }
    }
  }

  // Delete Lesson
  Future<void> _deleteLesson(String lessonId, String courseId) async {
    try {
      bool confirm = await showDialog(
            context: context,
            builder: (ctx) => AlertDialog(
              backgroundColor: Colors.grey[900],
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              title: const Text('Delete Lesson?',
                  style: TextStyle(color: Colors.white)),
              content: const Text(
                  'This will delete the lesson permanently. Are you sure?',
                  style: TextStyle(color: Colors.white70)),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: const Text('Cancel',
                      style: TextStyle(color: Colors.grey)),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(ctx, true),
                  child:
                      const Text('Delete', style: TextStyle(color: Colors.red)),
                ),
              ],
            ),
          ) ??
          false;

      if (!confirm) return;

      setState(() => isLoadingLessons = true);
      await supabase.from('lessons').delete().eq('id', lessonId);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Lesson deleted successfully!'),
              backgroundColor: Colors.green),
        );
      }
      _loadLessons(courseId);
    } catch (e) {
      debugPrint('Error deleting lesson: $e');
      if (mounted) {
        setState(() => isLoadingLessons = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Failed to delete lesson: $e'),
              backgroundColor: Colors.red),
        );
      }
    }
  }

  // Dialog to Create or Edit Course
  void _showCourseDialog({Map<String, dynamic>? course}) {
    final isEdit = course != null;
    final titleController = TextEditingController(text: course?['title'] ?? '');
    final descController =
        TextEditingController(text: course?['description'] ?? '');
    final thumbController =
        TextEditingController(text: course?['thumbnail'] ?? '');
    final priceController =
        TextEditingController(text: course?['price']?.toString() ?? '0');
    final retailPriceController =
        TextEditingController(text: course?['retail_price']?.toString() ?? '0');
    final languageController =
        TextEditingController(text: course?['language'] ?? 'Malayalam');
    final androidIdController =
        TextEditingController(text: course?['product_id_android'] ?? '');
    final iosIdController =
        TextEditingController(text: course?['product_id_ios'] ?? '');

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF121B22),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.only(
            top: 24,
            left: 20,
            right: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isEdit ? 'Edit Course' : 'Create New Course',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.grey),
                      onPressed: () => Navigator.pop(ctx),
                    )
                  ],
                ),
                const SizedBox(height: 16),
                _buildModalTextField('Course Title', titleController,
                    icon: Icons.title),
                const SizedBox(height: 12),
                _buildModalTextField('Description', descController,
                    maxLines: 3, icon: Icons.description),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildModalTextField(
                          'Thumbnail URL', thumbController,
                          icon: Icons.image),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFFFFC00),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () async {
                        final url = await _uploadFile(
                            bucketName: 'course-thumbnails',
                            fileType: FileType.image);
                        if (url != null) {
                          setModalState(() {
                            thumbController.text = url;
                          });
                        }
                      },
                      child: const Icon(Icons.upload_file, color: Colors.black),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildModalTextField(
                          'Selling Price (INR)', priceController,
                          keyboardType: TextInputType.number,
                          icon: Icons.currency_rupee),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildModalTextField(
                          'Retail Price (INR)', retailPriceController,
                          keyboardType: TextInputType.number,
                          icon: Icons.money_off),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _buildModalTextField('Language', languageController,
                    icon: Icons.language),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildModalTextField(
                          'Android Product ID', androidIdController,
                          icon: Icons.android),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildModalTextField(
                          'iOS Product ID', iosIdController,
                          icon: Icons.apple),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFFFFC00),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () async {
                    if (titleController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('Course title cannot be empty'),
                            backgroundColor: Colors.red),
                      );
                      return;
                    }

                    final data = {
                      'title': titleController.text.trim(),
                      'description': descController.text.trim(),
                      'thumbnail': thumbController.text.trim(),
                      'price': priceController.text.trim(),
                      'retail_price': retailPriceController.text.trim(),
                      'language': languageController.text.trim(),
                      'product_id_android': androidIdController.text.trim(),
                      'product_id_ios': iosIdController.text.trim(),
                    };

                    try {
                      if (isEdit) {
                        await supabase
                            .from('courses')
                            .update(data)
                            .eq('id', course['id']);
                      } else {
                        await supabase.from('courses').insert(data);
                      }
                      if (!ctx.mounted || !context.mounted) return;
                      Navigator.pop(ctx);
                      _loadCourses();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(isEdit
                              ? 'Course updated successfully!'
                              : 'Course created successfully!'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    } catch (e) {
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text('Failed to save course: $e'),
                            backgroundColor: Colors.red),
                      );
                    }
                  },
                  child: Text(
                    isEdit ? 'Save Changes' : 'Create Course',
                    style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Dialog to Create or Edit Lesson
  void _showLessonDialog(String courseId, {Map<String, dynamic>? lesson}) {
    final isEdit = lesson != null;
    final titleController = TextEditingController(text: lesson?['title'] ?? '');
    final contentController =
        TextEditingController(text: lesson?['content'] ?? '');
    final videoUrlController =
        TextEditingController(text: lesson?['video_url'] ?? '');
    final thumbUrlController = TextEditingController(
        text: lesson?['thamnail_url'] ?? ''); // Note spelling thamnail_url

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF121B22),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) => Padding(
          padding: EdgeInsets.only(
            top: 24,
            left: 20,
            right: 20,
            bottom: MediaQuery.of(context).viewInsets.bottom + 24,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      isEdit ? 'Edit Lesson' : 'Add New Lesson',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.grey),
                      onPressed: () => Navigator.pop(ctx),
                    )
                  ],
                ),
                const SizedBox(height: 16),
                _buildModalTextField('Lesson Title', titleController,
                    icon: Icons.title),
                const SizedBox(height: 12),
                _buildModalTextField('Content / Subtext', contentController,
                    maxLines: 3, icon: Icons.description),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildModalTextField(
                          'Video URL (MP4)', videoUrlController,
                          icon: Icons.video_library),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFFFFC00),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () async {
                        // Upload to lesson_vedios
                        final url = await _uploadFile(
                            bucketName: 'lesson_vedios',
                            fileType: FileType.video);
                        if (url != null) {
                          setModalState(() {
                            videoUrlController.text = url;
                          });
                        }
                      },
                      child: const Icon(Icons.upload_file, color: Colors.black),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: _buildModalTextField(
                          'Lesson Thumbnail URL', thumbUrlController,
                          icon: Icons.image),
                    ),
                    const SizedBox(width: 8),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Color(0xFFFFFC00),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 14),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () async {
                        // Upload to thumbnails or course-thumbnails
                        final url = await _uploadFile(
                            bucketName: 'thumbnails', fileType: FileType.image);
                        if (url != null) {
                          setModalState(() {
                            thumbUrlController.text = url;
                          });
                        }
                      },
                      child: const Icon(Icons.upload_file, color: Colors.black),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFFFFFC00),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () async {
                    if (titleController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('Lesson title cannot be empty'),
                            backgroundColor: Colors.red),
                      );
                      return;
                    }

                    final data = {
                      'course_id': courseId,
                      'title': titleController.text.trim(),
                      'content': contentController.text.trim(),
                      'video_url': videoUrlController.text.trim(),
                      'thamnail_url':
                          thumbUrlController.text.trim(), // Note spelling
                    };

                    try {
                      if (isEdit) {
                        await supabase
                            .from('lessons')
                            .update(data)
                            .eq('id', lesson['id']);
                      } else {
                        await supabase.from('lessons').insert(data);
                      }
                      if (!ctx.mounted || !context.mounted) return;
                      Navigator.pop(ctx);
                      _loadLessons(courseId);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(isEdit
                              ? 'Lesson updated successfully!'
                              : 'Lesson added successfully!'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    } catch (e) {
                      if (!context.mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                            content: Text('Failed to save lesson: $e'),
                            backgroundColor: Colors.red),
                      );
                    }
                  },
                  child: Text(
                    isEdit ? 'Save Changes' : 'Add Lesson',
                    style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                        fontSize: 16),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildModalTextField(String label, TextEditingController controller,
      {int maxLines = 1, TextInputType? keyboardType, IconData? icon}) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.grey),
        prefixIcon: icon != null
            ? Icon(icon, color: Color(0xFFFFFC00), size: 20)
            : null,
        filled: true,
        fillColor: Colors.grey[900],
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none),
      ),
    );
  }

  // --- English Hub Level Groups Management Studio ---
  Future<void> _loadEnglishHubLevelGroups() async {
    if (!mounted) return;
    setState(() => _isLoadingHubGroups = true);
    try {
      final groups =
          await EnglishHubLevelGroupService.getLevelGroups(activeOnly: false);
      final counts = <String, int>{};
      for (final g in groups) {
        final c =
            await EnglishHubLevelGroupService.getGroupMemberCount(g.groupId);
        counts[g.groupId] = c;
      }
      final learners =
          await EnglishHubLevelGroupService.getLearnersWithHubGroups(
        searchQuery: _hubLearnerSearchQuery,
      );
      if (mounted) {
        setState(() {
          _englishHubLevelGroups = groups;
          _hubGroupMemberCounts = counts;
          _hubLearners = learners;
          _isLoadingHubGroups = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading English Hub groups in admin: $e');
      if (mounted) setState(() => _isLoadingHubGroups = false);
    }
  }

  Future<void> _loadHubLearners() async {
    if (!mounted) return;
    setState(() => _isLoadingHubLearners = true);
    try {
      final list = await EnglishHubLevelGroupService.getLearnersWithHubGroups(
        searchQuery: _hubLearnerSearchQuery,
      );
      if (mounted) {
        setState(() {
          _hubLearners = list;
          _isLoadingHubLearners = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading hub learners in admin: $e');
      if (mounted) setState(() => _isLoadingHubLearners = false);
    }
  }

  Widget _buildEnglishHubTab() {
    // 1. Live Admin Chat View
    if (_selectedHubGroupForAdminChat != null) {
      final group = _selectedHubGroupForAdminChat!;
      return Scaffold(
        backgroundColor: const Color(0xFF070B0D),
        appBar: AppBar(
          backgroundColor: const Color(0xFF121B22),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: Color(0xFFFFFC00)),
            onPressed: () {
              setState(() => _selectedHubGroupForAdminChat = null);
              _loadEnglishHubLevelGroups();
            },
          ),
          title: Row(
            children: [
              Text(group.iconEmoji, style: const TextStyle(fontSize: 20)),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      group.groupName,
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold),
                      overflow: TextOverflow.ellipsis,
                    ),
                    Text(
                      'Admin Moderation • Lvl ${group.minLevel} - ${group.maxLevel} • ${group.stageTitle}',
                      style: const TextStyle(
                          color: Color(0xFFFFFC00), fontSize: 11),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            IconButton(
              icon: const Icon(Icons.info_outline, color: Colors.white70),
              tooltip: 'Cohort Info',
              onPressed: () => _showGroupMembersSheet(group),
            ),
          ],
        ),
        body: WhatsAppGroupChat(
          groupId: group.groupId,
          groupName: group.groupName,
          isAdminView: true,
          showBackButton: false,
        ),
      );
    }

    // 2. English Hub Studio Overview
    final filteredGroups = _englishHubLevelGroups.where((g) {
      if (_hubGroupSearchQuery.trim().isEmpty) return true;
      final q = _hubGroupSearchQuery.toLowerCase().trim();
      return g.groupName.toLowerCase().contains(q) ||
          g.stageTitle.toLowerCase().contains(q) ||
          g.tagBadge.toLowerCase().contains(q) ||
          '${g.minLevel}'.contains(q) ||
          '${g.maxLevel}'.contains(q);
    }).toList();

    final totalLearners = _hubGroupMemberCounts.values.fold(0, (a, b) => a + b);
    final activeCount = _englishHubLevelGroups.where((g) => g.isActive).length;

    return RefreshIndicator(
      color: const Color(0xFFFFFC00),
      onRefresh: _loadEnglishHubLevelGroups,
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero Studio Header Card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                    color: const Color(0xFFFFFC00).withValues(alpha: 0.35),
                    width: 1.5),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.4),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color:
                              const Color(0xFFFFFC00).withValues(alpha: 0.15),
                          shape: BoxShape.circle,
                        ),
                        child: const Text('🌐', style: TextStyle(fontSize: 24)),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'English Hub Level Groups Studio',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Scale groups by user volume & level cohorts',
                              style: GoogleFonts.outfit(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Stats Metrics Row
                  Row(
                    children: [
                      Expanded(
                        child: _buildStudioStatChip(
                          label: 'Brackets',
                          value: '${_englishHubLevelGroups.length}',
                          icon: Icons.layers_outlined,
                          color: const Color(0xFFFFFC00),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildStudioStatChip(
                          label: 'Active',
                          value: '$activeCount',
                          icon: Icons.check_circle_outline,
                          color: const Color(0xFF10B981),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: _buildStudioStatChip(
                          label: 'Enrolled',
                          value: '$totalLearners',
                          icon: Icons.people_outline,
                          color: const Color(0xFF38BDF8),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Action Buttons Row
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFFFC00),
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(vertical: 12),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12)),
                            elevation: 4,
                          ),
                          icon: const Icon(Icons.add_circle,
                              size: 18, color: Colors.black),
                          label: const Text(
                            'Add Custom Bracket',
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 13),
                          ),
                          onPressed: _showCreateCustomGroupDialog,
                        ),
                      ),
                      const SizedBox(width: 8),
                      OutlinedButton.icon(
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: BorderSide(
                              color: Colors.white.withValues(alpha: 0.2)),
                          padding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 12),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        icon: const Icon(Icons.restore,
                            size: 16, color: Color(0xFFFFFC00)),
                        label: const Text('Reset Defaults',
                            style: TextStyle(fontSize: 12)),
                        onPressed: _confirmSeedDefaults,
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  const Divider(color: Colors.white12, height: 1),
                  const SizedBox(height: 12),

                  // User Voice Directive: Instant Re-Partition Presets
                  Row(
                    children: [
                      const Text('⚡ Quick Partitioning:',
                          style: TextStyle(
                              color: Color(0xFFFFFC00),
                              fontSize: 12,
                              fontWeight: FontWeight.bold)),
                      const Spacer(),
                      TextButton.icon(
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          minimumSize: Size.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        ),
                        icon: const Icon(Icons.tune,
                            color: Color(0xFFFFFC00), size: 14),
                        label: const Text('Custom Builder...',
                            style: TextStyle(
                                color: Color(0xFFFFFC00),
                                fontSize: 11,
                                fontWeight: FontWeight.bold)),
                        onPressed: _showCustomPartitionBuilderDialog,
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildPresetChip(
                          label: '1 Mega Group (1 - 90)',
                          emoji: '🌟',
                          subtitle: 'All in 1 Group',
                          onTap: () => _confirmApplyPartitionPlan(
                            name: 'Single Unified Hub (1 - 90)',
                            plan: EnglishHubLevelGroupService
                                .kPresetSingleUnifiedHub,
                            description:
                                'Merges all levels 1 to 90 into a single English Hub group. All learners will be moved here and leave old groups.',
                          ),
                        ),
                        const SizedBox(width: 8),
                        _buildPresetChip(
                          label: '2 Cohorts (1-35 & 36-90)',
                          emoji: '🌱',
                          subtitle: 'Rookie + Master',
                          onTap: () => _confirmApplyPartitionPlan(
                            name: '2 Mega Cohorts (Lvl 1 - 35 & 36 - 90)',
                            plan: EnglishHubLevelGroupService
                                .kPresetTwoMegaCohorts,
                            description:
                                'Splits app into 2 groups: Level 1-35 (Foundations) and Level 36-90 (Mastery). Learners auto-migrate to their respective half.',
                          ),
                        ),
                        const SizedBox(width: 8),
                        _buildPresetChip(
                          label: '3 Cohorts (1-30, 31-60, 61-90)',
                          emoji: '🏆',
                          subtitle: 'Tri-Stage Slices',
                          onTap: () => _confirmApplyPartitionPlan(
                            name: '3 Cohorts (1-30, 31-60, 61-90)',
                            plan:
                                EnglishHubLevelGroupService.kPresetThreeCohorts,
                            description:
                                'Divides learners into Beginner (1-30), Intermediate (31-60), and Master (61-90) groups.',
                          ),
                        ),
                        const SizedBox(width: 8),
                        _buildPresetChip(
                          label: 'Standard 16 Cohorts',
                          emoji: '⚙️',
                          subtitle: '5-Level Granular',
                          onTap: () => _confirmApplyPartitionPlan(
                            name: 'Standard 16 Level Cohorts',
                            plan: EnglishHubLevelGroupService.kDefaultBrackets,
                            description:
                                'Restores the 16 standard cohorts in 5-level increments with 71-80 and 81-90 summits.',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Sub-Tab Switcher: Brackets vs Learner Allocations
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: const Color(0xFF1E242B),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.white10),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => setState(() => _hubStudioSubTab = 0),
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: _hubStudioSubTab == 0
                              ? const Color(0xFFFFFC00)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            '🌐 Level Brackets (${_englishHubLevelGroups.length})',
                            style: TextStyle(
                              color: _hubStudioSubTab == 0
                                  ? Colors.black
                                  : Colors.white70,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 4),
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        setState(() => _hubStudioSubTab = 1);
                        if (_hubLearners.isEmpty) _loadHubLearners();
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                          color: _hubStudioSubTab == 1
                              ? const Color(0xFFFFFC00)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Center(
                          child: Text(
                            '👥 Learner Allocation (${_hubLearners.length})',
                            style: TextStyle(
                              color: _hubStudioSubTab == 1
                                  ? Colors.black
                                  : Colors.white70,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            if (_hubStudioSubTab == 1)
              _buildLearnerAllocationsView()
            else ...[
              // Search Filter & Section Header
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                      decoration: InputDecoration(
                        hintText:
                            'Search bracket or level (e.g. 1, 6, Rookie)...',
                        hintStyle: const TextStyle(
                            color: Colors.white38, fontSize: 13),
                        prefixIcon: const Icon(Icons.search,
                            color: Color(0xFFFFFC00), size: 18),
                        filled: true,
                        fillColor: const Color(0xFF1E242B),
                        isDense: true,
                        contentPadding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 12),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                              color: Colors.white.withValues(alpha: 0.1)),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                              color: Colors.white.withValues(alpha: 0.1)),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                              color: Color(0xFFFFFC00), width: 1.5),
                        ),
                      ),
                      onChanged: (val) =>
                          setState(() => _hubGroupSearchQuery = val),
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton(
                    icon: const Icon(Icons.refresh, color: Color(0xFFFFFC00)),
                    tooltip: 'Reload Groups',
                    onPressed: _loadEnglishHubLevelGroups,
                  ),
                ],
              ),
              const SizedBox(height: 16),

              // Loading / Groups List
              if (_isLoadingHubGroups)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(32),
                    child: CircularProgressIndicator(color: Color(0xFFFFFC00)),
                  ),
                )
              else if (filteredGroups.isEmpty)
                Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      children: [
                        const Text('📭', style: TextStyle(fontSize: 40)),
                        const SizedBox(height: 12),
                        const Text(
                          'No level groups match your query.',
                          style: TextStyle(color: Colors.white70),
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFFFFC00),
                            foregroundColor: Colors.black,
                          ),
                          onPressed: _confirmSeedDefaults,
                          child: const Text('Provision Default Brackets'),
                        ),
                      ],
                    ),
                  ),
                )
              else
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: filteredGroups.length,
                  itemBuilder: (context, index) {
                    final g = filteredGroups[index];
                    final memberCount = _hubGroupMemberCounts[g.groupId] ?? 0;
                    return _buildLevelGroupCard(g, memberCount);
                  },
                ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildStudioStatChip({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.25), width: 1),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 6),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: TextStyle(
                    color: color, fontSize: 14, fontWeight: FontWeight.bold),
              ),
              Text(
                label,
                style: const TextStyle(color: Colors.white60, fontSize: 10),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildPresetChip({
    required String label,
    required String emoji,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF11171D),
          borderRadius: BorderRadius.circular(12),
          border:
              Border.all(color: const Color(0xFFFFFC00).withValues(alpha: 0.3)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 16)),
            const SizedBox(width: 8),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(label,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold)),
                Text(subtitle,
                    style:
                        const TextStyle(color: Colors.white60, fontSize: 10)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  /// ⚡ Confirm & Apply Partition Plan
  void _confirmApplyPartitionPlan({
    required String name,
    required List<Map<String, dynamic>> plan,
    required String description,
  }) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E242B),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Text('⚡', style: TextStyle(fontSize: 22)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                'Apply $name?',
                style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(description,
                style: const TextStyle(color: Colors.white70, fontSize: 12)),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF11171D),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white10),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Resulting Active Groups (${plan.length}):',
                    style: const TextStyle(
                        color: Color(0xFFFFFC00),
                        fontSize: 11,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 6),
                  ...plan.map((p) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Row(
                          children: [
                            Text(p['emoji']?.toString() ?? '💬',
                                style: const TextStyle(fontSize: 12)),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                '${p['name']} (Lvl ${p['min']} - ${p['max']})',
                                style: const TextStyle(
                                    color: Colors.white, fontSize: 11),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                          ],
                        ),
                      )),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFFFC00),
              foregroundColor: Colors.black,
            ),
            onPressed: () async {
              final scaffoldMessenger = ScaffoldMessenger.of(context);
              Navigator.pop(context);
              final ok =
                  await EnglishHubLevelGroupService.applyCohortPartitionPlan(
                      plan);
              if (ok) {
                _loadEnglishHubLevelGroups();
                if (mounted) {
                  scaffoldMessenger.showSnackBar(
                    SnackBar(
                      content: Text(
                          'Successfully re-partitioned learners into ${plan.length} cohorts!'),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              }
            },
            child: const Text('Apply & Migrate All',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  /// 🛠️ Custom Partition Plan Builder Dialog
  void _showCustomPartitionBuilderDialog() {
    List<Map<String, dynamic>> customSlices = [
      {
        'min': 1,
        'max': 10,
        'name': 'English Hub (Lvl 1 - 10)',
        'title': 'Foundations Stage',
        'tag': 'Beginner',
        'emoji': '🌱',
      },
      {
        'min': 11,
        'max': 16,
        'name': 'English Hub (Lvl 11 - 16)',
        'title': 'Conversational Stage',
        'tag': 'Intermediate',
        'emoji': '⚡',
      },
      {
        'min': 17,
        'max': 90,
        'name': 'English Hub (Lvl 17 - 90)',
        'title': 'Fluency & Mastery',
        'tag': 'Mastery',
        'emoji': '👑',
      },
    ];

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: const Color(0xFF1E242B),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Row(
            children: [
              const Text('🛠️', style: TextStyle(fontSize: 22)),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Custom Partition Builder',
                      style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold),
                    ),
                    const Text(
                      'Slice Levels 1 to 90 into custom groups',
                      style: TextStyle(color: Color(0xFFFFFC00), fontSize: 11),
                    ),
                  ],
                ),
              ),
            ],
          ),
          content: SizedBox(
            width: double.maxFinite,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Define custom level ranges. When applied, existing English Hub groups are updated and all learners are automatically transferred to their matching slice.',
                    style: TextStyle(color: Colors.white60, fontSize: 11),
                  ),
                  const SizedBox(height: 12),
                  ...List.generate(customSlices.length, (idx) {
                    final s = customSlices[idx];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFF11171D),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(s['emoji'] as String,
                                  style: const TextStyle(fontSize: 16)),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  s['name'] as String,
                                  style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              if (customSlices.length > 1)
                                IconButton(
                                  icon: const Icon(Icons.close,
                                      color: Colors.redAccent, size: 16),
                                  onPressed: () {
                                    setDialogState(
                                        () => customSlices.removeAt(idx));
                                  },
                                ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  initialValue: '${s['min']}',
                                  keyboardType: TextInputType.number,
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 12),
                                  decoration: InputDecoration(
                                    labelText: 'Min Lvl',
                                    labelStyle: const TextStyle(
                                        color: Colors.white60, fontSize: 10),
                                    isDense: true,
                                    contentPadding: const EdgeInsets.all(8),
                                    filled: true,
                                    fillColor: const Color(0xFF1E242B),
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8)),
                                  ),
                                  onChanged: (val) {
                                    final n = int.tryParse(val);
                                    if (n != null) {
                                      s['min'] = n;
                                      s['name'] =
                                          'English Hub (Lvl ${s['min']} - ${s['max']})';
                                    }
                                  },
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: TextFormField(
                                  initialValue: '${s['max']}',
                                  keyboardType: TextInputType.number,
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 12),
                                  decoration: InputDecoration(
                                    labelText: 'Max Lvl',
                                    labelStyle: const TextStyle(
                                        color: Colors.white60, fontSize: 10),
                                    isDense: true,
                                    contentPadding: const EdgeInsets.all(8),
                                    filled: true,
                                    fillColor: const Color(0xFF1E242B),
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8)),
                                  ),
                                  onChanged: (val) {
                                    final n = int.tryParse(val);
                                    if (n != null) {
                                      s['max'] = n;
                                      s['name'] =
                                          'English Hub (Lvl ${s['min']} - ${s['max']})';
                                    }
                                  },
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  }),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFFFFC00),
                      side: const BorderSide(color: Color(0xFFFFFC00)),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10)),
                    ),
                    icon: const Icon(Icons.add, size: 16),
                    label: const Text('Add Next Level Slice',
                        style: TextStyle(fontSize: 12)),
                    onPressed: () {
                      final lastMax = customSlices.isNotEmpty
                          ? (customSlices.last['max'] as int)
                          : 0;
                      final nextMin = lastMax + 1;
                      final nextMax =
                          (nextMin + 10) <= 90 ? (nextMin + 10) : 90;
                      setDialogState(() {
                        customSlices.add({
                          'min': nextMin,
                          'max': nextMax,
                          'name': 'English Hub (Lvl $nextMin - $nextMax)',
                          'title': 'Custom Cohort',
                          'tag': 'Custom',
                          'emoji': '💬',
                          'order': customSlices.length + 1,
                        });
                      });
                    },
                  ),
                ],
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFFC00),
                foregroundColor: Colors.black,
              ),
              onPressed: () async {
                if (customSlices.isEmpty) return;
                final scaffoldMessenger = ScaffoldMessenger.of(context);
                Navigator.pop(context);
                final ok =
                    await EnglishHubLevelGroupService.applyCohortPartitionPlan(
                        customSlices);
                if (ok) {
                  _loadEnglishHubLevelGroups();
                  if (mounted) {
                    scaffoldMessenger.showSnackBar(
                      SnackBar(
                        content: Text(
                            'Applied custom plan with ${customSlices.length} cohorts!'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                }
              },
              child: const Text('Save & Apply Plan',
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  /// 👥 Learner Allocation Management View
  Widget _buildLearnerAllocationsView() {
    final manualOverridesCount =
        _hubLearners.where((l) => l['is_manual'] == true).length;
    final autoAllocatedCount = _hubLearners.length - manualOverridesCount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Sub-Stats Bar
        Row(
          children: [
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E242B),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white10),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.flash_on,
                        color: Color(0xFF10B981), size: 18),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('$autoAllocatedCount',
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15)),
                        const Text('Auto-Routed',
                            style:
                                TextStyle(color: Colors.white60, fontSize: 10)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E242B),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white10),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.admin_panel_settings,
                        color: Color(0xFFFFFC00), size: 18),
                    const SizedBox(width: 8),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('$manualOverridesCount',
                            style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15)),
                        const Text('Manual Overrides',
                            style:
                                TextStyle(color: Colors.white60, fontSize: 10)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),

        // Search Bar
        Row(
          children: [
            Expanded(
              child: TextField(
                style: const TextStyle(color: Colors.white, fontSize: 13),
                decoration: InputDecoration(
                  hintText: 'Search learner by name...',
                  hintStyle:
                      const TextStyle(color: Colors.white38, fontSize: 13),
                  prefixIcon: const Icon(Icons.search,
                      color: Color(0xFFFFFC00), size: 18),
                  filled: true,
                  fillColor: const Color(0xFF1E242B),
                  isDense: true,
                  contentPadding:
                      const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide:
                        BorderSide(color: Colors.white.withValues(alpha: 0.1)),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide:
                        BorderSide(color: Colors.white.withValues(alpha: 0.1)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide:
                        const BorderSide(color: Color(0xFFFFFC00), width: 1.5),
                  ),
                ),
                onSubmitted: (val) {
                  _hubLearnerSearchQuery = val;
                  _loadHubLearners();
                },
                onChanged: (val) {
                  _hubLearnerSearchQuery = val;
                },
              ),
            ),
            const SizedBox(width: 8),
            IconButton(
              icon: const Icon(Icons.refresh, color: Color(0xFFFFFC00)),
              tooltip: 'Reload Learners',
              onPressed: _loadHubLearners,
            ),
          ],
        ),
        const SizedBox(height: 14),

        if (_isLoadingHubLearners)
          const Center(
            child: Padding(
              padding: EdgeInsets.all(32),
              child: CircularProgressIndicator(color: Color(0xFFFFFC00)),
            ),
          )
        else if (_hubLearners.isEmpty)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(32),
              child: Column(
                children: [
                  const Text('👤', style: TextStyle(fontSize: 40)),
                  const SizedBox(height: 12),
                  const Text('No learners found.',
                      style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
          )
        else
          ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: _hubLearners.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (context, index) {
              final item = _hubLearners[index];
              final profile = item['profile'] as Map<String, dynamic>?;
              final name = profile?['name']?.toString() ?? 'Learner';
              final photo = profile?['profile_image_url']?.toString();
              final day = profile?['learning_day']?.toString() ?? '1';
              final isManual = item['is_manual'] == true;
              final assignedGroup =
                  item['assigned_group'] as EnglishHubLevelGroup?;
              final currentGroup =
                  item['current_group'] as EnglishHubLevelGroup?;
              final activeGroup = assignedGroup ?? currentGroup;
              final userId = item['user_id']?.toString() ?? '';

              return Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E242B),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                    color: isManual
                        ? const Color(0xFFFFFC00).withValues(alpha: 0.5)
                        : Colors.white.withValues(alpha: 0.08),
                    width: isManual ? 1.5 : 1,
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          backgroundColor:
                              const Color(0xFFFFFC00).withValues(alpha: 0.2),
                          backgroundImage: (photo != null && photo.isNotEmpty)
                              ? CachedNetworkImageProvider(photo)
                              : null,
                          child: (photo == null || photo.isEmpty)
                              ? Text(
                                  name.isNotEmpty ? name[0].toUpperCase() : 'U',
                                  style:
                                      const TextStyle(color: Color(0xFFFFFC00)))
                              : null,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                name,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold),
                              ),
                              Text(
                                'Learning Level $day',
                                style: const TextStyle(
                                    color: Colors.white60, fontSize: 11),
                              ),
                            ],
                          ),
                        ),
                        // Badge: Manual vs Auto
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: isManual
                                ? const Color(0xFFFFFC00).withValues(alpha: 0.2)
                                : const Color(0xFF10B981)
                                    .withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(
                              color: isManual
                                  ? const Color(0xFFFFFC00)
                                  : const Color(0xFF10B981),
                              width: 1,
                            ),
                          ),
                          child: Text(
                            isManual ? '👑 Manual Override' : '⚡ Auto-Assigned',
                            style: TextStyle(
                              color: isManual
                                  ? const Color(0xFFFFFC00)
                                  : const Color(0xFF10B981),
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 8),
                      decoration: BoxDecoration(
                        color: const Color(0xFF121B22),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Row(
                        children: [
                          Text(activeGroup?.iconEmoji ?? '💬',
                              style: const TextStyle(fontSize: 16)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              activeGroup != null
                                  ? '${activeGroup.groupName} (Lvl ${activeGroup.minLevel}-${activeGroup.maxLevel})'
                                  : 'Not yet joined any group',
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 12),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFFFC00),
                              foregroundColor: Colors.black,
                              padding: const EdgeInsets.symmetric(vertical: 8),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                            ),
                            icon: const Icon(Icons.swap_horiz,
                                size: 16, color: Colors.black),
                            label: const Text(
                              'Move to Another Group',
                              style: TextStyle(
                                  fontWeight: FontWeight.bold, fontSize: 12),
                            ),
                            onPressed: () => _showMoveUserDialog(
                              userId: userId,
                              userName: name,
                              currentGroupName: activeGroup?.groupName,
                              currentGroupId: activeGroup?.groupId,
                            ),
                          ),
                        ),
                        if (isManual) ...[
                          const SizedBox(width: 8),
                          IconButton(
                            icon: const Icon(Icons.restore,
                                color: Colors.orangeAccent, size: 20),
                            tooltip: 'Reset to Auto Level Routing',
                            onPressed: () async {
                              final scaffoldMessenger =
                                  ScaffoldMessenger.of(context);
                              final ok = await EnglishHubLevelGroupService
                                  .resetUserToAutoLevelRouting(userId);
                              if (ok) {
                                _loadEnglishHubLevelGroups();
                                if (mounted) {
                                  scaffoldMessenger.showSnackBar(
                                    SnackBar(
                                      content: Text(
                                          'Reset $name to automatic level routing'),
                                      backgroundColor: Colors.orange,
                                    ),
                                  );
                                }
                              }
                            },
                          ),
                        ],
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
      ],
    );
  }

  /// 👑 Dialog: Move/Assign Learner to Any Group (Manual Admin Override)
  void _showMoveUserDialog({
    required String userId,
    required String userName,
    String? currentGroupName,
    String? currentGroupId,
  }) {
    EnglishHubLevelGroup? selectedGroup;
    if (_englishHubLevelGroups.isNotEmpty) {
      selectedGroup = _englishHubLevelGroups.firstWhere(
        (g) => g.groupId == currentGroupId,
        orElse: () => _englishHubLevelGroups.first,
      );
    }

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: const Color(0xFF1E242B),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Row(
            children: [
              const Text('👑', style: TextStyle(fontSize: 22)),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Move Learner',
                      style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.bold),
                    ),
                    Text(
                      userName,
                      style: const TextStyle(
                          color: Color(0xFFFFFC00), fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (currentGroupName != null)
                  Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.05),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.info_outline,
                            color: Colors.white60, size: 16),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Current: $currentGroupName',
                            style: const TextStyle(
                                color: Colors.white70, fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                  ),
                const Text(
                  'Select target English Hub cohort. The user will be automatically removed from their previous group so they remain in ONE group only.',
                  style: TextStyle(color: Colors.white60, fontSize: 11),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF11171D),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                        color: const Color(0xFFFFFC00).withValues(alpha: 0.4)),
                  ),
                  child: DropdownButtonHideUnderline(
                    child: DropdownButton<EnglishHubLevelGroup>(
                      isExpanded: true,
                      dropdownColor: const Color(0xFF1E242B),
                      value: selectedGroup,
                      items: _englishHubLevelGroups.map((g) {
                        return DropdownMenuItem<EnglishHubLevelGroup>(
                          value: g,
                          child: Row(
                            children: [
                              Text(g.iconEmoji,
                                  style: const TextStyle(fontSize: 16)),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  g.groupName,
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 13),
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFFC00)
                                      .withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  'Lvl ${g.minLevel}-${g.maxLevel}',
                                  style: const TextStyle(
                                      color: Color(0xFFFFFC00), fontSize: 10),
                                ),
                              ),
                            ],
                          ),
                        );
                      }).toList(),
                      onChanged: (val) {
                        if (val != null)
                          setDialogState(() => selectedGroup = val);
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            OutlinedButton(
              style: OutlinedButton.styleFrom(
                foregroundColor: Colors.orangeAccent,
                side: const BorderSide(color: Colors.orangeAccent),
              ),
              onPressed: () async {
                final scaffoldMessenger = ScaffoldMessenger.of(context);
                Navigator.pop(context);
                final ok = await EnglishHubLevelGroupService
                    .resetUserToAutoLevelRouting(userId);
                if (ok) {
                  _loadEnglishHubLevelGroups();
                  if (mounted) {
                    scaffoldMessenger.showSnackBar(
                      SnackBar(
                          content: Text(
                              'Reset $userName to automatic level routing'),
                          backgroundColor: Colors.orange),
                    );
                  }
                }
              },
              child:
                  const Text('Reset to Auto', style: TextStyle(fontSize: 11)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFFC00),
                foregroundColor: Colors.black,
              ),
              onPressed: () async {
                if (selectedGroup == null) return;
                final scaffoldMessenger = ScaffoldMessenger.of(context);
                Navigator.pop(context);
                final ok = await EnglishHubLevelGroupService.assignUserToGroup(
                  userId: userId,
                  targetGroupId: selectedGroup!.groupId,
                  notes: 'Manually assigned via Admin Studio',
                );
                if (ok) {
                  _loadEnglishHubLevelGroups();
                  if (mounted) {
                    scaffoldMessenger.showSnackBar(
                      SnackBar(
                        content: Text(
                            'Transferred $userName to ${selectedGroup!.groupName}'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                }
              },
              child: const Text('Confirm Move',
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLevelGroupCard(EnglishHubLevelGroup g, int memberCount) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF1E242B),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: g.isActive
              ? const Color(0xFFFFFC00).withValues(alpha: 0.25)
              : Colors.white.withValues(alpha: 0.08),
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFC00).withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                  border: Border.all(
                      color: const Color(0xFFFFFC00).withValues(alpha: 0.4)),
                ),
                alignment: Alignment.center,
                child: Text(g.iconEmoji, style: const TextStyle(fontSize: 20)),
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
                            g.groupName,
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        // Level Range Pill
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFFC00),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'Lvl ${g.minLevel} - ${g.maxLevel}',
                            style: const TextStyle(
                              color: Colors.black,
                              fontSize: 10.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          g.stageTitle,
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 12),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 1),
                          decoration: BoxDecoration(
                            color: Colors.blueAccent.withValues(alpha: 0.15),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            g.tagBadge,
                            style: const TextStyle(
                                color: Colors.lightBlueAccent, fontSize: 10),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Metadata & Controls Row
          Row(
            children: [
              // Member count indicator
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.05),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.people,
                        size: 13, color: Color(0xFFFFFC00)),
                    const SizedBox(width: 4),
                    Text(
                      '$memberCount active learners',
                      style:
                          const TextStyle(color: Colors.white70, fontSize: 11),
                    ),
                  ],
                ),
              ),
              const Spacer(),
              // Active toggle
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    g.isActive ? 'Active' : 'Inactive',
                    style: TextStyle(
                      color: g.isActive ? const Color(0xFF10B981) : Colors.grey,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  Transform.scale(
                    scale: 0.75,
                    child: Switch(
                      value: g.isActive,
                      activeThumbColor: const Color(0xFFFFFC00),
                      onChanged: (val) async {
                        await EnglishHubLevelGroupService.updateLevelGroup(
                          id: g.id,
                          groupId: g.groupId,
                          groupName: g.groupName,
                          minLevel: g.minLevel,
                          maxLevel: g.maxLevel,
                          stageTitle: g.stageTitle,
                          tagBadge: g.tagBadge,
                          iconEmoji: g.iconEmoji,
                          isActive: val,
                        );
                        _loadEnglishHubLevelGroups();
                      },
                    ),
                  ),
                ],
              ),
            ],
          ),
          const Divider(color: Colors.white12, height: 16),

          // Action Buttons
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFFC00),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 9),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                  ),
                  icon: const Icon(Icons.chat_bubble_outline,
                      size: 15, color: Colors.black),
                  label: const Text(
                    'Open Chat (Admin)',
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 11.5),
                  ),
                  onPressed: () {
                    setState(() => _selectedHubGroupForAdminChat = g);
                  },
                ),
              ),
              const SizedBox(width: 8),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  side: BorderSide(color: Colors.white.withValues(alpha: 0.2)),
                  padding:
                      const EdgeInsets.symmetric(vertical: 9, horizontal: 10),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                icon:
                    const Icon(Icons.tune, size: 14, color: Color(0xFFFFFC00)),
                label: const Text('Edit Range', style: TextStyle(fontSize: 11)),
                onPressed: () => _showEditGroupDialog(g),
              ),
              const SizedBox(width: 6),
              IconButton(
                icon: const Icon(Icons.people_outline,
                    color: Colors.white70, size: 18),
                tooltip: 'View Members',
                onPressed: () => _showGroupMembersSheet(g),
              ),
              IconButton(
                icon: const Icon(Icons.delete_outline,
                    color: Colors.redAccent, size: 18),
                tooltip: 'Delete Group',
                onPressed: () => _confirmDeleteGroup(g),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// ➕ Dialog: Create Custom Bracket
  void _showCreateCustomGroupDialog() {
    final nameCtrl = TextEditingController(text: 'English Hub (Lvl )');
    final minCtrl = TextEditingController(text: '1');
    final maxCtrl = TextEditingController(text: '5');
    final titleCtrl = TextEditingController(text: 'Custom Focus Cohort');
    final tagCtrl = TextEditingController(text: 'Special Stage');
    final emojiCtrl = TextEditingController(text: '💬');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E242B),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Text('➕', style: TextStyle(fontSize: 20)),
            const SizedBox(width: 8),
            Text(
              'Add Custom Level Bracket',
              style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.bold),
            ),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Create custom level ranges to sub-divide cohorts as user volume grows.',
                style: TextStyle(color: Colors.white60, fontSize: 12),
              ),
              const SizedBox(height: 14),
              TextField(
                controller: nameCtrl,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Group Name',
                  labelStyle: TextStyle(color: Color(0xFFFFFC00)),
                  filled: true,
                  fillColor: Color(0xFF11171D),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: minCtrl,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        labelText: 'Min Level',
                        labelStyle: TextStyle(color: Colors.white70),
                        filled: true,
                        fillColor: Color(0xFF11171D),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: TextField(
                      controller: maxCtrl,
                      keyboardType: TextInputType.number,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        labelText: 'Max Level',
                        labelStyle: TextStyle(color: Colors.white70),
                        filled: true,
                        fillColor: Color(0xFF11171D),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              TextField(
                controller: titleCtrl,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                  labelText: 'Stage Subtitle / Description',
                  labelStyle: TextStyle(color: Colors.white70),
                  filled: true,
                  fillColor: Color(0xFF11171D),
                ),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: tagCtrl,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        labelText: 'Tag / Badge',
                        labelStyle: TextStyle(color: Colors.white70),
                        filled: true,
                        fillColor: Color(0xFF11171D),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    flex: 1,
                    child: TextField(
                      controller: emojiCtrl,
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                        labelText: 'Emoji',
                        labelStyle: TextStyle(color: Colors.white70),
                        filled: true,
                        fillColor: Color(0xFF11171D),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFFFC00),
              foregroundColor: Colors.black,
            ),
            onPressed: () async {
              final min = int.tryParse(minCtrl.text.trim()) ?? 1;
              final max = int.tryParse(maxCtrl.text.trim()) ?? 5;
              final name = nameCtrl.text.trim();
              final scaffoldMessenger = ScaffoldMessenger.of(context);
              if (name.isEmpty || min > max) {
                scaffoldMessenger.showSnackBar(
                  const SnackBar(
                      content: Text('Invalid level range or empty name'),
                      backgroundColor: Colors.red),
                );
                return;
              }
              Navigator.pop(context);
              final res =
                  await EnglishHubLevelGroupService.createCustomLevelGroup(
                groupName: name,
                minLevel: min,
                maxLevel: max,
                stageTitle: titleCtrl.text.trim(),
                tagBadge: tagCtrl.text.trim(),
                iconEmoji: emojiCtrl.text.trim().isNotEmpty
                    ? emojiCtrl.text.trim()
                    : '💬',
              );
              if (res != null) {
                _loadEnglishHubLevelGroups();
                if (mounted) {
                  scaffoldMessenger.showSnackBar(
                    SnackBar(
                        content: Text('Created: ${res.groupName}'),
                        backgroundColor: Colors.green),
                  );
                }
              }
            },
            child: const Text('Create Bracket',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  /// ✏️ Dialog: Edit Group Range / Info
  void _showEditGroupDialog(EnglishHubLevelGroup g) {
    final nameCtrl = TextEditingController(text: g.groupName);
    final minCtrl = TextEditingController(text: '${g.minLevel}');
    final maxCtrl = TextEditingController(text: '${g.maxLevel}');
    final titleCtrl = TextEditingController(text: g.stageTitle);
    final tagCtrl = TextEditingController(text: g.tagBadge);
    final emojiCtrl = TextEditingController(text: g.iconEmoji);
    bool isActive = g.isActive;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          backgroundColor: const Color(0xFF1E242B),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: Row(
            children: [
              Text(g.iconEmoji, style: const TextStyle(fontSize: 20)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Edit Level Bracket',
                  style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: nameCtrl,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Group Name',
                    labelStyle: TextStyle(color: Color(0xFFFFFC00)),
                    filled: true,
                    fillColor: Color(0xFF11171D),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: minCtrl,
                        keyboardType: TextInputType.number,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          labelText: 'Min Level',
                          labelStyle: TextStyle(color: Colors.white70),
                          filled: true,
                          fillColor: Color(0xFF11171D),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: TextField(
                        controller: maxCtrl,
                        keyboardType: TextInputType.number,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          labelText: 'Max Level',
                          labelStyle: TextStyle(color: Colors.white70),
                          filled: true,
                          fillColor: Color(0xFF11171D),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                TextField(
                  controller: titleCtrl,
                  style: const TextStyle(color: Colors.white),
                  decoration: const InputDecoration(
                    labelText: 'Stage Title',
                    labelStyle: TextStyle(color: Colors.white70),
                    filled: true,
                    fillColor: Color(0xFF11171D),
                  ),
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: TextField(
                        controller: tagCtrl,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          labelText: 'Tag / Badge',
                          labelStyle: TextStyle(color: Colors.white70),
                          filled: true,
                          fillColor: Color(0xFF11171D),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      flex: 1,
                      child: TextField(
                        controller: emojiCtrl,
                        style: const TextStyle(color: Colors.white),
                        decoration: const InputDecoration(
                          labelText: 'Emoji',
                          labelStyle: TextStyle(color: Colors.white70),
                          filled: true,
                          fillColor: Color(0xFF11171D),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SwitchListTile(
                  title: const Text('Active Bracket',
                      style: TextStyle(color: Colors.white, fontSize: 13)),
                  value: isActive,
                  activeThumbColor: const Color(0xFFFFFC00),
                  onChanged: (val) => setDialogState(() => isActive = val),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFFC00),
                foregroundColor: Colors.black,
              ),
              onPressed: () async {
                final min = int.tryParse(minCtrl.text.trim()) ?? g.minLevel;
                final max = int.tryParse(maxCtrl.text.trim()) ?? g.maxLevel;
                final name = nameCtrl.text.trim();
                final scaffoldMessenger = ScaffoldMessenger.of(context);
                if (name.isEmpty || min > max) {
                  scaffoldMessenger.showSnackBar(
                    const SnackBar(
                        content: Text('Invalid range'),
                        backgroundColor: Colors.red),
                  );
                  return;
                }
                Navigator.pop(context);
                final ok = await EnglishHubLevelGroupService.updateLevelGroup(
                  id: g.id,
                  groupId: g.groupId,
                  groupName: name,
                  minLevel: min,
                  maxLevel: max,
                  stageTitle: titleCtrl.text.trim(),
                  tagBadge: tagCtrl.text.trim(),
                  iconEmoji: emojiCtrl.text.trim().isNotEmpty
                      ? emojiCtrl.text.trim()
                      : g.iconEmoji,
                  isActive: isActive,
                );
                if (ok) {
                  _loadEnglishHubLevelGroups();
                  if (mounted) {
                    scaffoldMessenger.showSnackBar(
                      const SnackBar(
                          content: Text('Bracket updated successfully!'),
                          backgroundColor: Colors.green),
                    );
                  }
                }
              },
              child: const Text('Save Changes',
                  style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  /// 👥 Sheet: Show Active Members
  void _showGroupMembersSheet(EnglishHubLevelGroup g) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF1E242B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return DraggableScrollableSheet(
          initialChildSize: 0.6,
          maxChildSize: 0.9,
          minChildSize: 0.4,
          expand: false,
          builder: (context, scrollCtrl) {
            return FutureBuilder<List<Map<String, dynamic>>>(
              future: EnglishHubLevelGroupService.getGroupMembersWithLevel(
                  g.groupId),
              builder: (context, snapshot) {
                return Column(
                  children: [
                    Container(
                      margin: const EdgeInsets.only(top: 12, bottom: 8),
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Text(g.iconEmoji,
                              style: const TextStyle(fontSize: 22)),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  g.groupName,
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  'Level ${g.minLevel} - ${g.maxLevel} Active Cohort Members',
                                  style: const TextStyle(
                                      color: Color(0xFFFFFC00), fontSize: 11),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Divider(color: Colors.white12, height: 1),
                    Expanded(
                      child: snapshot.connectionState == ConnectionState.waiting
                          ? const Center(
                              child: CircularProgressIndicator(
                                  color: Color(0xFFFFFC00)))
                          : (snapshot.data == null || snapshot.data!.isEmpty)
                              ? const Center(
                                  child: Text(
                                      'No active members currently in this level bracket.',
                                      style: TextStyle(color: Colors.white60)),
                                )
                              : ListView.separated(
                                  controller: scrollCtrl,
                                  itemCount: snapshot.data!.length,
                                  separatorBuilder: (_, __) => const Divider(
                                      color: Colors.white10, height: 1),
                                  itemBuilder: (context, index) {
                                    final m = snapshot.data![index];
                                    final profile =
                                        m['profile'] as Map<String, dynamic>?;
                                    final name = profile?['name']?.toString() ??
                                        'Learner';
                                    final photo = profile?['profile_image_url']
                                        ?.toString();
                                    final learningDay =
                                        profile?['learning_day']?.toString() ??
                                            '1';
                                    final role =
                                        m['role']?.toString() ?? 'member';

                                    return ListTile(
                                      leading: CircleAvatar(
                                        backgroundColor: const Color(0xFFFFFC00)
                                            .withValues(alpha: 0.2),
                                        backgroundImage: (photo != null &&
                                                photo.isNotEmpty)
                                            ? CachedNetworkImageProvider(photo)
                                            : null,
                                        child: (photo == null || photo.isEmpty)
                                            ? Text(
                                                name.isNotEmpty
                                                    ? name[0].toUpperCase()
                                                    : 'U',
                                                style: const TextStyle(
                                                    color: Color(0xFFFFFC00)))
                                            : null,
                                      ),
                                      title: Text(name,
                                          style: const TextStyle(
                                              color: Colors.white,
                                              fontSize: 14)),
                                      subtitle: Text(
                                        'Day $learningDay • Role: $role',
                                        style: const TextStyle(
                                            color: Colors.white60,
                                            fontSize: 11),
                                      ),
                                      trailing: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 8, vertical: 4),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFFFFC00)
                                                  .withValues(alpha: 0.15),
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: Text(
                                              'Lvl $learningDay',
                                              style: const TextStyle(
                                                color: Color(0xFFFFFC00),
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 4),
                                          IconButton(
                                            icon: const Icon(Icons.swap_horiz,
                                                color: Color(0xFFFFFC00),
                                                size: 18),
                                            tooltip: 'Move to another group',
                                            onPressed: () {
                                              final userId =
                                                  m['user_id']?.toString() ??
                                                      '';
                                              _showMoveUserDialog(
                                                userId: userId,
                                                userName: name,
                                                currentGroupName: g.groupName,
                                                currentGroupId: g.groupId,
                                              );
                                            },
                                          ),
                                        ],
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
      },
    );
  }

  /// 🗑️ Confirm Delete Bracket
  void _confirmDeleteGroup(EnglishHubLevelGroup g) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E242B),
        title: const Text('Delete Level Bracket?',
            style: TextStyle(color: Colors.white)),
        content: Text(
          'Are you sure you want to delete "${g.groupName}" (Lvl ${g.minLevel} - ${g.maxLevel})? '
          'Existing messages in the group will be archived.',
          style: const TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () async {
              final scaffoldMessenger = ScaffoldMessenger.of(context);
              Navigator.pop(context);
              final ok = await EnglishHubLevelGroupService.deleteLevelGroup(
                id: g.id,
                groupId: g.groupId,
              );
              if (ok) {
                _loadEnglishHubLevelGroups();
                if (mounted) {
                  scaffoldMessenger.showSnackBar(
                    SnackBar(
                        content: Text('Deleted ${g.groupName}'),
                        backgroundColor: Colors.orange),
                  );
                }
              }
            },
            child: const Text('Delete', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  /// 🔄 Confirm Seed Defaults
  void _confirmSeedDefaults() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color(0xFF1E242B),
        title: const Text('Provision Default Brackets?',
            style: TextStyle(color: Colors.white)),
        content: const Text(
          'This will ensure all standard cohorts (Level 1-6, Level 6-11, and 5-level increments up to Day 90) '
          'exist in the system. Custom groups will not be overwritten.',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFFC00),
                foregroundColor: Colors.black),
            onPressed: () async {
              final scaffoldMessenger = ScaffoldMessenger.of(context);
              Navigator.pop(context);
              await EnglishHubLevelGroupService.seedDefaultLevelGroups();
              _loadEnglishHubLevelGroups();
              if (mounted) {
                scaffoldMessenger.showSnackBar(
                  const SnackBar(
                      content: Text('Default level brackets provisioned!'),
                      backgroundColor: Colors.green),
                );
              }
            },
            child: const Text('Provision',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _buildELearningTab() {
    if (_showCourseRequests) {
      return _buildCourseRequestsView();
    }
    if (selectedCourseForCurriculum != null) {
      return _buildCurriculumView();
    }
    return _buildCourseListView();
  }

  // Course List View
  Widget _buildCourseListView() {
    return Column(
      children: [
        // View Course Requests Button
        Container(
          margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          width: double.infinity,
          child: ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF2B2B2B),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
            ),
            icon: const Icon(Icons.inbox, color: Colors.blue),
            label: const Text('View Publisher Requests',
                style: TextStyle(
                    color: Colors.white, fontWeight: FontWeight.bold)),
            onPressed: () {
              setState(() => _showCourseRequests = true);
              _loadCourseRequests();
            },
          ),
        ),
        // E-Learning Unlock Toggle Card
        Container(
          margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Color(0xFFFFFC00).withOpacity(0.3)),
          ),
          child: Row(
            children: [
              const Icon(Icons.school, color: Color(0xFFFFFC00)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Unlock E-Learning Academy',
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _elearningUnlocked
                          ? 'Unlocked (Academy is publicly available)'
                          : 'Locked (Shows "Coming Soon" alert to users)',
                      style: const TextStyle(color: Colors.grey, fontSize: 11),
                    ),
                  ],
                ),
              ),
              Switch(
                value: _elearningUnlocked,
                activeTrackColor: Color(0xFFFFFC00).withOpacity(0.3),
                activeColor: Color(0xFFFFFC00),
                onChanged: (val) => _toggleElearningUnlock(val),
              ),
            ],
          ),
        ),
        // T-Shirt Printing Unlock Toggle Card
        Container(
          margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.grey[900],
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Color(0xFFFFFC00).withOpacity(0.3)),
          ),
          child: Row(
            children: [
              const Icon(Icons.checkroom, color: Color(0xFFFFFC00)),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Unlock T-Shirt Printing Shop',
                      style: TextStyle(
                          color: Colors.white, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _printingUnlocked
                          ? 'Unlocked (Print Shop is publicly available)'
                          : 'Locked (Shows "Coming Soon" alert to users)',
                      style: const TextStyle(color: Colors.grey, fontSize: 11),
                    ),
                  ],
                ),
              ),
              Switch(
                value: _printingUnlocked,
                activeTrackColor: Color(0xFFFFFC00).withOpacity(0.3),
                activeColor: Color(0xFFFFFC00),
                onChanged: (val) => _togglePrintingUnlock(val),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Course Catalog',
                    style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${allCourses.length} Courses available',
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFFFFFC00),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                icon: const Icon(Icons.add, color: Colors.black, size: 20),
                label: const Text(
                  'Add Course',
                  style: TextStyle(
                      color: Colors.black, fontWeight: FontWeight.bold),
                ),
                onPressed: () => _showCourseDialog(),
              ),
            ],
          ),
        ),
        Expanded(
          child: isLoadingCourses
              ? const Center(
                  child: CircularProgressIndicator(color: Color(0xFFFFFC00)))
              : allCourses.isEmpty
                  ? _buildEmptyState(
                      icon: Icons.school_outlined,
                      title: 'No Courses Found',
                      subtitle:
                          'Get started by creating your very first e-learning course.',
                      actionText: 'Create Course',
                      onAction: () => _showCourseDialog(),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      itemCount: allCourses.length,
                      itemBuilder: (context, index) {
                        final course = allCourses[index];
                        final thumbnail = course['thumbnail'] ?? '';
                        final price = course['price'] ?? '0';
                        final retail = course['retail_price'] ?? '0';
                        final language = course['language'] ?? 'Malayalam';

                        return Container(
                          margin: const EdgeInsets.only(bottom: 16),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey[900],
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.white10),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(12),
                                child: thumbnail.isNotEmpty
                                    ? CachedNetworkImage(
                                        imageUrl: thumbnail,
                                        width: 90,
                                        height: 90,
                                        fit: BoxFit.cover,
                                        placeholder: (context, url) =>
                                            Container(
                                          color: Colors.grey[800],
                                          child: const Center(
                                              child: CircularProgressIndicator(
                                                  color: Color(0xFFFFFC00))),
                                        ),
                                        errorWidget: (context, url, error) =>
                                            Container(
                                          color: Colors.grey[800],
                                          child: const Icon(
                                              Icons.image_not_supported,
                                              color: Colors.grey),
                                        ),
                                      )
                                    : Container(
                                        color: Colors.grey[800],
                                        width: 90,
                                        height: 90,
                                        child: const Icon(Icons.image,
                                            color: Colors.grey),
                                      ),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      course['title'] ?? 'Untitled Course',
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      course['description'] ??
                                          'No description provided.',
                                      style: const TextStyle(
                                          color: Colors.white70, fontSize: 12),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 8),
                                    Wrap(
                                      spacing: 8,
                                      runSpacing: 4,
                                      children: [
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 4),
                                          decoration: BoxDecoration(
                                            color: Color(0xFFFFFC00)
                                                .withOpacity(0.1),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: Text(
                                            '₹$price',
                                            style: const TextStyle(
                                                color: Color(0xFFFFFC00),
                                                fontSize: 11,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                        if (retail != '0' && retail != price)
                                          Text(
                                            '₹$retail',
                                            style: const TextStyle(
                                              color: Colors.grey,
                                              fontSize: 11,
                                              decoration:
                                                  TextDecoration.lineThrough,
                                            ),
                                          ),
                                        Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 8, vertical: 4),
                                          decoration: BoxDecoration(
                                            color: Colors.blue.withOpacity(0.1),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: Text(
                                            language,
                                            style: const TextStyle(
                                                color: Colors.blue,
                                                fontSize: 11),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 12),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        TextButton.icon(
                                          icon: const Icon(Icons.list_alt,
                                              size: 16,
                                              color: Color(0xFFFFFC00)),
                                          label: const Text('Curriculum',
                                              style: TextStyle(
                                                  color: Color(0xFFFFFC00),
                                                  fontSize: 12)),
                                          onPressed: () {
                                            setState(() {
                                              selectedCourseForCurriculum =
                                                  course;
                                            });
                                            _loadLessons(course['id']);
                                          },
                                        ),
                                        TextButton.icon(
                                          icon: const Icon(Icons.edit,
                                              size: 16, color: Colors.blue),
                                          label: const Text('Edit',
                                              style: TextStyle(
                                                  color: Colors.blue,
                                                  fontSize: 12)),
                                          onPressed: () =>
                                              _showCourseDialog(course: course),
                                        ),
                                        TextButton.icon(
                                          icon: const Icon(Icons.delete_outline,
                                              size: 16, color: Colors.red),
                                          label: const Text('Delete',
                                              style: TextStyle(
                                                  color: Colors.red,
                                                  fontSize: 12)),
                                          onPressed: () =>
                                              _deleteCourse(course['id']),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
        ),
      ],
    );
  }

  // Curriculum View (Lesson list inside a course)
  Widget _buildCurriculumView() {
    final course = selectedCourseForCurriculum!;
    final courseId = course['id'];

    return Column(
      children: [
        // Back Header
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.grey[900]?.withOpacity(0.5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextButton.icon(
                icon: const Icon(Icons.arrow_back, color: Color(0xFFFFFC00)),
                label: const Text('Back to Courses',
                    style: TextStyle(color: Color(0xFFFFFC00))),
                onPressed: () {
                  setState(() {
                    selectedCourseForCurriculum = null;
                  });
                },
              ),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          course['title'] ?? 'Course Curriculum',
                          style: const TextStyle(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                        const SizedBox(height: 2),
                        const Text(
                          'Drag, add, edit, or delete video lessons below.',
                          style: TextStyle(color: Colors.grey, fontSize: 11),
                        ),
                      ],
                    ),
                  ),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xFFFFFC00),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 14, vertical: 10),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    icon: const Icon(Icons.add, color: Colors.black, size: 18),
                    label: const Text('Add Lesson',
                        style: TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 13)),
                    onPressed: () => _showLessonDialog(courseId),
                  ),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: isLoadingLessons
              ? const Center(
                  child: CircularProgressIndicator(color: Color(0xFFFFFC00)))
              : courseLessons.isEmpty
                  ? _buildEmptyState(
                      icon: Icons.video_library_outlined,
                      title: 'No Lessons Added',
                      subtitle:
                          'Add educational video lessons to complete your curriculum.',
                      actionText: 'Add Lesson',
                      onAction: () => _showLessonDialog(courseId),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: courseLessons.length,
                      itemBuilder: (context, index) {
                        final lesson = courseLessons[index];
                        final thumb = lesson['thamnail_url'] ??
                            ''; // Note database spelling
                        final video = lesson['video_url'] ?? '';

                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey[900],
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: Colors.white10),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: Color(0xFFFFFC00).withOpacity(0.1),
                                  shape: BoxShape.circle,
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  '${index + 1}',
                                  style: const TextStyle(
                                      color: Color(0xFFFFFC00),
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      lesson['title'] ?? 'Untitled Lesson',
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 14),
                                    ),
                                    if (lesson['content'] != null &&
                                        lesson['content']
                                            .toString()
                                            .isNotEmpty) ...[
                                      const SizedBox(height: 4),
                                      Text(
                                        lesson['content'],
                                        style: const TextStyle(
                                            color: Colors.white70,
                                            fontSize: 12),
                                      ),
                                    ],
                                    const SizedBox(height: 8),
                                    Row(
                                      children: [
                                        const Icon(Icons.videocam,
                                            color: Colors.grey, size: 14),
                                        const SizedBox(width: 6),
                                        Expanded(
                                          child: Text(
                                            video.isNotEmpty
                                                ? 'Video linked'
                                                : 'No video link',
                                            style: TextStyle(
                                                color: video.isNotEmpty
                                                    ? Colors.green
                                                    : Colors.red,
                                                fontSize: 11),
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 8),
                                    Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        TextButton.icon(
                                          icon: const Icon(Icons.edit,
                                              size: 14, color: Colors.blue),
                                          label: const Text('Edit',
                                              style: TextStyle(
                                                  color: Colors.blue,
                                                  fontSize: 11)),
                                          onPressed: () => _showLessonDialog(
                                              courseId,
                                              lesson: lesson),
                                        ),
                                        TextButton.icon(
                                          icon: const Icon(Icons.delete_outline,
                                              size: 14, color: Colors.red),
                                          label: const Text('Delete',
                                              style: TextStyle(
                                                  color: Colors.red,
                                                  fontSize: 11)),
                                          onPressed: () => _deleteLesson(
                                              lesson['id'], courseId),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              if (thumb.isNotEmpty) ...[
                                const SizedBox(width: 12),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(8),
                                  child: CachedNetworkImage(
                                    imageUrl: thumb,
                                    width: 60,
                                    height: 60,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        );
                      },
                    ),
        ),
      ],
    );
  }

  // Course Requests View
  Widget _buildCourseRequestsView() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.grey[900]?.withOpacity(0.5),
          child: Row(
            children: [
              TextButton.icon(
                icon: const Icon(Icons.arrow_back, color: Color(0xFFFFFC00)),
                label: const Text('Back',
                    style: TextStyle(color: Color(0xFFFFFC00))),
                onPressed: () => setState(() => _showCourseRequests = false),
              ),
              const SizedBox(width: 16),
              const Text('Publisher Requests',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
            ],
          ),
        ),
        Expanded(
          child: isLoadingCourseRequests
              ? const Center(
                  child: CircularProgressIndicator(color: Color(0xFFFFFC00)))
              : courseRequests.isEmpty
                  ? const Center(
                      child: Text('No publish requests yet.',
                          style: TextStyle(color: Colors.grey)))
                  : ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: courseRequests.length,
                      itemBuilder: (context, index) {
                        final req = courseRequests[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.grey[900],
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.white10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(req['creator_name'] ?? 'Unknown',
                                      style: const TextStyle(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 16)),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: req['status'] == 'pending'
                                          ? Colors.orange.withOpacity(0.2)
                                          : req['status'] == 'approved'
                                              ? Colors.green.withOpacity(0.2)
                                              : Colors.red.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      (req['status'] ?? 'pending')
                                          .toString()
                                          .toUpperCase(),
                                      style: TextStyle(
                                        color: req['status'] == 'pending'
                                            ? Colors.orange
                                            : req['status'] == 'approved'
                                                ? Colors.green
                                                : Colors.red,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text('Course Title: ${req['course_title']}',
                                  style: const TextStyle(
                                      color: Color(0xFFFFFC00),
                                      fontWeight: FontWeight.bold)),
                              const SizedBox(height: 8),
                              Text(req['course_description'] ?? '',
                                  style: const TextStyle(
                                      color: Colors.white70, fontSize: 13)),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  if (req['status'] == 'pending') ...[
                                    TextButton.icon(
                                      icon: const Icon(Icons.close,
                                          color: Colors.red, size: 16),
                                      label: const Text('Reject',
                                          style: TextStyle(color: Colors.red)),
                                      onPressed: () =>
                                          _updateCourseRequestStatus(
                                              req['id'], 'rejected'),
                                    ),
                                    const SizedBox(width: 8),
                                    ElevatedButton.icon(
                                      style: ElevatedButton.styleFrom(
                                          backgroundColor: Colors.green),
                                      icon: const Icon(Icons.check,
                                          color: Colors.white, size: 16),
                                      label: const Text('Approve',
                                          style:
                                              TextStyle(color: Colors.white)),
                                      onPressed: () =>
                                          _updateCourseRequestStatus(
                                              req['id'], 'approved'),
                                    ),
                                  ]
                                ],
                              ),
                            ],
                          ),
                        );
                      },
                    ),
        ),
      ],
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String subtitle,
    required String actionText,
    required VoidCallback onAction,
  }) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 64, color: Colors.grey[700]),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: const TextStyle(color: Colors.grey, fontSize: 13),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Color(0xFFFFFC00),
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12)),
              ),
              onPressed: onAction,
              child: Text(actionText,
                  style: const TextStyle(
                      color: Colors.black, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // 🤖 Pocket Robots & AI Bots Admin Controller
  // ==========================================
  Widget _buildRobotsTab() {
    final allRobots = PocketRobotService.getAll90Robots();
    final q = _robotSearchQuery.trim().toLowerCase();
    final filtered = allRobots.where((r) {
      if (q.isEmpty) return true;
      final dynLvl =
          PocketRobotService.getDynamicLevel(r, daysElapsed: _robotDaysElapsed);
      if (r.name.toLowerCase().contains(q)) return true;
      if (r.archetype.label.toLowerCase().contains(q)) return true;
      if (r.cefrRank.toLowerCase().contains(q)) return true;
      if ('level $dynLvl'.contains(q) || '$dynLvl' == q) return true;
      return false;
    }).toList();

    final currentCycle = (_robotDaysElapsed ~/ 90) + 1;
    final currentCycleDay = (_robotDaysElapsed % 90) + 1;

    return RefreshIndicator(
      onRefresh: _loadRobotCycleData,
      color: const Color(0xFFFFFC00),
      backgroundColor: const Color(0xFF1E293B),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // Header card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: const Color(0xFF334155)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFC00).withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.smart_toy_rounded,
                          color: Color(0xFFFFFC00), size: 28),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Pocket Robots Simulation Engine',
                            style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 18,
                                fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'Dynamic 1–90 Day looping system • Real-time Level updates',
                            style: GoogleFonts.outfit(
                                color: Colors.white60, fontSize: 12),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  'Every day at UTC midnight, all 90 robots progress by +1 level. When any robot reaches Level 90, it seamlessly loops back to Level 1, continuously generating simulated active peer community learning.',
                  style:
                      GoogleFonts.outfit(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 16),
                // Stats Badges
                Wrap(
                  spacing: 12,
                  runSpacing: 10,
                  children: [
                    _buildRoboBadge('Total Robots', '90 Bots',
                        Icons.group_work_rounded, const Color(0xFF38BDF8)),
                    _buildRoboBadge('Active Cycle', 'Cycle $currentCycle',
                        Icons.loop_rounded, const Color(0xFFF43F5E)),
                    _buildRoboBadge(
                        'Current Day',
                        'Day $currentCycleDay / 90 🔁',
                        Icons.calendar_month_rounded,
                        const Color(0xFF10B981)),
                    _buildRoboBadge('Days Elapsed', '+$_robotDaysElapsed Days',
                        Icons.history_rounded, const Color(0xFFF59E0B)),
                    _buildRoboBadge(
                        'Active Vibes',
                        '$_activeVibesCount Stories',
                        Icons.auto_awesome_rounded,
                        const Color(0xFFA855F7)),
                  ],
                ),
                const SizedBox(height: 18),
                // Quick Action Controls
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    ElevatedButton.icon(
                      onPressed: () async {
                        final newDays =
                            await PocketRobotService.advanceProgressionByDays(
                                1);
                        if (!mounted) return;
                        setState(() => _robotDaysElapsed = newDays);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                '⏩ Advanced progression by +1 Day! (Total: $newDays Days)'),
                            backgroundColor: const Color(0xFF10B981),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0284C7),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      icon: const Icon(Icons.fast_forward_rounded, size: 16),
                      label: const Text('+1 Day Loop'),
                    ),
                    ElevatedButton.icon(
                      onPressed: () async {
                        final newDays =
                            await PocketRobotService.advanceProgressionByDays(
                                10);
                        if (!mounted) return;
                        setState(() => _robotDaysElapsed = newDays);
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                '⏩ Advanced progression by +10 Days! (Total: $newDays Days)'),
                            backgroundColor: const Color(0xFF0284C7),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF6366F1),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      icon: const Icon(Icons.skip_next_rounded, size: 16),
                      label: const Text('+10 Days'),
                    ),
                    OutlinedButton.icon(
                      onPressed: () async {
                        await PocketRobotService.resetProgression();
                        if (!mounted) return;
                        setState(() => _robotDaysElapsed = 0);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                                '🔄 Robot progression cycle reset to Day 0.'),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white70,
                        side: const BorderSide(color: Colors.white30),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      icon: const Icon(Icons.restart_alt_rounded, size: 16),
                      label: const Text('Reset Cycle'),
                    ),
                    ElevatedButton.icon(
                      onPressed: () async {
                        final myId = supabase.auth.currentUser?.id;
                        if (myId != null) {
                          await PocketRobotService.ensureIncomingRobotRequests(
                              myId, 1);
                          if (!mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                  '💌 Robot Mate Request triggered for current user!'),
                              backgroundColor: Color(0xFF10B981),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        } else {
                          if (!mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                  'Please log in first to receive a robot request.'),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFFC00),
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      icon:
                          const Icon(Icons.mark_email_unread_rounded, size: 16),
                      label: const Text('Trigger Mate Request',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    ElevatedButton.icon(
                      onPressed: () async {
                        final all = PocketRobotService.getAll90Robots();
                        final r = all[math.Random().nextInt(all.length)];
                        await PocketRobotService.generateRobotVibe(
                            robotId: r.id);
                        await _loadRobotCycleData();
                        if (!mounted) return;
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                '✨ Generated authentic Vibe story for ${r.name}!'),
                            backgroundColor: const Color(0xFFA855F7),
                            behavior: SnackBarBehavior.floating,
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFA855F7),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      icon: const Icon(Icons.auto_awesome_rounded, size: 16),
                      label: const Text('Post Robot Vibe'),
                    ),
                    ElevatedButton.icon(
                      onPressed: () async {
                        final myId = supabase.auth.currentUser?.id;
                        if (myId != null) {
                          await PocketRobotService
                              .checkAndTriggerProactiveMatesMessages(myId);
                          if (!mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                  '💬 Dispatched proactive conversational message!'),
                              backgroundColor: Color(0xFF059669),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF059669),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      icon: const Icon(Icons.chat_bubble_outline_rounded,
                          size: 16),
                      label: const Text('Proactive Chat'),
                    ),
                    ElevatedButton.icon(
                      onPressed: () async {
                        final myId = supabase.auth.currentUser?.id;
                        if (myId != null) {
                          await PocketRobotService.runAutonomousHumanEngine(
                              myId);
                          await _loadRobotCycleData();
                          if (!mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                  '🧠 Full Autonomous Human Engine cycle executed!'),
                              backgroundColor: Color(0xFFFFFC00),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE11D48),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      icon: const Icon(Icons.psychology_rounded, size: 16),
                      label: const Text('Run Human Engine',
                          style: TextStyle(fontWeight: FontWeight.bold)),
                    ),
                    FutureBuilder<bool>(
                      future:
                          PocketRankingService.isRobotsEnabledInWorldRanking(),
                      builder: (ctx, snap) {
                        final isBotsOn = snap.data ?? true;
                        return ElevatedButton.icon(
                          onPressed: () async {
                            final current = await PocketRankingService
                                .isRobotsEnabledInWorldRanking();
                            await PocketRankingService
                                .setRobotsEnabledInWorldRanking(!current);
                            if (!mounted) return;
                            setState(() {});
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(!current
                                    ? '🤖 World Mountain Ranking: AI BOTS ENABLED (Mixed in dynamically)'
                                    : '👤 World Mountain Ranking: HUMANS ONLY (AI Bots Excluded from Rank 1..N)'),
                                backgroundColor: !current
                                    ? const Color(0xFF10B981)
                                    : const Color(0xFFEF4444),
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: isBotsOn
                                ? const Color(0xFF059669)
                                : const Color(0xFFDC2626),
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 10),
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                            elevation: 3,
                          ),
                          icon: Icon(
                            isBotsOn
                                ? Icons.smart_toy_rounded
                                : Icons.person_off_rounded,
                            size: 18,
                          ),
                          label: Text(
                            'Global Rank Bots: ${isBotsOn ? "ON (Mixed)" : "OFF (Humans Only)"}',
                            style: const TextStyle(
                                fontWeight: FontWeight.w900, fontSize: 13),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // Search Field
          TextField(
            style: const TextStyle(color: Colors.white),
            decoration: InputDecoration(
              hintText: 'Search 90 robots by name, level, or archetype...',
              hintStyle: const TextStyle(color: Colors.white38),
              prefixIcon: const Icon(Icons.search, color: Color(0xFFFFFC00)),
              filled: true,
              fillColor: const Color(0xFF1E293B),
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
            onChanged: (val) => setState(() => _robotSearchQuery = val),
          ),
          const SizedBox(height: 16),
          // Robot Count indicator
          Text(
            'Showing ${filtered.length} of 90 Pocket Robots',
            style: GoogleFonts.outfit(color: Colors.white54, fontSize: 13),
          ),
          const SizedBox(height: 10),
          // Robot Cards List
          ...filtered.map((r) {
            final dynLvl = PocketRobotService.getDynamicLevel(r,
                daysElapsed: _robotDaysElapsed);
            final cefr = PocketRobotService.getCefrForLevel(dynLvl);
            final isLooped = dynLvl != r.level;

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: isLooped
                      ? const Color(0xFFFFFC00).withValues(alpha: 0.3)
                      : Colors.white10,
                ),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Avatar
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      width: 52,
                      height: 52,
                      color: const Color(0xFF0F172A),
                      child: CachedNetworkImage(
                        imageUrl: r.avatarUrl,
                        fit: BoxFit.cover,
                        placeholder: (ctx, url) => const Center(
                          child: SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Color(0xFFFFFC00)),
                          ),
                        ),
                        errorWidget: (ctx, url, err) => const Center(
                          child: Icon(Icons.smart_toy_rounded,
                              color: Color(0xFFFFFC00)),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  // Details
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                r.name,
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFFC00)
                                    .withValues(alpha: 0.15),
                                borderRadius: BorderRadius.circular(8),
                                border:
                                    Border.all(color: const Color(0xFFFFFC00)),
                              ),
                              child: Text(
                                'Lvl $dynLvl / 90 🔁',
                                style: GoogleFonts.outfit(
                                  color: const Color(0xFFFFFC00),
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 6,
                          runSpacing: 4,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: r.archetype.color.withValues(alpha: 0.2),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                '${r.archetype.icon} ${r.archetype.label}',
                                style: TextStyle(
                                    color: r.archetype.color,
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600),
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              decoration: BoxDecoration(
                                color: Colors.white10,
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: Text(
                                cefr,
                                style: const TextStyle(
                                    color: Colors.white70, fontSize: 11),
                              ),
                            ),
                            if (dynLvl == 90)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  gradient: const LinearGradient(
                                    colors: [
                                      Color(0xFFFFB300),
                                      Color(0xFFFF5252)
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: const Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(Icons.emoji_events_rounded,
                                        color: Colors.white, size: 12),
                                    SizedBox(width: 3),
                                    Text(
                                      'Trophy 🏆',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                            if (isLooped)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF10B981)
                                      .withValues(alpha: 0.2),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  'Base: Lvl ${r.level}',
                                  style: const TextStyle(
                                      color: Color(0xFF10B981), fontSize: 10),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(
                          r.bio,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.outfit(
                              color: Colors.white60, fontSize: 12),
                        ),
                        const SizedBox(height: 10),
                        // Actions
                        Row(
                          children: [
                            ElevatedButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        VerfiedSwitchPage(userId: r.id),
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF0284C7),
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 8),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8)),
                              ),
                              icon: const Icon(Icons.person_outline, size: 14),
                              label: const Text('View Profile',
                                  style: TextStyle(fontSize: 12)),
                            ),
                            const SizedBox(width: 8),
                            OutlinedButton.icon(
                              onPressed: () async {
                                final myId =
                                    supabase.auth.currentUser?.id ?? '';
                                if (myId.isNotEmpty) {
                                  final isM = await PocketMateService.isMate(
                                      myId, r.id);
                                  if (isM) {
                                    final prefs =
                                        await SharedPreferences.getInstance();
                                    final list = prefs.getStringList(
                                            'pocket_mates_$myId') ??
                                        [];
                                    list.remove(r.id);
                                    await prefs.setStringList(
                                        'pocket_mates_$myId', list);
                                    if (!mounted) return;
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                          content: Text(
                                              'Removed ${r.name} from Mates.')),
                                    );
                                  } else {
                                    await PocketRobotService.acceptRobotRequest(
                                        myId: myId, robotId: r.id);
                                    if (!mounted) return;
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text(
                                            'Connected with ${r.name} as Pocket Mate! ✨'),
                                        backgroundColor:
                                            const Color(0xFF10B981),
                                      ),
                                    );
                                  }
                                  setState(() {});
                                }
                              },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white70,
                                side: const BorderSide(color: Colors.white24),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 8),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8)),
                              ),
                              icon: const Icon(Icons.handshake_outlined,
                                  size: 14),
                              label: const Text('Toggle Mate',
                                  style: TextStyle(fontSize: 12)),
                            ),
                            const SizedBox(width: 8),
                            OutlinedButton.icon(
                              onPressed: () async {
                                await PocketRobotService.generateRobotVibe(
                                    robotId: r.id);
                                await _loadRobotCycleData();
                                if (!mounted) return;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                        '📸 Posted vibe story for ${r.name}!'),
                                    backgroundColor: const Color(0xFFA855F7),
                                  ),
                                );
                              },
                              style: OutlinedButton.styleFrom(
                                foregroundColor: const Color(0xFFA855F7),
                                side:
                                    const BorderSide(color: Color(0xFFA855F7)),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 8),
                                shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8)),
                              ),
                              icon: const Icon(Icons.auto_awesome, size: 14),
                              label: const Text('Post Vibe',
                                  style: TextStyle(fontSize: 12)),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildRoboBadge(String title, String val, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color.withValues(alpha: 0.3)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 16),
          const SizedBox(width: 6),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: TextStyle(
                      color: color.withValues(alpha: 0.8), fontSize: 10)),
              Text(val,
                  style: TextStyle(
                      color: color, fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAdMobMonitoringCard() {
    final admob = PocketAdMobService.instance;
    final telemetry = admob.telemetry;
    final isInitialized = admob.isSdkInitialized;

    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1E293B),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
            color: const Color(0xFF38BDF8).withValues(alpha: 0.3), width: 1.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFF38BDF8).withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.ads_click_rounded,
                    color: Color(0xFF38BDF8), size: 22),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Google AdMob Live Telemetry',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: isInitialized
                                ? const Color(0xFF10B981).withValues(alpha: 0.2)
                                : Colors.red.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(6),
                            border: Border.all(
                              color: isInitialized
                                  ? const Color(0xFF10B981)
                                  : Colors.red,
                              width: 0.8,
                            ),
                          ),
                          child: Text(
                            isInitialized ? 'ONLINE / INITIALIZED' : 'STANDBY',
                            style: TextStyle(
                              color: isInitialized
                                  ? const Color(0xFF34D399)
                                  : Colors.redAccent,
                              fontSize: 9.5,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'Real production telemetry, fill rates & policy diagnostics',
                      style: GoogleFonts.inter(
                          color: Colors.white54, fontSize: 11),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.refresh_rounded,
                    color: Color(0xFF38BDF8), size: 20),
                tooltip: 'Refresh Telemetry',
                onPressed: () => setState(() {}),
              ),
            ],
          ),

          const SizedBox(height: 16),
          const Divider(color: Colors.white12, height: 1),
          const SizedBox(height: 14),

          // Platform & Configuration Info Chips
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _buildAdMobChip(
                icon: Platform.isAndroid
                    ? Icons.android_rounded
                    : Icons.apple_rounded,
                label: Platform.isAndroid ? 'Android OS' : 'iOS / Other',
                color: const Color(0xFF10B981),
              ),
              _buildAdMobChip(
                icon: Icons.tag_rounded,
                label: 'App v1.0.156 (331)',
                color: const Color(0xFFA855F7),
              ),
              _buildAdMobChip(
                icon: Icons.fingerprint_rounded,
                label: 'App ID: ...4762910426',
                color: const Color(0xFFF59E0B),
              ),
              _buildAdMobChip(
                icon: Icons.shield_rounded,
                label: 'VIP Suppression: Active',
                color: const Color(0xFFEC4899),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Primary Performance Metrics Grid (4 items)
          Row(
            children: [
              Expanded(
                child: _buildMetricTile(
                  label: 'TOTAL REQUESTS',
                  value: '${telemetry.totalRequests}',
                  icon: Icons.send_rounded,
                  color: const Color(0xFF38BDF8),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildMetricTile(
                  label: 'ADS LOADED',
                  value: '${telemetry.totalLoads}',
                  icon: Icons.check_circle_rounded,
                  color: const Color(0xFF34D399),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildMetricTile(
                  label: 'IMPRESSIONS',
                  value: '${telemetry.totalImpressions}',
                  icon: Icons.visibility_rounded,
                  color: const Color(0xFFFBBF24),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildMetricTile(
                  label: 'FILL RATE',
                  value: '${telemetry.fillRatePercent.toStringAsFixed(1)}%',
                  icon: Icons.pie_chart_rounded,
                  color: telemetry.fillRatePercent > 50
                      ? const Color(0xFF34D399)
                      : (telemetry.totalRequests == 0
                          ? Colors.white54
                          : const Color(0xFFFB7185)),
                ),
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Failure / No-Fill Secondary Row
          Row(
            children: [
              Expanded(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.red.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(10),
                    border:
                        Border.all(color: Colors.red.withValues(alpha: 0.2)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.error_outline_rounded,
                          color: Color(0xFFFB7185), size: 18),
                      const SizedBox(width: 8),
                      Text('Failed Loads: ',
                          style: GoogleFonts.inter(
                              color: Colors.white70, fontSize: 11.5)),
                      Text('${telemetry.totalFails}',
                          style: GoogleFonts.inter(
                              color: const Color(0xFFFB7185),
                              fontSize: 12,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(10),
                    border:
                        Border.all(color: Colors.amber.withValues(alpha: 0.2)),
                  ),
                  child: Row(
                    children: [
                      const Icon(Icons.hourglass_empty_rounded,
                          color: Color(0xFFFBBF24), size: 18),
                      const SizedBox(width: 8),
                      Text('No-Fill (Code 3): ',
                          style: GoogleFonts.inter(
                              color: Colors.white70, fontSize: 11.5)),
                      Text('${telemetry.totalNoFills}',
                          style: GoogleFonts.inter(
                              color: const Color(0xFFFBBF24),
                              fontSize: 12,
                              fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // Real Diagnostics Message Banner
          if (telemetry.latestErrorMessage != null ||
              telemetry.latestErrorCode != null) ...[
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: telemetry.latestErrorCode == '3'
                      ? const Color(0xFFF59E0B).withValues(alpha: 0.5)
                      : Colors.red.withValues(alpha: 0.4),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        telemetry.latestErrorCode == '3'
                            ? Icons.info_outline_rounded
                            : Icons.warning_amber_rounded,
                        color: telemetry.latestErrorCode == '3'
                            ? const Color(0xFFF59E0B)
                            : const Color(0xFFFB7185),
                        size: 16,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        telemetry.latestErrorCode == '3'
                            ? 'AdMob Status: ERROR_CODE_NO_FILL (Code 3)'
                            : 'Latest Error [Code: ${telemetry.latestErrorCode ?? "N/A"}]',
                        style: GoogleFonts.inter(
                          color: telemetry.latestErrorCode == '3'
                              ? const Color(0xFFF59E0B)
                              : const Color(0xFFFB7185),
                          fontWeight: FontWeight.bold,
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    telemetry.latestErrorCode == '3'
                        ? 'Google AdMob servers had no inventory for this request right now. Common reasons: (1) Ad unit is newly created (takes up to 24-48 hrs to ramp up), (2) App-ads.txt / Play Store link pending verification, (3) Account payment profile incomplete.'
                        : (telemetry.latestErrorMessage ??
                            'Unknown error occurred while fetching ad.'),
                    style: GoogleFonts.inter(
                        color: Colors.white70, fontSize: 11, height: 1.35),
                  ),
                  if (telemetry.lastFailureTime != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        'Time: ${telemetry.lastFailureTime!.toLocal().toString().split(".")[0]}',
                        style: const TextStyle(
                            color: Colors.white38, fontSize: 10),
                      ),
                    ),
                ],
              ),
            ),
          ],

          const SizedBox(height: 18),

          // Placement Inventory List
          Text(
            'Placement Health & Ad Units',
            style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 13.5,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),

          _buildPlacementRow(
            title: 'Standard Sticky Banner Ad',
            type: 'Banner (320x50 Standard / Adaptive)',
            unitId: PocketAdMobService.prodStandardBannerAdUnitId,
            metric: telemetry.placementMetrics['banner'],
          ),
          _buildPlacementRow(
            title: 'Global Ranking In-Feed Ad',
            type: 'Banner (300x250 Medium Rectangle)',
            unitId: PocketAdMobService.prodRankingAdUnitId,
            metric: telemetry.placementMetrics['ranking'],
          ),
          _buildPlacementRow(
            title: 'Home Feed Native Ad',
            type: 'Native Advanced (pocketNativeCardFactory)',
            unitId: PocketAdMobService.prodNativeHomeAdUnitId,
            metric: telemetry.placementMetrics['home'],
          ),
          _buildPlacementRow(
            title: 'Learning Step Interstitial',
            type: 'Full Screen Interstitial',
            unitId: PocketAdMobService.prodLearningStepInterstitialId,
            metric: telemetry.placementMetrics['learningStep'],
          ),
          _buildPlacementRow(
            title: 'Day Completion Interstitial',
            type: 'Full Screen Interstitial',
            unitId: PocketAdMobService.prodDayCompletionInterstitialId,
            metric: telemetry.placementMetrics['dayCompletion'],
          ),
          _buildPlacementRow(
            title: 'Store Rewarded Coins Ad',
            type: 'Rewarded Video (+50 PS)',
            unitId: PocketAdMobService.prodStoreCoinsRewardedId,
            metric: telemetry.placementMetrics['storeCoins'] ??
                telemetry.placementMetrics['rewarded_coins'],
          ),

          const SizedBox(height: 16),

          // Controls & Action Bar
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF38BDF8),
                    side:
                        const BorderSide(color: Color(0xFF38BDF8), width: 0.9),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10)),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                  ),
                  icon: const Icon(Icons.bolt_rounded, size: 16),
                  label: const Text('Test Ranking Ad Request',
                      style: TextStyle(
                          fontSize: 11.5, fontWeight: FontWeight.bold)),
                  onPressed: () async {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Triggering Ranking ad check...'),
                        backgroundColor: Color(0xFF0284C7),
                        duration: Duration(seconds: 1),
                      ),
                    );
                    final diag =
                        await admob.runAdDiagnostics(PocketAdPlacement.ranking);
                    if (mounted) {
                      setState(() {});
                      showDialog(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          backgroundColor: const Color(0xFF0F172A),
                          title: const Text('Ad Diagnostics Result',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold)),
                          content: Text(
                            jsonEncode(diag),
                            style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 11,
                                fontFamily: 'monospace'),
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(ctx),
                              child: const Text('OK',
                                  style: TextStyle(color: Color(0xFFFFFC00))),
                            ),
                          ],
                        ),
                      );
                    }
                  },
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.delete_sweep_rounded,
                    color: Colors.white54, size: 20),
                tooltip: 'Reset Counters',
                onPressed: () {
                  admob.resetTelemetry();
                  setState(() {});
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Telemetry counters cleared.'),
                      backgroundColor: Colors.grey,
                      duration: Duration(seconds: 1),
                    ),
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: 10),

          // Admin Preview Toggle (Temporarily bypasses VIP check for Musab's testing device)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFF0F172A),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white10),
            ),
            child: Row(
              children: [
                const Icon(Icons.developer_mode_rounded,
                    color: Color(0xFFFFFC00), size: 18),
                const SizedBox(width: 8),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Admin Device Ad Preview',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 11.5,
                            fontWeight: FontWeight.bold),
                      ),
                      Text(
                        'Allows ads to load on this admin session (regular VIPs still 100% ad-free)',
                        style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.5),
                            fontSize: 9.5),
                      ),
                    ],
                  ),
                ),
                Switch(
                  value: admob.adminAdPreviewOverride,
                  activeColor: const Color(0xFFFFFC00),
                  onChanged: (val) {
                    setState(() {
                      admob.setAdminAdPreviewOverride(val);
                    });
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAdMobChip(
      {required IconData icon, required String label, required Color color}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: color.withValues(alpha: 0.3), width: 0.8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 13),
          const SizedBox(width: 5),
          Text(label,
              style: TextStyle(
                  color: color, fontSize: 10.5, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildMetricTile({
    required String label,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 14),
              const Spacer(),
            ],
          ),
          const SizedBox(height: 6),
          Text(value,
              style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.bold)),
          Text(label,
              style: const TextStyle(
                  color: Colors.white54,
                  fontSize: 8.5,
                  fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }

  Widget _buildPlacementRow({
    required String title,
    required String type,
    required String unitId,
    required PocketAdPlacementMetric? metric,
  }) {
    final req = metric?.requests ?? 0;
    final load = metric?.loads ?? 0;
    final imp = metric?.impressions ?? 0;
    final fails = metric?.fails ?? 0;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white.withValues(alpha: 0.06)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.bold)),
                const SizedBox(height: 2),
                Text(type,
                    style: const TextStyle(
                        color: Color(0xFF38BDF8), fontSize: 10)),
                const SizedBox(height: 2),
                Text(unitId,
                    style: const TextStyle(
                        color: Colors.white38,
                        fontSize: 9.5,
                        fontFamily: 'monospace')),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text('Req: $req',
                      style:
                          const TextStyle(color: Colors.white70, fontSize: 10)),
                  const SizedBox(width: 6),
                  Text('Load: $load',
                      style: const TextStyle(
                          color: Color(0xFF34D399),
                          fontSize: 10,
                          fontWeight: FontWeight.bold)),
                  const SizedBox(width: 6),
                  Text('Imp: $imp',
                      style: const TextStyle(
                          color: Color(0xFFFBBF24), fontSize: 10)),
                ],
              ),
              if (fails > 0)
                Padding(
                  padding: const EdgeInsets.only(top: 2),
                  child: Text('Fails: $fails',
                      style: const TextStyle(
                          color: Color(0xFFFB7185), fontSize: 9.5)),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMonetizationTab() {
    if (_isLoadingMonetization) {
      return const Center(
          child: CircularProgressIndicator(color: Color(0xFFFFFC00)));
    }

    return RefreshIndicator(
      onRefresh: () async {
        await _loadMonetizationData();
        if (mounted) setState(() {});
      },
      color: const Color(0xFFFFFC00),
      backgroundColor: const Color(0xFF1E293B),
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _buildAdMobMonitoringCard(),
          const SizedBox(height: 20),

          // Header Card
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1E1B4B), Color(0xFF312E81)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                  color: const Color(0xFFFFFC00).withValues(alpha: 0.3)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFC00),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.monetization_on_rounded,
                          color: Colors.black, size: 24),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Pocket Mates Monetization Suite',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Platform-Smart House Ads & Subscription Strategy',
                            style: GoogleFonts.inter(
                                color: Colors.white60, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                const Divider(color: Colors.white12),
                const SizedBox(height: 10),

                // Global House Ads Toggle
                Row(
                  children: [
                    const Icon(Icons.campaign_rounded,
                        color: Color(0xFFFF8906), size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Global In-App House Ads',
                            style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 13),
                          ),
                          Text(
                            _adminHouseAdsEnabled
                                ? 'Active (Displaying across app)'
                                : 'Muted (Hidden from all users)',
                            style: TextStyle(
                                color: _adminHouseAdsEnabled
                                    ? Colors.green
                                    : Colors.grey,
                                fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                    Switch(
                      value: _adminHouseAdsEnabled,
                      activeThumbColor: const Color(0xFFFFFC00),
                      onChanged: (val) {
                        setState(() => _adminHouseAdsEnabled = val);
                        MonetizationService().setHouseAdsEnabled(val);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // Strategy Guide Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.grey[900],
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.white10),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.security_rounded,
                        color: Colors.blueAccent, size: 18),
                    const SizedBox(width: 8),
                    Text(
                      'Apple & Android Payment Compliance',
                      style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 14),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  '• 🍏 iOS Anti-Steering: On Apple devices, users who tap Pro promo banners are redirected to the official external Web Checkout URL. This complies 100% with Apple guidelines and bypasses the 30% App Store cut.\n'
                  '• 🤖 Android Flow: On Android, users receive instant UPI intent (GPay/PhonePe/Paytm) with web portal fallback.',
                  style: GoogleFonts.inter(
                      color: Colors.white70, fontSize: 11.5, height: 1.45),
                ),
              ],
            ),
          ),

          const SizedBox(height: 22),

          // Live Preview Header
          Row(
            children: [
              const Icon(Icons.visibility_rounded,
                  color: Color(0xFFFFFC00), size: 18),
              const SizedBox(width: 8),
              Text(
                'Live In-App Banner Preview',
                style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Live Banner Mock
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF1E1B4B),
                  Color(0xFF312E81),
                  Color(0xFF4338CA)
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                  color: const Color(0xFFFFFC00).withValues(alpha: 0.4)),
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
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        'POCKET PRO',
                        style: GoogleFonts.outfit(
                            color: Colors.black,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w900),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.white12,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        _promoBadgeController.text.isNotEmpty
                            ? _promoBadgeController.text
                            : 'OFFER',
                        style: GoogleFonts.inter(
                            color: const Color(0xFFFF8906),
                            fontSize: 9.5,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  _promoTitleController.text.isNotEmpty
                      ? _promoTitleController.text
                      : 'Upgrade to Pocket Mates Pro',
                  style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  _promoSubtitleController.text.isNotEmpty
                      ? _promoSubtitleController.text
                      : 'Unlimited perks & features',
                  style: GoogleFonts.inter(color: Colors.white70, fontSize: 11),
                ),
                const SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '₹${_promoMonthlyPriceController.text}/mo',
                      style: GoogleFonts.inter(
                          color: Colors.white54, fontSize: 11),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                            colors: [Color(0xFFFFFC00), Color(0xFFFF8906)]),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        _promoCtaController.text.isNotEmpty
                            ? _promoCtaController.text
                            : 'Claim Offer',
                        style: GoogleFonts.outfit(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 11),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // Campaign Studio Title
          Row(
            children: [
              const Icon(Icons.edit_note_rounded,
                  color: Color(0xFFFFFC00), size: 20),
              const SizedBox(width: 8),
              Text(
                'Campaign Studio & Strategy Controls',
                style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 14),

          // Active Status Toggle
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: const Text('Campaign Active Status',
                style: TextStyle(color: Colors.white, fontSize: 13)),
            subtitle: Text(
                _promoIsActive ? 'Campaign is LIVE' : 'Campaign is PAUSED',
                style: TextStyle(
                    color: _promoIsActive ? Colors.green : Colors.red,
                    fontSize: 11)),
            value: _promoIsActive,
            onChanged: (v) => setState(() => _promoIsActive = v),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              ChoiceChip(
                label: const Text('All Platforms'),
                selected: _promoTargetPlatform == 'all',
                onSelected: (sel) =>
                    setState(() => _promoTargetPlatform = 'all'),
                selectedColor: const Color(0xFFFFFC00),
                labelStyle: TextStyle(
                  color: _promoTargetPlatform == 'all'
                      ? Colors.black
                      : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('🍏 iOS Only'),
                selected: _promoTargetPlatform == 'ios',
                onSelected: (sel) =>
                    setState(() => _promoTargetPlatform = 'ios'),
                selectedColor: const Color(0xFFFFFC00),
                labelStyle: TextStyle(
                  color: _promoTargetPlatform == 'ios'
                      ? Colors.black
                      : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: const Text('🤖 Android Only'),
                selected: _promoTargetPlatform == 'android',
                onSelected: (sel) =>
                    setState(() => _promoTargetPlatform = 'android'),
                selectedColor: const Color(0xFFFFFC00),
                labelStyle: TextStyle(
                  color: _promoTargetPlatform == 'android'
                      ? Colors.black
                      : Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Text fields
          _buildMonetizationInput(
              'Campaign Headline', _promoTitleController, Icons.title_rounded),
          const SizedBox(height: 12),
          _buildMonetizationInput('Perks / Subtitle (comma separated)',
              _promoSubtitleController, Icons.subtitles_rounded,
              maxLines: 2),
          const SizedBox(height: 12),
          _buildMonetizationInput('Discount Pill Badge (e.g. 50% OFF)',
              _promoBadgeController, Icons.discount_rounded),
          const SizedBox(height: 12),
          _buildMonetizationInput('Call-To-Action Text', _promoCtaController,
              Icons.touch_app_rounded),
          const SizedBox(height: 12),
          _buildMonetizationInput('Official Web Checkout URL (for iOS & Web)',
              _promoWebUrlController, Icons.link_rounded),
          const SizedBox(height: 12),

          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.04),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: const [
                    Text('💰', style: TextStyle(fontSize: 16)),
                    SizedBox(width: 8),
                    Text(
                      'Poket VIP Subscription Pricing (Offer vs Strikethrough Retail)',
                      style: TextStyle(
                          color: Color(0xFFFFFC00),
                          fontWeight: FontWeight.bold,
                          fontSize: 13),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Tier 1: 1 Month
                Row(
                  children: [
                    Expanded(
                      child: _buildMonetizationInput(
                          '1 Month Offer (₹)',
                          _promoMonthlyPriceController,
                          Icons.currency_rupee_rounded),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildMonetizationInput(
                          '1 Month Retail Strike (₹)',
                          _promoMonthlyRetailPriceController,
                          Icons.price_change_outlined),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Tier 2: 90-Day Course Pass
                Row(
                  children: [
                    Expanded(
                      child: _buildMonetizationInput('⭐ 90-Day Pass Offer (₹)',
                          _promoQuarterlyPriceController, Icons.star_rounded),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildMonetizationInput(
                          '90-Day Retail Strike (₹)',
                          _promoQuarterlyRetailPriceController,
                          Icons.price_change_outlined),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Tier 3: 1 Year VIP
                Row(
                  children: [
                    Expanded(
                      child: _buildMonetizationInput(
                          '1 Year Offer (₹)',
                          _promoYearlyPriceController,
                          Icons.calendar_today_rounded),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildMonetizationInput(
                          '1 Year Retail Strike (₹)',
                          _promoYearlyRetailPriceController,
                          Icons.price_change_outlined),
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Tier 4: Standalone Certificate
                Row(
                  children: [
                    Expanded(
                      child: _buildMonetizationInput(
                          'Certificate Offer (₹)',
                          _promoCertPriceController,
                          Icons.workspace_premium_rounded),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _buildMonetizationInput(
                          'Cert Retail Strike (₹)',
                          _promoCertRetailPriceController,
                          Icons.price_change_outlined),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _buildMonetizationInput('Direct UPI ID (for Android Intent)',
              _promoUpiIdController, Icons.account_balance_rounded),

          const SizedBox(height: 26),

          // Save Button
          ElevatedButton.icon(
            onPressed: _saveMonetizationData,
            icon: const Icon(Icons.save_rounded, color: Colors.black),
            label: Text(
              'Save & Deploy Campaign',
              style: GoogleFonts.outfit(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 15),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFFFC00),
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildMonetizationInput(
    String label,
    TextEditingController controller,
    IconData icon, {
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label,
            style: const TextStyle(color: Colors.white70, fontSize: 12)),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          maxLines: maxLines,
          style: const TextStyle(color: Colors.white, fontSize: 13),
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            prefixIcon: Icon(icon, color: const Color(0xFFFFFC00), size: 18),
            filled: true,
            fillColor: Colors.grey[900],
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
            contentPadding:
                const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          ),
        ),
      ],
    );
  }

  Map<String, dynamic> _getAdminEffectiveMedia(int day) {
    final base = Learning60DayService.getCuratedMediaForDay(day);
    if (_adminMediaOverrides.containsKey(day)) {
      final override = _adminMediaOverrides[day]!;
      return {
        'title': base['title'],
        'youtubeUrl': override['youtubeUrl'] ?? base['youtubeUrl'],
        'movie': override['movie'] ?? base['movie'],
        'phrases': override['phrases'] ?? base['phrases'],
      };
    }
    return base;
  }

  void _openMediaTaskEditDialog(int day) {
    final current = _getAdminEffectiveMedia(day);
    final ytController =
        TextEditingController(text: current['youtubeUrl']?.toString() ?? '');
    final movieController =
        TextEditingController(text: current['movie']?.toString() ?? '');
    final phrasesController = TextEditingController(
      text: (current['phrases'] as List?)?.join(', ') ?? '',
    );

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF1B2232),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFFFFFC00), width: 1.2),
          ),
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFC00).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.edit_rounded,
                    color: Color(0xFFFFFC00), size: 20),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Edit Stage $day Media',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'YOUTUBE / PODCAST URL',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFFFFFC00),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: ytController,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: 'https://www.youtube.com/watch?v=...',
                    hintStyle:
                        const TextStyle(color: Colors.white38, fontSize: 13),
                    filled: true,
                    fillColor: const Color(0xFF131722),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white12),
                    ),
                    suffixIcon: IconButton(
                      icon: const Icon(Icons.open_in_new_rounded,
                          color: Color(0xFFFF0000), size: 18),
                      tooltip: 'Test URL in browser',
                      onPressed: () async {
                        final u = ytController.text.trim();
                        if (u.isNotEmpty) {
                          final uri = Uri.parse(u);
                          if (await canLaunchUrl(uri)) {
                            await launchUrl(uri,
                                mode: LaunchMode.externalApplication);
                          }
                        }
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'RECOMMENDED CINEMA / SHOW',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFFFFFC00),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: movieController,
                  maxLines: 2,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: 'Movie Name (Year) — Key learning takeaways',
                    hintStyle:
                        const TextStyle(color: Colors.white38, fontSize: 13),
                    filled: true,
                    fillColor: const Color(0xFF131722),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'KEY PHRASES (COMMA SEPARATED)',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFFFFFC00),
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 0.8,
                  ),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: phrasesController,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: 'Catch up, Hang out, In essence',
                    hintStyle:
                        const TextStyle(color: Colors.white38, fontSize: 13),
                    filled: true,
                    fillColor: const Color(0xFF131722),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white12),
                    ),
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child:
                  const Text('Cancel', style: TextStyle(color: Colors.white54)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFFC00),
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              onPressed: () async {
                final yt = ytController.text.trim();
                final movie = movieController.text.trim();
                final phrases = phrasesController.text
                    .split(',')
                    .map((s) => s.trim())
                    .where((s) => s.isNotEmpty)
                    .toList();

                final messenger = ScaffoldMessenger.of(context);
                await Learning60DayService.saveMediaOverride(
                  day: day,
                  youtubeUrl: yt,
                  recommendedMovie: movie,
                  keyPhrases: phrases,
                );

                if (ctx.mounted) {
                  Navigator.pop(ctx);
                }
                if (mounted) {
                  await _loadAdminMediaOverrides();
                  messenger.showSnackBar(
                    SnackBar(
                      content: Text(
                          'Updated Day $day learning media successfully! ✨'),
                      backgroundColor: const Color(0xFF10B981),
                    ),
                  );
                }
              },
              child: Text(
                'Save Changes',
                style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildMediaTasksTab() {
    final stages = List.generate(90, (i) => i + 1).where((day) {
      if (_mediaTaskTierFilter == 1 && day > 30) return false;
      if (_mediaTaskTierFilter == 2 && (day <= 30 || day > 60)) return false;
      if (_mediaTaskTierFilter == 3 && day <= 60) return false;

      if (_mediaTaskSearchQuery.isNotEmpty) {
        final media = _getAdminEffectiveMedia(day);
        final title = media['title']?.toString().toLowerCase() ?? '';
        final movie = media['movie']?.toString().toLowerCase() ?? '';
        final q = _mediaTaskSearchQuery.toLowerCase();
        return title.contains(q) ||
            movie.contains(q) ||
            'day $day'.contains(q) ||
            'stage $day'.contains(q);
      }
      return true;
    }).toList();

    return _isLoadingAdminMedia
        ? const Center(
            child: CircularProgressIndicator(color: Color(0xFFFFFC00)))
        : Column(
            children: [
              // Search and Tier Filter Bar
              Container(
                padding: const EdgeInsets.all(14),
                color: const Color(0xFF11141E),
                child: Column(
                  children: [
                    TextField(
                      onChanged: (v) =>
                          setState(() => _mediaTaskSearchQuery = v),
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                      decoration: InputDecoration(
                        hintText: 'Search stages, movies, topics...',
                        hintStyle: const TextStyle(
                            color: Colors.white38, fontSize: 13),
                        prefixIcon: const Icon(Icons.search_rounded,
                            color: Color(0xFFFFFC00), size: 20),
                        filled: true,
                        fillColor: const Color(0xFF1D2230),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 10),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        _buildAdminTierChip('All 90 Stages', 0),
                        const SizedBox(width: 6),
                        _buildAdminTierChip('Genesis (1–30)', 1),
                        const SizedBox(width: 6),
                        _buildAdminTierChip('Knight (31–60)', 2),
                        const SizedBox(width: 6),
                        _buildAdminTierChip('Mastery (61–90)', 3),
                      ],
                    ),
                  ],
                ),
              ),

              // Stages List
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(14),
                  itemCount: stages.length,
                  itemBuilder: (context, index) {
                    final day = stages[index];
                    final media = _getAdminEffectiveMedia(day);
                    final isCustom = _adminMediaOverrides.containsKey(day);

                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: const Color(0xFF161A26),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isCustom
                              ? const Color(0xFFFFFC00).withValues(alpha: 0.6)
                              : Colors.white10,
                          width: isCustom ? 1.2 : 0.8,
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 4),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFFC00),
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  'Stage $day',
                                  style: GoogleFonts.outfit(
                                    color: Colors.black,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  media['title'] ?? 'Daily Listening Practice',
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (isCustom)
                                Container(
                                  margin: const EdgeInsets.only(right: 6),
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF10B981)
                                        .withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                        color: const Color(0xFF10B981)
                                            .withValues(alpha: 0.5)),
                                  ),
                                  child: const Text(
                                    'CUSTOM',
                                    style: TextStyle(
                                        color: Color(0xFF10B981),
                                        fontSize: 9,
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              IconButton(
                                icon: const Icon(Icons.edit_note_rounded,
                                    color: Color(0xFFFFFC00)),
                                onPressed: () => _openMediaTaskEditDialog(day),
                                tooltip: 'Edit Media',
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          // YouTube URL
                          InkWell(
                            onTap: () async {
                              final u = media['youtubeUrl']?.toString() ?? '';
                              if (u.isNotEmpty) {
                                final uri = Uri.parse(u);
                                if (await canLaunchUrl(uri)) {
                                  await launchUrl(uri,
                                      mode: LaunchMode.externalApplication);
                                }
                              }
                            },
                            child: Row(
                              children: [
                                const Icon(Icons.play_circle_fill_rounded,
                                    color: Color(0xFFFF0000), size: 16),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    media['youtubeUrl'] ?? 'No YouTube URL',
                                    style: GoogleFonts.inter(
                                      color: Colors.white70,
                                      fontSize: 12,
                                      decoration: TextDecoration.underline,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 6),
                          // Recommended Movie
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Icon(Icons.movie_rounded,
                                  color: Color(0xFFFFFC00), size: 16),
                              const SizedBox(width: 6),
                              Expanded(
                                child: Text(
                                  media['movie'] ?? 'No movie recommendation',
                                  style: GoogleFonts.inter(
                                    color: Colors.white54,
                                    fontSize: 11.5,
                                  ),
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          );
  }

  Widget _buildAdminTierChip(String label, int index) {
    final isSelected = _mediaTaskTierFilter == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _mediaTaskTierFilter = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 6),
          decoration: BoxDecoration(
            color:
                isSelected ? const Color(0xFFFFFC00) : const Color(0xFF1D2230),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Text(
              label,
              style: GoogleFonts.outfit(
                color: isSelected ? Colors.black : Colors.white70,
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ==========================================
  // 🏛️ PRESIDENT DESK & INQUIRIES IMPLEMENTATION
  // ==========================================

  Future<void> _loadPresidentInquiries() async {
    setState(() => _isLoadingPresidentInquiries = true);
    try {
      final list = await PocketPresidentService.getAdminInquiriesList();
      if (mounted) {
        setState(() {
          _presidentInquiries = list;
          _isLoadingPresidentInquiries = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _isLoadingPresidentInquiries = false);
    }
  }

  Widget _buildPresidentDeskTab() {
    final pendingCount =
        _presidentInquiries.where((i) => i['status'] == 'pending').length;
    final totalReports = reportsList.length;

    return Column(
      children: [
        // Sub-navigation bar with Presidential Gold accents
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color(0xFF111827),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: const Color(0xFFFFD700).withValues(alpha: 0.25),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              _buildPresidentSubNavButton(
                label: 'Chats ${pendingCount > 0 ? '($pendingCount)' : ''}',
                icon: Icons.forum_rounded,
                index: 0,
              ),
              _buildPresidentSubNavButton(
                label: 'Store 📚',
                icon: Icons.auto_stories_rounded,
                index: 1,
              ),
              _buildPresidentSubNavButton(
                label: 'Vibes',
                icon: Icons.auto_awesome_rounded,
                index: 2,
              ),
              _buildPresidentSubNavButton(
                label: 'Reports ${totalReports > 0 ? '($totalReports)' : ''}',
                icon: Icons.shield_outlined,
                index: 3,
              ),
              _buildPresidentSubNavButton(
                label: 'Notifs 🔔',
                icon: Icons.notifications_active_rounded,
                index: 4,
              ),
            ],
          ),
        ),

        Expanded(
          child: _presidentSubTab == 0
              ? _buildPresidentInquiriesSubTab()
              : _presidentSubTab == 1
                  ? _buildPresidentStoreSubTab()
                  : _presidentSubTab == 2
                      ? _buildPresidentVibeSubTab()
                      : _presidentSubTab == 3
                          ? _buildReportsTab()
                          : _buildPresidentAnnouncementsSubTab(),
        ),
      ],
    );
  }

  Widget _buildPresidentSubNavButton({
    required String label,
    required IconData icon,
    required int index,
  }) {
    final isSelected = _presidentSubTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _presidentSubTab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            gradient: isSelected
                ? const LinearGradient(
                    colors: [Color(0xFFFFD700), Color(0xFFFF9100)],
                  )
                : null,
            color: isSelected ? null : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 14,
                color: isSelected ? Colors.black : Colors.white70,
              ),
              const SizedBox(width: 4),
              Text(
                label,
                style: GoogleFonts.outfit(
                  color: isSelected ? Colors.black : Colors.white70,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 1. INQUIRIES & CITIZEN CHATS SUB-TAB
  Widget _buildPresidentInquiriesSubTab() {
    if (_isLoadingPresidentInquiries) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFFFFD700)),
      );
    }

    final filtered = _presidentInquiries.where((inq) {
      final text = (inq['last_message'] ?? '').toString().toLowerCase();
      final name = (inq['user_name'] ?? '').toString().toLowerCase();
      final q = _presidentInquirySearchQuery.toLowerCase();
      if (q.isNotEmpty && !text.contains(q) && !name.contains(q)) {
        return false;
      }
      if (_presidentInquiryStatusFilter == 3 &&
          !text.contains('question report') &&
          inq['report_type'] != 'fake_citadel_defense' &&
          inq['content_type'] != 'defense_question') {
        return false;
      }
      if (_presidentInquiryStatusFilter == 4) {
        final meta = inq['metadata'];
        final isVipSupport = (meta is Map && meta['is_vip_support'] == true) ||
            inq['is_vip'] == true;
        if (!isVipSupport) return false;
      }
      return true;
    }).toList();

    final reportedQuestionsCount = _presidentInquiries.where((i) {
      final t = (i['last_message'] ?? '').toString().toLowerCase();
      return t.contains('question report') ||
          i['report_type'] == 'fake_citadel_defense' ||
          i['content_type'] == 'defense_question';
    }).length;

    return Column(
      children: [
        // Search & Filter row
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: (val) =>
                      setState(() => _presidentInquirySearchQuery = val),
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: 'Search inquiries, reports, citizen names...',
                    hintStyle:
                        const TextStyle(color: Colors.white38, fontSize: 12),
                    prefixIcon: const Icon(Icons.search,
                        color: Color(0xFFFFD700), size: 18),
                    filled: true,
                    fillColor: const Color(0xFF1E293B),
                    contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon: const Icon(Icons.person_search_rounded, color: Color(0xFFFFD700)),
                onPressed: _showSearchCitizenForChatModal,
                tooltip: 'Search Citizen & Start Chat',
              ),
              IconButton(
                icon:
                    const Icon(Icons.refresh_rounded, color: Color(0xFFFFD700)),
                onPressed: _loadPresidentInquiries,
                tooltip: 'Refresh Inquiries',
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),

        // Status Filter Chips
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildInquiryFilterChip(
                    'All (${_presidentInquiries.length})', 0),
                const SizedBox(width: 8),
                _buildInquiryFilterChip(
                    'Pending ⏳ (${_presidentInquiries.where((i) => i['status'] == 'pending').length})',
                    1),
                const SizedBox(width: 8),
                _buildInquiryFilterChip(
                    'Replied ✅ (${_presidentInquiries.where((i) => i['status'] == 'resolved').length})',
                    2),
                const SizedBox(width: 8),
                _buildInquiryFilterChip(
                    '🚨 Fake Questions ($reportedQuestionsCount)', 3),
                const SizedBox(width: 8),
                _buildInquiryFilterChip('👑 VIP Support', 4),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),

        Expanded(
          child: filtered.isEmpty
              ? Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.mark_chat_read_outlined,
                          color: Color(0xFFFFD700), size: 42),
                      const SizedBox(height: 10),
                      Text(
                        'No Presidential Inquiries Found',
                        style: GoogleFonts.outfit(
                          color: Colors.white70,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Citizens\' messages & questions will appear here.',
                        style: GoogleFonts.inter(
                            color: Colors.white38, fontSize: 12),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final inq = filtered[index];
                    final isPending = inq['status'] == 'pending';
                    final type = inq['report_type'] ?? 'inquiry';
                    final citizenName = (inq['user_name'] != null &&
                            inq['user_name'].toString().isNotEmpty &&
                            inq['user_name'] != 'Citizen')
                        ? inq['user_name']
                        : ContactsNameService().getDisplayName(
                            userId: inq['user_id']?.toString() ?? '',
                            fallbackName: 'Learner');
                    final avatarUrl = inq['user_avatar'];
                    final day = inq['learning_day'] ?? 1;
                    final level = inq['english_level'];
                    final email = (inq['user_email'] ?? '').toString().trim();
                    final phone = (inq['user_phone'] ?? '').toString().trim();
                    final planet = (inq['planet'] ?? 'Earth').toString().trim();
                    final plot = (inq['plot'] ?? '').toString().trim();
                    final uid = (inq['user_id'] ?? '').toString();
                    final createdAt = inq['created_at'] != null
                        ? inq['created_at'].toString().split('T').first
                        : '';

                    return InkWell(
                      onTap: () => _openPresidentChatModal(inq),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: const Color(0xFF131B26),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isPending
                                ? const Color(0xFFFF9100).withValues(alpha: 0.5)
                                : Colors.white.withValues(alpha: 0.1),
                            width: 1.2,
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.3),
                              blurRadius: 10,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // 1. Citizen Profile & Identification Header
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                GestureDetector(
                                  onTap: () {
                                    if (uid.isNotEmpty) {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              VerfiedSwitchPage(userId: uid),
                                        ),
                                      );
                                    }
                                  },
                                  child: Stack(
                                    alignment: Alignment.bottomRight,
                                    children: [
                                      CircleAvatar(
                                        radius: 22,
                                        backgroundColor:
                                            const Color(0xFF1E293B),
                                        backgroundImage: (avatarUrl != null &&
                                                avatarUrl.toString().isNotEmpty)
                                            ? NetworkImage(avatarUrl.toString())
                                            : null,
                                        child: (avatarUrl == null ||
                                                avatarUrl.toString().isEmpty)
                                            ? Text(
                                                citizenName.isNotEmpty
                                                    ? citizenName[0]
                                                        .toUpperCase()
                                                    : 'C',
                                                style: const TextStyle(
                                                  color: Color(0xFFFFD700),
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 16,
                                                ),
                                              )
                                            : null,
                                      ),
                                      Container(
                                        padding: const EdgeInsets.all(2),
                                        decoration: const BoxDecoration(
                                          color: Color(0xFF0F172A),
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                            Icons.open_in_new_rounded,
                                            size: 9,
                                            color: Color(0xFFFFD700)),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      // Citizen Name & Planet Badge
                                      Wrap(
                                        spacing: 6,
                                        runSpacing: 4,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.center,
                                        children: [
                                          Text(
                                            citizenName,
                                            style: GoogleFonts.outfit(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 15,
                                            ),
                                          ),
                                          if (inq['is_vip'] == true ||
                                              (inq['metadata'] is Map &&
                                                  inq['metadata']
                                                          ['is_vip_support'] ==
                                                      true))
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 6,
                                                      vertical: 2),
                                              decoration: BoxDecoration(
                                                color: const Color(0xFFFFD700),
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: const Text(
                                                '👑 VIP SUPPORT',
                                                style: TextStyle(
                                                  color: Colors.black,
                                                  fontSize: 9.5,
                                                  fontWeight: FontWeight.w900,
                                                ),
                                              ),
                                            ),
                                          // Planet Badge
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 6, vertical: 2),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFF38BDF8)
                                                  .withValues(alpha: 0.15),
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                              border: Border.all(
                                                color: const Color(0xFF38BDF8)
                                                    .withValues(alpha: 0.35),
                                                width: 0.8,
                                              ),
                                            ),
                                            child: Text(
                                              '🪐 $planet${plot.isNotEmpty ? ' • $plot' : ''}',
                                              style: const TextStyle(
                                                color: Color(0xFF38BDF8),
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          // Learning Day
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 6, vertical: 2),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFFFD700)
                                                  .withValues(alpha: 0.15),
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                            ),
                                            child: Text(
                                              'Day $day',
                                              style: const TextStyle(
                                                color: Color(0xFFFFD700),
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                          if (level != null)
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 5,
                                                      vertical: 1.5),
                                              decoration: BoxDecoration(
                                                color: const Color(0xFF3B82F6)
                                                    .withValues(alpha: 0.15),
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: Text(
                                                '$level',
                                                style: const TextStyle(
                                                  color: Color(0xFF60A5FA),
                                                  fontSize: 9.5,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                        ],
                                      ),
                                      const SizedBox(height: 3),

                                      // Email & Phone info
                                      if (email.isNotEmpty)
                                        Row(
                                          children: [
                                            const Icon(Icons.email_outlined,
                                                color: Colors.white54,
                                                size: 11),
                                            const SizedBox(width: 4),
                                            Flexible(
                                              child: Text(
                                                email,
                                                style: GoogleFonts.inter(
                                                    color: Colors.white70,
                                                    fontSize: 11),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                      if (phone.isNotEmpty)
                                        Row(
                                          children: [
                                            const Icon(Icons.phone_outlined,
                                                color: Colors.white54,
                                                size: 11),
                                            const SizedBox(width: 4),
                                            Text(
                                              phone,
                                              style: GoogleFonts.inter(
                                                  color: Colors.white70,
                                                  fontSize: 11),
                                            ),
                                          ],
                                        ),

                                      // ID with Copy Button
                                      Row(
                                        children: [
                                          Text(
                                            'ID: ${uid.length > 10 ? '${uid.substring(0, 10)}...' : uid}',
                                            style: GoogleFonts.inter(
                                              color: Colors.white38,
                                              fontSize: 10,
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () {
                                              Clipboard.setData(
                                                  ClipboardData(text: uid));
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                const SnackBar(
                                                  content: Text(
                                                      'Citizen ID copied! 📋'),
                                                  duration: Duration(
                                                      milliseconds: 1000),
                                                ),
                                              );
                                            },
                                            child: const Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 5),
                                              child: Icon(Icons.copy_rounded,
                                                  color: Colors.white38,
                                                  size: 11),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                // Status & Date
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 8, vertical: 3),
                                      decoration: BoxDecoration(
                                        color: isPending
                                            ? const Color(0xFFFF9100)
                                                .withValues(alpha: 0.15)
                                            : const Color(0xFF10B981)
                                                .withValues(alpha: 0.15),
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(
                                          color: isPending
                                              ? const Color(0xFFFF9100)
                                              : const Color(0xFF10B981),
                                          width: 0.8,
                                        ),
                                      ),
                                      child: Text(
                                        isPending ? 'Pending ⏳' : 'Replied ✅',
                                        style: TextStyle(
                                          color: isPending
                                              ? const Color(0xFFFF9100)
                                              : const Color(0xFF10B981),
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                    if (createdAt.isNotEmpty) ...[
                                      const SizedBox(height: 3),
                                      Text(
                                        createdAt,
                                        style: GoogleFonts.inter(
                                            color: Colors.white38,
                                            fontSize: 9.5),
                                      ),
                                    ],
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),

                            // 2. Message Content Bubble
                            Container(
                              padding: const EdgeInsets.all(11),
                              decoration: BoxDecoration(
                                color: Colors.black.withValues(alpha: 0.4),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                    color: Colors.white10, width: 0.6),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text('💬 ',
                                      style: TextStyle(fontSize: 12)),
                                  Expanded(
                                    child: Text(
                                      inq['last_message'] ?? '',
                                      style: GoogleFonts.inter(
                                        color: Colors.white
                                            .withValues(alpha: 0.92),
                                        fontSize: 12.5,
                                        height: 1.35,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 10),

                            // 3. Action Buttons Row
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 7, vertical: 3),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFD700)
                                        .withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    type.toString().toUpperCase(),
                                    style: const TextStyle(
                                      color: Color(0xFFFFD700),
                                      fontSize: 9.5,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                Row(
                                  children: [
                                    OutlinedButton.icon(
                                      style: OutlinedButton.styleFrom(
                                        side: const BorderSide(
                                            color: Colors.white24, width: 1),
                                        foregroundColor: Colors.white70,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 6),
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8)),
                                      ),
                                      icon: const Icon(
                                          Icons.person_search_rounded,
                                          size: 13),
                                      label: const Text('Profile 👤',
                                          style: TextStyle(fontSize: 10.5)),
                                      onPressed: () {
                                        if (uid.isNotEmpty) {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  VerfiedSwitchPage(
                                                      userId: uid),
                                            ),
                                          );
                                        }
                                      },
                                    ),
                                    const SizedBox(width: 8),
                                    ElevatedButton.icon(
                                      style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            const Color(0xFFFFD700),
                                        foregroundColor: Colors.black,
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 14, vertical: 7),
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(8)),
                                      ),
                                      icon: const Icon(Icons.forum_rounded,
                                          size: 14),
                                      label: const Text(
                                        'Chat as President 👑',
                                        style: TextStyle(
                                            fontSize: 11,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      onPressed: () =>
                                          _openPresidentChatModal(inq),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget _buildInquiryFilterChip(String label, int index) {
    final isSelected = _presidentInquiryStatusFilter == index;
    return GestureDetector(
      onTap: () => setState(() => _presidentInquiryStatusFilter = index),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFFD700) : const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: GoogleFonts.outfit(
            color: isSelected ? Colors.black : Colors.white70,
            fontWeight: FontWeight.bold,
            fontSize: 11,
          ),
        ),
      ),
    );
  }

  /// Search any citizen and start 1-on-1 President Chat
  void _showSearchCitizenForChatModal() {
    String searchCitizen = '';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final query = searchCitizen.toLowerCase().trim();
            final matchedUsers = allProfiles.where((u) {
              if (query.isEmpty) return true;
              final name = (u['name'] ?? u['display_name'] ?? '').toString().toLowerCase();
              final email = (u['email'] ?? '').toString().toLowerCase();
              final uid = (u['id'] ?? '').toString().toLowerCase();
              return name.contains(query) || email.contains(query) || uid.contains(query);
            }).toList();

            return Container(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Start Chat with Citizen 🏛️',
                        style: GoogleFonts.outfit(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      IconButton(
                        icon: const Icon(Icons.close_rounded, color: Colors.white70),
                        onPressed: () => Navigator.pop(ctx),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    onChanged: (v) => setModalState(() => searchCitizen = v),
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                    decoration: InputDecoration(
                      hintText: 'Search citizen by name, email, or ID...',
                      hintStyle: const TextStyle(color: Colors.white38, fontSize: 12),
                      prefixIcon: const Icon(Icons.search, color: Color(0xFFFFD700), size: 18),
                      filled: true,
                      fillColor: const Color(0xFF1E293B),
                      contentPadding: const EdgeInsets.symmetric(vertical: 8),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 280,
                    child: matchedUsers.isEmpty
                        ? Center(
                            child: Text(
                              'No matching citizens found.',
                              style: GoogleFonts.inter(color: Colors.white38, fontSize: 12),
                            ),
                          )
                        : ListView.builder(
                            itemCount: matchedUsers.length,
                            itemBuilder: (context, idx) {
                              final user = matchedUsers[idx];
                              final name = (user['name'] ?? user['display_name'] ?? 'Learner').toString();
                              final uid = (user['id'] ?? '').toString();
                              final pic = user['profile_image_url']?.toString();

                              return Container(
                                margin: const EdgeInsets.only(bottom: 6),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1E293B),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: ListTile(
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                                  leading: CircleAvatar(
                                    backgroundImage: pic != null && pic.isNotEmpty ? CachedNetworkImageProvider(pic) : null,
                                    backgroundColor: const Color(0xFFFFD700),
                                    child: pic == null || pic.isEmpty
                                        ? Text(name.isNotEmpty ? name[0] : 'L', style: const TextStyle(color: Colors.black))
                                        : null,
                                  ),
                                  title: Text(name, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
                                  subtitle: Text(
                                    'ID: ${uid.length > 8 ? uid.substring(0, 8) : uid}...',
                                    style: const TextStyle(color: Colors.white54, fontSize: 11),
                                  ),
                                  trailing: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFFFD700),
                                      foregroundColor: Colors.black,
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    ),
                                    child: const Text('Open Chat', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold)),
                                    onPressed: () {
                                      Navigator.pop(ctx);
                                      _openPresidentChatModal({
                                        'user_id': uid,
                                        'user_name': name,
                                        'status': 'active',
                                        'last_message': 'Started chat with $name',
                                        'updated_at': DateTime.now().toIso8601String(),
                                      });
                                    },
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
      },
    );
  }

  /// Live Two-Way Chat Sheet with Citizen
  void _openPresidentChatModal(Map<String, dynamic> inquiry) {
    final targetId = inquiry['user_id']?.toString() ?? '';
    final name = inquiry['user_name'] != null &&
            inquiry['user_name'].toString().isNotEmpty &&
            inquiry['user_name'] != 'Citizen'
        ? inquiry['user_name']
        : (ContactsNameService()
                .getDisplayName(userId: targetId, fallbackName: 'Learner')
                .isNotEmpty
            ? ContactsNameService()
                .getDisplayName(userId: targetId, fallbackName: 'Learner')
            : 'Learner');
    final avatar = inquiry['user_avatar'];
    final day = inquiry['learning_day'] ?? 1;
    final level = inquiry['english_level'];
    final email = (inquiry['user_email'] ?? '').toString().trim();
    final phone = (inquiry['user_phone'] ?? '').toString().trim();
    final planet = (inquiry['planet'] ?? 'Earth').toString().trim();
    final plot = (inquiry['plot'] ?? '').toString().trim();
    final replyController = TextEditingController();
    final scrollController = ScrollController();
    final voicePlayer = AudioPlayer();
    String? playingAudioUrl;

    // Initialize messages list
    List<Map<String, dynamic>> messages = [];
    if (inquiry['messages'] is List &&
        (inquiry['messages'] as List).isNotEmpty) {
      messages = List<Map<String, dynamic>>.from(
        (inquiry['messages'] as List).map((m) => Map<String, dynamic>.from(m)),
      );
    } else {
      final lastMsg = inquiry['last_message']?.toString() ?? '';
      if (lastMsg.isNotEmpty) {
        messages.add({
          'id': 'msg_init_${DateTime.now().millisecondsSinceEpoch}',
          'sender_id': targetId,
          'sender_name': name,
          'sender_avatar': avatar,
          'is_president': false,
          'text': lastMsg,
          'created_at':
              inquiry['created_at'] ?? DateTime.now().toIso8601String(),
        });
      }
    }

    bool isSending = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF0D131F),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (context, setModalState) {
          void scrollToBottom() {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (scrollController.hasClients) {
                scrollController.animateTo(
                  scrollController.position.maxScrollExtent,
                  duration: const Duration(milliseconds: 250),
                  curve: Curves.easeOut,
                );
              }
            });
          }

          Future<void> sendReply([String? customText]) async {
            final text = (customText ?? replyController.text).trim();
            if (text.isEmpty || isSending) return;

            setModalState(() => isSending = true);

            final now = DateTime.now();
            final newMsg = {
              'id': 'pres_${now.millisecondsSinceEpoch}',
              'sender_id': PocketPresidentService.presidentId,
              'sender_name': 'The President',
              'is_president': true,
              'golden_tick': true,
              'text': text,
              'created_at': now.toIso8601String(),
              'admin_author': 'Presidential Desk',
            };

            setModalState(() {
              messages.add(newMsg);
              replyController.clear();
            });
            scrollToBottom();

            await PocketPresidentService.sendPresidentReplyToUser(
              targetUserId: targetId,
              replyText: text,
              adminName: 'Presidential Desk',
            );

            // Update parent inquiry record
            inquiry['status'] = 'resolved';
            inquiry['last_message'] = text;
            inquiry['messages'] = messages;

            if (mounted) {
              setState(() {});
            }

            setModalState(() => isSending = false);
          }

          Future<void> sendImageReply(String imageUrl, [String? caption]) async {
            final effectiveUrl = imageUrl.trim();
            if (effectiveUrl.isEmpty || isSending) return;

            setModalState(() => isSending = true);

            final now = DateTime.now();
            final capText = (caption ?? '').trim();
            final newMsg = {
              'id': 'pres_${now.millisecondsSinceEpoch}',
              'sender_id': PocketPresidentService.presidentId,
              'sender_name': 'The President',
              'is_president': true,
              'golden_tick': true,
              'text': capText.isNotEmpty ? capText : '🏛️ Official Educational Poster from The President',
              'message_type': 'image',
              'file_url': effectiveUrl,
              'created_at': now.toIso8601String(),
              'admin_author': 'Presidential Desk',
            };

            setModalState(() {
              messages.add(newMsg);
              replyController.clear();
            });
            scrollToBottom();

            await PocketPresidentService.sendPresidentReplyToUser(
              targetUserId: targetId,
              replyText: capText.isNotEmpty ? capText : '🏛️ Official Educational Poster from The President',
              messageType: 'image',
              fileUrl: effectiveUrl,
              adminName: 'Presidential Desk',
            );

            inquiry['status'] = 'resolved';
            inquiry['last_message'] = '[Educational Photo/Card]';
            inquiry['messages'] = messages;

            if (mounted) {
              setState(() {});
            }

            setModalState(() => isSending = false);
          }

          return Container(
            height: MediaQuery.of(context).size.height * 0.85,
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Column(
              children: [
                const SizedBox(height: 10),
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
                const SizedBox(height: 10),

                // Citizen Header Bar
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 22,
                        backgroundColor: const Color(0xFF1E293B),
                        backgroundImage:
                            (avatar != null && avatar.toString().isNotEmpty)
                                ? NetworkImage(avatar.toString())
                                : null,
                        child: (avatar == null || avatar.toString().isEmpty)
                            ? Text(
                                name.isNotEmpty ? name[0].toUpperCase() : 'C',
                                style: const TextStyle(
                                  color: Color(0xFFFFD700),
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
                            Row(
                              children: [
                                Flexible(
                                  child: Text(
                                    name,
                                    style: GoogleFonts.outfit(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 1.5),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFD700)
                                        .withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    'Day $day',
                                    style: const TextStyle(
                                      color: Color(0xFFFFD700),
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                                if (level != null) ...[
                                  const SizedBox(width: 4),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 6, vertical: 1.5),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF3B82F6)
                                          .withValues(alpha: 0.15),
                                      borderRadius: BorderRadius.circular(6),
                                    ),
                                    child: Text(
                                      '$level',
                                      style: const TextStyle(
                                        color: Color(0xFF60A5FA),
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            const SizedBox(height: 2),
                            Wrap(
                              spacing: 8,
                              runSpacing: 2,
                              children: [
                                Text(
                                  '🪐 $planet${plot.isNotEmpty ? ' • $plot' : ''}',
                                  style: GoogleFonts.inter(
                                    color: const Color(0xFF38BDF8),
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                if (email.isNotEmpty)
                                  Text(
                                    '📧 $email',
                                    style: GoogleFonts.inter(
                                        color: Colors.white70, fontSize: 10.5),
                                  ),
                                if (phone.isNotEmpty)
                                  Text(
                                    '📞 $phone',
                                    style: GoogleFonts.inter(
                                        color: Colors.white70, fontSize: 10.5),
                                  ),
                                Text(
                                  'ID: ${targetId.length > 8 ? '${targetId.substring(0, 8)}...' : targetId}',
                                  style: GoogleFonts.inter(
                                    color: Colors.white38,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'View Citizen Profile',
                        icon: const Icon(Icons.person_pin_rounded,
                            color: Color(0xFFFFD700), size: 22),
                        onPressed: () {
                          if (targetId.isNotEmpty) {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    VerfiedSwitchPage(userId: targetId),
                              ),
                            );
                          }
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.close_rounded,
                            color: Colors.white70),
                        onPressed: () => Navigator.pop(ctx),
                      ),
                    ],
                  ),
                ),
                const Divider(color: Colors.white12, height: 18),

                // Chat Message Stream
                Expanded(
                  child: messages.isEmpty
                      ? Center(
                          child: Text(
                            'No conversation history with citizen yet.',
                            style: GoogleFonts.inter(color: Colors.white38),
                          ),
                        )
                      : ListView.builder(
                          controller: scrollController,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          itemCount: messages.length,
                          itemBuilder: (context, idx) {
                            final msg = messages[idx];
                            final isPres = msg['is_president'] == true ||
                                msg['sender_id'] ==
                                    PocketPresidentService.presidentId;
                            final text =
                                msg['text'] ?? msg['message_text'] ?? '';
                            final time = msg['created_at'] != null
                                ? DateTime.tryParse(msg['created_at'])
                                : null;
                            final timeStr = time != null
                                ? '${time.hour > 12 ? time.hour - 12 : (time.hour == 0 ? 12 : time.hour)}:${time.minute.toString().padLeft(2, '0')} ${time.hour >= 12 ? 'PM' : 'AM'}'
                                : '';

                            return Align(
                              alignment: isPres
                                  ? Alignment.centerRight
                                  : Alignment.centerLeft,
                              child: Container(
                                margin: const EdgeInsets.only(bottom: 12),
                                constraints: BoxConstraints(
                                  maxWidth:
                                      MediaQuery.of(context).size.width * 0.78,
                                ),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 10),
                                decoration: BoxDecoration(
                                  color: isPres
                                      ? const Color(0xFF2C2205)
                                      : const Color(0xFF1E293B),
                                  borderRadius:
                                      BorderRadius.circular(16).copyWith(
                                    bottomRight: isPres
                                        ? const Radius.circular(2)
                                        : null,
                                    bottomLeft: !isPres
                                        ? const Radius.circular(2)
                                        : null,
                                  ),
                                  border: Border.all(
                                    color: isPres
                                        ? const Color(0xFFFFD700)
                                            .withValues(alpha: 0.45)
                                        : Colors.white.withValues(alpha: 0.1),
                                    width: 1,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment: isPres
                                      ? CrossAxisAlignment.end
                                      : CrossAxisAlignment.start,
                                  children: [
                                    if (isPres)
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          const Text('👑 ',
                                              style: TextStyle(fontSize: 11)),
                                          Text(
                                            'The President',
                                            style: GoogleFonts.outfit(
                                              color: const Color(0xFFFFD700),
                                              fontWeight: FontWeight.bold,
                                              fontSize: 11,
                                            ),
                                          ),
                                        ],
                                      )
                                    else
                                      Text(
                                        name,
                                        style: GoogleFonts.outfit(
                                          color: Colors.white70,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 11,
                                        ),
                                      ),
                                    const SizedBox(height: 4),
                                    Builder(builder: (context) {
                                      final msgType = (msg['message_type'] ?? '')
                                          .toString()
                                          .toLowerCase();
                                      final rawFileUrl = (msg['file_url'] ??
                                              msg['audio_url'] ??
                                              '')
                                          .toString()
                                          .trim();
                                      final lowerUrl = rawFileUrl.toLowerCase();
                                      final isAudio = msgType == 'audio' ||
                                          msgType == 'voice' ||
                                          lowerUrl.endsWith('.m4a') ||
                                          lowerUrl.endsWith('.mp3') ||
                                          lowerUrl.endsWith('.aac') ||
                                          lowerUrl.endsWith('.wav') ||
                                          lowerUrl.endsWith('.ogg') ||
                                          lowerUrl.endsWith('.opus') ||
                                          lowerUrl.endsWith('.webm');

                                      if (isAudio && rawFileUrl.isNotEmpty) {
                                        final isPlayingThis =
                                            playingAudioUrl == rawFileUrl;
                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 6),
                                          child: InkWell(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            onTap: () async {
                                              try {
                                                if (isPlayingThis) {
                                                  await voicePlayer.stop();
                                                  setModalState(() =>
                                                      playingAudioUrl = null);
                                                } else {
                                                  await voicePlayer.stop();
                                                  setModalState(() =>
                                                      playingAudioUrl =
                                                          rawFileUrl);
                                                  await voicePlayer.play(
                                                      UrlSource(rawFileUrl));
                                                  voicePlayer.onPlayerComplete
                                                      .first
                                                      .then((_) {
                                                    if (context.mounted) {
                                                      setModalState(() =>
                                                          playingAudioUrl =
                                                              null);
                                                    }
                                                  });
                                                }
                                              } catch (e) {
                                                if (context.mounted) {
                                                  setModalState(() =>
                                                      playingAudioUrl = null);
                                                  ScaffoldMessenger.of(context)
                                                      .showSnackBar(
                                                    SnackBar(
                                                      content: Text(
                                                          'Audio play error: $e'),
                                                    ),
                                                  );
                                                }
                                              }
                                            },
                                            child: Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 12,
                                                      vertical: 9),
                                              decoration: BoxDecoration(
                                                color: Colors.black
                                                    .withValues(alpha: 0.35),
                                                borderRadius:
                                                    BorderRadius.circular(12),
                                                border: Border.all(
                                                  color: const Color(0xFFFFD700)
                                                      .withValues(alpha: 0.45),
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  Icon(
                                                    isPlayingThis
                                                        ? Icons.stop_circle_rounded
                                                        : Icons
                                                            .play_circle_fill_rounded,
                                                    color:
                                                        const Color(0xFFFFD700),
                                                    size: 28,
                                                  ),
                                                  const SizedBox(width: 8),
                                                  Text(
                                                    isPlayingThis
                                                        ? 'Playing Voice...'
                                                        : '🎤 Play Voice Message',
                                                    style: GoogleFonts.outfit(
                                                      color: Colors.white,
                                                      fontWeight:
                                                          FontWeight.w700,
                                                      fontSize: 12.5,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        );
                                      }

                                      if ((msgType == 'image' ||
                                              rawFileUrl.isNotEmpty) &&
                                          rawFileUrl.isNotEmpty) {
                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 6),
                                          child: ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(10),
                                            child: CachedNetworkImage(
                                              imageUrl: rawFileUrl,
                                              height: 140,
                                              width: double.infinity,
                                              fit: BoxFit.cover,
                                              errorWidget: (_, __, ___) =>
                                                  const Icon(Icons.broken_image,
                                                      color: Colors.white38),
                                            ),
                                          ),
                                        );
                                      }
                                      return const SizedBox.shrink();
                                    }),
                                    Text(
                                      text,
                                      style: GoogleFonts.inter(
                                        color: Colors.white,
                                        fontSize: 13.5,
                                        height: 1.35,
                                      ),
                                    ),
                                    if (timeStr.isNotEmpty) ...[
                                      const SizedBox(height: 4),
                                      Text(
                                        timeStr,
                                        style: TextStyle(
                                          color: isPres
                                              ? const Color(0xFFFFD700)
                                                  .withValues(alpha: 0.6)
                                              : Colors.white38,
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

                // Quick Presidential Template Chips
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  color: const Color(0xFF0B101B),
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildQuickReplyChip(
                          label: '🤖 AI Robot Auto-Reply',
                          onTap: () async {
                            final citizenMsg = messages.reversed.firstWhere(
                                  (m) =>
                                      m['is_president'] != true &&
                                      m['sender_id'] !=
                                          PocketPresidentService.presidentId,
                                  orElse: () => {
                                    'text': inquiry['last_message'] ?? 'Hello'
                                  },
                                )['text'] ??
                                '';
                            final draft = await PocketPresidentService
                                .generatePresidentRobotReply(
                              userMessage: citizenMsg.toString(),
                              userName: name,
                              currentUserId: targetId,
                            );
                            setModalState(() {
                              replyController.text = draft;
                            });
                          },
                        ),
                        const SizedBox(width: 8),
                        _buildQuickReplyChip(
                          label: '🚨 Fake Question Sanctioned',
                          onTap: () => sendReply(
                            'CITADEL SANCTION NOTICE ⚖️: The defense question reported from this Citadel has been officially audited by Presidential Court and found non-compliant. Citadel score deductions applied. Fair-play restored!',
                          ),
                        ),
                        const SizedBox(width: 8),
                        _buildQuickReplyChip(
                          label: '🛡️ 24h Guard Shield',
                          onTap: () => sendReply(
                            '🛡️ PRESIDENTIAL PROTECTION GRANTED: Your Citadel is now under 24-Hour Presidential Guard protection! Attacks are blocked. Keep practicing your English tasks!',
                          ),
                        ),
                        const SizedBox(width: 8),
                        _buildQuickReplyChip(
                          label: '🏛️ Under Review',
                          onTap: () => sendReply(
                            'Thank you for bringing this to the Presidential Desk. Our administration is reviewing your inquiry right away.',
                          ),
                        ),
                        const SizedBox(width: 8),
                        _buildQuickReplyChip(
                          label: '🌟 Commended',
                          onTap: () => sendReply(
                            'The President of Pocket World commends your dedication! Keep learning and speaking English every day 🌟',
                          ),
                        ),
                        const SizedBox(width: 8),
                        _buildQuickReplyChip(
                          label: '✅ Resolved',
                          onTap: () => sendReply(
                            'Your request has been officially reviewed and resolved by the Presidential Office.',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                // Bottom Input Row
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                  color: const Color(0xFF111827),
                  child: Row(
                    children: [
                      // 🤖 Instant Robot Draft Icon Button
                      IconButton(
                        icon: const Icon(Icons.smart_toy_rounded,
                            color: Color(0xFFFFD700), size: 22),
                        tooltip: 'Draft AI Robot Reply',
                        onPressed: () async {
                          final citizenMsg = messages.reversed.firstWhere(
                                (m) =>
                                    m['is_president'] != true &&
                                    m['sender_id'] !=
                                        PocketPresidentService.presidentId,
                                orElse: () => {
                                  'text': inquiry['last_message'] ?? 'Hello'
                                },
                              )['text'] ??
                              '';
                          final draft = await PocketPresidentService
                              .generatePresidentRobotReply(
                            userMessage: citizenMsg.toString(),
                            userName: name,
                            currentUserId: targetId,
                          );
                          setModalState(() {
                            replyController.text = draft;
                          });
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_photo_alternate_rounded,
                            color: Color(0xFFFFD700), size: 22),
                        tooltip: 'Send Educational Poster / Image',
                        onPressed: () {
                          _showSendImageToCitizenDialog(
                            context: context,
                            targetUserId: targetId,
                            citizenName: name,
                            onSend: (imageUrl, caption) {
                              sendImageReply(imageUrl, caption);
                            },
                          );
                        },
                      ),
                      const SizedBox(width: 4),
                      Expanded(
                        child: TextField(
                          controller: replyController,
                          maxLines: 3,
                          minLines: 1,
                          style: const TextStyle(
                              color: Colors.white, fontSize: 13.5),
                          decoration: InputDecoration(
                            hintText: 'Type response to $name...',
                            hintStyle: const TextStyle(
                                color: Colors.white38, fontSize: 12.5),
                            filled: true,
                            fillColor: const Color(0xFF1E293B),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 10),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(20),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [Color(0xFFFFD700), Color(0xFFFF9100)],
                          ),
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          icon: isSending
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    color: Colors.black,
                                    strokeWidth: 2,
                                  ),
                                )
                              : const Icon(Icons.send_rounded,
                                  color: Colors.black, size: 20),
                          onPressed: isSending ? null : () => sendReply(),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    ).then((_) {
      _loadPresidentInquiries();
    });
  }

  Widget _buildQuickReplyChip({
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: const Color(0xFFFFD700).withValues(alpha: 0.35),
            width: 0.8,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.outfit(
            color: const Color(0xFFFFD700),
            fontSize: 11,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // =========================================================================
  // 📚 PRESIDENTIAL EDUCATIONAL POSTERS & VAULT SUB-TAB
  // =========================================================================
  Widget _buildPresidentStoreSubTab() {
    return FutureBuilder<List<PresidentEducationalPoster>>(
      future: PocketPresidentPosterService.getAllPosters(
        languageFilter: _presidentStoreLanguageFilter,
      ),
      builder: (context, snapshot) {
        final posters = snapshot.data ?? [];
        final isLoading = snapshot.connectionState == ConnectionState.waiting;

        return Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Presidential Poster Desk 📚',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'Daily vocabulary & educational posters broadcast',
                            style: GoogleFonts.inter(
                              color: const Color(0xFFFFD700),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFFD700),
                          foregroundColor: Colors.black,
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        ),
                        icon: const Icon(Icons.add_photo_alternate_rounded, size: 16),
                        label: const Text('Add Poster', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 11.5)),
                        onPressed: _showAddNewPosterDialog,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        {'code': 'all', 'label': '🌐 All'},
                        {'code': 'ml', 'label': '🌴 Malayalam'},
                        {'code': 'ta', 'label': '🦚 Tamil'},
                        {'code': 'kn', 'label': '🌸 Kannada'},
                        {'code': 'hi', 'label': '🪷 Hindi'},
                      ].map((item) {
                        final isSel = _presidentStoreLanguageFilter == item['code'];
                        return Padding(
                          padding: const EdgeInsets.only(right: 6),
                          child: ChoiceChip(
                            label: Text(item['label']!),
                            selected: isSel,
                            selectedColor: const Color(0xFFFFD700),
                            backgroundColor: const Color(0xFF1E293B),
                            labelStyle: TextStyle(
                              color: isSel ? Colors.black : Colors.white70,
                              fontSize: 11,
                              fontWeight: isSel ? FontWeight.bold : FontWeight.normal,
                            ),
                            onSelected: (val) {
                              if (val) {
                                setState(() => _presidentStoreLanguageFilter = item['code']!);
                              }
                            },
                          ),
                        );
                      }).toList(),
                    ),
                  ),
                ],
              ),
            ),
            const Divider(color: Colors.white12, height: 1),
            Expanded(
              child: isLoading
                  ? const Center(child: CircularProgressIndicator(color: Color(0xFFFFD700)))
                  : posters.isEmpty
                      ? Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.photo_library_outlined, color: Colors.white24, size: 48),
                              const SizedBox(height: 8),
                              Text('No educational posters in this category.', style: GoogleFonts.inter(color: Colors.white38)),
                              const SizedBox(height: 12),
                              OutlinedButton.icon(
                                style: OutlinedButton.styleFrom(
                                  foregroundColor: const Color(0xFFFFD700),
                                  side: const BorderSide(color: Color(0xFFFFD700)),
                                ),
                                icon: const Icon(Icons.add, size: 16),
                                label: const Text('Upload First Poster'),
                                onPressed: _showAddNewPosterDialog,
                              ),
                            ],
                          ),
                        )
                      : ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                          itemCount: posters.length,
                          itemBuilder: (context, idx) {
                            final poster = posters[idx];
                            return _buildPosterCardItem(poster);
                          },
                        ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildPosterCardItem(PresidentEducationalPoster poster) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF131B26),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
                child: CachedNetworkImage(
                  imageUrl: poster.imageUrl,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                  errorWidget: (_, __, ___) => Container(
                    width: 100,
                    height: 100,
                    color: const Color(0xFF1E293B),
                    alignment: Alignment.center,
                    child: const Icon(Icons.image, color: Colors.white38),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFD700).withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              poster.languageDisplayName,
                              style: const TextStyle(color: Color(0xFFFFD700), fontSize: 9.5, fontWeight: FontWeight.bold),
                            ),
                          ),
                          const SizedBox(width: 6),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFF38BDF8).withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              poster.category,
                              style: const TextStyle(color: Color(0xFF38BDF8), fontSize: 9.5, fontWeight: FontWeight.bold),
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent, size: 18),
                            padding: EdgeInsets.zero,
                            constraints: const BoxConstraints(),
                            onPressed: () async {
                              await PocketPresidentPosterService.deletePoster(poster.id);
                              setState(() {});
                            },
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        poster.title,
                        style: GoogleFonts.outfit(color: Colors.white, fontSize: 13.5, fontWeight: FontWeight.bold),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (poster.subtitle != null && poster.subtitle!.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          poster.subtitle!,
                          style: GoogleFonts.inter(color: Colors.white60, fontSize: 11),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ),
              ),
            ],
          ),
          const Divider(color: Colors.white10, height: 1),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: Row(
              children: [
                Expanded(
                  child: TextButton.icon(
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFFFFD700),
                      padding: const EdgeInsets.symmetric(vertical: 4),
                    ),
                    icon: const Icon(Icons.auto_awesome_rounded, size: 13),
                    label: const Text('Post Vibe', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                    onPressed: () async {
                      await PocketPresidentPosterService.publishPosterAsPresidentVibe(poster);
                      if (!mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Posted to President Vibes with Golden glow! 🌟'),
                          backgroundColor: Colors.green,
                        ),
                      );
                    },
                  ),
                ),
                Container(width: 1, height: 18, color: Colors.white12),
                Expanded(
                  child: TextButton.icon(
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF38BDF8),
                      padding: const EdgeInsets.symmetric(vertical: 4),
                    ),
                    icon: const Icon(Icons.send_rounded, size: 13),
                    label: const Text('Send Citizen', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                    onPressed: () => _showSendPosterModal(poster),
                  ),
                ),
                Container(width: 1, height: 18, color: Colors.white12),
                Expanded(
                  child: TextButton.icon(
                    style: TextButton.styleFrom(
                      foregroundColor: const Color(0xFF10B981),
                      padding: const EdgeInsets.symmetric(vertical: 4),
                    ),
                    icon: const Icon(Icons.campaign_rounded, size: 14),
                    label: const Text('Broadcast All', style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold)),
                    onPressed: () => _confirmBroadcastPosterToAll(poster),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _confirmBroadcastPosterToAll(PresidentEducationalPoster poster) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0F172A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.campaign_rounded, color: Color(0xFF10B981)),
            const SizedBox(width: 8),
            Text('Broadcast to ALL Citizens 📢', style: GoogleFonts.outfit(color: Colors.white, fontSize: 16)),
          ],
        ),
        content: Text(
          'Are you sure you want to broadcast "${poster.title}" directly to EVERY citizen\'s 1-on-1 President chat?\n\nEach citizen will receive this learning card with an official notification.',
          style: GoogleFonts.inter(color: Colors.white70, fontSize: 13),
        ),
        actions: [
          TextButton(
            child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
            onPressed: () => Navigator.pop(ctx),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF10B981),
              foregroundColor: Colors.white,
            ),
            child: const Text('Broadcast Now', style: TextStyle(fontWeight: FontWeight.bold)),
            onPressed: () async {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Broadcasting learning card to all citizens... ⏳'), backgroundColor: Colors.blue),
              );
              final count = await PocketPresidentPosterService.broadcastPosterToAllCitizens(poster: poster);
              if (!mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('Successfully delivered learning card to $count citizens! 📢✨'), backgroundColor: Colors.green),
              );
            },
          ),
        ],
      ),
    );
  }

  void _showAddNewPosterDialog() {
    final titleController = TextEditingController();
    final subtitleController = TextEditingController();
    final urlController = TextEditingController();
    String selectedLang = 'ml';
    String selectedCategory = 'Vocabulary';
    String selectedRatio = 'feed_1x1';
    XFile? pickedMediaFile;
    bool isUploading = false;

    showDialog(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (context, setDlgState) {
          return AlertDialog(
            backgroundColor: const Color(0xFF0F172A),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: Row(
              children: [
                const Icon(Icons.add_photo_alternate_rounded, color: Color(0xFFFFD700)),
                const SizedBox(width: 8),
                Text('Add Poster to Store', style: GoogleFonts.outfit(color: Colors.white, fontSize: 16)),
              ],
            ),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // 📸 Image picker & preview
                  GestureDetector(
                    onTap: () async {
                      try {
                        final picker = ImagePicker();
                        final picked = await picker.pickImage(source: ImageSource.gallery, imageQuality: 88);
                        if (picked != null) {
                          setDlgState(() => pickedMediaFile = picked);
                        }
                      } catch (e) {
                        debugPrint('Error picking image: $e');
                      }
                    },
                    child: Container(
                      width: double.infinity,
                      height: 130,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1E293B),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFFFD700).withValues(alpha: 0.4), width: 1.2),
                      ),
                      alignment: Alignment.center,
                      child: pickedMediaFile != null
                          ? ClipRRect(
                              borderRadius: BorderRadius.circular(11),
                              child: Image.file(
                                File(pickedMediaFile!.path),
                                width: double.infinity,
                                height: 130,
                                fit: BoxFit.cover,
                              ),
                            )
                          : Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.cloud_upload_rounded, color: Color(0xFFFFD700), size: 36),
                                const SizedBox(height: 6),
                                Text(
                                  'Tap to Pick Image from Device 📸',
                                  style: GoogleFonts.outfit(color: Colors.white, fontSize: 12.5, fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  'Uploads directly to Supabase Storage',
                                  style: GoogleFonts.inter(color: Colors.white54, fontSize: 10),
                                ),
                              ],
                            ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: titleController,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                    decoration: InputDecoration(
                      labelText: 'Title (e.g. Daily English Vocabulary: WHO)',
                      labelStyle: const TextStyle(color: Colors.white60, fontSize: 12),
                      filled: true,
                      fillColor: const Color(0xFF1E293B),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: subtitleController,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                    decoration: InputDecoration(
                      labelText: 'Subtitle / Notes (e.g. Phrases with WHO)',
                      labelStyle: const TextStyle(color: Colors.white60, fontSize: 12),
                      filled: true,
                      fillColor: const Color(0xFF1E293B),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                  ),
                  const SizedBox(height: 10),
                  if (pickedMediaFile == null)
                    TextField(
                      controller: urlController,
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                      decoration: InputDecoration(
                        labelText: 'Or Paste Image URL (Optional)',
                        labelStyle: const TextStyle(color: Colors.white60, fontSize: 12),
                        filled: true,
                        fillColor: const Color(0xFF1E293B),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                      ),
                    ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: selectedCategory,
                          dropdownColor: const Color(0xFF1E293B),
                          style: const TextStyle(color: Colors.white, fontSize: 12),
                          decoration: InputDecoration(
                            labelText: 'Category',
                            labelStyle: const TextStyle(color: Colors.white60, fontSize: 11),
                            filled: true,
                            fillColor: const Color(0xFF1E293B),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          items: const [
                            DropdownMenuItem(value: 'Vocabulary', child: Text('📖 Vocabulary')),
                            DropdownMenuItem(value: 'Phrases', child: Text('🗣️ Phrases')),
                            DropdownMenuItem(value: 'Grammar', child: Text('✏️ Grammar')),
                            DropdownMenuItem(value: 'Citadel', child: Text('🛡️ Citadel')),
                            DropdownMenuItem(value: 'General', child: Text('🌟 General')),
                          ],
                          onChanged: (v) => setDlgState(() => selectedCategory = v ?? 'Vocabulary'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: selectedLang,
                          dropdownColor: const Color(0xFF1E293B),
                          style: const TextStyle(color: Colors.white, fontSize: 12),
                          decoration: InputDecoration(
                            labelText: 'Language',
                            labelStyle: const TextStyle(color: Colors.white60, fontSize: 11),
                            filled: true,
                            fillColor: const Color(0xFF1E293B),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                          ),
                          items: const [
                            DropdownMenuItem(value: 'ml', child: Text('🌴 Malayalam')),
                            DropdownMenuItem(value: 'ta', child: Text('🦚 Tamil')),
                            DropdownMenuItem(value: 'kn', child: Text('🌸 Kannada')),
                            DropdownMenuItem(value: 'hi', child: Text('🪷 Hindi')),
                            DropdownMenuItem(value: 'all', child: Text('🌐 Global')),
                          ],
                          onChanged: (v) => setDlgState(() => selectedLang = v ?? 'ml'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  DropdownButtonFormField<String>(
                    value: selectedRatio,
                    dropdownColor: const Color(0xFF1E293B),
                    style: const TextStyle(color: Colors.white, fontSize: 12),
                    decoration: InputDecoration(
                      labelText: 'Aspect Ratio / Format',
                      labelStyle: const TextStyle(color: Colors.white60, fontSize: 11),
                      filled: true,
                      fillColor: const Color(0xFF1E293B),
                      contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'feed_1x1', child: Text('Square (1:1)')),
                      DropdownMenuItem(value: 'story_9x16', child: Text('Story / Reels (9:16)')),
                      DropdownMenuItem(value: 'portrait_4x5', child: Text('Portrait (4:5)')),
                    ],
                    onChanged: (v) => setDlgState(() => selectedRatio = v ?? 'feed_1x1'),
                  ),
                ],
              ),
            ),
            actions: [
              TextButton(
                child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
                onPressed: () => Navigator.pop(ctx),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFD700),
                  foregroundColor: Colors.black,
                ),
                onPressed: isUploading
                    ? null
                    : () async {
                        final title = titleController.text.trim();
                        if (title.isEmpty) return;

                        setDlgState(() => isUploading = true);

                        String finalImageUrl = urlController.text.trim();

                        if (pickedMediaFile != null) {
                          final uploadedUrl = await PocketPresidentPosterService.uploadPosterImageToSupabase(
                            imageFile: File(pickedMediaFile!.path),
                            title: title,
                          );
                          if (uploadedUrl != null && uploadedUrl.isNotEmpty) {
                            finalImageUrl = uploadedUrl;
                          }
                        }

                        if (finalImageUrl.isEmpty) {
                          setDlgState(() => isUploading = false);
                          return;
                        }

                        final poster = PresidentEducationalPoster(
                          id: 'poster_${DateTime.now().millisecondsSinceEpoch}',
                          title: title,
                          subtitle: subtitleController.text.trim(),
                          imageUrl: finalImageUrl,
                          language: selectedLang,
                          aspectRatio: selectedRatio,
                          category: selectedCategory,
                          createdAt: DateTime.now(),
                        );

                        await PocketPresidentPosterService.addPoster(poster);
                        if (mounted) setState(() {});
                        Navigator.pop(ctx);
                      },
                child: isUploading
                    ? const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.black))
                    : const Text('Save & Store 💾', style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showSendPosterModal(PresidentEducationalPoster poster) {
    String searchCitizen = '';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setModalState) {
            final query = searchCitizen.toLowerCase().trim();
            final matchedUsers = allProfiles.where((u) {
              if (query.isEmpty) return true;
              final name = (u['name'] ?? u['display_name'] ?? '').toString().toLowerCase();
              final email = (u['email'] ?? '').toString().toLowerCase();
              final uid = (u['id'] ?? '').toString().toLowerCase();
              return name.contains(query) || email.contains(query) || uid.contains(query);
            }).toList();

            return Container(
              padding: EdgeInsets.only(
                left: 16,
                right: 16,
                top: 16,
                bottom: MediaQuery.of(ctx).viewInsets.bottom + 16,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Send Poster to Citizen 💬',
                        style: GoogleFonts.outfit(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                      TextButton.icon(
                        style: TextButton.styleFrom(foregroundColor: const Color(0xFF10B981)),
                        icon: const Icon(Icons.campaign_rounded, size: 16),
                        label: const Text('Broadcast All', style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                        onPressed: () {
                          Navigator.pop(ctx);
                          _confirmBroadcastPosterToAll(poster);
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Card: "${poster.title}"',
                    style: GoogleFonts.inter(color: const Color(0xFFFFD700), fontSize: 12),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    onChanged: (v) => setModalState(() => searchCitizen = v),
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                    decoration: InputDecoration(
                      hintText: 'Search citizen by name or ID...',
                      hintStyle: const TextStyle(color: Colors.white38, fontSize: 12),
                      prefixIcon: const Icon(Icons.search, color: Colors.white54, size: 18),
                      filled: true,
                      fillColor: const Color(0xFF1E293B),
                      contentPadding: const EdgeInsets.symmetric(vertical: 8),
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide.none),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 260,
                    child: matchedUsers.isEmpty
                        ? Center(
                            child: Text(
                              'No matching citizens found.',
                              style: GoogleFonts.inter(color: Colors.white38, fontSize: 12),
                            ),
                          )
                        : ListView.builder(
                            itemCount: matchedUsers.length,
                            itemBuilder: (context, idx) {
                              final user = matchedUsers[idx];
                              final name = (user['name'] ?? user['display_name'] ?? 'Learner').toString();
                              final uid = (user['id'] ?? '').toString();
                              final pic = user['profile_image_url']?.toString();

                              return Container(
                                margin: const EdgeInsets.only(bottom: 6),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1E293B),
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: ListTile(
                                  contentPadding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
                                  leading: CircleAvatar(
                                    backgroundImage: pic != null && pic.isNotEmpty ? CachedNetworkImageProvider(pic) : null,
                                    backgroundColor: const Color(0xFFFFD700),
                                    child: pic == null || pic.isEmpty
                                        ? Text(name.isNotEmpty ? name[0] : 'L', style: const TextStyle(color: Colors.black))
                                        : null,
                                  ),
                                  title: Text(name, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.bold)),
                                  subtitle: Text(
                                    'ID: ${uid.length > 8 ? uid.substring(0, 8) : uid}...',
                                    style: const TextStyle(color: Colors.white54, fontSize: 11),
                                  ),
                                  trailing: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: const Color(0xFFFFD700),
                                      foregroundColor: Colors.black,
                                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                    ),
                                    child: const Text('Send', style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.bold)),
                                    onPressed: () async {
                                      await PocketPresidentPosterService.sendPosterToCitizenChat(
                                        targetUserId: uid,
                                        poster: poster,
                                      );
                                      Navigator.pop(ctx);
                                      if (!mounted) return;
                                      ScaffoldMessenger.of(context).showSnackBar(
                                        SnackBar(content: Text('Poster sent to $name\'s chat! 📜'), backgroundColor: Colors.green),
                                      );
                                    },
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
      },
    );
  }

  void _showSendImageToCitizenDialog({
    required BuildContext context,
    required String targetUserId,
    required String citizenName,
    required Function(String url, String? caption) onSend,
  }) {
    final urlController = TextEditingController();
    final captionController = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0F172A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.add_photo_alternate_rounded, color: Color(0xFFFFD700)),
            const SizedBox(width: 8),
            Text('Send Image / Educational Card', style: GoogleFonts.outfit(color: Colors.white, fontSize: 15)),
          ],
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('Send to $citizenName as The President 👑',
                  style: GoogleFonts.inter(color: const Color(0xFFFFD700), fontSize: 11.5)),
              const SizedBox(height: 12),
              TextField(
                controller: urlController,
                style: const TextStyle(color: Colors.white, fontSize: 13),
                decoration: InputDecoration(
                  labelText: 'Image URL or File Path',
                  labelStyle: const TextStyle(color: Colors.white60, fontSize: 12),
                  filled: true,
                  fillColor: const Color(0xFF1E293B),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: captionController,
                style: const TextStyle(color: Colors.white, fontSize: 13),
                decoration: InputDecoration(
                  labelText: 'Caption (Optional)',
                  labelStyle: const TextStyle(color: Colors.white60, fontSize: 12),
                  filled: true,
                  fillColor: const Color(0xFF1E293B),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
            onPressed: () => Navigator.pop(ctx),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFD700), foregroundColor: Colors.black),
            child: const Text('Send Image', style: TextStyle(fontWeight: FontWeight.bold)),
            onPressed: () {
              final url = urlController.text.trim();
              if (url.isNotEmpty) {
                onSend(url, captionController.text.trim());
                Navigator.pop(ctx);
              }
            },
          ),
        ],
      ),
    );
  }

  // 2. PRESIDENT VIBE / STORY SUB-TAB
  Widget _buildPresidentVibeSubTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF1E1B4B), Color(0xFF0F172A)],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFFFFD700).withValues(alpha: 0.3),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.auto_awesome_rounded,
                        color: Color(0xFFFFD700), size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Post Official President Vibe 👑',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Presidential vibes appear in all citizens\' status feeds with an animated Golden Crown Aura.',
                  style:
                      GoogleFonts.inter(color: Colors.white60, fontSize: 11.5),
                ),
                const SizedBox(height: 14),

                // Caption
                Text(
                  'Vibe Message / Caption:',
                  style:
                      GoogleFonts.outfit(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: _presidentVibeCaptionController,
                  maxLines: 3,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText:
                        'e.g., "Good morning Pocket World! 🌟 Today\'s English idiom is..."',
                    hintStyle:
                        const TextStyle(color: Colors.white38, fontSize: 12),
                    filled: true,
                    fillColor: const Color(0xFF0F172A),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),

                // Media URL (optional)
                Text(
                  'Media Image URL (Optional):',
                  style:
                      GoogleFonts.outfit(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: _presidentVibeMediaUrlController,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: 'https://images.unsplash.com/...',
                    hintStyle:
                        const TextStyle(color: Colors.white38, fontSize: 12),
                    filled: true,
                    fillColor: const Color(0xFF0F172A),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFD700),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.rocket_launch_rounded, size: 16),
                  label: const Text(
                    'Publish President Vibe to Feed 🚀',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  onPressed: () async {
                    final caption = _presidentVibeCaptionController.text.trim();
                    if (caption.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter a caption for the vibe.'),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    final media = _presidentVibeMediaUrlController.text.trim();
                    await PocketPresidentService.postPresidentVibe(
                      caption: caption,
                      mediaUrl: media.isNotEmpty ? media : null,
                      mediaType: media.isNotEmpty ? 'image' : 'text',
                      duration: _presidentVibeDuration,
                    );

                    _presidentVibeCaptionController.clear();
                    _presidentVibeMediaUrlController.clear();

                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                            'Official President Vibe posted to all feeds! 🌟'),
                        backgroundColor: Colors.green,
                      ),
                    );
                    setState(() {});
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Active Vibes Preview
          FutureBuilder<List<Map<String, dynamic>>>(
            future: PocketPresidentService.getActivePresidentVibes(),
            builder: (context, snapshot) {
              final vibes = snapshot.data ?? [];
              if (vibes.isEmpty) return const SizedBox.shrink();

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Currently Active President Vibes (${vibes.length})',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  ...vibes.map((v) => Container(
                        margin: const EdgeInsets.only(bottom: 8),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF131B26),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.08),
                          ),
                        ),
                        child: Row(
                          children: [
                            const Text('🌟', style: TextStyle(fontSize: 18)),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                v['caption']?.toString() ?? '',
                                style: GoogleFonts.inter(
                                    color: Colors.white70, fontSize: 12),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              '👀 ${v['views_count'] ?? 0}',
                              style: GoogleFonts.outfit(
                                  color: const Color(0xFFFFD700), fontSize: 11),
                            ),
                          ],
                        ),
                      )),
                ],
              );
            },
          ),
        ],
      ),
    );
  }

  // 3. PRESIDENTIAL ANNOUNCEMENTS & ADS SUB-TAB
  Widget _buildPresidentAnnouncementsSubTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF111827),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFFFFD700).withValues(alpha: 0.3),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.campaign_rounded,
                        color: Color(0xFFFFD700), size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Broadcast Presidential Announcement / Ad',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15.5,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Dispatches an official presidential alert or house promotional message to all Pocket World citizens.',
                  style:
                      GoogleFonts.inter(color: Colors.white60, fontSize: 11.5),
                ),
                const SizedBox(height: 14),
                Text('Announcement Title:',
                    style: GoogleFonts.outfit(
                        color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 6),
                TextField(
                  controller: _presidentAnnouncementTitleController,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: 'e.g., Grand English League Tournament 🏆',
                    hintStyle:
                        const TextStyle(color: Colors.white38, fontSize: 12),
                    filled: true,
                    fillColor: const Color(0xFF1E293B),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text('Announcement Content / Body:',
                    style: GoogleFonts.outfit(
                        color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 6),
                TextField(
                  controller: _presidentAnnouncementContentController,
                  maxLines: 4,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText:
                        'Type official decree, new features, or promotional campaign details...',
                    hintStyle:
                        const TextStyle(color: Colors.white38, fontSize: 12),
                    filled: true,
                    fillColor: const Color(0xFF1E293B),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text('Poster / Banner Image URL (Optional):',
                    style: GoogleFonts.outfit(
                        color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _presidentAnnouncementMediaUrlController,
                        style:
                            const TextStyle(color: Colors.white, fontSize: 13),
                        decoration: InputDecoration(
                          hintText: 'Poster URL or tap Gallery button',
                          hintStyle: const TextStyle(
                              color: Colors.white38, fontSize: 12),
                          filled: true,
                          fillColor: const Color(0xFF1E293B),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    InkWell(
                      onTap: () async {
                        final picker = ImagePicker();
                        final picked = await picker.pickImage(
                          source: ImageSource.gallery,
                          imageQuality: 85,
                        );
                        if (picked != null) {
                          try {
                            final bytes = await picked.readAsBytes();
                            final fileName =
                                'broadcast_${DateTime.now().millisecondsSinceEpoch}.jpg';
                            await Supabase.instance.client.storage
                                .from('announcements')
                                .uploadBinary(fileName, bytes);
                            final url = Supabase.instance.client.storage
                                .from('announcements')
                                .getPublicUrl(fileName);
                            _presidentAnnouncementMediaUrlController.text = url;
                          } catch (_) {
                            _presidentAnnouncementMediaUrlController.text =
                                picked.path;
                          }
                          if (mounted) setState(() {});
                        }
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 14),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFD700).withValues(alpha: 0.2),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color:
                                const Color(0xFFFFD700).withValues(alpha: 0.5),
                          ),
                        ),
                        child: const Icon(
                          Icons.add_photo_alternate_rounded,
                          color: Color(0xFFFFD700),
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Text('Priority: ',
                        style: GoogleFonts.outfit(
                            color: Colors.white70, fontSize: 12)),
                    const SizedBox(width: 10),
                    DropdownButton<String>(
                      value: _presidentAnnouncementPriority,
                      dropdownColor: const Color(0xFF1E293B),
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                      items: const [
                        DropdownMenuItem(
                            value: 'normal', child: Text('Normal')),
                        DropdownMenuItem(value: 'high', child: Text('High ⭐')),
                        DropdownMenuItem(
                            value: 'urgent', child: Text('Urgent 🚨')),
                      ],
                      onChanged: (val) {
                        if (val != null) {
                          setState(() => _presidentAnnouncementPriority = val);
                        }
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFD700),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon:
                      const Icon(Icons.broadcast_on_personal_rounded, size: 16),
                  label: const Text(
                    'Broadcast to All Citizens 📢',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  onPressed: () async {
                    final title =
                        _presidentAnnouncementTitleController.text.trim();
                    final content =
                        _presidentAnnouncementContentController.text.trim();
                    final mediaUrl =
                        _presidentAnnouncementMediaUrlController.text.trim();

                    if (title.isEmpty || content.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter both title and content.'),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    await PocketPresidentService.broadcastAnnouncement(
                      title: title,
                      content: content,
                      mediaUrl: mediaUrl.isNotEmpty ? mediaUrl : null,
                      priority: _presidentAnnouncementPriority,
                    );

                    _presidentAnnouncementTitleController.clear();
                    _presidentAnnouncementContentController.clear();
                    _presidentAnnouncementMediaUrlController.clear();

                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content:
                            Text('Presidential Announcement broadcasted! 📢'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // 📱 Official Instagram Community Card for President Campaigns
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF833AB4),
                  Color(0xFFFD1D1D),
                  Color(0xFFFCB045)
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFFE1306C).withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.camera_alt_rounded,
                        color: Colors.white, size: 24),
                    const SizedBox(width: 8),
                    Text(
                      'Official Instagram Channel 📸',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Verified',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Handle: @poketmates\nPromote official daily stories, reels, community tips, and mates leaderboards.',
                  style: GoogleFonts.inter(
                      color: Colors.white.withValues(alpha: 0.9), fontSize: 12),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF833AB4),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        icon: const Icon(Icons.open_in_new_rounded, size: 16),
                        label: const Text('Open Instagram',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        onPressed: () async {
                          await PocketLearningTrackService
                              .openOfficialInstagram();
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black.withValues(alpha: 0.35),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      icon: const Icon(Icons.copy_rounded, size: 16),
                      label: const Text('Copy Link'),
                      onPressed: () {
                        Clipboard.setData(const ClipboardData(
                            text: PocketLearningTrackService
                                .officialInstagramWebUrl));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content:
                                  Text('Instagram link copied to clipboard!')),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // 💬 Official WhatsApp Community Card for President Campaigns
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [
                  Color(0xFF25D366),
                  Color(0xFF128C7E),
                  Color(0xFF075E54),
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF25D366).withValues(alpha: 0.3),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.forum_rounded,
                        color: Colors.white, size: 24),
                    const SizedBox(width: 8),
                    Text(
                      'Official WhatsApp Community 💬',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Active Group',
                        style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Community: Pocket Mates Official English Club\nDirect learner community for updates, daily tips, and peer conversations.',
                  style: GoogleFonts.inter(
                      color: Colors.white.withValues(alpha: 0.95),
                      fontSize: 12),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: const Color(0xFF075E54),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10)),
                        ),
                        icon: const Icon(Icons.open_in_new_rounded, size: 16),
                        label: const Text('Open WhatsApp',
                            style: TextStyle(fontWeight: FontWeight.bold)),
                        onPressed: () async {
                          const url =
                              'https://chat.whatsapp.com/HqRgqeHEQVm6LoZ7L8dO6r';
                          final uri = Uri.parse(url);
                          if (await canLaunchUrl(uri)) {
                            await launchUrl(uri,
                                mode: LaunchMode.externalApplication);
                          }
                        },
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.black.withValues(alpha: 0.35),
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10)),
                      ),
                      icon: const Icon(Icons.copy_rounded, size: 16),
                      label: const Text('Copy Link'),
                      onPressed: () {
                        Clipboard.setData(const ClipboardData(
                            text:
                                'https://chat.whatsapp.com/HqRgqeHEQVm6LoZ7L8dO6r'));
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content:
                                  Text('WhatsApp link copied to clipboard!')),
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          // 🔔 Instant Push Notification (FCM) Dispatcher Card
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF111827),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFF38BDF8).withValues(alpha: 0.3),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.notifications_active_rounded,
                        color: Color(0xFF38BDF8), size: 22),
                    const SizedBox(width: 8),
                    Text(
                      'Instant Push Notification (FCM) 🔔',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15.5,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF38BDF8).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Text(
                        'Cloud Messaging',
                        style: TextStyle(
                            color: Color(0xFF38BDF8),
                            fontSize: 10.5,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Send instant lock-screen push notifications to all registered devices or to a specific citizen.',
                  style: GoogleFonts.inter(color: Colors.white60, fontSize: 12),
                ),
                const SizedBox(height: 14),
                // Target selection: Broadcast vs Individual
                Row(
                  children: [
                    ChoiceChip(
                      label: const Text('📢 Broadcast to All'),
                      selected: _pushNotificationTarget == 'broadcast',
                      selectedColor: const Color(0xFF38BDF8),
                      labelStyle: TextStyle(
                        color: _pushNotificationTarget == 'broadcast'
                            ? Colors.black
                            : Colors.white70,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                      onSelected: (selected) {
                        if (selected) {
                          setState(() => _pushNotificationTarget = 'broadcast');
                        }
                      },
                    ),
                    const SizedBox(width: 10),
                    ChoiceChip(
                      label: const Text('👤 Individual User'),
                      selected: _pushNotificationTarget == 'individual',
                      selectedColor: const Color(0xFF38BDF8),
                      labelStyle: TextStyle(
                        color: _pushNotificationTarget == 'individual'
                            ? Colors.black
                            : Colors.white70,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                      onSelected: (selected) {
                        if (selected) {
                          setState(
                              () => _pushNotificationTarget = 'individual');
                        }
                      },
                    ),
                  ],
                ),
                if (_pushNotificationTarget == 'individual') ...[
                  const SizedBox(height: 12),
                  Text(
                    'Target User ID (UUID):',
                    style:
                        GoogleFonts.outfit(color: Colors.white70, fontSize: 12),
                  ),
                  const SizedBox(height: 6),
                  TextField(
                    controller: _pushNotificationUserIdController,
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                    decoration: InputDecoration(
                      hintText: 'e.g. 1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d',
                      hintStyle:
                          const TextStyle(color: Colors.white38, fontSize: 12),
                      filled: true,
                      fillColor: const Color(0xFF0F172A),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: Colors.white.withValues(alpha: 0.1),
                        ),
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 12),
                Text(
                  'Notification Title:',
                  style:
                      GoogleFonts.outfit(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: _pushNotificationTitleController,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: 'e.g., Today\'s English Mission is Live! 🔥',
                    hintStyle:
                        const TextStyle(color: Colors.white38, fontSize: 12),
                    filled: true,
                    fillColor: const Color(0xFF0F172A),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Notification Message / Body:',
                  style:
                      GoogleFonts.outfit(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 6),
                TextField(
                  controller: _pushNotificationBodyController,
                  maxLines: 2,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: 'e.g., Join your mates in the speaking room now!',
                    hintStyle:
                        const TextStyle(color: Colors.white38, fontSize: 12),
                    filled: true,
                    fillColor: const Color(0xFF0F172A),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(
                        color: Colors.white.withValues(alpha: 0.1),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF38BDF8),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: _isSendingPushNotification
                      ? const SizedBox(
                          width: 16,
                          height: 16,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Colors.black),
                        )
                      : const Icon(Icons.send_rounded, size: 16),
                  label: Text(
                    _isSendingPushNotification
                        ? 'Dispatching Push Notification...'
                        : (_pushNotificationTarget == 'broadcast'
                            ? 'Dispatch Broadcast to All Citizens 🚀'
                            : 'Send Push to Specific User 📲'),
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  onPressed: _isSendingPushNotification
                      ? null
                      : () async {
                          final title =
                              _pushNotificationTitleController.text.trim();
                          final body =
                              _pushNotificationBodyController.text.trim();
                          final targetUid =
                              _pushNotificationUserIdController.text.trim();

                          if (title.isEmpty || body.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                    'Please provide both title and message.'),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }

                          if (_pushNotificationTarget == 'individual' &&
                              targetUid.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('Please enter a target User ID.'),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }

                          setState(() => _isSendingPushNotification = true);

                          try {
                            final Map<String, dynamic> payload = {
                              'action': _pushNotificationTarget,
                              'title': title,
                              'body': body,
                              'data': {
                                'type': 'admin_manual_push',
                                'timestamp': DateTime.now().toIso8601String(),
                              },
                            };
                            if (_pushNotificationTarget == 'individual') {
                              payload['user_id'] = targetUid;
                            }

                            final response = await SupaFlow.client.functions
                                .invoke('send-push-notification',
                                    body: payload);

                            if (!mounted) return;

                            if (response.status == 200) {
                              _pushNotificationTitleController.clear();
                              _pushNotificationBodyController.clear();
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                      'Push notification dispatched successfully! 🔔'),
                                  backgroundColor: Colors.green,
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                      'Push dispatch returned status ${response.status}'),
                                  backgroundColor: Colors.orange,
                                ),
                              );
                            }
                          } catch (e) {
                            if (!mounted) return;
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('Push dispatch failed: $e'),
                                backgroundColor: Colors.red,
                              ),
                            );
                          } finally {
                            if (mounted) {
                              setState(
                                  () => _isSendingPushNotification = false);
                            }
                          }
                        },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 4. CITADEL 24-HOUR PRESIDENTIAL RESIDENCY PROTECTION
  Widget _buildPresidentProtectionSubTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF111827),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFF22C55E).withValues(alpha: 0.3),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.shield_rounded,
                        color: Color(0xFF22C55E), size: 20),
                    const SizedBox(width: 8),
                    Text(
                      'Presidential Citadel Residency Guard 🛡️',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 15.5,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'As per audio decree, citadels placed under Presidential Protection are sheltered for 24 hours from combat raids, and an automated alert is sent to the citizen.',
                  style:
                      GoogleFonts.inter(color: Colors.white60, fontSize: 11.5),
                ),
                const SizedBox(height: 16),
                Text('Citizen User ID to Protect:',
                    style: GoogleFonts.outfit(
                        color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 6),
                TextField(
                  controller: _presidentProtectionTargetController,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: 'Enter target user_id (UUID or robot ID)...',
                    hintStyle:
                        const TextStyle(color: Colors.white38, fontSize: 12),
                    filled: true,
                    fillColor: const Color(0xFF1E293B),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Text('Protection Duration: ',
                        style: GoogleFonts.outfit(
                            color: Colors.white70, fontSize: 12)),
                    const SizedBox(width: 10),
                    DropdownButton<int>(
                      value: _presidentProtectionHours,
                      dropdownColor: const Color(0xFF1E293B),
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                      items: const [
                        DropdownMenuItem(value: 12, child: Text('12 Hours')),
                        DropdownMenuItem(
                            value: 24, child: Text('24 Hours (Standard)')),
                        DropdownMenuItem(value: 48, child: Text('48 Hours')),
                      ],
                      onChanged: (val) {
                        if (val != null) {
                          setState(() => _presidentProtectionHours = val);
                        }
                      },
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF22C55E),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.security_rounded, size: 16),
                  label: const Text(
                    'Authorize Presidential Protection & Send Alert 🛡️',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  onPressed: () async {
                    final targetId =
                        _presidentProtectionTargetController.text.trim();
                    if (targetId.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Please enter a target User ID.'),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    await PocketFortressDefenseService
                        .placeUnderPresidentialProtection(
                      targetId,
                      hours: _presidentProtectionHours,
                    );
                    await PocketPresidentService.notifyPresidentialProtection(
                      targetId,
                      hours: _presidentProtectionHours,
                    );

                    _presidentProtectionTargetController.clear();

                    if (!mounted) return;
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                            'User $targetId placed under Presidential Guard for $_presidentProtectionHours hours! 🛡️'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // =============================================================
  // 🎯 CURRICULUM TARGETS & HOMES LIVE JSON STUDIO (User Audio Directive!)
  // =============================================================
  Future<void> _loadCurriculumDayData(int day) async {
    setState(() {
      _curriculumSelectedDay = day;
      _curriculumLoading = true;
      _curriculumStatusMsg = '';
    });

    try {
      final rawJson = await PocketDayCurriculumService.getDayRawJson(day);
      final hasOverride = await PocketDayCurriculumService.hasDayOverride(day);
      Map<String, dynamic> decoded = {};
      try {
        decoded = json.decode(rawJson) as Map<String, dynamic>;
      } catch (_) {}

      final topicEn = PocketDayCurriculumService.getLocalizedText(
          decoded['course']?['topic'],
          lang: 'en');
      final topicMl = PocketDayCurriculumService.getLocalizedText(
          decoded['course']?['topic'],
          lang: 'ml');
      final grammar = decoded['grammarRule'] as Map<String, dynamic>? ?? {};
      final formula = grammar['formula']?.toString() ?? '';
      final goldenTipEn = PocketDayCurriculumService.getLocalizedText(
          grammar['goldenTip'],
          lang: 'en');
      final goldenTipMl = PocketDayCurriculumService.getLocalizedText(
          grammar['goldenTip'],
          lang: 'ml');

      // Prettify JSON
      String formattedJson = rawJson;
      try {
        const encoder = JsonEncoder.withIndent('  ');
        formattedJson = encoder.convert(decoded);
      } catch (_) {}

      if (mounted) {
        setState(() {
          _curriculumJsonController.text = formattedJson;
          _topicEnController.text = topicEn;
          _topicMlController.text = topicMl;
          _formulaController.text = formula;
          _goldenTipEnController.text = goldenTipEn;
          _goldenTipMlController.text = goldenTipMl;
          _curriculumHasOverride = hasOverride;
          _curriculumLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _curriculumLoading = false;
          _curriculumStatusMsg = 'Error loading day $day: $e';
        });
      }
    }
  }

  Future<void> _saveCurriculumOverride() async {
    final text = _curriculumJsonController.text.trim();
    if (text.isEmpty) return;

    try {
      final decoded = json.decode(text);
      if (decoded is! Map<String, dynamic>) {
        throw const FormatException('Curriculum root must be a JSON object.');
      }

      await PocketDayCurriculumService.saveDayOverride(
          _curriculumSelectedDay, text);

      if (mounted) {
        setState(() {
          _curriculumHasOverride = true;
          _curriculumStatusMsg =
              '✅ Day $_curriculumSelectedDay curriculum live override saved & active!';
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                '🎉 Day $_curriculumSelectedDay curriculum live override saved & active!'),
            backgroundColor: const Color(0xFF10B981),
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _curriculumStatusMsg = '❌ Invalid JSON: $e';
        });
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ JSON syntax error: $e'),
            backgroundColor: Colors.red,
            behavior: SnackBarBehavior.floating,
          ),
        );
      }
    }
  }

  Future<void> _applyQuickFormToCurriculumJson() async {
    try {
      final currentText = _curriculumJsonController.text.trim();
      Map<String, dynamic> data = {};
      if (currentText.isNotEmpty) {
        data = json.decode(currentText) as Map<String, dynamic>;
      }

      // Update topic
      final course = Map<String, dynamic>.from(
          data['course'] as Map<String, dynamic>? ?? {});
      final topicMap = Map<String, dynamic>.from(
          course['topic'] is Map ? course['topic'] : {});
      topicMap['en'] = _topicEnController.text.trim();
      topicMap['ml'] = _topicMlController.text.trim();
      course['topic'] = topicMap;
      data['course'] = course;

      // Update grammar rule
      final grammar = Map<String, dynamic>.from(
          data['grammarRule'] as Map<String, dynamic>? ?? {});
      grammar['formula'] = _formulaController.text.trim();
      final tipMap = Map<String, dynamic>.from(
          grammar['goldenTip'] is Map ? grammar['goldenTip'] : {});
      tipMap['en'] = _goldenTipEnController.text.trim();
      tipMap['ml'] = _goldenTipMlController.text.trim();
      grammar['goldenTip'] = tipMap;
      data['grammarRule'] = grammar;

      const encoder = JsonEncoder.withIndent('  ');
      final formatted = encoder.convert(data);
      _curriculumJsonController.text = formatted;
      await _saveCurriculumOverride();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to apply quick form: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _resetCurriculumOverride() async {
    await PocketDayCurriculumService.resetDayToAsset(_curriculumSelectedDay);
    await _loadCurriculumDayData(_curriculumSelectedDay);
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              '🔄 Reset Day $_curriculumSelectedDay to bundled asset JSON.'),
          backgroundColor: const Color(0xFF0284C7),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  void _formatCurriculumJson() {
    try {
      final text = _curriculumJsonController.text.trim();
      final decoded = json.decode(text);
      const encoder = JsonEncoder.withIndent('  ');
      _curriculumJsonController.text = encoder.convert(decoded);
      setState(() => _curriculumStatusMsg = '✨ JSON beautified successfully!');
    } catch (e) {
      setState(() => _curriculumStatusMsg = '❌ Syntax error: $e');
    }
  }

  Widget _buildCurriculumTargetsTab() {
    return Container(
      color: const Color(0xFF0F172A),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Header Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                    color: const Color(0xFFFFD700).withValues(alpha: 0.5)),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFD700).withValues(alpha: 0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Text('🎯', style: TextStyle(fontSize: 26)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Curriculum & Targets Studio',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Inspect & live-edit Days 1–90 JSONs on the fly. Corrections apply immediately in-app without waiting for store releases!',
                          style: GoogleFonts.inter(
                            color: Colors.white70,
                            fontSize: 11.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Search / Filter Input
            TextField(
              style: GoogleFonts.outfit(color: Colors.white, fontSize: 13),
              decoration: InputDecoration(
                hintText: 'Filter by day number (e.g. 1, 2, 15)...',
                hintStyle:
                    GoogleFonts.outfit(color: Colors.white38, fontSize: 13),
                prefixIcon: const Icon(Icons.search_rounded,
                    color: Color(0xFFFFD700), size: 18),
                filled: true,
                fillColor: const Color(0xFF1E293B),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 10),
              ),
              onChanged: (val) {
                setState(() => _curriculumFilterText = val.trim());
              },
            ),
            const SizedBox(height: 12),

            // Horizontal Day Selector Chips
            SizedBox(
              height: 44,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 90,
                itemBuilder: (ctx, index) {
                  final day = index + 1;
                  if (_curriculumFilterText.isNotEmpty &&
                      !'$day'.contains(_curriculumFilterText)) {
                    return const SizedBox.shrink();
                  }
                  final isSelected = day == _curriculumSelectedDay;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(
                        'Day $day',
                        style: GoogleFonts.outfit(
                          color: isSelected ? Colors.black : Colors.white70,
                          fontWeight:
                              isSelected ? FontWeight.w900 : FontWeight.w600,
                          fontSize: 12,
                        ),
                      ),
                      selected: isSelected,
                      selectedColor: const Color(0xFFFFD700),
                      backgroundColor: const Color(0xFF1E293B),
                      side: BorderSide(
                        color: isSelected
                            ? const Color(0xFFFFD700)
                            : Colors.white12,
                      ),
                      onSelected: (_) => _loadCurriculumDayData(day),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),

            // Current Day Status Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFF1E293B),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: _curriculumHasOverride
                      ? const Color(0xFF10B981)
                      : Colors.white12,
                  width: _curriculumHasOverride ? 1.5 : 1.0,
                ),
              ),
              child: Row(
                children: [
                  Icon(
                    _curriculumHasOverride
                        ? Icons.bolt_rounded
                        : Icons.inventory_2_outlined,
                    color: _curriculumHasOverride
                        ? const Color(0xFF10B981)
                        : Colors.white54,
                    size: 22,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Editing Day $_curriculumSelectedDay • House $_curriculumSelectedDay',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          _curriculumHasOverride
                              ? '🟢 Live In-App Override Active'
                              : '⚪ Using Bundled App Asset',
                          style: GoogleFonts.inter(
                            color: _curriculumHasOverride
                                ? const Color(0xFF10B981)
                                : Colors.white54,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  // Editor mode switch
                  SegmentedButton<int>(
                    segments: const [
                      ButtonSegment(
                          value: 0,
                          label: Text('JSON Code',
                              style: TextStyle(fontSize: 10.5))),
                      ButtonSegment(
                          value: 1,
                          label: Text('Quick Form',
                              style: TextStyle(fontSize: 10.5))),
                    ],
                    selected: {_curriculumEditorMode},
                    onSelectionChanged: (val) {
                      setState(() => _curriculumEditorMode = val.first);
                    },
                    style: SegmentedButton.styleFrom(
                      backgroundColor: const Color(0xFF0F172A),
                      selectedBackgroundColor: const Color(0xFFFFD700),
                      selectedForegroundColor: Colors.black,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
            if (_curriculumStatusMsg.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                _curriculumStatusMsg,
                style: GoogleFonts.inter(
                  color: _curriculumStatusMsg.startsWith('✅')
                      ? const Color(0xFF10B981)
                      : (_curriculumStatusMsg.startsWith('✨')
                          ? const Color(0xFFFFD700)
                          : Colors.redAccent),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
            const SizedBox(height: 16),

            if (_curriculumLoading)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(40),
                  child: CircularProgressIndicator(color: Color(0xFFFFD700)),
                ),
              )
            else if (_curriculumEditorMode == 0) ...[
              // JSON Code Editor View
              Row(
                children: [
                  Text(
                    'day_${_curriculumSelectedDay}_curriculum.json',
                    style: GoogleFonts.robotoMono(
                        color: const Color(0xFF38BDF8),
                        fontSize: 12,
                        fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  IconButton(
                    tooltip: 'Beautify JSON',
                    icon: const Icon(Icons.auto_fix_high_rounded,
                        color: Color(0xFFFFD700), size: 18),
                    onPressed: _formatCurriculumJson,
                  ),
                  IconButton(
                    tooltip: 'Copy JSON',
                    icon: const Icon(Icons.copy_rounded,
                        color: Colors.white70, size: 18),
                    onPressed: () {
                      Clipboard.setData(
                          ClipboardData(text: _curriculumJsonController.text));
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                            content: Text('📋 JSON copied to clipboard!'),
                            duration: Duration(seconds: 1)),
                      );
                    },
                  ),
                  if (_curriculumHasOverride)
                    IconButton(
                      tooltip: 'Reset to default asset',
                      icon: const Icon(Icons.refresh_rounded,
                          color: Colors.orangeAccent, size: 18),
                      onPressed: _resetCurriculumOverride,
                    ),
                ],
              ),
              const SizedBox(height: 6),
              Container(
                decoration: BoxDecoration(
                  color: const Color(0xFF020617),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white12),
                ),
                child: TextField(
                  controller: _curriculumJsonController,
                  maxLines: 22,
                  style: GoogleFonts.robotoMono(
                    color: const Color(0xFFE2E8F0),
                    fontSize: 11.5,
                    height: 1.45,
                  ),
                  decoration: const InputDecoration(
                    contentPadding: EdgeInsets.all(14),
                    border: InputBorder.none,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  OutlinedButton.icon(
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFFFD700),
                      side: const BorderSide(color: Color(0xFFFFD700)),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                    ),
                    onPressed: _formatCurriculumJson,
                    icon: const Icon(Icons.check_circle_outline_rounded,
                        size: 18),
                    label: const Text('Format & Validate'),
                  ),
                  const Spacer(),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF10B981),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
                      elevation: 4,
                    ),
                    onPressed: _saveCurriculumOverride,
                    icon: const Icon(Icons.save_rounded, size: 20),
                    label: Text(
                      'SAVE & APPLY LIVE OVERRIDE',
                      style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w900, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ] else ...[
              // Quick Form Editor View
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.white12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Topic Title (English)',
                        style: GoogleFonts.outfit(
                            color: Colors.white70, fontSize: 12)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _topicEnController,
                      style:
                          GoogleFonts.outfit(color: Colors.white, fontSize: 14),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFF0F172A),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text('Topic Title (Malayalam)',
                        style: GoogleFonts.outfit(
                            color: Colors.white70, fontSize: 12)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _topicMlController,
                      style:
                          GoogleFonts.outfit(color: Colors.white, fontSize: 14),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFF0F172A),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text('Grammar Formula / Rule',
                        style: GoogleFonts.outfit(
                            color: Colors.white70, fontSize: 12)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _formulaController,
                      style: GoogleFonts.robotoMono(
                          color: const Color(0xFFFFD700),
                          fontSize: 13,
                          fontWeight: FontWeight.bold),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFF0F172A),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text('Golden Tip (English)',
                        style: GoogleFonts.outfit(
                            color: Colors.white70, fontSize: 12)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _goldenTipEnController,
                      style:
                          GoogleFonts.outfit(color: Colors.white, fontSize: 13),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFF0F172A),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text('Golden Tip (Malayalam)',
                        style: GoogleFonts.outfit(
                            color: Colors.white70, fontSize: 12)),
                    const SizedBox(height: 6),
                    TextField(
                      controller: _goldenTipMlController,
                      style:
                          GoogleFonts.outfit(color: Colors.white, fontSize: 13),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: const Color(0xFF0F172A),
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(10),
                            borderSide: BorderSide.none),
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                      ),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      height: 48,
                      child: ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF10B981),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        onPressed: _applyQuickFormToCurriculumJson,
                        icon: const Icon(Icons.check_circle_rounded, size: 20),
                        label: Text(
                          'UPDATE JSON & SAVE LIVE OVERRIDE',
                          style: GoogleFonts.outfit(
                              fontWeight: FontWeight.w900, fontSize: 13),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  // ==========================================
  // 🦁 KIDS PANEL (LION DESK) - SUPREME AUTHORITY FOR STUDENTS
  // ==========================================

  Future<void> _loadLionKidsInquiries() async {
    if (!mounted) return;
    setState(() => _isLoadingLionKidsInquiries = true);
    try {
      final res = await supabase
          .from('kids_messages')
          .select(
              'id, sender_id, receiver_id, message_text, message_type, created_at, is_read')
          .eq('receiver_id', 'mentor_animal_king_lion')
          .order('created_at', ascending: false)
          .limit(50);

      final list =
          (res as List).map((m) => Map<String, dynamic>.from(m)).toList();
      if (mounted) {
        setState(() {
          _lionKidsInquiries = list;
          _isLoadingLionKidsInquiries = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading Lion kids inquiries: $e');
      if (mounted) setState(() => _isLoadingLionKidsInquiries = false);
    }
  }

  Widget _buildLionKidsDeskTab() {
    final pendingCount =
        _lionKidsInquiries.where((i) => i['is_read'] != true).length;
    return Column(
      children: [
        // Lion Sovereign Royal Sub-navigation Bar
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          padding: const EdgeInsets.all(4),
          decoration: BoxDecoration(
            color: const Color(0xFF1E1B4B),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: const Color(0xFFFFD700).withValues(alpha: 0.35),
              width: 1.2,
            ),
          ),
          child: Row(
            children: [
              _buildLionKidsSubNavButton(
                label: 'Chats ${pendingCount > 0 ? '($pendingCount)' : ''}',
                icon: Icons.forum_rounded,
                index: 0,
              ),
              _buildLionKidsSubNavButton(
                label: '100 Days',
                icon: Icons.military_tech_rounded,
                index: 1,
              ),
              _buildLionKidsSubNavButton(
                label: 'Safety',
                icon: Icons.shield_rounded,
                index: 2,
              ),
              _buildLionKidsSubNavButton(
                label: 'Broadcast',
                icon: Icons.campaign_rounded,
                index: 3,
              ),
              _buildLionKidsSubNavButton(
                label: 'Homies (100)',
                icon: Icons.pets_rounded,
                index: 4,
              ),
            ],
          ),
        ),

        Expanded(
          child: _lionKidsSubTab == 0
              ? _buildLionKidsInquiriesSubTab()
              : _lionKidsSubTab == 1
                  ? _buildLionKids100DaySubTab()
                  : _lionKidsSubTab == 2
                      ? _buildLionKidsSafetyShieldSubTab()
                      : _lionKidsSubTab == 3
                          ? _buildLionKidsBroadcastSubTab()
                          : _buildLionKidsHomiesSubTab(),
        ),
      ],
    );
  }

  Widget _buildLionKidsSubNavButton({
    required String label,
    required IconData icon,
    required int index,
  }) {
    final isSelected = _lionKidsSubTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _lionKidsSubTab = index),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            gradient: isSelected
                ? const LinearGradient(
                    colors: [Color(0xFFFFD700), Color(0xFFF59E0B)],
                  )
                : null,
            color: isSelected ? null : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                size: 13,
                color: isSelected ? Colors.black : Colors.white70,
              ),
              const SizedBox(width: 4),
              Text(
                label,
                style: GoogleFonts.outfit(
                  color: isSelected ? Colors.black : Colors.white70,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
                  fontSize: 10.5,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // 1. LION KIDS CHATS & INQUIRIES SUB-TAB
  Widget _buildLionKidsInquiriesSubTab() {
    if (_isLoadingLionKidsInquiries) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFFFFD700)),
      );
    }

    final filtered = _lionKidsInquiries.where((inq) {
      final text = (inq['message_text'] ?? '').toString().toLowerCase();
      final sender = (inq['sender_id'] ?? '').toString().toLowerCase();
      final q = _lionKidsInquirySearchQuery.toLowerCase();
      if (q.isNotEmpty && !text.contains(q) && !sender.contains(q)) {
        return false;
      }
      return true;
    }).toList();

    return Column(
      children: [
        // Search & Refresh Row
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  onChanged: (val) =>
                      setState(() => _lionKidsInquirySearchQuery = val),
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: 'Search student chats, questions, IDs...',
                    hintStyle:
                        const TextStyle(color: Colors.white38, fontSize: 12),
                    prefixIcon: const Icon(Icons.search,
                        color: Color(0xFFFFD700), size: 18),
                    filled: true,
                    fillColor: const Color(0xFF1E293B),
                    contentPadding: const EdgeInsets.symmetric(vertical: 8),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                icon:
                    const Icon(Icons.refresh_rounded, color: Color(0xFFFFD700)),
                onPressed: _loadLionKidsInquiries,
                tooltip: 'Refresh Student Chats',
              ),
            ],
          ),
        ),
        const SizedBox(height: 10),

        Expanded(
          child: filtered.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text('🦁', style: TextStyle(fontSize: 48)),
                      const SizedBox(height: 10),
                      Text(
                        'All student chats handled with royal pride!',
                        style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 15,
                            fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'No pending questions from students to King Lion.',
                        style: GoogleFonts.inter(
                            color: Colors.white54, fontSize: 12),
                      ),
                    ],
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: filtered.length,
                  itemBuilder: (context, idx) {
                    final item = filtered[idx];
                    final msg = item['message_text']?.toString() ?? '';
                    final senderId = item['sender_id']?.toString() ?? 'Student';
                    final isRead = item['is_read'] == true;

                    final studentProf = allProfiles.firstWhere(
                      (p) =>
                          p['id']?.toString() == senderId ||
                          p['user_id']?.toString() == senderId,
                      orElse: () => <String, dynamic>{},
                    );
                    final studentName = (studentProf['display_name'] ??
                            studentProf['name'] ??
                            studentProf['username'] ??
                            ContactsNameService().getDisplayName(
                                userId: senderId,
                                fallbackName: 'Young Learner'))
                        .toString();
                    final studentDay =
                        studentProf['learning_day'] ?? studentProf['day'] ?? 1;
                    final studentPlanet =
                        (studentProf['country'] ?? 'Earth').toString();

                    return Card(
                      color: const Color(0xFF1E293B),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                        side: BorderSide(
                          color:
                              isRead ? Colors.white12 : const Color(0xFFFFD700),
                          width: isRead ? 0.8 : 1.5,
                        ),
                      ),
                      margin: const EdgeInsets.only(bottom: 12),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: const BoxDecoration(
                                    color: Color(0xFF334155),
                                    shape: BoxShape.circle,
                                  ),
                                  child: const Text('🎒',
                                      style: TextStyle(fontSize: 18)),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Wrap(
                                        spacing: 6,
                                        runSpacing: 4,
                                        crossAxisAlignment:
                                            WrapCrossAlignment.center,
                                        children: [
                                          Text(
                                            studentName,
                                            style: GoogleFonts.outfit(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 14.5,
                                            ),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal: 6, vertical: 1.5),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFF38BDF8)
                                                  .withValues(alpha: 0.15),
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                              border: Border.all(
                                                  color: const Color(0xFF38BDF8)
                                                      .withValues(alpha: 0.3),
                                                  width: 0.8),
                                            ),
                                            child: Text(
                                              '🪐 $studentPlanet • Day $studentDay',
                                              style: const TextStyle(
                                                color: Color(0xFF38BDF8),
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 3),
                                      Row(
                                        children: [
                                          Text(
                                            'ID: ${senderId.length > 10 ? '${senderId.substring(0, 10)}...' : senderId}',
                                            style: GoogleFonts.inter(
                                              color: Colors.white38,
                                              fontSize: 10,
                                            ),
                                          ),
                                          InkWell(
                                            onTap: () {
                                              Clipboard.setData(ClipboardData(
                                                  text: senderId));
                                              ScaffoldMessenger.of(context)
                                                  .showSnackBar(
                                                const SnackBar(
                                                    content: Text(
                                                        'Student ID copied! 📋'),
                                                    duration: Duration(
                                                        milliseconds: 900)),
                                              );
                                            },
                                            child: const Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 4),
                                              child: Icon(Icons.copy_rounded,
                                                  color: Colors.white38,
                                                  size: 11),
                                            ),
                                          ),
                                          if (item['created_at'] != null) ...[
                                            const Text(' • ',
                                                style: TextStyle(
                                                    color: Colors.white24,
                                                    fontSize: 10)),
                                            Text(
                                              item['created_at']
                                                  .toString()
                                                  .split('T')
                                                  .first,
                                              style: GoogleFonts.inter(
                                                  color: Colors.white38,
                                                  fontSize: 10),
                                            ),
                                          ],
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                if (!isRead)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 3),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFFD700)
                                          .withValues(alpha: 0.2),
                                      borderRadius: BorderRadius.circular(8),
                                      border: Border.all(
                                          color: const Color(0xFFFFD700)),
                                    ),
                                    child: Text(
                                      'NEW',
                                      style: GoogleFonts.outfit(
                                        color: const Color(0xFFFFD700),
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(11),
                              decoration: BoxDecoration(
                                color: const Color(0xFF0F172A),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                    color: Colors.white10, width: 0.6),
                              ),
                              child: Text(
                                msg,
                                style: GoogleFonts.inter(
                                    color: Colors.white, fontSize: 13),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                OutlinedButton.icon(
                                  style: OutlinedButton.styleFrom(
                                    side: const BorderSide(
                                        color: Colors.white24, width: 1),
                                    foregroundColor: Colors.white70,
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 6),
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(8)),
                                  ),
                                  icon: const Icon(Icons.person_search_rounded,
                                      size: 13),
                                  label: const Text('Profile 👤',
                                      style: TextStyle(fontSize: 10.5)),
                                  onPressed: () {
                                    if (senderId.isNotEmpty &&
                                        senderId != 'Student') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              VerfiedSwitchPage(
                                                  userId: senderId),
                                        ),
                                      );
                                    }
                                  },
                                ),
                                const SizedBox(width: 8),
                                ElevatedButton.icon(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFFFFD700),
                                    foregroundColor: Colors.black,
                                    shape: RoundedRectangleBorder(
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 14, vertical: 8),
                                  ),
                                  icon:
                                      const Icon(Icons.reply_rounded, size: 16),
                                  label: Text(
                                    'Reply as King Lion 🦁',
                                    style: GoogleFonts.outfit(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 12),
                                  ),
                                  onPressed: () => _showLionReplyModal(item),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  void _showLionReplyModal(Map<String, dynamic> item) {
    final replyController = TextEditingController();
    final senderId = item['sender_id']?.toString() ?? '';
    bool isSending = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (bContext) => StatefulBuilder(
        builder: (modalContext, setModalState) {
          final bottomInset = MediaQuery.of(modalContext).viewInsets.bottom;
          return Padding(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: 20,
              bottom: bottomInset + 20,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text('🦁', style: TextStyle(fontSize: 28)),
                    const SizedBox(width: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Reply as Sovereign King Lion',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Sending to Student ID: $senderId',
                          style: GoogleFonts.inter(
                            color: const Color(0xFFFFD700),
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                // Quick reply chips
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _buildLionQuickReplyChip(
                      label: 'Roar! Keep shining! 🦁',
                      controller: replyController,
                    ),
                    _buildLionQuickReplyChip(
                      label: 'Great English practice! ⭐',
                      controller: replyController,
                    ),
                    _buildLionQuickReplyChip(
                      label: 'Day 100 Sovereign awaits you! 🏰',
                      controller: replyController,
                    ),
                  ],
                ),
                const SizedBox(height: 12),

                TextField(
                  controller: replyController,
                  maxLines: 3,
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: 'Type royal mentor advice...',
                    hintStyle: const TextStyle(color: Colors.white38),
                    filled: true,
                    fillColor: const Color(0xFF1E293B),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFD700),
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: isSending
                        ? null
                        : () async {
                            final text = replyController.text.trim();
                            if (text.isEmpty) return;
                            setModalState(() => isSending = true);
                            try {
                              await supabase.from('kids_messages').insert({
                                'sender_id': 'mentor_animal_king_lion',
                                'receiver_id': senderId,
                                'message_text': text,
                                'message_type': 'text',
                                'created_at': DateTime.now().toIso8601String(),
                                'is_read': false,
                              });
                              if (item['id'] != null) {
                                await supabase.from('kids_messages').update(
                                    {'is_read': true}).eq('id', item['id']);
                              }
                              Navigator.pop(modalContext);
                              _loadLionKidsInquiries();
                              if (mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        'King Lion reply sent to student! 🦁'),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                              }
                            } catch (e) {
                              setModalState(() => isSending = false);
                              debugPrint('Error sending Lion reply: $e');
                            }
                          },
                    child: isSending
                        ? const CircularProgressIndicator(color: Colors.black)
                        : Text(
                            'Send Royal Advice 🦁',
                            style: GoogleFonts.outfit(
                                fontWeight: FontWeight.bold, fontSize: 14),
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

  Widget _buildLionQuickReplyChip({
    required String label,
    required TextEditingController controller,
  }) {
    return ActionChip(
      backgroundColor: const Color(0xFF1E293B),
      label: Text(label,
          style:
              GoogleFonts.outfit(color: const Color(0xFFFFD700), fontSize: 11)),
      onPressed: () {
        controller.text = label;
      },
    );
  }

  // 2. 100-DAY PROGRESS & ARCHITECTURAL TIERS SUB-TAB
  Widget _buildLionKids100DaySubTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        // Stats Overview
        Row(
          children: [
            _buildLionStatCard(
                'Total Days', '100', '🎒', const Color(0xFF38BDF8)),
            const SizedBox(width: 8),
            _buildLionStatCard(
                'Houses', '10 Tiers', '🏰', const Color(0xFFFFD700)),
            const SizedBox(width: 8),
            _buildLionStatCard(
                'Companions', '100 BOTS', '🐾', const Color(0xFF10B981)),
          ],
        ),
        const SizedBox(height: 16),

        Text(
          'Architectural Homestead Tiers (Days 1–100)',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),

        ...PocketKidsService.houses.map((house) {
          final isLionPalace = house.tier == 10;
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isLionPalace
                    ? const Color(0xFFFFD700)
                    : house.themeColor.withValues(alpha: 0.4),
                width: isLionPalace ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: house.themeColor.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: Center(
                    child:
                        Text(house.emoji, style: const TextStyle(fontSize: 22)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Tier ${house.tier}: ${house.title}',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          if (isLionPalace) ...[
                            const SizedBox(width: 6),
                            const Text('👑', style: TextStyle(fontSize: 14)),
                          ],
                        ],
                      ),
                      Text(
                        house.description,
                        style: GoogleFonts.inter(
                          color: Colors.white70,
                          fontSize: 11.5,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: Text(
                    'Day ${house.unlockedAtDay}+',
                    style: GoogleFonts.outfit(
                      color: house.themeColor,
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }

  Widget _buildLionStatCard(
      String label, String value, String icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            Text(icon, style: const TextStyle(fontSize: 20)),
            const SizedBox(height: 4),
            Text(
              value,
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 16,
              ),
            ),
            Text(
              label,
              style: GoogleFonts.inter(
                color: Colors.white54,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // 3. SAFETY SHIELD & CONTENT FILTERS SUB-TAB
  Widget _buildLionKidsSafetyShieldSubTab() {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFF064E3B), Color(0xFF0F172A)],
            ),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
                color: const Color(0xFF10B981).withValues(alpha: 0.4)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.verified_user_rounded,
                      color: Color(0xFF10B981), size: 24),
                  const SizedBox(width: 8),
                  Text(
                    'Child Safety & Protection Shield',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'Kids Mode is strictly walled off from adult interactions. Content filters, parental math challenges, and isolated chat databases ensure 100% child safety.',
                style: GoogleFonts.inter(color: Colors.white70, fontSize: 12),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _buildLionSafetyPill('Parental Gate Active',
                      Icons.lock_rounded, const Color(0xFF10B981)),
                  const SizedBox(width: 8),
                  _buildLionSafetyPill('Chat Partitioned', Icons.shield_rounded,
                      const Color(0xFF38BDF8)),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Text(
          'Banned Words & Moderation Filter',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: TextField(
                controller: _lionSafetyBannedWordController,
                style: const TextStyle(color: Colors.white, fontSize: 13),
                decoration: InputDecoration(
                  hintText: 'Add inappropriate word to ban...',
                  hintStyle:
                      const TextStyle(color: Colors.white38, fontSize: 12),
                  filled: true,
                  fillColor: const Color(0xFF1E293B),
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 8),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFEF4444),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                final w =
                    _lionSafetyBannedWordController.text.trim().toLowerCase();
                if (w.isNotEmpty && !_lionBannedWords.contains(w)) {
                  setState(() {
                    _lionBannedWords.add(w);
                    _lionSafetyBannedWordController.clear();
                  });
                }
              },
              child:
                  const Text('Add Ban', style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: _lionBannedWords.map((word) {
            return Chip(
              backgroundColor: const Color(0xFF1E293B),
              side: const BorderSide(color: Color(0xFFEF4444)),
              label: Text(word,
                  style: const TextStyle(color: Colors.white, fontSize: 12)),
              deleteIcon: const Icon(Icons.close_rounded,
                  size: 14, color: Colors.white70),
              onDeleted: () {
                setState(() => _lionBannedWords.remove(word));
              },
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildLionSafetyPill(String text, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: color),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: color, size: 14),
          const SizedBox(width: 4),
          Text(
            text,
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  // 4. ROYAL BROADCAST SUB-TAB
  Widget _buildLionKidsBroadcastSubTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF78350F), Color(0xFF0F172A)],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFFFFD700).withValues(alpha: 0.4),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text('👑', style: TextStyle(fontSize: 22)),
                    const SizedBox(width: 8),
                    Text(
                      'King Lion Royal Broadcast 📢',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  'Send announcements to all students in Kids Mode. Appears with golden lion badge and audio greeting.',
                  style:
                      GoogleFonts.inter(color: Colors.white70, fontSize: 11.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text('Announcement Title:',
              style: GoogleFonts.outfit(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 6),
          TextField(
            controller: _lionBroadcastTitleController,
            style: const TextStyle(color: Colors.white, fontSize: 13),
            decoration: InputDecoration(
              hintText: 'e.g., Weekend English Safari Challenge!',
              hintStyle: const TextStyle(color: Colors.white38),
              filled: true,
              fillColor: const Color(0xFF1E293B),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text('Announcement Message:',
              style: GoogleFonts.outfit(color: Colors.white70, fontSize: 12)),
          const SizedBox(height: 6),
          TextField(
            controller: _lionBroadcastContentController,
            maxLines: 4,
            style: const TextStyle(color: Colors.white, fontSize: 13),
            decoration: InputDecoration(
              hintText:
                  'Roar! Today we practice 10 animal names and collect 50 gold stars...',
              hintStyle: const TextStyle(color: Colors.white38),
              filled: true,
              fillColor: const Color(0xFF1E293B),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFFD700),
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 14),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14)),
            ),
            icon: const Icon(Icons.campaign_rounded),
            label: Text(
              'Broadcast to All Kids 🦁',
              style:
                  GoogleFonts.outfit(fontWeight: FontWeight.bold, fontSize: 14),
            ),
            onPressed: () async {
              final title = _lionBroadcastTitleController.text.trim();
              final content = _lionBroadcastContentController.text.trim();
              if (title.isEmpty || content.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Please enter both title and message.'),
                    backgroundColor: Colors.red,
                  ),
                );
                return;
              }

              try {
                await supabase.from('announcements').insert({
                  'title': title,
                  'content': content,
                  'priority': 'high',
                  'target_audience': 'kids',
                  'created_at': DateTime.now().toIso8601String(),
                  'is_active': true,
                });
                _lionBroadcastTitleController.clear();
                _lionBroadcastContentController.clear();
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                          'Royal Broadcast published to Student Realm! 🦁'),
                      backgroundColor: Colors.green,
                    ),
                  );
                }
              } catch (e) {
                debugPrint('Broadcast error: $e');
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                        content: Text('Error: $e'),
                        backgroundColor: Colors.red),
                  );
                }
              }
            },
          ),
        ],
      ),
    );
  }

  // 5. 100 ANIMAL HOMIES & ROBOTS SUB-TAB
  Widget _buildLionKidsHomiesSubTab() {
    final allBots = PocketKidsRobotsData.robotsAndHomies;
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: allBots.length,
      itemBuilder: (context, idx) {
        final bot = allBots[idx];
        return Card(
          color: const Color(0xFF1E293B),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          margin: const EdgeInsets.only(bottom: 8),
          child: ListTile(
            leading: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFFFD700), width: 1.2),
              ),
              child: Center(
                child: Text(bot.avatar, style: const TextStyle(fontSize: 20)),
              ),
            ),
            title: Text(
              bot.name,
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            subtitle: Text(
              'Day ${bot.dayLevel} • Age ${bot.ageGroup} • ${bot.bio}',
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.inter(color: Colors.white60, fontSize: 11),
            ),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFFFD700).withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${bot.stars} ⭐',
                style: GoogleFonts.outfit(
                  color: const Color(0xFFFFD700),
                  fontWeight: FontWeight.bold,
                  fontSize: 11,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _loadCertificatesData() async {
    setState(() => _isLoadingCerts = true);
    try {
      final leaderboard = await PocketRankingService.fetchHumansOnlyLeaderboard(
        limit: 500,
        forceRefresh: true,
      );
      if (mounted) {
        setState(() {
          _certUsers = leaderboard;
          _isLoadingCerts = false;
        });
      }
    } catch (e) {
      debugPrint('Error loading certificate candidates: $e');
      if (mounted) setState(() => _isLoadingCerts = false);
    }
  }

  /// 📜 Tab 18: Authentic Day 90 Master Certificates & Verification Cards
  Widget _buildCertificatesTab() {
    final filtered = _certUsers.where((u) {
      if (_filterDay90Only && u.level < 90) return false;
      if (_certSearchQuery.trim().isEmpty) return true;
      final q = _certSearchQuery.toLowerCase().trim();
      return u.name.toLowerCase().contains(q) ||
          u.userId.toLowerCase().contains(q);
    }).toList();

    final day90Count = _certUsers.where((u) => u.level >= 90).length;

    return RefreshIndicator(
      onRefresh: _loadCertificatesData,
      color: const Color(0xFFFFD700),
      backgroundColor: const Color(0xFF0F172A),
      child: Column(
        children: [
          // Header / Filter Bar
          Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            decoration: const BoxDecoration(
              color: Color(0xFF0F172A),
              border: Border(bottom: BorderSide(color: Colors.white10)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFD700).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color: const Color(0xFFFFD700).withValues(alpha: 0.4),
                          width: 1,
                        ),
                      ),
                      child: const Text('📜', style: TextStyle(fontSize: 22)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Master Diplomas & Verification',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Inspect Pocket Scores & launch Day 90 Master Certificates',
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
                const SizedBox(height: 14),
                // Search Bar
                TextField(
                  onChanged: (v) => setState(() => _certSearchQuery = v),
                  style:
                      GoogleFonts.outfit(color: Colors.white, fontSize: 13.5),
                  decoration: InputDecoration(
                    hintText: 'Search learners by name or user ID...',
                    hintStyle:
                        GoogleFonts.outfit(color: Colors.white38, fontSize: 13),
                    prefixIcon: const Icon(Icons.search_rounded,
                        color: Color(0xFFFFD700), size: 20),
                    suffixIcon: _certSearchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close_rounded,
                                color: Colors.white60, size: 18),
                            onPressed: () =>
                                setState(() => _certSearchQuery = ''),
                          )
                        : null,
                    filled: true,
                    fillColor: const Color(0xFF1E293B),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white12),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                          color: Color(0xFFFFD700), width: 1.2),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                // Filter Tabs (All vs Day 90 Master Graduates)
                Row(
                  children: [
                    ChoiceChip(
                      label: Text('All Learners (${_certUsers.length})'),
                      selected: !_filterDay90Only,
                      onSelected: (val) {
                        if (val) setState(() => _filterDay90Only = false);
                      },
                      labelStyle: GoogleFonts.outfit(
                        color:
                            !_filterDay90Only ? Colors.black : Colors.white70,
                        fontWeight: FontWeight.bold,
                        fontSize: 11.5,
                      ),
                      selectedColor: const Color(0xFFFFD700),
                      backgroundColor: const Color(0xFF1E293B),
                      side: BorderSide(
                        color: !_filterDay90Only
                            ? const Color(0xFFFFD700)
                            : Colors.white12,
                      ),
                    ),
                    const SizedBox(width: 8),
                    ChoiceChip(
                      label: Text('🎓 Day 90 Masters ($day90Count)'),
                      selected: _filterDay90Only,
                      onSelected: (val) {
                        if (val) setState(() => _filterDay90Only = true);
                      },
                      labelStyle: GoogleFonts.outfit(
                        color: _filterDay90Only
                            ? Colors.black
                            : const Color(0xFFFFD700),
                        fontWeight: FontWeight.bold,
                        fontSize: 11.5,
                      ),
                      selectedColor: const Color(0xFFFFD700),
                      backgroundColor: const Color(0xFF1E293B),
                      side: BorderSide(
                        color: _filterDay90Only
                            ? const Color(0xFFFFD700)
                            : const Color(0xFFFFD700).withValues(alpha: 0.3),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // User Certificate Cards List
          Expanded(
            child: _isLoadingCerts
                ? const Center(
                    child: CircularProgressIndicator(color: Color(0xFFFFD700)),
                  )
                : filtered.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Text('📜', style: TextStyle(fontSize: 40)),
                            const SizedBox(height: 10),
                            Text(
                              'No learners found',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 15,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Try adjusting your search filter',
                              style: GoogleFonts.inter(
                                color: Colors.white54,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      )
                    : ListView.builder(
                        itemCount: filtered.length,
                        padding: const EdgeInsets.fromLTRB(16, 12, 16, 40),
                        itemBuilder: (context, index) {
                          final user = filtered[index];
                          final isGrad = user.level >= 90;
                          return Container(
                            margin: const EdgeInsets.only(bottom: 10),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E293B),
                              borderRadius: BorderRadius.circular(16),
                              border: Border.all(
                                color: isGrad
                                    ? const Color(0xFFFFD700)
                                        .withValues(alpha: 0.6)
                                    : Colors.white10,
                                width: isGrad ? 1.4 : 1.0,
                              ),
                              boxShadow: [
                                if (isGrad)
                                  BoxShadow(
                                    color: const Color(0xFFFFD700)
                                        .withValues(alpha: 0.15),
                                    blurRadius: 10,
                                    offset: const Offset(0, 2),
                                  ),
                              ],
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(12),
                              child: Row(
                                children: [
                                  // Avatar
                                  CircleAvatar(
                                    radius: 22,
                                    backgroundColor: isGrad
                                        ? const Color(0xFFFFD700)
                                        : const Color(0xFF334155),
                                    child: CircleAvatar(
                                      radius: 20,
                                      backgroundColor: const Color(0xFF0F172A),
                                      backgroundImage: (user.profileImageUrl !=
                                                  null &&
                                              user.profileImageUrl!.isNotEmpty)
                                          ? CachedNetworkImageProvider(
                                              user.profileImageUrl!)
                                          : null,
                                      child: (user.profileImageUrl == null ||
                                              user.profileImageUrl!.isEmpty)
                                          ? Text(
                                              user.name.isNotEmpty
                                                  ? user.name[0].toUpperCase()
                                                  : 'U',
                                              style: GoogleFonts.outfit(
                                                color: isGrad
                                                    ? const Color(0xFFFFD700)
                                                    : Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16,
                                              ),
                                            )
                                          : null,
                                    ),
                                  ),
                                  const SizedBox(width: 12),

                                  // Name, Rank, Level & PS
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Flexible(
                                              child: Text(
                                                user.name,
                                                style: GoogleFonts.outfit(
                                                  color: Colors.white,
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 14,
                                                ),
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                            if (user.isVerified) ...[
                                              const SizedBox(width: 4),
                                              const Icon(Icons.verified,
                                                  color: Color(0xFF38BDF8),
                                                  size: 14),
                                            ],
                                          ],
                                        ),
                                        const SizedBox(height: 5),
                                        Wrap(
                                          spacing: 6,
                                          runSpacing: 4,
                                          children: [
                                            // Level Pill
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 6,
                                                      vertical: 2),
                                              decoration: BoxDecoration(
                                                color: isGrad
                                                    ? const Color(0xFFFFD700)
                                                        .withValues(alpha: 0.2)
                                                    : const Color(0xFF38BDF8)
                                                        .withValues(
                                                            alpha: 0.15),
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                                border: Border.all(
                                                  color: isGrad
                                                      ? const Color(0xFFFFD700)
                                                      : const Color(0xFF38BDF8),
                                                  width: 0.8,
                                                ),
                                              ),
                                              child: Text(
                                                isGrad
                                                    ? '👑 Lvl 90 Master'
                                                    : 'Lvl ${user.level}',
                                                style: GoogleFonts.outfit(
                                                  color: isGrad
                                                      ? const Color(0xFFFFD700)
                                                      : const Color(0xFF38BDF8),
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 10,
                                                ),
                                              ),
                                            ),

                                            // Pocket Score Pill
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 6,
                                                      vertical: 2),
                                              decoration: BoxDecoration(
                                                color: const Color(0xFF10B981)
                                                    .withValues(alpha: 0.15),
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                                border: Border.all(
                                                  color: const Color(0xFF10B981)
                                                      .withValues(alpha: 0.6),
                                                  width: 0.8,
                                                ),
                                              ),
                                              child: Row(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  const Text('🪙',
                                                      style: TextStyle(
                                                          fontSize: 10)),
                                                  const SizedBox(width: 3),
                                                  Text(
                                                    '${user.pocketScore} PS',
                                                    style: GoogleFonts.outfit(
                                                      color: const Color(
                                                          0xFF10B981),
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      fontSize: 10,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),

                                            // Rank Pill
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 5,
                                                      vertical: 2),
                                              decoration: BoxDecoration(
                                                color: Colors.white
                                                    .withValues(alpha: 0.08),
                                                borderRadius:
                                                    BorderRadius.circular(6),
                                              ),
                                              child: Text(
                                                '#${user.globalRank}',
                                                style: GoogleFonts.outfit(
                                                  color: Colors.white70,
                                                  fontWeight: FontWeight.w600,
                                                  fontSize: 10,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),

                                  // Launch Certificate Dialog Button
                                  GestureDetector(
                                    onTap: () {
                                      Day90MasterCertificateDialog.show(
                                        context,
                                        userName: user.name,
                                        userDay:
                                            user.level > 0 ? user.level : 90,
                                      );
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 10, vertical: 7),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          colors: isGrad
                                              ? const [
                                                  Color(0xFFFFD700),
                                                  Color(0xFFD97706)
                                                ]
                                              : const [
                                                  Color(0xFF2563EB),
                                                  Color(0xFF1D4ED8)
                                                ],
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                        ),
                                        borderRadius: BorderRadius.circular(10),
                                        boxShadow: [
                                          BoxShadow(
                                            color: (isGrad
                                                    ? const Color(0xFFFFD700)
                                                    : const Color(0xFF2563EB))
                                                .withValues(alpha: 0.4),
                                            blurRadius: 6,
                                            offset: const Offset(0, 2),
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Text(
                                            isGrad ? '🎓' : '📜',
                                            style:
                                                const TextStyle(fontSize: 13),
                                          ),
                                          const SizedBox(width: 4),
                                          Text(
                                            'Certificate',
                                            style: GoogleFonts.outfit(
                                              color: isGrad
                                                  ? Colors.black
                                                  : Colors.white,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 11.5,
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
                      ),
          ),
        ],
      ),
    );
  }

  /// 👑 Tab 19: Dedicated Premium & VIP Users Management
  Widget _buildPremiumUsersTab() {
    final filteredUsers = allProfiles.where((u) {
      final name = (u['name'] ?? '').toString().toLowerCase();
      final phone = (u['phone_no'] ?? '').toString().toLowerCase();
      final uid = (u['user_id'] ?? '').toString().toLowerCase();
      final query = _premiumSearchQuery.toLowerCase().trim();

      final matchesQuery = query.isEmpty ||
          name.contains(query) ||
          phone.contains(query) ||
          uid.contains(query);

      if (!matchesQuery) return false;

      final isVip = u['is_vip'] == true ||
          u['is_premium'] == true ||
          u['is_subscribed'] == true ||
          u['verified'] == true;

      if (_premiumFilter == 'vip_only') return isVip;
      if (_premiumFilter == 'free_only') return !isVip;
      return true;
    }).toList();

    final totalVipCount = allProfiles
        .where((u) =>
            u['is_vip'] == true ||
            u['is_premium'] == true ||
            u['is_subscribed'] == true ||
            u['verified'] == true)
        .length;

    return RefreshIndicator(
      onRefresh: _loadProfiles,
      color: const Color(0xFFFFD700),
      backgroundColor: const Color(0xFF0F172A),
      child: Column(
        children: [
          // Stat Summary Cards
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Color(0xFF0F172A),
              border: Border(bottom: BorderSide(color: Colors.white10)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFD700).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color:
                                const Color(0xFFFFD700).withValues(alpha: 0.4)),
                      ),
                      child: const Text('👑', style: TextStyle(fontSize: 24)),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'POKET VIP & Premium Management',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Grant 1-Click VIP passes, manage subscriptions, & inspect ad-free access',
                            style: GoogleFonts.inter(
                                color: Colors.white60, fontSize: 11),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFD700).withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: const Color(0xFFFFD700)),
                      ),
                      child: Text(
                        '$totalVipCount VIPs',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFFFFD700),
                          fontWeight: FontWeight.bold,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                // Search field
                TextField(
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: 'Search by name, phone or user ID...',
                    hintStyle:
                        const TextStyle(color: Colors.white38, fontSize: 13),
                    prefixIcon: const Icon(Icons.search_rounded,
                        color: Colors.white54, size: 18),
                    filled: true,
                    fillColor: const Color(0xFF1E293B),
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 10, horizontal: 12),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.white12),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Colors.white12),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10),
                      borderSide: const BorderSide(color: Color(0xFFFFD700)),
                    ),
                  ),
                  onChanged: (val) => setState(() => _premiumSearchQuery = val),
                ),
                const SizedBox(height: 10),
                // Filter chips
                Row(
                  children: [
                    _buildFilterChip('All (${allProfiles.length})', 'all'),
                    const SizedBox(width: 8),
                    _buildFilterChip(
                        'Active VIPs ($totalVipCount)', 'vip_only'),
                    const SizedBox(width: 8),
                    _buildFilterChip(
                        'Free Users (${allProfiles.length - totalVipCount})',
                        'free_only'),
                  ],
                ),
              ],
            ),
          ),

          // User list
          Expanded(
            child: isLoadingUsers
                ? const Center(
                    child: CircularProgressIndicator(color: Color(0xFFFFD700)))
                : filteredUsers.isEmpty
                    ? Center(
                        child: Text(
                          'No users match your filter',
                          style: GoogleFonts.inter(
                              color: Colors.white54, fontSize: 13),
                        ),
                      )
                    : ListView.builder(
                        itemCount: filteredUsers.length,
                        itemBuilder: (context, index) {
                          final user = filteredUsers[index];
                          final isVip = user['is_vip'] == true ||
                              user['is_premium'] == true ||
                              user['is_subscribed'] == true ||
                              user['verified'] == true;
                          final name = user['name']?.toString() ?? 'Unnamed';
                          final email = user['email']?.toString() ?? '';
                          final day = user['day'];
                          final month = user['month'];
                          final year = user['year'];
                          final hasDob =
                              day != null && month != null && year != null;
                          final dobStr = hasDob
                              ? '${day.toString().padLeft(2, '0')}/${month.toString().padLeft(2, '0')}/$year'
                              : null;
                          final phone =
                              user['phone_no']?.toString() ?? 'No phone';
                          final tier = user['subscription_tier']?.toString() ??
                              (isVip ? 'VIP Gold' : 'Free Tier');
                          final imgUrl = user['profile_image_url']?.toString();

                          return Container(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 6),
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: isVip
                                  ? const Color(0xFF1E293B)
                                      .withValues(alpha: 0.9)
                                  : const Color(0xFF111827),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isVip
                                    ? const Color(0xFFFFD700)
                                        .withValues(alpha: 0.5)
                                    : Colors.white10,
                                width: isVip ? 1.2 : 0.8,
                              ),
                            ),
                            child: Row(
                              children: [
                                CircleAvatar(
                                  radius: 20,
                                  backgroundColor: const Color(0xFF334155),
                                  backgroundImage:
                                      imgUrl != null && imgUrl.isNotEmpty
                                          ? NetworkImage(imgUrl)
                                          : null,
                                  child: imgUrl == null || imgUrl.isEmpty
                                      ? Text(
                                          name.isNotEmpty
                                              ? name[0].toUpperCase()
                                              : '?',
                                          style: const TextStyle(
                                              color: Colors.white,
                                              fontWeight: FontWeight.bold),
                                        )
                                      : null,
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
                                                color: Colors.white,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 14,
                                              ),
                                              overflow: TextOverflow.ellipsis,
                                            ),
                                          ),
                                          if (isVip) ...[
                                            const SizedBox(width: 6),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 6,
                                                      vertical: 2),
                                              decoration: BoxDecoration(
                                                color: const Color(0xFFFFD700),
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                              ),
                                              child: const Text(
                                                'VIP',
                                                style: TextStyle(
                                                    color: Colors.black,
                                                    fontSize: 10,
                                                    fontWeight:
                                                        FontWeight.w900),
                                              ),
                                            ),
                                          ],
                                        ],
                                      ),
                                      if (email.isNotEmpty) ...[
                                        const SizedBox(height: 2),
                                        Text(
                                          email,
                                          style: GoogleFonts.inter(
                                              color: Colors.white70,
                                              fontSize: 11),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ],
                                      if (dobStr != null) ...[
                                        const SizedBox(height: 2),
                                        Text(
                                          'DOB: $dobStr',
                                          style: GoogleFonts.inter(
                                              color: const Color(0xFFFFD700),
                                              fontSize: 10.5,
                                              fontWeight: FontWeight.w600),
                                        ),
                                      ],
                                      const SizedBox(height: 2),
                                      Text(
                                        phone,
                                        style: GoogleFonts.inter(
                                            color: Colors.white60,
                                            fontSize: 11),
                                      ),
                                      const SizedBox(height: 2),
                                      Text(
                                        'Tier: $tier • ${isVip ? "100% Ad-Free ✨" : "Standard Ads"}',
                                        style: TextStyle(
                                          color: isVip
                                              ? const Color(0xFF6EE7B7)
                                              : Colors.white38,
                                          fontSize: 10.5,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Switch(
                                  value: isVip,
                                  activeThumbColor: const Color(0xFFFFD700),
                                  activeTrackColor: const Color(0xFFFFD700)
                                      .withValues(alpha: 0.3),
                                  inactiveThumbColor: Colors.grey,
                                  inactiveTrackColor: Colors.white10,
                                  onChanged: (val) =>
                                      _toggleUserVip(user, isVip),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilterChip(String label, String value) {
    final selected = _premiumFilter == value;
    return GestureDetector(
      onTap: () => setState(() => _premiumFilter = value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFFFD700) : const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selected ? const Color(0xFFFFD700) : Colors.white12,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.black : Colors.white70,
            fontSize: 11,
            fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  // =========================================================================
  // 🔔 DEDICATED NOTIFICATIONS & BROADCAST TAB (ADMIN)
  // =========================================================================
  Widget _buildDedicatedNotificationsTab() {
    return Container(
      color: const Color(0xFF0A0F1D),
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        physics: const BouncingScrollPhysics(),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFF38BDF8).withValues(alpha: 0.35),
                  width: 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF38BDF8).withValues(alpha: 0.12),
                    blurRadius: 18,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF38BDF8).withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.notifications_active_rounded,
                          color: Color(0xFF38BDF8),
                          size: 26,
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Notifications & Broadcast Center 🔔',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'Dispatch instant lock-screen FCM push alerts to all app users or individual citizens',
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
                  const SizedBox(height: 18),
                  // Target Selection Pills
                  Row(
                    children: [
                      ChoiceChip(
                        label: const Text('📢 Broadcast to All Users'),
                        selected: _pushNotificationTarget == 'broadcast',
                        selectedColor: const Color(0xFF38BDF8),
                        labelStyle: TextStyle(
                          color: _pushNotificationTarget == 'broadcast'
                              ? Colors.black
                              : Colors.white70,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.5,
                        ),
                        onSelected: (selected) {
                          if (selected) {
                            setState(
                                () => _pushNotificationTarget = 'broadcast');
                          }
                        },
                      ),
                      const SizedBox(width: 10),
                      ChoiceChip(
                        label: const Text('👤 Individual Citizen'),
                        selected: _pushNotificationTarget == 'individual',
                        selectedColor: const Color(0xFF38BDF8),
                        labelStyle: TextStyle(
                          color: _pushNotificationTarget == 'individual'
                              ? Colors.black
                              : Colors.white70,
                          fontWeight: FontWeight.bold,
                          fontSize: 12.5,
                        ),
                        onSelected: (selected) {
                          if (selected) {
                            setState(
                                () => _pushNotificationTarget = 'individual');
                          }
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Form Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF111827),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.1),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  if (_pushNotificationTarget == 'individual') ...[
                    Text(
                      'Target Citizen User ID (UUID):',
                      style: GoogleFonts.outfit(
                        color: Colors.white70,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: _pushNotificationUserIdController,
                      style:
                          const TextStyle(color: Colors.white, fontSize: 13.5),
                      decoration: InputDecoration(
                        hintText: 'e.g. 1a2b3c4d-5e6f-7a8b-9c0d-1e2f3a4b5c6d',
                        hintStyle: const TextStyle(
                            color: Colors.white38, fontSize: 13),
                        filled: true,
                        fillColor: const Color(0xFF0F172A),
                        prefixIcon: const Icon(Icons.person_pin_rounded,
                            color: Color(0xFF38BDF8), size: 18),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: BorderSide(
                              color: Colors.white.withValues(alpha: 0.1)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                  ],

                  Text(
                    'Notification Title:',
                    style: GoogleFonts.outfit(
                      color: Colors.white70,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _pushNotificationTitleController,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                    decoration: InputDecoration(
                      hintText: 'e.g. Today\'s English Mission is Live! 🔥',
                      hintStyle:
                          const TextStyle(color: Colors.white38, fontSize: 13),
                      filled: true,
                      fillColor: const Color(0xFF0F172A),
                      prefixIcon: const Icon(Icons.title_rounded,
                          color: Color(0xFF38BDF8), size: 18),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                            color: Colors.white.withValues(alpha: 0.1)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  Text(
                    'Notification Message / Body:',
                    style: GoogleFonts.outfit(
                      color: Colors.white70,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  TextField(
                    controller: _pushNotificationBodyController,
                    maxLines: 3,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                    decoration: InputDecoration(
                      hintText:
                          'e.g. Come in, practice speaking for 5 minutes, and climb the Sovereign World Ranking!',
                      hintStyle:
                          const TextStyle(color: Colors.white38, fontSize: 13),
                      filled: true,
                      fillColor: const Color(0xFF0F172A),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                            color: Colors.white.withValues(alpha: 0.1)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),

                  // Quick Suggest Templates
                  Text(
                    '💡 Quick Announcement Templates:',
                    style: GoogleFonts.inter(
                      color: Colors.white54,
                      fontSize: 11.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      ActionChip(
                        backgroundColor: const Color(0xFF1E293B),
                        avatar: const Text('🌅'),
                        label: const Text('Daily Mission Reminder',
                            style:
                                TextStyle(color: Colors.white70, fontSize: 11)),
                        onPressed: () {
                          _pushNotificationTitleController.text =
                              '🌅 Your Daily English Mission is Waiting!';
                          _pushNotificationBodyController.text =
                              'Complete today\'s challenge to build fluency and protect your streak!';
                        },
                      ),
                      ActionChip(
                        backgroundColor: const Color(0xFF1E293B),
                        avatar: const Text('⚔️'),
                        label: const Text('Citadel Raid Alert',
                            style:
                                TextStyle(color: Colors.white70, fontSize: 11)),
                        onPressed: () {
                          _pushNotificationTitleController.text =
                              '⚔️ Citadel Gate Defense!';
                          _pushNotificationBodyController.text =
                              'Your mates are waiting in the arena. Defend your fortress today!';
                        },
                      ),
                      ActionChip(
                        backgroundColor: const Color(0xFF1E293B),
                        avatar: const Text('🚀'),
                        label: const Text('New App Update',
                            style:
                                TextStyle(color: Colors.white70, fontSize: 11)),
                        onPressed: () {
                          _pushNotificationTitleController.text =
                              '🚀 Exciting New Update Available!';
                          _pushNotificationBodyController.text =
                              'Check out fresh speaking tasks, faster games, and new fluency badges now!';
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Dispatch Action Button
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF38BDF8),
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    icon: _isSendingPushNotification
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.black),
                          )
                        : const Icon(Icons.send_rounded, size: 18),
                    label: Text(
                      _isSendingPushNotification
                          ? 'Dispatching FCM Push Notification...'
                          : (_pushNotificationTarget == 'broadcast'
                              ? 'DISPATCH BROADCAST TO ALL CITIZENS 📢'
                              : 'SEND PUSH TO SPECIFIC CITIZEN 📲'),
                      style: GoogleFonts.outfit(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        letterSpacing: 0.5,
                      ),
                    ),
                    onPressed: _isSendingPushNotification
                        ? null
                        : () async {
                            final title =
                                _pushNotificationTitleController.text.trim();
                            final body =
                                _pushNotificationBodyController.text.trim();
                            final targetUid =
                                _pushNotificationUserIdController.text.trim();

                            if (title.isEmpty || body.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                      'Please provide both title and message.'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }

                            if (_pushNotificationTarget == 'individual' &&
                                targetUid.isEmpty) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content:
                                      Text('Please enter a target User ID.'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                              return;
                            }

                            setState(() => _isSendingPushNotification = true);

                            try {
                              final Map<String, dynamic> payload = {
                                'action': _pushNotificationTarget,
                                'title': title,
                                'body': body,
                                'data': {
                                  'type': 'admin_manual_push',
                                  'timestamp': DateTime.now().toIso8601String(),
                                },
                              };
                              if (_pushNotificationTarget == 'individual') {
                                payload['user_id'] = targetUid;
                              }

                              final response =
                                  await SupaFlow.client.functions.invoke(
                                'send-push-notification',
                                body: payload,
                              );

                              if (!mounted) return;

                              if (response.status == 200) {
                                _pushNotificationTitleController.clear();
                                _pushNotificationBodyController.clear();
                                final resData = response.data is Map
                                    ? Map<String, dynamic>.from(
                                        response.data as Map)
                                    : <String, dynamic>{};
                                final sentCount =
                                    resData['sentCount'] ?? 0;
                                final successCount =
                                    resData['successCount'] ?? sentCount;
                                final cleaned =
                                    resData['cleanedDeadTokens'] ?? 0;
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      sentCount == 0
                                          ? 'No valid FCM tokens found for target.'
                                          : 'Push sent to $successCount/$sentCount devices! 🔔${cleaned > 0 ? ' (Cleaned $cleaned stale)' : ''}',
                                    ),
                                    backgroundColor: successCount > 0
                                        ? Colors.green
                                        : Colors.orange,
                                  ),
                                );
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                        'Push dispatch returned status ${response.status}'),
                                    backgroundColor: Colors.orange,
                                  ),
                                );
                              }
                            } catch (e) {
                              if (!mounted) return;
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Push dispatch failed: $e'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            } finally {
                              if (mounted) {
                                setState(
                                    () => _isSendingPushNotification = false);
                              }
                            }
                          },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================================
  // 🌌 POKET COSMOS WAVE & ISLAND CONTROL TAB (ADMIN)
  // =========================================================================
  Widget _buildCosmosAdminTab() {
    final totalPlots = _cosmosActiveWave * 375;
    final totalIslands = _cosmosActiveWave * 15;
    final occupiedPlots =
        math.min(totalUsers > 0 ? totalUsers : 277, totalPlots);
    final availablePlots = math.max(0, totalPlots - occupiedPlots);
    final occupancyPct = (occupiedPlots / totalPlots * 100).toStringAsFixed(1);
    final currentBasePrice =
        PoketCosmosAllocationService.calculatePlotMarketPrice(
      wave: _cosmosActiveWave,
      planetCode: 'EP',
      localPlotNumber: 10,
      totalOccupiedInWave: occupiedPlots % 375,
    );

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Card
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: const Color(0xFF38BDF8), width: 1.5),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0284C7).withValues(alpha: 0.25),
                  blurRadius: 18,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0284C7).withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                            color: const Color(0xFF38BDF8), width: 1.2),
                      ),
                      child: const Text('🌌', style: TextStyle(fontSize: 28)),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Poket Cosmos Wave Engine',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            '15 Worlds • 25 Plots Per Island • 375 Plots Per Wave',
                            style: GoogleFonts.plusJakartaSans(
                              color: const Color(0xFF94A3B8),
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                // Stats Grid
                Row(
                  children: [
                    _buildCosmosMetric(
                        'Current Wave',
                        'Wave $_cosmosActiveWave',
                        const Color(0xFF38BDF8),
                        Icons.waves_rounded),
                    const SizedBox(width: 10),
                    _buildCosmosMetric('Total Planets', '15 Worlds',
                        const Color(0xFFA855F7), Icons.public_rounded),
                    const SizedBox(width: 10),
                    _buildCosmosMetric('Total Islands', '$totalIslands Islands',
                        const Color(0xFF10B981), Icons.terrain_rounded),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    _buildCosmosMetric('Total Plots', '$totalPlots Plots',
                        const Color(0xFFFBBF24), Icons.home_work_rounded),
                    const SizedBox(width: 10),
                    _buildCosmosMetric(
                        'Occupied',
                        '$occupiedPlots ($occupancyPct%)',
                        const Color(0xFFEC4899),
                        Icons.people_alt_rounded),
                    const SizedBox(width: 10),
                    _buildCosmosMetric(
                        'Available (+)',
                        '$availablePlots Free',
                        const Color(0xFF34D399),
                        Icons.add_circle_outline_rounded),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),

          // Action 1: Add 15 Islands (+375 Plots) Button
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFF334155)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.add_business_rounded,
                        color: Color(0xFF38BDF8), size: 22),
                    const SizedBox(width: 10),
                    Text(
                      'Manual Wave & Island Expansion',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Instantly adds 15 new islands (1 new island to each of the 15 celestial worlds) and releases 375 new citizen plots. Syncs globally to Supabase for all users.',
                  style: GoogleFonts.plusJakartaSans(
                    color: const Color(0xFF94A3B8),
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isUnlockingCosmosWave
                        ? null
                        : _handleAdminUnlockNextWave,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0284C7),
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      elevation: 4,
                    ),
                    child: _isUnlockingCosmosWave
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                                strokeWidth: 2, color: Colors.white))
                        : Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.add_circle_rounded, size: 20),
                              const SizedBox(width: 8),
                              Text(
                                '➕ ADD 15 ISLANDS (+375 PLOTS) 🏝️',
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),

          // Action 2: Real Estate Economics & Price Card
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFF1E293B),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: const Color(0xFF334155)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.trending_up_rounded,
                        color: Color(0xFFFBBF24), size: 22),
                    const SizedBox(width: 10),
                    Text(
                      'Real Estate Market Valuation Dynamics',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  'Current Base Price: $currentBasePrice PS. Land value dynamically calculates from supply vs demand ($occupancyPct% occupied). When you add 15 islands, total supply expands, lowering prices for new users; as plots fill up, prices rise.',
                  style: GoogleFonts.plusJakartaSans(
                    color: const Color(0xFF94A3B8),
                    fontSize: 12.5,
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: () async {
                          PoketCosmosAllocationService.instance
                              .clearPlotCaches();
                          await _loadCosmosAdminStats();
                          if (!mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text(
                                    'Cosmos plot caches cleared & refreshed!')),
                          );
                        },
                        icon: const Icon(Icons.refresh_rounded, size: 18),
                        label: const Text('Refresh Caches'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF38BDF8),
                          side: const BorderSide(color: Color(0xFF38BDF8)),
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const PoketCosmosNavigatorPage(),
                            ),
                          );
                        },
                        icon: const Icon(Icons.rocket_launch_rounded, size: 18),
                        label: const Text('Launch Cosmos Map'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF10B981),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () async {
                      final confirm = await showDialog<bool>(
                        context: context,
                        builder: (ctx) => AlertDialog(
                          backgroundColor: const Color(0xFF0F172A),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                          title: const Text('Sync All Citizen Plots?',
                              style: TextStyle(color: Colors.white)),
                          content: const Text(
                            'This will verify all registered users in Supabase profile table and ensure every citizen has an assigned unique cosmic PIN across the 15 celestial worlds.',
                            style: TextStyle(color: Colors.white70),
                          ),
                          actions: [
                            TextButton(
                                onPressed: () => Navigator.pop(ctx, false),
                                child: const Text('Cancel')),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF0284C7)),
                              onPressed: () => Navigator.pop(ctx, true),
                              child: const Text('Sync Now'),
                            ),
                          ],
                        ),
                      );
                      if (confirm != true) return;
                      final res = await PoketCosmosAllocationService.instance
                          .syncAndAllocateExistingUsers();
                      if (!mounted) return;
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                              'Sync complete! Total: ${res['total']}, Newly Assigned: ${res['newlyAllocated']}'),
                          backgroundColor: const Color(0xFF10B981),
                        ),
                      );
                    },
                    icon: const Icon(Icons.sync_rounded, size: 18),
                    label: const Text('Sync All Citizen Plots (15 Worlds)'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: const Color(0xFFA855F7),
                      side: const BorderSide(color: Color(0xFFA855F7)),
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12)),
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

  Future<void> _handleAdminUnlockNextWave() async {
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0F172A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Text('🏝️', style: TextStyle(fontSize: 24)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                'Add 15 Islands (+375 Plots)?',
                style: GoogleFonts.outfit(color: Colors.white, fontSize: 18),
              ),
            ),
          ],
        ),
        content: Text(
          'This will unlock Wave ${_cosmosActiveWave + 1}, adding 1 island to each of the 15 celestial worlds and expanding the universe to ${(_cosmosActiveWave + 1) * 375} total plots globally.',
          style: GoogleFonts.plusJakartaSans(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF0284C7),
              foregroundColor: Colors.white,
            ),
            child: const Text('Confirm Unlock'),
          ),
        ],
      ),
    );

    if (ok != true) return;

    setState(() => _isUnlockingCosmosWave = true);
    try {
      final newWave =
          await PoketCosmosAllocationService.instance.unlockNextWave();
      setState(() {
        _cosmosActiveWave = newWave;
        _isUnlockingCosmosWave = false;
      });
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
                '🎉 Successfully unlocked Wave $newWave! 15 new islands & 375 plots added globally!'),
            backgroundColor: const Color(0xFF10B981),
          ),
        );
      }
    } catch (e) {
      setState(() => _isUnlockingCosmosWave = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: Text('Error unlocking wave: $e'),
              backgroundColor: Colors.red),
        );
      }
    }
  }

  Widget _buildCosmosMetric(
      String title, String value, Color color, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B).withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 14),
                const SizedBox(width: 4),
                Flexible(
                  child: Text(
                    title,
                    style: GoogleFonts.plusJakartaSans(
                      color: Colors.white60,
                      fontSize: 10.5,
                      fontWeight: FontWeight.w500,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 13.5,
                fontWeight: FontWeight.bold,
              ),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  // =========================================================================
  // 💡 STARTUP FEEDBACK & ROADMAP IDEAS ENGINE TAB
  // =========================================================================
  Widget _buildFeedbacksTab() {
    final filtered = _adminFeedbacks.where((f) {
      if (_feedbackStatusFilter != 'all' && f.status != _feedbackStatusFilter) {
        return false;
      }
      if (_feedbackTypeFilter != 'all' &&
          f.feedbackType != _feedbackTypeFilter) {
        return false;
      }
      if (_feedbackSearchQuery.isNotEmpty) {
        final q = _feedbackSearchQuery.toLowerCase();
        final matchesUser = f.userName.toLowerCase().contains(q);
        final matchesText = f.feedbackText.toLowerCase().contains(q);
        final matchesStep = (f.suggestedStep ?? '').toLowerCase().contains(q);
        if (!matchesUser && !matchesText && !matchesStep) return false;
      }
      return true;
    }).toList();

    final totalCount = _adminFeedbacks.length;
    final newCount = _adminFeedbacks.where((f) => f.status == 'new').length;
    final ideasCount = _adminFeedbacks
        .where((f) => f.suggestedStep != null && f.suggestedStep!.isNotEmpty)
        .length;
    final avgRating = _adminFeedbacks.isEmpty
        ? 5.0
        : (_adminFeedbacks.map((f) => f.rating).reduce((a, b) => a + b) /
            _adminFeedbacks.length);

    return RefreshIndicator(
      onRefresh: _loadAdminFeedbacks,
      color: const Color(0xFFFFD700),
      backgroundColor: const Color(0xFF0F172A),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(
            parent: BouncingScrollPhysics()),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Overview Banner
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF064E3B), Color(0xFF0F172A)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFF10B981).withValues(alpha: 0.5),
                  width: 1.2,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981).withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Text('💡', style: TextStyle(fontSize: 22)),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Startup Feedback & Roadmap Engine',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'Review real learner thoughts, daily mission reviews, and requested curriculum steps.',
                          style: GoogleFonts.outfit(
                            color: const Color(0xFFA7F3D0),
                            fontSize: 11.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      HapticFeedback.mediumImpact();
                      Pocket21DaySecretKeysVault.show(
                        context,
                        currentDay: 21,
                      );
                    },
                    icon: const Icon(Icons.vpn_key_rounded,
                        color: Color(0xFFFFFC00)),
                    tooltip: 'View All 21 Secret Codes',
                  ),
                  IconButton(
                    onPressed: _loadAdminFeedbacks,
                    icon: _isLoadingFeedbacks
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Color(0xFFFFD700),
                            ),
                          )
                        : const Icon(Icons.refresh_rounded,
                            color: Color(0xFFFFD700)),
                    tooltip: 'Refresh Feedbacks',
                  ),
                  if (_adminFeedbacks.isNotEmpty)
                    TextButton.icon(
                      onPressed: _isClearingFeedbacks
                          ? null
                          : _handleClearAllFeedbacks,
                      style: TextButton.styleFrom(
                        foregroundColor: const Color(0xFFFCA5A5),
                        backgroundColor:
                            const Color(0xFFEF4444).withValues(alpha: 0.18),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                          side: BorderSide(
                            color:
                                const Color(0xFFEF4444).withValues(alpha: 0.55),
                          ),
                        ),
                      ),
                      icon: _isClearingFeedbacks
                          ? const SizedBox(
                              width: 14,
                              height: 14,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Color(0xFFFCA5A5),
                              ),
                            )
                          : const Icon(Icons.delete_sweep_rounded, size: 16),
                      label: Text(
                        'All Clear',
                        style: GoogleFonts.outfit(
                          fontSize: 11.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Stat Cards Row
            Row(
              children: [
                _buildCosmosStatCard('TOTAL', '$totalCount',
                    Icons.mark_chat_read_rounded, const Color(0xFF38BDF8)),
                const SizedBox(width: 8),
                _buildCosmosStatCard('NEW PENDING', '$newCount',
                    Icons.fiber_new_rounded, const Color(0xFFF59E0B)),
                const SizedBox(width: 8),
                _buildCosmosStatCard('STEP IDEAS', '$ideasCount',
                    Icons.auto_awesome_rounded, const Color(0xFF10B981)),
                const SizedBox(width: 8),
                _buildCosmosStatCard(
                    'AVG RATING',
                    '${avgRating.toStringAsFixed(1)} ★',
                    Icons.star_rounded,
                    const Color(0xFFFFD700)),
              ],
            ),
            const SizedBox(height: 16),

            // Search Box
            TextField(
              onChanged: (val) => setState(() => _feedbackSearchQuery = val),
              style: GoogleFonts.outfit(color: Colors.white, fontSize: 13),
              decoration: InputDecoration(
                hintText: 'Search by user, step suggestion, or message...',
                hintStyle:
                    GoogleFonts.outfit(color: Colors.white38, fontSize: 12),
                prefixIcon: const Icon(Icons.search_rounded,
                    color: Color(0xFFFFD700), size: 18),
                suffixIcon: _feedbackSearchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear,
                            color: Colors.white54, size: 16),
                        onPressed: () =>
                            setState(() => _feedbackSearchQuery = ''),
                      )
                    : null,
                filled: true,
                fillColor: const Color(0xFF1E293B),
                contentPadding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.white24),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.white24),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide:
                      const BorderSide(color: Color(0xFF10B981), width: 1.5),
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Status Filter Chips
            Row(
              children: [
                Text(
                  'Status: ',
                  style:
                      GoogleFonts.outfit(color: Colors.white60, fontSize: 12),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildFilterPill(
                            'All Status',
                            'all',
                            _feedbackStatusFilter,
                            (v) => setState(() => _feedbackStatusFilter = v)),
                        _buildFilterPill(
                            'New Pending',
                            'new',
                            _feedbackStatusFilter,
                            (v) => setState(() => _feedbackStatusFilter = v)),
                        _buildFilterPill(
                            'Reviewed',
                            'reviewed',
                            _feedbackStatusFilter,
                            (v) => setState(() => _feedbackStatusFilter = v)),
                        _buildFilterPill(
                            'Implemented 🚀',
                            'implemented',
                            _feedbackStatusFilter,
                            (v) => setState(() => _feedbackStatusFilter = v)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),

            // Type Filter Chips
            Row(
              children: [
                Text(
                  'Category: ',
                  style:
                      GoogleFonts.outfit(color: Colors.white60, fontSize: 12),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      children: [
                        _buildFilterPill(
                            'All Categories',
                            'all',
                            _feedbackTypeFilter,
                            (v) => setState(() => _feedbackTypeFilter = v)),
                        _buildFilterPill(
                            '💡 Roadmap Ideas',
                            'roadmap_idea',
                            _feedbackTypeFilter,
                            (v) => setState(() => _feedbackTypeFilter = v)),
                        _buildFilterPill(
                            '🌟 Day Reviews',
                            'day_completion',
                            _feedbackTypeFilter,
                            (v) => setState(() => _feedbackTypeFilter = v)),
                        _buildFilterPill(
                            '✍️ Writing Practice',
                            'english_writing',
                            _feedbackTypeFilter,
                            (v) => setState(() => _feedbackTypeFilter = v)),
                        _buildFilterPill(
                            '🎙️ Voice Speak',
                            'voice_speak',
                            _feedbackTypeFilter,
                            (v) => setState(() => _feedbackTypeFilter = v)),
                        _buildFilterPill(
                            '🚀 Features',
                            'feature_request',
                            _feedbackTypeFilter,
                            (v) => setState(() => _feedbackTypeFilter = v)),
                        _buildFilterPill(
                            '🐞 Bug Reports',
                            'bug_report',
                            _feedbackTypeFilter,
                            (v) => setState(() => _feedbackTypeFilter = v)),
                        _buildFilterPill(
                            '⏭️ Skipped Steps',
                            'step_skip',
                            _feedbackTypeFilter,
                            (v) => setState(() => _feedbackTypeFilter = v)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // ⏭️ Most Skipped Steps Leaderboard (Ranked #1, #2, #3...)
            _buildMostSkippedStepsBoard(),

            // Multi-Select Action Bar
            if (_selectedFeedbackIds.isNotEmpty) ...[
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF0F172A),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                      color: const Color(0xFFEF4444).withValues(alpha: 0.6)),
                ),
                child: Row(
                  children: [
                    Icon(Icons.checklist_rounded,
                        color: const Color(0xFFFFD700), size: 18),
                    const SizedBox(width: 8),
                    Text(
                      '${_selectedFeedbackIds.length} selected',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 12.5,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          final allVisibleIds =
                              filtered.map((e) => e.id).toSet();
                          if (allVisibleIds.isNotEmpty &&
                              _selectedFeedbackIds.containsAll(allVisibleIds)) {
                            _selectedFeedbackIds.removeAll(allVisibleIds);
                          } else {
                            _selectedFeedbackIds.addAll(allVisibleIds);
                          }
                        });
                      },
                      child: Text(
                        filtered.isNotEmpty &&
                                _selectedFeedbackIds.containsAll(
                                    filtered.map((e) => e.id))
                            ? 'Deselect All'
                            : 'Select All',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFF38BDF8),
                          fontSize: 11.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    const SizedBox(width: 4),
                    ElevatedButton.icon(
                      onPressed: _isClearingFeedbacks
                          ? null
                          : () => _handleDeleteSelectedFeedbacks(),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFEF4444),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8)),
                      ),
                      icon: const Icon(Icons.delete_outline_rounded, size: 15),
                      label: Text(
                        'Delete (${_selectedFeedbackIds.length})',
                        style: GoogleFonts.outfit(
                            fontSize: 11.5, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(width: 4),
                    IconButton(
                      onPressed: () =>
                          setState(() => _selectedFeedbackIds.clear()),
                      icon: const Icon(Icons.close_rounded,
                          color: Colors.white54, size: 18),
                      tooltip: 'Cancel selection',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
            ],

            // Feedbacks List
            if (_isLoadingFeedbacks)
              const Center(
                child: Padding(
                  padding: EdgeInsets.all(40),
                  child: CircularProgressIndicator(color: Color(0xFFFFD700)),
                ),
              )
            else if (filtered.isEmpty)
              Center(
                child: Container(
                  margin: const EdgeInsets.only(top: 30),
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    children: [
                      const Icon(Icons.inbox_rounded,
                          size: 42, color: Colors.white30),
                      const SizedBox(height: 10),
                      Text(
                        'No Feedbacks Found',
                        style: GoogleFonts.outfit(
                          color: Colors.white70,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Learner suggestions and reviews will appear here live.',
                        style: GoogleFonts.outfit(
                            color: Colors.white38, fontSize: 12),
                      ),
                    ],
                  ),
                ),
              )
            else
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: filtered.length,
                separatorBuilder: (_, __) => const SizedBox(height: 12),
                itemBuilder: (context, idx) {
                  final fb = filtered[idx];
                  return _buildFeedbackCard(fb);
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildMostSkippedStepsBoard() {
    final skipItems = _adminFeedbacks
        .where((fb) => fb.feedbackType == 'step_skip')
        .toList();
    if (skipItems.isEmpty) return const SizedBox.shrink();

    final Map<String, int> stepCounts = {};
    final Map<String, Map<String, int>> stepReasons = {};

    for (final fb in skipItems) {
      String stepLabel = (fb.suggestedStep ?? '').trim();
      final stepMatch =
          RegExp(r'Step\s+\d+\s*\(([^)]+)\)').firstMatch(fb.feedbackText);
      if (stepMatch != null) {
        final fullMatch =
            RegExp(r'(Step\s+\d+)\s*\(([^)]+)\)').firstMatch(fb.feedbackText);
        if (fullMatch != null) {
          stepLabel = '${fullMatch.group(1)}: ${fullMatch.group(2)}';
        }
      } else if (stepLabel.isEmpty) {
        stepLabel = 'Unspecified Step';
      }
      stepCounts[stepLabel] = (stepCounts[stepLabel] ?? 0) + 1;

      final reasonMatch =
          RegExp(r'reason=([a-zA-Z0-9_]+)').firstMatch(fb.feedbackText);
      final reason = reasonMatch?.group(1) ?? 'other';
      stepReasons.putIfAbsent(stepLabel, () => {});
      stepReasons[stepLabel]![reason] = (stepReasons[stepLabel]![reason] ?? 0) + 1;
    }

    final sorted = stepCounts.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final maxCount = sorted.first.value;

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFF131B2E),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: const Color(0xFFF97316).withValues(alpha: 0.55),
          width: 1.2,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Text('⏭️', style: TextStyle(fontSize: 16)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Most Skipped Steps Board (${skipItems.length} total skips)',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFFFDBA74),
                    fontSize: 13.5,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              Text(
                'Top = Redesign Priority',
                style: GoogleFonts.inter(
                  color: Colors.white54,
                  fontSize: 10.5,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          ...List.generate(sorted.length > 8 ? 8 : sorted.length, (i) {
            final entry = sorted[i];
            final rank = i + 1;
            final reasonsMap = stepReasons[entry.key] ?? {};
            String topReason = '';
            if (reasonsMap.isNotEmpty) {
              final rSorted = reasonsMap.entries.toList()
                ..sort((a, b) => b.value.compareTo(a.value));
              topReason = ' • Top: ${rSorted.first.key}';
            }
            final ratio = maxCount > 0 ? (entry.value / maxCount) : 0.0;

            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: InkWell(
                onTap: () {
                  setState(() {
                    _feedbackTypeFilter = 'step_skip';
                    _feedbackSearchQuery =
                        entry.key.contains(':') ? entry.key.split(':').last.trim() : entry.key;
                  });
                },
                borderRadius: BorderRadius.circular(10),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 7, vertical: 2),
                            decoration: BoxDecoration(
                              color: rank == 1
                                  ? const Color(0xFFEF4444)
                                  : (rank == 2
                                      ? const Color(0xFFF97316)
                                      : const Color(0xFF334155)),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              '#$rank',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              entry.key,
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Text(
                            '${entry.value} skips$topReason',
                            style: GoogleFonts.outfit(
                              color: const Color(0xFFFDBA74),
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 5),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: ratio.clamp(0.05, 1.0),
                          minHeight: 4,
                          backgroundColor: Colors.white10,
                          valueColor: AlwaysStoppedAnimation<Color>(
                            rank == 1
                                ? const Color(0xFFEF4444)
                                : const Color(0xFFF97316),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          }),
        ],
      ),
    );
  }

  Widget _buildFilterPill(String label, String value, String activeValue,
      ValueChanged<String> onSelected) {
    final isSelected = activeValue == value;
    return GestureDetector(
      onTap: () => onSelected(value),
      child: Container(
        margin: const EdgeInsets.only(right: 6),
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFFD700) : const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isSelected ? const Color(0xFFFFD700) : Colors.white24,
            width: 0.8,
          ),
        ),
        child: Text(
          label,
          style: GoogleFonts.outfit(
            color: isSelected ? Colors.black : Colors.white70,
            fontSize: 11,
            fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Future<void> _showFeedbackReplyDialog(AppFeedbackItem fb) async {
    final ctrl = TextEditingController();
    final sent = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF141824),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
          side: const BorderSide(color: Color(0xFFFFD700), width: 1.2),
        ),
        title: Text(
          'Reply to ${fb.userName}',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 16,
          ),
        ),
        content: TextField(
          controller: ctrl,
          maxLines: 4,
          style: const TextStyle(color: Colors.white, fontSize: 13),
          decoration: InputDecoration(
            hintText: 'Write your reply (sent to their Notifications page)...',
            hintStyle: const TextStyle(color: Colors.white38, fontSize: 12),
            filled: true,
            fillColor: Colors.black26,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFFD700),
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Send Reply',
                style: TextStyle(fontWeight: FontWeight.w800)),
          ),
        ],
      ),
    );
    if (sent == true && ctrl.text.trim().isNotEmpty && fb.userId != null) {
      try {
        final adminId = SupaFlow.client.auth.currentUser?.id;
        await SupaFlow.client.from('notifications').insert({
          'user_id': fb.userId,
          if (adminId != null) 'sender_id': adminId,
          if (adminId != null) 'source_id': adminId,
          'type': 'feedback_reply',
          'message': '💬 Feedback Reply: ${ctrl.text.trim()}',
          'status': 'unread',
        });
        await PocketFeedbackService.instance
            .updateFeedbackStatus(fb.id, 'reviewed');
        _loadAdminFeedbacks();
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Reply sent to user\'s Notifications! 💬'),
              backgroundColor: Color(0xFF10B981),
            ),
          );
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Failed to send reply: $e')),
          );
        }
      }
    }
  }

  Future<void> _handleClearAllFeedbacks() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF141824),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: Color(0xFFEF4444), width: 1.2),
        ),
        title: Text(
          'Clear All Feedbacks?',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 16,
          ),
        ),
        content: Text(
          'This will permanently delete all ${_adminFeedbacks.length} feedback entries from the list.',
          style: GoogleFonts.outfit(color: Colors.white70, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('All Clear',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
    if (confirm != true) return;

    setState(() => _isClearingFeedbacks = true);
    await _feedbackAudioPlayer.stop();
    final ok = await PocketFeedbackService.instance
        .clearAllFeedbacks(items: _adminFeedbacks);
    if (!mounted) return;
    setState(() {
      _isClearingFeedbacks = false;
      _playingFeedbackId = null;
      if (ok) {
        _adminFeedbacks = [];
        _selectedFeedbackIds.clear();
      }
    });
    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('All feedbacks cleared! 🗑️'),
          backgroundColor: Color(0xFF10B981),
        ),
      );
    }
  }

  Future<void> _deleteSingleFeedback(AppFeedbackItem fb) async {
    if (_playingFeedbackId == fb.id) {
      await _feedbackAudioPlayer.stop();
      if (mounted) setState(() => _playingFeedbackId = null);
    }
    final ok = await PocketFeedbackService.instance
        .deleteFeedback(fb.id, voiceUrl: fb.voiceUrl);
    if (ok && mounted) {
      setState(() {
        _adminFeedbacks.removeWhere((item) => item.id == fb.id);
        _selectedFeedbackIds.remove(fb.id);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Feedback deleted 🗑️'),
          backgroundColor: Color(0xFF10B981),
        ),
      );
    }
  }

  Future<void> _handleDeleteSelectedFeedbacks() async {
    final selectedItems = _adminFeedbacks
        .where((item) => _selectedFeedbackIds.contains(item.id))
        .toList();
    if (selectedItems.isEmpty) return;

    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF141824),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: Color(0xFFEF4444), width: 1.2),
        ),
        title: Text(
          'Delete ${selectedItems.length} Selected?',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontWeight: FontWeight.w800,
            fontSize: 16,
          ),
        ),
        content: Text(
          'This will permanently delete the selected feedback entries and their audio files.',
          style: GoogleFonts.outfit(color: Colors.white70, fontSize: 13),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              foregroundColor: Colors.white,
            ),
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Delete',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
    if (confirm != true) return;

    setState(() => _isClearingFeedbacks = true);
    if (_playingFeedbackId != null &&
        _selectedFeedbackIds.contains(_playingFeedbackId)) {
      await _feedbackAudioPlayer.stop();
    }
    final ok = await PocketFeedbackService.instance
        .deleteSelectedFeedbacks(selectedItems);
    if (!mounted) return;
    setState(() {
      _isClearingFeedbacks = false;
      if (_playingFeedbackId != null &&
          _selectedFeedbackIds.contains(_playingFeedbackId)) {
        _playingFeedbackId = null;
      }
      if (ok) {
        _adminFeedbacks
            .removeWhere((item) => _selectedFeedbackIds.contains(item.id));
        _selectedFeedbackIds.clear();
      }
    });
    if (ok) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('${selectedItems.length} feedbacks deleted 🗑️'),
          backgroundColor: const Color(0xFF10B981),
        ),
      );
    }
  }

  Future<void> _toggleFeedbackAudio(AppFeedbackItem fb) async {
    final url = fb.voiceUrl;
    if (url == null || url.isEmpty) return;

    if (_playingFeedbackId == fb.id) {
      await _feedbackAudioPlayer.stop();
      if (mounted) setState(() => _playingFeedbackId = null);
      return;
    }

    try {
      await _feedbackAudioPlayer.stop();
      setState(() => _playingFeedbackId = fb.id);
      await _feedbackAudioPlayer.play(UrlSource(url));
      _feedbackAudioPlayer.onPlayerComplete.first.then((_) {
        if (mounted && _playingFeedbackId == fb.id) {
          setState(() => _playingFeedbackId = null);
        }
      });
    } catch (e) {
      if (mounted) {
        setState(() => _playingFeedbackId = null);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not play voice note: $e')),
        );
      }
    }
  }

  Widget _buildFeedbackCard(AppFeedbackItem fb) {
    final Color badgeColor;
    final String badgeLabel;
    switch (fb.feedbackType) {
      case 'roadmap_idea':
        badgeColor = const Color(0xFF10B981);
        badgeLabel = '💡 Roadmap Step Idea';
        break;
      case 'day_completion':
        badgeColor = const Color(0xFF38BDF8);
        badgeLabel = '🌟 Day Review';
        break;
      case 'feature_request':
        badgeColor = const Color(0xFFA855F7);
        badgeLabel = '🚀 Feature Request';
        break;
      case 'bug_report':
        badgeColor = const Color(0xFFEF4444);
        badgeLabel = '🐞 Bug Report';
        break;
      case 'english_writing':
        badgeColor = const Color(0xFFFFFC00);
        badgeLabel = '✍️ Writing Practice';
        break;
      case 'voice_speak':
        badgeColor = const Color(0xFF38BDF8);
        badgeLabel = '🎙️ Voice Speak';
        break;
      case 'step_skip':
        badgeColor = const Color(0xFFF97316);
        badgeLabel = '⏭️ Step Skipped';
        break;
      default:
        badgeColor = const Color(0xFFF59E0B);
        badgeLabel = '📝 General';
    }

    final Color statusColor;
    switch (fb.status) {
      case 'implemented':
        statusColor = const Color(0xFF10B981);
        break;
      case 'reviewed':
        statusColor = const Color(0xFF38BDF8);
        break;
      default:
        statusColor = const Color(0xFFF59E0B);
    }

    final isSelected = _selectedFeedbackIds.contains(fb.id);
    final canOpenCitadel = fb.userId != null && fb.userId!.isNotEmpty;

    return GestureDetector(
      onLongPress: () {
        HapticFeedback.selectionClick();
        setState(() {
          if (isSelected) {
            _selectedFeedbackIds.remove(fb.id);
          } else {
            _selectedFeedbackIds.add(fb.id);
          }
        });
      },
      onTap: _selectedFeedbackIds.isNotEmpty
          ? () {
              HapticFeedback.selectionClick();
              setState(() {
                if (isSelected) {
                  _selectedFeedbackIds.remove(fb.id);
                } else {
                  _selectedFeedbackIds.add(fb.id);
                }
              });
            }
          : null,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isSelected
              ? const Color(0xFF1E3A5F)
              : const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isSelected
                ? const Color(0xFFFFD700)
                : (fb.status == 'new'
                    ? const Color(0xFFF59E0B).withValues(alpha: 0.5)
                    : Colors.white12),
            width: isSelected ? 1.8 : (fb.status == 'new' ? 1.2 : 0.8),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Row: User, Day, Stars, Status
            Row(
              children: [
                if (_selectedFeedbackIds.isNotEmpty) ...[
                  Icon(
                    isSelected
                        ? Icons.check_circle_rounded
                        : Icons.radio_button_unchecked_rounded,
                    color: isSelected
                        ? const Color(0xFFFFD700)
                        : Colors.white38,
                    size: 18,
                  ),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: GestureDetector(
                    onTap: canOpenCitadel
                        ? () {
                            HapticFeedback.lightImpact();
                            PocketCitadelAttackPage.openForUser(
                              context,
                              userId: fb.userId!,
                              targetName: fb.userName,
                            );
                          }
                        : null,
                    behavior: HitTestBehavior.opaque,
                    child: Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: canOpenCitadel
                                ? const Color(0xFF38BDF8)
                                    .withValues(alpha: 0.16)
                                : Colors.white10,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Icon(
                            Icons.person_outline_rounded,
                            color: canOpenCitadel
                                ? const Color(0xFF38BDF8)
                                : Colors.white70,
                            size: 16,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      fb.userName,
                                      style: GoogleFonts.outfit(
                                        color: canOpenCitadel
                                            ? const Color(0xFF7DD3FC)
                                            : Colors.white,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 13,
                                        decoration: canOpenCitadel
                                            ? TextDecoration.underline
                                            : null,
                                        decorationColor: const Color(0xFF38BDF8)
                                            .withValues(alpha: 0.5),
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                  if (canOpenCitadel) ...[
                                    const SizedBox(width: 4),
                                    const Icon(
                                      Icons.open_in_new_rounded,
                                      color: Color(0xFF38BDF8),
                                      size: 12,
                                    ),
                                  ],
                                  if (fb.dayNumber != null) ...[
                                    const SizedBox(width: 6),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6, vertical: 1.5),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFF0284C7)
                                            .withValues(alpha: 0.3),
                                        borderRadius: BorderRadius.circular(6),
                                        border: Border.all(
                                            color: const Color(0xFF38BDF8),
                                            width: 0.6),
                                      ),
                                      child: Text(
                                        'Day ${fb.dayNumber}',
                                        style: GoogleFonts.outfit(
                                          color: const Color(0xFF38BDF8),
                                          fontSize: 10,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              Text(
                                '${fb.createdAt.day}/${fb.createdAt.month}/${fb.createdAt.year} • ${fb.language.toUpperCase()}${fb.suggestedStep != null && fb.suggestedStep!.isNotEmpty ? ' • 📍 ${fb.suggestedStep}' : ''}',
                                style: GoogleFonts.outfit(
                                    color: Colors.white54, fontSize: 10),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

              // Rating Stars
              Row(
                children: List.generate(
                  5,
                  (i) => Icon(
                    i < fb.rating
                        ? Icons.star_rounded
                        : Icons.star_outline_rounded,
                    color: i < fb.rating
                        ? const Color(0xFFFFD700)
                        : Colors.white24,
                    size: 15,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          // Category Badge
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
            decoration: BoxDecoration(
              color: badgeColor.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(6),
              border: Border.all(
                  color: badgeColor.withValues(alpha: 0.6), width: 0.8),
            ),
            child: Text(
              badgeLabel,
              style: GoogleFonts.outfit(
                color: badgeColor,
                fontSize: 10.5,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 10),

          // Suggested Step Highlight (If Provided)
          if (fb.suggestedStep != null && fb.suggestedStep!.isNotEmpty) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF064E3B).withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: const Color(0xFF34D399).withValues(alpha: 0.5),
                  width: 0.8,
                ),
              ),
              child: Row(
                children: [
                  const Text('✨', style: TextStyle(fontSize: 14)),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Suggested Step: ${fb.suggestedStep}',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFFA7F3D0),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],

          // Voice Feedback Player (if audio URL attached)
          if (fb.voiceUrl != null) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                  color: (_playingFeedbackId == fb.id
                          ? const Color(0xFF10B981)
                          : const Color(0xFF38BDF8))
                      .withValues(alpha: 0.6),
                ),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () => _toggleFeedbackAudio(fb),
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                    icon: Icon(
                      _playingFeedbackId == fb.id
                          ? Icons.stop_circle_rounded
                          : Icons.play_circle_fill_rounded,
                      color: _playingFeedbackId == fb.id
                          ? const Color(0xFF10B981)
                          : const Color(0xFF38BDF8),
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      _playingFeedbackId == fb.id
                          ? 'Playing voice feedback...'
                          : '🎙️ Voice Feedback — Tap to listen',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],

          // Feedback Message Text (with Writing Practice + Divider + Feedback layout when applicable)
          if (fb.displayText.contains('Writing Practice:') ||
              fb.displayText.contains('App Feedback:') ||
              fb.displayText.contains('Prompt:'))
            _buildStructuredWritingFeedbackBody(fb.displayText)
          else if (fb.displayText.isNotEmpty)
            Text(
              fb.displayText,
              style: GoogleFonts.outfit(
                color: Colors.white.withValues(alpha: 0.9),
                fontSize: 12.5,
                height: 1.45,
              ),
            ),
          const SizedBox(height: 12),

          // Bottom Action Bar: Status & Controls
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 7, vertical: 2.5),
                decoration: BoxDecoration(
                  color: statusColor.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: statusColor, width: 0.8),
                ),
                child: Text(
                  fb.status.toUpperCase(),
                  style: GoogleFonts.outfit(
                    color: statusColor,
                    fontSize: 9.5,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
              const Spacer(),

              // Quick Actions
              if (fb.userId != null && fb.userId!.isNotEmpty)
                TextButton.icon(
                  onPressed: () => _showFeedbackReplyDialog(fb),
                  icon: const Icon(Icons.reply_rounded, size: 14),
                  label: const Text('Reply'),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFFFFD700),
                    visualDensity: VisualDensity.compact,
                    textStyle: GoogleFonts.outfit(
                        fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                ),

              if (fb.status == 'new')
                TextButton.icon(
                  onPressed: () async {
                    HapticFeedback.lightImpact();
                    await PocketFeedbackService.instance
                        .updateFeedbackStatus(fb.id, 'reviewed');
                    _loadAdminFeedbacks();
                  },
                  icon: const Icon(Icons.done_rounded, size: 14),
                  label: const Text('Mark Reviewed'),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF38BDF8),
                    visualDensity: VisualDensity.compact,
                    textStyle: GoogleFonts.outfit(
                        fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                ),

              if (fb.status != 'implemented')
                TextButton.icon(
                  onPressed: () async {
                    HapticFeedback.mediumImpact();
                    await PocketFeedbackService.instance
                        .updateFeedbackStatus(fb.id, 'implemented');
                    _loadAdminFeedbacks();
                  },
                  icon: const Icon(Icons.rocket_launch_rounded, size: 14),
                  label: const Text('Implement 🚀'),
                  style: TextButton.styleFrom(
                    foregroundColor: const Color(0xFF10B981),
                    visualDensity: VisualDensity.compact,
                    textStyle: GoogleFonts.outfit(
                        fontSize: 11, fontWeight: FontWeight.bold),
                  ),
                ),

              IconButton(
                onPressed: () {
                  HapticFeedback.lightImpact();
                  _deleteSingleFeedback(fb);
                },
                icon: const Icon(Icons.delete_outline_rounded,
                    color: Color(0xFFFCA5A5), size: 18),
                tooltip: 'Delete Feedback',
                visualDensity: VisualDensity.compact,
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
              ),

              PopupMenuButton<String>(
                icon: const Icon(Icons.more_vert_rounded,
                    color: Colors.white54, size: 18),
                color: const Color(0xFF0F172A),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                  side: const BorderSide(color: Colors.white24),
                ),
                onSelected: (status) async {
                  if (status == 'delete') {
                    await _deleteSingleFeedback(fb);
                    return;
                  }
                  await PocketFeedbackService.instance
                      .updateFeedbackStatus(fb.id, status);
                  _loadAdminFeedbacks();
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: 'new',
                    child: Text('Set as New',
                        style: TextStyle(color: Colors.white, fontSize: 12)),
                  ),
                  const PopupMenuItem(
                    value: 'reviewed',
                    child: Text('Set as Reviewed',
                        style: TextStyle(color: Colors.white, fontSize: 12)),
                  ),
                  const PopupMenuItem(
                    value: 'implemented',
                    child: Text('Set as Implemented',
                        style: TextStyle(color: Colors.white, fontSize: 12)),
                  ),
                  const PopupMenuDivider(),
                  const PopupMenuItem(
                    value: 'delete',
                    child: Text('🗑️ Delete Feedback',
                        style:
                            TextStyle(color: Color(0xFFFCA5A5), fontSize: 12)),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
      ),
    );
  }

  Widget _buildStructuredWritingFeedbackBody(String rawText) {
    final lines = rawText.split('\n');
    final promptLines = <String>[];
    final writingLines = <String>[];
    final feedbackLines = <String>[];
    String section = 'writing';

    for (final line in lines) {
      if (line.startsWith('Prompt:')) {
        section = 'prompt';
        final val = line.substring('Prompt:'.length).trim();
        if (val.isNotEmpty) promptLines.add(val);
      } else if (line.startsWith('Writing Practice:')) {
        section = 'writing';
        final val = line.substring('Writing Practice:'.length).trim();
        if (val.isNotEmpty) writingLines.add(val);
      } else if (line.startsWith('App Feedback:')) {
        section = 'feedback';
        final val = line.substring('App Feedback:'.length).trim();
        if (val.isNotEmpty) feedbackLines.add(val);
      } else {
        if (section == 'prompt') {
          promptLines.add(line);
        } else if (section == 'feedback') {
          feedbackLines.add(line);
        } else {
          writingLines.add(line);
        }
      }
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (promptLines.isNotEmpty) ...[
          Text(
            '❓ ${promptLines.join(' ')}',
            style: GoogleFonts.outfit(
              color: const Color(0xFFFFFC00),
              fontSize: 12,
              fontWeight: FontWeight.w700,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 6),
        ],
        if (writingLines.isNotEmpty)
          Text(
            writingLines.join('\n'),
            style: GoogleFonts.outfit(
              color: Colors.white.withValues(alpha: 0.92),
              fontSize: 12.5,
              height: 1.45,
            ),
          ),
        if (feedbackLines.isNotEmpty) ...[
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 8),
            child: Divider(color: Colors.white24, height: 1),
          ),
          Text(
            'Feedback:',
            style: GoogleFonts.outfit(
              color: const Color(0xFF38BDF8),
              fontSize: 11.5,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 3),
          Text(
            feedbackLines.join('\n'),
            style: GoogleFonts.outfit(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 12.5,
              height: 1.45,
            ),
          ),
        ],
      ],
    );
  }

  Widget _buildCosmosStatCard(
      String label, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        decoration: BoxDecoration(
          color: const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 4),
            Text(
              value,
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
            Text(
              label,
              style: GoogleFonts.inter(
                color: Colors.white54,
                fontSize: 9.5,
                fontWeight: FontWeight.w600,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  /// 🔐 Dedicated Admin Tab showing ALL 21 English Secret Codes + ALL 21 PSC Memory Codes
  Widget _buildSecretCodesAdminTab() {
    final filter = _secretCodeTrackFilter;
    final query = _secretCodeSearchQuery.trim().toLowerCase();

    final List<({int day, String code, String topic, String breakdown, String example, String tip, Color color})>
        filteredItems = [];

    if (filter == 'english') {
      for (final k in Pocket21DaySecretKeysVault.allKeys) {
        if (query.isEmpty ||
            k.code.toLowerCase().contains(query) ||
            k.topic.toLowerCase().contains(query) ||
            k.breakdown.toLowerCase().contains(query) ||
            'day ${k.day}'.contains(query)) {
          filteredItems.add((
            day: k.day,
            code: k.code,
            topic: k.topic,
            breakdown: k.breakdown,
            example: k.exampleEn,
            tip: k.tipMl,
            color: k.color,
          ));
        }
      }
    } else if (filter == 'psc') {
      for (final k in Psc21DayMemoryCodes.allCodes) {
        if (query.isEmpty ||
            k.code.toLowerCase().contains(query) ||
            k.topic.toLowerCase().contains(query) ||
            k.breakdown.toLowerCase().contains(query) ||
            'day ${k.day}'.contains(query)) {
          filteredItems.add((
            day: k.day,
            code: k.code,
            topic: k.topic,
            breakdown: k.breakdown,
            example: k.exampleMl,
            tip: k.tipMl,
            color: k.color,
          ));
        }
      }
    } else if (filter == 'german') {
      for (int d = 1; d <= 90; d++) {
        final g = German90DaySecretCodes.getForDay(d);
        if (query.isEmpty ||
            g.code.toLowerCase().contains(query) ||
            g.title.toLowerCase().contains(query) ||
            g.formulaMl.toLowerCase().contains(query) ||
            'day ${g.day}'.contains(query)) {
          filteredItems.add((
            day: g.day,
            code: '${g.code} (${g.levelTag})',
            topic: g.title,
            breakdown: g.formulaMl,
            example: '${g.exampleDe} — ${g.exampleMeaning}',
            tip: g.quizPrompt,
            color: const Color(0xFF38BDF8),
          ));
        }
      }
    } else {
      for (int d = 1; d <= 90; d++) {
        final a = Arabic90DaySecretCodes.getForDay(d);
        if (query.isEmpty ||
            a.corePatternAr.toLowerCase().contains(query) ||
            a.titleEn.toLowerCase().contains(query) ||
            a.titleMl.toLowerCase().contains(query) ||
            a.memoryHookMl.toLowerCase().contains(query) ||
            'day ${a.day}'.contains(query)) {
          filteredItems.add((
            day: a.day,
            code: '${a.cefr} • ${a.secretTitleAr}',
            topic: '${a.titleEn} (${a.titleMl})',
            breakdown: a.memoryHookMl,
            example: '${a.corePatternAr} — ${a.meaningMl}',
            tip: a.translit,
            color: const Color(0xFF10B981),
          ));
        }
      }
    }

    return Container(
      color: const Color(0xFF0A0F14),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text('🔐', style: TextStyle(fontSize: 20)),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Secret Codes (${filteredItems.length})',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFFFFD700),
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ChoiceChip(
                        label: const Text('🇬🇧 English (21)'),
                        selected: filter == 'english',
                        selectedColor: const Color(0xFFFFFC00),
                        labelStyle: GoogleFonts.outfit(
                          color: filter == 'english'
                              ? Colors.black
                              : Colors.white70,
                          fontWeight: FontWeight.w800,
                          fontSize: 11.5,
                        ),
                        backgroundColor: const Color(0xFF151E2E),
                        onSelected: (_) =>
                            setState(() => _secretCodeTrackFilter = 'english'),
                      ),
                      const SizedBox(width: 8),
                      ChoiceChip(
                        label: const Text('🏛️ PSC (21)'),
                        selected: filter == 'psc',
                        selectedColor: const Color(0xFFF59E0B),
                        labelStyle: GoogleFonts.outfit(
                          color: filter == 'psc' ? Colors.black : Colors.white70,
                          fontWeight: FontWeight.w800,
                          fontSize: 11.5,
                        ),
                        backgroundColor: const Color(0xFF151E2E),
                        onSelected: (_) =>
                            setState(() => _secretCodeTrackFilter = 'psc'),
                      ),
                      const SizedBox(width: 8),
                      ChoiceChip(
                        label: const Text('🇩🇪 German (90)'),
                        selected: filter == 'german',
                        selectedColor: const Color(0xFF38BDF8),
                        labelStyle: GoogleFonts.outfit(
                          color:
                              filter == 'german' ? Colors.black : Colors.white70,
                          fontWeight: FontWeight.w800,
                          fontSize: 11.5,
                        ),
                        backgroundColor: const Color(0xFF151E2E),
                        onSelected: (_) =>
                            setState(() => _secretCodeTrackFilter = 'german'),
                      ),
                      const SizedBox(width: 8),
                      ChoiceChip(
                        label: const Text('🇸🇦 Arabic (90)'),
                        selected: filter == 'arabic',
                        selectedColor: const Color(0xFF10B981),
                        labelStyle: GoogleFonts.outfit(
                          color:
                              filter == 'arabic' ? Colors.black : Colors.white70,
                          fontWeight: FontWeight.w800,
                          fontSize: 11.5,
                        ),
                        backgroundColor: const Color(0xFF151E2E),
                        onSelected: (_) async {
                          await Arabic90DaySecretCodes.ensureLoaded();
                          if (mounted) {
                            setState(() => _secretCodeTrackFilter = 'arabic');
                          }
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                TextField(
                  onChanged: (val) =>
                      setState(() => _secretCodeSearchQuery = val),
                  style: GoogleFonts.outfit(color: Colors.white, fontSize: 13),
                  decoration: InputDecoration(
                    hintText: 'Search by Day, Secret Code (e.g. H.S.I.), or Topic...',
                    hintStyle:
                        GoogleFonts.outfit(color: Colors.white38, fontSize: 12),
                    prefixIcon: const Icon(Icons.search_rounded,
                        color: Color(0xFFFFD700), size: 18),
                    filled: true,
                    fillColor: const Color(0xFF151E2E),
                    contentPadding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white12),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Colors.white12),
                    ),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              itemCount: filteredItems.length,
              separatorBuilder: (_, __) => const SizedBox(height: 10),
              itemBuilder: (context, idx) {
                final item = filteredItems[idx];
                final int day = item.day;
                final String code = item.code;
                final String topic = item.topic;
                final String breakdown = item.breakdown;
                final String example = item.example;
                final String tip = item.tip;
                final Color accent = item.color;

                return Container(
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: const Color(0xFF151E2E),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: accent.withValues(alpha: 0.55),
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
                                horizontal: 9, vertical: 3),
                            decoration: BoxDecoration(
                              color: accent.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                  color: accent.withValues(alpha: 0.7)),
                            ),
                            child: Text(
                              'Day $day • $code',
                              style: GoogleFonts.outfit(
                                color: accent,
                                fontSize: 12.5,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                          const Spacer(),
                          IconButton(
                            onPressed: () {
                              Clipboard.setData(ClipboardData(
                                  text: 'Day $day ($code): $topic\n$breakdown\n$example'));
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Copied Day $day Secret Code!'),
                                  duration: const Duration(seconds: 1),
                                ),
                              );
                            },
                            icon: const Icon(Icons.copy_rounded,
                                color: Colors.white54, size: 17),
                            tooltip: 'Copy Secret Code',
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        topic,
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        breakdown,
                        style: GoogleFonts.inter(
                          color: Colors.white70,
                          fontSize: 12,
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Example: $example',
                        style: GoogleFonts.inter(
                          color: const Color(0xFF7DD3FC),
                          fontSize: 11.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (tip.isNotEmpty) ...[
                        const SizedBox(height: 4),
                        Text(
                          '💡 $tip',
                          style: GoogleFonts.inter(
                            color: const Color(0xFFA7F3D0),
                            fontSize: 11.5,
                          ),
                        ),
                      ],
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _AdminPocketScoreTab extends StatefulWidget {
  const _AdminPocketScoreTab();

  @override
  State<_AdminPocketScoreTab> createState() => _AdminPocketScoreTabState();
}

class _AdminPocketScoreTabState extends State<_AdminPocketScoreTab> {
  final TextEditingController _searchCtrl = TextEditingController();
  List<Map<String, dynamic>> _users = [];
  bool _loading = true;
  String _query = '';

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  @override
  void dispose() {
    _searchCtrl.dispose();
    super.dispose();
  }

  Future<void> _loadUsers() async {
    setState(() => _loading = true);
    try {
      final res = await SupaFlow.client
          .from('profile')
          .select(
              'user_id, display_name, name, photo_url, profile_image_url, pocket_score, learning_points, learning_day')
          .order('pocket_score', ascending: false)
          .limit(200);
      if (mounted) {
        setState(() {
          _users = List<Map<String, dynamic>>.from(res);
          _loading = false;
        });
      }
    } catch (e) {
      debugPrint('AdminPocketScoreTab error: $e');
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _updateScore(String userId, int newScore) async {
    final safeScore = newScore.clamp(0, 99999999);
    try {
      await SupaFlow.client.from('profile').update({
        'pocket_score': safeScore,
        'learning_points': safeScore,
      }).eq('user_id', userId);
      final currentUid = SupaFlow.client.auth.currentUser?.id;
      if (currentUid == userId) {
        await PocketFortressDefenseService.setUnifiedScore(safeScore, userId);
      }
      if (!mounted) return;
      setState(() {
        for (final u in _users) {
          if (u['user_id']?.toString() == userId) {
            u['pocket_score'] = safeScore;
            u['learning_points'] = safeScore;
          }
        }
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF064E3B),
          content: Text('Updated Pocket Score to $safeScore PS'),
          duration: const Duration(seconds: 2),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.redAccent,
          content: Text('Failed to update score: $e'),
        ),
      );
    }
  }

  Future<void> _promptCustomScore(
      String userId, String userName, int currentScore) async {
    final ctrl = TextEditingController(text: currentScore.toString());
    final res = await showDialog<int>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF111827),
        title: Text(
          'Edit PS · $userName',
          style: GoogleFonts.outfit(
              color: Colors.white, fontWeight: FontWeight.w800, fontSize: 15),
        ),
        content: TextField(
          controller: ctrl,
          keyboardType: TextInputType.number,
          style: const TextStyle(color: Colors.white),
          decoration: const InputDecoration(
            labelText: 'New Pocket Score',
            labelStyle: TextStyle(color: Colors.white60),
            enabledBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.white24)),
            focusedBorder: OutlineInputBorder(
                borderSide: BorderSide(color: Color(0xFFFFD700))),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFD700),
                foregroundColor: Colors.black),
            onPressed: () {
              final parsed = int.tryParse(ctrl.text.trim());
              Navigator.pop(ctx, parsed);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (res != null) {
      await _updateScore(userId, res);
    }
  }

  @override
  Widget build(BuildContext context) {
    final q = _query.trim().toLowerCase();
    final filtered = _users.where((u) {
      if (q.isEmpty) return true;
      final name =
          (u['display_name'] ?? u['name'] ?? '').toString().toLowerCase();
      final uid = (u['user_id'] ?? '').toString().toLowerCase();
      return name.contains(q) || uid.contains(q);
    }).toList();

    return Container(
      color: const Color(0xFF0A0F14),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(14, 12, 14, 8),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _searchCtrl,
                    onChanged: (v) => setState(() => _query = v),
                    style: const TextStyle(color: Colors.white, fontSize: 13),
                    decoration: InputDecoration(
                      hintText: 'Search user name or ID...',
                      hintStyle: const TextStyle(color: Colors.white38),
                      prefixIcon: const Icon(Icons.search,
                          color: Color(0xFFFFD700), size: 18),
                      filled: true,
                      fillColor: const Color(0xFF151E2E),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 8),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton(
                  onPressed: _loadUsers,
                  icon: const Icon(Icons.refresh_rounded,
                      color: Color(0xFFFFD700)),
                ),
              ],
            ),
          ),
          Expanded(
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(color: Color(0xFFFFD700)),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(14, 4, 14, 24),
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 8),
                    itemBuilder: (ctx, i) {
                      final u = filtered[i];
                      final uid = u['user_id']?.toString() ?? '';
                      final name = (u['display_name'] ?? u['name'] ?? 'User')
                          .toString();
                      final ps = (u['pocket_score'] as num?)?.toInt() ?? 0;
                      final day = (u['learning_day'] as num?)?.toInt() ?? 1;
                      return InkWell(
                        onTap: uid.isEmpty
                            ? null
                            : () => PocketCitadelAttackPage.openForUser(
                                  context,
                                  userId: uid,
                                  targetName: name,
                                  targetDay: day,
                                ),
                        borderRadius: BorderRadius.circular(12),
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
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.outfit(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 13.5,
                                      ),
                                    ),
                                    Text(
                                      '🪙 $ps PS · Day $day',
                                      style: GoogleFonts.outfit(
                                        color: const Color(0xFFFFD700),
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              TextButton(
                                onPressed: uid.isEmpty
                                    ? null
                                    : () => _updateScore(uid, ps + 500),
                                child: const Text('+500',
                                    style: TextStyle(
                                        color: Color(0xFF34D399),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 11)),
                              ),
                              TextButton(
                                onPressed: uid.isEmpty
                                    ? null
                                    : () => _promptCustomScore(uid, name, ps),
                                child: const Text('Set',
                                    style: TextStyle(
                                        color: Color(0xFF38BDF8),
                                        fontWeight: FontWeight.bold,
                                        fontSize: 11)),
                              ),
                              TextButton(
                                onPressed: uid.isEmpty
                                    ? null
                                    : () => _updateScore(uid, 0),
                                child: const Text('0',
                                    style: TextStyle(
                                        color: Colors.redAccent,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 11)),
                              ),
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
  }
}

class _AdminWeeklyPscTab extends StatefulWidget {
  const _AdminWeeklyPscTab();

  @override
  State<_AdminWeeklyPscTab> createState() => _AdminWeeklyPscTabState();
}

class _AdminWeeklyPscTabState extends State<_AdminWeeklyPscTab> {
  final _weekCtrl = TextEditingController(text: 'This Week');
  final _titleCtrl = TextEditingController();
  final _summaryCtrl = TextEditingController();
  final _audioUrlCtrl = TextEditingController();
  String _category = 'Malayalam';
  bool _saving = false;
  List<Map<String, dynamic>> _rows = [];

  static const _categories = [
    'Malayalam',
    'English',
    'Maths',
    'GK & Current Affairs',
    'English Weekly News',
    'Trending English Vocab',
    'Speaking & Phrases',
  ];

  @override
  void initState() {
    super.initState();
    _fetchRows();
  }

  @override
  void dispose() {
    _weekCtrl.dispose();
    _titleCtrl.dispose();
    _summaryCtrl.dispose();
    _audioUrlCtrl.dispose();
    super.dispose();
  }

  Future<void> _fetchRows() async {
    try {
      final res = await Supabase.instance.client
          .from('psc_weekly_updates')
          .select()
          .order('published_at', ascending: false)
          .limit(25);
      if (mounted) {
        setState(() {
          _rows = List<Map<String, dynamic>>.from(res as List);
        });
      }
    } catch (_) {}
  }

  Future<void> _publish() async {
    final title = _titleCtrl.text.trim();
    final summary = _summaryCtrl.text.trim();
    if (title.isEmpty || summary.isEmpty) return;

    setState(() => _saving = true);
    try {
      await Supabase.instance.client.from('psc_weekly_updates').insert({
        'week_label': _weekCtrl.text.trim().isEmpty
            ? 'Latest Week'
            : _weekCtrl.text.trim(),
        'category': _category,
        'title': title,
        'summary': summary,
        'audio_url': _audioUrlCtrl.text.trim().isEmpty
            ? null
            : _audioUrlCtrl.text.trim(),
        'published_at': DateTime.now().toIso8601String(),
      });
      _titleCtrl.clear();
      _summaryCtrl.clear();
      _audioUrlCtrl.clear();
      await _fetchRows();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Published Weekly PSC Update!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '📰 Publish Weekly PSC Update (Malayalam / English / Maths / GK)',
            style: TextStyle(
              color: Colors.amber,
              fontSize: 15,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<String>(
            value: _category,
            dropdownColor: const Color(0xFF1A1A2E),
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              labelText: 'Subject',
              labelStyle: TextStyle(color: Colors.white70),
              border: OutlineInputBorder(),
            ),
            items: _categories
                .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                .toList(),
            onChanged: (v) {
              if (v != null) setState(() => _category = v);
            },
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _weekCtrl,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              labelText: 'Week Label (e.g. Dec Week 1)',
              labelStyle: TextStyle(color: Colors.white70),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _titleCtrl,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              labelText: 'Headline / Topic Title',
              labelStyle: TextStyle(color: Colors.white70),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _summaryCtrl,
            maxLines: 5,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              labelText: 'Weekly Questions, Shortcuts & Current Affairs',
              labelStyle: TextStyle(color: Colors.white70),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _audioUrlCtrl,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              labelText: 'Optional MP3 Audio URL (for Audio Library)',
              labelStyle: TextStyle(color: Colors.white70),
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _saving ? null : _publish,
              icon: const Icon(Icons.publish_rounded),
              label: Text(_saving ? 'Publishing...' : 'Publish Weekly Update'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Recent Published Updates',
            style: TextStyle(color: Colors.white70, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          ..._rows.map(
            (r) => Card(
              color: Colors.white10,
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                title: Text(
                  '${r['category']} • ${r['title']}',
                  style: const TextStyle(color: Colors.white, fontSize: 13),
                ),
                subtitle: Text(
                  r['week_label']?.toString() ?? '',
                  style: const TextStyle(color: Colors.amber, fontSize: 11),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// 🎓 Admin Tutorial Video Manager (Category-Targeted & Public YouTube Tutorials + 24h Vibes)
class _AdminTutorialManagerTab extends StatefulWidget {
  const _AdminTutorialManagerTab();

  @override
  State<_AdminTutorialManagerTab> createState() =>
      _AdminTutorialManagerTabState();
}

class _AdminTutorialManagerTabState extends State<_AdminTutorialManagerTab> {
  final TextEditingController _titleCtrl = TextEditingController();
  final TextEditingController _urlCtrl = TextEditingController();
  final TextEditingController _guideCtrl = TextEditingController();
  final TextEditingController _versionCtrl = TextEditingController();
  String _selectedCategory = 'all';
  String _selectedActionRoute = 'target';
  bool _isScreenshotMode = false;
  final List<XFile> _pickedScreenshots = [];
  bool _isPublishing = false;
  bool _isLoading = true;
  List<TutorialVideoItem> _tutorials = const [];

  static const List<({String key, String label})> _categories = [
    (key: 'all', label: '🌍 Public (All Users)'),
    (key: 'english', label: '🇬🇧 English'),
    (key: 'psc', label: '🏛️ Kerala PSC'),
    (key: 'german', label: '🇩🇪 German'),
    (key: 'arabic', label: '🇸🇦 Arabic'),
  ];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await PocketTutorialService.fetchTutorials(adminAll: true);
    if (!mounted) return;
    setState(() {
      _tutorials = list;
      _isLoading = false;
    });
  }

  Future<void> _pickScreenshots() async {
    try {
      final picker = ImagePicker();
      final files = await picker.pickMultiImage(
        maxWidth: 1600,
        maxHeight: 1600,
        imageQuality: 85,
      );
      if (files.isEmpty || !mounted) return;
      setState(() {
        _pickedScreenshots.addAll(files);
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to pick screenshots: $e')),
      );
    }
  }

  Future<void> _publish() async {
    final title = _titleCtrl.text.trim();
    if (_isScreenshotMode) {
      if (title.isEmpty || _pickedScreenshots.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
              content: Text('Please enter a Title and pick at least 1 screenshot')),
        );
        return;
      }
      setState(() => _isPublishing = true);
      final List<String> uploadedUrls = [];
      try {
        final supabase = SupaFlow.client;
        for (int i = 0; i < _pickedScreenshots.length; i++) {
          final file = _pickedScreenshots[i];
          final bytes = await file.readAsBytes();
          final path =
              'tutorials/tut_${DateTime.now().millisecondsSinceEpoch}_$i.png';
          await supabase.storage
              .from('ephemeral_media')
              .uploadBinary(path, bytes);
          final pubUrl =
              supabase.storage.from('ephemeral_media').getPublicUrl(path);
          uploadedUrls.add(pubUrl);
        }
      } catch (e) {
        if (mounted) {
          setState(() => _isPublishing = false);
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Screenshot upload failed: $e')),
          );
        }
        return;
      }

      final actionLabel = _selectedActionRoute == 'target'
          ? '🎯 Open Target Page & Play Day 1'
          : (_selectedActionRoute == 'hub'
              ? '👥 Open Community Hub'
              : (_selectedActionRoute == 'chat' ? '💬 Open Chat' : ''));
      final ok = await PocketTutorialService.publishScreenshotTutorial(
        title: title,
        imageUrls: uploadedUrls,
        guideText: _guideCtrl.text.trim(),
        actionLabel: actionLabel,
        actionRoute: _selectedActionRoute,
        category: _selectedCategory,
        version: _versionCtrl.text.trim(),
      );
      if (!mounted) return;
      setState(() => _isPublishing = false);
      if (ok) {
        _titleCtrl.clear();
        _guideCtrl.clear();
        _versionCtrl.clear();
        _pickedScreenshots.clear();
        await _load();
        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            backgroundColor: Color(0xFF059669),
            content: Text('📸 Screenshot Tutorial published!'),
          ),
        );
      }
      return;
    }

    final url = _urlCtrl.text.trim();
    if (title.isEmpty || url.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter both Title and YouTube URL')),
      );
      return;
    }
    final vid = PocketTutorialService.extractYoutubeVideoId(url);
    if (vid.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Invalid YouTube URL')),
      );
      return;
    }
    setState(() => _isPublishing = true);
    final ok = await PocketTutorialService.publishTutorial(
      title: title,
      youtubeUrl: url,
      category: _selectedCategory,
      version: _versionCtrl.text.trim(),
    );
    if (!mounted) return;
    setState(() => _isPublishing = false);
    if (ok) {
      _titleCtrl.clear();
      _urlCtrl.clear();
      _versionCtrl.clear();
      await _load();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Color(0xFF059669),
          content: Text('🎓 Tutorial published to Chat & 24h Vibes!'),
        ),
      );
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _urlCtrl.dispose();
    _guideCtrl.dispose();
    _versionCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final previewVid = PocketTutorialService.extractYoutubeVideoId(_urlCtrl.text);

    return Container(
      color: const Color(0xFF0A0F14),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF151E2E),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                  color: const Color(0xFF10B981).withValues(alpha: 0.45)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '🎓 Publish Official Tutorial',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF34D399),
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Publish either a YouTube Video or Screenshot Guide to the Official Tutorial Channel.',
                  style: GoogleFonts.inter(color: Colors.white60, fontSize: 12),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: ChoiceChip(
                        label: const Center(child: Text('🎬 YouTube Video')),
                        selected: !_isScreenshotMode,
                        selectedColor: const Color(0xFF10B981),
                        backgroundColor: const Color(0xFF0B1120),
                        labelStyle: GoogleFonts.outfit(
                          color: !_isScreenshotMode
                              ? Colors.black
                              : Colors.white70,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                        ),
                        onSelected: (_) =>
                            setState(() => _isScreenshotMode = false),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ChoiceChip(
                        label: const Center(child: Text('📸 Screenshot Guide')),
                        selected: _isScreenshotMode,
                        selectedColor: const Color(0xFFFFFC00),
                        backgroundColor: const Color(0xFF0B1120),
                        labelStyle: GoogleFonts.outfit(
                          color: _isScreenshotMode
                              ? Colors.black
                              : Colors.white70,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                        ),
                        onSelected: (_) =>
                            setState(() => _isScreenshotMode = true),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: _categories.map((c) {
                    final selected = _selectedCategory == c.key;
                    return ChoiceChip(
                      label: Text(c.label),
                      selected: selected,
                      selectedColor: const Color(0xFF10B981),
                      backgroundColor: const Color(0xFF0B1120),
                      labelStyle: GoogleFonts.outfit(
                        color: selected ? Colors.black : Colors.white70,
                        fontWeight: FontWeight.w800,
                        fontSize: 11.5,
                      ),
                      onSelected: (_) =>
                          setState(() => _selectedCategory = c.key),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: _titleCtrl,
                  style: GoogleFonts.outfit(color: Colors.white, fontSize: 13.5),
                  decoration: InputDecoration(
                    labelText: 'Tutorial Title',
                    labelStyle: const TextStyle(color: Colors.white60),
                    filled: true,
                    fillColor: const Color(0xFF0B1120),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                if (_isScreenshotMode) ...[
                  TextField(
                    controller: _guideCtrl,
                    maxLines: 3,
                    style:
                        GoogleFonts.outfit(color: Colors.white, fontSize: 13.5),
                    decoration: InputDecoration(
                      labelText: 'Step-by-Step Guide (Optional)',
                      labelStyle: const TextStyle(color: Colors.white60),
                      filled: true,
                      fillColor: const Color(0xFF0B1120),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: const [
                      (key: 'target', label: '🎯 Go to Target (Day 1)'),
                      (key: 'hub', label: '👥 Go to Community Hub'),
                      (key: 'chat', label: '💬 Go to Chat'),
                      (key: '', label: 'None'),
                    ].map((opt) {
                      final sel = _selectedActionRoute == opt.key;
                      return ChoiceChip(
                        label: Text(opt.label),
                        selected: sel,
                        selectedColor: const Color(0xFF10B981),
                        backgroundColor: const Color(0xFF0B1120),
                        labelStyle: GoogleFonts.outfit(
                          color: sel ? Colors.black : Colors.white70,
                          fontWeight: FontWeight.w700,
                          fontSize: 11,
                        ),
                        onSelected: (_) =>
                            setState(() => _selectedActionRoute = opt.key),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 10),
                  OutlinedButton.icon(
                    onPressed: _isPublishing ? null : _pickScreenshots,
                    icon: const Icon(Icons.add_photo_alternate_rounded,
                        color: Color(0xFFFFFC00)),
                    label: Text(
                      _pickedScreenshots.isEmpty
                          ? 'Pick Screenshots from Gallery'
                          : 'Add More Screenshots (${_pickedScreenshots.length} selected)',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFFFFFC00),
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFFFFC00)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  if (_pickedScreenshots.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    SizedBox(
                      height: 86,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: _pickedScreenshots.length,
                        separatorBuilder: (_, __) => const SizedBox(width: 8),
                        itemBuilder: (_, idx) => Stack(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(10),
                              child: Image.file(
                                File(_pickedScreenshots[idx].path),
                                width: 86,
                                height: 86,
                                fit: BoxFit.cover,
                              ),
                            ),
                            Positioned(
                              top: 2,
                              right: 2,
                              child: GestureDetector(
                                onTap: () => setState(
                                    () => _pickedScreenshots.removeAt(idx)),
                                child: const CircleAvatar(
                                  radius: 10,
                                  backgroundColor: Colors.black87,
                                  child: Icon(Icons.close,
                                      size: 13, color: Colors.white),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ] else ...[
                  TextField(
                    controller: _urlCtrl,
                    onChanged: (_) => setState(() {}),
                    style:
                        GoogleFonts.outfit(color: Colors.white, fontSize: 13.5),
                    decoration: InputDecoration(
                      labelText:
                          'YouTube Video URL (watch / youtu.be / shorts)',
                      labelStyle: const TextStyle(color: Colors.white60),
                      filled: true,
                      fillColor: const Color(0xFF0B1120),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 10),
                TextField(
                  controller: _versionCtrl,
                  style: GoogleFonts.outfit(color: Colors.white, fontSize: 13.5),
                  decoration: InputDecoration(
                    labelText: 'App Version (e.g. 1.0.378)',
                    labelStyle: const TextStyle(color: Colors.white60),
                    filled: true,
                    fillColor: const Color(0xFF0B1120),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                if (previewVid.isNotEmpty) ...[
                  const SizedBox(height: 10),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: AspectRatio(
                      aspectRatio: 16 / 9,
                      child: CachedNetworkImage(
                        imageUrl:
                            'https://img.youtube.com/vi/$previewVid/hqdefault.jpg',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 14),
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton.icon(
                    onPressed: _isPublishing ? null : _publish,
                    icon: const Icon(Icons.publish_rounded),
                    label: Text(
                      _isPublishing
                          ? 'Publishing...'
                          : 'Publish Tutorial & 24h Vibe',
                      style: GoogleFonts.outfit(fontWeight: FontWeight.w900),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF10B981),
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text(
            'Published Tutorials (${_tutorials.length})',
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10),
          if (_isLoading)
            const Center(
                child: CircularProgressIndicator(color: Color(0xFF10B981)))
          else if (_tutorials.isEmpty)
            Text(
              'No tutorials published yet.',
              style: GoogleFonts.inter(color: Colors.white54, fontSize: 13),
            )
          else
            ..._tutorials.map((t) => Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF151E2E),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(8),
                        child: SizedBox(
                          width: 96,
                          height: 54,
                          child: CachedNetworkImage(
                            imageUrl: t.thumbnailUrl,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  t.categoryLabel,
                                  style: GoogleFonts.outfit(
                                    color: const Color(0xFF34D399),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                if (t.version.isNotEmpty) ...[
                                  const SizedBox(width: 6),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 6, vertical: 1.5),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFF38BDF8)
                                          .withValues(alpha: 0.16),
                                      borderRadius: BorderRadius.circular(6),
                                      border: Border.all(
                                        color: const Color(0xFF38BDF8)
                                            .withValues(alpha: 0.45),
                                        width: 0.7,
                                      ),
                                    ),
                                    child: Text(
                                      'v${t.version}',
                                      style: GoogleFonts.outfit(
                                        color: const Color(0xFF38BDF8),
                                        fontSize: 10,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                  ),
                                ],
                              ],
                            ),
                            Text(
                              t.title,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontWeight: FontWeight.w700,
                                fontSize: 13.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        onPressed: () =>
                            TutorialYoutubePlayerPage.open(context, item: t),
                        icon: const Icon(Icons.play_circle_fill_rounded,
                            color: Color(0xFF34D399)),
                      ),
                      IconButton(
                        onPressed: () async {
                          await PocketTutorialService.deleteTutorial(t.id);
                          await _load();
                        },
                        icon: const Icon(Icons.delete_outline_rounded,
                            color: Colors.redAccent),
                      ),
                    ],
                  ),
                )),
        ],
      ),
    );
  }
}

class _AdminAudioCallControlTab extends StatefulWidget {
  const _AdminAudioCallControlTab();

  @override
  State<_AdminAudioCallControlTab> createState() =>
      _AdminAudioCallControlTabState();
}

class _AdminAudioCallControlTabState extends State<_AdminAudioCallControlTab> {
  bool _loading = true;
  bool _publicEnabled = false;
  bool _adminTestOnly = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    await PocketAudioCallFeatureService.refresh(force: true);
    if (!mounted) return;
    setState(() {
      _publicEnabled = PocketAudioCallFeatureService.enabledNotifier.value;
      _adminTestOnly =
          PocketAudioCallFeatureService.adminTestOnlyNotifier.value;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: const Color(0xFF0A0F14),
      padding: const EdgeInsets.all(16),
      child: _loading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF10B981)))
          : ListView(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF151E2E),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: _publicEnabled
                          ? const Color(0xFF10B981)
                          : Colors.white24,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '📞 Audio Call Global Control',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'By default, Audio Call buttons in Random, Attacking Profile, and Chat are HIDDEN from public users so you can safely test first.',
                        style: GoogleFonts.inter(
                            color: Colors.white60, fontSize: 12.5, height: 1.4),
                      ),
                      const SizedBox(height: 16),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        activeThumbColor: const Color(0xFF10B981),
                        title: Text(
                          'Enable Audio Call for All Users',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 14.5,
                          ),
                        ),
                        subtitle: Text(
                          _publicEnabled
                              ? 'LIVE: All users can see & use Audio Call'
                              : 'HIDDEN (Default): Audio Call is hidden from public users',
                          style: GoogleFonts.inter(
                            color: _publicEnabled
                                ? const Color(0xFF34D399)
                                : const Color(0xFFFCA5A5),
                            fontSize: 11.5,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        value: _publicEnabled,
                        onChanged: (val) async {
                          setState(() => _publicEnabled = val);
                          await PocketAudioCallFeatureService.setEnabled(val);
                          if (!context.mounted) return;
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              backgroundColor: val
                                  ? const Color(0xFF10B981)
                                  : const Color(0xFF1E293B),
                              content: Text(
                                val
                                    ? '📞 Audio Call ENABLED for all users!'
                                    : '🔒 Audio Call HIDDEN from public users',
                                style: GoogleFonts.outfit(
                                    color: val ? Colors.black : Colors.white,
                                    fontWeight: FontWeight.w800),
                              ),
                            ),
                          );
                        },
                      ),
                      const Divider(color: Colors.white12),
                      SwitchListTile(
                        contentPadding: EdgeInsets.zero,
                        activeThumbColor: const Color(0xFFFFFC00),
                        title: Text(
                          'Admin Test Mode (This Device Only)',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 14,
                          ),
                        ),
                        subtitle: Text(
                          'Show Audio Call buttons to Master Admin while still hidden from public users.',
                          style: GoogleFonts.inter(
                              color: Colors.white54, fontSize: 11.5),
                        ),
                        value: _adminTestOnly,
                        onChanged: (val) async {
                          setState(() => _adminTestOnly = val);
                          await PocketAudioCallFeatureService.setAdminTestOnly(
                              val);
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

class _AdminHubsAndVoicesTab extends StatefulWidget {
  const _AdminHubsAndVoicesTab();

  @override
  State<_AdminHubsAndVoicesTab> createState() => _AdminHubsAndVoicesTabState();
}

class _AdminHubsAndVoicesTabState extends State<_AdminHubsAndVoicesTab> {
  final _supabase = SupaFlow.client;
  bool _loading = true;
  List<Map<String, dynamic>> _hubGroups = const [];
  List<Map<String, dynamic>> _adminVoices = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    if (mounted) setState(() => _loading = true);
    try {
      final groupsRes = await _supabase
          .from('whatsapp_groups')
          .select('id, name, image_url, description')
          .or('name.ilike.%english hub%,name.ilike.%german hub%,name.ilike.%psc hub%,name.ilike.%arabic hub%')
          .order('name', ascending: true);

      final voicesRes = await _supabase
          .from('whatsapp_group_messages')
          .select('id, group_id, message_text, file_url, voice_duration, metadata, created_at')
          .eq('message_type', 'voice')
          .order('created_at', ascending: false)
          .limit(80);

      final adminOnlyVoices = <Map<String, dynamic>>[];
      for (final row in voicesRes) {
        final m = Map<String, dynamic>.from(row);
        final meta = m['metadata'];
        if (meta is Map && meta['is_admin_voice'] == true) {
          adminOnlyVoices.add(m);
        }
      }

      if (!mounted) return;
      setState(() {
        _hubGroups = List<Map<String, dynamic>>.from(groupsRes);
        _adminVoices = adminOnlyVoices;
        _loading = false;
      });
    } catch (e) {
      debugPrint('AdminHubsAndVoicesTab load error: $e');
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _deleteAdminVoice(Map<String, dynamic> row) async {
    try {
      final id = row['id']?.toString();
      final meta = row['metadata'];
      String? sPath = meta is Map ? meta['storage_path']?.toString() : null;
      if (sPath == null || sPath.isEmpty) {
        final fileUrl = row['file_url']?.toString() ?? '';
        const marker = '/voice-messages/';
        final idx = fileUrl.indexOf(marker);
        if (idx != -1) sPath = fileUrl.substring(idx + marker.length);
      }
      if (sPath != null && sPath.isNotEmpty) {
        try {
          await _supabase.storage.from('voice-messages').remove([sPath]);
        } catch (_) {}
      }
      if (id != null && id.isNotEmpty) {
        await _supabase.from('whatsapp_group_messages').delete().eq('id', id);
      }
      await _load();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Admin voice cleared from Supabase & group chat!'),
            backgroundColor: Color(0xFF10B981),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error clearing voice: $e')),
        );
      }
    }
  }

  Future<void> _openHubGroup(String groupId, String groupName, String? img) async {
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => WhatsAppGroupChat(
          groupId: groupId,
          groupName: groupName,
          groupImage: img,
          isAdminView: true,
        ),
      ),
    );
    _load();
  }

  List<Map<String, dynamic>> _defaultHubCards() {
    const defs = [
      {'keyword': 'english hub', 'title': 'English Hub', 'emoji': '🇬🇧', 'color': 0xFF38BDF8},
      {'keyword': 'german hub', 'title': 'German Hub', 'emoji': '🇩🇪', 'color': 0xFFF59E0B},
      {'keyword': 'psc hub', 'title': 'PSC Hub', 'emoji': '📚', 'color': 0xFF10B981},
      {'keyword': 'arabic hub', 'title': 'Arabic Hub', 'emoji': '🇦🇪', 'color': 0xFFA855F7},
    ];
    final cards = <Map<String, dynamic>>[];
    for (final d in defs) {
      final kw = d['keyword'] as String;
      final matched = _hubGroups.where((g) {
        final name = (g['name'] ?? '').toString().toLowerCase();
        return name.contains(kw);
      }).toList();
      if (matched.isNotEmpty) {
        for (final g in matched) {
          cards.add({
            'id': g['id'].toString(),
            'name': g['name'].toString(),
            'image_url': g['image_url']?.toString(),
            'emoji': d['emoji'],
            'color': d['color'],
          });
        }
      } else {
        cards.add({
          'id': kw.replaceAll(' ', '_'),
          'name': d['title'],
          'image_url': null,
          'emoji': d['emoji'],
          'color': d['color'],
        });
      }
    }
    return cards;
  }

  @override
  Widget build(BuildContext context) {
    final hubCards = _defaultHubCards();
    return RefreshIndicator(
      onRefresh: _load,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              const Icon(Icons.groups_rounded, color: Color(0xFFFFD700), size: 22),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Community Hubs (English, German, PSC, Arabic)',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 16,
                  ),
                ),
              ),
              IconButton(
                onPressed: _load,
                icon: const Icon(Icons.refresh_rounded, color: Colors.white70),
              ),
            ],
          ),
          const SizedBox(height: 10),
          if (_loading)
            const Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: CircularProgressIndicator()),
            )
          else ...[
            ...hubCards.map((c) {
              final accent = Color(c['color'] as int);
              return Container(
                margin: const EdgeInsets.only(bottom: 10),
                decoration: BoxDecoration(
                  color: const Color(0xFF131B2E),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: accent.withValues(alpha: 0.4)),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: accent.withValues(alpha: 0.18),
                    child: Text(
                      c['emoji'].toString(),
                      style: const TextStyle(fontSize: 20),
                    ),
                  ),
                  title: Text(
                    c['name'].toString(),
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                    ),
                  ),
                  subtitle: Text(
                    'Voice enabled • Tap to enter as Admin',
                    style: GoogleFonts.inter(color: Colors.white54, fontSize: 11.5),
                  ),
                  trailing: ElevatedButton.icon(
                    onPressed: () => _openHubGroup(
                      c['id'].toString(),
                      c['name'].toString(),
                      c['image_url']?.toString(),
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: accent,
                      foregroundColor: Colors.black,
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    ),
                    icon: const Icon(Icons.login_rounded, size: 16),
                    label: const Text(
                      'Open',
                      style: TextStyle(fontWeight: FontWeight.w800, fontSize: 12),
                    ),
                  ),
                ),
              );
            }),
            const SizedBox(height: 18),
            Row(
              children: [
                const Icon(Icons.mic_rounded, color: Color(0xFF34D399), size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Admin Voices (${_adminVoices.length}) — Protected from 3h Auto-Delete',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (_adminVoices.isEmpty)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFF131B2E),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white12),
                ),
                child: Text(
                  'No active admin voice messages right now.',
                  style: GoogleFonts.inter(color: Colors.white54, fontSize: 12.5),
                ),
              )
            else
              ..._adminVoices.map((v) {
                final meta = v['metadata'];
                final hubName =
                    (meta is Map ? meta['hub_name']?.toString() : null) ??
                        v['group_id']?.toString() ??
                        'Hub';
                final fileUrl = v['file_url']?.toString() ?? '';
                final dur = (v['voice_duration'] as num?)?.toInt() ?? 0;
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF131B2E),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: const Color(0xFF34D399).withValues(alpha: 0.35)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              '🎙️ $hubName',
                              style: GoogleFonts.outfit(
                                color: const Color(0xFF34D399),
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () => _deleteAdminVoice(v),
                            icon: const Icon(Icons.delete_outline_rounded,
                                color: Colors.redAccent),
                            tooltip: 'Clear Admin Voice',
                          ),
                        ],
                      ),
                      if (fileUrl.isNotEmpty)
                        VoiceMessagePlayer(
                          fileUrl: fileUrl,
                          duration: dur,
                          isFromCurrentUser: false,
                        ),
                    ],
                  ),
                );
              }),
          ],
        ],
      ),
    );
  }
}

/*
[KEY.PROPERTIES BACKUP - SECURE STORAGE]
storePassword=pocket123
keyPassword=pocket123
keyAlias=upload
storeFile=upload-keystore.jks
*/
