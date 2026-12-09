import 'dart:async';
import 'dart:io' show Platform;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pocket_mates_app/backend/supabase/supabase.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_admob_service.dart';
import 'package:pocket_mates_app/custom_code/services/pocket_audio_learning_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/arabic_90day/arabic_harakat_practice_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/arabic_90day/arabic_vocab_and_sentence_pages.dart';
import 'package:pocket_mates_app/custom_code/widgets/german_90day/german_article_gender_game_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/german_90day/german_article_sprint_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/german_90day/german_pattern_phrase_builder_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/german_90day/german_reading_room_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_21day_memory_codes.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_current_affairs_50_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_daily_current_affairs_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_mistake_vault_service.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_negative_omr_mock_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class PocketCurrentAffairNewsCard {
  final String tag;
  final String dateLabel;
  final String headline;
  final String body;
  final String? imageUrl;

  const PocketCurrentAffairNewsCard({
    required this.tag,
    required this.dateLabel,
    required this.headline,
    required this.body,
    this.imageUrl,
  });
}

/// 3-Tab Segmented Bar + Minimal 4th Tools Icon (index 3) placed below Membership/Syllabus card:
/// 0 = Roadmap (Houses), 1 = Current Affairs (News Cards), 2 = Hearing (Audio), 3 = Tools (Minimal Icon)
class PocketTargetGroundTabBar extends StatelessWidget {
  final int activeTab; // 0, 1, 2, 3
  final ValueChanged<int> onTabChanged;
  final bool showToolsTab;

