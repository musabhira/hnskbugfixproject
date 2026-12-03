import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_audio_learning_service.dart';

class PocketCurrentAffairNewsCard {
  final String tag;
  final String dateLabel;
  final String headline;
  final String body;

  const PocketCurrentAffairNewsCard({
    required this.tag,
    required this.dateLabel,
    required this.headline,
    required this.body,
  });
}

/// 3-Tab Segmented Bar placed directly below Membership/Syllabus card on the Target ground:
/// 0 = Roadmap (Houses), 1 = Weekly Current Affairs (10 News Cards), 2 = Pocket Hearing (Audio)
class PocketTargetGroundTabBar extends StatelessWidget {
  final int activeTab; // 0, 1, 2
  final ValueChanged<int> onTabChanged;

  const PocketTargetGroundTabBar({
    super.key,
    required this.activeTab,
    required this.onTabChanged,
  });

  @override
  Widget build(BuildContext context) {
    Widget tabBtn(int index, String label, Color activeBg, Color activeFg) {
      final selected = activeTab == index;
      return Expanded(
        child: GestureDetector(
          onTap: () {
            if (selected) return;
            HapticFeedback.selectionClick();
            onTabChanged(index);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
            decoration: BoxDecoration(
              color: selected ? activeBg : Colors.transparent,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: GoogleFonts.outfit(
                  color: selected ? activeFg : Colors.white70,
                  fontWeight: FontWeight.w900,
                  fontSize: 11,
                ),
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFF0A1410).withValues(alpha: 0.88),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFF34D399).withValues(alpha: 0.50),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.30),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          tabBtn(0, '🗺️ Roadmap', const Color(0xFFFFFC00), Colors.black),
          const SizedBox(width: 3),
          tabBtn(1, '📰 Current Affairs', const Color(0xFF10B981), Colors.black),
          const SizedBox(width: 3),
          tabBtn(2, '🎧 Pocket Hearing', const Color(0xFF1DB954), Colors.black),
        ],
      ),
    );
  }
}

/// 10 Weekly Current Affairs News Cards rendered directly on the grassy green Target ground
class PocketGroundCurrentAffairsCards extends StatefulWidget {
  final bool isPsc;

  const PocketGroundCurrentAffairsCards({
    super.key,
    required this.isPsc,
  });

  @override
  State<PocketGroundCurrentAffairsCards> createState() =>
      _PocketGroundCurrentAffairsCardsState();
}

