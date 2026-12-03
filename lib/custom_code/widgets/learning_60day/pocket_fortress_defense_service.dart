import 'dart:convert';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import '../avatar/avatar_game_perk.dart';
import 'pocket_world_street_page.dart';
import 'pocket_score_level_engine.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_robot_service.dart';
import 'pocket_defense_question_bank.dart';
import 'daily_vocab_item.dart';
import 'pocket_90day_vocab_curriculum.dart';
import 'pocket_master_curriculum_90.dart';

/// 🎩 President of Pocket World's Official Decree & Anti-Cheat Verdict
class PresidentVerdict {
  final bool isApproved;
  final bool isWarning;
  final bool isBanThreat;
  final String title;
  final String feedback;
  final String sealIcon;

  const PresidentVerdict({
    required this.isApproved,
    required this.isWarning,
    required this.isBanThreat,
    required this.title,
    required this.feedback,
    required this.sealIcon,
  });

  factory PresidentVerdict.approved() => const PresidentVerdict(
        isApproved: true,
        isWarning: false,
        isBanThreat: false,
        title: 'PRESIDENTIAL SEAL OF AUTHENTICITY',
        feedback:
            'Verified authentic English educational question. Approved for World Street defense.',
        sealIcon: '🏅',
      );

  factory PresidentVerdict.warning(String reason) => PresidentVerdict(
        isApproved: false,
        isWarning: true,
        isBanThreat: false,
        title: 'PRESIDENTIAL ADVISORY WARNING',
        feedback: reason,
        sealIcon: '⚠️',
      );

  factory PresidentVerdict.threat(String reason) => PresidentVerdict(
        isApproved: false,
        isWarning: false,
        isBanThreat: true,
        title: 'PRESIDENTIAL CITATION & BAN RISK',
        feedback: reason,
        sealIcon: '🚨',
      );
}

/// 🎮 Defense Game Formats available for House Shields
class DefenseGameFormat {
  static const String mcq = 'mcq';
  static const String wordScramble = 'word_scramble';
  static const String sentenceJigsaw = 'sentence_jigsaw';
  static const String spotError = 'spot_error';
  static const String listeningWhisper = 'listening_whisper';

  static const List<Map<String, String>> allFormats = [
    {
      'id': mcq,
      'title': 'Quiz (MCQ)',
      'icon': '🎯',
      'desc': '4-choice English puzzle',
    },
    {
      'id': wordScramble,
      'title': 'Word Scramble',
      'icon': '🔠',
      'desc': 'Unscramble letters from clue',
    },
    {
      'id': sentenceJigsaw,
      'title': 'Sentence Jigsaw',
      'icon': '🧩',
      'desc': 'Reassemble syntax tiles',
    },
    {
      'id': spotError,
      'title': 'Spot Error',
      'icon': '💣',
      'desc': 'Defuse grammatical error',
    },
    {
      'id': listeningWhisper,
      'title': 'Audio Whisper',
      'icon': '👂',
      'desc': 'Listen to speech & fill blank',
    },
  ];

  static String getTitle(String formatId) {
    final item = allFormats.firstWhere((f) => f['id'] == formatId,
        orElse: () => allFormats.first);
    return item['title']!;
  }

  static String getIcon(String formatId) {
    final item = allFormats.firstWhere((f) => f['id'] == formatId,
        orElse: () => allFormats.first);
    return item['icon']!;
  }
}

/// 🛡️ Model for a Custom House Shield Question
class HouseShieldQuestion {
  final String id;
  final String question;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String
      category; // 'vocab', 'grammar', 'idiom', 'comprehension', 'tense', 'syntax', 'chat', 'negative'
  final String
      trapType; // 'vocab_gate', 'grammar_sentry', 'tense_fortress', 'idiom_maze', 'syntax_wall', etc.
  final String
      gameFormat; // 'sentence_builder', 'spelling_challenge', 'verb_timeline', 'chat_reply', 'negative_sentence', 'spoken_whisper', etc.
  final bool isPresidentApproved;
  final String difficulty; // 'easy', 'normal', 'hard'

  const HouseShieldQuestion({
    required this.id,
    required this.question,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    this.category = 'vocab',
    this.trapType = 'vocab_gate',
    this.gameFormat = 'mcq',
    this.isPresidentApproved = true,
    this.difficulty = 'normal',
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'question': question,
        'options': options,
        'correctIndex': correctIndex,
        'explanation': explanation,
        'category': category,
        'trapType': trapType,
        'gameFormat': gameFormat,
        'isPresidentApproved': isPresidentApproved,
        'difficulty': difficulty,
      };

  factory HouseShieldQuestion.fromJson(Map<String, dynamic> json) =>
      HouseShieldQuestion(
        id: json['id'] ?? '',
        question: json['question'] ?? '',
        options: List<String>.from(json['options'] ?? []),
        correctIndex: json['correctIndex'] ?? 0,
        explanation: json['explanation'] ?? '',
        category: json['category'] ?? 'vocab',
        trapType: json['trapType'] ??
            (json['category'] == 'grammar'
                ? 'grammar_sentry'
                : (json['category'] == 'idiom'
                    ? 'idiom_maze'
                    : (json['category'] == 'tense'
                        ? 'tense_fortress'
                        : (json['category'] == 'syntax'
                            ? 'syntax_wall'
                            : 'vocab_gate')))),
        gameFormat: json['gameFormat'] ?? 'mcq',
        isPresidentApproved: json['isPresidentApproved'] ?? true,
        difficulty: json['difficulty'] ?? 'normal',
      );
}

/// 🛡️ The 5 Configurable English Defense Challenge Templates
class DefenseTrapTemplate {
  final String id;
  final String title;
  final String titleMalayalam;
  final String icon;
  final String description;
  final String category;
  final Color themeColor;

  const DefenseTrapTemplate({
    required this.id,
    required this.title,
    required this.titleMalayalam,
    required this.icon,
    required this.description,
    required this.category,
    required this.themeColor,
  });
}

const List<DefenseTrapTemplate> kDefenseTrapTemplates = [
  DefenseTrapTemplate(
    id: 'vocab_gate',
    title: 'Vocab Gate',
    titleMalayalam: 'Vocabulary Bastion',
    icon: '🎯',
    description: 'Rapid vocabulary, synonyms & antonym definitions challenge.',
    category: 'vocab',
    themeColor: Color(0xFF0284C7),
  ),
  DefenseTrapTemplate(
    id: 'grammar_sentry',
    title: 'Grammar Sentry',
    titleMalayalam: 'Grammar Sentry',
    icon: '💣',
    description: 'Spot tricky grammatical flaws before bombs detonate.',
    category: 'grammar',
    themeColor: Color(0xFFE11D48),
  ),
  DefenseTrapTemplate(
    id: 'tense_fortress',
    title: 'Tense Fortress',
    titleMalayalam: 'Tense Citadel',
    icon: '🏹',
    description: 'Past, present, future and conditional tense precision shots.',
    category: 'tense',
    themeColor: Color(0xFF8B5CF6),
  ),
  DefenseTrapTemplate(
    id: 'idiom_maze',
    title: 'Idiom Maze',
    titleMalayalam: 'Idiom Labyrinth',
    icon: '⚡',
    description: 'Match native colloquial idioms and contextual expressions.',
    category: 'idiom',
    themeColor: Color(0xFFF59E0B),
  ),
  DefenseTrapTemplate(
    id: 'syntax_wall',
    title: 'Sentence Wall',
    titleMalayalam: 'Syntax Bulwark',
    icon: '🧩',
    description: 'Master inverted syntax, word order, and clause links.',
    category: 'syntax',
    themeColor: Color(0xFF10B981),
  ),
  DefenseTrapTemplate(
    id: 'word_scramble',
    title: 'Word Scramble',
    titleMalayalam: 'Rune Scramble',
    icon: '🔠',
    description: 'Word builder and scrambled alphabet anagrams.',
    category: 'vocab',
    themeColor: Color(0xFF6366F1),
  ),
  DefenseTrapTemplate(
    id: 'collocation_ram',
    title: 'Collocation Ram',
    titleMalayalam: 'Phrasal Battering Ram',
    icon: '🔨',
    description: 'Natural English collocations, prepositions & phrasal verbs.',
    category: 'collocation',
    themeColor: Color(0xFFEC4899),
  ),
  DefenseTrapTemplate(
    id: 'riddle_sphinx',
    title: 'Riddle Sphinx',
    titleMalayalam: 'Riddle Sphinx',
    icon: '🔮',
    description:
        'Clever deduction riddles dealing massive mind-breach defense.',
    category: 'riddle',
    themeColor: Color(0xFF14B8A6),
  ),
  DefenseTrapTemplate(
    id: 'phonetic_thunder',
    title: 'Phonetic Thunder',
    titleMalayalam: 'Phonetic Portal',
    icon: '🎙️',
    description: 'IPA syllable stress, pronunciation, and homophone guards.',
    category: 'phonetics',
    themeColor: Color(0xFFFFD700),
  ),
];

/// 🛡️ Active Defender Trap Live State during Attacker Raids
class DefenderShieldTrapData {
  final DefenseTrapTemplate template;
  final List<HouseShieldQuestion> questions;
  int currentHp;
  final int maxHp;

  DefenderShieldTrapData({
    required this.template,
    required this.questions,
    this.currentHp = 100,
    this.maxHp = 100,
  });

  bool get isDestroyed => currentHp <= 0;
  double get hpPercent => (currentHp / maxHp).clamp(0.0, 1.0);
}

/// 🚨 Consistency / Focus Loss Result
class ConsistencyCheckResult {
  final bool didDowngrade;
  final int previousDay;
  final int newDay;
  final String title;
  final String message;
  final String messageMalayalam;

  const ConsistencyCheckResult({
    required this.didDowngrade,
    required this.previousDay,
    required this.newDay,
    required this.title,
    required this.message,
    required this.messageMalayalam,
  });

  factory ConsistencyCheckResult.none() => const ConsistencyCheckResult(
        didDowngrade: false,
        previousDay: 0,
        newDay: 0,
        title: '',
        message: '',
        messageMalayalam: '',
      );
}

/// 🏆 Day 90 Master Card & VIP Fleet Credential
class Day90MasterCardData {
  final String cardId;
  final String title;
  final String rank;
  final String limousineName;
  final String escortSquad;
  final String issuedDate;
  final String presidentSignature;
  final String serialNumber;

  const Day90MasterCardData({
    required this.cardId,
    required this.title,
    required this.rank,
    required this.limousineName,
    required this.escortSquad,
    required this.issuedDate,
    required this.presidentSignature,
    required this.serialNumber,
  });
}

/// 📜 Raid Log Entry (Tracking attackers on user's citadel)
class CitadelRaidLogEntry {
  final String id;
  final String attackerId;
  final String defenderId;
  final String attackerName;
  final String attackerAvatar;
  final String
      attackerWeapon; // ⚔️ Avatar Combat Weapon / Tool (Audio directive: Cannons, Blasters, Shields)
  final DateTime timestamp;
  final bool breached;
  final int coinsLooted;
  final bool ironDomeBlocked;
  final bool isRevenged;

  const CitadelRaidLogEntry({
    required this.id,
    this.attackerId = '',
    this.defenderId = '',
    required this.attackerName,
    required this.attackerAvatar,
    this.attackerWeapon = '💥 Heavy Cannon',
    required this.timestamp,
    required this.breached,
    required this.coinsLooted,
    this.ironDomeBlocked = false,
    this.isRevenged = false,
  });

  Map<String, dynamic> toJson() => {
        'id': id,
        'attackerId': attackerId,
        'defenderId': defenderId,
        'attackerName': attackerName,
        'attackerAvatar': attackerAvatar,
        'attackerWeapon': attackerWeapon,
        'timestamp': timestamp.toIso8601String(),
        'breached': breached,
        'coinsLooted': coinsLooted,
        'ironDomeBlocked': ironDomeBlocked,
        'isRevenged': isRevenged,
      };

  factory CitadelRaidLogEntry.fromJson(Map<String, dynamic> json) =>
      CitadelRaidLogEntry(
        id: json['id'] ?? '',
        attackerId: json['attackerId'] ?? json['attacker_id'] ?? '',
        defenderId: json['defenderId'] ?? json['defender_id'] ?? '',
        attackerName:
            json['attackerName'] ?? json['attacker_name'] ?? 'Rival Raider',
        attackerAvatar:
            json['attackerAvatar'] ?? json['attacker_avatar'] ?? '⚔️',
        attackerWeapon: json['attackerWeapon'] ??
            json['attacker_weapon'] ??
            '💥 Heavy Cannon',
        timestamp: json['timestamp'] != null
            ? DateTime.tryParse(json['timestamp']) ?? DateTime.now()
            : (json['created_at'] != null
                ? DateTime.tryParse(json['created_at']) ?? DateTime.now()
                : DateTime.now()),
        breached: json['breached'] ?? false,
        coinsLooted:
            (json['coinsLooted'] ?? json['coins_looted'] as num?)?.toInt() ?? 0,
        ironDomeBlocked:
            json['ironDomeBlocked'] ?? json['iron_dome_blocked'] ?? false,
        isRevenged: json['isRevenged'] == true || json['is_revenged'] == true,
      );
}

/// 🏰 House Defense & Fortress Status
class HouseDefenseStatus {
  final int currentHp;
  final int maxHp;
  final bool isDamaged;
  final int armyKnightsCount;
  final bool hasIronDome;
  final int ironDomeTier; // 1: Bronze, 2: Silver, 3: Obsidian Core
  final bool hasArmedEscorts; // Dual armed escort bikes/patrols
  final int totalCoins;
  final int
      activityPoints; // ⚡ Fortress Defense Credits (FDC) from voice calls, chats, vibes
  final int lifelinesCount; // 💖 Combat Lifelines for high-level raids
  final bool isBanned;
  final String? banReason;
  final bool isUnderPresidentInspection;
  final bool
      isJailed; // ⛓️ Serving Presidential Jail Sentence for fake defenses
  final int jailDaysRemaining;
  final String? jailReason;
  final String?
      presidentNotice; // 📜 Official warning decree from President of Pocket World
  final List<String> activeShieldTraps; // 1 up to 9 active defense gates
  final AvatarGamePerk? activePerk;

  const HouseDefenseStatus({
    this.currentHp = 100,
    this.maxHp = 100,
    this.isDamaged = false,
    this.armyKnightsCount = 0,
    this.hasIronDome = false,
    this.ironDomeTier = 0,
    this.hasArmedEscorts = false,
    this.totalCoins = 150,
    this.activityPoints = 80,
    this.lifelinesCount = 0,
    this.isBanned = false,
    this.banReason,
    this.isUnderPresidentInspection = false,
    this.isJailed = false,
    this.jailDaysRemaining = 0,
    this.jailReason,
    this.presidentNotice,
    this.activeShieldTraps = const ['vocab_gate'],
    this.activePerk,
  });

  double get hpPercentage => (currentHp / maxHp.toDouble()).clamp(0.0, 1.0);
}

/// 🛡️ Central Pocket Fortress & Defense Management Service
class PocketFortressDefenseService {
  static const int kRaidBreachLootCoins =
      15; // ⚔️ Breaching citadel loots 10-15 PS points (Audio Directive: 15 PS)
  static const String _trapsKey = 'user_custom_defense_traps_v2';
  static const String _activeTrapsKey = 'user_house_active_shield_traps_v2';
  static const String _hpKey = 'user_house_hp';
  static const String _ironDomeKey = 'user_house_iron_dome';
  static const String _armyKey = 'user_house_army_knights';
  static const String _escortsKey = 'user_house_armed_escorts';
  static const String _coinsKey = 'user_pocket_coins';
  static const String _activityPointsKey = 'user_house_activity_points';
  static const String _banKey = 'user_pocket_banned';
  static const String _lastActiveKey = 'user_pocket_last_active_date';
  static const String _day90FleetKey = 'user_pocket_day90_vip_fleet';
  static const String _lifelinesKey = 'user_combat_lifelines_count';
  static const String _raidLogKey = 'user_citadel_raid_logs_v2';
  static const String _targetCooldownKey = 'user_target_attack_cooldown_';
  static const String _presidentNoticeKey = 'user_house_president_notice';
  static const String _jailedKey = 'user_house_is_jailed';
  static const String _jailUntilKey = 'user_house_jail_until';
  static const String _jailReasonKey = 'user_house_jail_reason';
  static const String _isDamagedKey = 'user_house_is_attack_damaged';
  static const String _pointsKey = 'user_house_points_v1';
  static const String _jailedHousesListKey = 'pocket_jailed_houses_list';

  /// 🪙 Unified Pocket Score (Single coherent currency & progression score strictly scoped per user)
  static Future<int> getUnifiedScore(
      [String? uid, bool forceRefresh = false]) async {
    final prefs = await SharedPreferences.getInstance();
    final myId = uid ?? SupaFlow.client.auth.currentUser?.id;
    if (myId == null || myId.isEmpty) {
      return 0;
    }

    // Clean up legacy global shared keys so they never cross-contaminate accounts
    if (prefs.containsKey('user_pocket_coins')) {
      prefs.remove('user_pocket_coins');
    }
    if (prefs.containsKey('user_house_points_v1')) {
      prefs.remove('user_house_points_v1');
    }

    final userScoreKey = 'user_pocket_score_$myId';
    final migrationKey = 'pm_ps_4x_floor_synced_v1_$myId';
    final bool needsUpdateMigration = !(prefs.getBool(migrationKey) ?? false);
    int? userScore = prefs.getInt(userScoreKey);

    if (forceRefresh || userScore == null || userScore == 0 || needsUpdateMigration) {
      int dbLearningDay = 1;
      // Fetch user-specific score & learning_day from Supabase
      try {
        final profile = await SupaFlow.client
            .from('profile')
            .select('pocket_score, xp, learning_points, learning_day, day')
            .eq('user_id', myId)
            .maybeSingle();
        if (profile != null) {
          final ps = (profile['pocket_score'] as num?)?.toInt() ?? 0;
          final xp = (profile['xp'] as num?)?.toInt() ?? 0;
          final lp = (profile['learning_points'] as num?)?.toInt() ?? 0;
          final maxDb = math.max(ps, math.max(xp, lp));
          userScore = math.max(userScore ?? 0, maxDb);
          dbLearningDay = ((profile['learning_day'] ?? profile['day']) as num?)?.toInt() ?? 1;
        }
      } catch (_) {}

      userScore ??= 0;

      // One-time migration on first launch of the updated build:
      // Ensures players who leveled up on the old 500/level build NEVER get downgraded
      // when updating to the new 2,000/level scale!
      if (needsUpdateMigration) {
        final localDay = prefs.getInt('learning_day_$myId') ?? 1;
        final lastDone = prefs.getInt('learning_last_completed_day_$myId') ?? 0;
        final highestDay = math.max(dbLearningDay, math.max(localDay, lastDone > 0 ? lastDone + 1 : 1));
        if (highestDay > 1) {
          final floorScore = PocketScoreLevelEngine.getRequiredScoreForLevel(highestDay);
          if (userScore < floorScore) {
            userScore = floorScore;
            try {
              await SupaFlow.client
                  .from('profile')
                  .update({'pocket_score': userScore})
                  .eq('user_id', myId);
            } catch (_) {}
          }
        }
        await prefs.setBool(migrationKey, true);
      }

      await prefs.setInt(userScoreKey, userScore);
    }

    return userScore;
  }

