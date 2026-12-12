import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:pocket_mates_app/custom_code/widgets/admin_auth_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/subscription_page.dart';

/// 🎛️ Remote feature flag for Random Voice Calls.
///
/// Source of truth is the `app_feature_flags` table (default OFF). Every
/// matchmaking / call RPC re-checks the same flag server-side, so hiding the
/// buttons here is only the UX layer - the backend blocks calls too.
class PocketAudioCallFeatureService {
  PocketAudioCallFeatureService._();

  static const String publicFlagKey = 'voice_call';
  static const String adminTestFlagKey = 'voice_call_admin_test';

  static final ValueNotifier<bool> enabledNotifier = ValueNotifier<bool>(false);
  static final ValueNotifier<bool> adminTestOnlyNotifier =
      ValueNotifier<bool>(false);
  static DateTime? _lastFetch;
  static Future<void>? _inflight;

  /// Synchronous check used by every UI entry point.
  static bool canShowAudioCall() {
    if (Supabase.instance.client.auth.currentUser == null) return false;
    if (enabledNotifier.value) return true;
    if (adminTestOnlyNotifier.value && AdminAuthService.isCurrentMasterAdmin()) {
      return true;
    }
    return false;
  }

  /// Listenable that fires whenever visibility may have changed.
  static Listenable get listenable =>
      Listenable.merge([enabledNotifier, adminTestOnlyNotifier]);

  static Future<void> refresh({bool force = false}) {
    final last = _lastFetch;
    if (!force &&
        last != null &&
        DateTime.now().difference(last) < const Duration(seconds: 60)) {
      return Future.value();
    }
    return _inflight ??= _fetch().whenComplete(() => _inflight = null);
  }

  static Future<void> _fetch() async {
    try {
      final rows = await Supabase.instance.client
          .from('app_feature_flags')
          .select('key, enabled')
          .inFilter('key', [publicFlagKey, adminTestFlagKey]);
      var pub = false;
      var test = false;
      for (final r in rows) {
        if (r['key'] == publicFlagKey) pub = r['enabled'] == true;
        if (r['key'] == adminTestFlagKey) test = r['enabled'] == true;
      }
      enabledNotifier.value = pub;
      adminTestOnlyNotifier.value = test;
      _lastFetch = DateTime.now();
    } catch (e) {
      // Fail closed: if the flag can't be read the feature stays hidden.
      debugPrint('PocketAudioCallFeatureService refresh error: $e');
      enabledNotifier.value = false;
      adminTestOnlyNotifier.value = false;
    }
  }

  static Future<void> setEnabled(bool enabled) async {
    await Supabase.instance.client.rpc('admin_set_feature_flag',
        params: {'p_key': publicFlagKey, 'p_enabled': enabled});
    enabledNotifier.value = enabled;
  }

  static Future<void> setAdminTestOnly(bool enabled) async {
    await Supabase.instance.client.rpc('admin_set_feature_flag',
        params: {'p_key': adminTestFlagKey, 'p_enabled': enabled});
    adminTestOnlyNotifier.value = enabled;
  }

  /// Admin dashboard: this month's usage vs the Cloudflare safety cap.
  static Future<Map<String, dynamic>?> fetchMonthlyUsage() async {
    try {
      final res =
          await Supabase.instance.client.rpc('admin_voice_usage_summary');
      return Map<String, dynamic>.from(res as Map);
    } catch (e) {
      debugPrint('fetchMonthlyUsage error: $e');
      return null;
    }
  }
}

/// Snapshot of the caller's plan and today's usage (from `get_voice_call_status`).
class VoiceCallStatus {
  final bool enabled;
  final bool capReached;
  final bool isVip;
  final int callsUsed;
  final int? callsLimit;
  final int skipsUsed;
  final int? skipsLimit;
  final int maxSeconds;

  const VoiceCallStatus({
    required this.enabled,
    required this.capReached,
    required this.isVip,
    required this.callsUsed,
    required this.callsLimit,
    required this.skipsUsed,
    required this.skipsLimit,
    required this.maxSeconds,
  });

  factory VoiceCallStatus.fromJson(Map<String, dynamic> j) => VoiceCallStatus(
        enabled: j['enabled'] == true,
        capReached: j['cap_reached'] == true,
        isVip: j['is_vip'] == true,
        callsUsed: (j['calls_used'] as num?)?.toInt() ?? 0,
        callsLimit: (j['calls_limit'] as num?)?.toInt(),
        skipsUsed: (j['skips_used'] as num?)?.toInt() ?? 0,
        skipsLimit: (j['skips_limit'] as num?)?.toInt(),
        maxSeconds: (j['max_seconds'] as num?)?.toInt() ?? 300,
      );

