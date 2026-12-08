import 'dart:math' as math;
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';

import 'package:pocket_mates_app/custom_code/services/pocket_tutorial_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_home_navigation_controller.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/native_webrtc_call_screen.dart';

/// 🎓 Official Tutorial Knowledge Seal Avatar (matches PresidentAvatarWidget's Gold & Navy design,
/// replacing the Crown with a Golden Knowledge / Graduation Emblem).
class TeacherAvatarWidget extends StatelessWidget {
  final double size;
  final bool showGlow;
  const TeacherAvatarWidget({super.key, this.size = 48, this.showGlow = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [
            Color(0xFFFFDF00), // Pure Gold
            Color(0xFFD4AF37), // Metallic Gold
            Color(0xFFAA771C), // Deep Bronze Gold
            Color(0xFFFFE57F), // Shimmer Gold
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        boxShadow: showGlow
            ? [
                BoxShadow(
                  color: const Color(0xFFFFD700).withValues(alpha: 0.45),
                  blurRadius: 12,
                  spreadRadius: 1.5,
                ),
              ]
            : null,
      ),
      padding: EdgeInsets.all(size * 0.045),
      child: Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          gradient: RadialGradient(
            colors: [
              Color(0xFF1E293B), // Dark Slate
              Color(0xFF0A0F1D), // Royal Midnight Navy
            ],
            center: Alignment(0, -0.2),
            radius: 0.9,
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            CustomPaint(
              size: Size(size, size),
              painter: _TutorialSealRingPainter(),
            ),
            Icon(
              Icons.school_rounded,
              color: const Color(0xFFFFD700),
              size: size * 0.42,
            ),
          ],
        ),
      ),
    );
  }
}

class _TutorialSealRingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = Offset(size.width / 2, size.height / 2);
    final r = size.width / 2;

    final ringPaint = Paint()
      ..color = const Color(0xFFFFD700).withValues(alpha: 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = math.max(1.0, size.width * 0.025);
    canvas.drawCircle(c, r * 0.78, ringPaint);

    // Five Golden Stars on Top Arc (matching President seal)
    final starR = r * 0.62;
    final starPaint = Paint()
      ..color = const Color(0xFFFFE082)
      ..style = PaintingStyle.fill;
    for (int i = 0; i < 5; i++) {
      final angle = -math.pi / 2 + (i - 2) * 0.28;
      final sx = c.dx + starR * math.cos(angle);
      final sy = c.dy + starR * math.sin(angle);
      final sr = size.width * 0.036;
      final path = Path();
      for (int p = 0; p < 5; p++) {
        final a = -math.pi / 2 + p * (4 * math.pi / 5);
        final x = sx + sr * math.cos(a);
        final y = sy + sr * math.sin(a);
        if (p == 0) {
          path.moveTo(x, y);
        } else {
          path.lineTo(x, y);
        }
      }
      path.close();
      canvas.drawPath(path, starPaint);
    }

    // Laurel Wreath Base Arc
    final wreathPaint = Paint()
      ..color = const Color(0xFFFFD700).withValues(alpha: 0.85)
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = math.max(1.2, size.width * 0.035);
    canvas.drawArc(
      Rect.fromCircle(center: c, radius: r * 0.64),
      0.35,
      math.pi - 0.7,
      false,
      wreathPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _TutorialSealRingPainter oldDelegate) => false;
}

/// 🎓 WhatsApp-Style Official Tutorial Chat Page
/// Shows category-matched & public YouTube video bubbles with in-app playback.
class TutorialChatPage extends StatefulWidget {
  const TutorialChatPage({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const TutorialChatPage()),
    );
  }

  @override
  State<TutorialChatPage> createState() => _TutorialChatPageState();
}