class _PocketGroundCurrentAffairsCardsState
    extends State<PocketGroundCurrentAffairsCards> {
  List<PocketCurrentAffairNewsCard> _dynamicItems = [];

  static const List<PocketCurrentAffairNewsCard> _keralaPscNews10 = [
    PocketCurrentAffairNewsCard(
      tag: 'KERALA • GOVERNANCE',
      dateLabel: 'This Week',
      headline: 'കേരള ഡിജിറ്റൽ റീ-സർവേ "എന്റെ ഭൂമി" പോർട്ടൽ വിപുലീകരണം',
      body:
          'ഭൂമി സംബന്ധമായ രേഖകളും റവന്യൂ സേവനങ്ങളും ഒറ്റ പ്ലാറ്റ്‌ഫോമിൽ ലഭ്യമാക്കുന്ന എന്റെ ഭൂമി പോർട്ടൽ കൂടുതൽ വില്ലേജുകളിലേക്ക് വ്യാപിപ്പിച്ചു.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'KERALA • INFRASTRUCTURE',
      dateLabel: 'This Week',
      headline: 'വിഴിഞ്ഞം അന്താരാഷ്ട്ര തുറമുഖം: പുതിയ മദർഷിപ്പ് ബെർത്തിംഗ്',
      body:
          'ദക്ഷിണേന്ത്യയിലെ പ്രമുഖ ട്രാൻസ്ഷിപ്പ്‌മെന്റ് ഹബ്ബായ വിഴിഞ്ഞം തുറമുഖത്ത് കണ്ടെയ്നർ നീക്കം പുതിയ നാഴികക്കല്ലിലേക്ക് കടന്നു.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'KERALA • HEALTH & SOCIETY',
      dateLabel: 'This Week',
      headline: 'സംസ്ഥാനത്ത് ജീവിതശൈലീ രോഗ നിയന്ത്രണ "ശൈലി" ക്യാമ്പയിൻ',
      body:
          'വാർഡുകൾ തോറും പ്രാഥമികാരോഗ്യ കേന്ദ്രങ്ങളുടെ നേതൃത്വത്തിൽ സൗജന്യ സ്ക്രീനിങ്ങും ബോധവത്കരണവും ശക്തമാക്കി.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'NATIONAL • SCIENCE & SPACE',
      dateLabel: 'This Week',
      headline: 'ഐ.എസ്.ആർ.ഒ ഗഗൻയാൻ & സ്വകാര്യ ബഹിരാകാശ സ്റ്റാർട്ടപ്പുകൾ',
      body:
          'ഇന്ത്യയുടെ മനുഷ്യനെ ബഹിരാകാശത്ത് എത്തിക്കുന്ന ഗഗൻയാൻ ദൗത്യത്തിന്റെ ക്രൂ മോഡ്യൂൾ സുരക്ഷാ പരിശോധനകൾ അടുത്ത ഘട്ടത്തിലേക്ക്.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'KERALA • EDUCATION',
      dateLabel: 'This Week',
      headline: 'സ്കൂളുകളിൽ എ.ഐ (AI) & റോബോട്ടിക്സ് ലാബുകൾ',
      body:
          'കേരളത്തിലെ പൊതുവിദ്യാലയങ്ങളിൽ ലിറ്റിൽ കൈറ്റ്സ് വഴി കൂടുതൽ എ.ഐ ലേണിംഗ് മൊഡ്യൂളുകൾ നടപ്പിലാക്കി തുടങ്ങി.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'ENVIRONMENT • KERALA',
      dateLabel: 'This Week',
      headline: 'പശ്ചിമഘട്ട സംരക്ഷണവും മഴക്കാല മുന്നൊരുക്കങ്ങളും',
      body:
          'മണ്ണിടിച്ചിൽ സാധ്യതാ മേഖലകളിൽ ആധുനിക ഓട്ടോമാറ്റിക് വെതർ സ്റ്റേഷനുകൾ സ്ഥാപിച്ച് മുന്നറിയിപ്പ് സംവിധാനം നവീകരിച്ചു.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'ECONOMY • INDIA',
      dateLabel: 'This Week',
      headline: 'യു.പി.ഐ (UPI) ഡിജിറ്റൽ ഇടപാടുകളിൽ പുതിയ റെക്കോർഡ്',
      body:
          'ചെറുകിട വ്യാപാര മേഖലയിലും ഗ്രാമീണ ബാങ്കിംഗിലും യു.പി.ഐ ഉപയോഗം പ്രതിമാസ റെക്കോർഡ് കടന്നു; വിദേശ രാജ്യങ്ങളിലേക്കും സേവനം വ്യാപിക്കുന്നു.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'SPORTS • KERALA',
      dateLabel: 'This Week',
      headline: 'സംസ്ഥാന കായിക മേഖലയിൽ പുതിയ സിന്തറ്റിക് ട്രാക്കുകൾ',
      body:
          'ജില്ലാ സ്റ്റേഡിയങ്ങളിൽ യുവ കായികതാരങ്ങൾക്ക് അന്താരാഷ്ട്ര നിലവാരമുള്ള പരിശീലന സൗകര്യങ്ങൾ ഒരുക്കുന്നു.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'AWARDS & CULTURE',
      dateLabel: 'This Week',
      headline: 'മലയാള സാഹിത്യ-ചലച്ചിത്ര അക്കാദമി പുരസ്കാര ചർച്ചകൾ',
      body:
          'പ്രാദേശിക ഭാഷാ സാഹിത്യവും ഡോക്യുമെന്ററി പ്രസ്ഥാനങ്ങളും പ്രോത്സാഹിപ്പിക്കുന്നതിന് പുതിയ ഫെലോഷിപ്പ് പദ്ധതികൾ പ്രഖ്യാപിച്ചു.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'PUBLIC WELFARE',
      dateLabel: 'This Week',
      headline: 'ഹരിത കർമ്മ സേന & സീറോ വേസ്റ്റ് ക്യാമ്പയിൻ',
      body:
          'തദ്ദേശ സ്വയംഭരണ സ്ഥാപനങ്ങളുടെ സഹകരണത്തോടെ പ്ലാസ്റ്റിക് മാലിന്യ സംസ്കരണവും റീസൈക്ലിംഗ് യൂണിറ്റുകളും ശക്തിപ്പെടുത്തി.',
    ),
  ];

  static const List<PocketCurrentAffairNewsCard> _englishNews10 = [
    PocketCurrentAffairNewsCard(
      tag: 'GLOBAL • TECH',
      dateLabel: 'This Week',
      headline: 'AI Assistants Are Transforming Everyday Workplace Skills',
      body:
          'Companies across the world are encouraging employees to upskill in prompt writing, clear communication, and problem solving.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'CAREER • WORK',
      dateLabel: 'This Week',
      headline: 'Hybrid & Remote Teams Focus on Spoken English Clarity',
      body:
          'Global teams increasingly value concise, polite spoken English during short daily stand-up video calls.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'SCIENCE • SPACE',
      dateLabel: 'This Week',
      headline: 'New Solar & Clean Energy Milestones Cross Global Records',
      body:
          'Renewable energy installations grew rapidly this year, lowering battery storage costs for homes and electric vehicles.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'SOCIETY • HEALTH',
      dateLabel: 'This Week',
      headline: 'Digital Detox & Mindful Screen Habits Gain Popularity',
      body:
          'Young professionals are replacing late-night scrolling with audio podcasts, walks, and 15-minute reading habits.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'ECONOMY • FINTECH',
      dateLabel: 'This Week',
      headline: 'Cross-Border Instant Payments Expand Across Asia & Europe',
      body:
          'Travelers and freelancers can now settle small payments faster using linked instant digital payment networks.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'EDUCATION',
      dateLabel: 'This Week',
      headline: 'Micro-Learning & Audio Lessons Outperform Long Lectures',
      body:
          'Studies show 5-minute daily listening and active recall build stronger long-term language fluency.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'ENVIRONMENT',
      dateLabel: 'This Week',
      headline: 'Urban Tree Corridors Help Cool Busy Cities',
      body:
          'City planners are planting native shade trees along walkways to reduce street heat and improve air quality.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'CULTURE • MEDIA',
      dateLabel: 'This Week',
      headline: 'Audiobooks & Spoken Storytelling Reach Record Listeners',
      body:
          'More commuters are using travel time to listen to short stories and conversational podcasts.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'COMMUNICATION',
      dateLabel: 'This Week',
      headline: 'Why "Active Listening" Is the Top Leadership Skill',
      body:
          'Summarizing what the other person said before replying builds immediate trust in interviews and meetings.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'PRODUCTIVITY',
      dateLabel: 'This Week',
      headline: 'Small Consistent Daily Habits Beat Weekend Cramming',
      body:
          'Practicing 10 minutes every single day creates lasting confidence in both speaking and comprehension.',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadDynamic();
  }

  Future<void> _loadDynamic() async {
    try {
      final res = await Supabase.instance.client
          .from('psc_weekly_updates')
          .select()
          .order('published_at', ascending: false)
          .limit(10);
      final list = (res as List).map((raw) {
        final m = Map<String, dynamic>.from(raw as Map);
        return PocketCurrentAffairNewsCard(
          tag: (m['category']?.toString() ?? 'CURRENT AFFAIRS').toUpperCase(),
          dateLabel: m['week_label']?.toString() ?? 'This Week',
          headline: m['title']?.toString() ?? '',
          body: m['summary']?.toString() ?? '',
        );
      }).toList();
      if (mounted && list.isNotEmpty) {
        setState(() => _dynamicItems = list);
      }
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final base = widget.isPsc ? _keralaPscNews10 : _englishNews10;
    final cards = [..._dynamicItems, ...base].take(10).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            children: [
              const Text('📰', style: TextStyle(fontSize: 16)),
              const SizedBox(width: 6),
              Text(
                widget.isPsc
                    ? 'Weekly Current Affairs (Kerala & Society)'
                    : 'Weekly Current Affairs & World News',
                style: GoogleFonts.outfit(
                  color: Colors.white,
                  fontWeight: FontWeight.w900,
                  fontSize: 14,
                  shadows: const [
                    Shadow(color: Colors.black54, blurRadius: 6),
                  ],
                ),
              ),
            ],
          ),
        ),
        ...List.generate(cards.length, (i) {
          final card = cards[i];
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFF0A1612).withValues(alpha: 0.88),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: const Color(0xFF34D399).withValues(alpha: 0.50),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.28),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        '${i + 1}/10 • ${card.tag}',
                        style: GoogleFonts.outfit(
                          color: const Color(0xFF6EE7B7),
                          fontSize: 9.5,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Text(
                      card.dateLabel,
                      style: GoogleFonts.inter(
                        color: const Color(0xFFFFD700),
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Text(
                  card.headline,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 14.5,
                    fontWeight: FontWeight.w900,
                    height: 1.3,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  card.body,
                  style: GoogleFonts.inter(
                    color: const Color(0xFFD1FAE5),
                    fontSize: 12,
                    height: 1.45,
                  ),
                ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

/// Spotify-style Pocket Hearing Audio section rendered directly on the Target green ground
class PocketGroundHearingSection extends StatefulWidget {
  final bool isPsc;

  const PocketGroundHearingSection({
    super.key,
    required this.isPsc,
  });

  @override
  State<PocketGroundHearingSection> createState() =>
      _PocketGroundHearingSectionState();
}

class _PocketGroundHearingSectionState
    extends State<PocketGroundHearingSection> {
  final _audio = PocketAudioLearningService.instance;

  @override
  void initState() {
    super.initState();
    _audio.init();
  }

  Future<void> _onTapTrack(
    PocketAudioTrack track,
    List<PocketAudioTrack> playlist,
  ) async {
    HapticFeedback.selectionClick();
    if (_audio.canPlayTrack(track)) {
      if (_audio.currentTrackNotifier.value?.id == track.id) {
        await _audio.togglePlayPause();
      } else {
        await _audio.playTrack(track, playlist: playlist);
      }
      return;
    }

    if (!mounted) return;
    await PocketAdMobService.instance.showRewardedAd(
      context: context,
      onUserEarnedReward: (_) {
        unawaited(_audio.grantRewardedPass().then((_) {
          return _audio.playTrack(track, playlist: playlist);
        }));
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final tracks = _audio.getAllTracks(
      trackGroup: widget.isPsc ? 'psc' : 'english',
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: Row(
            children: [
              const Text('🎧', style: TextStyle(fontSize: 16)),
              const SizedBox(width: 6),
              Expanded(
                child: Text(
                  'Pocket Hearing • Background Audio Library',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 14,
                    shadows: const [
                      Shadow(color: Colors.black54, blurRadius: 6),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        ValueListenableBuilder<PocketAudioTrack?>(
          valueListenable: _audio.currentTrackNotifier,
          builder: (context, activeTrack, _) {
            return ValueListenableBuilder<bool>(
              valueListenable: _audio.isPlayingNotifier,
              builder: (context, isPlaying, _) {
                return Column(
                  children: tracks.map((track) {
                    final isCurrent = activeTrack?.id == track.id;
                    final unlocked = _audio.canPlayTrack(track);
                    return GestureDetector(
                      onTap: () => _onTapTrack(track, tracks),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 9),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 10),
                        decoration: BoxDecoration(
                          color: isCurrent
                              ? const Color(0xFF14532D).withValues(alpha: 0.92)
                              : const Color(0xFF0A1612).withValues(alpha: 0.88),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(
                            color: isCurrent
                                ? const Color(0xFF1DB954)
                                : const Color(0xFF34D399)
                                    .withValues(alpha: 0.40),
                            width: isCurrent ? 1.5 : 1.1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: isCurrent
                                    ? const Color(0xFF1DB954)
                                    : Colors.white.withValues(alpha: 0.10),
                                borderRadius: BorderRadius.circular(11),
                              ),
                              child: Icon(
                                !unlocked
                                    ? Icons.lock_rounded
                                    : (isCurrent && isPlaying)
                                        ? Icons.pause_rounded
                                        : Icons.play_arrow_rounded,
                                color: isCurrent
                                    ? Colors.black
                                    : unlocked
                                        ? const Color(0xFF6EE7B7)
                                        : const Color(0xFFFFD700),
                              ),
                            ),
                            const SizedBox(width: 11),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    track.title,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.outfit(
                                      color: isCurrent
                                          ? const Color(0xFF86EFAC)
                                          : Colors.white,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${track.category} • ${track.subtitle}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.inter(
                                      color: Colors.white70,
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              track.isFreePreview ? 'FREE' : track.durationLabel,
                              style: GoogleFonts.outfit(
                                color: track.isFreePreview
                                    ? const Color(0xFF34D399)
                                    : const Color(0xFFFFD700),
                                fontSize: 10,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            );
          },
        ),
      ],
    );
  }
}
