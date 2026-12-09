/// 🏆 Kerala PSC 90-Day Master Track Curriculum Data
/// Covers LDC, LGS, Degree Level, Police & Secretariat Syllabus across 90 Days
/// with zero-duplicate daily combinations and curated historical/landmark visuals.
import 'package:pocket_mates_app/custom_code/services/pocket_psc_exam_catalog.dart';
import 'psc_days2_to_15_unique_data.dart';
import 'psc_days16_to_30_unique_data.dart';
import 'psc_days31_to_60_unique_data.dart';
import 'psc_days61_to_90_unique_data.dart';

enum PscStepMode {
  conceptStory, // Steps 1–3: Visual Story Card + Image + Audio
  factMatcher, // Steps 4–6: 4-Pair Year / Founder / Event Matcher
  wordBankBuilder, // Steps 7–9: Editorial Fact Card + 4-Tile Word Bank
  statementFixer, // Steps 10–12: "ഏതാണ് തെറ്റ്?" PSC Statement Trap
  mathsSprint, // Steps 13–15: Maths & Reasoning 30s Shortcut Sprint
  pyqAudio, // Steps 16–18: PYQ Rapid Fire + Audio Revision
  citadelAttack, // Step 19: Flame Boss Citadel Attack
  omrGate, // Step 20: Daily OMR Gate Exam
  malayalamDaily, // Step 1: Mandatory Daily Malayalam
  englishDaily, // Step 2: Mandatory Daily PSC English
}

class PscFactItem {
  final String title;
  final String factMl;
  final String prompt;
  final String answer;
  final List<String> options;
  final String tipMl;
  final String? imageUrl;

  const PscFactItem({
    required this.title,
    required this.factMl,
    required this.prompt,
    required this.answer,
    required this.options,
    required this.tipMl,
    this.imageUrl,
  });
}

class PscMatchPair {
  final String left;
  final String right;

  const PscMatchPair(this.left, this.right);
}

class Psc90DayCurriculumData {
  static String getDayTitle(int day) {
    return PocketPscExamCatalog.getDayTitleForExam(
      day,
      PocketPscExamCatalog.currentExam,
    );
  }

  static List<PscFactItem> getItemsForStep(int day, PscStepMode mode) {
    final d = day.clamp(1, 90);
    final exam = PocketPscExamCatalog.currentExam;
    final tailored = PocketPscExamCatalog.getExamTailoredFacts(exam);
    final dedicated = PscDays2To15UniqueData.getItemsForDay(d, mode) ??
        PscDays16To30UniqueData.getItemsForDay(d, mode) ??
        PscDays31To60UniqueData.getItemsForDay(d, mode) ??
        PscDays61To90UniqueData.getItemsForDay(d, mode);
    if (dedicated != null && dedicated.isNotEmpty) {
      if (tailored.isNotEmpty &&
          (mode == PscStepMode.conceptStory ||
              mode == PscStepMode.pyqAudio ||
              mode == PscStepMode.omrGate)) {
        return [tailored[d % tailored.length], ...dedicated];
      }
      return dedicated;
    }
    List<PscFactItem> base;
    switch (mode) {
      case PscStepMode.conceptStory:
        base = _pickUniquePair(d, _storyPoolA, _storyPoolB);
        break;
      case PscStepMode.wordBankBuilder:
        base = _pickUniquePair(d, _builderPoolA, _builderPoolB);
        break;
      case PscStepMode.statementFixer:
        base = _pickUniquePair(d, _statementPoolA, _statementPoolB);
        break;
      case PscStepMode.mathsSprint:
        base = _pickUniqueBatch(d, _mathsPoolA, _mathsPoolB, count: 12);
        break;
      case PscStepMode.pyqAudio:
      case PscStepMode.citadelAttack:
      case PscStepMode.omrGate:
        base = _pickUniqueTriple(d, _pyqPoolA, _pyqPoolB, _storyPoolA);
        break;
      case PscStepMode.factMatcher:
        base = _pickUniquePair(d, _storyPoolA, _storyPoolB);
        break;
      case PscStepMode.malayalamDaily:
        base = _pickUniqueBatch(d, _malayalamPool, _malayalamPoolB, count: 12);
        break;
      case PscStepMode.englishDaily:
        base = _pickUniqueBatch(d, _englishPool, _englishPoolB, count: 12);
        break;
    }
    if (tailored.isNotEmpty &&
        (mode == PscStepMode.conceptStory ||
            mode == PscStepMode.pyqAudio ||
            mode == PscStepMode.omrGate)) {
      return [tailored[d % tailored.length], ...base.skip(1)];
    }
    return base;
  }

  static List<PscMatchPair> getMatchPairs(int day) {
    final d = day.clamp(1, 90);
    final cat = PocketPscExamCatalog.currentExam.category;
    if (cat == 'Teaching') {
      return const [
        PscMatchPair('Piaget', 'Cognitive Stages'),
        PscMatchPair('Vygotsky', 'ZPD & Scaffolding'),
        PscMatchPair('Kohlberg', 'Moral Development'),
        PscMatchPair('Bloom', 'Taxonomy Domains'),
      ];
    }
    if (cat == 'Driver') {
      return const [
        PscMatchPair('Mandatory Sign', 'Circle (വൃത്തം)'),
        PscMatchPair('Cautionary Sign', 'Triangle (ത്രികോണം)'),
        PscMatchPair('Informatory Sign', 'Rectangle (ചതുരം)'),
        PscMatchPair('MV Act', '1988 (Amended 2019)'),
      ];
    }
    if (cat == 'SSC & RRB') {
      return const [
        PscMatchPair('Southern Railway', 'Chennai HQ'),
        PscMatchPair('km/hr → m/s', 'Multiply by 5/18'),
        PscMatchPair('First Indian Train', '1853 Apr 16'),
        PscMatchPair('m/s → km/hr', 'Multiply by 18/5'),
      ];
    }
    if (cat == 'Kerala Bank') {
      return const [
        PscMatchPair('Co-op Act', '1969'),
        PscMatchPair('Kerala Bank', '2019 Nov 29'),
        PscMatchPair('Father of Co-op', 'Robert Owen'),
        PscMatchPair('RBI Founded', '1935 Apr 1'),
      ];
    }
    if (cat == 'Devaswom') {
      return const [
        PscMatchPair('Travancore Board', 'Nanthancode, TVM'),
        PscMatchPair('Cochin Board', 'Thrissur'),
        PscMatchPair('Malabar Board', 'Kozhikode'),
        PscMatchPair('Koodalmanikyam', 'Irinjalakuda'),
      ];
    }
    final dedicatedPairs = PscDays2To15UniqueData.getMatchPairsForDay(d) ??
        PscDays16To30UniqueData.getMatchPairsForDay(d) ??
        PscDays31To60UniqueData.getMatchPairsForDay(d) ??
        PscDays61To90UniqueData.getMatchPairsForDay(d);
    if (dedicatedPairs != null && dedicatedPairs.isNotEmpty) {
      return dedicatedPairs;
    }
    final start = ((d - 1) * 3) % _matchPool.length;
    return List.generate(4, (i) => _matchPool[(start + i) % _matchPool.length]);
  }

  static List<PscFactItem> _pickUniqueBatch(
    int day,
    List<PscFactItem> poolA,
    List<PscFactItem> poolB, {
    int count = 12,
  }) {
    final combined = <PscFactItem>[];
    final maxLen = poolA.length > poolB.length ? poolA.length : poolB.length;
    for (int i = 0; i < maxLen; i++) {
      if (i < poolA.length) combined.add(poolA[(day - 1 + i) % poolA.length]);
      if (i < poolB.length) combined.add(poolB[(day - 1 + i) % poolB.length]);
    }
    return combined.take(count).toList();
  }

  static List<PscFactItem> _pickUniquePair(
      int day, List<PscFactItem> a, List<PscFactItem> b) {
    final iA = (day - 1) % a.length;
    final iB = ((day - 1) + ((day - 1) ~/ a.length)) % b.length;
    return [a[iA], b[iB]];
  }

  static List<PscFactItem> _pickUniqueTriple(
      int day, List<PscFactItem> a, List<PscFactItem> b, List<PscFactItem> c) {
    final iA = (day - 1) % a.length;
    final iB = ((day - 1) + ((day - 1) ~/ a.length)) % b.length;
    final iC = ((day - 1) * 2) % c.length;
    return [a[iA], b[iB], c[iC]];
  }

