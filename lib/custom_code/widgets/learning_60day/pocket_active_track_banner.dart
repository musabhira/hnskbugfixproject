import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_learning_track_service.dart';

/// 🏷️ Always-visible label above the road start so the learner knows exactly which
/// syllabus is active (updates instantly after Save in the track selector).
/// Must be a direct (or stateless-wrapped) child of the world Stack.
class PocketActiveTrackBanner extends StatelessWidget {
  final double top;
  const PocketActiveTrackBanner({super.key, required this.top});

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: top,
      left: 16,
      right: 16,
      child: ValueListenableBuilder<String>(
        valueListenable: PocketLearningTrackService.activeTrackNotifier,
        builder: (context, track, _) {
          final String flag;
          final String label;
          switch (track) {
            case PocketLearningTrackService.trackArabic:
              flag = '🇸🇦';
              label = 'Arabic Master Track';
              break;
            case PocketLearningTrackService.trackGerman:
              flag = '🇩🇪';
              label = 'German Master Track';
              break;
            case PocketLearningTrackService.trackHindi:
              flag = '🇮🇳';
              label = 'Hindi 21-Day Track';
              break;
            case PocketLearningTrackService.trackPsc:
              flag = '🏆';
              label = 'Kerala PSC Master Track';
              break;
            default:
              flag = '🎯';
              label = 'English Master Track';
          }
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: Container(
              key: ValueKey(track),
              height: 52,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(
                    color: const Color(0xFF10B981).withValues(alpha: 0.7)),
              ),
              child: Row(
                children: [
                  Text(flag, style: const TextStyle(fontSize: 20)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Your active syllabus',
                            style: GoogleFonts.inter(
                                color: Colors.white54, fontSize: 11)),
                        Text(label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.outfit(
                                color: Colors.white,
                                fontSize: 15.5,
                                fontWeight: FontWeight.w800)),
                      ],
                    ),
                  ),
                  const Icon(Icons.check_circle_rounded,
                      color: Color(0xFF10B981), size: 20),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
