import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/widgets/report_dailoge.dart';
import '/backend/supabase/supabase.dart';
import 'whatsapp_group_chat.dart';
import 'package:shimmer/shimmer.dart';

import 'english_hub_level_group_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/english_match/anonymous_english_chat_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/native_webrtc_call_screen.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_audio_service.dart';
import 'package:flutter/services.dart';

class EnglishLearningGroupChatWidget extends ConsumerStatefulWidget {
  final VoidCallback onCancel;

  const EnglishLearningGroupChatWidget({
    super.key,
    required this.onCancel,
  });

  @override
  ConsumerState<EnglishLearningGroupChatWidget> createState() =>
      _EnglishLearningGroupChatWidgetState();
}

class _EnglishLearningGroupChatWidgetState
    extends ConsumerState<EnglishLearningGroupChatWidget> {
  final _supabase = Supabase.instance.client;
  bool _isLoading = true;
  bool _isMember = false;
  String? _groupId;
  String? _groupName;
  EnglishHubLevelGroup? _levelGroup;
  String? _currentUserProfileId;
  String? _currentUserId;
  int _selectedHubTab = 0; // 0 = Chat (Left), 1 = Table (Right)
  late PageController _hubPageController;

  @override
  void initState() {
    super.initState();
    _hubPageController = PageController(initialPage: _selectedHubTab);
    _currentUserId = _supabase.auth.currentUser?.id;
    // Ensure BGM is quiet during chat
    PocketGameAudioService.instance.pause();
    PocketLearningTrackService.activeTrackNotifier.addListener(_onTrackChanged);
    _initGroupAndMembership();
  }

  void _onTrackChanged() async {
    if (!mounted) return;
    final uid = _currentUserId;
    if (uid != null && uid.isNotEmpty) {
      await EnglishHubLevelGroupService.clearManualHubSelection(uid);
    }
    if (!mounted) return;
    setState(() => _isLoading = true);
    _initGroupAndMembership();
  }

  @override
  void dispose() {
    PocketLearningTrackService.activeTrackNotifier
        .removeListener(_onTrackChanged);
    PocketGameAudioService.instance.stop();
    _hubPageController.dispose();
    super.dispose();
  }

  Future<void> _initGroupAndMembership() async {
    if (_currentUserId == null) {
      setState(() {
        _isLoading = false;
      });
      return;
    }

    try {
      // 0. Refresh Public Group Mode flag; when ON, entering Community Hub tab
      //    always defaults back to 'Public Group' (clearing any temporary switch).
      await PocketPublicGroupControlService.refresh(force: true);
      if (PocketPublicGroupControlService.publicModeEnabledNotifier.value) {
        await EnglishHubLevelGroupService.clearManualHubSelection(
            _currentUserId!);
      }

      // 1. Get user profile
      final profileResponse = await _supabase
          .from('profile')
          .select('id')
          .eq('user_id', _currentUserId!)
          .maybeSingle();
      _currentUserProfileId =
          profileResponse?['id']?.toString() ?? _currentUserId!;

      // 2. Ensure user is in the active track's Hub group (English / PSC / German)
      //    & auto-leaves old track / older level groups
      final matchedGroup =
          await EnglishHubLevelGroupService.ensureUserInTrackHubGroup(
        userId: _currentUserId!,
        profileId: _currentUserProfileId,
      );

      _groupId = matchedGroup.groupId;
      _groupName = matchedGroup.groupName;
      _levelGroup = matchedGroup;
      _isMember = true;

      setState(() {
        _isLoading = false;
      });
    } catch (e) {
      debugPrint('Error initializing dynamic English Hub level group: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  Widget _buildShimmerLoading(BuildContext context) {
    const baseColor = Color(0xFF1E293B);
    const highlightColor = Color(0xFF334155);
    const darkBg = Color(0xFF070B0D);

    return ColoredBox(
      color: darkBg,
      child: Shimmer.fromColors(
        baseColor: baseColor,
        highlightColor: highlightColor,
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
            final width = bubbleWidths[index % bubbleWidths.length];
            final height =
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
                        color: baseColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                  Container(
                    width: width,
                    height: height,
                    decoration: BoxDecoration(
                      color: baseColor,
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
      ),
    );
  }

  Widget _buildSegmentedHeader() {
    return Container(
      color: const Color(0xFF0A0F1D),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 2,
        bottom: 4,
        left: 8,
        right: 8,
      ),
      child: Row(
        children: [
          // Back button to exit English Hub
          IconButton(
            icon: const Icon(Icons.arrow_back_ios_new_rounded,
                color: Colors.white70, size: 16),
            padding: const EdgeInsets.all(6),
            constraints: const BoxConstraints(),
            onPressed: widget.onCancel,
          ),
          const SizedBox(width: 8),

          // 2-tab pill switcher: Chat (Left) | Table (Right)
          Expanded(
            child: Container(
              height: 38,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                color: const Color(0xFF141C2B),
                borderRadius: BorderRadius.circular(19),
                border: Border.all(color: const Color(0xFF26334D), width: 0.8),
              ),
              child: Row(
                children: [
                  // Tab 0 (Left): 💬 Chat
                  Expanded(
                    child: GestureDetector(
                      onTap: () {
                        HapticFeedback.selectionClick();
                        _hubPageController.animateToPage(
                          0,
                          duration: const Duration(milliseconds: 250),
                          curve: Curves.easeOutCubic,
                        );
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: _selectedHubTab == 0
                              ? const Color(0xFFFFFC00)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text('💬', style: TextStyle(fontSize: 14)),
                              const SizedBox(width: 4),
                              Text(
                                'Chat',
                                style: GoogleFonts.outfit(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: _selectedHubTab == 0
                                      ? Colors.black
                                      : Colors.white70,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Tab 1 (Right): 🎲 Random (Voice Call if enabled by Admin, otherwise Text Match)
                  Expanded(
                    child: GestureDetector(
                      onTap: () async {
                        HapticFeedback.selectionClick();
                        await PocketAudioCallFeatureService.refresh();
                        if (!mounted) return;
                        if (PocketAudioCallFeatureService.canShowAudioCall()) {
                          _showRandomPracticeOptions();
                        } else {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  const AnonymousEnglishChatPage(),
                            ),
                          );
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.transparent,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Center(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text('🎲', style: TextStyle(fontSize: 14)),
                              const SizedBox(width: 4),
                              Text(
                                'Random',
                                style: GoogleFonts.outfit(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  color: Colors.white70,
                                ),
                              ),
                              const SizedBox(width: 4),
                              Container(
                                width: 5,
                                height: 5,
                                decoration: const BoxDecoration(
                                  color: Color(0xFF10B981),
                                  shape: BoxShape.circle,
                                ),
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
          const SizedBox(width: 8),
          // 📋 All Hub Groups Directory & Switcher Icon
          GestureDetector(
            onTap: _openHubsDirectoryPage,
            child: Container(
              height: 38,
              width: 38,
              decoration: BoxDecoration(
                color: const Color(0xFF141C2B),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: const Color(0xFF26334D),
                  width: 0.9,
                ),
              ),
              child: const Icon(
                Icons.format_list_bulleted_rounded,
                color: Color(0xFFFFFC00),
                size: 19,
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showRandomPracticeOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0B1120),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 28),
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
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              '🎲 Random Speaking Practice',
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Connect live with another learner for free!',
              style: GoogleFonts.inter(color: Colors.white60, fontSize: 12),
            ),
            const SizedBox(height: 14),
            ListTile(
              tileColor: const Color(0xFF141C2B),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: BorderSide(
                  color: const Color(0xFF10B981).withValues(alpha: 0.6),
                ),
              ),
              leading: const CircleAvatar(
                backgroundColor: Color(0xFF10B981),
                child: Icon(Icons.call_rounded, color: Colors.black),
              ),
              title: Text(
                '🎙️ Random Audio Call (Free)',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              subtitle: Text(
                'Live P2P voice call to practice speaking',
                style: GoogleFonts.inter(color: Colors.white60, fontSize: 11.5),
              ),
              trailing: const Icon(Icons.arrow_forward_ios_rounded,
                  color: Color(0xFF34D399), size: 16),
              onTap: () {
                Navigator.pop(ctx);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const NativeWebRTCCallScreen(mode: 'Voice'),
                  ),
                );
              },
            ),
            const SizedBox(height: 10),
            ListTile(
              tileColor: const Color(0xFF141C2B),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
                side: const BorderSide(color: Colors.white12),
              ),
              leading: const CircleAvatar(
                backgroundColor: Color(0xFFFFFC00),
                child: Icon(Icons.chat_bubble_rounded, color: Colors.black),
              ),
              title: Text(
                '💬 Random Text Chat',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 14.5,
                  fontWeight: FontWeight.w800,
                ),
              ),
              subtitle: Text(
                'Instant anonymous 1-on-1 text match',
                style: GoogleFonts.inter(color: Colors.white60, fontSize: 11.5),
              ),
              trailing: const Icon(Icons.arrow_forward_ios_rounded,
                  color: Colors.white54, size: 16),
              onTap: () {
                Navigator.pop(ctx);
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const AnonymousEnglishChatPage(),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _openHubsDirectoryPage() async {
    HapticFeedback.mediumImpact();
    final uid = _currentUserId ?? '';
    await Navigator.of(context).push(
      MaterialPageRoute(
        builder: (pageCtx) => _HubsDirectoryPage(
          currentUserId: uid,
          currentGroupId: _groupId,
          onSelectHub: (groupId, groupName) async {
            if (uid.isNotEmpty) {
              final res =
                  await EnglishHubLevelGroupService.joinSpecificHubGroup(
                userId: uid,
                profileId: _currentUserProfileId,
                groupId: groupId,
                groupName: groupName,
              );
              if (res['success'] != true) {
                return (res['error'] ?? 'Unable to switch group').toString();
              }
            }
            if (mounted) {
              setState(() {
                _groupId = groupId;
                _groupName = groupName;
                _isMember = true;
                _isLoading = false;
              });
            }
            return null;
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_currentUserId == null) {
      return _buildGuestLanding(context);
    }

    if (!PocketPublicGroupControlService.publicModeEnabledNotifier.value) {
      return _HubsDirectoryPage(
        currentUserId: _currentUserId!,
        currentGroupId: _groupId,
        isEmbeddedTab: true,
        onCancel: widget.onCancel,
        onSelectHub: (groupId, groupName) async {
          final lower = groupName.trim().toLowerCase();
          final isAnn = lower == 'announcement' ||
              lower == 'announcement group' ||
              lower == 'public group';
          if (isAnn) {
            await EnglishHubLevelGroupService
                .syncAllUsersIntoAnnouncementGroup(groupId);
          } else {
            final res =
                await EnglishHubLevelGroupService.joinSpecificHubGroup(
              userId: _currentUserId!,
              profileId: _currentUserProfileId,
              groupId: groupId,
              groupName: groupName,
            );
            if (res['success'] != true) {
              return (res['error'] ?? 'Unable to open group').toString();
            }
          }
          if (!mounted) return null;
          setState(() {
            _groupId = groupId;
            _groupName = groupName;
            _isMember = true;
            _isLoading = false;
          });
          await Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => WhatsAppGroupChat(
                groupId: groupId,
                groupName: groupName,
                showBackButton: true,
              ),
            ),
          );
          return null;
        },
      );
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
        systemNavigationBarColor: Color(0xFF070B0D),
        systemNavigationBarIconBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: const Color(0xFF070B0D),
        body: Column(
          children: [
            _buildSegmentedHeader(),
            Expanded(
              child: PageView(
                controller: _hubPageController,
                physics: const NeverScrollableScrollPhysics(),
                onPageChanged: (idx) {
                  HapticFeedback.selectionClick();
                  PocketGameAudioService.instance.pause();
                  setState(() {
                    _selectedHubTab = idx;
                  });
                },
                children: [
                  // 0 (Left): Level Chat
                  _isLoading
                      ? _buildShimmerLoading(context)
                      : (_isMember && _groupId != null
                          ? MediaQuery.removePadding(
                              context: context,
                              removeTop: true,
                              child: WhatsAppGroupChat(
                                key: ValueKey('hub_chat_$_groupId'),
                                groupId: _groupId!,
                                groupName: _groupName ??
                                    _levelGroup?.groupName ??
                                    'English Hub (All Learners • Lvl 1 - 90)',
                                showBackButton: false,
                              ),
                            )
                          : _buildErrorState(context)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.group_off_rounded,
                color: Colors.white54, size: 48),
            const SizedBox(height: 16),
            const Text(
              'Unable to connect to group right now.',
              style: TextStyle(color: Colors.white, fontSize: 16),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() => _isLoading = true);
                _initGroupAndMembership();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFFFC00),
                foregroundColor: Colors.black,
              ),
              child: const Text('Retry Connection'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildGuestLanding(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF070B0D),
      appBar: AppBar(
        backgroundColor: const Color(0xFF121B22),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded, color: Colors.white),
          onPressed: widget.onCancel,
        ),
        title: Text(
          PocketLearningTrackService.isPsc
              ? 'PSC Hub'
              : (PocketLearningTrackService.isGerman
                  ? 'German Hub'
                  : (PocketLearningTrackService.isArabic
                      ? 'Arabic Hub'
                      : 'English Learning Hub')),
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 28.0, vertical: 24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: const Color(0xFFFFFC00).withValues(alpha: 0.1),
                  border: Border.all(color: const Color(0xFFFFFC00), width: 2),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFFFC00).withValues(alpha: 0.25),
                      blurRadius: 20,
                    ),
                  ],
                ),
                child: const Center(
                  child: Text('👥', style: TextStyle(fontSize: 42)),
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'Join English Learning Groups',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 12),
              Text(
                'Group chats and study brackets require an active user account. Log in to connect with peers at your stage, practice English daily, and earn XP streaks.',
                style: GoogleFonts.inter(
                  color: const Color(0xFF94A3B8),
                  fontSize: 14,
                  height: 1.5,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton.icon(
                  onPressed: () => AuthAlertBox.checkAuthAndShowAlert(
                    context: context,
                    customMessage:
                        "Please login to access Group Chats and English Hub",
                  ),
                  icon: const Icon(Icons.login_rounded, color: Colors.black),
                  label: Text(
                    'Log In / Sign Up',
                    style: GoogleFonts.outfit(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFFC00),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    elevation: 3,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              TextButton(
                onPressed: widget.onCancel,
                child: Text(
                  'Return to Chats',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF94A3B8),
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _HubsDirectoryPage extends StatefulWidget {
  final String currentUserId;
  final String? currentGroupId;
  final bool isEmbeddedTab;
  final VoidCallback? onCancel;
  final Future<String?> Function(String groupId, String groupName) onSelectHub;

  const _HubsDirectoryPage({
    required this.currentUserId,
    required this.currentGroupId,
    this.isEmbeddedTab = false,
    this.onCancel,
    required this.onSelectHub,
  });

  @override
  State<_HubsDirectoryPage> createState() => _HubsDirectoryPageState();
}

class _HubsDirectoryPageState extends State<_HubsDirectoryPage> {
  String _selectedCategory = 'All';
  bool _loading = true;
  String? _switchingGroupId;
  List<Map<String, dynamic>> _hubs = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    final list = await EnglishHubLevelGroupService.getAllTrackHubsDirectory(
      currentUserId: widget.currentUserId,
    );
    if (!mounted) return;
    setState(() {
      _hubs = list;
      _loading = false;
    });
  }

  Future<void> _handleTapHub(
    String gid,
    String gName,
    bool isActive,
  ) async {
    if (_switchingGroupId != null) return;
    if (isActive && !widget.isEmbeddedTab) {
      Navigator.of(context).pop();
      return;
    }
    HapticFeedback.selectionClick();
    setState(() => _switchingGroupId = gid);
    final errorMsg = await widget.onSelectHub(gid, gName);
    if (!mounted) return;
    setState(() => _switchingGroupId = null);
    if (errorMsg != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            errorMsg,
            style: GoogleFonts.outfit(fontWeight: FontWeight.w700),
          ),
          backgroundColor: const Color(0xFFEF4444),
        ),
      );
      return;
    }
    if (!widget.isEmbeddedTab) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    const categories = [
      'All',
      'Announcement',
      'English',
      'Arabic',
      'German',
      'PSC',
      'Hindi'
    ];
    final filtered = _selectedCategory == 'All'
        ? _hubs
        : _hubs.where((h) => h['category'] == _selectedCategory).toList();
    final totalUsers = _hubs.fold<int>(
        0, (sum, h) => sum + ((h['memberCount'] as int?) ?? 0));

    return Scaffold(
      backgroundColor: const Color(0xFF0B141A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B141A),
        elevation: 0,
        automaticallyImplyLeading: !widget.isEmbeddedTab,
        leading: widget.isEmbeddedTab
            ? null
            : IconButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.white,
                  size: 19,
                ),
              ),
        titleSpacing: widget.isEmbeddedTab ? 16 : 0,
        title: Text(
          'Communities',
          style: GoogleFonts.inter(
            color: const Color(0xFFE9EDEF),
            fontSize: 22,
            fontWeight: FontWeight.w700,
          ),
        ),
        actions: [
          IconButton(
            onPressed: _loading ? null : _load,
            icon: const Icon(
              Icons.refresh_rounded,
              color: Color(0xFFAEBAC1),
              size: 22,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // WhatsApp Community Header Card
          Container(
            color: const Color(0xFF0B141A),
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Row(
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFF00A884).withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset(
                      'assets/images/pocket_mates_logo.png',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'PoketMates Community',
                        style: GoogleFonts.inter(
                          color: const Color(0xFFE9EDEF),
                          fontSize: 16.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${_hubs.length} groups • $totalUsers learners',
                        style: GoogleFonts.inter(
                          color: const Color(0xFF8696A0),
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Subtle WhatsApp-style filter chips
          Container(
            color: const Color(0xFF0B141A),
            padding: const EdgeInsets.only(bottom: 10),
            child: SizedBox(
              height: 32,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                itemCount: categories.length,
                separatorBuilder: (_, __) => const SizedBox(width: 8),
                itemBuilder: (context, idx) {
                  final cat = categories[idx];
                  final isSel = _selectedCategory == cat;
                  return GestureDetector(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setState(() => _selectedCategory = cat);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 13, vertical: 6),
                      decoration: BoxDecoration(
                        color: isSel
                            ? const Color(0xFF00A884).withValues(alpha: 0.22)
                            : const Color(0xFF202C33),
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Text(
                        cat,
                        style: GoogleFonts.inter(
                          color: isSel
                              ? const Color(0xFF00A884)
                              : const Color(0xFF8696A0),
                          fontSize: 12.5,
                          fontWeight: isSel ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ),
          const Divider(color: Color(0xFF1F2C34), height: 1, thickness: 1),
          Expanded(
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(
                      color: Color(0xFF00A884),
                    ),
                  )
                : filtered.isEmpty
                    ? Center(
                        child: Text(
                          'No groups found in $_selectedCategory.',
                          style:
                              GoogleFonts.inter(color: const Color(0xFF8696A0)),
                        ),
                      )
                    : RefreshIndicator(
                        color: const Color(0xFF00A884),
                        backgroundColor: const Color(0xFF202C33),
                        onRefresh: _load,
                        child: ListView.separated(
                          padding: const EdgeInsets.only(top: 4, bottom: 28),
                          itemCount: filtered.length,
                          separatorBuilder: (_, __) => const Divider(
                            color: Color(0xFF1F2C34),
                            height: 1,
                            indent: 76,
                          ),
                          itemBuilder: (context, index) {
                            final h = filtered[index];
                            final gid = h['groupId']?.toString() ?? '';
                            final gName = h['groupName']?.toString() ?? '';
                            final emoji = h['emoji']?.toString() ?? '💬';
                            final sub = h['subtitle']?.toString() ?? '';
                            final count = (h['memberCount'] as int?) ?? 0;
                            final isActive = gid == widget.currentGroupId;
                            final isSwitching = _switchingGroupId == gid;
                            final isAnnouncement = gName == 'Announcement' ||
                                gName == 'Announcement Group' ||
                                gName == 'Public Group';

                            return InkWell(
                              onTap: () => _handleTapHub(gid, gName, isActive),
                              child: Padding(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 16, vertical: 12),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 48,
                                      height: 48,
                                      alignment: Alignment.center,
                                      decoration: BoxDecoration(
                                        color: isAnnouncement
                                            ? const Color(0xFF00A884)
                                                .withValues(alpha: 0.2)
                                            : const Color(0xFF202C33),
                                        borderRadius: isAnnouncement
                                            ? BorderRadius.circular(14)
                                            : BorderRadius.circular(24),
                                      ),
                                      child: isAnnouncement
                                          ? const Icon(
                                              Icons.campaign_rounded,
                                              color: Color(0xFF00A884),
                                              size: 26,
                                            )
                                          : Text(
                                              emoji,
                                              style: const TextStyle(
                                                  fontSize: 22),
                                            ),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  isAnnouncement
                                                      ? 'Announcements'
                                                      : gName,
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: GoogleFonts.inter(
                                                    color:
                                                        const Color(0xFFE9EDEF),
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w600,
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              Text(
                                                isAnnouncement
                                                    ? 'Read-only'
                                                    : '$count members',
                                                style: GoogleFonts.inter(
                                                  color:
                                                      const Color(0xFF8696A0),
                                                  fontSize: 12,
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 3),
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(
                                                  isAnnouncement
                                                      ? '📢 Official updates & announcements'
                                                      : (sub.isNotEmpty
                                                          ? sub
                                                          : 'Tap to chat & practice together'),
                                                  maxLines: 1,
                                                  overflow:
                                                      TextOverflow.ellipsis,
                                                  style: GoogleFonts.inter(
                                                    color:
                                                        const Color(0xFF8696A0),
                                                    fontSize: 13.5,
                                                  ),
                                                ),
                                              ),
                                              if (isSwitching)
                                                const SizedBox(
                                                  width: 16,
                                                  height: 16,
                                                  child:
                                                      CircularProgressIndicator(
                                                    strokeWidth: 2,
                                                    color: Color(0xFF00A884),
                                                  ),
                                                )
                                              else if (isActive)
                                                Container(
                                                  width: 9,
                                                  height: 9,
                                                  margin: const EdgeInsets.only(
                                                      left: 6),
                                                  decoration:
                                                      const BoxDecoration(
                                                    color: Color(0xFF00A884),
                                                    shape: BoxShape.circle,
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
                          },
                        ),
                      ),
          ),
        ],
      ),
    );
  }
}