  /// Update the unified Pocket Score everywhere (Coins, Points, Supabase XP & learning_points)
  static Future<int> setUnifiedScore(int newScore, [String? uid]) async {
    final prefs = await SharedPreferences.getInstance();
    final myId = uid ?? SupaFlow.client.auth.currentUser?.id;
    final score = math.max(0, newScore);

    if (myId != null && myId.isNotEmpty) {
      await prefs.setInt('user_pocket_score_$myId', score);
      await prefs.setInt('learning_points_$myId', score);
      // 📚 Course stage/level is strictly determined by actual course progress (learning_day), NEVER score!
      // Pocket Score is strictly points/coins and does not overwrite learning_day.
      try {
        await SupaFlow.client.from('profile').update({
          'pocket_score': score,
          'learning_points': score,
          'xp': score,
        }).eq('user_id', myId);
        await SupaFlow.client.from('pocket_homes').update({
          'points': score,
          'updated_at': DateTime.now().toIso8601String(),
        }).eq('user_id', myId);
      } catch (_) {}
    }
    return score;
  }

  /// Award training points from interactive drills (e.g. Time Machine, Self-Presentation)
  static Future<int> recordTrainingPoints(int points, [String? uid]) async {
    final currentScore = await getUnifiedScore(uid);
    final newScore = currentScore + points;
    return await setUnifiedScore(newScore, uid);
  }

  /// 🛡️ Unlocked Defense Gates based on Challenge Stage:
  /// Gate 1: Days 1–10 (Up to 10 questions)
  /// Gate 2: Days 11–20 (Up to 20 questions across 2 gates)
  /// ...
  /// Gate 5: Days 41–50 (Up to 50 questions across 5 gates)
  /// Gate 9: Days 81–90 (Up to 90 questions across 9 gates - The Ultimate Citadel!)
  static int getUnlockedGamesCountForStage(int stage) {
    final day = stage.clamp(1, 90);
    return ((day - 1) ~/ 10) + 1;
  }

  /// 📐 Maximum capacity per gate
  static int getQuestionsPerGameForStage(int stage) {
    return 10;
  }

  /// 📐 Total question slots rule: EXACTLY 1 Day/Challenge = 1 Defense Question Slot!
  /// - Day 1: 1 defense question slot
  /// - Day 2: 2 defense question slots
  /// - Day 10: 10 defense question slots
  /// - Day 50: 50 defense question slots
  /// - Day 90: 90 defense question slots
  static int getMaxQuestionsForStage(int stage) {
    return stage.clamp(1, 90);
  }

  /// 💖 Attacker Lifelines / Second Chances for Raiding High-Level Citadels (User Audio Request):
  /// "ഒരു 10 ലെവൽ വരെയുള്ള ആൾക്കാരിൽ ഒരു ക്വസ്റ്റ്യൻ തെറ്റി കഴിഞ്ഞാൽ വൺ മോർ ചാൻസ് കൊടുക്കരുത്.
  ///  ഒരു 28-ന് ശേഷമുള്ള ആൾക്കാർക്കാണ് വൺ മോർ ചാൻസ് ഉള്ളൂ.
  ///  28-ാമത്തെ ലെവലിലുള്ള ആളെ അറ്റാക്ക് ചെയ്യുമ്പോഴാണ് തെറ്റി കഴിഞ്ഞാൽ ഒരു വട്ടം കൂടി ചെയ്യാനുള്ള ഓപ്ഷൻ കൊടുക്കാൻ പറ്റുകയുള്ളൂ."
  ///
  /// - Level 1–27: 0 Second Chances (Strict precision required, no retry on mistake!)
  /// - Level 28–49: 1 Second Chance (Forgiving 1 mistake or timeout)
  /// - Level 50–79: 2 Lifelines
  /// - Level 80–90: 3 Lifelines
  static int getAttackerLifelinesForNeighborDay(int neighborDay) {
    if (neighborDay >= 80) return 3;
    // User Audio Directive: "ഒരു പത്താമത്തെ ലെവലിന് ശേഷം കേറിക്കഴിഞ്ഞുകഴിഞ്ഞാൽ യൂസർ ബിക്ക് ഒരു ചാൻസും കൂടി കൊടുക്കാം. തെറ്റിച്ചു കഴിഞ്ഞാൽ ഒരു ചാൻസും കൂടി കൊടുത്തിട്ട് കറക്റ്റ് ചെയ്യാം."
    if (neighborDay >= 10) return 2;
    return 1;
  }

  /// ⚔️ Raid Opponent Target Level Matchmaking Rule (User Audio Directive):
  /// "Oraale attack cheyyumbol same levelil ulla aalukare attack cheyyaruthu.
  ///  Same levelil ulla aalukare attack cheyyalokke oru 20-nu shesham.
  ///  20-nu munpu higher level aayirikkanam (e.g. Lvl 5 faces Lvl 9 or 10)."
  ///
  /// - Before Level 20 (Days 1–19): Users MUST NOT attack same-level peers.
  ///   They must attack higher-level / tougher citadels (+4 to +5 levels higher)
  ///   e.g. Day 1 -> Day 5, Day 5 -> Day 9, Day 12 -> Day 16, Day 14 -> Day 18.
  ///   This forces rapid English learning and vocabulary application under pressure.
  /// - Level 20+ (Days 20–90): Users have demonstrated proven mastery and can attack
  ///   same-level peers or freely select targets.
  /// ⚔️ Check if the user is high enough level to launch direct attacks
  /// Attack unlocks starting at Level 1 (Malayalam Audio Directive):
  /// "നമ്മൾ അറ്റാക്കിങ് പരിപാടികൾ നേരത്തെ പ്ലാൻ ചെയ്തു വെച്ചത് പറഞ്ഞുകഴിഞ്ഞാൽ നാലാമത്തെ ലെവലിലോട്ട് ഒരു അറ്റാക്ക് ചെയ്യാൻ പറ്റും അങ്ങനെയല്ല ട്ടോ! ഒന്നാമത്തെ ലെവൽ മുതൽ അറ്റാക്ക് ചെയ്യാൻ പറ്റും."
  static bool canUserAttack(int userDay) {
    return userDay >= 1;
  }

  /// ⚔️ Raid Opponent Target Level Matchmaking Rule (User Audio Directive):
  /// "ഫസ്റ്റത്തെ ലെവലിൽ നിൽക്കുന്ന ആൾക്ക് മുതൽ 15-ആമത്തെ ലെവലിലുള്ള യൂസറിനെ വരെ കാണിച്ചു കൊടുക്കുക അറ്റാക്ക് ചെയ്യാൻ.
  ///  ഫസ്റ്റത്തെ ലെവലിലുള്ള ഒരാൾക്ക് അറ്റാക്ക് ചെയ്യാൻ കിട്ടേണ്ടത് ഒരു 15-16 ആ ലെവലിൽ ഉള്ളതായിരിക്കണം...
  ///  രണ്ടാമത്തെ ലെവലിൽ നിൽക്കുന്ന ആൾക്ക് 15-16. മൂന്നാമത്തെ ലെവലിൽ നിൽക്കുന്ന ആൾക്ക്...
  ///  അറ്റാക്ക് ചെയ്യാൻ റോബോട്ട് അല്ലെങ്കിൽ ഹ്യൂമൻ (ഹ്യൂമൻസ് ഇല്ലെങ്കിൽ റോബോട്ടിന്റെ വീടുകൾ കാണിക്കും).
  ///  പത്താമത്തെ ലെവലിൽ നിൽക്കുന്ന ആൾക്കാർക്കാണെങ്കിൽ അറ്റാക്ക് ചെയ്യാൻ കിട്ടുക ഒരു 30-ആം ലെവൽ ഉള്ള ആളുടെ.
  ///  50-ആം ലെവലിൽ നിൽക്കുന്നവർക്ക് 80-90 ലെവലിലുള്ള ആൾക്കാരെ അറ്റാക്ക് ചെയ്യാൻ കൊടുക്കുക."
  /// ⚔️ Raid Opponent Target Level Matchmaking Rule (User Audio Directive):
  /// - Level 1 User: Target Level 5/6 (Beginner-friendly challenge)
  /// - Level 2 User: Target Level 6/7
  /// - Level 3-5 User: Target Level 8-10
  /// - Level 6-10 User: Target Level 15-20
  /// - Level 11-20 User: Target Level 25-40
  /// - Level 21-35 User: Target Level 45-60
  /// - Level 36-50 User: Target Level 70-85
  /// - Level 51+ User: Target Level 85-90
  static int getRecommendedTargetLevel(int userDay) {
    final day = userDay.clamp(1, 90);
    if (day <= 3) {
      // User Audio Directive: Beginners at Day 1-3 attack a minimum Level 12 to 15+ target citadel!
      return 12 + (day % 4); // 12 to 15
    } else if (day <= 6) {
      return 15 + (day % 4); // 15 to 18
    } else if (day <= 10) {
      return 18 + ((day - 6) * 2); // 18 to 26
    } else if (day <= 20) {
      return 26 + ((day - 10) * 1.5).round().clamp(0, 15); // 26 to 41
    } else if (day <= 35) {
      return 42 + ((day - 20) * 1.2).round().clamp(0, 18); // 42 to 60
    } else if (day <= 50) {
      return 62 + ((day - 35) * 1.2).round().clamp(0, 20); // 62 to 80
    } else {
      return math.min(90, 80 + (day % 11)); // 80 to 90
    }
  }

  static int getRaidTargetDay(int userDay) {
    return getRecommendedTargetLevel(userDay);
  }

  /// ⚔️ Get Recommended Rival Target (Searches real human players first, falls back to dynamic AI Robot)
  static Future<PocketNeighbor> getRecommendedRivalTarget({
    required int userDay,
    int? shuffleOffset,
    bool forceRobot = false,
  }) async {
    final baseTargetLevel = getRecommendedTargetLevel(userDay);
    final targetLevel =
        (baseTargetLevel + ((shuffleOffset ?? 0) % 5)).clamp(4, 90);
    final preferRobot =
        forceRobot || (shuffleOffset != null && shuffleOffset.isOdd);

    // 1. Try finding human player near target level (if not forced to robot)
    if (!preferRobot) {
      try {
        final myId = SupaFlow.client.auth.currentUser?.id;
        final res = await SupaFlow.client
            .from('profile')
            .select(
                'user_id, first_name, name, bio, day, learning_day, pocket_score, streak, rank, palette_id, is_pocket_robo')
            .neq('user_id', myId ?? '')
            .gte('learning_day', math.max(1, targetLevel - 2))
            .lte('learning_day', math.min(90, targetLevel + 2))
            .limit(10);

        if (res.isNotEmpty) {
          final list = res.cast<Map<String, dynamic>>();
          list.shuffle();
          for (final p in list) {
            final uid = p['user_id']?.toString();
            if (uid == null || uid.isEmpty) continue;
            // Check if protected locally or in Supabase
            final isProtected = await isUnderPresidentialProtection(uid);
            if (isProtected) continue;

            final rawDay = (p['day'] as num?)?.toInt() ??
                (p['learning_day'] as num?)?.toInt() ??
                targetLevel;
            final score = (p['pocket_score'] as num?)?.toInt() ?? 0;
            final effectiveDay = PocketScoreLevelEngine.calculateEffectiveLevel(
              day: rawDay,
              pocketScore: score,
            );
            return PocketNeighbor(
              id: uid,
              name: p['first_name'] ?? p['name'] ?? 'Citadel Defender',
              day: effectiveDay,
              streak: (p['streak'] as num?)?.toInt() ?? effectiveDay,
              rank: p['rank']?.toString() ?? 'Knight',
              paletteId: p['palette_id']?.toString() ?? 'stone_castle',
              isMe: false,
              hasActiveShield: true,
              statusMessage:
                  p['bio']?.toString() ?? 'Guarded Citadel Lvl $effectiveDay',
              isPocketRobo: false,
              hp: 100,
              maxHp: 100,
            );
          }
        }
      } catch (_) {}
    }

    // 2. Dynamic AI Robot Fortress at target level
    final robot = PocketRobotService.getRobotByLevel(targetLevel);
    final dynamicLevel = PocketRobotService.getDynamicLevel(robot);
    return PocketNeighbor(
      id: robot.id,
      name: robot.name,
      day: dynamicLevel,
      streak: dynamicLevel,
      rank: robot.cefrRank,
      paletteId: robot.housePalette,
      isMe: false,
      hasActiveShield: true,
      statusMessage: robot.bio,
      isPocketRobo: true,
      hp: 100,
      maxHp: 100,
    );
  }

  /// Check whether an attack target is valid for user's level
  static bool isRaidTargetValid(int userDay, int targetDay) {
    if (userDay < 1) return false;
    return true;
  }

  static String getRivalNameForDay(int day) {
    const names = {
      1: 'Novice Duelist Lvl 1',
      2: 'Habit Sentinel Lvl 2',
      3: 'Cathedral Guardian Lvl 3',
      4: 'Town Council Envoy Lvl 4',
      5: 'Citadel Sea Vanguard Lvl 5',
      6: 'Alveron Syndicate Lvl 6',
      7: 'Lysander Academician Lvl 7',
      8: 'Geneva Ethicist Lvl 8',
      9: 'Oxford Dialectician Lvl 9',
      10: 'Hague High Chancellor Lvl 10',
      11: 'Aegean Philosopher Lvl 11',
      12: 'Union Master Rowan Lvl 12',
      13: 'Cambridge Epistemist Lvl 13',
      14: 'Geneva Treaty Envoy Lvl 14',
      15: 'Knight Commander Lvl 15',
      16: 'Highland Warlord Lvl 16',
      17: 'Bastion Tactician Lvl 17',
      18: 'Citadel Archon Lvl 18',
      19: 'Imperial Aegis Lvl 19',
      20: 'Citadel Sovereign Lvl 20',
    };
    return names[day] ?? 'Citadel Guardian Lvl $day';
  }

  static PocketNeighbor generateRivalForUser(int userDay,
      {int userStreak = 1}) {
    final targetDay = getRaidTargetDay(userDay);
    final name = getRivalNameForDay(targetDay);
    final rank = targetDay >= 70
        ? 'Imperial Palace Citadel'
        : (targetDay >= 50
            ? 'High-Level Citadel'
            : (targetDay >= 25
                ? 'Fortified Manor'
                : (targetDay >= 10 ? 'Fortress Keep' : 'Rival House')));
    final palette = targetDay >= 70
        ? 'mirror_glass'
        : (targetDay >= 20
            ? 'royal_gold'
            : (targetDay >= 10 ? 'regal_amethyst' : 'midnight_emerald'));

    return PocketNeighbor(
      id: 'rival_citadel_lvl_$targetDay',
      name: name,
      day: targetDay,
      streak: targetDay + 2,
      rank: rank,
      paletteId: palette,
      statusMessage: userDay < 20
          ? '⚔️ Growth Target! Level $userDay warrior raiding Level $targetDay gates (+${targetDay - userDay} Lvls)!'
          : 'Can your English breach my Level $targetDay defense gates?',
      hasActiveShield: true,
    );
  }

  /// 🤖 Generate Pocket Robo defender when no real neighbor is available in level bracket (Audio 16 directive)
  static PocketNeighbor generatePocketRoboDefender(int targetStage) {
    final roboNames = [
      'Pocket Robo 🤖 Alpha',
      'Pocket Robo 🤖 Titan',
      'Pocket Robo 🤖 Apex',
      'Pocket Robo 🤖 Sentinel',
      'Pocket Robo 🤖 Nexus',
      'Pocket Robo 🤖 Zenith',
    ];
    final name = roboNames[(targetStage + 3) % roboNames.length];
    final palette = targetStage >= 70
        ? 'mirror_glass'
        : (targetStage >= 45
            ? 'cyber_yellow'
            : (targetStage >= 20 ? 'royal_gold' : 'emerald'));

    return PocketNeighbor(
      id: 'pocket_robo_$targetStage',
      name: name,
      day: targetStage,
      streak: targetStage,
      rank: 'Robo Home Guardian (Lvl $targetStage)',
      paletteId: palette,
      isMe: false,
      hasActiveShield: true,
      statusMessage: '🤖 Autonomous AI English Defender ready for battle!',
      isPocketRobo: true,
    );
  }

  /// 🤖 Dynamic Target Matchmaker & Robot Homes Generator
  /// User Audio Directive: "നാലാമത്തെ ലെവലിലുള്ള ആൾക്കാർ ആറാമത്തെ ലെവലിലുള്ള ആൾക്കാരെയാണ് അറ്റാക്ക് ചെയ്യേണ്ടത്...
  /// റാൻഡം ആയിട്ട് സെലക്ട് ചെയ്യാൻ പറ്റണം. അതും ഒറിജിനൽ ആയിരിക്കണം. ഡൈനാമിക് ആയിട്ടാണ് എല്ലാം...
  /// ഇനി ആൾക്കാരൊന്നും ഇല്ല എന്ന് പറഞ്ഞു കഴിഞ്ഞാൽ റോബോട്ട് ഹോമുകൾ ഡിഫോൾട്ട് ആയിട്ട് ഡെവലപ്പ് ചെയ്തു വെക്കണം."
  static List<PocketNeighbor> generateDynamicTargetBracketHomes(int userDay,
      {int count = 6}) {
    final baseTargetStage =
        userDay >= 4 ? userDay + 2 : 5; // Level 4 -> Level 6!
    final palettes = [
      'terracotta',
      'emerald',
      'royal_gold',
      'cyber_yellow',
      'sakura',
      'mirror_glass'
    ];
    final botNames = [
      'Cyber Valkyrie 🛡️',
      'Quantum Knight ⚔️',
      'Apex Sentinel ⚡',
      'Shadow Falcon 🦅',
      'Orator Sovereign 👑',
      'Nova Paladin 🌟',
      'Zenith Guardian 💎',
      'Aegis Commander 🛡️',
    ];

    final List<PocketNeighbor> bots = [];
    for (int i = 0; i < count; i++) {
      final stage = (baseTargetStage + (i % 3) - 1).clamp(2, 90);
      final palette = palettes[(i + stage) % palettes.length];
      final name = '${botNames[i % botNames.length]} #0${i + 1}';
      final rank = stage >= 71
          ? 'Victorian Grandmaster'
          : (stage >= 40
              ? 'Citadel Fortress Keep'
              : (stage >= 20 ? 'Gabled Manor' : 'Country Residence'));

      bots.add(PocketNeighbor(
        id: 'robot_citadel_${stage}_$i',
        name: name,
        day: stage,
        streak: stage + (i * 2),
        rank: rank,
        paletteId: palette,
        isMe: false,
        hasActiveShield: (i % 2 == 0),
        statusMessage:
            '🤖 Autonomous English Fortress (Level $stage). Test your syntax against my gates!',
        isPocketRobo: true,
        hp: 100,
        maxHp: 100,
        isDamaged: false,
      ));
    }
    return bots;
  }

