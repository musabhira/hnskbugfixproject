/// 🗺️ Exam-specific 90-day PSC study plan.
///
/// Every exam category has 18 syllabus topics. Each topic carries the
/// question-bank **subject** (`s` in `assets/curriculum/psc_*.json.gz`) and
/// optional **tags** (`t`), so a chapter step only ever serves questions that
/// match its title.
///
/// The 90 days are split into 6 phases × 15 days. Each phase lists its
/// high-priority focus topics; those always open the day's chapter steps,
/// and the remaining slots rotate through the rest of the syllabus so every
/// topic keeps getting revised.
///
/// Day page layout (21 steps): 1 Malayalam · 2 English · 3 Maths ·
/// **4–17 chapter steps (this plan)** · 18 Mistake Vault · 19 Citadel ·
/// 20 OMR Gate · 21 Revision Lab.
class PscPlanTopic {
  final String titleMl;
  final String titleEn;

  /// Question-bank subject key (e.g. `kh`, `pol`, `math`) or [mixedSubject].
  final String subject;

  /// Preferred question tags inside [subject]; empty = whole subject.
  final List<String> tags;

  const PscPlanTopic(this.titleMl, this.titleEn, this.subject,
      [this.tags = const []]);
}

class PscPlanPhase {
  final String titleMl;
  final String titleEn;

  /// 0-based indices into the category's topic list.
  final List<int> focus;

  const PscPlanPhase(this.titleMl, this.titleEn, this.focus);
}

class PscStudyPlan {
  PscStudyPlan._();

  /// Subject marker for revision/PYQ topics that mix every subject.
  static const String mixedSubject = '*';

  /// Day-page steps served by this plan.
  static const int firstChapterStep = 4;
  static const int lastChapterStep = 17;
  static const int chapterSlotsPerDay = lastChapterStep - firstChapterStep + 1;

  static const String _defaultCategory = '10th Level';

  static bool hasCategory(String category) => _topics.containsKey(category);

  static String _cat(String category) =>
      _topics.containsKey(category) ? category : _defaultCategory;

  static List<PscPlanTopic> topicsFor(String category) =>
      _topics[_cat(category)]!;

  static List<PscPlanPhase> phasesFor(String category) =>
      _phases[_cat(category)]!;

  static int phaseIndexForDay(int day) => ((day.clamp(1, 90) - 1) ~/ 15);

  static PscPlanPhase phaseForDay(String category, int day) =>
      phasesFor(category)[phaseIndexForDay(day)];

  /// Ordered topic indices for the 14 chapter steps of [day]: the phase's
  /// focus topics first (rotated daily), then the rest of the syllabus
  /// (rotated daily). All distinct.
  static List<int> topicOrderForDay(String category, int day) {
    final d = day.clamp(1, 90);
    final topics = topicsFor(category);
    final phase = phaseForDay(category, d);
    final r = (d - 1) % 15;

    final focus = [
      for (final i in phase.focus)
        if (i >= 0 && i < topics.length) i
    ];
    final rotatedFocus = focus.isEmpty
        ? <int>[]
        : [for (int k = 0; k < focus.length; k++) focus[(k + r) % focus.length]];

    final rest = [
      for (int i = 0; i < topics.length; i++)
        if (!focus.contains(i)) i
    ];
    final restOffset = rest.isEmpty ? 0 : (r * 3) % rest.length;
    final rotatedRest = [
      for (int k = 0; k < rest.length; k++) rest[(k + restOffset) % rest.length]
    ];

    return [...rotatedFocus, ...rotatedRest].take(chapterSlotsPerDay).toList();
  }

  /// Topic for a day-page chapter [step] (4–17). Other values are clamped.
  static PscPlanTopic topicForStep(String category, int day, int step) {
    final order = topicOrderForDay(category, day);
    final slot =
        (step - firstChapterStep).clamp(0, order.length - 1).toInt();
    return topicsFor(category)[order[slot]];
  }

  /// Phase label shown before chapter titles from Day 2 onwards.
  static (String, String) phaseLabelForDay(String category, int day) {
    final d = day.clamp(1, 90);
    final p = phaseIndexForDay(d);
    final phase = phasesFor(category)[p];
    final sub = ((d - 1) % 15) + 1;
    return (
      'ഘട്ടം ${p + 1} • ${phase.titleMl} ($sub/15)',
      'Phase ${p + 1} • ${phase.titleEn}',
    );
  }

  /// Every subject key used in the question bank, with ML/EN labels.
  static const Map<String, (String, String)> subjectLabels = {
    'ml': ('മലയാളം', 'Malayalam'),
    'en': ('ഇംഗ്ലീഷ്', 'English'),
    'math': ('ഗണിതം', 'Maths'),
    'reason': ('മാനസികശേഷി', 'Reasoning'),
    'kh': ('കേരള ചരിത്രം', 'Kerala History'),
    'ren': ('കേരള നവോത്ഥാനം', 'Kerala Renaissance'),
    'inh': ('ഇന്ത്യൻ ചരിത്രം', 'Indian History'),
    'pol': ('ഭരണഘടന', 'Polity'),
    'kgeo': ('കേരള ഭൂമിശാസ്ത്രം', 'Kerala Geography'),
    'igeo': ('ഇന്ത്യ & ലോക ഭൂമിശാസ്ത്രം', 'India & World Geography'),
    'eco': ('സമ്പദ്‌വ്യവസ്ഥ', 'Economy'),
    'phy': ('ഭൗതികശാസ്ത്രം', 'Physics'),
    'chem': ('രസതന്ത്രം', 'Chemistry'),
    'bio': ('ജീവശാസ്ത്രം', 'Biology'),
    'sci': ('ശാസ്ത്രം & ബഹിരാകാശം', 'Science & Space'),
    'env': ('പരിസ്ഥിതി', 'Environment'),
    'it': ('ഐടി & കമ്പ്യൂട്ടർ', 'IT & Computer'),
    'gk': ('പൊതുവിജ്ഞാനം', 'General Knowledge'),
    'arts': ('കേരള കലകൾ', 'Kerala Arts'),
    'forces': ('യൂണിഫോം സേനകൾ', 'Uniformed Forces'),
    'law': ('നിയമം', 'Law'),
    'ped': ('പെഡഗോഗി', 'Pedagogy'),
    'bank': ('സഹകരണം & ബാങ്കിംഗ്', 'Co-operation & Banking'),
    'acc': ('അക്കൗണ്ടൻസി', 'Accountancy'),
    'dev': ('ദേവസ്വം', 'Devaswom'),
    'mv': ('മോട്ടോർ വാഹന നിയമം', 'Motor Vehicles Act'),
    'auto': ('ഓട്ടോമൊബൈൽ', 'Automobile'),
    'rail': ('റെയിൽവേ', 'Railways'),
    mixedSubject: ('സമ്മിശ്രം', 'Mixed Revision'),
  };

  static (String, String) subjectLabel(String subject) =>
      subjectLabels[subject] ?? (subject, subject);

  /// Human-readable 6-phase plan (one line per phase).
  static List<String> planSummary(String category) {
    final topics = topicsFor(category);
    final phases = phasesFor(category);
    return [
      for (int p = 0; p < phases.length; p++)
        'Days ${p * 15 + 1}–${p * 15 + 15}: ${phases[p].titleEn} — '
            '${phases[p].focus.map((i) => topics[i].titleEn).join(', ')}',
    ];
  }

  // ───────────────────────── Topics (18 per category) ─────────────────────────