class _TutorialChatPageState extends State<TutorialChatPage>
    with SingleTickerProviderStateMixin {
  bool _loading = true;
  List<TutorialVideoItem> _items = const [];
  List<TutorialVideoItem> _allItems = const [];
  String _selectedDocTrack = PocketLearningTrackService.currentTrack;
  String? _playingItemId;
  YoutubePlayerController? _inlineYtController;
  late final TabController _tabCtrl;
  final TextEditingController _searchCtrl = TextEditingController();
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();
    _tabCtrl = TabController(length: 2, vsync: this);
    _load();
  }

  @override
  void dispose() {
    _tabCtrl.dispose();
    _searchCtrl.dispose();
    _inlineYtController?.dispose();
    super.dispose();
  }

  void _playInline(TutorialVideoItem item) {
    final vid = item.videoId.isNotEmpty
        ? item.videoId
        : (YoutubePlayer.convertUrlToId(item.youtubeUrl) ?? '');
    if (vid.isEmpty) {
      TutorialYoutubePlayerPage.open(context, item: item, startInFullscreen: true);
      return;
    }
    _inlineYtController?.dispose();
    late final YoutubePlayerController inlineCtrl;
    inlineCtrl = YoutubePlayerController(
      initialVideoId: vid,
      flags: const YoutubePlayerFlags(
        autoPlay: true,
        mute: false,
        enableCaption: true,
      ),
    );
    inlineCtrl.addListener(() {
      if (!mounted) return;
      if (inlineCtrl.value.isFullScreen) {
        inlineCtrl.toggleFullScreenMode();
        inlineCtrl.pause();
        TutorialYoutubePlayerPage.open(
          context,
          item: item,
          startInFullscreen: true,
        );
      }
    });
    _inlineYtController = inlineCtrl;
    setState(() {
      _playingItemId = item.id;
    });
  }

  Future<void> _load() async {
    final all = await PocketTutorialService.fetchTutorials(adminAll: true);
    if (!mounted) return;

    final builtInDocs =
        PocketTutorialService.getBuiltInDocsForTrack(_selectedDocTrack);
    final trackMatched = all
        .where((t) =>
            t.category == 'all' ||
            t.category == _selectedDocTrack ||
            t.videoId.isNotEmpty)
        .toList();
    // Combine uploaded Tutorials/Guides (oldest top -> newest bottom) with built-in track Step-by-Step Docs
    final combined = [...builtInDocs, ...trackMatched.reversed];

    final allDocsAndMedia = [
      ...all,
      ...PocketTutorialService.getBuiltInDocsForTrack(
          PocketLearningTrackService.trackEnglish),
      ...PocketTutorialService.getBuiltInDocsForTrack(
          PocketLearningTrackService.trackArabic),
      ...PocketTutorialService.getBuiltInDocsForTrack(
          PocketLearningTrackService.trackGerman),
      ...PocketTutorialService.getBuiltInDocsForTrack(
          PocketLearningTrackService.trackPsc),
      ...PocketTutorialService.getBuiltInDocsForTrack(
          PocketLearningTrackService.trackHindi),
    ];

    setState(() {
      _items = combined;
      _allItems = allDocsAndMedia;
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0B141A),
      bottomNavigationBar: const SafeArea(
        top: false,
        child: PocketBannerAdWidget(margin: EdgeInsets.zero),
      ),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1F2C34),
        foregroundColor: Colors.white,
        elevation: 0.5,
        titleSpacing: 0,
        title: Row(
          children: [
            const TeacherAvatarWidget(size: 38),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Text(
                        'Tutorial',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 16.5,
                        ),
                      ),
                      const SizedBox(width: 5),
                      const Icon(Icons.verified_rounded,
                          color: Color(0xFF38BDF8), size: 17),
                    ],
                  ),
                  Text(
                    'Official Tutorials & Guides',
                    style: GoogleFonts.inter(
                      color: Colors.white60,
                      fontSize: 11.5,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              setState(() => _loading = true);
              _load();
            },
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
        bottom: TabBar(
          controller: _tabCtrl,
          indicatorColor: const Color(0xFF10B981),
          indicatorWeight: 2.5,
          labelColor: const Color(0xFF34D399),
          unselectedLabelColor: Colors.white60,
          labelStyle: GoogleFonts.outfit(
            fontWeight: FontWeight.w800,
            fontSize: 13,
          ),
          tabs: const [
            Tab(text: 'Tutorials'),
            Tab(text: 'Search'),
          ],
        ),
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF10B981)),
            )
          : TabBarView(
              controller: _tabCtrl,
              children: [
                Column(
                  children: [
                    _buildTrackLanguageSwitcher(),
                    Expanded(
                      child: _items.isEmpty
                          ? Center(
                              child: Padding(
                                padding: const EdgeInsets.all(28),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    const Text('📘',
                                        style: TextStyle(fontSize: 48)),
                                    const SizedBox(height: 12),
                                    Text(
                                      'No tutorials yet',
                                      textAlign: TextAlign.center,
                                      style: GoogleFonts.outfit(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w800,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            )
                          : ListView.builder(
                              padding: const EdgeInsets.fromLTRB(12, 8, 12, 24),
                              itemCount: _items.length,
                              itemBuilder: (context, i) =>
                                  _buildBubble(_items[i]),
                            ),
                    ),
                  ],
                ),
                _buildSearchGridTab(),
              ],
            ),
    );
  }

  Widget _buildSearchGridTab() {
    final q = _searchQuery.trim().toLowerCase();
    final filtered = q.isEmpty
        ? _allItems
        : _allItems
            .where((t) =>
                t.title.toLowerCase().contains(q) ||
                t.guideText.toLowerCase().contains(q) ||
                t.category.toLowerCase().contains(q) ||
                t.version.toLowerCase().contains(q))
            .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
          child: TextField(
            controller: _searchCtrl,
            onChanged: (v) => setState(() => _searchQuery = v),
            style: GoogleFonts.outfit(color: Colors.white, fontSize: 13.5),
            decoration: InputDecoration(
              hintText: 'Search all tutorials (English, PSC, Arabic...)',
              hintStyle: const TextStyle(color: Colors.white54, fontSize: 13),
              prefixIcon:
                  const Icon(Icons.search_rounded, color: Color(0xFF34D399)),
              suffixIcon: _searchQuery.isNotEmpty
                  ? IconButton(
                      icon: const Icon(Icons.close_rounded,
                          color: Colors.white54, size: 18),
                      onPressed: () {
                        _searchCtrl.clear();
                        setState(() => _searchQuery = '');
                      },
                    )
                  : null,
              filled: true,
              fillColor: const Color(0xFF1F2C34),
              contentPadding: const EdgeInsets.symmetric(vertical: 10),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        Expanded(
          child: filtered.isEmpty
              ? Center(
                  child: Text(
                    'No matching tutorials found',
                    style: GoogleFonts.outfit(
                        color: Colors.white54, fontSize: 14),
                  ),
                )
              : GridView.builder(
                  padding: const EdgeInsets.fromLTRB(12, 4, 12, 24),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    mainAxisSpacing: 10,
                    crossAxisSpacing: 10,
                    childAspectRatio: 0.92,
                  ),
                  itemCount: filtered.length,
                  itemBuilder: (context, idx) {
                    final item = filtered[idx];
                    return GestureDetector(
                      onTap: () {
                        HapticFeedback.selectionClick();
                        if (item.isScreenshotTutorial) {
                          _openScreenshotViewer(item);
                        } else {
                          TutorialYoutubePlayerPage.open(context, item: item);
                        }
                      },
                      child: Container(
                        decoration: BoxDecoration(
                          color: const Color(0xFF1F2C34),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: const Color(0xFF10B981)
                                .withValues(alpha: 0.28),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ClipRRect(
                              borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(13)),
                              child: AspectRatio(
                                aspectRatio: 16 / 9,
                                child: Stack(
                                  fit: StackFit.expand,
                                  children: [
                                    if (item.thumbnailUrl.isNotEmpty)
                                      CachedNetworkImage(
                                        imageUrl: item.thumbnailUrl,
                                        fit: BoxFit.cover,
                                      )
                                    else
                                      Container(color: Colors.black54),
                                    if (item.isScreenshotTutorial)
                                      Positioned(
                                        top: 6,
                                        left: 6,
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 6, vertical: 2),
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFFFFC00),
                                            borderRadius:
                                                BorderRadius.circular(6),
                                          ),
                                          child: Text(
                                            '📸 GUIDE',
                                            style: GoogleFonts.outfit(
                                              color: Colors.black,
                                              fontSize: 9,
                                              fontWeight: FontWeight.w900,
                                            ),
                                          ),
                                        ),
                                      )
                                    else
                                      Center(
                                        child: Container(
                                          width: 38,
                                          height: 26,
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFFF0000),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                          ),
                                          child: const Icon(
                                              Icons.play_arrow_rounded,
                                              color: Colors.white,
                                              size: 20),
                                        ),
                                      ),
                                  ],
                                ),
                              ),
                            ),
                            Expanded(
                              child: Padding(
                                padding: const EdgeInsets.all(8),
                                child: Text(
                                  item.title,
                                  maxLines: 3,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12.5,
                                    height: 1.25,
                                  ),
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
    );
  }

  Widget _buildTrackLanguageSwitcher() {
    const tracks = [
      (key: PocketLearningTrackService.trackEnglish, label: '🇬🇧 English'),
      (key: PocketLearningTrackService.trackArabic, label: '🇸🇦 Arabic'),
      (key: PocketLearningTrackService.trackGerman, label: '🇩🇪 German'),
      (key: PocketLearningTrackService.trackPsc, label: '🏛️ PSC'),
      (key: PocketLearningTrackService.trackHindi, label: '🇮🇳 Hindi'),
    ];
    final currentAppTrack = PocketLearningTrackService.currentTrack;
    final showSwitchAppBanner = _selectedDocTrack != currentAppTrack;

    return Container(
      color: const Color(0xFF0E1621),
      padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: tracks.map((t) {
                final isSel = _selectedDocTrack == t.key;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: GestureDetector(
                    onTap: () {
                      HapticFeedback.selectionClick();
                      setState(() {
                        _selectedDocTrack = t.key;
                        _loading = true;
                      });
                      _load();
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 7),
                      decoration: BoxDecoration(
                        color: isSel
                            ? const Color(0xFF10B981)
                            : const Color(0xFF1F2C34),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: isSel
                              ? const Color(0xFF34D399)
                              : Colors.white12,
                        ),
                      ),
                      child: Text(
                        t.label,
                        style: GoogleFonts.outfit(
                          color: isSel ? Colors.black : Colors.white70,
                          fontSize: 12,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          if (showSwitchAppBanner) ...[
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () async {
                HapticFeedback.mediumImpact();
                await PocketLearningTrackService.setTrack(_selectedDocTrack);
                if (mounted) setState(() {});
                if (!mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: const Color(0xFF10B981),
                    content: Text(
                      'Syllabus switched to ${_selectedDocTrack.toUpperCase()} ✅',
                      style: GoogleFonts.outfit(
                          color: Colors.black, fontWeight: FontWeight.w800),
                    ),
                  ),
                );
              },
              child: Container(
                width: double.infinity,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFC00).withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: const Color(0xFFFFFC00).withValues(alpha: 0.5)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.swap_horiz_rounded,
                        color: Color(0xFFFFFC00), size: 17),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        'Tap to switch your active app syllabus to ${_selectedDocTrack.toUpperCase()}',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFFFFFC00),
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Future<void> _handleTutorialAction(String route) async {
    HapticFeedback.mediumImpact();
    if (route == 'random_call') {
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) => const NativeWebRTCCallScreen(mode: 'Voice'),
        ),
      );
      return;
    }

    if (route.endsWith('_arabic')) {
      await PocketLearningTrackService.setTrack(
          PocketLearningTrackService.trackArabic);
    } else if (route.endsWith('_german')) {
      await PocketLearningTrackService.setTrack(
          PocketLearningTrackService.trackGerman);
    } else if (route.endsWith('_psc')) {
      await PocketLearningTrackService.setTrack(
          PocketLearningTrackService.trackPsc);
    } else if (route.endsWith('_hindi')) {
      await PocketLearningTrackService.setTrack(
          PocketLearningTrackService.trackHindi);
    } else if (route.endsWith('_english')) {
      await PocketLearningTrackService.setTrack(
          PocketLearningTrackService.trackEnglish);
    }

    if (!mounted) return;
    Navigator.of(context).popUntil((r) => r.isFirst);
    if (route.startsWith('target')) {
      PocketHomeNavigationController.scrollToTarget();
    } else if (route.startsWith('hub')) {
      PocketHomeNavigationController.scrollToHub();
    } else if (route == 'chat') {
      PocketHomeNavigationController.scrollToChat();
    } else if (route == 'homes') {
      PocketHomeNavigationController.scrollToHomes();
    }
  }

  void _openScreenshotViewer(TutorialVideoItem item, {int initialIndex = 0}) {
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
              style: GoogleFonts.outfit(fontSize: 15, fontWeight: FontWeight.w700),
            ),
          ),
          body: PageView.builder(
            controller: PageController(initialPage: initialIndex),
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
      ),
    );
  }

  Widget _buildBubble(TutorialVideoItem item) {
    final timeStr =
        '${item.createdAt.hour.toString().padLeft(2, '0')}:${item.createdAt.minute.toString().padLeft(2, '0')}';

    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(bottom: 12, right: 44),
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: const Color(0xFF1F2C34),
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(4),
            topRight: Radius.circular(16),
            bottomLeft: Radius.circular(16),
            bottomRight: Radius.circular(16),
          ),
          border: Border.all(
            color: const Color(0xFF10B981).withValues(alpha: 0.35),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Embedded YouTube Video Frame OR Compact Screenshot Guide Thumbnails
            if (item.isScreenshotTutorial) ...[
              if (item.imageUrls.isNotEmpty)
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (int i = 0; i < item.imageUrls.length; i++)
                      GestureDetector(
                        onTap: () {
                          HapticFeedback.selectionClick();
                          _openScreenshotViewer(item, initialIndex: i);
                        },
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Stack(
                            children: [
                              CachedNetworkImage(
                                imageUrl: item.imageUrls[i],
                                width: 108,
                                height: 82,
                                fit: BoxFit.cover,
                                placeholder: (_, __) => Container(
                                  width: 108,
                                  height: 82,
                                  color: Colors.black45,
                                  child: const Center(
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: Color(0xFF10B981),
                                    ),
                                  ),
                                ),
                                errorWidget: (_, __, ___) => Container(
                                  width: 108,
                                  height: 82,
                                  color: Colors.black54,
                                  child: const Icon(Icons.broken_image_rounded,
                                      color: Colors.white38, size: 24),
                                ),
                              ),
                              Positioned(
                                bottom: 4,
                                right: 4,
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 5, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.black.withValues(alpha: 0.7),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: const Icon(
                                    Icons.zoom_out_map_rounded,
                                    color: Colors.white,
                                    size: 12,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
            ] else if (_playingItemId == item.id && _inlineYtController != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    YoutubePlayer(
                      controller: _inlineYtController!,
                      showVideoProgressIndicator: true,
                      progressIndicatorColor: const Color(0xFF10B981),
                      progressColors: const ProgressBarColors(
                        playedColor: Color(0xFF10B981),
                        handleColor: Color(0xFF34D399),
                      ),
                    ),
                    Container(
                      color: const Color(0xFF111B21),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton.icon(
                            onPressed: () {
                              _inlineYtController?.pause();
                              TutorialYoutubePlayerPage.open(
                                context,
                                item: item,
                                startInFullscreen: true,
                              );
                            },
                            icon: const Icon(Icons.fullscreen_rounded,
                                color: Color(0xFF34D399), size: 16),
                            label: Text(
                              'Fullscreen',
                              style: GoogleFonts.outfit(
                                color: const Color(0xFF34D399),
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            style: TextButton.styleFrom(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 2),
                              minimumSize: Size.zero,
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              )
            else
              GestureDetector(
                onTap: () {
                  HapticFeedback.selectionClick();
                  _playInline(item);
                },
                child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (item.thumbnailUrl.isNotEmpty)
                        CachedNetworkImage(
                          imageUrl: item.thumbnailUrl,
                          fit: BoxFit.cover,
                          placeholder: (_, __) => Container(
                            color: Colors.black45,
                            child: const Center(
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Color(0xFF10B981),
                              ),
                            ),
                          ),
                          errorWidget: (_, __, ___) => Container(
                            color: Colors.black54,
                            child: const Icon(Icons.play_circle_outline,
                                color: Colors.white54, size: 48),
                          ),
                        )
                      else
                        Container(color: Colors.black54),
                      Container(
                        color: Colors.black.withValues(alpha: 0.22),
                      ),
                      Center(
                        child: Container(
                          width: 58,
                          height: 40,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF0000),
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.45),
                                blurRadius: 10,
                              ),
                            ],
                          ),
                          child: const Icon(Icons.play_arrow_rounded,
                              color: Colors.white, size: 30),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Text(
                    item.title,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                      fontSize: 14.5,
                      height: 1.3,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  timeStr,
                  style: GoogleFonts.inter(color: Colors.white38, fontSize: 10),
                ),
              ],
            ),
            if (item.guideText.isNotEmpty) ...[
              const SizedBox(height: 6),
              Text(
                item.guideText,
                style: GoogleFonts.inter(
                  color: Colors.white70,
                  fontSize: 12.5,
                  height: 1.4,
                ),
              ),
            ],
            if (item.actionLabel.isNotEmpty && item.actionRoute.isNotEmpty) ...[
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () => _handleTutorialAction(item.actionRoute),
                  icon: const Icon(Icons.play_circle_filled_rounded, size: 18),
                  label: Text(
                    item.actionLabel,
                    style: GoogleFonts.outfit(
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF10B981),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

/// ▶️ In-App YouTube Video Player Page using youtube_player_flutter
class TutorialYoutubePlayerPage extends StatefulWidget {
  final TutorialVideoItem item;
  final bool startInFullscreen;
  const TutorialYoutubePlayerPage({
    super.key,
    required this.item,
    this.startInFullscreen = false,
  });

  static Future<void> open(
    BuildContext context, {
    required TutorialVideoItem item,
    bool startInFullscreen = false,
  }) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TutorialYoutubePlayerPage(
          item: item,
          startInFullscreen: startInFullscreen,
        ),
      ),
    );
  }

  @override
  State<TutorialYoutubePlayerPage> createState() =>
      _TutorialYoutubePlayerPageState();
}

class _TutorialYoutubePlayerPageState extends State<TutorialYoutubePlayerPage> {
  YoutubePlayerController? _ytController;
  bool _didAutoEnterFullscreen = false;

  @override
  void initState() {
    super.initState();
    if (widget.startInFullscreen) {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
      SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    } else {
      SystemChrome.setPreferredOrientations([
        DeviceOrientation.portraitUp,
        DeviceOrientation.landscapeLeft,
        DeviceOrientation.landscapeRight,
      ]);
    }
    final vid = widget.item.videoId.isNotEmpty
        ? widget.item.videoId
        : (YoutubePlayer.convertUrlToId(widget.item.youtubeUrl) ?? '');
    if (vid.isNotEmpty) {
      _ytController = YoutubePlayerController(
        initialVideoId: vid,
        flags: const YoutubePlayerFlags(
          autoPlay: true,
          mute: false,
          enableCaption: true,
        ),
      );
      if (widget.startInFullscreen) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (mounted &&
              !_didAutoEnterFullscreen &&
              _ytController != null &&
              !_ytController!.value.isFullScreen) {
            _didAutoEnterFullscreen = true;
            _ytController!.toggleFullScreenMode();
          }
        });
      }
    }
  }

  @override
  void dispose() {
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    _ytController?.dispose();
    super.dispose();
  }

  Future<void> _openExternalYoutube() async {
    final uri = Uri.tryParse(widget.item.youtubeUrl);
    if (uri != null) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = _ytController;
    if (ctrl == null) {
      return Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: const Color(0xFF0F172A),
          foregroundColor: Colors.white,
          title: Text(widget.item.title),
        ),
        body: Center(
          child: ElevatedButton.icon(
            onPressed: _openExternalYoutube,
            icon: const Icon(Icons.play_arrow_rounded),
            label: const Text('Open Video'),
          ),
        ),
      );
    }

    return YoutubePlayerBuilder(
      onEnterFullScreen: () {
        SystemChrome.setPreferredOrientations([
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ]);
        SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
      },
      onExitFullScreen: () {
        SystemChrome.setPreferredOrientations([
          DeviceOrientation.portraitUp,
          DeviceOrientation.landscapeLeft,
          DeviceOrientation.landscapeRight,
        ]);
        SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
      },
      player: YoutubePlayer(
        controller: ctrl,
        showVideoProgressIndicator: true,
        progressIndicatorColor: const Color(0xFFFF0000),
        progressColors: const ProgressBarColors(
          playedColor: Color(0xFFFF0000),
          handleColor: Color(0xFFFFD700),
        ),
      ),
      builder: (context, player) {
        final isLandscape =
            MediaQuery.of(context).orientation == Orientation.landscape;
        if (isLandscape) {
          return Scaffold(
            backgroundColor: Colors.black,
            body: Stack(
              children: [
                Positioned.fill(
                  child: Center(child: player),
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: SafeArea(
                    child: IconButton(
                      onPressed: () {
                        if (ctrl.value.isFullScreen) {
                          ctrl.toggleFullScreenMode();
                        }
                        SystemChrome.setPreferredOrientations([
                          DeviceOrientation.portraitUp,
                          DeviceOrientation.landscapeLeft,
                          DeviceOrientation.landscapeRight,
                        ]);
                        SystemChrome.setEnabledSystemUIMode(
                            SystemUiMode.edgeToEdge);
                        Navigator.of(context).maybePop();
                      },
                      icon: const Icon(
                        Icons.arrow_back_ios_new_rounded,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }
        return Scaffold(
          backgroundColor: Colors.black,
          bottomNavigationBar: const SafeArea(
            top: false,
            child: PocketBannerAdWidget(margin: EdgeInsets.zero),
          ),
          appBar: AppBar(
            backgroundColor: const Color(0xFF0F172A),
            foregroundColor: Colors.white,
            title: Text(
              widget.item.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style:
                  GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 15),
            ),
            actions: [
              IconButton(
                tooltip: 'Open in YouTube App',
                icon: const Icon(Icons.open_in_new_rounded),
                onPressed: _openExternalYoutube,
              ),
            ],
          ),
          body: Column(
            children: [
              player,
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color:
                              const Color(0xFF10B981).withValues(alpha: 0.18),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          widget.item.categoryLabel,
                          style: GoogleFonts.outfit(
                            color: const Color(0xFF34D399),
                            fontWeight: FontWeight.w800,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        widget.item.title,
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 18,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Official PoketMates Tutorial',
                        style: GoogleFonts.inter(
                          color: Colors.white54,
                          fontSize: 12.5,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