  static const List<PscFactItem> _malayalamPool = [
    PscFactItem(
      title: 'മലയാളം • സന്ധി (Sandhi)',
      factMl: 'രണ്ട് വർണ്ണങ്ങൾ ചേരുമ്പോൾ ആദ്യ വർണ്ണത്തിന് മാറ്റം വരാതെ ലോപിക്കുന്നത് ലോപസന്ധി (ഉദാ: കണ്ടു + ഇല്ല = കണ്ടില്ല).',
      prompt: '"നിൽക്കുന്നു + ഇല്ല = നിൽക്കുന്നില്ല" — ഏത് സന്ധി?',
      answer: 'ലോപസന്ധി',
      options: ['ലോപസന്ധി', 'ആഗമസന്ധി', 'ആദേശസന്ധി'],
      tipMl: 'ഉകാരം ലോപിച്ചതിനാൽ ലോപസന്ധി.',
    ),
    PscFactItem(
      title: 'മലയാളം • സമാസം (Samasam)',
      factMl: 'വിശേഷണവും വിശേഷ്യവും ചേർന്നുണ്ടാകുന്ന സമാസമാണ് കർമ്മധാരയൻ (ഉദാ: വെൺമുകിൽ = വെളുത്ത മുകിൽ).',
      prompt: '"ചെന്താമര" ഏത് സമാസത്തിന് ഉദാഹരണമാണ്?',
      answer: 'കർമ്മധാരയൻ',
      options: ['കർമ്മധാരയൻ', 'ദ്വന്ദ്വസമാസം', 'ബഹുവ്രീഹി'],
      tipMl: 'ചുവന്ന താമര → വിശേഷണ-വിശേഷ്യ ബന്ധം.',
    ),
    PscFactItem(
      title: 'മലയാളം • പര്യായപദങ്ങൾ',
      factMl: '"അംബുജം", "പങ്കജം", "നളിനം", "രാജീവം" എന്നിവയെല്ലാം താമരയുടെ പര്യായപദങ്ങളാണ്.',
      prompt: 'താഴെപ്പറയുന്നവയിൽ "സൂര്യൻ" എന്നതിന്റെ പര്യായം ഏത്?',
      answer: 'ദിവാകരൻ',
      options: ['ദിവാകരൻ', 'നിശാകരൻ', 'പയോദം'],
      tipMl: 'നിശാകരൻ = ചന്ദ്രൻ, പയോദം = മേഘം.',
    ),
    PscFactItem(
      title: 'മലയാളം • കൃതിയും കർത്താവും',
      factMl: '"നളിനി", "ലീല", "കരുണ", "ചണ്ഡാലഭിക്ഷുകി" എന്നിവ കുമാരനാശാന്റെ പ്രശസ്ത ഖണ്ഡകാവ്യങ്ങളാണ്.',
      prompt: '"കൃഷ്ണഗാഥ" രചിച്ചതാര്?',
      answer: 'ചെറുശ്ശേരി',
      options: ['ചെറുശ്ശേരി', 'എഴുത്തച്ഛൻ', 'കുഞ്ചൻ നമ്പ്യാർ'],
      tipMl: 'പ്രാചീന കവിത്രയം: ചെറുശ്ശേരി, എഴുത്തച്ഛൻ, കുഞ്ചൻ നമ്പ്യാർ.',
    ),
    PscFactItem(
      title: 'മലയാളം • പിരിച്ചെഴുത്ത് (PYQ)',
      factMl: 'രണ്ട് പദങ്ങൾ വേർതിരിക്കുമ്പോൾ അർത്ഥം നഷ്ടപ്പെടാതെ പിരിച്ചെഴുതണം: തണ്ണീർ = തൺ + നീർ, വെണ്ണീർ = വെൺ + നീർ.',
      prompt: '"തണ്ണീർ" പിരിച്ചെഴുതിയാൽ?',
      answer: 'തൺ + നീർ',
      options: ['തൺ + നീർ', 'തണ് + ഈർ', 'തൻ + നീർ'],
      tipMl: 'PSC LDC ആവർത്തിച്ച ചോദ്യം.',
    ),
    PscFactItem(
      title: 'മലയാളം • ഒറ്റപ്പദം (PYQ)',
      factMl: 'യാതൊന്നുമില്ലാത്തവൻ = അകിഞ്ചനൻ; അറിയപ്പെടാത്തവൻ = അജ്ഞാതൻ; ഇളക്കമില്ലാത്തത് = അചലം.',
      prompt: '"അറിയാൻ ആഗ്രഹമുള്ളവൻ" — ഒറ്റപ്പദം ഏത്?',
      answer: 'ജിജ്ഞാസു',
      options: ['ജിജ്ഞാസു', 'മുക്ഷു', 'ശുശ്രൂഷു'],
      tipMl: 'മോക്ഷം ആഗ്രഹിക്കുന്നവൻ = മുമുക്ഷു.',
    ),
    PscFactItem(
      title: 'മലയാളം • പ്രയോഗം (കർത്തരി / കർമ്മണി)',
      factMl: '"രാമൻ രാവണനെ വധിച്ചു" (കർത്തരി പ്രയോഗം). "രാവണൻ രാമനാൽ വധിക്കപ്പെട്ടു" (കർമ്മണി പ്രയോഗം).',
      prompt: '"അധ്യാപകനാൽ പാഠം പഠിപ്പിക്കപ്പെട്ടു" — ഏത് പ്രയോഗം?',
      answer: 'കർമ്മണി പ്രയോഗം',
      options: ['കർമ്മണി പ്രയോഗം', 'കർത്തരി പ്രയോഗം', 'ഭാവിപ്രയോഗം'],
      tipMl: '"ആൽ" പ്രത്യയവും "പെട്ടു" ക്രിയയും കർമ്മണി പ്രയോഗമാണ്.',
    ),
    PscFactItem(
      title: 'മലയാളം • വിപരീതപദം (PYQ)',
      factMl: 'ആർദ്രം × ശുഷ്കം; ആദരം × അനാദരം; ഉപകാരം × അപകാരം; അഭ്യുദയം × പതനം.',
      prompt: '"ഉപകാരം" എന്നതിന്റെ വിപരീതപദം ഏത്?',
      answer: 'അപകാരം',
      options: ['അപകാരം', 'നിരുപകാരം', 'അനുപകാരം'],
      tipMl: 'PSC 10th Prelims സ്ഥിരം ചോദ്യം.',
    ),
    PscFactItem(
      title: 'മലയാളം • നാനാർത്ഥം (PYQ)',
      factMl: '"ഹരി" = വിഷ്ണു, സിംഹം, കുരങ്ങ്, സൂര്യൻ. "അങ്കം" = യുദ്ധം, നാടകഭാഗം, അടയാളം.',
      prompt: '"കര" എന്ന വാക്കിന്റെ നാനാർത്ഥങ്ങളിൽ ഉൾപ്പെടാത്തത്?',
      answer: 'ആകാശം',
      options: ['ആകാശം', 'നികുതി', 'തീരം'],
      tipMl: 'കര = നികുതി, തീരം, കൈ.',
    ),
    PscFactItem(
      title: 'മലയാളം • തത്സമവും തദ്ഭവവും',
      factMl: 'സംസ്കൃതത്തിൽ നിന്ന് മാറ്റമില്ലാതെ വന്നവ തത്സമം (രാജാവ്, ലത). മാറ്റത്തോടെ വന്നവ തദ്ഭവം (കന്നം < കർണ്ണം, തേവർ < ദേവർ).',
      prompt: '"രാത്രി" എന്നതിന്റെ തദ്ഭവരൂപം ഏത്?',
      answer: 'രാ',
      options: ['രാ', 'രാവ്', 'നിശ'],
      tipMl: 'രാത്രി (തത്സമം) → രാ (തദ്ഭവം).',
    ),
    PscFactItem(
      title: 'മലയാളം • തൂലികാനാമങ്ങൾ (PYQ)',
      factMl: 'മാധവിക്കുട്ടി = കമലാ സുരയ്യ; സഞ്ജയൻ = എം.ആർ. നായർ; ഉറൂബ് = പി.സി. കുട്ടികൃഷ്ണൻ; വി.കെ.എൻ. = വി.കെ. നാരായണൻകുട്ടി.',
      prompt: '"കേരള പാണിനി" എന്നറിയപ്പെടുന്നതാര്?',
      answer: 'എ.ആർ. രാജരാജവർമ്മ',
      options: ['എ.ആർ. രാജരാജവർമ്മ', 'കേരളവർമ്മ വലിയകോയിത്തമ്പുരാൻ', 'ഉള്ളൂർ'],
      tipMl: 'കേരള കാളിദാസൻ = കേരളവർമ്മ വലിയകോയിത്തമ്പുരാൻ.',
    ),
  ];

