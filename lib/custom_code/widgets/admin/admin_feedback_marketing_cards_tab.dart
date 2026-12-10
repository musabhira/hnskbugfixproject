import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:gal/gal.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:share_plus/share_plus.dart';

/// Light-theme minimal Story-style Feedback Cards tab for Instagram & Marketing.
/// Excludes skip-reason / boring feedbacks and exports high-res PNG cards with the PoketMates logo.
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
  String _filter = 'all'; // all, 5star, day_completion, roadmap_idea, voice_speak
  String _search = '';
  final Map<String, GlobalKey> _cardKeys = {};

  static final RegExp _voiceUrlRegex =
      RegExp(r'\[VOICE_URL:(https?://[^\]]+)\]');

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
          .neq('feedback_type', 'step_skip')
          .order('created_at', ascending: false)
          .limit(250);

      final List<Map<String, dynamic>> cleaned = [];
      for (final row in (res as List)) {
        final map = Map<String, dynamic>.from(row as Map);
        final rawText = (map['feedback_text'] ?? '').toString();
        final cleanText = rawText.replaceAll(_voiceUrlRegex, '').trim();
        if (cleanText.isEmpty || cleanText.length < 4) continue;
        final lower = cleanText.toLowerCase();
        if (_excludedSkipPhrases.any((p) => lower == p || lower.startsWith('skip:'))) {
          continue;
        }
        map['_clean_text'] = cleanText;
        cleaned.add(map);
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
          type != 'english_writing') {
        return false;
      }
      if (_filter == 'voice_speak' && type != 'voice_speak') return false;
      if (_search.trim().isNotEmpty) {
        final q = _search.trim().toLowerCase();
        final text = (m['_clean_text'] ?? '').toString().toLowerCase();
        final name = (m['user_name'] ?? '').toString().toLowerCase();
        if (!text.contains(q) && !name.contains(q)) return false;
      }
      return true;
    }).toList();
  }

  Future<Uint8List?> _captureCardPng(String id) async {
    final key = _cardKeys[id];
    final boundary =
        key?.currentContext?.findRenderObject() as RenderRepaintBoundary?;
    if (boundary == null) return null;
    final image = await boundary.toImage(pixelRatio: 3.0);
    final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
    return byteData?.buffer.asUint8List();
  }

  Future<void> _saveToGallery(String id) async {
    try {
      final bytes = await _captureCardPng(id);
      if (bytes == null) return;
      await Gal.putImageBytes(
        bytes,
        name: 'poketmates_feedback_${DateTime.now().millisecondsSinceEpoch}',
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('✅ Saved Feedback Story Card to Gallery!'),
            backgroundColor: Color(0xFF10B981),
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
    }
  }

  Future<void> _shareCard(String id) async {
    try {
      final bytes = await _captureCardPng(id);
      if (bytes == null) return;
      final dir = await getTemporaryDirectory();
      final file = File(
        '${dir.path}/poketmates_feedback_${DateTime.now().millisecondsSinceEpoch}.png',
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
    }
  }

  @override
  Widget build(BuildContext context) {
    final list = _filteredItems;
    return Column(
      children: [
        // Top Controls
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
                    const SizedBox(width: 6),
                    _chip('Speaking / Voice', 'voice_speak'),
                  ],
                ),
              ),
            ],
          ),
        ),

        // Cards List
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
                  : ListView.builder(
                      padding: const EdgeInsets.all(14),
                      itemCount: list.length,
                      itemBuilder: (context, index) {
                        final item = list[index];
                        final id = (item['id'] ?? index).toString();
                        final key = _cardKeys.putIfAbsent(id, () => GlobalKey());
                        return _buildLightStoryCardBlock(item, id, key);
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

  Widget _buildLightStoryCardBlock(
    Map<String, dynamic> item,
    String id,
    GlobalKey boundaryKey,
  ) {
    final userName = (item['user_name']?.toString().trim().isNotEmpty == true)
        ? item['user_name'].toString().trim()
        : 'PoketMates Learner';
    final text = (item['_clean_text'] ?? '').toString();
    final rating = (item['rating'] as num?)?.toInt() ?? 0;
    final dayNum = (item['day_number'] as num?)?.toInt();
    final type = (item['feedback_type'] ?? '').toString();

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      child: Column(
        children: [
          // Light-theme Minimal Story Card
          RepaintBoundary(
            key: boundaryKey,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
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
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: const Color(0xFFFDE68A),
                  width: 1.5,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.14),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Brand Header with PoketMates Logo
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
                              fontSize: 14.5,
                              fontWeight: FontWeight.w800,
                              height: 1.1,
                            ),
                          ),
                          Text(
                            '@poketmates • Learner Story',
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
                              horizontal: 9, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFEF3C7),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: const Color(0xFFF59E0B)),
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
                  const SizedBox(height: 16),

                  // Quote Mark + Feedback Text
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFE2E8F0)),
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
                        const SizedBox(height: 4),
                        Text(
                          text,
                          style: GoogleFonts.poppins(
                            color: const Color(0xFF1E293B),
                            fontSize: 14,
                            height: 1.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Learner Attribution + Rating (only when rated > 0)
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 15,
                        backgroundColor: const Color(0xFFFEF08A),
                        child: Text(
                          userName[0].toUpperCase(),
                          style: GoogleFonts.poppins(
                            color: const Color(0xFF854D0E),
                            fontWeight: FontWeight.w800,
                            fontSize: 13,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              userName,
                              style: GoogleFonts.poppins(
                                color: const Color(0xFF0F172A),
                                fontSize: 12.5,
                                fontWeight: FontWeight.w700,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              type.replaceAll('_', ' ').toUpperCase(),
                              style: GoogleFonts.poppins(
                                color: const Color(0xFF64748B),
                                fontSize: 9.5,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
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
                              size: 16,
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    decoration: const BoxDecoration(
                      border: Border(
                        top: BorderSide(color: Color(0xFFE2E8F0)),
                      ),
                    ),
                    child: Text(
                      'English • Hindi • Arabic • German • PSC  |  Available on Play Store & App Store',
                      textAlign: TextAlign.center,
                      style: GoogleFonts.poppins(
                        color: const Color(0xFF475569),
                        fontSize: 9.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),

          // Action Row: Save PNG & Share to Instagram
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () => _saveToGallery(id),
                  icon: const Icon(Icons.download_rounded, size: 16),
                  label: const Text('Save PNG'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFFFACC15),
                    side: const BorderSide(color: Color(0xFFFACC15)),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _shareCard(id),
                  icon: const Icon(Icons.share_rounded, size: 16),
                  label: const Text('Share to IG'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF10B981),
                    foregroundColor: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
