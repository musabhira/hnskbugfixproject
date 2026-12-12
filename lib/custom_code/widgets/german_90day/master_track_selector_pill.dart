import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_psc_exam_catalog.dart';
import 'package:pocket_mates_app/custom_code/widgets/chat/english_hub_level_group_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_exam_selector_sheet.dart';

/// 🎯 Expandable Master Track Selector Pill with Dropdown Arrow & Save Button
/// Tapping opens a compact selection box (`English Master Track` vs `German Master Track`),
/// and tapping Save triggers a brief animated switch/refresh into the chosen track.
class MasterTrackSelectorPill extends StatefulWidget {
  final bool isGermanActive;
  final String? userId;
  final Future<void> Function(String selectedTrack)? onTrackSaved;

  /// Lets the Target Page slide the roadmap down while the picker is open.
  final ValueChanged<bool>? onExpandedChanged;

  const MasterTrackSelectorPill({
    super.key,
    required this.isGermanActive,
    this.userId,
    this.onTrackSaved,
    this.onExpandedChanged,
  });

  @override
  State<MasterTrackSelectorPill> createState() =>
      _MasterTrackSelectorPillState();
}

class _MasterTrackSelectorPillState extends State<MasterTrackSelectorPill> {
  bool _isExpanded = false;
  bool _isSwitching = false;
  late String _pendingTrack;

  @override
  void initState() {
    super.initState();
    PocketPscExamCatalog.init(userId: widget.userId);
    // Re-render immediately whenever the active track changes anywhere in the app.
    PocketLearningTrackService.activeTrackNotifier
        .addListener(_onActiveTrackChanged);
    _pendingTrack = PocketLearningTrackService.isPsc
        ? PocketLearningTrackService.trackPsc
        : (PocketLearningTrackService.isArabic
            ? PocketLearningTrackService.trackArabic
            : (PocketLearningTrackService.isHindi
                ? PocketLearningTrackService.trackHindi
                : (widget.isGermanActive
                    ? PocketLearningTrackService.trackGerman
                    : PocketLearningTrackService.trackEnglish)));
  }

  void _setExpanded(bool v) {
    if (!mounted) return;
    setState(() => _isExpanded = v);
    widget.onExpandedChanged?.call(v);
  }

  void _onActiveTrackChanged() {
    if (!mounted) return;
    setState(() {
      if (!_isExpanded) _pendingTrack = PocketLearningTrackService.currentTrack;
    });
  }

  @override
  void dispose() {
    PocketLearningTrackService.activeTrackNotifier
        .removeListener(_onActiveTrackChanged);
    super.dispose();
  }