  static const List<PscFactItem> _malayalamPoolB = [
    PscFactItem(
      title: 'മലയാളം • വിഭക്തി (Vibhakthi)',
      factMl: 'നിർദ്ദേശിക, പ്രതിഗ്രാഹിക, സംയോജിക, ഉദ്ദേശിക, പ്രയോജിക, സംബന്ധിക, ആധാരിക എന്നിവയാണ് 7 വിഭക്തികൾ.',
      prompt: '"രാമന്റെ വീട്" — ഇതിലെ വിഭക്തി ഏത്?',
      answer: 'സംബന്ധിക',
      options: ['സംബന്ധിക', 'പ്രതിഗ്രാഹിക', 'ആധാരിക'],
      tipMl: '"ഉടെ / ന്റെ" പ്രത്യയം സംബന്ധികാ വിഭക്തിയാണ്.',
    ),
    PscFactItem(
      title: 'മലയാളം • ശൈലികൾ (Idioms)',
      factMl: '"കുമ്പിടുക" = വണങ്ങുക; "കൈമലർത്തുക" = നിസ്സഹായത പ്രകടിപ്പിക്കുക; "അക്കരപ്പച്ച" = ദൂരെയുള്ളതിനോടുള്ള ഭ്രമം.',
      prompt: '"വെള്ളത്തിൽ വരച്ച വര പോലെ" എന്ന ശൈലിയുടെ അർത്ഥം?',
      answer: 'സ്ഥിരതയില്ലാത്തത്',
      options: ['സ്ഥിരതയില്ലാത്തത്', 'വളരെ ശക്തമായത്', 'അതിവേഗത്തിൽ'],
      tipMl: 'ക്ഷണികവും നിലനിൽക്കാത്തതുമായ കാര്യത്തെ സൂചിപ്പിക്കുന്നു.',
    ),
    PscFactItem(
      title: 'മലയാളം • ശരിയായ പദം',
      factMl: 'PSC പരീക്ഷകളിൽ അക്ഷരശുദ്ധി സ്ഥിരം ചോദ്യമാണ്: ഉദാഹരണം — അനുഗ്രഹീതൻ, അഭ്യർത്ഥന, നൈരാശ്യം.',
      prompt: 'താഴെപ്പറയുന്നവയിൽ ശരിയായ പദം ഏത്?',
      answer: 'അനുഗ്രഹീതൻ',
      options: ['അനുഗ്രഹീതൻ', 'അനുഗ്രഹിതൻ', 'അനൂഗ്രഹീതൻ'],
      tipMl: '"ഗൃ" അല്ല "ഗ്ര", "ഹീ" ദീർഘമാണ്.',
    ),
    PscFactItem(
      title: 'മലയാളം • പഴഞ്ചൊല്ലും ജ്ഞാനപീഠവും',
      factMl: 'ആദ്യ ജ്ഞാനപീഠ ജേതാവ് ജി. ശങ്കരക്കുറുപ്പ് (ഓടക്കുഴൽ - 1965). പിന്നീട് തകഴി, എസ്.കെ. പൊറ്റെക്കാട്ട്, എം.ടി., ഒ.എൻ.വി., അക്കിത്തം.',
      prompt: 'മലയാളത്തിലെ ആദ്യ ജ്ഞാനപീഠ ജേതാവ് ആര്?',
      answer: 'ജി. ശങ്കരക്കുറുപ്പ്',
      options: ['ജി. ശങ്കരക്കുറുപ്പ്', 'തകഴി ശിവശങ്കരപ്പിള്ള', 'എം.ടി. വാസുദേവൻ നായർ'],
      tipMl: 'കൃതി: ഓടക്കുഴൽ (1965).',
    ),
    PscFactItem(
      title: 'മലയാളം • ആഗമസന്ധി (PYQ)',
      factMl: 'രണ്ട് സ്വരങ്ങൾ ചേരുമ്പോൾ ഇടയിൽ പുതിയൊരു വ്യഞ്ജനം (യ, വ) വന്നുചേരുന്നത് ആഗമസന്ധി (തിരു + ഓണം = തിരുവോണം).',
      prompt: '"മഴ + ഇല്ല = മഴയില്ല" — ഏത് സന്ധി?',
      answer: 'ആഗമസന്ധി',
      options: ['ആഗമസന്ധി', 'ലോപസന്ധി', 'ദ്വിത്വസന്ധി'],
      tipMl: 'ഇടയിൽ "യ" വന്നുചേർന്നതിനാൽ ആഗമസന്ധി.',
    ),
    PscFactItem(
      title: 'മലയാളം • ബഹുവ്രീഹി സമാസം (PYQ)',
      factMl: 'പൂർവ്വ-ഉത്തര പദങ്ങൾക്ക് പ്രാധാന്യമില്ലാതെ മറ്റൊരു പദത്തിന് പ്രാധാന്യം വരുന്നതാണ് ബഹുവ്രീഹി (ചക്രപാണി = വിഷ്ണു).',
      prompt: '"പീതാംബരൻ" (മഞ്ഞ വസ്ത്രം ധരിച്ചവൻ) ഏത് സമാസം?',
      answer: 'ബഹുവ്രീഹി',
      options: ['ബഹുവ്രീഹി', 'തത്പുരുഷൻ', 'ദ്വന്ദ്വൻ'],
      tipMl: 'മൂന്നാമതൊരാളെ (ശ്രീകൃഷ്ണനെ) സൂചിപ്പിക്കുന്നു.',
    ),
    PscFactItem(
      title: 'മലയാളം • വചനവും ലിംഗവും (PYQ)',
      factMl: 'പൂജക ബഹുവചനം: "അവർ", "അദ്ദേഹം", "ഗുരുക്കൾ", "തമ്പുരാക്കൾ". നപുംസകലിംഗം: മരം, കല്ല്, പുസ്തകം.',
      prompt: 'താഴെപ്പറയുന്നവയിൽ പൂജക ബഹുവചനത്തിന് ഉദാഹരണം ഏത്?',
      answer: 'ഗുരുക്കൾ',
      options: ['ഗുരുക്കൾ', 'കുട്ടികൾ', 'മരങ്ങൾ'],
      tipMl: 'ബഹുമാനസൂചകമായി ഉപയോഗിക്കുന്നത് പൂജക ബഹുവചനം.',
    ),
    PscFactItem(
      title: 'മലയാളം • തർജ്ജമ (Translation PYQ)',
      factMl: 'PSC-യിൽ ഇംഗ്ലീഷ് പഴഞ്ചൊല്ലുകളുടെ മലയാള തർജ്ജമ ചോദിക്കാറുണ്ട്: "A rolling stone gathers no moss" = ഉരുളുന്ന കല്ലിൽ പായൽ പിടിക്കില്ല.',
      prompt: '"Make hay while the sun shines" — ശരിയായ മലയാള അർത്ഥം?',
      answer: 'കാറ്റുള്ളപ്പോൾ തൂറ്റുക',
      options: ['കാറ്റുള്ളപ്പോൾ തൂറ്റുക', 'അധികമായാൽ അമൃതും വിഷം', 'മിന്നുന്നതെല്ലാം പൊന്നല്ല'],
      tipMl: 'LDC പരീക്ഷയിൽ ആവർത്തിച്ച ചോദ്യം.',
    ),
    PscFactItem(
      title: 'മലയാളം • ഭാഷാപിതാവും പ്രസ്ഥാനങ്ങളും',
      factMl: 'ആധുനിക മലയാള ഭാഷയുടെ പിതാവ് തുഞ്ചത്ത് രാമാനുജൻ എഴുത്തച്ഛൻ. കിളിപ്പാട്ട് പ്രസ്ഥാനത്തിന്റെ ഉപജ്ഞാതാവും എഴുത്തച്ഛനാണ്.',
      prompt: 'തുള്ളൽ പ്രസ്ഥാനത്തിന്റെ ഉപജ്ഞാതാവ് ആര്?',
      answer: 'കുഞ്ചൻ നമ്പ്യാർ',
      options: ['കുഞ്ചൻ നമ്പ്യാർ', 'എഴുത്തച്ഛൻ', 'ഉണ്ണായി വാര്യർ'],
      tipMl: 'ഓട്ടൻ, ശീതങ്കൻ, പറയൻ തുള്ളലുകൾ.',
    ),
    PscFactItem(
      title: 'മലയാളം • ആദ്യ നോവലും ചെറുകഥയും',
      factMl: 'ആദ്യ ലക്ഷണമൊത്ത നോവൽ: ഇന്ദുലേഖ (ഒ. ചന്തുമേനോൻ, 1889). ആദ്യ ചെറുകഥ: വാസനാവികൃതി (വേങ്ങയിൽ കുഞ്ഞിരാമൻ നായനാർ, 1891).',
      prompt: 'മലയാളത്തിലെ ആദ്യ നോവലായ "കുന്ദലത" രചിച്ചതാര്?',
      answer: 'അപ്പു നെടുങ്ങാടി',
      options: ['അപ്പു നെടുങ്ങാടി', 'ഒ. ചന്തുമേനോൻ', 'സി.വി. രാമൻപിള്ള'],
      tipMl: 'കുന്ദലത (1887), ഇന്ദുലേഖ (1889).',
    ),
    PscFactItem(
      title: 'മലയാളം • ചിഹ്നങ്ങൾ (Punctuation PYQ)',
      factMl: 'അല്പവിരാമം (,), അർദ്ധവിരാമം (;), പൂർണ്ണവിരാമം (.), ഭിത്തിക (:), ആശ്ചര്യചിഹ്നം (!), ചോദ്യചിഹ്നം (?).',
      prompt: '";" എന്ന ചിഹ്നത്തിന്റെ മലയാള പേര് എന്താണ്?',
      answer: 'അർദ്ധവിരാമം',
      options: ['അർദ്ധവിരാമം', 'അല്പവിരാമം', 'ഭിത്തിക'],
      tipMl: 'Semicolon = അർദ്ധവിരാമം, Comma = അല്പവിരാമം.',
    ),
  ];

  static const List<PscFactItem> _englishPool = [
    PscFactItem(
      title: 'PSC English • Question Tag',
      factMl: 'Positive statement takes negative question tag; negative words (seldom, hardly, scarcely, never) take positive tag.',
      prompt: 'He seldom visits us, ____?',
      answer: 'does he',
      options: ['does he', 'doesn\'t he', 'did he'],
      tipMl: '"Seldom" is negative in meaning → positive tag "does he?".',
    ),
    PscFactItem(
      title: 'PSC English • Prepositions',
      factMl: 'Certain verbs take fixed prepositions: abide by, accede to, abstain from, comply with, congratulate on.',
      prompt: 'She congratulated me ____ my success.',
      answer: 'on',
      options: ['on', 'for', 'at'],
      tipMl: 'Always use "congratulate someone ON something".',
    ),
    PscFactItem(
      title: 'PSC English • Concord (Subject-Verb)',
      factMl: 'With "Neither...nor" and "Either...or", the verb agrees with the nearer subject. "Each / Everyone" takes a singular verb.',
      prompt: 'Neither the teacher nor the students ____ present.',
      answer: 'were',
      options: ['were', 'was', 'is'],
      tipMl: 'Nearer subject "students" is plural → "were".',
    ),
    PscFactItem(
      title: 'PSC English • Conditional Clauses',
      factMl: 'Type 3 (Impossible past): If + had + V3, ... would have + V3.',
      prompt: 'If he had studied well, he ____ the exam.',
      answer: 'would have passed',
      options: ['would have passed', 'would pass', 'will pass'],
      tipMl: 'Had + V3 → would have + V3.',
    ),
    PscFactItem(
      title: 'PSC English • Question Tag (Special)',
      factMl: '"I am" → "aren\'t I?"; "Let\'s" → "shall we?"; "Everyone / Somebody" → plural pronoun "they".',
      prompt: 'I am your friend, ____?',
      answer: 'aren\'t I',
      options: ['aren\'t I', 'amn\'t I', 'isn\'t it'],
      tipMl: 'Top repeated Kerala PSC LDC question!',
    ),
    PscFactItem(
      title: 'PSC English • Preposition (Prefer / Junior)',
      factMl: 'Words ending in -ior (senior, junior, superior, inferior, prior) and "prefer" ALWAYS take "to", never "than".',
      prompt: 'I prefer coffee ____ tea.',
      answer: 'to',
      options: ['to', 'than', 'over'],
      tipMl: 'prefer + X + to + Y.',
    ),
    PscFactItem(
      title: 'PSC English • Disease Preposition (PYQ)',
      factMl: 'Die OF a disease (cancer, fever); die FROM a cause (hunger, overwork, wound); die FOR country.',
      prompt: 'He died ____ cholera.',
      answer: 'of',
      options: ['of', 'from', 'by'],
      tipMl: 'Disease → die OF.',
    ),
    PscFactItem(
      title: 'PSC English • Collective Noun Concord',
      factMl: 'Bread and butter / Slow and steady / Rice and curry expressing ONE idea takes a SINGULAR verb.',
      prompt: 'Bread and butter ____ his only food.',
      answer: 'is',
      options: ['is', 'are', 'were'],
      tipMl: 'Single breakfast unit → singular verb "is".',
    ),
    PscFactItem(
      title: 'PSC English • Reported Speech (PYQ)',
      factMl: 'Universal truths do NOT change tense in indirect speech. Questions use "asked if/whether" without "that".',
      prompt: 'He said, "The earth moves round the sun." He said that the earth ____ round the sun.',
      answer: 'moves',
      options: ['moves', 'moved', 'had moved'],
      tipMl: 'Universal truth stays in Simple Present!',
    ),
    PscFactItem(
      title: 'PSC English • Degrees of Comparison',
      factMl: '"One of the + superlative + PLURAL noun". Example: One of the tallest boys.',
      prompt: 'Ashoka was one of the ____ kings of India.',
      answer: 'greatest',
      options: ['greatest', 'greater', 'great'],
      tipMl: '"One of the" always takes Superlative.',
    ),
    PscFactItem(
      title: 'PSC English • Relative Pronoun (PYQ)',
      factMl: 'Use "who" for people (subject), "whom" (object), "whose" (possession), "which/that" for things.',
      prompt: 'This is the boy ____ won the first prize.',
      answer: 'who',
      options: ['who', 'which', 'whom'],
      tipMl: 'Subject person → "who".',
    ),
  ];

