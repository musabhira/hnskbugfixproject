import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';

/// Saved "how do I want to open a Day" preference, per learning track.
///
/// Values: [list] or [openWorld]. `null` means the user has never chosen, so the
/// first Day tap shows the preference bottom sheet.
class PocketDayUiMode {
  static const String list = 'list';
  static const String openWorld = 'open_world';

  static final Map<String, ValueNotifier<String?>> _notifiers = {};
  static final Set<String> _loaded = {};

  /// Kerala PSC already shipped with this key, so keep it to preserve choices.
  static String _key(String track) => track == PocketLearningTrackService.trackPsc
      ? 'psc_preferred_ui_mode'
      : 'pm_day_ui_mode_$track';

  /// Live preference for a track (UI such as the Target Page pill listens to it).
  static ValueNotifier<String?> notifier(String track) {
    final n = _notifiers.putIfAbsent(track, () => ValueNotifier<String?>(null));
    if (_loaded.add(track)) {
      SharedPreferences.getInstance().then((p) {
        final v = p.getString(_key(track));
        if (v == list || v == openWorld) n.value = v;
      });
    }
    return n;
  }

  static Future<String?> get(String track) async {
    final p = await SharedPreferences.getInstance();
    final v = p.getString(_key(track));
    final out = (v == list || v == openWorld) ? v : null;
    notifier(track).value = out;
    return out;
  }

  static Future<void> set(String track, String mode) async {
    if (mode != list && mode != openWorld) return;
    final p = await SharedPreferences.getInstance();
    await p.setString(_key(track), mode);
    notifier(track).value = mode;
  }

  /// Saves [toMode], then REPLACES the current Day route with the other UI
  /// (no stacking, no flash) and confirms with a SnackBar.
  static Future<void> switchAndReplace(
    BuildContext context, {
    required String track,
    required String toMode,
    required WidgetBuilder builder,
  }) async {
    await set(track, toMode);
    if (!context.mounted) return;
    final messenger = ScaffoldMessenger.of(context);
    Navigator.of(context).pushReplacement(MaterialPageRoute(builder: builder));
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(
        duration: const Duration(milliseconds: 1600),
        backgroundColor: const Color(0xFF161B2A),
        content: Text(
          toMode == list ? 'Switched to List View' : 'Switched to Open World',
          style: GoogleFonts.inter(color: Colors.white, fontSize: 12.5),
        ),
      ));
  }

  /// Returns the saved mode, or asks once with a bottom sheet and saves the answer.
  /// Returns null if the user dismissed the sheet without choosing.
  static Future<String?> resolveOrAsk(
    BuildContext context, {
    required String track,
    required int day,
  }) async {
    final saved = await get(track);
    if (saved != null) return saved;
    if (!context.mounted) return null;
    final chosen = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: const Color(0xFF0F172A),
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheetCtx) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Which UI do you prefer?',
                  style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800)),
              const SizedBox(height: 4),
              Text(
                'Saved as your default for every Day. You can switch anytime from the ⋮ menu inside a Day.',
                style: GoogleFonts.inter(color: Colors.white60, fontSize: 12),
              ),
              const SizedBox(height: 16),
              _option(
                sheetCtx,
                emoji: '📋',
                title: 'List View (Recommended)',
                subtitle:
                    'Clean Day $day step-by-step list • fast and simple',
                value: list,
                highlighted: true,
              ),
              const SizedBox(height: 10),
              _option(
                sheetCtx,
                emoji: '🌍',
                title: 'Open World',
                subtitle: 'Drive & explore the adventure map',
                value: openWorld,
                highlighted: false,
              ),
            ],
          ),
        ),
      ),
    );
    if (chosen == null) return null;
    await set(track, chosen);
    return chosen;
  }

  static Widget _option(
    BuildContext ctx, {
    required String emoji,
    required String title,
    required String subtitle,
    required String value,
    required bool highlighted,
  }) {
    return ListTile(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
            color: highlighted ? const Color(0xFF10B981) : Colors.white24),
      ),
      tileColor: highlighted
          ? const Color(0xFF10B981).withValues(alpha: 0.14)
          : const Color(0xFF1E293B),
      leading: Text(emoji, style: const TextStyle(fontSize: 22)),
      title: Text(title,
          style: GoogleFonts.outfit(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 14.5)),
      subtitle: Text(subtitle,
          style: GoogleFonts.inter(color: Colors.white70, fontSize: 11.5)),
      onTap: () => Navigator.pop(ctx, value),
    );
  }
}

