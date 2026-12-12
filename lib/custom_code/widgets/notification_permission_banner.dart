import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pocket_mates_app/services/push_notification_service.dart';

/// 🔔 Gentle in-context prompt on the Chats screen: shown only while notifications
/// are NOT granted, so people don't miss Mate requests and replies.
class NotificationPermissionBanner extends StatefulWidget {
  const NotificationPermissionBanner({super.key});

  @override
  State<NotificationPermissionBanner> createState() =>
      _NotificationPermissionBannerState();
}

class _NotificationPermissionBannerState
    extends State<NotificationPermissionBanner> with WidgetsBindingObserver {
  static const _dismissKey = 'pm_notif_banner_dismissed_at';
  bool _show = false;
  bool _permanentlyDenied = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _check();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // User may have enabled notifications in system settings and come back.
    if (state == AppLifecycleState.resumed) _check();
  }

  Future<void> _check() async {
    if (kIsWeb) return;
    try {
      final status = await Permission.notification.status;
      final granted = status.isGranted || status.isLimited;
      if (granted) {
        if (mounted && _show) setState(() => _show = false);
        PushNotificationService.syncCurrentUserToken(force: true);
        return;
      }
      final prefs = await SharedPreferences.getInstance();
      final dismissedAt = prefs.getInt(_dismissKey) ?? 0;
      final recentlyDismissed = DateTime.now().millisecondsSinceEpoch -
              dismissedAt <
          const Duration(days: 3).inMilliseconds;
      if (!mounted) return;
      setState(() {
        _permanentlyDenied = status.isPermanentlyDenied;
        _show = !recentlyDismissed;
      });
    } catch (e) {
      debugPrint('NotificationPermissionBanner check error: $e');
    }
  }

  Future<void> _enable() async {
    if (_permanentlyDenied) {
      await openAppSettings(); // system dialog can't be shown again
      return;
    }
    await PushNotificationService.requestPermissionExplicitly();
    await _check();
  }

  Future<void> _dismiss() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_dismissKey, DateTime.now().millisecondsSinceEpoch);
    if (mounted) setState(() => _show = false);
  }

  @override
  Widget build(BuildContext context) {
    if (!_show) return const SizedBox.shrink();
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 8, 16, 4),
      padding: const EdgeInsets.fromLTRB(12, 10, 4, 10),
      decoration: BoxDecoration(
        color: const Color(0xFF131722),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
            color: const Color(0xFFFFFC00).withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          const Text('🔔', style: TextStyle(fontSize: 20)),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Never miss a Mate request',
                    style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 13,
                        fontWeight: FontWeight.w800)),
                const SizedBox(height: 2),
                Text(
                  _permanentlyDenied
                      ? 'Turn on notifications in Settings to hear when someone replies.'
                      : 'Get notified when someone adds you or says hi.',
                  style: GoogleFonts.inter(
                      color: Colors.white60, fontSize: 11, height: 1.3),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: _enable,
            style: TextButton.styleFrom(
              backgroundColor: const Color(0xFFFFFC00),
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              minimumSize: Size.zero,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            child: Text(_permanentlyDenied ? 'Settings' : 'Turn on',
                style: GoogleFonts.outfit(
                    fontSize: 12, fontWeight: FontWeight.w800)),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            onPressed: _dismiss,
            icon: const Icon(Icons.close_rounded,
                color: Colors.white38, size: 18),
          ),
        ],
      ),
    );
  }
}
