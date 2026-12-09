// 🏆 Kerala PSC 90-Day Master Track — Days 31 to 60 Unique Content
// 100% unique, non-repeating syllabus items across Days 31–60 (LDC / LGS / Degree Level).
import 'psc_90day_curriculum_data.dart';

class _DayBundle {
  final List<PscFactItem> story;
  final List<PscFactItem> wordBank;
  final List<PscFactItem> statementFixer;
  final List<PscFactItem> maths;
  final List<PscFactItem> pyq;
  final List<PscFactItem> malayalam;
  final List<PscFactItem> englishDaily;
  final List<PscMatchPair> matchPairs;

  const _DayBundle({
    required this.story,
    required this.wordBank,
    required this.statementFixer,
    required this.maths,
    required this.pyq,
    required this.malayalam,
    required this.englishDaily,
    required this.matchPairs,
  });
}

class PscDays31To60UniqueData {
  static List<PscFactItem>? getItemsForDay(int day, PscStepMode mode) {
    final bundle = _days[day];
    if (bundle == null) return null;
    switch (mode) {
      case PscStepMode.conceptStory:
      case PscStepMode.factMatcher:
        return bundle.story;
      case PscStepMode.wordBankBuilder:
        return bundle.wordBank;
      case PscStepMode.statementFixer:
        return bundle.statementFixer;
      case PscStepMode.mathsSprint:
        return bundle.maths;
      case PscStepMode.pyqAudio:
      case PscStepMode.citadelAttack:
      case PscStepMode.omrGate:
        return bundle.pyq;
      case PscStepMode.malayalamDaily:
        return bundle.malayalam;
      case PscStepMode.englishDaily:
        return bundle.englishDaily;
    }
  }

  static List<PscMatchPair>? getMatchPairsForDay(int day) {
    return _days[day]?.matchPairs;
  }

  static const Map<int, _DayBundle> _days = {
    31: _day31,
    32: _day32,
    33: _day33,
    34: _day34,
    35: _day35,
    36: _day36,
    37: _day37,
    38: _day38,
    39: _day39,
    40: _day40,
    41: _day41,
    42: _day42,
    43: _day43,
    44: _day44,
    45: _day45,
    46: _day46,
    47: _day47,
    48: _day48,
    49: _day49,
    50: _day50,
    51: _day51,
    52: _day52,
    53: _day53,
    54: _day54,
    55: _day55,
    56: _day56,
    57: _day57,
    58: _day58,
    59: _day59,
    60: _day60,
  };

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 31: IT Act 2000, Cyber Law & Kerala E-Governance
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day31 = _DayBundle(
    story: [
      PscFactItem(
        title: 'വിവരസാങ്കേതിക നിയമം 2000 (IT Act 2000)',
        factMl: 'ഇന്ത്യയിൽ ഇലക്ട്രോണിക് ഇടപാടുകൾക്കും സൈബർ കുറ്റകൃത്യങ്ങൾക്കും നിയമസാധുത നൽകുന്ന IT Act 2000 ഒക്ടോബർ 17-നാണ് നിലവിൽ വന്നത്.',
        prompt: 'IT Act 2000-ലെ സെക്ഷൻ 66F എന്തിനെ സംബന്ധിച്ചാണ്?',
        answer: 'സൈബർ ഭീകരവാദം (Cyber Terrorism)',
        options: [
          'സൈബർ ഭീകരവാദം (Cyber Terrorism)',
          'ഐഡന്റിറ്റി തെഫ്റ്റ് (Identity Theft)',
          'ഡിജിറ്റൽ സിഗ്നേച്ചർ',
        ],
        tipMl: 'Section 66C = Identity Theft, 66D = Cheating by personation, 66F = Cyber Terrorism.',
      ),
      PscFactItem(
        title: 'കേരളത്തിലെ ഇ-ഗവേണൻസ് പദ്ധതികൾ',
        factMl: 'ഇന്ത്യയിലെ ആദ്യ സമ്പൂർണ്ണ ഇ-സാക്ഷരതാ ജില്ല മലപ്പുറമാണ് (അക്ഷയ പദ്ധതി 2002). ആദ്യ കമ്പ്യൂട്ടർ സാക്ഷരതാ പഞ്ചായത്ത് ചമ്രവട്ടം (തൃപ്രങ്ങോട്).',
        prompt: 'കേരള സർക്കാരിന്റെ അക്ഷയ പദ്ധതി (Akshaya) 2002-ൽ ഏത് ജില്ലയിലാണ് പരീക്ഷണാടിസ്ഥാനത്തിൽ ആരംഭിച്ചത്?',
        answer: 'മലപ്പുറം',
        options: ['മലപ്പുറം', 'എറണാകുളം', 'തിരുവനന്തപുരം', 'കണ്ണൂർ'],
        tipMl: '2002 നവംബർ 18-ന് എ.പി.ജെ. അബ്ദുൽ കലാം അക്ഷയ പദ്ധതി ഉദ്ഘാടനം ചെയ്തു.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'സൈബർ സുരക്ഷാ ഏജൻസികൾ',
        factMl: 'ഇന്ത്യയിലെ സൈബർ ആക്രമണങ്ങൾ തടയാനുള്ള ദേശീയ നോഡൽ ഏജൻസിയാണ് CERT-In (Indian Computer Emergency Response Team, 2004).',
        prompt: 'IT Act 2000-ലെ ഏത് സെക്ഷനാണ് സുപ്രീം കോടതി 2015-ൽ (ശ്രേയാ സിംഗാൾ കേസ്) റദ്ദാക്കിയത്?',
        answer: 'സെക്ഷൻ 66A',
        options: ['സെക്ഷൻ 66A', 'സെക്ഷൻ 43', 'സെക്ഷൻ 67', 'സെക്ഷൻ 72'],
        tipMl: 'Shreya Singhal vs Union of India (2015) കേസിലാണ് Section 66A റദ്ദാക്കിയത്.',
      ),
      PscFactItem(
        title: 'സൈബർ ആക്രമണ രീതികൾ',
        factMl: 'വ്യാജ ഇമെയിലുകളോ വെബ്സൈറ്റുകളോ വഴി പാസ്‌വേഡും ബാങ്ക് വിവരങ്ങളും തട്ടിയെടുക്കുന്ന രീതിയാണ് Phishing.',
        prompt: 'ഉപയോക്താവിന്റെ ഫയലുകൾ എൻക്രിപ്റ്റ് ചെയ്ത് പണം ആവശ്യപ്പെടുന്ന മാൽവെയർ ഏത്?',
        answer: 'Ransomware',
        options: ['Ransomware', 'Spyware', 'Adware', 'Rootkit'],
        tipMl: 'WannaCry (2017) ലോകപ്രശസ്തമായ ഒരു Ransomware ആക്രമണമായിരുന്നു.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'IT Act & സൈബർ നിയമം',
        factMl: 'IT Act 2000 ഭേദഗതി ചെയ്തത് 2008-ലാണ് (നിലവിൽ വന്നത് 2009 ഒക്ടോബർ 27).',
        prompt: 'താഴെ പറയുന്നവയിൽ തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'IT Act 2000 ജമ്മു-കാശ്മീരിന് ബാധകമല്ലായിരുന്നു',
        options: [
          'IT Act 2000 ഒക്ടോബർ 17, 2000-ന് നിലവിൽ വന്നു',
          'IT Act 2000 ജമ്മു-കാശ്മീരിന് ബാധകമല്ലായിരുന്നു',
          '2008 ഭേദഗതിയിലൂടെ ഇലക്ട്രോണിക് സിഗ്നേച്ചർ ഉൾപ്പെടുത്തി',
        ],
        tipMl: 'IT Act 2000 തുടക്കം മുതൽ ജമ്മു-കാശ്മീർ ഉൾപ്പെടെ ഇന്ത്യ മുഴുവൻ ബാധകമായിരുന്നു.',
      ),
      PscFactItem(
        title: 'കേരള ഇ-ഗവേണൻസ്',
        factMl: 'SPARK ശമ്പള ബില്ലിംഗ് സംവിധാനവും, FRIENDS (Fast, Reliable, Instant, Efficient Network for Disbursement of Services) ബിൽ പേയ്മെന്റ് സംവിധാനവുമാണ്.',
        prompt: 'ചേരാത്ത ജോഡി കണ്ടെത്തുക:',
        answer: 'e-Grantz — ഭൂരേഖാ സംവിധാനം',
        options: [
          'PEARL — രജിസ്ട്രേഷൻ വകുപ്പ്',
          'SPARK — ജീവനക്കാരുടെ ശമ്പള സംവിധാനം',
          'e-Grantz — ഭൂരേഖാ സംവിധാനം',
        ],
        tipMl: 'e-Grantz സ്കോളർഷിപ്പ് വിതരണത്തിനുള്ള പോർട്ടലാണ്; ഭൂരേഖയ്ക്ക് Relis/e-Rekha ഉപയോഗിക്കുന്നു.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'ബൈനറി പരിവർത്തനം (Binary Conversion)',
        factMl: 'കമ്പ്യൂട്ടർ ഡാറ്റ 0, 1 എന്നീ ബൈനറി അക്കങ്ങളിലാണ് സൂക്ഷിക്കുന്നത്. 1 Byte = 8 Bits.',
        prompt: 'ദശാംശ സംഖ്യയായ 25-ന്റെ ബൈനറി രൂപം ഏത്?',
        answer: '11001',
        options: ['11001', '10101', '11010'],
        tipMl: '16 + 8 + 0 + 0 + 1 = 25 → 11001.',
      ),
      PscFactItem(
        title: 'ഡാറ്റാ ട്രാൻസ്ഫർ നിരക്ക്',
        factMl: 'വേഗത = ദൂരം / സമയം; അതുപോലെ ഡാറ്റ = വേഗത × സമയം.',
        prompt: 'സെക്കൻഡിൽ 8 MB വേഗതയിൽ ഡൗൺലോഡ് ചെയ്താൽ 400 MB ഫയൽ എത്ര സെക്കൻഡിൽ ലഭിക്കും?',
        answer: '50 സെക്കൻഡ്',
        options: ['50 സെക്കൻഡ്', '45 സെക്കൻഡ്', '60 സെക്കൻഡ്'],
        tipMl: '400 / 8 = 50 സെക്കൻഡ്.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • സൈബർ അപ്പലേറ്റ് ട്രൈബ്യൂണൽ',
        factMl: '2017-ലെ ഫിനാൻസ് ആക്ട് പ്രകാരം Cyber Appellate Tribunal-നെ TDSAT-ൽ ലയിപ്പിച്ചു.',
        prompt: 'ഇന്ത്യയിലെ ആദ്യ സൈബർ പോലീസ് സ്റ്റേഷൻ സ്ഥാപിതമായ നഗരം ഏത്?',
        answer: 'ബംഗളൂരു',
        options: ['ബംഗളൂരു', 'ഹൈദരാബാദ്', 'മുംബൈ'],
        tipMl: '2001-ൽ ബംഗളൂരുവിൽ ഇന്ത്യയിലെ ആദ്യ സൈബർ ക്രൈം പോലീസ് സ്റ്റേഷൻ ആരംഭിച്ചു.',
      ),
      PscFactItem(
        title: 'PYQ • കേരളത്തിലെ ഇ-സേവനങ്ങൾ',
        factMl: 'ഇന്ത്യയിലെ ആദ്യത്തെ സമ്പൂർണ്ണ ഇ-ഗവേണൻസ് സംസ്ഥാനമായി 2023 മെയ് മാസത്തിൽ കേരളം പ്രഖ്യാപിക്കപ്പെട്ടു.',
        prompt: 'കേരളത്തിലെ വില്ലേജ് ഓഫീസ് സേവനങ്ങൾക്കായുള്ള ഇ-ഗവേണൻസ് പോർട്ടൽ ഏത്?',
        answer: 'e-District',
        options: ['e-District', 'e-Courts', 'e-Shram'],
        tipMl: 'ജാതി, വരുമാന, നേറ്റിവിറ്റി സർട്ടിഫിക്കറ്റുകൾ e-District വഴി ലഭിക്കുന്നു.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • പര്യായപദം',
        factMl: 'കമ്പ്യൂട്ടർ എന്നതിന് "സംഗണകം" എന്നും ഇന്റർനെറ്റിന് "അന്തർജാലം" എന്നും മലയാളത്തിൽ പറയുന്നു.',
        prompt: '"വിദ്യുത്" എന്ന വാക്കിന്റെ പര്യായപദമല്ലാത്തത് ഏത്?',
        answer: 'തരംഗം',
        options: ['തരംഗം', 'ചഞ്ചല', 'സൗദാമിനി'],
        tipMl: 'ചഞ്ചല, സൗദാമിനി, മിന്നൽ എന്നിവ വിദ്യുത് (മിന്നൽ) പര്യായങ്ങളാണ്; തരംഗം = തിരമാല.',
      ),
      PscFactItem(
        title: 'മലയാളം • വിപരീതപദം',
        factMl: 'ഉപസർഗ്ഗങ്ങൾ ചേർത്ത് വിപരീതപദങ്ങൾ ഉണ്ടാക്കാം (ഉദാ: സാധു × അസാധു).',
        prompt: '"സുഗമം" എന്നതിന്റെ വിപരീതപദം ഏത്?',
        answer: 'ദുർഗ്ഗമം',
        options: ['ദുർഗ്ഗമം', 'നിർഗ്ഗമം', 'ആഗമം'],
        tipMl: 'സു (നല്ല/എളുപ്പമുള്ള) × ദുർ (പ്രയാസമുള്ള) → സുഗമം × ദുർഗ്ഗമം.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Phrasal Verbs',
        factMl: '"Log in" = enter a system; "Back up" = make a copy of data; "Break into" = enter illegally.',
        prompt: 'Hackers tried to ___ the bank server last night.',
        answer: 'break into',
        options: ['break into', 'break out', 'break down'],
        tipMl: 'Break into = enter by force or illegally.',
      ),
      PscFactItem(
        title: 'English • Prepositions',
        factMl: 'Use "access to" (noun) and "comply with" (verb).',
        prompt: 'Every digital platform must comply ___ the cyber laws.',
        answer: 'with',
        options: ['with', 'to', 'by'],
        tipMl: 'Comply always takes the preposition "with".',
      ),
    ],
    matchPairs: [
      PscMatchPair('സെക്ഷൻ 66A', 'ശ്രേയാ സിംഗാൾ കേസ്'),
      PscMatchPair('അക്ഷയ പദ്ധതി', 'മലപ്പുറം (2002)'),
      PscMatchPair('CERT-In', 'സൈബർ സുരക്ഷാ നോഡൽ ഏജൻസി'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 32: Right to Information (RTI Act 2005), Lokpal & Lokayukta
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day32 = _DayBundle(
    story: [
      PscFactItem(
        title: 'വിവരാവകാശ നിയമം 2005 (RTI Act 2005)',
        factMl: 'വിവരാവകാശ നിയമം 2005 ജൂൺ 15-ന് രാഷ്ട്രപതി ഒപ്പുവെക്കുകയും 2005 ഒക്ടോബർ 12-ന് രാജ്യവ്യാപകമായി നിലവിൽ വരുകയും ചെയ്തു.',
        prompt: 'RTI നിയമപ്രകാരം ഒരു വ്യക്തിയുടെ ജീവനെയോ സ്വാതന്ത്ര്യത്തെയോ ബാധിക്കുന്ന വിവരം എത്ര സമയത്തിനുള്ളിൽ നൽകണം?',
        answer: '48 മണിക്കൂർ',
        options: ['48 മണിക്കൂർ', '24 മണിക്കൂർ', '15 ദിവസം', '30 ദിവസം'],
        tipMl: 'സാധാരണ വിവരം = 30 ദിവസം; മൂന്നാം കക്ഷി വിവരം = 40 ദിവസം; ജീവൻ/സ്വാതന്ത്ര്യം = 48 മണിക്കൂർ.',
      ),
      PscFactItem(
        title: 'ലോക്പാൽ ആൻഡ് ലോകായുക്ത നിയമം 2013',
        factMl: 'അഴിമതി തടയുന്നതിനായി കേന്ദ്രത്തിൽ ലോക്പാലും സംസ്ഥാനങ്ങളിൽ ലോകായുക്തയും പ്രവർത്തിക്കുന്നു. ലോകത്തിലെ ആദ്യ ഓംബുഡ്‌സ്മാൻ സ്വീഡനിൽ (1809) രൂപീകൃതമായി.',
        prompt: 'ഇന്ത്യയിലെ ആദ്യത്തെ ലോക്പാൽ ചെയർമാൻ ആരായിരുന്നു?',
        answer: 'ജസ്റ്റിസ് പിനാകി ചന്ദ്ര ഘോഷ്',
        options: [
          'ജസ്റ്റിസ് പിനാകി ചന്ദ്ര ഘോഷ്',
          'ജസ്റ്റിസ് എ.എം. ഖാൻവിൽക്കർ',
          'ജസ്റ്റിസ് ദീപക് മിശ്ര',
        ],
        tipMl: '2019-ൽ ജസ്റ്റിസ് പി.സി. ഘോഷ് ആദ്യ ലോക്പാലായി നിയമിതനായി; നിലവിൽ ജസ്റ്റിസ് എ.എം. ഖാൻവിൽക്കർ.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'കേന്ദ്ര വിവരാവകാശ കമ്മീഷൻ (CIC)',
        factMl: '2019-ലെ RTI ഭേദഗതി പ്രകാരം മുഖ്യ വിവരാവകാശ കമ്മീഷണറുടെയും അംഗങ്ങളുടെയും കാലാവധി കേന്ദ്ര സർക്കാർ നിശ്ചയിക്കുന്നതായി മാറ്റി (പഴയത് 5 വർഷം / 65 വയസ്സ്).',
        prompt: 'ഇന്ത്യയിലെ ആദ്യ മുഖ്യ വിവരാവകാശ കമ്മീഷണർ (Chief Information Commissioner) ആര്?',
        answer: 'വജാഹത് ഹബീബുള്ള',
        options: [
          'വജാഹത് ഹബീബുള്ള',
          'ദീപക് സന്ധു',
          'ഹീരാലാൽ സമാരിയ',
          'യശ്വർദ്ധൻ കുമാർ സിൻഹ',
        ],
        tipMl: 'ആദ്യ വനിതാ CIC ദീപക് സന്ധു ആണ്.',
      ),
      PscFactItem(
        title: 'കേരളത്തിലെ വിവരാവകാശ കമ്മീഷനും ലോകായുക്തയും',
        factMl: 'കേരള ലോകായുക്ത ആക്ട് 1999-ൽ നിലവിൽ വന്നു (1998 നവംബർ 15 മുതൽ പ്രാബല്യം).',
        prompt: 'കേരളത്തിലെ ആദ്യ മുഖ്യ വിവരാവകാശ കമ്മീഷണർ ആര്?',
        answer: 'പാലാട്ട് മോഹൻദാസ്',
        options: [
          'പാലാട്ട് മോഹൻദാസ്',
          'വിൻസൻ എം. പോൾ',
          'വിശ്വാസ് മേത്ത',
          'സിബി മാത്യൂസ്',
        ],
        tipMl: '2005 ഡിസംബർ 19-ന് കേരള സംസ്ഥാന വിവരാവകാശ കമ്മീഷൻ രൂപീകൃതമായി.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'RTI അപേക്ഷാ നിയമങ്ങൾ',
        factMl: 'RTI അപേക്ഷയ്ക്ക് സാധാരണ ഫീസ് 10 രൂപയാണ്; BPL വിഭാഗത്തിന് ഫീസ് ഇല്ല. അപ്പീൽ നൽകുന്നതിന് ഫീസ് ഇല്ല.',
        prompt: 'RTI നിയമവുമായി ബന്ധപ്പെട്ട് തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'വിവരം ആവശ്യപ്പെടുന്ന കാരണം അപേക്ഷയിൽ നിർബന്ധമായി എഴുതണം',
        options: [
          'വിവരം ആവശ്യപ്പെടുന്ന കാരണം അപേക്ഷയിൽ നിർബന്ധമായി എഴുതണം',
          'BPL വിഭാഗക്കാർക്ക് അപേക്ഷാ ഫീസ് സൗജന്യമാണ്',
          'ഒന്നാം അപ്പീൽ 30 ദിവസത്തിനുള്ളിൽ നൽകണം',
        ],
        tipMl: 'Section 6(2) പ്രകാരം വിവരം തേടുന്നതിനുള്ള കാരണം വ്യക്തമാക്കേണ്ടതില്ല.',
      ),
      PscFactItem(
        title: 'ലോകായുക്ത & ലോക്പാൽ വസ്തുതകൾ',
        factMl: '1971-ൽ മഹാരാഷ്ട്രയിലാണ് ഇന്ത്യയിൽ ആദ്യമായി ലോകായുക്ത നിലവിൽ വന്നത് (ആദ്യം നിയമം പാസാക്കിയത് ഒഡീഷ 1970).',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'ഒഡീഷയിലാണ് ഇന്ത്യയിൽ ആദ്യമായി ലോകായുക്ത നിലവിൽ വന്നത്',
        options: [
          'ലോക്പാൽ എന്ന പദം നിർദ്ദേശിച്ചത് എൽ.എം. സിംഗ്വി ആണ്',
          'ഒഡീഷയിലാണ് ഇന്ത്യയിൽ ആദ്യമായി ലോകായുക്ത നിലവിൽ വന്നത്',
          'അഡ്മിനിസ്ട്രേറ്റീവ് റിഫോംസ് കമ്മീഷൻ (1966) ലോക്പാൽ ശുപാർശ ചെയ്തു',
        ],
        tipMl: 'നിയമം പാസാക്കിയത് ഒഡീഷ (1970) ആണെങ്കിലും പ്രാവർത്തികമാക്കിയത് മഹാരാഷ്ട്ര (1971) ആണ്.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'ദിവസങ്ങളുടെ കണക്ക് (Calendar)',
        factMl: 'ഒരാഴ്ചയിൽ 7 ദിവസങ്ങൾ ഉള്ളതിനാൽ, ആകെ ദിവസങ്ങളെ 7 കൊണ്ട് ഹരിച്ച് ശിഷ്ടം (Odd days) കണ്ടെത്തുക.',
        prompt: '2005 ഒക്ടോബർ 12 ബുധനാഴ്ചയായിരുന്നെങ്കിൽ 2006 ഒക്ടോബർ 12 ഏത് ദിവസമായിരിക്കും?',
        answer: 'വ്യാഴം',
        options: ['വ്യാഴം', 'വെള്ളി', 'ചൊവ്വ'],
        tipMl: '2006 സാധാരണ വർഷമായതിനാൽ 1 odd day → ബുധൻ + 1 = വ്യാഴം.',
      ),
      PscFactItem(
        title: 'ശതമാനവും പിഴയും',
        factMl: 'RTI സെക്ഷൻ 20 പ്രകാരം വിവരം വൈകിപ്പിച്ചാൽ പ്രതിദിനം ₹250 വീതം പരമാവധി ₹25,000 പിഴ ചുമത്താം.',
        prompt: 'പ്രതിദിനം ₹250 പിഴ നിരക്കിൽ 24 ദിവസത്തെ വൈകലിന് എത്ര രൂപ പിഴ ഈടാക്കും?',
        answer: '₹6,000',
        options: ['₹6,000', '₹5,000', '₹7,500'],
        tipMl: '250 × 24 = 6000 രൂപ.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • RTI നിയമത്തിലെ പട്ടികകൾ',
        factMl: 'RTI Act 2005-ൽ 6 അധ്യായങ്ങളും 31 വകുപ്പുകളും 2 പട്ടികകളും (Schedules) ഉണ്ട്.',
        prompt: 'ലോകത്ത് ആദ്യമായി വിവരാവകാശ നിയമം നടപ്പിലാക്കിയ രാജ്യം ഏത്?',
        answer: 'സ്വീഡൻ',
        options: ['സ്വീഡൻ', 'അമേരിക്ക', 'നോർവേ'],
        tipMl: '1766-ൽ സ്വീഡനിലാണ് Freedom of Press Act വഴി ആദ്യ വിവരാവകാശം നിലവിൽ വന്നത്.',
      ),
      PscFactItem(
        title: 'PYQ • കേരളത്തിലെ ലോക്‌സഭാ/വിവരാവകാശം',
        factMl: 'RTI Act-ലെ Section 8 വിവരങ്ങൾ വെളിപ്പെടുത്തുന്നതിൽ നിന്നുള്ള ഇളവുകളെ (Exemptions) പ്രതിപാദിക്കുന്നു.',
        prompt: 'കേരളത്തിലെ ആദ്യ ലോകായുക്ത ആരായിരുന്നു?',
        answer: 'ജസ്റ്റിസ് പി.സി. ബാലകൃഷ്ണ മേനോൻ',
        options: [
          'ജസ്റ്റിസ് പി.സി. ബാലകൃഷ്ണ മേനോൻ',
          'ജസ്റ്റിസ് സിറിയക് ജോസഫ്',
          'ജസ്റ്റിസ് പയസ് സി. കുര്യാക്കോസ്',
        ],
        tipMl: '1999-ൽ ജസ്റ്റിസ് പി.സി. ബാലകൃഷ്ണ മേനോൻ ആദ്യ കേരള ലോകായുക്തയായി.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • സമാസം',
        factMl: 'വിഭക്തിപ്രത്യയങ്ങൾ ലോപിച്ചുണ്ടാകുന്ന സമാസമാണ് തത്പുരുഷൻ (ഉദാ: രാജാവിന്റെ പുത്രൻ = രാജപുത്രൻ).',
        prompt: '"വിവരാവകാശം" എന്ന പദം വിഗ്രഹിച്ചെഴുതുന്നത് എങ്ങനെ?',
        answer: 'വിവരത്തിനുള്ള അവകാശം',
        options: [
          'വിവരത്തിനുള്ള അവകാശം',
          'വിവരവും അവകാശവും',
          'വിവരമാകുന്ന അവകാശം',
        ],
        tipMl: 'ചതുർത്ഥി/ഉദ്ദേശികാ തത്പുരുഷ സമാസത്തിന് ഉദാഹരണമാണ്.',
      ),
      PscFactItem(
        title: 'മലയാളം • ശരിയായ പദം',
        factMl: 'അക്ഷരശുദ്ധി പരിശോധിക്കുമ്പോൾ സംസ്കൃത/തത്സമ പദങ്ങളിലെ മഹാഭ്രാണവും കൂട്ടക്ഷരവും ശ്രദ്ധിക്കുക.',
        prompt: 'താഴെ പറയുന്നവയിൽ ശരിയായ പദം ഏത്?',
        answer: 'സുതാര്യത',
        options: ['സുതാര്യത', 'സുധാര്യത', 'സൂതാര്യത'],
        tipMl: 'സു + താര്യത = സുതാര്യത (Transparency).',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Idioms',
        factMl: '"Above board" means honest and open; "Under the table" means secret/bribery.',
        prompt: 'The officer’s dealings were completely ___.',
        answer: 'above board',
        options: ['above board', 'at sea', 'under the weather'],
        tipMl: 'Above board = transparent, legitimate, without concealment.',
      ),
      PscFactItem(
        title: 'English • Active to Passive',
        factMl: 'Simple past passive: was/were + V3.',
        prompt: 'Choose the passive voice: "Parliament passed the RTI Act."',
        answer: 'The RTI Act was passed by Parliament.',
        options: [
          'The RTI Act was passed by Parliament.',
          'The RTI Act is passed by Parliament.',
          'The RTI Act has passed by Parliament.',
        ],
        tipMl: '"passed" (V2) becomes "was passed".',
      ),
    ],
    matchPairs: [
      PscMatchPair('RTI പ്രാബല്യം', '2005 ഒക്ടോബർ 12'),
      PscMatchPair('സ്വീഡൻ', 'ആദ്യ ഓംബുഡ്‌സ്മാൻ (1809)'),
      PscMatchPair('സെക്ഷൻ 8 (RTI)', 'വിവര ഇളവുകൾ'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 33: Kerala Welfare Schemes, Kudumbashree & Nava Kerala Missions
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day33 = _DayBundle(
    story: [
      PscFactItem(
        title: 'കുടുംബശ്രീ മിഷൻ (Kudumbashree)',
        factMl: '1998 മെയ് 17-ന് മലപ്പുറത്ത് പ്രധാനമന്ത്രി അടൽ ബിഹാരി വാജ്‌പേയി ഉദ്ഘാടനം ചെയ്ത ദാരിദ്ര്യ നിർമ്മാർജ്ജന പദ്ധതിയാണ് കുടുംബശ്രീ.',
        prompt: 'കുടുംബശ്രീ മിഷൻ ഏത് ദാരിദ്ര്യ നിർമ്മാർജ്ജന മാതൃകയുടെ തുടർച്ചയാണ്?',
        answer: 'ആലപ്പുഴ-മലപ്പുറം മോഡൽ (CBO)',
        options: [
          'ആലപ്പുഴ-മലപ്പുറം മോഡൽ (CBO)',
          'ജയ്പൂർ മോഡൽ',
          'ഗാഡ്ഗിൽ മോഡൽ',
        ],
        tipMl: 'അയൽക്കൂട്ടങ്ങൾ (NHG), ADS, CDS എന്നീ മൂന്ന് തലങ്ങളിലാണ് കുടുംബശ്രീ പ്രവർത്തിക്കുന്നത്.',
      ),
      PscFactItem(
        title: 'നവകേരളം കർമ്മപദ്ധതി മിഷനുകൾ',
        factMl: 'ഭവനരഹിതർക്കായി LIFE മിഷൻ, ആരോഗ്യരംഗത്ത് ആർദ്രം മിഷൻ, പൊതുവിദ്യാഭ്യാസ സംരക്ഷണ യജ്ഞം, പരിസ്ഥിതിക്കായി ഹരിതകേരളം മിഷൻ എന്നിവ ആരംഭിച്ചു.',
        prompt: 'നവകേരളം പദ്ധതിയിലെ "LIFE" എന്നതിന്റെ പൂർണ്ണരൂപത്തിൽ "L" എന്തിനെ സൂചിപ്പിക്കുന്നു?',
        answer: 'Livelihood',
        options: ['Livelihood', 'Living', 'Literacy', 'Labour'],
        tipMl: 'LIFE = Livelihood Inclusion and Financial Empowerment.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'കേരളത്തിലെ ക്ഷേമ പദ്ധതികൾ',
        factMl: 'പ്രളയാനന്തര പുനർനിർമ്മാണത്തിനായി 2018-ൽ ആരംഭിച്ച പദ്ധതിയാണ് റീബിൽഡ് കേരള (Rebuild Kerala Initiative).',
        prompt: 'മാരകരോഗങ്ങളുള്ള കുട്ടികൾക്കായി കേരള സർക്കാർ നടപ്പാക്കുന്ന ചികിത്സാ പദ്ധതി ഏത്?',
        answer: 'താലോലം',
        options: ['താലോലം', 'സ്നേഹപൂർവ്വം', 'ആശ്വാസകിരണം', 'ശ്രുതിതരംഗം'],
        tipMl: 'താലോലം = 18 വയസ്സിൽ താഴെയുള്ള കുട്ടികളുടെ ചികിത്സ; ശ്രുതിതരംഗം = കോക്ലിയർ ഇംപ്ലാന്റേഷൻ.',
      ),
      PscFactItem(
        title: 'വനിതാ-ശിശു വികസന പദ്ധതികൾ',
        factMl: 'നിർഭയ കേസിന് ശേഷം കേരളത്തിൽ സ്ത്രീ സുരക്ഷയ്ക്കായി പിങ്ക് പോലീസ്, മിത്ര 181 ഹെൽപ്പ്‌ലൈൻ എന്നിവ ആരംഭിച്ചു.',
        prompt: 'അച്ഛനോ അമ്മയോ മരിച്ച നിർദ്ധനരായ കുട്ടികൾക്ക് വിദ്യാഭ്യാസ സഹായം നൽകുന്ന പദ്ധതി?',
        answer: 'സ്നേഹപൂർവ്വം',
        options: ['സ്നേഹപൂർവ്വം', 'കരുണ്യ', 'വയോമിത്രം', 'സുഭദ്രം'],
        tipMl: 'വയോമിത്രം = മുതിർന്ന പൗരന്മാർക്ക് സൗജന്യ ചികിത്സ; ആശ്വാസകിരണം = കിടപ്പുരോഗികളെ പരിചരിക്കുന്നവർക്ക് ധനസഹായം.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'കേരളത്തിലെ മിഷനുകൾ',
        factMl: 'ഹരിതകേരളം മിഷൻ ജലസംരക്ഷണം, മാലിന്യ സംസ്കരണം, ജൈവകൃഷി എന്നീ 3 മേഖലകളിൽ പ്രവർത്തിക്കുന്നു.',
        prompt: 'തെറ്റായ പ്രസ്താവന കണ്ടെത്തുക:',
        answer: 'ആർദ്രം മിഷൻ വിദ്യാഭ്യാസ രംഗത്തെ നവീകരണത്തിനുള്ളതാണ്',
        options: [
          'കുടുംബശ്രീയുടെ അയൽക്കൂട്ടങ്ങൾ NHG എന്നറിയപ്പെടുന്നു',
          'ആർദ്രം മിഷൻ വിദ്യാഭ്യാസ രംഗത്തെ നവീകരണത്തിനുള്ളതാണ്',
          'K-DISC യുവജനങ്ങളുടെ നൈപുണ്യ വികസനവുമായി ബന്ധപ്പെട്ടതാണ്',
        ],
        tipMl: 'ആർദ്രം മിഷൻ സർക്കാർ ആശുപത്രികളെ രോഗീ സൗഹൃദമാക്കാനുള്ള ആരോഗ്യ പദ്ധതിയാണ്.',
      ),
      PscFactItem(
        title: 'സാമൂഹ്യ സുരക്ഷാ പദ്ധതികൾ',
        factMl: 'കേരള സാമൂഹ്യ സുരക്ഷാ മിഷൻ 2008 ഒക്ടോബർ 14-ന് രൂപീകൃതമായി.',
        prompt: 'ചേരാത്ത ജോഡി ഏത്?',
        answer: 'മന്ദഹാസം — കേൾവിശക്തി സഹായ പദ്ധതി',
        options: [
          'മന്ദഹാസം — കേൾവിശക്തി സഹായ പദ്ധതി',
          'അനുയാത്ര — ഭിന്നശേഷി സൗഹൃദ പദ്ധതി',
          'വിശപ്പുരഹിത കേരളം — സൗജന്യ ഭക്ഷണ പദ്ധതി',
        ],
        tipMl: 'മന്ദഹാസം = വയോജനങ്ങൾക്ക് സൗജന്യ ദന്തൽ പ്രോസ്തെസിസ് (പല്ല് വെക്കൽ) പദ്ധതിയാണ്.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'ശരാശരി (Average)',
        factMl: 'ശരാശരി = ആകെ തുക / എണ്ണം.',
        prompt: 'ഒരു കുടുംബശ്രീ യൂണിറ്റിലെ 12 അംഗങ്ങളുടെ ശരാശരി സമ്പാദ്യം ₹1,500 ആണെങ്കിൽ ആകെ സമ്പാദ്യം എത്ര?',
        answer: '₹18,000',
        options: ['₹18,000', '₹16,500', '₹15,000'],
        tipMl: '12 × 1500 = ₹18,000.',
      ),
      PscFactItem(
        title: 'അനുപാതം (Ratio)',
        factMl: 'തുകയെ അനുപാതത്തിന്റെ ആകെ ഭാഗങ്ങൾ കൊണ്ട് ഹരിച്ച് ഒരു ഭാഗം കണ്ടെത്തുക.',
        prompt: '₹2,400 രണ്ട് പദ്ധതികൾക്കായി 3 : 5 എന്ന അനുപാതത്തിൽ വീതിച്ചാൽ വലിയ വിഹിതം എത്ര?',
        answer: '₹1,500',
        options: ['₹1,500', '₹900', '₹1,600'],
        tipMl: 'ആകെ ഭാഗം = 3 + 5 = 8; 1 ഭാഗം = 300; വലിയ വിഹിതം = 5 × 300 = ₹1,500.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • കേരളത്തിലെ പ്രഥമ നേട്ടങ്ങൾ',
        factMl: 'കേരളത്തിലെ ആദ്യ സമ്പൂർണ്ണ ഡിജിറ്റൽ സാക്ഷരത നേടിയ പഞ്ചായത്ത് പുല്ലമ്പാറ (തിരുവനന്തപുരം) ആണ്.',
        prompt: 'ഏഷ്യയിലെ ഏറ്റവും വലിയ വനിതാ കൂട്ടായ്മയായി അറിയപ്പെടുന്ന കേരളത്തിലെ പ്രസ്ഥാനം ഏത്?',
        answer: 'കുടുംബശ്രീ',
        options: ['കുടുംബശ്രീ', 'സാക്ഷരതാ മിഷൻ', 'കേരള ബാങ്ക്'],
        tipMl: 'കുടുംബശ്രീയുടെ ആപ്തവാക്യം: "കുടുംബശ്രീയിലൂടെ സമൂഹത്തിലേക്ക്".',
      ),
      PscFactItem(
        title: 'PYQ • തൊഴിലുറപ്പ് പദ്ധതികൾ',
        factMl: 'നഗരപ്രദേശങ്ങളിൽ തൊഴിൽ ഉറപ്പാക്കാൻ കേരളം ആരംഭിച്ച പദ്ധതിയാണ് അയ്യങ്കാളി നഗര തൊഴിലുറപ്പ് പദ്ധതി (2010).',
        prompt: 'അയ്യങ്കാളി നഗര തൊഴിലുറപ്പ് പദ്ധതി (AUEGS) ആരംഭിച്ച ഇന്ത്യയിലെ ആദ്യ സംസ്ഥാനം ഏത്?',
        answer: 'കേരളം',
        options: ['കേരളം', 'തമിഴ്നാട്', 'കർണ്ണാടക'],
        tipMl: 'ഗ്രാമീണ തൊഴിലുറപ്പ് MGNREGA (2006) മാതൃകയിൽ നഗരങ്ങൾക്കായി കേരളം നടപ്പാക്കി.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • തദ്ധിതം / കൃദന്തം',
        factMl: 'നാമത്തോട് പ്രത്യയം ചേർത്തുണ്ടാകുന്നത് തദ്ധിതവും ധാതുവിനോട് പ്രത്യയം ചേരുന്നത് കൃദന്തവുമാണ്.',
        prompt: '"നന്മ" എന്ന പദം ഏത് വിഭാഗത്തിൽപ്പെടുന്നു?',
        answer: 'തദ്ധിതം',
        options: ['തദ്ധിതം', 'കൃദന്തം', 'അവ്യയം'],
        tipMl: 'നല്ല + മൈ = നന്മ (ഗുണതദ്ധിതം).',
      ),
      PscFactItem(
        title: 'മലയാളം • പഴഞ്ചൊല്ല്',
        factMl: '"ഒരുമയുണ്ടെങ്കിൽ ഉലക്കമേലും കിടക്കാം" എന്നത് ഐക്യത്തിന്റെ പ്രാധാന്യം വ്യക്തമാക്കുന്നു.',
        prompt: '"കൈമെയ് മറന്ന്" എന്ന ശൈലിയുടെ അർത്ഥം?',
        answer: 'ആത്മാർത്ഥമായി / കഠിനമായി',
        options: ['ആത്മാർത്ഥമായി / കഠിനമായി', 'അലസമായി', 'ഭയത്തോടെ'],
        tipMl: 'സ്വന്തം സുഖദുഃഖങ്ങൾ മറന്ന് അധ്വാനിക്കുന്നതിനെ സൂചിപ്പിക്കുന്നു.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Collective Nouns',
        factMl: 'A "committee", "jury", or "team" takes a singular verb when acting as a single unit.',
        prompt: 'The welfare committee ___ submitted its annual report.',
        answer: 'has',
        options: ['has', 'have', 'were'],
        tipMl: 'Committee acting as one body ("its") → singular verb "has".',
      ),
      PscFactItem(
        title: 'English • Synonym',
        factMl: 'Alleviate = reduce pain or poverty; Aggravate = make worse.',
        prompt: 'Choose the closest synonym for "Eradicate":',
        answer: 'Eliminate',
        options: ['Eliminate', 'Encourage', 'Establish'],
        tipMl: 'Eradicate = completely destroy or put an end to (ഉന്മൂലനം ചെയ്യുക).',
      ),
    ],
    matchPairs: [
      PscMatchPair('താലോലം', 'കുട്ടികളുടെ ചികിത്സാ പദ്ധതി'),
      PscMatchPair('ശ്രുതിതരംഗം', 'കോക്ലിയർ ഇംപ്ലാന്റേഷൻ'),
      PscMatchPair('വയോമിത്രം', 'വയോജന ആരോഗ്യ പരിപാലനം'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 34: Union & State Budget, GST & Finance Commission
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day34 = _DayBundle(
    story: [
      PscFactItem(
        title: 'ഭരണഘടനയും ബജറ്റും (Art 112 & 202)',
        factMl: 'ഭരണഘടനയിൽ "ബജറ്റ്" എന്ന വാക്കിന് പകരം "Annual Financial Statement" (വാർഷിക ധനകാര്യ പ്രസ്താവന) എന്നാണ് ഉപയോഗിക്കുന്നത് (കേന്ദ്രം: Art 112, സംസ്ഥാനം: Art 202).',
        prompt: 'സ്വതന്ത്ര ഇന്ത്യയിലെ ആദ്യ കേന്ദ്ര ബജറ്റ് അവതരിപ്പിച്ചത് ആര്?',
        answer: 'ആർ.കെ. ഷണ്മുഖം ചെട്ടി',
        options: [
          'ആർ.കെ. ഷണ്മുഖം ചെട്ടി',
          'ജോൺ മത്തായി',
          'സി.ഡി. ദേശ്മുഖ്',
        ],
        tipMl: '1947 നവംബർ 26-ന് ഷണ്മുഖം ചെട്ടി ആദ്യ ബജറ്റും 1950-ൽ ജോൺ മത്തായി റിപ്പബ്ലിക് ഇന്ത്യയിലെ ആദ്യ ബജറ്റും അവതരിപ്പിച്ചു.',
      ),
      PscFactItem(
        title: 'ചരക്കു സേവന നികുതി (GST)',
        factMl: '101-ാം ഭരണഘടനാ ഭേദഗതിയിലൂടെ 2017 ജൂലൈ 1-ന് ഇന്ത്യയിൽ GST നിലവിൽ വന്നു. GST കൗൺസിലിനെക്കുറിച്ച് പ്രതിപാദിക്കുന്നത് Article 279A ആണ്.',
        prompt: 'GST ബിൽ ആദ്യമായി അംഗീകരിച്ച ഇന്ത്യൻ സംസ്ഥാനം ഏത്?',
        answer: 'അസം',
        options: ['അസം', 'ബീഹാർ', 'കേരളം', 'ഗുജറാത്ത്'],
        tipMl: 'ലോകത്ത് ആദ്യമായി GST നടപ്പാക്കിയത് ഫ്രാൻസ് (1954) ആണ്; ഇന്ത്യ കനേഡിയൻ (Dual GST) മാതൃക സ്വീകരിച്ചു.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'ധനകാര്യ കമ്മീഷൻ (Finance Commission)',
        factMl: 'ഭരണഘടനയുടെ Article 280 പ്രകാരം 5 വർഷത്തിലൊരിക്കൽ രാഷ്ട്രപതി ധനകാര്യ കമ്മീഷനെ നിയമിക്കുന്നു.',
        prompt: '16-ാം ധനകാര്യ കമ്മീഷൻ ചെയർമാനായി നിയമിതനായത് ആര്?',
        answer: 'ഡോ. അരവിന്ദ് പനഗരിയ',
        options: [
          'ഡോ. അരവിന്ദ് പനഗരിയ',
          'എൻ.കെ. സിംഗ്',
          'വൈ.വി. റെഡ്ഡി',
          'വിജയ് കേൽക്കർ',
        ],
        tipMl: '1-ാം ചെയർമാൻ = കെ.സി. നിയോഗി; 15-ാം ചെയർമാൻ = എൻ.കെ. സിംഗ്; 16-ാം ചെയർമാൻ = അരവിന്ദ് പനഗരിയ.',
      ),
      PscFactItem(
        title: 'ധനക്കമ്മിയും നികുതികളും',
        factMl: 'Revenue Deficit = Revenue Expenditure - Revenue Receipt. ധനക്കമ്മി (Fiscal Deficit) കുറയ്ക്കാൻ FRBM Act 2003 പാസാക്കി.',
        prompt: 'താഴെ പറയുന്നവയിൽ പ്രത്യക്ഷ നികുതി (Direct Tax) അല്ലാത്തത് ഏത്?',
        answer: 'കസ്റ്റംസ് ഡ്യൂട്ടി',
        options: [
          'കസ്റ്റംസ് ഡ്യൂട്ടി',
          'ആദായനികുതി',
          'കോർപ്പറേറ്റ് നികുതി',
          'സമ്പത്ത് നികുതി',
        ],
        tipMl: 'GST, Excise Duty, Customs Duty എന്നിവ പരോക്ഷ നികുതികളാണ് (Indirect Taxes).',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'ബജറ്റ് വസ്തുതകൾ',
        factMl: 'കേരളത്തിൽ ഏറ്റവും കൂടുതൽ തവണ ബജറ്റ് അവതരിപ്പിച്ചത് കെ.എം. മാണി (13 തവണ) ആണ്; കേന്ദ്രത്തിൽ മൊറാർജി ദേശായി (10 തവണ).',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'റെയിൽവേ ബജറ്റിനെ പൊതുബജറ്റിൽ ലയിപ്പിച്ചത് 2014-ലാണ്',
        options: [
          'കേരളത്തിലെ ആദ്യ ബജറ്റ് അവതരിപ്പിച്ചത് സി. അച്യുതമേനോൻ ആണ്',
          'റെയിൽവേ ബജറ്റിനെ പൊതുബജറ്റിൽ ലയിപ്പിച്ചത് 2014-ലാണ്',
          'മണി ബിൽ (Art 110) ലോക്‌സഭയിൽ മാത്രമേ അവതരിപ്പിക്കാനാകൂ',
        ],
        tipMl: 'ബിബേക് ദെബ്റോയ് കമ്മിറ്റി ശുപാർശ പ്രകാരം 2017-ലാണ് റെയിൽവേ ബജറ്റ് പൊതുബജറ്റിൽ ലയിപ്പിച്ചത്.',
      ),
      PscFactItem(
        title: 'GST കൗൺസിൽ ഘടന',
        factMl: 'കേന്ദ്ര ധനമന്ത്രിയാണ് GST കൗൺസിലിന്റെ അധ്യക്ഷൻ. ഇതിൽ കേന്ദ്രത്തിന് 1/3 വോട്ടവകാശവും സംസ്ഥാനങ്ങൾക്ക് 2/3 വോട്ടവകാശവുമാണുള്ളത്.',
        prompt: 'ചേരാത്തത് ഏത്?',
        answer: 'പെട്രോളിയം ഉൽപ്പന്നങ്ങൾ പൂർണ്ണമായും GST പരിധിയിലാണ്',
        options: [
          'GST കൗൺസിൽ അധ്യക്ഷൻ കേന്ദ്ര ധനമന്ത്രിയാണ്',
          'പെട്രോളിയം ഉൽപ്പന്നങ്ങൾ പൂർണ്ണമായും GST പരിധിയിലാണ്',
          'GST ബിൽ 122-ാം ഭരണഘടനാ ഭേദഗതി ബിൽ ആയിരുന്നു',
        ],
        tipMl: 'പെട്രോൾ, ഡീസൽ, മദ്യം എന്നിവ ഇപ്പോഴും GST പരിധിക്ക് പുറത്താണ്.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'നികുതിയും വിലയും (GST Calculation)',
        factMl: 'വില്പന വില = അടിസ്ഥാന വില + നികുതി.',
        prompt: '₹2,000 വിലയുള്ള ഒരു വസ്തുവിന് 18% GST ചുമത്തിയാൽ ഉപഭോക്താവ് നൽകേണ്ട ആകെ തുക എത്ര?',
        answer: '₹2,360',
        options: ['₹2,360', '₹2,180', '₹2,400'],
        tipMl: '2000 × 18/100 = 360; ആകെ = 2000 + 360 = ₹2,360.',
      ),
      PscFactItem(
        title: 'കമ്മി കണക്കാക്കൽ',
        factMl: 'വരുമാനം കുറയുമ്പോഴുണ്ടാകുന്ന അന്തരം ശതമാനത്തിൽ കാണാൻ (കമ്മി / ചെലവ്) × 100 ചെയ്യുക.',
        prompt: 'വരവ് ₹850 കോടിയും ചെലവ് ₹1,000 കോടിയുമാണെങ്കിൽ ചെലവിന്റെ എത്ര ശതമാനമാണ് കമ്മി?',
        answer: '15%',
        options: ['15%', '17.6%', '12%'],
        tipMl: 'കമ്മി = 150; (150 / 1000) × 100 = 15%.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • സീറോ ബേസ് ബജറ്റിംഗ്',
        factMl: 'മുൻവർഷത്തെ ചെലവുകൾ പരിഗണിക്കാതെ ഓരോ വർഷവും പൂജ്യത്തിൽ നിന്ന് ആരംഭിക്കുന്ന ബജറ്റ് രീതിയാണ് Zero-Based Budgeting (പീറ്റർ പെയർ).',
        prompt: 'ഇന്ത്യയിൽ ജെൻഡർ ബജറ്റിംഗ് (Gender Budgeting) ഔദ്യോഗികമായി ആരംഭിച്ച വർഷം ഏത്?',
        answer: '2005–06',
        options: ['2005–06', '2001–02', '2010–11'],
        tipMl: '2005-06 കേന്ദ്ര ബജറ്റിലാണ് സ്ത്രീ ശാക്തീകരണത്തിനായുള്ള ജെൻഡർ ബജറ്റിംഗ് ഉൾപ്പെടുത്തിയത്.',
      ),
      PscFactItem(
        title: 'PYQ • ബജറ്റ് രേഖകൾ',
        factMl: 'കേരളത്തിലെ ആദ്യ പേപ്പർ രഹിത (ഡിജിറ്റൽ) ബജറ്റ് അവതരിപ്പിച്ചത് തോമസ് ഐസക് ആണ്.',
        prompt: 'സ്വാതന്ത്ര്യാനന്തരം കേന്ദ്ര ബജറ്റ് പൂർണ്ണമായി അവതരിപ്പിച്ച ആദ്യ വനിതാ ധനമന്ത്രി ആര്?',
        answer: 'നിർമ്മല സീതാരാമൻ',
        options: ['നിർമ്മല സീതാരാമൻ', 'ഇന്ദിരാ ഗാന്ധി', 'സുഷമ സ്വരാജ്'],
        tipMl: '1970-ൽ ഇന്ദിരാ ഗാന്ധി പ്രധാനമന്ത്രിയായിരിക്കെ അധിക ചുമതലയിൽ ബജറ്റ് അവതരിപ്പിച്ചിരുന്നു; പൂർണ്ണചുമതലയുള്ള ആദ്യ വനിത നിർമ്മല സീതാരാമൻ.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • പദശുദ്ധി',
        factMl: '"ബജറ്റ്" എന്നത് ഫ്രഞ്ച് പദമായ Bougette (തുകൽ സഞ്ചി) എന്നതിൽ നിന്ന് വന്നതാണ്.',
        prompt: 'ശരിയായ മലയാളം പദം തിരഞ്ഞെടുക്കുക:',
        answer: 'സാമ്പത്തിക പ്രതിസന്ധി',
        options: [
          'സാമ്പത്തിക പ്രതിസന്ധി',
          'സാംബത്തിക പ്രതിസന്ധി',
          'സാമ്പത്തിക പ്രധിസന്ധി',
        ],
        tipMl: 'സമ്പത്ത് + ഇക = സാമ്പത്തിക; പ്രതി + സന്ധി = പ്രതിസന്ധി.',
      ),
      PscFactItem(
        title: 'മലയാളം • അർത്ഥവ്യത്യാസം',
        factMl: 'ഒരേപോലെ തോന്നുന്ന പദങ്ങളുടെ അർത്ഥവ്യത്യാസം PSC പരീക്ഷകളിൽ പതിവാണ്.',
        prompt: '"നികുതി" എന്ന അർത്ഥം വരുന്ന പദം ഏത്?',
        answer: 'കരം',
        options: ['കരം', 'കരി', 'കരംബം'],
        tipMl: 'കരം = കൈ, നികുതി, ആനയുടെ തുമ്പിക്കൈ.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • One Word Substitution',
        factMl: 'Fiscal = relating to government revenue; Monetary = relating to money supply.',
        prompt: 'A person who is skilled in managing money or national economy:',
        answer: 'Economist',
        options: ['Economist', 'Philatelist', 'Numismatist'],
        tipMl: 'Numismatist = coin collector; Philatelist = stamp collector.',
      ),
      PscFactItem(
        title: 'English • Error Spotting',
        factMl: 'Information, luggage, furniture, advice are uncountable nouns (no plural -s).',
        prompt: 'Identify the correct sentence:',
        answer: 'The budget contains useful information.',
        options: [
          'The budget contains useful information.',
          'The budget contains useful informations.',
          'The budget contain useful information.',
        ],
        tipMl: '"Information" has no plural form; singular subject "budget" takes "contains".',
      ),
    ],
    matchPairs: [
      PscMatchPair('Article 112', 'കേന്ദ്ര ബജറ്റ്'),
      PscMatchPair('Article 279A', 'GST കൗൺസിൽ'),
      PscMatchPair('Article 280', 'ധനകാര്യ കമ്മീഷൻ'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 35: RBI Monetary Policy, Banking Reforms & Capital Markets
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day35 = _DayBundle(
    story: [
      PscFactItem(
        title: 'റിസർവ് ബാങ്ക് പണനയ ഉപകരണങ്ങൾ',
        factMl: 'പണപ്പെരുപ്പം നിയന്ത്രിക്കാൻ RBI ഉപയോഗിക്കുന്ന നിരക്കുകളാണ് Repo Rate (വാണിജ്യ ബാങ്കുകൾക്ക് RBI നൽകുന്ന ഹ്രസ്വകാല വായ്പ), Reverse Repo, CRR, SLR എന്നിവ.',
        prompt: 'റിസർവ് ബാങ്കിന്റെ മോണിറ്ററി പോളിസി കമ്മിറ്റിയിൽ (MPC) ആകെ എത്ര അംഗങ്ങളാണുള്ളത്?',
        answer: '6 അംഗങ്ങൾ',
        options: ['6 അംഗങ്ങൾ', '5 അംഗങ്ങൾ', '7 അംഗങ്ങൾ'],
        tipMl: 'RBI ഗവർണർ അധ്യക്ഷനായ MPC-യിൽ 3 RBI അംഗങ്ങളും 3 കേന്ദ്ര സർക്കാർ നോമിനികളുമാണുള്ളത്.',
      ),
      PscFactItem(
        title: 'ബാങ്കിംഗ് ദേശസാൽക്കരണവും നബാർഡും',
        factMl: '1969 ജൂലൈ 19-ന് 14 ബാങ്കുകളും 1980 ഏപ്രിൽ 15-ന് 6 ബാങ്കുകളും ദേശസാൽക്കരിച്ചു. കാർഷിക വായ്പയ്ക്കായി 1982 ജൂലൈ 12-ന് NABARD സ്ഥാപിതമായി.',
        prompt: 'NABARD ഏത് കമ്മിറ്റിയുടെ ശുപാർശ പ്രകാരമാണ് രൂപീകരിച്ചത്?',
        answer: 'ശിവരാമൻ കമ്മിറ്റി',
        options: [
          'ശിവരാമൻ കമ്മിറ്റി',
          'നരസിംഹം കമ്മിറ്റി',
          'ഹിൽട്ടൺ യംഗ് കമ്മിറ്റി',
        ],
        tipMl: 'നരസിംഹം കമ്മിറ്റി ബാങ്കിംഗ് പരിഷ്കാരങ്ങളുമായി ബന്ധപ്പെട്ടതാണ്; ഹിൽട്ടൺ യംഗ് കമ്മിറ്റി RBI സ്ഥാപനവുമായി.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'ഓഹരി വിപണിയും SEBI-യും',
        factMl: 'ഇന്ത്യയിലെ ഓഹരി വിപണികളെ നിയന്ത്രിക്കുന്ന സ്ഥാപനമാണ് SEBI (1988-ൽ സ്ഥാപിതം, 1992-ൽ നിയമസാധുത).',
        prompt: 'SEBI-യുടെ ആദ്യ വനിതാ ചെയർപേഴ്സൺ ആരായിരുന്നു?',
        answer: 'മാധബി പുരി ബുച്ച്',
        options: [
          'മാധബി പുരി ബുച്ച്',
          'അരുന്ധതി ഭട്ടാചാര്യ',
          'ചന്ദ കൊച്ചാർ',
          'ഉഷ അനന്തസുബ്രഹ്മണ്യൻ',
        ],
        tipMl: 'സ്റ്റേറ്റ് ബാങ്ക് ഓഫ് ഇന്ത്യയുടെ (SBI) ആദ്യ വനിതാ ചെയർപേഴ്സൺ അരുന്ധതി ഭട്ടാചാര്യയാണ്.',
      ),
      PscFactItem(
        title: 'പ്രധാന ബാങ്കിംഗ് ചുരുക്കരൂപങ്ങൾ',
        factMl: 'വാണിജ്യ ബാങ്കുകൾ കരുതൽ ധനമായി RBI-യിൽ സൂക്ഷിക്കുന്നത് CRR (Cash Reserve Ratio)-ഉം സ്വന്തമായി സൂക്ഷിക്കുന്നത് SLR-ഉം ആണ്.',
        prompt: 'പണത്തിന്റെ വേഗതയോ സുരക്ഷയോ ഉറപ്പാക്കുന്ന IFSC കോഡിൽ എത്ര അക്ഷരങ്ങളും അക്കങ്ങളുമുണ്ട്?',
        answer: '11 ക്യാരക്ടറുകൾ',
        options: ['11 ക്യാരക്ടറുകൾ', '10 ക്യാരക്ടറുകൾ', '12 ക്യാരക്ടറുകൾ', '9 ക്യാരക്ടറുകൾ'],
        tipMl: 'IFSC = Indian Financial System Code (ആദ്യ 4 അക്ഷരം ബാങ്ക്, 5-ാമത് 0, അവസാന 6 ബ്രാഞ്ച്).',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'RBI ചരിത്ര വസ്തുതകൾ',
        factMl: '1935 ഏപ്രിൽ 1-ന് കൊൽക്കത്ത ആസ്ഥാനമായി RBI സ്ഥാപിതമായി; 1937-ൽ മുംബൈയിലേക്ക് മാറ്റി. 1949 ജനുവരി 1-ന് ദേശസാൽക്കരിച്ചു.',
        prompt: 'തെറ്റായ പ്രസ്താവന കണ്ടെത്തുക:',
        answer: 'ഒരു രൂപ നോട്ടിൽ ഒപ്പിടുന്നത് RBI ഗവർണറാണ്',
        options: [
          'RBI-യുടെ ആദ്യ ഗവർണർ സർ ഓസ്ബോൺ സ്മിത്ത് ആയിരുന്നു',
          'ഒരു രൂപ നോട്ടിൽ ഒപ്പിടുന്നത് RBI ഗവർണറാണ്',
          'ആദ്യ ഇന്ത്യക്കാരനായ RBI ഗവർണർ സി.ഡി. ദേശ്മുഖ് ആണ്',
        ],
        tipMl: 'ഒരു രൂപ നോട്ടിൽ കേന്ദ്ര ധനകാര്യ സെക്രട്ടറിയാണ് ഒപ്പിടുന്നത്; മറ്റെല്ലാ നോട്ടുകളിലും RBI ഗവർണർ.',
      ),
      PscFactItem(
        title: 'ബാങ്കിംഗ് മേഖലയിലെ നേട്ടങ്ങൾ',
        factMl: 'ഇന്ത്യയിലെ ആദ്യ പേയ്മെന്റ് ബാങ്ക് എയർടെൽ പേയ്മെന്റ്സ് ബാങ്ക് (2017) ആണ്. ഇൻഷുറൻസ് നിയന്ത്രണം IRDAI (ഹൈദരാബാദ്) നിർവ്വഹിക്കുന്നു.',
        prompt: 'ചേരാത്ത ജോഡി ഏത്?',
        answer: 'SIDBI ആസ്ഥാനം — മുംബൈ',
        options: [
          'NABARD ആസ്ഥാനം — മുംബൈ',
          'SIDBI ആസ്ഥാനം — മുംബൈ',
          'IRDAI ആസ്ഥാനം — ഹൈദരാബാദ്',
        ],
        tipMl: 'SIDBI (Small Industries Development Bank of India, 1990) ആസ്ഥാനം ലഖ്‌നൗ ആണ്.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'സാധാരണ പലിശ (Simple Interest)',
        factMl: 'SI = (P × R × T) / 100.',
        prompt: '₹5,000-ത്തിന് 8% നിരക്കിൽ 3 വർഷത്തേക്കുള്ള സാധാരണ പലിശ എത്ര?',
        answer: '₹1,200',
        options: ['₹1,200', '₹1,000', '₹1,500'],
        tipMl: '(5000 × 8 × 3) / 100 = 1200 രൂപ.',
      ),
      PscFactItem(
        title: 'കൂട്ടുപലിശ (Compound Interest)',
        factMl: '2 വർഷത്തെ കൂട്ടുപലിശയും സാധാരണ പലിശയും തമ്മിലുള്ള വ്യത്യാസം = P(R/100)².',
        prompt: '₹10,000-ത്തിന് 10% നിരക്കിൽ 2 വർഷത്തെ കൂട്ടുപലിശയും സാധാരണ പലിശയും തമ്മിലുള്ള വ്യത്യാസം എത്ര?',
        answer: '₹100',
        options: ['₹100', '₹200', '₹110'],
        tipMl: '10000 × (10/100)² = 10000 × 0.01 = ₹100.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • ഇംപീരിയൽ ബാങ്ക്',
        factMl: '1921-ൽ മൂന്ന് പ്രസിഡൻസി ബാങ്കുകൾ (ബംഗാൾ, ബോംബെ, മദ്രാസ്) ലയിപ്പിച്ച് ഇംപീരിയൽ ബാങ്ക് രൂപീകരിച്ചു.',
        prompt: '1955-ൽ ഇംപീരിയൽ ബാങ്ക് ഓഫ് ഇന്ത്യയുടെ പേര് മാറ്റി രൂപീകരിച്ച ബാങ്ക് ഏത്?',
        answer: 'സ്റ്റേറ്റ് ബാങ്ക് ഓഫ് ഇന്ത്യ (SBI)',
        options: [
          'സ്റ്റേറ്റ് ബാങ്ക് ഓഫ് ഇന്ത്യ (SBI)',
          'പഞ്ചാബ് നാഷണൽ ബാങ്ക്',
          'ബാങ്ക് ഓഫ് ബറോഡ',
        ],
        tipMl: 'ഗോർവാല കമ്മിറ്റിയുടെ ശുപാർശ പ്രകാരമാണ് 1955 ജൂലൈ 1-ന് SBI രൂപീകരിച്ചത്.',
      ),
      PscFactItem(
        title: 'PYQ • കേരള ബാങ്കും സഹകരണവും',
        factMl: '1991-ലെ നരസിംഹം കമ്മിറ്റി ബാങ്കിംഗ് മേഖലയിലെ NPA കുറയ്ക്കാനും പ്രാദേശിക ബാങ്കുകൾ ശക്തിപ്പെടുത്താനും നിർദ്ദേശിച്ചു.',
        prompt: 'ഇന്ത്യയിൽ പൂർണ്ണമായും ഇന്ത്യക്കാർ സ്ഥാപിച്ച ആദ്യ വാണിജ്യ ബാങ്ക് ഏത്?',
        answer: 'പഞ്ചാബ് നാഷണൽ ബാങ്ക്',
        options: [
          'പഞ്ചാബ് നാഷണൽ ബാങ്ക്',
          'ബാങ്ക് ഓഫ് ഹിന്ദുസ്ഥാൻ',
          'കാനറ ബാങ്ക്',
        ],
        tipMl: '1894-ൽ ലാലാ ലജ്പത് റായിയുടെ നേതൃത്വത്തിൽ PNB സ്ഥാപിതമായി (ആദ്യ ബാങ്ക് = ബാങ്ക് ഓഫ് ഹിന്ദുസ്ഥാൻ 1770).',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • ആദേശസന്ധി',
        factMl: 'ഒരു വർണ്ണത്തിന് പകരം മറ്റൊരു വർണ്ണം വരുന്നത് ആദേശസന്ധിയാണ് (ഉദാ: നിൽ + തു = നിന്നു).',
        prompt: '"വിൺ + തലം = വിണ്ടലം" എന്നത് ഏത് സന്ധിയാണ്?',
        answer: 'ആദേശസന്ധി',
        options: ['ആദേശസന്ധി', 'ലോപസന്ധി', 'ആഗമസന്ധി'],
        tipMl: '‘ത’കാരത്തിന് പകരം ‘ട’കാരം ആദേശമായി വന്നതിനാൽ ആദേശസന്ധി.',
      ),
      PscFactItem(
        title: 'മലയാളം • പര്യായം',
        factMl: 'ധനം, ദ്രവ്യം, അർത്ഥം, സമ്പത്ത് എന്നിവ സമാന അർത്ഥമുള്ള വാക്കുകളാണ്.',
        prompt: '"ലക്ഷ്മി" എന്ന അർത്ഥം വരാത്ത പദം ഏത്?',
        answer: 'ശാരദ',
        options: ['ശാരദ', 'രമ', 'കമല'],
        tipMl: 'ശാരദ എന്നത് സരസ്വതിയുടെ പര്യായമാണ്; രമ, കമല, ഇന്ദിര എന്നിവ ലക്ഷ്മിയുടെ പര്യായങ്ങൾ.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Confusing Words',
        factMl: '"Principal" = head / main sum of money; "Principle" = rule or moral belief.',
        prompt: 'The bank charges 10% interest on the ___ amount.',
        answer: 'principal',
        options: ['principal', 'principle', 'principally'],
        tipMl: 'Principal amount = മൂലധന തുക.',
      ),
      PscFactItem(
        title: 'English • Question Tag',
        factMl: 'A positive statement takes a negative question tag; "seldom", "hardly", "never" make a sentence negative.',
        prompt: 'The bank seldom rejects valid applications, ___?',
        answer: 'does it',
        options: ['does it', 'doesn’t it', 'did it'],
        tipMl: '"Seldom" is negative, so the tag is positive: "does it?".',
      ),
    ],
    matchPairs: [
      PscMatchPair('RBI ദേശസാൽക്കരണം', '1949 ജനുവരി 1'),
      PscMatchPair('14 ബാങ്ക് ദേശസാൽക്കരണം', '1969 ജൂലൈ 19'),
      PscMatchPair('NABARD സ്ഥാപനം', '1982 ജൂലൈ 12'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 36: Five-Year Plans (Detailed), Rolling Plan & Poverty Committees
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day36 = _DayBundle(
    story: [
      PscFactItem(
        title: 'പഞ്ചവത്സര പദ്ധതികളുടെ തുടക്കം',
        factMl: 'സോവിയറ്റ് യൂണിയനിൽ (ജോസഫ് സ്റ്റാലിൻ 1928) നിന്നാണ് ഇന്ത്യ പഞ്ചവത്സര പദ്ധതി മാതൃക സ്വീകരിച്ചത്. ഒന്നാം പദ്ധതി (1951–56) ഹാരോഡ്-ഡോമർ മാതൃകയിലായിരുന്നു.',
        prompt: 'രണ്ടാം പഞ്ചവത്സര പദ്ധതി (1956–61) ഏത് സാമ്പത്തിക മാതൃകയെ അടിസ്ഥാനമാക്കിയായിരുന്നു?',
        answer: 'മഹലനോബിസ് മാതൃക',
        options: [
          'മഹലനോബിസ് മാതൃക',
          'ഹാരോഡ്-ഡോമർ മാതൃക',
          'ഗാഡ്ഗിൽ മാതൃക',
        ],
        tipMl: 'രണ്ടാം പദ്ധതി വൻകിട വ്യവസായങ്ങൾക്ക് മുൻഗണന നൽകി (ഭിലായ്, റൂർക്കേല, ദുർഗാപൂർ സ്റ്റീൽ പ്ലാന്റുകൾ).',
      ),
      PscFactItem(
        title: 'പ്ലാൻ ഹോളിഡേയും റോളിംഗ് പ്ലാനും',
        factMl: '1966–69 കാലഘട്ടം "പ്ലാൻ ഹോളിഡേ" (ഹരിതവിപ്ലവ തുടക്കം) എന്നും 1978–80 കാലഘട്ടം ജനതാ സർക്കാർ കൊണ്ടുവന്ന "റോളിംഗ് പ്ലാൻ" (ഗുണ്ണാർ മിർദാൽ ആശയം) എന്നും അറിയപ്പെടുന്നു.',
        prompt: '"ഗരീബി ഹഠാവോ" (ദാരിദ്ര്യം തുടച്ചുനീക്കുക) എന്ന മുദ്രാവാക്യം ഏത് പഞ്ചവത്സര പദ്ധതിയിലായിരുന്നു?',
        answer: 'അഞ്ചാം പഞ്ചവത്സര പദ്ധതി',
        options: [
          'അഞ്ചാം പഞ്ചവത്സര പദ്ധതി',
          'നാലാം പഞ്ചവത്സര പദ്ധതി',
          'ആറാം പഞ്ചവത്സര പദ്ധതി',
        ],
        tipMl: 'ഇന്ദിരാഗാന്ധി 1971-ൽ മുദ്രാവാക്യം ഉയർത്തിയെങ്കിലും അഞ്ചാം പദ്ധതിയിലാണ് (1974–78) ഔദ്യോഗിക ലക്ഷ്യമായത്.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'നീതി ആയോഗും ദാരിദ്ര്യ കമ്മിറ്റികളും',
        factMl: '2015 ജനുവരി 1-ന് ആസൂത്രണ കമ്മീഷന് പകരമായി NITI Aayog നിലവിൽ വന്നു. ദാരിദ്ര്യരേഖ നിർണ്ണയിക്കാൻ ലക്ഡാവാല, ടെണ്ടുൽക്കർ, രംഗരാജൻ കമ്മിറ്റികൾ രൂപീകരിച്ചു.',
        prompt: '1938-ൽ ഇന്ത്യൻ നാഷണൽ കോൺഗ്രസ് രൂപീകരിച്ച ദേശീയ ആസൂത്രണ സമിതിയുടെ അധ്യക്ഷൻ ആരായിരുന്നു?',
        answer: 'ജവഹർലാൽ നെഹ്‌റു',
        options: [
          'ജവഹർലാൽ നെഹ്‌റു',
          'സുഭാഷ് ചന്ദ്ര ബോസ്',
          'എം. വിശ്വേശ്വരയ്യ',
          'എം.എൻ. റോയ്',
        ],
        tipMl: 'സുഭാഷ് ചന്ദ്ര ബോസ് കോൺഗ്രസ് പ്രസിഡന്റായിരുന്നപ്പോഴാണ് നെഹ്‌റു അധ്യക്ഷനായ സമിതി രൂപീകരിച്ചത്.',
      ),
      PscFactItem(
        title: 'പീപ്പിൾസ് പ്ലാനും ബോംബെ പ്ലാനും',
        factMl: '1944-ൽ വ്യവസായികൾ ചേർന്ന് ബോംബെ പ്ലാനും, 1945-ൽ എം.എൻ. റോയ് പീപ്പിൾസ് പ്ലാനും, 1950-ൽ ജയപ്രകാശ് നാരായൺ സർവോദയ പ്ലാനും അവതരിപ്പിച്ചു.',
        prompt: '"Planned Economy for India" (1934) എന്ന പുസ്തകം രചിച്ചത് ആര്?',
        answer: 'എം. വിശ്വേശ്വരയ്യ',
        options: [
          'എം. വിശ്വേശ്വരയ്യ',
          'ശ്രീമൻ നാരായണൻ',
          'ദാദാഭായ് നവറോജി',
          'അമർത്യ സെൻ',
        ],
        tipMl: 'ഗാന്ധിയൻ പ്ലാൻ (1944) അവതരിപ്പിച്ചത് ശ്രീമൻ നാരായൺ അഗർവാൾ ആണ്.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'പഞ്ചവത്സര പദ്ധതികളുടെ ലക്ഷ്യങ്ങൾ',
        factMl: 'ഏഴാം പദ്ധതി (1985–90) റോസ്ഗാർ യോജനയ്ക്കും, എട്ടാം പദ്ധതി (1992–97) എൽ.പി.ജി. (LPG) പരിഷ്കാരങ്ങൾക്കും ശേഷമുള്ള മനുഷ്യവിഭവ വികസനത്തിനും പ്രാധാന്യം നൽകി.',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'പതിനൊന്നാം പദ്ധതിയാണ് അവസാന പഞ്ചവത്സര പദ്ധതി',
        options: [
          '12-ാം പഞ്ചവത്സര പദ്ധതി (2012–17) സുസ്ഥിര വികസനത്തിൽ ശ്രദ്ധ കേന്ദ്രീകരിച്ചു',
          'പതിനൊന്നാം പദ്ധതിയാണ് അവസാന പഞ്ചവത്സര പദ്ധതി',
          'ആസൂത്രണ കമ്മീഷന്റെ ആദ്യ ഉപാധ്യക്ഷൻ ഗുൽസാരിലാൽ നന്ദ ആയിരുന്നു',
        ],
        tipMl: 'പന്ത്രണ്ടാം പഞ്ചവത്സര പദ്ധതി (2012–2017) ആണ് ഇന്ത്യയിലെ അവസാനത്തെ പഞ്ചവത്സര പദ്ധതി.',
      ),
      PscFactItem(
        title: 'ആസൂത്രണ സമിതി & NDC',
        factMl: '1952 ഓഗസ്റ്റ് 6-ന് ദേശീയ വികസന സമിതി (National Development Council) രൂപീകൃതമായി.',
        prompt: 'ചേരാത്ത പ്രസ്താവന ഏത്?',
        answer: 'ആസൂത്രണ കമ്മീഷൻ ഒരു ഭരണഘടനാ സ്ഥാപനമായിരുന്നു',
        options: [
          'ആസൂത്രണ കമ്മീഷൻ ഒരു ഭരണഘടനാ സ്ഥാപനമായിരുന്നു',
          'പ്രധാനമന്ത്രിയാണ് NITI ആയോഗിന്റെ അധ്യക്ഷൻ',
          'NDC-ക്ക് പഞ്ചവത്സര പദ്ധതികൾക്ക് അന്തിമ അംഗീകാരം നൽകാൻ അധികാരമുണ്ടായിരുന്നു',
        ],
        tipMl: 'ആസൂത്രണ കമ്മീഷനും NITI ആയോഗും ഭരണഘടനേതര (Extra-constitutional) ഉപദേശക സമിതികളാണ്.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'വളർച്ചാ നിരക്ക് (Growth Rate)',
        factMl: 'വളർച്ചാ നിരക്ക് = [(പുതിയ മൂല്യം - പഴയ മൂല്യം) / പഴയ മൂല്യം] × 100.',
        prompt: 'ഒരു പദ്ധതിക്കാലത്ത് ഉൽപ്പാദനം 400 ടണ്ണിൽ നിന്ന് 460 ടണ്ണായി ഉയർന്നെങ്കിൽ വളർച്ചാ ശതമാനം എത്ര?',
        answer: '15%',
        options: ['15%', '12%', '16%'],
        tipMl: '(60 / 400) × 100 = 15%.',
      ),
      PscFactItem(
        title: 'ശരാശരി വാർഷിക വിഹിതം',
        factMl: '5 വർഷത്തെ ആകെ വിഹിതത്തെ 5 കൊണ്ട് ഹരിച്ചാൽ വാർഷിക ശരാശരി ലഭിക്കും.',
        prompt: '5 വർഷത്തേക്ക് ₹45,000 കോടി വകയിരുത്തിയിട്ടുണ്ടെങ്കിൽ, ഓരോ വർഷവും ശരാശരി എത്ര കോടി ചെലവഴിക്കാം?',
        answer: '₹9,000 കോടി',
        options: ['₹9,000 കോടി', '₹8,500 കോടി', '₹9,500 കോടി'],
        tipMl: '45000 / 5 = ₹9,000 കോടി.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • വ്യവസായ ശാലകളും പദ്ധതികളും',
        factMl: 'രണ്ടാം പദ്ധതിയിൽ ജർമ്മനി (റൂർക്കേല), റഷ്യ (ഭിലായ്), ബ്രിട്ടൻ (ദുർഗാപൂർ) സഹായത്തോടെ സ്റ്റീൽ പ്ലാന്റുകൾ നിർമ്മിച്ചു; മൂന്നാം പദ്ധതിയിൽ ബൊക്കാറോ.',
        prompt: 'ഏറ്റവും വലിയ പരാജയമായി കണക്കാക്കപ്പെടുന്നതും യുദ്ധങ്ങളും വരൾച്ചയും ബാധിച്ചതുമായ പഞ്ചവത്സര പദ്ധതി ഏത്?',
        answer: 'മൂന്നാം പഞ്ചവത്സര പദ്ധതി',
        options: [
          'മൂന്നാം പഞ്ചവത്സര പദ്ധതി',
          'ഒന്നാം പഞ്ചവത്സര പദ്ധതി',
          'നാലാം പഞ്ചവത്സര പദ്ധതി',
        ],
        tipMl: '1962 ചൈനീസ് യുദ്ധം, 1965 പാക് യുദ്ധം, 1965-66 വരൾച്ച എന്നിവ മൂന്നാം പദ്ധതിയെ (1961–66) തകർത്തു.',
      ),
      PscFactItem(
        title: 'PYQ • മിശ്ര സമ്പദ്‌വ്യവസ്ഥ',
        factMl: 'പൊതുമേഖലയും സ്വകാര്യമേഖലയും സഹകരിച്ച് പ്രവർത്തിക്കുന്നതാണ് മിശ്ര സമ്പദ്‌വ്യവസ്ഥ (Mixed Economy).',
        prompt: 'ഇന്ത്യൻ ആസൂത്രണത്തിന്റെ പിതാവ് (Father of Indian Planning) എന്നറിയപ്പെടുന്നത് ആര്?',
        answer: 'എം. വിശ്വേശ്വരയ്യ',
        options: ['എം. വിശ്വേശ്വരയ്യ', 'പി.സി. മഹലനോബിസ്', 'വി.കെ.ആർ.വി. റാവു'],
        tipMl: 'വിശ്വേശ്വരയ്യയുടെ ജന്മദിനമായ സെപ്റ്റംബർ 15 ഇന്ത്യയിൽ എഞ്ചിനീയേഴ്സ് ദിനമായി ആചരിക്കുന്നു.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • ദ്വിത്വസന്ധി',
        factMl: 'ഒരക്ഷരം ഇരട്ടിക്കുന്നതാണ് ദ്വിത്വസന്ധി (ഉദാ: അ + കാലം = അക്കാലം).',
        prompt: '"വില് + പന = വില്പന" എന്നതിലെ സന്ധി ഏത്?',
        answer: 'ആദേശസന്ധി',
        options: ['ആദേശസന്ധി', 'ദ്വിത്വസന്ധി', 'ലോപസന്ധി'],
        tipMl: '"തൻ + കരം = തങ്കരം" ആദേശസന്ധി; "താമര + കുളം = താമരക്കുളം" ദ്വിത്വസന്ധി.',
      ),
      PscFactItem(
        title: 'മലയാളം • വിപരീതം',
        factMl: 'അഭിവൃദ്ധി × ക്ഷയം; പുരോഗതി × അധോഗതി.',
        prompt: '"സമൃദ്ധി" എന്നതിന്റെ വിപരീതപദം ഏത്?',
        answer: 'ദാരിദ്ര്യം',
        options: ['ദാരിദ്ര്യം', 'വളർച്ച', 'ഐശ്വര്യം'],
        tipMl: 'സമൃദ്ധി (സമ്പന്നത) × ദാരിദ്ര്യം.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Subject-Verb Agreement',
        factMl: '"Each of", "Every one of", "Neither of" + plural noun takes a singular verb.',
        prompt: 'Each of the five-year plans ___ specific growth targets.',
        answer: 'has',
        options: ['has', 'have', 'are'],
        tipMl: 'Subject is "Each" (singular), so "has" is correct.',
      ),
      PscFactItem(
        title: 'English • Idiom',
        factMl: '"Turn the corner" = pass a critical point and begin to improve.',
        prompt: 'After the 1991 reforms, the Indian economy began to ___.',
        answer: 'turn the corner',
        options: ['turn the corner', 'kick the bucket', 'bite the bullet'],
        tipMl: 'Turn the corner = recover from a difficult situation.',
      ),
    ],
    matchPairs: [
      PscMatchPair('ഒന്നാം പദ്ധതി', 'ഹാരോഡ്-ഡോമർ മാതൃക'),
      PscMatchPair('രണ്ടാം പദ്ധതി', 'മഹലനോബിസ് മാതൃക'),
      PscMatchPair('ഗാന്ധിയൻ പ്ലാൻ', 'ശ്രീമൻ നാരായൺ'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 37: Kerala Agriculture, Soils & Research Institutes
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day37 = _DayBundle(
    story: [
      PscFactItem(
        title: 'കേരളത്തിലെ മണ്ണിനങ്ങൾ',
        factMl: 'കേരളത്തിൽ ഏറ്റവും കൂടുതൽ കാണപ്പെടുന്ന മണ്ണിനം വെട്ടുകല്ലുമണ്ണ് (Laterite Soil - ~65%) ആണ്. കുട്ടനാട്ടിലെ കൃഷിഭൂമിയിലെ അമ്ലസ്വഭാവമുള്ള മണ്ണാണ് കരിമണ്ണ് (Kari soil).',
        prompt: 'പരുത്തി കൃഷിക്ക് ഏറ്റവും അനുയോജ്യമായ ചിറ്റൂർ ഭാഗത്തെ മണ്ണിനം ഏത്?',
        answer: 'കറുത്ത പരുത്തി മണ്ണ് (Black Cotton Soil)',
        options: [
          'കറുത്ത പരുത്തി മണ്ണ് (Black Cotton Soil)',
          'എക്കൽ മണ്ണ്',
          'തീരദേശ മണൽ',
        ],
        tipMl: 'പാലക്കാട് ജില്ലയിലെ ചിറ്റൂർ താലൂക്കിലാണ് കേരളത്തിൽ കറുത്ത മണ്ണ് പ്രധാനമായി കാണപ്പെടുന്നത്.',
      ),
      PscFactItem(
        title: 'കേരളത്തിലെ കാർഷിക ഗവേഷണ കേന്ദ്രങ്ങൾ',
        factMl: 'കേന്ദ്ര തോട്ടവിള ഗവേഷണ കേന്ദ്രം (CPCRI) കാസർകോട്, കേന്ദ്ര കിഴങ്ങുവർഗ്ഗ ഗവേഷണ കേന്ദ്രം (CTCRI) ശ്രീകാര്യം, സുഗന്ധവിള ഗവേഷണ കേന്ദ്രം (IISR) കോഴിക്കോട്.',
        prompt: 'കേരള കാർഷിക സർവ്വകലാശാലയുടെ (KAU - 1971) ആസ്ഥാനം എവിടെയാണ്?',
        answer: 'വെള്ളാനിക്കര (തൃശ്ശൂർ)',
        options: [
          'വെള്ളാനിക്കര (തൃശ്ശൂർ)',
          'പട്ടാമ്പി (പാലക്കാട്)',
          'കായംകുളം (ആലപ്പുഴ)',
        ],
        tipMl: 'പൂക്കോട് (വയനാട്) വെറ്ററിനറി സർവ്വകലാശാലയും, പനങ്ങാട് (എറണാകുളം) ഫിഷറീസ് സർവ്വകലാശാലയുമാണ്.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'ഭൗമസൂചികാ പദവി (GI Tag) ലഭിച്ച കാർഷിക വിളകൾ',
        factMl: 'മറയൂർ ശർക്കര, തിരൂർ വെറ്റില, നിലമ്പൂർ തേക്ക്, നവര അരി, പൊക്കാളി അരി, കാന്തല്ലൂർ-വട്ടവട വെളുത്തുള്ളി എന്നിവയ്ക്ക് GI Tag ഉണ്ട്.',
        prompt: 'ഇന്ത്യയിൽ ആദ്യമായി GI Tag ലഭിച്ച ഉൽപ്പന്നം ഡാർജിലിംഗ് തേയിലയാണെങ്കിൽ, കേരളത്തിൽ നിന്നും ആദ്യം ലഭിച്ച കാർഷിക വിള ഏത്?',
        answer: 'നവര അരി',
        options: ['നവര അരി', 'പാലക്കാടൻ മട്ട', 'വയനാടൻ മഞ്ഞൾ', 'ഏത്തൻ കായ'],
        tipMl: 'കേരളത്തിലെ ആദ്യ GI Tag ഉൽപ്പന്നം ആറന്മുള കണ്ണാടിയാണ് (2004-05); കാർഷിക വിള നവര അരി.',
      ),
      PscFactItem(
        title: 'നെല്ല്, റബ്ബർ, സുഗന്ധവ്യഞ്ജനങ്ങൾ',
        factMl: 'കുട്ടനാട്ടിൽ സമുദ്രനിരപ്പിന് താഴെ നടത്തുന്ന നെൽകൃഷിയെ കായൽ കൃഷി എന്നും, ഉപ്പുവെള്ളത്തെ പ്രതിരോധിക്കുന്ന തീരദേശ നെൽകൃഷിയെ പൊക്കാളി കൃഷി എന്നും പറയുന്നു.',
        prompt: 'ഇന്ത്യൻ റബ്ബർ റിസർച്ച് ഇൻസ്റ്റിറ്റ്യൂട്ട് (RRII) സ്ഥിതി ചെയ്യുന്ന ജില്ല ഏത്?',
        answer: 'കോട്ടയം',
        options: ['കോട്ടയം', 'ഇടുക്കി', 'പത്തനംതിട്ട', 'എറണാകുളം'],
        tipMl: 'റബ്ബർ ബോർഡിന്റെ ആസ്ഥാനവും റബ്ബർ റിസർച്ച് ഇൻസ്റ്റിറ്റ്യൂട്ടും കോട്ടയത്താണ് (പുതുപ്പള്ളി).',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'കേരളത്തിലെ കാർഷിക ബോർഡുകൾ',
        factMl: 'സ്പൈസസ് ബോർഡ് ആസ്ഥാനം കൊച്ചിയാണ്; കോക്കനട്ട് ഡെവലപ്‌മെന്റ് ബോർഡ് കൊച്ചി; കയർ ബോർഡ് ആലപ്പുഴ (റീജിയണൽ) / കൊച്ചി.',
        prompt: 'തെറ്റായ ജോഡി കണ്ടെത്തുക:',
        answer: 'തേയില ബോർഡ് — കൊച്ചി',
        options: [
          'സ്പൈസസ് ബോർഡ് — കൊച്ചി',
          'റബ്ബർ ബോർഡ് — കോട്ടയം',
          'തേയില ബോർഡ് — കൊച്ചി',
        ],
        tipMl: 'Tea Board ആസ്ഥാനം കൊൽക്കത്തയും Coffee Board ആസ്ഥാനം ബംഗളൂരുവുമാണ്.',
      ),
      PscFactItem(
        title: 'മണ്ണും വിളകളും',
        factMl: 'കേരളത്തിൽ ഏറ്റവും കൂടുതൽ നെല്ല് ഉൽപ്പാദിപ്പിക്കുന്ന ജില്ല പാലക്കാടാണ് (രണ്ടാം സ്ഥാനം ആലപ്പുഴ). ഏറ്റവും കൂടുതൽ നാളികേരം കോഴിക്കോട്.',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'കേരളത്തിൽ ഏറ്റവും കൂടുതൽ തേയില ഉൽപ്പാദിപ്പിക്കുന്നത് വയനാട്ടിലാണ്',
        options: [
          'കേരളത്തിലെ "നെല്ലറ" പാലക്കാട് ജില്ലയാണ്',
          'കേരളത്തിൽ ഏറ്റവും കൂടുതൽ തേയില ഉൽപ്പാദിപ്പിക്കുന്നത് വയനാട്ടിലാണ്',
          'ഏലം, കുരുമുളക് എന്നിവ ഏറ്റവും കൂടുതൽ ഉൽപ്പാദിപ്പിക്കുന്നത് ഇടുക്കിയിലാണ്',
        ],
        tipMl: 'കേരളത്തിൽ ഏറ്റവും കൂടുതൽ തേയില ഉൽപ്പാദിപ്പിക്കുന്നത് ഇടുക്കി ജില്ലയിലാണ് (മൂന്നാർ, പീരുമേട്).',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'കാർഷിക ഉൽപ്പാദന ലാഭം',
        factMl: 'ലാഭശതമാനം = (ലാഭം / വാങ്ങിയ വില) × 100.',
        prompt: 'ഒരു കർഷകൻ ₹400-ന് വാങ്ങിയ വളം ₹460-ന് വിറ്റാൽ ലാഭശതമാനം എത്ര?',
        answer: '15%',
        options: ['15%', '12%', '20%'],
        tipMl: '(60 / 400) × 100 = 15%.',
      ),
      PscFactItem(
        title: 'വിസ്തീർണ്ണം (Area)',
        factMl: '1 ഹെക്ടർ = 10,000 ചതുരശ്ര മീറ്റർ; 1 ഏക്കർ ≈ 100 സെന്റ്.',
        prompt: '250 മീറ്റർ നീളവും 120 മീറ്റർ വീതിയുമുള്ള ഒരു കൃഷിയിടത്തിന്റെ വിസ്തീർണ്ണം എത്ര ഹെക്ടറാണ്?',
        answer: '3 ഹെക്ടർ',
        options: ['3 ഹെക്ടർ', '2.5 ഹെക്ടർ', '30 ഹെക്ടർ'],
        tipMl: '250 × 120 = 30,000 sq.m = 30,000 / 10,000 = 3 ഹെക്ടർ.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • കാർഷിക വിപ്ലവങ്ങൾ',
        factMl: 'ജൈവവള കൃഷിയും പച്ചിലവളവും പ്രോത്സാഹിപ്പിക്കാൻ കേരകൃഷി വികസന പദ്ധതികൾ നടപ്പാക്കുന്നു.',
        prompt: 'കുട്ടനാടിന് ആഗോള കാർഷിക പൈതൃക പദവി (GIAHS) നൽകിയ അന്താരാഷ്ട്ര സംഘടന ഏത്?',
        answer: 'FAO (ഭക്ഷ്യ കാർഷിക സംഘടന)',
        options: [
          'FAO (ഭക്ഷ്യ കാർഷിക സംഘടന)',
          'UNESCO',
          'UNEP',
        ],
        tipMl: '2013-ലാണ് FAO കുട്ടനാടിനെ Globally Important Agricultural Heritage System ആയി അംഗീകരിച്ചത്.',
      ),
      PscFactItem(
        title: 'PYQ • നെല്ല് ഗവേഷണം',
        factMl: 'കേരളത്തിലെ പ്രാദേശിക നെല്ല് ഗവേഷണ കേന്ദ്രം പട്ടാമ്പിയിലും (പാലക്കാട്) മങ്കൊമ്പിലുമാണ് (കുട്ടനാട്).',
        prompt: 'ഏറ്റവും കൂടുതൽ വനഭൂമിയും കരിമ്പും ഉൽപ്പാദിപ്പിക്കുന്നതിൽ മുന്നിൽ നിൽക്കുന്ന ഇടുക്കിയിലെ പ്രദേശം?',
        answer: 'മറയൂർ',
        options: ['മറയൂർ', 'നെടുങ്കണ്ടം', 'അടിമാലി'],
        tipMl: 'കേരളത്തിലെ ഏക പ്രകൃതിദത്ത ചന്ദനക്കാടും മറയൂരിലാണ്.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • നാടോടി വിജ്ഞാനം',
        factMl: 'കൃഷിയുമായി ബന്ധപ്പെട്ട അനേകം വാക്കുകൾ മലയാളത്തിലുണ്ട് (ഞാറ്, കതിർ, കൊയ്ത്ത്, മെതി).',
        prompt: '"വിളവ്" എന്നതിന്റെ വിപരീതപദമായി കൃഷിയിൽ ഉപയോഗിക്കുന്ന ആശയം ഏത്?',
        answer: 'വിലാപം അല്ല — വറുതി / ക്ഷാമം',
        options: [
          'വിലാപം അല്ല — വറുതി / ക്ഷാമം',
          'ഉർവരത',
          'സമൃദ്ധി',
        ],
        tipMl: 'സമൃദ്ധി/വിളവ് എന്നതിന് എതിരായി വറുതി/ക്ഷാമം ഉപയോഗിക്കുന്നു.',
      ),
      PscFactItem(
        title: 'മലയാളം • പഴഞ്ചൊല്ല്',
        factMl: '"വിത്താഴം ചെന്നാൽ പത്തായം നിറയും" എന്നത് നന്നായി കൃഷി ചെയ്താൽ മികച്ച ഫലം ലഭിക്കുമെന്നതിനെ സൂചിപ്പിക്കുന്നു.',
        prompt: '"കതിരിന്മേൽ വളം വെക്കുക" എന്ന ശൈലിയുടെ അർത്ഥം?',
        answer: 'സമയം കഴിഞ്ഞുള്ള പ്രവൃത്തി / പ്രയോജനമില്ലാത്തത്',
        options: [
          'സമയം കഴിഞ്ഞുള്ള പ്രവൃത്തി / പ്രയോജനമില്ലാത്തത്',
          'ശരിയായ സമയത്തെ സഹായം',
          'അമിതമായ അധ്വാനം',
        ],
        tipMl: 'വേരിന് വളം വെക്കുന്നതിന് പകരം കതിരിൽ വെച്ചാൽ ഫലമില്ല എന്നതാണ് അർത്ഥം.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Prepositions',
        factMl: '"Rich in" (nutrients/minerals), "Suitable for" (crops).',
        prompt: 'Alluvial soil is very rich ___ minerals and nutrients.',
        answer: 'in',
        options: ['in', 'with', 'of'],
        tipMl: '"Rich in" is the correct collocation.',
      ),
      PscFactItem(
        title: 'English • Phrasal Verbs',
        factMl: '"Bring in" = introduce or earn; "Bring up" = raise a child or topic.',
        prompt: 'The new agricultural policy will ___ higher yields.',
        answer: 'bring about',
        options: ['bring about', 'bring out', 'bring down'],
        tipMl: 'Bring about = cause to happen (ഉണ്ടാക്കുക).',
      ),
    ],
    matchPairs: [
      PscMatchPair('CPCRI', 'കാസർകോട്'),
      PscMatchPair('CTCRI', 'ശ്രീകാര്യം (തിരുവനന്തപുരം)'),
      PscMatchPair('IISR (സുഗന്ധവിള)', 'കോഴിക്കോട്'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 38: National Parks, Biosphere Reserves & Wildlife Projects in India
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day38 = _DayBundle(
    story: [
      PscFactItem(
        title: 'ഇന്ത്യയിലെ ദേശീയോദ്യാനങ്ങൾ',
        factMl: 'ഇന്ത്യയിലെ ആദ്യ ദേശീയോദ്യാനമാണ് ജിം കോർബറ്റ് (1936, ഉത്തരാഖണ്ഡ് - പഴയ പേര് ഹെയ്‌ലി നാഷണൽ പാർക്ക്). ഏറ്റവും വലുത് ലഡാക്കിലെ ഹെമിസ് (Hemis) ആണ്.',
        prompt: 'ഇന്ത്യയിലെ ഏറ്റവും ചെറിയ ദേശീയോദ്യാനം ഏത്?',
        answer: 'സൗത്ത് ബട്ടൺ ഐലൻഡ് (ആൻഡമാൻ)',
        options: [
          'സൗത്ത് ബട്ടൺ ഐലൻഡ് (ആൻഡമാൻ)',
          'പാമ്പാടുംചോല (കേരളം)',
          'കെയ്ബുൾ ലംജാവോ (മണിപ്പൂർ)',
        ],
        tipMl: 'മണിപ്പൂരിലെ കെയ്ബുൾ ലംജാവോ (Keibul Lamjao) ലോകത്തിലെ ഏക ഒഴുകുന്ന ദേശീയോദ്യാനമാണ് (ലോക്തക് തടാകം).',
      ),
      PscFactItem(
        title: 'ബയോസ്ഫിയർ റിസർവുകളും സംരക്ഷണ പദ്ധതികളും',
        factMl: 'ഇന്ത്യയിലെ ആദ്യ ബയോസ്ഫിയർ റിസർവ് നീലഗിരി (1986) ആണ്. പ്രോജക്ട് ടൈഗർ 1973 ഏപ്രിൽ 1-നും പ്രോജക്ട് എലിഫന്റ് 1992-ലും ആരംഭിച്ചു.',
        prompt: 'ഒറ്റക്കൊമ്പൻ കാണ്ടാമൃഗങ്ങൾക്ക് (One-horned Rhino) പ്രസിദ്ധമായ കാസിരംഗ ദേശീയോദ്യാനം ഏത് സംസ്ഥാനത്താണ്?',
        answer: 'അസം',
        options: ['അസം', 'പശ്ചിമ ബംഗാൾ', 'ഒഡീഷ', 'ഗുജറാത്ത്'],
        tipMl: 'അസമിലെ കാസിരംഗയും മാനസും UNESCO ലോക പൈതൃക പട്ടികയിലുണ്ട്.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'പ്രധാന ദേശീയോദ്യാനങ്ങളും സംസ്ഥാനങ്ങളും',
        factMl: 'ഏഷ്യൻ സിംഹങ്ങളുടെ ആവാസകേന്ദ്രമായ ഗിർ ഗുജറാത്തിലാണ്; കടുവകൾക്ക് പേരുകേട്ട രൺതംഭോർ രാജസ്ഥാനിലും കൻഹ മധ്യപ്രദേശിലുമാണ്.',
        prompt: 'കശ്മീർ മാൻ (ഹാംഗുൽ) സംരക്ഷിക്കപ്പെടുന്ന ദാച്ചിഗാം ദേശീയോദ്യാനം എവിടെയാണ്?',
        answer: 'ജമ്മു-കാശ്മീർ',
        options: ['ജമ്മു-കാശ്മീർ', 'ഹിമാചൽ പ്രദേശ്', 'സിക്കിം', 'ഉത്തരാഖണ്ഡ്'],
        tipMl: 'ഏറ്റവും കൂടുതൽ ദേശീയോദ്യാനങ്ങൾ ഉള്ള സംസ്ഥാനം മധ്യപ്രദേശ് ആണ്.',
      ),
      PscFactItem(
        title: 'കടുവാ സങ്കേതങ്ങളും പക്ഷി സങ്കേതങ്ങളും',
        factMl: 'ഇന്ത്യയിലെ ടൈഗർ മാൻ എന്നറിയപ്പെടുന്നത് കൈലാഷ് സാംഖലയാണ്. പക്ഷിമനുഷ്യൻ (Birdman of India) സലിം അലി.',
        prompt: 'രാജസ്ഥാനിലെ പ്രശസ്തമായ പക്ഷി സങ്കേതമായ കിയോലാഡിയോ ഘാന (ഭരത്പൂർ) ഏത് നദീതടത്തോട് ചേർന്നാണ്?',
        answer: 'ഗംഭീർ - ബാണഗംഗ',
        options: [
          'ഗംഭീർ - ബാണഗംഗ',
          'നർമ്മദ - താപ്തി',
          'ഗോദാവരി - കൃഷ്ണ',
        ],
        tipMl: 'സൈബീരിയൻ കൊക്കുകളുടെ വരവിന് പ്രസിദ്ധമായ ഭരത്പൂർ UNESCO പൈതൃക കേന്ദ്രമാണ്.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'ദേശീയോദ്യാനങ്ങൾ & വന്യജീവികൾ',
        factMl: 'പ്രോജക്ട് സ്നോ ലെപ്പേർഡ് 2009-ലും, വന്യജീവി സംരക്ഷണ നിയമം (Wildlife Protection Act) 1972-ലും നിലവിൽ വന്നു.',
        prompt: 'തെറ്റായ ജോഡി ഏത്?',
        answer: 'സിംലിപാൽ — ജാർഖണ്ഡ്',
        options: [
          'ബന്ദിപ്പൂർ — കർണ്ണാടക',
          'സിംലിപാൽ — ജാർഖണ്ഡ്',
          'സുന്ദർബൻ — പശ്ചിമ ബംഗാൾ',
        ],
        tipMl: 'സിംലിപാൽ കടുവാ സങ്കേതം/ബയോസ്ഫിയർ റിസർവ് ഒഡീഷയിലാണ്.',
      ),
      PscFactItem(
        title: 'ബയോസ്ഫിയർ റിസർവുകൾ',
        factMl: 'ഇന്ത്യയിൽ ആകെ 18 ബയോസ്ഫിയർ റിസർവുകളുണ്ട്; അവയിൽ 12 എണ്ണം UNESCO MAB ശൃംഖലയിൽ ഉൾപ്പെട്ടിട്ടുണ്ട്.',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'മന്നാർ ഉൾക്കടൽ ഇന്ത്യയിലെ ഏറ്റവും വലിയ ദേശീയോദ്യാനമാണ്',
        options: [
          'നീലഗിരി ബയോസ്ഫിയർ റിസർവ് കേരളം, തമിഴ്നാട്, കർണ്ണാടക സംസ്ഥാനങ്ങളിലായി വ്യാപിച്ചിരിക്കുന്നു',
          'മന്നാർ ഉൾക്കടൽ ഇന്ത്യയിലെ ഏറ്റവും വലിയ ദേശീയോദ്യാനമാണ്',
          'നന്ദാദേവി ബയോസ്ഫിയർ റിസർവ് ഉത്തരാഖണ്ഡിലാണ്',
        ],
        tipMl: 'മന്നാർ ഉൾക്കടൽ ഒരു മറൈൻ ബയോസ്ഫിയർ റിസർവ് ആണ്; ഏറ്റവും വലിയ ദേശീയോദ്യാനം ഹെമിസ് (ലഡാക്ക്).',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'കടുവകളുടെ എണ്ണവും ശതമാനവും',
        factMl: 'വർദ്ധനവ് % = (വർദ്ധിച്ച എണ്ണം / പഴയ എണ്ണം) × 100.',
        prompt: 'ഒരു വനമേഖലയിൽ കടുവകളുടെ എണ്ണം 80-ൽ നിന്ന് 100 ആയി ഉയർന്നാൽ വർദ്ധനവ് എത്ര ശതമാനം?',
        answer: '25%',
        options: ['25%', '20%', '15%'],
        tipMl: '(20 / 80) × 100 = 25%.',
      ),
      PscFactItem(
        title: 'വേഗതയും ദൂരവും',
        factMl: 'ദൂരം = വേഗത × സമയം.',
        prompt: 'മണിക്കൂറിൽ 45 km വേഗതയിൽ സഞ്ചരിക്കുന്ന ഒരു ഫോറസ്റ്റ് ജീപ്പ് 20 മിനിറ്റിൽ എത്ര ദൂരം സഞ്ചരിക്കും?',
        answer: '15 km',
        options: ['15 km', '12 km', '18 km'],
        tipMl: '20 മിനിറ്റ് = 1/3 മണിക്കൂർ → 45 × (1/3) = 15 km.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • ചീറ്റ പുനരധിവാസം',
        factMl: '1952-ൽ ഇന്ത്യയിൽ വംശനാശം സംഭവിച്ച ചീറ്റപ്പുലികളെ 2022-ൽ നമീബിയയിൽ നിന്നും ദക്ഷിണാഫ്രിക്കയിൽ നിന്നും ഇന്ത്യയിലേക്ക് കൊണ്ടുവന്നു.',
        prompt: 'ആഫ്രിക്കൻ ചീറ്റപ്പുലികളെ പുനരധിവസിപ്പിച്ച കുനോ (Kuno) ദേശീയോദ്യാനം ഏത് സംസ്ഥാനത്താണ്?',
        answer: 'മധ്യപ്രദേശ്',
        options: ['മധ്യപ്രദേശ്', 'രാജസ്ഥാൻ', 'ഗുജറാത്ത്'],
        tipMl: '2022 സെപ്റ്റംബർ 17-നാണ് കുനോ ദേശീയോദ്യാനത്തിൽ ചീറ്റകളെ തുറന്നുവിട്ടത്.',
      ),
      PscFactItem(
        title: 'PYQ • കടൽ ആമ സംരക്ഷണം',
        factMl: 'ഒലീവ് റിഡ്‌ലി കടലാമകളുടെ (Olive Ridley Turtles) കൂട്ടത്തോടെയുള്ള മുട്ടയിടൽ (Arribada) പ്രസിദ്ധമാണ്.',
        prompt: 'ഒലീവ് റിഡ്‌ലി ആമകളുടെ സംരക്ഷണത്തിന് പ്രശസ്തമായ ഗഹിർമാത ബീച്ച് (Gahirmatha) എവിടെയാണ്?',
        answer: 'ഒഡീഷ',
        options: ['ഒഡീഷ', 'ഗോവ', 'തമിഴ്നാട്'],
        tipMl: 'ഒഡീഷയിലെ ഭിതർകണിക ദേശീയോദ്യാനത്തോട് ചേർന്നാണ് ഗഹിർമാത.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • പര്യായപദങ്ങൾ',
        factMl: 'കാട് = വനം, അടവി, കാനനം, ആരണ്യം. സിംഹം = മൃഗേന്ദ്രൻ, കേസരി, പഞ്ചാനനൻ.',
        prompt: '"ആന" എന്ന അർത്ഥം വരുന്ന പദമല്ലാത്തത് ഏത്?',
        answer: 'തുരഗം',
        options: ['തുരഗം', 'കരി', 'വാരണം'],
        tipMl: 'തുരഗം = കുതിര; കരി, വാരണം, ഗജം, മാതംഗം എന്നിവ ആനയുടെ പര്യായങ്ങളാണ്.',
      ),
      PscFactItem(
        title: 'മലയാളം • സ്ത്രീലിംഗ രൂപം',
        factMl: 'പുല്ലിംഗ നാമങ്ങളുടെ ശരിയായ സ്ത്രീലിംഗ രൂപങ്ങൾ PSC-യിൽ ചോദിക്കാറുണ്ട്.',
        prompt: '"കടുവ"യുടെ സ്ത്രീലിംഗ പദം / ഇണയെ സൂചിപ്പിക്കുന്ന ശൈലി?',
        answer: 'വ്യാഘ്രി',
        options: ['വ്യാഘ്രി', 'സിംഹി', 'ഹരിണി'],
        tipMl: 'വ്യാഘ്രം (കടുവ) → വ്യാഘ്രി; ഹരിണം (മാൻ) → ഹരിണി.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Collective Nouns',
        factMl: 'Lions → Pride; Elephants → Herd; Wolves → Pack; Birds → Flock.',
        prompt: 'A ___ of lions was spotted near the Gir waterhole.',
        answer: 'pride',
        options: ['pride', 'herd', 'pack'],
        tipMl: 'A group of lions is called a "pride".',
      ),
      PscFactItem(
        title: 'English • Animal Homes & Young Ones',
        factMl: 'Lion/Tiger young one = cub; Deer young one = fawn; Kangaroo = joey.',
        prompt: 'What is the young one of a deer called?',
        answer: 'Fawn',
        options: ['Fawn', 'Foal', 'Calf'],
        tipMl: 'Horse → foal; Cow/Elephant → calf; Deer → fawn.',
      ),
    ],
    matchPairs: [
      PscMatchPair('കാസിരംഗ (അസം)', 'ഒറ്റക്കൊമ്പൻ കാണ്ടാമൃഗം'),
      PscMatchPair('ഗിർ (ഗുജറാത്ത്)', 'ഏഷ്യൻ സിംഹം'),
      PscMatchPair('ദാച്ചിഗാം (J&K)', 'ഹാംഗുൽ മാൻ'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 39: Space Science, ISRO Centres & Modern Missions
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day39 = _DayBundle(
    story: [
      PscFactItem(
        title: 'ISRO-യും പ്രമുഖ വിക്ഷേപണ കേന്ദ്രങ്ങളും',
        factMl: '1969 ഓഗസ്റ്റ് 15-ന് ഡോ. വിക്രം സാരാഭായുടെ നേതൃത്വത്തിൽ ISRO സ്ഥാപിതമായി (ആസ്ഥാനം: ബംഗളൂരു). വിക്ഷേപണ കേന്ദ്രമായ സതീഷ് ധവാൻ സ്പേസ് സെന്റർ (SHAR) ശ്രീഹരിക്കോട്ടയിലാണ്.',
        prompt: 'തിരുവനന്തപുരത്തെ വിക്രം സാരാഭായ് സ്പേസ് സെന്ററിന്റെ (VSSC) പഴയ പേര് എന്തായിരുന്നു?',
        answer: 'TERLS (തുമ്പ ഇക്വറ്റോറിയൽ റോക്കറ്റ് ലോഞ്ചിംഗ് സ്റ്റേഷൻ)',
        options: [
          'TERLS (തുമ്പ ഇക്വറ്റോറിയൽ റോക്കറ്റ് ലോഞ്ചിംഗ് സ്റ്റേഷൻ)',
          'NRSC',
          'SAC',
        ],
        tipMl: '1963 നവംബർ 21-ന് തുമ്പയിൽ നിന്ന് ഇന്ത്യയുടെ ആദ്യ സൗണ്ടിംഗ് റോക്കറ്റായ "നൈക്ക് അപ്പാച്ചെ" വിക്ഷേപിച്ചു.',
      ),
      PscFactItem(
        title: 'ചന്ദ്രയാൻ-3 & ആദിത്യ-L1',
        factMl: '2023 ഓഗസ്റ്റ് 23-ന് ചന്ദ്രയാൻ-3 ചന്ദ്രന്റെ ദക്ഷിണധ്രുവത്തിൽ സോഫ്റ്റ് ലാൻഡിംഗ് നടത്തി. ആ ലാൻഡിംഗ് പോയിന്റ് "ശിവശക്തി പോയിന്റ്" എന്നറിയപ്പെടുന്നു.',
        prompt: 'ഇന്ത്യയുടെ ആദ്യ സൗരദൗത്യമായ ആദിത്യ-L1 വിക്ഷേപിച്ചത് ഏത് റോക്കറ്റിലാണ്?',
        answer: 'PSLV-C57',
        options: ['PSLV-C57', 'LVM3-M4', 'PSLV-C25', 'GSLV-MkIII'],
        tipMl: 'ചന്ദ്രയാൻ-3 വിക്ഷേപിച്ചത് LVM3-M4 (ബാഹുബലി); മംഗൾയാൻ PSLV-C25; ആദിത്യ-L1 PSLV-C57 (2023 സെപ്റ്റംബർ 2).',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'ബഹിരാകാശ ശാസ്ത്രജ്ഞരും കേന്ദ്രങ്ങളും',
        factMl: 'ലിക്വിഡ് പ്രൊപ്പൽഷൻ സിസ്റ്റംസ് സെന്റർ (LPSC) വലിയമലയിലും (തിരുവനന്തപുരം), IIST (Indian Institute of Space Science and Technology) വലിയമലയിലുമാണ്.',
        prompt: 'വിക്ഷേപണ വാഹനങ്ങൾ വികസിപ്പിക്കുന്ന ISRO-യുടെ പ്രധാന കേന്ദ്രം ഏത്?',
        answer: 'VSSC (തിരുവനന്തപുരം)',
        options: [
          'VSSC (തിരുവനന്തപുരം)',
          'SAC (അഹമ്മദാബാദ്)',
          'URSC (ബംഗളൂരു)',
          'NRSC (ഹൈദരാബാദ്)',
        ],
        tipMl: 'URSC (U.R. Rao Satellite Centre) ഉപഗ്രഹ നിർമ്മാണ കേന്ദ്രമാണ്.',
      ),
      PscFactItem(
        title: 'ഗഗൻയാനും ഭാവി ദൗത്യങ്ങളും',
        factMl: 'മനുഷ്യനെ ബഹിരാകാശത്തെത്തിക്കുന്ന ഇന്ത്യൻ ദൗത്യമാണ് ഗഗൻയാൻ. ഈ ദൗത്യത്തിന് മുന്നോടിയായി അയക്കുന്ന റോബോട്ടാണ് വ്യോമമിത്ര (Vyommitra).',
        prompt: 'ആദിത്യ-L1 ലക്ഷ്യമിടുന്ന സൂര്യ-ഭൂമി ലഗ്രാഞ്ച് പോയിന്റ് (L1) ഭൂമിയിൽ നിന്ന് എത്ര ദൂരത്താണ്?',
        answer: '15 ലക്ഷം കിലോമീറ്റർ',
        options: [
          '15 ലക്ഷം കിലോമീറ്റർ',
          '3.84 ലക്ഷം കിലോമീറ്റർ',
          '15 കോടി കിലോമീറ്റർ',
        ],
        tipMl: 'സൂര്യനിലേക്കുള്ള ആകെ ദൂരത്തിന്റെ (15 കോടി കി.മീ) 1% മാത്രമാണ് L1 പോയിന്റ് (1.5 million km).',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'ഇന്ത്യൻ ബഹിരാകാശ ചരിത്രം',
        factMl: 'ചന്ദ്രയാൻ-1 (2008) ലെ മൂൺ ഇംപാക്ട് പ്രോബ് പതിച്ച സ്ഥലം ജവഹർ പോയിന്റ് എന്നും, ചന്ദ്രയാൻ-2 പതിച്ച സ്ഥലം തിരംഗ പോയിന്റ് എന്നും അറിയപ്പെടുന്നു.',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'ഇന്ത്യയുടെ ആദ്യ കൃത്രിമ ഉപഗ്രഹമായ ആര്യഭട്ട ശ്രീഹരിക്കോട്ടയിൽ നിന്നാണ് വിക്ഷേപിച്ചത്',
        options: [
          'ഇന്ത്യയുടെ ആദ്യ കൃത്രിമ ഉപഗ്രഹമായ ആര്യഭട്ട ശ്രീഹരിക്കോട്ടയിൽ നിന്നാണ് വിക്ഷേപിച്ചത്',
          'ആര്യഭട്ട വിക്ഷേപിച്ചത് 1975 ഏപ്രിൽ 19-നാണ്',
          'ഇന്ത്യൻ മണ്ണിൽ നിന്ന് വിക്ഷേപിച്ച ആദ്യ ഇന്ത്യൻ ഉപഗ്രഹം രോഹിണി (RS-1) ആണ്',
        ],
        tipMl: 'ആര്യഭട്ട വിക്ഷേപിച്ചത് സോവിയറ്റ് യൂണിയനിലെ കപുസ്റ്റിൻ യാറിൽ (Kapustin Yar) നിന്നാണ്.',
      ),
      PscFactItem(
        title: 'ISRO റോക്കറ്റുകൾ',
        factMl: 'PSLV-യെ "Workhorse of ISRO" എന്ന് വിളിക്കുന്നു. ഗഗൻയാൻ ദൗത്യത്തിന് ഹ്യൂമൻ റേറ്റഡ് LVM3 ഉപയോഗിക്കുന്നു.',
        prompt: 'ചേരാത്തത് ഏത്?',
        answer: 'ക്രയോജനിക് എഞ്ചിനിൽ പെട്രോളും ഡീസലും ഉപയോഗിക്കുന്നു',
        options: [
          'PSLV നാലു ഘട്ടങ്ങളുള്ള റോക്കറ്റാണ് (Solid-Liquid-Solid-Liquid)',
          'ക്രയോജനിക് എഞ്ചിനിൽ പെട്രോളും ഡീസലും ഉപയോഗിക്കുന്നു',
          'SSLV ചെറിയ ഉപഗ്രഹങ്ങൾക്കുള്ള ISRO റോക്കറ്റാണ്',
        ],
        tipMl: 'ക്രയോജനിക് എഞ്ചിനിൽ ദ്രവ ഹൈഡ്രജൻ (ഇന്ധനം), ദ്രവ ഓക്സിജൻ (ഓക്സീകാരി) എന്നിവ ഉപയോഗിക്കുന്നു.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'വേഗതയുടെ പരിവർത്തനം',
        factMl: 'km/h-നെ m/s ആക്കാൻ 5/18 കൊണ്ട് ഗുണിക്കുക; m/s-നെ km/h ആക്കാൻ 18/5 കൊണ്ട് ഗുണിക്കുക.',
        prompt: 'ഒരു റോക്കറ്റ് സെക്കൻഡിൽ 250 മീറ്റർ വേഗതയിൽ സഞ്ചരിക്കുന്നുവെങ്കിൽ മണിക്കൂറിൽ എത്ര കിലോമീറ്ററാണ് വേഗത?',
        answer: '900 km/h',
        options: ['900 km/h', '750 km/h', '1000 km/h'],
        tipMl: '250 × (18/5) = 50 × 18 = 900 km/h.',
      ),
      PscFactItem(
        title: 'ശാസ്ത്രീയ സംഖ്യാരൂപം (Powers)',
        factMl: 'ഒരേ പാദമുള്ള ഘാതസംഖ്യകൾ ഗുണിക്കുമ്പോൾ കൃത്യങ്കങ്ങൾ കൂട്ടുക: a^m × a^n = a^(m+n).',
        prompt: 'പ്രകാശവേഗത ഏകദേശം 3 × 10⁸ m/s ആണെങ്കിൽ, 1000 സെക്കൻഡിൽ പ്രകാശം എത്ര മീറ്റർ സഞ്ചരിക്കും?',
        answer: '3 × 10¹¹ m',
        options: ['3 × 10¹¹ m', '3 × 10¹⁰ m', '3 × 10²⁴ m'],
        tipMl: '3 × 10⁸ × 10³ = 3 × 10¹¹ m.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • ദേശീയ ബഹിരാകാശ ദിനം',
        factMl: 'ചന്ദ്രയാൻ-3 വിജയത്തിന്റെ സ്മരണയ്ക്കായി ഓഗസ്റ്റ് 23 ദേശീയ ബഹിരാകാശ ദിനമായി (National Space Day) ആചരിക്കുന്നു.',
        prompt: 'കേരളത്തിലെ ആദ്യ സ്വകാര്യ/വിദ്യാർത്ഥി ഉപഗ്രഹമായ "അനന്തസെറ്റ്" (അല്ലെങ്കിൽ IIST-യുടെ പ്രഥമ) അല്ലാതെ തുമ്പയിൽ ആദ്യം വിക്ഷേപിച്ച റോക്കറ്റ് നിർമ്മിച്ച രാജ്യം?',
        answer: 'അമേരിക്ക',
        options: ['അമേരിക്ക', 'റഷ്യ', 'ഫ്രാൻസ്'],
        tipMl: '1963-ൽ തുമ്പയിൽ വിക്ഷേപിച്ച നൈക്ക് അപ്പാച്ചെ (Nike-Apache) അമേരിക്ക നിർമ്മിച്ച റോക്കറ്റായിരുന്നു.',
      ),
      PscFactItem(
        title: 'PYQ • വാർത്താവിനിമയ ഉപഗ്രഹങ്ങൾ',
        factMl: 'ഇന്ത്യയുടെ ആദ്യ വാർത്താവിനിമയ ഉപഗ്രഹം APPLE (1981) ആണ്; ആദ്യ റിമോട്ട് സെൻസിംഗ് ഉപഗ്രഹം IRS-1A (1988).',
        prompt: 'ഭൂമിയുടെ പ്രതലത്തിൽ നിന്ന് ഭൂസ്ഥിര ഉപഗ്രഹങ്ങളുടെ (Geostationary Satellites) ഉയരം എത്രയാണ്?',
        answer: '36,000 km',
        options: ['36,000 km', '800 km', '12,000 km'],
        tipMl: '35,786 km (ഏകദേശം 36,000 km) ഉയരത്തിൽ പരിക്രമണ കാലാവധി 24 മണിക്കൂറാണ്.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • പര്യായം',
        factMl: 'ആകാശം = വാനം, ഗഗനം, വ്യോമം, നഭസ്സ്. ചന്ദ്രൻ = ശശി, ഇന്ദു, സോമൻ, തിങ്കൾ.',
        prompt: '"സൂര്യൻ" എന്ന അർത്ഥം വരുന്ന പദം ഏത്?',
        answer: 'ദിനകരൻ',
        options: ['ദിനകരൻ', 'നിശാകരൻ', 'ശീതാംശു'],
        tipMl: 'ദിനകരൻ, ഭാസ്കരൻ, ആദിത്യൻ = സൂര്യൻ; നിശാകരൻ, ശീതാംശു = ചന്ദ്രൻ.',
      ),
      PscFactItem(
        title: 'മലയാളം • സന്ധി',
        factMl: 'പദങ്ങൾ പിരിച്ചെഴുതുമ്പോൾ അർത്ഥവത്തായ രണ്ട് പദങ്ങൾ ലഭിക്കണം.',
        prompt: '"നഭോമണ്ഡലം" എന്ന പദം പിരിച്ചെഴുതുക:',
        answer: 'നഭസ് + മണ്ഡലം',
        options: ['നഭസ് + മണ്ഡലം', 'നഭ + മണ്ഡലം', 'നഭോ + മണ്ഡലം'],
        tipMl: 'വിസർഗ്ഗസന്ധി (നഭഃ + മണ്ഡലം → നഭോമണ്ഡലം).',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • One Word Substitution',
        factMl: 'Astronomy = scientific study of celestial objects; Astrology = predicting human affairs by stars.',
        prompt: 'One who travels in space (Russian term):',
        answer: 'Cosmonaut',
        options: ['Cosmonaut', 'Astronomer', 'Astrologer'],
        tipMl: 'US/India: Astronaut; Russia: Cosmonaut; China: Taikonaut.',
      ),
      PscFactItem(
        title: 'English • Reported Speech',
        factMl: 'When the reporting verb is in past tense, present perfect changes to past perfect.',
        prompt: 'ISRO said, "The lander has touched down safely." → Indirect:',
        answer: 'ISRO said that the lander had touched down safely.',
        options: [
          'ISRO said that the lander had touched down safely.',
          'ISRO said that the lander has touched down safely.',
          'ISRO said that the lander touched down safely.',
        ],
        tipMl: '"has touched" becomes "had touched".',
      ),
    ],
    matchPairs: [
      PscMatchPair('ചന്ദ്രയാൻ-3 ലാൻഡിംഗ്', 'ശിവശക്തി പോയിന്റ്'),
      PscMatchPair('ആദിത്യ-L1', 'PSLV-C57'),
      PscMatchPair('ഗഗൻയാൻ റോബോട്ട്', 'വ്യോമമിത്ര'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 40: Nutrition, Deficiency Diseases & Communicable/Lifestyle Diseases
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day40 = _DayBundle(
    story: [
      PscFactItem(
        title: 'ജീവകങ്ങളും അപര്യാപ്തതാ രോഗങ്ങളും',
        factMl: 'കൊഴുപ്പിൽ ലയിക്കുന്ന ജീവകങ്ങൾ A, D, E, K ആണ്. വെള്ളത്തിൽ ലയിക്കുന്നവ B കോംപ്ലക്സും C-യും ആണ്.',
        prompt: 'രക്തം കട്ടപിടിക്കാൻ സഹായിക്കുന്നതും അതിന്റെ കുറവ് രക്തസ്രാവത്തിന് കാരണമാകുന്നതുമായ ജീവകം ഏത്?',
        answer: 'വിറ്റാമിൻ K',
        options: ['വിറ്റാമിൻ K', 'വിറ്റാമിൻ E', 'വിറ്റാമിൻ D', 'വിറ്റാമിൻ C'],
        tipMl: 'Vitamin K (ഫില്ലോക്വിനോൺ) കരളിൽ പ്രോത്രോംബിൻ ഉൽപ്പാദനത്തിന് സഹായിക്കുന്നു.',
      ),
      PscFactItem(
        title: 'പ്രോട്ടീൻ അപര്യാപ്തതയും ധാതുക്കളും',
        factMl: 'കുട്ടികളിൽ പ്രോട്ടീൻ കുറവ് മൂലം ക്വാഷിയോർക്കറും (Kwashiorkor), പ്രോട്ടീനും കലോറിയും കുറയുന്നത് മൂലം മരാസ്മസും (Marasmus) ഉണ്ടാകുന്നു.',
        prompt: 'ആഹാരത്തിൽ അയോഡിന്റെ കുറവ് മൂലം തൈറോയ്ഡ് ഗ്രന്ഥിയെ ബാധിക്കുന്ന രോഗം ഏത്?',
        answer: 'ഗോയിറ്റർ (Goitre)',
        options: ['ഗോയിറ്റർ (Goitre)', 'റിക്കറ്റ്സ്', 'ബെറിബെറി'],
        tipMl: 'തൈറോക്സിൻ ഹോർമോൺ നിർമ്മാണത്തിന് അയോഡിൻ അനിവാര്യമാണ്.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'ബാക്ടീരിയ, വൈറസ് രോഗങ്ങൾ',
        factMl: 'ക്ഷയം (TB), കോളറ, ടൈഫോയ്ഡ്, കുഷ്ഠം, ടെറ്റനസ് എന്നിവ ബാക്ടീരിയൽ രോഗങ്ങളാണ്; പോളിയോ, എയ്ഡ്സ്, ഡെങ്കി, പേവിഷബാധ എന്നിവ വൈറൽ രോഗങ്ങളാണ്.',
        prompt: 'വൈഡാൽ ടെസ്റ്റ് (Widal Test) ഏത് രോഗനിർണ്ണയത്തിനാണ് ഉപയോഗിക്കുന്നത്?',
        answer: 'ടൈഫോയ്ഡ്',
        options: ['ടൈഫോയ്ഡ്', 'ക്ഷയം', 'മലേറിയ', 'എയ്ഡ്സ്'],
        tipMl: 'TB = Mantoux test / DOTS; AIDS = ELISA / Western Blot.',
      ),
      PscFactItem(
        title: 'രോഗവാഹകരായ കൊതുകുകൾ',
        factMl: 'അനോഫിലസ് പെൺകൊതുക് മലേറിയയും, ഈഡിസ് ഈജിപ്തി ഡെങ്കിപ്പനിയും ചിക്കുൻഗുനിയയും സിക്കയും, ക്യൂലക്സ് മന്ത് രോഗവും പരത്തുന്നു.',
        prompt: 'ജാപ്പനീസ് എൻസെഫലൈറ്റിസ് (മസ്തിഷ്ക ജ്വരം) പരത്തുന്ന കൊതുക് ഏത്?',
        answer: 'ക്യൂലക്സ് (Culex)',
        options: ['ക്യൂലക്സ് (Culex)', 'അനോഫിലസ്', 'ഈഡിസ്', 'സാൻഡ് ഫ്ലൈ'],
        tipMl: 'സാൻഡ് ഫ്ലൈ (Sand fly) കാലാ അസാർ (Kala-azar) പരത്തുന്നു; സെറ്റ്‌സി ഫ്ലൈ സ്ലീപ്പിംഗ് സിക്നസ്.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'വിറ്റാമിനുകളുടെ രാസനാമങ്ങൾ',
        factMl: 'A = റെറ്റിനോൾ, B1 = തയാമിൻ, B12 = സയനോകൊബാലമിൻ, C = അസ്കോർബിക് ആസിഡ്, D = കാൽസിഫെറോൾ, E = ടോക്കോഫെറോൾ.',
        prompt: 'തെറ്റായ ജോഡി ഏത്?',
        answer: 'വിറ്റാമിൻ C — പെല്ലഗ്ര',
        options: [
          'വിറ്റാമിൻ B1 — ബെറിബെറി',
          'വിറ്റാമിൻ C — പെല്ലഗ്ര',
          'വിറ്റാമിൻ D — റിക്കറ്റ്സ്',
        ],
        tipMl: 'വിറ്റാമിൻ C കുറവ് = സ്കർവി (Scurvy); പെല്ലഗ്ര = വിറ്റാമിൻ B3 (നിയാസിൻ) കുറവ്.',
      ),
      PscFactItem(
        title: 'രോഗങ്ങളും പ്രതിരോധ കുത്തിവെപ്പുകളും',
        factMl: 'BCG (Bacillus Calmette–Guérin) ക്ഷയരോഗത്തിനും, DPT ഡിഫ്തീരിയ, പെർട്ടുസിസ്, ടെറ്റനസ് എന്നിവയ്ക്കുമുള്ള വാക്സിനാണ്.',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'മലേറിയ ഒരു വൈറസ് രോഗമാണ്',
        options: [
          'ക്ഷയരോഗത്തിന് കാരണമാകുന്ന ബാക്ടീരിയ മൈക്കോബാക്ടീരിയം ട്യൂബർക്കുലോസിസ് ആണ്',
          'മലേറിയ ഒരു വൈറസ് രോഗമാണ്',
          'ഇന്ത്യയിൽ നിന്ന് പൂർണ്ണമായി നിർമ്മാർജ്ജനം ചെയ്ത രോഗങ്ങളാണ് വസൂരിയും പോളിയോയും',
        ],
        tipMl: 'മലേറിയ "പ്ലാസ്മോഡിയം" എന്ന പ്രോട്ടോസോവ (Protozoa) മൂലമുണ്ടാകുന്ന രോഗമാണ്.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'കലോറി കണക്കുകൾ',
        factMl: '1 ഗ്രാം കാർബോഹൈഡ്രേറ്റ് ≈ 4 kcal, 1 ഗ്രാം പ്രോട്ടീൻ ≈ 4 kcal, 1 ഗ്രാം കൊഴുപ്പ് ≈ 9 kcal.',
        prompt: '25 ഗ്രാം കാർബോഹൈഡ്രേറ്റും 10 ഗ്രാം കൊഴുപ്പും അടങ്ങിയ ആഹാരത്തിൽ നിന്ന് എത്ര കിലോകലോറി ഊർജ്ജം ലഭിക്കും?',
        answer: '190 kcal',
        options: ['190 kcal', '140 kcal', '225 kcal'],
        tipMl: '(25 × 4) + (10 × 9) = 100 + 90 = 190 kcal.',
      ),
      PscFactItem(
        title: 'അനുപാതവും മിശ്രിതവും',
        factMl: 'ആകെ ഭാഗങ്ങളുടെ തുക അനുപാത സംഖ്യകളുടെ തുകയായി എടുക്കുക.',
        prompt: 'ഒരു പോഷക പാനീയത്തിൽ പാലും വെള്ളവും 5 : 2 എന്ന അനുപാതത്തിലാണ്. 350 മില്ലിലിറ്റർ പാനീയത്തിൽ എത്ര മില്ലിലിറ്റർ വെള്ളമുണ്ട്?',
        answer: '100 ml',
        options: ['100 ml', '250 ml', '120 ml'],
        tipMl: 'ആകെ ഭാഗം = 7; 1 ഭാഗം = 350/7 = 50 ml; വെള്ളം = 2 × 50 = 100 ml.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • ലോഹം അടങ്ങിയ വിറ്റാമിൻ',
        factMl: 'മനുഷ്യ ശരീരത്തിലെ ചുവന്ന രക്താണുക്കളുടെ നിർമ്മാണത്തിന് വിറ്റാമിൻ B12 അത്യന്താപേക്ഷിതമാണ്.',
        prompt: 'കൊബാൾട്ട് (Cobalt) എന്ന ലോഹം അടങ്ങിയിട്ടുള്ള ജീവകം ഏത്?',
        answer: 'വിറ്റാമിൻ B12',
        options: ['വിറ്റാമിൻ B12', 'വിറ്റാമിൻ B6', 'വിറ്റാമിൻ A'],
        tipMl: 'സയനോകൊബാലമിൻ (B12) -ൽ കൊബാൾട്ട് അടങ്ങിയിരിക്കുന്നു; ഇതിന്റെ കുറവ് പെർണീഷ്യസ് അനീമിയയ്ക്ക് കാരണമാകുന്നു.',
      ),
      PscFactItem(
        title: 'PYQ • മസ്തിഷ്ക രോഗവും ദിനവും',
        factMl: 'ലോകാരോഗ്യ സംഘടന (WHO) 1948 ഏപ്രിൽ 7-ന് നിലവിൽ വന്നു; ഏപ്രിൽ 7 ലോകാരോഗ്യ ദിനമാണ്.',
        prompt: 'നവജാത ശിശുക്കളുടെ വളർച്ചയും പോഷകാഹാരവും ലക്ഷ്യമാക്കി ഐക്യരാഷ്ട്രസഭ പ്രവർത്തിക്കുന്ന ഏജൻസി ഏത്?',
        answer: 'UNICEF',
        options: ['UNICEF', 'UNESCO', 'ILO'],
        tipMl: 'യൂണിസെഫിന്റെ ആസ്ഥാനം ന്യൂയോർക്കാണ്.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • തത്സമം / തദ്ഭവം',
        factMl: 'സംസ്കൃതത്തിൽ നിന്ന് മാറ്റമില്ലാതെ മലയാളത്തിലെത്തിയവ തത്സമവും മാറ്റത്തോടെ എത്തിയവ തദ്ഭവവുമാണ്.',
        prompt: '"വിഷം" എന്ന തത്സമ പദത്തിന്റെ തദ്ഭവ രൂപം ഏത്?',
        answer: 'വിടം (അല്ലെങ്കിൽ നഞ്ച് / വിസം)',
        options: [
          'വിടം (അല്ലെങ്കിൽ നഞ്ച് / വിസം)',
          'അമൃത്',
          'ഔഷധം',
        ],
        tipMl: 'വൈദ്യം → ബൈദ്യം, പ്രാണം → പാണം എന്നിവ പോലെ വിസം/വിടം.',
      ),
      PscFactItem(
        title: 'മലയാളം • പര്യായം',
        factMl: 'രോഗം = വ്യാധി, ആമയം, അസുഖം, ഗദം.',
        prompt: '"വൈദ്യൻ" എന്നതിന്റെ പര്യായപദമല്ലാത്തത് ഏത്?',
        answer: 'ആതുരൻ',
        options: ['ആതുരൻ', 'ഭിഷഗ്വരൻ', 'ചികിത്സകൻ'],
        tipMl: 'ആതുരൻ എന്നാൽ രോഗി എന്നാണ് അർത്ഥം; ഭിഷഗ്വരൻ = വൈദ്യൻ.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Prepositions with Diseases',
        factMl: 'Die "of" a disease; die "from" a cause/wound/overwork; suffer "from" a disease.',
        prompt: 'He died ___ malaria due to delayed treatment.',
        answer: 'of',
        options: ['of', 'from', 'with'],
        tipMl: 'Die of + disease name (cancer, malaria, cholera).',
      ),
      PscFactItem(
        title: 'English • Medical Specialists',
        factMl: 'Cardiologist = heart; Dermatologist = skin; Nephrologist = kidney; Ophthalmologist = eye.',
        prompt: 'A specialist who treats diseases of the nervous system:',
        answer: 'Neurologist',
        options: ['Neurologist', 'Oncologist', 'Orthopedist'],
        tipMl: 'Oncologist = cancer; Orthopedist = bones.',
      ),
    ],
    matchPairs: [
      PscMatchPair('വിറ്റാമിൻ B3 കുറവ്', 'പെല്ലഗ്ര'),
      PscMatchPair('ടൈഫോയ്ഡ് പരിശോധന', 'വൈഡാൽ ടെസ്റ്റ്'),
      PscMatchPair('ഡെങ്കിപ്പനി വാഹകർ', 'ഈഡിസ് കൊതുക്'),
    ],
  );


  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 41: Physics Laws, Units, Sound, Electricity & Optics
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day41 = _DayBundle(
    story: [
      PscFactItem(
        title: 'ചലന നിയമങ്ങളും ഊർജ്ജ തത്വങ്ങളും',
        factMl: 'സർ ഐസക് ന്യൂട്ടന്റെ ഒന്നാം ചലന നിയമം ജഡത്വത്തെക്കുറിച്ചും (Law of Inertia), രണ്ടാം നിയമം ബലത്തിന്റെ അളവിനെക്കുറിച്ചും (F = ma), മൂന്നാം നിയമം പ്രവർത്തന-പ്രതിപ്രവർത്തനത്തെക്കുറിച്ചും പറയുന്നു.',
        prompt: 'റോക്കറ്റ് വിക്ഷേപണവും തോക്കിൽ നിന്ന് വെടിയുതിർക്കുമ്പോൾ തോക്ക് പിന്നോട്ട് തെറിക്കുന്നതും ഏത് ചലനനിയമത്തിന് ഉദാഹരണമാണ്?',
        answer: 'ന്യൂട്ടന്റെ മൂന്നാം ചലനനിയമം',
        options: [
          'ന്യൂട്ടന്റെ മൂന്നാം ചലനനിയമം',
          'ന്യൂട്ടന്റെ ഒന്നാം ചലനനിയമം',
          'ആർക്കമിഡീസ് തത്വം',
        ],
        tipMl: 'ഓരോ പ്രവർത്തനത്തിനും തുല്യവും വിപരീതവുമായ ഒരു പ്രതിപ്രവർത്തനം ഉണ്ടാകും.',
      ),
      PscFactItem(
        title: 'പ്രകാശവും ശബ്ദവും',
        factMl: 'പ്രകാശം ശൂന്യതയിലൂടെ 3 × 10⁸ m/s വേഗതയിൽ സഞ്ചരിക്കുന്നു. ശബ്ദം അനുദൈർഘ്യ തരംഗമായതിനാൽ (Longitudinal Wave) ശൂന്യതയിലൂടെ സഞ്ചരിക്കില്ല.',
        prompt: 'ആകാശം നീല നിറത്തിൽ കാണപ്പെടാനും സൂര്യോദയ-അസ്തമയ സമയങ്ങളിൽ ചുവപ്പ് നിറം കാണാനും കാരണമായ പ്രകാശ പ്രതിഭാസം ഏത്?',
        answer: 'വിസരണം (Scattering)',
        options: [
          'വിസരണം (Scattering)',
          'അപവർത്തനം (Refraction)',
          'പൂർണ്ണ ആന്തരിക പ്രതിഫലനം',
        ],
        tipMl: 'റെയ്‌ലി വിസരണം (Rayleigh Scattering); ആകാശനീലയ്ക്ക് രാമൻ പ്രഭാവവുമായി ബന്ധപ്പെട്ട കടൽനീല പഠനം ശ്രദ്ധേയം.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'വൈദ്യുത നിയമങ്ങളും യൂണിറ്റുകളും',
        factMl: 'ഓം നിയമം (V = IR) പ്രകാരം സ്ഥിരതാപനിലയിൽ വോൾട്ടത കറന്റിന് ആനുപാതികമാണ്. വൈദ്യുത പ്രതിരോധത്തിന്റെ യൂണിറ്റ് ഓം (Ohm) ഉം പവറിന്റെ യൂണിറ്റ് വാട്ട് (Watt) ഉം ആണ്.',
        prompt: 'ഒരു കിലോവാട്ട് അവർ (1 kWh / 1 യൂണിറ്റ് വൈദ്യുതി) എത്ര ജൂളിന് (Joules) തുല്യമാണ്?',
        answer: '3.6 × 10⁶ J',
        options: ['3.6 × 10⁶ J', '3.6 × 10⁵ J', '1000 J', '746 J'],
        tipMl: '1000 W × 3600 s = 3,600,000 J = 3.6 × 10⁶ J. 1 കുതിരശക്തി (HP) = 746 Watt.',
      ),
      PscFactItem(
        title: 'ലേൻസുകളും ദർപ്പണങ്ങളും',
        factMl: 'കോൺകേവ് ദർപ്പണം ഷേവിംഗ് കണ്ണാടികളിലും ഹെഡ്‌ലൈറ്റുകളിലും ഉപയോഗിക്കുന്നു; കോൺവെക്സ് ദർപ്പണം വാഹനങ്ങളുടെ റിയർ വ്യൂ മിററായി ഉപയോഗിക്കുന്നു.',
        prompt: 'ഹ്രസ്വദൃഷ്ടി (Myopia) പരിഹരിക്കാൻ ഉപയോഗിക്കുന്ന ലെൻസ് ഏത്?',
        answer: 'കോൺകേവ് ലെൻസ്',
        options: [
          'കോൺകേവ് ലെൻസ്',
          'കോൺവെക്സ് ലെൻസ്',
          'സിലിണ്ട്രിക്കൽ ലെൻസ്',
          'ബൈഫോക്കൽ ലെൻസ്',
        ],
        tipMl: 'Myopia (ഹ്രസ്വദൃഷ്ടി) = Concave lens; Hypermetropia (ദീർഘദൃഷ്ടി) = Convex lens; Astigmatism = Cylindrical lens.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'യൂണിറ്റുകളും ഉപകരണങ്ങളും',
        factMl: 'ശബ്ദതീവ്രത ഡെസിബെല്ലിലും (dB), ആവൃത്തി ഹെർട്സിലും (Hz), പ്രവൃത്തിയും ഊർജ്ജവും ജൂളിലും (Joule) അളക്കുന്നു.',
        prompt: 'തെറ്റായ ജോഡി ഏത്?',
        answer: 'വൈദ്യുത പ്രവാഹം — വോൾട്ട്',
        options: [
          'ബലം — ന്യൂട്ടൺ',
          'വൈദ്യുത പ്രവാഹം — വോൾട്ട്',
          'മർദ്ദം — പാസ്കൽ',
        ],
        tipMl: 'വൈദ്യുത പ്രവാഹത്തിന്റെ (Current) യൂണിറ്റ് ആമ്പിയർ (Ampere) ആണ്; പൊട്ടൻഷ്യൽ വ്യത്യാസത്തിന്റെ യൂണിറ്റ് വോൾട്ട്.',
      ),
      PscFactItem(
        title: 'ദ്രവബലവും പ്രകാശ പ്രതിഭാസങ്ങളും',
        factMl: 'ഒപ്റ്റിക്കൽ ഫൈബർ പ്രവർത്തിക്കുന്നത് പൂർണ്ണ ആന്തരിക പ്രതിഫലനം (Total Internal Reflection) എന്ന തത്വത്തിലാണ്.',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'ശബ്ദത്തിന് ഏറ്റവും വേഗതയുള്ളത് വായുവിലാണ്',
        options: [
          'മഴത്തുള്ളികൾ ഗോളാകൃതിയിലാകാൻ കാരണം പ്രതലബലമാണ് (Surface Tension)',
          'ശബ്ദത്തിന് ഏറ്റവും വേഗതയുള്ളത് വായുവിലാണ്',
          'ഹൈഡ്രോളിക് ബ്രേക്കുകൾ പാസ്കൽ നിയമം അടിസ്ഥാനമാക്കിയാണ് പ്രവർത്തിക്കുന്നത്',
        ],
        tipMl: 'ശബ്ദത്തിന് ഏറ്റവും കൂടുതൽ വേഗത ഖരവസ്തുക്കളിലാണ് (ഉദാ: സ്റ്റീൽ ~5960 m/s); വായുവിൽ ~343 m/s.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'ഓം നിയമവും പ്രതിരോധവും',
        factMl: 'V = I × R (വോൾട്ടത = കറന്റ് × പ്രതിരോധം).',
        prompt: '12 ഓം പ്രതിരോധമുള്ള ഒരു ചാലകത്തിലൂടെ 3 ആമ്പിയർ കറന്റ് ഒഴുകുന്നുവെങ്കിൽ അതിന്റെ അഗ്രങ്ങൾക്കിടയിലുള്ള വോൾട്ടത എത്ര?',
        answer: '36 V',
        options: ['36 V', '4 V', '15 V'],
        tipMl: 'V = 3 × 12 = 36 വോൾട്ട്.',
      ),
      PscFactItem(
        title: 'ശ്രേണിയിലുള്ള പ്രതിരോധം (Series Circuit)',
        factMl: 'ശ്രേണിയിൽ (Series) ഘടിപ്പിച്ചാൽ ആകെ പ്രതിരോധം R = R1 + R2 + R3.',
        prompt: '4 Ω, 6 Ω, 10 Ω എന്നീ പ്രതിരോധകങ്ങൾ ശ്രേണിയിൽ ഘടിപ്പിച്ചാൽ സഫല പ്രതിരോധം എത്ര?',
        answer: '20 Ω',
        options: ['20 Ω', '10 Ω', '2 Ω'],
        tipMl: '4 + 6 + 10 = 20 Ω.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • ഫ്യൂസ് വയർ',
        factMl: 'വൈദ്യുത സർക്യൂട്ടുകളുടെ സുരക്ഷയ്ക്കായി ഉപയോഗിക്കുന്ന ഫ്യൂസ് വയർ ടിന്നും (Tin) ലെഡും (Lead) ചേർന്ന ലോഹസങ്കരമാണ്.',
        prompt: 'ഒരു ഫ്യൂസ് വയറിന് ഉണ്ടായിരിക്കേണ്ട സവിശേഷതകൾ എന്തെല്ലാം?',
        answer: 'ഉയർന്ന പ്രതിരോധവും താഴ്ന്ന ദ്രവണാങ്കവും',
        options: [
          'ഉയർന്ന പ്രതിരോധവും താഴ്ന്ന ദ്രവണാങ്കവും',
          'താഴ്ന്ന പ്രതിരോധവും ഉയർന്ന ദ്രവണാങ്കവും',
          'ഉയർന്ന പ്രതിരോധവും ഉയർന്ന ദ്രവണാങ്കവും',
        ],
        tipMl: 'അമിത കറന്റ് വരുമ്പോൾ വേഗത്തിൽ ഉരുകി സർക്യൂട്ട് വിച്ഛേദിക്കാൻ താഴ്ന്ന ദ്രവണാങ്കം അനിവാര്യമാണ്.',
      ),
      PscFactItem(
        title: 'PYQ • പ്രകാശവേഗതയും പ്രതിധ്വനിയും',
        factMl: 'വ്യക്തമായ പ്രതിധ്വനി (Echo) കേൾക്കാൻ പ്രതിഫലന തലത്തിലേക്ക് കുറഞ്ഞത് 17 മീറ്റർ (ഏകദേശം 17.2 മീറ്റർ) ദൂരം വേണം.',
        prompt: 'ശൂന്യതയിൽ ശബ്ദത്തിന്റെ വേഗത എത്രയാണ്?',
        answer: 'പൂജ്യം (0 m/s)',
        options: ['പൂജ്യം (0 m/s)', '332 m/s', '3 × 10⁸ m/s'],
        tipMl: 'ശബ്ദതരംഗങ്ങൾക്ക് സഞ്ചരിക്കാൻ മാധ്യമം ആവശ്യമാണ്.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • സമാസം',
        factMl: 'രണ്ട് പദങ്ങൾ ചേർന്ന് ഉഭയപദപ്രധാനമായി നിൽക്കുന്നത് ദ്വന്ദ്വസമാസമാണ്.',
        prompt: '"രാപകൽ" എന്നത് ഏത് സമാസമാണ്?',
        answer: 'ദ്വന്ദ്വസമാസം',
        options: ['ദ്വന്ദ്വസമാസം', 'തത്പുരുഷൻ', 'ബഹുവ്രീഹി'],
        tipMl: 'രാവും പകലും = രാപകൽ (ദ്വന്ദ്വസമാസം).',
      ),
      PscFactItem(
        title: 'മലയാളം • വിപരീതപദം',
        factMl: 'സങ്കുചിതം × വിശാലം; ആകർഷണം × വികർഷണം.',
        prompt: '"പ്രകാശം" എന്നതിന്റെ വിപരീതപദം ഏത്?',
        answer: 'അന്ധകാരം',
        options: ['അന്ധകാരം', 'കിരണം', 'പ്രഭ'],
        tipMl: 'പ്രകാശം (വെളിച്ചം) × അന്ധകാരം (ഇരുട്ട്).',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Scientific Instruments',
        factMl: 'Ammeter = current; Voltmeter = potential difference; Anemometer = wind speed; Barometer = atmospheric pressure.',
        prompt: 'Which instrument is used to measure the purity of milk?',
        answer: 'Lactometer',
        options: ['Lactometer', 'Hygrometer', 'Hydrometer'],
        tipMl: 'Hygrometer = humidity; Hydrometer = specific gravity of liquids.',
      ),
      PscFactItem(
        title: 'English • Conditional Clauses',
        factMl: 'Type 1 Conditional: If + present simple, will + V1.',
        prompt: 'If you heat ice above 0°C, it ___ into water.',
        answer: 'melts',
        options: ['melts', 'would melt', 'melted'],
        tipMl: 'Zero conditional (scientific universal truth): If + present simple, present simple.',
      ),
    ],
    matchPairs: [
      PscMatchPair('ഒപ്റ്റിക്കൽ ഫൈബർ', 'പൂർണ്ണ ആന്തരിക പ്രതിഫലനം'),
      PscMatchPair('മഴത്തുള്ളി ഗോളാകൃതി', 'പ്രതലബലം'),
      PscMatchPair('മയോപിയ പരിഹാരം', 'കോൺകേവ് ലെൻസ്'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 42: Chemistry — Periodic Table, Metals, Alloys & Polymers
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day42 = _DayBundle(
    story: [
      PscFactItem(
        title: 'ആവർത്തനപ്പട്ടികയും മൂലകങ്ങളും',
        factMl: 'ആധുനിക ആവർത്തനപ്പട്ടികയുടെ പിതാവ് ഹെൻറി മോസ്‌ലിയാണ് (അറ്റോമിക നമ്പർ അടിസ്ഥാനമാക്കി); മെൻഡലീഫ് അറ്റോമിക മാസ് അടിസ്ഥാനമാക്കി ആവർത്തനപ്പട്ടിക തയ്യാറാക്കി.',
        prompt: 'ആവർത്തനപ്പട്ടികയിൽ ഏറ്റവും കൂടുതൽ ക്രിയാശീലതയുള്ള അലോഹം (Most electronegative element) ഏത്?',
        answer: 'ഫ്ലൂറിൻ (Fluorine)',
        options: ['ഫ്ലൂറിൻ (Fluorine)', 'ക്ലോറിൻ', 'ഓക്സിജൻ'],
        tipMl: 'ഇലക്ട്രോൺ അഫിനിറ്റി ഏറ്റവും കൂടുതൽ ക്ലോറിനും ഇലക്ട്രോനെഗറ്റിവിറ്റി ഏറ്റവും കൂടുതൽ ഫ്ലൂറിനുമാണ്.',
      ),
      PscFactItem(
        title: 'ലോഹങ്ങളും ലോഹസങ്കരങ്ങളും (Alloys)',
        factMl: 'പിച്ചള (Brass) = ചെമ്പ് + സിങ്ക്; വെങ്കലം (Bronze) = ചെമ്പ് + ടിൻ; സ്റ്റെയിൻലെസ്സ് സ്റ്റീൽ = ഇരുമ്പ് + ക്രോമിയം + നിക്കൽ + കാർബൺ.',
        prompt: 'ഇരുമ്പിന്റെ ഏറ്റവും ശുദ്ധമായ രൂപം ഏത്?',
        answer: 'പച്ചിരുമ്പ് (Wrought Iron)',
        options: [
          'പച്ചിരുമ്പ് (Wrought Iron)',
          'വാർപ്പിരുമ്പ് (Cast Iron)',
          'സ്റ്റീൽ',
        ],
        tipMl: 'കാർബണിന്റെ അളവ് ഏറ്റവും കുറഞ്ഞതാണ് Wrought Iron (<0.1%); ഏറ്റവും കൂടുതൽ കാർബൺ Pig Iron / Cast Iron-ലാണ്.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'പോളിമറുകളും പ്ലാസ്റ്റിക്കുകളും',
        factMl: 'പ്രകൃതിദത്ത റബ്ബറിന്റെ മോണോമർ ഐസോപ്രീൻ (Isoprene) ആണ്. റബ്ബറിന്റെ ബലം കൂട്ടാൻ സൾഫർ ചേർത്ത് ചൂടാക്കുന്ന പ്രക്രിയയാണ് വൾക്കനൈസേഷൻ (ചാൾസ് ഗുഡ്‌ഇയർ).',
        prompt: 'നോൺ-സ്റ്റിക്ക് പാത്രങ്ങളിൽ പൂശുന്ന ടെഫ്ലോൺ (Teflon) എന്ന പോളിമറിന്റെ രാസനാമം എന്താണ്?',
        answer: 'പോളിടെട്രാഫ്ലൂറോഎഥിലീൻ (PTFE)',
        options: [
          'പോളിടെട്രാഫ്ലൂറോഎഥിലീൻ (PTFE)',
          'പോളിവിനൈൽ ക്ലോറൈഡ് (PVC)',
          'ബേക്കലൈറ്റ്',
          'നൈലോൺ-66',
        ],
        tipMl: 'ആദ്യത്തെ പൂർണ്ണ കൃത്രിമ നാര് നൈലോൺ ആണ്; തെർമോസെറ്റിംഗ് പ്ലാസ്റ്റിക്കിന് ഉദാഹരണമാണ് ബേക്കലൈറ്റ്.',
      ),
      PscFactItem(
        title: 'ദൈനംദിന രസതന്ത്രം',
        factMl: 'ബേക്കിംഗ് സോഡ = സോഡിയം ബൈകാർബണേറ്റ് (NaHCO₃); വാഷിംഗ് സോഡ = സോഡിയം കാർബണേറ്റ് (Na₂CO₃·10H₂O); ബ്ലീച്ചിംഗ് പൗഡർ = Ca(OCl)₂.',
        prompt: 'സിമന്റ് സെറ്റ് ചെയ്യുന്ന സമയം നിയന്ത്രിക്കുന്നതിനായി അതിൽ ചേർക്കുന്ന പദാർത്ഥം ഏത്?',
        answer: 'ജിപ്സം (Gypsum)',
        options: [
          'ജിപ്സം (Gypsum)',
          'പ്ലാസ്റ്റർ ഓഫ് പാരീസ്',
          'ക്വാർട്സ്',
          'ചുണ്ണാമ്പ്',
        ],
        tipMl: 'ജിപ്സം (CaSO₄·2H₂O) 120°C-ൽ ചൂടാക്കിയാൽ പ്ലാസ്റ്റർ ഓഫ് പാരീസ് (CaSO₄·½H₂O) ലഭിക്കും.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'അയിരുകളും ലോഹങ്ങളും',
        factMl: 'അലുമിനിയത്തിന്റെ അയിരാണ് ബോക്സൈറ്റ്; ഇരുമ്പിന്റെ അയിരുകൾ ഹെമറ്റൈറ്റ്, മാഗ്നറ്റൈറ്റ്; മെർക്കുറിയുടേത് സിന്നബാർ.',
        prompt: 'തെറ്റായ ജോഡി ഏത്?',
        answer: 'ഗലീന — സിങ്ക്',
        options: [
          'ബോക്സൈറ്റ് — അലുമിനിയം',
          'ഗലീന — സിങ്ക്',
          'സിന്നബാർ — മെർക്കുറി',
        ],
        tipMl: 'ഗലീന (PbS) ലെഡിന്റെ (Lead) അയിരാണ്; സിങ്കിന്റെ അയിര് കലാമൈൻ / സിങ്ക് ബ്ലെൻഡ്.',
      ),
      PscFactItem(
        title: 'ആസിഡുകളും pH മൂല്യവും',
        factMl: 'ശുദ്ധജലത്തിന്റെ pH = 7; ആസിഡുകൾക്ക് pH < 7; ബേസുകൾക്ക് pH > 7. വിനാഗിരിയിൽ അസറ്റിക് ആസിഡും തൈരിൽ ലാക്ടിക് ആസിഡുമാണ്.',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'ഉറുമ്പിന്റെ കുത്തിൽ അടങ്ങിയിരിക്കുന്നത് സിട്രിക് ആസിഡാണ്',
        options: [
          'രാജദ്രാവകം (Aqua Regia) എന്നാൽ 3 ഭാഗം HCl + 1 ഭാഗം HNO₃ ആണ്',
          'ഉറുമ്പിന്റെ കുത്തിൽ അടങ്ങിയിരിക്കുന്നത് സിട്രിക് ആസിഡാണ്',
          'ബാറ്ററികളിൽ ഉപയോഗിക്കുന്ന ആസിഡ് സൾഫ്യൂറിക് ആസിഡാണ്',
        ],
        tipMl: 'ഉറുമ്പിന്റെയും തേനീച്ചയുടെയും കുത്തിൽ ഫോർമിക് ആസിഡ് (മെഥനോയിക് ആസിഡ്) അടങ്ങിയിരിക്കുന്നു.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'മിശ്രിത അനുപാതം (Alloys)',
        factMl: 'ഭാഗങ്ങളുടെ അളവ് കാണാൻ തൂക്കത്തെ അനുപാത വിഹിതം കൊണ്ട് ഗുണിക്കുക.',
        prompt: 'ചെമ്പും സിങ്കും 7 : 3 എന്ന അനുപാതത്തിൽ ചേർത്ത 50 kg പിച്ചളയിൽ എത്ര കിലോഗ്രാം ചെമ്പുണ്ട്?',
        answer: '35 kg',
        options: ['35 kg', '15 kg', '30 kg'],
        tipMl: '(7 / 10) × 50 = 35 kg.',
      ),
      PscFactItem(
        title: 'അർദ്ധായുസ്സ് (Half-life)',
        factMl: 'ഓരോ അർദ്ധായുസ്സിന് ശേഷവും റേഡിയോ ആക്ടീവ് വസ്തുവിന്റെ അളവ് പകുതിയാകും.',
        prompt: 'ഒരു മൂലകത്തിന്റെ അർദ്ധായുസ്സ് 5 വർഷമാണെങ്കിൽ, 80 ഗ്രാമിൽ നിന്ന് 15 വർഷത്തിന് ശേഷം എത്ര ഗ്രാം അവശേഷിക്കും?',
        answer: '10 ഗ്രാം',
        options: ['10 ഗ്രാം', '20 ഗ്രാം', '5 ഗ്രാം'],
        tipMl: '15 വർഷം = 3 അർദ്ധായുസ്സ്: 80 → 40 → 20 → 10 ഗ്രാം.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • ഉൽകൃഷ്ട വാതകങ്ങൾ (Noble Gases)',
        factMl: 'ആവർത്തനപ്പട്ടികയിലെ 18-ാം ഗ്രൂപ്പിൽ ഹീലിയം, നിയോൺ, ആർഗൺ, ക്രിപ്റ്റോൺ, സെനോൺ, റഡോൺ എന്നിവ ഉൾപ്പെടുന്നു.',
        prompt: 'സാധാരണ വൈദ്യുത ബൾബുകളിൽ ഫിലമെന്റ് ഓക്സീകരിക്കപ്പെടാതിരിക്കാൻ നിറയ്ക്കുന്ന നിഷ്ക്രിയ വാതകം ഏത്?',
        answer: 'ആർഗൺ (Argon)',
        options: ['ആർഗൺ (Argon)', 'സെനോൺ', 'ഹീലിയം'],
        tipMl: 'അന്തരീക്ഷത്തിൽ ഏറ്റവും കൂടുതലുള്ള നിഷ്ക്രിയ വാതകവും ആർഗൺ (0.93%) ആണ്.',
      ),
      PscFactItem(
        title: 'PYQ • കാർബണിന്റെ രൂപാന്തരങ്ങൾ',
        factMl: 'വജ്രം, ഗ്രാഫൈറ്റ്, ഫുള്ളറീൻ എന്നിവ കാർബണിന്റെ ക്രിസ്റ്റലീയ രൂപാന്തരങ്ങളാണ്.',
        prompt: 'വൈദ്യുതി കടത്തിവിടുന്ന ഏക അലോഹ രൂപാന്തരം ഏത്?',
        answer: 'ഗ്രാഫൈറ്റ്',
        options: ['ഗ്രാഫൈറ്റ്', 'വജ്രം', 'സൾഫർ'],
        tipMl: 'ഗ്രാഫൈറ്റിലെ സ്വതന്ത്ര ഇലക്ട്രോണുകൾ കാരണം അത് വൈദ്യുത ചാലകമാണ്; പെൻസിൽ ലെഡിൽ ഉപയോഗിക്കുന്നു.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • പര്യായം',
        factMl: 'സ്വർണ്ണം = കനകം, ഹേമം, സുവർണ്ണം, കാഞ്ചനം. ഇരുമ്പ് = അയസ്സ്, ലോഹം.',
        prompt: '"വെള്ളി" എന്നർത്ഥം വരുന്ന പദം ഏത്?',
        answer: 'രജതം',
        options: ['രജതം', 'താമ്രം', 'കാഞ്ചനം'],
        tipMl: 'രജതം = വെള്ളി; താമ്രം = ചെമ്പ്; കാഞ്ചനം = സ്വർണ്ണം.',
      ),
      PscFactItem(
        title: 'മലയാളം • അർത്ഥവ്യത്യാസം',
        factMl: '"രസം" എന്ന വാക്കിന് മെർക്കുറി (പാദരസം), ചാറ്, കലാരസം എന്നീ അർത്ഥങ്ങളുണ്ട്.',
        prompt: '"പാദരസം" എന്നറിയപ്പെടുന്ന ലോഹം ഏത്?',
        answer: 'മെർക്കുറി',
        options: ['മെർക്കുറി', 'ലീഡ്', 'വെള്ളി'],
        tipMl: 'സാധാരണ ഊഷ്മാവിൽ ദ്രാവകാവസ്ഥയിലുള്ള ഏക ലോഹമാണ് മെർക്കുറി (Quicksilver).',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Idioms',
        factMl: '"Acid test" = a decisive or conclusive test of worth or truth.',
        prompt: 'The upcoming mock exam will be the ___ for our preparation.',
        answer: 'acid test',
        options: ['acid test', 'silver lining', 'golden handshake'],
        tipMl: 'Silver lining = hope in a bad situation; Acid test = true/decisive test.',
      ),
      PscFactItem(
        title: 'English • Prepositions',
        factMl: '"Composed of", "Consist of", "Comprise" (no "of" after active comprise).',
        prompt: 'Bronze is composed ___ copper and tin.',
        answer: 'of',
        options: ['of', 'with', 'from'],
        tipMl: 'Composed of / Consists of.',
      ),
    ],
    matchPairs: [
      PscMatchPair('ബോക്സൈറ്റ്', 'അലുമിനിയം'),
      PscMatchPair('ഗലീന', 'ലെഡ് (Lead)'),
      PscMatchPair('പിച്ചള (Brass)', 'ചെമ്പ് + സിങ്ക്'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 43: Indian National Movement — Revolutionaries, Subhas Bose & INA
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day43 = _DayBundle(
    story: [
      PscFactItem(
        title: 'വിപ്ലവ പ്രസ്ഥാനങ്ങളും പ്രമുഖ സംഭവങ്ങളും',
        factMl: '1924-ൽ സച്ചിന്ദ്രനാഥ് സന്യാൽ ഹിന്ദുസ്ഥാൻ റിപ്പബ്ലിക്കൻ അസോസിയേഷൻ (HRA) സ്ഥാപിച്ചു; 1928-ൽ ചന്ദ്രശേഖർ ആസാദും ഭഗത് സിംഗും ചേർന്ന് HSRA രൂപീകരിച്ചു.',
        prompt: '1925 ഓഗസ്റ്റ് 9-ന് നടന്ന കാക്കോരി ട്രെയിൻ കൊള്ളയ്ക്ക് നേതൃത്വം നൽകിയ വിപ്ലവകാരി ആരായിരുന്നു?',
        answer: 'രാംപ്രസാദ് ബിസ്മിൽ',
        options: [
          'രാംപ്രസാദ് ബിസ്മിൽ',
          'ഖുദിറാം ബോസ്',
          'സൂര്യ സെൻ',
        ],
        tipMl: 'രാംപ്രസാദ് ബിസ്മിൽ, അഷ്ഫഖുള്ള ഖാൻ എന്നിവരെ കാക്കോരി കേസിൽ തൂക്കിലേറ്റി.',
      ),
      PscFactItem(
        title: 'സുഭാഷ് ചന്ദ്ര ബോസും INA-യും',
        factMl: '1938 ഹരിപുര, 1939 ത്രിപുരി കോൺഗ്രസ് സമ്മേളനങ്ങളിൽ സുഭാഷ് ചന്ദ്ര ബോസ് പ്രസിഡന്റായി. 1939-ൽ ഫോർവേഡ് ബ്ലോക്ക് സ്ഥാപിച്ചു.',
        prompt: '"ആസാദ് ഹിന്ദ് ഫൗജ്" (INA) ആദ്യമായി രൂപീകരിക്കാൻ മുൻകൈ എടുത്തത് ആരായിരുന്നു?',
        answer: 'ക്യാപ്റ്റൻ മോഹൻ സിംഗ് & റാഷ് ബിഹാരി ബോസ്',
        options: [
          'ക്യാപ്റ്റൻ മോഹൻ സിംഗ് & റാഷ് ബിഹാരി ബോസ്',
          'ലാലാ ഹർദയാൽ',
          'ഭഗത് സിംഗ്',
        ],
        tipMl: '1943 ഒക്ടോബർ 21-ന് സിംഗപ്പൂരിൽ സുഭാഷ് ചന്ദ്ര ബോസ് താൽക്കാലിക ആസാദ് ഹിന്ദ് സർക്കാർ രൂപീകരിച്ചു.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'ഗദ്ദർ പാർട്ടിയും ചിറ്റഗോംഗ് ആയുധശാല ആക്രമണവും',
        factMl: '1913-ൽ സാൻ ഫ്രാൻസിസ്കോയിൽ ലാലാ ഹർദയാൽ, സോഹൻ സിംഗ് ഭക്ന എന്നിവർ ചേർന്ന് ഗദ്ദർ പാർട്ടി സ്ഥാപിച്ചു.',
        prompt: '1930-ലെ ചിറ്റഗോംഗ് ആയുധശാല ആക്രമണത്തിന് (Chittagong Armoury Raid) നേതൃത്വം നൽകിയ "മാസ്റ്റർ ദാ" ആര്?',
        answer: 'സൂര്യ സെൻ',
        options: [
          'സൂര്യ സെൻ',
          'ജതിൻ ദാസ്',
          'രാജ്ഗുരു',
          'ഉദ്ദം സിംഗ്',
        ],
        tipMl: 'സൂര്യ സെന്നിന്റെ സംഘത്തിൽ പ്രീതിലത വദ്ദേദാർ, കൽപ്പന ദത്ത എന്നിവരും ഉണ്ടായിരുന്നു.',
      ),
      PscFactItem(
        title: 'സ്വരാജ് പാർട്ടിയും സൈമൺ കമ്മീഷനും',
        factMl: '1923 ജനുവരി 1-ന് സി.ആർ. ദാസും മോത്തിലാൽ നെഹ്‌റുവും ചേർന്ന് സ്വരാജ് പാർട്ടി രൂപീകരിച്ചു.',
        prompt: '1940-ൽ ലണ്ടനിൽ വെച്ച് മൈക്കിൾ ഒഡ്വയറിനെ വെടിവെച്ചു കൊന്ന ഇന്ത്യൻ വിപ്ലവകാരി ആര്?',
        answer: 'ഉദ്ദം സിംഗ്',
        options: [
          'ഉദ്ദം സിംഗ്',
          'മദൻ ലാൽ ദിംഗ്ര',
          'ഭഗത് സിംഗ്',
          'സുഖ്‌ദേവ്',
        ],
        tipMl: 'ജാലിയൻവാലാബാഗ് കൂട്ടക്കൊലയ്ക്ക് (1919) പ്രതികാരമായിട്ടാണ് ഉദ്ദം സിംഗ് ഒഡ്വയറിനെ വധിച്ചത്.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'വിപ്ലവ പ്രസ്ഥാനങ്ങൾ',
        factMl: '1929 ഏപ്രിൽ 8-ന് ഭഗത് സിംഗും ബതുകേശ്വർ ദത്തും കേന്ദ്ര അസംബ്ലിയിൽ ബോംബെറിഞ്ഞു; 1931 മാർച്ച് 23-ന് ഭഗത് സിംഗ്, രാജ്ഗുരു, സുഖ്‌ദേവ് എന്നിവരെ തൂക്കിലേറ്റി.',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'ഭഗത് സിംഗ് ആൻഡമാൻ സെല്ലുലാർ ജയിലിൽ വെച്ചാണ് തൂക്കിലേറ്റപ്പെട്ടത്',
        options: [
          '1926-ൽ ഭഗത് സിംഗ് നൗജവാൻ ഭാരത് സഭ സ്ഥാപിച്ചു',
          'ഭഗത് സിംഗ് ആൻഡമാൻ സെല്ലുലാർ ജയിലിൽ വെച്ചാണ് തൂക്കിലേറ്റപ്പെട്ടത്',
          'സാന്റേഴ്സ് വധക്കേസിലാണ് (Lahore Conspiracy Case) ഭഗത് സിംഗിന് വധശിക്ഷ ലഭിച്ചത്',
        ],
        tipMl: 'ഭഗത് സിംഗിനെയും കൂട്ടാളികളെയും ലാഹോർ സെൻട്രൽ ജയിലിലാണ് തൂക്കിലേറ്റിയത്.',
      ),
      PscFactItem(
        title: 'സുഭാഷ് ചന്ദ്ര ബോസ് & INA',
        factMl: 'INA-യിലെ വനിതാ റെജിമെന്റിന്റെ പേര് റാണി ഝാൻസി റെജിമെന്റ് എന്നായിരുന്നു (ക്യാപ്റ്റൻ ലക്ഷ്മി സെഹ്ഗാൾ).',
        prompt: 'ചേരാത്ത ജോഡി ഏത്?',
        answer: 'ഇന്ത്യൻ നാഷണൽ ആർമി വിചാരണ — ബോംബെ ഹൈക്കോടതി',
        options: [
          '"ജയ് ഹിന്ദ്", "ദില്ലി ചലോ" — സുഭാഷ് ചന്ദ്ര ബോസ്',
          'ഇന്ത്യൻ നാഷണൽ ആർമി വിചാരണ — ബോംബെ ഹൈക്കോടതി',
          'ആൻഡമാൻ-നിക്കോബാർ ദ്വീപുകൾ — ഷഹീദ്, സ്വരാജ്',
        ],
        tipMl: 'ചരിത്രപ്രസിദ്ധമായ INA വിചാരണ നടന്നത് ഡൽഹിയിലെ ചെങ്കോട്ടയിലാണ് (Red Fort, 1945).',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'പ്രായം സംബന്ധിച്ച കണക്ക് (Ages)',
        factMl: 'രണ്ട് പേരുടെ പ്രായവ്യത്യാസം എല്ലാക്കാലത്തും തുല്യമായിരിക്കും.',
        prompt: 'അച്ഛന്റെയും മകന്റെയും ഇപ്പോഴത്തെ പ്രായത്തിന്റെ അനുപാതം 5 : 2 ആണ്. അവരുടെ പ്രായങ്ങളുടെ തുക 56 ആയാൽ മകന്റെ പ്രായം എത്ര?',
        answer: '16 വയസ്സ്',
        options: ['16 വയസ്സ്', '20 വയസ്സ്', '14 വയസ്സ്'],
        tipMl: '5x + 2x = 56 → 7x = 56 → x = 8 → മകൻ = 2 × 8 = 16.',
      ),
      PscFactItem(
        title: 'വർഷങ്ങൾ തമ്മിലുള്ള വ്യത്യാസം',
        factMl: 'ലളിതമായ കുറയ്ക്കൽ വഴി വാർഷികങ്ങൾ കണ്ടെത്താം.',
        prompt: '1907-ലെ സൂററ്റ് പിളർപ്പിനും 1916-ലെ ലഖ്‌നൗ ഉടമ്പടിക്കും ശേഷം എത്ര വർഷം കഴിഞ്ഞാണ് 1938-ലെ ഹരിപുര സമ്മേളനം നടന്നത്?',
        answer: '22 വർഷം',
        options: ['22 വർഷം', '31 വർഷം', '20 വർഷം'],
        tipMl: '1938 - 1916 = 22 വർഷം.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • അഭിനവ് ഭാരതും പ്രസ്ഥാനങ്ങളും',
        factMl: '1904-ൽ വി.ഡി. സവർക്കർ "അഭിനവ് ഭാരത് സൊസൈറ്റി" സ്ഥാപിച്ചു. 1905-ൽ ശ്യാംജി കൃഷ്ണ വർമ്മ ലണ്ടനിൽ "ഇന്ത്യാ ഹൗസ്" സ്ഥാപിച്ചു.',
        prompt: 'ഇന്ത്യൻ വിപ്ലവത്തിന്റെ മാതാവ് (Mother of Indian Revolution) എന്നറിയപ്പെടുന്നത് ആര്?',
        answer: 'മാഡം ഭിക്കാജി കാമ',
        options: [
          'മാഡം ഭിക്കാജി കാമ',
          'ആനി ബസന്റ്',
          'സരോജിനി നായിഡു',
        ],
        tipMl: '1907-ൽ ജർമ്മനിയിലെ സ്റ്റട്ട്ഗാർട്ടിൽ വെച്ച് മാഡം കാമ ആദ്യമായി ഇന്ത്യൻ പതാക ഉയർത്തി.',
      ),
      PscFactItem(
        title: 'PYQ • മുദ്രാവാക്യങ്ങൾ',
        factMl: '"ഇൻക്വിലാബ് സിന്ദാബാദ്" എന്ന മുദ്രാവാക്യം രചിച്ചത് ഹസ്രത് മൊഹാനി ആണെങ്കിലും പ്രചരിപ്പിച്ചത് ഭഗത് സിംഗ് ആണ്.',
        prompt: '"നിങ്ങൾ എനിക്ക് രക്തം തരൂ, ഞാൻ നിങ്ങൾക്ക് സ്വാതന്ത്ര്യം തരാം" എന്ന് ആഹ്വാനം ചെയ്തത് ആര്?',
        answer: 'സുഭാഷ് ചന്ദ്ര ബോസ്',
        options: [
          'സുഭാഷ് ചന്ദ്ര ബോസ്',
          'ബാലഗംഗാധര തിലക്',
          'ലാലാ ലജ്പത് റായ്',
        ],
        tipMl: 'ബർമ്മയിൽ വെച്ചാണ് സുഭാഷ് ചന്ദ്ര ബോസ് ഈ പ്രശസ്ത ആഹ്വാനം നടത്തിയത്.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • പര്യായം',
        factMl: 'യുദ്ധം = സമരം, പോര്, രണം, ആഹവം. സ്വാതന്ത്ര്യം = മോചനം, മുക്തി.',
        prompt: '"രക്തസാക്ഷി" എന്നർത്ഥം വരുന്ന പദം ഏത്?',
        answer: 'ബലിദാനി / ഷഹീദ്',
        options: ['ബലിദാനി / ഷഹീദ്', 'അധിനിവേശകൻ', 'രാജ്യദ്രോഹി'],
        tipMl: 'ദേശത്തിന് വേണ്ടി ജീവൻ ബലിയർപ്പിച്ചവരെ ബലിദാനി / രക്തസാക്ഷി എന്ന് വിളിക്കുന്നു.',
      ),
      PscFactItem(
        title: 'മലയാളം • വിഗ്രഹിക്കൽ',
        factMl: 'തത്പുരുഷ സമാസത്തിൽ വിഭക്തി വ്യക്തമാക്കണം.',
        prompt: '"ദേശസ്നേഹം" എന്ന പദം വിഗ്രഹിക്കുമ്പോൾ ലഭിക്കുന്നത്?',
        answer: 'ദേശത്തോടുള്ള സ്നേഹം',
        options: [
          'ദേശത്തോടുള്ള സ്നേഹം',
          'ദേശവും സ്നേഹവും',
          'ദേശത്തിന്റെ സ്നേഹം',
        ],
        tipMl: 'സംയോജികാ തത്പുരുഷൻ (ദേശത്തോടുള്ള സ്നേഹം).',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Idioms',
        factMl: '"Lay down one’s life" = sacrifice one’s life; "Stick to one’s guns" = refuse to change one’s stance.',
        prompt: 'The freedom fighters were ready to ___ for their motherland.',
        answer: 'lay down their lives',
        options: [
          'lay down their lives',
          'break the ice',
          'beat around the bush',
        ],
        tipMl: 'Lay down life = die willingly for a cause.',
      ),
      PscFactItem(
        title: 'English • Active/Passive (Imperative)',
        factMl: 'Passive of "Let + object + be + V3" for commands.',
        prompt: 'Change into passive: "Hoist the national flag."',
        answer: 'Let the national flag be hoisted.',
        options: [
          'Let the national flag be hoisted.',
          'The national flag is hoisted.',
          'Let the national flag hoisted.',
        ],
        tipMl: 'Imperative passive: Let + object + be + past participle.',
      ),
    ],
    matchPairs: [
      PscMatchPair('അഭിനവ് ഭാരത്', 'വി.ഡി. സവർക്കർ'),
      PscMatchPair('ഗദ്ദർ പാർട്ടി', 'ലാലാ ഹർദയാൽ'),
      PscMatchPair('റാണി ഝാൻസി റെജിമെന്റ്', 'ക്യാപ്റ്റൻ ലക്ഷ്മി സെഹ്ഗാൾ'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 44: Kerala Renaissance — Agitations, Memorials & Women Reformers
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day44 = _DayBundle(
    story: [
      PscFactItem(
        title: 'മലയാളി മെമ്മോറിയലും ഈഴവ മെമ്മോറിയലും',
        factMl: '1891 ജനുവരി 1-ന് ജി.പി. പിള്ളയുടെ നേതൃത്വത്തിൽ 10,028 പേർ ഒപ്പിട്ട മലയാളി മെമ്മോറിയൽ ശ്രീമൂലം തിരുനാളിന് സമർപ്പിച്ചു. 1896-ൽ ഡോ. പൽപ്പു ഈഴവ മെമ്മോറിയൽ സമർപ്പിച്ചു.',
        prompt: '1932-ലെ നിവർത്തന പ്രക്ഷോഭത്തിന് (Abstention Movement) നേതൃത്വം നൽകിയ ത്രിമൂർത്തികൾ ആരെല്ലാം?',
        answer: 'സി. കേശവൻ, എൻ.വി. ജോസഫ്, പി.കെ. കുഞ്ഞ്',
        options: [
          'സി. കേശവൻ, എൻ.വി. ജോസഫ്, പി.കെ. കുഞ്ഞ്',
          'ടി.കെ. മാധവൻ, കേളപ്പൻ, മന്നത്ത് പത്മനാഭൻ',
          'കുമാരനാശാൻ, മുൽക്കൂട്ടി, സഹോദരൻ അയ്യപ്പൻ',
        ],
        tipMl: 'നിവർത്തന പ്രക്ഷോഭം = ഈഴവ, ക്രിസ്ത്യൻ, മുസ്ലീം സമുദായങ്ങൾക്ക് നിയമസഭയിലും സർക്കാർ സർവീസിലും സംവരണം ആവശ്യപ്പെട്ട് നടത്തിയ സമരം.',
      ),
      PscFactItem(
        title: 'വൈക്കം സത്യാഗ്രഹവും ഗുരുവായൂർ സത്യാഗ്രഹവും',
        factMl: '1924 മാർച്ച് 30-ന് വൈക്കം സത്യാഗ്രഹവും (603 ദിവസം), 1931 നവംബർ 1-ന് കെ. കേളപ്പന്റെ നേതൃത്വത്തിൽ ഗുരുവായൂർ സത്യാഗ്രഹവും ആരംഭിച്ചു.',
        prompt: 'വൈക്കം സത്യാഗ്രഹത്തിന് ഐക്യദാർഢ്യം പ്രഖ്യാപിച്ച് മന്നത്ത് പത്മനാഭൻ നയിച്ച ജാഥ ഏത് പേരിൽ അറിയപ്പെടുന്നു?',
        answer: 'സവർണ്ണ ജാഥ',
        options: ['സവർണ്ണ ജാഥ', 'പട്ടിണി ജാഥ', 'യാചനാ യാത്ര'],
        tipMl: 'പട്ടിണി ജാഥ (1936) = എ.കെ. ഗോപാലൻ (കണ്ണൂർ മുതൽ മദ്രാസ് വരെ); യാചനാ യാത്ര = വി.ടി. ഭട്ടതിരിപ്പാട്.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'കേരളത്തിലെ നവോത്ഥാന നായികമാർ',
        factMl: 'എ.വി. കുട്ടിമാളു അമ്മ, അക്കമ്മ ചെറിയാൻ (തിരുവിതാംകൂറിന്റെ ജോൻ ഓഫ് ആർക്ക്), ആനി മസ്ക്രീൻ, ലളിതാംബിക അന്തർജ്ജനം, പാർവ്വതി നെന്മേനിമംഗലം എന്നിവർ നവോത്ഥാന പോരാട്ടങ്ങളിൽ തിളങ്ങി.',
        prompt: 'തിരുവിതാംകൂർ നിയമസഭയിൽ പ്രസംഗിച്ച ആദ്യ വനിതയും "തിരുവിതാംകൂറിന്റെ ഝാൻസി റാണി" എന്ന് ഗാന്ധിജി വിശേഷിപ്പിച്ചതും ആരെയാണ്?',
        answer: 'അക്കമ്മ ചെറിയാൻ',
        options: [
          'അക്കമ്മ ചെറിയാൻ',
          'ആനി മസ്ക്രീൻ',
          'തോട്ടയ്ക്കാട്ട് മാധവിയമ്മ',
          'ദാക്ഷായണി വേലായുധൻ',
        ],
        tipMl: 'ഇന്ത്യൻ ഭരണഘടനാ നിർമ്മാണ സഭയിലെ ഏക ദളിത് വനിതയായിരുന്നു ദാക്ഷായണി വേലായുധൻ.',
      ),
      PscFactItem(
        title: 'ക്ഷേത്രപ്രവേശന വിളംബരം & കല്ലുമാല സമരം',
        factMl: '1936 നവംബർ 12-ന് ശ്രീ ചിത്തിര തിരുനാൾ ബാലരാമവർമ്മ ക്ഷേത്രപ്രവേശന വിളംബരം പുറപ്പെടുവിച്ചു (ആധുനിക തിരുവിതാംകൂറിന്റെ മാഗ്നാകാർട്ട).',
        prompt: '1915-ൽ കൊല്ലം പെരിനാട് വെച്ച് അയ്യങ്കാളിയുടെ നേതൃത്വത്തിൽ നടന്ന ചരിത്രപ്രസിദ്ധമായ സമരം ഏത്?',
        answer: 'കല്ലുമാല സമരം',
        options: [
          'കല്ലുമാല സമരം',
          'ചാന്നാർ ലഹള',
          'തോൾവിറക് സമരം',
          'പാലിയം സമരം',
        ],
        tipMl: 'അടിമത്തത്തിന്റെ അടയാളമായ കല്ലുമാലകൾ പൊട്ടിച്ചെറിഞ്ഞ സമരം 1915 ഒക്ടോബർ 24-ന് കൊല്ലം പീരങ്കി മൈതാനത്ത്.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'പ്രധാന സമരങ്ങളും നേതാക്കളും',
        factMl: '1947-48 ലെ പാലിയം സമരത്തിന് (ചേന്ദമംഗലം) എ.ജി. വേലായുധൻ രക്തസാക്ഷിത്വം വഹിച്ചു.',
        prompt: 'തെറ്റായ ജോഡി ഏത്?',
        answer: 'ഗുരുവായൂർ സത്യാഗ്രഹം — ടി.കെ. മാധവൻ',
        options: [
          'ചാന്നാർ ലഹള — തെക്കൻ തിരുവിതാംകൂർ (1813–1859)',
          'ഗുരുവായൂർ സത്യാഗ്രഹം — ടി.കെ. മാധവൻ',
          'കുണ്ടറ വിളംബരം — വേലുത്തമ്പി ദളവ (1809)',
        ],
        tipMl: 'ഗുരുവായൂർ സത്യാഗ്രഹത്തിന് നേതൃത്വം നൽകിയത് കെ. കേളപ്പൻ (വളണ്ടിയർ ക്യാപ്റ്റൻ എ.കെ.ജി, കൃഷ്ണപിള്ള) ആയിരുന്നു; ടി.കെ. മാധവൻ വൈക്കം സത്യാഗ്രഹ നായകൻ.',
      ),
      PscFactItem(
        title: 'വനിതാ നവോത്ഥാന വസ്തുതകൾ',
        factMl: '1924-ൽ കൊച്ചി നിയമസഭയിലേക്ക് നാമനിർദ്ദേശം ചെയ്യപ്പെട്ട ആദ്യ വനിത തോട്ടയ്ക്കാട്ട് മാധവിയമ്മയാണ്.',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'ഇന്ത്യൻ പാർലമെന്റിലെ ആദ്യ കേരളീയ വനിതാ എം.പി അക്കമ്മ ചെറിയാൻ ആയിരുന്നു',
        options: [
          'പാർവ്വതി നെന്മേനിമംഗലം അന്തർജ്ജനങ്ങളുടെ ഘോഷ ബഹിഷ്കരണത്തിന് നേതൃത്വം നൽകി',
          'ഇന്ത്യൻ പാർലമെന്റിലെ ആദ്യ കേരളീയ വനിതാ എം.പി അക്കമ്മ ചെറിയാൻ ആയിരുന്നു',
          'ആര്യ പള്ളം അന്തർജ്ജന സമാജവുമായി ബന്ധപ്പെട്ട് പ്രവർത്തിച്ചു',
        ],
        tipMl: 'കേരളത്തിൽ നിന്നുള്ള ആദ്യ വനിതാ ലോക്‌സഭാ എം.പി ആനി മസ്ക്രീൻ (1952, തിരുവനന്തപുരം) ആണ്.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'സമയവും ജോലിയും (Time & Work)',
        factMl: 'A-യും B-യും ചേർന്നുള്ള സമയം = (A × B) / (A + B).',
        prompt: 'ഒരു ജോലി A തനിച്ച് 12 ദിവസത്തിലും B തനിച്ച് 24 ദിവസത്തിലും ചെയ്യുമെങ്കിൽ, ഇരുവരും ചേർന്ന് എത്ര ദിവസം കൊണ്ട് തീർക്കും?',
        answer: '8 ദിവസം',
        options: ['8 ദിവസം', '10 ദിവസം', '6 ദിവസം'],
        tipMl: '(12 × 24) / (12 + 24) = 288 / 36 = 8 ദിവസം.',
      ),
      PscFactItem(
        title: 'അനുപാതവും പ്രായവും',
        factMl: 'വർഷങ്ങൾക്കിടയിലുള്ള അന്തരം എളുപ്പത്തിൽ ശതമാനത്തിലാക്കുക.',
        prompt: '1924-നും 1936-നും ഇടയിലുള്ള കാലയളവ് 1936-നും 1984-നും ഇടയിലുള്ള കാലയളവിന്റെ എത്ര ഭാഗമാണ്?',
        answer: '1/4',
        options: ['1/4', '1/3', '1/5'],
        tipMl: '(1936 - 1924) = 12; (1984 - 1936) = 48; 12 / 48 = 1/4.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • മിശ്രഭോജനവും സഹോദര പ്രസ്ഥാനവും',
        factMl: '1917 മെയ് 29-ന് ചെറായിയിൽ വെച്ച് സഹോദരൻ അയ്യപ്പൻ മിശ്രഭോജനം സംഘടിപ്പിച്ചു.',
        prompt: '"ജാതി വേണ്ട, മതം വേണ്ട, ദൈവം വേണ്ട മനുഷ്യന്" എന്ന മുദ്രാവാക്യം ഉയർത്തിയത് ആര്?',
        answer: 'സഹോദരൻ അയ്യപ്പൻ',
        options: ['സഹോദരൻ അയ്യപ്പൻ', 'പൊയ്കയിൽ യോഹന്നാൻ', 'വാഗ്ഭടാനന്ദൻ'],
        tipMl: 'സഹോദര സംഘം സ്ഥാപിച്ചതും "സഹോദരൻ" പത്രം ആരംഭിച്ചതും സഹോദരൻ അയ്യപ്പനാണ്.',
      ),
      PscFactItem(
        title: 'PYQ • അക്ഷരശ്ലോകവും ജാഥകളും',
        factMl: 'വൈക്കം സത്യാഗ്രഹവുമായി ബന്ധപ്പെട്ട് "വൈക്കം ഹീറോ" എന്ന് തമിഴ്നാട്ടിൽ അറിയപ്പെട്ട നേതാവാണ് ഇ.വി. രാമസ്വാമി നായ്ക്കർ (പെരിയാർ).',
        prompt: 'കേരളത്തിലെ ആദ്യത്തെ ട്രേഡ് യൂണിയൻ (തിരുവിതാംകൂർ ലേബർ അസോസിയേഷൻ - 1922) സ്ഥാപിച്ചത് ആര്?',
        answer: 'വാടപ്പുറം പി.കെ. ബാവ',
        options: ['വാടപ്പുറം പി.കെ. ബാവ', 'പി. കൃഷ്ണപിള്ള', 'ആർ. സുഗതൻ'],
        tipMl: 'ആലപ്പുഴയിൽ 1922-ലാണ് വാടപ്പുറം ബാവ തിരുവിതാംകൂർ ലേബർ അസോസിയേഷൻ സ്ഥാപിച്ചത്.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • ഉദ്ധരണികൾ',
        factMl: '"തൊഴിലാളിവർഗ്ഗത്തിന്റെ നട്ടെല്ല്" പോലുള്ള സാഹിത്യ പ്രയോഗങ്ങൾ പ്രധാനമാണ്.',
        prompt: '"അടുക്കളയിൽ നിന്ന് അരങ്ങത്തേക്ക്" എന്ന വിപ്ലവ നാടകം രചിച്ചത് ആര്?',
        answer: 'വി.ടി. ഭട്ടതിരിപ്പാട്',
        options: [
          'വി.ടി. ഭട്ടതിരിപ്പാട്',
          'എം.ആർ. ഭട്ടതിരിപ്പാട്',
          'പ്രേംജി',
        ],
        tipMl: '1929-ൽ അവതരിപ്പിച്ച ഈ നാടകം നമ്പൂതിരി സമുദായത്തിലെ അനാചാരങ്ങൾക്കെതിരെയുള്ള ശക്തമായ ശബ്ദമായിരുന്നു.',
      ),
      PscFactItem(
        title: 'മലയാളം • അർത്ഥം',
        factMl: 'വിളംബരം = ഔദ്യോഗിക പ്രഖ്യാപനം; നിവർത്തനം = പിന്മാറ്റം/ബഹിഷ്കരണം.',
        prompt: '"യാചന" എന്ന വാക്കിന്റെ അർത്ഥം?',
        answer: 'അപേക്ഷ / ഭിക്ഷാടനം',
        options: ['അപേക്ഷ / ഭിക്ഷാടനം', 'സമ്മാനം', 'വിജയം'],
        tipMl: 'വി.ടി. ഭട്ടതിരിപ്പാടിന്റെ 1931-ലെ തൃശ്ശൂർ-ചന്ദനക്കാവ് യാത്ര യാചനാ യാത്ര എന്നറിയപ്പെടുന്നു.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Vocabulary',
        factMl: '"Emancipation" = freeing from social/political restrictions; "Suffrage" = right to vote.',
        prompt: 'The Temple Entry Proclamation was a milestone in social ___.',
        answer: 'emancipation',
        options: ['emancipation', 'procrastination', 'exploitation'],
        tipMl: 'Emancipation = liberation (വിമോചനം).',
      ),
      PscFactItem(
        title: 'English • Prepositions',
        factMl: 'Abstain "from" voting; Protest "against" injustice.',
        prompt: 'Several communities decided to abstain ___ the election.',
        answer: 'from',
        options: ['from', 'of', 'by'],
        tipMl: 'Abstain always takes "from" (Abstention Movement = നിവർത്തന പ്രക്ഷോഭം).',
      ),
    ],
    matchPairs: [
      PscMatchPair('മലയാളി മെമ്മോറിയൽ', '1891 (ജി.പി. പിള്ള)'),
      PscMatchPair('കല്ലുമാല സമരം', '1915 (അയ്യങ്കാളി)'),
      PscMatchPair('ക്ഷേത്രപ്രവേശന വിളംബരം', '1936 നവംബർ 12'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 45: Constitution — Schedules, Writs, Emergency & Constitutional Bodies
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day45 = _DayBundle(
    story: [
      PscFactItem(
        title: 'അഞ്ച് റിട്ടുകൾ (Writs - Art 32 & 226)',
        factMl: 'മൗലികാവകാശ സംരക്ഷണത്തിനായി സുപ്രീം കോടതി Article 32 പ്രകാരവും ഹൈക്കോടതി Article 226 പ്രകാരവും 5 റിട്ടുകൾ പുറപ്പെടുവിക്കുന്നു.',
        prompt: 'അന്യായമായി തടങ്കലിൽ വെച്ചിരിക്കുന്ന വ്യക്തിയെ കോടതിയിൽ ഹാജരാക്കാൻ ഉത്തരവിടുന്ന റിട്ട് ഏത്?',
        answer: 'ഹേബിയസ് കോർപ്പസ് (Habeas Corpus)',
        options: [
          'ഹേബിയസ് കോർപ്പസ് (Habeas Corpus)',
          'മാൻഡമസ് (Mandamus)',
          'സെർഷ്യോററി (Certiorari)',
        ],
        tipMl: 'Mandamus = പൊതുഉദ്യോഗസ്ഥനോട് കർത്തവ്യം ചെയ്യാൻ ("We Command"); Quo Warranto = അധികാരയോഗ്യത ചോദ്യം ചെയ്യാൻ.',
      ),
      PscFactItem(
        title: 'അടിയന്തരാവസ്ഥാ വ്യവസ്ഥകൾ (Part XVIII)',
        factMl: 'ദേശീയ അടിയന്തരാവസ്ഥ (Art 352), രാഷ്ട്രപതി ഭരണം/സംസ്ഥാന അടിയന്തരാവസ്ഥ (Art 356), സാമ്പത്തിക അടിയന്തരാവസ്ഥ (Art 360) എന്നിങ്ങനെ മൂന്ന് തരമുണ്ട്.',
        prompt: 'ഇന്ത്യയിൽ ഇതുവരെ ഒരു തവണ പോലും പ്രഖ്യാപിച്ചിട്ടില്ലാത്ത അടിയന്തരാവസ്ഥ ഏത്?',
        answer: 'സാമ്പത്തിക അടിയന്തരാവസ്ഥ (Art 360)',
        options: [
          'സാമ്പത്തിക അടിയന്തരാവസ്ഥ (Art 360)',
          'ദേശീയ അടിയന്തരാവസ്ഥ (Art 352)',
          'രാഷ്ട്രപതി ഭരണം (Art 356)',
        ],
        tipMl: 'ദേശീയ അടിയന്തരാവസ്ഥ 3 തവണ (1962, 1971, 1975) പ്രഖ്യാപിച്ചിട്ടുണ്ട്; Art 360 ഇതുവരെ പ്രയോഗിച്ചിട്ടില്ല.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'ഭരണഘടനാ സ്ഥാപനങ്ങൾ (Constitutional Bodies)',
        factMl: 'തെരഞ്ഞെടുപ്പ് കമ്മീഷൻ (Art 324), UPSC (Art 315), CAG (Art 148), അറ്റോർണി ജനറൽ (Art 76), അഡ്വക്കേറ്റ് ജനറൽ (Art 165).',
        prompt: 'പൊതുഖജനാവിന്റെ കാവൽക്കാരൻ (Guardian of Public Purse) എന്നറിയപ്പെടുന്ന ഭരണഘടനാ പദവി ഏത്?',
        answer: 'കൺട്രോളർ ആൻഡ് ഓഡിറ്റർ ജനറൽ (CAG)',
        options: [
          'കൺട്രോളർ ആൻഡ് ഓഡിറ്റർ ജനറൽ (CAG)',
          'അറ്റോർണി ജനറൽ',
          'ധനകാര്യ കമ്മീഷൻ',
          'സോളിസിറ്റർ ജനറൽ',
        ],
        tipMl: 'CAG-യുടെ കാലാവധി 6 വർഷം അല്ലെങ്കിൽ 65 വയസ്സ് ഏതാണ് ആദ്യം അത്.',
      ),
      PscFactItem(
        title: 'പ്രധാന പട്ടികകൾ (Schedules)',
        factMl: '8-ാം പട്ടിക (22 ഔദ്യോഗിക ഭാഷകൾ), 10-ാം പട്ടിക (കൂറുമാറ്റ നിരോധന നിയമം - 52-ാം ഭേദഗതി 1985), 11-ാം പട്ടിക (പഞ്ചായത്തുകൾ), 12-ാം പട്ടിക (മുനിസിപ്പാലിറ്റികൾ).',
        prompt: 'കേന്ദ്ര-സംസ്ഥാന അധികാര വിഭജനത്തെക്കുറിച്ച് (Union, State, Concurrent Lists) പ്രതിപാദിക്കുന്ന പട്ടിക ഏത്?',
        answer: 'ഏഴാം പട്ടിക (7th Schedule)',
        options: [
          'ഏഴാം പട്ടിക (7th Schedule)',
          'ആറാം പട്ടിക',
          'എട്ടാം പട്ടിക',
          'ഒമ്പതാം പട്ടിക',
        ],
        tipMl: '6-ാം പട്ടിക = അസം, മേഘാലയ, ത്രിപുര, മിസോറാം ഗോത്രമേഖലകൾ; 9-ാം പട്ടിക = ഭൂപരിഷ്കരണം (1st Amendment 1951).',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'അടിയന്തരാവസ്ഥയും ഭേദഗതികളും',
        factMl: '44-ാം ഭേദഗതി (1978) പ്രകാരം Art 352-ലെ "Internal Disturbance" എന്നതിന് പകരം "Armed Rebellion" എന്നാക്കി മാറ്റി.',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'ദേശീയ അടിയന്തരാവസ്ഥയിൽ Article 20, 21 എന്നിവയും സസ്പെൻഡ് ചെയ്യപ്പെടും',
        options: [
          '44-ാം ഭേദഗതി പ്രകാരം അടിയന്തരാവസ്ഥയ്ക്ക് മന്ത്രിസഭയുടെ രേഖാമൂലമുള്ള ശുപാർശ വേണം',
          'ദേശീയ അടിയന്തരാവസ്ഥയിൽ Article 20, 21 എന്നിവയും സസ്പെൻഡ് ചെയ്യപ്പെടും',
          'അടിയന്തരാവസ്ഥാ വ്യവസ്ഥകൾ ജർമ്മനിയിലെ വെയ്മർ ഭരണഘടനയിൽ നിന്ന് സ്വാധീനിക്കപ്പെട്ടവയാണ്',
        ],
        tipMl: 'Article 20-ഉം 21-ഉം (ജീവനും വ്യക്തിസ്വാതന്ത്ര്യവും) ദേശീയ അടിയന്തരാവസ്ഥയിലും സസ്പെൻഡ് ചെയ്യാൻ കഴിയില്ല (Art 359).',
      ),
      PscFactItem(
        title: 'ഭരണഘടനാ പദവികൾ',
        factMl: 'ഇന്ത്യയിലെ ആദ്യത്തെ തെരഞ്ഞെടുപ്പ് കമ്മീഷണർ സുകുമാർ സെൻ ആയിരുന്നു (ആദ്യ വനിത വി.എസ്. രമാദേവി).',
        prompt: 'ചേരാത്ത ജോഡി ഏത്?',
        answer: 'UPSC — Article 324',
        options: [
          'അറ്റോർണി ജനറൽ — Article 76',
          'UPSC — Article 324',
          'CAG — Article 148',
        ],
        tipMl: 'UPSC = Article 315; തെരഞ്ഞെടുപ്പ് കമ്മീഷൻ = Article 324.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'ഭൂരിപക്ഷ കണക്കുകൾ (Majority)',
        factMl: 'പ്രത്യേക ഭൂരിപക്ഷം (Special Majority) = ആകെ അംഗങ്ങളുടെ പകുതിയിലധികവും ഹാജരായി വോട്ട് ചെയ്തവരുടെ 2/3 ഭാഗവും.',
        prompt: 'ഒരു സഭയിൽ 240 അംഗങ്ങൾ ഹാജരായി വോട്ട് ചെയ്താൽ, അതിന്റെ 2/3 ഭൂരിപക്ഷം എത്രയാണ്?',
        answer: '160',
        options: ['160', '120', '180'],
        tipMl: '240 × (2/3) = 80 × 2 = 160.',
      ),
      PscFactItem(
        title: 'സ്ഥാനക്രമം (Ranking)',
        factMl: 'ആകെ എണ്ണം = (ഇടത്തുനിന്നുള്ള സ്ഥാനം + വലത്തുനിന്നുള്ള സ്ഥാനം) - 1.',
        prompt: 'ഒരു വരിയിൽ മുന്നിൽ നിന്ന് 14-ാമതും പിന്നിൽ നിന്ന് 19-ാമതുമാണ് രാഹുൽ എങ്കിൽ വരിയിൽ ആകെ എത്ര പേരുണ്ട്?',
        answer: '32',
        options: ['32', '33', '31'],
        tipMl: '14 + 19 - 1 = 32.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • അറ്റോർണി ജനറൽ (Art 76)',
        factMl: 'ഇന്ത്യൻ ഗവൺമെന്റിന്റെ പരമോന്നത നിയമോപദേഷ്ടാവാണ് അറ്റോർണി ജനറൽ. ആദ്യ അറ്റോർണി ജനറൽ എം.സി. സെതൽവാദ് ആയിരുന്നു.',
        prompt: 'പാർലമെന്റിൽ അംഗമല്ലെങ്കിലും പാർലമെന്റ് സമ്മേളനങ്ങളിൽ പങ്കെടുക്കാനും സംസാരിക്കാനും (വോട്ടവകാശമില്ലാതെ) അധികാരമുള്ള ഉദ്യോഗസ്ഥൻ ആര്?',
        answer: 'അറ്റോർണി ജനറൽ',
        options: ['അറ്റോർണി ജനറൽ', 'CAG', 'ചീഫ് ജസ്റ്റിസ്'],
        tipMl: 'Article 88 പ്രകാരം അറ്റോർണി ജനറലിന് പാർലമെന്റിൽ പ്രസംഗിക്കാം, എന്നാൽ വോട്ട് ചെയ്യാനാകില്ല.',
      ),
      PscFactItem(
        title: 'PYQ • എട്ടാം പട്ടികയിലെ ഭാഷകൾ',
        factMl: 'തുടക്കത്തിൽ 14 ഭാഷകളുണ്ടായിരുന്ന എട്ടാം പട്ടികയിൽ നിലവിൽ 22 ഭാഷകളുണ്ട് (92-ാം ഭേദഗതി 2003 വഴി ബോഡോ, ഡോഗ്രി, മൈഥിലി, സന്താലി ചേർത്തു).',
        prompt: 'ഭരണഘടനയുടെ എട്ടാം പട്ടികയിൽ ഉൾപ്പെടാത്ത ഭാഷ ഏത്?',
        answer: 'ഇംഗ്ലീഷ്',
        options: ['ഇംഗ്ലീഷ്', 'നേപ്പാളി', 'കൊങ്കണി'],
        tipMl: 'ഇംഗ്ലീഷും രാജസ്ഥാനിയും എട്ടാം പട്ടികയിൽ ഉൾപ്പെട്ടിട്ടില്ല (നേപ്പാളി, മണിപ്പൂരി, കൊങ്കണി 71-ാം ഭേദഗതി 1992-ൽ ചേർത്തു).',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • ഔദ്യോഗിക പദാവലി',
        factMl: 'Writ = ആജ്ഞാപത്രം; Ordinance = അധ്യാദേശം; Amendment = ഭേദഗതി.',
        prompt: '"അടിയന്തരാവസ്ഥ" എന്ന പദം പിരിച്ചെഴുതുക:',
        answer: 'അടിയന്തര + അവസ്ഥ',
        options: [
          'അടിയന്തര + അവസ്ഥ',
          'അടി + അന്തരാവസ്ഥ',
          'അടിയന്ത + രാവസ്ഥ',
        ],
        tipMl: 'ദീർഘസന്ധി: അ + അ = ആ.',
      ),
      PscFactItem(
        title: 'മലയാളം • പര്യായം',
        factMl: 'നിയമം = ചട്ടം, വിധി, വ്യവസ്ഥ. വിധി = തീർപ്പ്, ആജ്ഞ.',
        prompt: '"കോടതി" എന്ന അർത്ഥം വരാത്ത പദം ഏത്?',
        answer: 'സദനം',
        options: ['സദനം', 'ന്യായാസനം', 'ധർമ്മാസനം'],
        tipMl: 'സദനം എന്നാൽ വീട്/ഭവനം; ന്യായാസനം = കോടതി.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Legal Terms',
        factMl: '"Habeas Corpus" = you may have the body; "Quo Warranto" = by what authority.',
        prompt: 'What does the Latin maxim "Sine die" mean?',
        answer: 'Indefinitely (without fixing a date)',
        options: [
          'Indefinitely (without fixing a date)',
          'Immediately',
          'In secret',
        ],
        tipMl: 'Adjourn sine die = അനിശ്ചിതകാലത്തേക്ക് പിരിയുക.',
      ),
      PscFactItem(
        title: 'English • Prepositions',
        factMl: '"Entitled to", "Vested in" (power vested in the President), "Abide by" (rules).',
        prompt: 'Every citizen must abide ___ the Constitution.',
        answer: 'by',
        options: ['by', 'with', 'to'],
        tipMl: 'Abide always takes "by".',
      ),
    ],
    matchPairs: [
      PscMatchPair('Article 32', 'ഭരണഘടനാപരമായ പരിഹാരങ്ങൾ (Writs)'),
      PscMatchPair('Article 324', 'തെരഞ്ഞെടുപ്പ് കമ്മീഷൻ'),
      PscMatchPair('10-ാം പട്ടിക', 'കൂറുമാറ്റ നിരോധന നിയമം'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 46: Directive Principles (DPSP), Citizenship & Parliamentary Committees
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day46 = _DayBundle(
    story: [
      PscFactItem(
        title: 'നിർദ്ദേശക തത്വങ്ങൾ (DPSP - Part IV)',
        factMl: 'അയർലൻഡ് ഭരണഘടനയിൽ നിന്ന് കടമെടുത്ത DPSP (Articles 36–51) ഒരു ക്ഷേമരാഷ്ട്രം (Welfare State) കെട്ടിപ്പടുക്കാൻ ലക്ഷ്യമിടുന്നു. ഇവ കോടതി വഴി നടപ്പാക്കാൻ കഴിയില്ല (Non-justiciable).',
        prompt: 'ഗ്രാമപഞ്ചായത്തുകളുടെ രൂപീകരണത്തെക്കുറിച്ച് പ്രതിപാദിക്കുന്ന നിർദ്ദേശക തത്വം ഏത്?',
        answer: 'Article 40',
        options: ['Article 40', 'Article 44', 'Article 48', 'Article 50'],
        tipMl: 'Art 40 = പഞ്ചായത്തുകൾ; Art 44 = ഏകീകൃത സിവിൽ കോഡ് (UCC); Art 50 = ജുഡീഷ്യറിയെ എക്സിക്യൂട്ടീവിൽ നിന്ന് വേർതിരിക്കൽ.',
      ),
      PscFactItem(
        title: 'പൗരത്വം (Citizenship - Part II)',
        factMl: 'ഭരണഘടനയുടെ രണ്ടാം ഭാഗം (Articles 5–11) പൗരത്വത്തെക്കുറിച്ച് പറയുന്നു. ഇന്ത്യയിൽ ഏകപൗരത്വമാണ് (Single Citizenship - ബ്രിട്ടീഷ് മാതൃക).',
        prompt: '1955-ലെ പൗരത്വ നിയമപ്രകാരം ഇന്ത്യൻ പൗരത്വം ലഭിക്കുന്നതിനുള്ള എത്ര മാർഗ്ഗങ്ങളാണ് ഉള്ളത്?',
        answer: '5 മാർഗ്ഗങ്ങൾ',
        options: ['5 മാർഗ്ഗങ്ങൾ', '3 മാർഗ്ഗങ്ങൾ', '4 മാർഗ്ഗങ്ങൾ'],
        tipMl: 'ജനനം, പിന്തുടർച്ച, രജിസ്ട്രേഷൻ, സ്വാഭാവികവൽക്കരണം (Naturalisation), പ്രദേശം കൂട്ടിച്ചേർക്കൽ എന്നിവയാണ് 5 മാർഗ്ഗങ്ങൾ.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'പ്രധാന പാർലമെന്ററി സമിതികൾ',
        factMl: 'പബ്ലിക് അക്കൗണ്ട്സ് കമ്മിറ്റിയിൽ (PAC) 22 അംഗങ്ങളാണുള്ളത് (15 ലോക്‌സഭ + 7 രാജ്യസഭ). ഇതിന്റെ അധ്യക്ഷൻ പ്രതിപക്ഷത്തുനിന്നായിരിക്കും.',
        prompt: 'ലോക്‌സഭയിൽ നിന്ന് മാത്രം അംഗങ്ങളുള്ള ഏറ്റവും വലിയ പാർലമെന്ററി സമിതി ഏത്?',
        answer: 'എസ്റ്റിമേറ്റ്സ് കമ്മിറ്റി (Estimates Committee)',
        options: [
          'എസ്റ്റിമേറ്റ്സ് കമ്മിറ്റി (Estimates Committee)',
          'പബ്ലിക് അക്കൗണ്ട്സ് കമ്മിറ്റി (PAC)',
          'പബ്ലിക് അണ്ടർടേക്കിംഗ്സ് കമ്മിറ്റി',
          'ബിസിനസ് അഡ്വൈസറി കമ്മിറ്റി',
        ],
        tipMl: 'Estimates Committee-യിൽ 30 അംഗങ്ങളുണ്ട് — എല്ലാവരും ലോക്‌സഭയിൽ നിന്നാണ് (രാജ്യസഭാ പ്രാതിനിധ്യമില്ല).',
      ),
      PscFactItem(
        title: 'പ്രധാന DPSP അനുച്ഛേദങ്ങൾ',
        factMl: '42-ാം ഭേദഗതിയിലൂടെ Art 39A (സൗജന്യ നിയമസഹായം), 43A (വ്യവസായ മാനേജ്‌മെന്റിൽ തൊഴിലാളി പങ്കാളിത്തം), 48A (പരിസ്ഥിതി സംരക്ഷണം) എന്നിവ കൂട്ടിച്ചേർത്തു.',
        prompt: 'അന്താരാഷ്ട്ര സമാധാനവും സുരക്ഷയും പ്രോത്സാഹിപ്പിക്കാൻ നിർദ്ദേശിക്കുന്ന അനുച്ഛേദം ഏത്?',
        answer: 'Article 51',
        options: ['Article 51', 'Article 49', 'Article 45', 'Article 39'],
        tipMl: 'Art 51 ഇന്ത്യൻ വിദേശനയത്തിന്റെ അടിസ്ഥാനമാണ്; Art 49 ചരിത്ര സ്മാരക സംരക്ഷണം.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'DPSP & മൗലികാവകാശങ്ങൾ',
        factMl: '86-ാം ഭരണഘടനാ ഭേദഗതി (2002) പ്രകാരം Art 45-ലെ 6 വയസ്സിൽ താഴെയുള്ള കുട്ടികളുടെ പരിപാലനവും Art 21A വിദ്യാഭ്യാസ അവകാശവും ക്രമീകരിച്ചു.',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'നിർദ്ദേശക തത്വങ്ങൾ ലംഘിച്ചാൽ നേരിട്ട് സുപ്രീം കോടതിയെ സമീപിക്കാം',
        options: [
          'DPSP-യെ "നോവൽ ഫീച്ചർ" എന്ന് വിശേഷിപ്പിച്ചത് ഡോ. ബി.ആർ. അംബേദ്കറാണ്',
          'നിർദ്ദേശക തത്വങ്ങൾ ലംഘിച്ചാൽ നേരിട്ട് സുപ്രീം കോടതിയെ സമീപിക്കാം',
          'ഏകീകൃത സിവിൽ കോഡ് (Art 44) നടപ്പിലാക്കിയ ആദ്യ ഇന്ത്യൻ സംസ്ഥാനം ഗോവയാണ്',
        ],
        tipMl: 'Article 37 പ്രകാരം DPSP കോടതി വഴി നടപ്പാക്കാനാകില്ല (Non-justiciable).',
      ),
      PscFactItem(
        title: 'പൗരത്വ നിയമവും നഷ്ടപ്പെടലും',
        factMl: '1955-ലെ പൗരത്വ നിയമപ്രകാരം Renunciation (സ്വയം ഉപേക്ഷിക്കൽ), Termination (മറ്റൊരു രാജ്യത്തെ പൗരത്വം സ്വീകരിക്കൽ), Deprivation (സർക്കാർ റദ്ദാക്കൽ) എന്നീ 3 വഴികളിലൂടെ പൗരത്വം നഷ്ടപ്പെടാം.',
        prompt: 'ചേരാത്തത് ഏത്?',
        answer: 'പൗരത്വത്തെക്കുറിച്ച് നിയമനിർമ്മാണം നടത്താൻ സംസ്ഥാന നിയമസഭകൾക്കും അധികാരമുണ്ട്',
        options: [
          'Article 11 പ്രകാരം പൗരത്വ നിയമങ്ങൾ നിർമ്മിക്കാൻ പാർലമെന്റിനാണ് അധികാരം',
          'പൗരത്വത്തെക്കുറിച്ച് നിയമനിർമ്മാണം നടത്താൻ സംസ്ഥാന നിയമസഭകൾക്കും അധികാരമുണ്ട്',
          'ഇന്ത്യൻ പൗരന് മറ്റൊരു രാജ്യത്തെ പൗരത്വം ലഭിച്ചാൽ ഇന്ത്യൻ പൗരത്വം സ്വയമേവ നഷ്ടപ്പെടും (Art 9)',
        ],
        tipMl: 'പൗരത്വം കേന്ദ്ര ലിസ്റ്റിലുള്ള വിഷയമാണ്; പാർലമെന്റിന് മാത്രമാണ് നിയമനിർമ്മാണ അധികാരം.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'ശതമാനം (Committee Composition)',
        factMl: 'ശതമാനം = (ഭാഗം / ആകെ) × 100.',
        prompt: '30 അംഗങ്ങളുള്ള ഒരു സമിതിയിൽ 6 പേർ വനിതകളാണെങ്കിൽ, വനിതാ പ്രാതിനിധ്യം എത്ര ശതമാനം?',
        answer: '20%',
        options: ['20%', '25%', '15%'],
        tipMl: '(6 / 30) × 100 = 20%.',
      ),
      PscFactItem(
        title: 'സഞ്ചയനം (Combinations)',
        factMl: 'n ആളുകളിൽ നിന്ന് 2 പേരെ തിരഞ്ഞെടുക്കാൻ n(n - 1) / 2.',
        prompt: 'ഒരു കമ്മിറ്റിയിലെ 8 അംഗങ്ങൾ പരസ്പരം കൈകൊടുത്താൽ ആകെ എത്ര ഹസ്തദാനങ്ങൾ നടക്കും?',
        answer: '28',
        options: ['28', '56', '16'],
        tipMl: '(8 × 7) / 2 = 28.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • പാർലമെന്റ് സമ്മേളനങ്ങൾ',
        factMl: 'ഒരു വർഷത്തിൽ സാധാരണയായി ബജറ്റ്, മൺസൂൺ, വിന്റർ എന്നീ 3 സമ്മേളനങ്ങളുണ്ട്. രണ്ട് സമ്മേളനങ്ങൾ തമ്മിലുള്ള പരമാവധി ഇടവേള 6 മാസമാണ്.',
        prompt: 'ലോകസഭയും രാജ്യസഭയും തമ്മിലുള്ള തർക്കം പരിഹരിക്കാൻ Joint Sitting (Art 108) വിളിച്ചുചേർക്കുന്നത് ആര്?',
        answer: 'രാഷ്ട്രപതി',
        options: ['രാഷ്ട്രപതി', 'സ്പീക്കർ', 'പ്രധാനമന്ത്രി'],
        tipMl: 'വിളിച്ചുചേർക്കുന്നത് രാഷ്ട്രപതി (Art 108) ആണെങ്കിലും സംയുക്ത സമ്മേളനത്തിൽ അധ്യക്ഷത വഹിക്കുന്നത് ലോക്‌സഭാ സ്പീക്കറാണ്.',
      ),
      PscFactItem(
        title: 'PYQ • ശൂന്യവേളയും ചോദ്യോത്തരവേളയും',
        factMl: 'പാർലമെന്റിന്റെ ആദ്യ മണിക്കൂർ ചോദ്യോത്തര വേളയും (Question Hour, 11–12), തുടർന്നുവരുന്നത് ശൂന്യവേളയുമാണ് (Zero Hour, 12–1).',
        prompt: 'ലോകസഭയിലോ രാജ്യസഭയിലോ സഭാ നടപടികൾ നടക്കുന്നതിനാവശ്യമായ കുറഞ്ഞ അംഗസംഖ്യ (Quorum) എത്ര?',
        answer: 'ആകെ അംഗങ്ങളുടെ 1/10 ഭാഗം',
        options: [
          'ആകെ അംഗങ്ങളുടെ 1/10 ഭാഗം',
          'ആകെ അംഗങ്ങളുടെ 1/3 ഭാഗം',
          'ആകെ അംഗങ്ങളുടെ പകുതി',
        ],
        tipMl: 'ലോക്‌സഭയിൽ 55 പേരും രാജ്യസഭയിൽ 25 പേരുമാണ് ക്വാറം.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • പദശുദ്ധി',
        factMl: 'പൗരൻ + ത + അം അല്ല; "പൗരത്വം" എന്നതിൽ ‘ത്വ’ പ്രത്യയമാണ്.',
        prompt: 'ശരിയായ പദം തിരഞ്ഞെടുക്കുക:',
        answer: 'പൗരത്വം',
        options: ['പൗരത്വം', 'പൗരത്യം', 'പൌരിത്വം'],
        tipMl: 'പൗര + ത്വം = പൗരത്വം.',
      ),
      PscFactItem(
        title: 'മലയാളം • വിപരീതം',
        factMl: 'നീതി × അനീതി; ന്യായം × അന്യായം.',
        prompt: '"സമാധാനം" എന്നതിന്റെ വിപരീതപദം ഏത്?',
        answer: 'അസമാധാനം / യുദ്ധം',
        options: ['അസമാധാനം / യുദ്ധം', 'പ്രശാന്തത', 'ശാന്തി'],
        tipMl: 'ശാന്തി, പ്രശാന്തത എന്നിവ പര്യായങ്ങളാണ്.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Idioms',
        factMl: '"Zero hour" = the exact time a critical operation starts; "Eleventh hour" = at the last possible moment.',
        prompt: 'The bill was passed at the ___ before the session ended.',
        answer: 'eleventh hour',
        options: ['eleventh hour', 'zero hour', 'midnight oil'],
        tipMl: 'At the eleventh hour = അവസാന നിമിഷത്തിൽ.',
      ),
      PscFactItem(
        title: 'English • Correlative Conjunctions',
        factMl: 'Neither...nor; Either...or; Not only...but also (verb agrees with the nearer subject).',
        prompt: 'Neither the speaker nor the members ___ present.',
        answer: 'were',
        options: ['were', 'was', 'is'],
        tipMl: 'Nearer subject "members" is plural → "were".',
      ),
    ],
    matchPairs: [
      PscMatchPair('Article 40', 'ഗ്രാമപഞ്ചായത്തുകൾ'),
      PscMatchPair('Article 44', 'ഏകീകൃത സിവിൽ കോഡ്'),
      PscMatchPair('എസ്റ്റിമേറ്റ്സ് കമ്മിറ്റി', '30 ലോക്‌സഭാ അംഗങ്ങൾ'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 47: Ancient & Medieval India — Indus Valley to Mughals
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day47 = _DayBundle(
    story: [
      PscFactItem(
        title: 'സിന്ധുനദീതട സംസ്കാരവും വേദകാലവും',
        factMl: '1921-ൽ ദയാറാം സാഹ്നി ഹാരപ്പയും 1922-ൽ ആർ.ഡി. ബാനർജി മോഹൻജൊദാരോയും (മരിച്ചവരുടെ കുന്ന്) കണ്ടെത്തി. സിന്ധുജനതയ്ക്ക് ഇരുമ്പിനെക്കുറിച്ച് അറിവില്ലായിരുന്നു.',
        prompt: 'സിന്ധുനദീതട സംസ്കാരത്തിലെ പ്രധാന തുറമുഖ നഗരമായ ലോത്തൽ (Lothal) ഏത് സംസ്ഥാനത്താണ്?',
        answer: 'ഗുജറാത്ത്',
        options: ['ഗുജറാത്ത്', 'രാജസ്ഥാൻ', 'ഹരിയാന'],
        tipMl: 'ഗുജറാത്തിൽ ഭോഗാവ നദിക്കരയിലാണ് ലോത്തൽ; ധോളവീരയും ഗുജറാത്തിലാണ്.',
      ),
      PscFactItem(
        title: 'മൗര്യ-ഗുപ്ത സാമ്രാജ്യങ്ങൾ',
        factMl: 'ചന്ദ്രഗുപ്ത മൗര്യൻ ചാണക്യന്റെ (കൗടില്യൻ - അർത്ഥശാസ്ത്രം) സഹായത്തോടെ മൗര്യസാമ്രാജ്യം സ്ഥാപിച്ചു. സമുദ്രഗുപ്തൻ "ഇന്ത്യൻ നെപ്പോളിയൻ" എന്നും ഗുപ്തകാലഘട്ടം "സുവർണ്ണകാലഘട്ടം" എന്നും അറിയപ്പെടുന്നു.',
        prompt: 'അശോക ചക്രവർത്തിയുടെ കലിംഗ യുദ്ധത്തെക്കുറിച്ച് പ്രതിപാദിക്കുന്ന ശിലാശാസനം ഏത്?',
        answer: '13-ാം ശിലാശാസനം',
        options: ['13-ാം ശിലാശാസനം', '7-ാം ശിലാശാസനം', '1-ാം ശിലാശാസനം'],
        tipMl: 'ബി.സി. 261-ലെ കലിംഗ യുദ്ധത്തിന് ശേഷമാണ് അശോകൻ ബുദ്ധമതം സ്വീകരിച്ചത്.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'ഡൽഹി സുൽത്താനേറ്റ് (1206–1526)',
        factMl: 'അടിമ, ഖിൽജി, തുഗ്ലക്ക്, സയ്യിദ്, ലോദി എന്നീ 5 രാജവംശങ്ങളാണ് ഡൽഹി സുൽത്താനേറ്റ് ഭരിച്ചത്. കുത്തബ്ദീൻ ഐബക് അടിമവംശം സ്ഥാപിച്ചു.',
        prompt: 'ഡൽഹി സുൽത്താനേറ്റിലെ ആദ്യത്തെയും അവസാനത്തെയും വനിതാ ഭരണാധികാരി ആരായിരുന്നു?',
        answer: 'റസിയ സുൽത്താന',
        options: [
          'റസിയ സുൽത്താന',
          'നൂർജഹാൻ',
          'ചാന്ദ് ബീബി',
          'റാണി പത്മിനി',
        ],
        tipMl: 'ഇൽത്തുമിഷിന്റെ മകളായ റസിയ സുൽത്താന (1236–1240) ആയിരുന്നു ഏക വനിതാ സുൽത്താൻ.',
      ),
      PscFactItem(
        title: 'മുഗൾ സാമ്രാജ്യം (1526–1857)',
        factMl: '1526-ലെ ഒന്നാം പാനിപ്പത്ത് യുദ്ധത്തിൽ ഇബ്രാഹിം ലോദിയെ തോൽപ്പിച്ച് ബാബർ മുഗൾ സാമ്രാജ്യം സ്ഥാപിച്ചു.',
        prompt: 'അക്ബർ ചക്രവർത്തിയുടെ പ്രശസ്തമായ ഭൂനികുതി സമ്പ്രദായം (Zabt System) നടപ്പാക്കിയ ധനകാര്യ മന്ത്രി ആര്?',
        answer: 'രാജാ തോഡർ മാൾ',
        options: [
          'രാജാ തോഡർ മാൾ',
          'ബീർബൽ',
          'അബുൽ ഫസൽ',
          'താൻസൻ',
        ],
        tipMl: 'അബുൽ ഫസൽ "അക്ബർനാമ" (ഐൻ-ഇ-അക്ബരി) രചിച്ചു; അക്ബർ 1582-ൽ ദീൻ-ഇ-ഇലാഹി സ്ഥാപിച്ചു.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'ബുദ്ധ-ജൈന മതങ്ങൾ',
        factMl: 'ഗൗതമ ബുദ്ധൻ ലുംബിനിയിൽ ജനിച്ച് ബോധഗയയിൽ ജ്ഞാനോദയം നേടി, സാരാനാഥിൽ ആദ്യ പ്രഭാഷണം നടത്തി, കുശിനഗറിൽ അന്തരിച്ചു.',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'മഹാവീരൻ ബുദ്ധമതത്തിലെ 24-ാം തീർത്ഥങ്കരനാണ്',
        options: [
          'ത്രിപിടകങ്ങൾ ബുദ്ധമതത്തിന്റെ വിശുദ്ധ ഗ്രന്ഥങ്ങളാണ്',
          'മഹാവീരൻ ബുദ്ധമതത്തിലെ 24-ാം തീർത്ഥങ്കരനാണ്',
          'അജന്ത ഗുഹാചിത്രങ്ങൾ പ്രധാനമായും ബുദ്ധമതവുമായി ബന്ധപ്പെട്ടവയാണ്',
        ],
        tipMl: 'വർദ്ധമാന മഹാവീരൻ ജൈനമതത്തിലെ 24-ാം തീർത്ഥങ്കരനാണ് (ആദ്യ തീർത്ഥങ്കരൻ ഋഷഭദേവൻ).',
      ),
      PscFactItem(
        title: 'സഞ്ചാരികളും ഭരണാധികാരികളും',
        factMl: 'മെഗസ്തനീസ് (ഇൻഡിക്ക) ചന്ദ്രഗുപ്ത മൗര്യന്റെ കാലത്തും, ഫാഹിയാൻ ചന്ദ്രഗുപ്തൻ രണ്ടാമന്റെ കാലത്തും, ഹുയാൻസാങ് ഹർഷവർദ്ധനന്റെ കാലത്തും ഇന്ത്യയിലെത്തി.',
        prompt: 'തെറ്റായ ജോഡി ഏത്?',
        answer: 'ഇബ്നു ബത്തൂത്ത — അക്ബർ',
        options: [
          'മെഗസ്തനീസ് — ചന്ദ്രഗുപ്ത മൗര്യൻ',
          'ഇബ്നു ബത്തൂത്ത — അക്ബർ',
          'അൽബറൂണി — മുഹമ്മദ് ഗസ്നി',
        ],
        tipMl: 'മൊറോക്കോക്കാരനായ ഇബ്നു ബത്തൂത്ത ഇന്ത്യയിലെത്തിയത് മുഹമ്മദ് ബിൻ തുഗ്ലക്കിന്റെ കാലത്താണ് (റിഹ്ല).',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'നൂറ്റാണ്ടുകളുടെ കണക്ക്',
        factMl: 'ബി.സി. (BC) വർഷത്തിൽ നിന്ന് എ.ഡി. (AD) വർഷത്തിലേക്കുള്ള ദൂരം കാണാൻ രണ്ട് സംഖ്യകളും കൂട്ടുക.',
        prompt: '261 BC-യിലെ കലിംഗ യുദ്ധത്തിനും 1526 AD-യിലെ പാനിപ്പത്ത് യുദ്ധത്തിനും ഇടയിൽ എത്ര വർഷത്തെ വ്യത്യാസമുണ്ട്?',
        answer: '1787 വർഷം',
        options: ['1787 വർഷം', '1265 വർഷം', '1786 വർഷം'],
        tipMl: '261 + 1526 = 1787 (ചരിത്ര വർഷ വ്യത്യാസം).',
      ),
      PscFactItem(
        title: 'ശരാശരി ഭരണം',
        factMl: 'ആകെ വർഷം / ഭരണാധികാരികളുടെ എണ്ണം.',
        prompt: '5 പ്രധാന മുഗൾ ഭരണാധികാരികൾ (1526 മുതൽ 1707 വരെ) തുടർച്ചയായി ഭരിച്ചുവെങ്കിൽ ഒരു ഭരണാധികാരിയുടെ ശരാശരി ഭരണകാലം എത്ര?',
        answer: '36.2 വർഷം',
        options: ['36.2 വർഷം', '30.5 വർഷം', '40.2 വർഷം'],
        tipMl: '(1707 - 1526) / 5 = 181 / 5 = 36.2 വർഷം.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • നവരത്നങ്ങൾ',
        factMl: 'ചന്ദ്രഗുപ്തൻ രണ്ടാമന്റെ (വിക്രമാദിത്യൻ) സദസ്സിൽ കാളിദാസൻ ഉൾപ്പെടെയുള്ള നവരത്നങ്ങൾ ഉണ്ടായിരുന്നു; അക്ബറിന്റെ സദസ്സിലും നവരത്നങ്ങൾ ഉണ്ടായിരുന്നു.',
        prompt: 'മുഗൾ കാലഘട്ടത്തിൽ "സുവർണ്ണകാലം" എന്നറിയപ്പെടുന്നത് വാസ്തുവിദ്യയിൽ ഏത് ചക്രവർത്തിയുടെ കാലമാണ്?',
        answer: 'ഷാജഹാൻ',
        options: ['ഷാജഹാൻ', 'ജഹാംഗീർ', 'ഔറംഗസീബ്'],
        tipMl: 'ഷാജഹാന്റെ കാലം വാസ്തുവിദ്യയുടെ സുവർണ്ണകാലവും (താജ്മഹൽ, ചെങ്കോട്ട) ജഹാംഗീറിന്റെ കാലം ചിത്രകലയുടെ സുവർണ്ണകാലവുമാണ്.',
      ),
      PscFactItem(
        title: 'PYQ • വേദകാലഘട്ടം',
        factMl: 'ഋഗ്വേദം, യജുർവേദം, സാമവേദം, അഥർവ്വവേദം എന്നിവയാണ് 4 വേദങ്ങൾ. പ്രശസ്തമായ ഗായത്രി മന്ത്രം ഋഗ്വേദത്തിലാണ്.',
        prompt: '"സത്യമേവ ജയതേ" എന്ന ആപ്തവാക്യം ഏത് ഉപനിഷത്തിൽ നിന്നാണ് സ്വീകരിച്ചിരിക്കുന്നത്?',
        answer: 'മുണ്ടകോപനിഷത്ത്',
        options: ['മുണ്ടകോപനിഷത്ത്', 'കഠോപനിഷത്ത്', 'ഛന്ദോഗ്യോപനിഷത്ത്'],
        tipMl: 'ഇന്ത്യയുടെ ദേശീയ ചിഹ്നത്തിൽ ദേവനാഗരി ലിപിയിൽ മുണ്ടകോപനിഷത്തിലെ "സത്യമേവ ജയതേ" ആലേഖനം ചെയ്തിരിക്കുന്നു.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • പര്യായം',
        factMl: 'രാജാവ് = നൃപൻ, ഭൂപതി, മന്നവൻ, ക്ഷിതിപൻ. കൊട്ടാരം = പ്രാസാദം, സൗധം.',
        prompt: '"യുദ്ധഭൂമി" എന്ന അർത്ഥം വരുന്ന പദം ഏത്?',
        answer: 'രണാങ്കണം',
        options: ['രണാങ്കണം', 'രംഗവേദി', 'സദനം'],
        tipMl: 'രണം (യുദ്ധം) + അങ്കണം (മുറ്റം/കളം) = രണാങ്കണം.',
      ),
      PscFactItem(
        title: 'മലയാളം • കൃതിയും കർത്താവും',
        factMl: 'കൗടില്യന്റെ അർത്ഥശാസ്ത്രം മലയാളത്തിലേക്ക് വിവർത്തനം ചെയ്തവരിൽ പ്രമുഖനാണ് ടി. ഗണപതി ശാസ്ത്രി (തിരുവനന്തപുരം ഗ്രന്ഥശേഖരത്തിൽ നിന്ന് പ്രസിദ്ധീകരിച്ചു).',
        prompt: '"അഭിജ്ഞാന ശാകുന്തളം" എന്ന സംസ്കൃത നാടകം രചിച്ചത് ആര്?',
        answer: 'കാളിദാസൻ',
        options: ['കാളിദാസൻ', 'ഭാസൻ', 'ഭട്ടനാരായണൻ'],
        tipMl: 'കേരളീയനായ എ.ആർ. രാജരാജവർമ്മ (മലയാള ശാകുന്തളം) ഇത് മലയാളത്തിലേക്ക് വിവർത്തനം ചെയ്തു.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • One Word Substitution',
        factMl: 'Archaeology = study of ancient remains; Numismatics = study of coins; Epigraphy = study of inscriptions.',
        prompt: 'The study of ancient writing systems and inscriptions on stone:',
        answer: 'Epigraphy',
        options: ['Epigraphy', 'Calligraphy', 'Cartography'],
        tipMl: 'Calligraphy = art of beautiful handwriting.',
      ),
      PscFactItem(
        title: 'English • Past Tense Usage',
        factMl: 'Use Simple Past for completed historical events with a specific past time.',
        prompt: 'Akbar ___ Fatehpur Sikri as his new capital in 1571.',
        answer: 'built',
        options: ['built', 'has built', 'builds'],
        tipMl: 'Specific past year "in 1571" requires Simple Past ("built").',
      ),
    ],
    matchPairs: [
      PscMatchPair('ലോത്തൽ', 'ഗുജറാത്ത്'),
      PscMatchPair('ഇൻഡിക്ക', 'മെഗസ്തനീസ്'),
      PscMatchPair('രാജാ തോഡർ മാൾ', 'ഭൂനികുതി സമ്പ്രദായം'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 48: World Geography — Continents, Oceans, Straits, Winds & Grasslands
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day48 = _DayBundle(
    story: [
      PscFactItem(
        title: 'ഭൂഖണ്ഡങ്ങളും സമുദ്രങ്ങളും',
        factMl: 'ഏറ്റവും വലിയ ഭൂഖണ്ഡം ഏഷ്യയും ഏറ്റവും ചെറുത് ഓസ്‌ട്രേലിയയുമാണ്. പസഫിക് സമുദ്രത്തിലെ മരിയാന ട്രഞ്ചാണ് (Challenger Deep) ഭൂമിയിലെ ഏറ്റവും ആഴമേറിയ ഭാഗം.',
        prompt: 'ഏറ്റവും കൂടുതൽ രാജ്യങ്ങളുള്ള ഭൂഖണ്ഡവും ഭൂമധ്യരേഖ, ഉത്തരായനരേഖ, ദക്ഷിണായനരേഖ എന്നീ മൂന്ന് രേഖകളും കടന്നുപോകുന്ന ഏക ഭൂഖണ്ഡവും ഏത്?',
        answer: 'ആഫ്രിക്ക',
        options: ['ആഫ്രിക്ക', 'ഏഷ്യ', 'തെക്കേ അമേരിക്ക'],
        tipMl: 'ആഫ്രിക്കയിൽ 54 രാജ്യങ്ങളുണ്ട്; ഏറ്റവും നീളം കൂടിയ നദിയായ നൈലും സഹാറ മരുഭൂമിയും ഇവിടെയാണ്.',
      ),
      PscFactItem(
        title: 'പ്രധാന കടലിടുക്കുകളും കനാലുകളും',
        factMl: 'സൂയസ് കനാൽ (1869) മെഡിറ്ററേനിയൻ കടലിനെയും ചെങ്കടലിനെയും ബന്ധിപ്പിക്കുന്നു. പനാമ കനാൽ അറ്റ്ലാന്റിക്-പസഫിക് സമുദ്രങ്ങളെ ബന്ധിപ്പിക്കുന്നു.',
        prompt: 'ഏഷ്യയെയും വടക്കേ അമേരിക്കയെയും വേർതിരിക്കുന്ന കടലിടുക്ക് ഏത്?',
        answer: 'ബെറിംഗ് കടലിടുക്ക് (Bering Strait)',
        options: [
          'ബെറിംഗ് കടലിടുക്ക് (Bering Strait)',
          'ജിബ്രാൾട്ടർ കടലിടുക്ക്',
          'മലാക്ക കടലിടുക്ക്',
        ],
        tipMl: 'അന്താരാഷ്ട്ര ദിനാങ്കരേഖ (180° രേഖാംശം) ബെറിംഗ് കടലിടുക്കിലൂടെ കടന്നുപോകുന്നു.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'ലോകത്തിലെ പുൽമേടുകൾ (Grasslands)',
        factMl: 'ഉത്തര അമേരിക്ക: പ്രയറീസ് (Prairies); തെക്കേ അമേരിക്ക (അർജന്റീന): പമ്പാസ്; യൂറേഷ്യ: സ്റ്റെപ്പീസ്; ദക്ഷിണാഫ്രിക്ക: വെൽഡ്; ഓസ്‌ട്രേലിയ: ഡൗൺസ്.',
        prompt: 'ഹംഗറിയിൽ കാണപ്പെടുന്ന മിതോഷ്ണ മേഖലാ പുൽമേടുകൾ ഏത് പേരിൽ അറിയപ്പെടുന്നു?',
        answer: 'പുസ്താസ് (Pustaz)',
        options: ['പുസ്താസ് (Pustaz)', 'സവന്ന', 'കമ്പോസ്', 'ലാനോസ്'],
        tipMl: 'ഉഷ്ണമേഖലാ പുൽമേടുകൾ: സവന്ന (ആഫ്രിക്ക), കമ്പോസ് (ബ്രസീൽ), ലാനോസ് (വെനസ്വേല).',
      ),
      PscFactItem(
        title: 'പ്രാദേശിക കാറ്റുകളും സമുദ്രജലപ്രവാഹങ്ങളും',
        factMl: 'ആൽപ്സ് പർവ്വതത്തിലെ ഉഷ്ണക്കാറ്റ് ഫോൺ (Foehn), റോക്കി പർവ്വതത്തിലെ ഉഷ്ണക്കാറ്റ് ചിനൂക്ക് ("മഞ്ഞുതീനി"), പശ്ചിമാഫ്രിക്കയിലെ ഹാർമാട്ടൻ ("ഡോക്ടർ വിൻഡ്").',
        prompt: 'പശ്ചിമ യൂറോപ്പിന് തണുപ്പുകാലത്തും തുറമുഖങ്ങൾ മഞ്ഞുകട്ടയാകാതെ സംരക്ഷിക്കുന്ന ഉഷ്ണജലപ്രവാഹം ഏത്?',
        answer: 'ഗൾഫ് സ്ട്രീം (Gulf Stream)',
        options: [
          'ഗൾഫ് സ്ട്രീം (Gulf Stream)',
          'ലാബ്രഡോർ പ്രവാഹം',
          'ഹംബോൾട്ട് പ്രവാഹം',
          'ബെൻഗ്വേല പ്രവാഹം',
        ],
        tipMl: 'ലാബ്രഡോർ, ഹംബോൾട്ട് (പെറു), കാനറീസ് എന്നിവ ശീതജലപ്രവാഹങ്ങളാണ്.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'കടലിടുക്കുകളും വേർതിരിക്കുന്ന കരകളും',
        factMl: 'ജിബ്രാൾട്ടർ കടലിടുക്ക് സ്പെയിനിനെയും (യൂറോപ്പ്) മൊറോക്കോയെയും (ആഫ്രിക്ക) വേർതിരിക്കുന്നു ("മെഡിറ്ററേനിയന്റെ താക്കോൽ").',
        prompt: 'തെറ്റായ ജോഡി ഏത്?',
        answer: 'പാൽക് കടലിടുക്ക് — ഇന്ത്യയും മാലദ്വീപും',
        options: [
          'ഡോവർ കടലിടുക്ക് — ബ്രിട്ടനും ഫ്രാൻസും',
          'പാൽക് കടലിടുക്ക് — ഇന്ത്യയും മാലദ്വീപും',
          'മലാക്ക കടലിടുക്ക് — മലേഷ്യയും ഇന്തോനേഷ്യയും (സുമാത്ര)',
        ],
        tipMl: 'പാൽക് കടലിടുക്ക് ഇന്ത്യയെയും ശ്രീലങ്കയെയും വേർതിരിക്കുന്നു; മാലദ്വീപിനെ മിനിക്കോയിൽ നിന്ന് വേർതിരിക്കുന്നത് 8° ചാനലാണ്.',
      ),
      PscFactItem(
        title: 'ഭൂമിയിലെ അതിരുകൾ',
        factMl: '49-ാം സമാന്തരരേഖ അമേരിക്കയെയും കാനഡയെയും, 38-ാം സമാന്തരരേഖ ഉത്തര-ദക്ഷിണ കൊറിയകളെയും വേർതിരിക്കുന്നു.',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'ലോകത്തിലെ ഏറ്റവും വലിയ ശുദ്ധജല തടാകം കാസ്പിയൻ കടലാണ്',
        options: [
          'ലോകത്തിലെ ഏറ്റവും വലിയ ശുദ്ധജല തടാകം കാസ്പിയൻ കടലാണ്',
          'ഭൂമിയിലെ ഏറ്റവും ആഴമുള്ള തടാകം റഷ്യയിലെ ബൈക്കൽ തടാകമാണ്',
          'തെക്കേ അമേരിക്കയിലെ ആമസോൺ ഏറ്റവും വലിയ ജലവാഹിനിയായ നദിയാണ്',
        ],
        tipMl: 'കാസ്പിയൻ കടൽ ഏറ്റവും വലിയ ഉപ്പുജല തടാകമാണ്; ഏറ്റവും വലിയ ശുദ്ധജല തടാകം സുപ്പീരിയർ തടാകം (വടക്കേ അമേരിക്ക).',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'സമയവും രേഖാംശവും (Time & Longitude)',
        factMl: 'ഭൂമി 15° തിരിയാൻ 1 മണിക്കൂർ (1° തിരിയാൻ 4 മിനിറ്റ്) എടുക്കും. കിഴക്കോട്ട് സമയം കൂടുന്നു, പടിഞ്ഞാറോട്ട് കുറയുന്നു.',
        prompt: 'ഗ്രീനിച്ച് (0°) സമയം ഉച്ചയ്ക്ക് 12:00 മണിയാണെങ്കിൽ 82.5° കിഴക്ക് (ഇന്ത്യൻ സമയം) എത്ര മണിയായിരിക്കും?',
        answer: 'വൈകുന്നേരം 5:30',
        options: ['വൈകുന്നേരം 5:30', 'രാവിലെ 6:30', 'വൈകുന്നേരം 4:30'],
        tipMl: '82.5 × 4 = 330 മിനിറ്റ് = 5 മണിക്കൂർ 30 മിനിറ്റ് മുന്നിൽ.',
      ),
      PscFactItem(
        title: 'ആഴവും ഉയരവും തമ്മിലുള്ള അന്തരം',
        factMl: 'ഉയരവും (+), സമുദ്രനിരപ്പിന് താഴെയുള്ള ആഴവും (-) തമ്മിലുള്ള വ്യത്യാസം കാണാൻ രണ്ടും കൂട്ടുക.',
        prompt: 'എവറസ്റ്റ് കൊടുമുടിയും (+8848 m) മരിയാന ട്രഞ്ചും (-10,994 m) തമ്മിലുള്ള ലംബ അകലം എത്ര?',
        answer: '19,842 m',
        options: ['19,842 m', '2,146 m', '18,942 m'],
        tipMl: '8848 - (-10994) = 19,842 മീറ്റർ.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • ഭൂമിയുടെ ചരിവും ഋതുക്കളും',
        factMl: 'ഭൂമിയുടെ അച്ചുതണ്ട് 23.5° ചരിഞ്ഞിരിക്കുന്നത് കൊണ്ടാണ് ഋതുക്കൾ (Seasons) ഉണ്ടാകുന്നത്. മാർച്ച് 21, സെപ്റ്റംബർ 23 ദിവസങ്ങളിൽ രാത്രിയും പകലും തുല്യമായിരിക്കും (Equinox).',
        prompt: 'ഉത്തര അർദ്ധഗോളത്തിൽ ഏറ്റവും വലിയ പകൽ അനുഭവപ്പെടുന്ന വേനൽക്കാല അയനാന്തം (Summer Solstice) ഏത് ദിവസമാണ്?',
        answer: 'ജൂൺ 21',
        options: ['ജൂൺ 21', 'ഡിസംബർ 22', 'മാർച്ച് 21'],
        tipMl: 'ഡിസംബർ 22 (Winter Solstice) ഉത്തര അർദ്ധഗോളത്തിൽ ഏറ്റവും ചെറിയ പകലും വലിയ രാത്രിയുമാണ്.',
      ),
      PscFactItem(
        title: 'PYQ • ചക്രവാതങ്ങളുടെ പേരുകൾ',
        factMl: 'ചൈനാക്കടലിൽ ടൈഫൂൺ (Typhoon), ഓസ്‌ട്രേലിയയിൽ വില്ലി-വില്ലി (Willy-willy), കരീബിയനിൽ ഹരിക്കെയ്ൻ (Hurricane).',
        prompt: 'രണ്ട് തവണ ഭൂമധ്യരേഖയെ മുറിച്ചുകടക്കുന്ന ആഫ്രിക്കൻ നദി ഏത്?',
        answer: 'കോംഗോ നദി',
        options: ['കോംഗോ നദി', 'ലിംപോപോ നദി', 'നൈൽ നദി'],
        tipMl: 'ലിംപോപോ നദി ദക്ഷിണായനരേഖയെ (Tropic of Capricorn) രണ്ട് തവണ മുറിച്ചുകടക്കുന്നു; മാഹി നദി ഇന്ത്യയിൽ ഉത്തരായനരേഖയെ 2 തവണ.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • പര്യായം',
        factMl: 'കടൽ = സമുദ്രം, ആഴി, സാഗരം, അർണ്ണവം, പാരാവാരം.',
        prompt: '"കാറ്റ്" എന്ന അർത്ഥം വരുന്ന പദമല്ലാത്തത് ഏത്?',
        answer: 'സലിലം',
        options: ['സലിലം', 'സമീരൻ', 'മാരുതൻ'],
        tipMl: 'സലിലം എന്നാൽ വെള്ളം (ജലം); സമീരൻ, മാരുതൻ, വായു, പവനൻ എന്നിവ കാറ്റ്.',
      ),
      PscFactItem(
        title: 'മലയാളം • സന്ധി',
        factMl: 'ഉത്തരം + അയനം = ഉത്തരായനം (ദീർഘസന്ധി).',
        prompt: '"സമുദ്രാന്തർഭാഗം" എന്നത് വിഗ്രഹിച്ചെഴുതുമ്പോൾ എന്ത് ലഭിക്കും?',
        answer: 'സമുദ്രത്തിന്റെ അന്തർഭാഗം',
        options: [
          'സമുദ്രത്തിന്റെ അന്തർഭാഗം',
          'സമുദ്രവും അന്തർഭാഗവും',
          'സമുദ്രത്തിൽ അന്തർഭാഗം',
        ],
        tipMl: 'സംബന്ധികാ തത്പുരുഷൻ.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Articles with Geographical Names',
        factMl: 'Use "the" before oceans, seas, rivers, mountain ranges, and straits; NO article before single mountains or single islands.',
        prompt: '___ Pacific Ocean is the largest ocean in the world.',
        answer: 'The',
        options: ['The', 'A', 'No article'],
        tipMl: 'Oceans and seas always take "The" (The Pacific, The Red Sea).',
      ),
      PscFactItem(
        title: 'English • Idiom',
        factMl: '"Between the devil and the deep blue sea" = faced with two equally unpleasant choices.',
        prompt: 'The sailor felt he was ___ during the fierce storm.',
        answer: 'between the devil and the deep blue sea',
        options: [
          'between the devil and the deep blue sea',
          'walking on air',
          'on cloud nine',
        ],
        tipMl: 'Meaning: in a dilemma between two dangerous options.',
      ),
    ],
    matchPairs: [
      PscMatchPair('അർജന്റീന പുൽമേട്', 'പമ്പാസ്'),
      PscMatchPair('ഓസ്‌ട്രേലിയ പുൽമേട്', 'ഡൗൺസ്'),
      PscMatchPair('ബെറിംഗ് കടലിടുക്ക്', 'ഏഷ്യ - വടക്കേ അമേരിക്ക'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 49: Indian States, UTs, Coastal Plains, Islands & Soils of India
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day49 = _DayBundle(
    story: [
      PscFactItem(
        title: 'ഇന്ത്യൻ തീരദേശ സമതലങ്ങളും ദ്വീപുകളും',
        factMl: 'ഇന്ത്യയുടെ പ്രധാന കരയുടെ തീരദൈർഘ്യം 6100 km-ഉം ദ്വീപുകളുൾപ്പെടെ 7516.6 km-ഉം ആണ്. ഏറ്റവും നീളമുള്ള തീരദേശമുള്ള സംസ്ഥാനം ഗുജറാത്താണ്.',
        prompt: 'ആൻഡമാനെയും നിക്കോബാറിനെയും തമ്മിൽ വേർതിരിക്കുന്ന ജലപാത ഏത്?',
        answer: '10° ചാനൽ (Ten Degree Channel)',
        options: [
          '10° ചാനൽ (Ten Degree Channel)',
          '9° ചാനൽ',
          '8° ചാനൽ',
        ],
        tipMl: '8° ചാനൽ = മിനിക്കോയ് & മാലദ്വീപ്; 9° ചാനൽ = ലക്ഷദ്വീപ് & മിനിക്കോയ്; 10° ചാനൽ = ആൻഡമാൻ & നിക്കോബാർ.',
      ),
      PscFactItem(
        title: 'ഇന്ത്യയിലെ മണ്ണിനങ്ങൾ',
        factMl: 'ഇന്ത്യയിൽ ഏറ്റവും കൂടുതൽ കാണപ്പെടുന്നത് എക്കൽ മണ്ണാണ് (Alluvial Soil ~43%) — പഴയ എക്കൽ "ഭംഗർ" എന്നും പുതിയ എക്കൽ "ഖാദർ" എന്നും അറിയപ്പെടുന്നു.',
        prompt: 'ഇരുമ്പ് ഓക്സൈഡിന്റെ സാന്നിധ്യം മൂലം ചുവപ്പ് നിറത്തിൽ കാണപ്പെടുന്നതും ധാരാളമായി ദക്ഷിണേന്ത്യയിൽ ഉള്ളതുമായ മണ്ണ്?',
        answer: 'ചെമ്മണ്ണ് (Red Soil)',
        options: [
          'ചെമ്മണ്ണ് (Red Soil)',
          'കറുത്ത മണ്ണ് (Regur)',
          'ലാറ്ററൈറ്റ് മണ്ണ്',
        ],
        tipMl: 'കറുത്ത മണ്ണിന് ജലാഗിരണ ശേഷി കൂടുതലാണ് ("Self-ploughing soil"); കശുവണ്ടി കൃഷിക്ക് അനുയോജ്യം ലാറ്ററൈറ്റ് മണ്ണ്.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'സംസ്ഥാനങ്ങളും കേന്ദ്രഭരണ പ്രദേശങ്ങളും',
        factMl: 'ഇന്ത്യയിൽ നിലവിൽ 28 സംസ്ഥാനങ്ങളും 8 കേന്ദ്രഭരണ പ്രദേശങ്ങളുമാണുള്ളത്. വിസ്തീർണ്ണത്തിൽ വലുത് രാജസ്ഥാനും ചെറുത് ഗോവയുമാണ്.',
        prompt: 'ബംഗ്ലാദേശിനാൽ മൂന്ന് വശവും ചുറ്റപ്പെട്ട ഇന്ത്യൻ സംസ്ഥാനം ഏത്?',
        answer: 'ത്രിപുര',
        options: ['ത്രിപുര', 'മിസോറാം', 'മേഘാലയ', 'സിക്കിം'],
        tipMl: 'ഇന്ത്യ ഏറ്റവും കൂടുതൽ കരയതിർത്തി പങ്കിടുന്നത് ബംഗ്ലാദേശുമായിട്ടാണ് (4096 km); ഏറ്റവും കുറവ് അഫ്ഗാനിസ്ഥാൻ (106 km).',
      ),
      PscFactItem(
        title: 'ഇന്ത്യയുടെ അറ്റങ്ങൾ (Extreme Points)',
        factMl: 'ഇന്ത്യയിലെ ഏറ്റവും തെക്കേയറ്റം ഇന്ദിരാ പോയിന്റ് (ഗ്രേറ്റ് നിക്കോബാർ), വടക്കേയറ്റം ഇന്ദിരാ കോൾ (ലഡാക്ക്), കിഴക്കേയറ്റം കിബിത്തു (അരുണാചൽ), പടിഞ്ഞാറേയറ്റം ഗുഹാർ മോട്ടി (ഗുജറാത്ത്).',
        prompt: 'ഇന്ത്യയുടെ പ്രധാന കരയിലെ (Mainland) ഏറ്റവും തെക്കേയറ്റം ഏത്?',
        answer: 'കന്യാകുമാരി (കേപ് കൊമോറിൻ)',
        options: [
          'കന്യാകുമാരി (കേപ് കൊമോറിൻ)',
          'ഇന്ദിരാ പോയിന്റ്',
          'രാമേശ്വരം',
          'ധനുഷ്കോടി',
        ],
        tipMl: 'ഇന്ദിരാ പോയിന്റിന്റെ പഴയ പേര് പിഗ്മലിയൻ പോയിന്റ് എന്നായിരുന്നു.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'തീരദേശ സമതലങ്ങളുടെ പ്രാദേശിക പേരുകൾ',
        factMl: 'പടിഞ്ഞാറൻ തീരത്ത് ഗുജറാത്ത് മുതൽ ഗോവ വരെ കൊങ്കൺ തീരം, കർണ്ണാടകയിൽ കാനറ തീരം, കേരളത്തിൽ മലബാർ തീരം. കിഴക്കൻ തീരത്ത് തമിഴ്നാട്-ആന്ധ്രാ ഭാഗം കോറമാൻഡൽ തീരം, ഒഡീഷ ഉത്കൽ തീരം.',
        prompt: 'തെറ്റായ ജോഡി ഏത്?',
        answer: 'മലബാർ തീരം — തമിഴ്നാട്',
        options: [
          'കൊങ്കൺ തീരം — മഹാരാഷ്ട്ര-ഗോവ',
          'മലബാർ തീരം — തമിഴ്നാട്',
          'കോറമാൻഡൽ തീരം — തമിഴ്നാട്-ആന്ധ്രാ തീരം',
        ],
        tipMl: 'മലബാർ തീരം കേരളത്തിലാണ്; തമിഴ്നാട് തീരം കോറമാൻഡൽ തീരം എന്നറിയപ്പെടുന്നു.',
      ),
      PscFactItem(
        title: 'ഉത്തരായനരേഖയും ഇന്ത്യൻ സംസ്ഥാനങ്ങളും',
        factMl: 'ഉത്തരായനരേഖ (23.5° N) ഇന്ത്യയിലെ 8 സംസ്ഥാനങ്ങളിലൂടെ കടന്നുപോകുന്നു (ഗുജറാത്ത്, രാജസ്ഥാൻ, MP, ഛത്തീസ്ഗഢ്, ജാർഖണ്ഡ്, പശ്ചിമ ബംഗാൾ, ത്രിപുര, മിസോറാം).',
        prompt: 'ഉത്തരായനരേഖ കടന്നുപോകാത്ത സംസ്ഥാനം ഏത്?',
        answer: 'ഒഡീഷ',
        options: ['ഒഡീഷ', 'ഛത്തീസ്ഗഢ്', 'മിസോറാം'],
        tipMl: 'ഒഡീഷയിലൂടെയും മണിപ്പൂരിലൂടെയും ഉത്തരായനരേഖ കടന്നുപോകുന്നില്ല.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'അതിർത്തി ദൈർഘ്യ കണക്ക്',
        factMl: 'ആകെ ശതമാനത്തിൽ നിന്ന് വിഹിതം കണ്ടെത്തുക.',
        prompt: 'ഇന്ത്യയുടെ പ്രധാന കരയുടെ തീരദൈർഘ്യം 6100 km-ഉം ആകെ തീരദൈർഘ്യം 7516 km-ഉം ആണെങ്കിൽ ദ്വീപുകളുടെ തീരദൈർഘ്യം ഏകദേശം എത്ര?',
        answer: '1416 km',
        options: ['1416 km', '1516 km', '1316 km'],
        tipMl: '7516 - 6100 = 1416 km.',
      ),
      PscFactItem(
        title: 'ജനസാന്ദ്രത (Population Density)',
        factMl: 'ജനസാന്ദ്രത = ആകെ ജനസംഖ്യ / ആകെ വിസ്തീർണ്ണം.',
        prompt: '250 ച.കി.മീ വിസ്തീർണ്ണമുള്ള ഒരു ദ്വീപിൽ 75,000 പേർ താമസിക്കുന്നുവെങ്കിൽ ജനസാന്ദ്രത എത്ര (പേർ/ച.കി.മീ)?',
        answer: '300',
        options: ['300', '250', '350'],
        tipMl: '75000 / 250 = 300 പേർ/ച.കി.മീ.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • ഇന്ത്യയിലെ സജീവ അഗ്നിപർവ്വതം',
        factMl: 'ഇന്ത്യയിലെ ഏക സജീവ അഗ്നിപർവ്വതമായ ബാരൻ ദ്വീപ് (Barren Island) ആൻഡമാൻ കടലിലാണ്; നാർകോണ്ടം നിർജ്ജീവ/സുഷുപ്ത അഗ്നിപർവ്വതമാണ്.',
        prompt: 'ലക്ഷദ്വീപിലെ പവിഴപ്പുറ്റുകൾ (Coral Reefs) നിറഞ്ഞ ആകെ എത്ര ദ്വീപുകളുണ്ട്?',
        answer: '36 ദ്വീപുകൾ',
        options: ['36 ദ്വീപുകൾ', '24 ദ്വീപുകൾ', '48 ദ്വീപുകൾ'],
        tipMl: 'ലക്ഷദ്വീപിലെ ഏറ്റവും വലിയ ദ്വീപ് ആന്ത്രോത്ത് (Andrott) ഉം തലസ്ഥാനം കവരത്തിയുമാണ്.',
      ),
      PscFactItem(
        title: 'PYQ • ഇന്ത്യയുടെ സ്റ്റാൻഡേർഡ് മെറിഡിയൻ',
        factMl: '82°30′ E രേഖാംശരേഖയാണ് ഇന്ത്യൻ സ്റ്റാൻഡേർഡ് ടൈം (IST) നിർണ്ണയിക്കുന്നത് (ഉത്തർപ്രദേശിലെ മിർസാപൂർ വഴി).',
        prompt: 'ഇന്ത്യൻ സ്റ്റാൻഡേർഡ് മെറിഡിയൻ കടന്നുപോകുന്ന 5 സംസ്ഥാനങ്ങളിൽ ഉൾപ്പെടാത്തത് ഏത്?',
        answer: 'ബീഹാർ',
        options: ['ബീഹാർ', 'ഉത്തർപ്രദേശ്', 'ഒഡീഷ'],
        tipMl: 'UP, MP, ഛത്തീസ്ഗഢ്, ഒഡീഷ, ആന്ധ്രാപ്രദേശ് എന്നീ 5 സംസ്ഥാനങ്ങളിലൂടെ IST രേഖ കടന്നുപോകുന്നു.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • പര്യായം',
        factMl: 'ദ്വീപ് = അന്തരീപം, ദ്വീപം. തീരം = കര, തലം, വേല.',
        prompt: '"മണ്ണ്" എന്ന അർത്ഥം വരുന്ന പദമല്ലാത്തത് ഏത്?',
        answer: 'തോയം',
        options: ['തോയം', 'മൃത്തിക', 'ധരണി'],
        tipMl: 'തോയം എന്നാൽ വെള്ളം; മൃത്തിക = മണ്ണ്.',
      ),
      PscFactItem(
        title: 'മലയാളം • സന്ധി',
        factMl: '"അന്തരീപം" എന്ന പദം ശ്രദ്ധിക്കുക.',
        prompt: '"തീരദേശം" എന്ന പദം വിഗ്രഹിച്ചെഴുതുക:',
        answer: 'തീരമാകുന്ന ദേശം / തീരത്തിന്റെ ദേശം',
        options: [
          'തീരമാകുന്ന ദേശം / തീരത്തിന്റെ ദേശം',
          'തീരവും ദേശവും',
          'തീരമില്ലാത്ത ദേശം',
        ],
        tipMl: 'കർമ്മധാരയൻ അല്ലെങ്കിൽ തത്പുരുഷൻ.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Prepositions',
        factMl: 'Surrounded "by" (water/enemies); Bordered "on" / "by".',
        prompt: 'Lakshadweep is an archipelago surrounded ___ the Arabian Sea.',
        answer: 'by',
        options: ['by', 'with', 'of'],
        tipMl: '"Surrounded by" is the standard passive collocation.',
      ),
      PscFactItem(
        title: 'English • One Word Substitution',
        factMl: 'Archipelago = a group of islands; Peninsula = land surrounded by water on three sides.',
        prompt: 'A narrow strip of land connecting two larger land masses:',
        answer: 'Isthmus',
        options: ['Isthmus', 'Strait', 'Lagoon'],
        tipMl: 'Strait = narrow water channel connecting two seas; Isthmus = narrow land strip.',
      ),
    ],
    matchPairs: [
      PscMatchPair('10° ചാനൽ', 'ആൻഡമാൻ & നിക്കോബാർ'),
      PscMatchPair('പഴയ എക്കൽ മണ്ണ്', 'ഭംഗർ (Bhangar)'),
      PscMatchPair('സജീവ അഗ്നിപർവ്വതം', 'ബാരൻ ദ്വീപ്'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 50: Kerala History — Sangam Age, Kulasekharas & European Arrival
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day50 = _DayBundle(
    story: [
      PscFactItem(
        title: 'സംഘകാലവും കുലശേഖര സാമ്രാജ്യവും',
        factMl: 'സംഘകാലത്ത് കേരളം ചേരരാജവംശത്തിന്റെ കീഴിലായിരുന്നു (തലസ്ഥാനം വഞ്ചി/കരുവൂർ; പ്രധാന തുറമുഖം മുസിരിസ്/കൊടുങ്ങല്ലൂർ). രണ്ടാം ചേര സാമ്രാജ്യം (കുലശേഖരന്മാർ) 800-ൽ കുലശേഖര ആഴ്‌വാർ സ്ഥാപിച്ചു.',
        prompt: 'മഹോദയപുരം തലസ്ഥാനമാക്കിയ രണ്ടാം ചേരസാമ്രാജ്യ കാലത്ത് കൊല്ലവർഷം (Malayalam Era) ആരംഭിച്ച വർഷം ഏത്?',
        answer: 'AD 825',
        options: ['AD 825', 'AD 800', 'AD 849'],
        tipMl: 'AD 825 ഓഗസ്റ്റ് 15 (ചിങ്ങം 1) മുതൽ കൊല്ലവർഷം ആരംഭിച്ചു; രാജശേഖര വർമ്മന്റെ കാലത്താണ് തരിസാപ്പള്ളി ശാസനം (AD 849, സ്ഥാണുരവി).',
      ),
      PscFactItem(
        title: 'യൂറോപ്യന്മാരുടെ വരവും യുദ്ധങ്ങളും',
        factMl: '1498 മെയ് 20-ന് വാസ്കോ ഡ ഗാമ കോഴിക്കോട് കാപ്പാട് കപ്പലിറങ്ങി. 1741 ഓഗസ്റ്റ് 10-ലെ കുളച്ചൽ യുദ്ധത്തിൽ മാർത്താണ്ഡവർമ്മ ഡച്ചുകാരെ പരാജയപ്പെടുത്തി.',
        prompt: 'കേരളത്തിൽ പോർച്ചുഗീസുകാർ നിർമ്മിച്ച ആദ്യ കോട്ടയായ ഫോർട്ട് മാനുവൽ (1503) എവിടെയാണ്?',
        answer: 'കൊച്ചി (ഫോർട്ട് കൊച്ചി)',
        options: ['കൊച്ചി (ഫോർട്ട് കൊച്ചി)', 'കണ്ണൂർ', 'കോഴിക്കോട്'],
        tipMl: 'ഫ്രാൻസിസ്കോ ഡി അൽമേഡ 1505-ൽ കണ്ണൂരിൽ സെന്റ് ആഞ്ചലോ കോട്ട നിർമ്മിച്ചു.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'ബ്രിട്ടീഷ് വിരുദ്ധ പോരാട്ടങ്ങൾ',
        factMl: 'അഞ്ചുതെങ്ങ് കലാപം (1697), ആറ്റിങ്ങൽ കലാപം (1721 - ഇന്ത്യയിലെ ആദ്യ സംഘടിത ബ്രിട്ടീഷ് വിരുദ്ധ കലാപം), പഴശ്ശി വിപ്ലവങ്ങൾ (1793–1805), കുണ്ടറ വിളംബരം (1809).',
        prompt: '1921-ലെ മലബാർ കലാപവുമായി (വാഗൺ ട്രാജഡി - നവംബർ 10, 1921) ബന്ധപ്പെട്ട തിരൂർ-പോത്തന്നൂർ ദുരന്തത്തിൽ എത്ര പേർ ശ്വാസംമുട്ടി മരിച്ചു?',
        answer: '67 പേർ (70 എന്നും ചില രേഖകളിൽ; ഔദ്യോഗികം 64/67)',
        options: [
          '67 പേർ (70 എന്നും ചില രേഖകളിൽ; ഔദ്യോഗികം 64/67)',
          '120 പേർ',
          '35 പേർ',
          '150 പേർ',
        ],
        tipMl: 'തിരൂർ റെയിൽവേ സ്റ്റേഷനിൽ നിന്ന് കോയമ്പത്തൂരിലെ പോത്തന്നൂരിലേക്ക് കൊണ്ടുപോയ വാഗണിലായിരുന്നു ദുരന്തം.',
      ),
      PscFactItem(
        title: 'ഡച്ചുകാരുടെ സംഭാവനകൾ',
        factMl: 'ഡച്ച് ഗവർണറായ ഹെൻറിക് വാൻ റീഡിന്റെ നേതൃത്വത്തിൽ കേരളത്തിലെ സസ്യങ്ങളെക്കുറിച്ചുള്ള "ഹോർത്തൂസ് മലബാറിക്കസ്" (1678–1693) തയ്യാറാക്കി.',
        prompt: '"ഹോർത്തൂസ് മലബാറിക്കസ്" തയ്യാറാക്കാൻ വാൻ റീഡിനെ സഹായിച്ച മലയാളി ആയുർവേദ ഭിഷഗ്വരൻ ആര്?',
        answer: 'ഇട്ടി അച്ചുതൻ',
        options: [
          'ഇട്ടി അച്ചുതൻ',
          'അർണോസ് പാതിരി',
          'കരിയാറ്റിൽ യൗസേപ്പ്',
          'ഉണ്ണായി വാര്യർ',
        ],
        tipMl: 'ഹോർത്തൂസ് മലബാറിക്കസ് 12 വാല്യങ്ങളിലായി ആംസ്റ്റർഡാമിൽ ലത്തീൻ ഭാഷയിൽ പ്രസിദ്ധീകരിച്ചു.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'പ്രാചീന കേരള ശാസനങ്ങൾ',
        factMl: 'വാഴപ്പള്ളി ശാസനം (AD 830, രാജശേഖര വർമ്മൻ) മലയാളത്തിലെ ഏറ്റവും പഴയ ലിഖിതമായി കരുതപ്പെടുന്നു; ജൂതശാസനം (AD 1000) ഭാസ്കര രവിവർമ്മന്റെ കാലത്തേതാണ്.',
        prompt: 'തെറ്റായ ജോഡി ഏത്?',
        answer: 'തരിസാപ്പള്ളി ശാസനം — മാർത്താണ്ഡവർമ്മ',
        options: [
          'വാഴപ്പള്ളി ശാസനം — രാജശേഖര വർമ്മൻ',
          'തരിസാപ്പള്ളി ശാസനം — മാർത്താണ്ഡവർമ്മ',
          'ജൂതശാസനം — ഭാസ്കര രവിവർമ്മൻ',
        ],
        tipMl: 'തരിസാപ്പള്ളി ശാസനം (AD 849) വേണാട് രാജാവായ അയ്യനടികൾ തിരുവടികൾ സ്ഥാണുരവിയുടെ കാലത്ത് പുറപ്പെടുവിച്ചതാണ്.',
      ),
      PscFactItem(
        title: 'യൂറോപ്യൻ അധിനിവേശം',
        factMl: 'കുഞ്ഞാലി മരക്കാർമാർ സാമൂതിരിയുടെ നാവികപ്പടയുടെ അധിപന്മാരായിരുന്നു (4 കുഞ്ഞാലിമാർ). 1663-ൽ ഡച്ചുകാർ പോർച്ചുഗീസുകാരിൽ നിന്ന് കൊച്ചി പിടിച്ചെടുത്തു.',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: '1741-ലെ കുളച്ചൽ യുദ്ധത്തിൽ ബ്രിട്ടീഷുകാരാണ് പരാജയപ്പെട്ടത്',
        options: [
          'കേരളത്തിലെത്തിയ ആദ്യ യൂറോപ്യന്മാർ പോർച്ചുഗീസുകാരാണ്',
          '1741-ലെ കുളച്ചൽ യുദ്ധത്തിൽ ബ്രിട്ടീഷുകാരാണ് പരാജയപ്പെട്ടത്',
          'കുഞ്ഞാലി നാലാമനെ (മുഹമ്മദ് അലി) ഗോവയിൽ വെച്ച് പോർച്ചുഗീസുകാർ വധിച്ചു',
        ],
        tipMl: 'കുളച്ചൽ യുദ്ധത്തിൽ പരാജയപ്പെട്ടത് ഡച്ചുകാരാണ് (ക്യാപ്റ്റൻ ഡിലനോയ് തടവുകാരനായി).',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'കൊല്ലവർഷ കണക്കുകൾ',
        factMl: 'ഇംഗ്ലീഷ് വർഷത്തിൽ നിന്ന് 825 കുറച്ചാൽ ഏകദേശം കൊല്ലവർഷം ലഭിക്കും (ഓഗസ്റ്റ്-ഡിസംബർ മാസങ്ങളിൽ 824 കുറയ്ക്കുക).',
        prompt: '1936 നവംബർ 12-ന് നടന്ന ക്ഷേത്രപ്രവേശന വിളംബരം ഏത് കൊല്ലവർഷത്തിലായിരുന്നു?',
        answer: '1112',
        options: ['1112', '1100', '1122'],
        tipMl: '1936 - 824 = 1112 തുലാം 27.',
      ),
      PscFactItem(
        title: 'സമയവും വേഗതയും',
        factMl: 'സമയം = ദൂരം / വേഗത.',
        prompt: '18 km/h വേഗതയിൽ തുഴയുന്ന ഒരു പായ്ക്കപ്പലിന് 144 km ദൂരം താണ്ടാൻ എത്ര മണിക്കൂർ വേണം?',
        answer: '8 മണിക്കൂർ',
        options: ['8 മണിക്കൂർ', '6 മണിക്കൂർ', '9 മണിക്കൂർ'],
        tipMl: '144 / 18 = 8 മണിക്കൂർ.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • പഴശ്ശിരാജ',
        factMl: '"കേരള സിംഹം" എന്നറിയപ്പെടുന്ന കോട്ടയം രാജാവായ കേരളവർമ്മ പഴശ്ശിരാജ 1805 നവംബർ 30-ന് മാവിലാംതോടിനടുത്ത് വെച്ച് വീരമൃത്യു വരിച്ചു.',
        prompt: 'പഴശ്ശിരാജാവിന്റെ സൈന്യത്തിലെ പ്രമുഖനായ കുറിച്യ നേതാവ് ആരായിരുന്നു?',
        answer: 'തലയ്ക്കൽ ചന്തു',
        options: ['തലയ്ക്കൽ ചന്തു', 'എടച്ചേന കുങ്കൻ', 'കൈതേരി അമ്പു'],
        tipMl: 'പഴശ്ശിയുടെ പടനായകരിൽ തലയ്ക്കൽ ചന്തു (കുറിച്യ നേതാവ്), എടച്ചേന കുങ്കൻ എന്നിവർ പ്രമുഖരാണ്.',
      ),
      PscFactItem(
        title: 'PYQ • കേരളത്തിലെ പ്രാചീന വിഭജനം',
        factMl: 'സംഘകാലത്ത് ഭൂപ്രകൃതിയെ കുറിഞ്ചി (മല), മുല്ലൈ (കാട്), മരുതം (വയൽ), നെയ്തൽ (കടൽത്തീരം), പാലൈ (മരുഭൂമി) എന്നിങ്ങനെ അഞ്ചു തിണകളായി തിരിച്ചിരുന്നു.',
        prompt: 'തിരുവഞ്ചിക്കുളം ആസ്ഥാനമാക്കി ഭരിച്ചിരുന്ന ചേരവംശത്തെക്കുറിച്ച് പ്രതിപാദിക്കുന്ന സംഘകാല കൃതി ഏത്?',
        answer: 'പതിറ്റുപത്ത്',
        options: ['പതിറ്റുപത്ത്', 'അകനാനൂറ്', 'പുറനാനൂറ്'],
        tipMl: 'ചേരരാജാക്കന്മാരെക്കുറിച്ച് പ്രതിപാദിക്കുന്ന പ്രധാന സംഘകൃതിയാണ് പതിറ്റുപത്ത്.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • ചരിത്രകൃതികൾ',
        factMl: 'കേരളത്തിലെ ആദ്യ ചരിത്ര നോവലാണ് സി.വി. രാമൻപിള്ളയുടെ "മാർത്താണ്ഡവർമ്മ" (1891).',
        prompt: '"കേരള സിംഹം" എന്ന ചരിത്ര നോവൽ രചിച്ചത് ആര്?',
        answer: 'സർദാർ കെ.എം. പണിക്കർ',
        options: [
          'സർദാർ കെ.എം. പണിക്കർ',
          'സി.വി. രാമൻപിള്ള',
          'അപ്പൻ തമ്പുരാൻ',
        ],
        tipMl: 'പഴശ്ശിരാജാവിനെക്കുറിച്ച് കെ.എം. പണിക്കർ രചിച്ച നോവലാണ് കേരള സിംഹം.',
      ),
      PscFactItem(
        title: 'മലയാളം • വിഭക്തി',
        factMl: 'പ്രതിഗ്രാഹിക (എ), സംയോജിക (ഓട്), ഉദ്ദേശിക (ക്ക്/ന്), പ്രയോജിക (ആൽ), സംബന്ധിക (ഉടെ/ന്റെ), ആധാരിക (ഇൽ/കൽ).',
        prompt: '"രാജാവിനാൽ" എന്ന പദത്തിലെ വിഭക്തി ഏത്?',
        answer: 'പ്രയോജിക (Instrumental)',
        options: [
          'പ്രയോജിക (Instrumental)',
          'ഉദ്ദേശിക',
          'ആധാരിക',
        ],
        tipMl: '"ആൽ" എന്ന പ്രത്യയം പ്രയോജികാ വിഭക്തിയെ സൂചിപ്പിക്കുന്നു.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Idioms',
        factMl: '"Take up arms" = begin to fight; "Throw down the gauntlet" = issue a challenge.',
        prompt: 'The local chieftains decided to ___ against foreign domination.',
        answer: 'take up arms',
        options: ['take up arms', 'bury the hatchet', 'call it a day'],
        tipMl: 'Bury the hatchet = make peace; Take up arms = fight.',
      ),
      PscFactItem(
        title: 'English • Prepositions',
        factMl: 'Land "at" a small place (Kapad); arrive "in" a country/city.',
        prompt: 'Vasco da Gama landed ___ Kapad near Kozhikode in 1498.',
        answer: 'at',
        options: ['at', 'on', 'into'],
        tipMl: 'Land at + specific coastal point/port.',
      ),
    ],
    matchPairs: [
      PscMatchPair('വാഴപ്പള്ളി ശാസനം', 'AD 830 (രാജശേഖര വർമ്മൻ)'),
      PscMatchPair('കുളച്ചൽ യുദ്ധം', '1741 (ഡച്ച് പരാജയം)'),
      PscMatchPair('ഹോർത്തൂസ് മലബാറിക്കസ്', 'ഇട്ടി അച്ചുതൻ & വാൻ റീഡ്'),
    ],
  );


  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 51: Kerala Administration, LSG (73rd/74th Amendments), PSC & Ombudsman
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day51 = _DayBundle(
    story: [
      PscFactItem(
        title: 'തദ്ദേശ സ്വയംഭരണവും 73, 74 ഭേദഗതികളും',
        factMl: '1992-ലെ 73-ാം ഭേദഗതി (നിലവിൽ വന്നത് 1993 ഏപ്രിൽ 24 - ദേശീയ പഞ്ചായത്തിരാജ് ദിനം) പഞ്ചായത്തുകൾക്കും, 74-ാം ഭേദഗതി നഗരസഭകൾക്കും ഭരണഘടനാ പദവി നൽകി.',
        prompt: 'കേരള പഞ്ചായത്തിരാജ് നിയമം (1994) പ്രകാരം തദ്ദേശ സ്വയംഭരണ സ്ഥാപനങ്ങളിൽ സ്ത്രീകൾക്കുള്ള സംവരണം എത്ര ശതമാനമാണ്?',
        answer: '50%',
        options: ['50%', '33%', '40%'],
        tipMl: 'ഭരണഘടനയിൽ 33% (1/3) ആണെങ്കിലും 2009-ലെ ഭേദഗതിയിലൂടെ കേരളം 50% വനിതാ സംവരണം ഏർപ്പെടുത്തി (ആദ്യം 50% നൽകിയത് ബീഹാർ).',
      ),
      PscFactItem(
        title: 'കേരള പബ്ലിക് സർവീസ് കമ്മീഷൻ (KPSC)',
        factMl: 'ഭരണഘടനയുടെ Article 315 പ്രകാരം KPSC പ്രവർത്തിക്കുന്നു. 1936-ൽ തിരുവിതാംകൂർ പബ്ലിക് സർവീസ് കമ്മീഷൻ രൂപീകൃതമായി (ആദ്യ കമ്മീഷണർ ഡോ. ജി.ഡി. നോക്സ്).',
        prompt: '1956 നവംബർ 1-ന് കേരള പി.എസ്.സി രൂപീകൃതമായപ്പോൾ ആദ്യ ചെയർമാൻ ആരായിരുന്നു?',
        answer: 'വി.കെ. വേലായുധൻ',
        options: [
          'വി.കെ. വേലായുധൻ',
          'എം.കെ. സാനു',
          'കെ.എസ്. രാധാകൃഷ്ണൻ',
        ],
        tipMl: 'പി.എസ്.സി ആസ്ഥാനം പട്ടം (തിരുവനന്തപുരം); ചെയർമാന്റെയും അംഗങ്ങളുടെയും വിരമിക്കൽ പ്രായം 62 വയസ്സ് അല്ലെങ്കിൽ 6 വർഷം.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'കേരളത്തിലെ തദ്ദേശ സ്ഥാപന ഘടന',
        factMl: 'കേരളത്തിൽ ത്രിതല പഞ്ചായത്ത് (ഗ്രാമപഞ്ചായത്ത്, ബ്ലോക്ക് പഞ്ചായത്ത്, ജില്ലാ പഞ്ചായത്ത്), മുനിസിപ്പാലിറ്റികൾ, കോർപ്പറേഷനുകൾ എന്നിവ പ്രവർത്തിക്കുന്നു. ആകെ 6 കോർപ്പറേഷനുകളുണ്ട്.',
        prompt: 'അധികാര വികേന്ദ്രീകരണത്തിന് കേരളത്തിൽ തുടക്കം കുറിച്ച "ജനകീയാസൂത്രണം" (People’s Plan) ആരംഭിച്ച വർഷം ഏത്?',
        answer: '1996',
        options: ['1996', '1992', '2000', '1994'],
        tipMl: '1996 ഓഗസ്റ്റ് 17-നാണ് കേരളത്തിൽ ജനകീയാസൂത്രണം ആരംഭിച്ചത് (9-ാം പദ്ധതിക്കാലത്ത്).',
      ),
      PscFactItem(
        title: 'ഗ്രാമസഭയും ഓംബുഡ്‌സ്മാനും',
        factMl: 'കേരളത്തിൽ വർഷത്തിൽ കുറഞ്ഞത് 4 തവണയെങ്കിലും ഗ്രാമസഭ കൂടണം (ക്വാറം: ആകെ വോട്ടർമാരുടെ 10%). തദ്ദേശ സ്ഥാപനങ്ങളിലെ അഴിമതി തടയാൻ തദ്ദേശ സ്വയംഭരണ ഓംബുഡ്‌സ്മാൻ പ്രവർത്തിക്കുന്നു.',
        prompt: 'സംസ്ഥാന തെരഞ്ഞെടുപ്പ് കമ്മീഷനെക്കുറിച്ച് പ്രതിപാദിക്കുന്ന ഭരണഘടനാ അനുച്ഛേദം ഏത്?',
        answer: 'Article 243K',
        options: [
          'Article 243K',
          'Article 243I',
          'Article 324',
          'Article 243G',
        ],
        tipMl: 'Art 243I = സംസ്ഥാന ധനകാര്യ കമ്മീഷൻ; Art 243K = സംസ്ഥാന തെരഞ്ഞെടുപ്പ് കമ്മീഷൻ.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'കേരളത്തിലെ കോർപ്പറേഷനുകളും ജില്ലകളും',
        factMl: 'തിരുവനന്തപുരം, കൊല്ലം, കൊച്ചി, തൃശ്ശൂർ, കോഴിക്കോട്, കണ്ണൂർ എന്നിവയാണ് കേരളത്തിലെ 6 കോർപ്പറേഷനുകൾ. ഏറ്റവും പുതിയത് കണ്ണൂർ (2015).',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'കേരളത്തിൽ ഏറ്റവും കൂടുതൽ ഗ്രാമപഞ്ചായത്തുകളുള്ള ജില്ല എറണാകുളമാണ്',
        options: [
          'കേരളത്തിലെ ഏക ത്രിതല പഞ്ചായത്ത് സംവിധാനം ബൽവന്ത്റായ് മേത്ത കമ്മിറ്റി ശുപാർശ പ്രകാരമാണ്',
          'കേരളത്തിൽ ഏറ്റവും കൂടുതൽ ഗ്രാമപഞ്ചായത്തുകളുള്ള ജില്ല എറണാകുളമാണ്',
          'കേരളത്തിലെ ആദ്യ കോർപ്പറേഷൻ തിരുവനന്തപുരമാണ് (1940)',
        ],
        tipMl: 'ഏറ്റവും കൂടുതൽ ഗ്രാമപഞ്ചായത്തുകളുള്ള ജില്ല മലപ്പുറമാണ് (94); ഏറ്റവും കുറവ് വയനാട് (23).',
      ),
      PscFactItem(
        title: 'പഞ്ചായത്തിരാജ് കമ്മിറ്റികൾ',
        factMl: 'ബൽവന്ത്റായ് മേത്ത (1957 - ത്രിതല), അശോക് മേത്ത (1977 - ദ്വിതല), ജി.വി.കെ. റാവു (1985), എൽ.എം. സിംഗ്വി (1986 - ഭരണഘടനാ പദവി).',
        prompt: 'ചേരാത്ത ജോഡി ഏത്?',
        answer: 'അശോക് മേത്ത കമ്മിറ്റി — ത്രിതല സംവിധാനം',
        options: [
          'ബൽവന്ത്റായ് മേത്ത — ത്രിതല സംവിധാനം',
          'അശോക് മേത്ത കമ്മിറ്റി — ത്രിതല സംവിധാനം',
          'എൽ.എം. സിംഗ്വി — ഭരണഘടനാ പദവി ശുപാർശ',
        ],
        tipMl: 'അശോക് മേത്ത കമ്മിറ്റി ശുപാർശ ചെയ്തത് ദ്വിതല (Two-tier) പഞ്ചായത്തിരാജ് സംവിധാനമാണ്.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'വോട്ടിംഗ് ശതമാനവും ക്വാറവും',
        factMl: 'ക്വാറം = ആകെ അംഗങ്ങളുടെ 10%.',
        prompt: 'ഒരു വാർഡിൽ 1,850 വോട്ടർമാരുണ്ടെങ്കിൽ, ഗ്രാമസഭ ചേരുന്നതിനുള്ള കുറഞ്ഞ ക്വാറം എത്ര പേരാണ്?',
        answer: '185',
        options: ['185', '180', '200'],
        tipMl: '1850 × (10 / 100) = 185.',
      ),
      PscFactItem(
        title: 'ഭരണസമിതി കാലാവധി',
        factMl: 'ശരാശരി വാർഡ് എണ്ണം കാണാൻ ആകെ വാർഡുകളെ പഞ്ചായത്തുകളുടെ എണ്ണം കൊണ്ട് ഹരിക്കുക.',
        prompt: 'ഒരു ബ്ലോക്കിലെ 6 പഞ്ചായത്തുകളിൽ ആകെ 108 വാർഡുകളുണ്ടെങ്കിൽ ഒരു പഞ്ചായത്തിലെ ശരാശരി വാർഡുകൾ എത്ര?',
        answer: '18',
        options: ['18', '16', '20'],
        tipMl: '108 / 6 = 18 വാർഡുകൾ.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • KILA (കില)',
        factMl: 'തദ്ദേശ സ്വയംഭരണ പ്രതിനിധികൾക്കും ഉദ്യോഗസ്ഥർക്കും പരിശീലനം നൽകുന്ന സ്ഥാപനമാണ് KILA (Kerala Institute of Local Administration).',
        prompt: 'KILA-യുടെ ആസ്ഥാനം എവിടെയാണ്?',
        answer: 'മുളങ്കുന്നത്തുകാവ് (തൃശ്ശൂർ)',
        options: [
          'മുളങ്കുന്നത്തുകാവ് (തൃശ്ശൂർ)',
          'വെള്ളാനിക്കര (തൃശ്ശൂർ)',
          'കളമശ്ശേരി (എറണാകുളം)',
        ],
        tipMl: '1990-ലാണ് തൃശ്ശൂരിലെ മുളങ്കുന്നത്തുകാവിൽ KILA സ്ഥാപിതമായത്.',
      ),
      PscFactItem(
        title: 'PYQ • ഇന്ത്യയിലെ ആദ്യ പഞ്ചായത്തിരാജ്',
        factMl: '1959 ഒക്ടോബർ 2-ന് രാജസ്ഥാനിലെ നാഗൗർ ജില്ലയിൽ ജവഹർലാൽ നെഹ്‌റു പഞ്ചായത്തിരാജ് സംവിധാനം ഉദ്ഘാടനം ചെയ്തു.',
        prompt: 'രാജസ്ഥാന് ശേഷം പഞ്ചായത്തിരാജ് നടപ്പിലാക്കിയ രണ്ടാമത്തെ ഇന്ത്യൻ സംസ്ഥാനം ഏത്?',
        answer: 'ആന്ധ്രാപ്രദേശ്',
        options: ['ആന്ധ്രാപ്രദേശ്', 'കേരളം', 'മഹാരാഷ്ട്ര'],
        tipMl: '1959-ൽ തന്നെ ആന്ധ്രാപ്രദേശും പഞ്ചായത്തിരാജ് നടപ്പിലാക്കി.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • ഔദ്യോഗിക പദങ്ങൾ',
        factMl: 'Quorum = യോഗസംഖ്യ; Resolution = പ്രമേയം; Municipality = നഗരസഭ.',
        prompt: '"വികേന്ദ്രീകരണം" എന്നതിന്റെ വിപരീതപദം ഏത്?',
        answer: 'കേന്ദ്രീകരണം',
        options: ['കേന്ദ്രീകരണം', 'അധികാരവൽക്കരണം', 'പ്രാദേശികവൽക്കരണം'],
        tipMl: 'വി (പ്രത്യേക/വേർതിരിക്കൽ) നീക്കി കേന്ദ്രീകരണം എന്ന് വിപരീതപദം.',
      ),
      PscFactItem(
        title: 'മലയാളം • പദശുദ്ധി',
        factMl: '"തദ്ദേശം" = തത് + ദേശം (ജശ്ത്വസന്ധി / ആദേശസന്ധി).',
        prompt: 'ശരിയായ പദം ഏത്?',
        answer: 'സ്വയംഭരണം',
        options: ['സ്വയംഭരണം', 'സൊയംഭരണം', 'സ്വയംബരണം'],
        tipMl: 'സ്വയം + ഭരണം = സ്വയംഭരണം.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Administrative Vocabulary',
        factMl: '"Decentralization" = transfer of authority from central to local government.',
        prompt: 'A formal proposal put forward in a council meeting for voting is called a:',
        answer: 'Resolution',
        options: ['Resolution', 'Requisition', 'Retribution'],
        tipMl: 'Pass a resolution = പ്രമേയം പാസാക്കുക.',
      ),
      PscFactItem(
        title: 'English • Modal Auxiliaries',
        factMl: 'Use "must" for strong obligation or legal necessity.',
        prompt: 'The Grama Sabha ___ convene at least four times a year.',
        answer: 'must',
        options: ['must', 'might', 'could'],
        tipMl: 'Statutory mandate uses "must" or "shall".',
      ),
    ],
    matchPairs: [
      PscMatchPair('73-ാം ഭേദഗതി', 'പഞ്ചായത്തിരാജ്'),
      PscMatchPair('KPSC ആദ്യ ചെയർമാൻ', 'വി.കെ. വേലായുധൻ'),
      PscMatchPair('ജനകീയാസൂത്രണം', '1996'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 52: Transport & Communication in India & Kerala
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day52 = _DayBundle(
    story: [
      PscFactItem(
        title: 'ഇന്ത്യൻ റെയിൽവേയും കേരളത്തിലെ റെയിലും',
        factMl: '1853 ഏപ്രിൽ 16-ന് ബോംബെ (ബോറിബന്ദർ) മുതൽ താനെ വരെയാണ് (34 km) ഇന്ത്യയിലെ ആദ്യ തീവണ്ടി ഓടിയത്. കേരളത്തിലെ ആദ്യ റെയിൽപാത ബേപ്പൂർ – തിരൂർ (1861 മാർച്ച് 12).',
        prompt: 'ഇന്ത്യയിലെ ആദ്യത്തെ വാട്ടർ മെട്രോ (Water Metro) ആരംഭിച്ച നഗരം ഏത്?',
        answer: 'കൊച്ചി',
        options: ['കൊച്ചി', 'കൊൽക്കത്ത', 'മുംബൈ'],
        tipMl: '2023 ഏപ്രിലിലാണ് കൊച്ചി വാട്ടർ മെട്രോ ഉദ്ഘാടനം ചെയ്തത്; ആദ്യ അണ്ടർവാട്ടർ മെട്രോ കൊൽക്കത്തയിലാണ് (ഹൂഗ്ലി നദി).',
      ),
      PscFactItem(
        title: 'തുറമുഖങ്ങളും വിമാനത്താവളങ്ങളും',
        factMl: 'കേരളത്തിലെ പ്രധാന തുറമുഖമാണ് കൊച്ചി (അറബിക്കടലിന്റെ റാണി). ഇന്ത്യയിലെ ആദ്യത്തെ ആഴക്കടൽ കണ്ടെയ്‌നർ ട്രാൻസ്‌ഷിപ്പ്‌മെന്റ് തുറമുഖം വിഴിഞ്ഞം (തിരുവനന്തപുരം) ആണ്.',
        prompt: 'ലോകത്തിലെ ആദ്യത്തെ സമ്പൂർണ്ണ സൗരോർജ്ജ വിമാനത്താവളം (Fully Solar Powered Airport) ഏത്?',
        answer: 'കൊച്ചി അന്താരാഷ്ട്ര വിമാനത്താവളം (CIAL)',
        options: [
          'കൊച്ചി അന്താരാഷ്ട്ര വിമാനത്താവളം (CIAL)',
          'തിരുവനന്തപുരം വിമാനത്താവളം',
          'കണ്ണൂർ വിമാനത്താവളം',
        ],
        tipMl: 'കേരളത്തിൽ 4 അന്താരാഷ്ട്ര വിമാനത്താവളങ്ങളുണ്ട്: തിരുവനന്തപുരം, കൊച്ചി, കോഴിക്കോട് (കരിപ്പൂർ), കണ്ണൂർ (മട്ടന്നൂർ).',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'ദേശീയപാതകളും ജലപാതകളും',
        factMl: 'ഇന്ത്യയിലെ ഏറ്റവും നീളം കൂടിയ ദേശീയപാത NH 44 (ശ്രീനഗർ–കന്യാകുമാരി) ആണ്. കേരളത്തിലൂടെ കടന്നുപോകുന്ന ഏറ്റവും നീളം കൂടിയ ദേശീയപാത NH 66 ആണ്.',
        prompt: 'കേരളത്തിലെ കൊല്ലം മുതൽ കോട്ടപ്പുറം വരെയുള്ള ദേശീയ ജലപാത ഏത് പേരിൽ അറിയപ്പെടുന്നു?',
        answer: 'ദേശീയ ജലപാത-3 (NW-3)',
        options: [
          'ദേശീയ ജലപാത-3 (NW-3)',
          'ദേശീയ ജലപാത-1',
          'ദേശീയ ജലപാത-2',
          'ദേശീയ ജലപാത-4',
        ],
        tipMl: 'NW-1 = പ്രയാഗ്‌രാജ്–ഹാൽദിയ (ഗംഗ); NW-2 = സാദിയ–ധുബ്രി (ബ്രഹ്മപുത്ര); NW-3 = കൊല്ലം–കോട്ടപ്പുറം (205 km).',
      ),
      PscFactItem(
        title: 'തപാൽ & വാർത്താവിനിമയം',
        factMl: 'ഇന്ത്യയിൽ PIN Code (Postal Index Number) സംവിധാനം 1972 ഓഗസ്റ്റ് 15-ന് ആരംഭിച്ചു. കേരളം ഉൾപ്പെടുന്ന പിൻകോഡ് സോൺ 6 ആണ്.',
        prompt: 'ഇന്ത്യൻ തപാൽ സ്റ്റാമ്പിൽ പ്രത്യക്ഷപ്പെട്ട ആദ്യ മലയാളി വനിത ആര്?',
        answer: 'സിസ്റ്റർ അൽഫോൻസാമ്മ (വിശുദ്ധ അൽഫോൻസ)',
        options: [
          'സിസ്റ്റർ അൽഫോൻസാമ്മ (വിശുദ്ധ അൽഫോൻസ)',
          'ലളിതാംബിക അന്തർജ്ജനം',
          'ബാലാമണിയമ്മ',
          'ക്യാപ്റ്റൻ ലക്ഷ്മി',
        ],
        tipMl: 'ആദ്യമായി തപാൽ സ്റ്റാമ്പിൽ വന്ന മലയാളി ശ്രീനാരായണ ഗുരു (1967) ആണ്; രാജാ രവിവർമ്മയും ആദ്യകാലത്ത് ഉൾപ്പെട്ടു.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'തുറമുഖങ്ങളും റെയിൽവേ സോണുകളും',
        factMl: 'കേരളത്തിലെ റെയിൽവേ ശൃംഖല ദക്ഷിണ റെയിൽവേയ്ക്ക് (Southern Railway - ആസ്ഥാനം ചെന്നൈ) കീഴിലാണ്; തിരുവനന്തപുരം, പാലക്കാട് ഡിവിഷനുകൾ.',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'കാണ്ട്‌ല തുറമുഖം മഹാരാഷ്ട്രയിലാണ്',
        options: [
          'കൊങ്കൺ റെയിൽവേ റോഹ (മഹാരാഷ്ട്ര) മുതൽ മംഗളൂരു വരെ നീളുന്നു',
          'കാണ്ട്‌ല തുറമുഖം മഹാരാഷ്ട്രയിലാണ്',
          'തൂത്തുക്കുടി (V.O. ചിദംബരനാർ) തുറമുഖം തമിഴ്നാട്ടിലാണ്',
        ],
        tipMl: 'കാണ്ട്‌ല തുറമുഖം (ദീൻദയാൽ പോർട്ട് - ടൈഡൽ പോർട്ട്) ഗുജറാത്തിലാണ്.',
      ),
      PscFactItem(
        title: 'കേരളത്തിലെ ഗതാഗത വസ്തുതകൾ',
        factMl: 'കേരളത്തിലെ ചെറിയ ദേശീയപാത NH 966B (കുണ്ടന്നൂർ–വെല്ലിംഗ്ടൺ ഐലൻഡ്) ആണ്; ഇന്ത്യയിലെ ആദ്യ തപാൽ ഓഫീസ് (GPO) കൊൽക്കത്തയിൽ 1774-ൽ സ്ഥാപിതമായി.',
        prompt: 'ചേരാത്ത ജോഡി ഏത്?',
        answer: 'വല്ലാർപാടം ടെർമിനൽ — തിരുവനന്തപുരം',
        options: [
          'വല്ലാർപാടം ടെർമിനൽ — തിരുവനന്തപുരം',
          'കണ്ണൂർ വിമാനത്താവളം — മട്ടന്നൂർ (മൂർഖൻപറമ്പ്)',
          'കൊല്ലം–ചെങ്കോട്ട റെയിൽപ്പാത — തിരുവിതാംകൂർ കാലഘട്ടം (1904)',
        ],
        tipMl: 'വല്ലാർപാടം അന്താരാഷ്ട്ര കണ്ടെയ്നർ ട്രാൻസ്‌ഷിപ്പ്‌മെന്റ് ടെർമിനൽ കൊച്ചിയിലാണ് (എറണാകുളം).',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'തീവണ്ടി കണക്ക് (Trains)',
        factMl: 'ഒരു പോസ്റ്റിനെയോ ആളെയോ കടക്കാൻ വേണ്ട സമയം = തീവണ്ടിയുടെ നീളം / വേഗത.',
        prompt: '180 മീറ്റർ നീളമുള്ള ഒരു തീവണ്ടി 72 km/h വേഗതയിൽ സഞ്ചരിക്കുന്നുവെങ്കിൽ ഒരു ഇലക്ട്രിക് പോസ്റ്റ് കടക്കാൻ എത്ര സെക്കൻഡ് വേണം?',
        answer: '9 സെക്കൻഡ്',
        options: ['9 സെക്കൻഡ്', '10 സെക്കൻഡ്', '12 സെക്കൻഡ്'],
        tipMl: '72 km/h = 72 × (5/18) = 20 m/s; സമയം = 180 / 20 = 9 സെക്കൻഡ്.',
      ),
      PscFactItem(
        title: 'പാലം കടക്കൽ (Crossing a Bridge)',
        factMl: 'ആകെ ദൂരം = തീവണ്ടിയുടെ നീളം + പാലത്തിന്റെ നീളം.',
        prompt: '150 മീറ്റർ നീളമുള്ള ട്രെയിൻ 250 മീറ്റർ നീളമുള്ള ഒരു പാലം 20 m/s വേഗതയിൽ കടക്കാൻ എത്ര സെക്കൻഡ് എടുക്കും?',
        answer: '20 സെക്കൻഡ്',
        options: ['20 സെക്കൻഡ്', '15 സെക്കൻഡ്', '25 സെക്കൻഡ്'],
        tipMl: 'ആകെ ദൂരം = 150 + 250 = 400 m; സമയം = 400 / 20 = 20 സെക്കൻഡ്.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • സുവർണ്ണ ചതുഷ്കോണം (Golden Quadrilateral)',
        factMl: 'ഡൽഹി, മുംബൈ, ചെന്നൈ, കൊൽക്കത്ത എന്നീ നാല് മെട്രോ നഗരങ്ങളെ ബന്ധിപ്പിക്കുന്ന 5846 km ദേശീയപാത ശൃംഖലയാണ് സുവർണ്ണ ചതുഷ്കോണം.',
        prompt: 'കേരളത്തിലെ ഏക റെയിൽവേ വാഗൺ/കോച്ച് നിർമ്മാണശാല സ്ഥാപിക്കാൻ നിർദ്ദേശിക്കപ്പെട്ട അല്ലെങ്കിൽ റെയിൽവേയുമായി ബന്ധപ്പെട്ട പാലക്കാട്ടെ കേന്ദ്രം?',
        answer: 'കഞ്ചിക്കോട് (ഒലവക്കോട്)',
        options: ['കഞ്ചിക്കോട് (ഒലവക്കോട്)', 'ഷൊർണൂർ', 'അങ്കമാലി'],
        tipMl: 'കേരളത്തിലെ ഏറ്റവും വലിയ റെയിൽവേ ജംഗ്ഷൻ ഷൊർണൂർ (പാലക്കാട്) ആണ്.',
      ),
      PscFactItem(
        title: 'PYQ • തപാലും ടെലിഗ്രാഫും',
        factMl: '1854-ൽ ലോർഡ് ഡൽഹൗസിയാണ് ഇന്ത്യയിൽ ആധുനിക തപാൽ സമ്പ്രദായം, റെയിൽവേ, ടെലിഗ്രാഫ് എന്നിവ വികസിപ്പിച്ചത്.',
        prompt: 'കേരളത്തിലെ ആദ്യത്തെ പൂർണ്ണമായും സോളാറിൽ പ്രവർത്തിക്കുന്ന ബോട്ട് ഏത്?',
        answer: 'ആദിത്യ (Aditya)',
        options: ['ആദിത്യ (Aditya)', 'സൂര്യ', 'കൈരളി'],
        tipMl: 'വൈക്കം–തവണക്കടവ് റൂട്ടിലാണ് ഇന്ത്യയിലെ ആദ്യ സോളാർ ഫെറി ബോട്ട് ആയ "ആദിത്യ" സർവീസ് തുടങ്ങിയത്.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • പര്യായം',
        factMl: 'വഞ്ചി = തോണി, ഓടം, പടക്, നൗക, തരി. വഴി = പാത, മാർഗ്ഗം, സരണി, പന്ഥാവ്.',
        prompt: '"യാത്രക്കാരൻ" എന്നർത്ഥം വരുന്ന പദം ഏത്?',
        answer: 'പഥികൻ',
        options: ['പഥികൻ', 'നാവികൻ', 'സാരഥി'],
        tipMl: 'പഥികൻ / പാന്തൻ = വഴിപോക്കൻ; സാരഥി = തേരാളി / ഡ്രൈവർ.',
      ),
      PscFactItem(
        title: 'മലയാളം • സമാസം',
        factMl: '"ജലപാത" എന്നത് വിഗ്രഹിക്കുമ്പോൾ ശ്രദ്ധിക്കുക.',
        prompt: '"തീവണ്ടി" എന്ന പദം വിഗ്രഹിക്കുമ്പോൾ:',
        answer: 'തീ കൊണ്ട് ഓടുന്ന വണ്ടി',
        options: [
          'തീ കൊണ്ട് ഓടുന്ന വണ്ടി',
          'തീയും വണ്ടിയും',
          'തീയിലെ വണ്ടി',
        ],
        tipMl: 'മധ്യമപദലോപി സമാസത്തിന് ഉദാഹരണമാണ് തീവണ്ടി, കൈവണ്ടി മുതലായവ.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Prepositions of Transport',
        factMl: 'Use "by" before transport without an article (by train, by bus, by air); use "on/in" with an article (on the train, in a car).',
        prompt: 'We travelled from Kochi to Kozhikode ___ train.',
        answer: 'by',
        options: ['by', 'in', 'with'],
        tipMl: 'No article before "train" → "by train".',
      ),
      PscFactItem(
        title: 'English • Phrasal Verbs',
        factMl: '"Set off" = start a journey; "Call off" = cancel; "Put off" = postpone.',
        prompt: 'The ship will ___ on its maiden voyage tomorrow morning.',
        answer: 'set off',
        options: ['set off', 'call off', 'give up'],
        tipMl: 'Set off / Set out = start a trip.',
      ),
    ],
    matchPairs: [
      PscMatchPair('NW-3 (കേരളം)', 'കൊല്ലം – കോട്ടപ്പുറം'),
      PscMatchPair('ആദ്യ റെയിൽ (കേരളം)', 'ബേപ്പൂർ – തിരൂർ (1861)'),
      PscMatchPair('ആദ്യ സോളാർ ബോട്ട്', 'ആദിത്യ (വൈക്കം)'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 53: Environmental Acts, Biodiversity, Climate Summits & Ramsar Sites
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day53 = _DayBundle(
    story: [
      PscFactItem(
        title: 'ഇന്ത്യയിലെ പരിസ്ഥിതി നിയമങ്ങൾ',
        factMl: 'വന്യജീവി സംരക്ഷണ നിയമം (1972), ജലമലിനീകരണ നിവാരണ നിയമം (1974), വനസംരക്ഷണ നിയമം (1980), വായു മലിനീകരണ നിവാരണ നിയമം (1981), പരിസ്ഥിതി സംരക്ഷണ നിയമം (1986), ജൈവവൈവിധ്യ നിയമം (2002).',
        prompt: 'ഭോപ്പാൽ വാതക ദുരന്തത്തിന് (1984 ഡിസംബർ 2-3, മീഥൈൽ ഐസോസയനേറ്റ്) ശേഷം നിലവിൽ വന്ന സമഗ്ര നിയമം ഏത്?',
        answer: 'പരിസ്ഥിതി സംരക്ഷണ നിയമം (1986)',
        options: [
          'പരിസ്ഥിതി സംരക്ഷണ നിയമം (1986)',
          'വന്യജീവി സംരക്ഷണ നിയമം (1972)',
          'വനാവകാശ നിയമം (2006)',
        ],
        tipMl: 'Environment Protection Act 1986 "Umbrella Legislation" എന്നറിയപ്പെടുന്നു.',
      ),
      PscFactItem(
        title: 'തണ്ണീർത്തടങ്ങളും റാംസാർ ഉടമ്പടിയും (Ramsar)',
        factMl: '1971 ഫെബ്രുവരി 2-ന് ഇറാനിലെ റാംസാറിൽ വെച്ച് തണ്ണീർത്തട സംരക്ഷണ ഉടമ്പടി ഒപ്പുവെച്ചു (ഫെബ്രുവരി 2 ലോക തണ്ണീർത്തട ദിനം).',
        prompt: 'കേരളത്തിലെ 3 റാംസാർ സൈറ്റുകൾ ഏതെല്ലാം?',
        answer: 'വേമ്പനാട്-കോൾ, അഷ്ടമുടി, ശാസ്താംകോട്ട',
        options: [
          'വേമ്പനാട്-കോൾ, അഷ്ടമുടി, ശാസ്താംകോട്ട',
          'വെള്ളായണി, പൂക്കോട്, കായംകുളം',
          'അഷ്ടമുടി, പറവൂർ, പെരിയാർ',
        ],
        tipMl: '2002 നവംബറിലാണ് ഈ 3 തണ്ണീർത്തടങ്ങളും കേരളത്തിൽ നിന്ന് റാംസാർ പട്ടികയിൽ ഇടംപിടിച്ചത്.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'ആഗോള പരിസ്ഥിതി ഉച്ചകോടികൾ',
        factMl: '1972-ലെ സ്റ്റോക്ക്‌ഹോം ഉച്ചകോടി (UNEP രൂപീകരണം), 1987 മോൺട്രിയൽ പ്രോട്ടോക്കോൾ (ഓസോൺ പാളി സംരക്ഷണം - സെപ്റ്റംബർ 16), 1992 റിയോ ഭൗമ ഉച്ചകോടി (Agenda 21).',
        prompt: 'ഹരിതഗൃഹ വാതകങ്ങളുടെ (Greenhouse Gases) പുറന്തള്ളൽ കുറയ്ക്കാൻ 1997-ൽ ജപ്പാനിൽ ഒപ്പുവെച്ച ഉടമ്പടി ഏത്?',
        answer: 'ക്യോട്ടോ പ്രോട്ടോക്കോൾ',
        options: [
          'ക്യോട്ടോ പ്രോട്ടോക്കോൾ',
          'മോൺട്രിയൽ പ്രോട്ടോക്കോൾ',
          'ബേസൽ ഉടമ്പടി',
          'മിനാമാത ഉടമ്പടി',
        ],
        tipMl: 'മിനാമാത ഉടമ്പടി (2013) മെർക്കുറി (പാദരസ) മലിനീകരണം തടയുന്നതിനാണ്; ബേസൽ ഉടമ്പടി അപകടകരമായ മാലിന്യ നീക്കത്തിന്.',
      ),
      PscFactItem(
        title: 'പരിസ്ഥിതി പ്രസ്ഥാനങ്ങളും നായകരും',
        factMl: '1973-ലെ ചിപ്കോ പ്രസ്ഥാനം (ഉത്തരാഖണ്ഡ് - സുന്ദർലാൽ ബഹുഗുണ, ചാന്ദി പ്രസാദ് ഭട്ട്, ഗൗരാ ദേവി); അപ്പിക്കോ പ്രസ്ഥാനം (കർണ്ണാടക - പാണ്ഡുരംഗ ഹെഗ്ഡെ).',
        prompt: 'കേരളത്തിലെ സൈലന്റ് വാലി സംരക്ഷണ സമരത്തിന്റെ വിജയത്തെ തുടർന്ന് സൈലന്റ് വാലിയെ ദേശീയോദ്യാനമായി പ്രഖ്യാപിച്ച വർഷം ഏത്?',
        answer: '1984',
        options: ['1984', '1973', '1980', '1986'],
        tipMl: '1984 നവംബർ 15-ന് സൈലന്റ് വാലി ദേശീയോദ്യാനമായി പ്രഖ്യാപിച്ചു (1985 സെപ്റ്റംബർ 7-ന് രാജീവ് ഗാന്ധി ഉദ്ഘാടനം ചെയ്തു).',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'കാലാവസ്ഥാ വ്യതിയാനവും ഓസോണും',
        factMl: 'ഓസോൺ പാളിയുടെ കനം അളക്കുന്ന യൂണിറ്റ് ഡോബ്സൺ യൂണിറ്റ് (DU) ആണ്. CFC വാതകങ്ങളാണ് ഓസോൺ ശോഷണത്തിന് പ്രധാന കാരണം.',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'പ്രധാന ഹരിതഗൃഹ വാതകങ്ങളിൽ ഓക്സിജൻ ഒന്നാമതാണ്',
        options: [
          'പാരീസ് കാലാവസ്ഥാ ഉടമ്പടി (COP21) 2015-ൽ ഒപ്പുവെച്ചു',
          'പ്രധാന ഹരിതഗൃഹ വാതകങ്ങളിൽ ഓക്സിജൻ ഒന്നാമതാണ്',
          'ദേശീയ ഹരിത ട്രൈബ്യൂണൽ (NGT) 2010-ൽ സ്ഥാപിതമായി',
        ],
        tipMl: 'ജലബാഷ്പം, കാർബൺ ഡൈ ഓക്സൈഡ്, മീഥേൻ, നൈട്രസ് ഓക്സൈഡ് എന്നിവയാണ് പ്രധാന ഹരിതഗൃഹ വാതകങ്ങൾ (O₂, N₂ അല്ല).',
      ),
      PscFactItem(
        title: 'ബയോഡൈവേഴ്സിറ്റിയും ഹോട്ട്സ്പോട്ടുകളും',
        factMl: 'ബയോഡൈവേഴ്സിറ്റി ഹോട്ട്സ്പോട്ട് എന്ന ആശയം അവതരിപ്പിച്ചത് നോർമൻ മയേഴ്സ് ആണ്. ഇന്ത്യയിൽ 4 ഹോട്ട്സ്പോട്ടുകളുണ്ട് (പശ്ചിമഘട്ടം, ഹിമാലയം, ഇൻഡോ-ബർമ്മ, സുന്ദലാൻഡ്).',
        prompt: 'ചേരാത്തത് ഏത്?',
        answer: 'കേരള സംസ്ഥാന ജൈവവൈവിധ്യ ബോർഡ് ആസ്ഥാനം — കോഴിക്കോട്',
        options: [
          'Red Data Book പുറത്തിറക്കുന്നത് IUCN ആണ്',
          'കേരള സംസ്ഥാന ജൈവവൈവിധ്യ ബോർഡ് ആസ്ഥാനം — കോഴിക്കോട്',
          'പശ്ചിമഘട്ട സംരക്ഷണത്തിനായി മാധവ് ഗാഡ്ഗിൽ, കസ്തൂരിരംഗൻ സമിതികൾ റിപ്പോർട്ട് നൽകി',
        ],
        tipMl: 'കേരള സംസ്ഥാന ജൈവവൈവിധ്യ ബോർഡിന്റെ (KSBB) ആസ്ഥാനം തിരുവനന്തപുരമാണ് (പേരൂർക്കട).',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'വൃക്ഷത്തൈ നടീൽ കണക്ക്',
        factMl: 'കുറഞ്ഞ ചെലവിൽ ശതമാന വർദ്ധനവ് കണ്ടെത്തുക.',
        prompt: 'ഒരു പ്രദേശത്ത് 1,200 മരങ്ങൾ ഉണ്ടായിരുന്നതിൽ 15% വെട്ടിമാറ്റിയ ശേഷം, ബാക്കിയുള്ളതിന്റെ 20% പുതിയ തൈകൾ നട്ടു എങ്കിൽ ആകെ എത്ര മരങ്ങളായി?',
        answer: '1,224',
        options: ['1,224', '1,260', '1,180'],
        tipMl: '1200 × 0.85 = 1020; പിന്നീട് 1020 × 1.20 = 1224.',
      ),
      PscFactItem(
        title: 'ശരാശരി മഴ (Average Rainfall)',
        factMl: 'ആകെ തുക = ശരാശരി × എണ്ണം.',
        prompt: 'ജൂൺ മുതൽ സെപ്റ്റംബർ വരെയുള്ള 4 മാസത്തെ ശരാശരി മഴ 55 cm ആണെങ്കിൽ ആകെ ലഭിച്ച മഴ എത്ര cm?',
        answer: '220 cm',
        options: ['220 cm', '200 cm', '240 cm'],
        tipMl: '55 × 4 = 220 cm.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • പരിസ്ഥിതി ദിനം',
        factMl: '1972 ജൂൺ 5-ന് നടന്ന സ്റ്റോക്ക്‌ഹോം സമ്മേളനത്തിന്റെ ഓർമ്മയ്ക്കായി ജൂൺ 5 ലോക പരിസ്ഥിതി ദിനമായി ആചരിക്കുന്നു (ആദ്യമായി ആചരിച്ചത് 1974-ൽ "Only One Earth").',
        prompt: '"സൈലന്റ് സ്പ്രിംഗ്" (Silent Spring - 1962) എന്ന പ്രശസ്ത പരിസ്ഥിതി പുസ്തകം രചിച്ചത് ആര്?',
        answer: 'റേച്ചൽ കാഴ്സൺ',
        options: ['റേച്ചൽ കാഴ്സൺ', 'വന്ദന ശിവ', 'മാധവ് ഗാഡ്ഗിൽ'],
        tipMl: 'DDT പോലുള്ള കീടനാശിനികളുടെ ദൂഷ്യഫലങ്ങൾ വെളിപ്പെടുത്തിയ കൃതിയാണ് Silent Spring.',
      ),
      PscFactItem(
        title: 'PYQ • ജൈവമലിനീകരണ സൂചിക',
        factMl: 'ജലത്തിലെ ജൈവമാലിന്യ തോത് അളക്കാൻ BOD (Biochemical Oxygen Demand) ഉപയോഗിക്കുന്നു; BOD കൂടിയാൽ മലിനീകരണം കൂടുതൽ.',
        prompt: 'വായു മലിനീകരണത്തിന്റെ (പ്രത്യേകിച്ച് സൾഫർ ഡൈ ഓക്സൈഡ്) പ്രകൃതിദത്ത സൂചകമായി (Bio-indicator) അറിയപ്പെടുന്ന ജീവി ഏത്?',
        answer: 'ലൈക്കനുകൾ (Lichens)',
        options: ['ലൈക്കനുകൾ (Lichens)', 'പായലുകൾ', 'ഫംഗസുകൾ'],
        tipMl: 'SO₂ മലിനീകരണം കൂടുതലുള്ള പ്രദേശങ്ങളിൽ ലൈക്കനുകൾ വളരില്ല.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • പര്യായം',
        factMl: 'മരം = വൃക്ഷം, തരു, പാദപം, ദ്രുമം, ശാഖി. പൂവ് = കുസുമം, പുഷ്പം, സുമം, പ്രസൂനം.',
        prompt: '"ഭൂമി" എന്ന അർത്ഥം വരാത്ത പദം ഏത്?',
        answer: 'വ്യോമം',
        options: ['വ്യോമം', 'ധരണി', 'വസുധ'],
        tipMl: 'വ്യോമം എന്നാൽ ആകാശം; ധരണി, വസുധ, അവനി, ക്ഷിതി എന്നിവ ഭൂമി.',
      ),
      PscFactItem(
        title: 'മലയാളം • കവിതയും കവിയും',
        factMl: 'സുഗതകുമാരി മലയാളത്തിലെ പ്രധാന പരിസ്ഥിതി കവയിത്രിയാണ് (സൈലന്റ് വാലി സമര നായിക).',
        prompt: '"മരത്തിന് സ്തുതി" എന്ന കവിത രചിച്ചത് ആര്?',
        answer: 'സുഗതകുമാരി',
        options: ['സുഗതകുമാരി', 'ഒ.എൻ.വി. കുറുപ്പ്', 'അയ്യപ്പപ്പണിക്കർ'],
        tipMl: 'ഒ.എൻ.വി. കുറുപ്പിന്റെ "ഭൂമിക്കൊരു ചരമഗീതം" മറ്റൊരു പ്രശസ്ത പരിസ്ഥിതി കവിതയാണ്.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Vocabulary',
        factMl: '"Ecology" = relationship between organisms and environment; "Biodiversity" = variety of life.',
        prompt: 'Substances that can be broken down naturally by bacteria are:',
        answer: 'Biodegradable',
        options: ['Biodegradable', 'Non-renewable', 'Combustible'],
        tipMl: 'Bio + degradable = ജൈവവിഘടനത്തിന് വിധേയമാകുന്നത്.',
      ),
      PscFactItem(
        title: 'English • Idioms',
        factMl: '"Green thumb" = natural talent for gardening; "Tip of the iceberg" = small visible part of a huge problem.',
        prompt: 'Plastic waste on beaches is only the ___ of ocean pollution.',
        answer: 'tip of the iceberg',
        options: [
          'tip of the iceberg',
          'green thumb',
          'bolt from the blue',
        ],
        tipMl: 'Bolt from the blue = sudden unexpected shock.',
      ),
    ],
    matchPairs: [
      PscMatchPair('മോൺട്രിയൽ പ്രോട്ടോക്കോൾ', 'ഓസോൺ പാളി സംരക്ഷണം'),
      PscMatchPair('ക്യോട്ടോ പ്രോട്ടോക്കോൾ', 'ഹരിതഗൃഹ വാതക നിയന്ത്രണം'),
      PscMatchPair('മിനാമാത ഉടമ്പടി', 'മെർക്കുറി മലിനീകരണം'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 54: Human Rights Act 1993, Consumer Protection, POCSO & Women Laws
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day54 = _DayBundle(
    story: [
      PscFactItem(
        title: 'മനുഷ്യാവകാശ സംരക്ഷണ നിയമം 1993',
        factMl: '1948 ഡിസംബർ 10-ന് ഐക്യരാഷ്ട്രസഭ സാർവത്രിക മനുഷ്യാവകാശ പ്രഖ്യാപനം (UDHR) നടത്തി. ഇന്ത്യയിൽ 1993 സെപ്റ്റംബർ 28-ന് ഓർഡിനൻസിലൂടെയും ഒക്ടോബർ 12-ന് ദേശീയ മനുഷ്യാവകാശ കമ്മീഷൻ (NHRC) നിലവിൽ വന്നു.',
        prompt: 'NHRC-യുടെ ആദ്യ ചെയർമാൻ ആരായിരുന്നു?',
        answer: 'ജസ്റ്റിസ് രംഗനാഥ് മിശ്ര',
        options: [
          'ജസ്റ്റിസ് രംഗനാഥ് മിശ്ര',
          'ജസ്റ്റിസ് എം.എൻ. വെങ്കിടാചലയ്യ',
          'ജസ്റ്റിസ് അരുൺ കുമാർ മിശ്ര',
        ],
        tipMl: '2019 ഭേദഗതി പ്രകാരം NHRC ചെയർമാന്റെ കാലാവധി 3 വർഷം അല്ലെങ്കിൽ 70 വയസ്സ് ആണ് (സുപ്രീം കോടതി ചീഫ് ജസ്റ്റിസ് അല്ലാത്ത ജഡ്ജിമാർക്കും അധ്യക്ഷനാകാം).',
      ),
      PscFactItem(
        title: 'ഉപഭോക്തൃ സംരക്ഷണ നിയമം 2019 & POCSO',
        factMl: 'ഉപഭോക്തൃ സംരക്ഷണ നിയമം 2019 (2020 ജൂലൈ 20 മുതൽ പ്രാബല്യം) വഴി CCPA (Central Consumer Protection Authority) രൂപീകരിച്ചു. കുട്ടികളെ ലൈംഗികാതിക്രമങ്ങളിൽ നിന്ന് സംരക്ഷിക്കാൻ POCSO Act 2012 (നവംബർ 14 മുതൽ പ്രാബല്യം) നിലവിൽ വന്നു.',
        prompt: 'ഉപഭോക്തൃ സംരക്ഷണ നിയമം 2019 പ്രകാരം ജില്ലാ ഉപഭോക്തൃ കമ്മീഷനിൽ (District Commission) കേസ് ഫയൽ ചെയ്യാവുന്ന തുകയുടെ പരിധി എത്ര?',
        answer: '50 ലക്ഷം രൂപ വരെ (2021 പരിഷ്കരിച്ചത്)',
        options: [
          '50 ലക്ഷം രൂപ വരെ (2021 പരിഷ്കരിച്ചത്)',
          '20 ലക്ഷം രൂപ വരെ',
          '10 കോടി രൂപ വരെ',
        ],
        tipMl: '2021 ഡിസംബർ വിജ്ഞാപനം അനുസരിച്ച്: ജില്ല ≤ ₹50 ലക്ഷം; സംസ്ഥാനം > ₹50 ലക്ഷം മുതൽ ₹2 കോടി വരെ; ദേശീയം > ₹2 കോടി.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'കേരള സംസ്ഥാന മനുഷ്യാവകാശ കമ്മീഷനും വനിതാ കമ്മീഷനും',
        factMl: 'കേരള സംസ്ഥാന മനുഷ്യാവകാശ കമ്മീഷൻ 1998 ഡിസംബർ 11-ന് നിലവിൽ വന്നു (ആദ്യ ചെയർമാൻ ജസ്റ്റിസ് എം.എം. പരീത് പിള്ള). കേരള വനിതാ കമ്മീഷൻ 1996 മാർച്ച് 14-ന് രൂപീകൃതമായി.',
        prompt: 'കേരള വനിതാ കമ്മീഷന്റെ ആദ്യ അധ്യക്ഷ ആരായിരുന്നു?',
        answer: 'സുഗതകുമാരി',
        options: [
          'സുഗതകുമാരി',
          'എം.സി. ജോസഫൈൻ',
          'പി. സതീദേവി',
          'ഡി. ശ്രീദേവി',
        ],
        tipMl: 'ദേശീയ വനിതാ കമ്മീഷൻ (NCW) 1992 ജനുവരി 31-ന് രൂപീകൃതമായി — ആദ്യ അധ്യക്ഷ ജയന്തി പട്‌നായിക്.',
      ),
      PscFactItem(
        title: 'സ്ത്രീ-ബാല സംരക്ഷണ നിയമങ്ങൾ',
        factMl: 'സ്ത്രീധന നിരോധന നിയമം (1961), ഗാർഹിക പീഡന നിരോധന നിയമം (2005 - പ്രാബല്യം 2006 ഒക്ടോബർ 26), ജോലിസ്ഥലത്തെ ലൈംഗിക പീഡന നിരോധന നിയമം (POSH Act 2013 - വിശാഖ മാർഗ്ഗരേഖ).',
        prompt: 'ദേശീയ ഉപഭോക്തൃ ദിനമായി (National Consumer Rights Day) ഇന്ത്യയിൽ ആചരിക്കുന്നത് എന്ന്?',
        answer: 'ഡിസംബർ 24',
        options: ['ഡിസംബർ 24', 'മാർച്ച് 15', 'ഡിസംബർ 10', 'ഒക്ടോബർ 12'],
        tipMl: '1986 ഡിസംബർ 24-ന് ആദ്യ ഉപഭോക്തൃ സംരക്ഷണ നിയമം പാസായി; മാർച്ച് 15 ലോക ഉപഭോക്തൃ ദിനം.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'മനുഷ്യാവകാശ കമ്മീഷൻ ഘടന',
        factMl: 'NHRC ഒരു നിയമപരമായ (Statutory) സ്ഥാപനമാണ്; ഭരണഘടനാ സ്ഥാപനമല്ല. ആസ്ഥാനം ഡൽഹിയിലെ മാനവ് അധികാർ ഭവൻ ആണ്.',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'NHRC ചെയർമാനെ നിയമിക്കുന്നത് സുപ്രീം കോടതി ചീഫ് ജസ്റ്റിസാണ്',
        options: [
          'NHRC ചെയർമാനെ നിയമിക്കുന്നത് സുപ്രീം കോടതി ചീഫ് ജസ്റ്റിസാണ്',
          'NHRC-യുടെ കാലാവധി 3 വർഷം അല്ലെങ്കിൽ 70 വയസ്സാണ്',
          'ദേശീയ മനുഷ്യാവകാശ ദിനം ഡിസംബർ 10 ആണ്',
        ],
        tipMl: 'NHRC ചെയർമാനെയും അംഗങ്ങളെയും നിയമിക്കുന്നത് പ്രധാനമന്ത്രി അധ്യക്ഷനായ 6 അംഗ സമിതിയുടെ ശുപാർശയിൽ രാഷ്ട്രപതിയാണ്.',
      ),
      PscFactItem(
        title: 'ബാലാവകാശങ്ങളും നിയമങ്ങളും',
        factMl: 'കുട്ടികൾക്ക് വേണ്ടിയുള്ള ചൈൽഡ്‌ലൈൻ ഹെൽപ്പ്‌ലൈൻ നമ്പർ 1098 ആണ്. NCPCR 2007-ൽ രൂപീകൃതമായി.',
        prompt: 'തെറ്റായ ജോഡി ഏത്?',
        answer: 'POCSO Act — 2015',
        options: [
          'സ്ത്രീധന നിരോധന നിയമം — 1961',
          'POCSO Act — 2015',
          'ഗാർഹിക പീഡന നിരോധന നിയമം — 2005',
        ],
        tipMl: 'POCSO (Protection of Children from Sexual Offences) Act പാസാക്കിയത് 2012-ലാണ്.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'ഉപഭോക്തൃ ഡിസ്കൗണ്ട് കണക്ക്',
        factMl: 'തുടർച്ചയായ രണ്ട് ഡിസ്കൗണ്ടുകൾ x%, y% ആണെങ്കിൽ ഏക ഡിസ്കൗണ്ട് = x + y - (xy/100).',
        prompt: '20%, 10% എന്നീ തുടർച്ചയായ രണ്ട് ഡിസ്കൗണ്ടുകൾക്ക് തുല്യമായ ഒറ്റ ഡിസ്കൗണ്ട് എത്ര?',
        answer: '28%',
        options: ['28%', '30%', '25%'],
        tipMl: '20 + 10 - (200 / 100) = 30 - 2 = 28%.',
      ),
      PscFactItem(
        title: 'വില വ്യത്യാസവും നഷ്ടപരിഹാരവും',
        factMl: 'ശതമാനം = (വ്യത്യാസം / യഥാർത്ഥ വില) × 100.',
        prompt: 'MRP ₹500 ഉള്ള വസ്തുവിന് കടയുടമ ₹550 ഈടാക്കിയാൽ എത്ര ശതമാനം അധിക തുകയാണ് ഈടാക്കിയത്?',
        answer: '10%',
        options: ['10%', '9%', '12%'],
        tipMl: '(50 / 500) × 100 = 10%.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • ബാലവേല നിരോധനം',
        factMl: 'ഭരണഘടനയുടെ Article 24 പ്രകാരം 14 വയസ്സിൽ താഴെയുള്ള കുട്ടികളെ അപകടകരമായ ജോലികളിൽ നിയോഗിക്കുന്നത് നിരോധിച്ചിരിക്കുന്നു.',
        prompt: 'കുട്ടികളുടെ അവകാശങ്ങൾ സംരക്ഷിക്കുന്നതിനായി രൂപീകരിച്ച യു.എൻ. കൺവെൻഷൻ (UNCRC) നിലവിൽ വന്ന വർഷം ഏത്?',
        answer: '1989 (പ്രാബല്യം 1990)',
        options: ['1989 (പ്രാബല്യം 1990)', '1975', '2001'],
        tipMl: 'ഇന്ത്യ 1992-ൽ UNCRC അംഗീകരിച്ചു.',
      ),
      PscFactItem(
        title: 'PYQ • മനുഷ്യാവകാശ മുദ്രാവാക്യം',
        factMl: 'UDHR-ൽ ആകെ 30 അനുച്ഛേദങ്ങളുണ്ട്; ഇതിന്റെ കരട് തയ്യാറാക്കുന്നതിൽ എലനോർ റൂസ്‌വെൽറ്റ് പ്രധാന പങ്കുവഹിച്ചു.',
        prompt: '"ചെറുത്തുനിൽപ്പ്" അഥവാ ഉപഭോക്തൃ തർക്കങ്ങളിൽ E-Daakhil പോർട്ടൽ എന്തുമായി ബന്ധപ്പെട്ടിരിക്കുന്നു?',
        answer: 'ഓൺലൈൻ ഉപഭോക്തൃ പരാതി സമർപ്പണം',
        options: [
          'ഓൺലൈൻ ഉപഭോക്തൃ പരാതി സമർപ്പണം',
          'ഓൺലൈൻ ആദായനികുതി',
          'ഭൂരേഖാ രജിസ്ട്രേഷൻ',
        ],
        tipMl: 'E-Daakhil (ഇ-ദാഖിൽ) വഴി ഉപഭോക്താക്കൾക്ക് ഓൺലൈനായി ഉപഭോക്തൃ കമ്മീഷനിൽ പരാതി നൽകാം.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • സന്ധി',
        factMl: '"മനുഷ്യൻ + അവകാശം" → മനുഷ്യാവകാശം (എങ്കിലും ‘ൻ’ ലോപിക്കുന്നതും ദീർഘവും ശ്രദ്ധിക്കുക).',
        prompt: '"സ്ത്രീധനം" എന്ന പദം വിഗ്രഹിച്ചെഴുതുക:',
        answer: 'സ്ത്രീക്ക് നൽകുന്ന ധനം',
        options: [
          'സ്ത്രീക്ക് നൽകുന്ന ധനം',
          'സ്ത്രീയും ധനവും',
          'സ്ത്രീയില്ലാത്ത ധനം',
        ],
        tipMl: 'മധ്യമപദലോപി തത്പുരുഷൻ.',
      ),
      PscFactItem(
        title: 'മലയാളം • അർത്ഥം',
        factMl: 'ഉപഭോക്താവ് = Consumer; പരാതിക്കാരൻ = Complainant; നഷ്ടപരിഹാരം = Compensation.',
        prompt: '"ബാലാവകാശം" എന്നതിലെ സന്ധി ഏത്?',
        answer: 'ദീർഘസന്ധി (ബാല + അവകാശം)',
        options: [
          'ദീർഘസന്ധി (ബാല + അവകാശം)',
          'ആദേശസന്ധി',
          'ദ്വിത്വസന്ധി',
        ],
        tipMl: 'അ + അ = ആ.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Idioms',
        factMl: '"Caveat emptor" = Let the buyer beware; "Redressal" = remedy or compensation for a wrong.',
        prompt: 'The consumer forum ensured speedy ___ of her complaint.',
        answer: 'redressal',
        options: ['redressal', 'refusal', 'rehearsal'],
        tipMl: 'Grievance redressal = പരാതി പരിഹാരം.',
      ),
      PscFactItem(
        title: 'English • Prepositions',
        factMl: 'File a complaint "against" someone / "with" an authority.',
        prompt: 'She lodged a formal complaint ___ the district consumer commission.',
        answer: 'with',
        options: ['with', 'from', 'by'],
        tipMl: 'Lodge a complaint with an authority, against a seller.',
      ),
    ],
    matchPairs: [
      PscMatchPair('NHRC രൂപീകരണം', '1993 ഒക്ടോബർ 12'),
      PscMatchPair('കേരള വനിതാ കമ്മീഷൻ', 'സുഗതകുമാരി (ആദ്യ അധ്യക്ഷ)'),
      PscMatchPair('ദേശീയ ഉപഭോക്തൃ ദിനം', 'ഡിസംബർ 24'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 55: High-Yield Maths Shortcuts — Pipes, Work, Profit/Loss & SI/CI
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day55 = _DayBundle(
    story: [
      PscFactItem(
        title: 'ലാഭവും നഷ്ടവും ഷോർട്ട്കട്ടുകൾ',
        factMl: 'ഒരു വസ്തു x% ലാഭത്തിലും മറ്റൊന്ന് x% നഷ്ടത്തിലും ഒരേ വില്പന വിലയ്ക്ക് (SP) വിറ്റാൽ, ആകെ ഇടപാടിൽ എപ്പോഴും (x² / 100)% നഷ്ടം സംഭവിക്കും.',
        prompt: 'രണ്ട് വാച്ചുകൾ ഓരോന്നും ₹1,980 വീതം വിറ്റപ്പോൾ ഒന്നിൽ 10% ലാഭവും മറ്റേതിൽ 10% നഷ്ടവുമുണ്ടായാൽ ആകെ ഫലം എന്ത്?',
        answer: '1% നഷ്ടം',
        options: ['1% നഷ്ടം', 'ലാഭവും നഷ്ടവുമില്ല', '1% ലാഭം'],
        tipMl: '10² / 100 = 100 / 100 = 1% നഷ്ടം (എല്ലായ്പ്പോഴും നഷ്ടം മാത്രം).',
      ),
      PscFactItem(
        title: 'പൈപ്പുകളും ടാങ്കുകളും (Pipes & Cisterns)',
        factMl: 'ഒരു പൈപ്പ് A മണിക്കൂറിൽ ടാങ്ക് നിറയ്ക്കുകയും മറ്റൊന്ന് B മണിക്കൂറിൽ ഒഴിക്കുകയും ചെയ്താൽ, രണ്ടും തുറന്നാൽ നിറയുന്ന സമയം = (A × B) / (B - A).',
        prompt: 'ഒരു പൈപ്പ് ടാങ്ക് 10 മണിക്കൂറിൽ നിറയ്ക്കുന്നു, ചോർച്ച കാരണം 15 മണിക്കൂറിൽ ടാങ്ക് നിറയുന്നുവെങ്കിൽ, നിറഞ്ഞ ടാങ്ക് ചോർച്ചയിലൂടെ ഒഴിയാൻ എത്ര മണിക്കൂർ വേണം?',
        answer: '30 മണിക്കൂർ',
        options: ['30 മണിക്കൂർ', '25 മണിക്കൂർ', '20 മണിക്കൂർ'],
        tipMl: '(10 × 15) / (15 - 10) = 150 / 5 = 30 മണിക്കൂർ.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'ജോലിയും ആളുകളും (Chain Rule: M1D1H1 = M2D2H2)',
        factMl: 'ആളുകളുടെ എണ്ണം × ദിവസം × മണിക്കൂർ / ജോലി = സ്ഥിരാങ്കം: (M1 × D1 × H1) / W1 = (M2 × D2 × H2) / W2.',
        prompt: '15 തൊഴിലാളികൾ ഒരു മതിൽ 12 ദിവസം കൊണ്ട് പണിയുമെങ്കിൽ, 20 തൊഴിലാളികൾക്ക് അതേ മതിൽ പണിയാൻ എത്ര ദിവസം വേണം?',
        answer: '9 ദിവസം',
        options: ['9 ദിവസം', '10 ദിവസം', '8 ദിവസം', '16 ദിവസം'],
        tipMl: '15 × 12 = 20 × D2 → D2 = 180 / 20 = 9 ദിവസം.',
      ),
      PscFactItem(
        title: 'സാധാരണ പലിശ ഇരട്ടിയാകുന്ന കണക്ക്',
        factMl: 'തുക n മടങ്ങാകാൻ: (n - 1) × 100 = R × T.',
        prompt: 'സാധാരണ പലിശ നിരക്കിൽ ഒരു തുക 8 വർഷം കൊണ്ട് ഇരട്ടിയാകുന്നുവെങ്കിൽ വാർഷിക പലിശ നിരക്ക് എത്ര?',
        answer: '12.5%',
        options: ['12.5%', '10%', '15%', '8%'],
        tipMl: '(2 - 1) × 100 / 8 = 100 / 8 = 12.5%.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'അടിസ്ഥാന സൂത്രവാക്യ പരിശോധന',
        factMl: 'വില്പന വില = വാങ്ങിയ വില × (100 + ലാഭം%)/100. a² - b² = (a + b)(a - b).',
        prompt: 'താഴെ പറയുന്നവയിൽ തെറ്റായ ഗണിത പ്രസ്താവന ഏത്?',
        answer: 'ഒരേ സംഖ്യയോട് 20% കൂട്ടി പിന്നീട് 20% കുറച്ചാൽ മാറ്റമില്ലാതെ തുടരും',
        options: [
          '1 മുതൽ 10 വരെയുള്ള സംഖ്യകളുടെ തുക 55 ആണ്',
          'ഒരേ സംഖ്യയോട് 20% കൂട്ടി പിന്നീട് 20% കുറച്ചാൽ മാറ്റമില്ലാതെ തുടരും',
          'ഏറ്റവും ചെറിയ അഭാജ്യ സംഖ്യ (Prime Number) 2 ആണ്',
        ],
        tipMl: '20% കൂട്ടി 20% കുറച്ചാൽ 100 → 120 → 96 (4% കുറവ് വരും).',
      ),
      PscFactItem(
        title: 'ചതുരശ്രവും ഘനവും',
        factMl: 'ഒരു സമചതുരത്തിന്റെ വശം ഇരട്ടിയാക്കിയാൽ വിസ്തീർണ്ണം 4 മടങ്ങാകും (300% വർദ്ധനവ്).',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: '1 ഒരു അഭാജ്യ സംഖ്യയാണ് (Prime number)',
        options: [
          'പൂജ്യത്തെ ഏത് സംഖ്യ കൊണ്ട് ഗുണിച്ചാലും പൂജ്യം ലഭിക്കും',
          '1 ഒരു അഭാജ്യ സംഖ്യയാണ് (Prime number)',
          'ഒരു ത്രികോണത്തിന്റെ ആന്തര കോണുകളുടെ തുക 180° ആണ്',
        ],
        tipMl: '1 അഭാജ്യമോ (Prime) ഭാജ്യമോ (Composite) അല്ല.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'വ്യാസവും വിസ്തീർണ്ണവും (Circle)',
        factMl: 'വൃത്തത്തിന്റെ വിസ്തീർണ്ണം = πr²; ചുറ്റളവ് = 2πr.',
        prompt: 'ഒരു വൃത്തത്തിന്റെ ആരം (Radius) 7 cm ആണെങ്കിൽ അതിന്റെ വിസ്തീർണ്ണം എത്ര (π = 22/7)?',
        answer: '154 cm²',
        options: ['154 cm²', '44 cm²', '308 cm²'],
        tipMl: '(22/7) × 7 × 7 = 22 × 7 = 154 cm².',
      ),
      PscFactItem(
        title: 'ബോട്ട് & ഒഴുക്ക് (Boats & Streams)',
        factMl: 'ഒഴുക്കിന് അനുകൂല വേഗത = u + v; എതിർദിശ വേഗത = u - v.',
        prompt: 'ഒഴുക്കിന് അനുകൂലമായി 16 km/h വേഗതയിലും എതിരായി 10 km/h വേഗതയിലും സഞ്ചരിക്കുന്ന ബോട്ടിന്റെ നിശ്ചല ജലത്തിലെ വേഗത എത്ര?',
        answer: '13 km/h',
        options: ['13 km/h', '3 km/h', '12 km/h'],
        tipMl: 'ബോട്ടിന്റെ വേഗത = (16 + 10) / 2 = 13 km/h; ഒഴുക്കിന്റെ വേഗത = (16 - 10) / 2 = 3 km/h.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • ക്ലോക്ക് കോൺ (Clock Angle)',
        factMl: 'മിനിറ്റ് സൂചിയും മണിക്കൂർ സൂചിയും തമ്മിലുള്ള കോൺ = |30H - 5.5M|.',
        prompt: 'ക്ലോക്കിൽ സമയം 4:20 ആകുമ്പോൾ മണിക്കൂർ സൂചിയും മിനിറ്റ് സൂചിയും തമ്മിലുള്ള കോൺ എത്ര ഡിഗ്രി?',
        answer: '10°',
        options: ['10°', '20°', '15°'],
        tipMl: '|30(4) - 5.5(20)| = |120 - 110| = 10°.',
      ),
      PscFactItem(
        title: 'PYQ • ലാഭ-വില്പന വില തന്ത്രം',
        factMl: '12 പേനയുടെ വാങ്ങിയ വില (CP) 10 പേനയുടെ വില്പന വിലയ്ക്ക് (SP) തുല്യമായാൽ ലാഭം = (12 - 10) / 10 × 100.',
        prompt: '15 പേനകളുടെ വാങ്ങിയ വില 12 പേനകളുടെ വില്പന വിലയ്ക്ക് തുല്യമാണെങ്കിൽ ലാഭശതമാനം എത്ര?',
        answer: '25%',
        options: ['25%', '20%', '30%'],
        tipMl: '(15 - 12) / 12 × 100 = (3 / 12) × 100 = 25%.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • സംഖ്യാനാമങ്ങൾ',
        factMl: 'ഇരുപത്, മുപ്പത്, നാൽപ്പത്, അമ്പത്, അറുപത്, എഴുപത്, എൺപത്, തൊണ്ണൂറ്, നൂറ്.',
        prompt: 'ശരിയായ അക്ഷരവിന്യാസമുള്ള സംഖ്യാനാമം ഏത്?',
        answer: 'തൊണ്ണൂറ്റൊൻപത്',
        options: ['തൊണ്ണൂറ്റൊൻപത്', 'തൊണ്ണൂറ്റിഒമ്പത്', 'തൊണ്ണൂറ്റൊമ്പത്'],
        tipMl: 'തൊണ്ണൂറ്റൊന്ന്, തൊണ്ണൂറ്റൊൻപത് എന്നിവ ശരിയായ പദരൂപങ്ങൾ.',
      ),
      PscFactItem(
        title: 'മലയാളം • പഴഞ്ചൊല്ല്',
        factMl: 'കണക്കും ജീവിതവും ബന്ധിപ്പിക്കുന്ന ചൊല്ലുകൾ മലയാളത്തിൽ ധാരാളമുണ്ട്.',
        prompt: '"അളവറ്റ" എന്ന പദം പിരിച്ചെഴുതുന്നത് എങ്ങനെ?',
        answer: 'അളവ് + അറ്റ',
        options: ['അളവ് + അറ്റ', 'അള + വറ്റ', 'അളവ + റ്റ'],
        tipMl: 'ഉകാരലോപം (ലോപസന്ധി): അളവ് + അറ്റ = അളവറ്റ.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Arithmetic Idioms',
        factMl: '"At sixes and sevens" = in a state of confusion; "Nine days’ wonder" = short-lived sensation.',
        prompt: 'When the new formula was introduced without explanation, the students were ___.',
        answer: 'at sixes and sevens',
        options: [
          'at sixes and sevens',
          'on all fours',
          'once in a blue moon',
        ],
        tipMl: 'At sixes and sevens = completely confused / disorganized.',
      ),
      PscFactItem(
        title: 'English • Determiners with Numbers',
        factMl: '"Dozen", "hundred", "thousand" do not take -s after a definite number (two dozen, five hundred).',
        prompt: 'Choose the correct sentence:',
        answer: 'She bought three dozen pens.',
        options: [
          'She bought three dozen pens.',
          'She bought three dozens pens.',
          'She bought three dozens of pens.',
        ],
        tipMl: 'Definite number + dozen (singular), indefinite: dozens of pens.',
      ),
    ],
    matchPairs: [
      PscMatchPair('ക്ലോക്ക് കോൺ സൂത്രവാക്യം', '|30H - 5.5M|'),
      PscMatchPair('ടാങ്ക് ചോർച്ച സമയം', 'AB / (B - A)'),
      PscMatchPair('വൃത്ത വിസ്തീർണ്ണം', 'πr²'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 56: Malayalam Grammar Mastery — സന്ധി, സമാസം, പര്യായം, വിപരീതം, വിഭക്തി
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day56 = _DayBundle(
    story: [
      PscFactItem(
        title: 'മലയാളം സന്ധി നിയമങ്ങൾ (4 പ്രധാന സന്ധികൾ)',
        factMl: 'കേരളപാണിനി (എ.ആർ. രാജരാജവർമ്മ) സന്ധികളെ ലോപം, ആഗമം, ദ്വിത്വം, ആദേശം എന്നിങ്ങനെ നാലായി തിരിച്ചു.',
        prompt: '"പൂന്തോട്ടം" (പൂ + തോട്ടം) എന്നതിൽ ‘ൻ’/‘ന്’ അധികമായി വന്നുചേർന്നതിനാൽ ഇത് ഏത് സന്ധിയാണ്?',
        answer: 'ആഗമസന്ധി',
        options: ['ആഗമസന്ധി', 'ആദേശസന്ധി', 'ലോപസന്ധി'],
        tipMl: 'തണ്ണീർ (തൺ + നീർ) = ദ്വിത്വം അല്ല, നഗരസഭ പോലെ ശ്രദ്ധിക്കുക; "മരം + ഇൽ = മരത്തിൽ" = ആഗമം (‘അത്ത്’ ഇടനില), "കണ്ടു (കാണ് + തു)" = ആദേശം.',
      ),
      PscFactItem(
        title: 'സമാസങ്ങളുടെ വർഗ്ഗീകരണം',
        factMl: '1. തത്പുരുഷൻ (ഉത്തരപദപ്രധാനം), 2. കർമ്മധാരയൻ (വിശേഷണ-വിശേഷ്യം), 3. ദ്വിഗു (സംഖ്യാ പൂർവ്വം), 4. ദ്വന്ദ്വൻ (ഉഭയപദപ്രധാനം), 5. ബഹുവ്രീഹി (അന്യപദപ്രധാനം), 6. അവ്യയീഭാവൻ (പൂർവ്വപദപ്രധാനം).',
        prompt: '"ത്രിലോകം", "നവരത്നം", "പഞ്ചഭൂതം" എന്നിവ ഏത് സമാസത്തിന് ഉദാഹരണങ്ങളാണ്?',
        answer: 'ദ്വിഗു സമാസം',
        options: ['ദ്വിഗു സമാസം', 'ദ്വന്ദ്വസമാസം', 'ബഹുവ്രീഹി'],
        tipMl: 'ആദ്യ പദം ഒരു സംഖ്യയെ സൂചിപ്പിക്കുന്നതാണെങ്കിൽ അത് ദ്വിഗു സമാസമാണ്.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'ബഹുവ്രീഹി & കർമ്മധാരയൻ',
        factMl: 'രണ്ട് പദങ്ങൾ ചേർന്ന് മറ്റൊരാളെ സൂചിപ്പിക്കുന്നത് ബഹുവ്രീഹി (ഉദാ: പീതാംബരൻ = മഞ്ഞ വസ്ത്രം ധരിച്ചവൻ = കൃഷ്ണൻ).',
        prompt: '"നീലകണ്ഠൻ" (നീലയായ കണ്ഠത്തോടു കൂടിയവൻ - ശിവൻ) എന്നത് ഏത് സമാസമാണ്?',
        answer: 'ബഹുവ്രീഹി',
        options: ['ബഹുവ്രീഹി', 'കർമ്മധാരയൻ', 'തത്പുരുഷൻ', 'അവ്യയീഭാവൻ'],
        tipMl: '"നീലോൽപലം" (നീലയായ ഉത്പലം) കർമ്മധാരയനും "നീലകണ്ഠൻ" (ശിവൻ) ബഹുവ്രീഹിയുമാണ്.',
      ),
      PscFactItem(
        title: 'വിഭക്തികളും പ്രത്യയങ്ങളും',
        factMl: 'കേരളപാണിനീയം പ്രകാരം 7 വിഭക്തികൾ: നിർദ്ദേശിക, പ്രതിഗ്രാഹിക (എ), സംയോജിക (ഓട്), ഉദ്ദേശിക (ക്ക്/ന്), പ്രയോജിക (ആൽ), സംബന്ധിക (ഉടെ/ന്റെ), ആധാരിക (ഇൽ/കൽ).',
        prompt: '"അവനിൽ" എന്ന പദത്തിലെ വിഭക്തി ഏത്?',
        answer: 'ആധാരിക (Locative)',
        options: [
          'ആധാരിക (Locative)',
          'സംബന്ധിക',
          'പ്രതിഗ്രാഹിക',
          'സംയോജിക',
        ],
        tipMl: '"ഇൽ", "കൽ" എന്നീ പ്രത്യയങ്ങൾ ആധാരിക വിഭക്തിയാണ്.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'സന്ധി തിരിച്ചറിയൽ',
        factMl: 'വന്നവൻ (വന് + അവൻ) → ആഗമസന്ധി; കണ്ട് (കാണ് + തു) → ആദേശസന്ധി; പൊയ്ക്കളഞ്ഞു (പോയി + കളഞ്ഞു) → ലോപസന്ധി.',
        prompt: 'തെറ്റായ ജോഡി കണ്ടെത്തുക:',
        answer: 'തിരുവോണം — ലോപസന്ധി',
        options: [
          'നല്ല + ആന = നല്ലാന — ലോപസന്ധി',
          'തിരുവോണം — ലോപസന്ധി',
          'താമര + കുളം = താമരക്കുളം — ദ്വിത്വസന്ധി',
        ],
        tipMl: 'തിരു + ഓണം = തിരുവോണം എന്നതിൽ "വ്" പുതുതായി വന്നതിനാൽ ആഗമസന്ധിയാണ്.',
      ),
      PscFactItem(
        title: 'പര്യായവും വിപരീതവും',
        factMl: 'കണ്ണീർ = അശ്രു, ബാഷ്പം. പക്ഷി = ഖഗം, വിഹഗം, പതംഗം, ദ്വിജം.',
        prompt: 'തെറ്റായ വിപരീത ജോഡി ഏത്?',
        answer: 'നിത്യൻ × നിത്യ',
        options: [
          'ആദി × അന്തം',
          'നിത്യൻ × നിത്യ',
          'ഉദയം × അസ്തമയം',
        ],
        tipMl: 'നിത്യൻ × നിത്യ എന്നത് ലിംഗഭേദമാണ്; നിത്യം എന്നതിന്റെ വിപരീതം അനിത്യം.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'മലയാളം അക്ഷരങ്ങളുടെ എണ്ണവും ശ്രേണിയും',
        factMl: 'വേഗത്തിലുള്ള പാറ്റേൺ വിശകലനം PSC റീസണിംഗിൽ ചോദിക്കാറുണ്ട്.',
        prompt: 'ശ്രേണിയിലെ അടുത്ത സംഖ്യ ഏത്: 2, 6, 12, 20, 30, ___',
        answer: '42',
        options: ['42', '40', '44'],
        tipMl: 'വ്യത്യാസം: +4, +6, +8, +10, +12 → 30 + 12 = 42 (അല്ലെങ്കിൽ 6 × 7 = 42).',
      ),
      PscFactItem(
        title: 'ശതമാന കണക്ക്',
        factMl: 'ഭാഗം കാണാൻ ആകെ എണ്ണത്തെ ശതമാനം കൊണ്ട് ഗുണിച്ച് 100 കൊണ്ട് ഹരിക്കുക.',
        prompt: 'ഒരു മലയാളം പരീക്ഷയിലെ 80 ചോദ്യങ്ങളിൽ 75% ചോദ്യങ്ങൾ ശരിയാക്കിയാൽ ആകെ ശരിയായ ചോദ്യങ്ങൾ എത്ര?',
        answer: '60',
        options: ['60', '65', '55'],
        tipMl: '80 × (75 / 100) = 60.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • ഭാഷാശാസ്ത്ര ഗ്രന്ഥങ്ങൾ',
        factMl: 'കേരളപാണിനീയം (1896), ഭാഷാഭൂഷണം, വൃത്തമഞ്ജരി എന്നിവ രചിച്ചത് എ.ആർ. രാജരാജവർമ്മയാണ്.',
        prompt: '"ലീലാതിലകം" (14-ാം നൂറ്റാണ്ട്) ഏത് ഭാഷയുമായി ബന്ധപ്പെട്ട വ്യാകരണ ഗ്രന്ഥമാണ്?',
        answer: 'മണിപ്രവാളം',
        options: ['മണിപ്രവാളം', 'പച്ചമലയാളം', 'സംസ്കൃതം'],
        tipMl: 'സംസ്കൃതവും മലയാളവും ചേർന്ന മണിപ്രവാളത്തിന്റെ ലക്ഷണഗ്രന്ഥമാണ് ലീലാതിലകം (എഴുതിയത് അജ്ഞാത കർത്താവ്, സംസ്കൃതത്തിൽ).',
      ),
      PscFactItem(
        title: 'PYQ • പിരിച്ചെഴുതൽ',
        factMl: 'സന്ധിയുണ്ടാകുമ്പോൾ അർത്ഥവത്തായ രണ്ട് പദങ്ങളായി വേണം പിരിച്ചെഴുതാൻ.',
        prompt: '"യഥേഷ്ടം" എന്ന പദം പിരിച്ചെഴുതുന്നത് എങ്ങനെ?',
        answer: 'യഥാ + ഇഷ്ടം',
        options: ['യഥാ + ഇഷ്ടം', 'യഥ + എഷ്ടം', 'യഥേ + ഇഷ്ടം'],
        tipMl: 'ഗുണസന്ധി (ആ + ഇ = ഏ).',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • ചൊല്ലും അർത്ഥവും',
        factMl: 'അക്ഷരശുദ്ധിയും ശൈലികളും പരീക്ഷയിൽ നിർണ്ണായകമാണ്.',
        prompt: '"ഉലക്കമേൽ കിടക്കുക" / "അരമന രഹസ്യം അങ്ങാടിപ്പാട്ട്" എന്ന ശൈലിയുടെ അർത്ഥം?',
        answer: 'രഹസ്യം പരസ്യമാകുക',
        options: [
          'രഹസ്യം പരസ്യമാകുക',
          'രഹസ്യം സൂക്ഷിക്കുക',
          'ശബ്ദമുണ്ടാക്കുക',
        ],
        tipMl: 'കൊട്ടാരത്തിനുള്ളിലെ രഹസ്യം അങ്ങാടിയിൽ പാട്ടാകുക = എല്ലാവരും അറിയുക.',
      ),
      PscFactItem(
        title: 'മലയാളം • പര്യായം',
        factMl: 'തീ = അഗ്നി, അനലൻ, വഹ്നി, പാവകൻ, കൃശാനു.',
        prompt: '"വെള്ളം" എന്ന അർത്ഥം വരാത്ത പദം ഏത്?',
        answer: 'അനലൻ',
        options: ['അനലൻ', 'സലിലം', 'ഉദകം'],
        tipMl: 'അനലൻ = തീ; അനിലൻ = കാറ്റ്; സലിലം, ഉദകം, വൻ/അംബു = വെള്ളം.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Synonyms & Antonyms',
        factMl: '"Verbose" = using too many words; "Concise" = brief and clear.',
        prompt: 'Choose the antonym of "Concise":',
        answer: 'Wordy',
        options: ['Wordy', 'Brief', 'Terse'],
        tipMl: 'Terse and Brief are synonyms of Concise; Wordy/Verbose is the antonym.',
      ),
      PscFactItem(
        title: 'English • Grammar Terms',
        factMl: 'Prefix = added at the beginning (un-happy); Suffix = added at the end (happy-ness).',
        prompt: 'Which word contains both a prefix and a suffix?',
        answer: 'Unbelievable',
        options: ['Unbelievable', 'Belief', 'Careless'],
        tipMl: 'Un- (prefix) + believe + -able (suffix) = Unbelievable.',
      ),
    ],
    matchPairs: [
      PscMatchPair('ദ്വിഗു സമാസം', 'നവരത്നം'),
      PscMatchPair('ബഹുവ്രീഹി', 'നീലകണ്ഠൻ'),
      PscMatchPair('ആധാരിക വിഭക്തി', 'ഇൽ / കൽ'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 57: English Grammar Mastery — Idioms, Prepositions & Active-Passive
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day57 = _DayBundle(
    story: [
      PscFactItem(
        title: 'Active & Passive Voice Rules',
        factMl: 'Passive Voice എപ്പോഴും "be + V3" രൂപത്തിലായിരിക്കും. Continuous tense ആണെങ്കിൽ "being + V3", Perfect tense ആണെങ്കിൽ "been + V3" ഉപയോഗിക്കുക.',
        prompt: 'Convert to Passive: "Someone is repairing the bridge."',
        answer: 'The bridge is being repaired.',
        options: [
          'The bridge is being repaired.',
          'The bridge is repaired.',
          'The bridge has been repaired.',
        ],
        tipMl: 'Present continuous "is repairing" → "is being repaired" (agent "by someone" is omitted).',
      ),
      PscFactItem(
        title: 'Fixed Prepositions (PSC Repeaters)',
        factMl: 'Accused "of", Acquitted "of", Afraid "of", Senior/Junior/Prefer "to", Fond "of", Abide "by", Congratulate "on".',
        prompt: 'He prefers classical music ___ pop music.',
        answer: 'to',
        options: ['to', 'than', 'over'],
        tipMl: 'Prefer, Senior, Junior, Superior, Inferior always take "to" (never "than").',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'High-Yield Idioms & Phrases',
        factMl: '"Spill the beans" = reveal a secret; "Burn the midnight oil" = study/work late at night; "Once in a blue moon" = very rarely.',
        prompt: 'What does the idiom "Hit the nail on the head" mean?',
        answer: 'Say or do something exactly right',
        options: [
          'Say or do something exactly right',
          'Get injured while working',
          'Postpone a decision',
          'Start an argument',
        ],
        tipMl: 'Hit the nail on the head = കൃത്യമായ കാര്യം പറയുക/ചെയ്യുക.',
      ),
      PscFactItem(
        title: 'Phrasal Verbs in PSC',
        factMl: '"Put out" = extinguish fire; "Put off" = postpone; "Put up with" = tolerate; "Look into" = investigate.',
        prompt: 'I cannot ___ his rude behaviour any longer.',
        answer: 'put up with',
        options: ['put up with', 'put out', 'put off', 'put down'],
        tipMl: 'Put up with = സഹിക്കുക (tolerate).',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'Spot the Grammatical Error',
        factMl: 'Scarcely/Hardly...when; No sooner...than; Though/Although...yet (never "but").',
        prompt: 'Choose the grammatically CORRECT sentence:',
        answer: 'No sooner had the bell rung than the students ran out.',
        options: [
          'No sooner had the bell rung than the students ran out.',
          'No sooner had the bell rung when the students ran out.',
          'Hardly had he reached the station than the train left.',
        ],
        tipMl: 'No sooner takes "than"; Hardly/Scarcely takes "when".',
      ),
      PscFactItem(
        title: 'Conditionals & Tenses',
        factMl: 'Type 3 Conditional (unfulfilled past): If + had + V3, would have + V3.',
        prompt: 'Identify the INCORRECT sentence:',
        answer: 'If he studied hard, he would have passed.',
        options: [
          'If he had studied hard, he would have passed.',
          'If he studied hard, he would have passed.',
          'If he studies hard, he will pass.',
        ],
        tipMl: 'With "would have passed", the if-clause must be past perfect ("had studied").',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'അക്ഷര-സംഖ്യാ കോഡിംഗ് (Coding-Decoding)',
        factMl: 'A=1, B=2, ..., Z=26 എന്ന ക്രമം ഉപയോഗിക്കുക.',
        prompt: 'CAT = 24 (3+1+20) ആയാൽ, DOG എന്നതിന്റെ വില എത്ര?',
        answer: '26',
        options: ['26', '28', '24'],
        tipMl: 'D(4) + O(15) + G(7) = 26.',
      ),
      PscFactItem(
        title: 'ശരാശരി വേഗത',
        factMl: 'ശരാശരി വേഗത = ആകെ ദൂരം / ആകെ സമയം.',
        prompt: 'ഒരു വ്യക്തി ആദ്യ 120 km 2 മണിക്കൂറിലും അടുത്ത 180 km 3 മണിക്കൂറിലും സഞ്ചരിച്ചാൽ ശരാശരി വേഗത എത്ര?',
        answer: '60 km/h',
        options: ['60 km/h', '55 km/h', '65 km/h'],
        tipMl: 'ആകെ ദൂരം = 300 km; ആകെ സമയം = 5 hr; വേഗത = 300/5 = 60 km/h.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • Question Tag Traps',
        factMl: '"I am" → "aren’t I?"; "Let’s" → "shall we?"; "Everyone/Everybody" → plural pronoun "they".',
        prompt: 'Complete with the right question tag: "Everyone attended the seminar, ___?"',
        answer: 'didn’t they',
        options: ['didn’t they', 'didn’t he', 'wasn’t it'],
        tipMl: 'Everyone/Someone takes "they" in the question tag.',
      ),
      PscFactItem(
        title: 'PYQ • Passive Voice (Who)',
        factMl: '"Who" changes to "By whom" in passive voice.',
        prompt: 'Passive voice of "Who wrote this poem?"',
        answer: 'By whom was this poem written?',
        options: [
          'By whom was this poem written?',
          'By who was this poem written?',
          'Whom was this poem written by?',
        ],
        tipMl: 'Standard formal PSC answer: "By whom was + object + V3?".',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • വിവർത്തന ശൈലി',
        factMl: '"Strike while the iron is hot" = അവസരം പാഴാക്കാതിരിക്കുക / പനിച്ചൂടിൽ അടിക്കുക.',
        prompt: '"Make hay while the sun shines" എന്നതിനോട് അർത്ഥത്തിൽ സാമ്യമുള്ള മലയാള ശൈലി?',
        answer: 'അവസരത്തിനൊത്ത് പ്രവർത്തിക്കുക',
        options: [
          'അവസരത്തിനൊത്ത് പ്രവർത്തിക്കുക',
          'വെയിലത്ത് ഉറങ്ങുക',
          'മടിപിടിച്ചിരിക്കുക',
        ],
        tipMl: 'അനുകൂല സാഹചര്യം പ്രയോജനപ്പെടുത്തുക.',
      ),
      PscFactItem(
        title: 'മലയാളം • ശരിയായ പ്രയോഗം',
        factMl: 'വാക്യത്തിൽ കർത്താവും ക്രിയയും തമ്മിലുള്ള പൊരുത്തം ശ്രദ്ധിക്കുക.',
        prompt: 'ശരിയായ വാക്യം തിരഞ്ഞെടുക്കുക:',
        answer: 'ഞാൻ ഇന്നലെ വീട്ടിൽ പോയി.',
        options: [
          'ഞാൻ ഇന്നലെ വീട്ടിൽ പോയി.',
          'ഞാൻ ഇന്നലെ വീട്ടിൽ പോകുന്നു.',
          'ഞാൻ നാളെ വീട്ടിൽ പോയി.',
        ],
        tipMl: 'ഇന്നലെ (ഭൂതകാലം) → പോയി (ഭൂതകാല ക്രിയ).',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Foreign Phrases',
        factMl: '"Bona fide" = genuine/in good faith; "Ad hoc" = for a specific purpose; "Status quo" = existing state.',
        prompt: 'The committee was formed on an ___ basis to handle the emergency.',
        answer: 'ad hoc',
        options: ['ad hoc', 'alma mater', 'ex officio'],
        tipMl: 'Ad hoc = താൽക്കാലികമായി ഒരു പ്രത്യേക ആവശ്യത്തിനായി.',
      ),
      PscFactItem(
        title: 'English • Spelling Test',
        factMl: 'Notice double letters in "Accommodation", "Committee", "Embarrass", "Lieutenant".',
        prompt: 'Choose the correctly spelt word:',
        answer: 'Accommodation',
        options: ['Accommodation', 'Acommodation', 'Accomodation'],
        tipMl: 'Two c’s and two m’s: A-cc-o-mm-o-dation.',
      ),
    ],
    matchPairs: [
      PscMatchPair('Prefer / Senior', 'Preposition "to"'),
      PscMatchPair('No sooner', 'Conjunction "than"'),
      PscMatchPair('Burn the midnight oil', 'രാത്രി വൈകി പഠിക്കുക'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 58: Defence Forces, Paramilitary, Missiles (IGMDP) & Nuclear Plants
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day58 = _DayBundle(
    story: [
      PscFactItem(
        title: 'ഇന്ത്യൻ സായുധ സേനകളും ദിനങ്ങളും',
        factMl: 'സായുധ സേനകളുടെ പരമോന്നത കമാൻഡർ രാഷ്ട്രപതിയാണ്. കരസേനാ ദിനം: ജനുവരി 15; വ്യോമസേനാ ദിനം: ഒക്ടോബർ 8; നാവികസേനാ ദിനം: ഡിസംബർ 4.',
        prompt: 'ഇന്ത്യയുടെ ആദ്യ സംയുക്ത സൈനിക മേധാവി (Chief of Defence Staff - CDS) ആരായിരുന്നു?',
        answer: 'ജനറൽ ബിപിൻ റാവത്ത്',
        options: [
          'ജനറൽ ബിപിൻ റാവത്ത്',
          'ജനറൽ അനിൽ ചൗഹാൻ',
          'ഫീൽഡ് മാർഷൽ സാം മനേക്‌ഷാ',
        ],
        tipMl: 'സാം മനേക്‌ഷാ, കെ.എം. കരിയപ്പ എന്നിവരാണ് ഇന്ത്യയിലെ രണ്ട് ഫീൽഡ് മാർഷൽമാർ.',
      ),
      PscFactItem(
        title: 'മിസൈൽ പദ്ധതിയും IGMDP-യും',
        factMl: 'ഡോ. എ.പി.ജെ. അബ്ദുൽ കലാമിന്റെ ("മിസൈൽ മാൻ") നേതൃത്വത്തിൽ 1983-ൽ ആരംഭിച്ച IGMDP-യിൽ പൃഥ്വി, അഗ്നി, തൃശൂൽ, ആകാശ്, നാഗ് (PATNA) എന്നീ 5 മിസൈലുകൾ വികസിപ്പിച്ചു.',
        prompt: 'ഇന്ത്യയും റഷ്യയും സംയുക്തമായി വികസിപ്പിച്ച സൂപ്പർസോണിക് ക്രൂയിസ് മിസൈൽ ഏത്?',
        answer: 'ബ്രഹ്മോസ് (BrahMos)',
        options: ['ബ്രഹ്മോസ് (BrahMos)', 'നിർഭയ്', 'അസ്ത്ര'],
        tipMl: 'ബ്രഹ്മപുത്ര (ഇന്ത്യ) + മോസ്ക്വ (റഷ്യ) എന്നീ നദികളുടെ പേരിൽ നിന്നാണ് ബ്രഹ്മോസ് എന്ന പേര് വന്നത്.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'ഇന്ത്യയിലെ ആണവോർജ്ജ നിലയങ്ങൾ',
        factMl: 'ഇന്ത്യയിലെ ആദ്യ ആണവോർജ്ജ നിലയം താരാപൂർ (മഹാരാഷ്ട്ര, 1969) ആണ്. ഇന്ത്യൻ ആണവ പദ്ധതിയുടെ പിതാവ് ഡോ. ഹോമി ജെ. ഭാഭ.',
        prompt: 'തമിഴ്നാട്ടിലെ കൂടംകുളം ആണവോർജ്ജ നിലയം ഏത് രാജ്യത്തിന്റെ സഹായത്തോടെയാണ് നിർമ്മിച്ചത്?',
        answer: 'റഷ്യ',
        options: ['റഷ്യ', 'ഫ്രാൻസ്', 'അമേരിക്ക', 'കാനഡ'],
        tipMl: 'താരാപൂർ (USA സഹായം), റാവത്ഭട്ട (രാജസ്ഥാൻ - കാനഡ), കൽപ്പാക്കം & കൂടംകുളം (തമിഴ്നാട്), കൈഗ (കർണ്ണാടക), കക്രപ്പാർ (ഗുജറാത്ത്), നറോറ (UP).',
      ),
      PscFactItem(
        title: 'അർദ്ധസൈനിക വിഭാഗങ്ങൾ (CAPF)',
        factMl: '1835-ൽ സ്ഥാപിതമായ അസം റൈഫിൾസ് ആണ് ഇന്ത്യയിലെ ഏറ്റവും പഴക്കമുള്ള അർദ്ധസൈനിക വിഭാഗം ("Friends of the Hill People").',
        prompt: 'ഇന്ത്യ-പാകിസ്ഥാൻ, ഇന്ത്യ-ബംഗ്ലാദേശ് അതിർത്തികൾ സംരക്ഷിക്കുന്ന സേന ഏത്?',
        answer: 'BSF (Border Security Force)',
        options: [
          'BSF (Border Security Force)',
          'ITBP',
          'SSB',
          'CISF',
        ],
        tipMl: 'ITBP = ഇന്ത്യ-ചൈന അതിർത്തി; SSB = നേപ്പാൾ-ഭൂട്ടാൻ അതിർത്തി; CISF = വ്യവസായ/വിമാനത്താവള സുരക്ഷ.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'പ്രതിരോധ സ്ഥാപനങ്ങളും പരിശീലന കേന്ദ്രങ്ങളും',
        factMl: 'കേരളത്തിലെ ഏഴിമല (കണ്ണൂർ) ഇന്ത്യൻ നേവൽ അക്കാദമിയുടെ ആസ്ഥാനമാണ്. നാഷണൽ ഡിഫൻസ് അക്കാദമി (NDA) ഖഡക്‌വാസല (പൂനെ) ആണ്.',
        prompt: 'തെറ്റായ ജോഡി ഏത്?',
        answer: 'അഗ്നി — ആന്റി ടാങ്ക് മിസൈൽ',
        options: [
          'പൃഥ്വി — സർഫസ്-ടു-സർഫസ് മിസൈൽ',
          'അഗ്നി — ആന്റി ടാങ്ക് മിസൈൽ',
          'ആകാശ് — സർഫസ്-ടു-എയർ മിസൈൽ',
        ],
        tipMl: 'നാഗ് (Nag) ആണ് ആന്റി ടാങ്ക് ഗൈഡഡ് മിസൈൽ ("Fire and Forget"); അഗ്നി ബാലിസ്റ്റിക് മിസൈലാണ്.',
      ),
      PscFactItem(
        title: 'ആണവ പരീക്ഷണങ്ങൾ',
        factMl: 'ഇന്ത്യയുടെ ആദ്യ ആണവ പരീക്ഷണം 1974 മെയ് 18-ന് പൊഖ്‌റാനിൽ ("Smiling Buddha") നടന്നു; രണ്ടാമത്തേത് 1998 മെയ് 11, 13 തീയതികളിൽ ("Operation Shakti").',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: 'ഇന്ത്യയിലെ ആദ്യ ആണവ റിയാക്ടർ സൈറസ് (CIRUS) ആയിരുന്നു',
        options: [
          'ഇന്ത്യയിലെ ആദ്യ ആണവ റിയാക്ടർ സൈറസ് (CIRUS) ആയിരുന്നു',
          'മെയ് 11 ദേശീയ സാങ്കേതിക ദിനമായി ആചരിക്കുന്നു',
          'BARC (ഭാഭാ അറ്റോമിക് റിസർച്ച് സെന്റർ) ട്രോംബെയിൽ (മുംബൈ) സ്ഥിതി ചെയ്യുന്നു',
        ],
        tipMl: 'ഇന്ത്യയിലെ (ഏഷ്യയിലെയും) ആദ്യ ആണവ റിയാക്ടർ "അപ്സര" (Apsara - 1956) ആണ്.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'വേഗതയും ശബ്ദവേഗതയും (Mach Number)',
        factMl: '1 Mach ≈ 340 m/s (ഏകദേശം ശബ്ദത്തിന്റെ വേഗത).',
        prompt: 'ബ്രഹ്മോസ് മിസൈലിന്റെ വേഗത ഏകദേശം 3 Mach ആണെങ്കിൽ, സെക്കൻഡിൽ അത് എത്ര മീറ്റർ സഞ്ചരിക്കും (1 Mach = 340 m/s)?',
        answer: '1020 m/s',
        options: ['1020 m/s', '680 m/s', '1360 m/s'],
        tipMl: '3 × 340 = 1020 m/s.',
      ),
      PscFactItem(
        title: 'സൈനിക ക്യാമ്പിലെ ഭക്ഷണ കണക്ക്',
        factMl: 'ആളുകളുടെ എണ്ണം × ദിവസം = സ്ഥിരാങ്കം.',
        prompt: '200 സൈനികർക്ക് 30 ദിവസത്തേക്കുള്ള ഭക്ഷണം കരുതിയിട്ടുണ്ട്. 50 സൈനികർ കൂടി വന്നാൽ ആ ഭക്ഷണം എത്ര ദിവസം തികയും?',
        answer: '24 ദിവസം',
        options: ['24 ദിവസം', '25 ദിവസം', '20 ദിവസം'],
        tipMl: '200 × 30 = 250 × D → D = 6000 / 250 = 24 ദിവസം.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • യുദ്ധക്കപ്പലുകളും അന്തർവാഹിനികളും',
        factMl: 'ഇന്ത്യ തദ്ദേശീയമായി നിർമ്മിച്ച ആദ്യ വിമാനവാഹിനി കപ്പലാണ് INS വിക്രാന്ത് (കൊച്ചിൻ ഷിപ്പ്‌യാർഡിൽ നിർമ്മിച്ചത്, 2022-ൽ കമ്മീഷൻ ചെയ്തു).',
        prompt: 'ഇന്ത്യയുടെ ആദ്യ ആണവ അന്തർവാഹിനി (Nuclear-powered Submarine) ഏത്?',
        answer: 'INS അരിഹന്ത്',
        options: ['INS അരിഹന്ത്', 'INS കൽവാരി', 'INS വിക്രമാദിത്യ'],
        tipMl: 'INS ചക്ര വാടകയ്‌ക്കെടുത്തതായിരുന്നു; സ്വന്തമായി നിർമ്മിച്ച ആദ്യ ആണവ അന്തർവാഹിനി INS അരിഹന്ത്.',
      ),
      PscFactItem(
        title: 'PYQ • DRDO സ്ഥാപനം',
        factMl: 'പ്രതിരോധ ഗവേഷണ വികസന സംഘടനയായ DRDO 1958-ൽ സ്ഥാപിതമായി (ആസ്ഥാനം: ന്യൂഡൽഹി; ആപ്തവാക്യം: ബലസ്യ മൂലം വിജ്ഞാനം).',
        prompt: 'ഇന്ത്യയുടെ "മിസൈൽ വനിത" (Missile Woman of India) എന്നറിയപ്പെടുന്ന ശാസ്ത്രജ്ഞ ആര്?',
        answer: 'ടെസ്സി തോമസ്',
        options: ['ടെസ്സി തോമസ്', 'ഋതു കരിദാൽ', 'നന്ദിനി ഹരിനാഥ്'],
        tipMl: 'ആലപ്പുഴ സ്വദേശിയായ ടെസ്സി തോമസ് അഗ്നി-IV, അഗ്നി-V മിസൈലുകളുടെ പ്രോജക്ട് ഡയറക്ടറായിരുന്നു.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • പര്യായം',
        factMl: 'സേന = പട, അരങ്ങ്, പട്ടാളം, ചമു, അനീകിനി. ആയുധം = ശസ്ത്രം, അസ്ത്രം.',
        prompt: '"കപ്പൽ" എന്ന അർത്ഥം വരുന്ന പദമല്ലാത്തത് ഏത്?',
        answer: 'തരണി (അർത്ഥം തോണി/സൂര്യൻ — തിരഞ്ഞെടുക്കുമ്പോൾ സൂക്ഷിക്കുക)',
        options: [
          'തരണി (അർത്ഥം തോണി/സൂര്യൻ — തിരഞ്ഞെടുക്കുമ്പോൾ സൂക്ഷിക്കുക)',
          'ജലയാനം',
          'പോതം',
        ],
        tipMl: 'പോതം, ജലയാനം, കപ്പൽ എന്നിവ വലിയ കപ്പലിനെ സൂചിപ്പിക്കുന്നു; തരണി = ചെറിയ തോണി/സൂര്യൻ.',
      ),
      PscFactItem(
        title: 'മലയാളം • സമാസം',
        factMl: 'വിമാനങ്ങളെ വഹിക്കുന്നത് = വിമാനവാഹിനി.',
        prompt: '"സായുധസേന" എന്ന പദത്തിലെ ആദ്യപദമായ "സായുധം" (സ + ആയുധം) എന്തിനെ സൂചിപ്പിക്കുന്നു?',
        answer: 'ആയുധത്തോടു കൂടിയത്',
        options: [
          'ആയുധത്തോടു കൂടിയത്',
          'ആയുധമില്ലാത്തത്',
          'ആയുധത്തിന്റെ പേര്',
        ],
        tipMl: 'ബഹുവ്രീഹി / സഹാർത്ഥക തത്പുരുഷൻ (ആയുധത്തോടുകൂടിയവൻ/കൂടിയത്).',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Military & Defence Idioms',
        factMl: '"Close ranks" = unite to defend against a threat; "To stand one’s ground" = refuse to retreat.',
        prompt: 'Despite heavy pressure, the commander decided to ___.',
        answer: 'stand his ground',
        options: [
          'stand his ground',
          'throw in the towel',
          'wave the white flag',
        ],
        tipMl: 'Throw in the towel / Wave white flag = surrender; Stand one’s ground = hold firm.',
      ),
      PscFactItem(
        title: 'English • Prepositions',
        factMl: 'Defend "against" an attack; Protect "from" danger.',
        prompt: 'The radar system protects the airspace ___ enemy missiles.',
        answer: 'from',
        options: ['from', 'of', 'at'],
        tipMl: 'Protect X from Y.',
      ),
    ],
    matchPairs: [
      PscMatchPair('INS വിക്രാന്ത്', 'കൊച്ചിൻ ഷിപ്പ്‌യാർഡ്'),
      PscMatchPair('മിസൈൽ വനിത', 'ടെസ്സി തോമസ്'),
      PscMatchPair('ഏഴിമല', 'ഇന്ത്യൻ നേവൽ അക്കാദമി'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 59: Books, Authors, Classical Languages & Cultural Institutions
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day59 = _DayBundle(
    story: [
      PscFactItem(
        title: 'ക്ലാസിക്കൽ ഭാഷാ പദവിയും മലയാളവും',
        factMl: 'ഇന്ത്യയിൽ ക്ലാസിക്കൽ ഭാഷാ പദവി ലഭിച്ച ആദ്യ ഭാഷ തമിഴ് (2004) ആണ്. മലയാളത്തിന് 2013 മെയ് 23-ന് ക്ലാസിക്കൽ ഭാഷാ പദവി ലഭിച്ചു.',
        prompt: '2024 ഒക്ടോബറിൽ കേന്ദ്ര സർക്കാർ 5 ഭാഷകൾക്ക് കൂടി ക്ലാസിക്കൽ പദവി നൽകിയതോടെ ഇന്ത്യയിലെ ആകെ ക്ലാസിക്കൽ ഭാഷകളുടെ എണ്ണം എത്രയായി?',
        answer: '11 ഭാഷകൾ',
        options: ['11 ഭാഷകൾ', '6 ഭാഷകൾ', '8 ഭാഷകൾ'],
        tipMl: 'പഴയ 6 ഭാഷകൾ (തമിഴ്, സംസ്കൃതം, കന്നഡ, തെലുങ്ക്, മലയാളം, ഒഡിയ) + പുതിയ 5 (മറാത്തി, പാലി, പ്രാകൃത്, അസമീസ്, ബംഗാളി) = 11.',
      ),
      PscFactItem(
        title: 'ഇന്ത്യൻ ചരിത്രത്തിലെ പ്രശസ്ത പുസ്തകങ്ങൾ',
        factMl: '"വിംഗ്സ് ഓഫ് ഫയർ" (അബ്ദുൽ കലാം), "ഡിസ്കവറി ഓഫ് ഇന്ത്യ" (നെഹ്‌റു), "മൈ എക്സ്പിരിമെന്റ്സ് വിത്ത് ട്രൂത്ത്" (ഗാന്ധിജി), "പോവർട്ടി ആൻഡ് അൺ-ബ്രിട്ടീഷ് റൂൾ ഇൻ ഇന്ത്യ" (ദാദാഭായ് നവറോജി).',
        prompt: '"ഗീതാഞ്ജലി" എന്ന കൃതിക്ക് 1913-ൽ സാഹിത്യത്തിനുള്ള നോബൽ സമ്മാനം നേടിയ ഇന്ത്യക്കാരൻ ആര്?',
        answer: 'രവീന്ദ്രനാഥ ടാഗോർ',
        options: [
          'രവീന്ദ്രനാഥ ടാഗോർ',
          'ബങ്കിം ചന്ദ്ര ചാറ്റർജി',
          'ശരത് ചന്ദ്ര ചാറ്റർജി',
        ],
        tipMl: 'നോബൽ സമ്മാനം നേടിയ ആദ്യ ഏഷ്യക്കാരനും ടാഗോർ ആണ്.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'ദേശീയ-സംസ്ഥാന സാംസ്കാരിക സ്ഥാപനങ്ങൾ',
        factMl: 'കേരള സാഹിത്യ അക്കാദമി (1956), കേരള സംഗീത നാടക അക്കാദമി (1958), കേരള ലളിതകലാ അക്കാദമി (1962) എന്നിവയുടെയെല്ലാം ആസ്ഥാനം തൃശ്ശൂരാണ്.',
        prompt: 'കേരള കലാമണ്ഡലം (1930) കൽപ്പിത സർവ്വകലാശാല സ്ഥിതി ചെയ്യുന്നത് എവിടെയാണ്?',
        answer: 'ചെറുതുരുത്തി (തൃശ്ശൂർ)',
        options: [
          'ചെറുതുരുത്തി (തൃശ്ശൂർ)',
          'തിരൂർ (മലപ്പുറം)',
          'ആറന്മുള (പത്തനംതിട്ട)',
          'വൈക്കം (കോട്ടയം)',
        ],
        tipMl: 'വള്ളത്തോൾ നാരായണ മേനോനും മുകുന്ദരാജയും ചേർന്നാണ് കേരള കലാമണ്ഡലം സ്ഥാപിച്ചത്.',
      ),
      PscFactItem(
        title: 'പ്രസിദ്ധ ആത്മകഥകൾ',
        factMl: '"ഇന്ത്യ വിൻസ് ഫ്രീഡം" (മൗലാനാ അബുൽ കലാം ആസാദ്), "പ്ലേയിംഗ് ഇറ്റ് മൈ വേ" (സച്ചിൻ ടെണ്ടുൽക്കർ), "ദ റേസ് ഓഫ് മൈ ലൈഫ്" (മിൽഖാ സിംഗ്).',
        prompt: 'കേരളത്തിലെ പ്രശസ്തമായ "എന്റെ ജീവിതകഥ" എന്ന ആത്മകഥ ആരുടേതാണ്?',
        answer: 'എ.കെ. ഗോപാലൻ (AKG)',
        options: [
          'എ.കെ. ഗോപാലൻ (AKG)',
          'ഇ.എം.എസ്. നമ്പൂതിരിപ്പാട്',
          'സി. കേശവൻ',
          'ജോസഫ് മുണ്ടശ്ശേരി',
        ],
        tipMl: 'സി. കേശവൻ = ജീവിതസമരം; ജോസഫ് മുണ്ടശ്ശേരി = കൊഴിഞ്ഞ ഇലകൾ; ലളിതാംബിക അന്തർജ്ജനം = ആത്മകഥയ്ക്കൊരാമുഖം.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'കേരളത്തിലെ സാംസ്കാരിക കേന്ദ്രങ്ങൾ',
        factMl: 'തുഞ്ചൻ പറമ്പ് തിരൂരിലും (മലപ്പുറം), കുഞ്ചൻ നമ്പ്യാർ സ്മാരകം അമ്പലപ്പുഴയിലും (ലക്കിടി ജന്മസ്ഥലം), വള്ളത്തോൾ സ്മാരകം കലാമണ്ഡലത്തിലുമാണ്.',
        prompt: 'തെറ്റായ ജോഡി ഏത്?',
        answer: 'മലയാള സർവ്വകലാശാല — കോഴിക്കോട്',
        options: [
          'തുഞ്ചത്തെഴുത്തച്ഛൻ മലയാള സർവ്വകലാശാല — തിരൂർ (മലപ്പുറം)',
          'മലയാള സർവ്വകലാശാല — കോഴിക്കോട്',
          'കേരള ഫോക്‌ലോർ അക്കാദമി — ചിറക്കൽ (കണ്ണൂർ)',
        ],
        tipMl: 'തുഞ്ചത്തെഴുത്തച്ഛൻ മലയാള സർവ്വകലാശാല (2012) മലപ്പുറം ജില്ലയിലെ തിരൂരിലാണ്.',
      ),
      PscFactItem(
        title: 'പുസ്തകങ്ങളും രചയിതാക്കളും',
        factMl: '"ആനന്ദമഠം" ബങ്കിം ചന്ദ്ര ചാറ്റർജിയും, "നീൽ ദർപ്പൺ" ദീനബന്ധു മിത്രയും, "അർദ്ധരാത്രിയിലെ സ്വാതന്ത്ര്യം" ലാറി കോളിൻസും ഡൊമിനിക് ലാപിയറും ചേർന്നും രചിച്ചു.',
        prompt: 'തെറ്റായ പ്രസ്താവന ഏത്?',
        answer: '"ഗോദാൻ" എന്ന പ്രശസ്ത ഹിന്ദി നോവൽ രചിച്ചത് രവീന്ദ്രനാഥ ടാഗോറാണ്',
        options: [
          '"വന്ദേമാതരം" ബങ്കിം ചന്ദ്ര ചാറ്റർജിയുടെ ആനന്ദമഠത്തിൽ നിന്നാണ്',
          '"ഗോദാൻ" എന്ന പ്രശസ്ത ഹിന്ദി നോവൽ രചിച്ചത് രവീന്ദ്രനാഥ ടാഗോറാണ്',
          'അരുന്ധതി റോയിയുടെ "ദ ഗോഡ് ഓഫ് സ്മോൾ തിംഗ്സ്" ബുക്കർ സമ്മാനം നേടി (1997)',
        ],
        tipMl: '"ഗോദാൻ" രചിച്ചത് മുൻഷി പ്രേംചന്ദ് ആണ്.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'ലൈബ്രറി പുസ്തക കണക്ക്',
        factMl: 'വിഹിതം കണ്ടുപിടിക്കാൻ ഭിന്നസംഖ്യകൾ കൂട്ടുക.',
        prompt: 'ഒരു ലൈബ്രറിയിലെ ആകെ പുസ്തകങ്ങളിൽ 2/5 ഭാഗം നോവലുകളും 1/4 ഭാഗം കവിതകളുമാണ്. ബാക്കി 70 പുസ്തകങ്ങൾ ചരിത്രമാണെങ്കിൽ ആകെ എത്ര പുസ്തകങ്ങളുണ്ട്?',
        answer: '200',
        options: ['200', '250', '180'],
        tipMl: '2/5 + 1/4 = 13/20; ബാക്കി = 7/20 = 70 → ആകെ = 70 × (20/7) = 200.',
      ),
      PscFactItem(
        title: 'വിപരീത ക്രമം (Percentage Change)',
        factMl: 'ശതമാന മാറ്റം ശ്രദ്ധാപൂർവ്വം കണക്കാക്കുക.',
        prompt: 'ഒരു പുസ്തകത്തിന്റെ വില ₹250-ൽ നിന്ന് ₹300 ആക്കിയാൽ വർദ്ധനവ് എത്ര ശതമാനം?',
        answer: '20%',
        options: ['20%', '25%', '16.6%'],
        tipMl: '(50 / 250) × 100 = 20%.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • മ്യൂസിയങ്ങളും ആർക്കൈവ്സും',
        factMl: 'കേരളത്തിലെ ഏറ്റവും പഴയ മ്യൂസിയം തിരുവനന്തപുരത്തെ നേപ്പിയർ മ്യൂസിയം (1855/1880) ആണ്; ഇന്ത്യയിലെ ഏറ്റവും വലിയ മ്യൂസിയം ഇന്ത്യൻ മ്യൂസിയം (കൊൽക്കത്ത, 1814).',
        prompt: 'ഇന്ത്യയിലെ ആദ്യത്തെ ഡിജിറ്റൽ യൂണിവേഴ്സിറ്റി (Kerala University of Digital Sciences) എവിടെയാണ് സ്ഥിതി ചെയ്യുന്നത്?',
        answer: 'മംഗലപുരം (തിരുവനന്തപുരം)',
        options: [
          'മംഗലപുരം (തിരുവനന്തപുരം)',
          'കളമശ്ശേരി (കൊച്ചി)',
          'കഴക്കൂട്ടം (ടെക്നോപാർക്ക്)',
        ],
        tipMl: 'തിരുവനന്തപുരം മംഗലപുരത്തെ ടെക്നോസിറ്റിയിലാണ് ഡിജിറ്റൽ യൂണിവേഴ്സിറ്റി കേരള (2021).',
      ),
      PscFactItem(
        title: 'PYQ • സാഹിത്യ പുരസ്കാരങ്ങൾ',
        factMl: 'ഇന്ത്യയിലെ പരമോന്നത സാഹിത്യ ബഹുമതിയായ ജ്ഞാനപീഠം ആദ്യമായി നേടിയത് ജി. ശങ്കരക്കുറുപ്പാണ് (1965 - ഓടക്കുഴൽ).',
        prompt: 'ബുക്കർ സമ്മാനം (International Booker Prize 2022) നേടിയ ആദ്യ ഹിന്ദി നോവലായ "ടോംബ് ഓഫ് സാൻഡ്" (Tomb of Sand) രചിച്ചത് ആര്?',
        answer: 'ഗീതാഞ്ജലി ശ്രീ',
        options: ['ഗീതാഞ്ജലി ശ്രീ', 'അരുന്ധതി റോയ്', 'കിരൺ ദേശായി'],
        tipMl: 'ഡെയ്സി റോക്ക്‌വെൽ ആണ് ഇത് ഇംഗ്ലീഷിലേക്ക് വിവർത്തനം ചെയ്തത്.',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • തൂലികാനാമങ്ങൾ',
        factMl: 'ഉറൂബ് = പി.സി. കുട്ടികൃഷ്ണൻ; വി.കെ.എൻ = വടക്കൻ കൂട്ടാല നാരായണൻകുട്ടി നായർ; തിക്കോടിയൻ = പി. കുഞ്ഞനന്തൻ നായർ.',
        prompt: '"സഞ്ജയൻ" എന്ന തൂലികാനാമത്തിൽ അറിയപ്പെടുന്ന ഹാസ്യസാഹിത്യകാരൻ ആര്?',
        answer: 'എം.ആർ. നായർ',
        options: ['എം.ആർ. നായർ', 'പി. കുഞ്ഞിരാമൻ നായർ', 'ഇ.വി. കൃഷ്ണപിള്ള'],
        tipMl: 'മാലിക = സി.വി. കുഞ്ഞുരാമൻ അല്ല, കാക്കനാടൻ = ജോർജ്ജ് വർഗ്ഗീസ്; സഞ്ജയൻ = എം.ആർ. നായർ.',
      ),
      PscFactItem(
        title: 'മലയാളം • പദശുദ്ധി',
        factMl: 'സാഹിത്യം, വിജ്ഞാനം എന്നീ പദങ്ങളിലെ കൂട്ടക്ഷരങ്ങൾ ശ്രദ്ധിക്കുക.',
        prompt: 'ശരിയായ പദം ഏത്?',
        answer: 'വിശ്വസാഹിത്യം',
        options: ['വിശ്വസാഹിത്യം', 'വിശൊസാഹിത്യം', 'വിശ്വസാഹിദ്യം'],
        tipMl: 'വിശ്വ + സാഹിത്യം = വിശ്വസാഹിത്യം.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Literary Terms',
        factMl: 'Biography = life story written by another; Autobiography = written by oneself; Anthology = collection of poems/writings.',
        prompt: 'A speech delivered by a character alone on stage to express inner thoughts:',
        answer: 'Soliloquy',
        options: ['Soliloquy', 'Epilogue', 'Prologue'],
        tipMl: 'Prologue = intro; Epilogue = concluding speech/section; Soliloquy = ആത്മഗതം.',
      ),
      PscFactItem(
        title: 'English • Idioms',
        factMl: '"Read between the lines" = understand the hidden meaning; "By the book" = strictly according to rules.',
        prompt: 'To understand the author’s real intention, you must ___.',
        answer: 'read between the lines',
        options: [
          'read between the lines',
          'judge a book by its cover',
          'turn over a new leaf',
        ],
        tipMl: 'Turn over a new leaf = start behaving better.',
      ),
    ],
    matchPairs: [
      PscMatchPair('മലയാളം ക്ലാസിക്കൽ പദവി', '2013'),
      PscMatchPair('ഇന്ത്യ വിൻസ് ഫ്രീഡം', 'മൗലാനാ അബുൽ കലാം ആസാദ്'),
      PscMatchPair('സഞ്ജയൻ', 'എം.ആർ. നായർ'),
    ],
  );

  // ═══════════════════════════════════════════════════════════════════════════
  // DAY 60: Day-60 Mega Synthesis Mock (Degree / Secretariat / LDC High-Yield)
  // ═══════════════════════════════════════════════════════════════════════════
  static const _day60 = _DayBundle(
    story: [
      PscFactItem(
        title: 'ഭരണഘടന & കേരള ചരിത്രം സംയോജനം',
        factMl: '1956 നവംബർ 1-ന് സംസ്ഥാന പുനഃസംഘടനാ നിയമപ്രകാരം (7-ാം ഭേദഗതി) കേരള സംസ്ഥാനം രൂപീകൃതമായി. ആദ്യ ഗവർണർ ബി. രാമകൃഷ്ണ റാവു, ആദ്യ മുഖ്യമന്ത്രി ഇ.എം.എസ്.',
        prompt: 'ഇന്ത്യൻ ഭരണഘടനയിലെ ഏത് അനുച്ഛേദമാണ് അയിത്തോച്ചാടനത്തെക്കുറിച്ച് (Abolition of Untouchability) വ്യക്തമാക്കുന്നത്?',
        answer: 'Article 17',
        options: ['Article 17', 'Article 15', 'Article 18', 'Article 23'],
        tipMl: 'Art 17 = അയിത്തോച്ചാടനം; Art 18 = പദവികൾ നിർത്തലാക്കൽ; Art 23 = മനുഷ്യക്കടത്തും നിർബന്ധിത തൊഴിലും നിരോധനം.',
      ),
      PscFactItem(
        title: 'ശാസ്ത്രം & സാമ്പത്തിക ശാസ്ത്രം സംയോജനം',
        factMl: 'രക്തത്തിലെ പഞ്ചസാര നിയന്ത്രിക്കുന്നത് പാൻക്രിയാസിലെ ഇൻസുലിൻ ആണ്. ധനനയവും (Fiscal Policy - സർക്കാർ) പണനയവും (Monetary Policy - RBI) സമ്പദ്‌വ്യവസ്ഥയെ നിയന്ത്രിക്കുന്നു.',
        prompt: 'മനുഷ്യ ശരീരത്തിലെ ഏറ്റവും വലിയ അന്തഃസ്രാവി ഗ്രന്ഥി (Endocrine Gland) ഏത്?',
        answer: 'തൈറോയ്ഡ് ഗ്രന്ഥി',
        options: ['തൈറോയ്ഡ് ഗ്രന്ഥി', 'പിറ്റ്യൂട്ടറി ഗ്രന്ഥി', 'കരൾ'],
        tipMl: 'ഏറ്റവും വലിയ ഗ്രന്ഥി കരൾ (Liver) ആണെങ്കിലും ഏറ്റവും വലിയ അന്തഃസ്രാവി (Endocrine) ഗ്രന്ഥി തൈറോയ്ഡ് ആണ്.',
      ),
    ],
    wordBank: [
      PscFactItem(
        title: 'സുവർണ്ണ വസ്തുതകൾ — ഇന്ത്യ & കേരളം',
        factMl: 'ഇന്ത്യയുടെ ദേശീയ ജലജീവി ഗംഗാ ഡോൾഫിൻ (2009), ദേശീയ പൈതൃക മൃഗം ആന (2010). കേരളത്തിന്റെ സംസ്ഥാന മൃഗം ആന, പക്ഷി വേഴാമ്പൽ, മത്സ്യം കരിമീൻ.',
        prompt: 'കേരളത്തിന്റെ സംസ്ഥാന ശലഭമായി 2017-ൽ പ്രഖ്യാപിക്കപ്പെട്ട ചിത്രശലഭം ഏത്?',
        answer: 'ബുദ്ധമയൂരി (Papilio buddha)',
        options: [
          'ബുദ്ധമയൂരി (Papilio buddha)',
          'മലബാർ റോസ്',
          'ഗരുഡശലഭം',
          'നീലക്കുടുക്ക',
        ],
        tipMl: 'സംസ്ഥാന ഉഭയജീവി = പർപ്പിൾ ഫ്രോഗ് (പാതാള തവള / മഹാബലി തവള).',
      ),
      PscFactItem(
        title: 'പ്രധാന കമ്മിറ്റികളും നിയമങ്ങളും',
        factMl: 'സർക്കാരിയ കമ്മീഷൻ (കേന്ദ്ര-സംസ്ഥാന ബന്ധം), വർമ്മ കമ്മിറ്റി (മൗലിക കർത്തവ്യങ്ങൾ), മണ്ഡൽ കമ്മീഷൻ (OBC സംവരണം), കോത്താരി കമ്മീഷൻ (വിദ്യാഭ്യാസം).',
        prompt: 'കേന്ദ്ര-സംസ്ഥാന ബന്ധങ്ങൾ പരിശോധിക്കാൻ 2007-ൽ രൂപീകരിച്ച രണ്ടാമത്തെ കമ്മീഷൻ ഏത്?',
        answer: 'പൂഞ്ചി കമ്മീഷൻ (M.M. Punchhi)',
        options: [
          'പൂഞ്ചി കമ്മീഷൻ (M.M. Punchhi)',
          'സർക്കാരിയ കമ്മീഷൻ',
          'രാജമന്നാർ കമ്മിറ്റി',
          'താർകുണ്ഡെ കമ്മിറ്റി',
        ],
        tipMl: 'സർക്കാരിയ കമ്മീഷൻ (1983) ഒന്നാമത്തേതും പൂഞ്ചി കമ്മീഷൻ (2007) രണ്ടാമത്തേതുമാണ്.',
      ),
    ],
    statementFixer: [
      PscFactItem(
        title: 'സൂപ്പർ ട്രാപ്പ് പ്രസ്താവനകൾ',
        factMl: 'ഭൂമിയുടെ അന്തരീക്ഷത്തിൽ നൈട്രജൻ (78%), ഓക്സിജൻ (21%), ആർഗൺ (0.93%), CO₂ (0.04%) എന്നിങ്ങനെയാണുള്ളത്.',
        prompt: 'തെറ്റായ പ്രസ്താവന കണ്ടെത്തുക:',
        answer: 'വായുവിൽ ഏറ്റവും കൂടുതൽ ഉള്ള രണ്ടാമത്തെ വാതകം ആർഗൺ ആണ്',
        options: [
          'പഞ്ചായത്തിരാജ് ദിനം ഏപ്രിൽ 24-നാണ്',
          'വായുവിൽ ഏറ്റവും കൂടുതൽ ഉള്ള രണ്ടാമത്തെ വാതകം ആർഗൺ ആണ്',
          'ഇന്ത്യൻ ഭരണഘടന അംഗീകരിച്ചത് 1949 നവംബർ 26-നാണ്',
        ],
        tipMl: 'അന്തരീക്ഷത്തിൽ രണ്ടാമത് ഏറ്റവും കൂടുതലുള്ളത് ഓക്സിജൻ (21%) ആണ്; ആർഗൺ മൂന്നാം സ്ഥാനത്ത്.',
      ),
      PscFactItem(
        title: 'കേരള വസ്തുതകളുടെ ക്രോസ്-ചെക്ക്',
        factMl: 'കേരളത്തിലെ ആദ്യത്തെ ജലവൈദ്യുത പദ്ധതി പള്ളിവാസൽ (1940, മുതിരപ്പുഴ) ആണ്. വലിയ ജലവൈദ്യുത പദ്ധതി ഇടുക്കി (780 MW).',
        prompt: 'തെറ്റായ ജോഡി ഏത്?',
        answer: 'ശബരിഗിരി പദ്ധതി — പെരിയാർ നദി',
        options: [
          'പള്ളിവാസൽ — മുതിരപ്പുഴ',
          'ശബരിഗിരി പദ്ധതി — പെരിയാർ നദി',
          'കുറ്റ്യാടി പദ്ധതി — കുറ്റ്യാടിപ്പുഴ',
        ],
        tipMl: 'ശബരിഗിരി (പമ്പാ) ജലവൈദ്യുത പദ്ധതി പത്തനംതിട്ട ജില്ലയിലെ പമ്പാ നദിയിലാണ്.',
      ),
    ],
    maths: [
      PscFactItem(
        title: 'സർവ്വസമവാക്യ ഷോർട്ട്കട്ട് (Algebra)',
        factMl: 'x + (1/x) = a ആയാൽ, x² + (1/x²) = a² - 2.',
        prompt: 'x + (1/x) = 5 ആയാൽ, x² + (1/x²) എത്ര?',
        answer: '23',
        options: ['23', '25', '27'],
        tipMl: '5² - 2 = 25 - 2 = 23.',
      ),
      PscFactItem(
        title: 'ശതമാനവും അനുപാതവും',
        factMl: 'A : B = 2 : 3, B : C = 4 : 5 ആയാൽ A : B : C കണ്ടെത്താൻ B-യെ തുല്യമാക്കുക.',
        prompt: 'A : B = 2 : 3 ഉം B : C = 4 : 5 ഉം ആയാൽ A : C എത്ര?',
        answer: '8 : 15',
        options: ['8 : 15', '2 : 5', '6 : 15'],
        tipMl: 'A:B:C = 8:12:15 → A:C = 8:15.',
      ),
    ],
    pyq: [
      PscFactItem(
        title: 'PYQ • കേരളത്തിലെ പ്രഥമ നേട്ടങ്ങൾ',
        factMl: 'ഇന്ത്യയിലെ ആദ്യത്തെ സമ്പൂർണ്ണ സാക്ഷരതാ നഗരം കോട്ടയം (1989), ആദ്യ സമ്പൂർണ്ണ സാക്ഷരതാ ജില്ല എറണാകുളം (1990), ആദ്യ സമ്പൂർണ്ണ സാക്ഷരതാ സംസ്ഥാനം കേരളം (1991 ഏപ്രിൽ 18).',
        prompt: 'സമ്പൂർണ്ണ സാക്ഷരത പ്രഖ്യാപിക്കുന്നതിൽ കേരളത്തിലെ എറണാകുളം ജില്ലയിൽ 1989-90-ൽ നടത്തിയ യജ്ഞത്തിന്റെ പേര്?',
        answer: 'യജ്ഞം / ലീഡ്സ് അല്ല — അക്ഷരകേരളം / യത്നം',
        options: [
          'യജ്ഞം / ലീഡ്സ് അല്ല — അക്ഷരകേരളം / യത്നം',
          'അക്ഷയ',
          'നിരക്ഷരതാ വിമോചന സമരം',
        ],
        tipMl: 'എറണാകുളത്തെ "യജ്ഞം" (Lead Kind Light / അക്ഷരദീപം) മാതൃകയാണ് പിന്നീട് അക്ഷരകേരളമായി സംസ്ഥാനവ്യാപകമായത്.',
      ),
      PscFactItem(
        title: 'PYQ • ഭരണഘടനാ ഭേദഗതി',
        factMl: '42-ാം ഭേദഗതി (1976) "മിനി കോൺസ്റ്റിറ്റ്യൂഷൻ" എന്നും 44-ാം ഭേദഗതി (1978) സ്വത്തവകാശത്തെ മൗലികാവകാശത്തിൽ നിന്ന് മാറ്റിയതായും അറിയപ്പെടുന്നു.',
        prompt: 'വോട്ടിംഗ് പ്രായം 21-ൽ നിന്ന് 18 ആക്കി കുറച്ച ഭരണഘടനാ ഭേദഗതി ഏത്?',
        answer: '61-ാം ഭേദഗതി (1988/1989)',
        options: [
          '61-ാം ഭേദഗതി (1988/1989)',
          '52-ാം ഭേദഗതി (1985)',
          '73-ാം ഭേദഗതി (1992)',
        ],
        tipMl: '1988-ൽ പാസായ 61-ാം ഭേദഗതി 1989 മാർച്ച് 28-ന് നിലവിൽ വന്നു (Article 326).',
      ),
    ],
    malayalam: [
      PscFactItem(
        title: 'മലയാളം • അർത്ഥവും പ്രയോഗവും',
        factMl: '60-ാം ദിവസത്തിലെ സമഗ്ര മലയാളം: ശുദ്ധമായ എഴുത്തും സമാസവും.',
        prompt: '"അഭിനന്ദനാർഹം" എന്ന പദം പിരിച്ചെഴുതുക:',
        answer: 'അഭിനന്ദന + അർഹം',
        options: [
          'അഭിനന്ദന + അർഹം',
          'അഭി + നന്ദനാർഹം',
          'അഭിനന്ദനം + ഹർഹം',
        ],
        tipMl: 'ദീർഘസന്ധി: അ + അ = ആ.',
      ),
      PscFactItem(
        title: 'മലയാളം • പ്രശസ്ത തൂലികകൾ',
        factMl: 'മലയാള സാഹിത്യത്തിലെ ക്ലാസിക് കൃതികൾ എപ്പോഴും PSC-യിൽ വരാറുണ്ട്.',
        prompt: '"ബാല്യകാലസഖി", "പാത്തുമ്മായുടെ ആട്" എന്നിവ രചിച്ചത് ആര്?',
        answer: 'വൈക്കം മുഹമ്മദ് ബഷീർ',
        options: [
          'വൈക്കം മുഹമ്മദ് ബഷീർ',
          'തകഴി ശിവശങ്കരപ്പിള്ള',
          'പി. കേശവദേവ്',
        ],
        tipMl: 'ബേപ്പൂർ സുൽത്താൻ എന്നറിയപ്പെടുന്ന വൈക്കം മുഹമ്മദ് ബഷീർ.',
      ),
    ],
    englishDaily: [
      PscFactItem(
        title: 'English • Grand Revision (Voice & Concord)',
        factMl: 'Physics, Mathematics, News, Politics take singular verbs when used as subjects/disciplines.',
        prompt: 'Mathematics ___ an essential part of every PSC exam.',
        answer: 'is',
        options: ['is', 'are', 'were'],
        tipMl: 'Name of a subject ends in -s but is singular → "is".',
      ),
      PscFactItem(
        title: 'English • Idiom of Success',
        factMl: '"With flying colours" = with great success or distinction.',
        prompt: 'After sixty days of focused revision, you will pass the exam ___.',
        answer: 'with flying colours',
        options: [
          'with flying colours',
          'under a cloud',
          'at a snail’s pace',
        ],
        tipMl: 'With flying colours = മികച്ച വിജയത്തോടെ.',
      ),
    ],
    matchPairs: [
      PscMatchPair('61-ാം ഭേദഗതി', 'വോട്ടിംഗ് പ്രായം 18'),
      PscMatchPair('സംസ്ഥാന ശലഭം', 'ബുദ്ധമയൂരി'),
      PscMatchPair('ശബരിഗിരി പദ്ധതി', 'പമ്പാ നദി'),
    ],
  );
}
