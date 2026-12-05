import 'dart:async';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';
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

/// 3-Tab Segmented Bar placed directly below Membership/Syllabus card:
/// 0 = Roadmap (Houses), 1 = Current Affairs (10 News Cards), 2 = Hearing (Spotify UI)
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
                  fontSize: 11.5,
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
        color: activeTab == 2
            ? const Color(0xFF181818).withValues(alpha: 0.96)
            : activeTab == 1
                ? const Color(0xFF0F172A).withValues(alpha: 0.96)
                : const Color(0xFF0A1410).withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: activeTab == 2
              ? const Color(0xFF1DB954).withValues(alpha: 0.65)
              : activeTab == 1
                  ? const Color(0xFF38BDF8).withValues(alpha: 0.65)
                  : const Color(0xFF34D399).withValues(alpha: 0.50),
          width: 1.2,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.35),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        children: [
          tabBtn(0, '🗺️ Roadmap', const Color(0xFFFFFC00), Colors.black),
          const SizedBox(width: 3),
          tabBtn(1, '📰 Current', const Color(0xFF38BDF8), Colors.black),
          const SizedBox(width: 3),
          tabBtn(2, '🎧 Hearing', const Color(0xFF1DB954), Colors.black),
        ],
      ),
    );
  }
}

/// 10 Weekly Current Affairs News Cards rendered directly on the grassy green Target ground
class PocketGroundCurrentAffairsCards extends StatefulWidget {
  final bool isPsc;
  final String? trackMode; // 'english' | 'psc' | 'arabic' | 'german'

  const PocketGroundCurrentAffairsCards({
    super.key,
    required this.isPsc,
    this.trackMode,
  });

  @override
  State<PocketGroundCurrentAffairsCards> createState() =>
      _PocketGroundCurrentAffairsCardsState();
}

