import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_mate_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/avatar/vector_avatar_config.dart';
import 'hub_automation_content_bank.dart';

/// 📢 Global Remote Feature Flag for "Public Group Mode"
/// When ON, opening or returning to the Community Hub tab defaults to 'Public Group'
/// (read-only for normal users; only Master Admin can post announcements).
/// Default = false.
class PocketPublicGroupControlService {
  PocketPublicGroupControlService._();

  static const String publicGroupName = 'Announcement';
  static const String legacyPublicGroupName = 'Public Group';
  static const String _flagContentId = 'feature_flag_public_group_mode';
  static const String _prefKey = 'pm_public_group_mode_enabled';

  static final ValueNotifier<bool> publicModeEnabledNotifier =
      ValueNotifier<bool>(false);
  static bool _loaded = false;

  static Future<void> refresh({bool force = false}) async {
    final email =
        Supabase.instance.client.auth.currentUser?.email?.toLowerCase().trim() ??
            '';
    if (email == 'hira@gmail.com') {
      publicModeEnabledNotifier.value = false;
      return;
    }
    if (_loaded && !force) return;
    _loaded = true;
    try {
      final prefs = await SharedPreferences.getInstance();
      publicModeEnabledNotifier.value = prefs.getBool(_prefKey) ?? false;
    } catch (_) {}
    try {
      final res = await Supabase.instance.client
          .from('reports')
          .select('description')
          .eq('content_type', 'other')
          .eq('content_id', _flagContentId)
          .order('created_at', ascending: false)
          .limit(1);
      if (res.isNotEmpty) {
        final raw = (res.first['description'] ?? '').toString().toLowerCase();
        final isOn = raw == 'true';
        publicModeEnabledNotifier.value = isOn;
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool(_prefKey, isOn);
      }
    } catch (_) {}
  }

  static Future<void> setEnabled(bool enabled) async {
    publicModeEnabledNotifier.value = enabled;
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setBool(_prefKey, enabled);
    } catch (_) {}
    try {
      final client = Supabase.instance.client;
      final uid = client.auth.currentUser?.id;
      await client.from('reports').insert({
        if (uid != null && uid.isNotEmpty) 'reporter_id': uid,
        'content_type': 'other',
        'content_id': _flagContentId,
        'report_type': 'other',
        'description': enabled ? 'true' : 'false',
        'status': 'resolved',
      });
    } catch (e) {
      debugPrint('PocketPublicGroupControlService setEnabled error: $e');
    }
  }
}

/// 🌐 Model representing a configured English Hub level bracket group
class EnglishHubLevelGroup {
  final String id;
  final String groupId;
  final String groupName;
  final int minLevel;
  final int maxLevel;
  final String stageTitle;
  final String tagBadge;
  final String iconEmoji;
  final bool isActive;
  final int sortOrder;

  const EnglishHubLevelGroup({
    required this.id,
    required this.groupId,
    required this.groupName,
    required this.minLevel,
    required this.maxLevel,
    required this.stageTitle,
    required this.tagBadge,
    required this.iconEmoji,
    this.isActive = true,
    this.sortOrder = 0,
  });

  factory EnglishHubLevelGroup.fromMap(Map<String, dynamic> map) {
    return EnglishHubLevelGroup(
      id: map['id']?.toString() ?? '',
      groupId: map['group_id']?.toString() ?? '',
      groupName: map['group_name']?.toString() ?? 'English Hub',
      minLevel: (map['min_level'] as num?)?.toInt() ?? 1,
      maxLevel: (map['max_level'] as num?)?.toInt() ?? 6,
      stageTitle: map['stage_title']?.toString() ?? 'Language Hub',
      tagBadge: map['tag_badge']?.toString() ?? 'Cohort',
      iconEmoji: map['icon_emoji']?.toString() ?? '💬',
      isActive: map['is_active'] as bool? ?? true,
      sortOrder: (map['sort_order'] as num?)?.toInt() ?? 0,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'group_id': groupId,
      'group_name': groupName,
      'min_level': minLevel,
      'max_level': maxLevel,
      'stage_title': stageTitle,
      'tag_badge': tagBadge,
      'icon_emoji': iconEmoji,
      'is_active': isActive,
      'sort_order': sortOrder,
    };
  }

  bool containsLevel(int level) => level >= minLevel && level <= maxLevel;
}

/// 🚀 Service to manage Dynamic Multi-Level English Hub WhatsApp Groups,
/// Auto-transition/graduation, and Custom Admin configurations.
class EnglishHubLevelGroupService {
  static final SupabaseClient _supabase = Supabase.instance.client;

  /// 🎯 Resolves the target avatar level according to the highest level of the bracket:
  /// - If 1-90 (all learners) -> Level 90
  /// - If 1-5 -> Level 5
  /// - If 6-11 -> Level 11
  /// - If 6-90 -> Level 90
  /// Whatever the group's maxLevel is, use that level's evolution avatar.
  static int getEnglishHubTargetLevel(String groupName,
      [int? explicitMaxLevel]) {
    if (explicitMaxLevel != null && explicitMaxLevel > 0) {
      return explicitMaxLevel.clamp(1, 90);
    }
    final match =
        RegExp(r'Lvl\s*(\d+)\s*[-–to\s]+\s*(\d+)', caseSensitive: false)
            .firstMatch(groupName);
    if (match != null) {
      final max = int.tryParse(match.group(2) ?? '90') ?? 90;
      return max.clamp(1, 90);
    }
    return 90;
  }

  static final Set<String> _knownHubGroupIds = {
    'english_hub_all_learners',
  };

  /// Register an English Hub group ID dynamically into known set
  static void registerHubGroupId(String? groupId) {
    if (groupId != null && groupId.isNotEmpty) {
      _knownHubGroupIds.add(groupId);
    }
  }

  /// Check whether a group ID or group Name corresponds to an English Hub group
  static bool isEnglishHub(String? groupId, {String? groupName}) {
    if (groupId != null && groupId.isNotEmpty) {
      if (groupId.startsWith('p:')) return false;
      final lowerId = groupId.toLowerCase();
      if (lowerId.contains('english_hub') ||
          lowerId.contains('english') ||
          lowerId.contains('hub')) {
        return true;
      }
      if (_knownHubGroupIds.contains(groupId)) {
        return true;
      }
    }
    if (groupName != null && groupName.isNotEmpty) {
      final lowerName = groupName.toLowerCase();
      if (lowerName.contains('announcement') ||
          lowerName.contains('public group')) {
        return false;
      }
      if (lowerName.contains('english hub') ||
          lowerName.contains('english learning') ||
          lowerName.contains('english practice') ||
          lowerName.contains('english') ||
          lowerName.contains('hub')) {
        return true;
      }
    }
    return false;
  }

  /// 🌟 Returns the VectorAvatarConfig corresponding to the group's highest level.
  static VectorAvatarConfig getEnglishHubAvatarConfig(String groupName,
      [int? explicitMaxLevel]) {
    final targetLevel = getEnglishHubTargetLevel(groupName, explicitMaxLevel);
    return VectorAvatarConfig.getEvolutionAvatarForStage(targetLevel);
  }

  /// Helper to convert long bracket names (e.g. English Hub (Lvl 1 - 5) or All Learners) into clean concise names like English Hub #1, English Hub #2
  static String cleanHubName(String name, [int? order]) {
    if (order != null && order > 0) {
      return 'English Hub #$order';
    }
    final trimmed = name.trim();
    if (trimmed.toLowerCase().contains('english hub')) {
      final numMatch = RegExp(r'#(\d+)').firstMatch(trimmed);
      if (numMatch != null) {
        return 'English Hub #${numMatch.group(1)}';
      }
      final lvlMatch =
          RegExp(r'lvl\s*(\d+)', caseSensitive: false).firstMatch(trimmed);
      if (lvlMatch != null) {
        final startLvl = int.tryParse(lvlMatch.group(1) ?? '1') ?? 1;
        final calcOrder = ((startLvl - 1) ~/ 5) + 1;
        return 'English Hub #$calcOrder';
      }
      return 'English Hub #1';
    }
    return name;
  }

  /// Default bracket specifications as defined in user audio directives:
  /// - Level 1 to 6
  /// - Level 6 to 11
  /// - 12 onwards in 5-level increments up to Day 90
  static const List<Map<String, dynamic>> kDefaultBrackets = [
    {
      'name': 'English Hub #1',
      'min': 1,
      'max': 5,
      'title': 'Rookie Foundations',
      'tag': 'A1 Beginner',
      'emoji': '🌱',
      'order': 1,
    },
    {
      'name': 'English Hub #2',
      'min': 6,
      'max': 11,
      'title': 'Intermediate Grammar',
      'tag': 'A2 Elementary',
      'emoji': '⚡',
      'order': 2,
    },
    {
      'name': 'English Hub #3',
      'min': 12,
      'max': 16,
      'title': 'Conversational Agility',
      'tag': 'B1 Threshold',
      'emoji': '🔥',
      'order': 3,
    },
    {
      'name': 'English Hub #4',
      'min': 17,
      'max': 21,
      'title': 'Public Speaking & Logic',
      'tag': 'B1 Intermediate',
      'emoji': '🗣️',
      'order': 4,
    },
    {
      'name': 'English Hub #5',
      'min': 22,
      'max': 26,
      'title': 'Idioms & Natural Flow',
      'tag': 'B2 Vantage',
      'emoji': '🎯',
      'order': 5,
    },
    {
      'name': 'English Hub #6',
      'min': 27,
      'max': 31,
      'title': 'Spontaneous Discourse',
      'tag': 'B2 Higher',
      'emoji': '💡',
      'order': 6,
    },
    {
      'name': 'English Hub #7',
      'min': 32,
      'max': 36,
      'title': 'Professional Oratory',
      'tag': 'B2+ Advanced',
      'emoji': '💼',
      'order': 7,
    },
    {
      'name': 'English Hub #8',
      'min': 37,
      'max': 41,
      'title': 'Rhetorical Eloquence',
      'tag': 'C1 Effective',
      'emoji': '🏛️',
      'order': 8,
    },
    {
      'name': 'English Hub #9',
      'min': 42,
      'max': 46,
      'title': 'Dialectic & Debate',
      'tag': 'C1 Expert',
      'emoji': '🏆',
      'order': 9,
    },
    {
      'name': 'English Hub #10',
      'min': 47,
      'max': 51,
      'title': 'Literature & Nuance',
      'tag': 'C1+ Elite',
      'emoji': '📜',
      'order': 10,
    },
    {
      'name': 'English Hub #11',
      'min': 52,
      'max': 56,
      'title': 'Master Communicator',
      'tag': 'C2 Mastery',
      'emoji': '✨',
      'order': 11,
    },
    {
      'name': 'English Hub #12',
      'min': 57,
      'max': 61,
      'title': 'Executive Statecraft',
      'tag': 'C2 Elite',
      'emoji': '👑',
      'order': 12,
    },
    {
      'name': 'English Hub #13',
      'min': 62,
      'max': 66,
      'title': 'Diplomatic Summit',
      'tag': 'C2 Sovereign',
      'emoji': '🌐',
      'order': 13,
    },
    {
      'name': 'English Hub (Lvl 67 - 70)',
      'min': 67,
      'max': 70,
      'title': 'Philosophical Dialectic',
      'tag': 'C2 Socratic',
      'emoji': '🪐',
      'order': 14,
    },
    {
      'name': 'English Hub (Lvl 71 - 80)',
      'min': 71,
      'max': 80,
      'title': 'Apex Oratory & Stewardship',
      'tag': 'C2+ Apex Council',
      'emoji': '🌌',
      'order': 15,
    },
    {
      'name': 'English Hub (Lvl 81 - 90)',
      'min': 81,
      'max': 90,
      'title': 'The Grand Council Summit',
      'tag': 'C2+ Sovereign Master',
      'emoji': '🎓',
      'order': 16,
    },
  ];

