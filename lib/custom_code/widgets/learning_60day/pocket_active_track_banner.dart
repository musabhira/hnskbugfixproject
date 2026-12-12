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
      left: 0,
      right: 0,
      child: Center(
        child: ValueListenableBuilder<String>(
          valueListenable: PocketLearningTrackService.activeTrackNotifier,
          builder: (context, track, _) {
            final String flag;
            final String label;
            switch (track) {
              case PocketLearningTrackService.trackArabic:
                flag = '🇸🇦';
                label = 'ARABIC MASTER TRACK';
                break;
              case PocketLearningTrackService.trackGerman:
                flag = '🇩🇪';
                label = 'GERMAN MASTER TRACK';
                break;
              case PocketLearningTrackService.trackHindi:
                flag = '🇮🇳';
                label = 'HINDI 21-DAY TRACK';
                break;
              case PocketLearningTrackService.trackPsc:
                flag = '🏆';
                label = 'KERALA PSC MASTER TRACK';
                break;
              default:
                flag = '🎯';
                label = 'ENGLISH MASTER TRACK';
            }
            return AnimatedSwitcher(
              duration: const Duration(milliseconds: 280),
              transitionBuilder: (c, a) => FadeTransition(
                  opacity: a,
                  child: ScaleTransition(
                      scale: Tween<double>(begin: 0.92, end: 1).animate(a),
                      child: c)),
              child: Container(
                key: ValueKey(track),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: const Color(0xFF0A0E17).withValues(alpha: 0.88),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                      color: const Color(0xFFFFCE00).withValues(alpha: 0.8),
                      width: 1.3),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(flag, style: const TextStyle(fontSize: 16)),
                    const SizedBox(width: 8),
                    Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('YOUR ACTIVE SYLLABUS',
                            style: GoogleFonts.inter(
                                color: Colors.white60,
                                fontSize: 8.5,
                                fontWeight: FontWeight.w700,
                                letterSpacing: 0.8)),
                        Text(label,
                            style: GoogleFonts.outfit(
                                color: const Color(0xFFFFCE00),
                                fontSize: 14,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 0.4)),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