  static const List<PscFactItem> _englishPoolB = [
    PscFactItem(
      title: 'PSC English • Active & Passive Voice',
      factMl: 'Simple Past Passive uses "was/were + V3". Example: "He wrote a letter" → "A letter was written by him."',
      prompt: 'Passive of "They built this bridge": This bridge ____ by them.',
      answer: 'was built',
      options: ['was built', 'is built', 'has built'],
      tipMl: '"built" is Simple Past → "was built".',
    ),
    PscFactItem(
      title: 'PSC English • Phrasal Verbs',
      factMl: 'Put off = postpone; Call off = cancel; Put out = extinguish; Look after = take care of.',
      prompt: 'The match was ____ due to heavy rain.',
      answer: 'called off',
      options: ['called off', 'called on', 'put on'],
      tipMl: '"Call off" means cancel.',
    ),
    PscFactItem(
      title: 'PSC English • Articles (A, An, The)',
      factMl: '"An" is used before vowel sounds (an honest man, an hour, an MLA). "A" before consonant sounds (a university, a European).',
      prompt: 'He is ____ university professor.',
      answer: 'a',
      options: ['a', 'an', 'the'],
      tipMl: '"University" starts with a /juː/ consonant sound → "a university".',
    ),
    PscFactItem(
      title: 'PSC English • One Word & Idioms',
      factMl: 'Spill the beans = reveal a secret; Once in a blue moon = very rarely; Gift of the gab = talent for speaking.',
      prompt: 'Meaning of the idiom "Once in a blue moon":',
      answer: 'Very rarely',
      options: ['Very rarely', 'Every month', 'Very quickly'],
      tipMl: 'Repeated PSC LDC / Degree Prelims idiom.',
    ),
    PscFactItem(
      title: 'PSC English • Synonyms (PYQ)',
      factMl: 'Abundant = plentiful; Candid = frank; Diligent = hardworking; Ephemeral = short-lived.',
      prompt: 'Synonym of "Diligent":',
      answer: 'Hardworking',
      options: ['Hardworking', 'Lazy', 'Careless'],
      tipMl: 'Repeated Degree Prelims vocabulary.',
    ),
    PscFactItem(
      title: 'PSC English • Antonyms (PYQ)',
      factMl: 'Optimist × Pessimist; Ancient × Modern; Generous × Stingy; Transparent × Opaque.',
      prompt: 'Antonym of "Opaque":',
      answer: 'Transparent',
      options: ['Transparent', 'Dark', 'Heavy'],
      tipMl: 'Opaque = light cannot pass; Transparent = clear.',
    ),
    PscFactItem(
      title: 'PSC English • Spelling Test (PYQ)',
      factMl: 'Top PSC spelling traps: Accommodation, Separate, Receive, Committee, Lieutenant, Vacuum.',
      prompt: 'Choose the correctly spelt word:',
      answer: 'Committee',
      options: ['Committee', 'Commitee', 'Comittee'],
      tipMl: 'Double M, Double T, Double E → C-O-M-M-I-T-T-E-E.',
    ),
    PscFactItem(
      title: 'PSC English • Hardly / Scarcely (PYQ)',
      factMl: '"Hardly / Scarcely" is paired with "when"; "No sooner" is paired with "than".',
      prompt: 'No sooner did the bell ring ____ the students ran out.',
      answer: 'than',
      options: ['than', 'when', 'then'],
      tipMl: 'No sooner ... THAN (never "when" or "then").',
    ),
    PscFactItem(
      title: 'PSC English • Used to / Gerund (PYQ)',
      factMl: '"Look forward to + V-ing", "With a view to + V-ing", "Addicted to + V-ing".',
      prompt: 'I look forward to ____ you soon.',
      answer: 'meeting',
      options: ['meeting', 'meet', 'met'],
      tipMl: 'After "look forward to", use -ing form!',
    ),
    PscFactItem(
      title: 'PSC English • Collective Nouns (PYQ)',
      factMl: 'A pride of lions; a herd of cattle; a swarm of bees; a fleet of ships; a bench of judges.',
      prompt: 'A ____ of judges.',
      answer: 'bench',
      options: ['bench', 'fleet', 'herd'],
      tipMl: 'Repeated 10th Prelims / CPO question.',
    ),
    PscFactItem(
      title: 'PSC English • Young Ones & Sounds',
      factMl: 'Lion → cub; Deer → fawn; Frog → tadpole; Horse → foal; Sheep → lamb.',
      prompt: 'The young one of a deer is called:',
      answer: 'Fawn',
      options: ['Fawn', 'Foal', 'Calf'],
      tipMl: 'Deer → Fawn, Horse → Foal.',
    ),
  ];

  static const List<PscFactItem> _storyPoolA = [
    PscFactItem(
      title: 'ശ്രീനാരായണ ഗുരു & SNDP',
      factMl: '1903 മെയ് 15-ന് ശ്രീനാരായണ ഗുരു സ്ഥാപക അധ്യക്ഷനായി SNDP യോഗം രൂപീകരിച്ചു. "ഒരു ജാതി, ഒരു മതം, ഒരു ദൈവം മനുഷ്യന്" എന്നത് ഗുരുവിന്റെ പ്രശസ്ത സന്ദേശമാണ്.',
      prompt: 'SNDP യോഗം രൂപീകൃതമായ വർഷം ഏത്?',
      answer: '1903 മെയ് 15',
      options: ['1903 മെയ് 15', '1888 ഫെബ്രുവരി', '1914 ഒക്ടോബർ'],
      tipMl: 'ആദ്യ സെക്രട്ടറി: കുമാരനാശാൻ, ഉപാധ്യക്ഷൻ: ഡോ. പൽപ്പു.',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/3/3e/Sree_Narayana_Guru.jpg/320px-Sree_Narayana_Guru.jpg',
    ),
    PscFactItem(
      title: 'അയ്യങ്കാളി & വില്ലുവണ്ടി സമരം',
      factMl: '1893-ൽ തിരുവനന്തപുരത്തെ വെങ്ങാനൂരിൽ നിന്നും അയ്യങ്കാളി നടത്തിയ ചരിത്രപ്രസിദ്ധമായ സമരമാണ് വില്ലുവണ്ടി സമരം. 1907-ൽ സാധുജന പരിപാലന സംഘം സ്ഥാപിച്ചു.',
      prompt: 'സാധുജന പരിപാലന സംഘം സ്ഥാപിച്ചത് ആര്?',
      answer: 'അയ്യങ്കാളി (1907)',
      options: ['അയ്യങ്കാളി (1907)', 'സഹോദരൻ അയ്യപ്പൻ', 'പൊയ്കയിൽ യോഹന്നാൻ'],
      tipMl: 'മഹാത്മാഗാന്ധി അയ്യങ്കാളിയെ "പുലയരാജ" എന്ന് വിശേഷിപ്പിച്ചു.',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/4/45/Ayyankali.jpg/320px-Ayyankali.jpg',
    ),
    PscFactItem(
      title: 'വൈക്കം സത്യാഗ്രഹം',
      factMl: 'കേരളത്തിലെ ആദ്യത്തെ സംഘടിത അയിത്തോച്ചാടന സമരം. 1924 മാർച്ച് 30-ന് ആരംഭിച്ച് 1925 നവംബർ 23-ന് അവസാനിച്ചു (603 ദിവസം).',
      prompt: 'വൈക്കം സത്യാഗ്രഹം എത്ര ദിവസം നീണ്ടുനിന്നു?',
      answer: '603 ദിവസം',
      options: ['603 ദിവസം', '365 ദിവസം', '180 ദിവസം'],
      tipMl: 'മന്നത്ത് പത്മനാഭൻ നയിച്ച സവർണ്ണ ജാഥ വൈക്കം സത്യാഗ്രഹത്തിന്റെ ഭാഗമായിരുന്നു.',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/e/e4/Vaikom_Mahadeva_Temple.jpg/320px-Vaikom_Mahadeva_Temple.jpg',
    ),
    PscFactItem(
      title: 'ഇന്ത്യൻ ഭരണഘടന — മൗലികാവകാശങ്ങൾ',
      factMl: 'ഭരണഘടനയുടെ ഭാഗം 3 (ആർട്ടിക്കിൾ 12–35) മൗലികാവകാശങ്ങളെക്കുറിച്ച് പറയുന്നു. ഇവ അമേരിക്കൻ ഭരണഘടനയിൽ നിന്നാണ് കടമെടുത്തത്.',
      prompt: 'മൗലികാവകാശങ്ങൾ ഏത് രാജ്യത്തു നിന്നാണ് കടമെടുത്തത്?',
      answer: 'അമേരിക്ക (USA)',
      options: ['അമേരിക്ക (USA)', 'ബ്രിട്ടൻ (UK)', 'റഷ്യ (USSR)'],
      tipMl: 'ഭരണഘടനയുടെ മാഗ്നാകാർട്ട എന്നറിയപ്പെടുന്നത് ഭാഗം 3 ആണ്.',
      imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/5/55/Emblem_of_India.svg/240px-Emblem_of_India.svg.png',
    ),
    PscFactItem(
      title: 'കേരളത്തിലെ ഏറ്റവും നീളം കൂടിയ നദി',
      factMl: 'പെരിയാർ (244 കി.മീ) ആണ് കേരളത്തിലെ ഏറ്റവും നീളം കൂടിയ നദി. തമിഴ്നാട്ടിലെ ശിവഗിരി മലകളിൽ നിന്നാണ് ഉത്ഭവിക്കുന്നത്.',
      prompt: 'പെരിയാറിന്റെ ആകെ നീളം എത്ര കിലോമീറ്ററാണ്?',
      answer: '244 കി.മീ',
      options: ['244 കി.മീ', '209 കി.മീ', '176 കി.മീ'],
      tipMl: 'രണ്ടാമത്തെ നീളം കൂടിയ നദി: ഭാരതപ്പുഴ (209 കി.മീ).',
      imageUrl: 'https://images.unsplash.com/photo-1602216056096-3b40cc0c9944?w=480&q=80',
    ),
    PscFactItem(
      title: 'മനുഷ്യശരീരത്തിലെ ഏറ്റവും വലിയ ഗ്രന്ഥി',
      factMl: 'കരൾ (Liver) ആണ് മനുഷ്യശരീരത്തിലെ ഏറ്റവും വലിയ ഗ്രന്ഥി. പിത്തരസം (Bile) ഉത്പാദിപ്പിക്കുന്നത് കരളിലാണ്.',
      prompt: 'പിത്തരസം (Bile) നിർമ്മിക്കുന്നത് എവിടെയാണ്?',
      answer: 'കരൾ (Liver)',
      options: ['കരൾ (Liver)', 'ആഗ്നേയഗ്രന്ഥി', 'പിത്താശയം'],
      tipMl: 'പിത്തരസം സംഭരിക്കുന്നത് പിത്താശയത്തിലാണ് (Gall bladder).',
      imageUrl: 'https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?w=480&q=80',
    ),
    PscFactItem(
      title: 'സൂര്യപ്രകാശം ഭൂമിയിലെത്താൻ',
      factMl: 'സൂര്യപ്രകാശം ഭൂമിയിലെത്താൻ ഏകദേശം 8 മിനിറ്റ് 20 സെക്കൻഡ് (500 സെക്കൻഡ്) സമയമെടുക്കും.',
      prompt: 'പ്രകാശവേഗം ശൂന്യതയിൽ എത്രയാണ്?',
      answer: '3 × 10^8 m/s',
      options: ['3 × 10^8 m/s', '3 × 10^5 m/s', '1.5 × 10^8 m/s'],
      tipMl: 'ഭൂമിക്ക് ഏറ്റവും അടുത്ത നക്ഷത്രം: സൂര്യൻ.',
    ),
  ];

