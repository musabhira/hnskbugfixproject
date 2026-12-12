import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/german_90day/master_track_selector_pill.dart';

/// Minimal, consistent PocketMates membership card shared by all five Target pages.
/// Every control uses the same row style (48 px, radius 10, 16 px side padding).
class PocketMembershipCard extends StatelessWidget {
  final bool isGermanActive;
  final String? userId;
  final ValueChanged<bool> onExpandedChanged;
  final VoidCallback onShare;
  final String syllabusLabel;
  final VoidCallback onSyllabusTap;
  final List<Widget> extraRows;
  final String? updateBanner; // shown only when a new app version is available
  final VoidCallback? onUpdateTap;

  const PocketMembershipCard({
    super.key,
    required this.isGermanActive,
    required this.userId,
    required this.onExpandedChanged,
    required this.onShare,
    required this.syllabusLabel,
    required this.onSyllabusTap,
    this.extraRows = const [],
    this.updateBanner,
    this.onUpdateTap,
  });

  Widget _actionButton({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          height: 44,
          decoration: MasterTrackSelectorPillStyle.row(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: Colors.white, size: 18),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(0, 14, 0, 14),
      decoration: BoxDecoration(
        color: const Color(0xFF0F172A).withValues(alpha: 0.94),
        border: Border.symmetric(
          horizontal: BorderSide(
              color: Colors.white.withValues(alpha: 0.12), width: 1),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'PocketMates Membership',
              style: GoogleFonts.outfit(
                color: Colors.white70,
                fontSize: 13,
                fontWeight: FontWeight.w700,
                letterSpacing: 0.4,
              ),
            ),
          ),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                _actionButton(
                  icon: Icons.camera_alt_outlined,
                  label: 'Instagram',
                  onTap: () {
                    HapticFeedback.mediumImpact();
                    PocketLearningTrackService.openOfficialInstagram();
                  },
                ),
                const SizedBox(width: 10),
                _actionButton(
                  icon: Icons.ios_share_rounded,
                  label: 'Share +400 PS',
                  onTap: () {
                    HapticFeedback.mediumImpact();
                    onShare();
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(
              'Select Syllabus',
              style: GoogleFonts.outfit(
                color: Colors.white,
                fontSize: 19,
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 2, 16, 10),
            child: Text(
              'Tap below to choose what you want to learn',
              style: GoogleFonts.inter(color: Colors.white54, fontSize: 12.5),
            ),
          ),
          MasterTrackSelectorPill(
            onExpandedChanged: onExpandedChanged,
            isGermanActive: isGermanActive,
            userId: userId,
          ),
          const SizedBox(height: 8),
          ...extraRows.map((w) => Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                child: w,
              )),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: GestureDetector(
              onTap: () {
                HapticFeedback.selectionClick();
                onSyllabusTap();
              },
              child: Container(
                height: 48,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: MasterTrackSelectorPillStyle.row(),
                child: Row(
                  children: [
                    const Icon(Icons.menu_book_outlined,
                        color: Colors.white70, size: 19),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        syllabusLabel,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 14.5,
                        ),
                      ),
                    ),
                    const Icon(Icons.chevron_right_rounded,
                        color: Colors.white38, size: 22),
                  ],
                ),
              ),
            ),
          ),
          if (updateBanner != null) ...[
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GestureDetector(
                onTap: onUpdateTap,
                child: Container(
                  height: 44,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: const Color(0xFFDC2626),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    updateBanner!,
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Shared row decoration so the card and the selector look identical.
class MasterTrackSelectorPillStyle {
  static BoxDecoration row() => BoxDecoration(
        color: Colors.white.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
      );
}