  /// 🤖 Autonomous Robot Defender Score Management & Daily Auto-Recharge (Audio Directive)
  /// "റോബോട്ട്സിനെ അറ്റാക്ക് ചെയ്യാം. അവരുടെ പോക്കറ്റ് സ്കോർ കമ്മി ആവും.
  /// റോബോട്ടുകൾ ഓരോ ദിവസം കൂടുമ്പോഴും അപ്ഡേറ്റ് ആയിക്കൊണ്ടേ ഇരിക്കും. അവര് പിന്നെയും റെഡിയാക്കിയിട്ട് തിരിച്ചു വരും."
  static Future<int> getRobotScore(String robotId, int defaultStage) async {
    final prefs = await SharedPreferences.getInstance();
    final key = 'robot_score_$robotId';
    final lastRechargeKey = 'robot_recharge_date_$robotId';

    final now = DateTime.now();
    final todayStr = '${now.year}-${now.month}-${now.day}';
    final lastRecharge = prefs.getString(lastRechargeKey);

    // Default baseline score for robot at its stage
    final baseScore =
        PocketScoreLevelEngine.getRequiredScoreForLevel(defaultStage) +
            (defaultStage * 20);

    // If day changed, robot automatically recharges / restores its score and strength!
    if (lastRecharge != todayStr) {
      await prefs.setString(lastRechargeKey, todayStr);
      await prefs.setInt(key, baseScore);
      return baseScore;
    }

    return prefs.getInt(key) ?? baseScore;
  }

  static Future<int> deductRobotScore(
      String robotId, int stage, int damagePoints) async {
    final prefs = await SharedPreferences.getInstance();
    final currentScore = await getRobotScore(robotId, stage);
    final newScore = math.max(0, currentScore - damagePoints);
    await prefs.setInt('robot_score_$robotId', newScore);
    return newScore;
  }

  /// 🚨 Inactivity / Consistency Check (Daily Focus Protection)
  /// If user skips a day, stage downgrades (e.g. Day 6 -> Day 5) with a focus warning!
  static Future<ConsistencyCheckResult> checkDailyConsistency(
      int currentDay, int streak) async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final todayStr =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    final lastActiveStr = prefs.getString(_lastActiveKey);

    if (lastActiveStr == null) {
      await prefs.setString(_lastActiveKey, todayStr);
      return ConsistencyCheckResult.none();
    }

    if (lastActiveStr == todayStr) {
      return ConsistencyCheckResult.none();
    }

    try {
      final lastDate = DateTime.parse(lastActiveStr);
      final differenceInDays = DateTime(now.year, now.month, now.day)
          .difference(DateTime(lastDate.year, lastDate.month, lastDate.day))
          .inDays;

      // If missed at least 1 full day (difference >= 2)
      if (differenceInDays >= 2 && currentDay > 1) {
        final downgradedDay = currentDay - 1;
        await prefs.setString(_lastActiveKey, todayStr);

        return ConsistencyCheckResult(
          didDowngrade: true,
          previousDay: currentDay,
          newDay: downgradedDay,
          title: '⚠️ CONSISTENCY DROPPED • FOCUS LOST',
          message:
              'You missed a day of English practice! Your journey was downgraded from Day $currentDay to Day $downgradedDay. Reclaim your focus and practice today!',
          messageMalayalam:
              'Consistency dropped from Day $currentDay to Day $downgradedDay! Practice today to rebuild momentum.',
        );
      }
    } catch (_) {}

    await prefs.setString(_lastActiveKey, todayStr);
    return ConsistencyCheckResult.none();
  }