/// Floating pill on each Target Page showing the saved mode (📋 List / 🌍 World).
/// Tapping flips and saves the preference.
class PocketDayUiModePill extends StatelessWidget {
  final String track;
  const PocketDayUiModePill({super.key, required this.track});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String?>(
      valueListenable: PocketDayUiMode.notifier(track),
      builder: (context, mode, _) {
        final isWorld = mode == PocketDayUiMode.openWorld;
        return InkWell(
          borderRadius: BorderRadius.circular(10),
          onTap: () async {
            HapticFeedback.selectionClick();
            final next = isWorld ? PocketDayUiMode.list : PocketDayUiMode.openWorld;
            await PocketDayUiMode.set(track, next);
            if (!context.mounted) return;
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(SnackBar(
                duration: const Duration(seconds: 2),
                backgroundColor: const Color(0xFF161B2A),
                content: Text(
                  next == PocketDayUiMode.list
                      ? 'Days now open in List View 📋'
                      : 'Days now open in Open World 🌍',
                  style: GoogleFonts.inter(color: Colors.white, fontSize: 12.5),
                ),
              ));
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 6),
            decoration: BoxDecoration(
              color: const Color(0xFF131722).withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: Colors.white12, width: 0.8),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(isWorld ? '🌍' : '📋', style: const TextStyle(fontSize: 11)),
                const SizedBox(width: 4),
                Text(isWorld ? 'World' : 'List',
                    style: GoogleFonts.outfit(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 11)),
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Display info for one step row in [PocketDayStepListPage].
class DayStepDisplay {
  final String title;
  final String icon;
  const DayStepDisplay(this.title, this.icon);
}

/// 🚆 Shared "Where-is-my-Train" step list (the English Day List UI) for any track.
/// Pops with [PocketDayUiMode.openWorld] when the user picks "Switch to Open World".
class PocketDayStepListPage extends StatefulWidget {
  final int day;
  final int totalSteps;
  final Map<String, bool> Function() getFlags;
  final DayStepDisplay Function(int step) getStepDisplay;
  final Future<void> Function(int step) onStepTap;
  final VoidCallback? onFeedbackTap;
  final String track;
  final VoidCallback onSwitchToWorld;
  final int? secretStep;
  final bool Function()? isSecretUnlocked;
  final VoidCallback? onSecretTap;

  const PocketDayStepListPage({
    super.key,
    required this.track,
    required this.day,
    required this.totalSteps,
    required this.getFlags,
    required this.getStepDisplay,
    required this.onStepTap,
    required this.onSwitchToWorld,
    this.onFeedbackTap,
    this.secretStep,
    this.isSecretUnlocked,
    this.onSecretTap,
  });

  @override
  State<PocketDayStepListPage> createState() => _PocketDayStepListPageState();
}

class _PocketDayStepListPageState extends State<PocketDayStepListPage> {
  static const Color _bg = Color(0xFF0A0F14);
  static const Color _cardBg = Color(0xFF151E2E);
  static const Color _border = Color(0xFF243047);
  static const Color _yellow = Color(0xFFFFFC00);
  static const Color _green = Color(0xFF10B981);

  late Map<String, bool> _flags;

  @override
  void initState() {
    super.initState();
    _flags = Map<String, bool>.from(widget.getFlags());
  }

  @override
  Widget build(BuildContext context) {
    final n = widget.totalSteps;
    return Scaffold(
      backgroundColor: _bg,
      bottomNavigationBar: const SafeArea(
        top: false,
        child: PocketBannerAdWidget(margin: EdgeInsets.symmetric(vertical: 4)),
      ),
      appBar: AppBar(
        backgroundColor: _bg,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: Colors.white, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Day ${widget.day}',
            style: GoogleFonts.outfit(
                color: Colors.white,
                fontWeight: FontWeight.w800,
                fontSize: 17)),
        actions: [
          IconButton(
            tooltip: 'Switch to Open World',
            icon: const Icon(Icons.public, color: _yellow, size: 24),
            onPressed: () {
              HapticFeedback.selectionClick();
              widget.onSwitchToWorld();
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
        children: [
          for (int i = 0; i < n; i++) ...[
            _row(context, slot: i + 1, isLast: i == n - 1),
            if (widget.secretStep != null &&
                widget.onSecretTap != null &&
                (i + 1 == widget.secretStep ||
                    (widget.secretStep! >= n && i == n - 1)))
              _secretBox(),
            if ((i + 1) % 3 == 0 && i != n - 1)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: PocketNativeAdCard(
                  key: ValueKey('step_list_native_${widget.track}_${widget.day}_$i'),
                  placement: PocketAdPlacement.learningStep,
                  margin: EdgeInsets.zero,
                ),
              ),
          ],
          if (widget.onFeedbackTap != null) ...[
            const SizedBox(height: 12),
            GestureDetector(
              onTap: widget.onFeedbackTap,
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                      colors: [Color(0xFFEF4444), Color(0xFFDC2626)]),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(
                      color: const Color(0xFFFFD700).withValues(alpha: 0.8),
                      width: 1.5),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.mark_email_unread_rounded,
                        color: Colors.white, size: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('FEEDBACK BOX',
                              style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w900)),
                          Text('Help us improve app • Tap to send',
                              style: GoogleFonts.inter(
                                  color: const Color(0xFFFEF08A),
                                  fontSize: 11.5,
                                  fontWeight: FontWeight.w600)),
                        ],
                      ),
                    ),
                    const Icon(Icons.arrow_forward_ios_rounded,
                        color: Colors.white, size: 15),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _secretBox() {
    final unlocked = widget.isSecretUnlocked?.call() ?? false;
    return Row(
      children: [
        const SizedBox(
          width: 34,
          child: Center(
              child: SizedBox(width: 3, height: 64, child: ColoredBox(color: _border))),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: GestureDetector(
              onTap: widget.onSecretTap,
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                      colors: [Color(0xFFEF4444), Color(0xFFDC2626)]),
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                      color: const Color(0xFFFFD700).withValues(alpha: 0.85),
                      width: 1.5),
                ),
                child: Row(
                  children: [
                    Icon(unlocked ? Icons.lock_open_rounded : Icons.lock_rounded,
                        color: Colors.white, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('SECRET CODE ${widget.day}',
                              style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 13.5,
                                  fontWeight: FontWeight.w900)),
                          Text(
                              unlocked
                                  ? 'Tap to Unlock 🎁'
                                  : 'Step ${widget.secretStep} • Locked',
                              style: GoogleFonts.inter(
                                  color: const Color(0xFFFEF08A),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700)),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _row(BuildContext context, {required int slot, required bool isLast}) {
    final step = slot;
    final isDone = _flags['step_$step'] ?? false;
    final isPrevDone = slot == 1 || (_flags['step_${slot - 1}'] ?? false);
    final isUnlocked = isDone || isPrevDone;
    final info = widget.getStepDisplay(step);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 34,
            child: Column(
              children: [
                Container(
                    width: 3,
                    height: 14,
                    color: slot == 1
                        ? Colors.transparent
                        : (isUnlocked ? _green : _border)),
                Container(
                  width: 24,
                  height: 24,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isDone ? _green : (isUnlocked ? _yellow : _cardBg),
                    border: Border.all(
                        color: isDone ? _green : (isUnlocked ? _yellow : _border),
                        width: 2),
                  ),
                  child: Center(
                    child: isDone
                        ? const Icon(Icons.check_rounded,
                            color: Colors.black, size: 14)
                        : Text('$slot',
                            style: GoogleFonts.outfit(
                                color: isUnlocked ? Colors.black : Colors.white54,
                                fontSize: 10.5,
                                fontWeight: FontWeight.w900)),
                  ),
                ),
                Expanded(
                    child: Container(
                        width: 3,
                        color: isLast
                            ? Colors.transparent
                            : (isDone ? _green : _border))),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: GestureDetector(
                onTap: () async {
                  if (isUnlocked) {
                    await widget.onStepTap(step);
                    if (mounted) {
                      setState(() => _flags = Map<String, bool>.from(widget.getFlags()));
                    }
                  } else {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(SnackBar(
                        backgroundColor: _cardBg,
                        duration: const Duration(seconds: 2),
                        content: Text(
                            '🔒 Complete previous steps to unlock Step $slot',
                            style: GoogleFonts.inter(
                                color: Colors.white, fontSize: 12)),
                      ));
                  }
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  decoration: BoxDecoration(
                    color: _cardBg,
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                      color: isDone
                          ? _green.withValues(alpha: 0.6)
                          : (isUnlocked
                              ? _yellow.withValues(alpha: 0.65)
                              : _border),
                      width: isUnlocked ? 1.3 : 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(info.icon, style: const TextStyle(fontSize: 20)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Step $slot • ${info.title}',
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: GoogleFonts.outfit(
                                    color: isUnlocked
                                        ? Colors.white
                                        : Colors.white54,
                                    fontSize: 13.5,
                                    fontWeight: FontWeight.w700)),
                            Text(
                                isDone
                                    ? 'Completed ✓'
                                    : (isUnlocked ? 'Tap to start →' : 'Locked'),
                                style: GoogleFonts.inter(
                                    color: isDone
                                        ? _green
                                        : (isUnlocked ? _yellow : Colors.white54),
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600)),
                          ],
                        ),
                      ),
                      const SizedBox(width: 6),
                      Icon(
                        isDone
                            ? Icons.check_circle_rounded
                            : (isUnlocked
                                ? Icons.play_circle_fill_rounded
                                : Icons.lock_rounded),
                        color: isDone
                            ? _green
                            : (isUnlocked ? _yellow : Colors.white38),
                        size: 20,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Labelled "List" pill for the Open World top bar: switches to List View on the spot.
class PocketDayWorldListPill extends StatelessWidget {
  final VoidCallback onTap;
  const PocketDayWorldListPill({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: 'Switch to List View',
      child: GestureDetector(
        onTap: () {
          HapticFeedback.mediumImpact();
          onTap();
        },
        child: Container(
          height: 34,
          padding: const EdgeInsets.symmetric(horizontal: 10),
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A).withValues(alpha: 0.88),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
                color: const Color(0xFFFFFC00).withValues(alpha: 0.7), width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.format_list_bulleted_rounded,
                  color: Color(0xFFFFFC00), size: 16),
              const SizedBox(width: 4),
              Text('List',
                  style: GoogleFonts.outfit(
                      color: const Color(0xFFFFFC00),
                      fontSize: 11.5,
                      fontWeight: FontWeight.w800)),
            ],
          ),
        ),
      ),
    );
  }
}
