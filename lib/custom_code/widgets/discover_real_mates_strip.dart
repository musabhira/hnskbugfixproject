import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:pocket_mates_app/custom_code/services/pocket_mate_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_president_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_robot_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_tutorial_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/whatsapp_group_chat.dart';

/// 👥 "Discover Real Mates": a horizontal strip of REAL people only.
///
/// * No AI robots, no President / Tutorial / Admin system accounts.
/// * Ordered by recent activity (`friendlist.joined_at`, refreshed while the app is open).
/// * Only people with a real display name are shown (never "Mate #AB12").
/// * 1-tap "Add Mate" (or "Say Hi" for people who are already Mates).
class DiscoverRealMatesStrip extends StatefulWidget {
  const DiscoverRealMatesStrip({super.key});

  @override
  State<DiscoverRealMatesStrip> createState() => _DiscoverRealMatesStripState();
}

class _RealMate {
  final String userId;
  final String name;
  final String? avatarUrl;
  final String? trackLabel;
  final bool isActive;
  final DateTime lastActive;
  bool isMate;
  bool requested;

  _RealMate({
    required this.userId,
    required this.name,
    required this.avatarUrl,
    required this.trackLabel,
    required this.isActive,
    required this.lastActive,
    required this.isMate,
    required this.requested,
  });
}

class _DiscoverRealMatesStripState extends State<DiscoverRealMatesStrip> {
  static final RegExp _uuid = RegExp(
      r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$');
  static const _trackNames = {
    'EN': 'English',
    'DE': 'German',
    'AR': 'Arabic',
    'PSC': 'PSC',
    'HI': 'Hindi',
  };
  static const _genericNames = {
    '',
    'user',
    'learner',
    'mate',
    'pocket mate',
    'poket mate',
    'challenger',
    'attacker',
    'opponent',
  };

  final SupabaseClient _db = Supabase.instance.client;
  List<_RealMate> _people = [];
  bool _loading = true;
  String _myName = '';

  @override
  void initState() {
    super.initState();
    _load();
  }

  String get _me => _db.auth.currentUser?.id ?? '';

  bool _isRealHumanId(String id) {
    if (!_uuid.hasMatch(id)) return false; // robots / animals / system ids
    if (id == _me) return false;
    if (id == PocketMateService.masterAdminUserId) return false;
    if (PocketRobotService.isRobotId(id)) return false;
    if (PocketPresidentService.isPresidentId(id)) return false;
    if (PocketTutorialService.isTutorialId(id)) return false;
    return true;
  }

  bool _isRealName(String name) {
    final n = name.trim().toLowerCase();
    if (_genericNames.contains(n)) return false;
    if (n.startsWith('learner ') || n.startsWith('mate #')) return false;
    return true;
  }

  String? _trackFor(dynamic avatarConfig) {
    try {
      if (avatarConfig is! Map) return null;
      final levels = avatarConfig['track_levels'];
      if (levels is! Map || levels.isEmpty) return null;
      String? best;
      num bestLevel = -1;
      levels.forEach((k, v) {
        final lvl = v is num ? v : num.tryParse('$v') ?? 0;
        if (lvl > bestLevel && _trackNames.containsKey(k.toString())) {
          bestLevel = lvl;
          best = k.toString();
        }
      });
      return best == null ? null : _trackNames[best];
    } catch (_) {
      return null;
    }
  }

  Future<void> _load() async {
    final me = _me;
    if (me.isEmpty) {
      if (mounted) setState(() => _loading = false);
      return;
    }
    try {
      final since =
          DateTime.now().subtract(const Duration(days: 14)).toIso8601String();
      final results = await Future.wait<dynamic>(<Future<dynamic>>[
        _db
            .from('friendlist')
            .select(
                'user_id, joined_at, profile(name, profile_image_url, user_id, avatar_config)')
            .gte('joined_at', since)
            .order('joined_at', ascending: false)
            .limit(60),
        _db.from('follows').select('followed_id').eq('follower_id', me),
        PocketMateService.getPendingSentRequestUserIds(me),
        _db.from('profile').select('name').eq('user_id', me).maybeSingle(),
      ]);

      final rows = results[0] as List;
      final mateIds = <String>{
        ...(results[1] as List).map((r) => r['followed_id']?.toString() ?? ''),
        ...await PocketMateService.getMatesList(me),
      };
      final pending = results[2] as Set<String>;
      _myName = ((results[3] as Map?)?['name'] ?? '').toString().trim();

      final now = DateTime.now();
      final seen = <String>{};
      final out = <_RealMate>[];
      for (final r in rows) {
        final uid = (r['user_id'] ?? '').toString();
        if (!_isRealHumanId(uid) || !seen.add(uid)) continue;
        final p = r['profile'];
        if (p is! Map) continue;
        final name = (p['name'] ?? '').toString().trim();
        if (!_isRealName(name)) continue;

        // joined_at is written with the device's local clock (no offset), the same
        // convention the "active users" feature uses, so compare it as local time.
        final raw = DateTime.tryParse((r['joined_at'] ?? '').toString());
        if (raw == null) continue;
        final last = DateTime(raw.year, raw.month, raw.day, raw.hour,
            raw.minute, raw.second);
        out.add(_RealMate(
          userId: uid,
          name: name,
          avatarUrl: (p['profile_image_url'] ?? '').toString().isEmpty
              ? null
              : p['profile_image_url'].toString(),
          trackLabel: _trackFor(p['avatar_config']),
          isActive: now.difference(last).inMinutes.abs() <= 5,
          lastActive: last,
          isMate: mateIds.contains(uid),
          requested: pending.contains(uid),
        ));
      }
      // People you can still connect with first, existing Mates after.
      out.sort((a, b) {
        if (a.isMate != b.isMate) return a.isMate ? 1 : -1;
        return b.lastActive.compareTo(a.lastActive);
      });
      if (!mounted) return;
      setState(() {
        _people = out.take(14).toList();
        _loading = false;
      });
    } catch (e) {
      debugPrint('DiscoverRealMatesStrip load error: $e');
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _addMate(_RealMate p) async {
    if (p.requested) return;
    HapticFeedback.mediumImpact();
    setState(() => p.requested = true);
    final who = _myName.isNotEmpty ? _myName : 'Someone';
    final ok = await PocketMateService.sendMateRequest(
      senderId: _me,
      receiverId: p.userId,
      senderName: _myName.isNotEmpty ? _myName : null,
      receiverName: p.name,
      receiverAvatarUrl: p.avatarUrl,
      message: '$who sent you a Mate request 🤝',
      contextType: 'mate_request',
    );
    if (!mounted) return;
    if (!ok) {
      setState(() => p.requested = false);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not send the request. Try again.')),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Mate request sent to ${p.name} 🤝')),
      );
    }
  }