  int? get callsLeft =>
      callsLimit == null ? null : (callsLimit! - callsUsed).clamp(0, 999);
  int? get skipsLeft =>
      skipsLimit == null ? null : (skipsLimit! - skipsUsed).clamp(0, 999);
}

/// Result of a matchmaking / direct-call RPC.
class VoiceMatchResult {
  final String status; // waiting | matched | blocked
  final String? reason;
  final String? roomId;
  final String? partnerId;
  final bool isCaller;
  final bool partnerIsVip;

  const VoiceMatchResult({
    required this.status,
    this.reason,
    this.roomId,
    this.partnerId,
    this.isCaller = false,
    this.partnerIsVip = false,
  });

  factory VoiceMatchResult.fromJson(Map<String, dynamic> j) => VoiceMatchResult(
        status: (j['status'] ?? 'waiting').toString(),
        reason: j['reason']?.toString(),
        roomId: j['room_id']?.toString(),
        partnerId: j['partner_id']?.toString(),
        isCaller: j['is_caller'] == true,
        partnerIsVip: j['partner_is_vip'] == true,
      );

  bool get isMatched => status == 'matched' && roomId != null;
  bool get isBlocked => status == 'blocked';
}

class VoiceHeartbeat {
  final bool shouldEnd;
  final String? reason;
  final int seconds;
  final int awardFdc;
  const VoiceHeartbeat(
      {required this.shouldEnd,
      this.reason,
      this.seconds = 0,
      this.awardFdc = 0});

  factory VoiceHeartbeat.fromJson(Map<String, dynamic> j) => VoiceHeartbeat(
        shouldEnd: j['should_end'] == true,
        reason: j['reason']?.toString(),
        seconds: (j['seconds'] as num?)?.toInt() ?? 0,
        awardFdc: (j['award_fdc'] as num?)?.toInt() ?? 0,
      );
}

/// Thin typed wrapper around the voice-call Postgres RPCs + TURN Edge Function.
class PocketVoiceCallApi {
  PocketVoiceCallApi._();

  static SupabaseClient get _db => Supabase.instance.client;

  static Map<String, dynamic> _map(dynamic v) =>
      Map<String, dynamic>.from(v as Map);

  static Future<VoiceCallStatus?> status() async {
    try {
      return VoiceCallStatus.fromJson(_map(await _db.rpc('get_voice_call_status')));
    } catch (e) {
      debugPrint('voice status error: $e');
      return null;
    }
  }

  static Future<VoiceMatchResult> matchRandom() async {
    try {
      return VoiceMatchResult.fromJson(_map(await _db.rpc('match_random_voice_user')));
    } catch (e) {
      debugPrint('matchRandom error: $e');
      return const VoiceMatchResult(status: 'waiting');
    }
  }

  static Future<VoiceMatchResult> startDirect(String targetUserId) async {
    try {
      return VoiceMatchResult.fromJson(_map(
          await _db.rpc('start_direct_voice_call', params: {'p_target': targetUserId})));
    } catch (e) {
      debugPrint('startDirect error: $e');
      return const VoiceMatchResult(status: 'blocked', reason: 'error');
    }
  }

  static Future<void> leaveQueue() async {
    try {
      await _db.rpc('leave_voice_queue');
    } catch (_) {}
  }

  /// Returns null when the skip is allowed, otherwise the block reason.
  static Future<String?> skip(String? roomId) async {
    try {
      final r = _map(await _db.rpc('skip_voice_match', params: {'p_room_id': roomId}));
      return r['allowed'] == true ? null : (r['reason']?.toString() ?? 'blocked');
    } catch (e) {
      debugPrint('skip error: $e');
      return 'error';
    }
  }

  static Future<int?> connected(String roomId) async {
    try {
      final r = _map(await _db.rpc('voice_call_connected', params: {'p_room_id': roomId}));
      return r['ok'] == true ? (r['max_seconds'] as num?)?.toInt() : null;
    } catch (e) {
      debugPrint('connected error: $e');
      return null;
    }
  }

