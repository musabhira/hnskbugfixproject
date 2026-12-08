import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';

class TutorialVideoItem {
  final String id;
  final String title;
  final String youtubeUrl;
  final String videoId;
  final List<String> imageUrls;
  final String guideText;
  final String actionLabel;
  final String actionRoute;
  final String category; // 'all' | 'english' | 'psc' | 'german' | 'arabic'
  final String version; // e.g. '1.0.378' or 'v1.0'
  final DateTime createdAt;

  const TutorialVideoItem({
    required this.id,
    required this.title,
    required this.youtubeUrl,
    required this.videoId,
    this.imageUrls = const [],
    this.guideText = '',
    this.actionLabel = '',
    this.actionRoute = '',
    required this.category,
    this.version = '',
    required this.createdAt,
  });

  bool get isScreenshotTutorial =>
      imageUrls.isNotEmpty || (videoId.isEmpty && guideText.isNotEmpty);

  String get thumbnailUrl {
    if (videoId.isNotEmpty) {
      return 'https://img.youtube.com/vi/$videoId/hqdefault.jpg';
    }
    if (imageUrls.isNotEmpty) {
      return imageUrls.first;
    }
    return '';
  }

  String get categoryLabel {
    switch (category) {
      case 'english':
        return '🇬🇧 English';
      case 'psc':
        return '🏛️ Kerala PSC';
      case 'german':
        return '🇩🇪 German';
      case 'arabic':
        return '🇸🇦 Arabic';
      default:
        return '🌍 Public (All)';
    }
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'youtube_url': youtubeUrl,
        'video_id': videoId,
        if (imageUrls.isNotEmpty) 'image_urls': imageUrls,
        if (guideText.isNotEmpty) 'guide_text': guideText,
        if (actionLabel.isNotEmpty) 'action_label': actionLabel,
        if (actionRoute.isNotEmpty) 'action_route': actionRoute,
        'category': category,
        'version': version,
        'created_at': createdAt.toIso8601String(),
      };

  factory TutorialVideoItem.fromJson(Map<String, dynamic> m) {
    final url = (m['youtube_url'] ?? '').toString();
    final vid = (m['video_id'] ?? '').toString().isNotEmpty
        ? (m['video_id'] ?? '').toString()
        : PocketTutorialService.extractYoutubeVideoId(url);
    final rawImages = m['image_urls'];
    final imgs = rawImages is List
        ? rawImages
            .map((e) => e.toString().trim())
            .where((e) => e.isNotEmpty)
            .toList()
        : <String>[];
    return TutorialVideoItem(
      id: (m['id'] ?? '').toString(),
      title: (m['title'] ?? 'Tutorial Video').toString(),
      youtubeUrl: url,
      videoId: vid,
      imageUrls: imgs,
      guideText: (m['guide_text'] ?? '').toString(),
      actionLabel: (m['action_label'] ?? '').toString(),
      actionRoute: (m['action_route'] ?? '').toString(),
      category: (m['category'] ?? 'all').toString().toLowerCase(),
      version: (m['version'] ?? '').toString(),
      createdAt: DateTime.tryParse((m['created_at'] ?? '').toString()) ??
          DateTime.now(),
    );
  }
}

/// 🎓 Official Tutorial Channel Service (mirrors PocketPresidentService)
/// - Pinned verified chat tile (`Tutorial`)
/// - Category-targeted (`all`, `english`, `psc`, `german`, `arabic`)
/// - 24-hour Tutorial Vibes in StatusDisplayWidget
class PocketTutorialService {
  PocketTutorialService._();

  static const String tutorialId = 'official_tutorial_channel';
  static const String tutorialName = 'Tutorial';
  static const String tutorialAvatarUrl =
      'https://cdn-icons-png.flaticon.com/512/3135/3135755.png';
  static const String _cacheKey = 'pm_official_tutorials_cache_v1';
  static const String _contentType = 'course';

  static bool isTutorialId(String? id) => id != null && id.trim() == tutorialId;

  static String extractYoutubeVideoId(String url) {
    final trimmed = url.trim();
    if (trimmed.isEmpty) return '';
    final uri = Uri.tryParse(trimmed);
    if (uri == null) return '';

    if (uri.host.contains('youtu.be') && uri.pathSegments.isNotEmpty) {
      return uri.pathSegments.first;
    }
    if (uri.queryParameters.containsKey('v')) {
      return uri.queryParameters['v'] ?? '';
    }
    final segs = uri.pathSegments;
    for (final marker in const ['shorts', 'embed', 'live', 'v']) {
      final idx = segs.indexOf(marker);
      if (idx != -1 && idx + 1 < segs.length) {
        return segs[idx + 1];
      }
    }
    return '';
  }

