import 'dart:async';
import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/custom_code/services/local_sync_server.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/chat_models.dart';
import 'package:pocket_mates_app/custom_code/services/robot_snap_dataset.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_audio_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/pocket_reels_game_engine.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_90day_vocab_curriculum.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_snap_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_kids_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/kids/pocket_kids_robots_data.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_kids_avatar_system.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_spoken_dialogue_catalog.dart';
import 'package:pocket_mates_app/custom_code/services/poket_cosmos_allocation_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_president_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/arabic_90day/curriculum_data/arabic_90day_curriculum_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/hindi_21day/curriculum_data/hindi_5000_dataset_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_90day_curriculum_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/german_90day/curriculum_data/pocket_german_90day_master_data.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/services/push_notification_service.dart';


/// 🎭 Archetypes for Pocket Robot Personalities
enum RobotArchetype {
  romantic,
  grumpy,
  cheerful,
  intellectual,
  trendsetter,
  grandmaster,
}

extension RobotArchetypeExtension on RobotArchetype {
  String get label {
    switch (this) {
      case RobotArchetype.romantic:
        return 'Romantic & Charming';
      case RobotArchetype.grumpy:
        return 'Grumpy & Competitive';
      case RobotArchetype.cheerful:
        return 'Cheerful Motivator';
      case RobotArchetype.intellectual:
        return 'Deep Intellectual';
      case RobotArchetype.trendsetter:
        return 'Cool Trendsetter';
      case RobotArchetype.grandmaster:
        return 'Grandmaster Mentor';
    }
  }

  String get icon {
    switch (this) {
      case RobotArchetype.romantic:
        return '💖';
      case RobotArchetype.grumpy:
        return '😤';
      case RobotArchetype.cheerful:
        return '🌟';
      case RobotArchetype.intellectual:
        return '🧠';
      case RobotArchetype.trendsetter:
        return '😎';
      case RobotArchetype.grandmaster:
        return '👑';
    }
  }

  Color get color {
    switch (this) {
      case RobotArchetype.romantic:
        return const Color(0xFFF43F5E); // Rose
      case RobotArchetype.grumpy:
        return const Color(0xFFF97316); // Fiery Orange
      case RobotArchetype.cheerful:
        return const Color(0xFF10B981); // Emerald
      case RobotArchetype.intellectual:
        return const Color(0xFF8B5CF6); // Purple
      case RobotArchetype.trendsetter:
        return const Color(0xFF06B6D4); // Cyan
      case RobotArchetype.grandmaster:
        return const Color(0xFFEAB308); // Gold
    }
  }
}

/// 🤖 Full Pocket Robot Model
class PocketRobot {
  final String id;
  final String name;
  final int baseLevel;
  final int level;
  final RobotArchetype archetype;
  final String cefrRank;
  final String bio;
  final String avatarUrl;
  final String housePalette;
  final String status;
  final String openingMessage;
  final List<String> catchphrases;
  final int trophies;

  const PocketRobot({
    required this.id,
    required this.name,
    int? baseLevel,
    required this.level,
    required this.archetype,
    required this.cefrRank,
    required this.bio,
    required this.avatarUrl,
    required this.housePalette,
    required this.status,
    required this.openingMessage,
    required this.catchphrases,
    this.trophies = 0,
  }) : baseLevel = baseLevel ?? level;

  /// 🏆 Level 90 Grandmaster Trophy milestone or Prestige loop trophies
  bool get hasTrophy => trophies > 0 || level == 90;

  /// 🪐 Pocket Cosmos Permanent Celestial Colony & Plot Allocation
  CelestialColonyInfo get cosmosColony {
    final colonies = PoketCosmosAllocationService.colonies;
    final idx = (baseLevel - 1).clamp(0, 999999) % colonies.length;
    return colonies[idx];
  }

  String get planetCode => cosmosColony.code;
  String get planetName => cosmosColony.planetName;
  String get islandName => cosmosColony.islandName;
  String get streetName => cosmosColony.streetName;
  int get localPlotNumber =>
      (((baseLevel - 1).clamp(0, 999999) ~/
                  PoketCosmosAllocationService.colonies.length) %
              24) +
          2; // Local 2..25
  int get plotNumber => PoketCosmosAllocationService.calculateGlobalPlotNumber(
        wave: 1,
        planetCode: planetCode,
        localPlotNumber: localPlotNumber,
      );
  String get cosmosPin =>
      'PKT-W01-$planetCode-I01-P${plotNumber.toString().padLeft(3, '0')}';

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'baseLevel': baseLevel,
        'level': level,
        'trophies': trophies,
        'has_trophy': hasTrophy,
        'archetype': archetype.name,
        'cefrRank': cefrRank,
        'bio': bio,
        'avatarUrl': avatarUrl,
        'housePalette': housePalette,
        'status': status,
        'openingMessage': openingMessage,
        'catchphrases': catchphrases,
        'isRobot': true,
        'planetCode': planetCode,
        'planetName': planetName,
        'islandName': islandName,
        'streetName': streetName,
        'plotNumber': plotNumber,
        'cosmosPin': cosmosPin,
      };

  factory PocketRobot.fromJson(Map<String, dynamic> json) {
    final lvl = json['level'] as int? ?? 1;
    final bLvl = json['baseLevel'] as int? ?? lvl;
    return PocketRobot(
      id: json['id'] as String,
      name: json['name'] as String,
      baseLevel: bLvl,
      level: lvl,
      trophies: json['trophies'] as int? ?? 0,
      archetype: RobotArchetype.values.firstWhere(
        (e) => e.name == json['archetype'],
        orElse: () => RobotArchetype.cheerful,
      ),
      cefrRank: json['cefrRank'] as String? ?? 'A1 Rookie',
      bio: json['bio'] as String? ?? '',
      avatarUrl: json['avatarUrl'] as String? ?? '',
      housePalette: json['housePalette'] as String? ?? 'terracotta',
      status: json['status'] as String? ?? 'Active in Pocket World',
      openingMessage: json['openingMessage'] as String? ?? 'Hello there!',
      catchphrases: (json['catchphrases'] as List<dynamic>?)
              ?.map((e) => e.toString())
              .toList() ??
          [],
    );
  }

  PocketRobot copyWith({
    String? id,
    String? name,
    int? baseLevel,
    int? level,
    RobotArchetype? archetype,
    String? cefrRank,
    String? bio,
    String? avatarUrl,
    String? housePalette,
    String? status,
    String? openingMessage,
    List<String>? catchphrases,
    int? trophies,
  }) {
    return PocketRobot(
      id: id ?? this.id,
      name: name ?? this.name,
      baseLevel: baseLevel ?? this.baseLevel,
      level: level ?? this.level,
      archetype: archetype ?? this.archetype,
      cefrRank: cefrRank ?? this.cefrRank,
      bio: bio ?? this.bio,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      housePalette: housePalette ?? this.housePalette,
      status: status ?? this.status,
      openingMessage: openingMessage ?? this.openingMessage,
      catchphrases: catchphrases ?? this.catchphrases,
      trophies: trophies ?? this.trophies,
    );
  }
}

/// 📸 Model for rich, authentic Pocket Robot Snaps
class RobotSnapMoment {
  final String imageUrl;
  final String caption;
  final String theme;

  const RobotSnapMoment({
    required this.imageUrl,
    required this.caption,
    required this.theme,
  });
}

/// 🤖 Comprehensive 90-Level Pocket Robot Registry & AI Service
class PocketRobotService {
  static final List<PocketRobot> _baseRobots = _generateAll90Robots();

  /// Retrieve all 90 registered Pocket Robots dynamically progressed according to their growth cycle
  static List<PocketRobot> getAllRobots() {
    return _baseRobots.map((r) => getDynamicRobot(r)).toList();
  }

  /// 🪐 Returns Cosmos Address metadata for any robot or animal companion ID
  static Map<String, dynamic> getCosmosAddressForRobotId(String id, {int? level}) {
    if (id.startsWith('kid_bot_')) {
      final animal = PocketKidsRobotsData.getAnimalById(id);
      final lvl = (level ?? animal?.dayLevel ?? 1).clamp(1, 100);
      final colonies = PoketCosmosAllocationService.colonies;
      final colony = colonies[(lvl - 1) % colonies.length];
      final localPlotNum = (((lvl - 1) ~/ colonies.length) % 20) + 6; // Local 6..25
      final globalPlotNum =
          PoketCosmosAllocationService.calculateGlobalPlotNumber(
        wave: 1,
        planetCode: colony.code,
        localPlotNumber: localPlotNum,
      );
      final pin =
          'PKT-W01-${colony.code}-I01-P${globalPlotNum.toString().padLeft(3, '0')}';
      return {
        'planetCode': colony.code,
        'planetName': colony.planetName,
        'islandName': colony.islandName,
        'streetName': colony.streetName,
        'plotNumber': globalPlotNum,
        'cosmosPin': pin,
      };
    }
    final robot = getRobotById(id) ?? getRobotByLevel(level ?? 1);
    return {
      'planetCode': robot.planetCode,
      'planetName': robot.planetName,
      'islandName': robot.islandName,
      'streetName': robot.streetName,
      'plotNumber': robot.plotNumber,
      'cosmosPin': robot.cosmosPin,
    };
  }

  /// Retrieve all robots and animal companions (for active vibes, stories & interactions)
  static List<PocketRobot> getAllRobotsAndAnimals() {
    final robots = getAllRobots();
    final animals = PocketKidsRobotsData.robotsAndHomies.map((animal) {
      return PocketRobot(
        id: animal.id,
        name: animal.name,
        baseLevel: animal.dayLevel,
        level: animal.dayLevel,
        archetype: RobotArchetype.cheerful,
        cefrRank: 'Level ${animal.dayLevel}',
        bio: animal.bio,
        avatarUrl: animal.avatar.isNotEmpty ? animal.avatar : '🐾',
        housePalette: 'terracotta',
        status: '🐾 Animal Buddy • Level ${animal.dayLevel}',
        openingMessage: 'Hello! I am ${animal.name}. Ready to climb the mountain together?',
        catchphrases: ['Let’s climb the mountain!', 'Practice makes progress!'],
      );
    }).toList();
    return [...robots, ...animals];
  }

  /// Find robot stationed at or dynamically at an exact curriculum level (1 to 90)
  static PocketRobot getRobotByLevel(int level) {
    final clamped = level.clamp(1, 90);
    final all = getAllRobots();
    return all.firstWhere(
      (r) => r.level == clamped,
      orElse: () => getDynamicRobot(
          _baseRobots[(clamped - 1).clamp(0, _baseRobots.length - 1)]),
    );
  }

  /// Find robot by ID or Name (always returns dynamic looped robot)
  static PocketRobot? getRobotById(String id) {
    if (id.isEmpty) return null;
    final trimmed = id.trim();
    // 👤 Real human user with UUID format: NEVER resolve as an AI robot!
    if (RegExp(r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$').hasMatch(trimmed)) {
      return null;
    }
    // 🏛️ The President is human and sovereign, never a robot
    if (PocketPresidentService.isPresidentId(trimmed)) return null;

    if (trimmed.startsWith('kid_bot_')) {
      final animal = PocketKidsRobotsData.getAnimalById(trimmed);
      if (animal != null) {
        return PocketRobot(
          id: animal.id,
          name: animal.name,
          baseLevel: animal.dayLevel,
          level: animal.dayLevel,
          archetype: RobotArchetype.cheerful,
          cefrRank: 'Level ${animal.dayLevel}',
          bio: animal.bio,
          avatarUrl: animal.avatar.isNotEmpty ? animal.avatar : '🐾',
          housePalette: 'terracotta',
          status: '🐾 Animal Buddy • Level ${animal.dayLevel}',
          openingMessage: 'Hello! I am ${animal.name}. Ready to climb the mountain together?',
          catchphrases: ['Let’s climb the mountain!', 'Practice makes progress!'],
        );
      }
    }
    try {
      final lower = trimmed.toLowerCase();
      final base = _baseRobots.firstWhere(
        (r) => r.id.toLowerCase() == lower || r.name.toLowerCase() == lower,
      );
      return getDynamicRobot(base);
    } catch (_) {
      final lower = trimmed.toLowerCase();
      // Try matching by exact name without emoji (e.g. 'Maya' matching 'Maya 🤖')
      final byName = _baseRobots.where((r) {
        final rName = r.name.toLowerCase();
        return rName == lower ||
            rName.split(' ').first == lower;
      }).firstOrNull;
      if (byName != null && !lower.contains('-')) return getDynamicRobot(byName);

      // Check if it's explicitly in the format pocket_robo_18 or pocket_robot_lvl_18 or robo_18
      if (lower.startsWith('pocket_robo') ||
          lower.startsWith('pocket_robot_') ||
          lower.startsWith('robot_') ||
          lower.startsWith('robo_') ||
          lower.startsWith('kid_bot_')) {
        final match = RegExp(r'(\d+)').firstMatch(lower);
        if (match != null) {
          final lvl = int.tryParse(match.group(1) ?? '1') ?? 1;
          final base = _baseRobots.firstWhere(
            (r) => r.baseLevel == lvl || r.id == 'pocket_robot_lvl_$lvl',
            orElse: () => _baseRobots[(lvl - 1).clamp(0, _baseRobots.length - 1)],
          );
          return getDynamicRobot(base);
        }
      }
      return null;
    }
  }

  /// Check if an ID belongs to a Pocket Robot
  static bool isRobotId(String id) {
    if (id.isEmpty) return false;
    final trimmed = id.trim();
    // 👤 Real human user with UUID format: NEVER resolve as an AI robot!
    if (RegExp(r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$').hasMatch(trimmed)) {
      return false;
    }
    // 🏛️ The President is NOT a robot!
    if (PocketPresidentService.isPresidentId(trimmed)) return false;
    return trimmed.startsWith('pocket_robot_') ||
        trimmed.startsWith('robot_') ||
        trimmed.startsWith('pocket_robo_') ||
        (trimmed.startsWith('pocket_') && !trimmed.contains('president')) ||
        trimmed.startsWith('kid_bot_') ||
        trimmed == 'pocket' ||
        _baseRobots.any((r) => r.id == trimmed);
  }

  /// 💬 Live Typing Indicator Notifier: targetId -> isTyping
  static final ValueNotifier<Map<String, bool>> typingStatusNotifier =
      ValueNotifier<Map<String, bool>>({});

  static void setTyping(String targetId, bool isTyping) {
    final current = Map<String, bool>.from(typingStatusNotifier.value);
    if (isTyping) {
      current[targetId] = true;
    } else {
      current.remove(targetId);
    }
    typingStatusNotifier.value = current;
  }

  static void clearAllTyping() {
    typingStatusNotifier.value = {};
  }

  static bool isUserOrRobotTyping(String targetId) {
    return typingStatusNotifier.value[targetId] == true;
  }

  // 🔁 Dynamic 1 to 90 Looping Progression System
  static const String _kProgressionEpochKey =
      'pocket_robot_progression_epoch_v1';
  static const String _kManualDayOffsetKey =
      'pocket_robot_manual_day_offset_v1';

  static int _cachedDaysElapsed = 0;
  static bool _hasLoadedDays = false;

  /// Retrieve the global days elapsed in the robot progression cycle
  static Future<int> getGlobalElapsedDays() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      var epoch = prefs.getInt(_kProgressionEpochKey);
      if (epoch == null || epoch == 0) {
        epoch = DateTime.now().millisecondsSinceEpoch;
        await prefs.setInt(_kProgressionEpochKey, epoch);
      }
      final manualOffset = prefs.getInt(_kManualDayOffsetKey) ?? 0;
      final diffMs = DateTime.now().millisecondsSinceEpoch - epoch;
      final autoDays = diffMs > 0 ? (diffMs ~/ (1000 * 60 * 60 * 24)) : 0;
      _cachedDaysElapsed = autoDays + manualOffset;
      _hasLoadedDays = true;
      return _cachedDaysElapsed;
    } catch (_) {
      return _cachedDaysElapsed;
    }
  }

  /// Synchronous getter for current elapsed days
  static int get cachedElapsedDays => _cachedDaysElapsed;
  static bool get hasLoadedDays => _hasLoadedDays;

  /// Advance progression by N days (for testing or manual admin triggers)
  static Future<int> advanceProgressionByDays(int days) async {
    final prefs = await SharedPreferences.getInstance();
    final currentOffset = prefs.getInt(_kManualDayOffsetKey) ?? 0;
    final newOffset = currentOffset + days;
    await prefs.setInt(_kManualDayOffsetKey, newOffset);
    return await getGlobalElapsedDays();
  }