  static Future<VoiceHeartbeat?> heartbeat(String roomId) async {
    try {
      return VoiceHeartbeat.fromJson(
          _map(await _db.rpc('voice_call_heartbeat', params: {'p_room_id': roomId})));
    } catch (e) {
      debugPrint('heartbeat error: $e');
      return null;
    }
  }

  static Future<VoiceHeartbeat?> end(String roomId) async {
    try {
      return VoiceHeartbeat.fromJson(
          _map(await _db.rpc('end_voice_call', params: {'p_room_id': roomId})));
    } catch (e) {
      debugPrint('end error: $e');
      return null;
    }
  }

  // ---------------------------------------------------------------- TURN

  static const List<Map<String, dynamic>> _fallbackIce = [
    {
      'urls': [
        'stun:stun.l.google.com:19302',
        'stun:stun1.l.google.com:19302',
      ]
    },
  ];

  static List<Map<String, dynamic>>? _cachedIce;
  static DateTime? _cachedIceAt;

  /// Cloudflare TURN credentials (via Edge Function) with Google STUN fallback.
  static Future<List<Map<String, dynamic>>> fetchIceServers() async {
    final at = _cachedIceAt;
    if (_cachedIce != null &&
        at != null &&
        DateTime.now().difference(at) < const Duration(hours: 6)) {
      return _cachedIce!;
    }
    try {
      final res = await _db.functions
          .invoke('get-turn-credentials')
          .timeout(const Duration(seconds: 8));
      final data = res.data;
      final list = (data is Map ? data['iceServers'] : null);
      if (list is List && list.isNotEmpty) {
        final servers = list
            .whereType<Map>()
            .map((m) => Map<String, dynamic>.from(m))
            .toList();
        if (data is Map && data['fallback'] != true) {
          _cachedIce = servers;
          _cachedIceAt = DateTime.now();
        }
        return servers;
      }
    } catch (e) {
      debugPrint('TURN credentials fetch failed, using STUN fallback: $e');
    }
    return _fallbackIce;
  }
}

/// Copy + visuals for the "limit reached" bottom sheet.
class PocketVoiceUpgradeSheet {
  PocketVoiceUpgradeSheet._();

  static String messageFor(String reason) {
    switch (reason) {
      case 'limit_calls':
        return "You've used your 2 free calls for today.";
      case 'limit_skips':
        return "You've used your 2 free skips for today.";
      default:
        return 'Unlock the full speaking-practice experience.';
    }
  }

  static Future<void> show(BuildContext context,
      {String reason = 'limit_calls'}) {
    HapticFeedback.mediumImpact();
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) {
        Widget perk(IconData icon, String text) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: Row(
                children: [
                  Icon(icon, color: const Color(0xFFFFFC00), size: 18),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(text,
                        style: GoogleFonts.inter(
                            color: Colors.white, fontSize: 13.5)),
                  ),
                ],
              ),
            );
        return Container(
          padding: EdgeInsets.fromLTRB(
              22, 14, 22, 22 + MediaQuery.of(ctx).padding.bottom),
          decoration: const BoxDecoration(
            color: Color(0xFF131722),
            borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
            border: Border(top: BorderSide(color: Color(0x55FFFC00))),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(2))),
              const SizedBox(height: 18),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFFC00).withValues(alpha: 0.12),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.workspace_premium_rounded,
                    color: Color(0xFFFFFC00), size: 40),
              ),
              const SizedBox(height: 14),
              Text('Poket VIP Fluency Pass',
                  style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800)),
              const SizedBox(height: 6),
              Text(messageFor(reason),
                  textAlign: TextAlign.center,
                  style: GoogleFonts.inter(color: Colors.white70, fontSize: 13)),
              const SizedBox(height: 16),
              perk(Icons.all_inclusive_rounded, 'Unlimited voice calls & skips'),
              perk(Icons.timer_rounded, 'Up to 30 minutes per call'),
              perk(Icons.bolt_rounded, 'Priority matching - meet partners first'),
              perk(Icons.verified_rounded, 'VIP badge in every call'),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(ctx);
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => const SubscriptionPage()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFFFFC00),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 15),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                  ),
                  child: Text('Upgrade for ₹99',
                      style: GoogleFonts.outfit(
                          fontWeight: FontWeight.w800, fontSize: 16)),
                ),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx),
                child: Text('Maybe later',
                    style: GoogleFonts.inter(color: Colors.white54)),
              ),
            ],
          ),
        );
      },
    );
  }
}