  /// 📚 Built-in minimal Step-by-Step Docs per learning track (no video recording needed)
  static List<TutorialVideoItem> getBuiltInDocsForTrack(String track) {
    final now = DateTime.now();
    switch (track.toLowerCase()) {
      case PocketLearningTrackService.trackHindi:
        return [
          TutorialVideoItem(
            id: 'doc_hindi_1',
            title: '🇮🇳 Step 1: Start Hindi 21-Day Target',
            youtubeUrl: '',
            videoId: '',
            guideText:
                '1️⃣ Tap the Target tab (center icon at the bottom)\n2️⃣ Start Day 1 Hindi Varnamala (अ–ज्ञ) Balloon & Mic game\n3️⃣ Unlock all 21 Secret Codes day by day!',
            actionLabel: '🎯 Open Hindi Target (Day 1)',
            actionRoute: 'target_hindi',
            category: PocketLearningTrackService.trackHindi,
            createdAt: now,
          ),
          TutorialVideoItem(
            id: 'doc_hindi_2',
            title: '👥 Step 2: Join Hindi Hub Community',
            youtubeUrl: '',
            videoId: '',
            guideText:
                '1️⃣ Open Community Hub (👥 tab) to chat in Hindi Hub\n2️⃣ Practice daily Secret Codes with fellow Hindi learners!',
            actionLabel: '👥 Open Hindi Hub',
            actionRoute: 'hub_hindi',
            category: PocketLearningTrackService.trackHindi,
            createdAt: now.subtract(const Duration(seconds: 1)),
          ),
        ];
      case PocketLearningTrackService.trackArabic:
        return [
          TutorialVideoItem(
            id: 'doc_arabic_1',
            title: '🇸🇦 Step 1: Start Arabic 90-Day Target',
            youtubeUrl: '',
            videoId: '',
            guideText:
                '1️⃣ Tap the Target tab (center icon at the bottom)\n2️⃣ Tap Day 1 to learn Arabic words & phrases\n3️⃣ Tap "Play the Game" to complete your daily mission!',
            actionLabel: '🎯 Open Arabic Target (Day 1)',
            actionRoute: 'target_arabic',
            category: PocketLearningTrackService.trackArabic,
            createdAt: now,
          ),
          TutorialVideoItem(
            id: 'doc_arabic_2',
            title: '👥 Step 2: Arabic Hub & Live Audio Call',
            youtubeUrl: '',
            videoId: '',
            guideText:
                '1️⃣ Open Community Hub (👥 tab) to chat in Arabic Hub\n2️⃣ Tap 🎲 Random → 🎙️ Random Audio Call for free live speaking practice',
            actionLabel: '👥 Open Arabic Hub',
            actionRoute: 'hub_arabic',
            category: PocketLearningTrackService.trackArabic,
            createdAt: now.subtract(const Duration(seconds: 1)),
          ),
        ];
      case PocketLearningTrackService.trackGerman:
        return [
          TutorialVideoItem(
            id: 'doc_german_1',
            title: '🇩🇪 Step 1: Start German A1–C1 Target',
            youtubeUrl: '',
            videoId: '',
            guideText:
                '1️⃣ Tap the Target tab (center icon at the bottom)\n2️⃣ Tap Day 1 to study German lessons\n3️⃣ Tap "Play the Game" to earn XP & level up!',
            actionLabel: '🎯 Open German Target (Day 1)',
            actionRoute: 'target_german',
            category: PocketLearningTrackService.trackGerman,
            createdAt: now,
          ),
          TutorialVideoItem(
            id: 'doc_german_2',
            title: '👥 Step 2: German Hub & Speaking Practice',
            youtubeUrl: '',
            videoId: '',
            guideText:
                '1️⃣ Open Community Hub (👥 tab) to join German Hub\n2️⃣ Tap 🎲 Random → 🎙️ Random Audio Call to practice speaking live!',
            actionLabel: '👥 Open German Hub',
            actionRoute: 'hub_german',
            category: PocketLearningTrackService.trackGerman,
            createdAt: now.subtract(const Duration(seconds: 1)),
          ),
        ];
      case PocketLearningTrackService.trackPsc:
        return [
          TutorialVideoItem(
            id: 'doc_psc_1',
            title: '🏛️ Step 1: Start Kerala PSC 90-Day Prep',
            youtubeUrl: '',
            videoId: '',
            guideText:
                '1️⃣ Tap the Target tab (center icon at the bottom)\n2️⃣ Tap Day 1 for daily PSC topics & mock games\n3️⃣ Complete daily challenges to climb the Global Rank!',
            actionLabel: '🎯 Open PSC Target (Day 1)',
            actionRoute: 'target_psc',
            category: PocketLearningTrackService.trackPsc,
            createdAt: now,
          ),
          TutorialVideoItem(
            id: 'doc_psc_2',
            title: '👥 Step 2: PSC Aspirants Hub',
            youtubeUrl: '',
            videoId: '',
            guideText:
                '1️⃣ Open Community Hub (👥 tab) to join PSC Hub\n2️⃣ Discuss PYQs & daily study notes with fellow aspirants',
            actionLabel: '👥 Open PSC Hub',
            actionRoute: 'hub_psc',
            category: PocketLearningTrackService.trackPsc,
            createdAt: now.subtract(const Duration(seconds: 1)),
          ),
        ];
      default:
        return [
          TutorialVideoItem(
            id: 'doc_english_1',
            title: '🇬🇧 Step 1: Start English Target & Play Day 1',
            youtubeUrl: '',
            videoId: '',
            guideText:
                '1️⃣ Tap the Target tab (center icon at the bottom)\n2️⃣ Tap Day 1 to learn daily English phrases\n3️⃣ Tap "Play the Game" to earn XP & keep your streak!',
            actionLabel: '🎯 Open English Target (Day 1)',
            actionRoute: 'target_english',
            category: PocketLearningTrackService.trackEnglish,
            createdAt: now,
          ),
          TutorialVideoItem(
            id: 'doc_english_3',
            title: '👥 Step 2: English Hub & Language Switch',
            youtubeUrl: '',
            videoId: '',
            guideText:
                '1️⃣ Chat & clear doubts in English Hub (400 learners per room)\n2️⃣ Switch between English, Arabic, German & PSC anytime using the language pills above!',
            actionLabel: '👥 Open English Hub',
            actionRoute: 'hub_english',
            category: PocketLearningTrackService.trackEnglish,
            createdAt: now.subtract(const Duration(seconds: 2)),
          ),
        ];
    }
  }

