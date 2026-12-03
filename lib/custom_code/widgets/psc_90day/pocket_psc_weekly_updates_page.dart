import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';

class PocketPscWeeklyUpdateItem {
  final String id;
  final String weekLabel;
  final String subject;
  final String title;
  final String summary;

  const PocketPscWeeklyUpdateItem({
    required this.id,
    required this.weekLabel,
    required this.subject,
    required this.title,
    required this.summary,
  });
}

class PocketPscWeeklyUpdatesPage extends StatefulWidget {
  final bool isEnglishMode;

  const PocketPscWeeklyUpdatesPage({
    super.key,
    this.isEnglishMode = false,
  });

  static Future<void> open(
    BuildContext context, {
    bool isEnglishMode = false,
  }) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PocketPscWeeklyUpdatesPage(
          isEnglishMode: isEnglishMode,
        ),
      ),
    );
  }

  @override
  State<PocketPscWeeklyUpdatesPage> createState() =>
      _PocketPscWeeklyUpdatesPageState();
}

class _PocketPscWeeklyUpdatesPageState
    extends State<PocketPscWeeklyUpdatesPage> {
  String _selectedSubject = 'All';
  bool _loading = true;
  List<PocketPscWeeklyUpdateItem> _items = [];
  BannerAd? _bannerAd;
  bool _isBannerLoaded = false;

  List<String> get _subjects => widget.isEnglishMode
      ? const [
          'All',
          'English Weekly News',
          'Trending English Vocab',
          'Speaking & Phrases',
        ]
      : const [
          'All',
          'Malayalam',
          'English',
          'Maths',
          'GK & Current Affairs',
        ];

  static const List<PocketPscWeeklyUpdateItem> _starterPscItems = [
    PocketPscWeeklyUpdateItem(
      id: 'starter_math_1',
      weekLabel: 'This Week • Maths Focus',
      subject: 'Maths',
      title: 'Percentage & Profit Shortcuts (2-Sec Method)',
      summary:
          '• x% of y = y% of x (ഉദാ: 24% of 50 = 50% of 24 = 12)\n'
          '• തുടർച്ചയായ രണ്ട് വർദ്ധനവ് a%, b% ആണെങ്കിൽ ആകെ മാറ്റം = a + b + (ab/100)%.\n'
          '• 10% ലാഭവും 10% നഷ്ടവും ഒരേ വിലയിൽ വിറ്റാൽ എപ്പോഴും 1% നഷ്ടമായിരിക്കും.',
    ),
    PocketPscWeeklyUpdateItem(
      id: 'starter_eng_1',
      weekLabel: 'This Week • English Focus',
      subject: 'English',
      title: 'LDC / LGS Repeated Prepositions & Phrasal Verbs',
      summary:
          '• Prefer / Senior / Junior / Superior + TO (never THAN)\n'
          '• Congratulate + ON | Accused + OF | Abide + BY\n'
          '• Put off = Postpone | Call off = Cancel | Give up = Stop trying.',
    ),
    PocketPscWeeklyUpdateItem(
      id: 'starter_mal_1',
      weekLabel: 'This Week • Malayalam Focus',
      subject: 'Malayalam',
      title: 'സന്ധി, സമാസം & പ്രധാന തൂലികാനാമങ്ങൾ',
      summary:
          '• തിരു + ഓണം = തിരുവോണം (ആഗമസന്ധി)\n'
          '• പച്ച + കല്ല് = പച്ചക്കല്ല് (ദ്വിത്വസന്ധി)\n'
          '• സഞ്ജയൻ = എം.ആർ. നായർ | ഉറൂബ് = പി.സി. കുട്ടികൃഷ്ണൻ | വിലാസിനി = എം.കെ. മേനോൻ.',
    ),
    PocketPscWeeklyUpdateItem(
      id: 'starter_gk_1',
      weekLabel: 'This Week • Current Affairs',
      subject: 'GK & Current Affairs',
      title: 'Latest Kerala & National PSC Digest',
      summary:
          '• ഭരണഘടനയുടെ ആത്മാവ്: ആർട്ടിക്കിൾ 32 (അംബേദ്കർ)\n'
          '• അയിത്ത നിർമ്മാർജ്ജനം: ആർട്ടിക്കിൾ 17\n'
          '• വിദ്യാഭ്യാസ അവകാശം: ആർട്ടിക്കിൾ 21A (86-ാം ഭേദഗതി).',
    ),
  ];

  static const List<PocketPscWeeklyUpdateItem> _starterEnglishItems = [
    PocketPscWeeklyUpdateItem(
      id: 'en_news_1',
      weekLabel: 'This Week • English News',
      subject: 'English Weekly News',
      title: 'AI & Global Workplaces: 3 Words You Hear Everywhere',
      summary:
          '• Upskill — പുതിയ കഴിവുകൾ പഠിക്കുക ("Companies want staff to upskill in AI.")\n'
          '• Hybrid work — ഓഫീസിലും വീട്ടിലും മാറി ജോലി ചെയ്യുന്ന രീതി\n'
          '• Burnout — അമിത ജോലിഭാരം മൂലമുള്ള ക്ഷീണം ("Take breaks to avoid burnout.")',
    ),
    PocketPscWeeklyUpdateItem(
      id: 'en_vocab_1',
      weekLabel: 'This Week • Trending Words',
      subject: 'Trending English Vocab',
      title: '5 Modern English Words Used in Daily Conversations',
      summary:
          '• Low-key — രഹസ്യമായി / ലളിതമായി ("I am low-key excited for the trip.")\n'
          '• Game-changer — വലിയ മാറ്റം കൊണ്ടുവരുന്ന കാര്യം\n'
          '• Heads-up — മുൻകൂട്ടി അറിയിപ്പ് ("Just a quick heads-up before the meeting.")\n'
          '• On the same page — ഒരേ അഭിപ്രായത്തിൽ / ധാരണയിൽ.',
    ),
    PocketPscWeeklyUpdateItem(
      id: 'en_speak_1',
      weekLabel: 'This Week • Speaking Tip',
      subject: 'Speaking & Phrases',
      title: 'Polite Alternatives to "I Don\'t Understand"',
      summary:
          '• "Could you run that by me one more time?" (ഒന്നുകൂടി പറയാമോ?)\n'
          '• "Just to clarify, did you mean...?" (ഉറപ്പിക്കാൻ വേണ്ടി ചോദിക്കട്ടെ...)\n'
          '• "I didn\'t quite catch that." (അത് വ്യക്തമായില്ല.)',
    ),
    PocketPscWeeklyUpdateItem(
      id: 'en_news_2',
      weekLabel: 'This Week • Tech & Career',
      subject: 'English Weekly News',
      title: 'Short English News Reading Practice',
      summary:
          '• Headline: "Remote learning apps see huge growth among young professionals."\n'
          '• Key Phrase: "Hands-on experience" — പ്രായോഗിക പരിചയം.\n'
          '• Try saying aloud: "I am looking for hands-on experience in this field."',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadUpdates();
    _loadBannerAd();
  }

  void _loadBannerAd() {
    if (PocketAdMobService.instance.isUserVipSync()) return;
    if (!PocketAdMobService.enableLearningBannerAds) return;
    final banner = BannerAd(
      adUnitId: PocketAdMobService.instance.bannerAdUnitId,
      size: AdSize.banner,
      request: const AdRequest(),
      listener: BannerAdListener(
        onAdLoaded: (_) {
          if (mounted) setState(() => _isBannerLoaded = true);
        },
        onAdFailedToLoad: (ad, _) => ad.dispose(),
      ),
    );
    banner.load();
    _bannerAd = banner;
  }

  @override
  void dispose() {
    _bannerAd?.dispose();
    super.dispose();
  }

  Future<void> _loadUpdates() async {
    final starters =
        widget.isEnglishMode ? _starterEnglishItems : _starterPscItems;
    try {
      final res = await Supabase.instance.client
          .from('psc_weekly_updates')
          .select()
          .order('published_at', ascending: false)
          .limit(30);
      final fetched = (res as List)
          .map((raw) {
            final m = Map<String, dynamic>.from(raw as Map);
            return PocketPscWeeklyUpdateItem(
              id: m['id']?.toString() ?? '',
              weekLabel: m['week_label']?.toString() ?? 'Latest Week',
              subject: m['category']?.toString() ?? 'GK & Current Affairs',
              title: m['title']?.toString() ?? '',
              summary: m['summary']?.toString() ?? '',
            );
          })
          .where((item) => widget.isEnglishMode
              ? _subjects.contains(item.subject)
              : !_starterEnglishItems
                  .any((e) => e.subject == item.subject) ||
                  item.subject == 'English')
          .toList();
      if (mounted) {
        setState(() {
          _items = [...fetched, ...starters];
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) {
        setState(() {
          _items = starters;
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final visible = _selectedSubject == 'All'
        ? _items
        : _items.where((e) => e.subject == _selectedSubject).toList();

    return Scaffold(
      backgroundColor: const Color(0xFF070B12),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1120),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded,
              color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          widget.isEnglishMode
              ? 'Weekly English News & Updates'
              : 'PSC Weekly & Core Subjects',
          style: GoogleFonts.outfit(
            color: Colors.white,
            fontWeight: FontWeight.w900,
            fontSize: 17,
          ),
        ),
      ),
      body: Column(
        children: [
          SizedBox(
            height: 46,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
              scrollDirection: Axis.horizontal,
              itemCount: _subjects.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final subj = _subjects[index];
                final active = subj == _selectedSubject;
                return GestureDetector(
                  onTap: () {
                    HapticFeedback.selectionClick();
                    setState(() => _selectedSubject = subj);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 14, vertical: 6),
                    decoration: BoxDecoration(
                      color: active
                          ? const Color(0xFF10B981)
                          : Colors.white.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Center(
                      child: Text(
                        subj,
                        style: GoogleFonts.outfit(
                          color: active ? Colors.black : Colors.white70,
                          fontWeight: FontWeight.w800,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: _loading
                ? const Center(
                    child: CircularProgressIndicator(color: Color(0xFF10B981)),
                  )
                : RefreshIndicator(
                    onRefresh: _loadUpdates,
                    child: ListView.builder(
                      padding: const EdgeInsets.fromLTRB(14, 8, 14, 24),
                      itemCount: visible.length,
                      itemBuilder: (context, index) {
                        final item = visible[index];
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFF111C2E), Color(0xFF0B1120)],
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                            ),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: const Color(0xFF10B981)
                                  .withValues(alpha: 0.45),
                            ),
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
                                      color: const Color(0xFF10B981)
                                          .withValues(alpha: 0.18),
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                    child: Text(
                                      item.subject.toUpperCase(),
                                      style: GoogleFonts.outfit(
                                        color: const Color(0xFF34D399),
                                        fontSize: 10,
                                        fontWeight: FontWeight.w900,
                                      ),
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    item.weekLabel,
                                    style: GoogleFonts.inter(
                                      color: const Color(0xFFFFD700),
                                      fontSize: 10.5,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                item.title,
                                style: GoogleFonts.outfit(
                                  color: Colors.white,
                                  fontSize: 15.5,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                item.summary,
                                style: GoogleFonts.inter(
                                  color: const Color(0xFFCBD5E1),
                                  fontSize: 12.5,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
          ),
          if (_isBannerLoaded && _bannerAd != null)
            Container(
              color: Colors.black,
              width: _bannerAd!.size.width.toDouble(),
              height: _bannerAd!.size.height.toDouble(),
              child: AdWidget(ad: _bannerAd!),
            ),
        ],
      ),
    );
  }
}