  void _sayHi(_RealMate p) {
    HapticFeedback.selectionClick();
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => WhatsAppGroupChat(
        groupId: 'p:${p.userId}',
        groupName: p.name,
        showBackButton: true,
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    if (_loading || _people.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(top: 6, bottom: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
            child: Row(
              children: [
                Text('Discover Real Mates',
                    style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w800)),
                const SizedBox(width: 8),
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                  decoration: BoxDecoration(
                    color: const Color(0xFF10B981).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text('real people',
                      style: GoogleFonts.inter(
                          color: const Color(0xFF34D399),
                          fontSize: 10,
                          fontWeight: FontWeight.w700)),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 176,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _people.length,
              separatorBuilder: (_, __) => const SizedBox(width: 10),
              itemBuilder: (_, i) => _card(_people[i]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _card(_RealMate p) {
    final String label;
    final VoidCallback? onTap;
    if (p.isMate) {
      label = 'Say Hi 👋';
      onTap = () => _sayHi(p);
    } else if (p.requested) {
      label = 'Requested ✓';
      onTap = null;
    } else {
      label = 'Add Mate';
      onTap = () => _addMate(p);
    }
    return Container(
      width: 132,
      padding: const EdgeInsets.fromLTRB(10, 12, 10, 10),
      decoration: BoxDecoration(
        color: const Color(0xFF131722),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
      ),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 26,
                backgroundColor: const Color(0xFF1E2638),
                backgroundImage:
                    p.avatarUrl != null ? NetworkImage(p.avatarUrl!) : null,
                child: p.avatarUrl == null
                    ? Text(p.name.characters.first.toUpperCase(),
                        style: GoogleFonts.outfit(
                            color: const Color(0xFFFFFC00),
                            fontWeight: FontWeight.w800,
                            fontSize: 20))
                    : null,
              ),
              if (p.isActive)
                Positioned(
                  right: 0,
                  bottom: 0,
                  child: Container(
                    width: 13,
                    height: 13,
                    decoration: BoxDecoration(
                      color: const Color(0xFF22C55E),
                      shape: BoxShape.circle,
                      border:
                          Border.all(color: const Color(0xFF131722), width: 2),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Text(p.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 13,
                  fontWeight: FontWeight.w700)),
          const SizedBox(height: 3),
          Text(
            p.isActive
                ? 'Active now'
                : (p.trackLabel != null ? '${p.trackLabel} learner' : 'Learner'),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.inter(
                color: p.isActive
                    ? const Color(0xFF22C55E)
                    : Colors.white54,
                fontSize: 10.5,
                fontWeight: FontWeight.w600),
          ),
          if (p.isActive && p.trackLabel != null) ...[
            const SizedBox(height: 3),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 1.5),
              decoration: BoxDecoration(
                color: const Color(0xFFFFFC00).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(p.trackLabel!,
                  style: GoogleFonts.outfit(
                      color: const Color(0xFFFFFC00),
                      fontSize: 9.5,
                      fontWeight: FontWeight.w800)),
            ),
          ] else if (!p.isActive && p.trackLabel != null)
            const SizedBox(height: 0),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            height: 30,
            child: ElevatedButton(
              onPressed: onTap,
              style: ElevatedButton.styleFrom(
                elevation: 0,
                padding: EdgeInsets.zero,
                backgroundColor: const Color(0xFFFFFC00),
                foregroundColor: Colors.black,
                disabledBackgroundColor: Colors.white.withValues(alpha: 0.1),
                disabledForegroundColor: Colors.white60,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10)),
              ),
              child: Text(label,
                  style: GoogleFonts.outfit(
                      fontSize: 12, fontWeight: FontWeight.w800)),
            ),
          ),
        ],
      ),
    );
  }
}