  static Future<List<TutorialVideoItem>> fetchTutorials({
    bool adminAll = false,
  }) async {
    final List<TutorialVideoItem> items = [];
    bool fetchedFromServer = false;

    try {
      final res = await SupaFlow.client
          .from('reports')
          .select('id, content_id, description, additional_info, created_at, status')
          .eq('content_type', _contentType)
          .or('status.is.null,status.neq.dismissed')
          .order('created_at', ascending: false)
          .limit(100);

      fetchedFromServer = true;
      for (final row in res) {
        final cid = (row['content_id'] ?? '').toString();
        if (cid.isNotEmpty &&
            !cid.startsWith('tut_') &&
            !cid.startsWith('guide_') &&
            !cid.startsWith('video_')) {
          continue;
        }
        final rawInfo = row['additional_info']?.toString() ?? '';
        if (rawInfo.isNotEmpty) {
          try {
            final map = Map<String, dynamic>.from(jsonDecode(rawInfo) as Map);
            map['id'] ??=
                row['content_id']?.toString() ?? row['id']?.toString();
            map['created_at'] ??= row['created_at']?.toString();
            items.add(TutorialVideoItem.fromJson(map));
          } catch (_) {}
        }
      }

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(
        _cacheKey,
        jsonEncode(items.map((e) => e.toJson()).toList()),
      );
    } catch (e) {
      debugPrint('PocketTutorialService fetch error: $e');
    }

    if (!fetchedFromServer && items.isEmpty) {
      try {
        final prefs = await SharedPreferences.getInstance();
        final cached = prefs.getString(_cacheKey);
        if (cached != null && cached.isNotEmpty) {
          final rawList = jsonDecode(cached) as List<dynamic>;
          for (final e in rawList.whereType<Map>()) {
            items.add(TutorialVideoItem.fromJson(Map<String, dynamic>.from(e)));
          }
        }
      } catch (_) {}
    }

    items.sort((a, b) => b.createdAt.compareTo(a.createdAt));

    if (adminAll) return items;

    final activeTrack = PocketLearningTrackService.currentTrack;
    return items
        .where((t) => t.category == 'all' || t.category == activeTrack)
        .toList();
  }

  static Future<bool> publishScreenshotTutorial({
    required String title,
    required List<String> imageUrls,
    String guideText = '',
    String actionLabel = '',
    String actionRoute = '',
    required String category,
    String version = '',
  }) async {
    if (title.trim().isEmpty || imageUrls.isEmpty) return false;

    final now = DateTime.now();
    final item = TutorialVideoItem(
      id: 'guide_${now.millisecondsSinceEpoch}',
      title: title.trim(),
      youtubeUrl: '',
      videoId: '',
      imageUrls: imageUrls,
      guideText: guideText.trim(),
      actionLabel: actionLabel.trim(),
      actionRoute: actionRoute.trim(),
      category: category.toLowerCase().trim(),
      version: version.trim(),
      createdAt: now,
    );

    try {
      final uid = SupaFlow.client.auth.currentUser?.id;
      await SupaFlow.client.from('reports').insert({
        if (uid != null && uid.isNotEmpty) 'reporter_id': uid,
        'content_type': _contentType,
        'content_id': item.id,
        'report_type': 'other',
        'description': item.title,
        'additional_info': jsonEncode(item.toJson()),
        'status': 'resolved',
        'created_at': now.toIso8601String(),
      });
    } catch (e) {
      debugPrint('PocketTutorialService screenshot publish error: $e');
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final existing = await fetchTutorials(adminAll: true);
      final merged = [
        item,
        ...existing.where((e) => e.id != item.id),
      ];
      await prefs.setString(
        _cacheKey,
        jsonEncode(merged.map((e) => e.toJson()).toList()),
      );
    } catch (_) {}

    return true;
  }

