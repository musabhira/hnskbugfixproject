import 'package:pocket_mates_app/custom_code/services/pocket_robot_service.dart';
import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../../services/pocket_game_audio_service.dart';
import '../../services/pocket_language_service.dart';
import '../../services/pocket_learning_track_service.dart';
import '../../services/pocket_mate_service.dart';
import '../../services/pocket_trophy_service.dart';
import '../learning_60day/pocket_fortress_defense_service.dart';
import '../../services/pocket_admob_service.dart';
import '../../services/pocket_meta_ads_service.dart';

import '../../services/pocket_kids_service.dart';
import '../kids/pocket_kids_robots_data.dart';
import '../avatar/vector_avatar_config.dart';
import '../avatar/vector_avatar_widget.dart';
import '../learning_60day/flame_english_house_game.dart';
import '../learning_60day/pocket_citadel_attack_page.dart';
import '../learning_60day/pocket_score_level_engine.dart';
import '../learning_60day/pocket_audio_learning_library.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import '../learning_60day/pocket_world_street_page.dart';
import '../../services/pocket_president_service.dart';
import '../../services/pocket_president_poster_service.dart';
import '../../services/luxury_home_service.dart';
import '../learning_60day/painters/luxury_home_painter.dart';
import '../learning_60day/painters/poket_mates_office_painter.dart';
import '../president/president_top10_vibe_cards.dart';
import 'pocket_reel_showcase.dart';
import 'pocket_feed_vibe_share_sheet.dart';
import 'pocket_reels_game_engine.dart';
import 'pocket_reels_content_engine.dart';
import '../report_dailoge.dart';
import '../subscription_page.dart';

/// Item type for the Reels Feed: Homestead, Interactive Mini-Game, Public Vibe, Story, Interview, Speak Challenge, Vocab, Educational Poster, or Native Ad
enum ReelItemType {
  home,
  game,
  vibe,
  story,
  interview,
  speakChallenge,
  vocabCard,
  presidentPoster,
  presidentTop10,
  ad,
  showcase
}

class ReelVibeItem {
  final String id;
  final String mediaUrl;
  final String mediaType;
  final String? caption;
  final int duration;

  const ReelVibeItem({
    required this.id,
    required this.mediaUrl,
    required this.mediaType,
    this.caption,
    this.duration = 10,
  });
}

class ReelVibeCard {
  final String id;
  final String userId;
  final String authorName;
  final String? authorAvatarUrl;
  final List<ReelVibeItem> stories;
  final int day;
  final bool isRobot;

  ReelVibeCard({
    required this.id,
    required this.userId,
    required this.authorName,
    this.authorAvatarUrl,
    List<ReelVibeItem>? stories,
    String? mediaUrl,
    String? mediaType,
    String? caption,
    int duration = 10,
    this.day = 1,
    this.isRobot = false,
  }) : stories = (stories != null && stories.isNotEmpty)
            ? stories
            : [
                if (mediaUrl != null && mediaUrl.isNotEmpty)
                  ReelVibeItem(
                    id: id,
                    mediaUrl: mediaUrl,
                    mediaType: mediaType ?? 'video',
                    caption: caption,
                    duration: duration,
                  )
              ];

  String get mediaUrl => stories.isNotEmpty ? stories.first.mediaUrl : '';
  String get mediaType =>
      stories.isNotEmpty ? stories.first.mediaType : 'video';
  String? get caption => stories.isNotEmpty ? stories.first.caption : null;
  int get duration => stories.isNotEmpty ? stories.first.duration : 10;
}

/// 🎵 Ambient BGM Track for Homes - Powered by PocketGameAudioService
class HomeMusicTracks {
  static List<PocketMusicTrack> get tracks => PocketGameAudioService.homeTracks;

  static PocketMusicTrack getTrackForHouse(String houseId) {
    return PocketGameAudioService.getTrackForHouse(houseId);
  }
}

class ReelFeedItem {
  final ReelItemType type;
  final PocketNeighbor? neighbor;
  final ReelGameCard? gameCard;
  final ReelVibeCard? vibeCard;
  final ReelStoryCard? storyCard;
  final ReelInterviewCard? interviewCard;
  final ReelSpeakChallengeCard? speakChallengeCard;
  final ReelVocabCard? vocabCard;
  final PresidentEducationalPoster? presidentPoster;
  final List<PresidentTop10Entry>? presidentTop10Entries;

  const ReelFeedItem.home(this.neighbor)
      : type = ReelItemType.home,
        gameCard = null,
        vibeCard = null,
        storyCard = null,
        interviewCard = null,
        speakChallengeCard = null,
        vocabCard = null,
        presidentPoster = null,
        presidentTop10Entries = null;

  const ReelFeedItem.game(this.gameCard)
      : type = ReelItemType.game,
        neighbor = null,
        vibeCard = null,
        storyCard = null,
        interviewCard = null,
        speakChallengeCard = null,
        vocabCard = null,
        presidentPoster = null,
        presidentTop10Entries = null;

  const ReelFeedItem.vibe(this.vibeCard)
      : type = ReelItemType.vibe,
        neighbor = null,
        gameCard = null,
        storyCard = null,
        interviewCard = null,
        speakChallengeCard = null,
        vocabCard = null,
        presidentPoster = null,
        presidentTop10Entries = null;

  const ReelFeedItem.story(this.storyCard)
      : type = ReelItemType.story,
        neighbor = null,
        gameCard = null,
        vibeCard = null,
        interviewCard = null,
        speakChallengeCard = null,
        vocabCard = null,
        presidentPoster = null,
        presidentTop10Entries = null;

  const ReelFeedItem.interview(this.interviewCard)
      : type = ReelItemType.interview,
        neighbor = null,
        gameCard = null,
        vibeCard = null,
        storyCard = null,
        speakChallengeCard = null,
        vocabCard = null,
        presidentPoster = null,
        presidentTop10Entries = null;

  const ReelFeedItem.speakChallenge(this.speakChallengeCard)
      : type = ReelItemType.speakChallenge,
        neighbor = null,
        gameCard = null,
        vibeCard = null,
        storyCard = null,
        interviewCard = null,
        vocabCard = null,
        presidentPoster = null,
        presidentTop10Entries = null;

  const ReelFeedItem.vocab(this.vocabCard)
      : type = ReelItemType.vocabCard,
        neighbor = null,
        gameCard = null,
        vibeCard = null,
        storyCard = null,
        interviewCard = null,
        speakChallengeCard = null,
        presidentPoster = null,
        presidentTop10Entries = null;

  const ReelFeedItem.presidentPoster(this.presidentPoster)
      : type = ReelItemType.presidentPoster,
        neighbor = null,
        gameCard = null,
        vibeCard = null,
        storyCard = null,
        interviewCard = null,
        speakChallengeCard = null,
        vocabCard = null,
        presidentTop10Entries = null;

  const ReelFeedItem.presidentTop10(this.presidentTop10Entries)
      : type = ReelItemType.presidentTop10,
        neighbor = null,
        gameCard = null,
        vibeCard = null,
        storyCard = null,
        interviewCard = null,
        speakChallengeCard = null,
        vocabCard = null,
        presidentPoster = null;

  const ReelFeedItem._showcase()
      : type = ReelItemType.showcase,
        neighbor = null,
        gameCard = null,
        vibeCard = null,
        storyCard = null,
        interviewCard = null,
        speakChallengeCard = null,
        vocabCard = null,
        presidentPoster = null,
        presidentTop10Entries = null;

  const ReelFeedItem.ad()
      : type = ReelItemType.ad,
        neighbor = null,
        gameCard = null,
        vibeCard = null,
        storyCard = null,
        interviewCard = null,
        speakChallengeCard = null,
        vocabCard = null,
        presidentPoster = null,
        presidentTop10Entries = null;
}

/// 🌍 Island / luxury-home / solar-system showcase slide in the Homes feed.
class ReelShowcaseFeedItem extends ReelFeedItem {
  final PocketReelShowcase card;
  const ReelShowcaseFeedItem(this.card) : super._showcase();
}

/// 🪐 Multi-Planetary & Island Atmosphere Engine for Homes Reels Feed
class _CosmicReelAtmosphere {
  final String id;
  final String planetCode;
  final String planetName;
  final String islandName;
  final String badgeTitle;
  final String badgeEmoji;
  final Color badgeColor;
  final Color badgeBorderColor;
  final List<Color> skyGradient;
  final List<Color> groundGradient;
  final Widget skyProps;

  const _CosmicReelAtmosphere({
    required this.id,
    required this.planetCode,
    required this.planetName,
    required this.islandName,
    required this.badgeTitle,
    required this.badgeEmoji,
    required this.badgeColor,
    required this.badgeBorderColor,
    required this.skyGradient,
    required this.groundGradient,
    required this.skyProps,
  });
}

final List<_CosmicReelAtmosphere> _kCosmicAtmospheres = [
  // 1. Earth Prime 🌍 (Day Meadow)
  const _CosmicReelAtmosphere(
    id: 'earth',
    planetCode: 'EP',
    planetName: 'Earth Prime 🌍',
    islandName: 'Genesis Valley 🏝️',
    badgeTitle: 'EARTH PRIME MEADOW',
    badgeEmoji: '🌍',
    badgeColor: Color(0xFFFEF08A),
    badgeBorderColor: Color(0xFFFDE047),
    skyGradient: [
      Color(0xFF38BDF8),
      Color(0xFF7DD3FC),
      Color(0xFF34D399),
      Color(0xFF15803D),
    ],
    groundGradient: [
      Color(0x5922C55E),
      Color(0xB316A34A),
      Color(0xFF14532D),
    ],
    skyProps: Row(
      children: [
        Text('☀️', style: TextStyle(fontSize: 24)),
        SizedBox(width: 14),
        Text('☁️', style: TextStyle(fontSize: 18)),
        SizedBox(width: 20),
        Text('🕊️', style: TextStyle(fontSize: 14)),
      ],
    ),
  ),

  // 2. Jupiter 🟠 (Storm Realm)
  const _CosmicReelAtmosphere(
    id: 'jupiter',
    planetCode: 'JUP',
    planetName: 'Jupiter 🟠',
    islandName: 'Red Spot Atoll 🌪️',
    badgeTitle: 'JUPITER STORM REALM',
    badgeEmoji: '⚡',
    badgeColor: Color(0xFFFDBA74),
    badgeBorderColor: Color(0xFFF97316),
    skyGradient: [
      Color(0xFF3B0764),
      Color(0xFF7C2D12),
      Color(0xFFEA580C),
      Color(0xFF9A3412),
    ],
    groundGradient: [
      Color(0x59F97316),
      Color(0xB3C2410C),
      Color(0xFF431407),
    ],
    skyProps: Row(
      children: [
        Text('⚡', style: TextStyle(fontSize: 22)),
        SizedBox(width: 10),
        Text('🟠', style: TextStyle(fontSize: 26)),
        SizedBox(width: 12),
        Text('🌪️', style: TextStyle(fontSize: 16)),
        SizedBox(width: 10),
        Text('🪐', style: TextStyle(fontSize: 14)),
      ],
    ),
  ),

  // 3. Mars 🔴 (Red Dunes Bastion)
  const _CosmicReelAtmosphere(
    id: 'mars',
    planetCode: 'MAR',
    planetName: 'Mars 🔴',
    islandName: 'Olympus Haven 🏜️',
    badgeTitle: 'MARS CANYON OASIS',
    badgeEmoji: '🔴',
    badgeColor: Color(0xFFFCA5A5),
    badgeBorderColor: Color(0xFFEF4444),
    skyGradient: [
      Color(0xFF450A0A),
      Color(0xFF991B1B),
      Color(0xFFDC2626),
      Color(0xFFB45309),
    ],
    groundGradient: [
      Color(0x59EF4444),
      Color(0xB3B91C1C),
      Color(0xFF7F1D1D),
    ],
    skyProps: Row(
      children: [
        Text('🔴', style: TextStyle(fontSize: 22)),
        SizedBox(width: 12),
        Text('🏜️', style: TextStyle(fontSize: 18)),
        SizedBox(width: 12),
        Text('🌪️', style: TextStyle(fontSize: 14)),
        SizedBox(width: 8),
        Text('☄️', style: TextStyle(fontSize: 12)),
      ],
    ),
  ),

  // 4. Tropical Archipelago Island 🏝️ (Crescent Lagoon)
  const _CosmicReelAtmosphere(
    id: 'island',
    planetCode: 'EP',
    planetName: 'Tropical Island 🏝️',
    islandName: 'Crescent Lagoon 🌴',
    badgeTitle: 'CORAL LAGOON ISLAND',
    badgeEmoji: '🏝️',
    badgeColor: Color(0xFF67E8F9),
    badgeBorderColor: Color(0xFF22D3EE),
    skyGradient: [
      Color(0xFF0284C7),
      Color(0xFF38BDF8),
      Color(0xFFF472B6),
      Color(0xFFFB923C),
    ],
    groundGradient: [
      Color(0x66FDE047),
      Color(0xB3D97706),
      Color(0xFF0D9488),
    ],
    skyProps: Row(
      children: [
        Text('☀️', style: TextStyle(fontSize: 22)),
        SizedBox(width: 8),
        Text('🌴', style: TextStyle(fontSize: 20)),
        SizedBox(width: 10),
        Text('⛵', style: TextStyle(fontSize: 16)),
        SizedBox(width: 10),
        Text('🌊', style: TextStyle(fontSize: 15)),
        SizedBox(width: 8),
        Text('🦜', style: TextStyle(fontSize: 13)),
      ],
    ),
  ),

  // 5. The Moon 🌕 (Tranquility Base)
  const _CosmicReelAtmosphere(
    id: 'moon',
    planetCode: 'LUN',
    planetName: 'The Moon 🌕',
    islandName: 'Tranquility Base 🚀',
    badgeTitle: 'LUNAR TRANQUILITY BASE',
    badgeEmoji: '🌕',
    badgeColor: Color(0xFFE2E8F0),
    badgeBorderColor: Color(0xFF94A3B8),
    skyGradient: [
      Color(0xFF020617),
      Color(0xFF0F172A),
      Color(0xFF1E293B),
      Color(0xFF334155),
    ],
    groundGradient: [
      Color(0x5964748B),
      Color(0xB3475569),
      Color(0xFF0F172A),
    ],
    skyProps: Row(
      children: [
        Text('🌍', style: TextStyle(fontSize: 24)),
        SizedBox(width: 12),
        Text('✨', style: TextStyle(fontSize: 14)),
        SizedBox(width: 14),
        Text('⭐', style: TextStyle(fontSize: 11)),
        SizedBox(width: 10),
        Text('🛰️', style: TextStyle(fontSize: 15)),
      ],
    ),
  ),

  // 6. Saturn 🪐 (Golden Ring Citadel)
  const _CosmicReelAtmosphere(
    id: 'saturn',
    planetCode: 'SAT',
    planetName: 'Saturn 🪐',
    islandName: 'Titan Methane Bay 💫',
    badgeTitle: 'SATURN RING CITADEL',
    badgeEmoji: '🪐',
    badgeColor: Color(0xFFFDE047),
    badgeBorderColor: Color(0xFFEAB308),
    skyGradient: [
      Color(0xFF1E1B4B),
      Color(0xFF312E81),
      Color(0xFF701A75),
      Color(0xFFD97706),
    ],
    groundGradient: [
      Color(0x59CA8A04),
      Color(0xB3854D0E),
      Color(0xFF3B0764),
    ],
    skyProps: Row(
      children: [
        Text('🪐', style: TextStyle(fontSize: 26)),
        SizedBox(width: 10),
        Text('💫', style: TextStyle(fontSize: 16)),
        SizedBox(width: 12),
        Text('✨', style: TextStyle(fontSize: 13)),
        SizedBox(width: 8),
        Text('⭐', style: TextStyle(fontSize: 10)),
      ],
    ),
  ),

  // 7. Venus 🟡 (Aphrodite Terra)
  const _CosmicReelAtmosphere(
    id: 'venus',
    planetCode: 'VEN',
    planetName: 'Venus 🟡',
    islandName: 'Aphrodite Terra 🏺',
    badgeTitle: 'VENUS AMBER CLOUDS',
    badgeEmoji: '🟡',
    badgeColor: Color(0xFFFEF08A),
    badgeBorderColor: Color(0xFFF59E0B),
    skyGradient: [
      Color(0xFF78350F),
      Color(0xFFB45309),
      Color(0xFFD97706),
      Color(0xFFFBBF24),
    ],
    groundGradient: [
      Color(0x59F59E0B),
      Color(0xB3B45309),
      Color(0xFF451A03),
    ],
    skyProps: Row(
      children: [
        Text('🟡', style: TextStyle(fontSize: 22)),
        SizedBox(width: 10),
        Text('⛅', style: TextStyle(fontSize: 18)),
        SizedBox(width: 12),
        Text('✨', style: TextStyle(fontSize: 15)),
        SizedBox(width: 8),
        Text('🏺', style: TextStyle(fontSize: 14)),
      ],
    ),
  ),

  // 8. Europa 🧊 (Jovian Ice Ocean)
  const _CosmicReelAtmosphere(
    id: 'europa',
    planetCode: 'EUR',
    planetName: 'Europa 🧊',
    islandName: 'Galilean Ice Shelf 🌌',
    badgeTitle: 'EUROPA ICE CHASM',
    badgeEmoji: '🧊',
    badgeColor: Color(0xFFA5F3FC),
    badgeBorderColor: Color(0xFF06B6D4),
    skyGradient: [
      Color(0xFF082F49),
      Color(0xFF0369A1),
      Color(0xFF06B6D4),
      Color(0xFF67E8F9),
    ],
    groundGradient: [
      Color(0x5922D3EE),
      Color(0xB30891B2),
      Color(0xFF164E63),
    ],
    skyProps: Row(
      children: [
        Text('🌌', style: TextStyle(fontSize: 20)),
        SizedBox(width: 10),
        Text('🧊', style: TextStyle(fontSize: 18)),
        SizedBox(width: 10),
        Text('🟠', style: TextStyle(fontSize: 20)),
        SizedBox(width: 8),
        Text('❄️', style: TextStyle(fontSize: 13)),
      ],
    ),
  ),

  // 9. Neptune 🌊 (Triton Cryo Sound)
  const _CosmicReelAtmosphere(
    id: 'neptune',
    planetCode: 'NEP',
    planetName: 'Neptune 🌊',
    islandName: 'Triton Cryo Sound 🌀',
    badgeTitle: 'NEPTUNE AZURE ABYSS',
    badgeEmoji: '🌊',
    badgeColor: Color(0xFF7DD3FC),
    badgeBorderColor: Color(0xFF0284C7),
    skyGradient: [
      Color(0xFF020617),
      Color(0xFF0C4A6E),
      Color(0xFF0284C7),
      Color(0xFF38BDF8),
    ],
    groundGradient: [
      Color(0x590EA5E9),
      Color(0xB30369A1),
      Color(0xFF082F49),
    ],
    skyProps: Row(
      children: [
        Text('🌀', style: TextStyle(fontSize: 20)),
        SizedBox(width: 10),
        Text('🌊', style: TextStyle(fontSize: 18)),
        SizedBox(width: 10),
        Text('🔱', style: TextStyle(fontSize: 16)),
        SizedBox(width: 8),
        Text('💎', style: TextStyle(fontSize: 13)),
      ],
    ),
  ),

  // 10. Mercury ⚪ (Caloris Crater)
  const _CosmicReelAtmosphere(
    id: 'mercury',
    planetCode: 'MER',
    planetName: 'Mercury ⚪',
    islandName: 'Caloris Crater 🌋',
    badgeTitle: 'MERCURY SOLAR BASIN',
    badgeEmoji: '⚪',
    badgeColor: Color(0xFFF1F5F9),
    badgeBorderColor: Color(0xFFCBD5E1),
    skyGradient: [
      Color(0xFF030712),
      Color(0xFF1F2937),
      Color(0xFF9A3412),
      Color(0xFFF97316),
    ],
    groundGradient: [
      Color(0x5994A3B8),
      Color(0xB3475569),
      Color(0xFF1E293B),
    ],
    skyProps: Row(
      children: [
        Text('☀️', style: TextStyle(fontSize: 26)),
        SizedBox(width: 10),
        Text('☄️', style: TextStyle(fontSize: 16)),
        SizedBox(width: 12),
        Text('🌋', style: TextStyle(fontSize: 15)),
        SizedBox(width: 8),
        Text('✨', style: TextStyle(fontSize: 11)),
      ],
    ),
  ),
];

_CosmicReelAtmosphere _getCosmicAtmosphere(PocketNeighbor neighbor, int index) {
  if (neighbor.planetCode != null) {
    switch (neighbor.planetCode!.toUpperCase()) {
      case 'JUP':
        return _kCosmicAtmospheres[1];
      case 'MAR':
        return _kCosmicAtmospheres[2];
      case 'ISL':
        return _kCosmicAtmospheres[3];
      case 'LUN':
        return _kCosmicAtmospheres[4];
      case 'SAT':
        return _kCosmicAtmospheres[5];
      case 'VEN':
        return _kCosmicAtmospheres[6];
      case 'EUR':
        return _kCosmicAtmospheres[7];
      case 'NEP':
        return _kCosmicAtmospheres[8];
      case 'MER':
        return _kCosmicAtmospheres[9];
      case 'EAR':
      case 'EP':
        return _kCosmicAtmospheres[0];
    }
  }
  return _kCosmicAtmospheres[index % _kCosmicAtmospheres.length];
}

/// 🏰 PocketHomesReelsFeedWidget
/// Instagram Reels / TikTok style vertical swipeable feed for Homesteads & Citadel Houses.
/// Interleaves interactive English mini-games (Sentence Builder, Smart Reply, Spot Error, Vocab)
/// in the user's native language.
/// - Unseen homes and games appear first; seen items are moved to the bottom.
/// - Seamless infinite lazy loading so fresh content is continuously supplied.
/// - 'Add to Vibes' (Story) & Share to Chat support on all slides.
/// - Resident avatar animated story circles.
class PocketHomesReelsFeedWidget extends StatefulWidget {
  final int userLevel;
  final VoidCallback? onBackToChat;
  final PocketNeighbor? initialNeighbor;
  final String? initialHouseId;
  final String? initialGameId;