  @override
  void didUpdateWidget(covariant MasterTrackSelectorPill oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isGermanActive != widget.isGermanActive) {
      _pendingTrack = PocketLearningTrackService.currentTrack;
    }
  }

  Future<void> _handleSave() async {
    if (_isSwitching) return;
    HapticFeedback.mediumImpact();
    // Already on this track: just close the picker (no flicker, no PSC sheet re-open).
    if (_pendingTrack == PocketLearningTrackService.currentTrack) {
      _setExpanded(false);
      return;
    }
    setState(() => _isSwitching = true);

    try {
      await PocketLearningTrackService.setTrack(
        _pendingTrack,
        userId: widget.userId,
      ).timeout(const Duration(seconds: 4), onTimeout: () {});
      if (widget.userId != null && widget.userId!.isNotEmpty) {
        unawaited(EnglishHubLevelGroupService.ensureUserInTrackHubGroup(
          userId: widget.userId!,
        ));
      }
      if (widget.onTrackSaved != null) {
        await widget
            .onTrackSaved!(_pendingTrack)
            .timeout(const Duration(seconds: 4), onTimeout: () {});
      }
    } catch (e) {
      debugPrint('MasterTrackSelectorPill save error: $e');
    } finally {
      if (mounted) {
        setState(() => _isSwitching = false);
        _setExpanded(false);
      }
    }

    if (!mounted) return;
    final switchedToPsc = _pendingTrack == PocketLearningTrackService.trackPsc;
    if (switchedToPsc && mounted) {
      await PscExamSelectorSheet.show(context, userId: widget.userId);
    }
  }

  static const Color _accent = Color(0xFF10B981);

  /// One consistent row style used by every control in the membership card.
  static BoxDecoration rowDecoration({bool highlight = false}) => BoxDecoration(
        color: Colors.white.withValues(alpha: highlight ? 0.09 : 0.05),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: highlight
              ? _accent.withValues(alpha: 0.7)
              : Colors.white.withValues(alpha: 0.12),
        ),
      );

  Widget _selectorRow({
    required String leading,
    required String label,
    required IconData trailing,
    required VoidCallback onTap,
    bool highlight = false,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 48,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        decoration: rowDecoration(highlight: highlight),
        child: Row(
          children: [
            Text(leading, style: const TextStyle(fontSize: 18)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 14.5,
                ),
              ),
            ),
            Icon(trailing, color: Colors.white54, size: 22),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isPsc = PocketLearningTrackService.isPsc;
    final isAr = PocketLearningTrackService.isArabic;
    final isHi = PocketLearningTrackService.isHindi;
    final isDe = PocketLearningTrackService.isGerman;
    final title = isPsc
        ? 'Kerala PSC Master Track'
        : (isAr
            ? 'Arabic Master Track'
            : (isHi
                ? 'Hindi 21-Day Track'
                : (isDe ? 'German Master Track' : 'English Master Track')));
    final flag = isPsc
        ? '🏆'
        : (isDe ? '🇩🇪' : (isAr ? '🇸🇦' : (isHi ? '🇮🇳' : '🎯')));
    final dailyUpdateLabel = isPsc
        ? 'Daily Update • PSC Master'
        : (isAr
            ? 'Daily Update • Arabic'
            : (isHi
                ? 'Daily Update • Hindi'
                : (isDe
                    ? 'Daily Update • German Master'
                    : 'Daily Update • English')));

    return AnimatedSize(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _selectorRow(
              leading: flag,
              label: title,
              trailing: _isExpanded
                  ? Icons.keyboard_arrow_up_rounded
                  : Icons.keyboard_arrow_down_rounded,
              highlight: _isExpanded,
              onTap: () {
                HapticFeedback.selectionClick();
                _pendingTrack = PocketLearningTrackService.currentTrack;
                _setExpanded(!_isExpanded);
              },
            ),
            if (isPsc && !_isExpanded) ...[
              const SizedBox(height: 8),
              ValueListenableBuilder<PscExamItem>(
                valueListenable: PocketPscExamCatalog.activeExamNotifier,
                builder: (context, exam, _) {
                  return _selectorRow(
                    leading: exam.icon,
                    label: '${exam.title} (${exam.levelTag})',
                    trailing: Icons.keyboard_arrow_down_rounded,
                    onTap: () {
                      HapticFeedback.selectionClick();
                      PscExamSelectorSheet.show(context,
                          userId: widget.userId);
                    },
                  );
                },
              ),
            ],
            if (_isExpanded) ...[
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.03),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: Colors.white.withValues(alpha: 0.12)),
                ),
                child: _isSwitching
                    ? Padding(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2.2, color: _accent),
                            ),
                            const SizedBox(width: 10),
                            Text(
                              'Switching syllabus…',
                              style: GoogleFonts.outfit(
                                color: Colors.white70,
                                fontWeight: FontWeight.w700,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _trackOption(
                              flag: '🇬🇧',
                              label: 'English Master Track',
                              value: PocketLearningTrackService.trackEnglish),
                          const SizedBox(height: 6),
                          _trackOption(
                              flag: '🇩🇪',
                              label: 'German Master Track',
                              value: PocketLearningTrackService.trackGerman),
                          const SizedBox(height: 6),
                          _trackOption(
                              flag: '🏆',
                              label: 'Kerala PSC Master Track',
                              value: PocketLearningTrackService.trackPsc),
                          const SizedBox(height: 6),
                          _trackOption(
                              flag: '🇸🇦',
                              label: 'Arabic Master Track',
                              value: PocketLearningTrackService.trackArabic),
                          const SizedBox(height: 6),
                          _trackOption(
                              flag: '🇮🇳',
                              label: 'Hindi 21-Day Master',
                              value: PocketLearningTrackService.trackHindi),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: 44,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _accent,
                                foregroundColor: Colors.white,
                                elevation: 0,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              onPressed: _handleSave,
                              child: Text(
                                'Save',
                                style: GoogleFonts.outfit(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 14.5,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
              ),
            ],
            const SizedBox(height: 8),
            // Admin support (kept low, same row style)
            GestureDetector(
              onTap: () async {
                HapticFeedback.lightImpact();
                final uri = Uri.parse(
                  'https://wa.me/919746358192?text=${Uri.encodeComponent('Hi Admin, I need support regarding $dailyUpdateLabel on PoketMates.')}',
                );
                await launchUrl(uri, mode: LaunchMode.externalApplication);
              },
              child: Container(
                height: 44,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: rowDecoration(),
                child: Row(
                  children: [
                    const Icon(Icons.chat_rounded,
                        color: Color(0xFF25D366), size: 18),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Admin Support (WhatsApp)',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                        ),
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded,
                        color: Colors.white38, size: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _trackOption({
    required String flag,
    required String label,
    required String value,
  }) {
    final selected = _pendingTrack == value;
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        setState(() => _pendingTrack = value);
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(
          color: selected
              ? _accent.withValues(alpha: 0.14)
              : Colors.white.withValues(alpha: 0.04),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(
            color: selected ? _accent : Colors.white12,
            width: selected ? 1.3 : 0.8,
          ),
        ),
        child: Row(
          children: [
            Text(flag, style: const TextStyle(fontSize: 17)),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
            Icon(
              selected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_unchecked_rounded,
              color: selected ? _accent : Colors.white38,
              size: 20,
            ),
          ],
        ),
      ),
    );
  }
}