  /// Fetch all active level groups from Supabase, auto-seeding single unified hub if empty
  static Future<List<EnglishHubLevelGroup>> getLevelGroups(
      {bool activeOnly = true}) async {
    try {
      var query = _supabase.from('english_hub_level_groups').select('*');
      if (activeOnly) {
        query = query.eq('is_active', true);
      }
      final res = await query.order('min_level', ascending: true);
      var list =
          (res as List).map((m) => EnglishHubLevelGroup.fromMap(m)).toList();

      if (list.isEmpty) {
        await seedDefaultLevelGroups();
        var reQuery = _supabase.from('english_hub_level_groups').select('*');
        if (activeOnly) {
          reQuery = reQuery.eq('is_active', true);
        }
        final reRes = await reQuery.order('min_level', ascending: true);
        list = (reRes as List)
            .map((m) => EnglishHubLevelGroup.fromMap(m))
            .toList();
      }
      return list;
    } catch (e) {
      debugPrint('Error loading english_hub_level_groups: $e');
      // Fallback in-memory list (default single unified hub for all learners)
      return kPresetSingleUnifiedHub
          .map((b) => EnglishHubLevelGroup(
                id: 'fallback_${b['order']}',
                groupId: 'english_hub_lvl_${b['min']}_${b['max']}',
                groupName: b['name'] as String,
                minLevel: b['min'] as int,
                maxLevel: b['max'] as int,
                stageTitle: b['title'] as String,
                tagBadge: b['tag'] as String,
                iconEmoji: b['emoji'] as String,
                sortOrder: b['order'] as int,
              ))
          .toList();
    }
  }

  /// Provision default level groups into `groups` and `english_hub_level_groups`
  /// Defaults to Single Unified Hub (1 - 90) unless custom brackets provided
  static Future<void> seedDefaultLevelGroups(
      [List<Map<String, dynamic>>? brackets]) async {
    try {
      final toSeed = brackets ?? kPresetSingleUnifiedHub;
      final currentUserId = _supabase.auth.currentUser?.id;
      for (final b in toSeed) {
        final groupName = b['name'] as String;
        final minLvl = b['min'] as int;
        final maxLvl = b['max'] as int;
        final title = b['title'] as String;
        final tag = b['tag'] as String;
        final emoji = b['emoji'] as String;
        final order = b['order'] as int;

        // Check or create in `groups` table
        final existing = await _supabase
            .from('groups')
            .select('id')
            .eq('name', groupName)
            .limit(1);

        String groupId;
        if ((existing as List).isNotEmpty) {
          groupId = existing.first['id'].toString();
        } else {
          final newGroup = await _supabase
              .from('groups')
              .insert({
                'name': groupName,
                'description':
                    '$title (Level $minLvl to $maxLvl English Hub Practice)',
                'created_by': currentUserId,
                'is_public': true,
                'is_active': true,
              })
              .select('id')
              .single();
          groupId = newGroup['id'].toString();
        }

        // Upsert into `english_hub_level_groups`
        final existingLg = await _supabase
            .from('english_hub_level_groups')
            .select('id')
            .eq('group_name', groupName)
            .limit(1);

        if ((existingLg as List).isNotEmpty) {
          await _supabase.from('english_hub_level_groups').update({
            'group_id': groupId,
            'min_level': minLvl,
            'max_level': maxLvl,
            'stage_title': title,
            'tag_badge': tag,
            'icon_emoji': emoji,
            'is_active': true,
            'sort_order': order,
          }).eq('id', existingLg.first['id']);
        } else {
          await _supabase.from('english_hub_level_groups').insert({
            'group_id': groupId,
            'group_name': groupName,
            'min_level': minLvl,
            'max_level': maxLvl,
            'stage_title': title,
            'tag_badge': tag,
            'icon_emoji': emoji,
            'is_active': true,
            'sort_order': order,
          });
        }
      }
    } catch (e) {
      debugPrint('Error seeding default level groups: $e');
    }
  }

  /// Find the matching level group for a given user level
  static Future<EnglishHubLevelGroup> getGroupByLevel(int userLevel) async {
    final groups = await getLevelGroups(activeOnly: true);
    // Sort descending by minLevel so that when user reaches level 6, bracket 6-11 matches first
    final sorted = List<EnglishHubLevelGroup>.from(groups)
      ..sort((a, b) => b.minLevel.compareTo(a.minLevel));
    for (final g in sorted) {
      if (g.containsLevel(userLevel)) {
        return g;
      }
    }
    // Fallback: if user is beyond highest bracket, return highest
    if (sorted.isNotEmpty) {
      if (userLevel >= sorted.first.maxLevel) return sorted.first;
      return sorted.last;
    }
    return const EnglishHubLevelGroup(
      id: 'default',
      groupId: 'english_hub_all_learners',
      groupName: 'English Hub #1',
      minLevel: 1,
      maxLevel: 90,
      stageTitle: 'The Sovereign English Commonwealth',
      tagBadge: 'All 90 Levels',
      iconEmoji: '🌟',
    );
  }

  /// 🎯 Get current user learning level from SharedPreferences / Supabase
  static Future<int> resolveCurrentUserLevel() async {
    try {
      final user = _supabase.auth.currentUser;
      if (user != null) {
        try {
          final res = await _supabase
              .from('profile')
              .select('learning_day')
              .eq('user_id', user.id)
              .maybeSingle();
          if (res != null && res['learning_day'] != null) {
            return (res['learning_day'] as num).toInt().clamp(1, 90);
          }
        } catch (_) {}
      }

      final prefs = await SharedPreferences.getInstance();
      final uid = user?.id;
      final localStage =
          uid != null ? prefs.getInt('pocket_learning_user_stage_$uid') : null;
      final localDay =
          uid != null ? prefs.getInt('learning_last_completed_day_$uid') : null;
      final targetDay = (localStage != null && localStage > 0)
          ? localStage
          : ((localDay != null && localDay > 0) ? (localDay + 1) : 1);

      return targetDay.clamp(1, 90);
    } catch (_) {
      return 1;
    }
  }

  /// 🔍 Check if a user has an active manual group override assigned by Admin
  static Future<EnglishHubLevelGroup?> getUserManualAssignment(
      String userId) async {
    try {
      final res = await _supabase
          .from('english_hub_user_assignments')
          .select('group_id, level_group_id')
          .eq('user_id', userId)
          .maybeSingle();

      if (res != null) {
        final assignedGroupId = res['group_id']?.toString();
        if (assignedGroupId != null && assignedGroupId.isNotEmpty) {
          final allGroups = await getLevelGroups(activeOnly: false);
          for (final g in allGroups) {
            if (g.groupId == assignedGroupId ||
                g.id == res['level_group_id']?.toString()) {
              return g;
            }
          }
        }
      }
      return null;
    } catch (e) {
      debugPrint('Error getting user manual assignment: $e');
      return null;
    }
  }