  static const List<PscFactItem> _storyPoolB = [
    PscFactItem(
      title: 'ക്ഷേത്രപ്രവേശന വിളംബരം',
      factMl: '1936 നവംബർ 12-ന് ശ്രീ ചിത്തിര തിരുനാൾ ബാലരാമവർമ്മ പുറപ്പെടുവിച്ച ചരിത്രപ്രസിദ്ധമായ വിളംബരമാണ് ക്ഷേത്രപ്രവേശന വിളംബരം.',
      prompt: 'ക്ഷേത്രപ്രവേശന വിളംബരം പുറപ്പെടുവിച്ച ദിവാൻ ആര്?',
      answer: 'സർ സി.പി. രാമസ്വാമി അയ്യർ',
      options: ['സർ സി.പി. രാമസ്വാമി അയ്യർ', 'ടി. മാധവറാവു', 'വേലുത്തമ്പി ദളവ'],
      tipMl: 'ഗാന്ധിജി ഇതിനെ "ആധുനിക തിരുവിതാംകൂറിലെ അത്ഭുതം" എന്ന് വിളിച്ചു.',
    ),
    PscFactItem(
      title: 'ഗുരുവായൂർ സത്യാഗ്രഹം',
      factMl: '1931 നവംബർ 1-ന് കെ. കേളപ്പന്റെ നേതൃത്വത്തിൽ ആരംഭിച്ചു. എ.കെ. ഗോപാലൻ വോളന്റിയർ ക്യാപ്റ്റനായിരുന്നു.',
      prompt: 'ഗുരുവായൂർ സത്യാഗ്രഹത്തിന്റെ വോളന്റിയർ ക്യാപ്റ്റൻ ആരായിരുന്നു?',
      answer: 'എ.കെ. ഗോപാലൻ',
      options: ['എ.കെ. ഗോപാലൻ', 'ടി.കെ. മാധവൻ', 'പി. കൃഷ്ണപിള്ള'],
      tipMl: 'കേരള ഗാന്ധി എന്നറിയപ്പെടുന്നത് കെ. കേളപ്പൻ ആണ്.',
    ),
    PscFactItem(
      title: 'ആർട്ടിക്കിൾ 17 — അയിത്തനിരോധനം',
      factMl: 'ഇന്ത്യൻ ഭരണഘടനയിലെ ആർട്ടിക്കിൾ 17 അയിത്താചരണം നിയമവിരുദ്ധമായി പ്രഖ്യാപിക്കുന്നു.',
      prompt: 'അയിത്തനിരോധനവുമായി ബന്ധപ്പെട്ട ആർട്ടിക്കിൾ ഏത്?',
      answer: 'ആർട്ടിക്കിൾ 17',
      options: ['ആർട്ടിക്കിൾ 17', 'ആർട്ടിക്കിൾ 14', 'ആർട്ടിക്കിൾ 21'],
      tipMl: 'ആർട്ടിക്കിൾ 14: നിയമത്തിന് മുന്നിൽ സമത്വം.',
    ),
    PscFactItem(
      title: 'സഹോദരൻ അയ്യപ്പൻ & മിശ്രഭോജനം',
      factMl: '1917 മെയ് 29-ന് ചെറായിൽ വെച്ച് സഹോദരൻ അയ്യപ്പൻ മിശ്രഭോജനം സംഘടിപ്പിച്ചു. "ജാതി വേണ്ട, മതം വേണ്ട, ദൈവം വേണ്ട മനുഷ്യന്" എന്നത് അദ്ദേഹത്തിന്റെ മുദ്രാവാക്യമാണ്.',
      prompt: 'മിശ്രഭോജനം സംഘടിപ്പിച്ച വർഷം?',
      answer: '1917 മെയ് 29',
      options: ['1917 മെയ് 29', '1924 മാർച്ച് 30', '1914 ഒക്ടോബർ 31'],
      tipMl: 'സഹോദരൻ അയ്യപ്പൻ സ്ഥാപിച്ച സംഘടന: സഹോദര സംഘം.',
    ),
    PscFactItem(
      title: 'കേരളത്തിലെ ഏറ്റവും വലിയ കായൽ',
      factMl: 'വേമ്പനാട്ട് കായൽ ആണ് കേരളത്തിലെ ഏറ്റവും വലിയ കായൽ. കുമരകം പക്ഷിസങ്കേതം വേമ്പനാട്ട് കായലിന്റെ തീരത്താണ്.',
      prompt: 'കേരളത്തിലെ ഏറ്റവും വലിയ ശുദ്ധജല തടാകം ഏത്?',
      answer: 'ശാസ്താംകോട്ട കായൽ',
      options: ['ശാസ്താംകോട്ട കായൽ', 'വേമ്പനാട്ട് കായൽ', 'അഷ്ടമുടി കായൽ'],
      tipMl: 'വേമ്പനാട്ട് കായൽ ഉപ്പുവെള്ള കായലാണ്; ശാസ്താംകോട്ട ശുദ്ധജല തടാകവും.',
    ),
    PscFactItem(
      title: 'വിറ്റാമിനുകളുടെ രാസനാമങ്ങൾ',
      factMl: 'വിറ്റാമിൻ C യുടെ രാസനാമം അസ്കോർബിക് ആസിഡ് ആണ്. ഇതിന്റെ അഭാവം മൂലം സ്കർവി (Scurvy) രോഗമുണ്ടാകുന്നു.',
      prompt: 'രക്തം കട്ടപിടിക്കാൻ സഹായിക്കുന്ന വിറ്റാമിൻ ഏത്?',
      answer: 'വിറ്റാമിൻ K',
      options: ['വിറ്റാമിൻ K', 'വിറ്റാമിൻ A', 'വിറ്റാമിൻ D'],
      tipMl: 'വെള്ളത്തിൽ ലയിക്കുന്ന വിറ്റാമിനുകൾ: B, C.',
    ),
    PscFactItem(
      title: 'ഭരണഘടനാ ഭേദഗതി (Art 368)',
      factMl: 'ദക്ഷിണാഫ്രിക്കയിൽ നിന്നാണ് ഭരണഘടനാ ഭേദഗതി (Article 368) എന്ന ആശയം ഇന്ത്യ സ്വീകരിച്ചത്.',
      prompt: '42-ാം ഭേദഗതി (1976) എന്ത് എന്നറിയപ്പെടുന്നു?',
      answer: 'മിനി കോൺസ്റ്റിറ്റ്യൂഷൻ',
      options: ['മിനി കോൺസ്റ്റിറ്റ്യൂഷൻ', 'ഭരണഘടനാ ഹൃദയം', 'മാഗ്നാകാർട്ട'],
      tipMl: 'മൗലിക കർത്തവ്യങ്ങൾ (51A) കൂട്ടിച്ചേർത്തത് 42-ാം ഭേദഗതി വഴിയാണ്.',
    ),
    PscFactItem(
      title: 'സൈലന്റ് വാലി ദേശീയോദ്യാനം',
      factMl: 'പാലക്കാട് ജില്ലയിലെ മണ്ണാർക്കാട് സ്ഥിതി ചെയ്യുന്ന സൈലന്റ് വാലി 1984-ൽ ദേശീയോദ്യാനമായി. കുന്തിപ്പുഴ ഇതിലൂടെ ഒഴുകുന്നു.',
      prompt: 'സൈലന്റ് വാലിയിലൂടെ ഒഴുകുന്ന നദി ഏത്?',
      answer: 'കുന്തിപ്പുഴ',
      options: ['കുന്തിപ്പുഴ', 'കബനി', 'ചാലിയാർ'],
      tipMl: 'ചീവീടുകൾ ഇല്ലാത്ത കാട് എന്നാണ് സൈലന്റ് വാലിയുടെ പ്രത്യേകത.',
    ),
    PscFactItem(
      title: 'ഇന്ത്യൻ നാഷണൽ കോൺഗ്രസ്',
      factMl: '1885 ഡിസംബർ 28-ന് ബോംബെയിൽ എ.ഒ. ഹ്യൂമിന്റെ നേതൃത്വത്തിൽ സ്ഥാപിതമായി. ആദ്യ പ്രസിഡന്റ് ഡബ്ല്യു.സി. ബാനർജി.',
      prompt: 'ആദ്യ മലയാളി കോൺഗ്രസ് അധ്യക്ഷൻ ആര്?',
      answer: 'സി. ശങ്കരൻ നായർ (1897)',
      options: ['സി. ശങ്കരൻ നായർ (1897)', 'കെ. കേളപ്പൻ', 'ഇ.എം.എസ്'],
      tipMl: 'അമരാവതി സമ്മേളനത്തിലായിരുന്നു സി. ശങ്കരൻ നായർ അധ്യക്ഷനായത്.',
    ),
  ];

  static const List<PscMatchPair> _matchPool = [
    PscMatchPair('SNDP യോഗം', '1903'),
    PscMatchPair('സാധുജന പരിപാലന സംഘം', '1907'),
    PscMatchPair('NSS സ്ഥാപനം', '1914'),
    PscMatchPair('മിശ്രഭോജനം', '1917'),
    PscMatchPair('വൈക്കം സത്യാഗ്രഹം', '1924'),
    PscMatchPair('ഗുരുവായൂർ സത്യാഗ്രഹം', '1931'),
    PscMatchPair('ക്ഷേത്രപ്രവേശന വിളംബരം', '1936'),
    PscMatchPair('ഐക്യകേരള രൂപീകരണം', '1956 നവം 1'),
    PscMatchPair('അയിത്തനിരോധനം', 'Art 17'),
    PscMatchPair('വിദ്യാഭ്യാസ അവകാശം', 'Art 21A'),
    PscMatchPair('ഭരണഘടനാ ഭേദഗതി', 'Art 368'),
    PscMatchPair('ദേശീയ അടിയന്തരാവസ്ഥ', 'Art 352'),
    PscMatchPair('രക്തം കട്ടപിടിക്കൽ', 'Vitamin K'),
    PscMatchPair('സ്കർവി രോഗം', 'Vitamin C'),
    PscMatchPair('ഏറ്റവും വലിയ നദി', 'പെരിയാർ'),
    PscMatchPair('ശുദ്ധജല തടാകം', 'ശാസ്താംകോട്ട'),
  ];

