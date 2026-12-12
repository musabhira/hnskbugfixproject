import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:pocket_mates_app/custom_code/services/pocket_mate_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_president_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_robot_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_tutorial_service.dart';

/// 💬 Three tappable conversation starters shown above the input bar of a 1-on-1
/// HUMAN chat that has no human messages yet. Tapping a chip sends it immediately.
/// Hides itself as soon as a real message exists (or a chip was used).
class ConversationStarterBar extends StatefulWidget {
  final String myId;
  final String peerId;
  final void Function(String text) onSend;

  const ConversationStarterBar({
    super.key,
    required this.myId,
    required this.peerId,
    required this.onSend,
  });

  /// Starter messages (also reused by tests / other screens).
  static const List<String> starters = [
    'Hi! Which track are you learning? 📚',
    'Want to practice English together? 💬',
    'Hello Mate! 👋',
  ];

  @override
  State<ConversationStarterBar> createState() => _ConversationStarterBarState();
}

class _ConversationStarterBarState extends State<ConversationStarterBar> {
  static final RegExp _uuid = RegExp(
      r'^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$');

  bool _show = false;
  bool _done = false;
  Timer? _poll;

  bool get _eligible {
    final p = widget.peerId;
    return widget.myId.isNotEmpty &&
        _uuid.hasMatch(p) &&
        p != widget.myId &&
        p != PocketMateService.masterAdminUserId &&
        !PocketRobotService.isRobotId(p) &&
        !PocketPresidentService.isPresidentId(p) &&
        !PocketTutorialService.isTutorialId(p);
  }

  /// System bubbles ("You are now Mates!", request notices, media) aren't conversation.
  static bool _isHuman(Map<String, dynamic> m) {
    final type = (m['message_type'] ?? 'text').toString();
    if (type != 'text') return false;
    final t = (m['message_text'] ?? m['content'] ?? '').toString().trim();
    if (t.isEmpty) return false;
    if (t.startsWith('🎉') || t.startsWith('🤝') || t.startsWith('✨')) {
      return false;
    }
    final lower = t.toLowerCase();
    if (lower.contains('mate request') || lower.contains('now mates')) {
      return false;
    }
    return true;
  }

  @override
  void initState() {
    super.initState();
    if (!_eligible) return;
    _check();
    // Catch the partner (or me, via the keyboard) starting the conversation.
    _poll = Timer.periodic(const Duration(seconds: 6), (_) => _check());
  }

  @override
  void dispose() {
    _poll?.cancel();
    super.dispose();
  }

  Future<void> _check() async {
    if (_done || !mounted) return;
    try {
      final me = widget.myId, peer = widget.peerId;
      final rows = await Supabase.instance.client
          .from('messages')
          .select('message_type, message_text, content')
          .or('and(sender_id.eq.$me,receiver_id.eq.$peer),and(sender_id.eq.$peer,receiver_id.eq.$me)')
          .order('created_at', ascending: false)
          .limit(20);
      final hasHuman =
          (rows as List).any((r) => _isHuman(Map<String, dynamic>.from(r)));
      if (!mounted) return;
      if (hasHuman) {
        _done = true;
        _poll?.cancel();
      }
      if (_show == hasHuman) setState(() => _show = !hasHuman);
    } catch (_) {
      // Leave the current state; try again on the next tick.
    }
  }

  void _tap(String text) {
    HapticFeedback.selectionClick();
    setState(() {
      _show = false;
      _done = true;
    });
    _poll?.cancel();
    widget.onSend(text);
  }

  @override
  Widget build(BuildContext context) {
    if (!_show) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
      color: const Color(0xFF0B0D13),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Break the ice 👇',
              style: GoogleFonts.inter(
                  color: Colors.white54,
                  fontSize: 11,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              for (final s in ConversationStarterBar.starters)
                ActionChip(
                  onPressed: () => _tap(s),
                  backgroundColor: const Color(0xFF1E2638),
                  side: BorderSide(
                      color: const Color(0xFFFFFC00).withValues(alpha: 0.5)),
                  label: Text(s,
                      style: GoogleFonts.inter(
                          color: Colors.white,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600)),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