class _PocketGroundCurrentAffairsCardsState
    extends State<PocketGroundCurrentAffairsCards> {
  List<PocketCurrentAffairNewsCard> _dynamicItems = [];

  static const List<PocketCurrentAffairNewsCard> _arabicNews10 = [
    PocketCurrentAffairNewsCard(
      tag: 'ARABIC • CULTURE & LANGUAGE',
      dateLabel: 'This Week',
      headline: 'اليوم العالمي للغة العربية وتعزيز التعليم الرقمي',
      body:
          'توسّع منصات تعليم اللغة العربية التفاعلية في الخليج والشرق الأوسط لدعم المهارات العملية والمحادثة اليومية.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'GULF • INNOVATION',
      dateLabel: 'This Week',
      headline: 'مشاريع المدن الذكية والطاقة النظيفة في دول الخليج',
      body:
          'إطلاق مبادرات جديدة للطاقة الشمسية والنقل الذكي ترفع الحاجة إلى التواصل باللغة العربية في بيئات العمل.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'ARABIC • VOCABULARY',
      dateLabel: 'This Week',
      headline: 'أهم عبارات الترحيب والضيافة العربية (أهلاً وسهلاً)',
      body:
          'تعرف على أسلوب التحية والرد اللبق في المجالس والاجتماعات الرسمية باللغة العربية الفصحى واللهجة الخليجية.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'TRAVEL • MIDDLE EAST',
      dateLabel: 'This Week',
      headline: 'الربط الجوي والسياحي الجديد بين الهند ودول الخليج',
      body:
          'زيادة الرحلات السياحية والتجارية تجعل إتقان مفردات المطار والفندق باللغة العربية ميزة قوية للمسافرين.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'LITERATURE • HERITAGE',
      dateLabel: 'This Week',
      headline: 'معارض الكتاب العربية الدولية تشهد إقبالاً قياسياً',
      body:
          'ازدياد الاهتمام بالكتب الصوتية والقصص القصيرة باللغة العربية لتسريع الاستيعاب السمعي والنطق السليم.',
    ),
  ];

  static const List<PocketCurrentAffairNewsCard> _germanNews10 = [
    PocketCurrentAffairNewsCard(
      tag: 'GERMANY • CAREERS',
      dateLabel: 'This Week',
      headline: 'Fachkräfteeinwanderung: Chancen für Deutschlernende',
      body:
          'Deutschland erweitert Programme für Pflege, IT und Ingenieurwesen — gute Deutschkenntnisse (A1–B2) öffnen neue Türen.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'DACH • MOBILITY',
      dateLabel: 'This Week',
      headline: 'Deutschlandticket & Grüner Bahnverkehr in Europa',
      body:
          'Immer mehr Reisende nutzen moderne Regionalzüge und digitale Fahrpläne im gesamten deutschsprachigen Raum.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'LANGUAGE • ALLTAG',
      dateLabel: 'This Week',
      headline: 'Höfliche Alltagsphrasen im Büro und Café',
      body:
          'Mit klaren Ausdrücken wie „Ich hätte gern…“ und „Entschuldigung“ meistern Lernende echte Gespräche sicher.',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'SCIENCE • INNOVATION',
      dateLabel: 'This Week',
      headline: 'Erneuerbare Energien und KI-Forschung in München & Berlin',
      body:
          'Deutsche Universitäten und Startups investieren stark in nachhaltige Technologien und internationale Talente.',
    ),
  ];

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

  String get _effectiveTrack =>
      widget.trackMode ?? (widget.isPsc ? 'psc' : 'english');

  @override
  void initState() {
    super.initState();
    if (_effectiveTrack == 'psc') {
      _loadDynamic();
    }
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
    final List<PocketCurrentAffairNewsCard> base;
    switch (_effectiveTrack) {
      case 'psc':
        base = _keralaPscNews10;
        break;
      case 'arabic':
        base = _arabicNews10;
        break;
      case 'german':
        base = _germanNews10;
        break;
      default:
        base = _englishNews10;
    }
    final cards = _effectiveTrack == 'psc'
        ? [..._dynamicItems, ...base].take(10).toList()
        : base.take(10).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            color: const Color(0xFF0A141D).withValues(alpha: 0.90),
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: const Color(0xFF34D399).withValues(alpha: 0.45),
            ),
          ),
          child: Row(
            children: [
              const Text('📰', style: TextStyle(fontSize: 16)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  widget.isPsc
                      ? 'Weekly Current Affairs • Kerala & Society (10 Stories)'
                      : 'Weekly Current Affairs & World News (10 Stories)',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.w900,
                    fontSize: 13.5,
                  ),
                ),
              ),
            ],
          ),
        ),
        ...List.generate(cards.length, (i) {
          final card = cards[i];
          return Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF162238), Color(0xFF0E1726)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: const Color(0xFF38BDF8).withValues(alpha: 0.45),
                width: 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.35),
                  blurRadius: 12,
                  offset: const Offset(0, 5),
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
                          horizontal: 9, vertical: 3),
                      decoration: BoxDecoration(
                        color: const Color(0xFF10B981).withValues(alpha: 0.22),
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color:
                              const Color(0xFF34D399).withValues(alpha: 0.40),
                        ),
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
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 9),
                Text(
                  card.headline,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                    height: 1.35,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  card.body,
                  style: GoogleFonts.inter(
                    color: const Color(0xFFE2E8F0),
                    fontSize: 12.5,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          );
        }),
        const SizedBox(height: 90),
      ],
    );
  }
}

/// Spotify-style Hearing Audio section with dark Spotify atmosphere,
/// Now Playing Hero Card, Speed Toggle, Category Pills & Track List.
class PocketGroundHearingSection extends StatefulWidget {
  final bool isPsc;
  final String? trackMode; // 'english' | 'psc' | 'arabic' | 'german'

  const PocketGroundHearingSection({
    super.key,
    required this.isPsc,
    this.trackMode,
  });

  @override
  State<PocketGroundHearingSection> createState() =>
      _PocketGroundHearingSectionState();
}