  static const List<PscFactItem> _builderPoolA = [
    PscFactItem(
      title: 'അരുവിപ്പുറം പ്രതിഷ്ഠ',
      factMl: '1888 ഫെബ്രുവരിയിലെ ശിവരാത്രി ദിനത്തിൽ ശ്രീനാരായണ ഗുരു അരുവിപ്പുറത്ത് ശിവപ്രതിഷ്ഠ നടത്തി.',
      prompt: 'വാക്യം പൂർത്തിയാക്കുക: അരുവിപ്പുറം പ്രതിഷ്ഠ നടന്ന വർഷം?',
      answer: '1888 ഫെബ്രുവരി ശിവരാത്രി ദിനം',
      options: ['1888 ഫെബ്രുവരി ശിവരാത്രി ദിനം', '1903 മെയ്', '1924 മാർച്ച്'],
      tipMl: 'നെയ്യാർ നദിക്കരയിലാണ് അരുവിപ്പുറം സ്ഥിതി ചെയ്യുന്നത്.',
    ),
    PscFactItem(
      title: 'ഭരണഘടനയുടെ ആത്മാവ്',
      factMl: 'ഡോ. ബി.ആർ. അംബേദ്കർ "ഭരണഘടനയുടെ ഹൃദയവും ആത്മാവും" എന്ന് വിശേഷിപ്പിച്ചത് ആർട്ടിക്കിൾ 32 ആണ്.',
      prompt: 'ശരിയായ ഉത്തരം ബിൽഡ് ചെയ്യുക:',
      answer: 'Article 32 Constitutional Remedies',
      options: ['Article 32 Constitutional Remedies', 'Article 19 Speech', 'Article 14 Law'],
      tipMl: '5 തരം റിട്ടുകൾ പുറപ്പെടുവിക്കാൻ സുപ്രീംകോടതിക്ക് അധികാരം നൽകുന്നു.',
    ),
    PscFactItem(
      title: 'കേരളത്തിലെ ആദ്യ പത്രം',
      factMl: '1847 ജൂണിൽ ഹെർമൻ ഗുണ്ടർട്ട് തലശ്ശേരിയിലെ ഇല്ലിക്കുന്നിൽ നിന്നും "രാജ്യസമാചാരം" ആരംഭിച്ചു.',
      prompt: 'വാക്യം പൂർത്തിയാക്കുക:',
      answer: 'രാജ്യസമാചാരം 1847 ഹെർമൻ ഗുണ്ടർട്ട്',
      options: ['രാജ്യസമാചാരം 1847 ഹെർമൻ ഗുണ്ടർട്ട്', 'പശ്ചിമോദയം 1850', 'മലയാള മനോരമ'],
      tipMl: 'രണ്ടാമത്തെ മലയാള പത്രം: പശ്ചിമോദയം (1847 ഒക്ടോബർ).',
    ),
    PscFactItem(
      title: 'മലയാളം വ്യാകരണം — സന്ധി',
      factMl: 'സ്വരങ്ങൾ തമ്മിൽ ചേരുമ്പോൾ ഇടയ്ക്ക് ഒരു വ്യഞ്ജനം (യ, വ) വന്നുചേരുന്നതിനെ ആഗമസന്ധി എന്ന് പറയുന്നു.',
      prompt: '"കൈ + ഇൽ = കയ്യിൽ" എന്നത് ഏത് സന്ധിയാണ്?',
      answer: 'ആഗമസന്ധി (യകാരം വന്നു)',
      options: ['ആഗമസന്ധി (യകാരം വന്നു)', 'ലോപസന്ധി', 'ആദേശസന്ധി'],
      tipMl: 'പൂ + ഇതൾ = പൂവിതൾ (വകാരം ആഗമിച്ചു).',
    ),
    PscFactItem(
      title: 'പ്രകാശസംശ്ലേഷണം',
      factMl: 'സസ്യങ്ങൾ സൂര്യപ്രകാശത്തിന്റെ സാന്നിധ്യത്തിൽ ആഹാരം നിർമ്മിക്കുന്ന പ്രക്രിയ.',
      prompt: 'പ്രകാശസംശ്ലേഷണത്തിന് ആവശ്യമായ വാതകം:',
      answer: 'Carbon dioxide and Water',
      options: ['Carbon dioxide and Water', 'Nitrogen Oxygen', 'Methane Hydrogen'],
      tipMl: 'ഉൽപ്പന്നമായി ഓക്സിജൻ പുറത്തുവിടുന്നു.',
    ),
  ];

  static const List<PscFactItem> _builderPoolB = [
    PscFactItem(
      title: 'മലയാളി മെമ്മോറിയൽ',
      factMl: '1891 ജനുവരി 1-ന് ജി.പി. പിള്ളയുടെ നേതൃത്വത്തിൽ 10,028 പേർ ഒപ്പിട്ട നിവേദനം.',
      prompt: 'മലയാളി മെമ്മോറിയൽ തയ്യാറാക്കിയത് ആര്?',
      answer: 'ജി പി പിള്ള 1891',
      options: ['ജി പി പിള്ള 1891', 'ഡോ പൽപ്പു 1896', 'കുമാരനാശാൻ'],
      tipMl: '1896-ൽ ഡോ. പൽപ്പുവിന്റെ നേതൃത്വത്തിൽ ഈഴവ മെമ്മോറിയലും സമർപ്പിച്ചു.',
    ),
    PscFactItem(
      title: 'സ്വദേശാഭിമാനി രാമകൃഷ്ണപിള്ള',
      factMl: 'വക്കം അബ്ദുൽ ഖാദർ മൗലവിയാണ് സ്വദേശാഭിമാനി പത്രം ആരംഭിച്ചത്; രാമകൃഷ്ണപിള്ള പത്രാധിപരായിരുന്നു.',
      prompt: 'സ്വദേശാഭിമാനി പത്രം സ്ഥാപിച്ചത് ആര്?',
      answer: 'വക്കം അബ്ദുൽ ഖാദർ മൗലവി',
      options: ['വക്കം അബ്ദുൽ ഖാദർ മൗലവി', 'കെ പി കേശവമേനോൻ', 'സി വി കുഞ്ഞുരാമൻ'],
      tipMl: '1910-ൽ രാമകൃഷ്ണപിള്ളയെ തിരുവിതാംകൂറിൽ നിന്ന് നാടുകടത്തി.',
    ),
    PscFactItem(
      title: 'PSC English Grammar',
      factMl: 'Either / Neither വരുമ്പോൾ എപ്പോഴും Singular verb (is / was / has) ഉപയോഗിക്കുക.',
      prompt: 'ശരിയായ വാക്യം നിർമ്മിക്കുക:',
      answer: 'Neither of them is ready',
      options: ['Neither of them is ready', 'are ready', 'were ready'],
      tipMl: '"Each", "Every", "Neither", "Either" = Singular verb.',
    ),
    PscFactItem(
      title: 'ഇന്ത്യൻ ബഹിരാകാശ ഗവേഷണം (ISRO)',
      factMl: '1969 ഓഗസ്റ്റ് 15-ന് ഡോ. വിക്രം സാരാഭായുടെ നേതൃത്വത്തിൽ ISRO സ്ഥാപിതമായി.',
      prompt: 'ISRO ആസ്ഥാനം എവിടെയാണ്?',
      answer: 'Bengaluru Karnataka 1969',
      options: ['Bengaluru Karnataka 1969', 'Sriharikota', 'Thiruvananthapuram'],
      tipMl: 'വിക്ഷേപണ കേന്ദ്രം: സതീഷ് ധവാൻ സ്പേസ് സെന്റർ, ശ്രീഹരിക്കോട്ട.',
    ),
    PscFactItem(
      title: 'കേരളത്തിലെ ചുരങ്ങൾ',
      factMl: 'തമിഴ്നാട്ടിലെ കോയമ്പത്തൂരിനെ പാലക്കാടുമായി ബന്ധിപ്പിക്കുന്ന ചുരം പാലക്കാട് ചുരം (32 കി.മീ വീതി).',
      prompt: 'ഏറ്റവും വലിയ ചുരം ഏത്?',
      answer: 'പാലക്കാട് ചുരം (നീലഗിരി-ആനമല)',
      options: ['പാലക്കാട് ചുരം (നീലഗിരി-ആനമല)', 'താമരശ്ശേരി ചുരം', 'ആര്യങ്കാവ് ചുരം'],
      tipMl: 'വയനാട്ടിലേക്കുള്ള പ്രവേശന കവാടം: താമരശ്ശേരി ചുരം.',
    ),
    PscFactItem(
      title: 'ഹരിത വിപ്ലവം',
      factMl: 'ഇന്ത്യയിലെ ഹരിത വിപ്ലവത്തിന്റെ പിതാവ് എം.എസ്. സ്വാമിനാഥൻ ആണ്.',
      prompt: 'ധവള വിപ്ലവത്തിന്റെ പിതാവ്:',
      answer: 'Dr Verghese Kurien Milk',
      options: ['Dr Verghese Kurien Milk', 'Swaminathan Wheat', 'Norman Borlaug'],
      tipMl: 'ഓപ്പറേഷൻ ഫ്ലഡ് പാൽ ഉൽപ്പാദനവുമായി ബന്ധപ്പെട്ടിരിക്കുന്നു.',
    ),
    PscFactItem(
      title: 'രക്തഗ്രൂപ്പുകൾ',
      factMl: 'രക്തഗ്രൂപ്പുകൾ കണ്ടെത്തിയത് കാൾ ലാൻഡ്സ്റ്റെയ്നർ ആണ്. O ഗ്രൂപ്പ് സാർവ്വത്രിക ദാതാവാണ്.',
      prompt: 'സാർവ്വത്രിക സ്വീകർത്താവ് (Universal Recipient):',
      answer: 'AB Blood Group',
      options: ['AB Blood Group', 'O Negative', 'A Positive'],
      tipMl: 'സാർവ്വത്രിക ദാതാവ്: O നെഗറ്റീവ്.',
    ),
  ];

