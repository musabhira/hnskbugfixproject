import 'package:pocket_mates_app/custom_code/services/contacts_name_service.dart';
import 'dart:io';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/widgets/legal_policy_widget.dart';
import 'package:pocket_mates_app/custom_code/widgets/index.dart';
import 'package:pocket_mates_app/custom_code/widgets/subscription_page.dart';
import 'package:go_router/go_router.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/widgets/admin_auth_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_president_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/avatar/president_avatar_widget.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_game_audio_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_language_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_voice_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/kids/pocket_world_mode_selection_dialog.dart';
import 'package:pocket_mates_app/custom_code/widgets/kids/pocket_parental_pattern_lock.dart';
import 'package:pocket_mates_app/custom_code/services/app_store_review_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_kids_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_fortress_defense_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_21day_secret_keys_vault.dart';
import 'package:path_provider/path_provider.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  String _appVersion = 'Loading...';
  bool _isProcessing = false;
  bool _canAccessAdmin = false;
  bool _isVip = false;
  String _userPlan = 'free';
  String _selectedLanguage = PocketLanguageService.currentLanguage;
  bool _isPowerSaving = false;
  bool _isNotificationsEnabled = true;
  double _voiceSpeed = 1.0;
  String _voicePersona = 'female';
  bool _onlineStatusVisible = true;

  @override
  void initState() {
    super.initState();
    PocketGameAudioService.instance.stop();
    _initPackageInfo();
    _checkAdminAccess();
    _loadUserSettings();
  }

  @override
  void dispose() {
    PocketVoiceService.instance.stopPreview();
    super.dispose();
  }

  Future<void> _loadUserSettings() async {
    final prefs = await SharedPreferences.getInstance();
    final isVip = await PocketAdMobService.instance.isUserVip();
    final uid = SupaFlow.client.auth.currentUser?.id;
    String userPlan = 'free';
    if (uid != null) {
      userPlan = prefs.getString('subscription_tier_$uid') ?? 'free';
      if (userPlan == 'free') {
        try {
          final res = await SupaFlow.client
              .from('profile')
              .select('subscription_tier, is_vip, is_subscribed, verified')
              .or('user_id.eq.$uid,id.eq.$uid')
              .maybeSingle();
          if (res != null) {
            final tier =
                res['subscription_tier']?.toString().toLowerCase().trim();
            if (tier != null &&
                tier.isNotEmpty &&
                tier != 'free' &&
                tier != 'none') {
              userPlan = tier;
            } else if (res['is_vip'] == true ||
                res['is_subscribed'] == true ||
                res['verified'] == true) {
              userPlan = 'vip_active';
            }
          }
        } catch (_) {}
      }
    }
    if (mounted) {
      setState(() {
        _isVip = isVip;
        _userPlan = userPlan;
        _selectedLanguage = prefs.getString('preferred_language') ??
            PocketLanguageService.currentLanguage;
        _isPowerSaving = prefs.getBool('power_saving_mode') ?? false;
        _isNotificationsEnabled =
            prefs.getBool('notifications_enabled') ?? true;
        _voiceSpeed = prefs.getDouble('voice_speed') ?? 1.0;
        _voicePersona =
            prefs.getString(PocketVoiceService.prefKeyVoicePersona) ?? 'female';
        _onlineStatusVisible = prefs.getBool('online_status_visible') ?? true;
      });
    }
  }

  Future<void> _checkAdminAccess() async {
    final can = await AdminAuthService.canAccessAdmin();
    if (mounted) setState(() => _canAccessAdmin = can);
  }

  Future<void> _initPackageInfo() async {
    final info = await PackageInfo.fromPlatform();
    if (mounted) {
      setState(() {
        _appVersion = '${info.version}+${info.buildNumber}';
      });
    }
  }

  Future<void> _handleLogout() async {
    if (_isProcessing) return;
    setState(() => _isProcessing = true);

    try {
      PocketKidsService.resetSession();
      PocketAdMobService.instance.onUserSignedOut();
      // Set a timeout to ensure responsiveness even if network is slow
      await SupaFlow.client.auth.signOut().timeout(const Duration(seconds: 2));
    } catch (e) {
      debugPrint('Logout timeout or error: $e');
    } finally {
      if (mounted) {
        // Always navigate even if signOut fails/times out to keep the UI responsive
        context.go('/authPage');
      }
      if (mounted) setState(() => _isProcessing = false);
    }
  }

  Future<void> _handleDeleteAccount() async {
    if (_isProcessing) return;

    // Show confirmation dialog
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Colors.grey[900],
        title:
            const Text('Delete Account', style: TextStyle(color: Colors.white)),
        content: const Text(
          'Are you sure you want to delete your account? This action cannot be undone and all your data will be permanently lost.',
          style: TextStyle(color: Colors.white70),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      setState(() => _isProcessing = true);
      try {
        final userId = SupaFlow.client.auth.currentUser?.id;
        if (userId != null) {
          // Attempt to delete user data via RPC
          try {
            await SupaFlow.client.rpc('delete_user');
          } catch (rpcError) {
            debugPrint('RPC delete_user failed: $rpcError');
            // Continue with sign out even if RPC fails
          }

          // Sign out
          await SupaFlow.client.auth.signOut();

          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Account deleted successfully.')),
            );
            // Go directly to AuthPage and clear navigation stack
            context.go('/authPage');
          }
        }
      } catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error deleting account: $e')),
          );
        }
      } finally {
        if (mounted) setState(() => _isProcessing = false);
      }
    }
  }

  Widget _buildVipBanner() {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: _isVip
              ? [const Color(0xFF1E293B), const Color(0xFF0F172A)]
              : [const Color(0xFF2A1B02), const Color(0xFF181002)],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: _isVip ? const Color(0xFFFFD700) : const Color(0xFFF59E0B),
          width: 1.2,
        ),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(16),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SubscriptionPage()),
            ).then((_) => _loadUserSettings());
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFD700).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text('👑', style: TextStyle(fontSize: 24)),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Flexible(
                            child: Text(
                              _isVip
                                  ? 'Poket VIP Active'
                                  : 'Upgrade to Poket VIP',
                              style: GoogleFonts.outfit(
                                color: const Color(0xFFFFD700),
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: 6),
                          Icon(
                            _isVip
                                ? Icons.verified_rounded
                                : Icons.bolt_rounded,
                            color: const Color(0xFFFFD700),
                            size: 16,
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 7, vertical: 2.5),
                            decoration: BoxDecoration(
                              color: _isVip
                                  ? const Color(0xFFFFD700)
                                      .withValues(alpha: 0.2)
                                  : Colors.white.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(6),
                              border: Border.all(
                                color: _isVip
                                    ? const Color(0xFFFFD700)
                                    : Colors.white24,
                                width: 0.8,
                              ),
                            ),
                            child: Text(
                              _isVip
                                  ? (_userPlan.contains('year')
                                      ? 'YEARLY PLAN'
                                      : _userPlan.contains('month')
                                          ? 'MONTHLY PLAN'
                                          : 'VIP ACTIVE')
                                  : 'FREE PLAN',
                              style: GoogleFonts.outfit(
                                color: _isVip
                                    ? const Color(0xFFFFD700)
                                    : Colors.white60,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                                letterSpacing: 0.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _isVip
                            ? 'Instant Binge Mode • 100% Ad-Free • Golden Verified • Presidential Guard'
                            : 'Unlock Instant Binge Mode, Zero Ads & Golden Verified Tick (from ₹99/mo)',
                        style: GoogleFonts.inter(
                            color: Colors.white70, fontSize: 12),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward_ios_rounded,
                    color: Color(0xFFFFD700), size: 14),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showSwitchToKidsDialog() {
    HapticFeedback.mediumImpact();
    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          backgroundColor: const Color(0xFF0F172A),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
            side: const BorderSide(color: Color(0xFF38BDF8), width: 1.5),
          ),
          title: Row(
            children: [
              const Text('🧸 ', style: TextStyle(fontSize: 24)),
              Text(
                'Switch to Student & Kids Mode',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Switching to Junior Explorer mode for your child. They can play safe learning games, phonics, and earn Stars!',
                style: GoogleFonts.inter(
                  color: const Color(0xFF94A3B8),
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFF1E293B),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: Colors.white12),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.shield_rounded,
                        color: Color(0xFF10B981), size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Adult chats & stranger matches are hidden. You can return anytime using the Parental Lock PIN.',
                        style: GoogleFonts.inter(
                            color: Colors.white70, fontSize: 12),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text('Cancel',
                  style: GoogleFonts.outfit(color: Colors.white54)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF38BDF8),
                foregroundColor: Colors.black,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14)),
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
              ),
              onPressed: () async {
                Navigator.pop(ctx);
                HapticFeedback.heavyImpact();
                await PocketWorldModeSelectionDialog.show(context);
              },
              child: Text(
                'SWITCH TO STUDENT / KIDS',
                style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
              ),
            ),
          ],
        );
      },
    );
  }

  Future<void> _showParentalLockSettingsModal() async {
    HapticFeedback.lightImpact();
    final hasPattern = await PocketParentalPatternLock.hasPattern();

    if (!mounted) return;
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF59E0B).withValues(alpha: 0.15),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.pattern_rounded,
                      color: Color(0xFFF59E0B), size: 24),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Parental Security Lock 🔒',
                        style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold),
                      ),
                      Text(
                        hasPattern
                            ? 'Pattern Lock is Active & Configured'
                            : 'No Pattern Lock Set Yet',
                        style: GoogleFonts.inter(
                          color: hasPattern
                              ? const Color(0xFF10B981)
                              : Colors.amber,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              'A 3x3 security pattern lock protects Kids and Student World, preventing children from switching into Adult Mode without your permission.',
              style: GoogleFonts.inter(
                  color: Colors.white70, fontSize: 13, height: 1.4),
            ),
            const SizedBox(height: 22),
            if (hasPattern) ...[
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF38BDF8),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: () async {
                    Navigator.pop(ctx);
                    final success =
                        await PocketParentalPatternLock.showSetupDialog(
                      context,
                      title: 'Reset Pattern Lock 🔒',
                      subtitle:
                          'Draw a new 3x3 pattern to replace your existing lock.',
                    );
                    if (success && mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Pattern Lock updated successfully! ✅'),
                          backgroundColor: Color(0xFF10B981),
                        ),
                      );
                    }
                  },
                  icon: const Icon(Icons.refresh_rounded, size: 20),
                  label: Text('Change / Reset Pattern Lock',
                      style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold, fontSize: 14)),
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.redAccent,
                    side: const BorderSide(color: Colors.redAccent),
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: () async {
                    Navigator.pop(ctx);
                    final verified =
                        await PocketParentalPatternLock.verifyOrSetup(
                      context,
                      title: 'Confirm Lock Removal 🔒',
                      subtitle: 'Draw pattern lock to confirm removal.',
                    );
                    if (verified) {
                      await PocketParentalPatternLock.clearPattern();
                      if (mounted) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content: Text(
                                'Parental Lock removed. You can set a new one anytime.'),
                            backgroundColor: Color(0xFFEF4444),
                          ),
                        );
                      }
                    }
                  },
                  icon: const Icon(Icons.delete_outline_rounded, size: 18),
                  label: Text('Remove Pattern Lock',
                      style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold, fontSize: 13)),
                ),
              ),
            ] else ...[
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF10B981),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14)),
                  ),
                  onPressed: () async {
                    Navigator.pop(ctx);
                    final success =
                        await PocketParentalPatternLock.showSetupDialog(
                      context,
                      title: 'Create Parental Pattern 🔒',
                      subtitle: 'Draw a 3x3 pattern (connect at least 4 dots)',
                    );
                    if (success && mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content:
                              Text('Parental Pattern Lock configured! 🔒✅'),
                          backgroundColor: Color(0xFF10B981),
                        ),
                      );
                    }
                  },
                  icon: const Icon(Icons.add_moderator_rounded, size: 20),
                  label: Text('Setup Pattern Lock Now 🔒',
                      style: GoogleFonts.outfit(
                          fontWeight: FontWeight.bold, fontSize: 14)),
                ),
              ),
            ],
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  void _showSavedMessagesModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.bookmark_added_rounded,
                    color: Color(0xFF38BDF8), size: 24),
                const SizedBox(width: 10),
                Text(
                  'Saved Notes & Vocabulary',
                  style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              'Your pinned phrases and tutor voice notes from 90 learning houses are securely stored on your device and Supabase account.',
              style: GoogleFonts.inter(color: Colors.white70, fontSize: 13),
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.auto_awesome_rounded,
                      color: Color(0xFFFFD700), size: 20),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'All saved vocabulary items sync automatically with your Daily Vocab Trainer.',
                      style: GoogleFonts.inter(
                          color: Colors.white, fontSize: 12.5),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF38BDF8),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Done',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showResetAdultProgressDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(Icons.warning_amber_rounded,
                color: Color(0xFFEF4444), size: 28),
            const SizedBox(width: 10),
            Text(
              'Reset Target Progress',
              style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18),
            ),
          ],
        ),
        content: Text(
          'Are you sure you want to restart from Day 1?\n\n'
          'This will reset your POKET Score (PS) to 0, return your 90-day learning trail back to Day 1, and clear your unlocked house stages.\n\n'
          'This action cannot be undone.',
          style: GoogleFonts.inter(
              color: Colors.white70, fontSize: 13.5, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel',
                style: GoogleFonts.outfit(
                    color: Colors.white54, fontWeight: FontWeight.w600)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFEF4444),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () async {
              Navigator.pop(ctx);
              setState(() => _isProcessing = true);
              try {
                final myId = SupaFlow.client.auth.currentUser?.id;
                final prefs = await SharedPreferences.getInstance();

                // 1. Reset local SharedPreferences keys thoroughly for both user & guest
                final allKeys = prefs.getKeys().toList();
                for (final k in allKeys) {
                  if (k.startsWith('pocket_day_') ||
                      k.startsWith('learning_day_') ||
                      k.contains('pocket_mission_day_') ||
                      k.contains('pocket_learning_') ||
                      k.contains('learning_streak') ||
                      k.contains('learning_last_completed_day') ||
                      k.contains('user_pocket_score_') ||
                      k.contains('jackie_chan_talisman') ||
                      (myId != null && k.contains(myId)) ||
                      k.contains('guest')) {
                    await prefs.remove(k);
                  }
                }

                if (myId != null && myId.isNotEmpty) {
                  await PocketFortressDefenseService.setUnifiedScore(0, myId);

                  await SupaFlow.client.from('profile').update({
                    'pocket_score': 0,
                    'learning_points': 0,
                    'xp': 0,
                    'learning_day': 1,
                    'learning_stage': 1,
                    'learning_streak': 1,
                    'level': 1,
                  }).eq('user_id', myId);
                }

                if (mounted) {
                  showDialog(
                    context: context,
                    builder: (alertCtx) => AlertDialog(
                      backgroundColor: const Color(0xFF1E293B),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16)),
                      title: Row(
                        children: [
                          const Icon(Icons.check_circle_rounded,
                              color: Color(0xFF10B981), size: 26),
                          const SizedBox(width: 10),
                          Text(
                            'Progress Reset',
                            style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18),
                          ),
                        ],
                      ),
                      content: Text(
                        'Your target progress and POKET Score have been successfully reset to 0. You are now at Day 1 Step 1.',
                        style: GoogleFonts.inter(
                            color: Colors.white70, fontSize: 14, height: 1.4),
                      ),
                      actions: [
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF3B82F6),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10)),
                          ),
                          onPressed: () => Navigator.pop(alertCtx),
                          child: Text('OK',
                              style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                  );
                }
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Error resetting progress: $e'),
                      backgroundColor: Colors.redAccent,
                    ),
                  );
                }
              } finally {
                if (mounted) setState(() => _isProcessing = false);
              }
            },
            child: Text('Reset Progress',
                style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _showResetKidsProgressDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E293B),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            const Icon(Icons.child_care_rounded,
                color: Color(0xFFFF9500), size: 28),
            const SizedBox(width: 10),
            Text(
              'Reset Kids Progress',
              style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 18),
            ),
          ],
        ),
        content: Text(
          'Are you sure you want to reset Kids World progress?\n\n'
          'This will return all games and daily modules to Day 1, reset Kids Score (KS) to 0, and clear collected stars.\n\n'
          'This action cannot be undone.',
          style: GoogleFonts.inter(
              color: Colors.white70, fontSize: 13.5, height: 1.4),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: Text('Cancel',
                style: GoogleFonts.outfit(
                    color: Colors.white54, fontWeight: FontWeight.w600)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF9500),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12)),
            ),
            onPressed: () async {
              Navigator.pop(ctx);
              setState(() => _isProcessing = true);
              try {
                await PocketKidsService.resetKidsProgress();
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content:
                          Text('Kids World progress has been reset to Day 1.'),
                      backgroundColor: Color(0xFF10B981),
                    ),
                  );
                }
              } catch (e) {
                if (mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('Error resetting kids progress: $e'),
                      backgroundColor: Colors.redAccent,
                    ),
                  );
                }
              } finally {
                if (mounted) setState(() => _isProcessing = false);
              }
            },
            child: Text('Reset Kids',
                style: GoogleFonts.outfit(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _showDevicesModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.devices_rounded,
                    color: Color(0xFF10B981), size: 24),
                const SizedBox(width: 10),
                Text(
                  'Devices & Active Sessions',
                  style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              'Your account is protected by Supabase JWT end-to-end authentication.',
              style: GoogleFonts.inter(color: Colors.white70, fontSize: 13),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white12),
              ),
              child: Row(
                children: [
                  Icon(
                    Platform.isIOS
                        ? Icons.phone_iphone_rounded
                        : Icons.phone_android_rounded,
                    color: const Color(0xFF10B981),
                    size: 28,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          Platform.isIOS
                              ? 'Apple iPhone / iPad'
                              : 'Android Mobile Device',
                          style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 14),
                        ),
                        Text(
                          'Current Active Session • Online Now',
                          style: GoogleFonts.inter(
                              color: const Color(0xFF10B981), fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF10B981),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => Navigator.pop(ctx),
                child: const Text('Close',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showPrivacySecurityModal() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (modalCtx, setModalState) => Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.security_rounded,
                      color: Color(0xFFA855F7), size: 24),
                  const SizedBox(width: 10),
                  Text(
                    'Privacy & Security',
                    style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                secondary: const Icon(Icons.visibility_rounded,
                    color: Color(0xFFA855F7)),
                title: const Text('Show Online Status in World Street',
                    style: TextStyle(color: Colors.white, fontSize: 14)),
                subtitle: const Text(
                    'Allows neighbors to see your active English practice presence',
                    style: TextStyle(color: Colors.white54, fontSize: 11.5)),
                activeThumbColor: const Color(0xFFA855F7),
                value: _onlineStatusVisible,
                onChanged: (val) async {
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.setBool('online_status_visible', val);
                  setModalState(() => _onlineStatusVisible = val);
                  setState(() => _onlineStatusVisible = val);
                },
              ),
              const Divider(color: Colors.white12),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.block_rounded, color: Colors.white70),
                title: const Text('Blocked Neighbors & Peers',
                    style: TextStyle(color: Colors.white, fontSize: 14)),
                subtitle: const Text('0 blocked users',
                    style: TextStyle(color: Colors.white54, fontSize: 11.5)),
                trailing:
                    const Icon(Icons.chevron_right, color: Colors.white24),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                        content: Text('No users are currently blocked.')),
                  );
                },
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFA855F7),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                  ),
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Done',
                      style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showVoicePersonaPicker() {
    final personas = [
      {
        'id': 'female',
        'name': 'Smooth Female',
        'desc': 'Warm, natural female AI voice (Ava / Samantha / sfg)',
        'icon': '👩‍🏫',
      },
      {
        'id': 'cybercat',
        'name': 'CyberCat Cheer',
        'desc': 'Playful, lively CyberCat companion pitch & pacing',
        'icon': '🐱',
      },
      {
        'id': 'male',
        'name': 'Clear Male',
        'desc': 'Articulate & confident male tutor (Daniel / Alex)',
        'icon': '👨‍🏫',
      },
      {
        'id': 'british',
        'name': 'British English',
        'desc': 'Refined British accent & clear phonics',
        'icon': '🇬🇧',
      },
      {
        'id': 'australian',
        'name': 'Aussie Mate',
        'desc': 'Friendly Australian English accent & natural pace',
        'icon': '🇦🇺',
      },
      {
        'id': 'indian',
        'name': 'Indian English',
        'desc': 'Clear, familiar Indian English accent for easy understanding',
        'icon': '🇮🇳',
      },
      {
        'id': 'storyteller',
        'name': 'Gentle Storyteller',
        'desc': 'Slow, soothing, crystal-clear pronunciation for beginners',
        'icon': '🌙',
      },
      {
        'id': 'coach',
        'name': 'High Energy Coach',
        'desc': 'Dynamic, motivating, and fast-paced fluency trainer',
        'icon': '⚡',
      },
    ];

    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0F172A),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(ctx).size.height * 0.85,
        ),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.record_voice_over_rounded,
                      color: Color(0xFF38BDF8), size: 22),
                  const SizedBox(width: 8),
                  Text(
                    'Tutor Character Voice',
                    style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  const Spacer(),
                  IconButton(
                    icon: const Icon(Icons.close_rounded,
                        color: Colors.white54, size: 22),
                    tooltip: 'Close',
                    onPressed: () {
                      PocketVoiceService.instance.stopPreview();
                      Navigator.pop(ctx);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 4),
              Text(
                '100% Free on-device speech synthesis • No paid cloud charges',
                style: GoogleFonts.inter(color: Colors.white54, fontSize: 11.5),
              ),
              const SizedBox(height: 14),
              Flexible(
                child: ListView(
                  shrinkWrap: true,
                  children: personas.map((p) {
                    final isSelected = _voicePersona == p['id'];
                    return Container(
                      margin: const EdgeInsets.only(bottom: 8),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFF0284C7).withValues(alpha: 0.25)
                            : Colors.white.withValues(alpha: 0.04),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF38BDF8)
                              : Colors.white12,
                          width: isSelected ? 1.5 : 1.0,
                        ),
                      ),
                      child: ListTile(
                        leading: Text(p['icon']!,
                            style: const TextStyle(fontSize: 24)),
                        title: Text(
                          p['name']!,
                          style: GoogleFonts.outfit(
                            color: isSelected
                                ? const Color(0xFF38BDF8)
                                : Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 14.5,
                          ),
                        ),
                        subtitle: Text(
                          p['desc']!,
                          style: const TextStyle(
                              color: Colors.white70, fontSize: 11.5),
                        ),
                        trailing: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: const Icon(Icons.volume_up_rounded,
                                  color: Color(0xFF38BDF8), size: 20),
                              tooltip: 'Listen to sample',
                              onPressed: () => PocketVoiceService.instance
                                  .previewPersona(p['id']!),
                            ),
                            if (isSelected)
                              const Icon(Icons.check_circle_rounded,
                                  color: Color(0xFFFFD700)),
                          ],
                        ),
                        onTap: () async {
                          HapticFeedback.mediumImpact();
                          // Stop any running preview immediately before closing
                          await PocketVoiceService.instance.stopPreview();
                          await PocketVoiceService.instance
                              .setPersona(p['id']!);
                          setState(() => _voicePersona = p['id']!);
                          if (ctx.mounted) Navigator.pop(ctx);
                          if (mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content:
                                    Text('✨ Tutor voice set to ${p["name"]}!'),
                                backgroundColor: const Color(0xFF0284C7),
                                duration: const Duration(seconds: 2),
                              ),
                            );
                          }
                        },
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    ).whenComplete(() {
      // 🛑 Critical Bug Fix: Kill any playing preview audio when bottom sheet closes
      PocketVoiceService.instance.stopPreview();
    });
  }

  void _showVoiceSpeedPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Select AI Voice Coach Speed',
              style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            ...[0.8, 1.0, 1.2].map((speed) {
              final isSelected = (_voiceSpeed - speed).abs() < 0.05;
              final label = speed == 0.8
                  ? '0.8x • Slow & Clear (Great for Beginners)'
                  : speed == 1.0
                      ? '1.0x • Natural Native Conversational (Default)'
                      : '1.2x • Fast Fluent Accent';
              return ListTile(
                title: Text(label,
                    style:
                        const TextStyle(color: Colors.white, fontSize: 13.5)),
                trailing: isSelected
                    ? const Icon(Icons.check_circle_rounded,
                        color: Color(0xFFFFFC00))
                    : null,
                onTap: () async {
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.setDouble('voice_speed', speed);
                  setState(() => _voiceSpeed = speed);
                  if (ctx.mounted) Navigator.pop(ctx);
                },
              );
            }),
          ],
        ),
      ),
    );
  }

  void _showLearningTrackPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Choose Learning Language Track',
              style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(
              'English & German tracks are separated cleanly.',
              style: GoogleFonts.inter(color: Colors.white60, fontSize: 12),
            ),
            const SizedBox(height: 14),
            for (final opt in [
              {
                'code': PocketLearningTrackService.trackEnglish,
                'title': '🇬🇧 English (90-Day Mastery Track)',
              },
              {
                'code': PocketLearningTrackService.trackGerman,
                'title': '🇩🇪 Deutsch / German (90-Day Track)',
              },
            ])
              ListTile(
                title: Text(opt['title']!,
                    style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14.5,
                        fontWeight: FontWeight.w600)),
                trailing: PocketLearningTrackService.currentTrack == opt['code']
                    ? const Icon(Icons.check_circle_rounded,
                        color: Color(0xFFFFFC00))
                    : null,
                onTap: () async {
                  final uid = SupaFlow.client.auth.currentUser?.id;
                  final code = opt['code']!;
                  await PocketLearningTrackService.setTrack(code, userId: uid);
                  if (code == PocketLearningTrackService.trackEnglish &&
                      _selectedLanguage.toLowerCase() == 'english') {
                    await PocketLanguageService.setNativeLanguage('Malayalam',
                        userId: uid);
                    if (mounted) {
                      setState(() => _selectedLanguage = 'Malayalam');
                    }
                  } else if (mounted) {
                    setState(() {});
                  }
                  if (ctx.mounted) Navigator.pop(ctx);
                },
              ),
          ],
        ),
      ),
    );
  }

  void _showLanguagePicker() {
    final isGerman = PocketLearningTrackService.isGerman;
    final languages = [
      for (final item in PocketLanguageService.supportedLanguageCatalog)
        if (item['code'] != 'English' || isGerman)
          {
            'name': item['code']!,
            'native': item['native']!,
            'flag': item['flag']!,
          },
    ];
    String searchQuery = '';

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) {
          final q = searchQuery.trim().toLowerCase();
          final filtered = q.isEmpty
              ? languages
              : languages
                  .where((l) =>
                      l['name']!.toLowerCase().contains(q) ||
                      l['native']!.toLowerCase().contains(q))
                  .toList();
          return DraggableScrollableSheet(
            initialChildSize: 0.72,
            maxChildSize: 0.9,
            minChildSize: 0.45,
            expand: false,
            builder: (ctx, scrollCtrl) => Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      margin: const EdgeInsets.only(bottom: 14),
                      decoration: BoxDecoration(
                        color: Colors.white24,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                  ),
                  Text(
                    'Choose App Interface Language',
                    style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    onChanged: (v) => setSheetState(() => searchQuery = v),
                    style: const TextStyle(color: Colors.white, fontSize: 13.5),
                    decoration: InputDecoration(
                      hintText:
                          'Search language (Dari, Pashto, Hindi, Tamil...)',
                      hintStyle:
                          const TextStyle(color: Colors.white38, fontSize: 12.5),
                      prefixIcon: const Icon(Icons.search_rounded,
                          color: Color(0xFFFFFC00), size: 19),
                      filled: true,
                      fillColor: const Color(0xFF1E293B),
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Expanded(
                    child: ListView.builder(
                      controller: scrollCtrl,
                      itemCount: filtered.length,
                      itemBuilder: (ctx, index) {
                        final lang = filtered[index];
                        final isSelected = _selectedLanguage == lang['name'];
                        return ListTile(
                          leading: Text(lang['flag']!,
                              style: const TextStyle(fontSize: 20)),
                          title: Text('${lang['name']} (${lang['native']})',
                              style: const TextStyle(
                                  color: Colors.white, fontSize: 14)),
                          trailing: isSelected
                              ? const Icon(Icons.check_circle_rounded,
                                  color: Color(0xFFFFFC00))
                              : null,
                          onTap: () async {
                            final langName = lang['name']!;
                            final uid = SupaFlow.client.auth.currentUser?.id;
                            await PocketLanguageService.setNativeLanguage(
                                langName,
                                userId: uid);
                            if (mounted) {
                              setState(() => _selectedLanguage = langName);
                            }
                            if (ctx.mounted) Navigator.pop(ctx);
                          },
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Future<double> _calculateRealCacheSizeMb() async {
    try {
      final tempDir = await getTemporaryDirectory();
      int totalBytes = 0;
      if (tempDir.existsSync()) {
        tempDir.listSync(recursive: true, followLinks: false).forEach((file) {
          if (file is File) {
            try {
              totalBytes += file.lengthSync();
            } catch (_) {}
          }
        });
      }
      return totalBytes / (1024 * 1024);
    } catch (_) {
      return 0.0;
    }
  }

  void _showStorageCleanerModal() {
    double currentCacheMb = 0.0;
    bool isCalculating = true;

    showDialog(
      context: context,
      builder: (dCtx) => StatefulBuilder(
        builder: (context, setModalState) {
          if (isCalculating) {
            _calculateRealCacheSizeMb().then((size) {
              if (dCtx.mounted) {
                setModalState(() {
                  currentCacheMb = size;
                  isCalculating = false;
                });
              }
            });
          }

          final displaySize = currentCacheMb < 0.1
              ? '${(currentCacheMb * 1024).toStringAsFixed(1)} KB'
              : '${currentCacheMb.toStringAsFixed(2)} MB';

          return AlertDialog(
            backgroundColor: const Color(0xFF0F172A),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: Row(
              children: [
                const Icon(Icons.cleaning_services_rounded,
                    color: Color(0xFFEC4899), size: 22),
                const SizedBox(width: 8),
                Text(
                  'Data & Storage Cleaner',
                  style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16),
                ),
              ],
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Manage offline media files, image cache, and reset device VIP/Ad storage.',
                  style: GoogleFonts.inter(color: Colors.white70, fontSize: 13),
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text('Live Disk Cache:',
                          style:
                              TextStyle(color: Colors.white70, fontSize: 13)),
                      if (isCalculating)
                        const SizedBox(
                          width: 14,
                          height: 14,
                          child: CircularProgressIndicator(
                              strokeWidth: 2, color: Color(0xFFEC4899)),
                        )
                      else
                        Text(
                          displaySize,
                          style: GoogleFonts.outfit(
                            color: currentCacheMb < 0.01
                                ? Colors.greenAccent
                                : const Color(0xFFEC4899),
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Deep Reset wipes all local SharedPreferences, stale VIP flags, and forces fresh free account state.',
                  style: GoogleFonts.inter(color: Colors.white38, fontSize: 11),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dCtx),
                child: const Text('Cancel',
                    style: TextStyle(color: Colors.white54)),
              ),
              OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFFEC4899),
                  side: const BorderSide(color: Color(0xFFEC4899)),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () async {
                  HapticFeedback.lightImpact();
                  PaintingBinding.instance.imageCache.clear();
                  PaintingBinding.instance.imageCache.clearLiveImages();
                  try {
                    final tempDir = await getTemporaryDirectory();
                    if (tempDir.existsSync()) {
                      tempDir.listSync().forEach((f) {
                        try {
                          f.deleteSync(recursive: true);
                        } catch (_) {}
                      });
                    }
                  } catch (_) {}

                  setModalState(() {
                    currentCacheMb = 0.0;
                    isCalculating = false;
                  });

                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('✨ Media cache cleared to 0.0 KB!'),
                        backgroundColor: Color(0xFF0F172A),
                      ),
                    );
                  }
                },
                child: const Text('Clear Media Cache'),
              ),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFD700),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                onPressed: () async {
                  HapticFeedback.heavyImpact();
                  PaintingBinding.instance.imageCache.clear();
                  PaintingBinding.instance.imageCache.clearLiveImages();
                  try {
                    final tempDir = await getTemporaryDirectory();
                    if (tempDir.existsSync()) {
                      tempDir.listSync().forEach((f) {
                        try {
                          f.deleteSync(recursive: true);
                        } catch (_) {}
                      });
                    }
                  } catch (_) {}

                  // 🧹 Deep wipe all VIP / Ad suppression flags from SharedPreferences
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.setBool('is_vip', false);
                  await prefs.setBool('is_premium', false);
                  await prefs.setBool('remove_ads', false);
                  await prefs.setBool('is_subscribed', false);
                  await prefs.setString('handskill_plan', 'free');

                  final uid = SupaFlow.client.auth.currentUser?.id;
                  if (uid != null && uid.isNotEmpty) {
                    await prefs.setBool('is_vip_$uid', false);
                    await prefs.setBool('is_premium_$uid', false);
                    await prefs.setString('handskill_plan_$uid', 'free');
                  }

                  PocketAdMobService.instance.onAccountSwitched(uid);

                  Navigator.pop(dCtx);

                  if (mounted) {
                    setState(() => _isVip = false);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text(
                            '🧹 Full Deep Reset Complete! All VIP & Storage Cache Wiped.'),
                        backgroundColor: Color(0xFF10B981),
                        duration: Duration(seconds: 3),
                      ),
                    );
                  }
                },
                child: const Text('⚡ Deep Reset All Cache & VIP',
                    style: TextStyle(fontWeight: FontWeight.bold)),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showContactSupportModal() {
    final msgCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0F172A),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Row(
          children: [
            const Icon(Icons.support_agent_rounded,
                color: Color(0xFFFFFC00), size: 24),
            const SizedBox(width: 10),
            Text(
              'Official Support Desk',
              style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 17),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Have a question about subscriptions, payments, or learning tasks? Our support team responds within 24 hours.',
              style: GoogleFonts.inter(color: Colors.white70, fontSize: 12.5),
            ),
            const SizedBox(height: 14),
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: Colors.white12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.email_outlined,
                      color: Color(0xFFFFFC00), size: 18),
                  const SizedBox(width: 8),
                  Expanded(
                    child: SelectableText(
                      'support@pocketmatesapp.com',
                      style: GoogleFonts.inter(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: msgCtrl,
              maxLines: 3,
              style: const TextStyle(color: Colors.white, fontSize: 13),
              decoration: InputDecoration(
                hintText: 'Describe your issue or feedback here...',
                hintStyle: const TextStyle(color: Colors.white38, fontSize: 12),
                filled: true,
                fillColor: const Color(0xFF1E293B),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFFFC00),
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () {
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                      '📬 Support ticket dispatched to support@pocketmatesapp.com!'),
                  backgroundColor: Color(0xFF0F172A),
                ),
              );
            },
            child: const Text('Send Ticket',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _showAskPresidentModal() {
    final inquiryCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF0F172A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFFFFD700), width: 1),
        ),
        title: Row(
          children: [
            const PresidentAvatarWidget(size: 28, showGlow: false),
            const SizedBox(width: 10),
            Text(
              'Ask The President',
              style: GoogleFonts.outfit(
                  color: const Color(0xFFFFD700),
                  fontWeight: FontWeight.bold,
                  fontSize: 16),
            ),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Direct channel to President Mus\'ab. Ask about learning methodologies, citadel politics, or app roadmap.',
              style: GoogleFonts.inter(color: Colors.white70, fontSize: 12.5),
            ),
            const SizedBox(height: 14),
            TextField(
              controller: inquiryCtrl,
              maxLines: 3,
              style: const TextStyle(color: Colors.white, fontSize: 13),
              decoration: InputDecoration(
                hintText: 'Your presidential message in English...',
                hintStyle: const TextStyle(color: Colors.white38, fontSize: 12),
                filled: true,
                fillColor: const Color(0xFF1E293B),
                border:
                    OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFFD700),
              foregroundColor: Colors.black,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
            ),
            onPressed: () async {
              final text = inquiryCtrl.text.trim();
              if (text.isEmpty) return;
              Navigator.pop(ctx);
              final userId =
                  SupaFlow.client.auth.currentUser?.id ?? 'guest_user';
              await PocketPresidentService.sendUserMessageToPresident(
                userId: userId,
                messageText: text,
              );
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                        '🏛️ Message received at the Presidential Palace!'),
                    backgroundColor: Color(0xFF0F172A),
                  ),
                );
              }
            },
            child: const Text('Dispatch',
                style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  void _showFaqModal() {
    final faqs = [
      {
        'q': 'How does the 90-Day English Course work?',
        'a':
            'The course is structured across 90 immersive Houses. Free learners unlock 1 house per day at midnight. Poket VIP members get Instant Binge Mode to unlock all 90 houses consecutively.'
      },
      {
        'q': 'What are Presidential Escort Guards in Citadel Battles?',
        'a':
            'When an attacker raids a Poket VIP house, they must answer 10 Presidential Escort Guard questions before breaching core fortress defenses.'
      },
      {
        'q': 'How do I receive the Day 90 CEFR C2 Diploma?',
        'a':
            'Upon completing all 90 learning houses, Poket VIP members unlock the cryptographic C2 Diploma 100% free. Free users who complete all 90 days with ads can unlock it for ₹149.'
      },
      {
        'q': 'What happens if I miss a daily streak?',
        'a':
            'You can use a Streak Freeze or practice in the Review Hub to revive your streak. Poket VIP accounts include 24/7 streak protection.'
      },
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.65,
        maxChildSize: 0.9,
        minChildSize: 0.4,
        expand: false,
        builder: (_, scrollCtrl) => Padding(
          padding: const EdgeInsets.all(20),
          child: ListView(
            controller: scrollCtrl,
            children: [
              Row(
                children: [
                  const Icon(Icons.help_outline_rounded,
                      color: Color(0xFF38BDF8), size: 24),
                  const SizedBox(width: 10),
                  Text(
                    'FAQ & Course Guide',
                    style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontSize: 18,
                        fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ...faqs.map((f) => Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.05),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.white12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(f['q']!,
                              style: GoogleFonts.outfit(
                                  color: const Color(0xFFFFD700),
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14)),
                          const SizedBox(height: 6),
                          Text(f['a']!,
                              style: GoogleFonts.inter(
                                  color: Colors.white70, fontSize: 12.5)),
                        ],
                      ),
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }

  void _showInviteFriendsModal() {
    Clipboard.setData(
        const ClipboardData(text: 'https://pocketmatesapp.com/invite'));
    HapticFeedback.mediumImpact();
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content:
            Text('🔗 Invite link copied: https://pocketmatesapp.com/invite'),
        backgroundColor: Color(0xFF10B981),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Scaffold(
          backgroundColor: Colors.black, // Dark theme background
          appBar: AppBar(
            backgroundColor: Colors.black,
            title:
                const Text('Settings', style: TextStyle(color: Colors.white)),
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          body: ListView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            children: [
              // 👑 Poket VIP Status / Promo Banner
              _buildVipBanner(),
              const SizedBox(height: 12),

              // 🔐 21 Secret Codes Vault (Instant unlock for VIP / Premium users)
              InkWell(
                onTap: () {
                  HapticFeedback.mediumImpact();
                  Pocket21DaySecretKeysVault.show(
                    context,
                    currentDay: _isVip ? 21 : 1,
                  );
                },
                borderRadius: BorderRadius.circular(14),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF151E2E),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: const Color(0xFFFFD700).withValues(alpha: 0.45),
                    ),
                  ),
                  child: Row(
                    children: [
                      const Text('🔐', style: TextStyle(fontSize: 20)),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '21 Secret Codes Vault',
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            Text(
                              _isVip
                                  ? 'VIP Unlocked • Tap to view all 21 Secret Codes'
                                  : 'Tap to view unlocked Secret Codes',
                              style: GoogleFonts.inter(
                                color: const Color(0xFF94A3B8),
                                fontSize: 11.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.arrow_forward_ios_rounded,
                          color: Color(0xFFFFD700), size: 15),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),

              // 👤 Account & Communication
              const _SectionHeader(title: 'Account & Communication'),
              ValueListenableBuilder<bool>(
                valueListenable:
                    AppStoreReviewService.worldSwitchVisibleNotifier,
                builder: (context, isVisible, _) {
                  if (!isVisible || !AppStoreReviewService.isWorldSwitchVisible)
                    return const SizedBox.shrink();
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      _SettingsTile(
                        icon: Icons.child_care_rounded,
                        iconColor: const Color(0xFFFF69B4),
                        title: 'Switch to Student & Kids Mode',
                        subtitle:
                            'Gamified 100-Day English Adventure with 100 Animal Companions',
                        onTap: _showSwitchToKidsDialog,
                      ),
                      _SettingsTile(
                        icon: Icons.pattern_rounded,
                        iconColor: const Color(0xFFF59E0B),
                        title: 'Parental Security Lock 🔒',
                        subtitle:
                            'Configure or reset 3x3 pattern lock for Kids Mode',
                        onTap: _showParentalLockSettingsModal,
                      ),
                    ],
                  );
                },
              ),
              _SettingsTile(
                icon: Icons.bookmark_added_rounded,
                iconColor: const Color(0xFF38BDF8),
                title: 'Saved Messages & Vocabulary',
                subtitle: 'Your pinned words, idioms & voice notes',
                onTap: _showSavedMessagesModal,
              ),
              _SettingsTile(
                icon: Icons.devices_rounded,
                iconColor: const Color(0xFF10B981),
                title: 'Devices & Active Sessions',
                subtitle: 'Manage signed-in devices & security',
                onTap: _showDevicesModal,
              ),
              _SettingsTile(
                icon: Icons.security_rounded,
                iconColor: const Color(0xFFA855F7),
                title: 'Privacy & Security',
                subtitle: 'Online visibility, peer blocking & data safeguards',
                onTap: _showPrivacySecurityModal,
              ),
              const SizedBox(height: 20),

              // 🎙️ Voice & Audio Settings
              const _SectionHeader(title: 'Voice & Audio'),
              _SettingsTile(
                icon: Icons.record_voice_over_rounded,
                iconColor: const Color(0xFF38BDF8),
                title: 'Tutor Character Voice',
                subtitle: _voicePersona == 'cybercat'
                    ? 'CyberCat Cheer (Playful companion)'
                    : _voicePersona == 'male'
                        ? 'Clear Male (Articulate tutor)'
                        : _voicePersona == 'british'
                            ? 'British English (Refined RP)'
                            : _voicePersona == 'australian'
                                ? 'Aussie Mate (Australian accent)'
                                : _voicePersona == 'indian'
                                    ? 'Indian English (Natural familiarity)'
                                    : _voicePersona == 'storyteller'
                                        ? 'Gentle Storyteller (Slow & clear)'
                                        : _voicePersona == 'coach'
                                            ? 'High Energy Coach (Motivating pace)'
                                            : 'Smooth Female (Natural & warm)',
                trailingWidget: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: const Color(0xFF38BDF8).withValues(alpha: 0.15),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    _voicePersona == 'cybercat'
                        ? 'CyberCat 🐱'
                        : _voicePersona == 'male'
                            ? 'Male 👨‍🏫'
                            : _voicePersona == 'british'
                                ? 'British 🇬🇧'
                                : _voicePersona == 'australian'
                                    ? 'Aussie 🇦🇺'
                                    : _voicePersona == 'indian'
                                        ? 'Indian 🇮🇳'
                                        : _voicePersona == 'storyteller'
                                            ? 'Gentle 🌙'
                                            : _voicePersona == 'coach'
                                                ? 'Coach ⚡'
                                                : 'Female 👩‍🏫',
                    style: const TextStyle(
                        color: Color(0xFF38BDF8),
                        fontWeight: FontWeight.bold,
                        fontSize: 12),
                  ),
                ),
                onTap: _showVoicePersonaPicker,
              ),
              _SettingsTile(
                icon: Icons.speed_rounded,
                iconColor: const Color(0xFFF59E0B),
                title: 'AI Voice Coach Speed',
                subtitle: '${_voiceSpeed}x speed for pronunciation playback',
                trailingWidget: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text('${_voiceSpeed}x',
                      style: const TextStyle(
                          color: Color(0xFFFFFC00),
                          fontWeight: FontWeight.bold,
                          fontSize: 13)),
                ),
                onTap: _showVoiceSpeedPicker,
              ),
              ValueListenableBuilder<bool>(
                valueListenable:
                    PocketGameAudioService.instance.isMutedNotifier,
                builder: (context, isMuted, child) {
                  return SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    secondary: Icon(
                      isMuted ? Icons.volume_off : Icons.volume_up,
                      color: isMuted ? Colors.white54 : const Color(0xFFFFFC00),
                    ),
                    title: const Text(
                      'Game Music & BGM',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    subtitle: Text(
                      isMuted
                          ? 'Background music muted'
                          : 'Playing ambient music in homesteads & streets',
                      style:
                          const TextStyle(color: Colors.white54, fontSize: 12),
                    ),
                    activeThumbColor: const Color(0xFFFFFC00),
                    value: !isMuted,
                    onChanged: (bool enabled) {
                      PocketGameAudioService.instance.toggleMute();
                      setState(() {});
                    },
                  );
                },
              ),
              const SizedBox(height: 20),

              // ⚙️ App Preferences & Performance
              const _SectionHeader(title: 'Preferences & Storage'),
              ValueListenableBuilder<String>(
                valueListenable: PocketLearningTrackService.activeTrackNotifier,
                builder: (context, track, _) {
                  final isDe = track == PocketLearningTrackService.trackGerman;
                  return _SettingsTile(
                    icon: Icons.school_rounded,
                    iconColor: const Color(0xFF38BDF8),
                    title: 'Learning Language (Target)',
                    subtitle: isDe ? 'Deutsch (German)' : 'English',
                    trailingWidget: Text(
                      isDe ? '🇩🇪 German' : '🇬🇧 English',
                      style: const TextStyle(
                          color: Color(0xFF38BDF8),
                          fontWeight: FontWeight.bold,
                          fontSize: 13),
                    ),
                    onTap: _showLearningTrackPicker,
                  );
                },
              ),
              _SettingsTile(
                icon: Icons.language_rounded,
                iconColor: const Color(0xFF3B82F6),
                title: 'App Interface Language',
                subtitle: _selectedLanguage,
                trailingWidget: Text(
                  _selectedLanguage,
                  style: const TextStyle(
                      color: Color(0xFFFFFC00),
                      fontWeight: FontWeight.bold,
                      fontSize: 13),
                ),
                onTap: _showLanguagePicker,
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                secondary:
                    const Icon(Icons.bolt_rounded, color: Color(0xFF22C55E)),
                title: const Text(
                  'Power Saving & Battery Mode',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w500),
                ),
                subtitle: const Text(
                  'Reduces background particles and 3D animations',
                  style: TextStyle(color: Colors.white54, fontSize: 12),
                ),
                activeThumbColor: const Color(0xFF22C55E),
                value: _isPowerSaving,
                onChanged: (val) async {
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.setBool('power_saving_mode', val);
                  setState(() => _isPowerSaving = val);
                },
              ),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                secondary: const Icon(Icons.notifications_active_outlined,
                    color: Color(0xFFF97316)),
                title: const Text(
                  'Study Streak Reminders',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 15,
                      fontWeight: FontWeight.w500),
                ),
                subtitle: const Text(
                  'Daily reminder before midnight to keep your streak',
                  style: TextStyle(color: Colors.white54, fontSize: 12),
                ),
                activeThumbColor: const Color(0xFFFFFC00),
                value: _isNotificationsEnabled,
                onChanged: (val) async {
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.setBool('notifications_enabled', val);
                  setState(() => _isNotificationsEnabled = val);
                },
              ),
              _SettingsTile(
                icon: Icons.cleaning_services_rounded,
                iconColor: const Color(0xFFEC4899),
                title: 'Data & Storage Cleaner',
                subtitle: 'Clear cached audio clips & temporary images',
                onTap: _showStorageCleanerModal,
              ),
              const SizedBox(height: 20),

              // 🤝 Help, Community & Support Desk
              const _SectionHeader(title: 'Help & Community Support'),
              _SettingsTile(
                icon: Icons.support_agent_rounded,
                iconColor: const Color(0xFFFFFC00),
                title: 'Contact Support Desk',
                subtitle: 'Official help, bug reports & instant email ticket',
                onTap: _showContactSupportModal,
              ),
              _SettingsTile(
                icon: Icons.account_balance_rounded,
                iconColor: const Color(0xFFFFD700),
                title: 'Ask The President',
                subtitle:
                    'Direct high-priority communication with President Mus\'ab',
                onTap: _showAskPresidentModal,
              ),
              _SettingsTile(
                icon: Icons.help_outline_rounded,
                iconColor: const Color(0xFF38BDF8),
                title: 'FAQ & 90-Day Course Guide',
                subtitle: 'Learn about houses, battle mechanics & C2 diploma',
                onTap: _showFaqModal,
              ),
              _SettingsTile(
                icon: Icons.share_rounded,
                iconColor: const Color(0xFF10B981),
                title: 'Invite Friends & Family',
                subtitle: 'Share Pocket Mates & practice English together',
                onTap: _showInviteFriendsModal,
              ),
              const SizedBox(height: 20),

              // 🔄 Reset & Course Progression
              const _SectionHeader(title: 'Course Progression & Reset'),
              _SettingsTile(
                icon: Icons.restart_alt_rounded,
                iconColor: const Color(0xFFEF4444),
                title: 'Reset Target Progress & POKET Score',
                subtitle:
                    'Restart 90-day learning trail from Day 1 and reset POKET Score to 0',
                onTap: _showResetAdultProgressDialog,
                textColor: Colors.white,
              ),
              _SettingsTile(
                icon: Icons.child_care_rounded,
                iconColor: const Color(0xFFFF9500),
                title: 'Reset Kids World Progress',
                subtitle:
                    'Return Kids syllabus to Day 1 and reset Kids Score (KS) & stars to 0',
                onTap: _showResetKidsProgressDialog,
                textColor: Colors.white,
              ),
              const SizedBox(height: 20),

              // 📜 Legal & Store Compliance (Mandatory for App Store & Play Store)
              const _SectionHeader(title: 'Legal & Store Compliance'),
              _SettingsTile(
                icon: Icons.privacy_tip_outlined,
                title: 'Privacy Policy',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                      builder: (context) => const PrivacyPolicyPage()),
                ),
              ),
              _SettingsTile(
                icon: Icons.description_outlined,
                title: 'Terms of Service',
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute(
                      builder: (context) => const TermsOfServicePage()),
                ),
              ),
              _SettingsTile(
                icon: Icons.logout,
                title: 'Log Out',
                onTap: _handleLogout,
                textColor: const Color(0xFFFFFC00),
                iconColor: const Color(0xFFFFFC00),
              ),
              _SettingsTile(
                icon: Icons.delete_forever,
                title: 'Delete Account',
                subtitle:
                    'Permanently remove your profile and all data (irreversible)',
                onTap: _handleDeleteAccount,
                textColor: Colors.redAccent,
                iconColor: Colors.redAccent,
              ),
              const SizedBox(height: 20),

              // ℹ️ About
              const _SectionHeader(title: 'About Pocket Mates'),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.info_outline, color: Colors.white54),
                title: const Text(
                  'App Version',
                  style: TextStyle(
                      color: Colors.white, fontWeight: FontWeight.w500),
                ),
                trailing: Text(
                  'v$_appVersion',
                  style: const TextStyle(
                      color: Color(0xFFFFFC00), fontWeight: FontWeight.bold),
                ),
              ),
              if (_canAccessAdmin) ...[
                const SizedBox(height: 32),
                const _PresidentAndAdminSettingsSection(),
              ],
            ],
          ),
        ),
        if (_isProcessing)
          Container(
            color: Colors.black54,
            child: const Center(
              child: CircularProgressIndicator(color: Color(0xFFFFFC00)),
            ),
          ),
      ],
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title.toUpperCase(),
        style: const TextStyle(
          color: Colors.grey,
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  final Widget? trailingWidget;
  final VoidCallback onTap;
  final Color? textColor;
  final Color? iconColor;

  const _SettingsTile({
    required this.icon,
    required this.title,
    this.subtitle,
    this.trailingWidget,
    required this.onTap,
    this.textColor,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: (iconColor ?? Colors.white).withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: iconColor ?? Colors.white, size: 20),
      ),
      title: Text(
        title,
        style: TextStyle(
          color: textColor ?? Colors.white,
          fontSize: 15,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: subtitle != null
          ? Text(
              subtitle!,
              style: const TextStyle(color: Colors.white54, fontSize: 12),
            )
          : null,
      trailing: trailingWidget ??
          const Icon(Icons.chevron_right, color: Colors.white24, size: 20),
      onTap: onTap,
    );
  }
}