  final bool isActive;

  const PocketHomesReelsFeedWidget({
    super.key,
    this.userLevel = 1,
    this.isActive = true,
    this.onBackToChat,
    this.initialNeighbor,
    this.initialHouseId,
    this.initialGameId,
  });

  @override
  State<PocketHomesReelsFeedWidget> createState() =>
      _PocketHomesReelsFeedWidgetState();
}

class _PocketHomesReelsFeedWidgetState extends State<PocketHomesReelsFeedWidget>
    with TickerProviderStateMixin, WidgetsBindingObserver {
  final SupabaseClient _supabase = Supabase.instance.client;
  late PageController _verticalPageController;
  bool _isLoadingMore = false;
  String _userNativeLanguage = PocketLanguageService.currentLanguage;
  late AnimationController _pulseController;
  late AnimationController _jumpController;
  late Animation<double> _jumpAnimation;

  static final Set<String> _cachedGlobalViewedHomeIds = {};
  final Set<String> _viewedHomeIds = {};
  final Set<String> _protectedHomeIds = {};
  final Set<int> _skippedAdIndices = {};
  bool _isHomesAudioMuted = false;
  int _activeTopMode = 0; // 0 = Homes, 1 = Spotify-style Audio Learning

  // Audio player for house ambient background music delegated to PocketGameAudioService
  String? _currentlyPlayingHouseId;

  // Games state
  final Map<String, int?> _selectedAnswers =
      {}; // gameId -> selected option index
  final Map<String, List<String>> _sentenceBuilderUserOrder =
      {}; // gameId -> selected words in order
  final Map<String, bool?> _sentenceBuilderResults = {}; // gameId -> isCorrect

  // Content Audio Narration (TTS) & Interactive Voice Recognition (STT)
  final FlutterTts _flutterTts = FlutterTts();
  final stt.SpeechToText _speechToText = stt.SpeechToText();
  bool _speechInitialized = false;
  bool _isListening = false;
  String _activeSpeechChallengeId = '';
  String _recognizedSpokenWords = '';
  final Map<String, bool?> _speakChallengeResults = {}; // cardId -> isPassed
  final Map<String, String> _speakChallengeUserText =
      {}; // cardId -> recognized transcript
  bool _isTtsSpeaking = false;
  String? _currentTtsCardId;

  List<ReelFeedItem> _feedItems = [];
  int _dynamicHomeBatchSeed = 100;

  static const List<String> _statusQuotes = [
    'Building vocabulary brick by brick! 🏰',
    'Defense questions are armed and ready! 🛡️',
    'Practicing 15 minutes of English daily! ⚡',
    'Mastering English tenses in the arena! 🎯',
    'Leveling up my Citadel every single day! 🚀',
    'Who dares challenge my English vocabulary fortress? ⚔️',
    'Fluency gym training every morning! ☕',
  ];

  static const List<String> _pscStatusQuotes = [
    'Cracking Kerala PSC PYQs every day! 🏛️',
    'LDC / LGS Rank-Maker Citadel ready! 🛡️',
    '21-Day PSC Memory Codes Sprint active! ⚡',
    'Who dares challenge my PSC GK Fortress? ⚔️',
    'Mastering Constitution & Kerala History! 📚',
  ];

  late final Future<bool> _isVipFuture;
  bool _hasPreloadedReelAd = false;

  @override
  void initState() {
    super.initState();
    _isVipFuture = PocketAdMobService.instance.isUserVip();
    LuxuryHomeService.instance.fetchAllLuxuryHomes(forceRefresh: true);
    _userNativeLanguage = PocketLanguageService.currentLanguage;
    PocketLanguageService.activeLanguageNotifier
        .addListener(_onGlobalLanguageChanged);
    WidgetsBinding.instance.addObserver(this);
    _verticalPageController = PageController();
    _pulseController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat(reverse: true);

    // 🟢 Bouncing Jumping Green Arrow Controller (User Audio Directive)
    _jumpController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    )..repeat(reverse: true);
    _jumpAnimation = Tween<double>(begin: 0.0, end: 7.0).animate(
      CurvedAnimation(parent: _jumpController, curve: Curves.easeInOut),
    );

    // Audio Directive: Music in Homes must always be ON by default, uninhibited by global settings
    PocketGameAudioService.instance.setMuted(false, persist: false);

    // ⚡ INSTANT IN-MEMORY SEED FEED (Zero Spinner / Zero Delay - User Audio Directive)
    _feedItems = _generateInstantSeedFeed();

    // ⚡ Upfront Preload Homes Reel Ad immediately upon opening Homes!
    PocketAdMobService.instance.isUserVip().then((vip) {
      if (!vip) {
        PocketAdPreloadManager.instance
            .preloadForPlacement(PocketAdPlacement.reels);
      }
    });

    _initTtsAndSpeech();
    _initAll(); // Silent background enrich with live Supabase profiles

    if (widget.isActive && _feedItems.isNotEmpty) {
      final initialId = widget.initialHouseId ??
          widget.initialNeighbor?.id ??
          _feedItems.first.neighbor?.id ??
          'house_default';
      _playHomeMusic(initialId);
    }
  }

  Future<void> _initTtsAndSpeech() async {
    try {
      await _flutterTts.setLanguage("en-US");
      await _flutterTts.setSpeechRate(0.48);
      await _flutterTts.setPitch(1.0);
      await _flutterTts.setVolume(1.0);
      _flutterTts.setStartHandler(() {
        if (mounted) setState(() => _isTtsSpeaking = true);
        _pauseBgm();
      });
      _flutterTts.setCompletionHandler(() {
        if (mounted) {
          setState(() {
            _isTtsSpeaking = false;
            _currentTtsCardId = null;
          });
        }
        if (!_isHomesAudioMuted && widget.isActive) {
          _resumeBgm();
        }
      });
      _flutterTts.setCancelHandler(() {
        if (mounted) {
          setState(() {
            _isTtsSpeaking = false;
            _currentTtsCardId = null;
          });
        }
        if (!_isHomesAudioMuted && widget.isActive) {
          _resumeBgm();
        }
      });
      _flutterTts.setErrorHandler((_) {
        if (mounted) {
          setState(() {
            _isTtsSpeaking = false;
            _currentTtsCardId = null;
          });
        }
        if (!_isHomesAudioMuted && widget.isActive) {
          _resumeBgm();
        }
      });
    } catch (_) {}

    try {
      _speechInitialized = await _speechToText.initialize(
        onError: (_) {
          if (mounted) setState(() => _isListening = false);
          if (!_isHomesAudioMuted && widget.isActive) {
            _resumeBgm();
          }
        },
        onStatus: (status) {
          if (status == 'done' || status == 'notListening') {
            if (mounted) setState(() => _isListening = false);
            if (!_isHomesAudioMuted && widget.isActive) {
              _resumeBgm();
            }
          }
        },
      );
    } catch (_) {
      _speechInitialized = false;
    }
  }

  void _stopAllAudioAndSpeech() {
    try {
      _flutterTts.stop();
    } catch (_) {}
    try {
      if (_isListening) _speechToText.stop();
    } catch (_) {}
    _isTtsSpeaking = false;
    _isListening = false;
    _currentTtsCardId = null;
  }

  Future<void> _awardPocketScore(int points) async {
    try {
      final uid = _supabase.auth.currentUser?.id;
      if (uid != null) {
        final prefs = await SharedPreferences.getInstance();
        final key = 'user_pocket_score_$uid';
        final current = prefs.getInt(key) ?? 0;
        await prefs.setInt(key, current + points);
      }
    } catch (_) {}
  }

  @override
  void didUpdateWidget(covariant PocketHomesReelsFeedWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isActive != oldWidget.isActive) {
      if (widget.isActive) {
        if (!_isHomesAudioMuted) {
          final id = _currentlyPlayingHouseId ??
              widget.initialHouseId ??
              widget.initialNeighbor?.id ??
              'house_default';
          _playHomeMusic(id);
        }
      } else {
        _pauseBgm();
        _stopAllAudioAndSpeech();
      }
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      _pauseBgm();
      _stopAllAudioAndSpeech();
    } else if (state == AppLifecycleState.resumed &&
        !_isHomesAudioMuted &&
        widget.isActive) {
      if (_currentlyPlayingHouseId != null) {
        _playHomeMusic(_currentlyPlayingHouseId!);
      }
    }
  }

  Future<void> _playHomeMusic(String houseId) async {
    _currentlyPlayingHouseId = houseId;
    if (_isHomesAudioMuted) return;
    await PocketGameAudioService.instance
        .playHomeTheme(houseId, forceUnmute: true);
  }

  void _pauseBgm() {
    PocketGameAudioService.instance.pause();
    PocketGameAudioService.instance.restorePersistedMuteState();
  }

  void _resumeBgm() {
    if (_isHomesAudioMuted || !widget.isActive) return;
    if (PocketGameAudioService.instance.isPlayingNotifier.value) return;
    if (PocketKidsService.isKidAccount) {
      PocketGameAudioService.instance.playAmbientBgm();
    } else if (_currentlyPlayingHouseId != null) {
      PocketGameAudioService.instance
          .playHomeTheme(_currentlyPlayingHouseId!, forceUnmute: true);
    } else {
      PocketGameAudioService.instance.playAmbientBgm();
    }
  }

  void _toggleBgmMute() {
    HapticFeedback.lightImpact();
    setState(() {
      _isHomesAudioMuted = !_isHomesAudioMuted;
    });
    PocketGameAudioService.instance
        .setMuted(_isHomesAudioMuted, persist: false);
    if (!_isHomesAudioMuted && widget.isActive) {
      _resumeBgm();
    }
  }

  void _onGlobalLanguageChanged() {
    if (mounted) {
      setState(() {
        _userNativeLanguage = PocketLanguageService.currentLanguage;
      });
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    PocketLanguageService.activeLanguageNotifier
        .removeListener(_onGlobalLanguageChanged);
    PocketGameAudioService.instance.stop();
    _stopAllAudioAndSpeech();
    _verticalPageController.dispose();
    _pulseController.dispose();
    _jumpController.dispose();
    super.dispose();
  }

  /// 📜 Smooth Scroll to next reel (User Audio Directive: tap anywhere / green button to advance)
  void _scrollToNextReel() {
    HapticFeedback.selectionClick();
    if (_verticalPageController.hasClients) {
      _verticalPageController.nextPage(
        duration: const Duration(milliseconds: 320),
        curve: Curves.easeOutCubic,
      );
    }
  }

  /// 🟢 Jumping Bouncy Green Arrow Button (User Audio Directive: energetic pulse & tap to scroll down)
  Widget _buildJumpingArrowButton({double size = 44}) {
    return AnimatedBuilder(
      animation: _jumpAnimation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _jumpAnimation.value),
          child: child,
        );
      },
      child: GestureDetector(
        onTap: _scrollToNextReel,
        child: Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
              colors: [Color(0xFF00E676), Color(0xFF10B981)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF00E676).withValues(alpha: 0.55),
                blurRadius: 12,
                spreadRadius: 2,
                offset: const Offset(0, 3),
              ),
            ],
            border: Border.all(color: Colors.white, width: 2),
          ),
          child: Center(
            child: Icon(
              Icons.keyboard_arrow_down_rounded,
              color: Colors.black,
              size: size * 0.65,
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _initAll() async {
    await PocketReelsGameEngine.init();
    await PocketReelsContentEngine.init();
    await _loadUserLanguage();
    await _loadViewedHistoryAndFeed();
  }

  Future<void> _loadUserLanguage() async {
    try {
      final lang = PocketLanguageService.currentLanguage;
      if (mounted) setState(() => _userNativeLanguage = lang);

      final currentUserId = _supabase.auth.currentUser?.id;
      if (currentUserId != null) {
        final profile = await _supabase
            .from('profile')
            .select('native_language')
            .eq('user_id', currentUserId)
            .maybeSingle();
        final dbLang = profile?['native_language']?.toString();
        if (dbLang != null && dbLang.isNotEmpty && mounted) {
          final norm = PocketLanguageService.normalize(dbLang);
          setState(() => _userNativeLanguage = norm);
        }
      }
    } catch (_) {}
  }

  /// ⚡ INSTANT SEED FEED (Zero Spinner / Zero Delay / High Optimization - User Audio Directive)
  List<ReelFeedItem> _generateInstantSeedFeed() {
    final bool isKid = PocketKidsService.isKidAccount;
    final List<ReelFeedItem> items = [];

    if (isKid) {
      final kidsRobots = PocketKidsRobotsData.robotsAndHomies;
      final kidsGames =
          PocketReelsGameEngine.getKidsCommunicationGames(count: 14);
      final kidsStories = PocketReelsContentEngine.getKidsStories(count: 4);
      final kidsVocab = PocketReelsContentEngine.getKidsVocabCards(count: 4);
      final kidsSpeak =
          PocketReelsContentEngine.getKidsSpeakChallenges(count: 4);

      int gIdx = 0;
      int sIdx = 0;
      int vIdx = 0;
      int spkIdx = 0;

      // King Lion Sovereign Palace first
      items.add(
        const ReelFeedItem.home(
          PocketNeighbor(
            id: 'king_lion',
            name: 'King Lion Palace 🦁 👑',
            day: 100,
            streak: 100,
            rank: 'Supreme King',
            paletteId: 'royal_gold',
            isMe: false,
            hasActiveShield: true,
            statusMessage:
                'Official Sovereign Palace of King Lion. Welcome young cubs!',
            isPocketRobo: true,
            hp: 10000,
            maxHp: 10000,
            isVip: true,
          ),
        ),
      );

      if (kidsGames.isNotEmpty) items.add(ReelFeedItem.game(kidsGames[gIdx++]));

      // 📢 Seamless Native Ad insertion in Kids feed right after 2 reels (index 2 / 3rd slide)
      if (items.length >= 2) {
        items.add(const ReelFeedItem.ad());
      }

      int kidSeedItemsSinceAd = 0;
      for (int i = 0; i < kidsRobots.length; i++) {
        final mate = kidsRobots[i];
        items.add(
          ReelFeedItem.home(
            PocketNeighbor(
              id: mate.id,
              name: mate.name,
              day: mate.dayLevel,
              streak: mate.dayLevel,
              rank: mate.ageGroup == '4-6'
                  ? 'Junior Cub'
                  : (mate.ageGroup == '6-8'
                      ? 'Mountain Scout'
                      : 'Star Explorer'),
              paletteId: _randomPalette(mate.dayLevel),
              statusMessage: mate.bio,
              hasActiveShield: true,
              isPocketRobo: true,
              hp: 100,
              maxHp: 100,
            ),
          ),
        );
        kidSeedItemsSinceAd++;
        if (kidSeedItemsSinceAd >= 3) {
          items.add(const ReelFeedItem.ad());
          kidSeedItemsSinceAd = 0;
        }

        if (gIdx < kidsGames.length) {
          items.add(ReelFeedItem.game(kidsGames[gIdx++]));
          kidSeedItemsSinceAd++;
          if (kidSeedItemsSinceAd >= 3) {
            items.add(const ReelFeedItem.ad());
            kidSeedItemsSinceAd = 0;
          }
        }

        if (i % 3 == 0 && spkIdx < kidsSpeak.length) {
          items.add(ReelFeedItem.speakChallenge(kidsSpeak[spkIdx++]));
        } else if (i % 3 == 1 && vIdx < kidsVocab.length) {
          items.add(ReelFeedItem.vocab(kidsVocab[vIdx++]));
        } else if (i % 3 == 2 && sIdx < kidsStories.length) {
          items.add(ReelFeedItem.story(kidsStories[sIdx++]));
        }
      }
    } else {
      // 🏰 ADULT INSTANT SEED STREAM: Track-matched (PSC or English) + Robot homes
      final bool isPscTrack = PocketLearningTrackService.isPsc;
      final adultRobots = _generateFullSpectrumHomes(count: 24);
      final spokenGames = isPscTrack
          ? const <ReelGameCard>[]
          : PocketReelsGameEngine.getSpokenCommunicationGames(
              userLevel: widget.userLevel,
              count: 16,
            );
      final stories = isPscTrack
          ? const <ReelStoryCard>[]
          : PocketReelsContentEngine.getStories(count: 4);
      final vocabs =
          PocketReelsContentEngine.getVocabCards(count: isPscTrack ? 12 : 4);
      final speakChalls = isPscTrack
          ? const <ReelSpeakChallengeCard>[]
          : PocketReelsContentEngine.getSpeakChallenges(count: 4);

      int gIdx = 0;
      int sIdx = 0;
      int vIdx = 0;
      int spkIdx = 0;

      if (widget.initialNeighbor != null) {
        items.add(ReelFeedItem.home(widget.initialNeighbor!));
      } else {
        // Pick first UNVIEWED house from adultRobots
        PocketNeighbor? firstUnviewed;
        for (final b in adultRobots) {
          if (!_cachedGlobalViewedHomeIds.contains(b.id)) {
            firstUnviewed = b;
            break;
          }
        }
        if (firstUnviewed != null) {
          items.add(ReelFeedItem.home(firstUnviewed));
        } else if (!_cachedGlobalViewedHomeIds.contains('pocket_president')) {
          items.add(ReelFeedItem.home(PocketNeighbor.createPresident()));
        } else if (adultRobots.isNotEmpty) {
          items.add(ReelFeedItem.home(adultRobots.first));
        }
      }

      if (spokenGames.isNotEmpty) {
        items.add(ReelFeedItem.game(spokenGames[gIdx++]));
      }

      // 📢 Seamless Native Ad insertion: right after 2 reels (index 2 / 3rd slide)
      if (items.length >= 2) {
        items.add(const ReelFeedItem.ad());
      }

      int seedItemsSinceAd = 0;
      for (int i = 0; i < adultRobots.length; i++) {
        items.add(ReelFeedItem.home(adultRobots[i]));
        seedItemsSinceAd++;
        if (seedItemsSinceAd >= 3) {
          items.add(const ReelFeedItem.ad());
          seedItemsSinceAd = 0;
        }

        // Pair every home with a spoken communication comeback game
        if (gIdx < spokenGames.length) {
          items.add(ReelFeedItem.game(spokenGames[gIdx++]));
          seedItemsSinceAd++;
          if (seedItemsSinceAd >= 3) {
            items.add(const ReelFeedItem.ad());
            seedItemsSinceAd = 0;
          }
        }

        if (i % 3 == 0 && spkIdx < speakChalls.length) {
          items.add(ReelFeedItem.speakChallenge(speakChalls[spkIdx++]));
        } else if (i % 3 == 1 && vIdx < vocabs.length) {
          items.add(ReelFeedItem.vocab(vocabs[vIdx++]));
        } else if (i % 3 == 2 && sIdx < stories.length) {
          items.add(ReelFeedItem.story(stories[sIdx++]));
        }

        // 🏛️ Educational Poster injection from President Desk (with native language matching)
        if (i % 4 == 1) {
          final poster = PocketPresidentPosterService.getNextUnseenPosterSync(
            userId: _supabase.auth.currentUser?.id ?? '',
          );
          if (poster != null) {
            items.add(ReelFeedItem.presidentPoster(poster));
          }
        }
      }
    }

    return items;
  }

  Future<void> _loadViewedHistoryAndFeed() async {
    // Note: Do NOT set _isLoading = true here, keep feed instant!
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedViewed = prefs.getStringList('pm_viewed_homes_ids') ?? [];
      _cachedGlobalViewedHomeIds.addAll(savedViewed);
      _viewedHomeIds.addAll(_cachedGlobalViewedHomeIds);
    } catch (_) {}

    await _refreshFeedList();
  }

  /// 🔄 Refresh feed: unseen homes & games first; seen items pushed to bottom!
  Future<void> _refreshFeedList() async {
    final List<PocketNeighbor> rawNeighbors = [];

    if (PocketKidsService.isKidAccount) {
      // 🦁 1. KIDS ISOLATED HOMES FEED:
      // Show ONLY Kids Animal Companions + King Lion Sovereign Palace!
      // Adult profiles and adult robots are STRICTLY EXCLUDED.
      rawNeighbors.add(
        const PocketNeighbor(
          id: 'king_lion',
          name: 'King Lion Palace 🦁 👑',
          day: 100,
          streak: 100,
          rank: 'Supreme King',
          paletteId: 'royal_gold',
          isMe: false,
          hasActiveShield: true,
          statusMessage:
              'Official Sovereign Palace of King Lion. Welcome young cubs!',
          isPocketRobo: true,
          hp: 10000,
          maxHp: 10000,
          isVip: true,
        ),
      );

      for (final mate in PocketKidsRobotsData.robotsAndHomies) {
        rawNeighbors.add(
          PocketNeighbor(
            id: mate.id,
            name: mate.name,
            day: mate.dayLevel,
            streak: mate.dayLevel,
            rank: mate.ageGroup == '4-6'
                ? 'Junior Cub'
                : (mate.ageGroup == '6-8' ? 'Mountain Scout' : 'Star Explorer'),
            paletteId: _randomPalette(mate.dayLevel),
            statusMessage: mate.bio,
            hasActiveShield: true,
            isPocketRobo: true,
            hp: 100,
            maxHp: 100,
          ),
        );
      }
    } else {
      // 🏰 2. ADULT HOMES FEED:
      // Show Real adult learners + Adult Robots (Levels 1-90) + Sovereign President
      try {
        final currentUserId = _supabase.auth.currentUser?.id;

        final profiles = await _supabase
            .from('profile')
            .select(
                'id, user_id, name, display_name, day, learning_day, pocket_score, daily_streak, profile_image_url')
            .neq('user_id', currentUserId ?? '')
            .order('day', ascending: false)
            .limit(30);

        if (profiles.isNotEmpty) {
          for (final p in profiles) {
            final rawDay = (p['learning_day'] as num?)?.toInt() ??
                (p['learning_stage'] as num?)?.toInt() ??
                (p['level'] as num?)?.toInt() ??
                1;
            final score = (p['pocket_score'] as num?)?.toInt() ?? 0;
            final day = PocketScoreLevelEngine.calculateEffectiveLevel(
              day: rawDay,
              pocketScore: score,
            );
            final streak = (p['daily_streak'] as num?)?.toInt() ?? 1;
            final name = p['name']?.toString() ??
                p['display_name']?.toString() ??
                'English Learner';
            final id =
                p['user_id']?.toString() ?? p['id']?.toString() ?? 'user';

            rawNeighbors.add(
              PocketNeighbor(
                id: id,
                name: name,
                day: day,
                streak: streak,
                rank: day >= 71
                    ? 'Grandmaster'
                    : (day >= 30 ? 'Scholar' : 'Explorer'),
                paletteId: _randomPalette(day),
                statusMessage: (PocketLearningTrackService.isPsc
                        ? _pscStatusQuotes
                        : _statusQuotes)[
                    math.Random().nextInt(PocketLearningTrackService.isPsc
                        ? _pscStatusQuotes.length
                        : _statusQuotes.length)],
                hasActiveShield: true,
                hp: 100,
                maxHp: 100,
              ),
            );
          }
        }
      } catch (e) {
        debugPrint('Error fetching real profiles for Homes feed: $e');
      }

      // Add full-spectrum architectural showcase robots across all 6 tiers
      final dynamicRobots = _generateFullSpectrumHomes(count: 36);
      rawNeighbors.addAll(dynamicRobots);

      // Add Sovereign President as supreme Day 90 boss
      rawNeighbors.add(PocketNeighbor.createPresident());
    }

    // Check Presidential Protection status for neighbors
    try {
      final protectedSet = <String>{};
      for (final n in rawNeighbors) {
        if (await PocketFortressDefenseService.isUnderPresidentialProtection(
            n.id)) {
          protectedSet.add(n.id);
        }
      }
      if (mounted) {
        setState(() {
          _protectedHomeIds.clear();
          _protectedHomeIds.addAll(protectedSet);
        });
      }
    } catch (_) {}

    // 4. Strict Seen vs Unseen Separation:
    // Unseen homes appear first! Seen homes are pushed to the very bottom!
    List<PocketNeighbor> unviewed =
        rawNeighbors.where((n) => !_viewedHomeIds.contains(n.id)).toList();
    List<PocketNeighbor> seen =
        rawNeighbors.where((n) => _viewedHomeIds.contains(n.id)).toList();

    // If unviewed pool is small, generate additional full-spectrum robots dynamically
    if (unviewed.length < 12) {
      _dynamicHomeBatchSeed += 50;
      final extraRobots = _generateFullSpectrumHomes(
          count: 24, seedOffset: _dynamicHomeBatchSeed);
      for (final r in extraRobots) {
        if (!_viewedHomeIds.contains(r.id)) {
          unviewed.add(r);
        }
      }
    }

    // 5. Smart level-gap distribution (ensures at least 6 to 15 levels gap between consecutive houses - User Audio Directive)
    final distributedUnviewed = _distributeWithLevelGap(unviewed, minGap: 6);
    final distributedSeen = _distributeWithLevelGap(seen, minGap: 6);

    // Ordered sequence: Unviewed first, Seen at the very bottom!
    final combinedNeighbors = [...distributedUnviewed, ...distributedSeen];

    final bool isKid = PocketKidsService.isKidAccount;

    // 6. Mode-tailored games batch:
    // For kids: abundant conversational chat comeback games & animal buddy challenges!
    // For adults: career interview prep, tricky grammar & fluency blitz!
    final List<ReelGameCard> games = isKid
        ? PocketReelsGameEngine.getKidsCommunicationGames(
            count: combinedNeighbors.length + 8,
          )
        : PocketReelsGameEngine.getSpokenCommunicationGames(
            userLevel: widget.userLevel,
            count: combinedNeighbors.length + 8,
          );

    // Check if deep linking to a specific neighbor or game
    if (widget.initialNeighbor != null) {
      combinedNeighbors.removeWhere((n) => n.id == widget.initialNeighbor!.id);
      combinedNeighbors.insert(0, widget.initialNeighbor!);
    } else if (widget.initialHouseId != null) {
      final targetId = widget.initialHouseId!;
      final matchIdx = combinedNeighbors.indexWhere((n) => n.id == targetId);
      if (matchIdx >= 0) {
        final match = combinedNeighbors.removeAt(matchIdx);
        combinedNeighbors.insert(0, match);
      } else {
        // Deep linked house not in pool: explicitly construct the intended home at index 0
        PocketNeighbor targetNeighbor;
        if (PocketPresidentService.isPresidentId(targetId) ||
            targetId == 'pocket_president') {
          targetNeighbor = PocketNeighbor.createPresident();
        } else if (PocketRobotService.isRobotId(targetId)) {
          final bot = PocketRobotService.getRobotById(targetId) ??
              PocketRobotService.getRobotByLevel(1);
          final dynLvl = PocketRobotService.getDynamicLevel(bot);
          targetNeighbor = PocketNeighbor(
            id: bot.id,
            name: bot.name,
            day: dynLvl,
            streak: dynLvl,
            rank: bot.cefrRank,
            paletteId: bot.housePalette,
            isMe: false,
            hasActiveShield: true,
            statusMessage: bot.bio,
            isPocketRobo: true,
            hp: 100,
            maxHp: 100,
          );
        } else {
          String targetName = 'Citizen Citadel';
          int effectiveDay = widget.userLevel;
          try {
            final p = await _supabase
                .from('profile')
                .select('name, display_name, day, learning_day, pocket_score')
                .or('user_id.eq.$targetId,id.eq.$targetId')
                .maybeSingle();
            if (p != null) {
              targetName = p['name']?.toString() ??
                  p['display_name']?.toString() ??
                  'Citizen Citadel';
              final rawDay = (p['learning_day'] as num?)?.toInt() ??
                  (p['learning_stage'] as num?)?.toInt() ??
                  (p['level'] as num?)?.toInt() ??
                  1;
              final score = (p['pocket_score'] as num?)?.toInt() ?? 0;
              effectiveDay = PocketScoreLevelEngine.calculateEffectiveLevel(
                day: rawDay,
                pocketScore: score,
              );
            }
          } catch (_) {}
          targetNeighbor = PocketNeighbor(
            id: targetId,
            name: targetName,
            day: effectiveDay,
            streak: 1,
            rank: 'Citadel Resident',
            paletteId: _randomPalette(effectiveDay),
            isMe: false,
            statusMessage: 'Welcome to my Citadel Home!',
          );
        }
        combinedNeighbors.insert(0, targetNeighbor);
      }
    }

    final List<ReelVibeCard> publicVibes = [];

    if (PocketKidsService.isKidAccount) {
      // 🦁 KIDS EDUCATIONAL STORY BITES & VIBES:
      // Strictly child-safe educational English learning story bites from Animal Companions & King Lion.
      // Adult robot coaches and adult user statuses are completely excluded.
      publicVibes.addAll([
        ReelVibeCard(
          id: 'kid_vibe_lion',
          userId: 'king_lion',
          authorName: 'King Lion 🦁 (Kingdom Sovereign)',
          stories: const [
            ReelVibeItem(
              id: 'kl_s1',
              mediaUrl:
                  'https://images.unsplash.com/photo-1546182990-dffeafbe841d?w=800&q=80',
              mediaType: 'image',
              caption:
                  '🦁 Word of the Day: "COURAGE" ✨ Be brave and speak English words loud and proud today!',
              duration: 10,
            ),
            ReelVibeItem(
              id: 'kl_s2',
              mediaUrl:
                  'https://images.unsplash.com/photo-1534188753412-3e26d0d618d6?w=800&q=80',
              mediaType: 'image',
              caption:
                  '🎈 King Lion Rhyme: "Little cubs climb high and true, learning English words anew!" ⭐',
              duration: 10,
            ),
          ],
          day: 100,
          isRobot: true,
        ),
        ReelVibeCard(
          id: 'kid_vibe_tiger',
          userId: 'kid_bot_1',
          authorName: 'Sparky Tiger 🐯 (Phonics Buddy)',
          stories: const [
            ReelVibeItem(
              id: 'st_s1',
              mediaUrl:
                  'https://images.unsplash.com/photo-1538099130811-745e64318258?w=800&q=80',
              mediaType: 'image',
              caption:
                  '🐾 Phonics Fun! Letter "T" makes the /t/ sound! Can you say: Tiger, Tree, Treasure? 🌟',
              duration: 10,
            ),
          ],
          day: 1,
          isRobot: true,
        ),
        ReelVibeCard(
          id: 'kid_vibe_panda',
          userId: 'kid_bot_2',
          authorName: 'Pandy Panda 🐼 (Manners Guide)',
          stories: const [
            ReelVibeItem(
              id: 'pp_s1',
              mediaUrl:
                  'https://images.unsplash.com/photo-1564349683136-77e08dba1ef7?w=800&q=80',
              mediaType: 'image',
              caption:
                  '✨ Polite Magic Words! Always remember to say "Please" and "Thank You" with a smile! 🎋',
              duration: 10,
            ),
          ],
          day: 2,
          isRobot: true,
        ),
        ReelVibeCard(
          id: 'kid_vibe_bunny',
          userId: 'kid_bot_3',
          authorName: 'Bouncy Bunny 🐰 (Story Explorer)',
          stories: const [
            ReelVibeItem(
              id: 'bb_s1',
              mediaUrl:
                  'https://images.unsplash.com/photo-1585110396000-c9ffd4e4b308?w=800&q=80',
              mediaType: 'image',
              caption:
                  '🥕 Fruit Words Quiz! "An apple a day keeps the doctor away!" What is your favorite fruit? 🍎🍌',
              duration: 10,
            ),
          ],
          day: 3,
          isRobot: true,
        ),
      ]);
    } else {
      // 🏰 ADULT VIBES (Supabase user statuses + Adult Robot Habit coaches)
      try {
        final nowIso = DateTime.now().toIso8601String();
        final vibesRes = await _supabase
            .from('statuses')
            .select(
                'id, user_id, media_url, media_type, caption, duration, is_private, status_privacy, profile:profile_id(id, name, display_name, profile_image_url, learning_day)')
            .eq('is_active', true)
            .gt('expires_at', nowIso)
            .order('created_at', ascending: false)
            .limit(30);

        final Map<String, List<Map<String, dynamic>>> groupedVibes = {};
        for (final v in vibesRes) {
          final rawMeta = v['metadata'];
          final isPriv = (v['is_private'] == true) ||
              (rawMeta is Map && rawMeta['is_private'] == true);
          final privType = v['status_privacy']?.toString() ??
              (rawMeta is Map ? rawMeta['status_privacy']?.toString() : null);
          if (isPriv || (privType != null && privType != 'public')) continue;

          final mediaUrl = v['media_url']?.toString() ?? '';
          if (mediaUrl.isEmpty) continue;

          final uId = v['user_id']?.toString() ?? '';
          if (uId.isEmpty) continue;
          groupedVibes.putIfAbsent(uId, () => []).add(v);
        }

        groupedVibes.forEach((uId, vList) {
          final first = vList.first;
          final profile = first['profile'];
          final authorName = (profile is Map
                      ? (profile['name'] ?? profile['display_name'])
                      : null)
                  ?.toString() ??
              'Vibe Creator';
          final authorAvatar =
              (profile is Map ? profile['profile_image_url'] : null)
                  ?.toString();
          final day = (profile is Map
                  ? (profile['learning_day'] as num?)?.toInt()
                  : null) ??
              1;

          final stories = vList.map((item) {
            return ReelVibeItem(
              id: item['id']?.toString() ?? UniqueKey().toString(),
              mediaUrl: item['media_url']?.toString() ?? '',
              mediaType: item['media_type']?.toString() ?? 'video',
              caption: item['caption']?.toString(),
              duration: (item['duration'] as num?)?.toInt() ?? 10,
            );
          }).toList();

          publicVibes.add(
            ReelVibeCard(
              id: first['id']?.toString() ?? UniqueKey().toString(),
              userId: uId,
              authorName: authorName,
              authorAvatarUrl: authorAvatar,
              stories: stories,
              day: day,
              isRobot: false,
            ),
          );
        });
      } catch (e) {
        debugPrint('Error fetching public vibes for Homes feed: $e');
      }

      if (publicVibes.length < 5) {
        final robotVibes = [
          ReelVibeCard(
            id: 'robot_vibe_1',
            userId: 'robo_maya',
            authorName: 'Maya 🤖 (Habit Coach)',
            stories: const [
              ReelVibeItem(
                id: 'maya_s1',
                mediaUrl:
                    'https://images.unsplash.com/photo-1516321318423-f06f85e504b3?w=800&q=80',
                mediaType: 'image',
                caption:
                    'Consistency is power! 15 minutes of daily practice unlocks fluency. ✨',
                duration: 10,
              ),
              ReelVibeItem(
                id: 'maya_s2',
                mediaUrl:
                    'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?w=800&q=80',
                mediaType: 'image',
                caption:
                    'Quick tip: Speak out loud every sentence you construct today! 🗣️🔥',
                duration: 10,
              ),
            ],
            day: 14,
            isRobot: true,
          ),
          ReelVibeCard(
            id: 'robot_vibe_2',
            userId: 'robo_alex',
            authorName: 'Alex 🤖 (Grammar Master)',
            stories: const [
              ReelVibeItem(
                id: 'alex_s1',
                mediaUrl:
                    'https://images.unsplash.com/photo-1546776310-eef45dd6d63c?w=800&q=80',
                mediaType: 'image',
                caption:
                    'Mastering tenses today! Challenge your Citadel in the arena. 🏰⚡',
                duration: 10,
              ),
              ReelVibeItem(
                id: 'alex_s2',
                mediaUrl:
                    'https://images.unsplash.com/photo-1517842645767-c639042777db?w=800&q=80',
                mediaType: 'image',
                caption:
                    'Spot the difference: "I have eaten" vs "I ate". Practice now! 💡',
                duration: 10,
              ),
            ],
            day: 28,
            isRobot: true,
          ),
        ];
        publicVibes.addAll(robotVibes);
      }
    }

    // Ensure seen-tracking is initialized from SharedPreferences before fetching unseen items
    await PocketReelsContentEngine.init();

    // Fetch high-value learning content batches (strict no-repeat)
    final List<ReelVocabCard> vocabCards = isKid
        ? PocketReelsContentEngine.getKidsVocabCards(count: 16)
        : PocketReelsContentEngine.getVocabCards(count: 24);

    // Diversify combinedNeighbors by level so consecutive homes aren't all the same level
    final Map<int, List<PocketNeighbor>> byLevelBucket = {};
    for (final n in combinedNeighbors) {
      final bucket = (n.day ~/ 5);
      byLevelBucket.putIfAbsent(bucket, () => []).add(n);
    }
    final List<PocketNeighbor> diversifiedNeighbors = [];
    final bucketKeys = byLevelBucket.keys.toList()..shuffle(math.Random());
    bool addedAny = true;
    while (addedAny) {
      addedAny = false;
      for (final k in bucketKeys) {
        final list = byLevelBucket[k]!;
        if (list.isNotEmpty) {
          diversifiedNeighbors.add(list.removeAt(0));
          addedAny = true;
        }
      }
    }

    final List<ReelFeedItem> combinedFeed = [];
    int gameIdx = 0;
    int vocabIdx = 0;
    int vibeIdx = 0;

    // If deep linking to a specific game, insert it right at top
    if (widget.initialGameId != null) {
      final found = PocketReelsGameEngine.findGameById(widget.initialGameId!);
      final specificGame = found ??
          games.firstWhere(
            (g) => g.id == widget.initialGameId,
            orElse: () => games.isNotEmpty
                ? games.first
                : (isKid
                    ? PocketReelsGameEngine.getKidsCommunicationGames(count: 1)
                        .first
                    : PocketReelsGameEngine.getSpokenCommunicationGames(
                            userLevel: widget.userLevel, count: 1)
                        .first),
          );
      combinedFeed.insert(0, ReelFeedItem.game(specificGame));
    }

    int itemsSinceLastAd = 0;
    bool isFirstAdPlaced = false;
    void addReelItem(ReelFeedItem item) {
      combinedFeed.add(item);
      if (PocketAdMobService.instance.isUserVipSync()) return;
      itemsSinceLastAd++;
      // 📢 User Directive: Ad appears right after 2-3 scrolls
      final threshold = isFirstAdPlaced ? 3 : 2;
      if (itemsSinceLastAd >= threshold) {
        combinedFeed.add(const ReelFeedItem.ad());
        itemsSinceLastAd = 0;
        isFirstAdPlaced = true;
      }
    }

    // 📓 User Directive: Show first Home, then IMMEDIATELY Daily English Phrases as 2nd slide,
    // and prioritize Daily English Phrases frequently over Preparation Rule / Games.
    for (int i = 0; i < diversifiedNeighbors.length; i++) {
      // 1. Show a diverse Home
      addReelItem(ReelFeedItem.home(diversifiedNeighbors[i]));

      // 2. Immediately show Daily English Phrases Scrapbook Card right after Home
      if (vocabIdx < vocabCards.length) {
        addReelItem(ReelFeedItem.vocab(vocabCards[vocabIdx++]));
      }

      // 3. Show Dialogue Quiz / Preparation Rule only every 2nd Home (after index 0)
      if (i > 0 && i % 2 == 1 && gameIdx < games.length) {
        addReelItem(ReelFeedItem.game(games[gameIdx++]));
      }

      // 4. Interleave Public Vibes occasionally
      if ((i + 1) % 3 == 0 && vibeIdx < publicVibes.length) {
        addReelItem(ReelFeedItem.vibe(publicVibes[vibeIdx++]));
      }

      // 5. 🌍 Variety: island / luxury home (with owner) / solar-system card
      if (!isKid && i % 2 == 1) {
        addReelItem(ReelShowcaseFeedItem(PocketReelShowcaseData.next()));
      }

      // 6. 📚 Extra syllabus card (Daily PSC / English / German / Arabic updates)
      if (i % 2 == 0 && vocabIdx < vocabCards.length) {
        addReelItem(ReelFeedItem.vocab(vocabCards[vocabIdx++]));
      }
    }

    // 🏆 President's Daily Global Rank Top 10 Card: First in Homes once per day
    if (widget.initialHouseId == null) {
      try {
        final uid = _supabase.auth.currentUser?.id ?? '';
        final prefs = await SharedPreferences.getInstance();
        final todayKey = PocketPresidentService.todayDateKey();
        final seenKey = 'pres_homes_top10_seen_$uid';
        if (prefs.getString(seenKey) != todayKey) {
          final top10 =
              await PocketPresidentService.getDailyGlobalTop10Entries();
          if (top10.isNotEmpty) {
            combinedFeed.insert(0, ReelFeedItem.presidentTop10(top10));
          }
        }
      } catch (e) {
        debugPrint('Error injecting President Top 10 in Homes: $e');
      }
    }

    if (mounted) {
      setState(() {
        _feedItems = combinedFeed;
      });

      if (combinedFeed.isNotEmpty) {
        _recordItemViewed(combinedFeed.first);
      }

      // Play music for the first slide if widget is active
      if (widget.isActive && combinedFeed.isNotEmpty && !_isHomesAudioMuted) {
        final firstItem = combinedFeed.first;
        if (firstItem.type == ReelItemType.home && firstItem.neighbor != null) {
          _playHomeMusic(firstItem.neighbor!.id);
        } else {
          _resumeBgm();
        }
      }
    }
  }

  /// ➕ Infinite Lazy Loading: Appends fresh unseen homes, games, stories, & speaking challenges seamlessly
  Future<void> _loadMoreFeedItems() async {
    if (_isLoadingMore) return;
    _isLoadingMore = true;

    try {
      final bool isKid = PocketKidsService.isKidAccount;
      final List<ReelFeedItem> newBatch = [];

      if (isKid) {
        // Kids mode lazy loading: animal companion homes & rich kids communication challenges
        final kidRobots = PocketKidsRobotsData.robotsAndHomies;
        final newHomes = List<KidMate>.from(kidRobots)..shuffle(math.Random());
        final newGames =
            PocketReelsGameEngine.getKidsCommunicationGames(count: 6);
        final newSpeak =
            PocketReelsContentEngine.getKidsSpeakChallenges(count: 3);
        final newVocab = PocketReelsContentEngine.getKidsVocabCards(count: 3);

        int gIdx = 0;
        int spIdx = 0;
        int vIdx = 0;

        for (int i = 0; i < math.min(newHomes.length, 6); i++) {
          final mate = newHomes[i];
          final n = PocketNeighbor(
            id: '${mate.id}_extra_${DateTime.now().millisecondsSinceEpoch}_$i',
            name: mate.name,
            day: mate.dayLevel,
            streak: mate.dayLevel,
            rank: mate.ageGroup == '4-6' ? 'Junior Cub' : 'Star Explorer',
            paletteId: _randomPalette(mate.dayLevel),
            statusMessage: mate.bio,
            hasActiveShield: true,
            isPocketRobo: true,
            hp: 100,
            maxHp: 100,
          );
          newBatch.add(ReelFeedItem.home(n));

          if (gIdx < newGames.length) {
            newBatch.add(ReelFeedItem.game(newGames[gIdx++]));
          }
          if (vIdx < newVocab.length) {
            newBatch.add(ReelFeedItem.vocab(newVocab[vIdx++]));
          }
          if (newBatch.length % 3 == 0) {
            newBatch.add(const ReelFeedItem.ad());
          }
        }
      } else {
        _dynamicHomeBatchSeed += 30;
        final newRobots = _generateFullSpectrumHomes(
            count: 18, seedOffset: _dynamicHomeBatchSeed);
        final unseenNewRobots = _distributeWithLevelGap(
          newRobots.where((r) => !_viewedHomeIds.contains(r.id)).toList(),
          minGap: 6,
        );

        final newGames = PocketReelsGameEngine.getSpokenCommunicationGames(
          userLevel: widget.userLevel,
          count: 8,
        );
        final newVocab = PocketReelsContentEngine.getVocabCards(count: 24);

        int gIdx = 0;
        int vIdx = 0;

        for (int i = 0; i < unseenNewRobots.length; i++) {
          newBatch.add(ReelFeedItem.home(unseenNewRobots[i]));

          if (gIdx < newGames.length) {
            newBatch.add(ReelFeedItem.game(newGames[gIdx++]));
          }

          if (vIdx < newVocab.length) {
            newBatch.add(ReelFeedItem.vocab(newVocab[vIdx++]));
          }

          // 🌍 island / luxury home / planet variety + a second syllabus card
          if (i % 2 == 1) {
            newBatch.add(ReelShowcaseFeedItem(PocketReelShowcaseData.next()));
          }
          if (i % 2 == 0 && vIdx < newVocab.length) {
            newBatch.add(ReelFeedItem.vocab(newVocab[vIdx++]));
          }

          if ((i + 1) % 2 == 0) {
            newBatch.add(const ReelFeedItem.ad());
          }
        }
      }

      if (mounted && newBatch.isNotEmpty) {
        setState(() {
          _feedItems.addAll(newBatch);
        });
      }
    } catch (e) {
      debugPrint('Error lazy loading feed: $e');
    } finally {
      _isLoadingMore = false;
    }
  }

  /// 🏰 Generate rich architectural showcase houses spanning all 6 major tiers (Levels 1 to 90)
  List<PocketNeighbor> _generateFullSpectrumHomes(
      {int count = 30, int seedOffset = 0}) {
    final List<PocketNeighbor> bots = [];
    final palettes = [
      'terracotta',
      'emerald',
      'royal_gold',
      'cyber_yellow',
      'sakura',
      'mirror_glass',
      'nordic',
      'slate'
    ];
    final botNames = [
      'Zenith Explorer 🌱',
      'Aura Warden 🏡',
      'Nexus Knight 🏰',
      'Echo Scholar 🏛️',
      'Nova Strategist 💎',
      'Solar Citadel 👑',
      'Lunar Scribe 🏡',
      'Vortex Defender 🏰',
      'Phoenix Titan 🏛️',
      'Cyber Sentinel 💎',
      'Quantum Speaker 👑',
      'Starlight Master 🏛️',
      'Breeze Cottage 🌱',
      'Brick Haven 🏡',
      'Granite Keep 🏰',
      'Marble Palace 🏛️'
    ];

    // Key architectural anchor days representing all 6 visual house evolutions
    final anchorStages = [
      1, 3, 5, // Tier 1: Wooden Cabin 🌱
      10, 14, 18, 20, // Tier 2: Brick Villa 🏡
      26, 32, 38, 44, // Tier 3: Stone Fortress 🏰
      50, 56, 62, 68, // Tier 4: Imperial Manor 🏛️
      72, 78, 84, 88, // Tier 5: Cyber Citadel 💎
      90, // Tier 6: Supreme Empire 👑
    ];

    for (int i = 0; i < count; i++) {
      final stage = anchorStages[(i + seedOffset) % anchorStages.length];
      final palette = palettes[(i + stage) % palettes.length];
      final name = '${botNames[i % botNames.length]} #${seedOffset + i + 1}';
      final rank = stage >= 71
          ? 'Cyber Grandmaster'
          : (stage >= 46
              ? 'Imperial Sovereign'
              : (stage >= 21
                  ? 'Stone Commander'
                  : (stage >= 8 ? 'Villa Resident' : 'Pioneer Scout')));

      bots.add(
        PocketNeighbor(
          id: 'full_spec_robot_${seedOffset}_${stage}_$i',
          name: name,
          day: stage,
          streak: math.max(1, (stage * 0.4).round()),
          rank: rank,
          paletteId: palette,
          isMe: false,
          hasActiveShield: (i % 2 == 0),
          statusMessage: (PocketLearningTrackService.isPsc
                  ? _pscStatusQuotes
                  : _statusQuotes)[
              (i + seedOffset) %
                  (PocketLearningTrackService.isPsc
                      ? _pscStatusQuotes.length
                      : _statusQuotes.length)],
          isPocketRobo: true,
          hp: 100,
          maxHp: 100,
          isDamaged: false,
        ),
      );
    }
    return bots;
  }

  /// 🔀 Smart Level-Gap Shuffler: Guarantees a minimum gap of at least 6 to 15 levels
  /// between any two adjacent houses in the feed (User Audio Directive).
  /// This ensures that after a Level 1 Wooden Cabin, the next house is a higher tier
  /// (e.g. Level 18 Brick Villa, Level 52 Imperial Manor, Level 88 Cyber Citadel)
  /// so each swipe displays fresh, non-repetitive architecture!
  List<PocketNeighbor> _distributeWithLevelGap(List<PocketNeighbor> source,
      {int minGap = 6}) {
    if (source.length <= 2) return source;

    final pool = List<PocketNeighbor>.from(source)..shuffle(math.Random());
    final List<PocketNeighbor> result = [];

    // Pick first item
    result.add(pool.removeAt(0));

    while (pool.isNotEmpty) {
      final lastDay = result.last.day;

      // Find candidates with at least minGap level difference
      final validIdx =
          pool.indexWhere((n) => (n.day - lastDay).abs() >= minGap);

      if (validIdx != -1) {
        result.add(pool.removeAt(validIdx));
      } else {
        // Fallback: pick the item in the pool with the largest level distance from lastDay
        int bestIdx = 0;
        int maxDist = -1;
        for (int i = 0; i < pool.length; i++) {
          final dist = (pool[i].day - lastDay).abs();
          if (dist > maxDist) {
            maxDist = dist;
            bestIdx = i;
          }
        }
        result.add(pool.removeAt(bestIdx));
      }
    }

    return result;
  }

  String _randomPalette(int day) {
    const palettes = [
      'terracotta',
      'slate',
      'nordic',
      'sakura',
      'emerald',
      'cyber'
    ];
    return palettes[day % palettes.length];
  }

  void _onAttackTapped(
      PocketNeighbor neighbor, _CosmicReelAtmosphere atmosphere) async {
    if (_protectedHomeIds.contains(neighbor.id)) {
      HapticFeedback.heavyImpact();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF1E3A8A),
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
          content: Row(
            children: [
              const Text('🏛️', style: TextStyle(fontSize: 20)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  '${neighbor.name}\'s Citadel is under Presidential Protection! Defended by the Sovereign Guard for 48 hours.',
                  style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 13,
                      fontWeight: FontWeight.w600),
                ),
              ),
            ],
          ),
          duration: const Duration(seconds: 3),
        ),
      );
      return;
    }

    HapticFeedback.heavyImpact();
    // 🪐 Guarantee Citadel page loads the exact planet shown on this reel slide (Venus, Neptune, Mars, etc.)
    final effectivePlanetCode =
        (neighbor.planetCode != null && neighbor.planetCode!.isNotEmpty)
            ? neighbor.planetCode!
            : atmosphere.planetCode;
    final effectivePlanetName =
        (neighbor.planetName != null && neighbor.planetName!.isNotEmpty)
            ? neighbor.planetName!
            : atmosphere.planetName;
    final effectiveIslandName =
        (neighbor.islandName != null && neighbor.islandName!.isNotEmpty)
            ? neighbor.islandName!
            : atmosphere.islandName;

    final updatedNeighbor = neighbor.copyWith(
      planetCode: effectivePlanetCode,
      planetName: effectivePlanetName,
      islandName: effectiveIslandName,
    );

    await PocketCitadelAttackPage.openForUser(
      context,
      userId: neighbor.id,
      neighbor: updatedNeighbor,
      attackerDay: widget.userLevel,
      preferredPlanetCode: effectivePlanetCode,
      preferredPlanetName: effectivePlanetName,
    );
    if (mounted && _currentlyPlayingHouseId != null) {
      _playHomeMusic(_currentlyPlayingHouseId!);
    }
  }

  Future<void> _onSendMateRequest(PocketNeighbor neighbor) async {
    HapticFeedback.mediumImpact();

    if (PocketKidsService.isKidAccount) {
      if (PocketKidsService.isMate(neighbor.id)) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: const Color(0xFF1E293B),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
              content: Row(
                children: [
                  const Text('🦁', style: TextStyle(fontSize: 18)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'You and ${neighbor.name} are already Pocket Mates! 🎈',
                      style:
                          GoogleFonts.outfit(color: Colors.white, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
          );
        }
        return;
      }

      await PocketKidsService.sendMateRequest(neighbor.id);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: const Color(0xFF1E1B4B),
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
              side: const BorderSide(color: Color(0xFF38BDF8), width: 1.2),
            ),
            content: Row(
              children: [
                const Text('🦁', style: TextStyle(fontSize: 20)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'Animal Mate request sent to ${neighbor.name}! 🌟',
                    style: GoogleFonts.outfit(
                      color: const Color(0xFF7DD3FC),
                      fontSize: 13,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }
      return;
    }

    final currentUserId = _supabase.auth.currentUser?.id;
    if (currentUserId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please log in to connect with Mates')),
      );
      return;
    }

    final isAlreadyMate =
        await PocketMateService.isMate(currentUserId, neighbor.id);
    if (isAlreadyMate) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: const Color(0xFF1E293B),
            behavior: SnackBarBehavior.floating,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            content: Row(
              children: [
                const Text('🤝', style: TextStyle(fontSize: 18)),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    'You and ${neighbor.name} are already Pocket Mates!',
                    style:
                        GoogleFonts.outfit(color: Colors.white, fontSize: 13),
                  ),
                ),
              ],
            ),
          ),
        );
      }
      return;
    }

    final success = await PocketMateService.sendMateRequest(
      senderId: currentUserId,
      receiverId: neighbor.id,
      contextType: 'homes_reels',
      message:
          'Saw your Citadel Home and wants to connect as your Pocket Mate! 🏰',
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF1E293B),
          behavior: SnackBarBehavior.floating,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          content: Row(
            children: [
              const Text('🤝', style: TextStyle(fontSize: 18)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  success
                      ? 'Mate request sent to ${neighbor.name}!'
                      : 'Could not send request right now.',
                  style: GoogleFonts.outfit(color: Colors.white, fontSize: 13),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }

  Future<void> _onSendPocketTalkRequest(PocketNeighbor neighbor) async {
    final currentUserId = _supabase.auth.currentUser?.id;
    if (currentUserId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Please log in to start a Poket Talk Pact')),
      );
      return;
    }
    HapticFeedback.heavyImpact();

    final pact = await PocketTalkPactService.requestPact(
      myId: currentUserId,
      otherUserId: neighbor.id,
    );

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: const Color(0xFF2C2407),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
            side: BorderSide(
                color: const Color(0xFFFFD600).withValues(alpha: 0.5)),
          ),
          content: Row(
            children: [
              const Text('⚡', style: TextStyle(fontSize: 20)),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  pact != null
                      ? '⚡ 4-Day Spoken Pact invite sent to ${neighbor.name}!'
                      : 'Poket Talk invite sent to ${neighbor.name}!',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFFFFD600),
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }
  }

  /// ✨ Opens Add to Vibes & Share modal for Homes
  void _onShareHomeTapped(PocketNeighbor neighbor) {
    PocketFeedVibeShareSheet.show(
      context,
      neighbor: neighbor,
      onSharedSuccessfully: () {
        HapticFeedback.mediumImpact();
      },
    );
  }

  /// ✨ Opens Add to Vibes & Share modal for Games
  void _onShareGameTapped(ReelGameCard gameCard) {
    PocketFeedVibeShareSheet.show(
      context,
      gameCard: gameCard,
      onSharedSuccessfully: () {
        HapticFeedback.mediumImpact();
      },
    );
  }

  void _recordHomeViewed(String houseId) {
    _cachedGlobalViewedHomeIds.add(houseId);
    if (_viewedHomeIds.add(houseId)) {
      SharedPreferences.getInstance().then((prefs) {
        prefs.setStringList('pm_viewed_homes_ids', _viewedHomeIds.toList());
      });
    }
  }

  void _recordItemViewed(ReelFeedItem item) {
    if (item.type == ReelItemType.home && item.neighbor != null) {
      _recordHomeViewed(item.neighbor!.id);
    } else if (item.type == ReelItemType.game && item.gameCard != null) {
      PocketReelsGameEngine.markGameViewed(item.gameCard!.id);
    } else if (item.type == ReelItemType.story && item.storyCard != null) {
      PocketReelsContentEngine.markContentViewed(item.storyCard!.id);
    } else if (item.type == ReelItemType.interview &&
        item.interviewCard != null) {
      PocketReelsContentEngine.markContentViewed(item.interviewCard!.id);
    } else if (item.type == ReelItemType.speakChallenge &&
        item.speakChallengeCard != null) {
      PocketReelsContentEngine.markContentViewed(item.speakChallengeCard!.id);
    } else if (item.type == ReelItemType.vocabCard && item.vocabCard != null) {
      PocketReelsContentEngine.markContentViewed(item.vocabCard!.id);
    }
  }

  @override
  Widget build(BuildContext context) {
    // ⚡ ZERO SPINNER / HIGH OPTIMIZATION (User Audio Directive):
    // Feed is pre-loaded on frame 1. Never show blocking spinner or "Discovering Homes & Challenges".
    if (_feedItems.isEmpty) {
      _feedItems = _generateInstantSeedFeed();
      // Auto-record the first house as viewed after 1.5 seconds so if user watches even 1 sec, it won't repeat!
      if (_feedItems.isNotEmpty) {
        Future.delayed(const Duration(milliseconds: 1500), () {
          if (mounted && _feedItems.isNotEmpty) {
            _recordItemViewed(_feedItems[0]);
          }
        });
      }
    }

    if (_feedItems.isEmpty) {
      return Container(
        color: const Color(0xFF070B0D),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text('🏘️', style: TextStyle(fontSize: 48)),
              const SizedBox(height: 16),
              Text(
                'All caught up with neighbor homes!',
                style: GoogleFonts.outfit(color: Colors.white, fontSize: 16),
              ),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () {
                  _viewedHomeIds.clear();
                  _refreshFeedList();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFFC00),
                  foregroundColor: Colors.black,
                ),
                child: const Text('Explore More Homes'),
              ),
            ],
          ),
        ),
      );
    }

    // 📜 Clean, unblocked full-screen vertical PageView
    final canGoBack = Navigator.canPop(context) || widget.onBackToChat != null;
    final bool isVip = PocketAdMobService.instance.isUserVipSync();
    final List<ReelFeedItem> visibleItems = isVip
        ? _feedItems.where((e) => e.type != ReelItemType.ad).toList()
        : _feedItems;

    return Scaffold(
      backgroundColor: const Color(0xFF070B0D),
      body: Stack(
        children: [
          if (_activeTopMode == 1)
            PocketAudioLearningLibrary(
              onOpenHomes: () => setState(() => _activeTopMode = 0),
            )
          else
            PageView.builder(
              controller: _verticalPageController,
              scrollDirection: Axis.vertical,
              physics: const BouncingScrollPhysics(),
              itemCount: visibleItems.length,
              onPageChanged: (index) {
                HapticFeedback.selectionClick();
                _stopAllAudioAndSpeech();

                // Track viewed items and handle ambient music
                final item = visibleItems[index];
                _recordItemViewed(item);

                if (item.type == ReelItemType.home && item.neighbor != null) {
                  _playHomeMusic(item.neighbor!.id);
                } else {
                  // Keep background music running smoothly across games, challenges & vibes!
                  if (!_isHomesAudioMuted &&
                      !PocketGameAudioService.instance.isPlayingNotifier.value) {
                    _resumeBgm();
                  }
                }

                // Infinite lazy loading when near the end
                if (index >= visibleItems.length - 4) {
                  _loadMoreFeedItems();
                }
              },
              itemBuilder: (context, index) {
                final item = visibleItems[index];
                if (item.type == ReelItemType.game && item.gameCard != null) {
                  return _buildInteractiveGameSlide(item.gameCard!, index);
                } else if (item.type == ReelItemType.vibe &&
                    item.vibeCard != null) {
                  return _buildVibeReelSlide(item.vibeCard!, index);
                } else if (item.type == ReelItemType.story &&
                    item.storyCard != null) {
                  return _buildStorySlide(item.storyCard!, index);
                } else if (item.type == ReelItemType.interview &&
                    item.interviewCard != null) {
                  return _buildInterviewSlide(item.interviewCard!, index);
                } else if (item.type == ReelItemType.speakChallenge &&
                    item.speakChallengeCard != null) {
                  return _buildSpeakChallengeSlide(
                      item.speakChallengeCard!, index);
                } else if (item.type == ReelItemType.vocabCard &&
                    item.vocabCard != null) {
                  return _buildVocabSlide(item.vocabCard!, index);
                } else if (item.type == ReelItemType.presidentPoster &&
                    item.presidentPoster != null) {
                  return _buildPresidentPosterSlide(item.presidentPoster!, index);
                } else if (item.type == ReelItemType.presidentTop10 &&
                    item.presidentTop10Entries != null) {
                  return _buildPresidentTop10HomesSlide(
                      item.presidentTop10Entries!, index);
                } else if (item is ReelShowcaseFeedItem) {
                  return PocketReelShowcaseSlide(card: item.card);
                } else if (item.type == ReelItemType.ad) {
                  return _buildNativeAdReelSlide(index);
                }
                return _buildHouseReelSlide(item.neighbor!, index);
              },
            ),

          // 🏠 Homes | 🎧 Audio Segmented Switcher (Top Center)
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            left: 64,
            right: 64,
            child: Center(
              child: Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.70),
                  borderRadius: BorderRadius.circular(999),
                  border: Border.all(color: Colors.white24, width: 1.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.40),
                      blurRadius: 10,
                      offset: const Offset(0, 3),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: () {
                        if (_activeTopMode == 0) return;
                        HapticFeedback.selectionClick();
                        setState(() => _activeTopMode = 0);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 13, vertical: 6),
                        decoration: BoxDecoration(
                          color: _activeTopMode == 0
                              ? const Color(0xFFFFFC00)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          '🏠 Homes',
                          style: GoogleFonts.outfit(
                            color: _activeTopMode == 0
                                ? Colors.black
                                : Colors.white70,
                            fontWeight: FontWeight.w900,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 2),
                    GestureDetector(
                      onTap: () {
                        if (_activeTopMode == 1) return;
                        HapticFeedback.selectionClick();
                        _stopAllAudioAndSpeech();
                        setState(() => _activeTopMode = 1);
                      },
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 13, vertical: 6),
                        decoration: BoxDecoration(
                          color: _activeTopMode == 1
                              ? const Color(0xFF1DB954)
                              : Colors.transparent,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          '🎧 Audio',
                          style: GoogleFonts.outfit(
                            color: _activeTopMode == 1
                                ? Colors.black
                                : Colors.white70,
                            fontWeight: FontWeight.w900,
                            fontSize: 12,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // 🔙 Back Button Header (Instagram Reels style floating back pill)
          if (canGoBack)
            Positioned(
              top: MediaQuery.of(context).padding.top + 8,
              left: 14,
              child: GestureDetector(
                onTap: () {
                  HapticFeedback.lightImpact();
                  if (Navigator.canPop(context)) {
                    Navigator.pop(context);
                  } else if (widget.onBackToChat != null) {
                    widget.onBackToChat!();
                  }
                },
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black.withValues(alpha: 0.65),
                    border: Border.all(color: Colors.white24, width: 1.2),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.4),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: const Center(
                    child: Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Colors.white,
                      size: 18,
                    ),
                  ),
                ),
              ),
            ),

          // 🔊 Ambient Music Speaker Toggle Button (Top Right - Speaker Icon Only, User Audio Directive)
          Positioned(
            top: MediaQuery.of(context).padding.top + 8,
            right: 14,
            child: ValueListenableBuilder<bool>(
              valueListenable: PocketGameAudioService.instance.isMutedNotifier,
              builder: (context, isMuted, _) {
                final effectiveMuted = _isHomesAudioMuted || isMuted;
                return GestureDetector(
                  onTap: _toggleBgmMute,
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.65),
                      border: Border.all(
                        color: effectiveMuted
                            ? Colors.white24
                            : const Color(0xFFFFFC00).withValues(alpha: 0.7),
                        width: 1.2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: (effectiveMuted
                                  ? Colors.black
                                  : const Color(0xFFFFFC00))
                              .withValues(alpha: 0.35),
                          blurRadius: 10,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Center(
                      child: Icon(
                        effectiveMuted
                            ? Icons.volume_off_rounded
                            : Icons.volume_up_rounded,
                        color: effectiveMuted
                            ? Colors.white60
                            : const Color(0xFFFFFC00),
                        size: 20,
                      ),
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

  /// 📢 Native Ad Reel Slide styled like an aesthetic full-screen sponsor reel (Instagram Reels standard)
  Widget _buildNativeAdReelSlide(int index) {
    return FutureBuilder<bool>(
      future: _isVipFuture,
      builder: (context, snapshot) {
        if (snapshot.data == true) {
          return const SizedBox.shrink(); // 100% ad-free for VIPs
        }
        // ⚡ Preload next reel ad once instead of every rebuild
        if (!_hasPreloadedReelAd) {
          _hasPreloadedReelAd = true;
          PocketAdPreloadManager.instance
              .preloadForPlacement(PocketAdPlacement.reels);
        }

        final topPadding = MediaQuery.of(context).padding.top;
        final bottomPadding = MediaQuery.of(context).padding.bottom;

        return Container(
          color: const Color(0xFF090D16),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // 🌌 Immersive Ambient Backdrop
              Positioned.fill(
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        Color(0xFF0A0F1D),
                        Color(0xFF0F172A),
                        Color(0xFF060913),
                      ],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                  ),
                ),
              ),

              // Ambient background glows
              Positioned(
                top: MediaQuery.of(context).size.height * 0.22,
                left: -60,
                child: Container(
                  width: 240,
                  height: 240,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF3B82F6).withValues(alpha: 0.08),
                  ),
                ),
              ),
              Positioned(
                bottom: MediaQuery.of(context).size.height * 0.22,
                right: -60,
                child: Container(
                  width: 260,
                  height: 260,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF10B981).withValues(alpha: 0.08),
                  ),
                ),
              ),

              // 🌟 Header: Sponsored pill & VIP badge
              Positioned(
                top: topPadding + 14,
                left: 18,
                right: 18,
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.55),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                            color: Colors.white.withValues(alpha: 0.15)),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFB300),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'Ad',
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 10,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.4,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(
                            'Sponsored',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Spacer(),
                    // 👑 VIP shortcut chip
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                              builder: (_) => const SubscriptionPage()),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 5),
                        decoration: BoxDecoration(
                          color:
                              const Color(0xFFFFD700).withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: const Color(0xFFFFD700)
                                  .withValues(alpha: 0.4)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.star_rounded,
                                color: Color(0xFFFFD700), size: 14),
                            const SizedBox(width: 4),
                            Text(
                              '₹99/mo • No Ads',
                              style: GoogleFonts.outfit(
                                color: const Color(0xFFFFD700),
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // 📱 Centered High-Impact Native Ad Card (Dual-Network: Meta Audience Network & Google AdMob)
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      (index % 2 == 1)
                          ? const PocketMetaNativeFeedCard()
                          : PocketNativeAdCard(
                              placement: PocketAdPlacement.reels,
                              margin: EdgeInsets.zero,
                              onStatusChange: (status, details) {
                                if (status == 'FAILED' ||
                                    status == 'VIP_BLOCKED') {
                                  if (!_skippedAdIndices.contains(index)) {
                                    _skippedAdIndices.add(index);
                                    Future.delayed(
                                        const Duration(milliseconds: 250), () {
                                      if (mounted) {
                                        _scrollToNextReel();
                                      }
                                    });
                                  }
                                }
                              },
                            ),
                      const SizedBox(height: 12),
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (_) => const SubscriptionPage()),
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: const Color(0xFF131726),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                              color: const Color(0xFFFFD700)
                                  .withValues(alpha: 0.4),
                            ),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text('👑', style: TextStyle(fontSize: 13)),
                              const SizedBox(width: 6),
                              Text(
                                'Pay ₹99/mo • Remove All Ads',
                                style: GoogleFonts.outfit(
                                  color: const Color(0xFFFFD700),
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(width: 4),
                              const Icon(Icons.arrow_forward_rounded,
                                  color: Color(0xFFFFD700), size: 14),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // 🧭 Modern Floating Home Progress & Next Button
              Positioned(
                bottom: bottomPadding + 20,
                left: 20,
                right: 20,
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: _scrollToNextReel,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 12),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E293B).withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                          color: Colors.white.withValues(alpha: 0.12)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.3),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Continue Home',
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.3,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: Color(0xFF6EE7B7),
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  /// 🏡 House Reel Slide with authentic Citadel scenery (Day Meadow & Night Twilight)
  Widget _buildHouseReelSlide(PocketNeighbor neighbor, int index) {
    final screenH = MediaQuery.of(context).size.height;
    final isPresident = neighbor.id == 'pocket_president';
    final atmosphere = _getCosmicAtmosphere(neighbor, index);

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: _scrollToNextReel,
      child: Stack(
        children: [
          // 🌄 1. Dynamic Planetary / Island Celestial Scenery (Jupiter, Mars, Earth, Moon, etc.)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: atmosphere.skyGradient,
                  stops: const [0.0, 0.40, 0.65, 1.0],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Stack(
                children: [
                  Positioned(
                    top: 35,
                    right: 25,
                    child: Opacity(
                      opacity: 0.9,
                      child: atmosphere.skyProps,
                    ),
                  ),
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    height: screenH * 0.46,
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: atmosphere.groundGradient,
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(32),
                          topRight: Radius.circular(32),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 🪐 Cosmic Planet / Island Atmosphere Mode Pill
          Positioned(
            top: MediaQuery.of(context).padding.top + 16,
            right: 18,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: Colors.black.withValues(alpha: 0.65),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: atmosphere.badgeBorderColor.withValues(alpha: 0.8),
                  width: 1.2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: atmosphere.badgeBorderColor.withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(atmosphere.badgeEmoji,
                      style: const TextStyle(fontSize: 12.5)),
                  const SizedBox(width: 5),
                  Text(
                    atmosphere.badgeTitle,
                    style: GoogleFonts.outfit(
                      color: atmosphere.badgeColor,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.6,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 🏠 2. The Fixed 2D Citadel House (Admin Office / Luxury Home / Level House)
          Positioned(
            top: 60,
            left: 0,
            right: 0,
            height: screenH * 0.48,
            child: Center(
              child: SizedBox(
                width: MediaQuery.of(context).size.width * 0.94,
                child: neighbor.id == PocketMateService.masterAdminUserId
                    ? const CustomPaint(
                        painter: PoketMatesOfficePainter(
                          ambientProg: 0.25,
                          isNight: false,
                        ),
                      )
                    : ValueListenableBuilder<List<LuxuryHomeModel>>(
                        valueListenable:
                            LuxuryHomeService.instance.homesNotifier,
                        builder: (context, homes, _) {
                          final luxuryHome = isPresident
                              ? null
                              : LuxuryHomeService.instance
                                  .getCachedOwnedHomeForUser(neighbor.id);
                          if (luxuryHome != null) {
                            return LuxuryHomeArtworkWidget(
                              slug: luxuryHome.slug,
                              isDamaged: neighbor.isDamaged,
                            );
                          }
                          return FlameEnglishHouseWidget(
                            currentDay: neighbor.day,
                            streak: neighbor.streak,
                            isDamaged: neighbor.isDamaged,
                            houseId: neighbor.id,
                            paletteId: neighbor.paletteId,
                            isPresident: isPresident,
                          );
                        },
                      ),
              ),
            ),
          ),

          // 🏛️ Presidential Protection Overlay Badge
          if (_protectedHomeIds.contains(neighbor.id))
            Positioned(
              top: MediaQuery.of(context).padding.top + 58,
              left: 14,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E3A8A).withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: const Color(0xFF60A5FA),
                    width: 1.2,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF3B82F6).withValues(alpha: 0.35),
                      blurRadius: 10,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text('🏛️', style: TextStyle(fontSize: 14)),
                    const SizedBox(width: 5),
                    Text(
                      'Presidential Protection 🛡️',
                      style: GoogleFonts.outfit(
                        color: const Color(0xFF93C5FD),
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ],
                ),
              ),
            ),

          // Vignette subtle gradient for reel contrast
          Positioned.fill(
            child: IgnorePointer(
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withValues(alpha: 0.4),
                      Colors.transparent,
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.88),
                    ],
                    stops: const [0.0, 0.12, 0.55, 1.0],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
              ),
            ),
          ),

          // 🛡️ 3. Right Side Floating Action Column (ATTACK + DOORBELL + VIBES/SHARE + HP)
          Positioned(
            right: 14,
            bottom: 25,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // ⚔️ GLOWING ATTACK BUTTON
                AnimatedBuilder(
                  animation: _pulseController,
                  builder: (context, child) {
                    final scale = 1.0 + (_pulseController.value * 0.08);
                    return Transform.scale(
                      scale: scale,
                      child: GestureDetector(
                        onTap: () => _onAttackTapped(neighbor, atmosphere),
                        child: Container(
                          width: 58,
                          height: 58,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFFFC00), Color(0xFFFF3D00)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: const Color(0xFFFFFC00)
                                    .withValues(alpha: 0.5),
                                blurRadius: 18,
                                spreadRadius: 2,
                              ),
                            ],
                            border: Border.all(color: Colors.white, width: 2),
                          ),
                          child: const Center(
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text('⚔️', style: TextStyle(fontSize: 20)),
                                Text(
                                  'ATTACK',
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 8,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: 0.5,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 14),

                // 🤝 Mates Request Button (User Audio Directive: Doorbell replaced with Mates request)
                GestureDetector(
                  onTap: () => _onSendMateRequest(neighbor),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.7),
                      border: Border.all(color: Colors.white24, width: 1.2),
                    ),
                    child: const Center(
                      child: Text('🤝', style: TextStyle(fontSize: 18)),
                    ),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Mates',
                  style: GoogleFonts.outfit(
                    color: Colors.white70,
                    fontSize: 9.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 14),

                // ⚡ Poket Talk Pact Request Button (User Audio Directive: strictly for human peers, hide on robots)
                if (!neighbor.isPocketRobo &&
                    !PocketRobotService.isRobotId(neighbor.id) &&
                    !neighbor.id.startsWith('robot_')) ...[
                  GestureDetector(
                    onTap: () => _onSendPocketTalkRequest(neighbor),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.black.withValues(alpha: 0.7),
                        border: Border.all(
                          color: const Color(0xFFFFD600).withValues(alpha: 0.6),
                          width: 1.2,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color:
                                const Color(0xFFFFD600).withValues(alpha: 0.25),
                            blurRadius: 8,
                            spreadRadius: -1,
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Text('⚡', style: TextStyle(fontSize: 18)),
                      ),
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'Poket Talk',
                    style: GoogleFonts.outfit(
                      color: const Color(0xFFFFD600),
                      fontSize: 9.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 14),
                ],

                // 🟢 Energetic Bouncing/Jumping Green Arrow Button (User Audio Directive: tap to advance)
                _buildJumpingArrowButton(size: 46),
                const SizedBox(height: 14),

                // ✈️ Minimal Share Button (Instagram Reels style)
                GestureDetector(
                  onTap: () => _onShareHomeTapped(neighbor),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.7),
                      border: Border.all(color: Colors.white24, width: 1.2),
                    ),
                    child: const Center(
                      child: Icon(Icons.share_outlined,
                          color: Colors.white, size: 20),
                    ),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Share',
                  style: GoogleFonts.outfit(
                    color: Colors.white70,
                    fontSize: 9.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 14),

                // 🛡️ Citadel & User Safety Menu (Report / Block)
                GestureDetector(
                  onTap: () => _showNeighborSafetyMenu(neighbor),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.7),
                      border: Border.all(color: Colors.white24, width: 1.2),
                    ),
                    child: const Center(
                      child: Icon(Icons.more_vert_rounded,
                          color: Colors.white70, size: 20),
                    ),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Options',
                  style: GoogleFonts.outfit(
                    color: Colors.white70,
                    fontSize: 9.5,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                // 🏛️ Presidential Protection status pill (shown only if protected; 100% indicator removed per User Directive)
                if (_protectedHomeIds.contains(neighbor.id)) ...[
                  const SizedBox(height: 14),
                  Container(
                    width: 46,
                    padding: const EdgeInsets.symmetric(vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1E3A8A).withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: const Color(0xFF60A5FA),
                        width: 1,
                      ),
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text('🏛️', style: TextStyle(fontSize: 13)),
                        const SizedBox(height: 1),
                        Text(
                          'Shield',
                          style: GoogleFonts.outfit(
                            color: const Color(0xFF93C5FD),
                            fontSize: 8.5,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),

          // 👤 4. Bottom Left Resident Profile Overlay
          Positioned(
            left: 16,
            right: 88,
            bottom: 20,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Avatar with Story Circle & Name Row
                Row(
                  children: [
                    // Animated gradient story ring around avatar
                    Container(
                      width: 48,
                      height: 48,
                      padding: const EdgeInsets.all(2.5),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const SweepGradient(
                          colors: [
                            Color(0xFFFF007A),
                            Color(0xFFFFFC00),
                            Color(0xFF00F0FF),
                            Color(0xFFFF007A),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color:
                                const Color(0xFFFF007A).withValues(alpha: 0.35),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: Color(0xFF070B0D),
                        ),
                        padding: const EdgeInsets.all(2),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(22),
                          child: PocketKidsService.isKidAccount &&
                                  PocketKidsRobotsData.robotsAndHomies
                                      .any((m) => m.id == neighbor.id)
                              ? Center(
                                  child: Text(
                                    PocketKidsRobotsData.robotsAndHomies
                                        .firstWhere((m) => m.id == neighbor.id)
                                        .avatar,
                                    style: const TextStyle(fontSize: 22),
                                  ),
                                )
                              : (neighbor.id == 'king_lion'
                                  ? const Center(
                                      child: Text('🦁',
                                          style: TextStyle(fontSize: 22)))
                                  : VectorAvatarWidget(
                                      config: VectorAvatarConfig
                                          .getEvolutionAvatarForStage(
                                              neighbor.day),
                                      size: 40,
                                    )),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  neighbor.name,
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (neighbor.isPocketRobo) ...[
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 5, vertical: 1.5),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF4338CA),
                                    borderRadius: BorderRadius.circular(6),
                                    border: Border.all(
                                      color: const Color(0xFF818CF8),
                                      width: 0.8,
                                    ),
                                  ),
                                  child: const Text(
                                    '🤖',
                                    style: TextStyle(fontSize: 11),
                                  ),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 2),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 6, vertical: 2),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFFC00)
                                      .withValues(alpha: 0.15),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                    color: const Color(0xFFFFFC00)
                                        .withValues(alpha: 0.4),
                                    width: 0.8,
                                  ),
                                ),
                                child: Text(
                                  '🔥 Day ${neighbor.day}',
                                  style: GoogleFonts.outfit(
                                    color: const Color(0xFFFFFC00),
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '• ${neighbor.rank}',
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              const Icon(Icons.location_on_rounded,
                                  size: 11.5, color: Color(0xFFFFD700)),
                              const SizedBox(width: 3),
                              Flexible(
                                child: Text(
                                  '${atmosphere.planetName} • ${atmosphere.islandName}',
                                  style: GoogleFonts.outfit(
                                    color: const Color(0xFFFFD700)
                                        .withValues(alpha: 0.95),
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Status Quote Bubble
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Text(
                    neighbor.statusMessage,
                    style: GoogleFonts.inter(
                      color: Colors.white.withValues(alpha: 0.9),
                      fontSize: 12,
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                // 🎵 Ambient House Music Track Pill
                Builder(
                  builder: (context) {
                    final track = HomeMusicTracks.getTrackForHouse(neighbor.id);
                    return Container(
                      margin: const EdgeInsets.only(bottom: 6),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3.5),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.5),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: Colors.white12, width: 0.8),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(
                            Icons.music_note_rounded,
                            color: Color(0xFFFFFC00),
                            size: 12,
                          ),
                          const SizedBox(width: 4),
                          Flexible(
                            child: Text(
                              '${track.title} • ${track.genre}',
                              style: GoogleFonts.outfit(
                                color: Colors.white.withValues(alpha: 0.85),
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),

                // Swipe Up Hint
                Row(
                  children: [
                    const Icon(Icons.keyboard_arrow_up_rounded,
                        color: Colors.white38, size: 16),
                    const SizedBox(width: 4),
                    Text(
                      'Swipe up for next Reel',
                      style: GoogleFonts.outfit(
                        color: Colors.white38,
                        fontSize: 10.5,
                        letterSpacing: 0.3,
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
  }

  /// 🛡️ Safety Menu for Citadel Homesteads (Apple/Play Store UGC Compliance)
  void _showNeighborSafetyMenu(PocketNeighbor neighbor) {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (bottomSheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 12),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  children: [
                    const Icon(Icons.shield_outlined,
                        color: Colors.amber, size: 22),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Citadel Safety & Moderation',
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              const Divider(color: Colors.white12),
              ListTile(
                leading: const Icon(Icons.flag_outlined, color: Colors.amber),
                title: Text(
                  'Report Citadel / Player',
                  style: GoogleFonts.outfit(
                      color: Colors.white, fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  'Report offensive house name, bio, or abusive behavior',
                  style:
                      GoogleFonts.outfit(color: Colors.white54, fontSize: 12),
                ),
                onTap: () {
                  Navigator.pop(bottomSheetContext);
                  ReportHelper.showReportDialog(
                    context: context,
                    contentType: 'citadel_homestead',
                    contentId: neighbor.id,
                    contentTitle: "${neighbor.name}'s Citadel",
                  );
                },
              ),
              ListTile(
                leading:
                    const Icon(Icons.block_outlined, color: Colors.redAccent),
                title: Text(
                  'Block ${neighbor.name}',
                  style: GoogleFonts.outfit(
                      color: Colors.redAccent, fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  'Hide this Citadel homestead and prevent all interactions',
                  style:
                      GoogleFonts.outfit(color: Colors.white54, fontSize: 12),
                ),
                onTap: () {
                  Navigator.pop(bottomSheetContext);
                  ReportHelper.blockUser(
                    context: context,
                    targetUserId: neighbor.id,
                    targetUserName: neighbor.name,
                    onBlocked: () {
                      if (mounted) {
                        setState(() {
                          _feedItems.removeWhere(
                              (item) => item.neighbor?.id == neighbor.id);
                        });
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                                '${neighbor.name} blocked and removed from feed'),
                            backgroundColor: Colors.redAccent,
                          ),
                        );
                      }
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// 🎮 Interactive Multi-Type Mini-Game Slide (Clean non-blocking parent scrolling - User Audio Directive)
  Widget _buildInteractiveGameSlide(ReelGameCard card, int index) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: _scrollToNextReel,
      child: Stack(
        children: [
          // 📜 Warm Kraft Cardboard Backdrop (Scrapbook Card Theme)
          Positioned.fill(
            child: Container(
              color: const Color(0xFFDECDB4),
              child: CustomPaint(painter: _ReelKraftCardboardPainter()),
            ),
          ),

          // Main Game Content (Scrapbook Framed Card, centered)
          Positioned.fill(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 68, 44),
                child: Center(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 420),
                      padding: const EdgeInsets.fromLTRB(16, 20, 16, 18),
                      decoration: BoxDecoration(
                        color: const Color(0xFF131A29),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: const Color(0xFFFAF7F0),
                          width: 4.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.28),
                            blurRadius: 18,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Stack(
                        clipBehavior: Clip.none,
                        children: [
                          _buildGameContentForType(card),
                          Positioned(
                            top: -28,
                            left: 6,
                            child: _buildReelSilverPaperclip(),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Bottom Centered Subtle Swipe Up Hint
          Positioned(
            bottom: 16,
            left: 0,
            right: 0,
            child: Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.keyboard_arrow_up_rounded,
                      color: Color(0xFF6B5744), size: 16),
                  const SizedBox(width: 4),
                  Text(
                    'Swipe up for next Reel',
                    style: GoogleFonts.outfit(
                      color: const Color(0xFF5A4838),
                      fontSize: 10.5,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.3,
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Bottom-Right Floating Jumping Arrow & Minimal Share Button
          Positioned(
            right: 18,
            bottom: 24,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 🟢 Energetic Bouncing/Jumping Green Arrow Button (User Audio Directive: tap to advance)
                _buildJumpingArrowButton(size: 46),
                const SizedBox(height: 14),

                // ✈️ Minimal Share Button (Instagram style)
                GestureDetector(
                  onTap: () => _onShareGameTapped(card),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.7),
                      border: Border.all(color: Colors.white24, width: 1.2),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: const Center(
                      child: Icon(Icons.share_outlined,
                          color: Colors.white, size: 20),
                    ),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Share',
                  style: GoogleFonts.outfit(
                    color: Colors.white70,
                    fontSize: 9.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// ✨ Public Vibe Reel Slide (User Audio Directive: multi-story tap left/right + Home Visit button)
  Widget _buildVibeReelSlide(ReelVibeCard vibe, int index) {
    return _PocketReelVibeSlideView(
      vibe: vibe,
      onNextReel: () {
        if (_verticalPageController.hasClients) {
          _verticalPageController.nextPage(
            duration: const Duration(milliseconds: 320),
            curve: Curves.easeOutCubic,
          );
        }
      },
      onPrevReel: () {
        if (_verticalPageController.hasClients && index > 0) {
          _verticalPageController.previousPage(
            duration: const Duration(milliseconds: 320),
            curve: Curves.easeOutCubic,
          );
        }
      },
      onClose: () {
        if (Navigator.canPop(context)) {
          Navigator.pop(context);
        } else if (widget.onBackToChat != null) {
          widget.onBackToChat!();
        }
      },
    );
  }

  Widget _buildGameContentForType(ReelGameCard card) {
    switch (card.gameType) {
      case ReelGameType.sentenceBuilder:
        return _buildSentenceBuilderGame(card);
      case ReelGameType.smartReply:
        return _buildSmartReplyGame(card);
      default:
        return _buildStandardChoiceGame(card);
    }
  }

  /// 🧩 1. Sentence Builder (Tap word chips to form the natural sentence)
  Widget _buildSentenceBuilderGame(ReelGameCard card) {
    final currentOrder = _sentenceBuilderUserOrder[card.id] ?? [];
    final targetWords = card.correctSentenceWords ?? card.options;
    final isChecked = _sentenceBuilderResults[card.id] != null;
    final isCorrect = _sentenceBuilderResults[card.id] == true;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Category Pill
        _buildCategoryPill(card.category),
        const SizedBox(height: 12),

        // Prompt
        Text(
          card.prompt,
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 14),

        // Assembled Sentence Box (Answer Area)
        Container(
          width: double.infinity,
          constraints: const BoxConstraints(minHeight: 64),
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B).withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isChecked
                  ? (isCorrect ? const Color(0xFF10B981) : Colors.redAccent)
                  : const Color(0xFFFFFC00).withValues(alpha: 0.4),
              width: 1.5,
            ),
          ),
          child: currentOrder.isEmpty
              ? Center(
                  child: Text(
                    'Tap words below to assemble your sentence...',
                    style:
                        GoogleFonts.inter(color: Colors.white38, fontSize: 12),
                  ),
                )
              : Wrap(
                  spacing: 6,
                  runSpacing: 6,
                  alignment: WrapAlignment.center,
                  children: currentOrder.map((word) {
                    return GestureDetector(
                      onTap: isChecked
                          ? null
                          : () {
                              HapticFeedback.selectionClick();
                              setState(() {
                                currentOrder.remove(word);
                                _sentenceBuilderUserOrder[card.id] =
                                    currentOrder;
                              });
                            },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFFC00),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          word,
                          style: GoogleFonts.outfit(
                            color: Colors.black,
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
        ),
        const SizedBox(height: 16),

        // Word Pool (Available chips)
        Wrap(
          spacing: 8,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: card.options.map((word) {
            final isUsed = currentOrder.contains(word);
            return GestureDetector(
              onTap: (isChecked || isUsed)
                  ? null
                  : () {
                      HapticFeedback.selectionClick();
                      setState(() {
                        currentOrder.add(word);
                        _sentenceBuilderUserOrder[card.id] = currentOrder;
                      });
                    },
              child: Opacity(
                opacity: isUsed ? 0.3 : 1.0,
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFF334155),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: Text(
                    word,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
        const SizedBox(height: 16),

        // Actions: Clear & Check
        if (!isChecked)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OutlinedButton(
                onPressed: () {
                  HapticFeedback.lightImpact();
                  setState(() {
                    _sentenceBuilderUserOrder[card.id] = [];
                  });
                },
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white24),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                child: const Text('Reset',
                    style: TextStyle(color: Colors.white70)),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: currentOrder.length != targetWords.length
                    ? null
                    : () async {
                        HapticFeedback.heavyImpact();
                        bool correct = true;
                        for (int i = 0; i < targetWords.length; i++) {
                          if (currentOrder[i].toLowerCase() !=
                              targetWords[i].toLowerCase()) {
                            correct = false;
                            break;
                          }
                        }
                        final wasUnanswered =
                            _sentenceBuilderResults[card.id] == null;
                        setState(() {
                          _sentenceBuilderResults[card.id] = correct;
                        });
                        PocketReelsGameEngine.markGameViewed(card.id);

                        if (wasUnanswered) {
                          if (correct) {
                            PocketGameAudioService.instance.playCorrectSound();
                            await _awardPocketScore(25);
                            if (PocketKidsService.isKidAccount) {
                              await PocketKidsService.addStars(5);
                            }
                          } else {
                            PocketGameAudioService.instance
                                .playIncorrectSound();
                          }
                        }
                      },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFFC00),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                ),
                child: const Text('Check Sentence',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          ),

        // Explanation reveal
        if (isChecked) ...[
          const SizedBox(height: 14),
          _buildExplanationBox(card, isCorrect),
        ],
      ],
    );
  }

  /// 💬 2. Smart Reply & Funny Conversation Comeback
  Widget _buildSmartReplyGame(ReelGameCard card) {
    final selectedIdx = _selectedAnswers[card.id];
    final hasAnswered = selectedIdx != null;
    final isCorrect = hasAnswered && selectedIdx == card.correctOptionIndex;
    final bool isKid = PocketKidsService.isKidAccount;
    final isTtsThis = _isTtsSpeaking && _currentTtsCardId == card.id;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _buildCategoryPill(card.category),
        const SizedBox(height: 12),

        // Context Situation
        if (card.contextSituation != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              card.contextSituation!,
              style: GoogleFonts.inter(
                  color: Colors.white70,
                  fontSize: 11.5,
                  fontStyle: FontStyle.italic),
              textAlign: TextAlign.center,
            ),
          ),

        // 💬 Chat Bubble Card with Character Avatar & Speech Bubble (Malayalam Voice Instruction)
        Container(
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B).withValues(alpha: 0.95),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: const Color(0xFF38BDF8).withValues(alpha: 0.4),
              width: 1.5,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.4),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Character Header Bar
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.25),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(18),
                    topRight: Radius.circular(18),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFC00).withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                        border: Border.all(
                            color:
                                const Color(0xFFFFFC00).withValues(alpha: 0.6),
                            width: 1.5),
                      ),
                      child: Center(
                        child: Text(
                          card.speakerAvatar ?? '💬',
                          style: const TextStyle(fontSize: 18),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            card.speakerName ?? 'Friend',
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            card.speakerRole ?? 'Incoming Message',
                            style: GoogleFonts.inter(
                              color: const Color(0xFF38BDF8),
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // 🔊 TTS Listen Button
                    GestureDetector(
                      onTap: () => _playTtsForCard(card.id, card.prompt),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 9, vertical: 5),
                        decoration: BoxDecoration(
                          color: isTtsThis
                              ? const Color(0xFFFFFC00)
                              : Colors.white.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isTtsThis
                                ? const Color(0xFFFFFC00)
                                : Colors.white24,
                          ),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              isTtsThis
                                  ? Icons.volume_up_rounded
                                  : Icons.volume_up_outlined,
                              color: isTtsThis
                                  ? Colors.black
                                  : const Color(0xFFFFFC00),
                              size: 15,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              isTtsThis ? 'Listening' : 'Listen',
                              style: GoogleFonts.outfit(
                                color: isTtsThis ? Colors.black : Colors.white,
                                fontSize: 11,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Speech Bubble Content
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 14),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0F172A).withValues(alpha: 0.8),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(4),
                      topRight: Radius.circular(14),
                      bottomLeft: Radius.circular(14),
                      bottomRight: Radius.circular(14),
                    ),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Text(
                    '"${card.prompt}"',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 16.5,
                      fontWeight: FontWeight.w600,
                      height: 1.35,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),

        Text(
          isKid
              ? '⭐ What should you say back? Pick the best reply:'
              : 'Choose the best witty / natural English reply:',
          style: GoogleFonts.outfit(
            color: isKid ? const Color(0xFFFFFC00) : Colors.white70,
            fontSize: 12,
            fontWeight: isKid ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
        const SizedBox(height: 10),

        // 4 Options
        Column(
          children: List.generate(card.options.length, (optIdx) {
            return _buildOptionTile(card, optIdx, selectedIdx);
          }),
        ),

        if (hasAnswered) ...[
          const SizedBox(height: 12),
          _buildExplanationBox(card, isCorrect),
        ],
      ],
    );
  }

  /// 🎯 3. Standard Choice Game (GapFill, Vocab, Error, Idioms)
  Widget _buildStandardChoiceGame(ReelGameCard card) {
    final selectedIdx = _selectedAnswers[card.id];
    final hasAnswered = selectedIdx != null;
    final isCorrect = hasAnswered && selectedIdx == card.correctOptionIndex;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        _buildCategoryPill(card.category),
        const SizedBox(height: 12),

        if (card.contextSituation != null)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            margin: const EdgeInsets.only(bottom: 8),
            decoration: BoxDecoration(
              color: Colors.white10,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              card.contextSituation!,
              style: GoogleFonts.inter(
                  color: Colors.white70,
                  fontSize: 11.5,
                  fontStyle: FontStyle.italic),
              textAlign: TextAlign.center,
            ),
          ),

        // Question Box
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFF1E293B).withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: hasAnswered
                  ? (isCorrect ? const Color(0xFF10B981) : Colors.redAccent)
                  : const Color(0xFFFFFC00).withValues(alpha: 0.35),
              width: 1.5,
            ),
          ),
          child: Column(
            children: [
              Text(
                card.prompt,
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  height: 1.4,
                ),
                textAlign: TextAlign.center,
              ),
              if (card.contextHint.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  card.contextHint,
                  style: GoogleFonts.inter(
                    color: const Color(0xFF38BDF8),
                    fontSize: 11,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 14),

        // Options
        Column(
          children: List.generate(card.options.length, (optIdx) {
            return _buildOptionTile(card, optIdx, selectedIdx);
          }),
        ),

        if (hasAnswered) ...[
          const SizedBox(height: 12),
          _buildExplanationBox(card, isCorrect),
        ],
      ],
    );
  }

  Widget _buildOptionTile(ReelGameCard card, int optIdx, int? selectedIdx) {
    final hasAnswered = selectedIdx != null;
    final isThisSelected = selectedIdx == optIdx;
    final isThisCorrect = optIdx == card.correctOptionIndex;

    Color borderCol = Colors.white12;
    Color bgCol = const Color(0xFF1E293B).withValues(alpha: 0.6);
    Color textCol = Colors.white;

    if (hasAnswered) {
      if (isThisCorrect) {
        borderCol = const Color(0xFF10B981);
        bgCol = const Color(0xFF10B981).withValues(alpha: 0.2);
        textCol = const Color(0xFF34D399);
      } else if (isThisSelected) {
        borderCol = Colors.redAccent;
        bgCol = Colors.redAccent.withValues(alpha: 0.2);
        textCol = Colors.redAccent;
      }
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: GestureDetector(
        onTap: () async {
          if (hasAnswered) return;
          HapticFeedback.mediumImpact();
          final wasUnanswered = _selectedAnswers[card.id] == null;
          setState(() {
            _selectedAnswers[card.id] = optIdx;
          });
          PocketReelsGameEngine.markGameViewed(card.id);

          if (wasUnanswered) {
            if (optIdx == card.correctOptionIndex) {
              PocketGameAudioService.instance.playCorrectSound();
              await _awardPocketScore(25);
              if (PocketKidsService.isKidAccount) {
                await PocketKidsService.addStars(5);
              }
            } else {
              PocketGameAudioService.instance.playIncorrectSound();
            }
          }
        },
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(
            color: bgCol,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: borderCol, width: 1.2),
          ),
          child: Row(
            children: [
              Container(
                width: 24,
                height: 24,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isThisSelected
                      ? (isThisCorrect
                          ? const Color(0xFF10B981)
                          : Colors.redAccent)
                      : Colors.white12,
                ),
                child: Center(
                  child: Text(
                    String.fromCharCode(65 + optIdx),
                    style: TextStyle(
                      color: isThisSelected ? Colors.black : Colors.white70,
                      fontWeight: FontWeight.bold,
                      fontSize: 11,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  card.options[optIdx],
                  style: GoogleFonts.outfit(
                    color: textCol,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              if (hasAnswered && isThisCorrect)
                const Icon(Icons.check_circle_rounded,
                    color: Color(0xFF10B981), size: 18),
              if (hasAnswered && isThisSelected && !isThisCorrect)
                const Icon(Icons.cancel_rounded,
                    color: Colors.redAccent, size: 18),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryPill(String category) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFC00).withValues(alpha: 0.15),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFFFFC00), width: 1),
      ),
      child: Text(
        category,
        style: GoogleFonts.outfit(
          color: const Color(0xFFFFFC00),
          fontSize: 11,
          fontWeight: FontWeight.w900,
          letterSpacing: 1.1,
        ),
      ),
    );
  }

  Widget _buildExplanationBox(ReelGameCard card, bool isCorrect) {
    final bool isKid = PocketKidsService.isKidAccount;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isCorrect
            ? const Color(0xFF10B981).withValues(alpha: 0.12)
            : Colors.redAccent.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isCorrect
              ? const Color(0xFF10B981).withValues(alpha: 0.35)
              : Colors.redAccent.withValues(alpha: 0.35),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                isCorrect ? '🎉 Great Job!' : '💡 Learning Insight:',
                style: GoogleFonts.outfit(
                  color: isCorrect ? const Color(0xFF34D399) : Colors.redAccent,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
              if (isCorrect && isKid) ...[
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFFC00),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        '⭐ +5 Stars Earned!',
                        style: TextStyle(
                          color: Colors.black,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const Spacer(),
              Text(
                '($_userNativeLanguage)',
                style: const TextStyle(color: Colors.white54, fontSize: 10),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            card.getExplanation(_userNativeLanguage),
            style: GoogleFonts.inter(
              color: Colors.white.withValues(alpha: 0.95),
              fontSize: 12,
              height: 1.3,
            ),
          ),
          if (card.funnyNote != null) ...[
            const SizedBox(height: 6),
            Text(
              card.funnyNote!,
              style: GoogleFonts.inter(
                color: const Color(0xFFFFFC00),
                fontSize: 11,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
          const SizedBox(height: 10),
          // 🚀 Smooth Next Reel Button so user is never stuck
          GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              if (_verticalPageController.hasClients) {
                _verticalPageController.nextPage(
                  duration: const Duration(milliseconds: 320),
                  curve: Curves.easeOutCubic,
                );
              }
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 9),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFFFC00), Color(0xFFFF9100)],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
                borderRadius: BorderRadius.circular(10),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFFC00).withValues(alpha: 0.3),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'CONTINUE TO NEXT HOME',
                    style: GoogleFonts.outfit(
                      color: Colors.black,
                      fontWeight: FontWeight.w900,
                      fontSize: 11.5,
                      letterSpacing: 0.8,
                    ),
                  ),
                  const SizedBox(width: 6),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.black,
                    size: 14,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================================
  // 📚 STORY, INTERVIEW, SPEAKING & VOCAB REEL SLIDES
  // =========================================================================

  Future<void> _playTtsForCard(String cardId, String text) async {
    HapticFeedback.lightImpact();
    if (_isTtsSpeaking && _currentTtsCardId == cardId) {
      await _flutterTts.stop();
      if (mounted) {
        setState(() {
          _isTtsSpeaking = false;
          _currentTtsCardId = null;
        });
      }
      return;
    }

    await _flutterTts.stop();
    if (mounted) {
      setState(() {
        _isTtsSpeaking = true;
        _currentTtsCardId = cardId;
      });
    }

    await _flutterTts.speak(text);
  }

  Future<void> _toggleSpeechChallenge(ReelSpeakChallengeCard card) async {
    if (_isListening && _activeSpeechChallengeId == card.id) {
      await _stopListeningAndEvaluate(card);
      return;
    }

    _stopAllAudioAndSpeech();
    HapticFeedback.heavyImpact();

    if (!_speechInitialized) {
      try {
        _speechInitialized = await _speechToText.initialize();
      } catch (_) {
        _speechInitialized = false;
      }
    }

    if (!_speechInitialized) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: const Text(
                'Microphone access unavailable or speech permission denied.'),
            backgroundColor: const Color(0xFF1E293B),
            behavior: SnackBarBehavior.floating,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
        );
      }
      return;
    }

    setState(() {
      _isListening = true;
      _activeSpeechChallengeId = card.id;
      _recognizedSpokenWords = '';
    });

    try {
      await _speechToText.listen(
        onResult: (result) {
          if (mounted) {
            setState(() {
              _recognizedSpokenWords = result.recognizedWords;
              _speakChallengeUserText[card.id] = result.recognizedWords;
            });
            if (result.finalResult) {
              _stopListeningAndEvaluate(card);
            }
          }
        },
        listenOptions: stt.SpeechListenOptions(
          listenMode: stt.ListenMode.confirmation,
          cancelOnError: true,
          partialResults: true,
        ),
      );
    } catch (_) {
      if (mounted) setState(() => _isListening = false);
    }
  }

  Future<void> _stopListeningAndEvaluate(ReelSpeakChallengeCard card) async {
    try {
      await _speechToText.stop();
    } catch (_) {}

    final spoken = (_speakChallengeUserText[card.id] ?? _recognizedSpokenWords)
        .trim()
        .toLowerCase();
    final target =
        card.targetSpeech.toLowerCase().replaceAll(RegExp(r'[^a-z0-9\s]'), '');
    final targetWords =
        target.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    final spokenWords =
        spoken.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toSet();

    int matchedWords = 0;
    for (final word in targetWords) {
      if (spokenWords.contains(word)) matchedWords++;
    }

    final ratio =
        targetWords.isNotEmpty ? matchedWords / targetWords.length : 0.0;
    final isPassed = ratio >= 0.4 ||
        (targetWords.isNotEmpty && spoken.contains(targetWords.first));

    if (mounted) {
      setState(() {
        _isListening = false;
        _speakChallengeResults[card.id] = isPassed;
      });
    }

    if (isPassed) {
      HapticFeedback.heavyImpact();
      await _awardPocketScore(card.pointsReward);
      PocketReelsContentEngine.markContentViewed(card.id);
    } else {
      HapticFeedback.mediumImpact();
    }
  }

  /// 📖 1. Short Inspirational Story Slide with Audio Read-Along & Dynamic Takeaway
  Widget _buildStorySlide(ReelStoryCard story, int index) {
    final isSpeakingThis = _isTtsSpeaking && _currentTtsCardId == story.id;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: _scrollToNextReel,
      child: Stack(
        children: [
          // Background Gradient (Deep Amber / Indigo Starlight)
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF0F172A),
                    Color(0xFF1E1B4B),
                    Color(0xFF172554),
                    Color(0xFF070B0D),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          // Main Story Scrollable Content (Inner scroll disabled so parent PageView handles 100% swipe gestures)
          Positioned.fill(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 20, right: 68, top: 16, bottom: 24),
                child: Center(
                  child: SingleChildScrollView(
                    physics: const NeverScrollableScrollPhysics(),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Category Tag & Audio Read-Along Pill
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF59E0B)
                                    .withValues(alpha: 0.18),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                    color: const Color(0xFFF59E0B), width: 1),
                              ),
                              child: Text(
                                story.category,
                                style: GoogleFonts.outfit(
                                  color: const Color(0xFFFBBF24),
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.8,
                                ),
                              ),
                            ),
                            const Spacer(),
                            GestureDetector(
                              onTap: () =>
                                  _playTtsForCard(story.id, story.fullReadText),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  color: isSpeakingThis
                                      ? const Color(0xFFFFFC00)
                                      : Colors.white.withValues(alpha: 0.1),
                                  borderRadius: BorderRadius.circular(14),
                                  border: Border.all(
                                    color: isSpeakingThis
                                        ? const Color(0xFFFFFC00)
                                        : Colors.white24,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      isSpeakingThis
                                          ? Icons.volume_up_rounded
                                          : Icons.headphones_rounded,
                                      size: 14,
                                      color: isSpeakingThis
                                          ? Colors.black
                                          : Colors.white70,
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      isSpeakingThis
                                          ? 'Reading ⏸️'
                                          : 'Read Along 🎧',
                                      style: GoogleFonts.outfit(
                                        color: isSpeakingThis
                                            ? Colors.black
                                            : Colors.white70,
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 12),

                        // Title
                        Text(
                          story.title,
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                            height: 1.25,
                          ),
                        ),
                        const SizedBox(height: 14),

                        // Story Paragraphs Box
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color:
                                const Color(0xFF0F172A).withValues(alpha: 0.75),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(color: Colors.white12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: story.paragraphs.map((para) {
                              return Padding(
                                padding: const EdgeInsets.only(bottom: 10),
                                child: Text(
                                  para,
                                  style: GoogleFonts.inter(
                                    color: Colors.white.withValues(alpha: 0.9),
                                    fontSize: 13.5,
                                    height: 1.5,
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Key Vocab Chips
                        if (story.keyVocab.isNotEmpty) ...[
                          Text(
                            'KEY VOCABULARY IN STORY',
                            style: GoogleFonts.outfit(
                              color: Colors.white54,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.8,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: story.keyVocab.map((v) {
                              final word = v['word'] ?? '';
                              final phonetic = v['phonetic'] ?? '';
                              return GestureDetector(
                                onTap: () =>
                                    _playTtsForCard('vocab_$word', word),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 5),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF38BDF8)
                                        .withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(10),
                                    border: Border.all(
                                        color: const Color(0xFF38BDF8)
                                            .withValues(alpha: 0.4)),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.volume_up_rounded,
                                          size: 12, color: Color(0xFF38BDF8)),
                                      const SizedBox(width: 4),
                                      Text(
                                        '$word $phonetic',
                                        style: GoogleFonts.outfit(
                                          color: const Color(0xFF7DD3FC),
                                          fontSize: 11.5,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 12),
                        ],

                        // Moral & Dynamic Native Takeaway Box
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xFFF59E0B).withValues(alpha: 0.15),
                                const Color(0xFFD97706).withValues(alpha: 0.08),
                              ],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                                color: const Color(0xFFF59E0B)
                                    .withValues(alpha: 0.4)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Text('💡',
                                      style: TextStyle(fontSize: 16)),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      '${_userNativeLanguage.toUpperCase()} TAKEAWAY',
                                      style: GoogleFonts.outfit(
                                        color: const Color(0xFFFBBF24),
                                        fontSize: 11,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 0.6,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                story.getMoral(_userNativeLanguage),
                                style: GoogleFonts.inter(
                                  color: Colors.white,
                                  fontSize: 13,
                                  height: 1.4,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Moral: "${story.moralEn}"',
                                style: GoogleFonts.inter(
                                  color: Colors.white60,
                                  fontSize: 11.5,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Continue Button
                        GestureDetector(
                          onTap: () {
                            HapticFeedback.lightImpact();
                            _stopAllAudioAndSpeech();
                            if (_verticalPageController.hasClients) {
                              _verticalPageController.nextPage(
                                duration: const Duration(milliseconds: 320),
                                curve: Curves.easeOutCubic,
                              );
                            }
                          },
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFFFFC00), Color(0xFFFF9100)],
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'CONTINUE HOMES',
                                  style: GoogleFonts.outfit(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 12,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Icon(Icons.arrow_forward_rounded,
                                    color: Colors.black, size: 16),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Right-Side Action Rail (Jumping Arrow, Audio Read, Like, Share)
          Positioned(
            right: 14,
            bottom: MediaQuery.of(context).padding.bottom + 24,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 🟢 Bouncing/Jumping Green Arrow Button (User Audio Directive: right above audio button)
                _buildJumpingArrowButton(size: 46),
                const SizedBox(height: 14),

                // Audio Toggle Button
                GestureDetector(
                  onTap: () => _playTtsForCard(story.id, story.fullReadText),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isSpeakingThis
                          ? const Color(0xFFFFFC00)
                          : Colors.black.withValues(alpha: 0.65),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Icon(
                      isSpeakingThis
                          ? Icons.pause_rounded
                          : Icons.headphones_rounded,
                      color: isSpeakingThis ? Colors.black : Colors.white,
                      size: 20,
                    ),
                  ),
                ),
                const SizedBox(height: 14),

                // Like Button
                GestureDetector(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('❤️ Story saved to Favorites!'),
                        behavior: SnackBarBehavior.floating,
                        backgroundColor: Color(0xFF1E293B),
                        duration: Duration(seconds: 2),
                      ),
                    );
                  },
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.65),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: const Icon(Icons.favorite_rounded,
                        color: Color(0xFFEF4444), size: 20),
                  ),
                ),
                const SizedBox(height: 14),

                // Share Button
                GestureDetector(
                  onTap: () {
                    HapticFeedback.mediumImpact();
                    PocketFeedVibeShareSheet.show(
                      context,
                      customText:
                          '📖 ${story.title}\n${story.paragraphs.first}\n\n💡 Moral: ${story.moralEn}',
                    );
                  },
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.65),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: const Icon(Icons.share_rounded,
                        color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 💼 2. Interview & Workplace Communication Q&A Slide
  Widget _buildInterviewSlide(ReelInterviewCard interview, int index) {
    final isSpeakingThis = _isTtsSpeaking && _currentTtsCardId == interview.id;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: _scrollToNextReel,
      child: Stack(
        children: [
          // Background Gradient (Deep Navy / Executive Slate)
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF0F172A),
                    Color(0xFF1E293B),
                    Color(0xFF0B192C),
                    Color(0xFF070B0D),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          // Main Content
          Positioned.fill(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 20, right: 68, top: 16, bottom: 24),
                child: Center(
                  child: SingleChildScrollView(
                    physics: const NeverScrollableScrollPhysics(),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Category Tag
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color:
                                const Color(0xFF38BDF8).withValues(alpha: 0.18),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: const Color(0xFF38BDF8), width: 1),
                          ),
                          child: Text(
                            interview.category,
                            style: GoogleFonts.outfit(
                              color: const Color(0xFF38BDF8),
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Interview Question Box
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF1E293B), Color(0xFF0F172A)],
                            ),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                                color: const Color(0xFF38BDF8)
                                    .withValues(alpha: 0.4),
                                width: 1.5),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Text('🎯',
                                      style: TextStyle(fontSize: 16)),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      interview.question,
                                      style: GoogleFonts.outfit(
                                        color: Colors.white,
                                        fontSize: 17,
                                        fontWeight: FontWeight.bold,
                                        height: 1.3,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.08),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Text(
                                  'Context: ${interview.situationContext}',
                                  style: GoogleFonts.inter(
                                    color: Colors.white60,
                                    fontSize: 11,
                                    fontStyle: FontStyle.italic,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),

                        // STAR Breakdown
                        Text(
                          '⭐ STAR METHOD BREAKDOWN',
                          style: GoogleFonts.outfit(
                            color: const Color(0xFFFFFC00),
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.8,
                          ),
                        ),
                        const SizedBox(height: 8),

                        _buildStarTile('S - Situation', interview.starSituation,
                            const Color(0xFF38BDF8)),
                        const SizedBox(height: 6),
                        _buildStarTile('A - Action Taken', interview.starAction,
                            const Color(0xFFF59E0B)),
                        const SizedBox(height: 6),
                        _buildStarTile('R - Key Result', interview.starResult,
                            const Color(0xFF10B981)),
                        const SizedBox(height: 14),

                        // Listen to Model Answer Button
                        GestureDetector(
                          onTap: () => _playTtsForCard(
                              interview.id, interview.fullSpokenAnswer),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 11),
                            decoration: BoxDecoration(
                              color: isSpeakingThis
                                  ? const Color(0xFFFFFC00)
                                  : const Color(0xFF1E293B),
                              borderRadius: BorderRadius.circular(14),
                              border: Border.all(
                                color: isSpeakingThis
                                    ? const Color(0xFFFFFC00)
                                    : Colors.white24,
                                width: 1.2,
                              ),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  isSpeakingThis
                                      ? Icons.volume_up_rounded
                                      : Icons.play_arrow_rounded,
                                  color: isSpeakingThis
                                      ? Colors.black
                                      : const Color(0xFFFFFC00),
                                  size: 22,
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    isSpeakingThis
                                        ? 'Speaking Answer... Tap to Pause'
                                        : 'Hear Native Spoken Answer 🗣️',
                                    style: GoogleFonts.outfit(
                                      color: isSpeakingThis
                                          ? Colors.black
                                          : Colors.white,
                                      fontSize: 13,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Power Phrases
                        if (interview.powerPhrases.isNotEmpty) ...[
                          Text(
                            'POWER PHRASES TO USE',
                            style: GoogleFonts.outfit(
                              color: Colors.white54,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 0.8,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Wrap(
                            spacing: 6,
                            runSpacing: 6,
                            children: interview.powerPhrases.map((phrase) {
                              return GestureDetector(
                                onTap: () =>
                                    _playTtsForCard('p_$phrase', phrase),
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 9, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.white10,
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(color: Colors.white24),
                                  ),
                                  child: Text(
                                    '"$phrase"',
                                    style: GoogleFonts.inter(
                                      color: Colors.white,
                                      fontSize: 11.5,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ),
                              );
                            }).toList(),
                          ),
                          const SizedBox(height: 12),
                        ],

                        // Dynamic Native Language Career Tip Box
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color:
                                const Color(0xFF1E3A8A).withValues(alpha: 0.3),
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(
                                color: const Color(0xFF38BDF8)
                                    .withValues(alpha: 0.35)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${_userNativeLanguage.toUpperCase()} CAREER TIP 💼',
                                style: GoogleFonts.outfit(
                                  color: const Color(0xFF7DD3FC),
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 0.6,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                interview.getTip(_userNativeLanguage),
                                style: GoogleFonts.inter(
                                  color: Colors.white,
                                  fontSize: 12.5,
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 14),

                        // Continue Button
                        GestureDetector(
                          onTap: () {
                            HapticFeedback.lightImpact();
                            _stopAllAudioAndSpeech();
                            if (_verticalPageController.hasClients) {
                              _verticalPageController.nextPage(
                                duration: const Duration(milliseconds: 320),
                                curve: Curves.easeOutCubic,
                              );
                            }
                          },
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFFFFC00), Color(0xFFFF9100)],
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'CONTINUE HOMES',
                                  style: GoogleFonts.outfit(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 12,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Icon(Icons.arrow_forward_rounded,
                                    color: Colors.black, size: 16),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Right Rail (Jumping Arrow, Audio Read, Like, Share)
          Positioned(
            right: 14,
            bottom: MediaQuery.of(context).padding.bottom + 24,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 🟢 Energetic Bouncing/Jumping Green Arrow Button (User Audio Directive: tap to advance)
                _buildJumpingArrowButton(size: 46),
                const SizedBox(height: 14),

                GestureDetector(
                  onTap: () =>
                      _playTtsForCard(interview.id, interview.fullSpokenAnswer),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: isSpeakingThis
                          ? const Color(0xFFFFFC00)
                          : Colors.black.withValues(alpha: 0.65),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: Icon(
                      isSpeakingThis
                          ? Icons.pause_rounded
                          : Icons.volume_up_rounded,
                      color: isSpeakingThis ? Colors.black : Colors.white,
                      size: 20,
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('❤️ Interview Q&A Saved!'),
                        behavior: SnackBarBehavior.floating,
                        backgroundColor: Color(0xFF1E293B),
                      ),
                    );
                  },
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.65),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: const Icon(Icons.favorite_rounded,
                        color: Color(0xFFEF4444), size: 20),
                  ),
                ),
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: () {
                    HapticFeedback.mediumImpact();
                    PocketFeedVibeShareSheet.show(
                      context,
                      customText:
                          '💼 Interview Vault\nQuestion: "${interview.question}"\nModel Answer:\n${interview.fullSpokenAnswer}',
                    );
                  },
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.65),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: const Icon(Icons.share_rounded,
                        color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStarTile(String label, String text, Color accentColor) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: accentColor.withValues(alpha: 0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.outfit(
                color: accentColor, fontSize: 11, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 2),
          Text(
            text,
            style: GoogleFonts.inter(
                color: Colors.white.withValues(alpha: 0.9),
                fontSize: 12,
                height: 1.35),
          ),
        ],
      ),
    );
  }

  /// 🗣️ 3. Interactive Chatbot Speaking Challenge Slide (Speech Recognition + AI Coach)
  Widget _buildSpeakChallengeSlide(
      ReelSpeakChallengeCard challenge, int index) {
    final isListeningThis =
        _isListening && _activeSpeechChallengeId == challenge.id;
    final hasPassed = _speakChallengeResults[challenge.id] == true;
    final hasFailed = _speakChallengeResults[challenge.id] == false;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: _scrollToNextReel,
      child: Stack(
        children: [
          // Background Gradient (Vibrant Emerald / Deep Cyan Matrix)
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF064E3B),
                    Color(0xFF0F172A),
                    Color(0xFF022C22),
                    Color(0xFF070B0D),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          Positioned.fill(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 20, right: 68, top: 16, bottom: 24),
                child: Center(
                  child: SingleChildScrollView(
                    physics: const NeverScrollableScrollPhysics(),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Coach Header Pill
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 5),
                          decoration: BoxDecoration(
                            color:
                                const Color(0xFF10B981).withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                                color: const Color(0xFF10B981), width: 1.2),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(challenge.coachAvatar,
                                  style: const TextStyle(fontSize: 16)),
                              const SizedBox(width: 6),
                              Text(
                                challenge.coachName,
                                style: GoogleFonts.outfit(
                                  color: const Color(0xFF34D399),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),

                        // AI Coach Speech Bubble
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1E293B),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.white24),
                          ),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('💬', style: TextStyle(fontSize: 20)),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  challenge.coachPrompt,
                                  style: GoogleFonts.inter(
                                    color: Colors.white,
                                    fontSize: 13,
                                    height: 1.35,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 16),

                        Text(
                          'SPEAK THIS CLEARLY ALOUD 🎙️',
                          style: GoogleFonts.outfit(
                            color: const Color(0xFFFFFC00),
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.0,
                          ),
                        ),
                        const SizedBox(height: 8),

                        // Target Speech Glowing Card
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
                            ),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(
                              color: hasPassed
                                  ? const Color(0xFF10B981)
                                  : const Color(0xFF06B6D4)
                                      .withValues(alpha: 0.6),
                              width: 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: (hasPassed
                                        ? const Color(0xFF10B981)
                                        : const Color(0xFF06B6D4))
                                    .withValues(alpha: 0.25),
                                blurRadius: 16,
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              Text(
                                '"${challenge.targetSpeech}"',
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  height: 1.3,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '/${challenge.phoneticGuide}/',
                                style: GoogleFonts.inter(
                                  color: const Color(0xFF7DD3FC),
                                  fontSize: 11.5,
                                  fontStyle: FontStyle.italic,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Dynamic Native Guidance Box
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(10),
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.06),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${_userNativeLanguage.toUpperCase()} TIP: ${challenge.getGuidance(_userNativeLanguage)}',
                            style: GoogleFonts.inter(
                              color: Colors.white70,
                              fontSize: 11.5,
                              height: 1.3,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const SizedBox(height: 20),

                        // Big Glowing Microphone Button
                        GestureDetector(
                          onTap: () => _toggleSpeechChallenge(challenge),
                          child: AnimatedBuilder(
                            animation: _pulseController,
                            builder: (context, _) {
                              final pulse = isListeningThis
                                  ? _pulseController.value
                                  : 0.0;
                              return Container(
                                width: 72 + (pulse * 8),
                                height: 72 + (pulse * 8),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: isListeningThis
                                        ? [
                                            const Color(0xFFEF4444),
                                            const Color(0xFFDC2626)
                                          ]
                                        : [
                                            const Color(0xFF10B981),
                                            const Color(0xFF059669)
                                          ],
                                  ),
                                  boxShadow: [
                                    BoxShadow(
                                      color: (isListeningThis
                                              ? const Color(0xFFEF4444)
                                              : const Color(0xFF10B981))
                                          .withValues(
                                              alpha: 0.5 + (pulse * 0.3)),
                                      blurRadius: 18 + (pulse * 12),
                                      spreadRadius: pulse * 4,
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Icon(
                                    isListeningThis
                                        ? Icons.mic_rounded
                                        : Icons.mic_none_rounded,
                                    color: Colors.white,
                                    size: 34,
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                        const SizedBox(height: 10),

                        Text(
                          isListeningThis
                              ? 'Listening... Speak into mic!'
                              : (hasPassed
                                  ? 'Passed! Tap to practice again'
                                  : 'Tap Mic & Speak the sentence'),
                          style: GoogleFonts.outfit(
                            color: isListeningThis
                                ? const Color(0xFFEF4444)
                                : Colors.white70,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),

                        // Success or Retry Feedback
                        if (hasPassed) ...[
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(
                              color: const Color(0xFF10B981)
                                  .withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(10),
                              border:
                                  Border.all(color: const Color(0xFF10B981)),
                            ),
                            child: Text(
                              '🎉 Fantastic Pronunciation! +${challenge.pointsReward} Pocket Score!',
                              style: GoogleFonts.outfit(
                                color: const Color(0xFF34D399),
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ] else if (hasFailed) ...[
                          const SizedBox(height: 10),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 6),
                            decoration: BoxDecoration(
                              color: Colors.orange.withValues(alpha: 0.2),
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(color: Colors.orange),
                            ),
                            child: Text(
                              'Keep going! Tap mic and say the full sentence clearly.',
                              style: GoogleFonts.outfit(
                                  color: Colors.orange, fontSize: 12),
                            ),
                          ),
                        ],

                        const SizedBox(height: 16),

                        // Continue Button
                        GestureDetector(
                          onTap: () {
                            HapticFeedback.lightImpact();
                            _stopAllAudioAndSpeech();
                            if (_verticalPageController.hasClients) {
                              _verticalPageController.nextPage(
                                duration: const Duration(milliseconds: 320),
                                curve: Curves.easeOutCubic,
                              );
                            }
                          },
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFFFFC00), Color(0xFFFF9100)],
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'CONTINUE HOMES',
                                  style: GoogleFonts.outfit(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 12,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Icon(Icons.arrow_forward_rounded,
                                    color: Colors.black, size: 16),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Right Rail (Jumping Arrow, Pronunciation, Like, Share)
          Positioned(
            right: 14,
            bottom: MediaQuery.of(context).padding.bottom + 24,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 🟢 Energetic Bouncing/Jumping Green Arrow Button (User Audio Directive: tap to advance)
                _buildJumpingArrowButton(size: 46),
                const SizedBox(height: 14),

                // Listen to Correct Pronunciation
                GestureDetector(
                  onTap: () =>
                      _playTtsForCard(challenge.id, challenge.targetSpeech),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.65),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: const Icon(Icons.volume_up_rounded,
                        color: Color(0xFFFFFC00), size: 20),
                  ),
                ),
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('❤️ Speaking Challenge Saved!'),
                        behavior: SnackBarBehavior.floating,
                        backgroundColor: Color(0xFF1E293B),
                      ),
                    );
                  },
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.65),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: const Icon(Icons.favorite_rounded,
                        color: Color(0xFFEF4444), size: 20),
                  ),
                ),
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: () {
                    HapticFeedback.mediumImpact();
                    PocketFeedVibeShareSheet.show(
                      context,
                      customText:
                          '🗣️ AI Speaking Challenge\nSituation: ${challenge.situation}\nSay: "${challenge.targetSpeech}"',
                    );
                  },
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.65),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: const Icon(Icons.share_rounded,
                        color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 🏆 President's Daily Global Rank Top 10 Slide in Homes (Shown first once per day)
  Widget _buildPresidentTop10HomesSlide(
      List<PresidentTop10Entry> entries, int index) {
    final uid = _supabase.auth.currentUser?.id ?? '';
    final todayKey = PocketPresidentService.todayDateKey();
    SharedPreferences.getInstance().then((prefs) {
      prefs.setString('pres_homes_top10_seen_$uid', todayKey);
    });

    return Stack(
      children: [
        PresidentTop10GraphCard(
          entries: entries,
          padding: EdgeInsets.fromLTRB(
            16,
            MediaQuery.of(context).padding.top + 56,
            16,
            MediaQuery.of(context).padding.bottom + 76,
          ),
          onUserTap: (entry) {
            if (entry.userId.isEmpty) return;
            PocketCitadelAttackPage.openForUser(
              context,
              userId: entry.userId,
            );
          },
        ),
        Positioned(
          bottom: MediaQuery.of(context).padding.bottom + 24,
          left: 0,
          right: 0,
          child: Center(
            child: GestureDetector(
              onTap: _scrollToNextReel,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.white24),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Swipe up for Homes',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.keyboard_arrow_up_rounded,
                        color: Color(0xFFFFD700), size: 16),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  /// 🏛️ Official Educational Poster Slide from Presidential Desk
  Widget _buildPresidentPosterSlide(
      PresidentEducationalPoster poster, int index) {
    PocketPresidentPosterService.markPosterSeenInHomes(
        _supabase.auth.currentUser?.id ?? '', poster.id);

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: _scrollToNextReel,
      child: Stack(
        children: [
          // Background (Warm Kraft Obsidian paper aesthetic)
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF1E1712),
                    Color(0xFF141210),
                    Color(0xFF0F0E0D),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          // Center Educational Poster Card
          Positioned.fill(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 16, right: 68, top: 20, bottom: 28),
                child: Center(
                  child: Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFF1F1D1B),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: const Color(0xFFFFD700).withValues(alpha: 0.35),
                        width: 1.5,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color:
                              const Color(0xFFFFD700).withValues(alpha: 0.12),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // Top Presidential Badge Bar
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 14, vertical: 8),
                            color: const Color(0xFF181512),
                            child: Row(
                              children: [
                                const Text('🏛️ ',
                                    style: TextStyle(fontSize: 14)),
                                Text(
                                  'President\'s Desk',
                                  style: GoogleFonts.outfit(
                                    color: const Color(0xFFFFD700),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFD700)
                                        .withValues(alpha: 0.15),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    poster.languageDisplayName,
                                    style: const TextStyle(
                                      color: Color(0xFFFFD700),
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // Poster Image
                          Container(
                            constraints: const BoxConstraints(maxHeight: 380),
                            child: CachedNetworkImage(
                              imageUrl: poster.imageUrl,
                              fit: BoxFit.contain,
                              placeholder: (_, __) => Container(
                                height: 240,
                                color: const Color(0xFF141210),
                                alignment: Alignment.center,
                                child: const CircularProgressIndicator(
                                    color: Color(0xFFFFD700)),
                              ),
                              errorWidget: (_, __, ___) => Container(
                                height: 220,
                                color: const Color(0xFF141210),
                                alignment: Alignment.center,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(Icons.school_rounded,
                                        color: Color(0xFFFFD700), size: 40),
                                    const SizedBox(height: 8),
                                    Text(
                                      poster.title,
                                      style: GoogleFonts.outfit(
                                          color: Colors.white,
                                          fontWeight: FontWeight.bold),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),

                          // Bottom Title & Guidance Info
                          Container(
                            padding: const EdgeInsets.all(12),
                            color: const Color(0xFF181512),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  poster.title,
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                if (poster.subtitle != null) ...[
                                  const SizedBox(height: 2),
                                  Text(
                                    poster.subtitle!,
                                    style: GoogleFonts.inter(
                                      color: Colors.white70,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                                const SizedBox(height: 6),
                                Row(
                                  children: [
                                    const Icon(Icons.check_circle_rounded,
                                        color: Color(0xFF10B981), size: 13),
                                    const SizedBox(width: 4),
                                    Text(
                                      'Official PoketMates Daily Syllabus',
                                      style: GoogleFonts.inter(
                                        color: Colors.white60,
                                        fontSize: 10,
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
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// ⚡ 4. Power Vocabulary & Idiom Slide with Dynamic Multi-Language Meaning
  Widget _buildVocabSlide(ReelVocabCard vocab, int index) {
    if (vocab.phrases.isNotEmpty) {
      return _buildDailyVocabularyScrapbookSlide(vocab);
    }
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: _scrollToNextReel,
      child: Stack(
        children: [
          // Background Gradient (Deep Royal Amethyst / Obsidian)
          Positioned.fill(
            child: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF3B0764),
                    Color(0xFF1E1B4B),
                    Color(0xFF0F172A),
                    Color(0xFF070B0D),
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ),

          Positioned.fill(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 20, right: 68, top: 16, bottom: 24),
                child: Center(
                  child: SingleChildScrollView(
                    physics: const NeverScrollableScrollPhysics(),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Part of Speech Tag
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color:
                                const Color(0xFFA855F7).withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                                color: const Color(0xFFA855F7), width: 1),
                          ),
                          child: Text(
                            vocab.partOfSpeech.toUpperCase(),
                            style: GoogleFonts.outfit(
                              color: const Color(0xFFC084FC),
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),

                        // Word with Speaker Icon
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                vocab.word,
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                  height: 1.15,
                                ),
                              ),
                            ),
                            GestureDetector(
                              onTap: () =>
                                  _playTtsForCard(vocab.id, vocab.word),
                              child: Container(
                                width: 38,
                                height: 38,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: const Color(0xFFFFFC00),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFFFFFC00)
                                          .withValues(alpha: 0.4),
                                      blurRadius: 8,
                                    ),
                                  ],
                                ),
                                child: const Icon(Icons.volume_up_rounded,
                                    color: Colors.black, size: 20),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),

                        // Phonetic
                        Text(
                          vocab.phonetic,
                          style: GoogleFonts.inter(
                            color: const Color(0xFFE9D5FF),
                            fontSize: 13,
                            fontStyle: FontStyle.italic,
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Definition Box
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color:
                                const Color(0xFF1E293B).withValues(alpha: 0.8),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Colors.white12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'DEFINITION (ENGLISH)',
                                style: GoogleFonts.outfit(
                                  color: Colors.white54,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.6,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                vocab.definitionEn,
                                style: GoogleFonts.inter(
                                  color: Colors.white,
                                  fontSize: 13.5,
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Example Context Sentence Box
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.4),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                                color: const Color(0xFFA855F7)
                                    .withValues(alpha: 0.3)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Text('💬',
                                      style: TextStyle(fontSize: 14)),
                                  const SizedBox(width: 6),
                                  Text(
                                    'EXAMPLE SENTENCE',
                                    style: GoogleFonts.outfit(
                                      color: const Color(0xFFC084FC),
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      letterSpacing: 0.6,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                '"${vocab.contextSentence}"',
                                style: GoogleFonts.inter(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontStyle: FontStyle.italic,
                                  height: 1.35,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Dynamic Native Language Meaning Box (Strictly Zero Hardcoding)
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                const Color(0xFFA855F7).withValues(alpha: 0.18),
                                const Color(0xFF7E22CE).withValues(alpha: 0.08),
                              ],
                            ),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(
                                color: const Color(0xFFA855F7)
                                    .withValues(alpha: 0.4)),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Text('🌐',
                                      style: TextStyle(fontSize: 14)),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      '${_userNativeLanguage.toUpperCase()} MEANING',
                                      style: GoogleFonts.outfit(
                                        color: const Color(0xFFE9D5FF),
                                        fontSize: 10.5,
                                        fontWeight: FontWeight.w800,
                                        letterSpacing: 0.6,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              Text(
                                vocab.getMeaning(_userNativeLanguage),
                                style: GoogleFonts.inter(
                                  color: Colors.white,
                                  fontSize: 13.5,
                                  height: 1.4,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 10),

                        // Pro Tip
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color:
                                const Color(0xFFFFFC00).withValues(alpha: 0.12),
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: const Color(0xFFFFFC00)
                                    .withValues(alpha: 0.3)),
                          ),
                          child: Text(
                            '💡 Pro Tip: ${vocab.proTip}',
                            style: GoogleFonts.inter(
                              color: const Color(0xFFFFFC00),
                              fontSize: 11,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                        const SizedBox(height: 16),

                        // Continue Button
                        GestureDetector(
                          onTap: () {
                            HapticFeedback.lightImpact();
                            _stopAllAudioAndSpeech();
                            if (_verticalPageController.hasClients) {
                              _verticalPageController.nextPage(
                                duration: const Duration(milliseconds: 320),
                                curve: Curves.easeOutCubic,
                              );
                            }
                          },
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(
                                colors: [Color(0xFFFFFC00), Color(0xFFFF9100)],
                              ),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'CONTINUE HOMES',
                                  style: GoogleFonts.outfit(
                                    color: Colors.black,
                                    fontWeight: FontWeight.w900,
                                    fontSize: 12,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                                const SizedBox(width: 6),
                                const Icon(Icons.arrow_forward_rounded,
                                    color: Colors.black, size: 16),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Right Rail (Jumping Arrow, Pronunciation, Like, Share)
          Positioned(
            right: 14,
            bottom: MediaQuery.of(context).padding.bottom + 24,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // 🟢 Energetic Bouncing/Jumping Green Arrow Button (User Audio Directive: tap to advance)
                _buildJumpingArrowButton(size: 46),
                const SizedBox(height: 14),

                GestureDetector(
                  onTap: () => _playTtsForCard(vocab.id, vocab.word),
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.65),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: const Icon(Icons.volume_up_rounded,
                        color: Colors.white, size: 20),
                  ),
                ),
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('❤️ Vocabulary Word Saved!'),
                        behavior: SnackBarBehavior.floating,
                        backgroundColor: Color(0xFF1E293B),
                      ),
                    );
                  },
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.65),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: const Icon(Icons.favorite_rounded,
                        color: Color(0xFFEF4444), size: 20),
                  ),
                ),
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: () {
                    HapticFeedback.mediumImpact();
                    PocketFeedVibeShareSheet.show(
                      context,
                      customText:
                          '⚡ Word of the Day: ${vocab.word} (${vocab.partOfSpeech})\nDefinition: ${vocab.definitionEn}\nExample: "${vocab.contextSentence}"',
                    );
                  },
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.65),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: const Icon(Icons.share_rounded,
                        color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// 📓 Aesthetic Scrapbook Torn Notebook Card (Daily English Vocabulary)
  Widget _buildDailyVocabularyScrapbookSlide(ReelVocabCard vocab) {
    final activeLang =
        _userNativeLanguage.isNotEmpty ? _userNativeLanguage : 'Malayalam';
    final phraseList = vocab.phrases;

    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: _scrollToNextReel,
      child: Stack(
        fit: StackFit.expand,
        children: [
          // 📜 Warm Kraft Cardboard Backdrop
          Container(
            color: const Color(0xFFDECDB4),
            child: CustomPaint(painter: _ReelKraftCardboardPainter()),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 10, 68, 14),
              child: Center(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 420),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFAF7F0),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.18),
                          blurRadius: 18,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        // Spiral Holes along left edge
                        Positioned(
                          left: 8,
                          top: 16,
                          bottom: 16,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: List.generate(
                              12,
                              (i) => Container(
                                width: 9,
                                height: 9,
                                margin: const EdgeInsets.symmetric(vertical: 3),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: const Color(0xFFDECDB4),
                                  border: Border.all(
                                    color: const Color(0xFFB8A082),
                                    width: 1,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        // Content inside notebook page
                        Padding(
                          padding: const EdgeInsets.fromLTRB(26, 16, 16, 14),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              // 🏷️ Top Ripped Header Banner
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    vertical: 8, horizontal: 10),
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                      color: const Color(0xFFE2D6C5)),
                                  boxShadow: [
                                    BoxShadow(
                                      color:
                                          Colors.black.withValues(alpha: 0.05),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Column(
                                  children: [
                                    Text(
                                      PocketLearningTrackService.isPsc
                                          ? 'DAILY PSC UPDATES'
                                          : (PocketLearningTrackService.isGerman
                                              ? 'DAILY GERMAN PHRASES'
                                              : (PocketLearningTrackService
                                                      .isArabic
                                                  ? 'DAILY ARABIC PHRASES'
                                                  : (PocketLearningTrackService
                                                          .isHindi
                                                      ? 'DAILY HINDI PHRASES'
                                                      : 'DAILY ENGLISH PHRASES'))),
                                      style: GoogleFonts.outfit(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w900,
                                        color: const Color(0xFF1E140F),
                                        letterSpacing: 1.1,
                                      ),
                                      textAlign: TextAlign.center,
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      'Learn with PoketMates',
                                      style: GoogleFonts.outfit(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w600,
                                        color: const Color(0xFF786550),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 10),

                              // Subtitle e.g. English - Malayalam • Phrases with 'WHO'
                              Center(
                                child: Text(
                                  'English - $activeLang • ${vocab.word}',
                                  style: GoogleFonts.outfit(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w700,
                                    color: const Color(0xFF5A4838),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 8),

                              // Phrases List (Bullet, English, Divider, Native)
                              ...phraseList.map((p) =>
                                  _buildScrapbookPhraseRow(p, activeLang)),

                              const SizedBox(height: 10),

                              // Footer inside card with cute sketch icon
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    'PoketMates • Speak English Every Day',
                                    style: GoogleFonts.outfit(
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w600,
                                      color: const Color(0xFF8A7662),
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  const Icon(
                                    Icons.edit_note_rounded,
                                    size: 15,
                                    color: Color(0xFFB4A18D),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),

                        // Silver Paperclip on top-left of notebook
                        Positioned(
                          top: -8,
                          left: 22,
                          child: _buildReelSilverPaperclip(),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Right Rail (Jumping Arrow, TTS, Share)
          Positioned(
            right: 14,
            bottom: MediaQuery.of(context).padding.bottom + 24,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _buildJumpingArrowButton(size: 46),
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: () {
                    HapticFeedback.lightImpact();
                    _playTtsForCard(vocab.id, vocab.word);
                  },
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.65),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: const Icon(Icons.volume_up_rounded,
                        color: Color(0xFFFFFC00), size: 20),
                  ),
                ),
                const SizedBox(height: 14),
                GestureDetector(
                  onTap: () {
                    HapticFeedback.mediumImpact();
                    PocketFeedVibeShareSheet.show(
                      context,
                      customText:
                          '📓 Daily English Vocabulary: ${vocab.word}\nLearn English phrases on PoketMates!',
                    );
                  },
                  child: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withValues(alpha: 0.65),
                      border: Border.all(color: Colors.white24),
                    ),
                    child: const Icon(Icons.share_rounded,
                        color: Colors.white, size: 20),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScrapbookPhraseRow(
      Map<String, dynamic> phrase, String activeLang) {
    final enText = phrase['en']?.toString() ?? '';
    final nativeText = (phrase[activeLang] ??
            phrase['Malayalam'] ??
            phrase['Hindi'] ??
            phrase['Tamil'] ??
            enText)
        .toString();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // English Phrase with Bullet (Tap to speak)
          Expanded(
            flex: 5,
            child: GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                _playTtsForCard('p_$enText', enText);
              },
              child: Row(
                children: [
                  const Text('• ',
                      style: TextStyle(
                          color: Color(0xFF8B2500),
                          fontSize: 13,
                          fontWeight: FontWeight.bold)),
                  Expanded(
                    child: Text(
                      enText,
                      style: GoogleFonts.outfit(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w800,
                        color: const Color(0xFF1E140F),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Thin Vertical Divider with Tick
          Container(
            height: 20,
            width: 1,
            color: const Color(0xFFD4A373).withValues(alpha: 0.5),
            margin: const EdgeInsets.symmetric(horizontal: 6),
          ),

          // Native Translation
          Expanded(
            flex: 5,
            child: Text(
              nativeText,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF8B2500),
                fontFamily:
                    activeLang == 'Malayalam' ? 'NotoSansMalayalam' : null,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildReelSilverPaperclip() {
    return Container(
      width: 16,
      height: 36,
      decoration: BoxDecoration(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFF94A3B8), width: 2.2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 4,
            offset: const Offset(1, 2),
          ),
        ],
      ),
    );
  }
}

/// 🎨 Realistic Kraft Cardboard Speckled Texture Painter
class _ReelKraftCardboardPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0xFFC7B399).withValues(alpha: 0.28)
      ..strokeWidth = 1.0;

    final dotPaint = Paint()
      ..color = const Color(0xFF947B62).withValues(alpha: 0.18)
      ..style = PaintingStyle.fill;

    // Subtle cardboard fibers and speckles
    for (double y = 8; y < size.height; y += 28) {
      final xOffset = (y * 13) % size.width;
      canvas.drawCircle(Offset(xOffset, y), 0.8, dotPaint);
      if (y % 56 == 0) {
        canvas.drawLine(
          Offset(xOffset, y),
          Offset(xOffset + 6, y + 2),
          paint,
        );
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _PocketReelVibeSlideView extends StatefulWidget {
  final ReelVibeCard vibe;
  final VoidCallback onNextReel;
  final VoidCallback? onPrevReel;
  final VoidCallback? onClose;

  const _PocketReelVibeSlideView({
    required this.vibe,
    required this.onNextReel,
    this.onPrevReel,
    this.onClose,
  });

  @override
  State<_PocketReelVibeSlideView> createState() =>
      _PocketReelVibeSlideViewState();
}

class _PocketReelVibeSlideViewState extends State<_PocketReelVibeSlideView> {
  int _currentStoryIndex = 0;

  @override
  Widget build(BuildContext context) {
    final vibe = widget.vibe;
    final stories = vibe.stories;
    final activeIndex =
        _currentStoryIndex.clamp(0, stories.isEmpty ? 0 : stories.length - 1);
    final currentItem = stories.isNotEmpty ? stories[activeIndex] : null;
    final mediaUrl = currentItem?.mediaUrl ?? vibe.mediaUrl;
    final caption = currentItem?.caption ?? vibe.caption;

    return Stack(
      children: [
        // 1. Full Screen Media Content
        Positioned.fill(
          child: Container(
            color: Colors.black,
            child: mediaUrl.isNotEmpty
                ? Image.network(
                    mediaUrl,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFF0F172A),
                            Color(0xFF1E293B),
                            Color(0xFF0284C7)
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                      child: const Center(
                        child: Icon(Icons.play_circle_fill_rounded,
                            size: 72, color: Colors.white38),
                      ),
                    ),
                  )
                : Container(color: const Color(0xFF0F172A)),
          ),
        ),

        // 2. Cinematic Vignette & Bottom Scrim
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.55),
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.25),
                  Colors.black.withValues(alpha: 0.90),
                ],
                stops: const [0.0, 0.22, 0.65, 1.0],
              ),
            ),
          ),
        ),

        // 3. Multi-Vibe Tap & Swipe Navigation Overlay (User Audio Directive: tap left/right, swipe left/right)
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTapUp: (details) {
              final screenWidth = MediaQuery.of(context).size.width;
              final tapX = details.localPosition.dx;
              if (tapX < screenWidth * 0.35) {
                // Left tap -> previous story or previous reel
                if (_currentStoryIndex > 0) {
                  HapticFeedback.selectionClick();
                  setState(() => _currentStoryIndex--);
                } else {
                  HapticFeedback.lightImpact();
                  if (widget.onPrevReel != null) {
                    widget.onPrevReel!();
                  } else if (widget.onClose != null) {
                    widget.onClose!();
                  }
                }
              } else if (tapX > screenWidth * 0.65) {
                // Right tap -> next story
                if (_currentStoryIndex < stories.length - 1) {
                  HapticFeedback.selectionClick();
                  setState(() => _currentStoryIndex++);
                } else {
                  // Reached end of this creator's vibes -> move to next reel
                  HapticFeedback.lightImpact();
                  widget.onNextReel();
                }
              }
            },
            onHorizontalDragEnd: (details) {
              final velocity = details.primaryVelocity ?? 0;
              if (velocity > 250) {
                // Swipe right -> previous story/reel
                if (_currentStoryIndex > 0) {
                  HapticFeedback.selectionClick();
                  setState(() => _currentStoryIndex--);
                } else if (widget.onPrevReel != null) {
                  widget.onPrevReel!();
                }
              } else if (velocity < -250) {
                // Swipe left -> next story/reel
                if (_currentStoryIndex < stories.length - 1) {
                  HapticFeedback.selectionClick();
                  setState(() => _currentStoryIndex++);
                } else {
                  widget.onNextReel();
                }
              }
            },
          ),
        ),

        // 4. Ultra-Minimal Story Progress Indicators at Top (User Audio Directive: minimal modern design)
        if (stories.length > 1)
          Positioned(
            top: MediaQuery.of(context).padding.top + 12,
            left: 54,
            right: 54,
            child: Row(
              children: List.generate(stories.length, (sIdx) {
                final isPassedOrCurrent = sIdx <= activeIndex;
                return Expanded(
                  child: Container(
                    height: 2.2,
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    decoration: BoxDecoration(
                      color: isPassedOrCurrent
                          ? const Color(0xFFFFFC00)
                          : Colors.white.withValues(alpha: 0.25),
                      borderRadius: BorderRadius.circular(1.5),
                      boxShadow: isPassedOrCurrent
                          ? [
                              BoxShadow(
                                color: const Color(0xFFFFFC00)
                                    .withValues(alpha: 0.6),
                                blurRadius: 4,
                              ),
                            ]
                          : null,
                    ),
                  ),
                );
              }),
            ),
          ),

        // 🔙 Back / Exit Button (Top Left - User Audio Directive: Always provide back option in vibes)
        Positioned(
          top: MediaQuery.of(context).padding.top + 6,
          left: 12,
          child: GestureDetector(
            onTap: () {
              HapticFeedback.lightImpact();
              if (widget.onClose != null) {
                widget.onClose!();
              } else if (Navigator.canPop(context)) {
                Navigator.pop(context);
              }
            },
            child: Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.black.withValues(alpha: 0.55),
                border: Border.all(color: Colors.white24, width: 0.8),
              ),
              child: const Center(
                child: Icon(
                  Icons.arrow_back_ios_new_rounded,
                  color: Colors.white,
                  size: 16,
                ),
              ),
            ),
          ),
        ),

        // 5. Creator Info & Badge at Bottom Left (Tappable to Visit Citadel)
        Positioned(
          left: 16,
          right: 84,
          bottom: MediaQuery.of(context).padding.bottom + 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  HapticFeedback.mediumImpact();
                  PocketCitadelAttackPage.openForUser(
                    context,
                    userId: vibe.userId,
                    targetName: vibe.authorName,
                  );
                },
                child: Row(
                  children: [
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                            color: const Color(0xFFFFFC00), width: 1.8),
                        boxShadow: [
                          BoxShadow(
                            color:
                                const Color(0xFFFFFC00).withValues(alpha: 0.35),
                            blurRadius: 8,
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: vibe.authorAvatarUrl != null &&
                                vibe.authorAvatarUrl!.startsWith('http')
                            ? Image.network(
                                vibe.authorAvatarUrl!,
                                fit: BoxFit.cover,
                                errorBuilder: (_, __, ___) => const Icon(
                                    Icons.person,
                                    color: Colors.white70),
                              )
                            : const Icon(Icons.person, color: Colors.white70),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Flexible(
                                child: Text(
                                  vibe.authorName,
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontSize: 15,
                                    fontWeight: FontWeight.bold,
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                              if (vibe.isRobot) ...[
                                const SizedBox(width: 5),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 5, vertical: 1.5),
                                  decoration: BoxDecoration(
                                    color:
                                        Colors.blueGrey.withValues(alpha: 0.5),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: const Text('BOT',
                                      style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 8.5,
                                          fontWeight: FontWeight.bold)),
                                ),
                              ],
                            ],
                          ),
                          const SizedBox(height: 3),
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2.5),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFFFFC00)
                                      .withValues(alpha: 0.18),
                                  borderRadius: BorderRadius.circular(6),
                                  border: Border.all(
                                    color: const Color(0xFFFFFC00)
                                        .withValues(alpha: 0.5),
                                    width: 0.9,
                                  ),
                                ),
                                child: Text(
                                  '✨ Vibes',
                                  style: GoogleFonts.outfit(
                                    color: const Color(0xFFFFFC00),
                                    fontSize: 10.5,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              if (stories.length > 1) ...[
                                const SizedBox(width: 6),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 6, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.white12,
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Text(
                                    '${activeIndex + 1}/${stories.length}',
                                    style: const TextStyle(
                                        color: Colors.white70,
                                        fontSize: 10,
                                        fontWeight: FontWeight.w600),
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              if (caption != null && caption.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(
                  caption,
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ],
          ),
        ),

        // 6. Right Side Action Rail (Next Reel Arrow, Home Visit, Like, Share)
        Positioned(
          right: 14,
          bottom: MediaQuery.of(context).padding.bottom + 24,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 🟢 Green Arrow Button to Next Reel (User Audio Directive: tap to advance)
              GestureDetector(
                onTap: () {
                  HapticFeedback.selectionClick();
                  widget.onNextReel();
                },
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: const LinearGradient(
                      colors: [Color(0xFF00E676), Color(0xFF10B981)],
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF00E676).withValues(alpha: 0.5),
                        blurRadius: 10,
                        offset: const Offset(0, 2),
                      ),
                    ],
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: const Center(
                    child: Icon(Icons.keyboard_arrow_down_rounded,
                        color: Colors.black, size: 28),
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // 🏰 Home Visit Action Button (User Audio Directive: Must visit author's house / citadel)
              GestureDetector(
                onTap: () {
                  HapticFeedback.mediumImpact();
                  PocketCitadelAttackPage.openForUser(
                    context,
                    userId: vibe.userId,
                    targetName: vibe.authorName,
                  );
                },
                child: Column(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: const LinearGradient(
                          colors: [Color(0xFFFFFC00), Color(0xFFFF9100)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color:
                                const Color(0xFFFFFC00).withValues(alpha: 0.45),
                            blurRadius: 10,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: const Center(
                        child: Icon(Icons.castle_rounded,
                            color: Colors.black, size: 22),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Home Visit',
                      style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 14),

              // ❤️ Like Button
              GestureDetector(
                onTap: () {
                  HapticFeedback.lightImpact();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('❤️ Liked Vibe!'),
                      behavior: SnackBarBehavior.floating,
                      backgroundColor: Color(0xFF1E293B),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black.withValues(alpha: 0.6),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: const Icon(Icons.favorite_rounded,
                      color: Color(0xFFEF4444), size: 22),
                ),
              ),
              const SizedBox(height: 14),

              // ↗️ Share Button
              GestureDetector(
                onTap: () {
                  HapticFeedback.mediumImpact();
                  PocketFeedVibeShareSheet.show(
                    context,
                    customText:
                        '✨ ${vibe.authorName}\'s Vibe\n${caption ?? ''}\n$mediaUrl',
                  );
                },
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black.withValues(alpha: 0.6),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: const Icon(Icons.share_rounded,
                      color: Colors.white, size: 20),
                ),
              ),
              const SizedBox(height: 14),

              // 🛡️ Safety Menu Button (Report / Block Vibe)
              GestureDetector(
                onTap: () => _showVibeSafetyMenu(vibe),
                child: Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black.withValues(alpha: 0.6),
                    border: Border.all(color: Colors.white24),
                  ),
                  child: const Icon(Icons.more_vert_rounded,
                      color: Colors.white70, size: 20),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  void _showVibeSafetyMenu(ReelVibeCard vibe) {
    HapticFeedback.selectionClick();
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF1E293B),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              margin: const EdgeInsets.symmetric(vertical: 10),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            ListTile(
              leading:
                  const Icon(Icons.flag_rounded, color: Colors.orangeAccent),
              title: const Text('Report Vibe',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w600)),
              subtitle: const Text('Flag inappropriate video or image',
                  style: TextStyle(color: Colors.white54, fontSize: 12)),
              onTap: () {
                Navigator.pop(ctx);
                ReportHelper.showReportDialog(
                  context: context,
                  contentType: 'vibe',
                  contentId: vibe.id,
                  contentTitle: "${vibe.authorName}'s Vibe",
                  onReportSubmitted: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                            'Report filed. We will review this media within 24 hours.'),
                        backgroundColor: Color(0xFF10B981),
                        behavior: SnackBarBehavior.floating,
                      ),
                    );
                  },
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.block_rounded, color: Colors.redAccent),
              title: Text('Block ${vibe.authorName}',
                  style: const TextStyle(
                      color: Colors.redAccent, fontWeight: FontWeight.w600)),
              subtitle: const Text('Hide all content from this creator',
                  style: TextStyle(color: Colors.white54, fontSize: 12)),
              onTap: () async {
                Navigator.pop(ctx);
                await ReportHelper.blockUser(
                  context: context,
                  targetUserId: vibe.userId,
                  targetUserName: vibe.authorName,
                  onBlocked: () {
                    widget.onNextReel();
                  },
                );
              },
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