  static const List<PscFactItem> _statementPoolA = [
    PscFactItem(
      title: 'പ്രസ്താവന പരിശോധിക്കുക',
      factMl: 'തെറ്റായ പ്രസ്താവനയിലെ ശരിയായ തിരുത്ത് ബിൽഡ് ചെയ്യുക:',
      prompt: '❌ തെറ്റ്: "വൈക്കം സത്യാഗ്രഹം 1931-ൽ ആരംഭിച്ചു."',
      answer: '1924 മാർച്ച് 30 ആരംഭിച്ചു',
      options: ['1924 മാർച്ച് 30 ആരംഭിച്ചു', '1936 നവംബർ', '1917 മെയ്'],
      tipMl: '1931-ൽ നടന്നത് ഗുരുവായൂർ സത്യാഗ്രഹമാണ്!',
    ),
    PscFactItem(
      title: 'ഭരണഘടനാ ട്രാപ്പ്',
      factMl: 'PSC-യിൽ സ്ഥിരമായി തെറ്റിക്കുന്ന ചോദ്യം:',
      prompt: '❌ തെറ്റ്: "മൗലിക കർത്തവ്യങ്ങൾ ഭരണഘടനയുടെ ഭാഗം 3-ൽ ആണ്."',
      answer: 'Part 4A Article 51A USSR',
      options: ['Part 4A Article 51A USSR', 'Part 3 USA', 'Part 4 Ireland'],
      tipMl: 'ഭാഗം 3 മൗലികാവകാശങ്ങൾ, ഭാഗം 4A മൗലിക കർത്തവ്യങ്ങൾ.',
    ),
    PscFactItem(
      title: 'നദി ഉത്ഭവം ട്രാപ്പ്',
      factMl: 'ശരിയായ നദിയും ഉത്ഭവവും ഉറപ്പിക്കുക:',
      prompt: '❌ തെറ്റ്: "കബനി നദി പടിഞ്ഞാറോട്ട് ഒഴുകുന്ന നദിയാണ്."',
      answer: 'കിഴക്കോട്ട് ഒഴുകുന്ന നദി (കാവേരി)',
      options: ['കിഴക്കോട്ട് ഒഴുകുന്ന നദി (കാവേരി)', 'പടിഞ്ഞാറോട്ട് അറബിക്കടലിൽ', 'പെരിയാർ'],
      tipMl: 'കിഴക്കോട്ട് ഒഴുകുന്ന കേരള നദികൾ: കബനി, ഭവാനി, പാമ്പാർ.',
    ),
    PscFactItem(
      title: 'സയൻസ് യൂണിറ്റ് ട്രാപ്പ്',
      factMl: 'SI യൂണിറ്റുകൾ എപ്പോഴും PSC-ക്ക് പ്രധാനമാണ്:',
      prompt: '❌ തെറ്റ്: "ബലത്തിന്റെ (Force) യൂണിറ്റ് ജൂൾ ആണ്."',
      answer: 'Newton is Force unit',
      options: ['Newton is Force unit', 'Joule Energy', 'Watt Power'],
      tipMl: 'ബലം = ന്യൂട്ടൺ, പ്രവൃത്തി/ഊർജ്ജം = ജൂൾ, പവർ = വാട്ട്.',
    ),
    PscFactItem(
      title: 'ചട്ടമ്പിസ്വാമികൾ ട്രാപ്പ്',
      factMl: 'പ്രസിദ്ധമായ കൃതികൾ മാറിപ്പോകരുത്:',
      prompt: '❌ തെറ്റ്: "ദൈവദശകം രചിച്ചത് ചട്ടമ്പിസ്വാമികളാണ്."',
      answer: 'പ്രാചീന മലയാളം ചട്ടമ്പിസ്വാമികൾ',
      options: ['പ്രാചീന മലയാളം ചട്ടമ്പിസ്വാമികൾ', 'ആത്മോപദേശശതകം', 'ദൈവദശകം'],
      tipMl: 'ദൈവദശകം: ശ്രീനാരായണ ഗുരു; വേദാധികാര നിരൂപണം: ചട്ടമ്പിസ്വാമികൾ.',
    ),
  ];

  static const List<PscFactItem> _statementPoolB = [
    PscFactItem(
      title: 'ഗവർണർ ജനറൽ ട്രാപ്പ്',
      factMl: 'ബംഗാൾ വിഭജനവും സതി നിരോധനവും:',
      prompt: '❌ തെറ്റ്: "സതി നിരോധിച്ചത് ഡൽഹൗസി പ്രഭുവാണ്."',
      answer: 'Lord William Bentinck 1829',
      options: ['Lord William Bentinck 1829', 'Lord Curzon 1905', 'Dalhousie 1853'],
      tipMl: 'രാജാറാം മോഹൻ റോയിയുടെ സഹായത്തോടെ വില്യം ബെന്റിക് സതി നിരോധിച്ചു.',
    ),
    PscFactItem(
      title: 'രാജ്യസഭാ കാലാവധി ട്രാപ്പ്',
      factMl: 'പാർലമെന്റ് സംബന്ധിയായ ചോദ്യം:',
      prompt: '❌ തെറ്റ്: "രാജ്യസഭയുടെ കാലാവധി 6 വർഷമാണ്."',
      answer: 'രാജ്യസഭ സ്ഥിരം സഭയാണ് (അംഗം 6 വർഷം)',
      options: ['രാജ്യസഭ സ്ഥിരം സഭയാണ് (അംഗം 6 വർഷം)', 'ലോക്സഭ 5 വർഷം', 'പ്രസിഡന്റ്'],
      tipMl: 'രാജ്യസഭ പിരിച്ചുവിടാൻ കഴിയില്ല; അംഗങ്ങളുടെ കാലാവധിയാണ് 6 വർഷം.',
    ),
    PscFactItem(
      title: 'കമ്പ്യൂട്ടർ മെമ്മറി ട്രാപ്പ്',
      factMl: 'IT & Cyber Law ചോദ്യങ്ങൾ:',
      prompt: '❌ തെറ്റ്: "1 Byte എന്നാൽ 4 Bits ആണ്."',
      answer: '1 Byte equals 8 Bits',
      options: ['1 Byte equals 8 Bits', '4 Bits Nibble', '1024 KB'],
      tipMl: '4 Bits = 1 Nibble, 8 Bits = 1 Byte.',
    ),
    PscFactItem(
      title: 'മണ്ണ് & വിളവ് ട്രാപ്പ്',
      factMl: 'ഇന്ത്യൻ കാർഷിക ഭൂമിശാസ്ത്രം:',
      prompt: '❌ തെറ്റ്: "പരുത്തി കൃഷിക്ക് ഏറ്റവും അനുയോജ്യം ചെങ്കൽ മണ്ണാണ്."',
      answer: 'കറുത്ത മണ്ണ് (Black Regur Soil)',
      options: ['കറുത്ത മണ്ണ് (Black Regur Soil)', 'എക്കൽ മണ്ണ്', 'ചെങ്കൽ മണ്ണ്'],
      tipMl: 'കറുത്ത മണ്ണിനെ Regur Soil എന്നും വിളിക്കുന്നു.',
    ),
    PscFactItem(
      title: 'സംസ്ഥാന പുനഃസംഘടന',
      factMl: '1956 നവംബർ 1 കേരളപ്പിറവി:',
      prompt: '❌ തെറ്റ്: "കേരളത്തിലെ ആദ്യത്തെ മുഖ്യമന്ത്രി പട്ടം താണുപിള്ളയാണ്."',
      answer: 'EMS Namboodiripad April 1957',
      options: ['EMS Namboodiripad April 1957', 'Pattom Thanu Pillai', 'C Achutha Menon'],
      tipMl: '1957 ഏപ്രിൽ 5-ന് ഇ.എം.എസ് മന്ത്രിസഭ അധികാരമേറ്റു.',
    ),
    PscFactItem(
      title: 'വായുമണ്ഡലം ട്രാപ്പ്',
      factMl: 'അന്തരീക്ഷ പാളികൾ:',
      prompt: '❌ തെറ്റ്: "ഓസോൺ പാളി ട്രോപ്പോസ്ഫിയറിലാണ് കാണപ്പെടുന്നത്."',
      answer: 'Stratosphere holds Ozone layer',
      options: ['Stratosphere holds Ozone layer', 'Troposphere weather', 'Mesosphere'],
      tipMl: 'കാലാവസ്ഥാ വ്യതിയാനങ്ങൾ ട്രോപ്പോസ്ഫിയറിലാണ് നടക്കുന്നത്.',
    ),
  ];

  static const List<PscFactItem> _mathsPoolA = [
    PscFactItem(
      title: 'Percentage Shortcut',
      factMl: 'X-ന്റെ 20% = 40 ആയാൽ സംഖ്യ കണ്ടെത്താൻ (40 × 100) / 20 ചെയ്യുക.',
      prompt: 'ഏത് സംഖ്യയുടെ 25% ആണ് 50?',
      answer: '200 (50 × 4)',
      options: ['200 (50 × 4)', '125', '150'],
      tipMl: '25% എന്നാൽ 1/4 ഭാഗം; അതിനാൽ 4 കൊണ്ട് ഗുണിച്ചാൽ മതി!',
    ),
    PscFactItem(
      title: 'Average Speed Shortcut',
      factMl: 'ഒരേ ദൂരം x, y വേഗതയിൽ സഞ്ചരിച്ചാൽ ശരാശരി വേഗത = 2xy / (x + y).',
      prompt: '60 km/h-ൽ പോയി 40 km/h-ൽ തിരികെ വന്നാൽ ശരാശരി വേഗത?',
      answer: '48 km per hour',
      options: ['48 km per hour', '50 km per hour', '45 km per hour'],
      tipMl: '(2 × 60 × 40) / 100 = 48!',
    ),
    PscFactItem(
      title: 'Profit & Loss Shortcut',
      factMl: 'വാങ്ങിയ വില ₹400, വിറ്റ വില ₹500 ആയാൽ ലാഭശതമാനം = (100 / 400) × 100.',
      prompt: '₹400-ന് വാങ്ങി ₹500-ന് വിറ്റാൽ ലാഭശതമാനം എത്ര?',
      answer: '25 percent profit',
      options: ['25 percent profit', '20 percent', '100 percent'],
      tipMl: 'എപ്പോഴും വാങ്ങിയ വില (CP) അടിസ്ഥാനമാക്കി % കാണുക.',
    ),
    PscFactItem(
      title: 'Time & Work Shortcut',
      factMl: 'A 10 ദിവസത്തിലും B 15 ദിവസത്തിലും തീർത്താൽ ഒരുമിച്ച്: (A×B)/(A+B).',
      prompt: '10 ദിവസവും 15 ദിവസവും എടുക്കുന്നവർ ഒരുമിച്ച് എത്ര ദിവസം?',
      answer: '6 days together',
      options: ['6 days together', '12 days', '5 days'],
      tipMl: '(10 × 15) / 25 = 150 / 25 = 6 ദിവസം!',
    ),
    PscFactItem(
      title: 'Simple Interest Shortcut',
      factMl: 'I = (P × N × R) / 100.',
      prompt: '₹1000-ന് 10% നിരക്കിൽ 2 വർഷത്തെ സാധാരണ പലിശ?',
      answer: '200 Rupees interest',
      options: ['200 Rupees interest', '100 Rupees', '210 Rupees'],
      tipMl: 'ഒരു വർഷം ₹100 → 2 വർഷം ₹200.',
    ),
  ];