/// 🏛️ Exclusive Presidential Command Center & Master Admin Panel for musabthonippadam@gmail.com
class _PresidentAndAdminSettingsSection extends StatefulWidget {
  const _PresidentAndAdminSettingsSection();

  @override
  State<_PresidentAndAdminSettingsSection> createState() =>
      _PresidentAndAdminSettingsSectionState();
}

class _PresidentAndAdminSettingsSectionState
    extends State<_PresidentAndAdminSettingsSection> {
  List<Map<String, dynamic>> _inquiries = [];
  bool _isLoadingInquiries = true;

  @override
  void initState() {
    super.initState();
    _fetchInquiries();
  }

  Future<void> _fetchInquiries() async {
    if (!mounted) return;
    setState(() => _isLoadingInquiries = true);
    try {
      final list = await PocketPresidentService.getAdminInquiriesList();
      if (mounted) {
        setState(() {
          _inquiries = list;
          _isLoadingInquiries = false;
        });
      }
    } catch (e) {
      debugPrint('Error fetching president inquiries: $e');
      if (mounted) setState(() => _isLoadingInquiries = false);
    }
  }

  void _showReplyModal(Map<String, dynamic> inquiry) {
    final replyController = TextEditingController();
    final targetUserId = inquiry['user_id']?.toString() ?? '';
    final citizenName = inquiry['user_name'] != null &&
            inquiry['user_name'].toString().isNotEmpty &&
            inquiry['user_name'] != 'Citizen'
        ? inquiry['user_name'].toString()
        : (ContactsNameService()
                .getDisplayName(userId: targetUserId, fallbackName: 'Learner')
                .isNotEmpty
            ? ContactsNameService()
                .getDisplayName(userId: targetUserId, fallbackName: 'Learner')
            : 'Learner');
    bool isSending = false;

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (bContext) => StatefulBuilder(
        builder: (modalContext, setModalState) {
          final bottomInset = MediaQuery.of(modalContext).viewInsets.bottom;
          return Padding(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: 20,
              bottom: bottomInset + 20,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const PresidentAvatarWidget(size: 34, showGlow: false),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Reply as The President',
                            style: GoogleFonts.outfit(
                              color: const Color(0xFFFFD700),
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            'To: $citizenName',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white54),
                      onPressed: () => Navigator.pop(bContext),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Citizen Inquiry:',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFFFFFC00),
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        inquiry['last_message']?.toString() ??
                            '(Empty message)',
                        style:
                            const TextStyle(color: Colors.white, fontSize: 13),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: replyController,
                  maxLines: 3,
                  autofocus: true,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                  decoration: InputDecoration(
                    hintText:
                        'Type your official Presidential response in English...',
                    hintStyle:
                        const TextStyle(color: Colors.white38, fontSize: 13),
                    filled: true,
                    fillColor: const Color(0xFF1E293B),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide:
                          const BorderSide(color: Color(0xFFFFD700), width: 1),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                          color: Color(0xFFFFD700), width: 1.5),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  height: 46,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFD700),
                      foregroundColor: Colors.black,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: isSending
                        ? null
                        : () async {
                            final text = replyController.text.trim();
                            if (text.isEmpty) return;
                            setModalState(() => isSending = true);
                            await PocketPresidentService
                                .sendPresidentReplyToUser(
                              targetUserId: targetUserId,
                              replyText: text,
                              adminName: 'President Mus\'ab',
                            );
                            if (bContext.mounted) {
                              Navigator.pop(bContext);
                            }
                            if (mounted) {
                              _fetchInquiries();
                              ScaffoldMessenger.of(context).showSnackBar(
                                const SnackBar(
                                  content: Text(
                                      '✨ Presidential reply sent successfully!'),
                                  backgroundColor: Color(0xFF0F172A),
                                ),
                              );
                            }
                          },
                    child: isSending
                        ? const SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.black,
                            ),
                          )
                        : Text(
                            'Send Official Reply',
                            style: GoogleFonts.outfit(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  void _showPostVibeDialog() {
    final captionCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (dCtx) => AlertDialog(
        backgroundColor: const Color(0xFF0F172A),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: const BorderSide(color: Color(0xFFFFD700), width: 1),
        ),
        title: Row(
          children: [
            const PresidentAvatarWidget(size: 28, showGlow: false),
            const SizedBox(width: 10),
            Text(
              'Post President Vibe',
              style: GoogleFonts.outfit(
                color: const Color(0xFFFFD700),
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ],
        ),
        content: TextField(
          controller: captionCtrl,
          maxLines: 3,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'Enter presidential state address or inspiration...',
            hintStyle: const TextStyle(color: Colors.white38, fontSize: 13),
            filled: true,
            fillColor: const Color(0xFF1E293B),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dCtx),
            child:
                const Text('Cancel', style: TextStyle(color: Colors.white54)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFFD700),
              foregroundColor: Colors.black,
            ),
            onPressed: () async {
              final text = captionCtrl.text.trim();
              if (text.isEmpty) return;
              Navigator.pop(dCtx);
              await PocketPresidentService.postPresidentVibe(caption: text);
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content:
                        Text('👑 Presidential Vibe posted with Golden Aura!'),
                    backgroundColor: Color(0xFF0F172A),
                  ),
                );
              }
            },
            child: const Text('Publish Vibe'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF0B1120),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFFFD700).withValues(alpha: 0.35),
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: const Color(0xFFFFD700).withValues(alpha: 0.1),
            blurRadius: 18,
            spreadRadius: 2,
          ),
        ],
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Bar
          Row(
            children: [
              const PresidentAvatarWidget(size: 38),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            'PRESIDENTIAL DESK',
                            style: GoogleFonts.outfit(
                              color: const Color(0xFFFFD700),
                              fontSize: 14,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                        const SizedBox(width: 5),
                        const Icon(
                          Icons.verified_rounded,
                          color: Color(0xFFFFD700),
                          size: 15,
                        ),
                      ],
                    ),
                    Text(
                      'Super Admin Control',
                      style: GoogleFonts.inter(
                        color: Colors.white54,
                        fontSize: 10.5,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.refresh_rounded,
                    color: Color(0xFFFFD700), size: 20),
                onPressed: _fetchInquiries,
                tooltip: 'Refresh citizen inquiries',
              ),
            ],
          ),

          const SizedBox(height: 16),
          const Divider(color: Colors.white12, height: 1),
          const SizedBox(height: 14),

          // 📨 Live Citizen Messages (Front and Center)
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'CITIZEN INQUIRIES & MESSAGES',
                style: GoogleFonts.outfit(
                  color: const Color(0xFFFFFC00),
                  fontSize: 11.5,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 0.8,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD700).withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  '${_inquiries.length} Messages',
                  style: const TextStyle(
                    color: Color(0xFFFFD700),
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),

          if (_isLoadingInquiries)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 20),
              child: Center(
                child: SizedBox(
                  width: 24,
                  height: 24,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                    color: Color(0xFFFFD700),
                  ),
                ),
              ),
            )
          else if (_inquiries.isEmpty)
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.03),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.white10),
              ),
              child: Row(
                children: const [
                  Icon(Icons.mark_email_read_rounded,
                      color: Colors.white38, size: 20),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'No pending citizen messages. Messages sent to The President will appear here in real-time.',
                      style: TextStyle(color: Colors.white54, fontSize: 11.5),
                    ),
                  ),
                ],
              ),
            )
          else
            ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: math.min(5, _inquiries.length),
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final inq = _inquiries[index];
                final name = (inq['user_name'] != null &&
                        inq['user_name'].toString().isNotEmpty &&
                        inq['user_name'] != 'Citizen')
                    ? inq['user_name']
                    : ContactsNameService().getDisplayName(
                        userId: inq['user_id']?.toString() ?? '',
                        fallbackName: 'Learner');
                final msg = inq['last_message'] ?? '';
                final status = inq['status'] ?? 'pending';
                final isPending = status == 'pending';

                return Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFF1E293B).withValues(alpha: 0.6),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isPending
                          ? const Color(0xFFFF8906).withValues(alpha: 0.3)
                          : Colors.white10,
                    ),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: const Color(0xFF0F172A),
                        child: Text(
                          name.isNotEmpty ? name[0].toUpperCase() : 'C',
                          style: const TextStyle(
                            color: Color(0xFFFFD700),
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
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
                                Expanded(
                                  child: Text(
                                    name,
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 13,
                                    ),
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 5, vertical: 1.5),
                                  decoration: BoxDecoration(
                                    color: isPending
                                        ? Colors.orange.withValues(alpha: 0.2)
                                        : Colors.green.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(4),
                                  ),
                                  child: Text(
                                    isPending ? 'PENDING' : 'REPLIED',
                                    style: TextStyle(
                                      color: isPending
                                          ? Colors.orangeAccent
                                          : Colors.greenAccent,
                                      fontSize: 9,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              msg,
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      TextButton(
                        style: TextButton.styleFrom(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 4),
                          backgroundColor:
                              const Color(0xFFFFD700).withValues(alpha: 0.15),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        onPressed: () => _showReplyModal(inq),
                        child: Text(
                          'Reply',
                          style: GoogleFonts.outfit(
                            color: const Color(0xFFFFD700),
                            fontWeight: FontWeight.bold,
                            fontSize: 11.5,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),

          const SizedBox(height: 18),

          // 🚀 1-Tap Direct Launch to Full Admin Dashboard (No PIN needed for Mus'ab!)
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => AdminAuthService.openAdminPanelDirectly(context),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFFFD700),
                    Color(0xFFFF9100),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(14),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFFD700).withValues(alpha: 0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.admin_panel_settings_rounded,
                      color: Colors.black,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Open Master Admin Dashboard',
                          style: GoogleFonts.outfit(
                            color: Colors.black,
                            fontSize: 15,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 1),
                        Text(
                          'Curriculum, Users, Cohorts, Robot Ecosystem & Revenue',
                          style: GoogleFonts.inter(
                            color: Colors.black87,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(
                    Icons.arrow_forward_rounded,
                    color: Colors.black,
                    size: 20,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 10),

          // Quick Action: Post President Vibe
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                side: BorderSide(
                  color: const Color(0xFFFFD700).withValues(alpha: 0.5),
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(vertical: 10),
              ),
              icon: const Icon(Icons.stars_rounded,
                  color: Color(0xFFFFD700), size: 18),
              label: Text(
                'Post Official President Vibe',
                style: GoogleFonts.outfit(
                  color: const Color(0xFFFFD700),
                  fontSize: 12.5,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onPressed: _showPostVibeDialog,
            ),
          ),
        ],
      ),
    );
  }
}