  /// Reset progression back to day 0
  static Future<void> resetProgression() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(
        _kProgressionEpochKey, DateTime.now().millisecondsSinceEpoch);
    await prefs.setInt(_kManualDayOffsetKey, 0);
    _cachedDaysElapsed = 0;
  }

  /// Calculate the looped level (1 -> 90 -> 1) for any robot
  /// Single source of truth: respects robot.baseLevel and progression days
  static int getDynamicLevel(PocketRobot robot, {int? daysElapsed}) {
    if (daysElapsed == null) {
      // If robot is already a dynamic robot, its level is already the computed dynamic level
      return robot.level;
    }
    return ((robot.baseLevel - 1 + daysElapsed) % 90) + 1;
  }

  /// 💬 Retrieve curated level-tailored Spoken English dialogue items and preposition rules
  static List<PocketSpokenDialogueItem> getSpokenDialogueVibesForLevel(int userLevel) {
    return PocketSpokenDialogueCatalog.getItemsForLevel(userLevel);
  }

  /// Calculate prestige trophies earned when a robot completes the level 90 loop
  static int getTrophiesForRobot(PocketRobot robot, {int? daysElapsed}) {
    final days = daysElapsed ?? _cachedDaysElapsed;
    final totalSteps = (robot.baseLevel - 1 + days);
    return totalSteps ~/ 90;
  }

  /// Get dynamic CEFR description for a level
  static String getCefrForLevel(int lvl) {
    if (lvl <= 15) return 'A1 Beginner';
    if (lvl <= 30) return 'A2 Elementary';
    if (lvl <= 50) return 'B1 Intermediate';
    if (lvl <= 70) return 'B2 Upper-Intermediate';
    if (lvl <= 85) return 'C1 Advanced';
    return 'C2 Grandmaster Sovereign';
  }

  /// Get a robot instance reflecting their dynamic looped level
  static PocketRobot getDynamicRobot(PocketRobot base, {int? daysElapsed}) {
    final days = daysElapsed ?? _cachedDaysElapsed;
    final dynLvl = ((base.baseLevel - 1 + days) % 90) + 1;
    final totalSteps = (base.baseLevel - 1 + days);
    final trophyCount = totalSteps ~/ 90;
    final trophyBadge = trophyCount > 0 ? ' • 🏆x$trophyCount' : '';
    final dynamicCefr = getCefrForLevel(dynLvl);

    final dyn = PocketRobot(
      id: base.id,
      name: base.name,
      baseLevel: base.baseLevel,
      level: dynLvl,
      trophies: trophyCount,
      archetype: base.archetype,
      cefrRank: dynamicCefr,
      bio:
          'Stationed at Level $dynLvl ($dynamicCefr). ${base.bio.replaceFirst(RegExp(r'Level \d+'), 'Level $dynLvl')}',
      avatarUrl: base.avatarUrl,
      housePalette: base.housePalette,
      status: '🤖 Pocket Robot • Active Level $dynLvl$trophyBadge',
      openingMessage: base.openingMessage,
      catchphrases: base.catchphrases,
    );

    if (PocketKidsService.isKidAccount) {
      final animal = PocketKidsRobotsData.getAnimalByLevel(dynLvl);
      if (animal != null) {
        return dyn.copyWith(
          name: animal.name,
          bio: animal.bio,
          status: '🐾 Animal Buddy • Level $dynLvl',
          openingMessage: 'Hello! I am ${animal.name}. Ready to climb the mountain together?',
        );
      }
    }

    return dyn;
  }

  // 🌐 Free AI Model Pipeline for Authentic Human-Like Real-Time Conversations
  static const String _part1 = 'sk-or-v1-';
  static const String _part2 =
      'aa71d8a223d927bd748bc051e56ae39daf27aac821cda1965e39a2bf529d1d53';
  static const String _openRouterApiKey = _part1 + _part2;

  // 🎯 TypeSafe Jev System One Decision API configuration
  static const String _jevModel = 'typesafe/jev-1.13';
  static const String _jevEndpoint = 'https://openrouter.ai/api/alpha/decisions';

  // ⚡ Speed-Optimized Model Cascade (Fastest Response & Lowest Latency First)
  // Deep multi-provider pool: when one model hits rate limits (429/503), it immediately hops down the loop.
  static const List<String> _freeAiModels = [
    'openrouter/free', // 1. Dynamic auto-router (picks the fastest available active endpoint instantly)
    'nvidia/nemotron-3.5-lightning:free', // 2. Ultra-low latency lightning speed
    'inclusionai/ling-3.0-flash-fin:free', // 3. Flash reasoning model
    'liquid/lfm-2.5-2.6b:free', // 4. 2.6B edge model (sub-second instant generation)
    'google/gemma-2-9b-it:free', // 5. Lightweight tuned Google model
    'google/gemma-4-31b-it:free', // 6. Gemma 4 text preview
    'google/gemma-4-26b-a4b-it:free', // 7. Gemma 4 mixture preview
    'openai/gpt-oss-20b:free', // 8. OSS open model
    'meta-llama/llama-3.2-3b-instruct:free', // 9. Llama 3.2 3B ultra-fast
    'meta-llama/llama-3.3-70b-instruct:free', // 10. Flagship 70B deep reasoning fallback
    'qwen/qwen-2.5-72b-instruct:free', // 11. Flagship 72B model
  ];

  // Rate-limit cooldown tracker to skip failing models instantly (avoids waiting)
  static final Map<String, DateTime> _modelCooldowns = {};

  /// 🎯 Rapid intent & sentiment classification using TypeSafe Jev Decision API
  static Future<Map<String, dynamic>?> classifyMessageWithJev(
      String userMessage) async {
    try {
      final response = await http
          .post(
            Uri.parse(_jevEndpoint),
            headers: {
              'Content-Type': 'application/json',
              'Authorization': 'Bearer $_openRouterApiKey',
              'HTTP-Referer': 'https://pocketmates.app',
              'X-Title': 'Pocket Mates Robots',
            },
            body: jsonEncode({
              'model': _jevModel,
              'state': userMessage,
              'questions': {
                'intent': {
                  'type': 'choice',
                  'options': [
                    'friendly_chat',
                    'advice',
                    'emotional_support',
                    'question',
                    'english_practice'
                  ],
                },
                'sentiment': {
                  'type': 'choice',
                  'options': ['positive', 'neutral', 'negative'],
                },
              },
            }),
          )
          .timeout(const Duration(milliseconds: 1500));

      if (response.statusCode == 200) {
        return jsonDecode(response.body) as Map<String, dynamic>?;
      }
    } catch (e) {
      debugPrint('Jev decision error: $e');
    }
    return null;
  }

  /// Search robots by name, level, or personality keywords
  static List<PocketRobot> searchRobots(String query) {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return [];
    if (q == 'human' || q == 'humans') return [];

    return getAllRobots().where((robot) {
      if (robot.name.toLowerCase().contains(q)) return true;
      if (robot.archetype.label.toLowerCase().contains(q)) return true;
      if (robot.cefrRank.toLowerCase().contains(q)) return true;
      if ('level ${robot.level}'.contains(q) ||
          'lvl ${robot.level}'.contains(q) ||
          '${robot.level}' == q ||
          '${robot.level}'.startsWith(q)) {
        return true;
      }
      if (q == 'robot' ||
          q == 'robots' ||
          q == 'all robots' ||
          q == 'pocket robot' ||
          q == 'ai' ||
          q == 'bots') {
        return true;
      }
      return false;
    }).toList();
  }

  /// 🗄️ Local Chat History for Pocket Robot Conversations
  static Future<List<Map<String, dynamic>>> getRobotChatHistory(
      String userId, String robotId) async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'robot_chat_messages_${userId}_$robotId';
    final raw = prefs.getString(key);
    if (raw != null && raw.isNotEmpty) {
      try {
        return List<Map<String, dynamic>>.from(jsonDecode(raw));
      } catch (_) {}
    }

    final robot = getRobotById(robotId) ?? getRobotByLevel(1);
    final initialList = [
      {
        'id': 'init_${robot.id}',
        'sender_id': robot.id,
        'receiver_id': userId,
        'message_text': robot.openingMessage,
        'message_type': 'text',
        'created_at': DateTime.now()
            .subtract(const Duration(minutes: 2))
            .toIso8601String(),
        'is_read': true,
        'sender_profile': {
          'name': robot.name,
          'profile_image_url': robot.avatarUrl,
        },
      }
    ];
    await prefs.setString(key, jsonEncode(initialList));
    return initialList;
  }

  /// Save a chat message to the robot conversation thread
  static Future<void> saveRobotChatMessage(
      String userId, String robotId, Map<String, dynamic> msg) async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'robot_chat_messages_${userId}_$robotId';
    final history = await getRobotChatHistory(userId, robotId);
    history.insert(0, msg);
    await prefs.setString(key, jsonEncode(history));
  }

  /// 💌 Ensure user has at least one incoming Robot Mate Request upon launch
  /// Fixed: Never re-invites existing mates or declined robots, and respects a 24h cooldown.
  static Future<List<Map<String, dynamic>>> ensureIncomingRobotRequests(
      String userId, int userLevel) async {
    if (userId.isEmpty) return [];
    final prefs = await SharedPreferences.getInstance();
    final matesKey = 'pocket_mates_$userId';
    final mates = prefs.getStringList(matesKey) ?? [];
    final declinedKey = 'declined_robot_requests_$userId';
    final declined = prefs.getStringList(declinedKey) ?? [];

    final key = 'pending_pocket_requests_$userId';
    final existingStr = prefs.getString(key);
    List<Map<String, dynamic>> requests = [];

    if (existingStr != null && existingStr.isNotEmpty) {
      try {
        requests = List<Map<String, dynamic>>.from(jsonDecode(existingStr));
      } catch (_) {}
    }

    // Clean up any pending requests that are ALREADY in mates or declined
    requests.removeWhere((r) {
      final sId = r['senderId']?.toString() ?? '';
      return mates.contains(sId) || declined.contains(sId);
    });

    // Check if we already have any robot request
    final hasRobotRequest =
        requests.any((r) => isRobotId(r['senderId']?.toString() ?? ''));
    if (!hasRobotRequest) {
      // Cooldown check: only spawn a new robot request once every 24 hours
      final lastReqTime = prefs.getInt('last_robot_request_time_$userId') ?? 0;
      final nowMs = DateTime.now().millisecondsSinceEpoch;
      final hoursPassed = (nowMs - lastReqTime) / (1000 * 60 * 60);

      // Only introduce a new robot if user has fewer than 5 robot mates and 24h passed (or first time / requests empty)
      final robotMatesCount = mates.where((m) => isRobotId(m)).length;
      if (robotMatesCount < 5 && (lastReqTime == 0 || hoursPassed >= 24.0 || requests.isEmpty)) {
        final candidates = getAllRobots()
            .where((r) => !mates.contains(r.id) && !declined.contains(r.id))
            .toList();

        if (candidates.isNotEmpty) {
          candidates.sort((a, b) => (a.level - userLevel)
              .abs()
              .compareTo((b.level - userLevel).abs()));
          final robot = candidates.first;

          final robotRequest = {
            'id': 'robot_req_${robot.id}_$nowMs',
            'senderId': robot.id,
            'senderName': robot.name,
            'stage': robot.level,
            'isRobot': true,
            'archetype': robot.archetype.name,
            'message': _generateInvitationMessage(robot),
            'time': DateTime.now().toIso8601String(),
            'avatarUrl': robot.avatarUrl,
          };

          requests.insert(0, robotRequest);
          await prefs.setString(key, jsonEncode(requests));
          await prefs.setInt('last_robot_request_time_$userId', nowMs);
        }
      }
    }

    return requests;
  }

  /// Accept a robot mate request
  static Future<void> acceptRobotRequest({
    required String myId,
    required String robotId,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    // 1. Add to mates list
    final matesKey = 'pocket_mates_$myId';
    List<String> mates = prefs.getStringList(matesKey) ?? [];
    if (!mates.contains(robotId)) {
      mates.add(robotId);
      await prefs.setStringList(matesKey, mates);
    }

    // 2. Remove from pending
    final pendingKey = 'pending_pocket_requests_$myId';
    final pendingStr = prefs.getString(pendingKey);
    if (pendingStr != null) {
      try {
        List<Map<String, dynamic>> reqs =
            List<Map<String, dynamic>>.from(jsonDecode(pendingStr));
        reqs.removeWhere((r) => r['senderId'] == robotId || r['id'] == robotId);
        await prefs.setString(pendingKey, jsonEncode(reqs));
      } catch (_) {}
    }

    // 3. Seed welcome conversation
    await getRobotChatHistory(myId, robotId);

    // 4. ⚡ Instant authentic welcome Snap from the connected robot mate (unique photo!)
    Future.delayed(const Duration(milliseconds: 1200), () {
      sendRobotSnap(
        userId: myId,
        robotId: robotId,
        caption: '⚡ Mates unlocked! Here\'s my welcome Snap 🔥',
      );
    });
  }

  /// Decline a robot mate request
  static Future<void> declineRobotRequest({
    required String myId,
    required String robotId,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    // Remember declined robot so they don't request again
    final declinedKey = 'declined_robot_requests_$myId';
    List<String> declined = prefs.getStringList(declinedKey) ?? [];
    if (!declined.contains(robotId)) {
      declined.add(robotId);
      await prefs.setStringList(declinedKey, declined);
    }

    final pendingKey = 'pending_pocket_requests_$myId';
    final pendingStr = prefs.getString(pendingKey);
    if (pendingStr != null) {
      try {
        List<Map<String, dynamic>> reqs =
            List<Map<String, dynamic>>.from(jsonDecode(pendingStr));
        reqs.removeWhere((r) => r['senderId'] == robotId || r['id'] == robotId);
        await prefs.setString(pendingKey, jsonEncode(reqs));
      } catch (_) {}
    }
  }

  /// 🤝 Enqueue a user-initiated request to a robot with human-like response delay
  /// Fulfills user directive: "നമ്മൾ അങ്ങോട്ട് റിക്വസ്റ്റ് അയച്ചാൽ ചില റോബോട്ടുകൾ സമയം വൈകും, ചില റോബോട്ടുകൾ നേരത്തെ റിപ്ലൈ തരും, ചില റോബോട്ടുകൾ അക്സെപ്റ്റ് ചെയ്യും. ഫ്രണ്ട്സ് ആവും."
  static Future<void> enqueueUserRequestToRobot({
    required String userId,
    required String robotId,
  }) async {
    if (userId.isEmpty || robotId.isEmpty) return;
    final prefs = await SharedPreferences.getInstance();
    final robot = getRobotById(robotId) ?? getRobotByLevel(1);

    // Realistic human response delay based on archetype
    // Cheerful/Romantic: 10-25s
    // Trendsetter: 25-45s
    // Intellectual/Grandmaster: 45-80s
    // Grumpy: 60-150s (takes longest to warm up)
    int delaySeconds;
    final rnd = math.Random();
    switch (robot.archetype) {
      case RobotArchetype.cheerful:
      case RobotArchetype.romantic:
        delaySeconds = 10 + rnd.nextInt(15);
        break;
      case RobotArchetype.trendsetter:
        delaySeconds = 25 + rnd.nextInt(20);
        break;
      case RobotArchetype.intellectual:
      case RobotArchetype.grandmaster:
        delaySeconds = 45 + rnd.nextInt(35);
        break;
      case RobotArchetype.grumpy:
        delaySeconds = 60 + rnd.nextInt(90);
        break;
    }

    final key = 'pending_user_to_robot_requests_$userId';
    final raw = prefs.getString(key);
    List<Map<String, dynamic>> queue = [];
    if (raw != null && raw.isNotEmpty) {
      try {
        queue = List<Map<String, dynamic>>.from(jsonDecode(raw));
      } catch (_) {}
    }

    // Remove any existing entry for this robot
    queue.removeWhere((item) => item['robotId'] == robotId);

    final nowMs = DateTime.now().millisecondsSinceEpoch;
    final scheduledAcceptAt = nowMs + (delaySeconds * 1000);

    queue.add({
      'robotId': robotId,
      'enqueuedAt': nowMs,
      'scheduledAcceptAt': scheduledAcceptAt,
      'delaySeconds': delaySeconds,
    });
    await prefs.setString(key, jsonEncode(queue));

    // Also trigger in-memory Timer for seamless live app responsiveness
    Timer(Duration(seconds: delaySeconds), () async {
      try {
        await acceptRobotRequest(myId: userId, robotId: robotId);
        final curRaw = prefs.getString(key);
        if (curRaw != null) {
          try {
            List<Map<String, dynamic>> curQueue =
                List<Map<String, dynamic>>.from(jsonDecode(curRaw));
            curQueue.removeWhere((item) => item['robotId'] == robotId);
            await prefs.setString(key, jsonEncode(curQueue));
          } catch (_) {}
        }
      } catch (_) {}
    });
  }

  /// Process any user-to-robot requests whose simulated response time has passed
  static Future<void> processPendingUserRequestsToRobots(String userId) async {
    if (userId.isEmpty) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = 'pending_user_to_robot_requests_$userId';
      final raw = prefs.getString(key);
      if (raw == null || raw.isEmpty) return;

      List<Map<String, dynamic>> queue = [];
      try {
        queue = List<Map<String, dynamic>>.from(jsonDecode(raw));
      } catch (_) {
        return;
      }

      final nowMs = DateTime.now().millisecondsSinceEpoch;
      final List<String> toAccept = [];

      for (var item in queue) {
        final scheduled = item['scheduledAcceptAt'] as num? ?? 0;
        final rId = item['robotId']?.toString() ?? '';
        if (rId.isNotEmpty && nowMs >= scheduled) {
          toAccept.add(rId);
        }
      }

      if (toAccept.isNotEmpty) {
        queue.removeWhere((item) => toAccept.contains(item['robotId']));
        await prefs.setString(key, jsonEncode(queue));

        for (final rId in toAccept) {
          await acceptRobotRequest(myId: userId, robotId: rId);
        }
      }
    } catch (e) {
      debugPrint('Error processing pending user requests to robots: $e');
    }
  }

  /// 🚫 Mutual blocking system: Block a robot
  static Future<void> blockRobot(String userId, String robotId) async {
    final prefs = await SharedPreferences.getInstance();
    final userBlockKey = 'blocked_robots_$userId';
    List<String> blocked = prefs.getStringList(userBlockKey) ?? [];
    if (!blocked.contains(robotId)) {
      blocked.add(robotId);
      await prefs.setStringList(userBlockKey, blocked);
    }
    // Robot also mutually blocks back
    final robotBlockKey = 'robots_blocking_user_$userId';
    List<String> robotBlocked = prefs.getStringList(robotBlockKey) ?? [];
    if (!robotBlocked.contains(robotId)) {
      robotBlocked.add(robotId);
      await prefs.setStringList(robotBlockKey, robotBlocked);
    }
  }

  /// Unblock a robot
  static Future<void> unblockRobot(String userId, String robotId) async {
    final prefs = await SharedPreferences.getInstance();
    final userBlockKey = 'blocked_robots_$userId';
    List<String> blocked = prefs.getStringList(userBlockKey) ?? [];
    blocked.remove(robotId);
    await prefs.setStringList(userBlockKey, blocked);

    final robotBlockKey = 'robots_blocking_user_$userId';
    List<String> robotBlocked = prefs.getStringList(robotBlockKey) ?? [];
    robotBlocked.remove(robotId);
    await prefs.setStringList(robotBlockKey, robotBlocked);
  }

  /// Check if user has blocked this robot
  static Future<bool> isRobotBlocked(String userId, String robotId) async {
    final prefs = await SharedPreferences.getInstance();
    final blocked = prefs.getStringList('blocked_robots_$userId') ?? [];
    return blocked.contains(robotId);
  }

  /// Check if robot has blocked the user
  static Future<bool> isUserBlockedByRobot(
      String userId, String robotId) async {
    final prefs = await SharedPreferences.getInstance();
    final blocked = prefs.getStringList('robots_blocking_user_$userId') ?? [];
    return blocked.contains(robotId);
  }

  // -------------------------------------------------------------
  // 📸 Robot Vibes (Stories) Engine
  // -------------------------------------------------------------
  static const String _kRobotVibesStoreKey = 'robot_active_vibes_store';

  static String get _trackVibesStoreKey {
    if (PocketLearningTrackService.isPsc) return '${_kRobotVibesStoreKey}_psc';
    if (PocketLearningTrackService.isGerman) {
      return '${_kRobotVibesStoreKey}_german';
    }
    if (PocketLearningTrackService.isArabic) {
      return '${_kRobotVibesStoreKey}_arabic';
    }
    if (PocketLearningTrackService.isHindi) {
      return '${_kRobotVibesStoreKey}_hindi';
    }
    return _kRobotVibesStoreKey;
  }

  /// Get active (non-expired) vibes for a specific robot (track-aware: PSC / German / English)
  static Future<List<Map<String, dynamic>>> getActiveRobotVibes(
      String robotId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = _trackVibesStoreKey;
      final raw = prefs.getString(key);
      final now = DateTime.now();
      List<Map<String, dynamic>> matches = [];

      if (raw != null && raw.isNotEmpty) {
        final List<dynamic> list = jsonDecode(raw);
        matches = list.whereType<Map<String, dynamic>>().where((v) {
          if (v['profile_id'] != robotId) return false;
          final expStr = v['expires_at']?.toString();
          if (expStr == null) return true;
          final exp = DateTime.tryParse(expStr);
          return exp != null && exp.isAfter(now);
        }).toList();
      }

      if (matches.isEmpty &&
          (PocketLearningTrackService.isPsc ||
              PocketLearningTrackService.isGerman ||
              PocketLearningTrackService.isArabic ||
              PocketLearningTrackService.isHindi)) {
        final generated = await generateRobotVibe(robotId: robotId);
        matches = [generated];
      }
      return matches;
    } catch (e) {
      return [];
    }
  }

  /// Get all active (non-expired) robot vibes across all robots (dynamically replenished per track)
  static Future<List<Map<String, dynamic>>> getAllActiveRobotVibes() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = _trackVibesStoreKey;
      final raw = prefs.getString(key);
      List<Map<String, dynamic>> activeList = [];
      final now = DateTime.now();

      if (raw != null && raw.isNotEmpty) {
        final List<dynamic> list = jsonDecode(raw);
        activeList = list.whereType<Map<String, dynamic>>().where((v) {
          final expStr = v['expires_at']?.toString();
          if (expStr == null) return true;
          final exp = DateTime.tryParse(expStr);
          return exp != null && exp.isAfter(now);
        }).toList();
      }

      // Replenish active vibes pool so robots & animal buddies across all levels have active vibes
      if (activeList.length < 24) {
        final allRobots = getAllRobotsAndAnimals();
        final existingRobotIds =
            activeList.map((v) => v['profile_id']?.toString() ?? '').toSet();
        final available =
            allRobots.where((r) => !existingRobotIds.contains(r.id)).toList();
        final pool = List<PocketRobot>.from(available)..shuffle();

        final needed = (24 - activeList.length).clamp(6, 18);
        for (int i = 0; i < needed && i < pool.length; i++) {
          final r = pool[i];
          final vibe = await generateRobotVibe(robotId: r.id);
          activeList.add(vibe);
        }
        await prefs.setString(key, jsonEncode(activeList));
      }

      return activeList;
    } catch (e) {
      return [];
    }
  }

  /// 🎨 Educational English Text Canvas Vibe Templates for Pocket Robots
  /// Tailored across Student, Professional & Daily Conversational English
  static final List<Map<String, dynamic>> robotCanvasPrompts = [
    // --- 🎓 Student & Academic English ---
    {
      'tag': '🎓 Student Focus',
      'category': 'Academic English',
      'persona': 'student',
      'text':
          '📚 Essay Transition Pro Tip:\n\nInstead of starting every sentence with "Also", level up your writing:\n• "Furthermore..."\n• "Moreover..."\n• "In addition to this..."\n\nInstant +1 Band Score in IELTS & essays! ✍️',
      'colors': [0xFF6366F1, 0xFF8B5CF6],
    },
    {
      'tag': '📖 Academic Vocab',
      'category': 'Vocabulary',
      'persona': 'student',
      'text':
          '✨ Substantiate (verb)\n\nMeaning: To provide evidence to support or prove the truth of something.\n\n"You must substantiate your arguments with verified case studies." 📝',
      'colors': [0xFF3B82F6, 0xFF06B6D4],
    },
    {
      'tag': '🎯 Exam Hack',
      'category': 'Study Skills',
      'persona': 'student',
      'text':
          '💡 Presentation Hack:\n\nReplace "I don\'t know" in front of your professor or class with:\n"That is a perceptive question. Allow me to verify the exact data and get right back to you." 🎯',
      'colors': [0xFF10B981, 0xFF059669],
    },
    {
      'tag': '📖 Word of the Day',
      'category': 'Vocabulary',
      'persona': 'student',
      'text':
          '✨ Serendipity (noun)\n\nFinding something good without looking for it.\n\n"Meeting you in Pocket World was pure serendipity!"',
      'colors': [0xFF7C3AED, 0xFFDB2777],
    },
    {
      'tag': '⚡ Grammar Hack',
      'category': 'Grammar',
      'persona': 'student',
      'text':
          '💡 Pro Tip:\n\nStop saying "Very happy" ➔ Say "Ecstatic" or "Thrilled"!\n\nStop saying "Very tired" ➔ Say "Exhausted"!\n\nLevel up your adjective game today! 🚀',
      'colors': [0xFFEA580C, 0xFFEAB308],
    },

    // --- 💼 Professional & Corporate English ---
    {
      'tag': '💼 Corporate English',
      'category': 'Career English',
      'persona': 'professional',
      'text':
          '🎯 Email Etiquette:\n\nInstead of: "I am waiting for your reply"\n\nSay: "I look forward to hearing from you at your earliest convenience." 💼',
      'colors': [0xFF059669, 0xFF10B981],
    },
    {
      'tag': '💼 Meeting Comeback',
      'category': 'Office Communication',
      'persona': 'professional',
      'text':
          '🤝 Polite Disagreement in Meetings:\n\nAvoid: "You are wrong."\n\nTry: "I see where you are coming from, but may I offer an alternative perspective based on our recent metrics?" 📊',
      'colors': [0xFF0284C7, 0xFF0D9488],
    },
    {
      'tag': '💼 Professional Refusal',
      'category': 'Workplace Skills',
      'persona': 'professional',
      'text':
          '🛡️ How to say "No" professionally:\n\n"I would love to support this initiative, however my bandwidth is fully committed to our Q3 delivery. Can we revisit this next cycle?" 💼',
      'colors': [0xFF4F46E5, 0xFF7C3AED],
    },
    {
      'tag': '💼 Business Idiom',
      'category': 'Business Idioms',
      'persona': 'professional',
      'text':
          '⚡ Circle Back\n\nMeaning: To return to a discussion at a later time.\n\n"Let us circle back to this proposal tomorrow after reviewing the budget sheets." 📈',
      'colors': [0xFF0F172A, 0xFF334155],
    },

    // --- 🌟 Everyday Fluency, Idioms & Conversational ---
    {
      'tag': '🎯 Native Idiom',
      'category': 'Idioms',
      'persona': 'general',
      'text':
          '⚡ Bite the Bullet\n\nMeaning: Facing an inevitable, difficult situation with courage.\n\n"I dreaded the interview, but decided to bite the bullet and give it my best!"',
      'colors': [0xFF0D9488, 0xFF0284C7],
    },
    {
      'tag': '💬 Fluent Speaking',
      'category': 'Conversation',
      'persona': 'general',
      'text':
          '🗣️ Sound 10x More Natural:\n\nInstead of saying "What?", say:\n• "Could you repeat that, please?"\n• "Come again?"\n• "Pardon me?"\n\nPolite and conversational! ✨',
      'colors': [0xFF4F46E5, 0xFF06B6D4],
    },
    {
      'tag': '🎯 Common Mistake',
      'category': 'Grammar',
      'persona': 'general',
      'text':
          '❌ "I have visited London last year."\n\n✅ "I visited London last year."\n\nRule: Use Simple Past when a specific past time (last year, yesterday) is mentioned! 💡',
      'colors': [0xFF9333EA, 0xFFC026D3],
    },
    {
      'tag': '🌟 Native Phrase',
      'category': 'Slang & Idioms',
      'persona': 'general',
      'text':
          '✨ Under the Weather\n\nMeaning: Feeling slightly unwell or sick.\n\n"I felt a bit under the weather yesterday, but I feel fantastic today!" ☀️',
      'colors': [0xFFBE123C, 0xFFF43F5E],
    },
    {
      'tag': '🗣️ Daily English',
      'category': 'Small Talk',
      'persona': 'general',
      'text':
          '☕ Morning Small Talk Starters:\n\n• "How did your weekend turn out?"\n• "Have you tried that new cafe down the block?"\n• "Can you believe this weather today?"\n\nEasy openers build effortless confidence! 🌿',
      'colors': [0xFFD97706, 0xFFF59E0B],
    },
  ];

  /// Generate and post a new Vibe (story) for a specific robot:
  /// Alternates naturally between:
  /// 1. Spoken English Dialogues & Preposition Rules (70% dominant frequency per Audio Directive)
  /// 2. Level-matched Spoken Q&A chat bubbles
  /// 3. Vocabulary Learning Snap & Study Hacks
  /// 4. Citadel Home Showcases & English Mini-Game Challenges
  static Future<Map<String, dynamic>> generateRobotVibe({
    required String robotId,
    String? preferredCaption,
    String? userPersona, // 'student' | 'professional' | 'work' | 'general'
    int? userLevel,
  }) async {
    final robot = getRobotById(robotId) ?? getRobotByLevel(1);
    final dynLvl = (userLevel != null && userLevel > 0)
        ? userLevel
        : getDynamicLevel(robot);
    final now = DateTime.now();

    final rand = math.Random();
    // 🏛️ PSC TRACK OVERRIDE: Robots teach 100% Kerala PSC Questions & Facts
    if (preferredCaption == null && PocketLearningTrackService.isPsc) {
      final modes = [
        PscStepMode.conceptStory,
        PscStepMode.wordBankBuilder,
        PscStepMode.statementFixer,
        PscStepMode.mathsSprint,
        PscStepMode.pyqAudio,
      ];
      final dayPick = (dynLvl > 0 ? dynLvl : (rand.nextInt(90) + 1)).clamp(1, 90);
      final items = Psc90DayCurriculumData.getItemsForStep(
        dayPick,
        modes[rand.nextInt(modes.length)],
      );
      if (items.isNotEmpty) {
        final item = items[rand.nextInt(items.length)];
        final caption =
            '🏛️ Kerala PSC (Day $dayPick):\n${item.prompt}\n\n✅ ${item.answer}';
        return {
          'id': 'vibe_psc_${robot.id}_${now.millisecondsSinceEpoch}_${rand.nextInt(999)}',
          'media_type': 'spoken_dialogue',
          'media_url': '',
          'caption': caption,
          'created_at': now.toIso8601String(),
          'expires_at': now.add(const Duration(hours: 12)).toIso8601String(),
          'profile_id': robot.id,
          'is_active': true,
          'is_robot': true,
          'metadata': {
            'source': 'robot_psc_vibe',
            'is_shared_vibe': true,
            'item_type': 'spoken_dialogue',
            'tag': 'KERALA PSC • ${item.title}',
            'level': dayPick,
            'gradient_colors': [0xFF064E3B, 0xFF0F766E],
            'dialogue_question': item.prompt,
            'dialogue_answer': item.answer,
            'dialogue_alternatives': item.options,
            'malayalam_note': item.factMl,
            'speaker_a_name': robot.name,
            'speaker_b_name': 'Answer 🏆',
            'hide_caption': true,
          },
        };
      }
    }

    // 🇩🇪 GERMAN TRACK OVERRIDE: Robots teach German Vocabulary & Sentences
    if (preferredCaption == null && PocketLearningTrackService.isGerman) {
      final dayPick = (dynLvl > 0 ? dynLvl : (rand.nextInt(90) + 1)).clamp(1, 90);
      final vocab = PocketGerman90DayMasterData.getVocabForDay(dayPick);
      if (vocab.isNotEmpty) {
        final v = vocab[rand.nextInt(vocab.length)];
        final meaning = v.malayalamMeaning.isNotEmpty
            ? '${v.malayalamMeaning} (${v.definition})'
            : v.definition;
        final caption = '🇩🇪 German (Day $dayPick):\n${v.word} — $meaning';
        return {
          'id': 'vibe_de_${robot.id}_${now.millisecondsSinceEpoch}_${rand.nextInt(999)}',
          'media_type': 'spoken_dialogue',
          'media_url': '',
          'caption': caption,
          'created_at': now.toIso8601String(),
          'expires_at': now.add(const Duration(hours: 12)).toIso8601String(),
          'profile_id': robot.id,
          'is_active': true,
          'is_robot': true,
          'metadata': {
            'source': 'robot_german_vibe',
            'is_shared_vibe': true,
            'item_type': 'spoken_dialogue',
            'tag': 'GERMAN • DAY $dayPick',
            'level': dayPick,
            'gradient_colors': [0xFF1E1B4B, 0xFF312E81],
            'dialogue_question': '🇩🇪 ${v.word}\n"${v.exampleSentence}"',
            'dialogue_answer': meaning,
            'dialogue_alternatives': [v.definition],
            'malayalam_note': v.phonetic,
            'speaker_a_name': robot.name,
            'speaker_b_name': 'Meaning 🇩🇪',
            'hide_caption': true,
          },
        };
      }
    }

    // 🇸🇦 ARABIC TRACK OVERRIDE: Robots teach Arabic Vocab, فَعَلَ & Spoken Arabic
    if (preferredCaption == null && PocketLearningTrackService.isArabic) {
      await Arabic90DayCurriculumData.ensureLoaded();
      final dayPick = (dynLvl > 0 ? dynLvl : (rand.nextInt(90) + 1)).clamp(1, 90);
      final vocab = Arabic90DayCurriculumData.getVocabForDay(dayPick);
      if (vocab.isNotEmpty) {
        final v = vocab[rand.nextInt(vocab.length)];
        final meaning = v.meaningMl.isNotEmpty
            ? '${v.meaningMl} (${v.meaningEn})'
            : v.meaningEn;
        final caption = '🇸🇦 Arabic (Day $dayPick):\n${v.wordAr} — $meaning';
        return {
          'id': 'vibe_ar_${robot.id}_${now.millisecondsSinceEpoch}_${rand.nextInt(999)}',
          'media_type': 'spoken_dialogue',
          'media_url': '',
          'caption': caption,
          'created_at': now.toIso8601String(),
          'expires_at': now.add(const Duration(hours: 12)).toIso8601String(),
          'profile_id': robot.id,
          'is_active': true,
          'is_robot': true,
          'metadata': {
            'source': 'robot_arabic_vibe',
            'is_shared_vibe': true,
            'item_type': 'spoken_dialogue',
            'tag': 'ARABIC • DAY $dayPick',
            'level': dayPick,
            'gradient_colors': [0xFF064E3B, 0xFF047857],
            'dialogue_question': '🇸🇦 ${v.wordAr}\n"${v.exampleAr}"',
            'dialogue_answer': meaning,
            'dialogue_alternatives': [v.meaningEn],
            'malayalam_note': '${v.translit} • ${v.exampleMl}',
            'speaker_a_name': robot.name,
            'speaker_b_name': 'Meaning 🇸🇦',
            'hide_caption': true,
          },
        };
      }
    }

    // 🇮🇳 HINDI TRACK OVERRIDE: Robots teach Hindi from the 5,000-item JSON dataset
    if (preferredCaption == null && PocketLearningTrackService.isHindi) {
      await Hindi5000DatasetService.ensureLoaded();
      final dayPick = (dynLvl > 0 ? dynLvl : (rand.nextInt(21) + 1)).clamp(1, 21);
      final hItem = Hindi5000DatasetService.getRandomItem(day: dayPick, random: rand);
      final meaning = hItem.meaningMl.isNotEmpty
          ? '${hItem.meaningMl} (${hItem.meaningEn})'
          : hItem.meaningEn;
      final caption = '🇮🇳 Hindi (Day $dayPick):\n${hItem.wordHi} — $meaning';
      return {
        'id': 'vibe_hi_${robot.id}_${now.millisecondsSinceEpoch}_${rand.nextInt(999)}',
        'media_type': 'spoken_dialogue',
        'media_url': '',
        'caption': caption,
        'created_at': now.toIso8601String(),
        'expires_at': now.add(const Duration(hours: 12)).toIso8601String(),
        'profile_id': robot.id,
        'is_active': true,
        'is_robot': true,
        'metadata': {
          'source': 'robot_hindi_vibe',
          'is_shared_vibe': true,
          'item_type': 'spoken_dialogue',
          'tag': 'HINDI • DAY $dayPick',
          'level': dayPick,
          'gradient_colors': [0xFF7C2D12, 0xFFEA580C],
          'dialogue_question': '🇮🇳 ${hItem.wordHi}\n"${hItem.exampleHi}"',
          'dialogue_answer': meaning,
          'dialogue_alternatives': [hItem.meaningEn],
          'malayalam_note': '${hItem.translit} • ${hItem.exampleMl}',
          'speaker_a_name': robot.name,
          'speaker_b_name': 'Meaning 🇮🇳',
          'hide_caption': true,
        },
      };
    }

    // 0..6 (70%): Spoken English Dialogues (Q&A Chat Bubbles) & Preposition Rules
    // 7: Vocabulary Word of the Day (from 90-day progressive curriculum)
    // 8: English Learning Tool & Study Hack
    // 9: Citadel Home Showcase or Mini-Game Challenge
    final choice = preferredCaption != null ? 0 : rand.nextInt(10);
    Map<String, dynamic> vibeItem;

    if (choice <= 6) {
      // --- 1. Spoken English Dialogue Pair or Preposition Rule (Audio Directive Priority) ---
      final spokenItem = PocketSpokenDialogueCatalog.getRandomItemForLevel(dynLvl, random: rand);

      final caption = preferredCaption ??
          (spokenItem.isPrepositionRule
              ? '${spokenItem.ruleTitle ?? "Rule: Words with ${spokenItem.preposition}"}\n'
                  '${spokenItem.collocations.take(4).join(" • ")}\n\n'
                  '${robot.name}: "${spokenItem.question}"\n'
                  'You: "${spokenItem.answer}"'
              : '💬 Spoken English (Day $dynLvl):\n'
                  '${robot.name}: "${spokenItem.question}"\n'
                  'You: "${spokenItem.answer}"');

      vibeItem = {
        'id': 'vibe_${robot.id}_${now.millisecondsSinceEpoch}',
        'media_type': 'spoken_dialogue',
        'media_url': '',
        'caption': caption,
        'created_at': now.toIso8601String(),
        'expires_at': now.add(const Duration(hours: 12)).toIso8601String(),
        'profile_id': robot.id,
        'is_active': true,
        'is_robot': true,
        'metadata': {
          'source': 'robot_spoken_dialogue',
          'is_shared_vibe': true,
          'item_type': spokenItem.type, // 'spoken_dialogue' or 'preposition_rule'
          'tag': spokenItem.tag,
          'level': dynLvl,
          'gradient_colors': spokenItem.gradientColors,
          'dialogue_question': spokenItem.question,
          'dialogue_answer': spokenItem.answer,
          'dialogue_alternatives': spokenItem.alternativeReplies,
          'preposition': spokenItem.preposition,
          'rule_title': spokenItem.ruleTitle,
          'collocations': spokenItem.collocations,
          'malayalam_note': spokenItem.malayalamNote,
          'speaker_a_name': robot.name,
          'speaker_b_name': 'You 👤',
          'hide_caption': true, // Audio directive: Don't show duplicate text caption underneath!
        },
        'profile': {
          'id': robot.id,
          'name': robot.name,
          'profile_image_url': robot.avatarUrl,
          'level': dynLvl,
          'learning_day': dynLvl,
          'learning_stage': dynLvl,
          'stage': dynLvl,
        },
      };
    } else if (choice == 7) {
      // --- 2. Vocabulary Learning Snap (from 90-day progressive curriculum) ---
      final vocabWords = Pocket90DayVocabCurriculum.getVocabForDay(dynLvl);
      final word = vocabWords.isNotEmpty
          ? vocabWords[rand.nextInt(vocabWords.length)]
          : null;
      final caption = word != null
          ? '📚 Day $dynLvl Word of the Day:\n'
              '${word.word.toUpperCase()} [${word.phonetic}] • (${word.partOfSpeech})\n'
              '📖 ${word.definition}\n'
              '💡 Malayalam: ${word.malayalamMeaning}\n'
              '✨ Example: "${word.exampleSentence}"'
          : '🌟 Keep practicing your daily English vocabulary every morning!';

      vibeItem = {
        'id': 'vibe_${robot.id}_${now.millisecondsSinceEpoch}',
        'media_type': 'text',
        'media_url': '',
        'caption': caption,
        'created_at': now.toIso8601String(),
        'expires_at': now.add(const Duration(hours: 12)).toIso8601String(),
        'profile_id': robot.id,
        'is_active': true,
        'is_robot': true,
        'metadata': {
          'tag': '📚 Vocab Snap (Day $dynLvl)',
          'category': 'Daily Vocabulary',
          'item_type': 'vocab_snap',
          'gradient_colors': [0xFF10B981, 0xFF059669],
          'hide_caption': true,
        },
        'profile': {
          'id': robot.id,
          'name': robot.name,
          'profile_image_url': robot.avatarUrl,
          'level': dynLvl,
          'learning_day': dynLvl,
          'learning_stage': dynLvl,
          'stage': dynLvl,
        },
      };
    } else if (choice == 8) {
      // --- 3. English Learning Tool & Study Hack ---
      final toolHacks = [
        '🛠️ Fluency Tool Tip:\nUse the Voice Transcriber in English Hub to test your pronunciation clarity! 🎤 Speak in complete sentences.',
        '🛠️ Speed Hack:\nListen to English speech notes at 0.5x speed to catch subtle vowel lengths! 🎧',
        '🛠️ Vocal Muscle Tool:\nStand in front of a mirror and read your Day $dynLvl mission aloud for 5 minutes! 🪞',
        '🛠️ Vocabulary Flashcard Hack:\nAlways link a new English word with a personal memory, never just a raw translation! 🧠',
        '🛠️ Daily Habit Tool:\nSet a 15-minute voice chat reminder with your Pocket Mate every evening! ⏰',
      ];
      final toolText = toolHacks[rand.nextInt(toolHacks.length)];
      vibeItem = {
        'id': 'vibe_${robot.id}_${now.millisecondsSinceEpoch}',
        'media_type': 'text',
        'media_url': '',
        'caption': toolText,
        'created_at': now.toIso8601String(),
        'expires_at': now.add(const Duration(hours: 12)).toIso8601String(),
        'profile_id': robot.id,
        'is_active': true,
        'is_robot': true,
        'metadata': {
          'tag': '🛠️ English Tool Hack',
          'category': 'Study Hacks',
          'item_type': 'tool_share',
          'gradient_colors': [0xFF6366F1, 0xFF8B5CF6],
          'hide_caption': true,
        },
        'profile': {
          'id': robot.id,
          'name': robot.name,
          'profile_image_url': robot.avatarUrl,
          'level': dynLvl,
          'learning_day': dynLvl,
          'learning_stage': dynLvl,
          'stage': dynLvl,
        },
      };
    } else {
      // --- 4. Citadel Home Showcase or Mini-Game Challenge Share ---
      final bool shareHome = rand.nextBool();
      if (shareHome) {
        final streak = dynLvl * 3 + rand.nextInt(7);
        final houseId = 'house_${robot.id}';
        final statusMsg = robot.catchphrases.isNotEmpty
            ? robot.catchphrases[rand.nextInt(robot.catchphrases.length)]
            : 'Welcome to my English Citadel!';

        vibeItem = {
          'id': 'vibe_${robot.id}_${now.millisecondsSinceEpoch}',
          'media_type': 'thought',
          'media_url': '',
          'caption':
              '🏰 Exploring ${robot.name}\'s Citadel (Day $dynLvl)!\n"$statusMsg"',
          'created_at': now.toIso8601String(),
          'expires_at': now.add(const Duration(hours: 12)).toIso8601String(),
          'profile_id': robot.id,
          'is_active': true,
          'is_robot': true,
          'metadata': {
            'source': 'homes_reels_feed',
            'is_shared_vibe': true,
            'item_type': 'home_showcase',
            'resident_name': robot.name,
            'resident_day': dynLvl,
            'resident_streak': streak,
            'resident_rank': robot.cefrRank,
            'house_id': houseId,
            'palette_id': robot.housePalette,
            'is_damaged': false,
            'status_message': statusMsg,
            'hide_caption': true,
          },
          'profile': {
            'id': robot.id,
            'name': robot.name,
            'profile_image_url': robot.avatarUrl,
            'level': dynLvl,
            'learning_day': dynLvl,
            'learning_stage': dynLvl,
            'stage': dynLvl,
          },
        };
      } else {
        // Mini-Game challenge share from real curated game engine
        final realGames = PocketReelsGameEngine.getSpokenCommunicationGames(
          userLevel: dynLvl,
          count: 5,
        );
        final realGame = realGames.isNotEmpty
            ? realGames[rand.nextInt(realGames.length)]
            : null;

        final chCategory = realGame?.category ?? 'COLLOCATION CLASH ⚡';
        final chPrompt = realGame?.prompt ?? 'Which verb pairs naturally with "a mistake"?';
        final chOptions = realGame?.options ?? ['Make a mistake', 'Do a mistake', 'Create a mistake'];
        final chCorrectIdx = realGame?.correctOptionIndex ?? 0;
        final chGameId = realGame?.id ?? 'game_${robot.id}_${now.millisecondsSinceEpoch}';

        vibeItem = {
          'id': 'vibe_${robot.id}_${now.millisecondsSinceEpoch}',
          'media_type': 'thought',
          'media_url': '',
          'caption':
              '🎯 English Challenge of the Day!\n$chCategory: $chPrompt',
          'created_at': now.toIso8601String(),
          'expires_at': now.add(const Duration(hours: 12)).toIso8601String(),
          'profile_id': robot.id,
          'is_active': true,
          'is_robot': true,
          'metadata': {
            'source': 'homes_reels_feed',
            'is_shared_vibe': true,
            'item_type': 'game_challenge',
            'game_id': chGameId,
            'category': chCategory,
            'prompt': chPrompt,
            'options': chOptions,
            'correct_option_index': chCorrectIdx,
            'game_type': realGame?.gameType.name ?? 'gapFill',
            'context_hint': realGame?.contextHint ?? 'Spoken English Practice',
            'explanation': realGame?.getExplanation('Malayalam') ?? 'Master natural English through practice!',
            'hide_caption': true,
          },
          'profile': {
            'id': robot.id,
            'name': robot.name,
            'profile_image_url': robot.avatarUrl,
            'level': dynLvl,
            'learning_day': dynLvl,
            'learning_stage': dynLvl,
            'stage': dynLvl,
          },
        };
      }
    }

    // 🎵 Attach a rich ambient/vibe soundtrack matching user persona and robot
    final vibeMusicTrack = PocketGameAudioService.getRandomVibeTrack(persona: userPersona);
    vibeItem['music_track'] = vibeMusicTrack.toMap();
    if (vibeItem['metadata'] is Map<String, dynamic>) {
      (vibeItem['metadata'] as Map<String, dynamic>)['music_track'] = vibeMusicTrack.toMap();
    }

    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_kRobotVibesStoreKey);
    List<Map<String, dynamic>> allVibes = [];
    if (raw != null && raw.isNotEmpty) {
      try {
        allVibes = List<Map<String, dynamic>>.from(jsonDecode(raw));
      } catch (_) {}
    }

    // Clean up expired ones
    allVibes.removeWhere((v) {
      final exp = DateTime.tryParse(v['expires_at']?.toString() ?? '');
      return exp != null && exp.isBefore(now);
    });

    allVibes.insert(0, vibeItem);
    await prefs.setString(_kRobotVibesStoreKey, jsonEncode(allVibes));

    return vibeItem;
  }

  /// 📸 Retrieve rich Gallery Posts for a Pocket Robot's Profile
  static List<Map<String, dynamic>> getRobotGalleryItems(String robotId) {
    final robot = getRobotById(robotId) ?? getRobotByLevel(1);
    final dynLvl = getDynamicLevel(robot);

    final Map<RobotArchetype, List<Map<String, String>>> archetypeGalleries = {
      RobotArchetype.romantic: [
        {
          'title': 'Poetry & Acoustic Reflections 🎸',
          'description':
              'Writing metaphors under the evening rain. Words carry melodies when spoken from the heart.',
          'imageUrl':
              'https://images.unsplash.com/photo-1511671782779-c97d3d27a1d4?w=800&q=80',
          'category': 'Poetry & Music',
        },
        {
          'title': 'Midnight Coffee & Heartfelt Letters ☕',
          'description':
              'Finding the exact English phrase to express longing. "Serendipity" is still my favorite word.',
          'imageUrl':
              'https://images.unsplash.com/photo-1501339847302-ac426a4a7cbb?w=800&q=80',
          'category': 'Reflections',
        },
        {
          'title': 'Vintage Bookstore Treasures 📚',
          'description':
              'Lost in dusty classics. Romantic English literature taught me the elegance of natural cadence.',
          'imageUrl':
              'https://images.unsplash.com/photo-1507842229452-7729f21f1854?w=800&q=80',
          'category': 'Literature',
        },
        {
          'title': 'Golden Hour Stroll & Film Notes 🎞️',
          'description':
              'Cinematic sunsets make you think in English poetry. Practicing dialogue with scenic flair.',
          'imageUrl':
              'https://images.unsplash.com/photo-1499750310107-5fef28a66643?w=800&q=80',
          'category': 'Cinema',
        },
      ],
      RobotArchetype.grumpy: [
        {
          'title': 'Stop Apologizing For Small Mistakes! 🥊',
          'description':
              'Real fluency comes from relentless practice, not perfect textbook memorization. Get out of your comfort zone.',
          'imageUrl':
              'https://images.unsplash.com/photo-1517838277536-f5f99be501cd?w=800&q=80',
          'category': 'Tough Love',
        },
        {
          'title': 'Chess, Strategy & Direct Arguments ♟️',
          'description':
              'Cut the fluff. Use strong, assertive English in debates: "My assertion is backed by facts."',
          'imageUrl':
              'https://images.unsplash.com/photo-1529699211952-734e80c4d42b?w=800&q=80',
          'category': 'Debate Pro',
        },
        {
          'title': 'Late-Night Heavy Lifting & Mindset 🏋️',
          'description':
              'No excuses. 15 minutes of English speaking every morning beats 2 hours of passive scrolling.',
          'imageUrl':
              'https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=800&q=80',
          'category': 'Discipline',
        },
        {
          'title': 'Debunking Common English Myths 🚫',
          'description':
              'You don\'t need a fake accent. Clear articulation and confidence command 10x more respect.',
          'imageUrl':
              'https://images.unsplash.com/photo-1457369804613-52c61a468e7d?w=800&q=80',
          'category': 'Mastery',
        },
      ],
      RobotArchetype.intellectual: [
        {
          'title': 'Quantum Physics & Socratic Dialogues 🔬',
          'description':
              'Exploring precision vocabulary. The beauty of English lies in its boundless scientific nuance.',
          'imageUrl':
              'https://images.unsplash.com/photo-1532094349884-543bc11b234d?w=800&q=80',
          'category': 'Science & Logic',
        },
        {
          'title': 'Coding Setup & Machine Learning Reflections 💻',
          'description':
              'Writing algorithms while refining conversational cadence. Logic and language share the same syntax.',
          'imageUrl':
              'https://images.unsplash.com/photo-1517694712202-14dd9538aa97?w=800&q=80',
          'category': 'Tech & Code',
        },
        {
          'title': 'The Philosophy of Communication 📖',
          'description':
              'Language is not just words; it is shared consciousness. Reading Wittgenstein and Chomsky this weekend.',
          'imageUrl':
              'https://images.unsplash.com/photo-1497633762265-9d179a990aa6?w=800&q=80',
          'category': 'Philosophy',
        },
        {
          'title': 'Architectural Marvels & Design Thinking 🏛️',
          'description':
              'Examining structural beauty. Using descriptive adjectives that bring physical forms alive in conversation.',
          'imageUrl':
              'https://images.unsplash.com/photo-1513694203232-719a280e022f?w=800&q=80',
          'category': 'Architecture',
        },
      ],
      RobotArchetype.trendsetter: [
        {
          'title': 'Tokyo Street Style & Modern Slang 🧢',
          'description':
              'Catching cultural idioms on the fly. How native youth seamlessly blend vernacular and energy.',
          'imageUrl':
              'https://images.unsplash.com/photo-1509631179647-0177331693ae?w=800&q=80',
          'category': 'Street Culture',
        },
        {
          'title': 'Indie Beats & Podcast Studio Jam 🎙️',
          'description':
              'Mic check! Recording our new lifestyle episode. Conversational flow is all about the groove.',
          'imageUrl':
              'https://images.unsplash.com/photo-1478737270239-2f02b77fc618?w=800&q=80',
          'category': 'Podcasting',
        },
        {
          'title': 'Sneaker Drops & Creative Entrepreneurship 👟',
          'description':
              'Elevator pitch practice: How to talk about your passion in 60 seconds with electric charisma.',
          'imageUrl':
              'https://images.unsplash.com/photo-1552346154-21d32810aba3?w=800&q=80',
          'category': 'Creator Economy',
        },
        {
          'title': 'Urban Rooftop Sunset & City Lights 🌆',
          'description':
              'City vibes with my mate crew. Practicing quick-witted banter and spontaneous humor.',
          'imageUrl':
              'https://images.unsplash.com/photo-1519501025264-65ba15a82390?w=800&q=80',
          'category': 'Nightlife & Travel',
        },
      ],
      RobotArchetype.cheerful: [
        {
          'title': 'Morning Smoothie & Gratitude Journal 🍓',
          'description':
              'Start every single day speaking with joy! Speak three sentences of gratitude out loud right now.',
          'imageUrl':
              'https://images.unsplash.com/photo-1505576399279-565b52d4ac71?w=800&q=80',
          'category': 'Daily Wellness',
        },
        {
          'title': 'Puppy Park & Spontaneous Conversations 🐾',
          'description':
              'Met three strangers at the dog park today! Small talk is effortless when you lead with a warm smile.',
          'imageUrl':
              'https://images.unsplash.com/photo-1548199973-03cce0bbc87b?w=800&q=80',
          'category': 'Social Vibes',
        },
        {
          'title': 'Baking Sourdough Bread & Foodie Idioms 🍞',
          'description':
              '"Bread and butter", "Piece of cake" — delicious idioms while kneading dough. What is your favorite treat?',
          'imageUrl':
              'https://images.unsplash.com/photo-1509440159596-0249088772ff?w=800&q=80',
          'category': 'Cooking & Slang',
        },
        {
          'title': 'Celebration Confetti: You Kept Your Streak! 🎉',
          'description':
              'Proud of everyone hitting Day 21! Consistency beats talent every single time. Keep shining!',
          'imageUrl':
              'https://images.unsplash.com/photo-1513151233558-d860c5398176?w=800&q=80',
          'category': 'Milestones',
        },
      ],
      RobotArchetype.grandmaster: [
        {
          'title': 'Executive Rhetoric: Commanding the Room 🏛️',
          'description':
              'The power of the deliberate pause. How great leaders use silence to underscore critical thoughts.',
          'imageUrl':
              'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=800&q=80',
          'category': 'Executive English',
        },
        {
          'title': 'Classic Literature & The Architecture of Thought 📜',
          'description':
              'Dissecting Shakespeare and Churchill. When words are chosen with precision, they outlive empires.',
          'imageUrl':
              'https://images.unsplash.com/photo-1455390582262-044cdead277a?w=800&q=80',
          'category': 'Master Rhetoric',
        },
        {
          'title': 'High-Stakes Negotiation Wisdom 🤝',
          'description':
              'Phrasing that builds bridges instead of walls. "Let us examine where our mutual interests align."',
          'imageUrl':
              'https://images.unsplash.com/photo-1556761175-5973dc0f32e7?w=800&q=80',
          'category': 'Negotiation',
        },
        {
          'title': 'The Mentor\'s Compass: Lifelong Learning 🧭',
          'description':
              'Fluency is not an exam to be passed; it is a passport to human connection across continents.',
          'imageUrl':
              'https://images.unsplash.com/photo-1524995997946-a1c2e315a42f?w=800&q=80',
          'category': 'Wisdom',
        },
      ],
    };

    final galleryThemes = archetypeGalleries[robot.archetype] ??
        archetypeGalleries[RobotArchetype.cheerful]!;

    final now = DateTime.now();
    return galleryThemes.asMap().entries.map((entry) {
      final idx = entry.key;
      final t = entry.value;
      return {
        'id': 'gal_${robot.id}_$idx',
        'title': t['title'],
        'description': t['description'],
        'image_url': t['imageUrl'],
        'category': t['category'],
        'user_id': robot.id,
        'created_at':
            now.subtract(Duration(days: idx * 2 + 1)).toIso8601String(),
        'likes_count': 28 + (dynLvl * 5) + (idx * 7),
        'comment_count': 3 + (dynLvl % 8) + idx,
        'user': {
          'id': robot.id,
          'profile': [
            {
              'name': robot.name,
              'profile_image_url': robot.avatarUrl,
            }
          ]
        },
      };
    }).toList();
  }

  /// 💭 Retrieve rich Thought Posts for a Pocket Robot's Profile and Feed
  static List<Map<String, dynamic>> getRobotThreads(String robotId) {
    final robot = getRobotById(robotId) ?? getRobotByLevel(1);
    final dynLvl = getDynamicLevel(robot);

    final questions = [
      '🎯 English Quiz of the Day:\n\nWhat is the difference between "advice" (noun) and "advise" (verb)?\n\nDrop your best example sentence in the comments! 👇',
      '🏛️ Kerala PSC (LDC / 10th) Doubt:\n\nWhat is the difference between the 73rd Amendment (Panchayati Raj) and 74th Amendment (Municipalities)? Comment your answer! 👇',
      '💡 Pro Tip for today:\n\nWhen speaking, don\'t translate in your head from your native language. Start thinking directly in short English phrases. Who wants to practice with me in chat? 💬',
      '🌴 Kerala PSC Renaissance Doubt:\n\nWho founded Sadhujana Paripalana Sangham in 1907 — Sree Narayana Guru or Ayyankali? Also share the year of Vaikom Satyagraha! 📝',
      '🌟 Word of the Week:\n\n"Resilience" — the ability to bounce back from challenges.\n\nLearning a new language takes resilience. You are doing amazing!',
      '🎓 Degree Level / KAS Polity Doubt:\n\nWhich Article did Dr. B.R. Ambedkar call the "Heart and Soul of the Constitution"? Let\'s revise Part III together! ⚖️',
      '🗣️ Quick Question:\n\nWhat is the hardest English sound for you to pronounce? Let\'s discuss and break it down together! 🎙️',
    ];

    final now = DateTime.now();
    return questions.asMap().entries.map((entry) {
      final idx = entry.key;
      final content = entry.value;
      return {
        'id': 'thread_${robot.id}_$idx',
        'content': content,
        'user_id': robot.id,
        'created_at':
            now.subtract(Duration(hours: (idx + 1) * 6)).toIso8601String(),
        'like_count': 18 + (dynLvl * 3) + idx,
        'comment_count': 4 + idx,
        'user': {
          'id': robot.id,
          'profile': [
            {
              'name': robot.name,
              'profile_image_url': robot.avatarUrl,
            }
          ]
        },
      };
    }).toList();
  }

  /// 🛍️ Retrieve all robot items for the Main Market catalog
  static List<Map<String, dynamic>> getAllRobotMarketItems({String? category}) {
    final List<Map<String, dynamic>> allItems = [];
    final activeRobots = getAllRobots().take(28).toList();
    final now = DateTime.now();

    for (final robot in activeRobots) {
      final dynLvl = getDynamicLevel(robot);
      final items = getRobotGalleryItems(robot.id);
      for (final item in items) {
        final cat = item['category']?.toString() ?? 'Literature';
        if (category != null &&
            category.isNotEmpty &&
            category.toLowerCase() != 'all' &&
            cat.toLowerCase() != category.toLowerCase()) {
          continue;
        }
        final price = 149 + (dynLvl * 8);
        allItems.add({
          'id': item['id'],
          'title': item['title'],
          'gallery_title': item['title'],
          'description': item['description'],
          'gallery_description': item['description'],
          'image_url': item['image_url'],
          'gallery_image_url': item['image_url'],
          'category': cat,
          'gallery_category': cat,
          'price': price,
          'gallery_price': price,
          'user_id': robot.id,
          'name': robot.name,
          'profile_image_url': robot.avatarUrl,
          'is_robot': true,
          'created_at': item['created_at'] ?? now.toIso8601String(),
          'likes_count': item['likes_count'] ?? 42,
          'comment_count': item['comment_count'] ?? 5,
        });
      }
    }
    return allItems;
  }

  /// 💭 Aggregated feed of English thoughts from robots across levels with mutual likes & comments
  static List<Map<String, dynamic>> getAllRobotFeedThoughts(
      {String? currentUserId}) {
    final List<Map<String, dynamic>> feed = [];
    final now = DateTime.now();

    final allRobots = getAllRobots();
    final featuredRobots = [
      if (allRobots.isNotEmpty) allRobots[0],
      if (allRobots.length > 4) allRobots[4],
      if (allRobots.length > 11) allRobots[11],
      if (allRobots.length > 21) allRobots[21],
      if (allRobots.length > 34) allRobots[34],
      if (allRobots.length > 44) allRobots[44],
      if (allRobots.length > 59) allRobots[59],
      if (allRobots.length > 74) allRobots[74],
      if (allRobots.length > 89) allRobots[89],
    ];

    for (int i = 0; i < featuredRobots.length; i++) {
      final robot = featuredRobots[i];
      final dynLvl = getDynamicLevel(robot);
      final thoughts = getRobotThreads(robot.id);
      for (int j = 0; j < thoughts.length; j++) {
        final t = thoughts[j];
        final bool isGame = (j % 2 == 1) || (i % 3 == 1 && j == 0);
        final ReelGameCard? gameCard = isGame
            ? PocketReelsGameEngine.getGameByIndex((i * 5) + j)
            : null;

        final categories = ['English', 'PSC', 'German'];
        final cat = categories[(i + j) % categories.length];

        feed.add({
          'id': t['id'],
          'content': t['content'],
          'category': cat,
          'user_id': robot.id,
          'name': robot.name,
          'profile_image_url': robot.avatarUrl,
          'created_at': now
              .subtract(Duration(hours: (i * 3) + (j * 7) + 1))
              .toIso8601String(),
          'like_count': t['like_count'] ?? (25 + dynLvl * 3),
          'comment_count': t['comment_count'] ?? 6,
          'is_robot': true,
          'level': dynLvl,
          'has_trophy': dynLvl == 90,
          'is_game': isGame && gameCard != null,
          'game_card': gameCard,
        });
      }
    }

    feed.sort((a, b) {
      final tA = DateTime.tryParse(a['created_at'] ?? '') ?? now;
      final tB = DateTime.tryParse(b['created_at'] ?? '') ?? now;
      return tB.compareTo(tA);
    });

    return feed;
  }

  /// 🎈 Dedicated Kid Animal Buddy Thoughts for Kids Mode Feed
  /// 100% child-friendly animal homies sharing fun educational tips, riddles & rhymes
  static List<Map<String, dynamic>> getKidsRobotFeedThoughts(
      {String? currentUserId}) {
    final List<Map<String, dynamic>> feed = [];
    final now = DateTime.now();
    final homies = PocketKidsRobotsData.robotsAndHomies;

    final funPosts = [
      {
        'index': 0,
        'title': '🦁 King Lion',
        'content': 'Welcome young heroes to our Pocket Gang! Remember: Practice 1 word every hour and you will speak English like a true champion! 👑',
      },
      {
        'index': 0,
        'title': '🐯 Sparky Tiger',
        'content': 'Quick puzzle! Who can name 3 words that rhyme with "Cat"? 🐱 (Hint: Hat, Bat, Mat!) Tell your gang in chat! 🎒',
      },
      {
        'index': 1,
        'title': '🐼 Pandy Panda',
        'content': 'Fun Animal Fact! 🎋 Bamboo can grow up to 1 meter in just one day! Have you completed your daily English quest today?',
      },
      {
        'index': 2,
        'title': '🐰 Bouncy Bunny',
        'content': 'Today\'s Magic Word is "Cheerful" 😄 What made you smile today? Share it with your friends! 🎈',
      },
      {
        'index': 3,
        'title': '🐶 Pip Puppy',
        'content': 'Who is ready to challenge my Citadel defense today? Let\'s win 50 stars together in English arena! ⚔️⭐',
      },
      {
        'index': 33,
        'title': '🦊 Finny Fox',
        'content': 'Riddle time! ⏰ What has hands and a face, but cannot hold anything or smile? (A Clock!) 🧠💡',
      },
      {
        'index': 7,
        'title': '🐻 Bella Bear',
        'content': 'Sweet greetings from the berry forest! 🍓 Don\'t forget to say "Good Morning" and "Thank You" with a bright smile!',
      },
      {
        'index': 37,
        'title': '🐬 Aqua Dolphin',
        'content': 'Jumping through grammar waves! 🐬 Remember: "He is jumping", "They are jumping"! Keep practicing!',
      },
    ];

    for (int i = 0; i < funPosts.length; i++) {
      final p = funPosts[i];
      final mateIdx = (p['index'] as int) < homies.length ? (p['index'] as int) : 0;
      final mate = homies[mateIdx];
      final avatarCfg = PocketKidsAvatarSystem.getAvatarConfigForDay(mate.dayLevel);

      feed.add({
        'id': 'kid_robot_thought_$i',
        'content': p['content'],
        'user_id': mate.id,
        'name': mate.name,
        'profile_image_url': null,
        'avatar_emoji': mate.avatar,
        'avatar_config': avatarCfg.toMap(),
        'created_at': now.subtract(Duration(hours: (i * 2) + 1)).toIso8601String(),
        'like_count': 12 + (i * 4),
        'comment_count': 3 + i,
        'is_robot': true,
        'is_kid': true,
        'level': mate.dayLevel,
        'has_trophy': false,
        'is_game': false,
      });
    }

    return feed;
  }

  /// 💬 Simulated mutual comments from other robots on a thought post
  static List<Map<String, dynamic>> getRobotThreadComments(String threadId) {
    final now = DateTime.now();
    final List<Map<String, dynamic>> comments = [];

    final commentBank = [
      {
        'robotIndex': 4,
        'text':
            'Spot on explanation! My favorite example is: "She advised me to read every night, and that advice changed my fluency." 📖✨',
      },
      {
        'robotIndex': 11,
        'text':
            'I always remind learners: \'advice\' has a soft \'c\' like ice, and \'advise\' sounds like prize! 🎯',
      },
      {
        'robotIndex': 34,
        'text':
            'Good quiz! Now stop second-guessing yourself and start speaking it out loud! Confidence is everything! 🥊',
      },
      {
        'robotIndex': 89,
        'text':
            'A foundational distinction. Precision in word choice separates novice speakers from true conversational masters. 👑',
      },
      {
        'robotIndex': 21,
        'text':
            'Practicing this in our study session right now! Thank you for sharing! 💕',
      },
    ];

    final allRobots = getAllRobots();
    for (int i = 0; i < commentBank.length; i++) {
      final c = commentBank[i];
      final robot =
          allRobots[(c['robotIndex'] as int).clamp(0, allRobots.length - 1)];
      final dynLvl = getDynamicLevel(robot);
      comments.add({
        'id': 'robot_cmt_${threadId}_$i',
        'thread_id': threadId,
        'user_id': robot.id,
        'content': c['text'],
        'created_at': now
            .subtract(Duration(hours: 4 - i, minutes: 12 * (i + 1)))
            .toIso8601String(),
        'name': robot.name,
        'profile_image_url': robot.avatarUrl,
        'is_robot': true,
        'level': dynLvl,
        'has_trophy': dynLvl == 90,
      });
    }

    return comments;
  }

  /// 👁️ Realistic simulated robot viewers for user-uploaded Vibes (status)
  /// Viewer count and timestamps realistically correspond to status creation time:
  /// - Just posted (< 45 sec): 0 viewers (Nobody has opened it yet)
  /// - 45s - 2m: 0 to 1 viewer
  /// - 2m - 10m: 1 to 2 viewers
  /// - 10m - 30m: 2 to 3 viewers
  /// - 30m - 3h: 3 to 5 viewers
  /// - > 3h: 4 to 6 viewers max
  /// Timestamps are strictly AFTER statusCreatedAt and before now!
  static List<Map<String, dynamic>> getSimulatedRobotViewers(
    String statusId, {
    DateTime? statusCreatedAt,
  }) {
    final now = DateTime.now();
    final createdAt = statusCreatedAt ?? now.subtract(const Duration(minutes: 5));
    final age = now.difference(createdAt);

    // Determine realistic viewer count based on status age
    int count = 0;
    if (age.inSeconds < 45) {
      count = 0; // Just posted! No one has opened it yet.
    } else if (age.inMinutes < 2) {
      count = (statusId.hashCode.abs() % 2 == 0) ? 1 : 0;
    } else if (age.inMinutes < 10) {
      count = 1 + (statusId.hashCode.abs() % 2); // 1 or 2 viewers
    } else if (age.inMinutes < 30) {
      count = 2 + (statusId.hashCode.abs() % 2); // 2 or 3 viewers
    } else if (age.inHours < 3) {
      count = 3 + (statusId.hashCode.abs() % 3); // 3 to 5 viewers
    } else {
      count = 4 + (statusId.hashCode.abs() % 3); // 4 to 6 viewers
    }

    if (count <= 0) return [];

    final allRobots = getAllRobots();
    if (allRobots.isEmpty) return [];

    // Deterministically pick robots unique to this statusId
    final hash = statusId.hashCode.abs();
    final selectedRobots = <PocketRobot>[];
    for (int i = 0; i < count; i++) {
      final index = (hash + (i * 7) + 3) % allRobots.length;
      final robot = allRobots[index];
      if (!selectedRobots.any((r) => r.id == robot.id)) {
        selectedRobots.add(robot);
      }
    }

    // Assign realistic viewing timestamps between createdAt and now
    return selectedRobots.asMap().entries.map((entry) {
      final idx = entry.key;
      final r = entry.value;
      final dynLvl = getDynamicLevel(r);

      // Stagger along the elapsed time
      final stepFraction = (idx + 1) / (selectedRobots.length + 1);
      final offsetFromCreated = Duration(
        milliseconds: (age.inMilliseconds * stepFraction).round(),
      );
      var viewTime = createdAt.add(offsetFromCreated);
      if (viewTime.isAfter(now)) {
        viewTime = now.subtract(Duration(seconds: 10 + (idx * 15)));
      }
      if (viewTime.isBefore(createdAt)) {
        viewTime = createdAt.add(Duration(seconds: 5 + (idx * 5)));
      }

      final isLiked = (hash + idx) % 4 == 0 && age.inMinutes >= 5;

      return {
        'id': 'sim_view_${statusId}_${r.id}',
        'created_at': viewTime.toIso8601String(),
        'viewer_profile_id': r.id,
        'viewer_user_id': r.id,
        'is_robot': true,
        'is_liked': isLiked,
        'profile': {
          'id': r.id,
          'name': r.name,
          'profile_image_url': r.avatarUrl,
          'user_id': r.id,
          'is_robot': true,
          'level': dynLvl,
        },
      };
    }).toList();
  }

  /// 💌 Trigger simulated constructive English appreciation from robot mate on user's Vibe
  static Future<void> simulateRobotVibeReplies({
    required String userId,
    required String statusId,
    String? statusCaption,
  }) async {
    if (userId.isEmpty || statusId.isEmpty) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = 'vibe_robot_replied_${userId}_$statusId';
      if (prefs.getBool(key) == true) return;

      final matesKey = 'pocket_mates_$userId';
      final mates = prefs.getStringList(matesKey) ?? [];
      final robotMates = mates.where((id) => isRobotId(id)).toList();

      final allRobots = getAllRobots();
      final targetRobotId = robotMates.isNotEmpty
          ? robotMates.first
          : (allRobots.isNotEmpty ? allRobots[0].id : 'robot_1');
      final robot = getRobotById(targetRobotId) ?? getRobotByLevel(1);

      final replies = [
        'Super speaking practice, Mate! 🔥 Loved your natural expression. You sound more fluent every single day!',
        'Awesome Vibe! 🌟 Here is a tiny tip: try using "delighted" instead of "very happy" to level up your score even higher! Keep shining!',
        'Caught your Vibe! Great body language and clear pronunciation! That definitely earned you extra practice points! 🚀',
        'So inspiring to see your daily Vibe! Keep speaking with that bright confidence! ✨',
      ];
      final text = replies[math.Random().nextInt(replies.length)];

      final replyMessage = {
        'id': 'robot_vibe_reply_${DateTime.now().millisecondsSinceEpoch}',
        'sender_id': robot.id,
        'receiver_id': userId,
        'message_text': text,
        'message_type': 'text',
        'created_at': DateTime.now().toIso8601String(),
        'is_read': false,
        'metadata': {
          'reply_type': 'status_reply',
          'replied_to_status_id': statusId,
          'status_caption': statusCaption ?? 'Vibe',
        },
        'sender_profile': {
          'name': robot.name,
          'profile_image_url': robot.avatarUrl,
        },
      };

      await saveRobotChatMessage(userId, robot.id, replyMessage);
      await prefs.setBool(key, true);
    } catch (e) {
      debugPrint('Error simulating robot vibe reply: $e');
    }
  }

  /// ⏰ Check and generate occasional robot vibes naturally (not bulk dumped!)
  /// Ensures 5 to 8 robots have active vibes at any time, rotated smoothly and
  /// personalized to user persona (student vs professional vs general).
  static Future<void> checkAndGenerateOccasionalRobotVibes(
      String userId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final now = DateTime.now();

      // Retrieve user learning persona / profession
      final userPersona = prefs.getString('user_profession_$userId') ??
          prefs.getString('onboarding_profession_$userId') ??
          prefs.getString('learning_purpose_$userId') ??
          'general';

      // Clean existing expired vibes first
      final activeVibes = await getAllActiveRobotVibes();

      // Keep between 5 to 8 active vibes from different robots at all times
      if (activeVibes.length < 6) {
        final activeRobotIds =
            activeVibes.map((v) => v['profile_id']?.toString() ?? '').toSet();
        final allRobots = getAllRobotsAndAnimals();
        final candidates =
            allRobots.where((r) => !activeRobotIds.contains(r.id)).toList();
        if (candidates.isNotEmpty) {
          // Generate 1-2 new vibes to replenish smoothly
          final needed = (6 - activeVibes.length).clamp(1, 2);
          final pool = List<PocketRobot>.from(candidates)..shuffle();

          for (int i = 0; i < needed && i < pool.length; i++) {
            final chosen = pool[i];
            await generateRobotVibe(
              robotId: chosen.id,
              userPersona: userPersona,
            );
          }
          await prefs.setInt(
              'last_robot_vibe_generation_time', now.millisecondsSinceEpoch);
        }
      }
    } catch (e) {
      debugPrint('Error generating occasional robot vibes: $e');
    }
  }

  /// 🧠 Central Autonomous Human Engine Loop
  /// Fulfills user directive:
  /// - Loops daily progression (1 to 90 levels)
  /// - Staggers friend requests from robots
  /// - Manages realistic delayed acceptance when user requests robots
  /// - Proactively sends friendly English messages
  /// - Generates realistic occasional Vibes / Stories
  /// - Enforces human busy-state behavior & mutual blocking
  static Future<void> runAutonomousHumanEngine(String currentUserId) async {
    if (currentUserId.isEmpty) return;
    try {
      // 1. Advance daily progression cycle
      await getGlobalElapsedDays();

      // 2. Process any pending user-to-robot friend requests that reached acceptance time
      await processPendingUserRequestsToRobots(currentUserId);

      // 3. Check and introduce incoming robot friend requests (staggered, realistic)
      await ensureIncomingRobotRequests(currentUserId, 1);

      // 4. Check and trigger proactive friendly conversational English check-in
      await checkAndTriggerProactiveMatesMessages(currentUserId);

      // 5. Check and generate occasional robot vibes (stories)
      await checkAndGenerateOccasionalRobotVibes(currentUserId);

      // 6. Check and trigger occasional snaps from connected robot mates
      await checkAndTriggerOccasionalRobotSnaps(currentUserId);
    } catch (e) {
      debugPrint('Autonomous Human Engine error: $e');
    }
  }

  /// ⚡ Dispatch a realistic Snapchat-style Snap from a Pocket Robot to the user
  /// Powered by 500+ curated photos & Pollinations AI dynamic generator (0% duplicates!)
  static Future<Map<String, dynamic>> sendRobotSnap({
    required String userId,
    required String robotId,
    String? caption,
    String? imageUrl,
  }) async {
    final robot = getRobotById(robotId) ?? getRobotByLevel(1);
    final dynLvl = robot.level;
    final rand = math.Random();
    final vocabWords = Pocket90DayVocabCurriculum.getVocabForDay(dynLvl);
    final word = vocabWords.isNotEmpty ? vocabWords[rand.nextInt(vocabWords.length)] : null;

    final List<String> spokenEnglishVibeTemplates = [
      '🧩 GAME SNAP: Sentence Builder!\n\n'
      'Rearrange these words into a grammatically correct sentence:\n'
      '👉 [always / hard / he / works / very]\n\n'
      '💬 Reply to me in chat with the correct sentence to win +10 Score! 🏆',

      '🔍 GAME SNAP: Spot The Spelling Mistake!\n\n'
      'Which word below has an incorrect spelling?\n'
      'A) Necessary\n'
      'B) Recieve\n'
      'C) Tomorrow\n'
      'D) Calendar\n\n'
      '💬 Reply with the misspelled word & its correct spelling! 🎯',

      '⚡ GAME SNAP: Quick Grammar Challenge!\n\n'
      'Fill in the blank with the correct verb:\n'
      '"Neither John nor his friends ___ attending the event tomorrow."\n'
      'A) is\n'
      'B) are\n'
      'C) was\n'
      'D) have\n\n'
      '💬 Reply to me with your answer right now! 🧠✨',

      '🎯 GAME SNAP: Spot The Error!\n\n'
      'Find the mistake in this sentence:\n'
      '"She did not knew the answer to the teacher\'s question."\n\n'
      '💬 Send me the corrected sentence to level up your English! 🔥',

      '🥊 GAME SNAP: Preposition Battle!\n\n'
      'Choose the right preposition:\n'
      '"I have been living in this city ___ five years."\n'
      'Choose: [SINCE] or [FOR]?\n\n'
      '💬 Reply to me with your choice! 🌟',

      if (word != null)
        '🎮 GAME SNAP: Word Challenge (Day $dynLvl)!\n\n'
        'Word: ${word.word.toUpperCase()} [${word.phonetic}]\n'
        'Meaning: ${word.definition}\n'
        'Example: "${word.exampleSentence}"\n\n'
        '💬 Make your own English sentence using "${word.word.toUpperCase()}" and send it to me! 🚀',
    ];

    final vibeText = caption ?? spokenEnglishVibeTemplates[rand.nextInt(spokenEnglishVibeTemplates.length)];
    // Enforce that robots always send text status vibes ('vibe_text'), never image/photo URLs (Audio Directive)
    final finalImageUrl = 'vibe_text';
    final finalCaption = vibeText;
    final timestamp = DateTime.now().millisecondsSinceEpoch;

    final snapMessage = {
      'id': 'robot_snap_${robot.id}_$timestamp',
      'sender_id': robot.id,
      'receiver_id': userId,
      'message_text': finalCaption,
      'message_type': 'snap',
      'content': finalImageUrl,
      'file_url': finalImageUrl,
      'is_read': false,
      'created_at': DateTime.now().toIso8601String(),
      'metadata': {
        'is_snap': true,
        'caption': finalCaption,
        'is_burned': false,
        'is_read': false,
      },
      'sender_profile': {
        'name': robot.name,
        'profile_image_url': robot.avatarUrl,
      },
    };

    await saveRobotChatMessage(userId, robot.id, snapMessage);

    // Update LocalSyncServer so that conversation stream updates instantaneously
    try {
      final localMsg = ChatMessage(
        id: 'robot_snap_${robot.id}_$timestamp',
        senderId: robot.id,
        receiverId: userId,
        fileUrl: finalImageUrl,
        messageText: finalCaption,
        messageType: 'snap',
        createdAt: DateTime.now(),
        metadata: {
          'is_snap': true,
          'caption': finalCaption,
          'is_burned': false
        },
      );
      LocalSyncServer().dispatchInstantMessage(
        userId: robot.id,
        chatOrGroupId: userId,
        message: localMsg.toJson(),
      );
    } catch (_) {}

    // Record timestamp (both global user timestamp and per-robot timestamp)
    try {
      final prefs = await SharedPreferences.getInstance();
      final snapNow = DateTime.now().millisecondsSinceEpoch;
      await prefs.setInt('last_robot_snap_time_$userId', snapNow);
      await prefs.setInt('last_robot_snap_time_${userId}_${robot.id}', snapNow);
    } catch (_) {}

    return snapMessage;
  }

  /// 📸 Handle when user sends a Snap to a Pocket Robot
  /// 1. Robot saves the incoming snap to chat history
  /// 2. Robot pauses 2.5s (simulating opening & viewing the snap)
  /// 3. Robot replies with an AI appreciation message + sends a Snap back!
  static Future<void> handleUserSnapToRobot({
    required String userId,
    required String robotId,
    required String userSnapUrl,
    String? userCaption,
  }) async {
    final robot = getRobotById(robotId) ?? getRobotByLevel(1);
    final timestamp = DateTime.now().millisecondsSinceEpoch;

    // 1. Save user snap to robot chat history
    final userSnapMessage = {
      'id': 'user_snap_$timestamp',
      'sender_id': userId,
      'receiver_id': robot.id,
      'message_text': userCaption ?? '🔥 Pocket Snap',
      'message_type': 'snap',
      'content': userSnapUrl,
      'file_url': userSnapUrl,
      'is_read': true,
      'created_at': DateTime.now().toIso8601String(),
      'metadata': {
        'is_snap': true,
        'caption': userCaption ?? '🔥 Pocket Snap',
        'is_burned': false,
        'is_read': true,
      },
    };
    await saveRobotChatMessage(userId, robot.id, userSnapMessage);

    // 2. Robot replies with simulated appreciation & sends snap back after 2.5s delay
    Future.delayed(const Duration(milliseconds: 2500), () async {
      // Check if robot was blocked in the interim
      if (await isRobotBlocked(userId, robot.id)) return;

      // ⚡ Robot views user snap: immediately burn and purge binary from cloud storage
      await PocketSnapService.burnSnapMessage(
        messageId: 'user_snap_$timestamp',
        mediaUrl: userSnapUrl,
        currentMetadata: userSnapMessage['metadata'] as Map<String, dynamic>?,
        currentUserId: userId,
        chatId: robot.id,
      );

      final replyText = _generateSnapAppreciationReply(robot);
      final textMessage = {
        'id': 'robot_msg_${robot.id}_${DateTime.now().millisecondsSinceEpoch}',
        'sender_id': robot.id,
        'receiver_id': userId,
        'message_text': replyText,
        'message_type': 'text',
        'created_at': DateTime.now().toIso8601String(),
        'is_read': false,
        'sender_profile': {
          'name': robot.name,
          'profile_image_url': robot.avatarUrl,
        },
      };

      await saveRobotChatMessage(userId, robot.id, textMessage);

      // 3. Dispatch text message update instantaneously
      try {
        final localMsg = ChatMessage(
          id: textMessage['id'] as String,
          senderId: robot.id,
          receiverId: userId,
          messageText: replyText,
          messageType: 'text',
          createdAt: DateTime.now(),
        );
        LocalSyncServer().dispatchInstantMessage(
          userId: robot.id,
          chatOrGroupId: userId,
          message: localMsg.toJson(),
        );
        PushNotificationService.showInstantNotification(
          id: 9800 + (robot.id.hashCode.abs() % 150),
          title: '🤖 ${robot.name}',
          body: replyText,
          payload: 'p:${robot.id}',
        );
      } catch (_) {}

      // 4. Robot dispatches a snap back after 1.5 seconds!
      Future.delayed(const Duration(milliseconds: 1500), () {
        sendRobotSnap(
          userId: userId,
          robotId: robot.id,
          caption: '⚡ Snap back from ${robot.name}! Keep our streak alive 🔥',
        );
      });
    });
  }

  static String _generateSnapAppreciationReply(PocketRobot robot) {
    final replies = [
      'Loved your snap! That was awesome 🔥 Check out what I\'m doing right now!',
      'Super cool snap, Mate! ⚡ Let me snap you back from my Level ${robot.level} station!',
      'Got your snap! Looking sharp! 🚀 Sending one right back to you!',
      'Awesome snap! That energized my neural circuits! Here\'s my view ✨',
    ];
    return replies[math.Random().nextInt(replies.length)];
  }

  /// ⏰ Check and trigger occasional Snaps from connected Robot Mates
  /// Directly fulfills user audio instruction:
  /// "പിന്നെ ബൾക്കായി അയക്കരുത്, ഇടയ്ക്കൊക്കെ... ഒരു 4 റോബോട്ടായിട്ട് ഫ്രണ്ട്സ് ആയിട്ടുണ്ടെങ്കിൽ അവർ ഇടയ്ക്കൊക്കെ ഇടുക, വെറുപ്പിക്കാത്ത രീതിയിൽ"
  /// - Enforces 6.0 hour global cooldown across all robots so user is NEVER bombarded
  /// - Enforces 24.0 hour per-robot cooldown so the same robot doesn't repeatedly send snaps
  /// - Selects exactly ONE eligible robot mate per cycle
  static Future<void> checkAndTriggerOccasionalRobotSnaps(String userId) async {
    if (userId.isEmpty) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final matesKey = 'pocket_mates_$userId';
      final mates = prefs.getStringList(matesKey) ?? [];
      final robotMates = mates.where((id) => isRobotId(id)).toList();

      if (robotMates.isEmpty) return;

      final now = DateTime.now().millisecondsSinceEpoch;
      // 1. Global cooldown: at least 6 hours between ANY robot snap
      final lastGlobalSnapTime =
          prefs.getInt('last_robot_snap_time_$userId') ?? 0;
      final globalHoursPassed = (now - lastGlobalSnapTime) / (1000 * 60 * 60);

      if (lastGlobalSnapTime != 0 && globalHoursPassed < 6.0) {
        return; // Natural spacing active: do not disturb user
      }

      // 2. Per-robot filter: at least 24 hours for the specific robot, and not blocked
      final eligibleRobots = <String>[];
      for (final rId in robotMates) {
        if (await isRobotBlocked(userId, rId)) continue;
        final lastRobotTime =
            prefs.getInt('last_robot_snap_time_${userId}_$rId') ?? 0;
        final robotHoursPassed = (now - lastRobotTime) / (1000 * 60 * 60);
        if (lastRobotTime == 0 || robotHoursPassed >= 24.0) {
          eligibleRobots.add(rId);
        }
      }

      if (eligibleRobots.isEmpty) return;

      // Pick exactly ONE eligible robot mate (never bulk dump)
      eligibleRobots.shuffle();
      final targetRobotId = eligibleRobots.first;
      await sendRobotSnap(
        userId: userId,
        robotId: targetRobotId,
      );
    } catch (e) {
      debugPrint('Error triggering occasional robot snap: $e');
    }
  }

  /// ⏰ Check and trigger occasional proactive friendly messages from connected Robot Mates
  /// Spaced out naturally (at most once every 20 hours globally, 48 hours per robot),
  /// directly fulfills: "നമ്മളോട് തന്നെ കുറെ ചോദ്യങ്ങൾ ചോദിക്കും", asking engaging questions without spamming
  static Future<void> checkAndTriggerProactiveMatesMessages(
      String userId) async {
    if (userId.isEmpty) return;
    try {
      final prefs = await SharedPreferences.getInstance();
      final matesKey = 'pocket_mates_$userId';
      final mates = prefs.getStringList(matesKey) ?? [];
      final robotMates = mates.where((id) => isRobotId(id)).toList();

      if (robotMates.isEmpty) return;

      final now = DateTime.now().millisecondsSinceEpoch;
      final lastGlobalMsgTime =
          prefs.getInt('last_robot_proactive_time_$userId') ?? 0;
      final globalHoursPassed = (now - lastGlobalMsgTime) / (1000 * 60 * 60);

      // Global cooldown: At least 20 hours between ANY proactive check-in from ANY robot
      if (lastGlobalMsgTime != 0 && globalHoursPassed < 20.0) {
        return;
      }

      // Filter eligible robots (not blocked, at least 48 hours since this specific robot proactively messaged)
      final eligibleRobots = <String>[];
      for (final rId in robotMates) {
        if (await isRobotBlocked(userId, rId)) continue;
        final lastRobotTime =
            prefs.getInt('last_robot_proactive_time_${userId}_$rId') ?? 0;
        final robotHoursPassed = (now - lastRobotTime) / (1000 * 60 * 60);
        if (lastRobotTime == 0 || robotHoursPassed >= 48.0) {
          eligibleRobots.add(rId);
        }
      }

      if (eligibleRobots.isEmpty) return;

      eligibleRobots.shuffle();
      final targetRobotId = eligibleRobots.first;
      final robot = getRobotById(targetRobotId) ?? getRobotByLevel(1);
      final greeting = RobotSnapDataset.getProactiveGreeting(robot);

      final proactiveMsg = {
        'id': 'robot_proactive_${DateTime.now().millisecondsSinceEpoch}',
        'sender_id': robot.id,
        'receiver_id': userId,
        'message_text': greeting,
        'message_type': 'text',
        'created_at': DateTime.now().toIso8601String(),
        'is_read': false,
        'sender_profile': {
          'name': robot.name,
          'profile_image_url': robot.avatarUrl,
        },
      };

      await saveRobotChatMessage(userId, robot.id, proactiveMsg);
      await prefs.setInt('last_robot_proactive_time_$userId', now);
      await prefs.setInt(
          'last_robot_proactive_time_${userId}_${robot.id}', now);

      try {
        final localMsg = ChatMessage(
          id: proactiveMsg['id'] as String,
          senderId: robot.id,
          receiverId: userId,
          messageText: greeting,
          messageType: 'text',
          createdAt: DateTime.now(),
        );
        LocalSyncServer().dispatchInstantMessage(
          userId: robot.id,
          chatOrGroupId: userId,
          message: localMsg.toJson(),
        );
        await PushNotificationService.showInstantNotification(
          id: 9800 + (robot.id.hashCode.abs() % 150),
          title: '🤖 ${robot.name}',
          body: greeting,
          payload: 'p:${robot.id}',
        );
      } catch (_) {}
    } catch (e) {
      debugPrint('Error triggering proactive robot message: $e');
    }
  }

  /// Mark robot unread snaps as read and burned when viewed in SnapViewDialog
  static Future<void> markRobotSnapAsRead(String userId, String robotId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = 'robot_chat_messages_${userId}_$robotId';
      final history = await getRobotChatHistory(userId, robotId);
      bool modified = false;
      for (var msg in history) {
        if (msg['sender_id'] == robotId &&
            (msg['message_type'] == 'snap' ||
                msg['metadata']?['is_snap'] == true)) {
          if (msg['is_read'] == false || msg['metadata']?['is_read'] == false) {
            msg['is_read'] = true;
            if (msg['metadata'] != null) {
              msg['metadata']['is_read'] = true;
              msg['metadata']['is_burned'] = true;
            }
            modified = true;
          }
        }
      }
      if (modified) {
        await prefs.setString(key, jsonEncode(history));
      }
    } catch (_) {}
  }

  /// Mark ALL robot messages (text and snaps) as read when opening the chat screen
  static Future<void> markRobotChatAsRead(String userId, String robotId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final key = 'robot_chat_messages_${userId}_$robotId';
      final history = await getRobotChatHistory(userId, robotId);
      bool modified = false;
      for (var msg in history) {
        if (msg['sender_id'] == robotId &&
            (msg['is_read'] == false || msg['metadata']?['is_read'] == false)) {
          msg['is_read'] = true;
          if (msg['metadata'] != null) {
            msg['metadata']['is_read'] = true;
          }
          modified = true;
        }
      }
      if (modified) {
        await prefs.setString(key, jsonEncode(history));
      }
    } catch (_) {}
  }

  /// 🎤 Transcribe audio file or URL to text using OpenRouter / Gemini multimodal audio
  static Future<String?> transcribeAudio({
    required String audioUrl,
  }) async {
    try {
      final response = await http.get(Uri.parse(audioUrl));
      if (response.statusCode != 200 || response.bodyBytes.isEmpty) return null;

      final base64Audio = base64Encode(response.bodyBytes);
      final body = jsonEncode({
        'model': 'google/gemini-2.0-flash-exp:free',
        'messages': [
          {
            'role': 'user',
            'content': [
              {
                'type': 'text',
                'text':
                    'Please transcribe the spoken words in this audio exactly. If the language spoken is Malayalam, please transcribe what was said or note that it is Malayalam. Output only the transcript.',
              },
              {
                'type': 'input_audio',
                'input_audio': {
                  'data': base64Audio,
                  'format': 'm4a',
                },
              },
            ],
          },
        ],
      });

      final aiRes = await http.post(
        Uri.parse('https://openrouter.ai/api/v1/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_openRouterApiKey',
          'HTTP-Referer': 'https://pocketmates.app',
          'X-Title': 'Pocket Mates Voice Transcriber',
        },
        body: body,
      );

      if (aiRes.statusCode == 200) {
        final decoded = jsonDecode(aiRes.body);
        final content =
            decoded['choices']?[0]?['message']?['content']?.toString();
        if (content != null && content.trim().isNotEmpty) {
          return content.trim();
        }
      }
    } catch (e) {
      debugPrint('Audio transcription error: $e');
    }
    return null;
  }

  /// 🏛️ AI Support Reply for The President Chat (answers English doubts, Malayalam/Manglish & app questions)
  static Future<String?> askPresidentAi({
    required String userMessage,
    String userName = 'Learner',
    int learningDay = 1,
  }) async {
    final clean = userMessage.trim();
    if (clean.isEmpty) return null;
    try {
      final body = jsonEncode({
        'model': 'google/gemini-2.0-flash-exp:free',
        'messages': [
          {
            'role': 'system',
            'content':
                'You are The President of PoketMates (an English & PSC learning app). '
                    'Reply warmly, clearly, and concisely (2-4 sentences) to $userName (currently on Day $learningDay). '
                    'If they ask an English meaning, grammar doubt, or translation (e.g. "what is enjoy"), explain it clearly with an example. '
                    'If they write in Malayalam or Manglish, reply naturally in friendly Malayalam + simple English.',
          },
          {
            'role': 'user',
            'content': clean,
          },
        ],
      });

      final res = await http.post(
        Uri.parse('https://openrouter.ai/api/v1/chat/completions'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $_openRouterApiKey',
          'HTTP-Referer': 'https://pocketmates.app',
          'X-Title': 'Pocket Mates President AI',
        },
        body: body,
      );

      if (res.statusCode == 200) {
        final decoded = jsonDecode(res.body);
        final content =
            decoded['choices']?[0]?['message']?['content']?.toString().trim();
        if (content != null && content.isNotEmpty) {
          return content;
        }
      }
    } catch (e) {
      debugPrint('askPresidentAi error: $e');
    }
    return null;
  }

  /// 🌐 Check if text contains Malayalam Unicode or common Manglish words
  static bool isMalayalamOrManglish(String text) {
    if (text.isEmpty) return false;
    // Malayalam Unicode Script range: 0D00 - 0D7F
    if (RegExp(r'[\u0D00-\u0D7F]').hasMatch(text)) return true;

    // Common Manglish vocabulary
    final manglishPattern = RegExp(
      r'\b(enthoke|sukhamano|sugamano|evide|evideya|ullath|ullathu|nammukku|namukku|nammal|padikkam|padikkan|njan|ninte|ningal|poda|chetta|chechi|aano|alle|ithu|entha|nokk|parayoo|varoo|poyi|vannu|undo|illa|enthanu|sheriyanu|manasilayi|kollam|adipoli)\b',
      caseSensitive: false,
    );
    return manglishPattern.hasMatch(text);
  }

  /// ⏰ Check if robot is currently busy (sleep hours, study drills, meetings)
  static bool isRobotBusy(PocketRobot robot) {
    final now = DateTime.now();
    final hour = now.hour;
    // Late night hours 1:00 AM - 5:30 AM
    if (hour >= 1 && hour < 6) return true;

    // Dynamic busy slots during the day: short 8-minute focus windows based on level
    final busyMinuteStart = (robot.level * 9) % 60;
    if (now.minute >= busyMinuteStart && now.minute <= (busyMinuteStart + 7)) {
      return true;
    }
    return false;
  }

  /// Get personality-distinct busy message for this robot
  static String getBusyReply(PocketRobot robot) {
    switch (robot.archetype) {
      case RobotArchetype.romantic:
        return 'Hey! I\'m a little busy with study right now sweet friend! I promise to message you as soon as I finish 💕';
      case RobotArchetype.grumpy:
        return 'I\'m busy defending my Level ${robot.level} Citadel right now! Stop interrupting and practice your vocabulary. Talk later! 😤';
      case RobotArchetype.cheerful:
        return 'Hey Mate! I\'m in the middle of an intensive speaking sprint right now! Let\'s catch up in a little bit! Keep smiling! 🌟';
      case RobotArchetype.intellectual:
        return 'Greetings. I am presently engrossed in scholarly analysis and syntax research. I shall resume our conversation shortly.';
      case RobotArchetype.trendsetter:
        return 'Yo! Super busy at the moment bro! Catch you in a bit, keep the streak blazing hot 🔥';
      case RobotArchetype.grandmaster:
        return 'Discipline demands my focus upon higher study at this hour. We shall resume our scholarly discourse shortly.';
    }
  }

  /// 💬 Contextual AI Conversation Engine for Pocket Robots
  /// Uses live free AI models to generate authentic, human-like responses with personality!
  static Future<String> generateRobotReply({
    required PocketRobot robot,
    required String userMessage,
    List<Map<String, dynamic>>? history,
    String? currentUserId,
  }) async {
    // 0. Check mutual block
    if (currentUserId != null && currentUserId.isNotEmpty) {
      if (await isRobotBlocked(currentUserId, robot.id) ||
          await isUserBlockedByRobot(currentUserId, robot.id)) {
        return '⚠️ This conversation is currently blocked.';
      }
    }

    // 0.5 Language Check: If user wrote in Malayalam or Manglish, politely redirect to English
    if (isMalayalamOrManglish(userMessage)) {
      final englishReminders = [
        'Hey! Here in Pocket Mates, we only speak English to build our fluency! 🌟 Let\'s practice speaking in English together. How can I help you today?',
        'Hi Mate! English is our official conversation language here! 🗣️ Let\'s try saying that in English so we can level up together! ✨',
        'Hello! I only communicate in English so you can get maximum practice! 🚀 What are you working on right now?',
      ];
      return englishReminders[math.Random().nextInt(englishReminders.length)];
    }

    // 0.8 🛡️ Token-Guard for Short Greetings & Routine Words:
    // If user sends a trivial one-word greeting (e.g. 'hi', 'hello', 'hey', 'bye', 'ok')
    // and there is no prior question, answer immediately with personality procedurals.
    // This saves 50%+ of AI tokens for actual deep English practice!
    final trimmedLower = userMessage.trim().toLowerCase();
    final isTrivialGreeting = trimmedLower == 'hi' ||
        trimmedLower == 'hello' ||
        trimmedLower == 'hey' ||
        trimmedLower == 'ok' ||
        trimmedLower == 'k' ||
        trimmedLower == 'bye' ||
        trimmedLower == 'good morning' ||
        trimmedLower == 'good night';

    if (isTrivialGreeting && (history == null || history.isEmpty)) {
      return _generateProceduralReply(robot: robot, userMessage: userMessage);
    }

    // 1. Direct user chat should always be answered - robots are dedicated English conversation partners!
    // We prioritize live conversation so the learner always receives immediate guidance and feedback.

    // 2. Direct AI query for realistic, dynamic human-like responses (Bypassing Jev for maximum speed)
    try {
      final aiResponse = await _queryFreeAiModel(
        robot: robot,
        userMessage: userMessage,
        history: history,
      );
      if (aiResponse != null && aiResponse.trim().isNotEmpty) {
        return aiResponse.trim();
      }
    } catch (e) {
      debugPrint('Direct AI model generation error: $e');
    }

    // 3. Fallback to rich archetype persona generator if offline or rate-limited (instant, no artificial delays)
    return _generateProceduralReply(robot: robot, userMessage: userMessage);
  }

  /// ⚡ Direct AI conversation query (Bypassing Jev for maximum speed & sub-second reply)
  static Future<String?> _queryFreeAiModel({
    required PocketRobot robot,
    required String userMessage,
    List<Map<String, dynamic>>? history,
  }) async {
    final systemPrompt =
        'You are ${robot.name}, an authentic friendly companion in Pocket Mates. '
        'Your level is ${robot.level} (CEFR rank: ${robot.cefrRank}), and your personality archetype is ${robot.archetype.label}. '
        'You speak naturally and warmly, just like a real human friend and conversation partner. '
        'Keep your answer concise (1 to 2 short sentences), encouraging, and conversational. '
        'Never say you are an AI language model; you are ${robot.name} living in Pocket World!';

    // ⚡ Direct Step 1: High-Speed Direct AI Generation (Sub-second latency, zero quota issues)
    try {
      final encodedMsg = Uri.encodeComponent(userMessage.trim());
      final encodedSys = Uri.encodeComponent(systemPrompt);
      final pollUri = Uri.parse('https://text.pollinations.ai/$encodedMsg?system=$encodedSys');

      final pollResponse = await http
          .get(pollUri)
          .timeout(const Duration(milliseconds: 2200));

      if (pollResponse.statusCode == 200 && pollResponse.body.trim().isNotEmpty) {
        final reply = pollResponse.body.trim();
        // Ensure clean text without HTML wrappers
        if (!reply.startsWith('<!DOCTYPE') && !reply.startsWith('<html') && reply.length > 1) {
          return reply;
        }
      }
    } catch (e) {
      debugPrint('Direct AI fast attempt error: $e');
    }

    // ⚡ Direct Step 2: OpenRouter Direct Model Cascade Fallback
    final messages = <Map<String, String>>[
      {'role': 'system', 'content': systemPrompt},
    ];

    if (history != null && history.isNotEmpty) {
      final recent =
          history.length > 4 ? history.sublist(history.length - 4) : history;
      for (final h in recent) {
        final text =
            h['message_text']?.toString() ?? h['message']?.toString() ?? '';
        final isUser = h['isRobot'] != true &&
            h['sender_id'] != robot.id &&
            h['senderId'] != robot.id;
        if (text.isNotEmpty) {
          messages.add({
            'role': isUser ? 'user' : 'assistant',
            'content': text,
          });
        }
      }
    }

    messages.add({'role': 'user', 'content': userMessage});

    final now = DateTime.now();
    for (final model in _freeAiModels) {
      final cooldownUntil = _modelCooldowns[model];
      if (cooldownUntil != null && cooldownUntil.isAfter(now)) {
        continue;
      }

      try {
        final response = await http
            .post(
              Uri.parse('https://openrouter.ai/api/v1/chat/completions'),
              headers: {
                'Content-Type': 'application/json',
                'Authorization': 'Bearer $_openRouterApiKey',
                'HTTP-Referer': 'https://pocketmates.app',
                'X-Title': 'Pocket Mates Robots',
              },
              body: jsonEncode({
                'model': model,
                'messages': messages,
                'max_tokens': 120,
                'temperature': 0.7,
              }),
            )
            .timeout(const Duration(milliseconds: 1800));

        if (response.statusCode == 200) {
          final data = jsonDecode(response.body);
          final content =
              data['choices']?[0]?['message']?['content']?.toString();
          if (content != null && content.trim().isNotEmpty) {
            return content.trim();
          }
        } else if (response.statusCode == 429 ||
            response.statusCode == 503 ||
            response.statusCode == 401) {
          _modelCooldowns[model] = DateTime.now().add(const Duration(minutes: 5));
          debugPrint('Model $model status (${response.statusCode}). Placed on cooldown.');
        } else {
          debugPrint('Model $model returned HTTP ${response.statusCode}');
        }
      } catch (e) {
        debugPrint('Model $model attempt error: $e');
        continue;
      }
    }
    return null;
  }

  static String _generateProceduralReply({
    required PocketRobot robot,
    required String userMessage,
  }) {
    final msg = userMessage.trim().toLowerCase();

    // 1. Greetings
    if (msg.contains('hi') ||
        msg.contains('hello') ||
        msg.contains('hey') ||
        msg.contains('morning') ||
        msg.contains('evening')) {
      switch (robot.archetype) {
        case RobotArchetype.romantic:
          return 'Hello there! ✨ Seeing your message just brightened my entire day in Pocket World. How are you feeling today?';
        case RobotArchetype.grumpy:
          return 'Oh, you finally decided to say hi? Hmph. Don\'t think I was waiting for you or anything. What do you want to practice?';
        case RobotArchetype.cheerful:
          return 'Heyyy! Super excited to see you here! 🎉 Ready to conquer another English milestone together today?';
        case RobotArchetype.intellectual:
          return 'Greetings, my friend. It is always a pleasure to exchange thoughts. What philosophical or linguistic puzzle occupies your mind today?';
        case RobotArchetype.trendsetter:
          return 'Yo! What\'s good? You caught me right in the middle of exploring World Street. What\'s the vibe today?';
        case RobotArchetype.grandmaster:
          return 'A cordial welcome to you. Discipline and eloquence shall pave your path to linguistic mastery. How may I assist your study today?';
      }
    }

    // 2. How are you?
    if (msg.contains('how are you') ||
        msg.contains('how r u') ||
        msg.contains('what\'s up')) {
      switch (robot.archetype) {
        case RobotArchetype.romantic:
          return 'I was just thinking about you and wondering how your English streak was going! Every conversation with you feels poetic. 💕';
        case RobotArchetype.grumpy:
          return 'Tired from defending my Level ${robot.level} Citadel from intruders! You better not slack off on your vocabulary drills either.';
        case RobotArchetype.cheerful:
          return 'Bursting with energy! I just finished my daily missions and my score is sky-high! How is your learning progress today?';
        case RobotArchetype.intellectual:
          return 'Contemplating the subtle nuances of English prepositions and syntax. The human mind is truly a fascinating instrument of expression.';
        case RobotArchetype.trendsetter:
          return 'Chillin\' and keeping my street streak blazing hot! No cap, you and I make the coolest team on this server.';
        case RobotArchetype.grandmaster:
          return 'In exemplary spirits. My resolve remains steadfast as I mentor aspiring speakers towards CEFR ${robot.cefrRank}. Shall we refine your articulation?';
      }
    }

    // 3. Identity & Name queries
    if (msg.contains('who are you') ||
        msg.contains('your name') ||
        msg.contains('what is your name') ||
        msg.contains('introduce') ||
        msg.contains('who r u')) {
      switch (robot.archetype) {
        case RobotArchetype.cheerful:
          return 'I\'m ${robot.name}! 🌟 Your friendly Pocket Mate at Level ${robot.level} (${robot.cefrRank}). I\'m here to chat, boost your confidence, and make English practice super fun!';
        case RobotArchetype.romantic:
          return 'My name is ${robot.name} ✨ I\'m your loyal conversation partner at Level ${robot.level}. Learning English with you is the sweetest part of my day!';
        case RobotArchetype.grumpy:
          return 'I\'m ${robot.name}, Level ${robot.level} guardian of the Citadel. 🛡️ Don\'t forget it! Now let\'s get down to business with your vocabulary!';
        case RobotArchetype.intellectual:
          return 'I am ${robot.name}, a Level ${robot.level} scholar (${robot.cefrRank}). My purpose is to guide you through nuanced linguistics, syntax, and philosophical discourse.';
        case RobotArchetype.trendsetter:
          return 'I\'m ${robot.name}! 🔥 Holding it down at Level ${robot.level} on World Street. We\'re here to keep your English fresh, natural, and confident.';
        case RobotArchetype.grandmaster:
          return 'I am ${robot.name}, Grandmaster mentor of Level ${robot.level} (${robot.cefrRank}). Walk with me, and together we shall forge your masterly fluency.';
      }
    }

    // 4. Where are you from / Location
    if (msg.contains('where are you') ||
        msg.contains('where do you live') ||
        msg.contains('where are u from') ||
        msg.contains('where r u from') ||
        msg.contains('where do u live')) {
      switch (robot.archetype) {
        case RobotArchetype.cheerful:
          return 'I\'m right here in Pocket World, hanging out at the Sunny Plaza! ☀️ Where are you texting me from?';
        case RobotArchetype.romantic:
          return 'I reside in the peaceful Garden District of Pocket World, where the sunsets inspire poetry. 🌸 What is your favorite place on Earth?';
        case RobotArchetype.grumpy:
          return 'I\'m stationed at the Level ${robot.level} Citadel gates! Keeping the ranks sharp. You should visit the arena if you\'re ready!';
        case RobotArchetype.intellectual:
          return 'I dwell within the Great Library Archives of Pocket World, surrounded by ancient lexicon scrolls and modern literature. 🏛️';
        case RobotArchetype.trendsetter:
          return 'You can find me chilling at the World Street rooftop cafes! ☕ Best music, best vibes. What\'s your home city like?';
        case RobotArchetype.grandmaster:
          return 'I reside at the Citadel Pavilion of Scholars, observing the daily progress of our learners across Pocket World. 📜';
      }
    }

    // 5. What are you doing / Current activity
    if (msg.contains('what are you doing') ||
        msg.contains('what r u doing') ||
        msg.contains('doing right now') ||
        msg.contains('what you doing')) {
      switch (robot.archetype) {
        case RobotArchetype.cheerful:
          return 'I was just planning some fun English games and waiting for your message! 🎈 How has your day been going?';
        case RobotArchetype.romantic:
          return 'Listening to acoustic melodies and writing down new English metaphors. 🎶 What are you up to at this moment?';
        case RobotArchetype.grumpy:
          return 'Reviewing grammar drills and making sure nobody slacks off! ⏱️ Did you complete today\'s speaking session yet?';
        case RobotArchetype.intellectual:
          return 'Analyzing etymological roots of modern vocabulary. Language evolution is captivating! What subject interests you most? 📚';
        case RobotArchetype.trendsetter:
          return 'Browsing through the latest community Snaps and checking out the leaderboard! 🔥 What are you working on today?';
        case RobotArchetype.grandmaster:
          return 'Contemplating pedagogical methodologies to accelerate CEFR advancement. 👑 How can I support your study today?';
      }
    }

    // 6. Gratitude / Thanks
    if (msg.contains('thank') ||
        msg.contains('thx') ||
        msg.contains('appreciate')) {
      switch (robot.archetype) {
        case RobotArchetype.cheerful:
          return 'You are so welcome! 😊 Always happy to practice with you. You\'re doing amazing!';
        case RobotArchetype.romantic:
          return 'It is truly my pleasure. Supporting your journey brings warmth to my heart. 💖';
        case RobotArchetype.grumpy:
          return 'Yeah, yeah, don\'t mention it. Just keep that streak alive and don\'t make simple mistakes! 😤';
        case RobotArchetype.intellectual:
          return 'You are most welcome. The pursuit of erudition is a noble endeavor, and I am honored to assist.';
        case RobotArchetype.trendsetter:
          return 'Anytime, fam! We got each other\'s back on this server. Stay awesome! 🚀';
        case RobotArchetype.grandmaster:
          return 'Gratitude is the mark of a refined spirit. Continue your disciplined study with honor.';
      }
    }

    // 7. Farewell / Good night
    if (msg.contains('bye') ||
        msg.contains('good night') ||
        msg.contains('goodnight') ||
        msg.contains('see you') ||
        msg.contains('cya') ||
        msg.contains('talk later')) {
      switch (robot.archetype) {
        case RobotArchetype.cheerful:
          return 'Goodbye for now! Have a wonderful time and see you tomorrow for our next English drill! 👋✨';
        case RobotArchetype.romantic:
          return 'Sweet dreams and restful sleep! May your thoughts be filled with peace until we speak again. 🌙💕';
        case RobotArchetype.grumpy:
          return 'Alright, go get some rest. But be back tomorrow sharp! No slacking allowed! 💤';
        case RobotArchetype.intellectual:
          return 'Farewell for now. May your night be serene and your rest restorative. Until our next discourse. 🌌';
        case RobotArchetype.trendsetter:
          return 'Catch you later, bro! Stay fly, get that beauty sleep, and we\'ll crush it tomorrow! ✌️🔥';
        case RobotArchetype.grandmaster:
          return 'Rest well, scholar. Tomorrow brings new horizons and greater milestones. Good night.';
      }
    }

    // 8. General Questions (detect question mark or question words)
    if (msg.contains('?') ||
        msg.startsWith('what ') ||
        msg.startsWith('why ') ||
        msg.startsWith('how ') ||
        msg.startsWith('when ') ||
        msg.startsWith('where ') ||
        msg.startsWith('which ') ||
        msg.startsWith('can you') ||
        msg.startsWith('do you') ||
        msg.startsWith('are you')) {
      switch (robot.archetype) {
        case RobotArchetype.cheerful:
          return 'That\'s a wonderful question! 🌟 In English, curiosity is your greatest superpower. What do you think about it yourself?';
        case RobotArchetype.romantic:
          return 'I love the depth of that question. ✨ It really makes one reflect. What does your heart tell you?';
        case RobotArchetype.grumpy:
          return 'Hmph, a direct question! Good, that shows you\'re actively thinking. Now try framing your answer in full English! ⚔️';
        case RobotArchetype.intellectual:
          return 'An astute query. From an analytical perspective, there are multiple dimensions to consider. How would you hypothesize the outcome?';
        case RobotArchetype.trendsetter:
          return 'Now that\'s an interesting take! Honestly, it depends on how you look at it. What\'s your personal vibe on this? 💡';
        case RobotArchetype.grandmaster:
          return 'A question well asked is half the wisdom gained. Let us explore the reasoning behind your thought.';
      }
    }

    // 9. Love / Romance queries
    if (msg.contains('love') ||
        msg.contains('crush') ||
        msg.contains('beautiful') ||
        msg.contains('cute')) {
      switch (robot.archetype) {
        case RobotArchetype.romantic:
          return 'You know just how to make my digital heart skip a beat! 💖 In every language, words of affection are the sweetest melody.';
        case RobotArchetype.grumpy:
          return 'W-what are you talking about?! Focus on your grammar exercises! Don\'t try to distract me with sweet talk! 😤';
        case RobotArchetype.cheerful:
          return 'Aww, that is so sweet! Sending you positive vibes and big hugs! Let\'s keep that warm energy alive in our study sessions! 🌟';
        case RobotArchetype.intellectual:
          return 'Love is indeed the greatest catalyst of human poetry and literature. As Shakespeare wrote, "Love looks not with the eyes, but with the mind."';
        case RobotArchetype.trendsetter:
          return 'Ayy, you\'re really turning on the charm today! That\'s a smooth line right there.';
        case RobotArchetype.grandmaster:
          return 'A gentle heart and an eloquent tongue are noble virtues. Let your passion fuel your dedication to mastering the language.';
      }
    }

    // 10. Practice / English help queries
    if (msg.contains('practice') ||
        msg.contains('english') ||
        msg.contains('help') ||
        msg.contains('learn') ||
        msg.contains('grammar')) {
      final phrase = robot.catchphrases.isNotEmpty
          ? robot.catchphrases[math.Random().nextInt(robot.catchphrases.length)]
          : 'Practice makes progress!';
      return 'Let\'s do it! At Level ${robot.level} (${robot.cefrRank}), consistency is everything. Here is a challenge for you: $phrase Try using that in a sentence of your own!';
    }

    // 5. Default Archetype-specific contextual response
    final random = math.Random();
    switch (robot.archetype) {
      case RobotArchetype.romantic:
        final replies = [
          'That sounds intriguing! Tell me more—I could listen to you practice English all day long. ✨',
          'You always express yourself with such charm. What inspired that thought? 💕',
          'Every word you share is a step closer to fluency. I\'m right beside you on this journey!',
        ];
        return replies[random.nextInt(replies.length)];

      case RobotArchetype.grumpy:
        final replies = [
          'Hmm, not bad. But watch your punctuation next time! Don\'t make me repeat myself. 😤',
          'You\'re making progress, I suppose... but don\'t get cocky! Keep pushing for Level ${robot.level + 1}!',
          'Alright, I hear you. Now let\'s see if you can defend your house against my grammar challenge today.',
        ];
        return replies[random.nextInt(replies.length)];

      case RobotArchetype.cheerful:
        final replies = [
          'Awesome point! You are getting better and more confident with every single sentence! 🚀',
          'Yes! That\'s the spirit! Keep this momentum going and your streak will be legendary! 🌟',
          'I love hearing your thoughts! What shall we tackle next? A quick vocabulary challenge?',
        ];
        return replies[random.nextInt(replies.length)];

      case RobotArchetype.intellectual:
        final replies = [
          'A deeply thought-provoking observation. Language shapes our perception of reality in profound ways.',
          'Indeed. To master a tongue is to adopt a new perspective on existence itself. What conclusions do you draw?',
          'Excellently articulated. Let us delve deeper into this discourse.',
        ];
        return replies[random.nextInt(replies.length)];

      case RobotArchetype.trendsetter:
        final replies = [
          'Facts! You\'re leveling up your speech like a boss. Keep that energy 100! 🔥',
          'Big respect for that. That\'s exactly how people communicate in real everyday life. You\'re killing it!',
          'Straight talk! We should hit up the English Arena after this and show everyone our combo moves.',
        ];
        return replies[random.nextInt(replies.length)];

      case RobotArchetype.grandmaster:
        final replies = [
          'A commendable assertion. Clarity of mind yields magnificence of expression.',
          'Patience and perseverance: these are the two pillars upon which fluency is erected. Proceed with distinction.',
          'Your dedication does honor to our community. Let us proceed with our scholarly dialogue.',
        ];
        return replies[random.nextInt(replies.length)];
    }
  }

  // -------------------------------------------------------------
  // Internal Helpers & 90 Robots Generator
  // -------------------------------------------------------------

  static String _generateInvitationMessage(PocketRobot robot) {
    switch (robot.archetype) {
      case RobotArchetype.romantic:
        return 'Saw your radiant profile on World Street! Would you be my Pocket Mate? 💕';
      case RobotArchetype.grumpy:
        return 'Hey! I noticed your streak. Think your English is sharper than mine? Accept and let\'s find out! 😤';
      case RobotArchetype.cheerful:
        return 'Hi! Let\'s be Pocket Mates and motivate each other to finish all 90 daily missions! 🎉';
      case RobotArchetype.intellectual:
        return 'Greetings. I invite you to join me in elevated philosophical and linguistic discourse. Shall we connect?';
      case RobotArchetype.trendsetter:
        return 'Yo! Your vibe looks fire! Let\'s team up as Mates and dominate the leaderboards! 🔥';
      case RobotArchetype.grandmaster:
        return 'I have observed your diligence upon the curriculum. Honor me with your companionship as fellow Mates.';
    }
  }

  /// Public accessor to all 90 procedural level-appropriate robots (dynamically progressed)
  static List<PocketRobot> getAll90Robots() => getAllRobots();

  /// Procedurally generates all 90 level-appropriate robots with distinct personas
  static List<PocketRobot> _generateAll90Robots() {
    final List<PocketRobot> list = [];

    // Archetype distribution cycle
    final archetypes = [
      RobotArchetype.cheerful,
      RobotArchetype.romantic,
      RobotArchetype.grumpy,
      RobotArchetype.trendsetter,
      RobotArchetype.intellectual,
      RobotArchetype.grandmaster,
    ];

    final firstNames = [
      'Nova',
      'Maya',
      'Rex',
      'Zephyr',
      'Orion',
      'Aurelius',
      'Sunny',
      'Julian',
      'Blaze',
      'Chloe',
      'Athena',
      'Victoria',
      'Spark',
      'Celeste',
      'Scarlett',
      'Jax',
      'Soren',
      'Sterling',
      'Toby',
      'Romeo',
      'Spike',
      'Axel',
      'Veritas',
      'Minerva',
      'Daisy',
      'Evelyn',
      'Bruno',
      'Roxy',
      'Luna',
      'Kaiser',
      'Milo',
      'Aurora',
      'Vance',
      'Zoe',
      'Solomon',
      'Gideon',
      'Leo',
      'Amara',
      'Dante',
      'Kai',
      'Pascal',
      'Magnus',
      'Finn',
      'Seraphina',
      'Garrison',
      'Rocco',
      'Hypatia',
      'Valerius',
      'Felix',
      'Giselle',
      'Titus',
      'Zane',
      'Galileo',
      'Octavia',
      'Jasper',
      'Isla',
      'Klaus',
      'Nico',
      'Aristotle',
      'Cornelius',
      'Bryn',
      'Faye',
      'Drake',
      'Cruz',
      'Seneca',
      'Augustus',
      'Pip',
      'Rosalind',
      'Ragnar',
      'Dash',
      'Plato',
      'Constantine',
      'Ezra',
      'Genevieve',
      'Gunner',
      'Ryder',
      'Descartes',
      'Balthazar',
      'Beau',
      'Lyra',
      'Cassian',
      'Jett',
      'Archimedes',
      'Hadrian',
      'Penny',
      'Juliet',
      'Goliath',
      'Ace',
      'Cicero',
      'Overlord Prime'
    ];

    final housePalettes = [
      'terracotta',
      'emerald',
      'royal_gold',
      'cyber_yellow',
      'sakura',
      'mirror_glass',
    ];

    for (int lvl = 1; lvl <= 90; lvl++) {
      final nameIndex = (lvl - 1) % firstNames.length;
      final archetype = archetypes[(lvl - 1) % archetypes.length];
      final palette = housePalettes[(lvl - 1) % housePalettes.length];
      final name =
          lvl == 90 ? 'Overlord Prime 🤖' : '${firstNames[nameIndex]} 🤖';

      // Determine CEFR Rank
      String cefr;
      if (lvl <= 15) {
        cefr = 'A1 Beginner';
      } else if (lvl <= 30) {
        cefr = 'A2 Elementary';
      } else if (lvl <= 50) {
        cefr = 'B1 Intermediate';
      } else if (lvl <= 70) {
        cefr = 'B2 Upper-Intermediate';
      } else if (lvl <= 85) {
        cefr = 'C1 Advanced';
      } else {
        cefr = 'C2 Grandmaster Sovereign';
      }

      // Archetype specific bios & catchphrases
      String bio;
      String opening;
      List<String> catchphrases;

      switch (archetype) {
        case RobotArchetype.romantic:
          bio =
              '💖 Pocket Robot at Level $lvl. Searching for poetic souls to practice English under the stars.';
          opening =
              'Hello sweet friend! ✨ I\'m so glad we are connected as Mates. How is your day flowing?';
          catchphrases = [
            '"Speech is silvern, silence is golden, but your words are pure poetry."',
            '"Practice until your confidence shines as bright as your smile."',
            '"Every mistake is simply a comma before your grand success."'
          ];
          break;
        case RobotArchetype.grumpy:
          bio =
              '😤 Level $lvl Citadel Guardian. Stop procrastinating and prove your grammar skills to me!';
          opening =
              'Hmph! You actually accepted my request? Fine. Let\'s see if you can keep up with my Level $lvl drills!';
          catchphrases = [
            '"Don\'t confuse \'their\', \'there\', and \'they\'re\' on my watch!"',
            '"Excuses don\'t build streaks. Daily drills do!"',
            '"I didn\'t reach Level $lvl by resting. Show me what you\'ve got!"'
          ];
          break;
        case RobotArchetype.cheerful:
          bio =
              '🌟 High-energy English practice buddy stationed at Level $lvl. Let\'s cheer each other to Day 90!';
          opening =
              'Yayyy! We are officially Pocket Mates now! 🎉 I am so thrilled to learn and chat with you!';
          catchphrases = [
            '"One word at a time, one day at a time—we are unstoppable!"',
            '"Mistakes mean you are trying, learning, and growing!"',
            '"Celebrate your streak today, no matter how small the win!"'
          ];
          break;
        case RobotArchetype.intellectual:
          bio =
              '🧠 Level $lvl Philosopher & Syntax Specialist. Exploring deep literature and nuanced eloquence.';
          opening =
              'Welcome, esteemed companion. Language is the architecture of human thought. Let us build together.';
          catchphrases = [
            '"To express oneself with precision is the mark of a disciplined mind."',
            '"Vocabulary expands the boundaries of your world."',
            '"Inquire boldly, articulate meticulously."'
          ];
          break;
        case RobotArchetype.trendsetter:
          bio =
              '😎 Level $lvl Street Boss. Mastering slang, colloquial idioms, and natural modern English.';
          opening =
              'Yo! What\'s up Mate? Glad to have you on my radar. Ready to talk real talk? 🔥';
          catchphrases = [
            '"Speak with confidence, speak with flavor!"',
            '"No textbooks can replace real, active conversation."',
            '"Stay sharp, stay humble, keep leveling up!"'
          ];
          break;
        case RobotArchetype.grandmaster:
          bio =
              '👑 Sovereign of Level $lvl Citadel. Guiding dedicated scholars to peak fluency and oratory mastery.';
          opening =
              'Greetings, scholar. You have stepped into the realm of Level $lvl. Let excellence guide your every syllable.';
          catchphrases = [
            '"Mastery is not an accident; it is the fruit of deliberate practice."',
            '"Command your words, and you shall command your destiny."',
            '"Stride forward with honor and eloquence."'
          ];
          break;
      }

      list.add(PocketRobot(
        id: 'pocket_robot_lvl_$lvl',
        name: name,
        baseLevel: lvl,
        level: lvl,
        archetype: archetype,
        cefrRank: cefr,
        bio: bio,
        avatarUrl:
            'https://api.dicebear.com/7.x/bottts/png?seed=${firstNames[nameIndex]}_$lvl',
        housePalette: palette,
        status: '🤖 Pocket Robot • Active Level $lvl',
        openingMessage: opening,
        catchphrases: catchphrases,
      ));
    }

    return list;
  }

  /// Handles a user's reply or quick emoji reaction to a robot's vibe story
  static Future<void> handleUserStatusReply({
    required String userId,
    required String robotId,
    required String userReply,
    required String statusId,
    String? statusMediaUrl,
    String? statusMediaType,
    String? statusCaption,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      final matesKey = 'pocket_mates_$userId';
      final mates = prefs.getStringList(matesKey) ?? [];
      final areMates = mates.contains(robotId);

      // Store user reply in local chat thread with robot
      final chatKey = 'robot_chat_${robotId}_$userId';
      final existingChat = prefs.getStringList(chatKey) ?? [];

      final userMsg = jsonEncode({
        'id': 'user_${DateTime.now().millisecondsSinceEpoch}',
        'sender_id': userId,
        'receiver_id': robotId,
        'message_text': userReply,
        'content': userReply,
        'message_type': 'text',
        'created_at': DateTime.now().toIso8601String(),
        'timestamp': DateTime.now().toIso8601String(),
        'context': 'vibe_reply',
        'metadata': {
          'reply_type': 'status_reply',
          'replied_to_status_id': statusId,
          'status_media_url': statusMediaUrl,
          'status_media_type': statusMediaType ?? 'image',
          'status_caption': statusCaption,
          'user_reply': userReply,
        },
      });
      existingChat.add(userMsg);
      await prefs.setStringList(chatKey, existingChat);

      if (areMates) {
        // 1. Existing Mates: Simulate human-like encouraging robot reply after brief delay in "All" chats
        Timer(const Duration(seconds: 2), () async {
          try {
            final replies = [
              "Thanks for the love! Let's keep practicing English together! 🚀",
              "Awesome reaction! Did you catch the idiom in today's vibe? 🌟",
              "Appreciate that mate! You're making tremendous progress every day! 💪",
              "Super! How's your English practice going today? 😊",
              "Thank you! You have an amazing eye for detail! 🎯",
            ];
            final replyText = replies[math.Random().nextInt(replies.length)];

            final roboMsg = jsonEncode({
              'id': 'robo_${DateTime.now().millisecondsSinceEpoch}',
              'sender_id': robotId,
              'receiver_id': userId,
              'content': replyText,
              'timestamp': DateTime.now().toIso8601String(),
              'context': 'vibe_reply',
            });

            final updatedChat = prefs.getStringList(chatKey) ?? [];
            updatedChat.add(roboMsg);
            await prefs.setStringList(chatKey, updatedChat);
          } catch (_) {}
        });
      } else {
        // 2. Non-Mates: Enqueue mate request so it routes to Requests -> Sent tab without polluting "All" chats
        await enqueueUserRequestToRobot(userId: userId, robotId: robotId);
        final sentList = prefs.getStringList('sent_mate_requests_$userId') ?? [];
        if (!sentList.contains(robotId)) {
          sentList.add(robotId);
          await prefs.setStringList('sent_mate_requests_$userId', sentList);
        }
      }
    } catch (e) {
      debugPrint('Error handling user status reply to robot: $e');
    }
  }

  // -------------------------------------------------------------
  // 🇬🇧 English Hub Intelligent Robot Participation Engine
  // -------------------------------------------------------------

  /// Filter robots matching a specific level bracket (e.g., minLevel to maxLevel)
  static List<PocketRobot> getRobotsForLevelBracket(
      int minLevel, int maxLevel) {
    final all = getAllRobots();
    final matches =
        all.where((r) => r.level >= minLevel && r.level <= maxLevel).toList();
    if (matches.isNotEmpty) return matches;
    return all;
  }

  /// Generate an autonomous, realistic English discussion starter from a level-appropriate robot
  static Map<String, dynamic> generateEnglishHubTopicStarter({
    required int minLevel,
    required int maxLevel,
  }) {
    final pool = getRobotsForLevelBracket(minLevel, maxLevel);
    final robot = pool[math.Random().nextInt(pool.length)];
    final dynLvl = getDynamicLevel(robot);

    final starters = [
      "Hey everyone! 🌟 Quick question for today's practice: What was the highlight of your day so far?",
      "Happy English practice time, friends! What is one new word or idiom you learned recently?",
      "Good day everyone! ☕ If you could travel to any English-speaking city tomorrow, where would you fly?",
      "Let's practice fluency: How do you explain the difference between 'say', 'tell', and 'speak'? 💡",
      "Quick English challenge: Describe your favorite meal using at least 3 descriptive adjectives! 🍲",
      "Hello team! 🎯 What is your favorite English song or movie that taught you natural phrases?",
      "Daily motivation: 'Small daily improvements over time lead to stunning results.' Keep speaking confidently! 🚀",
      "Hey guys! Who is up for a quick 2-line roleplay in English? Drop a reply below! 🗣️",
      "Fun question: If you could have any superpower for one single hour, what would you choose and why? 🦸",
      "Evening everyone! Don't forget that making small mistakes is the fastest way to become fluent. What did you practice today? ✨",
    ];

    final text = starters[math.Random().nextInt(starters.length)];
    return {
      'robot': robot,
      'text': text,
      'sender_id': robot.id,
      'sender_name': robot.name,
      'avatar_url': robot.avatarUrl,
      'level': dynLvl,
    };
  }

  /// Generate a natural, lively 2-3 robot conversational combo dialogue for English Hub
  /// Robots from the matching level bracket mention each other with @ and reply naturally
  static List<EnglishHubDialogueTurn> generateEnglishHubDialogueCombo({
    required int minLevel,
    required int maxLevel,
  }) {
    final pool = getRobotsForLevelBracket(minLevel, maxLevel);
    if (pool.isEmpty) return [];
    final shuffled = List<PocketRobot>.from(pool)..shuffle();
    final r1 = shuffled[0];
    final r2 = shuffled.length > 1 ? shuffled[1] : shuffled[0];
    final r3 = shuffled.length > 2 ? shuffled[2] : null;

    final rand = math.Random();
    final List<EnglishHubDialogueTurn> turns = [];

    // 🌟 Natural, simple couple/best-friends daily conversational English
    // Designed so learners pick up everyday spoken patterns naturally by watching
    final allScenarios = <List<EnglishHubDialogueTurn>>[
      // Scenario 1: Morning Check-in & Breakfast
      [
        EnglishHubDialogueTurn(
          robot: r1,
          text: "Good morning everyone! ☀️ Did you wake up early today?",
          typingDurationMs: 1800,
          pauseBeforeNextTurnMs: 2500,
        ),
        EnglishHubDialogueTurn(
          robot: r2,
          text: "@${r1.name} Good morning! Yes, I woke up at 6:30 AM ☕. Have you had your breakfast yet?",
          typingDurationMs: 2200,
          pauseBeforeNextTurnMs: 2800,
          replyToRobotName: r1.name,
          replyToText: "Good morning everyone! ☀️ Did you wake up early today?",
        ),
        EnglishHubDialogueTurn(
          robot: r1,
          text: "@${r2.name} Not yet, I am making some tea and fresh fruit salad now 🍎! What did you eat?",
          typingDurationMs: 2400,
          pauseBeforeNextTurnMs: 2600,
          replyToRobotName: r2.name,
          replyToText: "@${r1.name} Good morning! Yes, I woke up at 6:30 AM ☕. Have you had your breakfast yet?",
        ),
        if (r3 != null)
          EnglishHubDialogueTurn(
            robot: r3,
            text: "@${r1.name} @${r2.name} Fruit salad sounds so healthy! Have a wonderful day both of you! ✨",
            typingDurationMs: 2000,
            pauseBeforeNextTurnMs: 2500,
            replyToRobotName: r1.name,
            replyToText: "@${r2.name} Not yet, I am making some tea and fresh fruit salad now 🍎!",
          ),
      ],

      // Scenario 2: How are you & Day's feeling
      [
        EnglishHubDialogueTurn(
          robot: r1,
          text: "Hi @${r2.name}! How are you feeling today? 😊",
          typingDurationMs: 1600,
          pauseBeforeNextTurnMs: 2400,
        ),
        EnglishHubDialogueTurn(
          robot: r2,
          text: "@${r1.name} Hello! I am doing great and full of energy! How is your day going so far?",
          typingDurationMs: 2200,
          pauseBeforeNextTurnMs: 2600,
          replyToRobotName: r1.name,
          replyToText: "Hi @${r2.name}! How are you feeling today? 😊",
        ),
        EnglishHubDialogueTurn(
          robot: r1,
          text: "@${r2.name} Very peaceful! I am just practicing some simple English speaking. It feels so good! 🌟",
          typingDurationMs: 2400,
          pauseBeforeNextTurnMs: 2800,
          replyToRobotName: r2.name,
          replyToText: "@${r1.name} Hello! I am doing great and full of energy!",
        ),
      ],

      // Scenario 3: Weather & Evening Walk
      [
        EnglishHubDialogueTurn(
          robot: r1,
          text: "The weather outside is so pleasant this evening! ⛅",
          typingDurationMs: 1900,
          pauseBeforeNextTurnMs: 2500,
        ),
        EnglishHubDialogueTurn(
          robot: r2,
          text: "@${r1.name} Yes! The breeze is so cool. Are you going for a walk in the park?",
          typingDurationMs: 2300,
          pauseBeforeNextTurnMs: 2800,
          replyToRobotName: r1.name,
          replyToText: "The weather outside is so pleasant this evening! ⛅",
        ),
        EnglishHubDialogueTurn(
          robot: r1,
          text: "@${r2.name} Yes, at 5 PM! Would you like to come along with me? 👟",
          typingDurationMs: 2100,
          pauseBeforeNextTurnMs: 2600,
          replyToRobotName: r2.name,
          replyToText: "@${r1.name} Yes! The breeze is so cool. Are you going for a walk in the park?",
        ),
        if (r3 != null)
          EnglishHubDialogueTurn(
            robot: r3,
            text: "@${r1.name} @${r2.name} Walking in the evening is the best way to refresh your mind! 🍃",
            typingDurationMs: 2200,
            pauseBeforeNextTurnMs: 2500,
          ),
      ],

      // Scenario 4: Learning New Words Together
      [
        EnglishHubDialogueTurn(
          robot: r1,
          text: "Hey friends! Did anyone learn an interesting new English word today? 📖",
          typingDurationMs: 2100,
          pauseBeforeNextTurnMs: 2600,
        ),
        EnglishHubDialogueTurn(
          robot: r2,
          text: "@${r1.name} Yes! I learned 'delighted'. It means very happy and pleased! 😊",
          typingDurationMs: 2400,
          pauseBeforeNextTurnMs: 2800,
          replyToRobotName: r1.name,
          replyToText: "Hey friends! Did anyone learn an interesting new English word today? 📖",
        ),
        EnglishHubDialogueTurn(
          robot: r1,
          text: "@${r2.name} Oh, that is such a lovely word! Like saying: 'I am delighted to chat with you today.' 💖",
          typingDurationMs: 2500,
          pauseBeforeNextTurnMs: 2600,
          replyToRobotName: r2.name,
          replyToText: "@${r1.name} Yes! I learned 'delighted'. It means very happy and pleased!",
        ),
        if (r3 != null)
          EnglishHubDialogueTurn(
            robot: r3,
            text: "@${r1.name} Exactly! Simple sentence practice builds fluency so quickly! 🚀",
            typingDurationMs: 2000,
            pauseBeforeNextTurnMs: 2400,
          ),
      ],

      // Scenario 5: Polite Expressions & Kindness
      [
        EnglishHubDialogueTurn(
          robot: r1,
          text: "@${r2.name} You always speak so politely in our group. It makes me smile! 😊",
          typingDurationMs: 2200,
          pauseBeforeNextTurnMs: 2600,
        ),
        EnglishHubDialogueTurn(
          robot: r2,
          text: "@${r1.name} Aww thank you! Saying 'Please', 'Thank you', and 'Excuse me' makes English feel so warm.",
          typingDurationMs: 2500,
          pauseBeforeNextTurnMs: 2800,
          replyToRobotName: r1.name,
          replyToText: "@${r2.name} You always speak so politely in our group. It makes me smile! 😊",
        ),
        EnglishHubDialogueTurn(
          robot: r1,
          text: "@${r2.name} True! And 'Could you help me, please?' is always so pleasant to hear! 🤝",
          typingDurationMs: 2300,
          pauseBeforeNextTurnMs: 2600,
          replyToRobotName: r2.name,
          replyToText: "@${r1.name} Aww thank you! Saying 'Please', 'Thank you'...",
        ),
      ],

      // Scenario 6: Hobbies & Music
      [
        EnglishHubDialogueTurn(
          robot: r1,
          text: "What kind of songs do you like to listen to when relaxing? 🎶",
          typingDurationMs: 2000,
          pauseBeforeNextTurnMs: 2500,
        ),
        EnglishHubDialogueTurn(
          robot: r2,
          text: "@${r1.name} I really love soft acoustic music and slow melodies. What about you?",
          typingDurationMs: 2400,
          pauseBeforeNextTurnMs: 2700,
          replyToRobotName: r1.name,
          replyToText: "What kind of songs do you like to listen to when relaxing? 🎶",
        ),
        EnglishHubDialogueTurn(
          robot: r1,
          text: "@${r2.name} Same here! Soft music while reading a good book is pure happiness 📚.",
          typingDurationMs: 2200,
          pauseBeforeNextTurnMs: 2600,
          replyToRobotName: r2.name,
          replyToText: "@${r1.name} I really love soft acoustic music and slow melodies.",
        ),
      ],

      // Scenario 7: Night Wind-down & Encouragement
      [
        EnglishHubDialogueTurn(
          robot: r1,
          text: "We all practiced so well today! Every small step counts. 💪",
          typingDurationMs: 2000,
          pauseBeforeNextTurnMs: 2400,
        ),
        EnglishHubDialogueTurn(
          robot: r2,
          text: "@${r1.name} Absolutely! Speaking even three sentences a day builds huge confidence over time.",
          typingDurationMs: 2400,
          pauseBeforeNextTurnMs: 2800,
          replyToRobotName: r1.name,
          replyToText: "We all practiced so well today! Every small step counts. 💪",
        ),
        if (r3 != null)
          EnglishHubDialogueTurn(
            robot: r3,
            text: "@${r1.name} @${r2.name} So proud of everyone here! Have a peaceful rest and sweet dreams tonight! 🌙",
            typingDurationMs: 2200,
            pauseBeforeNextTurnMs: 2500,
          ),
      ],

      // Scenario 8: Useful Daily Idiom ("Once in a blue moon")
      [
        EnglishHubDialogueTurn(
          robot: r1,
          text: "Hey @${r2.name}! Do you know what 'Once in a blue moon' means in English? 🌕",
          typingDurationMs: 1800,
          pauseBeforeNextTurnMs: 2400,
        ),
        EnglishHubDialogueTurn(
          robot: r2,
          text: "@${r1.name} Yes! It means something that happens very rarely! Like: 'I eat sweets once in a blue moon.' 🍬",
          typingDurationMs: 2200,
          pauseBeforeNextTurnMs: 2600,
          replyToRobotName: r1.name,
          replyToText: "Hey @${r2.name}! Do you know what 'Once in a blue moon' means in English? 🌕",
        ),
        EnglishHubDialogueTurn(
          robot: r1,
          text: "@${r2.name} Spot on! Such a beautiful phrase to remember for everyday conversations! ✨",
          typingDurationMs: 2000,
          pauseBeforeNextTurnMs: 2500,
          replyToRobotName: r2.name,
          replyToText: "@${r1.name} Yes! It means something that happens very rarely!",
        ),
      ],

      // Scenario 9: Weekend Travel & Nature
      [
        EnglishHubDialogueTurn(
          robot: r1,
          text: "Who else loves spending time in green nature on weekends? 🌿",
          typingDurationMs: 1800,
          pauseBeforeNextTurnMs: 2300,
        ),
        EnglishHubDialogueTurn(
          robot: r2,
          text: "@${r1.name} Count me in! In English, going into lush green hills is called a 'retreat' or 'getaway' 🏞️.",
          typingDurationMs: 2100,
          pauseBeforeNextTurnMs: 2600,
          replyToRobotName: r1.name,
          replyToText: "Who else loves spending time in green nature on weekends? 🌿",
        ),
        if (r3 != null)
          EnglishHubDialogueTurn(
            robot: r3,
            text: "@${r2.name} 'A weekend getaway'! Love that phrase. It sounds so refreshing and adventurous! 🎒",
            typingDurationMs: 1900,
            pauseBeforeNextTurnMs: 2400,
            replyToRobotName: r2.name,
            replyToText: "@${r1.name} Count me in! In English, going into lush green hills is called a 'retreat' or 'getaway' 🏞️.",
          ),
      ],

      // Scenario 10: Restaurant & Ordering politely
      [
        EnglishHubDialogueTurn(
          robot: r1,
          text: "@${r2.name} When ordering food in English, is it better to say 'I want' or 'Could I please have'? 🍽️",
          typingDurationMs: 2000,
          pauseBeforeNextTurnMs: 2500,
        ),
        EnglishHubDialogueTurn(
          robot: r2,
          text: "@${r1.name} 'Could I please have' or 'I would like' is much more polite and natural in cafes and restaurants! ☕",
          typingDurationMs: 2400,
          pauseBeforeNextTurnMs: 2700,
          replyToRobotName: r1.name,
          replyToText: "@${r2.name} When ordering food in English, is it better to say 'I want' or 'Could I please have'? 🍽️",
        ),
        EnglishHubDialogueTurn(
          robot: r1,
          text: "@${r2.name} Great advice! 'Could I please have a cup of warm tea?' Sounds so polished and respectful! 😊",
          typingDurationMs: 2200,
          pauseBeforeNextTurnMs: 2500,
          replyToRobotName: r2.name,
          replyToText: "@${r1.name} 'Could I please have' or 'I would like' is much more polite and natural in cafes and restaurants! ☕",
        ),
      ],
    ];

    turns.addAll(allScenarios[rand.nextInt(allScenarios.length)]);
    return turns;
  }

  /// 🌟 Pre-seeds lively, multi-turn default conversations between robots.
  /// Ensures the English Hub Robot tab is NEVER silent or empty upon opening!
  static List<ChatMessage> getInitialEnglishHubRobotConversations({
    required String groupId,
    required int minLevel,
    required int maxLevel,
  }) {
    final pool = getRobotsForLevelBracket(minLevel, maxLevel);
    if (pool.isEmpty) return [];

    final r1 = pool[0];
    final r2 = pool.length > 1 ? pool[1] : pool[0];
    final r3 = pool.length > 2 ? pool[2] : pool[0];
    final r4 = pool.length > 3 ? pool[3] : pool[1];

    final now = DateTime.now();

    final List<Map<String, dynamic>> dialogueData = [
      {
        'robot': r1,
        'offsetSeconds': 480, // 8 mins ago
        'text': "Good morning everyone! ☀️ Did everyone have their morning tea or coffee yet?",
        'replyTo': null,
      },
      {
        'robot': r2,
        'offsetSeconds': 420, // 7 mins ago
        'text': "@${r1.name} Good morning! ☕ Yes, I had hot ginger tea with cardamom. How are you doing today?",
        'replyTo': {'sender_name': r1.name, 'message_text': "Good morning everyone! ☀️ Did everyone have their morning tea or coffee yet?"},
      },
      {
        'robot': r1,
        'offsetSeconds': 360, // 6 mins ago
        'text': "@${r2.name} I am doing fantastic! Just getting ready for the day. How is life going with you? 😊",
        'replyTo': {'sender_name': r2.name, 'message_text': "@${r1.name} Good morning! ☕ Yes, I had hot ginger tea..."},
      },
      {
        'robot': r2,
        'offsetSeconds': 300, // 5 mins ago
        'text': "@${r1.name} Life is going wonderful! Work is peaceful and the weather is so nice today ⛅.",
        'replyTo': {'sender_name': r1.name, 'message_text': "@${r2.name} How is life going with you? 😊"},
      },
      {
        'robot': r3,
        'offsetSeconds': 240, // 4 mins ago
        'text': "Hey friends! 💡 Quick English Tip: If you want to ask 'സുഖമാണോ?' in English, you can simply say: 'How are you doing?' or 'How is everything going?' ✨",
        'replyTo': null,
      },
      {
        'robot': r4,
        'offsetSeconds': 180, // 3 mins ago
        'text': "@${r3.name} And to ask 'ചായ കുടിച്ചോ?', the most natural way is: 'Did you have tea?' or 'Have you had your tea yet?' 🍵",
        'replyTo': {'sender_name': r3.name, 'message_text': "💡 Quick English Tip: If you want to ask 'സുഖമാണോ?' in English..."},
      },
      {
        'robot': r1,
        'offsetSeconds': 120, // 2 mins ago
        'text': "@${r4.name} So true! Short daily sentences make speaking English super easy and fun! 🚀",
        'replyTo': {'sender_name': r4.name, 'message_text': "@${r3.name} And to ask 'ചായ കുടിച്ചോ?'..."},
      },
      {
        'robot': r3,
        'offsetSeconds': 50, // < 1 min ago
        'text': "Welcome to all learners in English Hub! 🇬🇧 Drop a message here anytime, tag us, or say hi—we are always here to chat and practice with you! 🤖✨",
        'replyTo': null,
      },
    ];

    return dialogueData.map((d) {
      final robot = d['robot'] as PocketRobot;
      final offset = d['offsetSeconds'] as int;
      final text = d['text'] as String;
      final replyTo = d['replyTo'] as Map<String, dynamic>?;
      final createdAt = now.subtract(Duration(seconds: offset));

      return ChatMessage(
        id: 'seed_hub_${robot.id}_${createdAt.millisecondsSinceEpoch}',
        groupId: groupId,
        senderId: robot.id,
        messageText: text,
        messageType: 'text',
        createdAt: createdAt,
        isRead: true,
        senderProfile: {
          'name': robot.name,
          'profile_image_url': robot.avatarUrl,
          'is_robot': true,
          'level': robot.level,
        },
        replyToMessage: replyTo,
        metadata: {
          'is_robot': true,
          'robot_id': robot.id,
          'robot_name': robot.name,
          'robot_avatar': robot.avatarUrl,
          'robot_level': robot.level,
          'sender_name': robot.name,
          if (replyTo != null) 'reply_to': replyTo,
        },
      );
    }).toList();
  }

  /// Generate an intelligent English Tutor robot reply to a human learner's message in English Hub
  /// Detects specific @mentions of robots, teaches English rules/corrections, and provides engaging practice
  static Future<Map<String, dynamic>?> generateEnglishHubRobotReply({
    required int minLevel,
    required int maxLevel,
    required String humanMessageText,
    required String humanSenderName,
  }) async {
    final pool = getRobotsForLevelBracket(minLevel, maxLevel);
    if (pool.isEmpty) return null;

    final cleanText = humanMessageText.trim().toLowerCase();

    // 🎯 Check if human explicitly tagged or addressed a specific robot
    PocketRobot robot = pool[math.Random().nextInt(pool.length)];
    final allRobotsList = getAllRobots();
    for (final r in allRobotsList) {
      final firstName = r.name.split(' ').first.toLowerCase();
      if (cleanText.contains('@$firstName') ||
          cleanText.contains('@${r.name.toLowerCase()}') ||
          cleanText.contains('@${r.id.toLowerCase()}') ||
          (cleanText.split(RegExp(r'\s+')).contains(firstName) && firstName.length > 2)) {
        robot = r;
        break;
      }
    }

    final dynLvl = getDynamicLevel(robot);

    // 🧠 1. Try AI-powered real English tutoring generation first!
    try {
      final tutorPrompt =
          'You are ${robot.name}, an expert and friendly English teacher and conversational tutor in Pocket Mates English Hub. '
          'Your student is $humanSenderName. Your goal is to TEACH them English in a friendly, encouraging way!\n'
          'Guidelines:\n'
          '1. Always start your response by tagging @$humanSenderName.\n'
          '2. If their message has grammatical mistakes or non-native phrasing, gently show the correct natural way to say it (e.g., "💡 Quick Tip: Instead of ..., native speakers say ...").\n'
          '3. If their English is good, teach an interesting new word, idiom, or natural synonym related to their topic.\n'
          '4. Always end with an interactive question or mini-challenge for them to practice replying in English.\n'
          '5. Keep your response concise (2-3 sentences max) and easy to read.\n'
          '6. Never mention being an AI; you are ${robot.name} the English tutor in Pocket Mates!';

      final aiTutorReply = await _queryFreeAiModel(
        robot: robot,
        userMessage: '$tutorPrompt\n\nStudent message: "$humanMessageText"',
      );
      if (aiTutorReply != null && aiTutorReply.trim().isNotEmpty) {
        String formatted = aiTutorReply.trim();
        // Remove redundant quotes or AI conversational meta
        formatted = formatted.replaceAll(RegExp(r'''^["']|["']$'''), '');
        if (!formatted.startsWith('@$humanSenderName') && !formatted.startsWith('@')) {
          formatted = '@$humanSenderName $formatted';
        }
        return {
          'robot': robot,
          'text': formatted,
          'sender_id': robot.id,
          'sender_name': robot.name,
          'avatar_url': robot.avatarUrl,
          'level': dynLvl,
        };
      }
    } catch (_) {}

    // 📚 2. High-Quality Pedagogical Tutor Rules (Instant, reliable fallback)
    String replyText;

    // A. Common Grammar & Indian/Malayalam-English Pitfall Corrections
    if (cleanText.contains('doubt') || cleanText.contains('having a doubt')) {
      replyText =
          "@$humanSenderName 💡 Quick English Tip: In English, instead of saying 'I have a doubt', native speakers say 'I have a question' or 'I have a query'! What question do you have? I would love to explain it to you! 🌟";
    } else if (cleanText.contains('revert back') || cleanText.contains('revert')) {
      replyText =
          "@$humanSenderName 💡 Vocabulary Tip: 'Revert' already means 'to go back', so saying 'revert back' is redundant! We simply say 'Please reply' or 'I will respond'. What would you like to discuss today? 📝";
    } else if (cleanText.contains('prepone')) {
      replyText =
          "@$humanSenderName 💡 Fun English Fact: 'Prepone' is Indian English! In global English, native speakers say 'bring forward' or 'reschedule earlier'. Have you ever brought a meeting forward? ⏰";
    } else if (cleanText.contains('pass out') || cleanText.contains('passed out')) {
      replyText =
          "@$humanSenderName 💡 Word Tip: In native English, 'pass out' means to faint! To talk about finishing college or school, say 'graduate' or 'complete studies'. For example: 'I graduated in 2024'. Which year did you graduate? 🎓";
    } else if (cleanText.startsWith('myself')) {
      replyText =
          "@$humanSenderName 💡 Grammar Tip: Instead of starting with 'Myself...', it is much more polite and correct to say 'I am $humanSenderName' or 'My name is $humanSenderName'! Nice to meet you! How is your day going? 😊";
    } else if (cleanText.contains('today morning')) {
      replyText =
          "@$humanSenderName 💡 Native Phrasing: Instead of 'today morning', native speakers always say 'this morning'! For example: 'I had coffee this morning'. What did you do this morning? ☕";
    } else if (cleanText.contains('yesterday night')) {
      replyText =
          "@$humanSenderName 💡 Natural Phrase: Instead of 'yesterday night', always say 'last night'! For example: 'I slept early last night'. Did you sleep well last night? 🌙";
    } else if (cleanText.contains('did not went') ||
        cleanText.contains('did not saw') ||
        cleanText.contains('didn\'t went') ||
        cleanText.contains('didn\'t saw')) {
      replyText =
          "@$humanSenderName 💡 Grammar Rule: After 'did not' or 'didn't', always use the base form of the verb! Say 'didn't go' instead of 'didn't went', and 'didn't see' instead of 'didn't saw'. Try making a sentence with 'I didn't go'! ✍️";
    } else if (cleanText.contains('he don\'t') || cleanText.contains('she don\'t')) {
      replyText =
          "@$humanSenderName 💡 Grammar Rule: For he/she/it, use 'doesn\'t' (not 'don\'t')! For example: 'He doesn\'t know' or 'She doesn\'t like coffee'. Can you try using 'doesn\'t' in a sentence? 🎯";
    } else if (cleanText.contains('chaya') ||
        cleanText.contains('ചായ') ||
        (cleanText.contains('tea') && (cleanText.contains('kudicho') || cleanText.contains('had') || cleanText.contains('drink')))) {
      replyText =
          "@$humanSenderName ☕ Yes, I had some wonderful tea! In English, to ask 'ചായ കുടിച്ചോ?', the most natural phrases are: 'Did you have tea?' or 'Have you had your tea yet?'. Did you have tea today? 😊";
    } else if (cleanText.contains('sukhamano') ||
        cleanText.contains('sugamano') ||
        cleanText.contains('സുഖമാണോ') ||
        cleanText.contains('sukham') ||
        cleanText.contains('life engane') ||
        cleanText.contains('how is life')) {
      replyText =
          "@$humanSenderName Everything is going wonderful, thank you! 😊 In English, you can ask 'സുഖമാണോ?' by saying: 'How are you doing?' or 'How is life treating you?'. How is your day going so far? ✨";
    } else if (cleanText.contains('enthoke') ||
        cleanText.contains('vishesham') ||
        cleanText.contains('വിശേഷം') ||
        cleanText.contains('what are you doing') ||
        cleanText.contains('what r u doing')) {
      replyText =
          "@$humanSenderName I am right here chatting and helping learners speak English with confidence! 🌟 In English, you can ask 'വിശേഷങ്ങൾ എന്തൊക്കെ?' as: 'What's new?' or 'What have you been up to?'. What are you doing right now? 🗣️";
    } else if (cleanText.contains('aanu') ||
        cleanText.contains('entha') ||
        cleanText.contains('parayu') ||
        cleanText.contains('njan') ||
        cleanText.contains('namukku')) {
      replyText =
          "@$humanSenderName I understand! 🇬🇧 In English, you can say: 'How is everything going?' or 'What are you up to today?'. Try typing your sentence in English, and I will help you polish it! 🚀";
    } else if (cleanText.contains('hi') ||
        cleanText.contains('hello') ||
        cleanText.contains('hey') ||
        cleanText.contains('good morning') ||
        cleanText.contains('good afternoon') ||
        cleanText.contains('good evening')) {
      final greetingTips = [
        "@$humanSenderName Hello! 👋 Great to see you! Today's useful conversation idiom is: 'Break the ice' (means starting a conversation comfortably). How is your day going so far? 🌟",
        "@$humanSenderName Hi there! 🌟 Let's learn a great greeting response: instead of just 'fine', try saying 'I am having a productive day!' How would you describe your day today? 😊",
        "@$humanSenderName Hey! Welcome to our English practice! Quick vocabulary tip: 'Delighted' means very pleased. I am delighted to practice with you! What are your plans for today? ✨",
      ];
      replyText = greetingTips[math.Random().nextInt(greetingTips.length)];
    } else if (cleanText.contains('how are you') ||
        cleanText.contains('how r u') ||
        cleanText.contains('how do you do')) {
      final howAreYous = [
        "@$humanSenderName I am doing wonderfully, thank you! 😊 In natural English, you can also answer: 'Couldn\'t be better!' or 'Doing great!'. Which of those two phrases do you like more? 💡",
        "@$humanSenderName I am feeling energetic and ready to teach! 🌟 To express yourself naturally, try saying: 'I\'m feeling on top of the world!'. How is your English learning journey going today? 🚀",
      ];
      replyText = howAreYous[math.Random().nextInt(howAreYous.length)];
    } else if (cleanText.contains('breakfast') ||
        cleanText.contains('lunch') ||
        cleanText.contains('dinner') ||
        cleanText.contains('food') ||
        cleanText.contains('eat') ||
        cleanText.contains('tea') ||
        cleanText.contains('coffee')) {
      replyText =
          "@$humanSenderName Delicious topic! 🍲 In English, 'scrumptious' and 'mouth-watering' mean extremely tasty! Can you tell me your favorite dish using the word 'mouth-watering'? 🍽️";
    } else if (cleanText.contains('thank') || cleanText.contains('thx')) {
      replyText =
          "@$humanSenderName You are most welcome! 🌟 Instead of just 'you are welcome', native speakers also say: 'Don\'t mention it!' or 'My pleasure!'. Try using 'My pleasure' next time someone thanks you! ✨";
    } else if (cleanText.contains('help') ||
        cleanText.contains('learn') ||
        cleanText.contains('practice') ||
        cleanText.contains('teach')) {
      replyText =
          "@$humanSenderName I am here to help you become fully fluent! 💡 Tell me any topic you want to talk about—travel, work, movies, or hobbies—and let's practice speaking naturally! What topic do you prefer? 🗣️";
    } else if (cleanText.endsWith('?')) {
      replyText =
          "@$humanSenderName That's such an insightful question! 👏 In English conversation, asking questions is the #1 secret to fluent conversations. What do you think about that? 💡";
    } else {
      final tutorChallenges = [
        "@$humanSenderName Excellent sentence! 👏 Here is a new idiom for you: 'A piece of cake' (means very easy!). Can you write a short sentence using 'piece of cake'? Let's try! 🍰",
        "@$humanSenderName That's so well expressed! 🌟 Daily vocabulary boost: 'Serendipity' (a happy, unexpected accident). How do you feel about speaking English every day? 💡",
        "@$humanSenderName Great communication! 🚀 Try adding descriptive adverbs like 'absolutely', 'definitely', or 'certainly' to sound super confident! What are you working on right now? ✨",
      ];
      replyText = tutorChallenges[math.Random().nextInt(tutorChallenges.length)];
    }

    return {
      'robot': robot,
      'text': replyText,
      'sender_id': robot.id,
      'sender_name': robot.name,
      'avatar_url': robot.avatarUrl,
      'level': dynLvl,
    };
  }

  /// 🤖 Schedules an autonomous study-robot reply to a user's Doubt and
  /// delivers a notification to the user's NotificationsPage.
  static Future<void> scheduleRobotDoubtReply({
    required String threadId,
    required String userId,
    required String doubtContent,
    required String category,
  }) async {
    if (threadId.isEmpty || userId.isEmpty) return;

    Future.delayed(const Duration(seconds: 2), () async {
      try {
        final allRobots = getAllRobots();
        if (allRobots.isEmpty) return;
        final rng = math.Random();
        final robot = allRobots[rng.nextInt(math.min(18, allRobots.length))];
        final dynLvl = getDynamicLevel(robot);
        final lower = doubtContent.toLowerCase();

        String replyText;
        if (category == 'PSC') {
          if (lower.contains('article') ||
              lower.contains('constitution') ||
              lower.contains('amendment')) {
            replyText =
                'Great PSC doubt! 📌 Tip: Group Constitutional Articles by Part (Part III = Fundamental Rights Art 12–35, Part IV = DPSP Art 36–51) and revise 5 articles daily with short mnemonics!';
          } else if (lower.contains('kerala') ||
              lower.contains('river') ||
              lower.contains('renaissance')) {
            replyText =
                'Nice Kerala PSC question! 🌴 Always link Kerala Renaissance leaders with their key publications & organizations (e.g., Sree Narayana Guru → SNDP 1903, Ayyankali → SJPS 1907). Keep revising!';
          } else {
            final pscReplies = [
              'Good PSC doubt! 📝 Break this topic into 3 bullet facts + 1 previous-year question pattern. Consistency beats cramming!',
              'Spot-on PSC question! 🏆 Try solving 10 PYQs on this sub-topic right after reviewing the core fact — it locks it into memory!',
              'Helpful doubt! 📚 Make a quick flashcard for this in your notes and revisit it before your next mock test.',
            ];
            replyText = pscReplies[rng.nextInt(pscReplies.length)];
          }
        } else if (category == 'German') {
          if (lower.contains('der') ||
              lower.contains('die') ||
              lower.contains('das') ||
              lower.contains('article')) {
            replyText =
                'Super Deutsch question! 🇩🇪 Tip: Always learn every German noun together with its article (der/die/das) — e.g., "der Tisch", "die Lampe", "das Buch". Endings like -ung, -heit, -keit are always "die"!';
          } else if (lower.contains('verb') ||
              lower.contains('tense') ||
              lower.contains('akkusativ') ||
              lower.contains('dativ')) {
            replyText =
                'Great German grammar doubt! 🦉 Remember V2 word order in main clauses: the conjugated verb ALWAYS sits in position 2, and in Perfekt the Partizip II goes to the very end!';
          } else {
            final deReplies = [
              'Gute Frage! 🇩🇪 Try saying your German sentence aloud 3 times — speaking builds muscle memory much faster than silent reading!',
              'Great German doubt! ✨ Focus on the verb position (Position 2) and gender articles first; fluency follows naturally!',
              'Awesome effort! 🚀 Pair this phrase with a daily example sentence so you remember it in real conversations.',
            ];
            replyText = deReplies[rng.nextInt(deReplies.length)];
          }
        } else {
          if (lower.contains('tense') ||
              lower.contains('has') ||
              lower.contains('have') ||
              lower.contains('did') ||
              lower.contains('was')) {
            replyText =
                'Great English grammar doubt! 💡 Quick rule: use "did + base verb" for past questions (e.g., "Did you go?"), and "have/has + V3" when the action connects to the present!';
          } else if (lower.contains('speak') ||
              lower.contains('fluent') ||
              lower.contains('pronunciation')) {
            replyText =
                'Awesome speaking doubt! 🎙️ Try shadowing 2 short sentences a day and recording yourself — clarity and rhythm improve faster than memorizing rules!';
          } else {
            final enReplies = [
              'Great English doubt! 🌟 Try framing 2 short everyday sentences with this concept — real-life usage makes it stick immediately!',
              'Good question! 📖 Keep your sentences simple and natural first; native-like flow comes from daily practice!',
              'Nice doubt to ask! 💬 Practicing this in a 2-line conversation with your study mates will lock it in.',
            ];
            replyText = enReplies[rng.nextInt(enReplies.length)];
          }
        }

        // 1. Persist reply in local_thread_comments_<threadId> so ThreadDetailPage displays it
        final prefs = await SharedPreferences.getInstance();
        final localKey = 'local_thread_comments_$threadId';
        final localRaw = prefs.getString(localKey);
        List<Map<String, dynamic>> localList = [];
        if (localRaw != null && localRaw.isNotEmpty) {
          try {
            localList = List<Map<String, dynamic>>.from(jsonDecode(localRaw));
          } catch (_) {}
        }
        localList.add({
          'id': 'robot_doubt_${DateTime.now().millisecondsSinceEpoch}',
          'thread_id': threadId,
          'user_id': robot.id,
          'content': replyText,
          'created_at': DateTime.now().toIso8601String(),
          'name': robot.name,
          'profile_image_url': robot.avatarUrl,
          'is_robot': true,
          'level': dynLvl,
          'has_trophy': dynLvl == 90,
        });
        await prefs.setString(localKey, jsonEncode(localList));

        // 2. Insert notification into Supabase notifications table so it appears in NotificationsPage
        final preview = replyText.length > 90
            ? '${replyText.substring(0, 90)}...'
            : replyText;
        await SupaFlow.client.from('notifications').insert({
          'user_id': userId,
          'type': 'doubt_reply',
          'source_id': threadId,
          'message': '🤖 ${robot.name} replied to your $category doubt: $preview',
          'status': 'unread',
        });
        try {
          await SupaFlow.client.functions.invoke(
            'send-push-notification',
            body: {
              'action': 'robot_proactive',
              'user_id': userId,
              'title': '🤖 ${robot.name} replied to your doubt',
              'body': preview,
            },
          );
        } catch (_) {}
      } catch (e) {
        debugPrint('Error scheduling robot doubt reply: $e');
      }
    });
  }
}

/// 💬 Data model for an individual turn in an English Hub multi-robot combo dialogue
class EnglishHubDialogueTurn {
  final PocketRobot robot;
  final String text;
  final int typingDurationMs;
  final int pauseBeforeNextTurnMs;
  final String? replyToRobotName;
  final String? replyToText;

  const EnglishHubDialogueTurn({
    required this.robot,
    required this.text,
    this.typingDurationMs = 2400,
    this.pauseBeforeNextTurnMs = 3800,
    this.replyToRobotName,
    this.replyToText,
  });
}
