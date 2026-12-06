import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '/backend/supabase/supabase.dart';

class LuxuryHomeModel {
  final String id;
  final String slug;
  final String name;
  final String subtitle;
  final int tier;
  final int basePricePs;
  final int currentPricePs;
  final int flipCount;
  final int extraQuestions;
  final String? currentOwnerId;
  final String currentOwnerName;
  final String? currentOwnerAvatar;
  final DateTime? updatedAt;

  bool get isUnclaimed => currentOwnerId == null || currentOwnerId!.isEmpty;

  const LuxuryHomeModel({
    required this.id,
    required this.slug,
    required this.name,
    required this.subtitle,
    required this.tier,
    required this.basePricePs,
    required this.currentPricePs,
    required this.flipCount,
    required this.extraQuestions,
    required this.currentOwnerId,
    required this.currentOwnerName,
    this.currentOwnerAvatar,
    this.updatedAt,
  });

  factory LuxuryHomeModel.fromJson(Map<String, dynamic> json) {
    return LuxuryHomeModel(
      id: (json['id'] ?? '').toString(),
      slug: (json['slug'] ?? '').toString(),
      name: (json['name'] ?? '').toString(),
      subtitle: (json['subtitle'] ?? '').toString(),
      tier: (json['tier'] as num?)?.toInt() ?? 1,
      basePricePs: (json['base_price_ps'] as num?)?.toInt() ?? 400,
      currentPricePs: (json['current_price_ps'] as num?)?.toInt() ?? 400,
      flipCount: (json['flip_count'] as num?)?.toInt() ?? 0,
      extraQuestions: (json['extra_questions'] as num?)?.toInt() ?? 2,
      currentOwnerId: json['current_owner_id']?.toString(),
      currentOwnerName:
          (json['current_owner_name'] ?? 'Unclaimed').toString(),
      currentOwnerAvatar: json['current_owner_avatar']?.toString(),
      updatedAt: json['updated_at'] != null
          ? DateTime.tryParse(json['updated_at'].toString())
          : null,
    );
  }
}

class LuxuryHomeDeedModel {
  final String id;
  final String homeId;
  final String? fromUserId;
  final String? fromUserName;
  final String toUserId;
  final String toUserName;
  final String? toUserAvatar;
  final String acquisitionType; // 'genesis_admin', 'buy_ps', 'attack_capture'
  final int pricePs;
  final DateTime createdAt;

  const LuxuryHomeDeedModel({
    required this.id,
    required this.homeId,
    this.fromUserId,
    this.fromUserName,
    required this.toUserId,
    required this.toUserName,
    this.toUserAvatar,
    required this.acquisitionType,
    required this.pricePs,
    required this.createdAt,
  });

  factory LuxuryHomeDeedModel.fromJson(Map<String, dynamic> json) {
    return LuxuryHomeDeedModel(
      id: (json['id'] ?? '').toString(),
      homeId: (json['home_id'] ?? '').toString(),
      fromUserId: json['from_user_id']?.toString(),
      fromUserName: json['from_user_name']?.toString(),
      toUserId: (json['to_user_id'] ?? '').toString(),
      toUserName: (json['to_user_name'] ?? 'Player').toString(),
      toUserAvatar: json['to_user_avatar']?.toString(),
      acquisitionType: (json['acquisition_type'] ?? 'buy_ps').toString(),
      pricePs: (json['price_ps'] as num?)?.toInt() ?? 0,
      createdAt: json['created_at'] != null
          ? (DateTime.tryParse(json['created_at'].toString()) ?? DateTime.now())
          : DateTime.now(),
    );
  }
}

class LuxuryHomeService {
  LuxuryHomeService._internal();
  static final LuxuryHomeService instance = LuxuryHomeService._internal();

  final ValueNotifier<List<LuxuryHomeModel>> homesNotifier =
      ValueNotifier<List<LuxuryHomeModel>>([]);

  DateTime? _lastFetch;

  List<LuxuryHomeModel> get cachedHomes => homesNotifier.value;