  /// 👑 Admin Power: Manually assign/move any user to ANY English Hub group.
  /// User voice directive: "സാഹചര്യങ്ങൾക്ക് അനുസരിച്ച് എനിക്ക് വേറെ വേറെ ഗ്രൂപ്പിൽ ഇടാനും പറ്റണം.
  /// ഒരു യൂസർ ഇംഗ്ലീഷിന്റെ ഗ്രൂപ്പിൽ ഒറ്റ ഗ്രൂപ്പിൽ ഉണ്ടാവാൻ പറ്റുള്ളൂ. ഒരു യൂസർ രണ്ടു വട്ടം ഉണ്ടാവാൻ പറ്റില്ല."
  static Future<bool> assignUserToGroup({
    required String userId,
    required String targetGroupId,
    String? assignedBy,
    String? notes,
  }) async {
    try {
      final allGroups = await getLevelGroups(activeOnly: false);
      final targetGroup = allGroups.firstWhere(
        (g) => g.groupId == targetGroupId || g.id == targetGroupId,
        orElse: () => allGroups.first,
      );

      // 1. Record the manual override in `english_hub_user_assignments`
      await _supabase.from('english_hub_user_assignments').upsert({
        'user_id': userId,
        'group_id': targetGroup.groupId,
        'level_group_id': targetGroup.id,
        'assigned_by': assignedBy ?? _supabase.auth.currentUser?.id,
        'notes': notes,
        'updated_at': DateTime.now().toIso8601String(),
      });

      // 2. Resolve profileId
      final profRes = await _supabase
          .from('profile')
          .select('id')
          .eq('user_id', userId)
          .maybeSingle();
      final profileId = profRes?['id']?.toString() ?? userId;

      // 3. Remove user from ALL other English Hub groups (enforce SINGLE GROUP)
      final otherGroupIds = allGroups
          .where(
              (g) => g.groupId.isNotEmpty && g.groupId != targetGroup.groupId)
          .map((g) => g.groupId)
          .toList();

      if (otherGroupIds.isNotEmpty) {
        await _supabase
            .from('group_members')
            .update({'is_active': false})
            .eq('user_id', userId)
            .filter('group_id', 'in', '(${otherGroupIds.join(',')})');
      }

      // 4. Activate or insert user in the target group
      final existing = await _supabase
          .from('group_members')
          .select('id')
          .eq('group_id', targetGroup.groupId)
          .eq('user_id', userId)
          .maybeSingle();

      if (existing != null) {
        await _supabase
            .from('group_members')
            .update({'is_active': true}).eq('id', existing['id']);
      } else {
        await _supabase.from('group_members').insert({
          'group_id': targetGroup.groupId,
          'user_id': userId,
          'profile_id': profileId,
          'role': 'member',
          'is_active': true,
        });
      }

      return true;
    } catch (e) {
      debugPrint('Error assigning user to group: $e');
      return false;
    }
  }

  /// 🔄 Admin Power: Reset a user to automatic level-based routing
  static Future<bool> resetUserToAutoLevelRouting(String userId) async {
    try {
      await _supabase
          .from('english_hub_user_assignments')
          .delete()
          .eq('user_id', userId);

      final userLevel = await resolveCurrentUserLevel();
      await ensureUserInLevelGroup(userLevel: userLevel, userId: userId);
      return true;
    } catch (e) {
      debugPrint('Error resetting user to auto routing: $e');
      return false;
    }
  }

  /// 📋 Get list of learners with their current English Hub group and manual assignment status
  static Future<List<Map<String, dynamic>>> getLearnersWithHubGroups(
      {String searchQuery = ''}) async {
    try {
      var query = _supabase.from('profile').select(
          'id, user_id, name, profile_image_url, learning_day, verified');

      if (searchQuery.trim().isNotEmpty) {
        query = query.ilike('name', '%${searchQuery.trim()}%');
      }
      final profiles = await query.limit(50);
      final allGroups = await getLevelGroups(activeOnly: false);
      final groupMap = {for (final g in allGroups) g.groupId: g};

      // Fetch manual assignments
      final userIds = (profiles as List)
          .map((p) => p['user_id']?.toString() ?? '')
          .where((id) => id.isNotEmpty)
          .toList();

      Map<String, String> assignments = {};
      if (userIds.isNotEmpty) {
        final assignRes = await _supabase
            .from('english_hub_user_assignments')
            .select('user_id, group_id')
            .filter('user_id', 'in', '(${userIds.join(',')})');
        for (final a in (assignRes as List)) {
          assignments[a['user_id'].toString()] = a['group_id'].toString();
        }
      }

      // Fetch active group memberships in English Hub groups
      Map<String, String> activeMemberships = {};
      final allHubGroupIds =
          allGroups.map((g) => g.groupId).where((id) => id.isNotEmpty).toList();
      if (userIds.isNotEmpty && allHubGroupIds.isNotEmpty) {
        final memRes = await _supabase
            .from('group_members')
            .select('user_id, group_id')
            .eq('is_active', true)
            .filter('user_id', 'in', '(${userIds.join(',')})')
            .filter('group_id', 'in', '(${allHubGroupIds.join(',')})');
        for (final m in (memRes as List)) {
          activeMemberships[m['user_id'].toString()] = m['group_id'].toString();
        }
      }

      final result = <Map<String, dynamic>>[];
      for (final p in profiles) {
        final uid = p['user_id']?.toString() ?? '';
        final manualGroupId = assignments[uid];
        final activeGroupId = activeMemberships[uid];

        final assignedGroup =
            manualGroupId != null ? groupMap[manualGroupId] : null;
        final currentGroup =
            activeGroupId != null ? groupMap[activeGroupId] : null;

        result.add({
          'profile': p,
          'user_id': uid,
          'is_manual': manualGroupId != null,
          'assigned_group': assignedGroup,
          'current_group': currentGroup,
        });
      }
      return result;
    } catch (e) {
      debugPrint('Error getting learners with hub groups: $e');
      return [];
    }
  }

  /// 🚪 Auto-Transition & Enforce Single Level Group Membership:
  /// Prioritizes Admin Manual Assignment, then falls back to userLevel.
  /// Guarantees that user is ONLY in ONE active English Hub group.
  static Future<EnglishHubLevelGroup> ensureUserInLevelGroup({
    required int userLevel,
    required String userId,
    String? profileId,
    bool forceLevelMatch = false,
  }) async {
    // 1. If forceLevelMatch is true (e.g. testing or level up), clear manual override so cohort moves dynamically!
    if (forceLevelMatch) {
      try {
        await _supabase
            .from('english_hub_user_assignments')
            .delete()
            .eq('user_id', userId);
      } catch (_) {}
    }

    final manualGroup =
        forceLevelMatch ? null : await getUserManualAssignment(userId);
    final targetGroup = manualGroup ?? await getGroupByLevel(userLevel);
    final allGroups = await getLevelGroups(activeOnly: false);

    try {
      // 2. Resolve profileId if null
      String effectiveProfileId = profileId ?? '';
      if (effectiveProfileId.isEmpty) {
        final profRes = await _supabase
            .from('profile')
            .select('id')
            .eq('user_id', userId)
            .maybeSingle();
        effectiveProfileId = profRes?['id']?.toString() ?? userId;
      }

      // 3. Deactivate from ALL other English Hub groups (enforce SINGLE GROUP)
      final otherGroupIds = allGroups
          .where(
              (g) => g.groupId.isNotEmpty && g.groupId != targetGroup.groupId)
          .map((g) => g.groupId)
          .toList();

      if (otherGroupIds.isNotEmpty) {
        await _supabase
            .from('group_members')
            .update({'is_active': false})
            .eq('user_id', userId)
            .filter('group_id', 'in', '(${otherGroupIds.join(',')})');
      }

      // 4. Ensure active membership in target group
      if (targetGroup.groupId.isNotEmpty) {
        final existingMember = await _supabase
            .from('group_members')
            .select('id, is_active')
            .eq('group_id', targetGroup.groupId)
            .eq('user_id', userId)
            .maybeSingle();

        if (existingMember != null) {
          if (existingMember['is_active'] != true) {
            await _supabase
                .from('group_members')
                .update({'is_active': true}).eq('id', existingMember['id']);
          }
        } else {
          await _supabase.from('group_members').insert({
            'group_id': targetGroup.groupId,
            'user_id': userId,
            'profile_id': effectiveProfileId,
            'role': 'member',
            'is_active': true,
          });
        }
      }
    } catch (e) {
      debugPrint('Error in ensureUserInLevelGroup: $e');
    }

    return targetGroup;
  }

  static const int autoAssignSoftCap = 999999;
  static const int manualSwitchHardCap = 999999;

  static Future<void> saveManualHubSelection({
    required String userId,
    required String groupId,
    required String groupName,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('pm_manual_hub_group_id_$userId', groupId);
      await prefs.setString('pm_manual_hub_group_name_$userId', groupName);
    } catch (_) {}
  }