  static const List<PscFactItem> _mathsPoolB = [
    PscFactItem(
      title: 'Calendar Odd Days',
      factMl: 'ഒരു സാധാരണ വർഷത്തിൽ 1 ഒറ്റ ദിവസം (Odd day), അധിവർഷത്തിൽ 2 ഒറ്റ ദിവസം.',
      prompt: 'ഇന്ന് തിങ്കളാഴ്ച ആയാൽ 15 ദിവസത്തിന് ശേഷം ഏത് ദിവസം?',
      answer: 'Tuesday (15 mod 7 = 1)',
      options: ['Tuesday (15 mod 7 = 1)', 'Wednesday', 'Monday'],
      tipMl: 'ദിവസങ്ങളുടെ എണ്ണത്തെ 7 കൊണ്ട് ഹരിച്ച് ശിഷ്ടം കൂട്ടുക!',
    ),
    PscFactItem(
      title: 'Clock Angle Shortcut',
      factMl: 'കോണളവ് = |30H - (11/2)M|.',
      prompt: '3:00 മണിക്ക് സൂചികൾ തമ്മിലുള്ള കോൺ എത്ര ഡിഗ്രി?',
      answer: '90 degrees right angle',
      options: ['90 degrees right angle', '60 degrees', '120 degrees'],
      tipMl: 'ഓരോ മണിക്കൂർ വിടവും 30° ആണ്; 3 × 30 = 90°.',
    ),
    PscFactItem(
      title: 'Ratio Shortcut',
      factMl: 'A:B = 2:3, B:C = 3:5 ആയാൽ A:B:C = 2:3:5.',
      prompt: 'A:B = 1:2, B:C = 2:3 എങ്കിൽ A:C എത്ര?',
      answer: '1 ratio 3',
      options: ['1 ratio 3', '2 ratio 3', '1 ratio 2'],
      tipMl: 'B തുല്യമായതിനാൽ നേരിട്ട് എഴുതാം.',
    ),
    PscFactItem(
      title: 'Number Series Pattern',
      factMl: '2, 6, 12, 20, 30, ... (+4, +6, +8, +10, +12).',
      prompt: 'അടുത്ത സംഖ്യ ഏത്: 2, 6, 12, 20, 30, __?',
      answer: '42 next number',
      options: ['42 next number', '40', '44'],
      tipMl: '30 + 12 = 42!',
    ),
    PscFactItem(
      title: 'Train Speed Conversion',
      factMl: 'km/h-നെ m/s ആക്കാൻ 5/18 കൊണ്ട് ഗുണിക്കുക.',
      prompt: '72 km/h എന്നാൽ എത്ര m/s?',
      answer: '20 meters per second',
      options: ['20 meters per second', '25 m/s', '18 m/s'],
      tipMl: '72 × (5/18) = 4 × 5 = 20 m/s.',
    ),
  ];

  static const List<PscFactItem> _pyqPoolA = [
    PscFactItem(
      title: 'LDC Previous Question',
      factMl: 'കേരളത്തിലെ ആദ്യത്തെ ജലവൈദ്യുത പദ്ധതി പള്ളിവാസൽ (1940, ഇടുക്കി) ആണ്.',
      prompt: 'പള്ളിവാസൽ പദ്ധതി ഏത് നദിയിലാണ്?',
      answer: 'മുതിരപ്പുഴ (പെരിയാർ)',
      options: ['മുതിരപ്പുഴ (പെരിയാർ)', 'ചാലക്കുടിപ്പുഴ', 'പമ്പ'],
      tipMl: 'ഏറ്റവും വലിയ ജലവൈദ്യുത പദ്ധതി: ഇടുക്കി.',
    ),
    PscFactItem(
      title: 'Degree Level PYQ',
      factMl: 'ഇന്ത്യൻ ഭരണഘടന നിലവിൽ വന്നത് 1950 ജനുവരി 26-നാണ്; അംഗീകരിച്ചത് 1949 നവംബർ 26-നും.',
      prompt: 'ഭരണഘടനാ ദിനം (Constitution Day) എന്ന്?',
      answer: 'November 26 every year',
      options: ['November 26 every year', 'January 26', 'August 15'],
      tipMl: '1949 നവംബർ 26-ന്റെ ഓർമ്മയ്ക്കായി ആചരിക്കുന്നു.',
    ),
    PscFactItem(
      title: 'LGS Previous Question',
      factMl: 'കേരളത്തിലെ ആദ്യത്തെ ദേശീയോദ്യാനം ഇരവികുളം (1978, ഇടുക്കി) ആണ്.',
      prompt: 'വരയാടുകളുടെ (Nilgiri Tahr) ആവാസകേന്ദ്രം ഏത്?',
      answer: 'Eravikulam National Park',
      options: ['Eravikulam National Park', 'Periyar', 'Silent Valley'],
      tipMl: 'ആനമുടി ഇരവികുളം ദേശീയോദ്യാനത്തിലാണ്.',
    ),
    PscFactItem(
      title: 'Police Constable PYQ',
      factMl: 'മനുഷ്യന്റെ സാധാരണ ശരീര താപനില 37°C അല്ലെങ്കിൽ 98.6°F ആണ്.',
      prompt: 'രക്തസമ്മർദ്ദം അളക്കുന്ന ഉപകരണം:',
      answer: 'Sphygmomanometer device',
      options: ['Sphygmomanometer device', 'Thermometer', 'Barometer'],
      tipMl: 'സാധാരണ രക്തസമ്മർദ്ദം: 120/80 mmHg.',
    ),
    PscFactItem(
      title: 'Secretariat Assistant PYQ',
      factMl: 'ഇന്ത്യയിൽ ജി.എസ്.ടി (GST) നിലവിൽ വന്നത് 2017 ജൂലൈ 1-നാണ് (101-ാം ഭേദഗതി).',
      prompt: 'GST-യുമായി ബന്ധപ്പെട്ട ഭരണഘടനാ ഭേദഗതി:',
      answer: '101st Amendment 2017',
      options: ['101st Amendment 2017', '100th Amendment', '99th Amendment'],
      tipMl: 'GST നിലവിൽ വന്ന ആദ്യ സംസ്ഥാനം: ആസാം.',
    ),
  ];

  static const List<PscFactItem> _pyqPoolB = [
    PscFactItem(
      title: 'Kerala Renaissance PYQ',
      factMl: 'നായർ സർവ്വീസ് സൊസൈറ്റി (NSS) 1914 ഒക്ടോബർ 31-ന് മന്നത്ത് പത്മനാഭൻ സ്ഥാപിച്ചു.',
      prompt: 'NSS-ന്റെ ആസ്ഥാനം എവിടെയാണ്?',
      answer: 'Perunna Changanassery',
      options: ['Perunna Changanassery', 'Varkala Sivagiri', 'Aluva'],
      tipMl: 'മന്നത്ത് പത്മനാഭനെ "ഭാരതകേസരി" എന്ന് വിശേഷിപ്പിച്ചു.',
    ),
    PscFactItem(
      title: 'Science PYQ',
      factMl: 'ഭൂവൽക്കത്തിൽ ഏറ്റവും കൂടുതലുള്ള ലോഹം അലുമിനിയവും മൂലകം ഓക്സിജനുമാണ്.',
      prompt: 'അന്തരീക്ഷത്തിൽ ഏറ്റവും കൂടുതലുള്ള വാതകം:',
      answer: 'Nitrogen 78 percent',
      options: ['Nitrogen 78 percent', 'Oxygen 21%', 'Argon 0.9%'],
      tipMl: 'ഓക്സിജൻ: 21%, കാർബൺ ഡൈ ഓക്സൈഡ്: 0.03%.',
    ),
    PscFactItem(
      title: 'Indian Geography PYQ',
      factMl: 'ഇന്ത്യയിലെ ഏറ്റവും ഉയരം കൂടിയ കൊടുമുടി K2 (ഗോഡ്വിൻ ഓസ്റ്റിൻ) ആണ്.',
      prompt: 'ദക്ഷിണേന്ത്യയിലെ ഏറ്റവും ഉയരം കൂടിയ കൊടുമുടി:',
      answer: 'Anamudi 2695 meters',
      options: ['Anamudi 2695 meters', 'Doddabetta', 'Agasthyakoodam'],
      tipMl: 'ഇടുക്കി ജില്ലയിലെ ദേവികുളം താലൂക്കിലാണ് ആനമുടി.',
    ),
    PscFactItem(
      title: 'Computer PYQ',
      factMl: 'WWW (World Wide Web) കണ്ടുപിടിച്ചത് ടിം ബെർണേഴ്സ് ലീ ആണ്.',
      prompt: 'കമ്പ്യൂട്ടറിന്റെ പിതാവ് എന്നറിയപ്പെടുന്നത്:',
      answer: 'Charles Babbage',
      options: ['Charles Babbage', 'Alan Turing', 'Tim Berners Lee'],
      tipMl: 'ആദ്യ പ്രോഗ്രാമർ: അഡാ ലവ്ലേസ്.',
    ),
    PscFactItem(
      title: 'Awards & Honors PYQ',
      factMl: 'ആദ്യ ജ്ഞാനപീഠ പുരസ്കാര ജേതാവ് ജി. ശങ്കരക്കുറുപ്പ് ആണ് (1965, ഓടക്കുഴൽ).',
      prompt: 'കേരളത്തിലെ രണ്ടാമത്തെ ജ്ഞാനപീഠ ജേതാവ്:',
      answer: 'S K Pottekkatt',
      options: ['S K Pottekkatt', 'Thakazhi', 'M T Vasudevan Nair'],
      tipMl: 'തകഴി, എം.ടി., ഒ.എൻ.വി., അക്കിത്തം എന്നിവർക്കും ജ്ഞാനപീഠം ലഭിച്ചു.',
    ),
  ];
}
