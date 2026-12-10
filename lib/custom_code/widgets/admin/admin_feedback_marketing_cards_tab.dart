import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:gal/gal.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/widgets/avatar/vector_avatar_config.dart';
import 'package:pocket_mates_app/custom_code/widgets/avatar/vector_avatar_widget.dart';
import 'package:share_plus/share_plus.dart';

/// Light-theme minimal Feedback Cards Grid & Detail Exporter (Square 1:1, Portrait 4:5, Story 9:16).
/// Excludes step_skip, voice_speak, and english_writing practice prompts; shows real user name & Vector Avatar.
class AdminFeedbackMarketingCardsTab extends StatefulWidget {
  const AdminFeedbackMarketingCardsTab({super.key});

  @override
  State<AdminFeedbackMarketingCardsTab> createState() =>
      _AdminFeedbackMarketingCardsTabState();
}

class _AdminFeedbackMarketingCardsTabState
    extends State<AdminFeedbackMarketingCardsTab> {
  final _supabase = SupaFlow.client;
  bool _isLoading = true;
  List<Map<String, dynamic>> _items = [];
  String _filter = 'all'; // all, 5star, day_completion, roadmap_idea
  String _search = '';

  static final RegExp _voiceUrlRegex =
      RegExp(r'\[VOICE_URL:(https?://[^\]]+)\]');

  static const Set<String> _excludedTypes = {
    'step_skip',
    'voice_speak',
    'english_writing',
  };

  static const List<String> _excludedSkipPhrases = [
    'boring',
    'too long',
    'already know',
    'skipped',
    'step_skip',
    'too hard',
    'not interested',
  ];

  @override
  void initState() {
    super.initState();
    _loadFeedbacks();
  }

  Future<void> _loadFeedbacks() async {
    setState(() => _isLoading = true);
    try {
      final res = await _supabase
          .from('app_feedback')
          .select('*')
          .order('created_at', ascending: false)
          .limit(250);

      final List<Map<String, dynamic>> cleaned = [];
      final Set<String> userIds = {};
      for (final row in (res as List)) {
        final map = Map<String, dynamic>.from(row as Map);
        final type = (map['feedback_type'] ?? '').toString().trim();
        if (_excludedTypes.contains(type)) continue;

        final rawText = (map['feedback_text'] ?? '').toString();
        final cleanText = rawText.replaceAll(_voiceUrlRegex, '').trim();
        if (cleanText.isEmpty || cleanText.length < 4) continue;
        final lower = cleanText.toLowerCase();
        if (_excludedSkipPhrases
            .any((p) => lower == p || lower.startsWith('skip:'))) {
          continue;
        }
        map['_clean_text'] = cleanText;
        final uid = map['user_id']?.toString().trim() ?? '';
        if (uid.isNotEmpty) userIds.add(uid);
        cleaned.add(map);
      }

      // Fetch real names + Vector Avatar configs from profile
      final Map<String, Map<String, dynamic>> profByUid = {};
      if (userIds.isNotEmpty) {
        try {
          final profRows = await _supabase
              .from('profile')
              .select('user_id, name, avatar_config')
              .inFilter('user_id', userIds.toList());
          for (final p in (profRows as List)) {
            final pm = Map<String, dynamic>.from(p as Map);
            final pid = pm['user_id']?.toString() ?? '';
            if (pid.isNotEmpty) profByUid[pid] = pm;
          }
        } catch (_) {}
      }

      for (final item in cleaned) {
        final uid = item['user_id']?.toString().trim() ?? '';
        final prof = profByUid[uid];
        if (prof != null) {
          final pName = prof['name']?.toString().trim() ?? '';
          if (pName.isNotEmpty) item['_display_name'] = pName;
          if (prof['avatar_config'] is Map) {
            item['_avatar_config'] =
                Map<String, dynamic>.from(prof['avatar_config'] as Map);
          }
        }
        item['_display_name'] ??=
            (item['user_name']?.toString().trim().isNotEmpty == true)
                ? item['user_name'].toString().trim()
                : 'PoketMates Learner';
      }

      if (mounted) {
        setState(() {
          _items = cleaned;
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint('AdminFeedbackMarketingCardsTab load error: $e');
      if (mounted) setState(() => _isLoading = false);
    }
  }

  List<Map<String, dynamic>> get _filteredItems {
    return _items.where((m) {
      final type = (m['feedback_type'] ?? '').toString();
      final rating = (m['rating'] as num?)?.toInt() ?? 0;
      if (_filter == '5star' && rating < 5) return false;
      if (_filter == 'day_completion' && type != 'day_completion') return false;
      if (_filter == 'roadmap_idea' &&
          type != 'roadmap_idea' &&
          type != 'feature_request' &&
          type != 'general') {
        return false;
      }
      if (_search.trim().isNotEmpty) {
        final q = _search.trim().toLowerCase();
        final text = (m['_clean_text'] ?? '').toString().toLowerCase();
        final name = (m['_display_name'] ?? '').toString().toLowerCase();
        if (!text.contains(q) && !name.contains(q)) return false;
      }
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final list = _filteredItems;
    return Column(
      children: [
        // Top Filter & Search Bar
        Container(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 8),
          color: const Color(0xFF0F172A),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                      decoration: InputDecoration(
                        hintText: 'Search learner feedback or name...',
                        hintStyle:
                            const TextStyle(color: Colors.white54, fontSize: 12),
                        prefixIcon: const Icon(Icons.search,
                            color: Colors.white54, size: 18),
                        isDense: true,
                        filled: true,
                        fillColor: const Color(0xFF1E293B),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(10),
                          borderSide: BorderSide.none,
                        ),
                      ),
                      onChanged: (v) => setState(() => _search = v),
                    ),
                  ),
                  const SizedBox(width: 8),
                  IconButton(
                    onPressed: _loadFeedbacks,
                    icon: const Icon(Icons.refresh_rounded,
                        color: Color(0xFFFACC15)),
                    tooltip: 'Refresh Feedbacks',
                  ),
                ],
              ),
              const SizedBox(height: 8),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _chip('All (${_items.length})', 'all'),
                    const SizedBox(width: 6),
                    _chip('5★ Rated', '5star'),
                    const SizedBox(width: 6),
                    _chip('Day Completion', 'day_completion'),
                    const SizedBox(width: 6),
                    _chip('Written Feedback', 'roadmap_idea'),
                  ],
                ),
              ),
            ],
          ),
        ),

        // 2-Column GridView (matching Design Tab)
        Expanded(
          child: _isLoading
              ? const Center(
                  child: CircularProgressIndicator(color: Color(0xFFFACC15)),
                )
              : list.isEmpty
                  ? const Center(
                      child: Text(
                        'No matching feedbacks found',
                        style: TextStyle(color: Colors.white54),
                      ),
                    )
                  : GridView.builder(
                      padding: const EdgeInsets.all(12),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 0.78,
                      ),
                      itemCount: list.length,
                      itemBuilder: (context, index) {
                        final item = list[index];
                        return _buildGridPreviewCard(item);
                      },
                    ),
        ),
      ],
    );
  }

  Widget _chip(String label, String value) {
    final selected = _filter == value;
    return GestureDetector(
      onTap: () => setState(() => _filter = value),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFFACC15) : const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.black : Colors.white70,
            fontSize: 11.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }

  Widget _buildGridPreviewCard(Map<String, dynamic> item) {
    final userName = (item['_display_name'] ?? 'PoketMates Learner').toString();
    final text = (item['_clean_text'] ?? '').toString();
    final rating = (item['rating'] as num?)?.toInt() ?? 0;
    final avatarMap = item['_avatar_config'] as Map<String, dynamic>?;
    final avatarCfg = avatarMap != null
        ? VectorAvatarConfig.fromJson(jsonEncode(avatarMap))
        : VectorAvatarConfig.defaultConfig;

    return GestureDetector(
      onTap: () {
        Navigator.of(context).push(
          MaterialPageRoute(
            builder: (_) => _FeedbackCardDetailExportPage(item: item),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFFFFFFFF), Color(0xFFFFFBEB)],
          ),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: const Color(0xFFFDE68A), width: 1.2),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.14),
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
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: Image.asset(
                    'assets/images/pocket_mates_logo.png',
                    width: 22,
                    height: 22,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    'PoketMates',
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF0F172A),
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Expanded(
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(9),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFE2E8F0)),
                ),
                child: Text(
                  '“$text”',
                  maxLines: 5,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    color: const Color(0xFF1E293B),
                    fontSize: 11,
                    height: 1.38,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Row(
              children: [
                ClipOval(
                  child: VectorAvatarWidget(
                    config: avatarCfg,
                    size: 24,
                    showAura: false,
                  ),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    userName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.poppins(
                      color: const Color(0xFF0F172A),
                      fontSize: 10.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                if (rating > 0)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.star_rounded,
                          color: Color(0xFFF59E0B), size: 13),
                      Text(
                        '$rating',
                        style: GoogleFonts.poppins(
                          color: const Color(0xFF92400E),
                          fontSize: 10,
                          fontWeight: FontWeight.w800,
                        ),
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
}

/// Detail & Export Page supporting Square (1:1), Portrait (4:5), and Story (9:16)
class _FeedbackCardDetailExportPage extends StatefulWidget {
  final Map<String, dynamic> item;
  const _FeedbackCardDetailExportPage({required this.item});

  @override
  State<_FeedbackCardDetailExportPage> createState() =>
      _FeedbackCardDetailExportPageState();
}

class _FeedbackCardDetailExportPageState
    extends State<_FeedbackCardDetailExportPage> {
  final GlobalKey _exportKey = GlobalKey();
  String _ratioMode = 'square'; // square (1:1), portrait (4:5), story (9:16)
  bool _isBusy = false;

  double get _aspectRatio {
    switch (_ratioMode) {
      case 'portrait':
        return 4 / 5;
      case 'story':
        return 9 / 16;
      default:
        return 1.0;
    }
  }

  Future<Uint8List?> _capturePng() async {
    final boundary =
        _exportKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return null;
    final image = await boundary.toImage(pixelRatio: 3.0);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    return byteData?.buffer.asUint8List();
  }

  Future<void> _saveToGallery() async {
    setState(() => _isBusy = true);
    try {
      final bytes = await _capturePng();
      if (bytes == null) return;
      await Gal.putImageBytes(
        bytes,
        name:
            'poketmates_${_ratioMode}_${DateTime.now().millisecondsSinceEpoch}',
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('✅ Saved $_ratioMode Feedback Card to Gallery!'),
            backgroundColor: const Color(0xFF10B981),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ Save failed: $e'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  Future<void> _shareToInstagram() async {
    setState(() => _isBusy = true);
    try {
      final bytes = await _capturePng();
      if (bytes == null) return;
      final dir = await getTemporaryDirectory();
      final file = File(
        '${dir.path}/poketmates_${_ratioMode}_${DateTime.now().millisecondsSinceEpoch}.png',
      );
      await file.writeAsBytes(bytes);
      await SharePlus.instance.share(
        ShareParams(
          files: [XFile(file.path)],
          text: 'Real learner feedback on PoketMates! 💛 @poketmates',
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('❌ Share failed: $e'),
            backgroundColor: Colors.redAccent,
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _isBusy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final userName = (item['_display_name'] ?? 'PoketMates Learner').toString();
    final text = (item['_clean_text'] ?? '').toString();
    final rating = (item['rating'] as num?)?.toInt() ?? 0;
    final dayNum = (item['day_number'] as num?)?.toInt();
    final avatarMap = item['_avatar_config'] as Map<String, dynamic>?;
    final avatarCfg = avatarMap != null
        ? VectorAvatarConfig.fromJson(jsonEncode(avatarMap))
        : VectorAvatarConfig.defaultConfig;

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0F172A),
        foregroundColor: Colors.white,
        title: Text(
          'Export Feedback Card',
          style: GoogleFonts.outfit(fontWeight: FontWeight.w800, fontSize: 16),
        ),
      ),
      body: Column(
        children: [
          // 3 Aspect Ratio Selector Pills: Square (1:1), Portrait (4:5), Story (9:16)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _ratioChip('Square 1:1', 'square'),
                const SizedBox(width: 8),
                _ratioChip('Portrait 4:5', 'portrait'),
                const SizedBox(width: 8),
                _ratioChip('Story 9:16', 'story'),
              ],
            ),
          ),

          // Live Preview
          Expanded(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(18),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 360),
                  child: RepaintBoundary(
                    key: _exportKey,
                    child: AspectRatio(
                      aspectRatio: _aspectRatio,
                      child: Container(
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            begin: Alignment.topLeft,
                            end: Alignment.bottomRight,
                            colors: [
                              Color(0xFFFFFFFF),
                              Color(0xFFFFFBEB),
                              Color(0xFFF8FAFC),
                            ],
                          ),
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: const Color(0xFFFDE68A),
                            width: 1.8,
                          ),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Top Logo Header
                            Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(10),
                                  child: Image.asset(
                                    'assets/images/pocket_mates_logo.png',
                                    width: 34,
                                    height: 34,
                                    fit: BoxFit.cover,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'PoketMates',
                                      style: GoogleFonts.poppins(
                                        color: const Color(0xFF0F172A),
                                        fontSize: 15,
                                        fontWeight: FontWeight.w800,
                                      ),
                                    ),
                                    Text(
                                      '@poketmates',
                                      style: GoogleFonts.poppins(
                                        color: const Color(0xFF64748B),
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                                const Spacer(),
                                if (dayNum != null && dayNum > 0)
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFFEF3C7),
                                      borderRadius: BorderRadius.circular(12),
                                      border: Border.all(
                                          color: const Color(0xFFF59E0B)),
                                    ),
                                    child: Text(
                                      'Day $dayNum',
                                      style: GoogleFonts.poppins(
                                        color: const Color(0xFF92400E),
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                              ],
                            ),

                            // Center Quote Card
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                border:
                                    Border.all(color: const Color(0xFFE2E8F0)),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    '“',
                                    style: GoogleFonts.playfairDisplay(
                                      color: const Color(0xFFF59E0B),
                                      fontSize: 28,
                                      height: 0.8,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    text,
                                    maxLines: _ratioMode == 'square' ? 5 : 8,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.poppins(
                                      color: const Color(0xFF1E293B),
                                      fontSize: 14,
                                      height: 1.48,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            // Bottom Learner Avatar + Name + Stars + Footer
                            Column(
                              children: [
                                Row(
                                  children: [
                                    ClipOval(
                                      child: VectorAvatarWidget(
                                        config: avatarCfg,
                                        size: 34,
                                        showAura: false,
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    Expanded(
                                      child: Text(
                                        userName,
                                        style: GoogleFonts.poppins(
                                          color: const Color(0xFF0F172A),
                                          fontSize: 13,
                                          fontWeight: FontWeight.w700,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                    if (rating > 0)
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: List.generate(
                                          rating.clamp(1, 5),
                                          (_) => const Icon(
                                            Icons.star_rounded,
                                            color: Color(0xFFF59E0B),
                                            size: 17,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                                const SizedBox(height: 10),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.only(top: 6),
                                  decoration: const BoxDecoration(
                                    border: Border(
                                      top: BorderSide(color: Color(0xFFE2E8F0)),
                                    ),
                                  ),
                                  child: Text(
                                    'English • Hindi • Arabic • German • PSC  |  Play Store & App Store',
                                    textAlign: TextAlign.center,
                                    style: GoogleFonts.poppins(
                                      color: const Color(0xFF475569),
                                      fontSize: 9,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Export Action Buttons
          SafeArea(
            top: false,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: _isBusy ? null : _saveToGallery,
                      icon: const Icon(Icons.download_rounded, size: 18),
                      label: const Text('Download PNG'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: const Color(0xFFFACC15),
                        side: const BorderSide(color: Color(0xFFFACC15)),
                        padding: const EdgeInsets.symmetric(vertical: 13),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: _isBusy ? null : _shareToInstagram,
                      icon: const Icon(Icons.share_rounded, size: 18),
                      label: const Text('Share to Instagram'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF10B981),
                        foregroundColor: Colors.black,
                        padding: const EdgeInsets.symmetric(vertical: 13),
                      ),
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

  Widget _ratioChip(String label, String mode) {
    final selected = _ratioMode == mode;
    return GestureDetector(
      onTap: () => setState(() => _ratioMode = mode),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFFACC15) : const Color(0xFF1E293B),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? Colors.black : Colors.white70,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