  const PocketTargetGroundTabBar({
    super.key,
    required this.activeTab,
    required this.onTabChanged,
    this.showToolsTab = false,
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
          if (showToolsTab) ...[
            const SizedBox(width: 4),
            GestureDetector(
              onTap: () {
                if (activeTab == 3) return;
                HapticFeedback.selectionClick();
                onTabChanged(3);
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                width: 36,
                height: 34,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: activeTab == 3
                      ? const Color(0xFFFBBF24)
                      : Colors.white.withValues(alpha: 0.08),
                  borderRadius: BorderRadius.circular(11),
                ),
                child: Icon(
                  Icons.build_circle_rounded,
                  size: 18,
                  color: activeTab == 3 ? Colors.black : const Color(0xFFFBBF24),
                ),
              ),
            ),
          ],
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
      imageUrl:
          'https://images.unsplash.com/photo-1589829545856-d10d557cf95f?auto=format&fit=crop&w=700&q=70',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'KERALA • INFRASTRUCTURE',
      dateLabel: 'This Week',
      headline: 'വിഴിഞ്ഞം അന്താരാഷ്ട്ര തുറമുഖം: പുതിയ മദർഷിപ്പ് ബെർത്തിംഗ്',
      body:
          'ദക്ഷിണേന്ത്യയിലെ പ്രമുഖ ട്രാൻസ്ഷിപ്പ്‌മെന്റ് ഹബ്ബായ വിഴിഞ്ഞം തുറമുഖത്ത് കണ്ടെയ്നർ നീക്കം പുതിയ നാഴികക്കല്ലിലേക്ക് കടന്നു.',
      imageUrl:
          'https://images.unsplash.com/photo-1578575437130-527eed3abbec?auto=format&fit=crop&w=700&q=70',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'KERALA • HEALTH & SOCIETY',
      dateLabel: 'This Week',
      headline: 'സംസ്ഥാനത്ത് ജീവിതശൈലീ രോഗ നിയന്ത്രണ "ശൈലി" ക്യാമ്പയിൻ',
      body:
          'വാർഡുകൾ തോറും പ്രാഥമികാരോഗ്യ കേന്ദ്രങ്ങളുടെ നേതൃത്വത്തിൽ സൗജന്യ സ്ക്രീനിങ്ങും ബോധവത്കരണവും ശക്തമാക്കി.',
      imageUrl:
          'https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?auto=format&fit=crop&w=700&q=70',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'NATIONAL • SCIENCE & SPACE',
      dateLabel: 'This Week',
      headline: 'ഐ.എസ്.ആർ.ഒ ഗഗൻയാൻ & സ്വകാര്യ ബഹിരാകാശ സ്റ്റാർട്ടപ്പുകൾ',
      body:
          'ഇന്ത്യയുടെ മനുഷ്യനെ ബഹിരാകാശത്ത് എത്തിക്കുന്ന ഗഗൻയാൻ ദൗത്യത്തിന്റെ ക്രൂ മോഡ്യൂൾ സുരക്ഷാ പരിശോധനകൾ അടുത്ത ഘട്ടത്തിലേക്ക്.',
      imageUrl:
          'https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=700&q=70',
    ),
    PocketCurrentAffairNewsCard(
      tag: 'KERALA • EDUCATION',
      dateLabel: 'This Week',
      headline: 'സ്കൂളുകളിൽ എ.ഐ (AI) & റോബോട്ടിക്സ് ലാബുകൾ',
      body:
          'കേരളത്തിലെ പൊതുവിദ്യാലയങ്ങളിൽ ലിറ്റിൽ കൈറ്റ്സ് വഴി കൂടുതൽ എ.ഐ ലേണിംഗ് മൊഡ്യൂളുകൾ നടപ്പിലാക്കി തുടങ്ങി.',
      imageUrl:
          'https://images.unsplash.com/photo-1509062522246-3755977927d7?auto=format&fit=crop&w=700&q=70',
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

  String _selectedPscCategory = 'All';
  String _targetExamName = 'Kerala PSC LDC';
  DateTime _targetExamDate = DateTime.now().add(const Duration(days: 90));

  Future<void> _loadExamCountdown() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final name = prefs.getString('pm_psc_target_exam_name');
      final iso = prefs.getString('pm_psc_target_exam_date');
      if (!mounted) return;
      setState(() {
        if (name != null && name.isNotEmpty) _targetExamName = name;
        final dt = iso != null ? DateTime.tryParse(iso) : null;
        if (dt != null) _targetExamDate = dt;
      });
    } catch (_) {}
  }

  Future<void> _pickExamCountdown() async {
    final presets = <(String, int)>[
      ('Kerala PSC LDC', 90),
      ('Degree Level Prelims', 60),
      ('LGS / VFA', 75),
      ('CPO / WCPO', 110),
      ('University / HC Asst', 80),
      ('SSC CGL / RRB', 120),
    ];
    String chosenName = _targetExamName;
    DateTime chosenDate = _targetExamDate;
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: const Color(0xFF0F172A),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setM) => SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 14, 18, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  '🎯 Select Target Exam',
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: presets.map((p) {
                    final sel = chosenName == p.$1;
                    return ChoiceChip(
                      label: Text(p.$1),
                      selected: sel,
                      selectedColor: const Color(0xFF10B981),
                      labelStyle: TextStyle(
                        color: sel ? Colors.black : Colors.white,
                        fontWeight: FontWeight.w700,
                        fontSize: 12,
                      ),
                      onSelected: (_) => setM(() {
                        chosenName = p.$1;
                        chosenDate = DateTime.now().add(Duration(days: p.$2));
                      }),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 12),
                ListTile(
                  tileColor: const Color(0xFF1E293B),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  leading: const Icon(Icons.calendar_month_rounded,
                      color: Color(0xFFFFD700)),
                  title: Text(
                    'Target Date: ${chosenDate.day}/${chosenDate.month}/${chosenDate.year}',
                    style: const TextStyle(color: Colors.white, fontSize: 13.5),
                  ),
                  trailing: const Text('Change',
                      style: TextStyle(color: Color(0xFF34D399))),
                  onTap: () async {
                    final d = await showDatePicker(
                      context: ctx,
                      initialDate: chosenDate,
                      firstDate: DateTime.now(),
                      lastDate: DateTime.now().add(const Duration(days: 730)),
                    );
                    if (d != null) setM(() => chosenDate = d);
                  },
                ),
                const SizedBox(height: 14),
                ElevatedButton(
                  onPressed: () async {
                    Navigator.pop(ctx);
                    setState(() {
                      _targetExamName = chosenName;
                      _targetExamDate = chosenDate;
                    });
                    try {
                      final prefs = await SharedPreferences.getInstance();
                      await prefs.setString(
                          'pm_psc_target_exam_name', chosenName);
                      await prefs.setString('pm_psc_target_exam_date',
                          chosenDate.toIso8601String());
                    } catch (_) {}
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF10B981),
                    foregroundColor: Colors.black,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                  ),
                  child: Text('Save Countdown',
                      style: GoogleFonts.outfit(fontWeight: FontWeight.w900)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  static String _fallbackImageForTag(String tag, int index) {
    final t = tag.toUpperCase();
    const examImgs = [
      'https://images.unsplash.com/photo-1434030216411-0b793f4b4173?auto=format&fit=crop&w=700&q=70',
      'https://images.unsplash.com/photo-1523050854058-8df90110c9f1?auto=format&fit=crop&w=700&q=70',
    ];
    const keralaImgs = [
      'https://images.unsplash.com/photo-1602216056096-3b40cc0c9944?auto=format&fit=crop&w=700&q=70',
      'https://images.unsplash.com/photo-1589829545856-d10d557cf95f?auto=format&fit=crop&w=700&q=70',
    ];
    const techImgs = [
      'https://images.unsplash.com/photo-1451187580459-43490279c0fa?auto=format&fit=crop&w=700&q=70',
      'https://images.unsplash.com/photo-1518770660439-4636190af475?auto=format&fit=crop&w=700&q=70',
    ];
    const sportsImgs = [
      'https://images.unsplash.com/photo-1461896836934-ffe607ba8211?auto=format&fit=crop&w=700&q=70',
      'https://images.unsplash.com/photo-1526232761682-d26e03ac148e?auto=format&fit=crop&w=700&q=70',
    ];
    const generalImgs = [
      'https://images.unsplash.com/photo-1504711434969-e33886168f5c?auto=format&fit=crop&w=700&q=70',
      'https://images.unsplash.com/photo-1495020689067-958852a7765e?auto=format&fit=crop&w=700&q=70',
      'https://images.unsplash.com/photo-1526470608268-f674ce90ebd4?auto=format&fit=crop&w=700&q=70',
    ];
    if (t.contains('EXAM')) return examImgs[index % examImgs.length];
    if (t.contains('KERALA')) return keralaImgs[index % keralaImgs.length];
    if (t.contains('TECH') || t.contains('SPACE') || t.contains('SCIENCE')) {
      return techImgs[index % techImgs.length];
    }
    if (t.contains('SPORT') || t.contains('AWARD')) {
      return sportsImgs[index % sportsImgs.length];
    }
    return generalImgs[index % generalImgs.length];
  }

  @override
  void initState() {
    super.initState();
    if (_effectiveTrack == 'psc') {
      _loadDynamic();
      _loadExamCountdown();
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
        base = PscCurrentAffairs50Data.items;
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
    final rawCards = _effectiveTrack == 'psc'
        ? [..._dynamicItems, ...base].take(65).toList()
        : base.take(10).toList();

    final cards = _effectiveTrack != 'psc' || _selectedPscCategory == 'All'
        ? rawCards
        : rawCards.where((c) {
            final t = c.tag.toUpperCase();
            switch (_selectedPscCategory) {
              case 'Exam Dates':
                return t.contains('EXAM');
              case 'Kerala':
                return t.contains('KERALA') && !t.contains('EXAM');
              case 'National':
                return t.contains('NATIONAL') ||
                    t.contains('INDIA') ||
                    t.contains('GOVT');
              case 'Science & Tech':
                return t.contains('SCIENCE') ||
                    t.contains('TECH') ||
                    t.contains('SPACE');
              case 'Sports & Awards':
                return t.contains('SPORT') || t.contains('AWARD');
              default:
                return true;
            }
          }).toList();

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
                      ? 'Weekly Current Affairs • Kerala & Society (${cards.length} Updates)'
                      : 'Weekly Current Affairs & World News (${cards.length} Stories)',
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
        if (_effectiveTrack == 'psc') ...[
          GestureDetector(
            onTap: _pickExamCountdown,
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF064E3B), Color(0xFF0F172A)],
                ),
                borderRadius: BorderRadius.circular(14),
                border: Border.all(
                  color: const Color(0xFF34D399).withValues(alpha: 0.65),
                ),
              ),
              child: Row(
                children: [
                  const Text('⏳', style: TextStyle(fontSize: 20)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _targetExamName,
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontWeight: FontWeight.w900,
                            fontSize: 13.5,
                          ),
                        ),
                        Text(
                          'Tap to change exam or target date',
                          style: GoogleFonts.inter(
                            color: Colors.white70,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFD700),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${_targetExamDate.difference(DateTime.now()).inDays.clamp(0, 999)} Days Left',
                      style: GoogleFonts.outfit(
                        color: Colors.black,
                        fontWeight: FontWeight.w900,
                        fontSize: 11.5,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              children: [
                for (final cat in [
                  'All',
                  'Exam Dates',
                  'Kerala',
                  'National',
                  'Science & Tech',
                  'Sports & Awards',
                ])
                  GestureDetector(
                    onTap: () => setState(() => _selectedPscCategory = cat),
                    child: Container(
                      margin: const EdgeInsets.only(right: 8),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 7),
                      decoration: BoxDecoration(
                        color: _selectedPscCategory == cat
                            ? const Color(0xFF10B981)
                            : const Color(0xFF0A141D).withValues(alpha: 0.90),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: _selectedPscCategory == cat
                              ? const Color(0xFF34D399)
                              : Colors.white24,
                        ),
                      ),
                      child: Text(
                        cat == 'Exam Dates' ? '📅 Exam Dates' : cat,
                        style: GoogleFonts.outfit(
                          color: _selectedPscCategory == cat
                              ? Colors.black
                              : Colors.white,
                          fontSize: 11.5,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
        ...List.generate(cards.length, (i) {
          final card = cards[i];
          final resolvedImg =
              (card.imageUrl != null && card.imageUrl!.isNotEmpty)
                  ? card.imageUrl!
                  : _fallbackImageForTag(card.tag, i);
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
                        '${i + 1}/${cards.length} • ${card.tag}',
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
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.network(
                    resolvedImg,
                    height: 128,
                    width: double.infinity,
                    cacheWidth: 480,
                    fit: BoxFit.cover,
                    errorBuilder: (_, __, ___) => Container(
                      height: 76,
                      width: double.infinity,
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Color(0xFF1E3A5F), Color(0xFF0F172A)],
                        ),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Icon(Icons.newspaper_rounded,
                          color: Color(0xFF38BDF8), size: 30),
                    ),
                  ),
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
        if (effectiveTrack == 'psc' ||
            effectiveTrack == 'german' ||
            effectiveTrack == 'arabic') ...[
          _PscManglishQaAudioPlayer(trackMode: effectiveTrack),
          const SizedBox(height: 14),
        ],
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

/// 🧰 Minimal Level-Gated PSC Tools + Growth & Accuracy % View (Tab 3)
class PocketPscToolsVaultSection extends StatefulWidget {
  final int currentDay;

  const PocketPscToolsVaultSection({super.key, required this.currentDay});

  @override
  State<PocketPscToolsVaultSection> createState() =>
      _PocketPscToolsVaultSectionState();
}

class _PocketPscToolsVaultSectionState
    extends State<PocketPscToolsVaultSection> {
  int _correct = 0;
  int _wrong = 0;
  int _percent = 0;
  List<int> _history = const [];

  @override
  void initState() {
    super.initState();
    _loadAccuracy();
  }

  Future<void> _loadAccuracy() async {
    final s = await PocketPscAccuracyTracker.getStats();
    if (!mounted) return;
    setState(() {
      _correct = s.correct;
      _wrong = s.wrong;
      _percent = s.percent;
      _history = s.history;
    });
  }

  @override
  Widget build(BuildContext context) {
    final tools = [
      (
        reqLevel: 1,
        emoji: '📰',
        title: 'Daily 5 Rapid Revision',
        sub: '5 fresh Kerala/India Current Affairs flashcards',
        color: const Color(0xFFA78BFA),
        onTap: () => PscDailyCurrentAffairsPage.open(context),
      ),
      (
        reqLevel: 2,
        emoji: '📓',
        title: 'Mistake Vault',
        sub: 'Re-practice wrong answers & master weak spots',
        color: const Color(0xFFFBBF24),
        onTap: () =>
            PscMistakeVaultPage.open(context).then((_) => _loadAccuracy()),
      ),
      (
        reqLevel: 3,
        emoji: '📝',
        title: 'Negative Marking OMR (-0.33)',
        sub: '20Q Timed PSC OMR Mock (+1 / -0.33 / 0 Skip)',
        color: const Color(0xFF38BDF8),
        onTap: () => PscNegativeOmrMockPage.open(context, questionCount: 20)
            .then((_) => _loadAccuracy()),
      ),
      (
        reqLevel: 5,
        emoji: '🔐',
        title: '21-Day PSC Memory Codes',
        sub: 'Fast-recall shortcuts, dates & constitution codes',
        color: const Color(0xFF34D399),
        onTap: () => PocketPsc21DaySyllabusPage.open(context),
      ),
      (
        reqLevel: 10,
        emoji: '🏆',
        title: '50Q Full OMR Sprint (-0.33)',
        sub: 'Rank-maker 50-question exam simulation',
        color: const Color(0xFFF472B6),
        onTap: () => PscNegativeOmrMockPage.open(context, questionCount: 50)
            .then((_) => _loadAccuracy()),
      ),
    ];

    final total = _correct + _wrong;

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        // 📈 Minimal Growth & Accuracy Indicator
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: const Color(0xFF0F172A),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: const Color(0xFF10B981).withValues(alpha: 0.55),
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.trending_up_rounded,
                      color: Color(0xFF34D399), size: 18),
                  const SizedBox(width: 8),
                  Text(
                    'Growth & Accuracy',
                    style: GoogleFonts.outfit(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 13.5,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    total == 0 ? 'Start practicing!' : '$_percent%',
                    style: GoogleFonts.outfit(
                      color: const Color(0xFF34D399),
                      fontWeight: FontWeight.w900,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              // 📊 7-Bar Growth & Accuracy Graph
              Container(
                height: 54,
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFF0A101D),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(7, (idx) {
                    final List<int> bars = _history.isEmpty
                        ? List.filled(7, total == 0 ? 15 : _percent)
                        : [
                            ...List.filled(
                                (7 - _history.length).clamp(0, 7), 15),
                            ..._history.take(7),
                          ];
                    final val = bars[idx].clamp(8, 100);
                    final isLast = idx == 6;
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Container(
                              height: 36.0 * (val / 100.0),
                              decoration: BoxDecoration(
                                color: isLast
                                    ? const Color(0xFF10B981)
                                    : const Color(0xFF38BDF8)
                                        .withValues(alpha: 0.55),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                total == 0
                    ? 'Level ${widget.currentDay} • Accuracy updates with every right/wrong MCQ'
                    : 'Level ${widget.currentDay} • ✅ $_correct Correct  •  ❌ $_wrong Wrong',
                style: GoogleFonts.inter(color: Colors.white60, fontSize: 11),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        for (final t in tools)
          Builder(
            builder: (context) {
              final unlocked = widget.currentDay >= t.reqLevel;
              return GestureDetector(
                onTap: () {
                  HapticFeedback.selectionClick();
                  if (unlocked) {
                    t.onTap();
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          '🔒 Unlocks automatically when you reach Level ${t.reqLevel}!',
                          style: GoogleFonts.outfit(fontWeight: FontWeight.w700),
                        ),
                        backgroundColor: const Color(0xFF1E293B),
                      ),
                    );
                  }
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: unlocked
                        ? const Color(0xFF131C2E)
                        : const Color(0xFF0D131F),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: unlocked
                          ? t.color.withValues(alpha: 0.55)
                          : Colors.white12,
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 42,
                        height: 42,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: (unlocked ? t.color : Colors.white24)
                              .withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          unlocked ? t.emoji : '🔒',
                          style: const TextStyle(fontSize: 20),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              t.title,
                              style: GoogleFonts.outfit(
                                color: unlocked ? Colors.white : Colors.white54,
                                fontSize: 14,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              unlocked
                                  ? t.sub
                                  : '🔒 Unlocks automatically at Level ${t.reqLevel}',
                              style: GoogleFonts.inter(
                                color: unlocked
                                    ? Colors.white60
                                    : const Color(0xFFFBBF24),
                                fontSize: 11.5,
                                fontWeight: unlocked
                                    ? FontWeight.normal
                                    : FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        unlocked
                            ? Icons.chevron_right_rounded
                            : Icons.lock_rounded,
                        color: unlocked ? t.color : Colors.white30,
                        size: 20,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        const SizedBox(height: 90),
      ],
    );
  }
}

/// 🧰 Minimal Level-Gated German Tools + Accuracy View (Tab 3)
class PocketGermanToolsVaultSection extends StatefulWidget {
  final int currentDay;

  const PocketGermanToolsVaultSection({super.key, required this.currentDay});

  @override
  State<PocketGermanToolsVaultSection> createState() =>
      _PocketGermanToolsVaultSectionState();
}

class _PocketGermanToolsVaultSectionState
    extends State<PocketGermanToolsVaultSection> {
  int _correct = 0;
  int _wrong = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!mounted) return;
      setState(() {
        _correct = prefs.getInt('pm_german_acc_correct') ?? 0;
        _wrong = prefs.getInt('pm_german_acc_wrong') ?? 0;
      });
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final total = _correct + _wrong;
    final pct = total == 0 ? 0 : ((_correct * 100) / total).round();
    final tools = [
      (
        req: 1,
        emoji: '⚡',
        title: 'der / die / das Article Sprint',
        sub: '60s rapid gender article drill (with Skip)',
        color: const Color(0xFF38BDF8),
        onTap: () => GermanArticleSprintPage.open(context, day: widget.currentDay)
            .then((_) => _load()),
      ),
      (
        req: 2,
        emoji: '🎯',
        title: 'German Article Gender Lab',
        sub: 'Nominative & Akkusativ article practice',
        color: const Color(0xFFF472B6),
        onTap: () =>
            GermanArticleGenderGamePage.show(context, day: widget.currentDay),
      ),
      (
        req: 3,
        emoji: '🧩',
        title: 'German Pattern Phrase Builder',
        sub: 'Core German roots (Ich möchte, Wie viel...)',
        color: const Color(0xFFFBBF24),
        onTap: () =>
            GermanPatternPhraseBuilderPage.show(context, day: widget.currentDay),
      ),
      (
        req: 5,
        emoji: '📖',
        title: 'German Reading Room',
        sub: 'Pure Deutsch stories with native guidance',
        color: const Color(0xFF34D399),
        onTap: () => GermanReadingRoomPage.show(context, day: widget.currentDay),
      ),
    ];

    return _buildGenericToolsVault(
      context: context,
      currentDay: widget.currentDay,
      title: 'German Growth & Accuracy',
      correct: _correct,
      wrong: _wrong,
      pct: pct,
      tools: tools,
    );
  }
}

/// 🧰 Minimal Level-Gated Arabic Tools + Accuracy View (Tab 3)
class PocketArabicToolsVaultSection extends StatefulWidget {
  final int currentDay;

  const PocketArabicToolsVaultSection({super.key, required this.currentDay});

  @override
  State<PocketArabicToolsVaultSection> createState() =>
      _PocketArabicToolsVaultSectionState();
}

class _PocketArabicToolsVaultSectionState
    extends State<PocketArabicToolsVaultSection> {
  int _correct = 0;
  int _wrong = 0;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      if (!mounted) return;
      setState(() {
        _correct = prefs.getInt('pm_arabic_acc_correct') ?? 0;
        _wrong = prefs.getInt('pm_arabic_acc_wrong') ?? 0;
      });
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final total = _correct + _wrong;
    final pct = total == 0 ? 0 : ((_correct * 100) / total).round();
    final tools = [
      (
        req: 1,
        emoji: '🔤',
        title: 'Harakat & Reading Booster',
        sub: 'Fatha / Kasra / Damma reading speed (with Skip)',
        color: const Color(0xFF10B981),
        onTap: () =>
            ArabicHarakatPracticePage.open(context, day: widget.currentDay)
                .then((_) => _load()),
      ),
      (
        req: 2,
        emoji: '📚',
        title: 'Arabic Vocabulary Builder',
        sub: 'Arabic + Aranglish + Meaning quiz',
        color: const Color(0xFF38BDF8),
        onTap: () =>
            ArabicVocabBuilderPage.show(context, day: widget.currentDay),
      ),
      (
        req: 3,
        emoji: '🧩',
        title: 'Arabic Sentence Builder',
        sub: 'Build real spoken Arabic sentences',
        color: const Color(0xFFFBBF24),
        onTap: () =>
            ArabicSentenceBuilderPage.show(context, day: widget.currentDay),
      ),
      (
        req: 5,
        emoji: '🎙️',
        title: 'Gulf Spoken Practice',
        sub: 'Slow Aranglish listening & speaking',
        color: const Color(0xFFA78BFA),
        onTap: () =>
            ArabicSpokenPracticePage.show(context, day: widget.currentDay),
      ),
    ];

    return _buildGenericToolsVault(
      context: context,
      currentDay: widget.currentDay,
      title: 'Arabic Growth & Accuracy',
      correct: _correct,
      wrong: _wrong,
      pct: pct,
      tools: tools,
    );
  }
}

Widget _buildGenericToolsVault({
  required BuildContext context,
  required int currentDay,
  required String title,
  required int correct,
  required int wrong,
  required int pct,
  required List<
      ({
        int req,
        String emoji,
        String title,
        String sub,
        Color color,
        VoidCallback onTap
      })> tools,
}) {
  final total = correct + wrong;
  return Column(
    mainAxisSize: MainAxisSize.min,
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: const Color(0xFF0F172A),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: const Color(0xFF10B981).withValues(alpha: 0.55),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.trending_up_rounded,
                    color: Color(0xFF34D399), size: 18),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 13.5,
                  ),
                ),
                const Spacer(),
                Text(
                  total == 0 ? 'Start practicing!' : '$pct%',
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF34D399),
                    fontWeight: FontWeight.w900,
                    fontSize: 15,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: LinearProgressIndicator(
                value: total == 0 ? 0.05 : (pct / 100.0).clamp(0.0, 1.0),
                minHeight: 7,
                backgroundColor: Colors.white12,
                valueColor:
                    const AlwaysStoppedAnimation<Color>(Color(0xFF10B981)),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              total == 0
                  ? 'Level $currentDay • Accuracy updates as you practice'
                  : 'Level $currentDay • ✅ $correct Correct  •  ❌ $wrong Wrong',
              style: GoogleFonts.inter(color: Colors.white60, fontSize: 11),
            ),
          ],
        ),
      ),
      const SizedBox(height: 12),
      for (final t in tools)
        Builder(builder: (context) {
          final unlocked = currentDay >= t.req;
          return GestureDetector(
            onTap: () {
              HapticFeedback.selectionClick();
              if (unlocked) {
                t.onTap();
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      '🔒 Unlocks automatically when you reach Level ${t.req}!',
                      style: GoogleFonts.outfit(fontWeight: FontWeight.w700),
                    ),
                    backgroundColor: const Color(0xFF1E293B),
                  ),
                );
              }
            },
            child: Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: unlocked
                    ? const Color(0xFF131C2E)
                    : const Color(0xFF0D131F),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: unlocked
                      ? t.color.withValues(alpha: 0.55)
                      : Colors.white12,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: (unlocked ? t.color : Colors.white24)
                          .withValues(alpha: 0.14),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      unlocked ? t.emoji : '🔒',
                      style: const TextStyle(fontSize: 20),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          t.title,
                          style: GoogleFonts.outfit(
                            color: unlocked ? Colors.white : Colors.white54,
                            fontSize: 14,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          unlocked
                              ? t.sub
                              : '🔒 Unlocks automatically at Level ${t.req}',
                          style: GoogleFonts.inter(
                            color: unlocked
                                ? Colors.white60
                                : const Color(0xFFFBBF24),
                            fontSize: 11.5,
                            fontWeight: unlocked
                                ? FontWeight.normal
                                : FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Icon(
                    unlocked
                        ? Icons.chevron_right_rounded
                        : Icons.lock_rounded,
                    color: unlocked ? t.color : Colors.white30,
                    size: 20,
                  ),
                ],
              ),
            ),
          );
        }),
      const SizedBox(height: 90),
    ],
  );
}

/// 🎙️ Podcast Q&A Audio Mode (PSC Manglish / German / Gulf Aranglish)
class _PscManglishQaAudioPlayer extends StatefulWidget {
  final String trackMode;

  const _PscManglishQaAudioPlayer({this.trackMode = 'psc'});

  @override
  State<_PscManglishQaAudioPlayer> createState() =>
      _PscManglishQaAudioPlayerState();
}

class _PscManglishQaAudioPlayerState extends State<_PscManglishQaAudioPlayer> {
  FlutterTts? _tts;
  int _idx = 0;
  bool _isPlaying = false;
  bool _isThinkingPause = false;
  bool _showAnswerText = false;
  double _rate = 0.42; // 0.34 Slow, 0.42 Normal, 0.54 Fast
  int _sessionToken = 0;
  bool _useEnglishPsc = false; // Default: Manglish (read with English TTS)

  List<({String q, String a, String mlQ, String mlA})> get _activeQaList {
    if (widget.trackMode == 'german') return _germanQaList;
    if (widget.trackMode == 'arabic') return _arabicQaList;
    if (widget.trackMode == 'psc' && _useEnglishPsc) return _pscEnglishQaList;
    return _qaList;
  }

  static const List<({String q, String a, String mlQ, String mlA})>
      _pscEnglishQaList = [
    (
      q: 'Question 1: Which river is known as the Dakshina Ganga in India?',
      a: 'Answer: River Godavari.',
      mlQ: 'Which river is known as the Dakshina Ganga in India?',
      mlA: 'River Godavari',
    ),
    (
      q: 'Question 2: Which Vitamin deficiency causes Scurvy?',
      a: 'Answer: Vitamin C, also known as Ascorbic Acid.',
      mlQ: 'Which Vitamin deficiency causes Scurvy?',
      mlA: 'Vitamin C (Ascorbic Acid)',
    ),
    (
      q: 'Question 3: Who was the first Chief Minister of Kerala?',
      a: 'Answer: E. M. S. Namboodiripad.',
      mlQ: 'Who was the first Chief Minister of Kerala?',
      mlA: 'E. M. S. Namboodiripad',
    ),
    (
      q: 'Question 4: Which Article of the Indian Constitution abolishes Untouchability?',
      a: 'Answer: Article 17.',
      mlQ: 'Which Article abolishes Untouchability?',
      mlA: 'Article 17',
    ),
    (
      q: 'Question 5: Where is the headquarters of ISRO located?',
      a: 'Answer: Bengaluru, Karnataka.',
      mlQ: 'Where is the headquarters of ISRO located?',
      mlA: 'Bengaluru',
    ),
  ];

  static const List<({String q, String a, String mlQ, String mlA})>
      _germanQaList = [
    (
      q: 'Guten Morgen! Wie geht es Ihnen?',
      a: 'Meaning: Good morning, how are you? Reply: Danke, mir geht es gut!',
      mlQ: 'Guten Morgen! Wie geht es Ihnen?',
      mlA: 'സുപ്രഭാതം! സുഖമാണോ? → നന്ദി, സുഖമാണ്!',
    ),
    (
      q: 'Ich möchte bitte einen Kaffee bestellen.',
      a: 'Meaning: I would like to order a coffee, please.',
      mlQ: 'Ich möchte bitte einen Kaffee bestellen.',
      mlA: 'എനിക്ക് ഒരു കാപ്പി ഓർഡർ ചെയ്യണം.',
    ),
    (
      q: 'Wo ist der Bahnhof, bitte?',
      a: 'Meaning: Where is the train station, please? Reply: Geradeaus und links.',
      mlQ: 'Wo ist der Bahnhof, bitte?',
      mlA: 'റെയിൽവേ സ്റ്റേഷൻ എവിടെയാണ്? → നേരെ പോയി ഇടത്തോട്ട്.',
    ),
    (
      q: 'Ich arbeite als Krankenschwester in Deutschland.',
      a: 'Meaning: I work as a nurse in Germany.',
      mlQ: 'Ich arbeite als Krankenschwester in Deutschland.',
      mlA: 'ഞാൻ ജർമ്മനിയിൽ നഴ്സായി ജോലി ചെയ്യുന്നു.',
    ),
  ];

  static const List<({String q, String a, String mlQ, String mlA})>
      _arabicQaList = [
    (
      q: 'Marhaban! Kaifa haaluka al-yawm?',
      a: 'Meaning: Hello, how are you today? Reply: Ana bikhair, Alhamdulillah!',
      mlQ: 'مَرْحَبًا! كَيْفَ حَالُكَ اليَوْم؟ (Marhaban! Kaifa haaluk?)',
      mlA: 'ഹലോ! ഇന്ന് സുഖമാണോ? → അൽഹംദുലില്ലാഹ്, സുഖമാണ്!',
    ),
    (
      q: 'Min fadlika, bikam haadhaa?',
      a: 'Meaning: Excuse me, how much is this? Useful in every Gulf shop.',
      mlQ: 'مِنْ فَضْلِكَ، بِكَمْ هٰذَا؟ (Min fadlika, bikam haadha?)',
      mlA: 'ദയവായി, ഇതിന് എത്ര വിലയാണ്?',
    ),
    (
      q: 'Ureedu maaan baaridan min fadlika.',
      a: 'Meaning: I want cold water, please.',
      mlQ: 'أُرِيدُ مَاءً بَارِدًا مِنْ فَضْلِكَ (Ureedu maa\'an baaridan)',
      mlA: 'എനിക്ക് തണുത്ത വെള്ളം വേണം, ദയവായി.',
    ),
    (
      q: 'Ayna al-matar min fadlika?',
      a: 'Meaning: Where is the airport, please?',
      mlQ: 'أَيْنَ المَطَارُ مِنْ فَضْلِكَ؟ (Ayna al-matar?)',
      mlA: 'എയർപോർട്ട് എവിടെയാണ്?',
    ),
  ];

  static const List<({String q, String a, String mlQ, String mlA})> _qaList = [
    (
      q: 'Question 1: Keralathile ettavum neelam koodiya nadhi ethaanu?',
      a: 'Answer: Periyar. Ithinu 244 kilometer neelam undu.',
      mlQ: 'കേരളത്തിലെ ഏറ്റവും നീളം കൂടിയ നദി ഏതാണ്?',
      mlA: 'പെരിയാർ (244 കി.മീ)',
    ),
    (
      q: 'Question 2: Indian Constitution-te Hridhayavum Aathmaavum ennu Dr B R Ambedkar visheshippicha Article ethaanu?',
      a: 'Answer: Article 32. Right to Constitutional Remedies aanithu.',
      mlQ: 'ഭരണഘടനയുടെ ഹൃദയവും ആത്മാവും എന്ന് അംബേദ്കർ വിശേഷിപ്പിച്ച അനുച്ഛേദം?',
      mlA: 'Article 32',
    ),
    (
      q: 'Question 3: Keralathile aadyathe Chief Minister aarayirunnu?',
      a: 'Answer: E M S Namboodiripad. 1957 April 5-naanu adhikaram ettathu.',
      mlQ: 'കേരളത്തിലെ ആദ്യത്തെ മുഖ്യമന്ത്രി ആരായിരുന്നു?',
      mlA: 'ഇ.എം.എസ്. നമ്പൂതിരിപ്പാട് (1957)',
    ),
    (
      q: 'Question 4: Sadhu Jana Paripalana Sangham sthapichathu aaraanu?',
      a: 'Answer: Ayyankali. 1907-ilaanu sthapichathu.',
      mlQ: 'സാധുജന പരിപാലന സംഘം സ്ഥാപിച്ചത് ആരാണ്?',
      mlA: 'അയ്യങ്കാളി (1907)',
    ),
    (
      q: 'Question 5: Temple Entry Proclamation, athava Kshethrapraveshana Vilambaram nadanna varsham ethaanu?',
      a: 'Answer: 1936 November 12. Sree Chithira Thirunal maharajavaanu purappeduvichathu.',
      mlQ: 'ക്ഷേത്രപ്രവേശന വിളംബരം പുറപ്പെടുവിച്ച വർഷം?',
      mlA: '1936 നവംബർ 12',
    ),
    (
      q: 'Question 6: Votavakaasha praayam 21-il ninnu 18 aakki kuracha Constitutional Amendment ethaanu?',
      a: 'Answer: 61st Amendment, 1988.',
      mlQ: 'വോട്ടവകാശ പ്രായം 21-ൽ നിന്ന് 18 ആക്കിയ ഭേദഗതി?',
      mlA: '61-ാം ഭേദഗതി (1988)',
    ),
    (
      q: 'Question 7: Dakshina Ganga ennu ariyappedunna nadhi ethaanu?',
      a: 'Answer: Godavari nadhi.',
      mlQ: 'ദക്ഷിണ ഗംഗ എന്നറിയപ്പെടുന്ന നദി?',
      mlA: 'ഗോദാവരി',
    ),
    (
      q: 'Question 8: Scurvy rogam undaakunnathu ethu vitamin-te kuravu kondanu?',
      a: 'Answer: Vitamin C, athava Ascorbic Acid.',
      mlQ: 'സ്കർവി രോഗത്തിന് കാരണമാകുന്ന വിറ്റാമിൻ കുറവ്?',
      mlA: 'വിറ്റാമിൻ C',
    ),
  ];

  @override
  void dispose() {
    _sessionToken++;
    try {
      _tts?.stop();
    } catch (_) {}
    super.dispose();
  }

  Future<FlutterTts> _ensureTts() async {
    final tts = _tts ??= FlutterTts();
    final isMobile = !kIsWeb && (Platform.isAndroid || Platform.isIOS);
    try {
      if (isMobile) {
        await tts.setLanguage('en-IN');
        await tts.awaitSpeakCompletion(true);
      }
      await tts.setSpeechRate(_rate);
    } catch (_) {}
    return tts;
  }

  Future<void> _speakSafe(FlutterTts tts, String text) async {
    final isMobile = !kIsWeb && (Platform.isAndroid || Platform.isIOS);
    try {
      if (isMobile) {
        await tts.setLanguage('en-IN');
      }
      await tts.setSpeechRate(_rate);
      await tts.speak(text);
      if (!isMobile) {
        // On Windows/Desktop, avoid awaitSpeakCompletion(true) native COM crash;
        // wait proportionally to text length & speech rate instead.
        final words = text.split(RegExp(r'\s+')).length;
        final ms = ((words * 340) / (_rate / 0.42)).round().clamp(1800, 9000);
        await Future.delayed(Duration(milliseconds: ms));
      }
    } catch (_) {}
  }

  Future<void> _startLoop() async {
    final token = ++_sessionToken;
    try {
      await PocketAudioLearningService.instance.stop();
    } catch (_) {}
    final tts = await _ensureTts();
    if (!mounted || token != _sessionToken) return;
    setState(() => _isPlaying = true);
    while (mounted && _isPlaying && token == _sessionToken) {
      final list = _activeQaList;
      final item = list[_idx % list.length];
      if (mounted) {
        setState(() {
          _isThinkingPause = false;
          _showAnswerText = false;
        });
      }
      await _speakSafe(tts, item.q);

      if (!mounted || !_isPlaying || token != _sessionToken) break;
      setState(() => _isThinkingPause = true);
      await Future.delayed(const Duration(milliseconds: 2400));

      if (!mounted || !_isPlaying || token != _sessionToken) break;
      setState(() {
        _isThinkingPause = false;
        _showAnswerText = true;
      });
      await _speakSafe(tts, item.a);

      if (!mounted || !_isPlaying || token != _sessionToken) break;
      await Future.delayed(const Duration(milliseconds: 900));
      if (!mounted || !_isPlaying || token != _sessionToken) break;
      setState(() => _idx = (_idx + 1) % _activeQaList.length);
    }
  }

  Future<void> _stopLoop() async {
    _sessionToken++;
    try {
      await _tts?.stop();
    } catch (_) {}
    if (mounted) {
      setState(() {
        _isPlaying = false;
        _isThinkingPause = false;
      });
    }
  }

  Future<void> _setRate(double r) async {
    setState(() => _rate = r);
    try {
      await _tts?.setSpeechRate(r);
    } catch (_) {}
  }

  @override
  Widget build(BuildContext context) {
    final list = _activeQaList;
    final item = list[_idx % list.length];
    final headerTitle = widget.trackMode == 'german'
        ? 'German Slow Audio (${_idx + 1}/${list.length})'
        : (widget.trackMode == 'arabic'
            ? 'Gulf Aranglish Audio (${_idx + 1}/${list.length})'
            : 'PSC Manglish Q&A Audio (${_idx + 1}/${list.length})');
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A2E22), Color(0xFF101914)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFF1DB954).withValues(alpha: 0.65),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              const Icon(Icons.podcasts_rounded,
                  color: Color(0xFF1DB954), size: 20),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  headerTitle,
                  style: GoogleFonts.outfit(
                    color: const Color(0xFF1DB954),
                    fontWeight: FontWeight.w900,
                    fontSize: 13,
                  ),
                ),
              ),
              for (final (label, val) in [
                ('0.75x', 0.34),
                ('1x', 0.42),
                ('1.25x', 0.54),
              ])
                GestureDetector(
                  onTap: () => _setRate(val),
                  child: Container(
                    margin: const EdgeInsets.only(left: 4),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                    decoration: BoxDecoration(
                      color: (_rate - val).abs() < 0.02
                          ? const Color(0xFF1DB954)
                          : Colors.white12,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      label,
                      style: GoogleFonts.outfit(
                        color: (_rate - val).abs() < 0.02
                            ? Colors.black
                            : Colors.white70,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          if (widget.trackMode == 'psc') ...[
            const SizedBox(height: 8),
            Row(
              children: [
                for (final (lbl, isEng) in [
                  ('Manglish (Default)', false),
                  ('English', true),
                ])
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _useEnglishPsc = isEng;
                        _idx = 0;
                        _showAnswerText = false;
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(right: 6),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: _useEnglishPsc == isEng
                            ? const Color(0xFF1DB954)
                            : Colors.white12,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        lbl,
                        style: GoogleFonts.outfit(
                          color: _useEnglishPsc == isEng
                              ? Colors.black
                              : Colors.white70,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ],
          const SizedBox(height: 10),
          Text(
            item.mlQ,
            style: GoogleFonts.notoSansMalayalam(
              color: Colors.white,
              fontSize: 14,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            item.q,
            style: GoogleFonts.inter(color: Colors.white60, fontSize: 11.5),
          ),
          if (_isThinkingPause) ...[
            const SizedBox(height: 8),
            Text(
              '⏳ Think... (Answer coming next)',
              style: GoogleFonts.outfit(
                  color: const Color(0xFFFBBF24),
                  fontSize: 12,
                  fontWeight: FontWeight.w700),
            ),
          ] else if (_showAnswerText || !_isPlaying) ...[
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
              decoration: BoxDecoration(
                color: const Color(0xFF064E3B).withValues(alpha: 0.6),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '✅ ${item.mlA}',
                style: GoogleFonts.notoSansMalayalam(
                    color: const Color(0xFFA7F3D0),
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700),
              ),
            ),
          ],
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {
                  final wasPlaying = _isPlaying;
                  _stopLoop();
                  setState(() {
                    _idx = (_idx - 1 + list.length) % list.length;
                    _showAnswerText = false;
                  });
                  if (wasPlaying) _startLoop();
                },
                icon: const Icon(Icons.skip_previous_rounded,
                    color: Colors.white),
              ),
              const SizedBox(width: 8),
              ElevatedButton.icon(
                onPressed: _isPlaying ? _stopLoop : _startLoop,
                icon: Icon(
                    _isPlaying ? Icons.stop_rounded : Icons.play_arrow_rounded),
                label: Text(_isPlaying
                    ? 'Stop'
                    : (widget.trackMode == 'german'
                        ? 'Play German Audio'
                        : (widget.trackMode == 'arabic'
                            ? 'Play Aranglish Audio'
                            : 'Play Manglish Q&A'))),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1DB954),
                  foregroundColor: Colors.black,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20)),
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: () {
                  final wasPlaying = _isPlaying;
                  _stopLoop();
                  setState(() {
                    _idx = (_idx + 1) % list.length;
                    _showAnswerText = false;
                  });
                  if (wasPlaying) _startLoop();
                },
                icon: const Icon(Icons.skip_next_rounded, color: Colors.white),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