class _PocketGroundHearingSectionState
    extends State<PocketGroundHearingSection> {
  final _audio = PocketAudioLearningService.instance;
  String _selectedCategory = 'All';
  int _mobilePlayCount = 0;

  @override
  void initState() {
    super.initState();
    _audio.init();
  }

  void _cycleSpeed() {
    const speeds = [0.8, 1.0, 1.2, 1.5];
    final current = _audio.playbackSpeedNotifier.value;
    final idx = speeds.indexWhere((s) => (s - current).abs() < 0.05);
    _audio.setSpeed(speeds[(idx + 1) % speeds.length]);
  }

  Future<void> _onTapTrack(
    PocketAudioTrack track,
    List<PocketAudioTrack> playlist,
  ) async {
    HapticFeedback.selectionClick();
    final isMobile = !kIsWeb && (Platform.isAndroid || Platform.isIOS);

    if (_audio.canPlayTrack(track)) {
      if (_audio.currentTrackNotifier.value?.id == track.id) {
        await _audio.togglePlayPause();
      } else {
        _mobilePlayCount++;
        if (isMobile &&
            !PocketAdMobService.instance.isUserVipSync() &&
            _mobilePlayCount % 2 == 0 &&
            mounted) {
          await PocketAdMobService.instance.showInterstitialAd(
            context: context,
            onDismissed: () {
              unawaited(_audio.playTrack(track, playlist: playlist));
            },
          );
        } else {
          await _audio.playTrack(track, playlist: playlist);
        }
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
    final effectiveTrack = widget.trackMode ?? (widget.isPsc ? 'psc' : 'english');
    final allTracks = _audio.getAllTracks(
      trackGroup: effectiveTrack,
    );
    final categories = <String>[
      'All',
      ...{for (final t in allTracks) t.category},
    ];
    if (!categories.contains(_selectedCategory)) {
      _selectedCategory = 'All';
    }
    final tracks = _selectedCategory == 'All'
        ? allTracks
        : allTracks.where((t) => t.category == _selectedCategory).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🎧 Now Playing Hero Card
        ValueListenableBuilder<PocketAudioTrack?>(
          valueListenable: _audio.currentTrackNotifier,
          builder: (context, activeTrack, _) {
            final hero = activeTrack ??
                (tracks.isNotEmpty
                    ? tracks.first
                    : PocketAudioLearningService.builtInTracks.first);
            return ValueListenableBuilder<bool>(
              valueListenable: _audio.isPlayingNotifier,
              builder: (context, isPlaying, _) {
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF1E4D2B), Color(0xFF121212)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: const Color(0xFF1DB954).withValues(alpha: 0.65),
                      width: 1.4,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xFF1DB954).withValues(alpha: 0.20),
                        blurRadius: 18,
                        offset: const Offset(0, 6),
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
                                horizontal: 9, vertical: 3),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1DB954),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              isPlaying
                                  ? '🎧 PLAYING • BACKGROUND ON'
                                  : '🎧 HEARING',
                              style: GoogleFonts.outfit(
                                color: Colors.black,
                                fontSize: 9.5,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                          const Spacer(),
                          ValueListenableBuilder<double>(
                            valueListenable: _audio.playbackSpeedNotifier,
                            builder: (context, speed, _) => GestureDetector(
                              onTap: _cycleSpeed,
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 9, vertical: 4),
                                decoration: BoxDecoration(
                                  color: Colors.black45,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: Colors.white24),
                                ),
                                child: Text(
                                  '${speed.toStringAsFixed(1)}x',
                                  style: GoogleFonts.outfit(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 11,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        hero.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.outfit(
                          color: Colors.white,
                          fontSize: 16,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      ValueListenableBuilder<int>(
                        valueListenable: _audio.currentLineIndexNotifier,
                        builder: (context, lineIdx, _) {
                          final bool useAranglish = !kIsWeb &&
                              defaultTargetPlatform == TargetPlatform.iOS &&
                              hero.languageCode.startsWith('ar') &&
                              hero.fallbackEnglishLines != null &&
                              hero.fallbackEnglishLines!.isNotEmpty;
                          final activeLines = useAranglish
                              ? hero.fallbackEnglishLines!
                              : hero.scriptLines;
                          final line = (activeTrack?.id == hero.id &&
                                  lineIdx < activeLines.length)
                              ? activeLines[lineIdx]
                              : hero.subtitle;
                          return Text(
                            line,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: GoogleFonts.inter(
                              color: const Color(0xFFB3B3B3),
                              fontSize: 12,
                              height: 1.35,
                            ),
                          );
                        },
                      ),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          IconButton(
                            onPressed: () => _audio.playPrevious(),
                            icon: const Icon(Icons.skip_previous_rounded,
                                color: Colors.white),
                          ),
                          GestureDetector(
                            onTap: () => _onTapTrack(hero, tracks),
                            child: Container(
                              width: 44,
                              height: 44,
                              decoration: const BoxDecoration(
                                color: Color(0xFF1DB954),
                                shape: BoxShape.circle,
                              ),
                              child: Icon(
                                (isPlaying && activeTrack?.id == hero.id)
                                    ? Icons.pause_rounded
                                    : Icons.play_arrow_rounded,
                                color: Colors.black,
                                size: 28,
                              ),
                            ),
                          ),
                          IconButton(
                            onPressed: () => _audio.playNext(),
                            icon: const Icon(Icons.skip_next_rounded,
                                color: Colors.white),
                          ),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(
                              'Plays with screen off & headset',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.inter(
                                color: const Color(0xFF86EFAC),
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              },
            );
          },
        ),
        const SizedBox(height: 12),

        // 📢 Banner Ad between Now Playing Hero and Category Filter Pills
        const PocketBannerAdWidget(margin: EdgeInsets.only(bottom: 12)),

        // Category Filter Pills
        SizedBox(
          height: 34,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (context, index) {
              final cat = categories[index];
              final selected = cat == _selectedCategory;
              return GestureDetector(
                onTap: () {
                  HapticFeedback.selectionClick();
                  setState(() => _selectedCategory = cat);
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
                  decoration: BoxDecoration(
                    color: selected
                        ? const Color(0xFF1DB954)
                        : const Color(0xFF282828),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    cat,
                    style: GoogleFonts.outfit(
                      color: selected ? Colors.black : Colors.white70,
                      fontWeight: FontWeight.w800,
                      fontSize: 11.5,
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 12),

        // Spotify-Style Track Rows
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
                            horizontal: 12, vertical: 11),
                        decoration: BoxDecoration(
                          color: isCurrent
                              ? const Color(0xFF1DB954).withValues(alpha: 0.16)
                              : const Color(0xFF181818),
                          borderRadius: BorderRadius.circular(14),
                          border: Border.all(
                            color: isCurrent
                                ? const Color(0xFF1DB954)
                                : Colors.white.withValues(alpha: 0.08),
                            width: isCurrent ? 1.4 : 1.0,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 42,
                              height: 42,
                              decoration: BoxDecoration(
                                color: isCurrent
                                    ? const Color(0xFF1DB954)
                                    : const Color(0xFF282828),
                                borderRadius: BorderRadius.circular(10),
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
                                        ? const Color(0xFF1DB954)
                                        : const Color(0xFFFFD700),
                              ),
                            ),
                            const SizedBox(width: 12),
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
                                          ? const Color(0xFF1DB954)
                                          : Colors.white,
                                      fontSize: 13.5,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '${track.category} • ${track.subtitle}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: GoogleFonts.inter(
                                      color: const Color(0xFFB3B3B3),
                                      fontSize: 11,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              track.isFreePreview ? 'FREE' : track.durationLabel,
                              style: GoogleFonts.outfit(
                                color: track.isFreePreview
                                    ? const Color(0xFF1DB954)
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
        const SizedBox(height: 90),
      ],
    );
  }
}