  static const Map<String, List<PscPlanTopic>> _topics = {
    '10th Level': [
      PscPlanTopic('കേരള ചരിത്രം: പ്രാചീന കാലം & മഹാശിലായുഗം', 'Kerala History: Ancient & Megalithic', 'kh', ['ancient', 'medieval', 'european']),
      PscPlanTopic('കേരള നവോത്ഥാന പ്രസ്ഥാനങ്ങൾ', 'Kerala Renaissance Movements', 'ren', ['leaders', 'sng', 'ayyankali', 'satyagraha', 'temple_entry']),
      PscPlanTopic('ഇന്ത്യൻ സ്വാതന്ത്ര്യ സമരം (1857–1947)', 'Indian Freedom Struggle', 'inh', ['freedom', 'gandhi']),
      PscPlanTopic('ഇന്ത്യൻ ഭരണഘടന: ആമുഖവും പൗരത്വവും', 'Constitution: Preamble & Citizenship', 'pol', ['preamble', 'basics', 'articles']),
      PscPlanTopic('മൗലികാവകാശങ്ങളും കടമകളും', 'Fundamental Rights & Duties', 'pol', ['rights', 'writs', 'dpsp']),
      PscPlanTopic('കേരള ഭൂമിശാസ്ത്രം: നദികളും പർവ്വതങ്ങളും', 'Kerala Rivers & Mountains', 'kgeo', ['rivers', 'physio', 'dams', 'lakes']),
      PscPlanTopic('ഇന്ത്യൻ ഭൂമിശാസ്ത്രം: മൺസൂണും കൃഷിയും', 'Indian Monsoon & Agriculture', 'igeo', ['agri']),
      PscPlanTopic('ഇന്ത്യൻ സമ്പദ്‌വ്യവസ്ഥ & പഞ്ചവത്സര പദ്ധതികൾ', 'Indian Economy & Five-Year Plans', 'eco', ['plans', 'rbi']),
      PscPlanTopic('ഭൗതികശാസ്ത്രം: ബലം, ചലനം & പ്രകാശം', 'Physics: Force, Motion & Light', 'phy', ['motion', 'light']),
      PscPlanTopic('രസതന്ത്രം: ആസിഡുകൾ, ആൽക്കലികൾ & ലോഹങ്ങൾ', 'Chemistry: Acids, Bases & Metals', 'chem', ['acids', 'metals']),
      PscPlanTopic('ജീവശാസ്ത്രം: മനുഷ്യശരീരവും രോഗങ്ങളും', 'Biology: Human Body & Diseases', 'bio', ['body', 'diseases']),
      PscPlanTopic('വൈറ്റമിനുകളും പോഷകാഹാരവും', 'Vitamins & Nutrition', 'bio', ['vitamins']),
      PscPlanTopic('ഐടി & സൈബർ നിയമങ്ങൾ', 'IT & Cyber Laws', 'it', ['cyber', 'computer']),
      PscPlanTopic('ലളിതഗണിതം: ശതമാനം, ലാഭം & നഷ്ടം', 'Maths: Percentage, Profit & Loss', 'math', ['percent', 'profit']),
      PscPlanTopic('സമയവും ദൂരവും & ട്രെയിൻ കണക്കുകൾ', 'Time, Distance & Trains', 'math', ['speed', 'train']),
      PscPlanTopic('ഇംഗ്ലീഷ് വ്യാകരണം: Tenses & Prepositions', 'English: Tenses & Prepositions', 'en', ['tenses', 'prepositions']),
      PscPlanTopic('മലയാളം: സന്ധി, സമാസം & പദശുദ്ധി', 'Malayalam: Sandhi, Samasam & Usage', 'ml', ['sandhi', 'samasam']),
      PscPlanTopic('10th പ്രിലിംസ് & മെയിൻസ് പൊതുവിജ്ഞാനം', '10th Prelims & Mains General Knowledge', 'gk'),
    ],
    'LDC Mains': [
      PscPlanTopic('LDC: കേരള ചരിത്രവും തിരുവിതാംകൂർ-കൊച്ചി-മലബാർ', 'LDC: Travancore, Cochin & Malabar', 'kh', ['travancore', 'medieval', 'european']),
      PscPlanTopic('LDC: കേരള നവോത്ഥാന നായകരും കൃതികളും', 'LDC: Renaissance Leaders & Works', 'ren', ['leaders', 'sng']),
      PscPlanTopic('LDC: ഇന്ത്യൻ ദേശീയ പ്രസ്ഥാനം & ഗാന്ധിയൻ യുഗം', 'LDC: National Movement & Gandhian Era', 'inh', ['gandhi', 'freedom']),
      PscPlanTopic('LDC: ഭരണഘടനാ ഭേദഗതികളും ഷെഡ്യൂളുകളും', 'LDC: Constitutional Amendments & Schedules', 'pol', ['amend', 'schedules']),
      PscPlanTopic('LDC: പഞ്ചായത്തീരാജ് & തദ്ദേശ സ്വയംഭരണം', 'LDC: Panchayati Raj & Local Self Govt', 'pol', ['panchayat']),
      PscPlanTopic('LDC: കേരള നദികൾ, കായലുകൾ & അണക്കെട്ടുകൾ', 'LDC: Kerala Rivers, Lakes & Dams', 'kgeo', ['rivers', 'lakes', 'dams']),
      PscPlanTopic('LDC: ഇന്ത്യയിലെ ദേശീയോദ്യാനങ്ങളും ബയോസ്ഫിയറും', 'LDC: National Parks & Biosphere Reserves', 'igeo', ['np']),
      PscPlanTopic('LDC: ധനകാര്യ കമ്മീഷൻ, RBI & ജിഎസ്ടി', 'LDC: Finance Commission, RBI & GST', 'eco', ['rbi', 'gst', 'plans']),
      PscPlanTopic('LDC: ഭൗതികശാസ്ത്ര നിയമങ്ങളും യൂണിറ്റുകളും', 'LDC: Physics Laws & SI Units', 'phy', ['units', 'motion']),
      PscPlanTopic('LDC: രസതന്ത്രം: മൂലകങ്ങളും സംയുക്തങ്ങളും', 'LDC: Elements, Alloys & Compounds', 'chem', ['elements', 'metals']),
      PscPlanTopic('LDC: ജീവശാസ്ത്രം: രക്തം, ഹോർമോണുകൾ & രോഗങ്ങൾ', 'LDC: Blood, Hormones & Diseases', 'bio', ['blood', 'hormones', 'diseases']),
      PscPlanTopic('LDC: കമ്പ്യൂട്ടർ & ഇ-ഗവേണൻസ്', 'LDC: Computer & E-Governance', 'it', ['computer', 'egov']),
      PscPlanTopic('LDC: ഗണിതം: പലിശ, അനുപാതം & ശരാശരി', 'LDC: Interest, Ratio & Average', 'math', ['si', 'ratio', 'average']),
      PscPlanTopic('LDC: മെന്റൽ എബിലിറ്റി & കോഡിംഗ്', 'LDC: Mental Ability & Coding', 'reason', ['coding', 'series']),
      PscPlanTopic('LDC: ഇംഗ്ലീഷ്: Question Tags, Active/Passive', 'LDC: English Grammar & Usage', 'en', ['errors', 'voice']),
      PscPlanTopic('LDC: ഇംഗ്ലീഷ് വൊക്കാബുലറി: Idioms & Synonyms', 'LDC: Idioms, Phrases & Synonyms', 'en', ['idioms', 'synonyms', 'antonyms', 'oneword']),
      PscPlanTopic('LDC: മലയാളം വ്യാകരണവും വിവർത്തനവും', 'LDC: Malayalam Grammar & Translation', 'ml', ['sandhi', 'samasam', 'shaili']),
      PscPlanTopic('LDC: റാങ്ക് മേക്കർ പൊതുവിജ്ഞാനം', 'LDC Rank-Maker General Knowledge', 'gk'),
    ],
    '7th Level': [
      PscPlanTopic('കേരള രൂപീകരണം & 14 ജില്ലകൾ', 'Kerala Formation & 14 Districts', 'kgeo', ['districts']),
      PscPlanTopic('സംസ്ഥാന ചിഹ്നങ്ങൾ & പ്രതീകങ്ങൾ', 'Kerala State Symbols', 'kgeo', ['symbols']),
      PscPlanTopic('കേരളത്തിലെ 44 നദികൾ', '44 Rivers of Kerala', 'kgeo', ['rivers']),
      PscPlanTopic('കേരളത്തിലെ കായലുകളും തടാകങ്ങളും', 'Backwaters & Lakes of Kerala', 'kgeo', ['lakes']),
      PscPlanTopic('ദേശീയോദ്യാനങ്ങളും വന്യജീവി സങ്കേതങ്ങളും', 'National Parks & Sanctuaries', 'kgeo', ['np']),
      PscPlanTopic('കേരളത്തിലെ പ്രധാന അണക്കെട്ടുകൾ', 'Major Dams in Kerala', 'kgeo', ['dams']),
      PscPlanTopic('ശ്രീനാരായണ ഗുരു & നവോത്ഥാനം', 'Sree Narayana Guru & Renaissance', 'ren', ['sng', 'leaders']),
      PscPlanTopic('അയ്യങ്കാളി & ചട്ടമ്പി സ്വാമികൾ', 'Ayyankali & Chattampi Swamikal', 'ren', ['ayyankali', 'leaders']),
      PscPlanTopic('വൈക്കം & ഗുരുവായൂർ സത്യാഗ്രഹം', 'Vaikom & Guruvayur Satyagraha', 'ren', ['satyagraha', 'temple_entry']),
      PscPlanTopic('ഇന്ത്യ: സംസ്ഥാനങ്ങളും തലസ്ഥാനങ്ങളും', 'Indian States & Capitals', 'igeo', ['states']),
      PscPlanTopic('ഇന്ത്യൻ ഭരണഘടന അടിസ്ഥാനം', 'Indian Constitution Basics', 'pol', ['basics', 'preamble', 'articles']),
      PscPlanTopic('സൗരയൂഥവും ഭൂമിയും', 'Solar System & Earth', 'sci', ['solar', 'space']),
      PscPlanTopic('മനുഷ്യശരീരവും അവയവങ്ങളും', 'Human Body & Organs', 'bio', ['body']),
      PscPlanTopic('വൈറ്റമിനുകളും അപര്യാപ്തതാ രോഗങ്ങളും', 'Vitamins & Deficiency Diseases', 'bio', ['vitamins']),
      PscPlanTopic('പ്രകാശം, ശബ്ദം & ഊർജ്ജം', 'Light, Sound & Energy', 'phy', ['light', 'sound', 'energy']),
      PscPlanTopic('ലളിതഗണിതം: ശതമാനവും ശരാശരിയും', 'Simple Maths: % & Average', 'math', ['percent', 'average']),
      PscPlanTopic('കേരളത്തിലെ ആദ്യ വനിതകൾ & പ്രമുഖർ', 'Firsts in Kerala', 'gk', ['kfirsts', 'firsts']),
      PscPlanTopic('LGS പൊതുവിജ്ഞാന ക്യാപ്സ്യൂൾ', 'LGS General Knowledge Capsule', 'gk'),
    ],
    'Plus Two (+2)': [
      PscPlanTopic('മൗലികാവകാശങ്ങൾ (Part III)', 'Fundamental Rights (Art 12–35)', 'pol', ['rights', 'writs']),
      PscPlanTopic('കേരളത്തിലെ ദേശീയോദ്യാനങ്ങൾ & വനങ്ങൾ', 'Kerala National Parks & Forests', 'kgeo', ['np']),
      PscPlanTopic('നിർദ്ദേശക തത്വങ്ങളും കടമകളും', 'DPSP & Fundamental Duties', 'pol', ['dpsp']),
      PscPlanTopic('രാഷ്ട്രപതി, പ്രധാനമന്ത്രി & പാർലമെന്റ്', 'President, PM & Parliament', 'pol', ['parliament', 'officers']),
      PscPlanTopic('കേരള പോലീസ് & യൂണിഫോം സേനകൾ', 'Kerala Police & Uniformed Forces', 'forces', ['police']),
      PscPlanTopic('എക്സൈസ് & അബ്കാരി അടിസ്ഥാന വിവരങ്ങൾ', 'Excise & Abkari Basics', 'forces', ['excise']),
      PscPlanTopic('വനം, പരിസ്ഥിതി & ആവാസവ്യവസ്ഥ', 'Forest, Ecology & Biodiversity', 'env', ['forest', 'environment']),
      PscPlanTopic('തീപിടുത്ത സുരക്ഷ & പ്രഥമശുശ്രൂഷ', 'Fire Safety & First Aid', 'forces', ['fire', 'firstaid']),
      PscPlanTopic('കേരള നവോത്ഥാന നായകർ', 'Kerala Renaissance Leaders', 'ren', ['leaders', 'sng', 'ayyankali']),
      PscPlanTopic('ഇന്ത്യൻ സ്വാതന്ത്ര്യ സമരം (1857–1947)', 'Indian Freedom Struggle', 'inh', ['freedom']),
      PscPlanTopic('ഇന്ത്യൻ ഭൂമിശാസ്ത്രം: നദികളും പർവ്വതങ്ങളും', 'Indian Rivers & Mountains', 'igeo', ['rivers_india', 'mountains']),
      PscPlanTopic('ഭൗതികശാസ്ത്രം: ബലം, ചലനം & പ്രകാശം', 'Physics: Force, Motion & Light', 'phy', ['motion', 'light']),
      PscPlanTopic('രസതന്ത്രം: ആസിഡുകൾ & ലോഹങ്ങൾ', 'Chemistry: Acids & Metals', 'chem', ['acids', 'metals']),
      PscPlanTopic('ജീവശാസ്ത്രം: രക്തചംക്രമണവും രോഗങ്ങളും', 'Biology: Blood & Diseases', 'bio', ['blood', 'diseases']),
      PscPlanTopic('കണക്ക്: സമയം, ദൂരം & അനുപാതം', 'Maths: Time, Distance & Ratio', 'math', ['speed', 'ratio']),
      PscPlanTopic('മെന്റൽ എബിലിറ്റി & കോഡിംഗ്', 'Mental Ability & Coding', 'reason', ['coding', 'series']),
      PscPlanTopic('ജനറൽ ഇംഗ്ലീഷ്: ടെൻസും പ്രീപോസിഷനും', 'English: Tense & Prepositions', 'en', ['tenses', 'prepositions']),
      PscPlanTopic('+2 പൊതുവിജ്ഞാനം & കായികം', '+2 General Knowledge & Sports', 'gk', ['sports']),
    ],
    'Degree Level': [
      PscPlanTopic('ഭരണഘടന: ആമുഖവും ഷെഡ്യൂളുകളും', 'Preamble & Schedules', 'pol', ['preamble', 'schedules']),
      PscPlanTopic('മൗലികാവകാശങ്ങൾ & റിട്ടുകൾ', 'Fundamental Rights & Writs', 'pol', ['rights', 'writs']),
      PscPlanTopic('കേന്ദ്ര-സംസ്ഥാന ബന്ധങ്ങളും ഭേദഗതികളും', 'Union-State Relations & Amendments', 'pol', ['admin', 'amend']),
      PscPlanTopic('സുപ്രീം കോടതി & ഹൈക്കോടതി', 'Supreme Court & High Court', 'pol', ['judiciary']),
      PscPlanTopic('പഞ്ചായത്തീരാജ് & നഗരപാലിക (73/74)', 'Panchayati Raj & Municipalities', 'pol', ['panchayat']),
      PscPlanTopic('ഇന്ത്യൻ സമ്പദ്‌വ്യവസ്ഥ & നിതി ആയോഗ്', 'Indian Economy & NITI Aayog', 'eco', ['niti', 'plans']),
      PscPlanTopic('ബജറ്റ്, GST & ബാങ്കിംഗ് നയങ്ങൾ', 'Budget, GST & Monetary Policy', 'eco', ['budget', 'gst', 'rbi']),
      PscPlanTopic('ആധുനിക ഇന്ത്യൻ ചരിത്രം: ഗാന്ധിയൻ യുഗം', 'Modern India: Gandhian Era', 'inh', ['gandhi', 'freedom']),
      PscPlanTopic('കേരള ചരിത്രം: പ്രക്ഷോഭങ്ങളും പരിഷ്കാരങ്ങളും', 'Kerala History & Reforms', 'kh', ['travancore', 'kfree']),
      PscPlanTopic('ലോക ഭൂമിശാസ്ത്രവും കാലാവസ്ഥയും', 'World Geography & Climate', 'igeo', ['world']),
      PscPlanTopic('പരിസ്ഥിതി നിയമങ്ങളും കാലാവസ്ഥാ വ്യതിയാനവും', 'Environment Acts & Climate', 'env', ['climate', 'environment']),
      PscPlanTopic('ബഹിരാകാശ ഗവേഷണം (ISRO & DRDO)', 'Space Tech: ISRO & DRDO', 'sci', ['isro', 'space']),
      PscPlanTopic('കമ്പ്യൂട്ടർ, സൈബർ നിയമം & IT', 'IT, Cyber Law & E-Governance', 'it', ['cyber', 'egov', 'computer']),
      PscPlanTopic('ജീവശാസ്ത്രവും ജനിതകശാസ്ത്രവും', 'Biology & Genetics', 'bio', ['genetics', 'hormones', 'cell']),
      PscPlanTopic('സെക്രട്ടേറിയറ്റ് & ഭരണസംവിധാനം', 'Secretariat & Public Admin', 'pol', ['admin', 'officers']),
      PscPlanTopic('ഇന്ത്യൻ പീനൽ കോഡ് & BNS/BNSS', 'BNS, BNSS & Legal Basics', 'law', ['bns']),
      PscPlanTopic('ഡിഗ്രി മെയിൻസ് ഇംഗ്ലീഷ്', 'Degree Mains English', 'en', ['errors', 'voice', 'oneword']),
      PscPlanTopic('ദേശീയ-അന്തർദേശീയ പൊതുവിജ്ഞാനം', 'National & Global General Knowledge', 'gk', ['awards', 'firsts']),
    ],
    'Teaching': [
      PscPlanTopic('പിയാഷെയുടെ വൈജ്ഞാനിക വികാസ ഘട്ടങ്ങൾ', 'Piaget Cognitive Development', 'ped', ['piaget']),
      PscPlanTopic('വൈഗോട്സ്കി (ZPD) & സ്കാഫോൾഡിംഗ്', 'Vygotsky ZPD & Scaffolding', 'ped', ['vygotsky']),
      PscPlanTopic('ലോറൻസ് കോൾബർഗ്: ധാർമ്മിക വികാസം', 'Kohlberg Moral Development', 'ped', ['kohlberg']),
      PscPlanTopic('ബ്ലൂംസ് ടാക്സോണമി & പഠനലക്ഷ്യങ്ങൾ', "Bloom's Taxonomy & Objectives", 'ped', ['bloom']),
      PscPlanTopic('പാവ്‌ലോവ് & സ്കിന്നർ: ബിഹേവിയറിസം', 'Pavlov & Skinner Learning Theories', 'ped', ['behaviour']),
      PscPlanTopic('ഹോവാർഡ് ഗാർഡ്നർ: ബഹുമുഖ ബുദ്ധി', 'Gardner Multiple Intelligences', 'ped', ['gardner']),
      PscPlanTopic('എറിക് എറിക്സൺ: മനോ-സാമൂഹിക വികാസം', 'Erikson Psychosocial Stages', 'ped', ['erikson']),
      PscPlanTopic('വിദ്യാഭ്യാസ അവകാശ നിയമം (RTE 2009)', 'RTE Act 2009 & Child Rights', 'ped', ['rte']),
      PscPlanTopic('NCF 2005 & NEP 2020 പ്രധാന നിർദ്ദേശങ്ങൾ', 'NCF 2005 & NEP 2020', 'ped', ['ncf']),
      PscPlanTopic('ഉൾച്ചേർക്കൽ വിദ്യാഭ്യാസം (Inclusive Ed)', 'Inclusive Education & CWSN', 'ped', ['inclusive']),
      PscPlanTopic('മൂല്യനിർണ്ണയം: CCE & Diagnostic Testing', 'Evaluation: CCE & Testing', 'ped', ['cce']),
      PscPlanTopic('പ്രോജക്ട് & ഡിസ്കവറി രീതികൾ', 'Project & Discovery Methods', 'ped', ['methods']),
      PscPlanTopic('ഭാഷാ പഠന സിദ്ധാന്തങ്ങൾ (Chomsky)', 'Language Acquisition (Chomsky)', 'ped', ['language']),
      PscPlanTopic('മലയാള വ്യാകരണവും അധ്യാപനവും', 'Malayalam Grammar & Pedagogy', 'ml', ['sandhi', 'samasam']),
      PscPlanTopic('ഇംഗ്ലീഷ് വ്യാകരണവും പെഡഗോഗിയും', 'English Grammar & Pedagogy', 'en', ['forms', 'articles', 'errors']),
      PscPlanTopic('ഗണിത-ശാസ്ത്ര അധ്യാപന രീതികൾ', 'Maths & Science Methodology', 'ped', ['methodology']),
      PscPlanTopic('ക്ലാസ് റൂം മാനേജ്മെന്റും ICT-യും', 'Classroom Management & ICT', 'ped', ['classroom']),
      PscPlanTopic('KTET / HSA മാതൃകാ ചോദ്യോത്തരങ്ങൾ', 'KTET / HSA PYQ Sprint', 'ped'),
    ],
    'High Court': [
      PscPlanTopic('ഹൈക്കോടതിയും 5 റിട്ടുകളും (Art 226)', 'High Court & 5 Writs (Art 226)', 'pol', ['judiciary', 'writs']),
      PscPlanTopic('സുപ്രീം കോടതിയും ജുഡീഷ്യൽ റിവ്യൂവും', 'Supreme Court & Judicial Review', 'pol', ['judiciary']),
      PscPlanTopic('മൗലികാവകാശങ്ങളും ഭരണഘടനാ ചികിത്സകളും', 'Fundamental Rights & Remedies', 'pol', ['rights', 'writs']),
      PscPlanTopic('പ്രധാന ലീഗൽ മാക്സിമുകൾ (Legal Maxims)', 'Important Legal Maxims', 'law', ['maxims']),
      PscPlanTopic('ഭരണഘടനാ ഭേദഗതികൾ (42, 44, 73, 86)', 'Key Constitutional Amendments', 'pol', ['amend']),
      PscPlanTopic('ഇന്ത്യൻ പാർലമെന്റും നിയമനിർമ്മാണവും', 'Parliament & Law Making', 'pol', ['lawmaking', 'parliament']),
      PscPlanTopic('പ്രസിഡന്റ്, ഗവർണർ & ഓർഡിനൻസ്', 'President, Governor & Ordinance', 'pol', ['lawmaking', 'officers']),
      PscPlanTopic('അറ്റോർണി ജനറൽ & അഡ്വക്കേറ്റ് ജനറൽ', 'Attorney & Advocate General', 'pol', ['officers']),
      PscPlanTopic('കേരള ഹൈക്കോടതി ചരിത്രവും വിധികളും', 'Kerala High Court Landmarks', 'law', ['khc', 'cases']),
      PscPlanTopic('ഇംഗ്ലീഷ്: Idioms & Phrases', 'English: Idioms & Phrases', 'en', ['idioms']),
      PscPlanTopic('ഇംഗ്ലീഷ്: One-Word Substitutions', 'English: One-Word Substitutions', 'en', ['oneword']),
      PscPlanTopic('ഇംഗ്ലീഷ്: Error Spotting & Voice', 'English: Error Spotting & Voice', 'en', ['errors', 'voice']),
      PscPlanTopic('കമ്പ്യൂട്ടർ & ഓഫീസ് ഓട്ടോമേഷൻ', 'Computer & Office Automation', 'it', ['office', 'computer']),
      PscPlanTopic('ഇന്ത്യൻ സമ്പദ്‌വ്യവസ്ഥ & ബാങ്കിംഗ്', 'Indian Economy & Banking', 'eco', ['rbi', 'gst', 'plans']),
      PscPlanTopic('കേരള നവോത്ഥാനവും സ്വാതന്ത്ര്യ സമരവും', 'Kerala Renaissance & Freedom', 'ren', ['leaders', 'satyagraha']),
      PscPlanTopic('റീസണിംഗ്: സിലോജിസം & പസിലുകൾ', 'Reasoning: Syllogism & Puzzles', 'reason', ['syllogism', 'relations', 'direction']),
      PscPlanTopic('അരിത്‌മെറ്റിക്: ലാഭനഷ്ടം & പലിശ', 'Arithmetic: Profit, Loss & SI/CI', 'math', ['profit', 'si', 'percent']),
      PscPlanTopic('ഹൈക്കോടതി: പ്രധാന വിധികളും നിയമങ്ങളും', 'Landmark Verdicts & New Laws', 'law', ['cases', 'bns']),
    ],
    'Kerala Bank': [
      PscPlanTopic('കേരള സഹകരണ നിയമം 1969 അടിസ്ഥാനം', 'Kerala Co-op Societies Act 1969', 'bank', ['coopact']),
      PscPlanTopic('കേരള ബാങ്ക് രൂപീകരണവും ഘടനയും', 'Kerala Bank Formation & Structure', 'bank', ['keralabank']),
      PscPlanTopic('സഹകരണ തത്വങ്ങൾ (ICA 1995)', 'Co-operative Principles (ICA)', 'bank', ['principles']),
      PscPlanTopic('സഹകരണ സംഘങ്ങളുടെ രജിസ്ട്രേഷൻ & ബൈലോ', 'Registration & Bye-laws', 'bank', ['coopact', 'keralabank']),
      PscPlanTopic('റിസർവ് ബാങ്ക് (RBI) & മോണിറ്ററി പോളിസി', 'RBI & Monetary Policy', 'bank', ['rbi']),
      PscPlanTopic('NABARD, NCDC & അപെക്സ് ബാങ്കുകൾ', 'NABARD, NCDC & Apex Banks', 'bank', ['nabard']),
      PscPlanTopic('Negotiable Instruments Act (Cheque/DD)', 'NI Act: Cheque, Draft & Endorsement', 'bank', ['niact']),
      PscPlanTopic('ബാങ്കിംഗ്: KYC, AML, NEFT & RTGS', 'Banking: KYC, NEFT, RTGS & UPI', 'bank', ['payments']),
      PscPlanTopic('അക്കൗണ്ടൻസി: ജേണൽ & ലെഡ്ജർ', 'Accountancy: Journal & Ledger', 'acc', ['journal']),
      PscPlanTopic('ട്രയൽ ബാലൻസും ബാലൻസ് ഷീറ്റും', 'Trial Balance & Balance Sheet', 'acc', ['trialbalance']),
      PscPlanTopic('ഓഡിറ്റിംഗും സഹകരണ ഓഡിറ്റും', 'Auditing & Co-op Audit', 'acc', ['audit']),
      PscPlanTopic('ബേസൽ മാനദണ്ഡങ്ങളും NPA-യും', 'Basel Norms & NPA Management', 'bank', ['npa']),
      PscPlanTopic('കേരളത്തിലെ സഹകരണ പ്രസ്ഥാന ചരിത്രം', 'History of Co-op in Kerala', 'bank', ['coophistory']),
      PscPlanTopic('ക്വാണ്ടിറ്റേറ്റീവ് ആപ്റ്റിറ്റ്യൂഡ്: % & അനുപാതം', 'Quant: Percentage & Ratio', 'math', ['percent', 'ratio']),
      PscPlanTopic('പലിശ കണക്കുകൾ (SI & CI)', 'Simple & Compound Interest', 'math', ['si']),
      PscPlanTopic('ബാങ്കിംഗ് ഇംഗ്ലീഷ് & വൊക്കാബുലറി', 'Banking English & Vocabulary', 'en', ['synonyms', 'idioms', 'oneword']),
      PscPlanTopic('കമ്പ്യൂട്ടർ & ഡിജിറ്റൽ ബാങ്കിംഗ്', 'Computer & Digital Banking Basics', 'it', ['computer', 'egov', 'cyber']),
      PscPlanTopic('കേരള ബാങ്ക് മാതൃകാ ചോദ്യങ്ങൾ', 'Kerala Bank PYQ Practice', 'bank'),
    ],
    'Devaswom': [
      PscPlanTopic('കേരളത്തിലെ 5 ദേവസ്വം ബോർഡുകൾ', '5 Devaswom Boards of Kerala', 'dev', ['boards']),
      PscPlanTopic('തിരുവിതാംകൂർ-കൊച്ചി ദേവസ്വം ആക്ട് 1950', 'Travancore-Cochin Devaswom Act', 'dev', ['act']),
      PscPlanTopic('ഗുരുവായൂർ & കൂടൽമാണിക്യം ദേവസ്വം', 'Guruvayur & Koodalmanikyam', 'dev', ['guruvayur']),
      PscPlanTopic('കേരളത്തിലെ പ്രധാന ക്ഷേത്രങ്ങളും വാസ്തുവിദ്യയും', 'Kerala Temple Architecture', 'dev', ['temples']),
      PscPlanTopic('ക്ഷേത്രകലകൾ: കഥകളി & കൂടിയാട്ടം', 'Kathakali & Koodiyattam', 'arts', ['kathakali', 'koodiyattam']),
      PscPlanTopic('തുള്ളൽ, മോഹിനിയാട്ടം & തെയ്യം', 'Thullal, Mohiniyattam & Theyyam', 'arts', ['thullal']),
      PscPlanTopic('വാദ്യകലകളും ഉത്സവങ്ങളും (തൃശൂർ പൂരം)', 'Temple Percussion & Festivals', 'arts', ['festivals']),
      PscPlanTopic('ക്ഷേത്രപ്രവേശന വിളംബരവും സത്യാഗ്രഹങ്ങളും', 'Temple Entry & Satyagrahas', 'ren', ['temple_entry', 'satyagraha']),
      PscPlanTopic('കേരള നവോത്ഥാന നായകർ', 'Kerala Renaissance Leaders', 'ren', ['leaders', 'sng']),
      PscPlanTopic('കേരളത്തിലെ നദികളും ജില്ലകളും', 'Rivers & Districts of Kerala', 'kgeo', ['rivers', 'districts']),
      PscPlanTopic('ഇന്ത്യൻ ഭരണഘടനയും മൗലികാവകാശങ്ങളും', 'Constitution & Fundamental Rights', 'pol', ['rights', 'preamble']),
      PscPlanTopic('കേരള സാഹിത്യവും പുരസ്കാരങ്ങളും', 'Malayalam Literature & Awards', 'ml', ['literature']),
      PscPlanTopic('ലളിതഗണിതം: ഭിന്നസംഖ്യകളും ശതമാനവും', 'Simple Maths: Fractions & %', 'math', ['fractions', 'percent']),
      PscPlanTopic('ശരാശരി, പ്രായം & അനുപാത കണക്കുകൾ', 'Average, Age & Ratio', 'math', ['average', 'ratio']),
      PscPlanTopic('ഇംഗ്ലീഷ് വ്യാകരണം & പദസമ്പത്ത്', 'English Grammar & Vocabulary', 'en', ['tenses', 'synonyms']),
      PscPlanTopic('മലയാളം: സന്ധി, സമാസം & പര്യായം', 'Malayalam Grammar Basics', 'ml', ['sandhi', 'samasam', 'paryayam']),
      PscPlanTopic('ജനറൽ സയൻസ് & ആരോഗ്യം', 'General Science & Health', 'bio', ['vitamins', 'diseases', 'body']),
      PscPlanTopic('ദേവസ്വം LDC / OA മാതൃകാ ചോദ്യങ്ങൾ', 'Devaswom PYQ Practice', 'dev'),
    ],
    'Driver': [
      PscPlanTopic('മോട്ടോർ വാഹന നിയമം 1988 & 2019', 'Motor Vehicles Act 1988 & 2019', 'mv', ['act']),
      PscPlanTopic('നിർബന്ധിത ട്രാഫിക് ചിഹ്നങ്ങൾ (Mandatory)', 'Mandatory Traffic Signs (Circle)', 'mv', ['signs']),
      PscPlanTopic('മുന്നറിയിപ്പ് ചിഹ്നങ്ങൾ (Cautionary)', 'Cautionary Traffic Signs (Triangle)', 'mv', ['signs']),
      PscPlanTopic('വിവരദായക ചിഹ്നങ്ങൾ (Informatory)', 'Informatory Signs (Rectangle)', 'mv', ['signs']),
      PscPlanTopic('ട്രാഫിക് ലൈറ്റുകളും ഹാൻഡ് സിഗ്നലുകളും', 'Traffic Lights & Hand Signals', 'mv', ['lights']),
      PscPlanTopic('ഡ്രൈവിംഗ് ലൈസൻസ് & പെർമിറ്റ് നിയമങ്ങൾ', 'License, RC & Permit Rules', 'mv', ['license']),
      PscPlanTopic('റോഡ് സുരക്ഷയും സ്പീഡ് ലിമിറ്റുകളും', 'Road Safety & Speed Limits', 'mv', ['safety']),
      PscPlanTopic('അപകട സാഹചര്യങ്ങളിലെ പ്രഥമശുശ്രൂഷ', 'First Aid in Road Accidents', 'mv', ['firstaid']),
      PscPlanTopic('എൻജിൻ: 4-സ്ട്രോക്ക് പെട്രോൾ & ഡീസൽ', '4-Stroke Petrol & Diesel Engines', 'auto', ['engine']),
      PscPlanTopic('കൂളിംഗ് & ലൂബ്രിക്കേഷൻ സിസ്റ്റം', 'Cooling & Lubrication Systems', 'auto', ['cooling']),
      PscPlanTopic('ക്ലച്ച്, ഗിയർബോക്സ് & ഡിഫറൻഷ്യൽ', 'Clutch, Gearbox & Differential', 'auto', ['transmission']),
      PscPlanTopic('ബ്രേക്ക് സിസ്റ്റം (Hydraulic, Air & ABS)', 'Brakes: Hydraulic, Air & ABS', 'auto', ['brakes']),
      PscPlanTopic('ബാറ്ററി, അൾട്ടർനേറ്റർ & ഇലക്ട്രിക്കൽസ്', 'Battery & Vehicle Electricals', 'auto', ['electrical']),
      PscPlanTopic('ടയർ, സസ്പെൻഷൻ & സ്റ്റിയറിംഗ്', 'Tyres, Suspension & Steering', 'auto', ['tyres']),
      PscPlanTopic('ഇന്ധനക്ഷമതയും വാഹന പരിപാലനവും', 'Fuel Efficiency & Maintenance', 'auto', ['maintenance']),
      PscPlanTopic('കേരളത്തിലെ ദേശീയപാതകളും ജില്ലകളും', 'Kerala Highways & Districts', 'kgeo', ['highways', 'districts']),
      PscPlanTopic('അടിസ്ഥാന ഗതാഗത നിയമങ്ങൾ & പിഴകൾ', 'Traffic Penalties & Rules', 'mv', ['penalty', 'act']),
      PscPlanTopic('ഡ്രൈവർ PSC മുൻവർഷ ചോദ്യങ്ങൾ', 'Driver PSC PYQ Sprint', 'mv'),
    ],
    'SSC & RRB': [
      PscPlanTopic('ഇന്ത്യൻ റെയിൽവേ സോണുകളും ചരിത്രവും', 'Indian Railway Zones & History', 'rail', ['zones', 'history']),
      PscPlanTopic('വേഗത, ദൂരം & ട്രെയിൻ കണക്കുകൾ', 'Speed, Distance & Train Maths', 'math', ['speed', 'train']),
      PscPlanTopic('ശതമാനവും ലാഭ-നഷ്ടവും (Percentage/Profit)', 'Percentage, Profit & Loss', 'math', ['percent', 'profit']),
      PscPlanTopic('അനുപാതവും മിശ്രിതങ്ങളും (Ratio & Mixture)', 'Ratio, Proportion & Mixture', 'math', ['ratio']),
      PscPlanTopic('സമയവും പ്രവൃത്തിയും (Time & Work)', 'Time & Work Shortcuts', 'math', ['work']),
      PscPlanTopic('സാധാരണ & കൂട്ടുപലിശ (SI & CI)', 'Simple & Compound Interest', 'math', ['si']),
      PscPlanTopic('നമ്പർ സീരീസും കോഡിംഗ്-ഡീകോഡിംഗും', 'Number Series & Coding', 'reason', ['series', 'coding']),
      PscPlanTopic('സിലോജിസം, വെൻ ഡയഗ്രം & അനലോഗി', 'Syllogism, Venn & Analogy', 'reason', ['syllogism', 'analogy', 'oddone']),
      PscPlanTopic('ബ്ലഡ് റിലേഷൻസ് & ദിശാബോധം', 'Blood Relations & Direction', 'reason', ['relations', 'direction']),
      PscPlanTopic('ഭൗതികശാസ്ത്രം: യൂണിറ്റുകൾ & ചലനം', 'Physics: SI Units & Motion', 'phy', ['units', 'motion']),
      PscPlanTopic('രസതന്ത്രം: പീരിയോഡിക് ടേബിൾ & ആസിഡ്', 'Chemistry: Periodic Table', 'chem', ['elements', 'acids']),
      PscPlanTopic('ജീവശാസ്ത്രം: കോശം & മനുഷ്യശരീരം', 'Biology: Cell & Human Body', 'bio', ['cell', 'body']),
      PscPlanTopic('ഇന്ത്യൻ ചരിത്രം: സിന്ധു മുതൽ സ്വാതന്ത്ര്യം വരെ', 'Indian History Capsule', 'inh', ['ancient', 'medieval', 'freedom']),
      PscPlanTopic('ഇന്ത്യൻ ഭൂമിശാസ്ത്രവും നദികളും', 'Indian Geography & Rivers', 'igeo', ['rivers_india', 'states']),
      PscPlanTopic('ഇന്ത്യൻ ഭരണഘടനയും പാർലമെന്റും', 'Indian Polity & Parliament', 'pol', ['parliament', 'articles']),
      PscPlanTopic('ഇംഗ്ലീഷ്: Synonyms, Antonyms & Idioms', 'English Vocab & Idioms', 'en', ['synonyms', 'antonyms', 'idioms']),
      PscPlanTopic('ഇംഗ്ലീഷ്: Grammar & Usage', 'English Grammar & Usage', 'en', ['errors', 'tenses', 'voice']),
      PscPlanTopic('SSC & RRB സ്റ്റാറ്റിക് GK', 'SSC & RRB Static GK', 'gk'),
    ],
    'Foundation': [
      PscPlanTopic('SCERT: സൗരയൂഥവും ഭൂമിയും', 'SCERT: Solar System & Earth', 'sci', ['solar']),
      PscPlanTopic('SCERT: ഇന്ത്യൻ സംസ്ഥാനങ്ങളും നദികളും', 'SCERT: Indian States & Rivers', 'igeo', ['states', 'rivers_india']),
      PscPlanTopic('SCERT: കേരളത്തിന്റെ അടിസ്ഥാന വിവരങ്ങൾ', 'SCERT: Kerala Basic Facts', 'kgeo', ['districts', 'symbols']),
      PscPlanTopic('SCERT: സസ്യലോകവും പ്രകാശസംശ്ലേഷണവും', 'SCERT: Plants & Photosynthesis', 'bio', ['plants']),
      PscPlanTopic('SCERT: മനുഷ്യശരീരവും പോഷകങ്ങളും', 'SCERT: Human Body & Nutrition', 'bio', ['body', 'vitamins']),
      PscPlanTopic('SCERT: ദ്രവ്യവും ഊർജ്ജവും', 'SCERT: Matter & Energy', 'phy', ['energy', 'units']),
      PscPlanTopic('SCERT: ഇന്ത്യൻ സ്വാതന്ത്ര്യ സമര കഥ', 'SCERT: Freedom Struggle Story', 'inh', ['freedom']),
      PscPlanTopic('SCERT: ഭരണഘടനയുടെ അടിസ്ഥാന പാഠങ്ങൾ', 'SCERT: Constitution Basics', 'pol', ['preamble', 'basics']),
      PscPlanTopic('English: Parts of Speech', 'English: Parts of Speech', 'en', ['forms']),
      PscPlanTopic('English: Tenses Made Easy', 'English: Tenses Made Easy', 'en', ['tenses']),
      PscPlanTopic('English: Articles & Prepositions', 'English: Articles & Prepositions', 'en', ['articles', 'prepositions']),
      PscPlanTopic('English: Active & Passive Voice', 'English: Active & Passive Voice', 'en', ['voice']),
      PscPlanTopic('Maths: സംഖ്യകളും ഭിന്നസംഖ്യകളും', 'Maths: Numbers & Fractions', 'math', ['fractions']),
      PscPlanTopic('Maths: LCM, HCF & ദശാംശം', 'Maths: LCM, HCF & Decimals', 'math', ['lcm', 'fractions']),
      PscPlanTopic('Maths: ശതമാനം & ശരാശരി', 'Maths: Percentage & Average', 'math', ['percent', 'average']),
      PscPlanTopic('Maths: അനുപാതം & പ്രായം', 'Maths: Ratio & Age Problems', 'math', ['ratio']),
      PscPlanTopic('Reasoning: ശ്രേണികളും പാറ്റേണുകളും', 'Reasoning: Series & Patterns', 'reason', ['series', 'oddone']),
      PscPlanTopic('SCERT ഫൗണ്ടേഷൻ റിവിഷൻ ക്വിസ്', 'Foundation Revision Quiz', mixedSubject),
    ],
  };

