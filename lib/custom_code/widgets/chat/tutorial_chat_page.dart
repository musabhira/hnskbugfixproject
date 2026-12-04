import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';

import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_tutorial_service.dart';

/// 👩‍🏫 Minimal Teacher Character Avatar for Official Tutorial Channel & Vibes
class TeacherAvatarWidget extends StatelessWidget {
  final double size;
  const TeacherAvatarWidget({super.key, this.size = 48});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const LinearGradient(
          colors: [Color(0xFF065F46), Color(0xFF10B981)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        border: Border.all(color: const Color(0xFFFFD700), width: 1.6),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Icon(
            Icons.school_rounded,
            color: const Color(0xFFFFD700),
            size: size * 0.54,
          ),
          Positioned(
            bottom: size * 0.10,
            right: size * 0.10,
            child: Container(
              width: size * 0.30,
              height: size * 0.30,
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                shape: BoxShape.circle,
                border: Border.all(color: const Color(0xFFFFD700), width: 1),
              ),
              child: Icon(
                Icons.play_arrow_rounded,
                color: Colors.white,
                size: size * 0.20,
              ),
            ),
          ),
        ],
      ),
    );
  }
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

class _TutorialChatPageState extends State<TutorialChatPage> {
  bool _loading = true;
  List<TutorialVideoItem> _items = const [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final list = await PocketTutorialService.fetchTutorials(adminAll: false);
    if (!mounted) return;
    setState(() {
      _items = list.reversed.toList(); // Oldest top -> newest bottom like WhatsApp
      _loading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final activeTrack = PocketLearningTrackService.shortTrackTag;
    return Scaffold(
      backgroundColor: const Color(0xFF0B141A),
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
                    'Official Video Guides • Public + $activeTrack',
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
      ),
      body: _loading
          ? const Center(
              child: CircularProgressIndicator(color: Color(0xFF10B981)),
            )
          : _items.isEmpty
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('🎬', style: TextStyle(fontSize: 48)),
                        const SizedBox(height: 12),
                        Text(
                          'No tutorial videos yet for $activeTrack',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'New YouTube tutorials posted for your category or Public will appear right here as chat messages.',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.inter(
                            color: Colors.white60,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : ListView.builder(
                  padding: const EdgeInsets.fromLTRB(12, 14, 12, 24),
                  itemCount: _items.length,
                  itemBuilder: (context, i) => _buildBubble(_items[i]),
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
            Row(
              children: [
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981).withValues(alpha: 0.16),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text(
                    item.categoryLabel,
                    style: GoogleFonts.outfit(
                      color: const Color(0xFF34D399),
                      fontSize: 10.5,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                const Spacer(),
                Text(
                  timeStr,
                  style: GoogleFonts.inter(color: Colors.white38, fontSize: 10),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // Embedded YouTube Video Frame Preview
            GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                TutorialYoutubePlayerPage.open(context, item: item);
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
            Text(
              item.title,
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 14.5,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Tap video to watch inside PoketMates',
              style: GoogleFonts.inter(
                color: const Color(0xFF34D399),
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// ▶️ In-App YouTube Video Player Page using WebView
class TutorialYoutubePlayerPage extends StatefulWidget {
  final TutorialVideoItem item;
  const TutorialYoutubePlayerPage({super.key, required this.item});

  static Future<void> open(
    BuildContext context, {
    required TutorialVideoItem item,
  }) {
    return Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => TutorialYoutubePlayerPage(item: item)),
    );
  }

  @override
  State<TutorialYoutubePlayerPage> createState() =>
      _TutorialYoutubePlayerPageState();
}

class _TutorialYoutubePlayerPageState extends State<TutorialYoutubePlayerPage> {
  WebViewController? _controller;

  bool get _supportsInlineWebView =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  @override
  void initState() {
    super.initState();
    if (_supportsInlineWebView) {
      final embedUrl =
          'https://www.youtube.com/embed/${widget.item.videoId}?autoplay=1&playsinline=1&rel=0';
      _controller = WebViewController()
        ..setJavaScriptMode(JavaScriptMode.unrestricted)
        ..setBackgroundColor(Colors.black)
        ..loadRequest(Uri.parse(embedUrl));
    }
  }

  Future<void> _openExternalYoutube() async {
    final uri = Uri.tryParse(widget.item.youtubeUrl);
    if (uri != null) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
        title: Text(
          widget.item.title,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 15),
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
          AspectRatio(
            aspectRatio: 16 / 9,
            child: _controller != null
                ? WebViewWidget(controller: _controller!)
                : GestureDetector(
                    onTap: _openExternalYoutube,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        if (widget.item.thumbnailUrl.isNotEmpty)
                          CachedNetworkImage(
                            imageUrl: widget.item.thumbnailUrl,
                            fit: BoxFit.cover,
                          )
                        else
                          Container(color: const Color(0xFF111827)),
                        Container(color: Colors.black38),
                        Center(
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                width: 68,
                                height: 46,
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFF0000),
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                child: const Icon(Icons.play_arrow_rounded,
                                    color: Colors.white, size: 36),
                              ),
                              const SizedBox(height: 10),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 6),
                                decoration: BoxDecoration(
                                  color: Colors.black87,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  'Tap to Watch on YouTube',
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF10B981).withValues(alpha: 0.18),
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
                    'Official PoketMates Tutorial • Hosted on YouTube',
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
  }
}
