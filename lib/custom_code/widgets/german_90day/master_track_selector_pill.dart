import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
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

  const MasterTrackSelectorPill({
    super.key,
    required this.isGermanActive,
    this.userId,
    this.onTrackSaved,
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
    _pendingTrack = PocketLearningTrackService.isPsc
        ? PocketLearningTrackService.trackPsc
        : (widget.isGermanActive
            ? PocketLearningTrackService.trackGerman
            : PocketLearningTrackService.trackEnglish);
  }

  @override
  void didUpdateWidget(covariant MasterTrackSelectorPill oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isGermanActive != widget.isGermanActive) {
      _pendingTrack = widget.isGermanActive
          ? PocketLearningTrackService.trackGerman
          : PocketLearningTrackService.trackEnglish;
    }
  }

  Future<void> _handleSave() async {
    if (_isSwitching) return;
    HapticFeedback.mediumImpact();
    setState(() => _isSwitching = true);

    await Future.delayed(const Duration(milliseconds: 420));
    await PocketLearningTrackService.setTrack(
      _pendingTrack,
      userId: widget.userId,
    );
    if (widget.userId != null && widget.userId!.isNotEmpty) {
      unawaited(EnglishHubLevelGroupService.ensureUserInTrackHubGroup(
        userId: widget.userId!,
      ));
    }
    if (widget.onTrackSaved != null) {
      await widget.onTrackSaved!(_pendingTrack);
    }

    if (!mounted) return;
    final switchedToPsc = _pendingTrack == PocketLearningTrackService.trackPsc;
    setState(() {
      _isSwitching = false;
      _isExpanded = false;
    });
    if (switchedToPsc && mounted) {
      await PscExamSelectorSheet.show(context, userId: widget.userId);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isPsc = PocketLearningTrackService.isPsc;
    final isAr = PocketLearningTrackService.isArabic;
    final isDe = !isPsc && !isAr && widget.isGermanActive;
    final title = isPsc
        ? 'PSC MASTER TRACK'
        : (isAr
            ? 'ARABIC MASTER TRACK'
            : (isDe ? 'GERMAN MASTER TRACK' : 'ENGLISH MASTER TRACK'));

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () {
            HapticFeedback.selectionClick();
            _openTrackSelectorDialog();
          },
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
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
                        Text(
                            isPsc
                                ? '🏆'
                                : (isDe
                                    ? '🇩🇪'
                                    : (PocketLearningTrackService.isArabic
                                        ? '🇸🇦'
                                        : '🎯')),
                            style: const TextStyle(fontSize: 12)),
                        const SizedBox(width: 7),
                        Flexible(
                          child: Text(
                            title,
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
                  Icon(
                    _isExpanded
                        ? Icons.keyboard_arrow_up_rounded
                        : Icons.keyboard_arrow_down_rounded,
                    color: const Color(0xFF34D399),
                    size: 16,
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
        ],
    );
  }

  Future<void> _openTrackSelectorDialog() async {
    _pendingTrack = PocketLearningTrackService.currentTrack;
    await showDialog<void>(
      context: context,
      barrierColor: Colors.black54,
      builder: (dialogCtx) => StatefulBuilder(
        builder: (ctx, setDialogState) {
          Widget option({
            required String flag,
            required String label,
            required String value,
          }) {
            final selected = _pendingTrack == value;
            return GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                setDialogState(() => _pendingTrack = value);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 160),
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                decoration: BoxDecoration(
                  color: selected
                      ? const Color(0xFFFFCE00).withValues(alpha: 0.18)
                      : Colors.white.withValues(alpha: 0.06),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color:
                        selected ? const Color(0xFFFFCE00) : Colors.white12,
                    width: selected ? 1.5 : 0.9,
                  ),
                ),
                child: Row(
                  children: [
                    Text(flag, style: const TextStyle(fontSize: 18)),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        label,
                        style: GoogleFonts.outfit(
                          color: selected
                              ? const Color(0xFFFFCE00)
                              : Colors.white,
                          fontWeight: FontWeight.w800,
                          fontSize: 13.5,
                        ),
                      ),
                    ),
                    Icon(
                      selected
                          ? Icons.radio_button_checked_rounded
                          : Icons.radio_button_unchecked_rounded,
                      color: selected
                          ? const Color(0xFFFFCE00)
                          : Colors.white38,
                      size: 18,
                    ),
                  ],
                ),
              ),
            );
          }

          return Dialog(
            backgroundColor: Colors.transparent,
            insetPadding: const EdgeInsets.symmetric(horizontal: 24),
            child: Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFF0F172A),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(
                  color: const Color(0xFFFFCE00).withValues(alpha: 0.65),
                  width: 1.4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.6),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: _isSwitching
                  ? Padding(
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(
                            width: 28,
                            height: 28,
                            child: CircularProgressIndicator(
                              strokeWidth: 2.6,
                              color: Color(0xFFFFCE00),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Switching Track...',
                            style: GoogleFonts.outfit(
                              color: const Color(0xFFFFCE00),
                              fontWeight: FontWeight.w800,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    )
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          '🎯 Choose Master Track',
                          textAlign: TextAlign.center,
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 17,
                          ),
                        ),
                        const SizedBox(height: 14),
                        option(
                          flag: '🇬🇧',
                          label: 'English Master Track',
                          value: PocketLearningTrackService.trackEnglish,
                        ),
                        const SizedBox(height: 8),
                        option(
                          flag: '🇩🇪',
                          label: 'German Master Track',
                          value: PocketLearningTrackService.trackGerman,
                        ),
                        const SizedBox(height: 8),
                        option(
                          flag: '🏆',
                          label: 'PSC Master Track',
                          value: PocketLearningTrackService.trackPsc,
                        ),
                        const SizedBox(height: 8),
                        option(
                          flag: '🇸🇦',
                          label: 'Arabic Master Track',
                          value: PocketLearningTrackService.trackArabic,
                        ),
                        const SizedBox(height: 14),
                        SizedBox(
                          height: 42,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFFFFCE00),
                              foregroundColor: Colors.black,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                            onPressed: () async {
                              setDialogState(() => _isSwitching = true);
                              await _handleSave();
                              if (dialogCtx.mounted) {
                                Navigator.of(dialogCtx).pop();
                              }
                            },
                            child: Text(
                              'Save',
                              style: GoogleFonts.outfit(
                                fontWeight: FontWeight.w900,
                                fontSize: 14.5,
                              ),
                            ),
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
}