  // ───────────────────────── Phases (6 × 15 days) ─────────────────────────

  static const Map<String, List<PscPlanPhase>> _phases = {
    '10th Level': [
      PscPlanPhase('കേരള ചരിത്രം & നവോത്ഥാനം', 'Kerala History & Renaissance', [0, 1]),
      PscPlanPhase('സ്വാതന്ത്ര്യ സമരം & ഭരണഘടന', 'Freedom Struggle & Constitution', [2, 3, 4]),
      PscPlanPhase('കേരള-ഇന്ത്യൻ ഭൂമിശാസ്ത്രം', 'Kerala & Indian Geography', [5, 6, 7]),
      PscPlanPhase('പൊതുശാസ്ത്രം', 'General Science', [8, 9, 10, 11]),
      PscPlanPhase('ഗണിതം, ഭാഷ & IT', 'Arithmetic, Language & IT', [13, 14, 15, 16, 12]),
      PscPlanPhase('റാങ്ക് മേക്കർ റിവിഷൻ', 'Rank-Maker Revision', [17, 0, 3, 10]),
    ],
    'LDC Mains': [
      PscPlanPhase('കേരള ചരിത്രം & നവോത്ഥാനം', 'Kerala History & Renaissance', [0, 1]),
      PscPlanPhase('ദേശീയ പ്രസ്ഥാനം & ഭരണഘടന', 'National Movement & Constitution', [2, 3, 4]),
      PscPlanPhase('ഭൂമിശാസ്ത്രം & സമ്പദ്‌വ്യവസ്ഥ', 'Geography & Economy', [5, 6, 7]),
      PscPlanPhase('ശാസ്ത്രം & കമ്പ്യൂട്ടർ', 'Science & Computer', [8, 9, 10, 11]),
      PscPlanPhase('ഗണിതം, റീസണിംഗ് & ഭാഷ', 'Maths, Reasoning & Language', [12, 13, 14, 15, 16]),
      PscPlanPhase('റാങ്ക് മേക്കർ റിവിഷൻ', 'Rank-Maker Revision', [17, 3, 7, 11]),
    ],
    '7th Level': [
      PscPlanPhase('കേരള ചരിത്രം & നവോത്ഥാനം', 'Kerala Renaissance Basics', [6, 7, 8, 0]),
      PscPlanPhase('ഭരണഘടന & ഇന്ത്യ', 'Constitution & India', [10, 9]),
      PscPlanPhase('കേരള ഭൂമിശാസ്ത്രം', 'Kerala Geography', [1, 2, 3, 4, 5]),
      PscPlanPhase('പൊതുശാസ്ത്രം', 'General Science', [11, 12, 13, 14]),
      PscPlanPhase('ലളിതഗണിതം', 'Simple Arithmetic', [15, 0, 1]),
      PscPlanPhase('LGS റിവിഷൻ & GK', 'LGS Revision & GK', [16, 17, 8, 13]),
    ],
    'Plus Two (+2)': [
      PscPlanPhase('ഭരണഘടന & പോളിറ്റി', 'Constitution & Polity', [0, 2, 3]),
      PscPlanPhase('യൂണിഫോം സേനകൾ & നിയമങ്ങൾ', 'Uniformed Forces & Laws', [4, 5, 7]),
      PscPlanPhase('വനം & ഭൂമിശാസ്ത്രം', 'Forest & Geography', [1, 6, 10]),
      PscPlanPhase('പൊതുശാസ്ത്രം', 'General Science', [11, 12, 13]),
      PscPlanPhase('ഗണിതം, റീസണിംഗ് & ഇംഗ്ലീഷ്', 'Maths, Reasoning & English', [14, 15, 16]),
      PscPlanPhase('ചരിത്രം & റാങ്ക് മേക്കർ', 'History & Rank-Maker', [8, 9, 17, 4]),
    ],
    'Degree Level': [
      PscPlanPhase('ഭരണഘടന', 'Indian Constitution', [0, 1, 2, 3, 4]),
      PscPlanPhase('ആധുനിക ഇന്ത്യ & കേരള ചരിത്രം', 'Modern India & Kerala History', [7, 8]),
      PscPlanPhase('സമ്പദ്‌വ്യവസ്ഥ & ഭൂമിശാസ്ത്രം', 'Economy, Budget & Geography', [5, 6, 9]),
      PscPlanPhase('ശാസ്ത്രം, സാങ്കേതികം & പരിസ്ഥിതി', 'Science, Tech & Environment', [10, 11, 12, 13]),
      PscPlanPhase('ഇംഗ്ലീഷ്, ഭരണം & നിയമം', 'English, Admin & Legal GK', [16, 14, 15]),
      PscPlanPhase('മെയിൻസ് റാങ്ക് മേക്കർ', 'Mains Rank-Maker', [17, 2, 6, 11]),
    ],
    'Teaching': [
      PscPlanPhase('ശിശു വികാസം', 'Child Development', [0, 1, 2, 6]),
      PscPlanPhase('വിദ്യാഭ്യാസ മനഃശാസ്ത്രം', 'Educational Psychology & Inclusion', [4, 5, 9]),
      PscPlanPhase('വിഷയാധിഷ്ഠിത അധ്യാപനം', 'Subject Pedagogy', [13, 14, 15]),
      PscPlanPhase('അധ്യാപന രീതികളും മൂല്യനിർണ്ണയവും', 'Methods & Evaluation', [3, 10, 11]),
      PscPlanPhase('ഭാഷാ പഠനം', 'Language Proficiency', [12, 13, 14]),
      PscPlanPhase('KTET / HSA റാങ്ക് മേക്കർ', 'KTET / HSA Rank-Maker', [17, 7, 8, 16]),
    ],
    'High Court': [
      PscPlanPhase('ഭരണഘടന & നീതിന്യായം', 'Constitution & Judiciary', [0, 1, 2, 4]),
      PscPlanPhase('നിയമം & ലീഗൽ GK', 'Law & Legal GK', [3, 8, 17, 7]),
      PscPlanPhase('പാർലമെന്റ് & എക്സിക്യൂട്ടീവ്', 'Parliament & Executive', [5, 6]),
      PscPlanPhase('ഇംഗ്ലീഷ്', 'General English', [9, 10, 11]),
      PscPlanPhase('കമ്പ്യൂട്ടർ, സമ്പദ്‌വ്യവസ്ഥ & ആപ്റ്റിറ്റ്യൂഡ്', 'Computer, Economy & Aptitude', [12, 13, 15, 16]),
      PscPlanPhase('ചരിത്രം & റാങ്ക് മേക്കർ', 'History & Rank-Maker', [14, 17, 3, 0]),
    ],
    'Kerala Bank': [
      PscPlanPhase('സഹകരണ നിയമം', 'Co-operative Act & Kerala Bank', [0, 1, 3]),
      PscPlanPhase('ബാങ്കിംഗ് അടിസ്ഥാനം', 'Banking, RBI, NABARD & NI Act', [4, 5, 6, 7]),
      PscPlanPhase('അക്കൗണ്ടൻസി & ഓഡിറ്റ്', 'Accountancy, Audit & Principles', [8, 9, 10, 2]),
      PscPlanPhase('ക്വാണ്ടിറ്റേറ്റീവ് ആപ്റ്റിറ്റ്യൂഡ്', 'Quantitative Aptitude', [13, 14]),
      PscPlanPhase('ഇംഗ്ലീഷ് & IT', 'English & IT', [15, 16]),
      PscPlanPhase('കേരള ബാങ്ക് റാങ്ക് മേക്കർ', 'Kerala Bank Rank-Maker', [17, 11, 12, 6]),
    ],
    'Devaswom': [
      PscPlanPhase('ദേവസ്വം ബോർഡുകൾ & ക്ഷേത്രങ്ങൾ', 'Devaswom Boards & Temples', [0, 1, 2, 3]),
      PscPlanPhase('കേരള കലകളും സാഹിത്യവും', 'Kerala Arts, Literature & Heritage', [4, 5, 6, 11]),
      PscPlanPhase('കേരള ചരിത്രം & നവോത്ഥാനം', 'Kerala History & Renaissance', [7, 8]),
      PscPlanPhase('ഭരണഘടന & ശാസ്ത്രം', 'Constitution & General Science', [10, 16]),
      PscPlanPhase('ഗണിതം, ഇംഗ്ലീഷ് & മലയാളം', 'Arithmetic, English & Malayalam', [12, 13, 14, 15]),
      PscPlanPhase('ദേവസ്വം റാങ്ക് മേക്കർ', 'Devaswom Rank-Maker', [17, 9, 0, 4]),
    ],
    'Driver': [
      PscPlanPhase('മോട്ടോർ വാഹന നിയമം', 'Motor Vehicles Act & Rules', [0, 5, 16]),
      PscPlanPhase('ട്രാഫിക് ചിഹ്നങ്ങൾ', 'Traffic Signs & Signals', [1, 2, 3, 4]),
      PscPlanPhase('ഓട്ടോമൊബൈൽ എഞ്ചിനീയറിംഗ്', 'Automobile Engineering', [8, 9, 10, 11, 12, 13, 14]),
      PscPlanPhase('റോഡ് സുരക്ഷ & പ്രഥമശുശ്രൂഷ', 'Road Safety & First Aid', [6, 7]),
      PscPlanPhase('കേരള ഭൂമിശാസ്ത്രം & GK', 'Kerala Geography & GK', [15, 16]),
      PscPlanPhase('ഡ്രൈവർ റാങ്ക് മേക്കർ', 'Driver Rank-Maker', [17, 0, 1, 11]),
    ],
    'SSC & RRB': [
      PscPlanPhase('ക്വാണ്ടിറ്റേറ്റീവ് ആപ്റ്റിറ്റ്യൂഡ്', 'Quantitative Aptitude', [2, 3]),
      PscPlanPhase('അരിത്‌മെറ്റിക് സ്പീഡ്', 'Arithmetic Speed', [1, 4, 5]),
      PscPlanPhase('റീസണിംഗ്', 'General Intelligence & Reasoning', [6, 7, 8]),
      PscPlanPhase('പൊതുശാസ്ത്രം', 'General Science', [9, 10, 11]),
      PscPlanPhase('പോളിറ്റി, ചരിത്രം & റെയിൽവേ', 'Polity, History & Railways', [0, 12, 13, 14]),
      PscPlanPhase('CBT മോക്ക് സ്പ്രിന്റ്', 'CBT Mock Sprint', [15, 16, 17, 1]),
    ],
    'Foundation': [
      PscPlanPhase('ഭൂമിയും കേരളവും', 'Earth & Kerala Basics', [0, 1, 2]),
      PscPlanPhase('അടിസ്ഥാന ശാസ്ത്രം', 'Basic Science', [3, 4, 5]),
      PscPlanPhase('ചരിത്രം & പൗരധർമ്മം', 'History & Civics', [6, 7]),
      PscPlanPhase('ഇംഗ്ലീഷ് അടിസ്ഥാനം', 'English Basics', [8, 9, 10, 11]),
      PscPlanPhase('ഗണിതം & റീസണിംഗ്', 'Maths & Reasoning', [12, 13, 14, 15, 16]),
      PscPlanPhase('റിവിഷൻ', 'Foundation Revision', [17, 2, 4, 9]),
    ],
  };
}
