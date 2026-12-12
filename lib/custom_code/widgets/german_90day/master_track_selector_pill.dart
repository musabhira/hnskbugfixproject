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

  @override
  Widget build(BuildContext context) {
    final isPsc = PocketLearningTrackService.isPsc;
    final isAr = PocketLearningTrackService.isArabic;
    final isHi = PocketLearningTrackService.isHindi;
    final isDe = PocketLearningTrackService.isGerman;
    final title = isPsc
        ? 'PSC MASTER TRACK'
        : (isAr
            ? 'ARABIC MASTER TRACK'
            : (isHi
                ? 'HINDI 21-DAY TRACK'
                : (isDe ? 'GERMAN MASTER TRACK' : 'ENGLISH MASTER TRACK')));
    final dailyUpdateLabel = isPsc
        ? 'Daily Update • PSC Master'
        : (isAr
            ? 'Daily Update • Arabic'
            : (isHi
                ? 'Daily Update • Hindi'
                : (isDe ? 'Daily Update • German Master' : 'Daily Update • English')));

    return AnimatedSize(
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              _pendingTrack = PocketLearningTrackService.currentTrack;
              _setExpanded(!_isExpanded);
            },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
              decoration: BoxDecoration(
                color: const Color(0xFF0A0E17).withValues(alpha: 0.92),
                border: Border.symmetric(
                  horizontal: BorderSide(
                    color: const Color(0xFF10B981).withValues(alpha: 0.7),
                    width: 1.3,
                  ),
                ),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                            isPsc
                                ? '🏆'
                                : (isDe
                                    ? '🇩🇪'
                                    : (PocketLearningTrackService.isArabic
                                        ? '🇸🇦'
                                        : (PocketLearningTrackService.isHindi
                                            ? '🇮🇳'
                                            : '🎯'))),
                            style: const TextStyle(fontSize: 18)),
                        const SizedBox(width: 9),
                        Flexible(
                          child: Text(
                            title,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.outfit(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              fontSize: 14.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    _isExpanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: const Color(0xFF34D399),
                    size: 24,
                  ),
                ],
              ),
            ),
          ),
          if (isPsc && !_isExpanded) ...[
            const SizedBox(height: 5),
            ValueListenableBuilder<PscExamItem>(
              valueListenable: PocketPscExamCatalog.activeExamNotifier,
              builder: (context, exam, _) {
                return GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    PscExamSelectorSheet.show(context, userId: widget.userId);
                  },
                  child: Container(
                    width: double.infinity,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0A0E17).withValues(alpha: 0.85),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(
                        color: const Color(0xFF10B981).withValues(alpha: 0.55),
                        width: 1.2,
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Flexible(
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(exam.icon,
                                  style: const TextStyle(fontSize: 12)),
                              const SizedBox(width: 7),
                              Flexible(
                                child: Text(
                                  '${exam.title} (${exam.levelTag})',
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 11.5,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: Color(0xFF34D399),
                          size: 16,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
          if (_isExpanded) ...[
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              margin: const EdgeInsets.symmetric(horizontal: 12),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xFF34D399).withValues(alpha: 0.45),
                  width: 1.1,
                ),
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
                              strokeWidth: 2.2,
                              color: Color(0xFFFFCE00),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Text(
                            'Switching Track...',
                            style: GoogleFonts.outfit(
                              color: const Color(0xFFFFCE00),
                              fontWeight: FontWeight.w800,
                              fontSize: 12.5,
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
                          value: PocketLearningTrackService.trackEnglish,
                        ),
                        const SizedBox(height: 6),
                        _trackOption(
                          flag: '🇩🇪',
                          label: 'German Master Track',
                          value: PocketLearningTrackService.trackGerman,
                        ),
                        const SizedBox(height: 6),
                        _trackOption(
                          flag: '🏆',
                          label: 'PSC Master Track',
                          value: PocketLearningTrackService.trackPsc,
                        ),
                        const SizedBox(height: 6),
                        _trackOption(
                          flag: '🇸🇦',
                          label: 'Arabic Master Track',
                          value: PocketLearningTrackService.trackArabic,
                        ),
                        const SizedBox(height: 6),
                        _trackOption(
                          flag: '🇮🇳',
                          label: 'Hindi 21-Day Master',
                          value: PocketLearningTrackService.trackHindi,
                        ),
                        const SizedBox(height: 8),
                        SizedBox(
                          height: 36,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFFCE00),
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            onPressed: _handleSave,
                            child: Text(
                              'Save',
                              style: GoogleFonts.outfit(
                                fontWeight: FontWeight.w900,
                                fontSize: 13,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
          ],
          Container(
            width: double.infinity,
            margin: const EdgeInsets.fromLTRB(12, 10, 12, 4),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  const Color(0xFF064E3B).withValues(alpha: 0.92),
                  const Color(0xFF065F46).withValues(alpha: 0.85),
                ],
              ),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: const Color(0xFF10B981).withValues(alpha: 0.65),
                width: 1.2,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  dailyUpdateLabel,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF6EE7B7),
                    fontWeight: FontWeight.w900,
                    fontSize: 13.5,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 6),
                SizedBox(
                  width: double.infinity,
                  child: InkWell(
                    onTap: () async {
                      HapticFeedback.lightImpact();
                      final uri = Uri.parse(
                        'https://wa.me/919746358192?text=${Uri.encodeComponent('Hi Admin, I need support regarding $dailyUpdateLabel on PoketMates.')}',
                      );
                      await launchUrl(uri,
                          mode: LaunchMode.externalApplication);
                    },
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF25D366).withValues(alpha: 0.18),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                          color:
                              const Color(0xFF25D366).withValues(alpha: 0.65),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.chat_rounded,
                              color: Color(0xFF4ADE80), size: 14),
                          const SizedBox(width: 6),
                          Flexible(
                            child: Text(
                              'Admin Connect Support (WhatsApp)',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 11.5,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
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
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        decoration: BoxDecoration(
          color: selected
              ? const Color(0xFFFFCE00).withValues(alpha: 0.16)
              : Colors.white.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: selected ? const Color(0xFFFFCE00) : Colors.white12,
            width: selected ? 1.3 : 0.8,
          ),
        ),
        child: Row(
          children: [
            Text(flag, style: const TextStyle(fontSize: 15)),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                label,
                style: GoogleFonts.outfit(
                  color: selected ? const Color(0xFFFFCE00) : Colors.white,
                  fontWeight: FontWeight.w700,
                  fontSize: 11.5,
                ),
              ),
            ),
            Icon(
              selected
                  ? Icons.radio_button_checked_rounded
                  : Icons.radio_button_unchecked_rounded,
              color: selected ? const Color(0xFFFFCE00) : Colors.white38,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }
}