  /// Record active practice today
  static Future<void> markActiveToday() async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final todayStr =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
    await prefs.setString(_lastActiveKey, todayStr);
  }

  /// 🎩 President of Pocket World AI Question Validator
  static PresidentVerdict validateQuestion(
    String question,
    List<String> options,
    int correctIdx, {
    String gameFormat = 'mcq',
    List<HouseShieldQuestion>? existingQuestions,
    String? currentQuestionId,
  }) {
    final q = question.trim();

    // 1. Language validation: Must be written in English
    final hasNonEnglish = RegExp(r'[\u0D00-\u0D7F]').hasMatch(q) ||
        options.any((o) => RegExp(r'[\u0D00-\u0D7F]').hasMatch(o));
    if (hasNonEnglish) {
      return PresidentVerdict.warning(
        'Defense challenges must be written in English! Non-English text detected. Please formulate both the question and all choices in English.',
      );
    }

    // 2. Anti-duplicate check across all user's armed defense traps
    final normQ = q.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    if (existingQuestions != null && normQ.isNotEmpty) {
      for (final eq in existingQuestions) {
        if (currentQuestionId != null && eq.id == currentQuestionId) continue;
        final normEq = eq.question
            .trim()
            .toLowerCase()
            .replaceAll(RegExp(r'[^a-z0-9]'), '');
        if (normQ == normEq) {
          return PresidentVerdict.threat(
            'Duplicate question detected! Every defense trap must be a unique English challenge. Identical questions violate fair-play and are blocked by Presidential Decree.',
          );
        }
      }
    }

    // 3. Minimum length check
    if (q.length < 5) {
      return PresidentVerdict.threat(
        'Question is too short (${q.length} chars). Please formulate a complete English question or sentence challenge.',
      );
    }

    // 4. Gibberish / keyboard mash detector
    final cleanAlpha = q.replaceAll(RegExp(r'[^a-zA-Z]'), '');
    if (cleanAlpha.length > 8) {
      final repeatingChars = RegExp(r'(.)\1{3,}');
      if (repeatingChars.hasMatch(cleanAlpha)) {
        return PresidentVerdict.threat(
          'Repetitive keyboard mash detected. The President prohibits fake questions designed to exploit house defense.',
        );
      }
    }

    // 4. Format-specific validation
    if (gameFormat == 'word_scramble') {
      if (options.isEmpty || options[0].trim().length < 3) {
        return PresidentVerdict.warning(
          'Word Scramble requires a target word of at least 3 letters in the Answer Word field.',
        );
      }
      final target = options[0].trim();
      if (RegExp(r'[^a-zA-Z]').hasMatch(target)) {
        return PresidentVerdict.warning(
            'Target scramble word must contain only English letters.');
      }
      return PresidentVerdict.approved();
    }

    if (gameFormat == 'sentence_jigsaw') {
      final words = q.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
      if (words.length < 3) {
        return PresidentVerdict.warning(
          'Sentence Jigsaw requires a sentence with at least 3 words to reassemble.',
        );
      }
      return PresidentVerdict.approved();
    }

    if (gameFormat == 'spot_error') {
      if (options.length < 2) {
        return PresidentVerdict.warning(
          'Spot the Error requires dividing the sentence into at least 2 or 4 segments.',
        );
      }
      if (options.any((o) => o.trim().isEmpty)) {
        return PresidentVerdict.warning(
            'All sentence segments must be filled.');
      }
      if (correctIdx < 0 || correctIdx >= options.length) {
        return PresidentVerdict.warning(
            'Select the segment that contains the grammatical error.');
      }
      return PresidentVerdict.approved();
    }

    // 5. Options validation (supports 2 to 4 choices, e.g. True/False or 4-choice MCQ)
    if (options.length < 2) {
      return PresidentVerdict.warning(
          'Every defense question must have at least 2 choices.');
    }

    final trimmedOptions = options.map((e) => e.trim().toLowerCase()).toList();
    final uniqueCount = trimmedOptions.toSet().length;
    if (uniqueCount < trimmedOptions.length) {
      return PresidentVerdict.warning(
          'Duplicate answer options detected. Please write unique, educational answers.');
    }

    // 6. Empty option check
    if (trimmedOptions.any((o) => o.isEmpty)) {
      return PresidentVerdict.warning('Options cannot be empty.');
    }

    // 7. Correct index in range
    if (correctIdx < 0 || correctIdx >= options.length) {
      return PresidentVerdict.warning('Select a valid correct answer option.');
    }

    // Passed Presidential inspection!
    return PresidentVerdict.approved();
  }

  /// Fetch House Status
  static Future<HouseDefenseStatus> getHouseStatus([int stage = 1]) async {
    final prefs = await SharedPreferences.getInstance();
    final hp = prefs.getInt(_hpKey) ?? 100;
    final hasDome = prefs.getBool(_ironDomeKey) ?? false;
    final domeTier = prefs.getInt('${_ironDomeKey}_tier') ?? (hasDome ? 1 : 0);
    final knights = prefs.getInt(_armyKey) ?? 2;
    final hasEscorts = prefs.getBool(_escortsKey) ?? false;
    final coins = await getUnifiedScore();
    final fdc = prefs.getInt(_activityPointsKey) ?? 80;
    final banned = prefs.getBool(_banKey) ?? false;
    final lifelines = prefs.getInt(_lifelinesKey) ?? 1;
    final underInspection = await isUnderPresidentInspection('me');
    final activeTraps = await getActiveShieldTraps(stage);
    final presidentNotice = prefs.getString(_presidentNoticeKey);
    final isJailed = await isHouseJailed('me');
    final jailReason = prefs.getString(_jailReasonKey);
    final jailUntilStr = prefs.getString(_jailUntilKey);
    int jailDays = 0;
    if (jailUntilStr != null) {
      final until = DateTime.tryParse(jailUntilStr);
      if (until != null) {
        jailDays = math.max(0, until.difference(DateTime.now()).inDays + 1);
      }
    }

    // ⚡ Calculate active companion avatar perk buffs
    final perk = AvatarGamePerk.forDay(stage);
    final effectiveHasDome = hasDome || (perk.perkType == PerkType.ironDome);
    final effectiveDomeTier = math.max(
        domeTier, (perk.perkType == PerkType.ironDome ? perk.bonusValue : 0));
    final effectiveKnights =
        knights + (perk.perkType == PerkType.armyKnights ? perk.bonusValue : 0);
    final bonusHp =
        (perk.perkType == PerkType.fortressShield ? perk.bonusValue : 0);
    final effectiveMaxHp = 100 + bonusHp;

    // 🛡️ House is ONLY damaged if another user actually attacked and breached it!
    final isExplicitlyDamaged = prefs.getBool(_isDamagedKey) ?? false;
    final actualHp = isExplicitlyDamaged ? hp : 100;
    final effectiveCurrentHp = math.min(actualHp + bonusHp, effectiveMaxHp);

    return HouseDefenseStatus(
      currentHp: effectiveCurrentHp,
      maxHp: effectiveMaxHp,
      isDamaged: isExplicitlyDamaged && actualHp < 100,
      armyKnightsCount: effectiveKnights,
      hasIronDome: effectiveHasDome,
      ironDomeTier: effectiveDomeTier,
      hasArmedEscorts: hasEscorts,
      totalCoins: coins,
      activityPoints: fdc,
      lifelinesCount: lifelines,
      isBanned: banned,
      banReason: banned
          ? 'Condemned by Presidential Decree: Reported fake English defenses.'
          : null,
      isUnderPresidentInspection: underInspection,
      isJailed: isJailed,
      jailDaysRemaining: jailDays,
      jailReason: jailReason,
      presidentNotice: presidentNotice,
      activeShieldTraps: activeTraps,
      activePerk: perk,
    );
  }

  /// Get active armed shield traps for user (capped by unlocked games count)
  static Future<List<String>> getActiveShieldTraps(int stage) async {
    final prefs = await SharedPreferences.getInstance();
    final unlockedCount = getUnlockedGamesCountForStage(stage);
    final stored = prefs.getStringList(_activeTrapsKey);
    if (stored != null && stored.isNotEmpty) {
      return stored.take(unlockedCount).toList();
    }
    // Default unlocked trap IDs
    final defaultIds =
        kDefenseTrapTemplates.map((t) => t.id).take(unlockedCount).toList();
    return defaultIds;
  }

  /// Save active armed shield traps
  static Future<void> setActiveShieldTraps(List<String> traps) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_activeTrapsKey, traps);
  }

  /// 🛡️ Load all active shield traps and their questions for battle raid
  static Future<List<DefenderShieldTrapData>> loadDefenderActiveShieldTraps(
      int stage,
      {bool isNeighbor = false}) async {
    final activeTrapIds = await getActiveShieldTraps(stage);
    final allCustomQuestions =
        await loadShieldQuestions(stage, isNeighbor: isNeighbor);
    final qPerTrap = getQuestionsPerGameForStage(stage);

    final List<DefenderShieldTrapData> result = [];

    for (final trapId in activeTrapIds) {
      final template = kDefenseTrapTemplates.firstWhere(
        (t) => t.id == trapId,
        orElse: () => kDefenseTrapTemplates[0],
      );

      // Match custom questions by trapType or category
      final matched = allCustomQuestions.where((q) {
        return q.trapType == trapId || q.category == template.category;
      }).toList();

      // Auto-arm with computer-planned defense questions grounded in day's study if slots are not fully armed
      if (matched.length < qPerTrap) {
        final autoQuestions = getComputerPlannedDefenseForDay(stage);
        for (final aq in autoQuestions) {
          if (matched.length >= qPerTrap) break;
          if (!matched.any((m) => m.question == aq.question)) {
            matched.add(aq);
          }
        }
        if (matched.length < qPerTrap) {
          final curated = getCuratedQuestionsForTrap(trapId);
          for (final cq in curated) {
            if (matched.length >= qPerTrap) break;
            if (!matched.any((m) => m.question == cq.question)) {
              matched.add(cq);
            }
          }
        }
      }

      result.add(
        DefenderShieldTrapData(
          template: template,
          questions: matched.take(qPerTrap).toList(),
          currentHp: 100,
          maxHp: 100,
        ),
      );
    }

    return result;
  }

  /// 9 Diverse English Game Datasets for all 9 Defense Challenge Gates
  static List<HouseShieldQuestion> getCuratedQuestionsForTrap(String trapType) {
    switch (trapType) {
      case 'vocab_gate':
        return const [
          HouseShieldQuestion(
            id: 'cur_vg_1',
            question: 'What is the exact synonym for "Ephemeral"?',
            options: [
              'Lasting for a very short time',
              'Permanent & Eternal',
              'Ancient & Heavy',
              'Violent'
            ],
            correctIndex: 0,
            explanation: '"Ephemeral" means lasting for a very short time.',
            category: 'vocab',
            trapType: 'vocab_gate',
          ),
          HouseShieldQuestion(
            id: 'cur_vg_2',
            question: 'What is the direct antonym of "Meticulous"?',
            options: [
              'Careless & Hasty',
              'Precise & Thorough',
              'Cautious',
              'Polite'
            ],
            correctIndex: 0,
            explanation: '"Careless" is the direct opposite of "Meticulous".',
            category: 'vocab',
            trapType: 'vocab_gate',
          ),
          HouseShieldQuestion(
            id: 'cur_vg_3',
            question:
                'Which word describes someone who recovers quickly from hardship?',
            options: ['Resilient', 'Fragile', 'Vulnerable', 'Hesitant'],
            correctIndex: 0,
            explanation:
                '"Resilient" signifies being tough, adaptive, and quick to bounce back.',
            category: 'vocab',
            trapType: 'vocab_gate',
          ),
          HouseShieldQuestion(
            id: 'cur_vg_4',
            question: 'What is the precise meaning of "Pragmatic"?',
            options: [
              'Dealing with matters sensibly and realistically based on practical conditions',
              'Obsessed with wild fantasies',
              'Emotionally fragile',
              'Careless and hasty'
            ],
            correctIndex: 0,
            explanation:
                '"Pragmatic" refers to prioritizing practical, workable results over theoretical ideals.',
            category: 'vocab',
            trapType: 'vocab_gate',
          ),
          HouseShieldQuestion(
            id: 'cur_vg_5',
            question: 'Select the exact definition of "Quintessential":',
            options: [
              'Representing the most perfect or typical example of a quality or class',
              'Second-best alternative',
              'Ancient and deteriorated',
              'Fictional'
            ],
            correctIndex: 0,
            explanation:
                '"Quintessential" means the absolute embodiment or purest model of something.',
            category: 'vocab',
            trapType: 'vocab_gate',
          ),
          HouseShieldQuestion(
            id: 'cur_vg_6',
            question:
                'What does "Sagacious" signify in executive statesmanship?',
            options: [
              'Having keen mental discernment and good judgment; wise',
              'Reckless and impulsive',
              'Weak and indecisive',
              'Hostile'
            ],
            correctIndex: 0,
            explanation:
                '"Sagacious" means acutely insightful and deeply wise.',
            category: 'vocab',
            trapType: 'vocab_gate',
          ),
        ];
      case 'grammar_sentry':
        return const [
          HouseShieldQuestion(
            id: 'cur_gs_1',
            question:
                'Spot the grammatical error: "Neither of the boys were ready for the duel."',
            options: [
              '"were" should be "was"',
              '"Neither" should be "Either"',
              '"boys" should be "boy"',
              'The sentence is already correct'
            ],
            correctIndex: 0,
            explanation: '"Neither of" takes a singular verb ("was").',
            category: 'grammar',
            trapType: 'grammar_sentry',
          ),
          HouseShieldQuestion(
            id: 'cur_gs_2',
            question:
                'Select the correct pronoun: "The general with his knights _____ defending the fortress."',
            options: ['is', 'are', 'were', 'have been'],
            correctIndex: 0,
            explanation:
                'Intervening prepositional phrases do not change singular subject ("The general is").',
            category: 'grammar',
            trapType: 'grammar_sentry',
          ),
          HouseShieldQuestion(
            id: 'cur_gs_3',
            question: 'Choose the correct subjunctive mood formulation:',
            options: [
              'The commander demanded that he be present.',
              'The commander demanded that he was present.',
              'The commander demanded that he is present.',
              'The commander demanded that he been present.'
            ],
            correctIndex: 0,
            explanation:
                'Subjunctive mood takes the base form "be" after verbs of demand.',
            category: 'grammar',
            trapType: 'grammar_sentry',
          ),
          HouseShieldQuestion(
            id: 'cur_gs_4',
            question:
                'Spot the relative pronoun error: "It was the envoy which unified the sovereign delegations."',
            options: [
              '"which" should be "who"',
              '"was" should be "were"',
              '"envoy" should be "envoys"',
              'The sentence is grammatically flawless'
            ],
            correctIndex: 0,
            explanation:
                '"Who" (not "which") must be used to refer to persons.',
            category: 'grammar',
            trapType: 'grammar_sentry',
          ),
          HouseShieldQuestion(
            id: 'cur_gs_5',
            question:
                'Identify the structural parallelism defect: "A true leader excels at clear vision, listening with empathy, and to act decisively."',
            options: [
              '"to act decisively" should be "acting decisively"',
              '"clear vision" should be "to see clearly"',
              '"listening with empathy" should be "listening empathetic"',
              'No error present'
            ],
            correctIndex: 0,
            explanation:
                'Elements in a series must share matching grammatical forms (gerund: "acting decisively").',
            category: 'grammar',
            trapType: 'grammar_sentry',
          ),
        ];
      case 'tense_fortress':
        return const [
          HouseShieldQuestion(
            id: 'cur_tf_1',
            question:
                'Complete the third conditional: "If the attacker _____ earlier, the gate wouldn\'t have fallen."',
            options: ['had arrived', 'arrived', 'would arrive', 'has arrived'],
            correctIndex: 0,
            explanation:
                'Third conditional requires "If + past perfect" with "would have + past participle".',
            category: 'tense',
            trapType: 'tense_fortress',
          ),
          HouseShieldQuestion(
            id: 'cur_tf_2',
            question: 'Identify the future perfect tense:',
            options: [
              'By next week, the clan will have conquered the territory.',
              'By next week, the clan will conquer the territory.',
              'By next week, the clan is conquering the territory.',
              'By next week, the clan would conquer the territory.'
            ],
            correctIndex: 0,
            explanation:
                '"will have conquered" expresses an action completed before a specific future time.',
            category: 'tense',
            trapType: 'tense_fortress',
          ),
          HouseShieldQuestion(
            id: 'cur_tf_3',
            question:
                'Convert to passive voice: "The blacksmith forged the iron gate yesterday."',
            options: [
              'The iron gate was forged by the blacksmith yesterday.',
              'The iron gate had been forged yesterday.',
              'The iron gate is forged by the blacksmith.',
              'The iron gate was forging yesterday.'
            ],
            correctIndex: 0,
            explanation:
                'Simple past passive is "was/were + past participle (forged)".',
            category: 'tense',
            trapType: 'tense_fortress',
          ),
          HouseShieldQuestion(
            id: 'cur_tf_4',
            question:
                'Select the correct Mixed Conditional (Past Action -> Present Reality):',
            options: [
              'If the founders had fortified the citadel walls, we would live in peace today.',
              'If the founders fortified the citadel walls, we will live in peace today.',
              'If the founders had fortified the walls, we would have lived in peace today.',
              'If the founders would have fortified walls, we live in peace today.'
            ],
            correctIndex: 0,
            explanation:
                'Past cause ("had fortified") yielding present state ("would live today") requires a Mixed Conditional.',
            category: 'tense',
            trapType: 'tense_fortress',
          ),
        ];
      case 'idiom_maze':
        return const [
          HouseShieldQuestion(
            id: 'cur_im_1',
            question: 'What does the idiom "Bite the bullet" mean?',
            options: [
              'Face a difficult or painful situation with courage',
              'Eat metal ammunition',
              'Run away from danger',
              'Argue without any proof'
            ],
            correctIndex: 0,
            explanation:
                '"Bite the bullet" means enduring an inevitable grim situation bravely.',
            category: 'idiom',
            trapType: 'idiom_maze',
          ),
          HouseShieldQuestion(
            id: 'cur_im_2',
            question: 'What does "Barking up the wrong tree" mean?',
            options: [
              'Pursuing a mistaken line of thought or course of action',
              'Training hunting dogs in a forest',
              'Cutting down old trees',
              'Shouting loudly in frustration'
            ],
            correctIndex: 0,
            explanation:
                '"Barking up the wrong tree" means following a completely false lead.',
            category: 'idiom',
            trapType: 'idiom_maze',
          ),
        ];
      case 'syntax_wall':
        return const [
          HouseShieldQuestion(
            id: 'cur_sw_1',
            question: 'Select the sentence with correct inverted syntax:',
            options: [
              'Rarely have I seen such an impregnable defense.',
              'Rarely I have seen such an impregnable defense.',
              'I rarely have seen such defense impregnable.',
              'Have I seen rarely such defense.'
            ],
            correctIndex: 0,
            explanation:
                'Negative adverbs like "Rarely" at the start invert auxiliary verb and subject.',
            category: 'syntax',
            trapType: 'syntax_wall',
          ),
          HouseShieldQuestion(
            id: 'cur_sw_2',
            question:
                'Which sentence has the correct correlative conjunction pairing?',
            options: [
              'Not only was the shield shattered, but the treasury was also looted.',
              'Not only was the shield shattered, and the treasury was looted.',
              'Both was the shield shattered, nor the treasury was looted.',
              'Either the shield shattered, but the treasury looted.'
            ],
            correctIndex: 0,
            explanation:
                '"Not only... but also" is the correct correlative conjunction.',
            category: 'syntax',
            trapType: 'syntax_wall',
          ),
          HouseShieldQuestion(
            id: 'cur_sw_3',
            question:
                'Select the sentence with correct Wh-Cleft dramatic focus:',
            options: [
              'What impressed the assembly most was her unwavering integrity.',
              'That impressed the assembly most was her unwavering integrity.',
              'What did impress the assembly was her unwavering integrity that was.',
              'Which impressed the assembly most was her integrity.'
            ],
            correctIndex: 0,
            explanation:
                'A wh-cleft sentence ("What [clause] was [focus]") delivers elegant rhetorical emphasis.',
            category: 'syntax',
            trapType: 'syntax_wall',
          ),
          HouseShieldQuestion(
            id: 'cur_sw_4',
            question: 'Identify the correct Rhetorical Fronting structure:',
            options: [
              'Exhausted though the envoys were, reach a historic consensus they did.',
              'Though exhausted were the envoys, reach a historic consensus they did.',
              'Exhausted though were the envoys, reached a historic consensus they did.',
              'Were the envoys exhausted though, reach consensus they did.'
            ],
            correctIndex: 0,
            explanation:
                'Rhetorical fronting: [Adjective] + though + [Subject] + [Verb], followed by emphatic inversion.',
            category: 'syntax',
            trapType: 'syntax_wall',
          ),
        ];
      case 'whisper_phantom':
        return const [
          HouseShieldQuestion(
            id: 'cur_wp_1',
            question:
                'Fill in the missing spoken connector: "The fortress fell, _______ the defenders fought valiantly."',
            options: ['yet', 'because', 'so', 'despite'],
            correctIndex: 0,
            explanation:
                '"Yet" expresses contrast between two independent clauses.',
            category: 'listening',
            trapType: 'whisper_phantom',
          ),
          HouseShieldQuestion(
            id: 'cur_wp_2',
            question:
                'Which word completes the spoken passage: "He spoke with such _______ that everyone believed him."',
            options: ['conviction', 'confusion', 'hesitation', 'reluctance'],
            correctIndex: 0,
            explanation:
                '"Conviction" means firmly held belief or persuasive certainty.',
            category: 'listening',
            trapType: 'whisper_phantom',
          ),
        ];
      case 'collocation_ram':
        return const [
          HouseShieldQuestion(
            id: 'cur_cr_1',
            question:
                'Complete the collocation: "We must _______ our differences aside and unite."',
            options: ['put', 'drop', 'throw', 'keep'],
            correctIndex: 0,
            explanation:
                'The natural English collocation is "put differences aside".',
            category: 'collocation',
            trapType: 'collocation_ram',
          ),
          HouseShieldQuestion(
            id: 'cur_cr_2',
            question: 'Which verb collocates with "a conclusion"?',
            options: ['draw', 'take', 'do', 'bring'],
            correctIndex: 0,
            explanation:
                'In standard English we "draw a conclusion" (or reach a conclusion).',
            category: 'collocation',
            trapType: 'collocation_ram',
          ),
        ];
      case 'riddle_sphinx':
        return const [
          HouseShieldQuestion(
            id: 'cur_rs_1',
            question:
                'Riddle: "I speak without a mouth and hear without ears. I have no body, but I come alive with wind. What am I?"',
            options: ['An Echo', 'A Cloud', 'A Shadow', 'A River'],
            correctIndex: 0,
            explanation:
                'An echo repeats sound without having physical mouth or ears.',
            category: 'riddle',
            trapType: 'riddle_sphinx',
          ),
          HouseShieldQuestion(
            id: 'cur_rs_2',
            question:
                'Riddle: "The more of this there is in a dark dungeon, the less you can see. What is it?"',
            options: ['Darkness', 'Light', 'Fog', 'Silence'],
            correctIndex: 0,
            explanation: 'The more darkness there is, the less you can see.',
            category: 'riddle',
            trapType: 'riddle_sphinx',
          ),
        ];
      case 'phonetic_thunder':
        return const [
          HouseShieldQuestion(
            id: 'cur_pt_1',
            question:
                'Which word has the primary syllable stress on the second syllable?',
            options: [
              'pho-TOG-ra-phy',
              'PHO-to-graph',
              'COM-fort-a-ble',
              'DI-ction-ar-y'
            ],
            correctIndex: 0,
            explanation:
                '"Photography" stresses the second syllable (pho-TOG-ra-phy).',
            category: 'phonetics',
            trapType: 'phonetic_thunder',
          ),
          HouseShieldQuestion(
            id: 'cur_pt_2',
            question: 'Identify the silent letter in "RECEIPT":',
            options: ['P', 'C', 'T', 'I'],
            correctIndex: 0,
            explanation: 'The letter "P" is silent in "receipt" (/rɪˈsiːt/).',
            category: 'phonetics',
            trapType: 'phonetic_thunder',
          ),
        ];
      default:
        return const [];
    }
  }

  /// 🚗 Check / Unlock Day 90 VIP Fleet & Dual Escort Squad
  static Future<bool> isDay90FleetUnlocked(int currentDay) async {
    if (currentDay >= 90) return true;
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_day90FleetKey) ?? false;
  }

  /// 🏆 Generate Day 90 Master English Victory NFT Card
  static Day90MasterCardData generateDay90MasterCard() {
    final now = DateTime.now();
    final dateStr = '${now.day}/${now.month}/${now.year}';
    final serial =
        'MATE-90-${now.millisecondsSinceEpoch.toString().substring(7)}';

    return Day90MasterCardData(
      cardId: 'DAY90_NFT_SOVEREIGN_PHANTOM',
      title: '👑 SUPREME ENGLISH CONQUEROR',
      rank: 'Level 90 Imperial Citadel Master',
      limousineName: 'Sovereign Phantom VIP Limousine',
      escortSquad: 'Dual Armed Tactical Patrol Escorts (Alpha & Bravo)',
      issuedDate: dateStr,
      presidentSignature: 'President of Pocket World',
      serialNumber: serial,
    );
  }

  /// Enlist Dual Armed Escort Patrol Vehicles/Bikes
  static Future<bool> purchaseArmedEscorts({int coinCost = 120}) async {
    final prefs = await SharedPreferences.getInstance();
    final currentCoins = await getUnifiedScore();
    if (currentCoins < coinCost) return false;

    await setUnifiedScore(currentCoins - coinCost);
    await prefs.setBool(_escortsKey, true);
    await prefs.setBool(_day90FleetKey, true);
    return true;
  }

  /// ⚡ Activity-Powered Defense Credits (FDC)
  /// Earned via Anonymous English Voice Calls, Group Chats, Vibe Posts, and Daily Missions.
  static Future<int> getActivityPoints() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_activityPointsKey) ?? 80;
  }

  /// 🎙️ Record activity and award Fortress Defense Credits (FDC) with optional companion avatar boost
  static Future<int> recordActivityPoints(String activityType,
      {int? stage, int? customPoints}) async {
    final prefs = await SharedPreferences.getInstance();
    int gain = customPoints ?? 10;
    if (customPoints == null) {
      switch (activityType) {
        case 'voice_talk':
          gain = 20; // Anonymous English Voice Calls
          break;
        case 'group_chat':
          gain = 10; // Group English chats
          break;
        case 'vibe_post':
          gain = 15; // English Vibes posting
          break;
        case 'daily_mission':
          gain = 30; // Completing daily challenges
          break;
        default:
          gain = 10;
      }
    }

    // Apply companion avatar FDC boost perk if stage is provided
    if (stage != null && stage > 0) {
      final perk = AvatarGamePerk.forDay(stage);
      if (perk.perkType == PerkType.fdcBoost) {
        gain += perk.bonusValue;
      }
    }

    final current = prefs.getInt(_activityPointsKey) ?? 80;
    final updated = current + gain;
    await prefs.setInt(_activityPointsKey, updated);
    return updated;
  }

  /// Repair Damaged House (Using Coins or Activity Credits)
  static Future<bool> repairHouse(
      {int healAmount = 50,
      int coinCost = 20,
      int fdcCost = 40,
      bool useFdc = false}) async {
    final prefs = await SharedPreferences.getInstance();
    if (useFdc) {
      final currentFdc = prefs.getInt(_activityPointsKey) ?? 80;
      if (currentFdc < fdcCost) return false;
      await prefs.setInt(_activityPointsKey, currentFdc - fdcCost);
    } else {
      final currentCoins = await getUnifiedScore();
      if (currentCoins < coinCost) return false;
      await setUnifiedScore(currentCoins - coinCost);
    }

    final currentHp = prefs.getInt(_hpKey) ?? 100;
    final newHp = math.min(100, currentHp + healAmount);
    await prefs.setInt(_hpKey, newHp);
    if (newHp >= 100) {
      await prefs.setBool(_isDamagedKey, false);
    }

    try {
      final myId = SupaFlow.client.auth.currentUser?.id;
      if (myId != null) {
        await SupaFlow.client.from('pocket_homes').update({
          'hp': newHp,
          'is_damaged': newHp < 100,
          'updated_at': DateTime.now().toIso8601String(),
        }).eq('user_id', myId);
      }
    } catch (_) {}

    return true;
  }

  /// Upgrade / Purchase Iron Dome (Using 50 Coins or 60 FDC from activities)
  /// As specified in audio: Daily mission awards 50 bonus coins, which can be spent in the Store on Iron Dome!
  static Future<bool> purchaseIronDome(
      {int tier = 1,
      int coinCost = 50,
      int fdcCost = 60,
      bool useFdc = false}) async {
    final prefs = await SharedPreferences.getInstance();
    if (useFdc) {
      final currentFdc = prefs.getInt(_activityPointsKey) ?? 80;
      if (currentFdc < fdcCost) return false;
      await prefs.setInt(_activityPointsKey, currentFdc - fdcCost);
    } else {
      final currentCoins = await getUnifiedScore();
      if (currentCoins < coinCost) return false;
      await setUnifiedScore(currentCoins - coinCost);
    }

    await prefs.setBool(_ironDomeKey, true);
    await prefs.setInt('${_ironDomeKey}_tier', tier);
    return true;
  }

  /// Enlist Army Knights (Using Coins or FDC from voice/chat/vibe activities)
  static Future<bool> enlistArmyKnights(
      {int count = 2,
      int coinCost = 40,
      int fdcCost = 35,
      bool useFdc = false}) async {
    final prefs = await SharedPreferences.getInstance();
    if (useFdc) {
      final currentFdc = prefs.getInt(_activityPointsKey) ?? 80;
      if (currentFdc < fdcCost) return false;
      await prefs.setInt(_activityPointsKey, currentFdc - fdcCost);
    } else {
      final currentCoins = await getUnifiedScore();
      if (currentCoins < coinCost) return false;
      await setUnifiedScore(currentCoins - coinCost);
    }

    final currentKnights = prefs.getInt(_armyKey) ?? 0;
    await prefs.setInt(_armyKey, math.min(10, currentKnights + count));
    return true;
  }

  /// 💖 Combat Lifelines (Audio Directive):
  /// Purchased in Store with coins, used during high-level citadel raids (Level 15+).
  static Future<int> getLifelinesCount() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_lifelinesKey) ?? 1;
  }

  static Future<bool> purchaseLifeline({int coinCost = 30}) async {
    final prefs = await SharedPreferences.getInstance();
    final currentCoins = await getUnifiedScore();
    if (currentCoins < coinCost) return false;
    await setUnifiedScore(currentCoins - coinCost);
    final count = prefs.getInt(_lifelinesKey) ?? 1;
    await prefs.setInt(_lifelinesKey, count + 1);
    return true;
  }

  static Future<bool> consumeLifeline() async {
    final prefs = await SharedPreferences.getInstance();
    final count = prefs.getInt(_lifelinesKey) ?? 1;
    if (count <= 0) return false;
    await prefs.setInt(_lifelinesKey, count - 1);
    return true;
  }

  /// ⏳ Target Attack Cooldown / Peace Treaty (Audio Directive):
  /// - 24h Peace Treaty after successful raid
  /// - 6h Cooldown after failed raid attempt (User Audio Directive: "തെറ്റി കഴിഞ്ഞാൽ ഒരു ചാൻസ് കൂടി കൊടുക്കാം. വീണ്ടും തെറ്റിയാൽ 5-6 മണിക്കൂർ കഴിഞ്ഞിട്ടേ പിന്നെ അറ്റാക്ക് ചെയ്യാൻ പറ്റൂ")
  static Future<bool> isTargetInCooldown(String targetId) async {
    final prefs = await SharedPreferences.getInstance();

    // Check failed raid 6-hour cooldown
    final failedExpiry = prefs.getInt('failed_attack_cooldown_$targetId');
    if (failedExpiry != null) {
      if (DateTime.now().millisecondsSinceEpoch < failedExpiry) {
        return true;
      }
    }

    // Check peace treaty after successful raid
    final timeStr = prefs.getString('$_targetCooldownKey$targetId');
    if (timeStr == null) return false;
    final last = DateTime.tryParse(timeStr);
    if (last == null) return false;
    final diff = DateTime.now().difference(last);
    return diff.inHours < 24; // 24h peace treaty
  }

  static Future<int> getCooldownMinutesRemaining(String targetId) async {
    final prefs = await SharedPreferences.getInstance();

    // Check failed raid 6h cooldown
    final failedExpiry = prefs.getInt('failed_attack_cooldown_$targetId');
    if (failedExpiry != null) {
      final diffMs = failedExpiry - DateTime.now().millisecondsSinceEpoch;
      if (diffMs > 0) {
        return (diffMs / (1000 * 60)).ceil();
      }
    }

    // Check 24h peace treaty
    final timeStr = prefs.getString('$_targetCooldownKey$targetId');
    if (timeStr != null) {
      final last = DateTime.tryParse(timeStr);
      if (last != null) {
        final elapsed = DateTime.now().difference(last);
        final remaining = const Duration(hours: 24) - elapsed;
        if (!remaining.isNegative) {
          return remaining.inMinutes;
        }
      }
    }
    return 0;
  }

  static Future<void> recordFailedAttackCooldown(String targetId,
      {int minutes = 30, int? hours}) async {
    final prefs = await SharedPreferences.getInstance();
    final duration =
        hours != null ? Duration(hours: hours) : Duration(minutes: minutes);
    final expiry = DateTime.now().add(duration).millisecondsSinceEpoch;
    await prefs.setInt('failed_attack_cooldown_$targetId', expiry);
  }

  static Future<void> recordTargetAttacked(String targetId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(
        '$_targetCooldownKey$targetId', DateTime.now().toIso8601String());
  }

  /// ⚔️ Unlimited Attacks & Fights Directive
  static const int kDailyMaxAttacks = 999999;

  static String _safeCurrentUserId([String? fallback]) {
    try {
      final authUser = SupaFlow.client.auth.currentUser;
      if (authUser?.id != null) return authUser!.id;
    } catch (_) {}
    return fallback ?? 'me';
  }

  static Future<int> getDailyAttacksUsedToday([String? userId]) async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final uid = _safeCurrentUserId(userId);
    final key = 'daily_raids_count_${uid}_${now.year}_${now.month}_${now.day}';
    return prefs.getInt(key) ?? 0;
  }

  static Future<bool> canLaunchAttackToday([String? userId]) async {
    return true; // Unlimited attacks and fights
  }

  static Future<void> recordAttackLaunchedToday([String? userId]) async {
    final prefs = await SharedPreferences.getInstance();
    final now = DateTime.now();
    final uid = _safeCurrentUserId(userId);
    final key = 'daily_raids_count_${uid}_${now.year}_${now.month}_${now.day}';
    final current = prefs.getInt(key) ?? 0;
    await prefs.setInt(key, current + 1);
  }

  /// 📜 Save Citadel Raid Log & Sync to Supabase
  static Future<void> recordRaidLog(CitadelRaidLogEntry entry) async {
    final prefs = await SharedPreferences.getInstance();
    final existing = await getRecentRaids();
    final updated =
        [entry, ...existing.where((e) => e.id != entry.id)].take(30).toList();
    await prefs.setString(
        _raidLogKey, jsonEncode(updated.map((e) => e.toJson()).toList()));

    try {
      final myId = SupaFlow.client.auth.currentUser?.id;
      final defId =
          entry.defenderId.isNotEmpty ? entry.defenderId : (myId ?? 'me');
      final atkId =
          entry.attackerId.isNotEmpty ? entry.attackerId : (myId ?? 'me');

      await SupaFlow.client.from('citadel_raids').insert({
        'defender_id': defId,
        'attacker_id': atkId,
        'attacker_name': entry.attackerName,
        'attacker_avatar': entry.attackerAvatar,
        'attacker_weapon': entry.attackerWeapon,
        'breached': entry.breached,
        'damage_dealt': entry.breached ? 60 : 0,
        'coins_looted': entry.coinsLooted,
        'bonus_points': 150,
        'iron_dome_blocked': entry.ironDomeBlocked,
        'created_at': entry.timestamp.toIso8601String(),
      });

      // 🔔 Dispatch Notification to Defender's Notification Center
      // (User Audio Directive: "ആപ്പിൽ എന്ത് നടന്നാലും attack, Pocket Talk എല്ലാം നോട്ടിഫിക്കേഷൻ പേജിൽ വരണം. ടാപ്പ് ചെയ്തു കഴിഞ്ഞാൽ ഡീറ്റെയിൽ പേജിലേക്ക് പോകണം.")
      if (defId != atkId && RegExp(r'^[0-9a-fA-F-]{36}$').hasMatch(defId)) {
        final raidMsg = entry.breached
            ? '🚨 CITADEL ALERT: ${entry.attackerName} raided your fortress and stole ${entry.coinsLooted} Pocket Score! Tap to launch Revenge Attack!'
            : '🛡️ CITADEL DEFENSE: ${entry.attackerName} attacked your fortress, but your English Defense Shields held firm (0 score lost)!';
        await SupaFlow.client.from('notifications').insert({
          'user_id': defId,
          'source_id': defId,
          'sender_id':
              RegExp(r'^[0-9a-fA-F-]{36}$').hasMatch(atkId) ? atkId : null,
          'type': 'citadel_raid',
          'message': raidMsg,
          'status': 'unread',
        });
      }
    } catch (e) {
      debugPrint('Supabase raid log sync: $e');
    }
  }

  /// 📜 Mark a Police Crime Desk raid as Revenged (updates local + Supabase)
  static Future<void> markRaidRevenged(String raidId, String attackerId) async {
    final prefs = await SharedPreferences.getInstance();
    final revengedIds =
        (prefs.getStringList('revenged_raid_ids') ?? []).toSet();
    if (raidId.isNotEmpty) revengedIds.add(raidId);
    if (attackerId.isNotEmpty) revengedIds.add('atk_$attackerId');
    await prefs.setStringList('revenged_raid_ids', revengedIds.toList());

    final raw = prefs.getString(_raidLogKey);
    if (raw != null) {
      try {
        final list = (jsonDecode(raw) as List).map((e) {
          final m = Map<String, dynamic>.from(e as Map);
          if (m['id']?.toString() == raidId ||
              (attackerId.isNotEmpty &&
                  (m['attackerId']?.toString() == attackerId ||
                      m['attacker_id']?.toString() == attackerId))) {
            m['isRevenged'] = true;
          }
          return m;
        }).toList();
        await prefs.setString(_raidLogKey, jsonEncode(list));
      } catch (_) {}
    }
  }

  /// 🗑️ Delete a raid entry from Police Crime Desk after revenge is shown
  static Future<void> deleteRaidLog(String raidId, String attackerId) async {
    final prefs = await SharedPreferences.getInstance();
    final deletedIds = (prefs.getStringList('deleted_raid_ids') ?? []).toSet();
    if (raidId.isNotEmpty) deletedIds.add(raidId);
    if (attackerId.isNotEmpty) deletedIds.add('atk_$attackerId');
    await prefs.setStringList('deleted_raid_ids', deletedIds.toList());

    final raw = prefs.getString(_raidLogKey);
    if (raw != null) {
      try {
        final list = (jsonDecode(raw) as List).where((e) {
          final m = Map<String, dynamic>.from(e as Map);
          final idMatch = raidId.isNotEmpty && m['id']?.toString() == raidId;
          final atkMatch = attackerId.isNotEmpty &&
              (m['attackerId']?.toString() == attackerId ||
                  m['attacker_id']?.toString() == attackerId);
          return !idMatch && !atkMatch;
        }).toList();
        await prefs.setString(_raidLogKey, jsonEncode(list));
      } catch (_) {}
    }

    try {
      final myId = SupaFlow.client.auth.currentUser?.id;
      if (myId != null && raidId.isNotEmpty && !raidId.startsWith('msg_atk_')) {
        await SupaFlow.client
            .from('citadel_raids')
            .delete()
            .eq('id', raidId)
            .eq('defender_id', myId);
      } else if (myId != null && attackerId.isNotEmpty) {
        await SupaFlow.client
            .from('citadel_raids')
            .delete()
            .eq('attacker_id', attackerId)
            .eq('defender_id', myId);
      }
    } catch (_) {}
  }

  /// 📜 Retrieve Recent Citadel Raid Logs (Supabase + Local Cache)
  static Future<List<CitadelRaidLogEntry>> getRecentRaids() async {
    final prefs = await SharedPreferences.getInstance();
    final revengedIds =
        (prefs.getStringList('revenged_raid_ids') ?? []).toSet();
    final deletedIds = (prefs.getStringList('deleted_raid_ids') ?? []).toSet();

    // 1. Try Supabase
    try {
      final myId = SupaFlow.client.auth.currentUser?.id;
      if (myId != null) {
        final List<CitadelRaidLogEntry> entries = [];
        try {
          final res = await SupaFlow.client
              .from('citadel_raids')
              .select()
              .eq('defender_id', myId)
              .order('created_at', ascending: false)
              .limit(20);
          if (res.isNotEmpty) {
            entries.addAll(res.map((r) => CitadelRaidLogEntry(
                  id: r['id']?.toString() ?? '',
                  attackerId: r['attacker_id']?.toString() ?? '',
                  defenderId: r['defender_id']?.toString() ?? myId,
                  attackerName: r['attacker_name'] ?? 'Rival Raider',
                  attackerAvatar: r['attacker_avatar'] ?? '⚔️',
                  attackerWeapon: r['attacker_weapon'] ?? '💥 Heavy Cannon',
                  timestamp: r['created_at'] != null
                      ? DateTime.tryParse(r['created_at']) ?? DateTime.now()
                      : DateTime.now(),
                  breached: r['breached'] ?? false,
                  coinsLooted: (r['coins_looted'] as num?)?.toInt() ?? 0,
                  ironDomeBlocked: r['iron_dome_blocked'] ?? false,
                )));
          }
        } catch (e) {
          debugPrint('citadel_raids query: $e');
        }

        // 👮 Fallback / Message Sync: Also pull any incoming attack messages
        // Ensures chat bubble attacks always reflect on the Police Crime Desk
        try {
          final msgRes = await SupaFlow.client
              .from('messages')
              .select('id, sender_id, receiver_id, message_text, metadata, created_at')
              .eq('receiver_id', myId)
              .eq('message_type', 'citadel_attack')
              .order('created_at', ascending: false)
              .limit(10);
          for (final msg in msgRes) {
            final senderId = msg['sender_id']?.toString() ?? '';
            final msgTime = DateTime.tryParse(msg['created_at'] ?? '') ?? DateTime.now();
            final alreadyLogged = entries.any((e) =>
                e.attackerId == senderId &&
                e.timestamp.difference(msgTime).abs().inMinutes < 5);
            if (!alreadyLogged) {
              final meta = (msg['metadata'] is Map) ? msg['metadata'] as Map : {};
              entries.add(CitadelRaidLogEntry(
                id: msg['id']?.toString() ?? 'msg_atk_${msg['created_at']}',
                attackerId: senderId,
                defenderId: myId,
                attackerName: meta['attacker_name']?.toString() ?? 'Rival Raider',
                attackerAvatar: meta['attacker_avatar']?.toString() ?? '⚔️',
                attackerWeapon: meta['weapon']?.toString() ?? '💥 Heavy Cannon',
                timestamp: msgTime,
                breached: true,
                coinsLooted: (meta['coins_looted'] as num?)?.toInt() ?? 15,
                ironDomeBlocked: false,
              ));
            }
          }
        } catch (e) {
          debugPrint('messages attack sync: $e');
        }

        if (entries.isNotEmpty) {
          final filteredEntries = entries
              .where((e) =>
                  !deletedIds.contains(e.id) &&
                  !deletedIds.contains('atk_${e.attackerId}'))
              .map((e) {
                final rev = e.isRevenged ||
                    revengedIds.contains(e.id) ||
                    revengedIds.contains('atk_${e.attackerId}');
                if (!rev || e.isRevenged) return e;
                return CitadelRaidLogEntry(
                  id: e.id,
                  attackerId: e.attackerId,
                  defenderId: e.defenderId,
                  attackerName: e.attackerName,
                  attackerAvatar: e.attackerAvatar,
                  attackerWeapon: e.attackerWeapon,
                  timestamp: e.timestamp,
                  breached: e.breached,
                  coinsLooted: e.coinsLooted,
                  ironDomeBlocked: e.ironDomeBlocked,
                  isRevenged: true,
                );
              })
              .toList();
          filteredEntries.sort((a, b) => b.timestamp.compareTo(a.timestamp));
          await prefs.setString(_raidLogKey,
              jsonEncode(filteredEntries.map((e) => e.toJson()).toList()));
          return filteredEntries;
        }
      }
    } catch (_) {}

    // 2. Local cache
    final raw = prefs.getString(_raidLogKey);
    if (raw != null && raw.isNotEmpty) {
      try {
        final list = (jsonDecode(raw) as List)
            .map((e) => CitadelRaidLogEntry.fromJson(e))
            .where((e) =>
                !deletedIds.contains(e.id) &&
                !deletedIds.contains('atk_${e.attackerId}'))
            .toList();
        if (list.isNotEmpty) return list;
      } catch (_) {}
    }

    // No dummy seed data per user directive: "സൂപ്പർബേസ് ആയിട്ട് ബാക്ക് എൻഡ് വേണം, ഡമ്മി പറ്റൂല്ല"
    return [];
  }

  /// 💥 Process House Breach after attacker victory
  /// User Audio Rule:
  /// - If defender has active Iron Dome: breach absorbed completely! (0 HP loss, 0 coins looted, dome consumed)
  /// - Else: Breached! Deals 60 HP damage, loots exactly 45 coins from vault.
  static Future<Map<String, dynamic>> processRaidBreach({
    required String defenderHouseId,
    String attackerId = '',
    int damageHp = 60,
    String attackerName = 'Rival Raider',
    String attackerAvatar = '⚔️',
    String attackerWeapon = '💥 Heavy Cannon',
    bool defenderHasIronDome = false,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final currentHp = prefs.getInt(_hpKey) ?? 100;
    final currentCoins = await getUnifiedScore();
    final isSelfDefender = defenderHouseId == 'me';
    final hasDome = isSelfDefender
        ? (prefs.getBool(_ironDomeKey) ?? false)
        : defenderHasIronDome;

    if (hasDome) {
      if (isSelfDefender) {
        await prefs.setBool(_ironDomeKey, false);
        await prefs.setInt('${_ironDomeKey}_tier', 0);
      }

      final entry = CitadelRaidLogEntry(
        id: 'raid_${DateTime.now().millisecondsSinceEpoch}',
        attackerId: attackerId,
        defenderId: defenderHouseId,
        attackerName: attackerName,
        attackerAvatar: attackerAvatar,
        attackerWeapon: attackerWeapon,
        timestamp: DateTime.now(),
        breached: false,
        coinsLooted: 0,
        ironDomeBlocked: true,
      );
      await recordRaidLog(entry);

      return {
        'damageDealt': 0,
        'remainingHp': currentHp,
        'lootedCoins': 0,
        'ironDomeBlocked': true,
        'isRubbled': false,
      };
    }

    // Breached: Loot exactly 45 coins (or more depending on stage)
    const lootedCoins = kRaidBreachLootCoins;
    final newHp = math.max(0, currentHp - damageHp);
    final remainingCoins = math.max(0, currentCoins - lootedCoins);

    bool isLevelDowngraded = false;
    int defenderPreviousLevel = 1;
    int defenderNewLevel = 1;

    if (isSelfDefender) {
      final myId = SupaFlow.client.auth.currentUser?.id;
      defenderPreviousLevel = prefs.getInt('learning_day_$myId') ?? 1;
      await prefs.setInt(_hpKey, newHp);
      await prefs.setBool(_isDamagedKey, true);
      await setUnifiedScore(remainingCoins);

      defenderNewLevel = defenderPreviousLevel;
      try {
        await SupaFlow.client.from('pocket_homes').update({
          'points': remainingCoins,
          'hp': newHp,
          'is_damaged': true,
        }).eq('user_id', myId!);
      } catch (_) {}
    } else {
      // Attacking another user's house - update defender in Supabase pocket_homes & profile!
      if (defenderHouseId.isNotEmpty &&
          !defenderHouseId.startsWith('pocket_robo') &&
          !defenderHouseId.startsWith('rival_citadel')) {
        try {
          final target = await SupaFlow.client
              .from('pocket_homes')
              .select('hp, points, stage')
              .eq('user_id', defenderHouseId)
              .maybeSingle();
          final targetHp = (target?['hp'] as num?)?.toInt() ?? 100;
          final targetPoints = (target?['points'] as num?)?.toInt() ?? 0;
          defenderPreviousLevel = (target?['stage'] as num?)?.toInt() ?? 1;

          final updatedHp = math.max(0, targetHp - damageHp);
          final updatedPoints = math.max(0, targetPoints - lootedCoins);

          defenderNewLevel =
              PocketScoreLevelEngine.getLevelFromScore(updatedPoints);
          if (defenderNewLevel < defenderPreviousLevel) {
            isLevelDowngraded = true;
          }

          await SupaFlow.client.from('pocket_homes').update({
            'hp': updatedHp,
            'points': updatedPoints,
            'stage':
                isLevelDowngraded ? defenderNewLevel : defenderPreviousLevel,
            'is_damaged': true,
            'last_attacked_at': DateTime.now().toIso8601String(),
            'last_attacker_name': attackerName,
            'updated_at': DateTime.now().toIso8601String(),
          }).eq('user_id', defenderHouseId);

          await SupaFlow.client.from('profile').update({
            'learning_points': updatedPoints,
            'xp': updatedPoints,
            'pocket_score': updatedPoints,
          }).eq('user_id', defenderHouseId);
        } catch (e) {
          debugPrint('Error syncing defender damage to Supabase: $e');
        }
      } else if (defenderHouseId.startsWith('pocket_robo') ||
          defenderHouseId.startsWith('robot_')) {
        // Robot Defender: Deduct robot score & check downgrade
        final robotBaseStage =
            int.tryParse(defenderHouseId.replaceAll(RegExp(r'[^0-9]'), '')) ??
                5;
        defenderPreviousLevel = robotBaseStage;
        final newRobotScore = await deductRobotScore(
            defenderHouseId, robotBaseStage, lootedCoins);
        defenderNewLevel =
            PocketScoreLevelEngine.getLevelFromScore(newRobotScore);
        if (defenderNewLevel < defenderPreviousLevel) {
          isLevelDowngraded = true;
        }
      }
    }

    final entry = CitadelRaidLogEntry(
      id: 'raid_${DateTime.now().millisecondsSinceEpoch}',
      attackerId: attackerId,
      defenderId: defenderHouseId,
      attackerName: attackerName,
      attackerAvatar: attackerAvatar,
      attackerWeapon: attackerWeapon,
      timestamp: DateTime.now(),
      breached: true,
      coinsLooted: lootedCoins,
      ironDomeBlocked: false,
    );
    await recordRaidLog(entry);

    // 👮‍♂️ Place breached house under 48-Hour Presidential Police Protection (Audio 16 directive)
    await placeUnderPresidentialProtection(defenderHouseId);

    return {
      'damageDealt': damageHp,
      'remainingHp': newHp,
      'lootedCoins': lootedCoins,
      'ironDomeBlocked': false,
      'isRubbled': newHp <= 0,
      'underPresidentialProtection': true,
      'protectionHours': kPresidentialProtectionHours,
      'isLevelDowngraded': isLevelDowngraded,
      'previousLevel': defenderPreviousLevel,
      'newLevel': defenderNewLevel,
    };
  }

  // ============================================================
  // 👮‍♂️ 6-HOUR POLICE PROTECTION SYSTEM (Audio Directive)
  // "24 മണിക്കൂർ അല്ല, ഒരു ആറോ ഏഴോ മണിക്കൂറാണ് പോലീസ് പ്രൊട്ടക്ഷൻ കൊടുക്കുക...
  // അതേ യൂസറെ രണ്ടാമത് അറ്റാക്ക് ചെയ്യാൻ പറ്റില്ല 6 മണിക്കൂർ കഴിയാതെ..."
  // ============================================================
  static const String _presidentialProtectionPrefix = 'pocket_pres_protection_';
  static const int kPresidentialProtectionHours = 6;

  /// Place a breached house under 6-hour Police Protection
  static Future<void> placeUnderPresidentialProtection(
    String houseId, {
    int hours = kPresidentialProtectionHours,
  }) async {
    // Robots NEVER get Presidential Protection (User Audio Directive: "പക്ഷെ റോബോട്ടുകൾക്ക് പ്രസിഡൻഷ്യൽ പ്രൊട്ടക്ഷൻ ഇല്ല")
    if (houseId.startsWith('pocket_robo') ||
        houseId.startsWith('kid_bot_') ||
        houseId.startsWith('rival_citadel') ||
        PocketRobotService.isRobotId(houseId)) {
      return;
    }
    final prefs = await SharedPreferences.getInstance();
    final expiryTime = DateTime.now().add(Duration(hours: hours));
    await prefs.setInt('$_presidentialProtectionPrefix$houseId',
        expiryTime.millisecondsSinceEpoch);

    try {
      await SupaFlow.client.from('pocket_homes').upsert({
        'user_id': houseId,
        'last_attacked_at': DateTime.now().toIso8601String(),
        'is_damaged': true,
        'updated_at': DateTime.now().toIso8601String(),
      }, onConflict: 'user_id');
    } catch (_) {
      try {
        await SupaFlow.client.from('pocket_homes').update({
          'last_attacked_at': DateTime.now().toIso8601String(),
          'is_damaged': true,
          'updated_at': DateTime.now().toIso8601String(),
        }).or('user_id.eq.$houseId,id.eq.$houseId');
      } catch (_) {}
    }
  }

  /// Check if house is actively guarded by Presidential Police
  static Future<bool> isUnderPresidentialProtection(String houseId) async {
    // Robots NEVER have Presidential Protection (User Audio Directive: "പക്ഷെ റോബോട്ടുകൾക്ക് പ്രസിഡൻഷ്യൽ പ്രൊട്ടക്ഷൻ ഇല്ല")
    if (houseId.isEmpty ||
        houseId.startsWith('pocket_robo') ||
        houseId.startsWith('kid_bot_') ||
        houseId.startsWith('rival_citadel') ||
        PocketRobotService.isRobotId(houseId)) {
      return false;
    }

    final prefs = await SharedPreferences.getInstance();
    final expiry = prefs.getInt('$_presidentialProtectionPrefix$houseId');
    if (expiry != null && DateTime.now().millisecondsSinceEpoch < expiry) {
      return true;
    }

    // Check remote Supabase pocket_homes last_attacked_at and is_damaged
    try {
      final res = await SupaFlow.client
          .from('pocket_homes')
          .select('last_attacked_at, is_damaged, updated_at')
          .or('user_id.eq.$houseId,id.eq.$houseId')
          .maybeSingle();
      if (res != null) {
        if (res['last_attacked_at'] != null) {
          final lastAtk = DateTime.tryParse(res['last_attacked_at'].toString());
          if (lastAtk != null) {
            final diff = DateTime.now().difference(lastAtk);
            if (diff.inHours < kPresidentialProtectionHours && diff.inSeconds >= 0) {
              final remainingMs = ((kPresidentialProtectionHours * 3600) - diff.inSeconds) * 1000;
              await prefs.setInt('$_presidentialProtectionPrefix$houseId',
                  DateTime.now().millisecondsSinceEpoch + remainingMs);
              return true;
            }
          }
        }
        if (res['is_damaged'] == true && res['updated_at'] != null) {
          final upd = DateTime.tryParse(res['updated_at'].toString());
          if (upd != null) {
            final diff = DateTime.now().difference(upd);
            if (diff.inHours < kPresidentialProtectionHours && diff.inSeconds >= 0) {
              final remainingMs = ((kPresidentialProtectionHours * 3600) - diff.inSeconds) * 1000;
              await prefs.setInt('$_presidentialProtectionPrefix$houseId',
                  DateTime.now().millisecondsSinceEpoch + remainingMs);
              return true;
            }
          }
        }
      }
    } catch (_) {}

    return false;
  }

  /// Get minutes remaining in 24-hour Presidential Police Protection
  static Future<int> getPresidentialProtectionMinutesRemaining(
      String houseId) async {
    final seconds = await getPresidentialProtectionSecondsRemaining(houseId);
    return seconds > 0 ? (seconds / 60).ceil() : 0;
  }

  /// Get seconds remaining in 24-hour Presidential Police Protection
  static Future<int> getPresidentialProtectionSecondsRemaining(
      String houseId) async {
    final prefs = await SharedPreferences.getInstance();
    final expiry = prefs.getInt('$_presidentialProtectionPrefix$houseId');
    if (expiry != null) {
      final diff = expiry - DateTime.now().millisecondsSinceEpoch;
      if (diff > 0) return (diff / 1000).ceil();
    }

    // Check remote Supabase pocket_homes last_attacked_at & is_damaged
    try {
      final res = await SupaFlow.client
          .from('pocket_homes')
          .select('last_attacked_at, is_damaged, updated_at')
          .or('user_id.eq.$houseId,id.eq.$houseId')
          .maybeSingle();
      if (res != null) {
        DateTime? atkTime;
        if (res['last_attacked_at'] != null) {
          atkTime = DateTime.tryParse(res['last_attacked_at'].toString());
        } else if (res['is_damaged'] == true && res['updated_at'] != null) {
          atkTime = DateTime.tryParse(res['updated_at'].toString());
        }
        if (atkTime != null) {
          final diff = DateTime.now().difference(atkTime);
          final remainingSeconds =
              (kPresidentialProtectionHours * 3600) - diff.inSeconds;
          if (remainingSeconds > 0) {
            await prefs.setInt('$_presidentialProtectionPrefix$houseId',
                DateTime.now().millisecondsSinceEpoch + (remainingSeconds * 1000));
            return remainingSeconds;
          }
        }
      }
    } catch (_) {}
    return 0;
  }

  /// Lift protection early when house is repaired/rebuilt
  static Future<void> liftPresidentialProtection(String houseId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('$_presidentialProtectionPrefix$houseId');
  }

  /// Get list of house IDs currently under active Presidential Police Protection
  static Future<List<String>> getProtectedHouseIds() async {
    final prefs = await SharedPreferences.getInstance();
    final keys = prefs.getKeys();
    final protectedIds = <String>[];
    final now = DateTime.now().millisecondsSinceEpoch;
    for (final key in keys) {
      if (key.startsWith(_presidentialProtectionPrefix)) {
        final expiry = prefs.getInt(key) ?? 0;
        if (now < expiry) {
          protectedIds.add(key.replaceFirst(_presidentialProtectionPrefix, ''));
        }
      }
    }
    return protectedIds;
  }

  /// 🤖 Pocket Robo Matchmaker Profile Generator (Audio 16 directive)
  static Map<String, dynamic> generatePocketRoboProfile(int targetDay) {
    final roboNames = [
      'Pocket Robo 🤖 Alpha',
      'Pocket Robo 🤖 Titan',
      'Pocket Robo 🤖 Apex',
      'Pocket Robo 🤖 Sentinel',
      'Pocket Robo 🤖 Nexus',
      'Pocket Robo 🤖 Zenith',
    ];
    final name = roboNames[(targetDay + 3) % roboNames.length];
    return {
      'id': 'pocket_robo_$targetDay',
      'name': name,
      'day': targetDay,
      'streak': targetDay,
      'rank': 'Robo Home Guardian (Lvl $targetDay)',
      'isPocketRobo': true,
      'statusMessage': '🤖 Autonomous AI English Defender ready for battle!',
    };
  }

  /// Apply damage after a raid
  static Future<void> applyRaidDamage(int damage) async {
    final prefs = await SharedPreferences.getInstance();
    final currentHp = prefs.getInt(_hpKey) ?? 100;
    final newHp = math.max(0, currentHp - damage);
    await prefs.setInt(_hpKey, newHp);
  }

  /// Award coins after a successful raid
  static Future<void> awardRaidLoot(int coins) async {
    final currentCoins = await getUnifiedScore();
    await setUnifiedScore(currentCoins + coins);
  }

  /// Load custom shield questions
  /// Note: As per user specification, we DO NOT pre-fill fake questions for the player.
  /// The player is solely responsible for crafting their own defense questions!
  /// For neighbor raids, curated questions are provided as fallback if empty.
  static Future<List<HouseShieldQuestion>> loadShieldQuestions(
    int stage, {
    bool isNeighbor = false,
    String? targetUserId,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_trapsKey);

    // For user's own house: only completed days unlock defense slots
    // (e.g. playing Day 3 = 2 completed days -> 2 defense slots)
    int effectiveStage = stage;
    if (!isNeighbor) {
      final uid = SupaFlow.client.auth.currentUser?.id;
      final lastCompleted = (uid != null
              ? prefs.getInt('learning_last_completed_day_$uid')
              : null) ??
          prefs.getInt('learning_last_completed_day') ??
          (stage - 1);
      effectiveStage = lastCompleted >= stage ? stage : math.max(1, stage - 1);
    }
    final maxAllowed = getMaxQuestionsForStage(effectiveStage);

    if (!isNeighbor && raw != null) {
      try {
        final list = (jsonDecode(raw) as List)
            .map((e) => HouseShieldQuestion.fromJson(e))
            .toList();
        if (list.isNotEmpty) {
          return list.take(maxAllowed).toList();
        }
      } catch (_) {}
    }

    // Attempt to load from Supabase profile for either targetUserId or current user
    try {
      final queryId = targetUserId ??
          (isNeighbor ? null : SupaFlow.client.auth.currentUser?.id);
      if (queryId != null &&
          !queryId.startsWith('pocket_robo') &&
          !queryId.startsWith('kid_bot_') &&
          queryId != 'pocket_president') {
        final profileData = await SupaFlow.client
            .from('profile')
            .select('house_shield_questions')
            .eq('user_id', queryId)
            .maybeSingle();
        if (profileData != null &&
            profileData['house_shield_questions'] != null) {
          final listRaw = profileData['house_shield_questions'] as List;
          final sbList = listRaw
              .map((e) =>
                  HouseShieldQuestion.fromJson(Map<String, dynamic>.from(e)))
              .toList();
          if (sbList.isNotEmpty) {
            if (!isNeighbor) {
              await prefs.setString(_trapsKey,
                  jsonEncode(sbList.map((q) => q.toJson()).toList()));
            }
            return sbList.take(maxAllowed).toList();
          }
        }
      }
    } catch (_) {}

    if (!isNeighbor) {
      // User house has no custom defense yet: Auto-plan curriculum questions for this house!
      return getComputerPlannedDefenseForDay(stage).take(maxAllowed).toList();
    }

    // Default curated questions for neighbor houses
    final autoQuestions = getComputerPlannedDefenseForDay(stage);
    if (autoQuestions.isNotEmpty) {
      return autoQuestions.take(maxAllowed).toList();
    }
    return _getDefaultQuestions(maxAllowed);
  }

  /// 🛡️ Computer-Planned Default 4-Question Defense for Any House (1 to 90)
  /// User Audio Directive:
  /// "ഇനി അഥവാ ഡിഫൻസ് അവർക്ക് എഡിറ്റ് ചെയ്യാണ്ട ലെവൽ ഇല്ലാന്നുണ്ടെങ്കിൽ
  ///  കമ്പ്യൂട്ടർ തന്നെ പ്ലാൻ ചെയ്തു വെക്കണം ട്ടോ... നമ്മൾ തന്നെ പ്ലാൻ ചെയ്തു വെക്കണം.
  ///  ഒരു നാലെണ്ണം ഓൾറെഡി സജഷൻ ആയിട്ട് സെറ്റാക്കി വെക്കണം ക്വസ്റ്റ്യൻസുകൾ...
  ///  അവർക്ക് കിട്ടിയില്ല എന്നുണ്ടെങ്കിൽ ആ ക്വസ്റ്റ്യൻസ് അവർക്ക് ഇട്ടിട്ട് ഡിഫൻസ് സിസ്റ്റം ബിൽഡ് ചെയ്യാൻ പറ്റും..."
  static List<HouseShieldQuestion> getComputerPlannedDefenseForDay(int day) {
    final effectiveDay = day.clamp(1, 90);
    final masterDay = PocketMasterCurriculum90.getDay(effectiveDay);
    final vocabList = Pocket90DayVocabCurriculum.getVocabForDay(effectiveDay);
    final v1 = vocabList.isNotEmpty
        ? vocabList[0]
        : const DailyVocabItem(
            word: 'Master',
            partOfSpeech: 'verb',
            definition: 'To become skilled in',
            malayalamMeaning: 'നൈപുണ്യം നേടുക',
            exampleSentence: 'Master English every day.',
            phonetic: '/ˈmɑː.stər/',
          );

    final List<HouseShieldQuestion> questions = [];

    // Q1: Vocabulary Meaning from Day's Lesson
    final q1Challenge = PocketDefenseQuestionBank.getDayLessonChallenge(
        effectiveDay,
        gateId: 'vocab_gate');
    questions.add(
      HouseShieldQuestion(
        id: 'auto_day_${effectiveDay}_vocab',
        question: q1Challenge['question'] as String,
        options: List<String>.from(q1Challenge['options'] as List),
        correctIndex: q1Challenge['correctIndex'] as int,
        explanation: q1Challenge['explanation'] as String,
        category: 'vocab_gate',
        trapType: 'vocab_gate',
        isPresidentApproved: true,
      ),
    );

    // Q2: Grammar & Tense from Day's Master Curriculum
    String grammarQ;
    String grammarCorrect;
    List<String> grammarWrongs;
    String grammarExp;

    if (masterDay.commonMistakes.isNotEmpty &&
        masterDay.mistakeCorrections.isNotEmpty) {
      final mistake = masterDay.commonMistakes.first
          .replaceAll('❌', '')
          .replaceAll('"', '')
          .trim();
      final correction = masterDay.mistakeCorrections.first
          .replaceAll('✅', '')
          .replaceAll('"', '')
          .trim();
      grammarQ =
          'Day $effectiveDay Grammar: Spot the correct sentence for "${masterDay.grammarConcept}":';
      grammarCorrect = correction;
      grammarWrongs = [
        mistake,
        'She do not understand this.',
        'Yesterday I will go there.'
      ];
      grammarExp = masterDay.theoryExplanationEn.isNotEmpty
          ? masterDay.theoryExplanationEn
          : 'Rule: $correction is the natural, grammatically correct form.';
    } else {
      grammarQ =
          'Day $effectiveDay Grammar: Complete the sentence using the correct form of "${v1.word}":\n"She ___ English diligently."';
      grammarCorrect = '${v1.word.toLowerCase()}s';
      grammarWrongs = [
        '${v1.word.toLowerCase()}ed tomorrow',
        'is ${v1.word.toLowerCase()}',
        'are ${v1.word.toLowerCase()}ing'
      ];
      grammarExp =
          'In Simple Present tense with third person singular (He/She), add "-s" or "-es" to the verb.';
    }

    final allGrammarOpts = [grammarCorrect, ...grammarWrongs.take(3)]
      ..shuffle(math.Random(effectiveDay * 7));
    questions.add(
      HouseShieldQuestion(
        id: 'auto_day_${effectiveDay}_grammar',
        question: grammarQ,
        options: allGrammarOpts,
        correctIndex: allGrammarOpts.indexOf(grammarCorrect),
        explanation: grammarExp,
        category: 'grammar_defusal',
        trapType: 'grammar_defusal',
        isPresidentApproved: true,
      ),
    );

    // Q3: Fill in the blank sentence context from Day's study
    final q3Challenge = PocketDefenseQuestionBank.getDayLessonChallenge(
        effectiveDay,
        gateId: 'speed_blitz');
    questions.add(
      HouseShieldQuestion(
        id: 'auto_day_${effectiveDay}_speed',
        question: q3Challenge['question'] as String,
        options: List<String>.from(q3Challenge['options'] as List),
        correctIndex: q3Challenge['correctIndex'] as int,
        explanation: q3Challenge['explanation'] as String,
        category: 'speed_blitz',
        trapType: 'speed_blitz',
        isPresidentApproved: true,
      ),
    );

    // Q4: Idiom / Practical Conversational Nuance
    final q4Challenge = PocketDefenseQuestionBank.getRandomChallenge(
        'idiom_shield',
        day: effectiveDay);
    questions.add(
      HouseShieldQuestion(
        id: 'auto_day_${effectiveDay}_idiom',
        question: q4Challenge['question'] as String,
        options: List<String>.from(q4Challenge['options'] as List),
        correctIndex: q4Challenge['correctIndex'] as int,
        explanation: q4Challenge['explanation'] as String,
        category: 'idiom_shield',
        trapType: 'idiom_shield',
        isPresidentApproved: true,
      ),
    );

    return questions;
  }

  /// Save custom shield questions locally and sync to Supabase
  static Future<void> saveShieldQuestions(
      List<HouseShieldQuestion> questions) async {
    final prefs = await SharedPreferences.getInstance();
    final jsonStr = jsonEncode(questions.map((q) => q.toJson()).toList());
    await prefs.setString(_trapsKey, jsonStr);

    // Sync to Supabase profile
    try {
      final myId = SupaFlow.client.auth.currentUser?.id;
      if (myId != null) {
        final jsonList = questions.map((q) => q.toJson()).toList();
        try {
          await SupaFlow.client.from('profile').update({
            'house_shield_questions': jsonList,
          }).eq('user_id', myId);
        } catch (_) {
          await SupaFlow.client.from('profile').update({
            'house_shield_questions': jsonList,
          }).eq('id', myId);
        }
      }
    } catch (e) {
      debugPrint('Supabase shield sync notice: $e');
    }
  }

  /// 🛡️ Ensure house defense questions are automatically planned and armed up to the user's level
  /// As per User Audio Directive:
  /// Defense is already pre-filled from curated questions so learners can simply review, edit or confirm,
  /// and houses are never left empty during peer raids.
  static Future<List<HouseShieldQuestion>> ensureAutoArmedDefense(
      int day) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_trapsKey);
    List<HouseShieldQuestion> existing = [];
    if (raw != null) {
      try {
        existing = (jsonDecode(raw) as List)
            .map((e) => HouseShieldQuestion.fromJson(e))
            .toList();
      } catch (_) {}
    }

    // Determine how many days have actually been completed
    final uid = SupaFlow.client.auth.currentUser?.id;
    final lastCompleted = (uid != null
            ? prefs.getInt('learning_last_completed_day_$uid')
            : null) ??
        prefs.getInt('learning_last_completed_day') ??
        (day - 1);

    // As per user directive:
    // If user is playing Day 3, exactly 2 days have been completed -> 2 defense questions!
    // Day 3 defense is only added once Day 3 is fully completed.
    final effectiveDay = lastCompleted >= day ? day : math.max(1, day - 1);
    final maxAllowed = getMaxQuestionsForStage(effectiveDay);

    if (existing.length < maxAllowed) {
      final planned = getComputerPlannedDefenseForDay(day);
      for (final q in planned) {
        if (existing.length >= maxAllowed) break;
        if (!existing.any((e) => e.question == q.question || e.id == q.id)) {
          existing.add(q);
        }
      }

      if (existing.length < maxAllowed) {
        final extras = _getDefaultQuestions(maxAllowed - existing.length);
        for (final eq in extras) {
          if (existing.length >= maxAllowed) break;
          existing.add(eq);
        }
      }

      await saveShieldQuestions(existing);
    } else if (existing.length > maxAllowed) {
      // Auto-trim previously over-allocated cached questions down to the strict completed level!
      existing = existing.take(maxAllowed).toList();
      await saveShieldQuestions(existing);
    }
    return existing.take(maxAllowed).toList();
  }

  /// Starter default questions (Used strictly for neighbor raids)
  static List<HouseShieldQuestion> _getDefaultQuestions(int count) {
    final List<HouseShieldQuestion> result = [];
    final gates = [
      'vocab_gate',
      'grammar_defusal',
      'speed_blitz',
      'idiom_shield',
      'riddle_sphinx'
    ];
    int index = 0;
    while (result.length < count) {
      final gateId = gates[index % gates.length];
      result.add(
        PocketDefenseQuestionBank.getRandomHouseShieldQuestion(
          gateId,
          day: (index % 60) + 1,
          idPrefix: 'def_${result.length + 1}',
        ),
      );
      index++;
    }
    return result;
  }

  /// 🛡️ Load sequential defense gauntlet questions for raiding a citadel of a given stage/level.
  /// User Audio Directive:
  /// "ഫസ്റ്റത്തെ ലെവലിൽ ഉള്ള 10 ക്വസ്റ്റ്യൻസ് ഉള്ള ലെവൽ ഉണ്ട്, അതാണ് ഫസ്റ്റ് അറ്റാക്ക് ചെയ്യുക...
  ///  അത് 90 ലെവൽ ആയാലും ആ 90 ക്വസ്റ്റ്യൻസ് അവർക്ക് കാണാൻ കഴിയണം മെയിൻ അക്കൗണ്ടിൽ...
  ///  അറ്റാക്ക് ടാപ്പ് ചെയ്തു കഴിഞ്ഞാൽ ഫസ്റ്റത്തെ ലെവലിലുള്ള ഗെയിം... അത് കറക്റ്റ് ആക്കിയതിനു ശേഷം
  ///  രണ്ടാമത്തെ ഗെയിം (10 ക്വസ്റ്റ്യൻസ്), മൂന്നാമത്തെ ഗെയിം (10 ക്വസ്റ്റ്യൻസ്), നാലാമത്തെ ഗെയിം (10 ക്വസ്റ്റ്യൻസ്)...
  ///  എട്ടാമത്തെ ഗെയിം ഫുൾ കംപ്ലീറ്റ് ചെയ്യണം... എട്ട് ഗെയിമുകൾ കഴിഞ്ഞു കഴിഞ്ഞാൽ 80-ആം ലെവൽ എത്തിയിട്ടുണ്ടാവും.
  ///  ഇനി 90-ആമത്തെ അറ്റാക്ക് ചെയ്യാൻ ഒമ്പതാമത്തെ ലെവലും കൂടി കഴിഞ്ഞാലാണ് ആ 90-ആമത്തെ വീട് അറ്റാക്ക് ചെയ്യാൻ പറ്റുക!"
  static Future<List<HouseShieldQuestion>> loadGauntletQuestionsForStage(
      int stage,
      {bool isNeighbor = true}) async {
    final gatesCount = PocketScoreLevelEngine.getGatesCountForLevel(stage);
    final trapTypes = [
      'vocab_gate', // Gate 1: Levels 1-10 (Vocab MCQ)
      'collocation_ram', // Gate 2: Levels 11-20 (Collocations & Words)
      'syntax_wall', // Gate 3: Levels 21-30 (Sentence Jigsaw & Inverted Syntax)
      'grammar_sentry', // Gate 4: Levels 31-40 (Grammar Sentry & Spot Error)
      'word_scramble', // Gate 5: Levels 41-50 (Alphabet Scramble / Builder)
      'idiom_maze', // Gate 6: Levels 51-60 (Idiom & Slang Labyrinth)
      'tense_fortress', // Gate 7: Levels 61-70 (Tense & Conditional Fortress)
      'phonetic_thunder', // Gate 8: Levels 71-80 (Phonetics & Word Stress)
      'riddle_sphinx', // Gate 9: Levels 81-90 (Grandmaster Riddle & Rhetoric)
    ];

    final List<HouseShieldQuestion> gauntletQuestions = [];
    final random = math.Random();

    for (int g = 0; g < gatesCount; g++) {
      final trapType = trapTypes[g % trapTypes.length];
      var curated = getCuratedQuestionsForTrap(trapType);
      if (curated.isEmpty) {
        curated = getCuratedQuestionsForTrap('vocab_gate');
      }
      final gateInfo = PocketScoreLevelEngine.getGateInfo(g + 1);

      // Exactly 10 questions per gate as per user directive!
      final pool = List<HouseShieldQuestion>.from(curated)..shuffle(random);
      for (int q = 0; q < 10; q++) {
        final base = pool[q % pool.length];
        gauntletQuestions.add(
          HouseShieldQuestion(
            id: 'gate_${g + 1}_q${q + 1}_${base.id}',
            question:
                '[GATE ${g + 1}: ${gateInfo['title']} • Q${q + 1}/10]\n${base.question}',
            options: base.options,
            correctIndex: base.correctIndex,
            explanation: base.explanation,
            category: base.category,
            trapType: trapType,
            gameFormat: gateInfo['formatId'] ?? 'mcq',
          ),
        );
      }
    }

    if (gauntletQuestions.isEmpty) {
      return loadShieldQuestions(stage, isNeighbor: isNeighbor);
    }
    return gauntletQuestions;
  }

  /// 🏛️ Supreme Presidential Challenge: 200 Gauntlet Trials of English Mastery
  /// Audio Directive:
  /// "പ്രസിഡന്റിന് 200 ക്വസ്റ്റ്യൻസ് ഉണ്ടാകും. 200 ക്വസ്റ്റ്യൻസ് ആൻസർ ചെയ്യണം.
  /// 90 ആമത്തെ ലെവൽ കഴിഞ്ഞതിനു ശേഷമേ അവർക്ക് അറ്റാക്ക് ചെയ്യാൻ പറ്റുള്ളൂ പ്രസിഡന്റിനെ."
  static Future<List<HouseShieldQuestion>>
      loadPresidentialGauntletQuestions() async {
    const trapTypes = [
      'vocab_gate',
      'collocation_ram',
      'syntax_wall',
      'grammar_sentry',
      'whisper_phantom',
      'idiom_maze',
      'tense_fortress',
      'phonetic_thunder',
      'riddle_sphinx',
    ];

    final List<HouseShieldQuestion> pool = [];
    for (final t in trapTypes) {
      pool.addAll(getCuratedQuestionsForTrap(t));
    }

    if (pool.isEmpty) {
      pool.addAll(_getDefaultQuestions(200));
    }

    final List<HouseShieldQuestion> presidential250 = [];
    for (int i = 0; i < 250; i++) {
      final base = pool[i % pool.length];
      final gateNum = (i % 9) + 1;
      final gateInfo = PocketScoreLevelEngine.getGateInfo(gateNum);

      presidential250.add(
        HouseShieldQuestion(
          id: 'pres_trial_${i + 1}_${base.id}',
          question:
              '🏛️ [PRESIDENTIAL TRIAL ${i + 1}/250 • ${gateInfo['title']}]\n${base.question}',
          options: List<String>.from(base.options),
          correctIndex: base.correctIndex,
          explanation: base.explanation,
          category: base.category,
          trapType: base.trapType,
          gameFormat: base.gameFormat,
        ),
      );
    }
    return presidential250;
  }

  /// 🛡️ Presidential Escort Guard: 10 Elite Outer Perimeter Defense Trials for VIP Houses
  static Future<List<HouseShieldQuestion>>
      loadPresidentialEscortGuardQuestions() async {
    const trapTypes = [
      'syntax_wall',
      'grammar_sentry',
      'collocation_ram',
      'idiom_maze',
      'tense_fortress',
    ];

    final List<HouseShieldQuestion> pool = [];
    for (final t in trapTypes) {
      pool.addAll(getCuratedQuestionsForTrap(t));
    }
    if (pool.isEmpty) {
      pool.addAll(_getDefaultQuestions(20));
    }

    final List<HouseShieldQuestion> escortQuestions = [];
    for (int i = 0; i < 10; i++) {
      final base = pool[i % pool.length];
      escortQuestions.add(
        HouseShieldQuestion(
          id: 'vip_escort_guard_${i + 1}_${base.id}',
          question:
              '🛡️ [POKET VIP PRESIDENTIAL ESCORT GUARD ${i + 1}/10]\n${base.question}',
          options: List<String>.from(base.options),
          correctIndex: base.correctIndex,
          explanation: base.explanation,
          category: base.category,
          trapType: 'presidential_escort',
          gameFormat: base.gameFormat,
        ),
      );
    }
    return escortQuestions;
  }

  // ============================================================
  // 🚩 FAIR PLAY & ANTI-CHEAT REPORTING & ADMIN BAN SYSTEM
  // ============================================================
  static const String _reportsKey = 'pocket_defense_reports_list_v1';
  static const String _bannedHousesKey = 'pocket_banned_houses_set_v1';

  /// 🚩 File a Defense Question Violation Report against a house
  static Future<DefenseQuestionReport> fileDefenseReport({
    required String houseId,
    required String houseOwnerName,
    required String questionId,
    required String questionText,
    required List<String> options,
    required int correctIndex,
    required String reporterId,
    required String reporterName,
    required String reason,
    required String details,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final report = DefenseQuestionReport(
      reportId:
          'rep_${DateTime.now().millisecondsSinceEpoch}_${math.Random().nextInt(999)}',
      houseId: houseId,
      houseOwnerName: houseOwnerName,
      questionId: questionId,
      questionText: questionText,
      options: options,
      correctIndex: correctIndex,
      reporterId: reporterId,
      reporterName: reporterName,
      reason: reason,
      details: details,
      reportedAt: DateTime.now(),
      status: 'pending',
    );

    // Save locally
    final rawList = prefs.getStringList(_reportsKey) ?? [];
    rawList.insert(0, jsonEncode(report.toJson()));
    await prefs.setStringList(_reportsKey, rawList);

    // Sync to Supabase reports table for Admin Panel
    final isUuid = RegExp(r'^[0-9a-fA-F-]{36}$').hasMatch(houseId);
    try {
      await SupaFlow.client.from('reports').insert({
        'reporter_id': reporterId == 'attacker_me'
            ? (SupaFlow.client.auth.currentUser?.id ?? 'anonymous')
            : reporterId,
        'report_type': 'fake_citadel_defense',
        'content_type': 'defense_question',
        'reported_user_id': isUuid ? houseId : null,
        'description':
            'Target: $houseOwnerName ($houseId) | Violation: $reason | Q: $questionText | Key: ${correctIndex < options.length ? options[correctIndex] : correctIndex} | $details',
        'status': 'pending',
      });
    } catch (e) {
      debugPrint('Optional Supabase report sync error: $e');
    }

    // Auto-ban if house receives 3+ pending reports
    final allReports = await getDefenseReports();
    final houseReports = allReports
        .where((r) => r.houseId == houseId && r.status == 'pending')
        .length;
    if (houseReports >= 3) {
      await banHouse(houseId,
          reason:
              'Multiple attacking players verified fake/nonsense English defense traps.');
    }

    return report;
  }

  /// 📜 Retrieve all reports for Admin Review
  static Future<List<DefenseQuestionReport>> getDefenseReports() async {
    final prefs = await SharedPreferences.getInstance();
    final rawList = prefs.getStringList(_reportsKey);

    // If first time, seed with initial sample reports for testing the admin queue
    if (rawList == null || rawList.isEmpty) {
      final sampleReports = [
        DefenseQuestionReport(
          reportId: 'rep_seed_1',
          houseId: 'neighbor_troll',
          houseOwnerName: 'SpamMaster_X',
          questionId: 'q_fake_1',
          questionText: 'asdfghjkl zxcvbnm qwertyuiop ????',
          options: const ['Option 1', 'Option 2', 'Option 3', 'Option 4'],
          correctIndex: 0,
          reporterId: 'scout_alex',
          reporterName: 'Alex Hunter',
          reason: 'fake_gibberish',
          details:
              'Keyboard mash question with no English educational value to cheat defense.',
          reportedAt: DateTime.now().subtract(const Duration(hours: 3)),
          status: 'pending',
        ),
        DefenseQuestionReport(
          reportId: 'rep_seed_2',
          houseId: 'neighbor_cheat',
          houseOwnerName: 'ShadowKing_07',
          questionId: 'q_fake_2',
          questionText: 'Which animal flies in the sky?',
          options: const ['Fish', 'Stone', 'Elephant', 'Tree'],
          correctIndex: 1,
          reporterId: 'scout_sarah',
          reporterName: 'Sarah Jenkins',
          reason: 'wrong_answer',
          details:
              'Owner intentionally marked "Stone" as correct answer to make defense invincible.',
          reportedAt: DateTime.now().subtract(const Duration(hours: 1)),
          status: 'pending',
        ),
      ];
      final jsonStrings =
          sampleReports.map((r) => jsonEncode(r.toJson())).toList();
      await prefs.setStringList(_reportsKey, jsonStrings);
      return sampleReports;
    }

    final List<DefenseQuestionReport> list = [];
    for (final raw in rawList) {
      try {
        list.add(DefenseQuestionReport.fromJson(jsonDecode(raw)));
      } catch (_) {}
    }
    return list;
  }

  /// 🚫 Admin Action: Ban House for Fake Questions
  static Future<void> banHouse(String houseId, {required String reason}) async {
    final prefs = await SharedPreferences.getInstance();
    final bannedSet = (prefs.getStringList(_bannedHousesKey) ?? []).toSet();
    bannedSet.add(houseId);
    await prefs.setStringList(_bannedHousesKey, bannedSet.toList());

    if (houseId == 'me') {
      await prefs.setBool(_banKey, true);
    }

    // Update report status to banned
    final reports = await getDefenseReports();
    final updated = reports.map((r) {
      if (r.houseId == houseId) {
        return DefenseQuestionReport(
          reportId: r.reportId,
          houseId: r.houseId,
          houseOwnerName: r.houseOwnerName,
          questionId: r.questionId,
          questionText: r.questionText,
          options: r.options,
          correctIndex: r.correctIndex,
          reporterId: r.reporterId,
          reporterName: r.reporterName,
          reason: r.reason,
          details: r.details,
          reportedAt: r.reportedAt,
          status: 'banned',
        );
      }
      return r;
    }).toList();

    await prefs.setStringList(
        _reportsKey, updated.map((r) => jsonEncode(r.toJson())).toList());
  }

  /// 🔓 Admin Action: Unban House
  static Future<void> unbanHouse(String houseId) async {
    final prefs = await SharedPreferences.getInstance();
    final bannedSet = (prefs.getStringList(_bannedHousesKey) ?? []).toSet();
    bannedSet.remove(houseId);
    await prefs.setStringList(_bannedHousesKey, bannedSet.toList());

    if (houseId == 'me') {
      await prefs.setBool(_banKey, false);
    }
  }

  /// ❌ Admin Action: Dismiss Report
  static Future<void> dismissReport(String reportId) async {
    final prefs = await SharedPreferences.getInstance();
    final reports = await getDefenseReports();
    final updated = reports.map((r) {
      if (r.reportId == reportId) {
        return DefenseQuestionReport(
          reportId: r.reportId,
          houseId: r.houseId,
          houseOwnerName: r.houseOwnerName,
          questionId: r.questionId,
          questionText: r.questionText,
          options: r.options,
          correctIndex: r.correctIndex,
          reporterId: r.reporterId,
          reporterName: r.reporterName,
          reason: r.reason,
          details: r.details,
          reportedAt: r.reportedAt,
          status: 'dismissed',
        );
      }
      return r;
    }).toList();

    await prefs.setStringList(
        _reportsKey, updated.map((r) => jsonEncode(r.toJson())).toList());
  }

  /// 🛡️ Check if any house is currently banned
  static Future<bool> isHouseBanned(String houseId) async {
    final prefs = await SharedPreferences.getInstance();
    if (houseId == 'me') {
      return prefs.getBool(_banKey) ?? false;
    }
    final bannedSet = (prefs.getStringList(_bannedHousesKey) ?? []).toSet();
    return bannedSet.contains(houseId);
  }

  /// ⚖️ Check if a house is under active Presidential inspection (unresolved President Call)
  static Future<bool> isUnderPresidentInspection(String houseId) async {
    final reports = await getDefenseReports();
    return reports.any((r) => r.houseId == houseId && r.status == 'pending');
  }

  /// 🔨 Rebuild House from Scratch after a Presidential Ban/Condemnation
  /// As specified by user: "ബാൻ ആക്കിക്കഴിഞ്ഞു കഴിഞ്ഞാൽ അവർക്ക് ആ വീട് യൂസ് ചെയ്യാൻ പറ്റില്ല, പിന്നെ ഫസ്റ്റ്ട്ട് തുടങ്ങണം"
  static Future<void> rebuildHouseFromScratch(String houseId) async {
    final prefs = await SharedPreferences.getInstance();

    // 1. Remove ban status
    await unbanHouse(houseId);

    // 2. If player's own house, wipe all defense questions and restore full health
    if (houseId == 'me') {
      await saveShieldQuestions([]);
      await prefs.setInt(_hpKey, 100);
      await prefs.setBool(_banKey, false);
    }

    // 3. Clear/dismiss pending reports for this house
    final reports = await getDefenseReports();
    final updated = reports.map((r) {
      if (r.houseId == houseId) {
        return DefenseQuestionReport(
          reportId: r.reportId,
          houseId: r.houseId,
          houseOwnerName: r.houseOwnerName,
          questionId: r.questionId,
          questionText: r.questionText,
          options: r.options,
          correctIndex: r.correctIndex,
          reporterId: r.reporterId,
          reporterName: r.reporterName,
          reason: r.reason,
          details: r.details,
          reportedAt: r.reportedAt,
          status: 'dismissed',
        );
      }
      return r;
    }).toList();
    await prefs.setStringList(
        _reportsKey, updated.map((r) => jsonEncode(r.toJson())).toList());
  }

  /// 📜 Presidential Notice: Issue official warning decree to a house
  static Future<void> issuePresidentNotice(String houseId,
      {required String reason}) async {
    final prefs = await SharedPreferences.getInstance();
    if (houseId == 'me') {
      await prefs.setString(_presidentNoticeKey, reason);
    } else {
      await prefs.setString('${_presidentNoticeKey}_$houseId', reason);
    }
  }

  /// Dismiss/Acknowledge Presidential Notice
  static Future<void> dismissPresidentNotice(String houseId) async {
    final prefs = await SharedPreferences.getInstance();
    if (houseId == 'me') {
      await prefs.remove(_presidentNoticeKey);
    } else {
      await prefs.remove('${_presidentNoticeKey}_$houseId');
    }
  }

  /// ⚖️ Admin / Presidential Court Sanction:
  /// Deduct Pocket Score or reset score to 0.
  /// Automatically recalculates new level via [PocketScoreLevelEngine.getLevelFromScore],
  /// demotes house stage and points in Supabase & local prefs, and records Presidential Judgment.
  static Future<Map<String, dynamic>> executePresidentialSanction({
    required String reportId,
    required String houseId,
    int? scoreDeduction,
    bool resetToZero = false,
    String? verdictNote,
  }) async {
    final prefs = await SharedPreferences.getInstance();

    // 1. Determine current score & level
    int currentScore = 0;
    int currentLevel = 1;
    final isUuid = RegExp(r'^[0-9a-fA-F-]{36}$').hasMatch(houseId);

    if (houseId == 'me') {
      currentScore = await getUnifiedScore();
      final myId = SupaFlow.client.auth.currentUser?.id;
      currentLevel = prefs.getInt('learning_last_completed_day') ??
          (myId != null ? prefs.getInt('learning_day_$myId') : null) ??
          1;
    } else if (isUuid) {
      try {
        final profileRes = await SupaFlow.client
            .from('profile')
            .select('pocket_score, learning_day, xp')
            .eq('user_id', houseId)
            .maybeSingle();
        if (profileRes != null) {
          currentScore = (profileRes['pocket_score'] as num?)?.toInt() ??
              (profileRes['xp'] as num?)?.toInt() ??
              0;
          currentLevel = (profileRes['day'] as num?)?.toInt() ??
              (profileRes['learning_day'] as num?)?.toInt() ??
              1;
        }
      } catch (e) {
        debugPrint('Error fetching player score for sanction: $e');
      }
    } else if (houseId.startsWith('robot_')) {
      currentScore = await getRobotScore(houseId, currentLevel);
    }

    // 2. Compute new score & level (Pocket score floor check: downgrade if below day pass mark)
    int newScore = 0;
    if (!resetToZero && scoreDeduction != null) {
      newScore = math.max(0, currentScore - scoreDeduction);
    }
    final newLevel = PocketScoreLevelEngine.calculateEffectiveLevel(
      day: currentLevel,
      pocketScore: newScore,
    );
    final bool wasDemoted = newLevel < currentLevel;

    // 3. Persist new score and level
    if (houseId == 'me') {
      await setUnifiedScore(newScore);
      await prefs.setInt('learning_last_completed_day', newLevel);
      final myId = SupaFlow.client.auth.currentUser?.id;
      if (myId != null) {
        await prefs.setInt('learning_day_$myId', newLevel);
        await prefs.setInt('pocket_learning_user_stage_$myId', newLevel);
      }
      await issuePresidentNotice(
        'me',
        reason: verdictNote ??
            '⚖️ Presidential Court Decree: Penalized $scoreDeduction score for defense violation. Demoted to Level $newLevel.',
      );
    } else if (isUuid) {
      try {
        await SupaFlow.client.from('profile').update({
          'pocket_score': newScore,
          'learning_points': newScore,
          'xp': newScore,
          'learning_day': newLevel,
          'learning_stage': newLevel,
        }).eq('user_id', houseId);

        await SupaFlow.client.from('pocket_homes').update({
          'points': newScore,
          'day': newLevel,
          'hp': 100,
          'updated_at': DateTime.now().toIso8601String(),
        }).eq('user_id', houseId);
      } catch (e) {
        debugPrint('Error updating Supabase on sanction: $e');
      }
      await issuePresidentNotice(
        houseId,
        reason: verdictNote ??
            '⚖️ Presidential Court Decree: Defense violation penalized. Pocket Score set to $newScore (Level $newLevel).',
      );
    } else if (houseId.startsWith('robot_')) {
      await prefs.setInt('robot_score_$houseId', newScore);
    }

    // 4. Update defense report status
    final reports = await getDefenseReports();
    final updated = reports.map((r) {
      if (r.reportId == reportId) {
        return DefenseQuestionReport(
          reportId: r.reportId,
          houseId: r.houseId,
          houseOwnerName: r.houseOwnerName,
          questionId: r.questionId,
          questionText: r.questionText,
          options: r.options,
          correctIndex: r.correctIndex,
          reporterId: r.reporterId,
          reporterName: r.reporterName,
          reason: r.reason,
          details:
              '${r.details} | Verdict: ${resetToZero ? "Wiped to 0 (Level 1 Demotion)" : "Deducted -$scoreDeduction PTS (Level $newLevel)"}',
          reportedAt: r.reportedAt,
          status: 'penalized',
        );
      }
      return r;
    }).toList();
    await prefs.setStringList(
        _reportsKey, updated.map((r) => jsonEncode(r.toJson())).toList());

    return {
      'previousScore': currentScore,
      'newScore': newScore,
      'previousLevel': currentLevel,
      'newLevel': newLevel,
      'wasDemoted': wasDemoted,
    };
  }

  /// ⛓️ Sentence House to Jail (Audio directive: "ജയിൽ ആണെങ്കിൽ ആ വീടിനെ മൊത്തം ജയിൽ പോലെ ഒരു സെറ്റപ്പ് ഡെവലപ്പ് ചെയ്യണം... ഇത്ര ദിവസം ജയിലിൽ കിടക്കേണ്ടി വരും")
  static Future<void> sentenceToJail(String houseId,
      {int days = 3, required String reason}) async {
    final prefs = await SharedPreferences.getInstance();
    final releaseTime = DateTime.now().add(Duration(days: days));
    if (houseId == 'me') {
      await prefs.setBool(_jailedKey, true);
      await prefs.setString(_jailUntilKey, releaseTime.toIso8601String());
      await prefs.setString(_jailReasonKey, reason);
    }
    final jailedList =
        (prefs.getStringList(_jailedHousesListKey) ?? []).toSet();
    jailedList.add(houseId);
    await prefs.setStringList(_jailedHousesListKey, jailedList.toList());
    await prefs.setString(
        '${_jailUntilKey}_$houseId', releaseTime.toIso8601String());
    await prefs.setString('${_jailReasonKey}_$houseId', reason);
  }

  static Future<bool> isHouseJailed(String houseId) async {
    final prefs = await SharedPreferences.getInstance();
    String? untilStr;
    if (houseId == 'me') {
      if (!(prefs.getBool(_jailedKey) ?? false)) return false;
      untilStr = prefs.getString(_jailUntilKey);
    } else {
      final list = prefs.getStringList(_jailedHousesListKey) ?? [];
      if (!list.contains(houseId)) return false;
      untilStr = prefs.getString('${_jailUntilKey}_$houseId');
    }
    if (untilStr == null) return false;
    final until = DateTime.tryParse(untilStr);
    if (until == null) return false;
    if (DateTime.now().isAfter(until)) {
      // Jail sentence expired
      await releaseFromJail(houseId);
      return false;
    }
    return true;
  }

  static Future<void> releaseFromJail(String houseId) async {
    final prefs = await SharedPreferences.getInstance();
    if (houseId == 'me') {
      await prefs.setBool(_jailedKey, false);
      await prefs.remove(_jailUntilKey);
      await prefs.remove(_jailReasonKey);
    }
    final jailedList =
        (prefs.getStringList(_jailedHousesListKey) ?? []).toSet();
    jailedList.remove(houseId);
    await prefs.setStringList(_jailedHousesListKey, jailedList.toList());
    await prefs.remove('${_jailUntilKey}_$houseId');
    await prefs.remove('${_jailReasonKey}_$houseId');
  }

  /// 📉 Demote House Level (Audio directive: "രണ്ടു മൂന്ന് ലെവൽ ബാക്കിലോട്ട് ഇടാം")
  static Future<int> demoteHouseLevel(String houseId, {int levels = 2}) async {
    final prefs = await SharedPreferences.getInstance();
    final currentLastCompleted =
        prefs.getInt('learning_last_completed_day') ?? 1;
    final newDay = math.max(1, currentLastCompleted - levels);
    await prefs.setInt('learning_last_completed_day', newDay);
    return newDay;
  }

  /// 🚫 Ban House & Confiscate Coins (Audio directive: "ഫസ്റ്റിലോട്ട് തുടങ്ങണം, ഇവരുടെ കോയിൻസ് എല്ലാം ഗവൺമെന്റ് മേടിച്ചെടുക്കും")
  static Future<void> banHouseWithAssetConfiscation(String houseId,
      {required String reason}) async {
    final prefs = await SharedPreferences.getInstance();
    await banHouse(houseId, reason: reason);
    if (houseId == 'me') {
      // Confiscate coins to government treasury
      await prefs.setInt(_coinsKey, 0);
      // Reset progression to Day 1
      await prefs.setInt('learning_last_completed_day', 0);
      // Wipe fake defense questions
      await saveShieldQuestions([]);
    }
  }

  // ============================================================
  // 🌐 SUPABASE POCKET HOMES & ATTACK INTEGRATION
  // ============================================================

  /// 🏡 Sync current player's Pocket Home to Supabase
  static Future<void> syncMyHouseToSupabase(
      {required int day, required int streak}) async {
    try {
      final myId = SupaFlow.client.auth.currentUser?.id;
      if (myId == null || !isValidUuid(myId)) return;
      final prefs = await SharedPreferences.getInstance();
      final isDamaged = prefs.getBool(_isDamagedKey) ?? false;
      final hp = prefs.getInt(_hpKey) ?? 100;
      final paletteId =
          prefs.getString('house_theme_palette_id') ?? 'terracotta';
      final points = prefs.getInt(_pointsKey) ?? 0;

      await SupaFlow.client.from('pocket_homes').upsert({
        'user_id': myId,
        'day': day,
        'streak': streak,
        'hp': isDamaged ? hp : 100,
        'max_hp': 100,
        'is_damaged': isDamaged,
        'palette_id': paletteId,
        'points': points,
        'updated_at': DateTime.now().toIso8601String(),
      });
    } catch (e) {
      debugPrint('syncMyHouseToSupabase error: $e');
    }
  }

  /// 🛡️ Validates whether an ID is a standard 36-character UUID
  static bool isValidUuid(String? id) {
    if (id == null || id.isEmpty) return false;
    return RegExp(
      r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$',
    ).hasMatch(id.trim());
  }

  /// 🔍 Fetch a user's Pocket Home from Supabase by user_id
  static Future<Map<String, dynamic>?> getSupabaseHouse(String userId) async {
    if (!isValidUuid(userId)) return null;
    try {
      final res = await SupaFlow.client
          .from('pocket_homes')
          .select()
          .eq('user_id', userId)
          .maybeSingle();
      return res;
    } catch (e) {
      debugPrint('getSupabaseHouse error: $e');
      return null;
    }
  }

  /// 👥 Fetch real neighbors with their real Pocket Homes from Supabase
  static Future<List<PocketNeighbor>> fetchSupabaseNeighbors(
      {int limit = 20}) async {
    try {
      final myId = SupaFlow.client.auth.currentUser?.id;
      final res = await SupaFlow.client
          .from('pocket_homes')
          .select(
              'user_id, day, streak, hp, max_hp, is_damaged, palette_id, shield_active')
          .order('day', ascending: false)
          .limit(limit);

      if (res.isNotEmpty) {
        final userIds = res.map((r) => r['user_id'].toString()).toList();
        final profileRes = await SupaFlow.client
            .from('profile')
            .select('user_id, name, day, learning_day, pocket_score')
            .inFilter('user_id', userIds);

        final Map<String, Map<String, dynamic>> profileMap = {
          for (var p in profileRes)
            p['user_id'].toString(): {
              'name': p['name']?.toString() ?? 'User',
              'day': PocketScoreLevelEngine.calculateEffectiveLevel(
                day: (p['learning_day'] as num?)?.toInt() ??
                    (p['learning_stage'] as num?)?.toInt() ??
                    (p['level'] as num?)?.toInt() ??
                    1,
                pocketScore: (p['pocket_score'] as num?)?.toInt() ?? 0,
              ),
            }
        };

        final List<PocketNeighbor> neighbors = [];
        for (var r in res) {
          final uid = r['user_id'].toString();
          final isMe = uid == myId;
          final pInfo = profileMap[uid];
          final name =
              isMe ? 'You (Your Pocket Home)' : (pInfo?['name']?.toString() ?? 'Explorer');
          final rawDay = (pInfo?['day'] as num?)?.toInt() ??
              (r['day'] as num?)?.toInt() ??
              1;
          final day = rawDay.clamp(1, 90);
          final streak = (r['streak'] as num?)?.toInt() ?? 1;
          final hp = (r['hp'] as num?)?.toInt() ?? 100;
          final maxHp = (r['max_hp'] as num?)?.toInt() ?? 100;
          final isDamaged = (r['is_damaged'] as bool?) ?? false;
          final palette = r['palette_id']?.toString() ?? 'terracotta';
          final shield = (r['shield_active'] as bool?) ?? true;

          neighbors.add(PocketNeighbor(
            id: uid,
            name: name,
            day: day,
            streak: streak,
            rank: day >= 71
                ? 'Victorian Palace'
                : (day >= 40 ? 'Citadel Keep' : 'Explorer Home'),
            paletteId: palette,
            isMe: isMe,
            hasActiveShield: shield,
            statusMessage: isDamaged
                ? '💥 Under siege! House took damage.'
                : 'Practicing English daily! 🏡',
            isDamaged: isDamaged,
            hp: hp,
            maxHp: maxHp,
          ));
        }
        return neighbors;
      }
    } catch (e) {
      debugPrint('fetchSupabaseNeighbors error: $e');
    }
    return [];
  }

  /// 🎨 Persist user selected house palette to Supabase pocket_homes
  static Future<void> saveUserHousePalette(String paletteId) async {
    try {
      final myId = SupaFlow.client.auth.currentUser?.id;
      if (myId != null) {
        await SupaFlow.client.from('pocket_homes').upsert({
          'user_id': myId,
          'palette_id': paletteId,
        }, onConflict: 'user_id');
      }
    } catch (e) {
      debugPrint('saveUserHousePalette error: $e');
    }
  }

  /// 🌟 Award Points (Audio Directive: score increases, but does NOT skip course days)
  static Future<Map<String, dynamic>> awardPoints(int pointsToAdd) async {
    final prefs = await SharedPreferences.getInstance();
    final currentPoints = await getUnifiedScore();
    final newPoints = currentPoints + pointsToAdd;
    await setUnifiedScore(newPoints);

    final myId = SupaFlow.client.auth.currentUser?.id;
    int userCourseDay = 1;
    if (myId != null) {
      userCourseDay = prefs.getInt('day_$myId') ??
          prefs.getInt('learning_day_$myId') ??
          prefs.getInt('learning_last_completed_day') ??
          1;
    }

    // Effective level can restore up to userCourseDay if recovering from demotion, but cannot exceed userCourseDay
    final oldLevel = PocketScoreLevelEngine.calculateEffectiveLevel(
      day: userCourseDay,
      pocketScore: currentPoints,
    );
    final calculatedLevel = PocketScoreLevelEngine.calculateEffectiveLevel(
      day: userCourseDay,
      pocketScore: newPoints,
    );
    final didLevelUp = calculatedLevel > oldLevel;
    final activeLevel = calculatedLevel;

    try {
      if (myId != null) {
        final profile = await SupaFlow.client
            .from('profile')
            .select('xp, day, pocket_score')
            .eq('user_id', myId)
            .maybeSingle();

        final currentXp = (profile?['xp'] as num?)?.toInt() ?? 0;
        final updatedXp = currentXp + pointsToAdd;

        await SupaFlow.client.from('profile').update({
          'xp': updatedXp,
          'pocket_score': newPoints,
          'learning_points': newPoints,
        }).eq('user_id', myId);

        await SupaFlow.client.from('pocket_homes').update({
          'points': updatedXp,
          'updated_at': DateTime.now().toIso8601String(),
        }).eq('user_id', myId);
      }
    } catch (e) {
      debugPrint('awardPoints Supabase error: $e');
    }

    return {
      'pointsAwarded': pointsToAdd,
      'totalPoints': newPoints,
      'didLevelUp': didLevelUp,
      'newDay': activeLevel,
    };
  }
}