  static Future<bool> publishTutorial({
    required String title,
    required String youtubeUrl,
    required String category,
    String version = '',
  }) async {
    final videoId = extractYoutubeVideoId(youtubeUrl);
    if (videoId.isEmpty) return false;

    final now = DateTime.now();
    final item = TutorialVideoItem(
      id: 'guide_${now.millisecondsSinceEpoch}',
      title: title.trim(),
      youtubeUrl: youtubeUrl.trim(),
      videoId: videoId,
      category: category.toLowerCase().trim(),
      version: version.trim(),
      createdAt: now,
    );

    bool savedToServer = false;
    try {
      final uid = SupaFlow.client.auth.currentUser?.id;
      await SupaFlow.client.from('reports').insert({
        if (uid != null && uid.isNotEmpty) 'reporter_id': uid,
        'content_type': _contentType,
        'content_id': item.id,
        'report_type': 'other',
        'description': item.title,
        'additional_info': jsonEncode(item.toJson()),
        'status': 'resolved',
        'created_at': now.toIso8601String(),
      });
      savedToServer = true;
    } catch (e) {
      debugPrint('PocketTutorialService publish Supabase error: $e');
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final existing = await fetchTutorials(adminAll: true);
      final merged = [
        item,
        ...existing.where((e) => e.id != item.id),
      ];
      await prefs.setString(
        _cacheKey,
        jsonEncode(merged.map((e) => e.toJson()).toList()),
      );
    } catch (_) {}

    return savedToServer;
  }

  static Future<void> deleteTutorial(String id) async {
    try {
      await SupaFlow.client
          .from('reports')
          .update({'status': 'dismissed'})
          .eq('content_type', _contentType)
          .eq('content_id', id);
    } catch (e) {
      debugPrint('PocketTutorialService delete error: $e');
    }

    try {
      final prefs = await SharedPreferences.getInstance();
      final cached = prefs.getString(_cacheKey);
      if (cached != null && cached.isNotEmpty) {
        final rawList = jsonDecode(cached) as List<dynamic>;
        final filtered = rawList
            .whereType<Map>()
            .where((e) => e['id']?.toString() != id)
            .toList();
        await prefs.setString(_cacheKey, jsonEncode(filtered));
      }
    } catch (_) {}
  }

  /// Returns preview text & timestamp for the pinned Tutorial Chat Tile.
  static Future<Map<String, dynamic>> getLastTutorialMessage() async {
    final list = await fetchTutorials(adminAll: false);
    if (list.isEmpty) {
      return {
        'message_text': '🎓 Watch official step-by-step video tutorials',
        'created_at': DateTime.now(),
        'unread_count': 0,
      };
    }
    final latest = list.first;
    return {
      'message_text': '▶️ ${latest.title}',
      'created_at': latest.createdAt,
      'unread_count': 1,
    };
  }

  /// Returns ONLY the latest active 20-hour Tutorial Vibe for the user's category + Public ('all').
  static Future<List<Map<String, dynamic>>> getActiveTutorialVibes() async {
    final list = await fetchTutorials(adminAll: false);
    final now = DateTime.now();
    final active20h = list
        .where((t) =>
            t.videoId.isNotEmpty &&
            !t.isScreenshotTutorial &&
            now.difference(t.createdAt).inHours < 20)
        .take(1)
        .toList();

    return active20h.map((t) {
      final expiresAt = t.createdAt.add(const Duration(hours: 20));
      return {
        'id': 'vibe_${t.id}',
        'user_id': tutorialId,
        'profile_id': tutorialId,
        'media_type': 'youtube_tutorial',
        'media_url': t.thumbnailUrl,
        'youtube_url': t.youtubeUrl,
        'video_id': t.videoId,
        'caption': t.title,
        'category_label': t.categoryLabel,
        'duration': 12,
        'created_at': t.createdAt.toIso8601String(),
        'expires_at': expiresAt.toIso8601String(),
        'is_active': true,
        'is_tutorial': true,
        'profile': {
          'id': tutorialId,
          'name': tutorialName,
          'profile_image_url': tutorialAvatarUrl,
          'is_tutorial': true,
          'golden_tick': true,
        },
      };
    }).toList();
  }
}