  Future<List<LuxuryHomeModel>> fetchAllLuxuryHomes({
    bool forceRefresh = false,
  }) async {
    if (!forceRefresh &&
        homesNotifier.value.isNotEmpty &&
        _lastFetch != null &&
        DateTime.now().difference(_lastFetch!).inSeconds < 15) {
      return homesNotifier.value;
    }

    try {
      final rows = await SupaFlow.client
          .from('luxury_homes')
          .select()
          .order('tier', ascending: false);

      final parsed = (rows as List)
          .map((e) => LuxuryHomeModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();

      homesNotifier.value = parsed;
      _lastFetch = DateTime.now();
      return parsed;
    } catch (e) {
      debugPrint('LuxuryHomeService.fetchAllLuxuryHomes error: $e');
      return homesNotifier.value;
    }
  }

  LuxuryHomeModel? getCachedOwnedHomeForUser(String userId) {
    if (userId.isEmpty) return null;
    final matches = homesNotifier.value
        .where((h) => h.currentOwnerId == userId)
        .toList()
      ..sort((a, b) => b.tier.compareTo(a.tier));
    return matches.isNotEmpty ? matches.first : null;
  }

  Future<LuxuryHomeModel?> fetchOwnedHomeForUser(
    String userId, {
    bool forceRefresh = true,
  }) async {
    if (userId.isEmpty) return null;
    final list = await fetchAllLuxuryHomes(forceRefresh: forceRefresh);
    final matches = list.where((h) => h.currentOwnerId == userId).toList()
      ..sort((a, b) => b.tier.compareTo(a.tier));
    return matches.isNotEmpty ? matches.first : null;
  }

  Future<List<LuxuryHomeDeedModel>> fetchDeedsForHome(String homeId) async {
    try {
      final rows = await SupaFlow.client
          .from('luxury_home_deeds')
          .select()
          .eq('home_id', homeId)
          .order('created_at', ascending: false);

      return (rows as List)
          .map(
              (e) => LuxuryHomeDeedModel.fromJson(Map<String, dynamic>.from(e)))
          .toList();
    } catch (e) {
      debugPrint('LuxuryHomeService.fetchDeedsForHome error: $e');
      return [];
    }
  }

  Future<Map<String, dynamic>> _resolveCurrentUserIdentity() async {
    final user = SupaFlow.client.auth.currentUser;
    final uid = user?.id ?? '';
    String name = (user?.userMetadata?['name'] ??
            user?.userMetadata?['full_name'] ??
            'Player')
        .toString();
    String? avatar;

    if (uid.isNotEmpty) {
      try {
        final prof = await SupaFlow.client
            .from('profile')
            .select('name, profile_image_url')
            .eq('user_id', uid)
            .maybeSingle();
        if (prof != null) {
          final pName = prof['name']?.toString().trim();
          if (pName != null && pName.isNotEmpty) {
            name = pName;
          }
          avatar = prof['profile_image_url']?.toString();
        }
      } catch (_) {}
    }

    return {'id': uid, 'name': name, 'avatar': avatar};
  }

  Future<Map<String, dynamic>> buyLuxuryHome(LuxuryHomeModel home) async {
    try {
      final me = await _resolveCurrentUserIdentity();
      final uid = me['id']?.toString() ?? '';
      if (uid.isEmpty) {
        return {'success': false, 'error': 'Please sign in first.'};
      }

      final res = await SupaFlow.client.rpc(
        'buy_luxury_home',
        params: {
          'p_home_id': home.id,
          'p_buyer_id': uid,
          'p_buyer_name': me['name'],
          'p_buyer_avatar': me['avatar'],
        },
      );

      final result = res is Map
          ? Map<String, dynamic>.from(res)
          : <String, dynamic>{'success': false, 'error': 'Unexpected response'};

      if (result['success'] == true) {
        final newPs = (result['new_buyer_ps'] as num?)?.toInt();
        if (newPs != null) {
          final prefs = await SharedPreferences.getInstance();
          await prefs.setInt('user_pocket_score', newPs);
        }
        await fetchAllLuxuryHomes(forceRefresh: true);
      }

      return result;
    } catch (e) {
      debugPrint('LuxuryHomeService.buyLuxuryHome error: $e');
      return {'success': false, 'error': e.toString()};
    }
  }

  Future<Map<String, dynamic>> captureLuxuryHome(LuxuryHomeModel home) async {
    try {
      final me = await _resolveCurrentUserIdentity();
      final uid = me['id']?.toString() ?? '';
      if (uid.isEmpty) {
        return {'success': false, 'error': 'User not logged in'};
      }

      final res = await SupaFlow.client.rpc(
        'capture_luxury_home',
        params: {
          'p_home_id': home.id,
          'p_attacker_id': uid,
          'p_attacker_name': me['name'],
          'p_attacker_avatar': me['avatar'],
        },
      );

      final result = res is Map
          ? Map<String, dynamic>.from(res)
          : <String, dynamic>{'success': false, 'error': 'Unexpected response'};

      if (result['success'] == true) {
        await fetchAllLuxuryHomes(forceRefresh: true);
      }

      return result;
    } catch (e) {
      debugPrint('LuxuryHomeService.captureLuxuryHome error: $e');
      return {'success': false, 'error': e.toString()};
    }
  }
}