/// 🚩 Model for Defense Question Violation Report
class DefenseQuestionReport {
  final String reportId;
  final String houseId;
  final String houseOwnerName;
  final String questionId;
  final String questionText;
  final List<String> options;
  final int correctIndex;
  final String reporterId;
  final String reporterName;
  final String
      reason; // 'fake_gibberish' | 'wrong_answer' | 'impossible_trap' | 'offensive_content'
  final String details;
  final DateTime reportedAt;
  final String status; // 'pending' | 'banned' | 'dismissed'

  const DefenseQuestionReport({
    required this.reportId,
    required this.houseId,
    required this.houseOwnerName,
    required this.questionId,
    required this.questionText,
    required this.options,
    required this.correctIndex,
    required this.reporterId,
    required this.reporterName,
    required this.reason,
    required this.details,
    required this.reportedAt,
    this.status = 'pending',
  });

  Map<String, dynamic> toJson() => {
        'reportId': reportId,
        'houseId': houseId,
        'houseOwnerName': houseOwnerName,
        'questionId': questionId,
        'questionText': questionText,
        'options': options,
        'correctIndex': correctIndex,
        'reporterId': reporterId,
        'reporterName': reporterName,
        'reason': reason,
        'details': details,
        'reportedAt': reportedAt.toIso8601String(),
        'status': status,
      };

  factory DefenseQuestionReport.fromJson(Map<String, dynamic> json) =>
      DefenseQuestionReport(
        reportId: json['reportId'] ?? '',
        houseId: json['houseId'] ?? '',
        houseOwnerName: json['houseOwnerName'] ?? 'House Resident',
        questionId: json['questionId'] ?? '',
        questionText: json['questionText'] ?? '',
        options: List<String>.from(json['options'] ?? []),
        correctIndex: json['correctIndex'] ?? 0,
        reporterId: json['reporterId'] ?? '',
        reporterName: json['reporterName'] ?? 'Attacker Scout',
        reason: json['reason'] ?? 'fake_gibberish',
        details: json['details'] ?? '',
        reportedAt:
            DateTime.tryParse(json['reportedAt'] ?? '') ?? DateTime.now(),
        status: json['status'] ?? 'pending',
      );
}