  static Future<Map<String, String>?> getManualHubSelection(
      String userId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final gid = prefs.getString('pm_manual_hub_group_id_$userId');
      final gName = prefs.getString('pm_manual_hub_group_name_$userId');
      if (gid != null && gid.isNotEmpty) {
        return {'groupId': gid, 'groupName': gName ?? 'Community Hub'};
      }
    } catch (_) {}
    return null;
  }

  static Future<void> clearManualHubSelection(String userId) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('pm_manual_hub_group_id_$userId');
      await prefs.remove('pm_manual_hub_group_name_$userId');
    } catch (_) {}
  }

  static String _hubPrefixForName(String groupName) {
    if (groupName == PocketPublicGroupControlService.publicGroupName ||
        groupName == PocketPublicGroupControlService.legacyPublicGroupName) {
      return 'Announcement Group';
    }
    if (groupName.startsWith('Arabic Hub')) return 'Arabic Hub%';
    if (groupName.startsWith('German Hub')) return 'German Hub%';
    if (groupName.startsWith('PSC Hub')) return 'PSC Hub%';
    if (groupName.startsWith('Hindi Hub')) return 'Hindi Hub%';
    return 'English Hub%';
  }

  /// Leave other rooms ONLY within the same track category (e.g. English Hub 1 -> English Hub 2),
  /// allowing users to stay joined across English, Arabic, German, and PSC simultaneously.
  static Future<void> _leaveSameCategoryOtherHubGroups(
      String userId, String keepGroupId, String keepGroupName) async {
    try {
      final prefix = _hubPrefixForName(keepGroupName);
      final Set<String> hubIds = {};

      if (prefix == 'English Hub%') {
        final allEnglishGroups = await getLevelGroups(activeOnly: false);
        for (final g in allEnglishGroups) {
          if (g.groupId.isNotEmpty && g.groupId != keepGroupId) {
            hubIds.add(g.groupId);
          }
        }
      }

      final shardedRes = await _supabase
          .from('groups')
          .select('id')
          .ilike('name', prefix);
      for (final row in (shardedRes as List)) {
        final gid = row['id']?.toString() ?? '';
        if (gid.isNotEmpty && gid != keepGroupId) hubIds.add(gid);
      }

      if (hubIds.isNotEmpty) {
        await _supabase
            .from('group_members')
            .update({'is_active': false})
            .eq('user_id', userId)
            .eq('is_active', true)
            .filter('group_id', 'in', '(${hubIds.join(',')})');
      }
    } catch (e) {
      debugPrint('Error in _leaveSameCategoryOtherHubGroups: $e');
    }
  }

  /// 🌐 Track-Aware Hub Group Routing (English Hub ↔ PSC Hub ↔ German Hub ↔ Arabic Hub):
  /// Auto-shards rooms at 400 active members, respects sticky manual hub selection,
  /// and guarantees 1 active Hub group per user.
  static Future<EnglishHubLevelGroup> ensureUserInTrackHubGroup({
    required String userId,
    String? profileId,
    int? userLevel,
  }) async {
    // 1. Respect sticky manual hub selection if user picked a specific Hub room from Directory
    final manual = await getManualHubSelection(userId);
    if (manual != null) {
      final mId = manual['groupId']!;
      final mName = manual['groupName']!;
      await _leaveSameCategoryOtherHubGroups(userId, mId, mName);
      await _ensureActiveMemberRow(
          userId: userId, profileId: profileId, groupId: mId);
      registerHubGroupId(mId);
      return EnglishHubLevelGroup(
        id: 'manual_$mId',
        groupId: mId,
        groupName: mName,
        minLevel: 1,
        maxLevel: 90,
        stageTitle: mName,
        tagBadge: 'Selected Hub',
        iconEmoji: (mName == PocketPublicGroupControlService.publicGroupName ||
                mName == PocketPublicGroupControlService.legacyPublicGroupName)
            ? '📢'
            : (mName.contains('Arabic')
                ? '🇸🇦'
                : (mName.contains('German')
                    ? '🇩🇪'
                    : (mName.contains('PSC')
                        ? '📚'
                        : (mName.contains('Hindi') ? '🇮🇳' : '🌐')))),
      );
    }

    // 📢 Announcement Group Mode override: when Admin enables Public Mode and no temporary
    // manual hub is chosen for this visit, route straight into 'Announcement Group'.
    if (PocketPublicGroupControlService.publicModeEnabledNotifier.value) {
      String pubGroupId = '';
      try {
        final pubRows = await _supabase
            .from('groups')
            .select('id, name')
            .inFilter('name', [
              PocketPublicGroupControlService.publicGroupName,
              PocketPublicGroupControlService.legacyPublicGroupName,
            ])
            .order('created_at', ascending: true)
            .limit(1);
        final list = List<Map<String, dynamic>>.from(pubRows as List);
        if (list.isNotEmpty) {
          pubGroupId = list.first['id'].toString();
          if (list.first['name']?.toString() !=
              PocketPublicGroupControlService.publicGroupName) {
            try {
              await _supabase.from('groups').update({
                'name': PocketPublicGroupControlService.publicGroupName,
                'description':
                    'Official Announcements (Master Admin Broadcast)',
              }).eq('id', pubGroupId);
            } catch (_) {}
          }
        } else {
          final inserted = await _supabase
              .from('groups')
              .insert({
                'name': PocketPublicGroupControlService.publicGroupName,
                'description':
                    'Official Announcements (Master Admin Broadcast)',
                'created_by': userId,
                'is_public': true,
                'is_active': true,
              })
              .select('id')
              .single();
          pubGroupId = inserted['id'].toString();
        }
        // Do NOT register Announcement Group in _knownHubGroupIds so robots never auto-reply there!
        await _ensureActiveMemberRow(
            userId: userId, profileId: profileId, groupId: pubGroupId);
        // Sync all existing app users into the Announcement / Public group
        syncAllUsersIntoAnnouncementGroup(pubGroupId);
      } catch (e) {
        debugPrint('Error joining Announcement Group: $e');
      }
      if (pubGroupId.isNotEmpty) {
        return EnglishHubLevelGroup(
          id: 'public_group',
          groupId: pubGroupId,
          groupName: PocketPublicGroupControlService.publicGroupName,
          minLevel: 1,
          maxLevel: 90,
          stageTitle: 'Announcement Group',
          tagBadge: 'Official Broadcast',
          iconEmoji: '📢',
        );
      }
    }

    final track = PocketLearningTrackService.currentTrack;
    final bool isPsc = track == PocketLearningTrackService.trackPsc;
    final bool isGerman = track == PocketLearningTrackService.trackGerman;
    final bool isArabic = track == PocketLearningTrackService.trackArabic;
    final bool isHindi = track == PocketLearningTrackService.trackHindi;

    final targetBaseName = isPsc
        ? 'PSC Hub'
        : (isGerman
            ? 'German Hub'
            : (isArabic
                ? 'Arabic Hub'
                : (isHindi
                    ? 'Hindi Hub'
                    : 'English Hub (All Learners • Lvl 1 - 90)')));
    final targetDesc = isPsc
        ? 'Kerala PSC Aspirants Community Hub'
        : (isGerman
            ? 'German Learners Community Hub'
            : (isArabic
                ? 'Arabic Learners Community Hub'
                : (isHindi
                    ? 'Hindi 21-Day Learners Community Hub'
                    : 'All Learners (Level 1 - 90) Community Hub')));

    String targetGroupId = '';
    String targetGroupName = targetBaseName;
    try {
      // Find base room for this track (e.g. 'English Hub (All Learners • Lvl 1 - 90)', 'Arabic Hub', 'German Hub', 'PSC Hub', 'Hindi Hub')
      var exactRoom = await _supabase
          .from('groups')
          .select('id, name, active_member_count')
          .eq('name', targetBaseName)
          .order('created_at', ascending: true)
          .limit(1);
      var rooms = List<Map<String, dynamic>>.from(exactRoom as List);
      if (rooms.isEmpty && targetBaseName.startsWith('English Hub')) {
        final fallbackRoom = await _supabase
            .from('groups')
            .select('id, name, active_member_count')
            .ilike('name', 'English Hub%All Learners%')
            .order('created_at', ascending: true)
            .limit(1);
        rooms = List<Map<String, dynamic>>.from(fallbackRoom as List);
      }

      if (rooms.isNotEmpty) {
        targetGroupId = rooms.first['id'].toString();
        targetGroupName = rooms.first['name'].toString();
      } else {
        targetGroupName = targetBaseName;
        final inserted = await _supabase
            .from('groups')
            .insert({
              'name': targetGroupName,
              'description': targetDesc,
              'created_by': userId,
              'is_public': true,
              'is_active': true,
            })
            .select('id')
            .single();
        targetGroupId = inserted['id'].toString();
      }

      registerHubGroupId(targetGroupId);
      await _leaveSameCategoryOtherHubGroups(
          userId, targetGroupId, targetGroupName);
      await _ensureActiveMemberRow(
          userId: userId, profileId: profileId, groupId: targetGroupId);
      if (!isPsc && !isGerman && !isArabic && !isHindi && targetGroupId.isNotEmpty) {
        consolidateAllEnglishHubMembersIntoSingleGroup(targetGroupId);
      }
    } catch (e) {
      debugPrint('Error in ensureUserInTrackHubGroup ($targetBaseName): $e');
    }

    return EnglishHubLevelGroup(
      id: isPsc
          ? 'psc_hub'
          : (isGerman
              ? 'german_hub'
              : (isArabic
                  ? 'arabic_hub'
                  : (isHindi ? 'hindi_hub' : 'english_hub'))),
      groupId: targetGroupId,
      groupName: targetGroupName,
      minLevel: 1,
      maxLevel: 90,
      stageTitle: isPsc
          ? 'Kerala PSC Hub'
          : (isGerman
              ? 'Deutsch Hub'
              : (isArabic
                  ? 'Arabic Hub'
                  : (isHindi ? 'Hindi Hub' : 'English Hub'))),
      tagBadge: isPsc
          ? 'PSC Aspirants'
          : (isGerman
              ? 'A1–C1 Learners'
              : (isArabic
                  ? 'Arabic Learners'
                  : (isHindi ? 'Hindi 21-Day' : 'English Learners'))),
      iconEmoji: isPsc
          ? '📚'
          : (isGerman ? '🇩🇪' : (isArabic ? '🇸🇦' : (isHindi ? '🇮🇳' : '🌐'))),
    );
  }

  static Future<void> _ensureActiveMemberRow({
    required String userId,
    String? profileId,
    required String groupId,
  }) async {
    if (userId.isEmpty || groupId.isEmpty) return;
    String effectiveProfileId = profileId ?? '';
    if (effectiveProfileId.isEmpty) {
      final profRes = await _supabase
          .from('profile')
          .select('id')
          .eq('user_id', userId)
          .maybeSingle();
      effectiveProfileId = profRes?['id']?.toString() ?? userId;
    }
    final existingMember = await _supabase
        .from('group_members')
        .select('id, is_active')
        .eq('group_id', groupId)
        .eq('user_id', userId)
        .maybeSingle();
    if (existingMember != null) {
      if (existingMember['is_active'] != true) {
        await _supabase
            .from('group_members')
            .update({'is_active': true}).eq('id', existingMember['id']);
      }
    } else {
      await _supabase.from('group_members').insert({
        'group_id': groupId,
        'user_id': userId,
        'profile_id': effectiveProfileId,
        'role': 'member',
        'is_active': true,
      });
    }
  }

  static DateTime? _lastAnnouncementSyncAt;
  static DateTime? _lastEnglishConsolidationAt;

  /// 📢 Ensure all existing users from `profile` are members of the Announcement / Public Group
  static Future<void> syncAllUsersIntoAnnouncementGroup(
      String pubGroupId) async {
    if (pubGroupId.isEmpty) return;
    final now = DateTime.now();
    if (_lastAnnouncementSyncAt != null &&
        now.difference(_lastAnnouncementSyncAt!).inMinutes < 5) {
      return;
    }
    _lastAnnouncementSyncAt = now;
    try {
      final List profiles = [];
      int pOffset = 0;
      while (pOffset < 10000) {
        final page = await _supabase
            .from('profile')
            .select('id, user_id')
            .range(pOffset, pOffset + 999);
        final batch = page as List;
        profiles.addAll(batch);
        if (batch.length < 1000) break;
        pOffset += 1000;
      }

      final existingUids = <String>{};
      int mOffset = 0;
      while (mOffset < 10000) {
        final page = await _supabase
            .from('group_members')
            .select('user_id')
            .eq('group_id', pubGroupId)
            .range(mOffset, mOffset + 999);
        final batch = page as List;
        for (final e in batch) {
          final u = e['user_id']?.toString() ?? '';
          if (u.isNotEmpty) existingUids.add(u);
        }
        if (batch.length < 1000) break;
        mOffset += 1000;
      }

      final toInsert = <Map<String, dynamic>>[];
      for (final p in profiles) {
        final uid = p['user_id']?.toString() ?? '';
        final pid = p['id']?.toString() ?? uid;
        if (uid.isEmpty || existingUids.contains(uid)) continue;
        existingUids.add(uid);
        toInsert.add({
          'group_id': pubGroupId,
          'user_id': uid,
          'profile_id': pid,
          'role': 'member',
          'is_active': true,
        });
      }

      for (int i = 0; i < toInsert.length; i += 200) {
        final batch = toInsert.sublist(
            i, (i + 200 > toInsert.length) ? toInsert.length : i + 200);
        try {
          await _supabase.from('group_members').upsert(
                batch,
                onConflict: 'group_id,user_id',
                ignoreDuplicates: true,
              );
        } catch (_) {
          try {
            await _supabase.from('group_members').insert(batch);
          } catch (_) {}
        }
      }

      final totalCount =
          profiles.length > existingUids.length ? profiles.length : existingUids.length;
      await _supabase
          .from('groups')
          .update({'active_member_count': totalCount})
          .eq('id', pubGroupId);
    } catch (e) {
      debugPrint('syncAllUsersIntoAnnouncementGroup error: $e');
    }
  }

  static DateTime? _lastMultiHubAutoSweepAt;

  /// ⚡ Background sweep across ALL 5 Community Hubs (English, Arabic, German, PSC, Hindi)
  /// so Admin automated lessons & Q&As keep every hub active without needing to visit each manually.
  /// Rolling window (same rule as the DB trigger): once a group holds
  /// [maxMessages] rows, delete ONLY the oldest [deleteOldest]; the newest
  /// rows always stay. Safety net only — the Supabase trigger
  /// `trim_group_messages_rolling_window` is the primary mechanism.
  static Future<void> trimHubMessagesIfOverLimit(String groupId,
      {int maxMessages = 600, int deleteOldest = 300}) async {
    if (groupId.isEmpty) return;
    try {
      final countRes = await _supabase
          .from('group_messages')
          .select('id')
          .eq('group_id', groupId)
          .count(CountOption.exact);
      if (countRes.count < maxMessages) return;
      final oldest = await _supabase
          .from('group_messages')
          .select('id')
          .eq('group_id', groupId)
          .order('created_at', ascending: true)
          .limit(deleteOldest);
      final idsToDelete = (oldest as List)
          .map((r) => r['id']?.toString() ?? '')
          .where((id) => id.isNotEmpty)
          .toList();
      for (int i = 0; i < idsToDelete.length; i += 100) {
        final chunk = idsToDelete.sublist(
            i, (i + 100 > idsToDelete.length) ? idsToDelete.length : i + 100);
        await _supabase.from('group_messages').delete().inFilter('id', chunk);
      }
    } catch (e) {
      debugPrint('trimHubMessagesIfOverLimit error: $e');
    }
  }

  static Future<void> triggerBackgroundAllHubsAdminAutomation() async {
    final now = DateTime.now();
    if (_lastMultiHubAutoSweepAt != null &&
        now.difference(_lastMultiHubAutoSweepAt!).inSeconds < 18) {
      return;
    }
    _lastMultiHubAutoSweepAt = now;
    try {
      final rows = await _supabase
          .from('groups')
          .select('id, name')
          .inFilter('name', [
            'English Hub (All Learners • Lvl 1 - 90)',
            'Arabic Hub',
            'German Hub',
            'PSC Hub',
            'Hindi Hub',
          ]);
      final prefs = await SharedPreferences.getInstance();
      for (final row in (rows as List)) {
        final gid = row['id']?.toString() ?? '';
        final gName = row['name']?.toString() ?? '';
        if (gid.isEmpty) continue;
        final enabled = prefs.getBool('hub_admin_automation_enabled_$gid') ?? true;
        if (!enabled) continue;

        final lastKey = 'hub_admin_idle_last_ts_$gid';
        final lastMs = prefs.getInt(lastKey) ?? 0;
        if (now.millisecondsSinceEpoch - lastMs <
            const Duration(seconds: 15).inMilliseconds) {
          continue;
        }

        final lower = gName.toLowerCase();
        final track = lower.contains('arabic')
            ? 'Arabic'
            : (lower.contains('german')
                ? 'German'
                : (lower.contains('psc')
                    ? 'Kerala PSC'
                    : (lower.contains('hindi') ? 'Hindi' : 'English')));
        final idxKey = 'hub_admin_idle_idx_$gid';
        final idx = prefs.getInt(idxKey) ?? 0;
        final lessons = HubAutomationContentBank.getAdminLessons(track);
        final slot = (idx % lessons.length) + 1;
        final msgText =
            '📅 Practice #$slot:\n${lessons[(slot - 1) % lessons.length]}';

        await _supabase.from('group_messages').insert({
          'group_id': gid,
          'sender_id': PocketMateService.masterAdminUserId,
          'message_text': msgText,
          'message_type': 'text',
          'created_at': now.toIso8601String(),
          'metadata': {
            'is_admin_hub_automation': true,
            'automation_type': 'multi_hub_slot_$slot',
            'sender_name': 'Musab Hira (Admin)',
            'admin_avatar': true,
          },
        });
        await prefs.setInt(lastKey, now.millisecondsSinceEpoch);
        await prefs.setInt(idxKey, idx + 1);
        await trimHubMessagesIfOverLimit(gid);
      }
    } catch (e) {
      debugPrint('triggerBackgroundAllHubsAdminAutomation error: $e');
    }
  }

  /// 🌐 Consolidate all legacy English Hub groups' members into the single unified English Hub group
  static Future<void> consolidateAllEnglishHubMembersIntoSingleGroup(
      String targetEnglishGroupId) async {
    if (targetEnglishGroupId.isEmpty) return;
    final now = DateTime.now();
    if (_lastEnglishConsolidationAt != null &&
        now.difference(_lastEnglishConsolidationAt!).inMinutes < 5) {
      return;
    }
    _lastEnglishConsolidationAt = now;
    try {
      final allEngGroups = await _supabase
          .from('groups')
          .select('id, name')
          .ilike('name', 'English Hub%');
      final legacyIds = (allEngGroups as List)
          .map((g) => g['id']?.toString() ?? '')
          .where((id) => id.isNotEmpty && id != targetEnglishGroupId)
          .toList();

      final targetUids = <String>{};
      int tOffset = 0;
      while (tOffset < 10000) {
        final page = await _supabase
            .from('group_members')
            .select('user_id')
            .eq('group_id', targetEnglishGroupId)
            .range(tOffset, tOffset + 999);
        final batch = page as List;
        for (final m in batch) {
          final u = m['user_id']?.toString() ?? '';
          if (u.isNotEmpty) targetUids.add(u);
        }
        if (batch.length < 1000) break;
        tOffset += 1000;
      }

      if (legacyIds.isNotEmpty) {
        final List legacyMembers = [];
        int lOffset = 0;
        while (lOffset < 10000) {
          final page = await _supabase
              .from('group_members')
              .select('user_id, profile_id')
              .inFilter('group_id', legacyIds)
              .range(lOffset, lOffset + 999);
          final batch = page as List;
          legacyMembers.addAll(batch);
          if (batch.length < 1000) break;
          lOffset += 1000;
        }
        final toInsert = <Map<String, dynamic>>[];
        for (final m in legacyMembers) {
          final uid = m['user_id']?.toString() ?? '';
          final pid = m['profile_id']?.toString() ?? uid;
          if (uid.isEmpty || targetUids.contains(uid)) continue;
          targetUids.add(uid);
          toInsert.add({
            'group_id': targetEnglishGroupId,
            'user_id': uid,
            'profile_id': pid,
            'role': 'member',
            'is_active': true,
          });
        }
        for (int i = 0; i < toInsert.length; i += 200) {
          final batch = toInsert.sublist(
              i, (i + 200 > toInsert.length) ? toInsert.length : i + 200);
          try {
            await _supabase.from('group_members').insert(batch);
          } catch (_) {}
        }
      }

      await _supabase
          .from('groups')
          .update({'active_member_count': targetUids.length})
          .eq('id', targetEnglishGroupId);
    } catch (e) {
      debugPrint('consolidateAllEnglishHubMembersIntoSingleGroup error: $e');
    }
  }

  /// 📋 Fetch all Community Hub groups across English, Arabic, German, and PSC with active member counts
  static Future<List<Map<String, dynamic>>> getAllTrackHubsDirectory({
    String? currentUserId,
  }) async {
    final List<Map<String, dynamic>> items = [];
    final Set<String> seenGroupIds = {};

    try {
      final currentEmail =
          _supabase.auth.currentUser?.email?.toLowerCase().trim() ?? '';
      final isHira = currentEmail == 'hira@gmail.com';
      // Fetch the 5 main Hub groups + Announcement Group (hidden for hira@gmail.com)
      final trackRes = await _supabase
          .from('groups')
          .select('id, name, description, active_member_count')
          .inFilter('name', [
            if (!isHira) PocketPublicGroupControlService.publicGroupName,
            if (!isHira) PocketPublicGroupControlService.legacyPublicGroupName,
            'English Hub (All Learners • Lvl 1 - 90)',
            'English Hub',
            'Arabic Hub',
            'German Hub',
            'PSC Hub',
            'Hindi Hub'
          ])
          .order('created_at', ascending: true);

      final List<Map<String, dynamic>> shardedRows =
          List<Map<String, dynamic>>.from(trackRes as List);

      // Prefer the live App Store English Hub ('English Hub (All Learners • Lvl 1 - 90)') as the sole English Hub
      final hasLiveEnglish = shardedRows.any((r) =>
          (r['name']?.toString() ?? '') ==
          'English Hub (All Learners • Lvl 1 - 90)');
      if (hasLiveEnglish) {
        shardedRows.removeWhere(
            (r) => (r['name']?.toString() ?? '') == 'English Hub');
        final engRow = shardedRows.firstWhere((r) =>
            (r['name']?.toString() ?? '') ==
            'English Hub (All Learners • Lvl 1 - 90)');
        final engId = engRow['id']?.toString() ?? '';
        if (engId.isNotEmpty) {
          unawaited(consolidateAllEnglishHubMembersIntoSingleGroup(engId));
        }
      }
      final pubIdx = shardedRows.indexWhere((r) {
        final n = r['name']?.toString() ?? '';
        return n == PocketPublicGroupControlService.publicGroupName ||
            n == PocketPublicGroupControlService.legacyPublicGroupName;
      });
      if (pubIdx >= 0) {
        final pubId = shardedRows[pubIdx]['id']?.toString() ?? '';
        if (pubId.isNotEmpty) {
          unawaited(syncAllUsersIntoAnnouncementGroup(pubId));
        }
      }

      // Ensure at least 1 base room exists for Announcement Group, English, Arabic, German, PSC, and Hindi
      const baseDefs = [
        {
          'name': 'Announcement Group',
          'category': 'Announcement',
          'emoji': '📢',
          'desc': 'Official Announcements (Master Admin Broadcast)',
        },
        {
          'name': 'English Hub (All Learners • Lvl 1 - 90)',
          'category': 'English',
          'emoji': '🌐',
          'desc': 'All Learners (Level 1 - 90) Community Hub',
        },
        {
          'name': 'Arabic Hub',
          'category': 'Arabic',
          'emoji': '🇸🇦',
          'desc': 'Arabic Learners Community Hub',
        },
        {
          'name': 'German Hub',
          'category': 'German',
          'emoji': '🇩🇪',
          'desc': 'German Learners Community Hub',
        },
        {
          'name': 'PSC Hub',
          'category': 'PSC',
          'emoji': '📚',
          'desc': 'Kerala PSC Aspirants Community Hub',
        },
        {
          'name': 'Hindi Hub',
          'category': 'Hindi',
          'emoji': '🇮🇳',
          'desc': 'Hindi 21-Day Learners Community Hub',
        },
      ];

      for (final def in baseDefs) {
        final prefix = def['name']!;
        final hasAny = shardedRows
            .any((r) => (r['name']?.toString() ?? '').startsWith(prefix));
        if (!hasAny && currentUserId != null && currentUserId.isNotEmpty) {
          try {
            final inserted = await _supabase
                .from('groups')
                .insert({
                  'name': prefix,
                  'description': def['desc'],
                  'created_by': currentUserId,
                  'is_public': true,
                  'is_active': true,
                })
                .select('id, name, description, active_member_count')
                .single();
            shardedRows.add(Map<String, dynamic>.from(inserted));
          } catch (_) {}
        }
      }

      final Set<String> seenCategories = {};
      for (final row in shardedRows) {
        final gid = row['id']?.toString() ?? '';
        final name = row['name']?.toString() ?? '';
        if (gid.isEmpty || seenGroupIds.contains(gid)) continue;
        if (name.contains('(Lvl') &&
            name != 'English Hub (All Learners • Lvl 1 - 90)') continue;
        final cat = (name == PocketPublicGroupControlService.publicGroupName ||
                name == PocketPublicGroupControlService.legacyPublicGroupName)
            ? 'Announcement'
            : (name.startsWith('Arabic')
                ? 'Arabic'
                : (name.startsWith('German')
                    ? 'German'
                    : (name.startsWith('PSC')
                        ? 'PSC'
                        : (name.startsWith('Hindi') ? 'Hindi' : 'English'))));
        // Guarantee strictly 1 group per category (so English never shows 2 groups!)
        if (seenCategories.contains(cat)) continue;
        seenCategories.add(cat);
        seenGroupIds.add(gid);
        final emoji = cat == 'Announcement'
            ? '📢'
            : (cat == 'Arabic'
                ? '🇸🇦'
                : (cat == 'German'
                    ? '🇩🇪'
                    : (cat == 'PSC'
                        ? '📚'
                        : (cat == 'Hindi' ? '🇮🇳' : '🌐'))));
        final cnt = (row['active_member_count'] as num?)?.toInt() ?? 0;
        items.add({
          'groupId': gid,
          'groupName': cat == 'Announcement'
              ? PocketPublicGroupControlService.publicGroupName
              : name,
          'category': cat,
          'emoji': emoji,
          'subtitle': row['description']?.toString() ?? '$cat Community Hub',
          'memberCount': cnt,
          'softCap': autoAssignSoftCap,
          'hardCap': manualSwitchHardCap,
          'isHouseFull': cnt >= manualSwitchHardCap,
        });
      }

      // Sync active_member_count & user's active memberships in fast queries
      if (seenGroupIds.isNotEmpty) {
        final grpCounts = await _supabase
            .from('groups')
            .select('id, active_member_count')
            .filter('id', 'in', '(${seenGroupIds.join(',')})');
        final Map<String, int> countMap = {};
        for (final r in (grpCounts as List)) {
          countMap[r['id'].toString()] =
              (r['active_member_count'] as num?)?.toInt() ?? 0;
        }

        final Set<String> joinedGroupIds = {};
        if (currentUserId != null && currentUserId.isNotEmpty) {
          final myMemberships = await _supabase
              .from('group_members')
              .select('group_id')
              .eq('user_id', currentUserId)
              .eq('is_active', true)
              .filter('group_id', 'in', '(${seenGroupIds.join(',')})');
          for (final m in (myMemberships as List)) {
            joinedGroupIds.add(m['group_id'].toString());
          }
        }

        for (final item in items) {
          final gid = item['groupId']?.toString() ?? '';
          final cnt = countMap[gid] ?? 0;
          item['memberCount'] = cnt;
          item['softCap'] = autoAssignSoftCap;
          item['hardCap'] = manualSwitchHardCap;
          item['isHouseFull'] = false;
          item['isJoined'] = joinedGroupIds.contains(gid);
        }
      }
    } catch (e) {
      debugPrint('Error loading getAllTrackHubsDirectory: $e');
    }

    return items;
  }

  /// 🔀 Leave old Hub groups and switch into any selected Hub group (600 hard cap)
  static Future<Map<String, dynamic>> joinSpecificHubGroup({
    required String userId,
    String? profileId,
    required String groupId,
    required String groupName,
  }) async {
    if (userId.isEmpty || groupId.isEmpty) {
      return {'success': false, 'error': 'Invalid user or group'};
    }
    try {
      // Keep membership across all Hub groups so switching Hubs is instant
      // and RLS never hides messages from previously visited Hubs.
      await _ensureActiveMemberRow(
          userId: userId, profileId: profileId, groupId: groupId);
      await saveManualHubSelection(
        userId: userId,
        groupId: groupId,
        groupName: groupName,
      );
      registerHubGroupId(groupId);
      return {'success': true};
    } catch (e) {
      debugPrint('Error in joinSpecificHubGroup: $e');
      return {'success': false, 'error': e.toString()};
    }
  }

  /// ⚙️ Admin: Create Custom Level Bracket Group
  static Future<EnglishHubLevelGroup?> createCustomLevelGroup({
    required String groupName,
    required int minLevel,
    required int maxLevel,
    required String stageTitle,
    required String tagBadge,
    required String iconEmoji,
  }) async {
    try {
      final currentUserId = _supabase.auth.currentUser?.id;

      // 1. Create in `groups` table
      final newGroup = await _supabase
          .from('groups')
          .insert({
            'name': groupName,
            'description':
                '$stageTitle (Level $minLevel to $maxLevel English Hub Cohort)',
            'created_by': currentUserId,
            'is_public': true,
            'is_active': true,
          })
          .select('id')
          .single();

      final groupId = newGroup['id'].toString();

      // 2. Insert into `english_hub_level_groups`
      final record = await _supabase
          .from('english_hub_level_groups')
          .insert({
            'group_id': groupId,
            'group_name': groupName,
            'min_level': minLevel,
            'max_level': maxLevel,
            'stage_title': stageTitle,
            'tag_badge': tagBadge,
            'icon_emoji': iconEmoji,
            'is_active': true,
            'sort_order': minLevel,
          })
          .select()
          .single();

      return EnglishHubLevelGroup.fromMap(record);
    } catch (e) {
      debugPrint('Error creating custom level group: $e');
      return null;
    }
  }

  /// ⚙️ Admin: Update Level Group Range / Info
  static Future<bool> updateLevelGroup({
    required String id,
    required String groupId,
    required String groupName,
    required int minLevel,
    required int maxLevel,
    required String stageTitle,
    required String tagBadge,
    required String iconEmoji,
    required bool isActive,
  }) async {
    try {
      await _supabase.from('english_hub_level_groups').update({
        'group_name': groupName,
        'min_level': minLevel,
        'max_level': maxLevel,
        'stage_title': stageTitle,
        'tag_badge': tagBadge,
        'icon_emoji': iconEmoji,
        'is_active': isActive,
        'sort_order': minLevel,
      }).eq('id', id);

      if (groupId.isNotEmpty) {
        await _supabase.from('groups').update({
          'name': groupName,
          'description':
              '$stageTitle (Level $minLevel to $maxLevel English Hub)',
          'is_active': isActive,
        }).eq('id', groupId);
      }
      return true;
    } catch (e) {
      debugPrint('Error updating level group: $e');
      return false;
    }
  }

  /// ⚙️ Admin: Delete / Archive Level Group
  static Future<bool> deleteLevelGroup(
      {required String id, String? groupId}) async {
    try {
      await _supabase.from('english_hub_level_groups').delete().eq('id', id);
      if (groupId != null && groupId.isNotEmpty) {
        await _supabase
            .from('groups')
            .update({'is_active': false}).eq('id', groupId);
        await _supabase
            .from('group_members')
            .update({'is_active': false}).eq('group_id', groupId);
      }
      return true;
    } catch (e) {
      debugPrint('Error deleting level group: $e');
      return false;
    }
  }

  /// 📊 Get Member Count for a group
  static Future<int> getGroupMemberCount(String groupId) async {
    try {
      if (groupId.isEmpty) return 0;
      final res = await _supabase
          .from('group_members')
          .select('id')
          .eq('group_id', groupId)
          .eq('is_active', true);
      return (res as List).length;
    } catch (_) {
      return 0;
    }
  }

  /// 👥 Get active members of a level group with profile info
  static Future<List<Map<String, dynamic>>> getGroupMembersWithLevel(
      String groupId) async {
    try {
      if (groupId.isEmpty) return [];
      final res = await _supabase
          .from('group_members')
          .select(
              'id, user_id, role, joined_at, profile:profile_id(id, name, profile_image_url, learning_day)')
          .eq('group_id', groupId)
          .eq('is_active', true)
          .order('joined_at', ascending: false)
          .limit(50);
      return List<Map<String, dynamic>>.from(res as List);
    } catch (e) {
      debugPrint('Error fetching group members with level: $e');
      return [];
    }
  }

  /// 🌟 Preset: Single Unified Mega Hub (Lvl 1 - 90)
  static const List<Map<String, dynamic>> kPresetSingleUnifiedHub = [
    {
      'name': 'English Hub (All Learners • Lvl 1 - 90)',
      'min': 1,
      'max': 90,
      'title': 'The Sovereign English Commonwealth',
      'tag': 'All 90 Levels',
      'emoji': '🌟',
      'order': 1,
    },
  ];

  /// 🎯 Preset: 2 Mega Cohorts (Lvl 1 - 35 Foundations & Lvl 36 - 90 Mastery)
  static const List<Map<String, dynamic>> kPresetTwoMegaCohorts = [
    {
      'name': 'English Hub (Lvl 1 - 35)',
      'min': 1,
      'max': 35,
      'title': 'Foundations & Conversational Agility',
      'tag': 'A1 to B2 Fluency',
      'emoji': '🌱',
      'order': 1,
    },
    {
      'name': 'English Hub (Lvl 36 - 90)',
      'min': 36,
      'max': 90,
      'title': 'Advanced Oratory & Planetary Statecraft',
      'tag': 'C1 to C2 Mastery',
      'emoji': '👑',
      'order': 2,
    },
  ];

  /// 🏆 Preset: 3 Cohorts (1 - 30 Beginner, 31 - 60 Intermediate, 61 - 90 Master)
  static const List<Map<String, dynamic>> kPresetThreeCohorts = [
    {
      'name': 'English Hub (Lvl 1 - 30)',
      'min': 1,
      'max': 30,
      'title': 'Rookie to Conversationalist',
      'tag': 'A1-B1 Stages',
      'emoji': '🌱',
      'order': 1,
    },
    {
      'name': 'English Hub (Lvl 31 - 60)',
      'min': 31,
      'max': 60,
      'title': 'Professional Oratory & Debate',
      'tag': 'B2-C1 Stages',
      'emoji': '💼',
      'order': 2,
    },
    {
      'name': 'English Hub (Lvl 61 - 90)',
      'min': 61,
      'max': 90,
      'title': 'The Sovereign Council Summit',
      'tag': 'C2 Master',
      'emoji': '🎓',
      'order': 3,
    },
  ];

  /// ⚡ Dynamic Re-Partitioning Engine:
  /// User voice directive: "ചില സമയത്ത് ഒന്നോട്ട് 90 വരെയുള്ള ആൾക്കാര് ഫുൾ ലെവൽ ഉള്ള ആൾക്കാര് ഒറ്റ ഗ്രൂപ്പിലേക്ക്
  /// കാണിക്കേണ്ട സാഹചര്യം വരുമ്പോൾ അഡ്മിനിൽ പെട്ടെന്ന് മാറ്റി കഴിഞ്ഞുകഴിഞ്ഞാൽ ആ രീതിക്ക് അവർ മാറണം!
  /// ഒന്നോട്ട് 35 വരെയുള്ളവർ ഒരു ഗ്രൂപ്പിൽ, 35 മുതൽ 90 വരെയുള്ളവർ വേറെ ഗ്രൂപ്പിൽ... സ്പ്ലിറ്റ് ആവുകയും വേണം,
  /// മറ്റേ ഗ്രൂപ്പിൽ നിന്ന് അവർ ലെഫ്റ്റ് ആയിട്ട് ഈ ഗ്രൂപ്പിലേക്ക് വരണം!"
  static Future<bool> applyCohortPartitionPlan(
      List<Map<String, dynamic>> plan) async {
    try {
      final currentUserId = _supabase.auth.currentUser?.id;
      final newLevelGroups = <EnglishHubLevelGroup>[];

      // 1. Ensure each bracket in plan exists in `groups` and `english_hub_level_groups`
      for (int i = 0; i < plan.length; i++) {
        final b = plan[i];
        final groupName = b['name'] as String;
        final minLvl = b['min'] as int;
        final maxLvl = b['max'] as int;
        final title = b['title'] as String? ?? 'English Hub Cohort';
        final tag = b['tag'] as String? ?? 'Cohort';
        final emoji = b['emoji'] as String? ?? '💬';
        final order = b['order'] as int? ?? (i + 1);

        // Check or create in `groups` table
        final existingGroup = await _supabase
            .from('groups')
            .select('id')
            .eq('name', groupName)
            .limit(1);

        String groupId;
        if ((existingGroup as List).isNotEmpty) {
          groupId = existingGroup.first['id'].toString();
          await _supabase.from('groups').update({
            'name': groupName,
            'description':
                '$title (Level $minLvl to $maxLvl English Hub Practice)',
            'is_active': true,
          }).eq('id', groupId);
        } else {
          final newGroup = await _supabase
              .from('groups')
              .insert({
                'name': groupName,
                'description':
                    '$title (Level $minLvl to $maxLvl English Hub Practice)',
                'created_by': currentUserId,
                'is_public': true,
                'is_active': true,
              })
              .select('id')
              .single();
          groupId = newGroup['id'].toString();
        }

        // Upsert into `english_hub_level_groups` with is_active = true
        final existingLg = await _supabase
            .from('english_hub_level_groups')
            .select('id')
            .eq('group_name', groupName)
            .limit(1);

        String levelGroupId;
        if ((existingLg as List).isNotEmpty) {
          levelGroupId = existingLg.first['id'].toString();
          await _supabase.from('english_hub_level_groups').update({
            'group_id': groupId,
            'min_level': minLvl,
            'max_level': maxLvl,
            'stage_title': title,
            'tag_badge': tag,
            'icon_emoji': emoji,
            'is_active': true,
            'sort_order': order,
          }).eq('id', levelGroupId);
        } else {
          final inserted = await _supabase
              .from('english_hub_level_groups')
              .insert({
                'group_id': groupId,
                'group_name': groupName,
                'min_level': minLvl,
                'max_level': maxLvl,
                'stage_title': title,
                'tag_badge': tag,
                'icon_emoji': emoji,
                'is_active': true,
                'sort_order': order,
              })
              .select('id')
              .single();
          levelGroupId = inserted['id'].toString();
        }

        newLevelGroups.add(EnglishHubLevelGroup(
          id: levelGroupId,
          groupId: groupId,
          groupName: groupName,
          minLevel: minLvl,
          maxLevel: maxLvl,
          stageTitle: title,
          tagBadge: tag,
          iconEmoji: emoji,
          isActive: true,
          sortOrder: order,
        ));
      }

      // 2. Deactivate any existing level groups that are NOT part of this new plan
      final activeGroupNames = plan.map((p) => p['name'] as String).toList();
      final allDbGroups = await _supabase
          .from('english_hub_level_groups')
          .select('id, group_name, group_id');
      for (final g in (allDbGroups as List)) {
        final gName = g['group_name'].toString();
        if (!activeGroupNames.contains(gName)) {
          await _supabase
              .from('english_hub_level_groups')
              .update({'is_active': false}).eq('id', g['id']);
          final obsoleteGroupId = g['group_id']?.toString();
          if (obsoleteGroupId != null && obsoleteGroupId.isNotEmpty) {
            await _supabase
                .from('groups')
                .update({'is_active': false}).eq('id', obsoleteGroupId);
            await _supabase
                .from('group_members')
                .update({'is_active': false}).eq('group_id', obsoleteGroupId);
          }
        }
      }

      // 3. Re-partition all learners across the new cohorts immediately!
      final profiles =
          await _supabase.from('profile').select('id, user_id, learning_day');
      final manualAssignments = await _supabase
          .from('english_hub_user_assignments')
          .select('user_id');
      final manuallyAssignedUserIds = (manualAssignments as List)
          .map((m) => m['user_id']?.toString() ?? '')
          .toSet();

      final allHubGroupRows =
          await _supabase.from('english_hub_level_groups').select('group_id');
      final allHubGroupIds = (allHubGroupRows as List)
          .map((r) => r['group_id']?.toString() ?? '')
          .where((id) => id.isNotEmpty)
          .toList();

      for (final p in (profiles as List)) {
        final userId = p['user_id']?.toString() ?? '';
        final profileId = p['id']?.toString() ?? userId;
        if (userId.isEmpty) continue;

        // Skip users with active manual admin override
        if (manuallyAssignedUserIds.contains(userId)) continue;

        final learningDay = (p['learning_day'] as num?)?.toInt() ?? 1;

        // Find matching group from new plan (descending match)
        EnglishHubLevelGroup? matchedGroup;
        final sortedNew = List<EnglishHubLevelGroup>.from(newLevelGroups)
          ..sort((a, b) => b.minLevel.compareTo(a.minLevel));
        for (final g in sortedNew) {
          if (g.containsLevel(learningDay)) {
            matchedGroup = g;
            break;
          }
        }
        matchedGroup ??= sortedNew.isNotEmpty ? sortedNew.first : null;
        if (matchedGroup == null) continue;

        // Deactivate old English Hub memberships
        final otherGroupIds = allHubGroupIds
            .where((gid) => gid != matchedGroup!.groupId)
            .toList();

        if (otherGroupIds.isNotEmpty) {
          await _supabase
              .from('group_members')
              .update({'is_active': false})
              .eq('user_id', userId)
              .filter('group_id', 'in', '(${otherGroupIds.join(',')})');
        }

        // Activate or insert in new matched group
        final existingMember = await _supabase
            .from('group_members')
            .select('id')
            .eq('group_id', matchedGroup.groupId)
            .eq('user_id', userId)
            .maybeSingle();

        if (existingMember != null) {
          await _supabase
              .from('group_members')
              .update({'is_active': true}).eq('id', existingMember['id']);
        } else {
          await _supabase.from('group_members').insert({
            'group_id': matchedGroup.groupId,
            'user_id': userId,
            'profile_id': profileId,
            'role': 'member',
            'is_active': true,
          });
        }
      }

      return true;
    } catch (e) {
      debugPrint('Error applying cohort partition plan: $e');
      return false;
    }
  }

  /// 🎲 SHUFFLE & DYNAMIC ROOM BALANCING (User Audio Directives)
  ///
  /// 1. Strict Student vs Adult separation (Students only in student hub, adults only in adult hub).
  /// 2. Mixed levels in rooms (Levels 1–90 mixed naturally).
  /// 3. Max capacity target (e.g. 50 active learners per room, minimum 10-25).
  /// 4. When a user taps "🎲 SHUFFLE", or when their current room is inactive,
  ///    silently and seamlessly migrate them to another active room without disturbing others!
  /// 5. Scalable to 1 Million+ users without manual admin intervention.
  static Future<EnglishHubLevelGroup> shuffleAndAssignEnglishHubGroup({
    required String userId,
    bool isStudentMode = false,
    bool isPscMode = false,
    bool isGermanMode = false,
    bool forceNewRoom = false,
    String? currentGroupId,
  }) async {
    try {
      final String prefix = isPscMode
          ? 'psc_hub'
          : (isGermanMode
              ? 'german_hub'
              : (isStudentMode ? 'student_english_hub' : 'english_hub'));
      final String baseTitle = isPscMode
          ? 'PSC Hub 🏛️'
          : (isGermanMode
              ? 'German Hub 🇩🇪'
              : (isStudentMode ? 'English Hub (Students)' : 'English Hub'));

      // 1. Fetch all active groups with this prefix
      var dbGroups = await _supabase
          .from('groups')
          .select('id, name, is_active')
          .like('id', '$prefix%')
          .eq('is_active', true);

      List<Map<String, dynamic>> candidateGroups =
          List<Map<String, dynamic>>.from(dbGroups as List);

      // If no rooms exist at all, initialize Group 1 immediately!
      if (candidateGroups.isEmpty) {
        final initialGroupId = '${prefix}_group_1';
        try {
          await _supabase.from('groups').upsert({
            'id': initialGroupId,
            'name': '$baseTitle • Group 1',
            'is_active': true,
            'created_at': DateTime.now().toIso8601String(),
          });
        } catch (_) {}

        candidateGroups = [
          {'id': initialGroupId, 'name': '$baseTitle • Group 1'}
        ];
      }

      // 2. Count active members in candidate groups (Limit to max 50 per room)
      final candidateIds =
          candidateGroups.map((g) => g['id'].toString()).toList();
      final memberCountsRes = await _supabase
          .from('group_members')
          .select('group_id')
          .filter('group_id', 'in', '(${candidateIds.join(',')})')
          .eq('is_active', true);

      final Map<String, int> counts = {};
      for (final r in (memberCountsRes as List)) {
        final gid = r['group_id']?.toString() ?? '';
        counts[gid] = (counts[gid] ?? 0) + 1;
      }

      // If user wants to shuffle to a different room, exclude their current room
      List<Map<String, dynamic>> eligible = candidateGroups.where((g) {
        final gid = g['id'].toString();
        if (forceNewRoom &&
            currentGroupId != null &&
            gid == currentGroupId &&
            candidateGroups.length > 1) {
          return false;
        }
        return (counts[gid] ?? 0) < 50; // Room capacity limit: max 50
      }).toList();

      String targetGroupId;
      String targetGroupName;

      if (eligible.isNotEmpty) {
        // Pick an eligible room with good activity (or random among eligible for organic distribution)
        eligible.shuffle();
        final selected = eligible.first;
        targetGroupId = selected['id'].toString();
        targetGroupName = selected['name']?.toString() ?? baseTitle;
      } else {
        // All existing rooms are full (> 50)! Auto-scale and provision next group!
        final nextGroupNumber = candidateGroups.length + 1;
        targetGroupId = '${prefix}_group_$nextGroupNumber';
        targetGroupName = '$baseTitle • Group $nextGroupNumber';

        try {
          await _supabase.from('groups').insert({
            'id': targetGroupId,
            'name': targetGroupName,
            'is_active': true,
            'created_at': DateTime.now().toIso8601String(),
          });
        } catch (e) {
          debugPrint('EnglishHub auto-provisioning room note: $e');
        }
      }

      // Register dynamically into known hub groups set
      registerHubGroupId(targetGroupId);

      // 3. Resolve profile ID
      final profRes = await _supabase
          .from('profile')
          .select('id')
          .eq('user_id', userId)
          .maybeSingle();
      final profileId = profRes?['id']?.toString() ?? userId;

      // 4. Leave/Deactivate from all other English Hub rooms (Enforce Single Room Membership)
      // Note: User audio explicitly requested silent migration - no left/joined messages needed!
      if (candidateIds.isNotEmpty) {
        await _supabase
            .from('group_members')
            .update({'is_active': false})
            .eq('user_id', userId)
            .filter('group_id', 'in', '(${candidateIds.join(',')})');
      }

      // 5. Activate or insert membership into the target room
      final existing = await _supabase
          .from('group_members')
          .select('id')
          .eq('group_id', targetGroupId)
          .eq('user_id', userId)
          .maybeSingle();

      if (existing != null) {
        await _supabase
            .from('group_members')
            .update({'is_active': true}).eq('id', existing['id']);
      } else {
        await _supabase.from('group_members').insert({
          'group_id': targetGroupId,
          'user_id': userId,
          'profile_id': profileId,
          'role': 'member',
          'is_active': true,
        });
      }

      return EnglishHubLevelGroup(
        id: targetGroupId,
        groupId: targetGroupId,
        groupName: targetGroupName,
        minLevel: 1,
        maxLevel: 90,
        stageTitle: isStudentMode
            ? 'Student English Commonwealth'
            : 'The Sovereign English Commonwealth',
        tagBadge: 'Active Cohort',
        iconEmoji: isPscMode
            ? '🏛️'
            : (isGermanMode ? '🇩🇪' : (isStudentMode ? '🎓' : '🌟')),
      );
    } catch (e) {
      debugPrint('Error in shuffleAndAssignEnglishHubGroup: $e');
      final fallbackId = isPscMode
          ? 'psc_hub_group_1'
          : (isGermanMode
              ? 'german_hub_group_1'
              : (isStudentMode
                  ? 'student_english_hub_group_1'
                  : 'english_hub_all_learners'));
      return EnglishHubLevelGroup(
        id: fallbackId,
        groupId: fallbackId,
        groupName: isPscMode
            ? 'PSC Hub 🏛️'
            : (isGermanMode
                ? 'German Hub 🇩🇪'
                : (isStudentMode ? 'English Hub (Students)' : 'English Hub')),
        minLevel: 1,
        maxLevel: 90,
        stageTitle: isPscMode
            ? 'Kerala PSC Community'
            : (isGermanMode
                ? 'German Learners Community'
                : 'Language Community'),
        tagBadge: 'All Learners',
        iconEmoji: isPscMode ? '🏛️' : (isGermanMode ? '🇩🇪' : '💬'),
      );
    }
  }

  /// 🔍 Fetch the user's current assigned English/PSC/German Hub group (or assign if not joined yet)
  static Future<EnglishHubLevelGroup> getOrAssignEnglishHubGroup({
    required String userId,
    bool isStudentMode = false,
    bool isPscMode = false,
    bool isGermanMode = false,
  }) async {
    try {
      final prefix = isPscMode
          ? 'psc_hub'
          : (isGermanMode
              ? 'german_hub'
              : (isStudentMode ? 'student_english_hub' : 'english_hub'));

      // Check existing active membership
      final activeRes = await _supabase
          .from('group_members')
          .select('group_id, groups:group_id(id, name, is_active)')
          .eq('user_id', userId)
          .eq('is_active', true)
          .like('group_id', '$prefix%')
          .maybeSingle();

      if (activeRes != null && activeRes['group_id'] != null) {
        final gId = activeRes['group_id'].toString();
        final gData = activeRes['groups'] as Map<String, dynamic>?;
        final gName = gData?['name']?.toString() ??
            (isStudentMode ? 'English Hub (Students)' : 'English Hub');

        registerHubGroupId(gId);

        return EnglishHubLevelGroup(
          id: gId,
          groupId: gId,
          groupName: gName,
          minLevel: 1,
          maxLevel: 90,
          stageTitle: isStudentMode
              ? 'Student English Commonwealth'
              : 'The Sovereign English Commonwealth',
          tagBadge: 'Active Room',
          iconEmoji: isStudentMode ? '🎓' : '🌟',
        );
      }

      // Not assigned yet: run shuffle & balance!
      return await shuffleAndAssignEnglishHubGroup(
        userId: userId,
        isStudentMode: isStudentMode,
        isPscMode: isPscMode,
        isGermanMode: isGermanMode,
      );
    } catch (e) {
      debugPrint('Error in getOrAssignEnglishHubGroup: $e');
      return await shuffleAndAssignEnglishHubGroup(
        userId: userId,
        isStudentMode: isStudentMode,
        isPscMode: isPscMode,
        isGermanMode: isGermanMode,
      );
    }
  }
}
