// Kerala PSC Day 1 — Detailed Kerala History Chapter Data (Chapters 1–18)
// Used exclusively by [PscDay1KeralaHistoryFlamePage] for the Flame-powered
// interactive history explorer & reader.

class KeralaHistoryScroll {
  final String badge;
  final String titleMl;
  final String titleEn;
  final String eraYear;
  final String storyMl;
  final String storyEn;
  final String pscTipMl;

  const KeralaHistoryScroll({
    required this.badge,
    required this.titleMl,
    required this.titleEn,
    required this.eraYear,
    required this.storyMl,
    required this.storyEn,
    required this.pscTipMl,
  });
}

class KeralaHistoryQuizQ {
  final String questionMl;
  final String questionEn;
  final List<String> options;
  final int correctIndex;
  final String explanationMl;

  const KeralaHistoryQuizQ({
    required this.questionMl,
    required this.questionEn,
    required this.options,
    required this.correctIndex,
    required this.explanationMl,
  });
}

class KeralaHistoryChapterData {
  final int chapter;
  final String titleMl;
  final String titleEn;
  final String subtitleMl;
  final List<KeralaHistoryScroll> scrolls;
  final List<KeralaHistoryQuizQ> quiz;

  const KeralaHistoryChapterData({
    required this.chapter,
    required this.titleMl,
    required this.titleEn,
    required this.subtitleMl,
    required this.scrolls,
    required this.quiz,
  });
}

class PscDay1KeralaHistoryData {
  static KeralaHistoryChapterData getChapter(int chapter) {
    final c = chapter.clamp(1, 18);
    return _chapters[c - 1];
  }

  static const List<KeralaHistoryChapterData> _chapters = [
    // Chapter 1
    KeralaHistoryChapterData(
      chapter: 1,
      titleMl: 'പ്രാചീന കേരളം & ശിലായുഗം',
      titleEn: 'Ancient Kerala & Stone Age',
      subtitleMl: 'എടക്കൽ ഗുഹകൾ, മഹാശിലായുഗ സ്മാരകങ്ങൾ, പരശുരാമ ഐതിഹ്യം',
      scrolls: [
        KeralaHistoryScroll(
          badge: '📜 Scroll 1',
          titleMl: 'ശിലായുഗവും എടക്കൽ ഗുഹകളും',
          titleEn: 'Prehistoric Kerala & Edakkal Caves',
          eraYear: '6000 BCE – 1000 BCE',
          storyMl:
              'കേരളത്തിലെ മനുഷ്യവാസത്തിന്റെ ഏറ്റവും പഴക്കമുള്ള തെളിവുകൾ വയനാട്ടിലെ അമ്പുകുത്തി മലയിലെ എടക്കൽ ഗുഹകളിൽ നിന്നാണ് ലഭിച്ചത്. നവീന ശിലായുഗത്തിലെ (Neolithic Age) ചിത്രലിപികൾ ഇവിടെ കൊത്തിവെച്ചിരിക്കുന്നു. 1890-ൽ മലബാർ പോലീസ് സൂപ്രണ്ടായിരുന്ന ഫ്രെഡ് ഫോസെറ്റാണ് (Fred Fawcett) എടക്കൽ ഗുഹകൾ ലോകത്തിന് മുന്നിൽ കണ്ടെത്തിയത്.',
          storyEn:
              'The earliest evidence of human settlement in Kerala comes from the Edakkal Caves in Wayanad (Ambukuthi Hills). Its Neolithic petroglyphs were discovered in 1890 by Fred Fawcett, then Malabar Police Superintendent.',
          pscTipMl:
              'PSC Tip: കേരളത്തിൽ പ്രാചീന ശിലായുഗ അവശിഷ്ടങ്ങൾ ആദ്യം കണ്ടെത്തിയത് പാലക്കാട് (കാഞ്ഞിരപ്പുഴ) ഭാഗത്താണ്; മറയൂരിൽ മുനിയറകൾ (Dolmens) കാണപ്പെടുന്നു.',
        ),
        KeralaHistoryScroll(
          badge: '🪨 Scroll 2',
          titleMl: 'മഹാശിലായുഗ സ്മാരകങ്ങൾ (Megaliths)',
          titleEn: 'Megalithic Monuments of Kerala',
          eraYear: '1000 BCE – 300 CE',
          storyMl:
              'കേരളത്തിൽ ഇരുമ്പുയുഗം അഥവാ മഹാശിലായുഗ സംസ്കാരം വളരെ സമ്പന്നമായിരുന്നു. നന്നങ്ങാടി (Urn Burials), കുടക്കല്ല് (Umbrella Stones), തൊപ്പിക്കല്ല് (Hat Stones), മുനിയറ (Dolmens), കൽവൃത്തങ്ങൾ എന്നിവ പ്രധാന ശവസംസ്കാര സ്മാരകങ്ങളാണ്. തൃശൂരിലെ അരിയന്നൂർ, ചേരമങ്ങാട് എന്നിവിടങ്ങളിൽ കുടക്കല്ലുകൾ ധാരാളമായി കാണാം.',
          storyEn:
              'Kerala had a rich Megalithic / Iron Age culture featuring Nannangadi (urn burials), Kudakkallu (umbrella stones), Thoppikkallu (hat stones), and Muniyara (dolmens). Ariyannur and Cheramangad in Thrissur are famous sites.',
          pscTipMl:
              'PSC Tip: തൃശൂരിലെ പോർക്കളം, പാലക്കാട്ടെ മലമ്പുഴ, ഇടുക്കിയിലെ മറയൂർ എന്നിവ മഹാശിലായുഗ കേന്ദ്രങ്ങളായി ആവർത്തിച്ച് ചോദിക്കാറുണ്ട്.',
        ),
        KeralaHistoryScroll(
          badge: '🌊 Scroll 3',
          titleMl: 'ഐതിഹ്യങ്ങളും ഭൂമിശാസ്ത്രവും',
          titleEn: 'Legends & Early Geography',
          eraYear: 'Early Era',
          storyMl:
              'കേരളോല്പത്തി പ്രകാരം പരശുരാമൻ മഴുവെറിഞ്ഞ് ഗോകർണം മുതൽ കന്യാകുമാരി വരെയുള്ള ഭൂമി കടലിൽ നിന്ന് വീണ്ടെടുത്തു എന്നാണ് ഐതിഹ്യം. അശോകന്റെ രണ്ടാം ശിലാശാസനത്തിൽ (ഗിർനാർ ശാസനം) കേരളത്തെ "കേരളപുത്ര" (Keralaputra / Cheras) എന്നാണ് പരാമർശിച്ചിരിക്കുന്നത്.',
          storyEn:
              'According to Keralolpathi, Parasurama reclaimed the land from Gokarnam to Kanyakumari. Emperor Ashoka’s 2nd Rock Edict refers to Kerala as "Keralaputra".',
          pscTipMl:
              'PSC Tip: അശോകന്റെ ശിലാശാസനത്തിൽ പരാമർശിക്കുന്ന കേരളത്തിലെ രാജവംശം = കേരളപുത്ര (ചേരന്മാർ).',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'എടക്കൽ ഗുഹകൾ കണ്ടെത്തിയ ബ്രിട്ടീഷ് ഉദ്യോഗസ്ഥൻ ആര്?',
          questionEn: 'Who discovered the Edakkal Caves in 1890?',
          options: ['ഫ്രെഡ് ഫോസെറ്റ്', 'വില്യം ലോഗൻ', 'ഹെർമൻ ഗുണ്ടർട്ട്'],
          correctIndex: 0,
          explanationMl:
              '1890-ൽ ഫ്രെഡ് ഫോസെറ്റാണ് വയനാട്ടിലെ എടക്കൽ ഗുഹകൾ കണ്ടെത്തിയത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'അശോകന്റെ രണ്ടാം ശിലാശാസനത്തിൽ കേരളം ഏത് പേരിലാണ് അറിയപ്പെട്ടത്?',
          questionEn: 'How was Kerala mentioned in Ashoka’s 2nd Rock Edict?',
          options: ['മൂഷികവംശം', 'കേരളപുത്ര', 'മാഹോദയപുരം'],
          correctIndex: 1,
          explanationMl:
              'അശോകന്റെ 2-ാം ശിലാശാസനത്തിൽ "കേരളപുത്ര" എന്നാണ് രേഖപ്പെടുത്തിയിരിക്കുന്നത്.',
        ),
      ],
    ),

    // Chapter 2
    KeralaHistoryChapterData(
      chapter: 2,
      titleMl: 'സംഘകാലം & ചേര സാമ്രാജ്യം',
      titleEn: 'Sangam Age & Early Cheras',
      subtitleMl: 'മുസിരിസ് തുറമുഖം, പതിറ്റുപ്പത്ത്, ചെങ്കുട്ടുവൻ',
      scrolls: [
        KeralaHistoryScroll(
          badge: '👑 Scroll 1',
          titleMl: 'ഒന്നാം ചേര സാമ്രാജ്യം & തലസ്ഥാനം',
          titleEn: 'First Chera Empire & Capital',
          eraYear: '1st – 4th Century CE',
          storyMl:
              'സംഘകാലത്ത് കേരളം ഭരിച്ചിരുന്ന പ്രബല രാജവംശമായിരുന്നു ചേരന്മാർ. ഇവരുടെ തലസ്ഥാനം "വഞ്ചി" (തിരുവഞ്ചിക്കുളം / കരൂർ) ആയിരുന്നു. അമ്പ്-വില്ല് (Bow and Arrow) ആയിരുന്നു ചേരന്മാരുടെ രാജകീയ ചിഹ്നം. ഉദയൻ ചേരലാതനാണ് അറിയപ്പെടുന്ന ആദ്യ ചേര രാജാവ്.',
          storyEn:
              'The Cheras ruled ancient Kerala during the Sangam Age from their capital Vanchi. Their royal emblem was the Bow and Arrow, and Uthiyan Cheralathan was the earliest known Chera ruler.',
          pscTipMl:
              'PSC Tip: ചേര രാജാക്കന്മാരെക്കുറിച്ച് പ്രതിപാദിക്കുന്ന പ്രധാന സംഘകാല കൃതിയാണ് "പതിറ്റുപ്പത്ത്" (Pathitruppathu).',
        ),
        KeralaHistoryScroll(
          badge: '⚓ Scroll 2',
          titleMl: 'മുസിരിസ് & വിദേശ വ്യാപാരം',
          titleEn: 'Muziris Port & Spice Trade',
          eraYear: '1st Century CE',
          storyMl:
              'കൊടുങ്ങല്ലൂരിന് സമീപമുള്ള മുസിരിസ് (മുചിരിപ്പട്ടണം) പ്രാചീന ലോകത്തിലെ ഏറ്റവും വലിയ സുഗന്ധവ്യഞ്ജന തുറമുഖമായിരുന്നു. കുരുമുളക് "യവനപ്രിയ" (Yavanapriya) എന്നറിയപ്പെട്ടു. റോമാക്കാരുമായി വൻതോതിൽ സ്വർണ്ണനാണയ വ്യാപാരം നടന്നിരുന്നു.',
          storyEn:
              'Muziris (near Kodungallur) was the premier ancient port for black pepper ("Yavanapriya") traded extensively with the Roman Empire.',
          pscTipMl:
              'PSC Tip: മുസിരിസിനെക്കുറിച്ച് "പെരിപ്ലസ് ഓഫ് ദി എറിത്രിയൻ സീ"യിലും പ്ലിനിയുടെ രചനകളിലും പരാമർശമുണ്ട്.',
        ),
        KeralaHistoryScroll(
          badge: '⚔️ Scroll 3',
          titleMl: 'ചേരൻ ചെങ്കുട്ടുവനും ചിലപ്പതികാരവും',
          titleEn: 'Cheran Senguttuvan & Silappadikaram',
          eraYear: '2nd Century CE',
          storyMl:
              'ആദ്യ ചേര സാമ്രാജ്യത്തിലെ ഏറ്റവും ശക്തനായ രാജാവായിരുന്നു ചേരൻ ചെങ്കുട്ടുവൻ. കണ്ണകി ആരാധന (പത്തിനി വഴിപാട്) അദ്ദേഹം ആരംഭിച്ചു. അദ്ദേഹത്തിന്റെ സഹോദരൻ ഇളങ്കോവടികളാണ് പ്രശസ്ത തമിഴ് ഇതിഹാസമായ "ചിലപ്പതികാരം" രചിച്ചത്.',
          storyEn:
              'Cheran Senguttuvan was the greatest early Chera king who introduced the Pattini (Kannaki) cult. His brother Ilango Adigal authored the epic Silappadikaram.',
          pscTipMl:
              'PSC Tip: "പട്ടണം" (എറണാകുളം) ഉദ്ഖനനത്തിലൂടെയാണ് പുരാതന മുസിരിസിന്റെ അവശിഷ്ടങ്ങൾ കണ്ടെത്തിയത്.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'ചേര രാജവംശത്തിന്റെ രാജകീയ ചിഹ്നം എന്തായിരുന്നു?',
          questionEn: 'What was the royal emblem of the Chera dynasty?',
          options: ['മത്സ്യം', 'അമ്പും വില്ലും', 'കടുവ'],
          correctIndex: 1,
          explanationMl: 'അമ്പും വില്ലും (Bow and Arrow) ആയിരുന്നു ചേരന്മാരുടെ ചിഹ്നം.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'ചിലപ്പതികാരം രചിച്ചത് ആരാണ്?',
          questionEn: 'Who authored the epic Silappadikaram?',
          options: ['ഇളങ്കോവടികൾ', 'തിരുവള്ളുവർ', 'കുലശേഖര ആഴ്വാർ'],
          correctIndex: 0,
          explanationMl: 'ചേരൻ ചെങ്കുട്ടുവന്റെ സഹോദരൻ ഇളങ്കോവടികളാണ് ചിലപ്പതികാരം രചിച്ചത്.',
        ),
      ],
    ),

    // Chapter 3
    KeralaHistoryChapterData(
      chapter: 3,
      titleMl: 'രണ്ടാം ചേര സാമ്രാജ്യം & മഹോദയപുരം',
      titleEn: 'Second Chera Empire (Kulasekharas)',
      subtitleMl: 'കൊല്ലവർഷം, തരിസാപ്പള്ളി ശാസനം, ശങ്കരാചാര്യർ',
      scrolls: [
        KeralaHistoryScroll(
          badge: '🏛️ Scroll 1',
          titleMl: 'കുലശേഖര സാമ്രാജ്യം & തലസ്ഥാനം',
          titleEn: 'Kulasekhara Dynasty & Mahodayapuram',
          eraYear: '800 CE – 1102 CE',
          storyMl:
              'കുലശേഖര ആഴ്വാർ സ്ഥാപിച്ച രണ്ടാം ചേര സാമ്രാജ്യത്തിന്റെ തലസ്ഥാനം മഹോദയപുരം (കൊടുങ്ങല്ലൂർ) ആയിരുന്നു. ഈ കാലഘട്ടത്തിൽ കേരളത്തിൽ സംസ്കൃതം, മലയാളം, ജ്യോതിശാസ്ത്രം എന്നിവ വളർന്നു. ശങ്കരനാരായണീയം രചിച്ച ശങ്കരനാരായണൻ സ്ഥാണു രവിവർമ്മയുടെ സദസ്സിലായിരുന്നു.',
          storyEn:
              'Founded by Kulasekhara Alwar with its capital at Mahodayapuram (Kodungallur), the Second Chera Empire saw the rise of Malayalam, astronomy, and temple culture.',
          pscTipMl:
              'PSC Tip: കൊല്ലവർഷം (Malayalam Era) ആരംഭിച്ചത് AD 825-ൽ രാജശേഖര വർമ്മയുടെ കാലത്താണ്.',
        ),
        KeralaHistoryScroll(
          badge: '📜 Scroll 2',
          titleMl: 'പ്രധാന ശാസനങ്ങൾ (Inscriptions)',
          titleEn: 'Tarisapalli & Jewish Copper Plates',
          eraYear: '849 CE & 1000 CE',
          storyMl:
              'സ്ഥാണു രവിവർമ്മയുടെ കാലത്ത് 849-ൽ വേണാട് രാജാവ് അയ്യനടികൾ തിരുവടികൾ നൽകിയ "തരിസാപ്പള്ളി ചെപ്പേട്" കേരളത്തിലെ ക്രിസ്ത്യൻ വ്യാപാരികൾക്കുള്ള അവകാശരേഖയാണ്. 1000 CE-ൽ ഭാസ്കര രവിവർമ്മൻ ജൂത നേതാവ് ജോസഫ് റബ്ബാന് "ജൂത ശാസനം" നൽകി.',
          storyEn:
              'The Tarisapalli Copper Plates (849 CE) granted rights to Christian merchants, while the Jewish Copper Plate (1000 CE) by Bhaskara Ravi Varman granted privileges to Joseph Rabban.',
          pscTipMl:
              'PSC Tip: കേരളത്തിലെ ആദ്യത്തെ ലഭ്യമായ ശാസനം = വാഴപ്പള്ളി ശാസനം (AD 830, രാജശേഖര വർമ്മ).',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'കൊല്ലവർഷം (മലയാള വർഷം) ആരംഭിച്ച വർഷം ഏത്?',
          questionEn: 'In which year did the Kollam Era (Malayalam Era) begin?',
          options: ['AD 825', 'AD 849', 'AD 1000'],
          correctIndex: 0,
          explanationMl: 'AD 825-ലാണ് കൊല്ലവർഷം ആരംഭിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'ജോസഫ് റബ്ബാന് ജൂത ശാസനം നൽകിയ ചേര രാജാവ് ആര്?',
          questionEn: 'Which Chera ruler issued the Jewish Copper Plate to Joseph Rabban?',
          options: ['രാജശേഖര വർമ്മ', 'ഭാസ്കര രവിവർമ്മൻ', 'രാമവർമ്മ കുലശേഖരൻ'],
          correctIndex: 1,
          explanationMl: 'AD 1000-ൽ ഭാസ്കര രവിവർമ്മനാണ് ജൂത ശാസനം നൽകിയത്.',
        ),
      ],
    ),

    // Chapter 4
    KeralaHistoryChapterData(
      chapter: 4,
      titleMl: 'വിദേശ സഞ്ചാരികൾ & വ്യാപാരം',
      titleEn: 'Foreign Travellers in Kerala',
      subtitleMl: 'സുലൈമാൻ, മാർക്കോ പോളോ, ഇബ്ൻ ബത്തൂത്ത, നിക്കോളോ കോണ്ടി',
      scrolls: [
        KeralaHistoryScroll(
          badge: '🧭 Scroll 1',
          titleMl: 'അറബ് & ചൈനീസ് സഞ്ചാരികൾ',
          titleEn: 'Arab & Chinese Travellers',
          eraYear: '9th – 15th Century',
          storyMl:
              'AD 851-ൽ എത്തിയ അറബ് സഞ്ചാരി സുലൈമാനാണ് കേരളത്തെക്കുറിച്ച് എഴുതിയ ആദ്യകാല വിദേശ സഞ്ചാരികളിൽ പ്രമുഖൻ. 14-ാം നൂറ്റാണ്ടിൽ വന്ന ഇബ്ൻ ബത്തൂത്ത കോഴിക്കോടിനെയും കൊല്ലത്തെയും പ്രശംസിച്ചു. ചൈനീസ് സഞ്ചാരി മാ ഹുവാൻ (Ma Huan) കോഴിക്കോടിന്റെ നീതിന്യായ വ്യവസ്ഥയെ പുകഴ്ത്തി.',
          storyEn:
              'Sulaiman (851 CE), Ibn Battuta (14th century), and Chinese chronicler Ma Huan (15th century) left vivid accounts of Kozhikode and Kollam’s thriving ports.',
          pscTipMl:
              'PSC Tip: "ഇന്ത്യയിലെ തുറമുഖങ്ങളിൽ ഏറ്റവും വലുത് കോഴിക്കോടാണ്" എന്ന് രേഖപ്പെടുത്തിയത് ഇബ്ൻ ബത്തൂത്തയാണ്.',
        ),
        KeralaHistoryScroll(
          badge: '⛵ Scroll 2',
          titleMl: 'യൂറോപ്യൻ സഞ്ചാരികൾ',
          titleEn: 'European Travellers',
          eraYear: '1292 – 1500 CE',
          storyMl:
              'വെനീഷ്യൻ സഞ്ചാരി മാർക്കോ പോളോ (1292) കൊല്ലത്തെ സന്ദർശിക്കുകയും "കോയിലം" (Coilum) എന്ന് വിശേഷിപ്പിക്കുകയും ചെയ്തു. 1440-ൽ ഇറ്റാലിയൻ സഞ്ചാരി നിക്കോളോ കോണ്ടി കൊച്ചിയെയും കൊല്ലത്തെയും സന്ദർശിച്ചു.',
          storyEn:
              'Marco Polo visited Kollam in 1292 CE and described its spice trade, followed by Niccolo Conti in the 15th century.',
          pscTipMl:
              'PSC Tip: അബ്ദുൾ റസാഖ് (പേർഷ്യൻ സഞ്ചാരി) 1442-ൽ സാമൂതിരിയുടെ കോഴിക്കോട് സന്ദർശിച്ചു.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: '1292-ൽ കൊല്ലം സന്ദർശിച്ച വെനീഷ്യൻ സഞ്ചാരി ആര്?',
          questionEn: 'Which Venetian traveller visited Kollam in 1292?',
          options: ['ഇബ്ൻ ബത്തൂത്ത', 'മാർക്കോ പോളോ', 'നിക്കോളോ കോണ്ടി'],
          correctIndex: 1,
          explanationMl: 'മാർക്കോ പോളോ 1292-ൽ കൊല്ലം സന്ദർശിച്ചു.',
        ),
      ],
    ),

    // Chapter 5
    KeralaHistoryChapterData(
      chapter: 5,
      titleMl: 'വേണാട് & കൊച്ചി രാജവംശം',
      titleEn: 'Venad & Kochi Kingdoms',
      subtitleMl: 'സ്വരൂപങ്ങൾ, രവിവർമ്മ കുലശേഖരൻ, പെരുമ്പടപ്പ് സ്വരൂപം',
      scrolls: [
        KeralaHistoryScroll(
          badge: '🏰 Scroll 1',
          titleMl: 'വേണാട് (തൃപ്പാപ്പൂർ സ്വരൂപം)',
          titleEn: 'Rise of Venad',
          eraYear: '12th – 18th Century',
          storyMl:
              'കുലശേഖര സാമ്രാജ്യത്തിന്റെ തകർച്ചയ്ക്ക് ശേഷം തെക്കൻ കേരളത്തിൽ ഉയർന്നുവന്ന ശക്തമായ നാട്ടുരാജ്യമായിരുന്നു വേണാട്. രവിവർമ്മ കുലശേഖരൻ (സംഗ്രാമധീരൻ) വേണാടിനെ കാഞ്ചിപുരം വരെ വ്യാപിപ്പിച്ചു. ഉമയമ്മ റാണിയും വേണാട് ചരിത്രത്തിൽ പ്രശസ്തയാണ്.',
          storyEn:
              'After the Kulasekharas, Venad rose in southern Kerala. Ravivarma Kulasekhara ("Sangramadhira") expanded its power up to Kanchipuram.',
          pscTipMl:
              'PSC Tip: വേണാട് രാജവംശം "തൃപ്പാപ്പൂർ സ്വരൂപം" എന്നും കൊച്ചി "പെരുമ്പടപ്പ് സ്വരൂപം" എന്നും അറിയപ്പെട്ടു.',
        ),
        KeralaHistoryScroll(
          badge: '🕊️ Scroll 2',
          titleMl: 'കൊച്ചി & ശക്തൻ തമ്പുരാൻ',
          titleEn: 'Kochi & Sakthan Thampuran',
          eraYear: '1790 – 1805',
          storyMl:
              'കൊച്ചി രാജ്യത്തിന്റെ ആധുനിക ശില്പിയായി അറിയപ്പെടുന്നത് ശക്തൻ തമ്പുരാനാണ് (രാമവർമ്മ ഒമ്പതാമൻ). തൃശൂർ നഗരം പണികഴിപ്പിച്ചതും പ്രശസ്തമായ തൃശൂർ പൂരം ആരംഭിച്ചതും ശക്തൻ തമ്പുരാനാണ്.',
          storyEn:
              'Sakthan Thampuran (Rama Varma IX) modernized the Kochi Kingdom, built Thrissur town, and initiated the famous Thrissur Pooram.',
          pscTipMl:
              'PSC Tip: തൃശൂർ പൂരം ആരംഭിച്ചത് = ശക്തൻ തമ്പുരാൻ.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'തൃശൂർ പൂരം ആരംഭിച്ച കൊച്ചി രാജാവ് ആര്?',
          questionEn: 'Which Kochi ruler initiated Thrissur Pooram?',
          options: ['മാർത്താണ്ഡവർമ്മ', 'ശക്തൻ തമ്പുരാൻ', 'രവിവർമ്മ കുലശേഖരൻ'],
          correctIndex: 1,
          explanationMl: 'ശക്തൻ തമ്പുരാനാണ് തൃശൂർ പൂരം ആരംഭിച്ചത്.',
        ),
      ],
    ),

    // Chapter 6
    KeralaHistoryChapterData(
      chapter: 6,
      titleMl: 'സാമൂതിരി & മാമാങ്കം',
      titleEn: 'Zamorin & Mamankam',
      subtitleMl: 'നെടിയിരുപ്പ് സ്വരൂപം, തിരുനാവായ മാമാങ്കം, കുഞ്ഞാലി മരക്കാർ',
      scrolls: [
        KeralaHistoryScroll(
          badge: '⚔️ Scroll 1',
          titleMl: 'കോഴിക്കോട് സാമൂതിരിമാർ',
          titleEn: 'The Zamorins of Kozhikode',
          eraYear: '12th – 18th Century',
          storyMl:
              'വടക്കൻ കേരളത്തിൽ ഏറ്റവും പ്രബലരായിരുന്ന സാമൂതിരിമാർ "നെടിയിരുപ്പ് സ്വരൂപം" എന്നറിയപ്പെട്ടു. അറബികളുമായുള്ള സമുദ്രവ്യാപാരം കോഴിക്കോടിനെ സമ്പന്നമാക്കി. കോഴിക്കോട് ഭരിച്ചിരുന്ന സാമൂതിരിയുടെ നാവികപ്പടത്തലവന്മാരായിരുന്നു കുഞ്ഞാലി മരയ്ക്കാർമാർ.',
          storyEn:
              'Known as Nediyiruppu Swaroopam, the Zamorins of Kozhikode built a prosperous spice empire backed by the legendary Kunjali Marakkar naval admirals.',
          pscTipMl:
              'PSC Tip: ഒന്നാം കുഞ്ഞാലി മരയ്ക്കാർ = കുട്ടി ആലി (മുഹമ്മദ് അലി); നാലാമൻ = മുഹമ്മദ് അലി.',
        ),
        KeralaHistoryScroll(
          badge: '🎪 Scroll 2',
          titleMl: 'തിരുനാവായ മാമാങ്കം',
          titleEn: 'Mamankam Festival at Tirunavaya',
          eraYear: 'Every 12 Years',
          storyMl:
              'മലപ്പുറം ജില്ലയിലെ തിരുനാവായ ഭാരതപ്പുഴ തീരത്ത് 12 വർഷത്തിലൊരിക്കൽ നടന്നിരുന്ന മഹോത്സവമായിരുന്നു മാമാങ്കം. വള്ളുവകോനാതിരിയിൽ നിന്ന് സാമൂതിരി മാമാങ്ക അധ്യക്ഷസ്ഥാനം പിടിച്ചെടുത്തു. ചാവേറുകൾ (Chavers) സാമൂതിരിക്കെതിരെ പോരാടിയിരുന്നു. അവസാന മാമാങ്കം 1755-ൽ നടന്നു.',
          storyEn:
              'Held every 12 years at Tirunavaya on the banks of Bharathappuzha, Mamankam saw Valluvanad Chaver warriors challenge the Zamorin. The last Mamankam was in 1755.',
          pscTipMl:
              'PSC Tip: അവസാന മാമാങ്കം നടന്ന വർഷം = 1755.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'അവസാന മാമാങ്കം തിരുനാവായയിൽ നടന്ന വർഷം ഏത്?',
          questionEn: 'In which year was the last Mamankam held at Tirunavaya?',
          options: ['1741', '1755', '1792'],
          correctIndex: 1,
          explanationMl: '1755-ലാണ് അവസാന മാമാങ്കം നടന്നത്.',
        ),
      ],
    ),

    // Chapter 7
    KeralaHistoryChapterData(
      chapter: 7,
      titleMl: 'പോർച്ചുഗീസ് & ഡച്ച് അധിനിവേശം',
      titleEn: 'Portuguese & Dutch Arrival',
      subtitleMl: 'വാസ്കോ ഡ ഗാമ 1498, കാപ്പാട്, ഹോർത്തൂസ് മലബാറിക്കസ്',
      scrolls: [
        KeralaHistoryScroll(
          badge: '⛵ Scroll 1',
          titleMl: 'വാസ്കോ ഡ ഗാമ & പോർച്ചുഗീസുകാർ',
          titleEn: 'Vasco da Gama (1498)',
          eraYear: 'May 20, 1498',
          storyMl:
              '1498 മെയ് 20-ന് പോർച്ചുഗീസ് നാവികൻ വാസ്കോ ഡ ഗാമ കോഴിക്കോടിന് സമീപമുള്ള കാപ്പാട് കടപ്പുറത്ത് വന്നിറങ്ങി. അദ്ദേഹത്തിന്റെ കപ്പലിന്റെ പേര് "സാവോ ഗബ്രിയേൽ" എന്നായിരുന്നു. ഇന്ത്യയിലെ ആദ്യ യൂറോപ്യൻ കോട്ടയായ ഫോർട്ട് മാനുവൽ (1503) പോർച്ചുഗീസുകാർ കൊച്ചിയിൽ നിർമ്മിച്ചു.',
          storyEn:
              'Vasco da Gama landed at Kappad near Kozhikode on May 20, 1498, aboard the Sao Gabriel. The Portuguese built Fort Manuel in Kochi in 1503.',
          pscTipMl:
              'PSC Tip: കാർട്ടാസ് സമ്പ്രദായം (Cartaz System) നടപ്പാക്കിയത് പോർച്ചുഗീസുകാരാണ്.',
        ),
        KeralaHistoryScroll(
          badge: '🌿 Scroll 2',
          titleMl: 'ഡച്ചുകാരും ഹോർത്തൂസ് മലബാറിക്കസും',
          titleEn: 'The Dutch & Hortus Malabaricus',
          eraYear: '1663 – 1795',
          storyMl:
              '1663-ൽ ഡച്ചുകാർ കൊച്ചി പിടിച്ചെടുത്തു. ഡച്ച് ഗവർണറായിരുന്ന ഹെൻട്രിക് വാൻ റീഡിന്റെ നേതൃത്വത്തിൽ കേരളത്തിലെ സസ്യങ്ങളെക്കുറിച്ചുള്ള വിശ്വപ്രസിദ്ധ ഗ്രന്ഥമായ "ഹോർത്തൂസ് മലബാറിക്കസ്" (Hortus Malabaricus) തയ്യാറാക്കി. ഇതിൽ പ്രധാന സഹായിയായിരുന്ന മലയാളി വൈദ്യൻ ഇട്ടി അച്യുതനായിരുന്നു.',
          storyEn:
              'The Dutch captured Kochi in 1663. Under Governor Hendrik van Rheede, with Ezhava physician Itty Achuthan, they compiled "Hortus Malabaricus".',
          pscTipMl:
              'PSC Tip: ഹോർത്തൂസ് മലബാറിക്കസിൽ സഹായിച്ച മലയാളി വൈദ്യൻ = ഇട്ടി അച്യുതൻ.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'ഹോർത്തൂസ് മലബാറിക്കസ് തയ്യാറാക്കാൻ സഹായിച്ച മലയാളി വൈദ്യൻ ആര്?',
          questionEn: 'Which Kerala physician helped compile Hortus Malabaricus?',
          options: ['ഇട്ടി അച്യുതൻ', 'രാമൻ തമ്പി', 'അപ്പു വൈദ്യൻ'],
          correctIndex: 0,
          explanationMl: 'ഇട്ടി അച്യുതനാണ് വാൻ റീഡിനെ സഹായിച്ചത്.',
        ),
      ],
    ),

    // Chapter 8
    KeralaHistoryChapterData(
      chapter: 8,
      titleMl: 'മാർത്താണ്ഡവർമ്മ & കുളച്ചൽ യുദ്ധം',
      titleEn: 'Marthanda Varma & Battle of Colachel',
      subtitleMl: 'ആധുനിക തിരുവിതാംകൂർ, 1741 കുളച്ചൽ യുദ്ധം, തൃപ്പടിദാനം',
      scrolls: [
        KeralaHistoryScroll(
          badge: '⚔️ Scroll 1',
          titleMl: 'കുളച്ചൽ യുദ്ധം (1741)',
          titleEn: 'Battle of Colachel (1741)',
          eraYear: 'August 10, 1741',
          storyMl:
              'ആധുനിക തിരുവിതാംകൂറിന്റെ ശില്പിയാണ് മാർത്താണ്ഡവർമ്മ. 1741 ഓഗസ്റ്റ് 10-ന് കുളച്ചൽ യുദ്ധത്തിൽ മാർത്താണ്ഡവർമ്മ ഡച്ചുകാരെ പരാജയപ്പെടുത്തി. ഒരു ഏഷ്യൻ രാജ്യം യൂറോപ്യൻ ശക്തിയെ യുദ്ധത്തിൽ തോൽപ്പിച്ച ആദ്യ സംഭവങ്ങളിൽ ഒന്നാണിത്. ഡച്ച് സൈന്യാധിപൻ ഡിലനോയ് തിരുവിതാംകൂർ സൈന്യത്തിന്റെ "വലിയ കപ്പിത്താൻ" ആയി.',
          storyEn:
              'Marthanda Varma defeated the Dutch East India Company at the Battle of Colachel on August 10, 1741. Captured Dutch commander De Lannoy later trained Travancore’s army.',
          pscTipMl:
              'PSC Tip: 1750 ജനുവരി 3-ന് മാർത്താണ്ഡവർമ്മ "തൃപ്പടിദാനം" നടത്തി രാജ്യം ശ്രീ പത്മനാഭസ്വാമിക്ക് സമർപ്പിച്ചു.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'കുളച്ചൽ യുദ്ധം നടന്ന വർഷം ഏത്?',
          questionEn: 'In which year was the Battle of Colachel fought?',
          options: ['1729', '1741', '1750'],
          correctIndex: 1,
          explanationMl: '1741-ലാണ് മാർത്താണ്ഡവർമ്മ ഡച്ചുകാരെ തോൽപ്പിച്ച കുളച്ചൽ യുദ്ധം നടന്നത്.',
        ),
      ],
    ),

    // Chapter 9
    KeralaHistoryChapterData(
      chapter: 9,
      titleMl: 'ടിപ്പു സുൽത്താൻ & മലബാർ',
      titleEn: 'Tipu Sultan & Malabar',
      subtitleMl: 'നെടുങ്കോട്ട, ശ്രീരംഗപട്ടണം ഉടമ്പടി 1792',
      scrolls: [
        KeralaHistoryScroll(
          badge: '🐅 Scroll 1',
          titleMl: 'മൈസൂർ ആക്രമണവും ശ്രീരംഗപട്ടണം ഉടമ്പടിയും',
          titleEn: 'Mysore Invasion & Treaty of Seringapatam',
          eraYear: '1766 – 1792',
          storyMl:
              'ഹൈദരാലിയും മകൻ ടിപ്പു സുൽത്താനും 18-ാം നൂറ്റാണ്ടിൽ മലബാർ കീഴടക്കി. മലബാറിലെ ഭൂനികുതി പരിഷ്കരണവും റോഡ് നിർമ്മാണവും ടിപ്പു നടപ്പാക്കി. എന്നാൽ 1789-ൽ തിരുവിതാംകൂറിലെ നെടുങ്കോട്ട ആക്രമിച്ചത് മൂന്നാം ആംഗ്ലോ-മൈസൂർ യുദ്ധത്തിന് കാരണമായി. 1792-ലെ ശ്രീരംഗപട്ടണം ഉടമ്പടി പ്രകാരം മലബാർ ബ്രിട്ടീഷുകാർക്ക് ലഭിച്ചു.',
          storyEn:
              'Hyder Ali and Tipu Sultan conquered Malabar. Tipu’s attack on Travancore’s Nedumkotta lines triggered the 3rd Anglo-Mysore War, ending with the 1792 Treaty of Seringapatam ceding Malabar to the British.',
          pscTipMl:
              'PSC Tip: 1792-ലെ ശ്രീരംഗപട്ടണം ഉടമ്പടി പ്രകാരം മലബാർ ബ്രിട്ടീഷ് ഭരണത്തിലായി.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'മലബാർ ബ്രിട്ടീഷുകാർക്ക് ലഭിച്ച ഉടമ്പടി ഏത്?',
          questionEn: 'Which treaty ceded Malabar to the British in 1792?',
          options: ['മാവേലിക്കര ഉടമ്പടി', 'ശ്രീരംഗപട്ടണം ഉടമ്പടി', 'തൃപ്പടിദാനം'],
          correctIndex: 1,
          explanationMl: '1792-ലെ ശ്രീരംഗപട്ടണം ഉടമ്പടിയിലൂടെയാണ് മലബാർ ബ്രിട്ടീഷുകാർക്ക് ലഭിച്ചത്.',
        ),
      ],
    ),

    // Chapter 10
    KeralaHistoryChapterData(
      chapter: 10,
      titleMl: 'വേലുത്തമ്പി ദളവ & പഴശ്ശിരാജ',
      titleEn: 'Veluthampi Dalawa & Pazhassi Raja',
      subtitleMl: 'കുണ്ടറ വിളംബരം 1809, കേരള സിംഹം, ആറ്റിങ്ങൽ കലാപം',
      scrolls: [
        KeralaHistoryScroll(
          badge: '🦁 Scroll 1',
          titleMl: 'കേരള സിംഹം പഴശ്ശിരാജ',
          titleEn: 'Kerala Varma Pazhassi Raja',
          eraYear: '1793 – 1805',
          storyMl:
              'കോട്ടയം രാജവംശത്തിലെ കേരളവർമ്മ പഴശ്ശിരാജ ബ്രിട്ടീഷുകാർക്കെതിരെ ഗറില്ലാ യുദ്ധമുറയിലൂടെ പോരാടി. കുറിച്ചിയരും കുറുമരും അദ്ദേഹത്തെ പിന്തുണച്ചു. 1805 നവംബർ 30-ന് മാവിലാംതോടിൽ വെച്ച് അദ്ദേഹം വീരമൃത്യു വരിച്ചു. "കേരള സിംഹം" എന്നറിയപ്പെടുന്നു.',
          storyEn:
              'Known as the "Lion of Kerala", Pazhassi Raja led fierce guerrilla warfare against the British in Wayanad with Kurichya support until his martyrdom on Nov 30, 1805.',
          pscTipMl:
              'PSC Tip: 1809 ജനുവരി 11-ന് വേലുത്തമ്പി ദളവ പുറപ്പെടുവിച്ച ബ്രിട്ടീഷ് വിരുദ്ധ ആഹ്വാനമാണ് "കുണ്ടറ വിളംബരം".',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'കുണ്ടറ വിളംബരം പുറപ്പെടുവിച്ചത് ആര്?',
          questionEn: 'Who issued the Kundara Proclamation in 1809?',
          options: ['പഴശ്ശിരാജ', 'വേലുത്തമ്പി ദളവ', 'പാലിയത്തച്ചൻ'],
          correctIndex: 1,
          explanationMl: '1809 ജനുവരി 11-ന് വേലുത്തമ്പി ദളവയാണ് കുണ്ടറ വിളംബരം പുറപ്പെടുവിച്ചത്.',
        ),
      ],
    ),

    // Chapter 11
    KeralaHistoryChapterData(
      chapter: 11,
      titleMl: 'ചാന്നാർ ലഹള & ക്ഷേത്രപ്രവേശനം',
      titleEn: 'Channar Revolt & Temple Entry',
      subtitleMl: 'മേൽമുണ്ട് സമരം 1813-59, ക്ഷേത്രപ്രവേശന വിളംബരം 1936',
      scrolls: [
        KeralaHistoryScroll(
          badge: '🔥 Scroll 1',
          titleMl: 'ചാന്നാർ ലഹള & 1936 വിളംബരം',
          titleEn: 'Channar Revolt & 1936 Proclamation',
          eraYear: '1859 & 1936',
          storyMl:
              'തിരുവിതാംകൂറിലെ ചാന്നാർ സ്ത്രീകളുടെ മാറുമറയ്ക്കാനുള്ള അവകാശത്തിനായി നടന്ന സമരമാണ് ചാന്നാർ ലഹള (1813–1859). പിന്നീട് 1936 നവംബർ 12-ന് ശ്രീ ചിത്തിരതിരുനാൾ ബാലരാമവർമ്മ മഹാരാജാവ് ചരിത്രപ്രസിദ്ധമായ ക്ഷേത്രപ്രവേശന വിളംബരം പുറപ്പെടുവിച്ചു.',
          storyEn:
              'The Channar Revolt (1813–1859) won upper-cloth rights in Travancore. Later, on Nov 12, 1936, Maharaja Chithira Thirunal issued the Temple Entry Proclamation.',
          pscTipMl:
              'PSC Tip: ക്ഷേത്രപ്രവേശന വിളംബരം പുറപ്പെടുവിച്ചത് = 1936 നവംബർ 12 (ആധുനിക തിരുവിതാംകൂറിന്റെ മാഗ്നാകാർട്ട).',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'തിരുവിതാംകൂർ ക്ഷേത്രപ്രവേശന വിളംബരം പുറപ്പെടുവിച്ച തീയതി?',
          questionEn: 'When was the Travancore Temple Entry Proclamation issued?',
          options: ['1936 നവംബർ 12', '1924 മാർച്ച് 30', '1931 നവംബർ 1'],
          correctIndex: 0,
          explanationMl: '1936 നവംബർ 12-നാണ് ക്ഷേത്രപ്രവേശന വിളംബരം പുറപ്പെടുവിച്ചത്.',
        ),
      ],
    ),

    // Chapter 12
    KeralaHistoryChapterData(
      chapter: 12,
      titleMl: 'ശ്രീനാരായണ ഗുരു & SNDP',
      titleEn: 'Sree Narayana Guru & SNDP',
      subtitleMl: 'അരുവിപ്പുറം പ്രതിഷ്ഠ 1888, SNDP 1903, സർവ്വമത സമ്മേളനം 1924',
      scrolls: [
        KeralaHistoryScroll(
          badge: '🕉️ Scroll 1',
          titleMl: 'അരുവിപ്പുറം പ്രതിഷ്ഠ & SNDP യോഗം',
          titleEn: 'Aruvippuram & SNDP Yogam',
          eraYear: '1888 & 1903',
          storyMl:
              '1888-ലെ ശിവരാത്രി ദിനത്തിൽ ശ്രീനാരായണ ഗുരു അരുവിപ്പുറത്ത് ശിവപ്രതിഷ്ഠ നടത്തി കേരള നവോത്ഥാനത്തിന് തുടക്കമിട്ടു. 1903 മെയ് 15-ന് ഗുരു സ്ഥിരം അധ്യക്ഷനും ഡോ. പൽപ്പു ഉപാധ്യക്ഷനും കുമാരനാശാൻ സെക്രട്ടറിയുമായി SNDP യോഗം രൂപീകരിച്ചു.',
          storyEn:
              'In 1888, Sree Narayana Guru consecrated a Shiva idol at Aruvippuram. On May 15, 1903, SNDP Yogam was founded with Guru as President and Kumaran Asan as Secretary.',
          pscTipMl:
              'PSC Tip: 1924-ൽ ആലുവയിൽ ഏഷ്യയിലെ ആദ്യ സർവ്വമത സമ്മേളനം ഗുരു സംഘടിപ്പിച്ചു.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'SNDP യോഗത്തിന്റെ ആദ്യ സെക്രട്ടറി ആരായിരുന്നു?',
          questionEn: 'Who was the first General Secretary of SNDP Yogam?',
          options: ['ഡോ. പൽപ്പു', 'കുമാരനാശാൻ', 'ടി.കെ. മാധവൻ'],
          correctIndex: 1,
          explanationMl: 'മഹാകവി കുമാരനാശാനായിരുന്നു SNDP യോഗത്തിന്റെ ആദ്യ സെക്രട്ടറി.',
        ),
      ],
    ),

    // Chapter 13
    KeralaHistoryChapterData(
      chapter: 13,
      titleMl: 'അയ്യങ്കാളി & സാധുജന പരിപാലന സംഘം',
      titleEn: 'Ayyankali & SJPS',
      subtitleMl: 'വില്ലുവണ്ടി സമരം 1893, സാധുജന പരിപാലന സംഘം 1907',
      scrolls: [
        KeralaHistoryScroll(
          badge: '🐂 Scroll 1',
          titleMl: 'വില്ലുവണ്ടി സമരവും കല്ലുമാല സമരവും',
          titleEn: 'Villuvandi & Kallumala Agitations',
          eraYear: '1893 – 1915',
          storyMl:
              '1893-ൽ വെങ്ങാനൂരിൽ നിന്ന് വില്ലുവണ്ടിയിൽ യാത്ര ചെയ്ത് അയ്യങ്കാളി സഞ്ചാരസ്വാതന്ത്ര്യ സമരം നയിച്ചു. 1907-ൽ സാധുജന പരിപാലന സംഘം സ്ഥാപിച്ചു. 1912-ൽ ശ്രീമൂലം പ്രജാസഭയിൽ അംഗമായി. 1915-ൽ കൊല്ലം പെരിനാട്ടിൽ ചരിത്രപ്രസിദ്ധമായ കല്ലുമാല സമരം നയിച്ചു.',
          storyEn:
              'Ayyankali led the 1893 Villuvandi strike for public road access, founded Sadhu Jana Paripalana Sangham in 1907, and led the 1915 Kallumala agitation.',
          pscTipMl:
              'PSC Tip: ഗാന്ധിജി അയ്യങ്കാളിയെ "പുലയരാജാവ്" എന്ന് വിശേഷിപ്പിച്ചു.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'സാധുജന പരിപാലന സംഘം അയ്യങ്കാളി സ്ഥാപിച്ച വർഷം?',
          questionEn: 'In which year did Ayyankali found SJPS?',
          options: ['1893', '1907', '1915'],
          correctIndex: 1,
          explanationMl: '1907-ലാണ് അയ്യങ്കാളി സാധുജന പരിപാലന സംഘം സ്ഥാപിച്ചത്.',
        ),
      ],
    ),

    // Chapter 14
    KeralaHistoryChapterData(
      chapter: 14,
      titleMl: 'ചട്ടമ്പിസ്വാമികൾ & വക്കം മൗലവി',
      titleEn: 'Chattambi Swamikal & Vakkom Moulavi',
      subtitleMl: 'പ്രാചീന മലയാളം, സ്വദേശാഭിമാനി പത്രം 1905',
      scrolls: [
        KeralaHistoryScroll(
          badge: '📰 Scroll 1',
          titleMl: 'നവോത്ഥാന പത്രങ്ങളും കൃതികളും',
          titleEn: 'Renaissance Writings & Swadeshabhimani',
          eraYear: '1853 – 1932',
          storyMl:
              'ചട്ടമ്പിസ്വാമികൾ "പ്രാചീന മലയാളം", "വേദാധികാര നിരൂപണം" എന്നീ കൃതികൾ രചിച്ചു. വക്കം അബ്ദുൾ ഖാദർ മൗലവി 1905-ൽ "സ്വദേശാഭിമാനി" പത്രം ആരംഭിച്ചു (പത്രാധിപർ: സ്വദേശാഭിമാനി രാമകൃഷ്ണപിള്ള). 1906-ൽ വക്കം മൗലവി "മുസ്ലിം" മാസികയും ആരംഭിച്ചു.',
          storyEn:
              'Chattambi Swamikal authored Pracheena Malayalam and Vedadhikara Niroopanam. Vakkom Moulavi launched Swadeshabhimani in 1905 with Ramakrishna Pillai as editor.',
          pscTipMl:
              'PSC Tip: "പ്രാചീന മലയാളം" രചിച്ചത് = ചട്ടമ്പിസ്വാമികൾ; "കേരള മുസ്ലിം നവോത്ഥാനത്തിന്റെ പിതാവ്" = വക്കം മൗലവി.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: '1905-ൽ സ്വദേശാഭിമാനി പത്രം ആരംഭിച്ചത് ആര്?',
          questionEn: 'Who started the Swadeshabhimani newspaper in 1905?',
          options: ['വക്കം അബ്ദുൾ ഖാദർ മൗലവി', 'കെ. കേളപ്പൻ', 'സഹോദരൻ അയ്യപ്പൻ'],
          correctIndex: 0,
          explanationMl: 'വക്കം അബ്ദുൾ ഖാദർ മൗലവിയാണ് സ്വദേശാഭിമാനി പത്രം ആരംഭിച്ചത്.',
        ),
      ],
    ),

    // Chapter 15
    KeralaHistoryChapterData(
      chapter: 15,
      titleMl: 'മന്നത്ത് പത്മനാഭൻ & വി.ടി. ഭട്ടതിരിപ്പാട്',
      titleEn: 'Mannathu Padmanabhan & V.T. Bhattathiripad',
      subtitleMl: 'NSS 1914, സവർണ്ണജാഥ 1924, അടുക്കളയിൽ നിന്ന് അരങ്ങത്തേക്ക്',
      scrolls: [
        KeralaHistoryScroll(
          badge: '🎭 Scroll 1',
          titleMl: 'NSS രൂപീകരണവും നമ്പൂതിരി നവോത്ഥാനവും',
          titleEn: 'NSS & Social Reform Plays',
          eraYear: '1914 – 1930',
          storyMl:
              '1914 ഒക്ടോബർ 31-ന് മന്നത്ത് പത്മനാഭൻ പെരുന്ന ആസ്ഥാനമായി നായർ സർവീസ് സൊസൈറ്റി (NSS) സ്ഥാപിച്ചു. വി.ടി. ഭട്ടതിരിപ്പാട് "അടുക്കളയിൽ നിന്ന് അരങ്ങത്തേക്ക്" (1929) എന്ന നാടകത്തിലൂടെ നമ്പൂതിരി സമുദായത്തിലെ അനാചാരങ്ങൾക്കെതിരെ പോരാടി.',
          storyEn:
              'Mannathu Padmanabhan founded NSS on Oct 31, 1914. V.T. Bhattathiripad wrote "Adukkalayil Ninnu Arangathekku" (1929) to reform orthodox practices.',
          pscTipMl:
              'PSC Tip: വൈക്കം സത്യാഗ്രഹത്തോടനുബന്ധിച്ച് "സവർണ്ണജാഥ" നയിച്ചത് മന്നത്ത് പത്മനാഭനാണ്.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: '"അടുക്കളയിൽ നിന്ന് അരങ്ങത്തേക്ക്" എന്ന നാടകം രചിച്ചത് ആര്?',
          questionEn: 'Who wrote "Adukkalayil Ninnu Arangathekku"?',
          options: ['വി.ടി. ഭട്ടതിരിപ്പാട്', 'മന്നത്ത് പത്മനാഭൻ', 'തോപ്പിൽ ഭാസി'],
          correctIndex: 0,
          explanationMl: 'വി.ടി. ഭട്ടതിരിപ്പാടാണ് ഈ വിപ്ലവകരമായ നാടകം രചിച്ചത്.',
        ),
      ],
    ),

    // Chapter 16
    KeralaHistoryChapterData(
      chapter: 16,
      titleMl: 'വൈക്കം & ഗുരുവായൂർ സത്യാഗ്രഹം',
      titleEn: 'Vaikom & Guruvayur Satyagrahas',
      subtitleMl: 'ടി.കെ. മാധവൻ, കെ. കേളപ്പൻ (കേരള ഗാന്ധി), പി. കൃഷ്ണപിള്ള',
      scrolls: [
        KeralaHistoryScroll(
          badge: '🕊️ Scroll 1',
          titleMl: 'വൈക്കം (1924) & ഗുരുവായൂർ (1931)',
          titleEn: 'Vaikom & Guruvayur Satyagrahas',
          eraYear: '1924 & 1931',
          storyMl:
              '1924 മാർച്ച് 30-ന് വൈക്കം ക്ഷേത്രപരിസരത്തെ വഴിനടക്കൽ സ്വാതന്ത്ര്യത്തിനായി വൈക്കം സത്യാഗ്രഹം ആരംഭിച്ചു. ടി.കെ. മാധവനായിരുന്നു മുഖ്യശില്പി. 1931 നവംബർ 1-ന് കെ. കേളപ്പന്റെ നേതൃത്വത്തിൽ ഗുരുവായൂർ സത്യാഗ്രഹം ആരംഭിച്ചു. എ.കെ. ഗോപാലൻ വോളണ്ടിയർ ക്യാപ്റ്റനും പി. കൃഷ്ണപിള്ള മണിയടിക്കുകയും ചെയ്തു.',
          storyEn:
              'Vaikom Satyagraha began on March 30, 1924 (led by T.K. Madhavan). Guruvayur Satyagraha began on Nov 1, 1931, led by K. Kelappan with A.K. Gopalan as volunteer captain.',
          pscTipMl:
              'PSC Tip: "കേരള ഗാന്ധി" എന്നറിയപ്പെടുന്നത് കെ. കേളപ്പനാണ്.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'വൈക്കം സത്യാഗ്രഹം ആരംഭിച്ച വർഷം ഏത്?',
          questionEn: 'In which year did the Vaikom Satyagraha start?',
          options: ['1921', '1924', '1931'],
          correctIndex: 1,
          explanationMl: '1924 മാർച്ച് 30-നാണ് വൈക്കം സത്യാഗ്രഹം ആരംഭിച്ചത്.',
        ),
      ],
    ),

    // Chapter 17
    KeralaHistoryChapterData(
      chapter: 17,
      titleMl: 'മലയാളി & ഈഴവ മെമ്മോറിയൽ',
      titleEn: 'Malayali & Ezhava Memorials',
      subtitleMl: 'ജി.പി. പിള്ള, 1891 മലയാളി മെമ്മോറിയൽ, ഡോ. പൽപ്പു 1896',
      scrolls: [
        KeralaHistoryScroll(
          badge: '✍️ Scroll 1',
          titleMl: 'തിരുവിതാംകൂറിലെ മെമ്മോറിയലുകൾ',
          titleEn: 'Memorials in Travancore',
          eraYear: '1891 & 1896',
          storyMl:
              'തിരുവിതാംകൂർ സർക്കാർ സർവീസിൽ മലയാളികൾക്ക് പ്രാതിനിധ്യം ആവശ്യപ്പെട്ട് 1891 ജനുവരി 1-ന് ശ്രീമൂലം തിരുനാളിന് സമർപ്പിച്ച നിവേദനമാണ് മലയാളി മെമ്മോറിയൽ (ജി.പി. പിള്ള, കെ.പി. ശങ്കരമേനോൻ). തുടർന്ന് 1896-ൽ ഡോ. പൽപ്പുവിന്റെ നേതൃത്വത്തിൽ 13,176 പേർ ഒപ്പിട്ട ഈഴവ മെമ്മോറിയൽ സമർപ്പിച്ചു.',
          storyEn:
              'Malayali Memorial (Jan 1, 1891) led by G.P. Pillai demanded jobs for Travancore natives. In 1896, Dr. Palpu led the Ezhava Memorial with 13,176 signatures.',
          pscTipMl:
              'PSC Tip: മലയാളി മെമ്മോറിയലിൽ ആദ്യം ഒപ്പിട്ടത് = കെ.പി. ശങ്കരമേനോൻ; ഈഴവ മെമ്മോറിയലിന് നേതൃത്വം നൽകിയത് = ഡോ. പൽപ്പു.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: '1896-ലെ ഈഴവ മെമ്മോറിയലിന് നേതൃത്വം നൽകിയത് ആര്?',
          questionEn: 'Who led the Ezhava Memorial of 1896?',
          options: ['ഡോ. പൽപ്പു', 'കുമാരനാശാൻ', 'സി. കേശവൻ'],
          correctIndex: 0,
          explanationMl: 'ഡോ. പൽപ്പുവിന്റെ നേതൃത്വത്തിലാണ് 1896-ൽ ഈഴവ മെമ്മോറിയൽ സമർപ്പിച്ചത്.',
        ),
      ],
    ),

    // Chapter 18
    KeralaHistoryChapterData(
      chapter: 18,
      titleMl: 'നിവർത്തന പ്രക്ഷോഭം & പുന്നപ്ര-വയലാർ',
      titleEn: 'Nivarthana & Punnapra-Vayalar',
      subtitleMl: '1932 നിവർത്തന പ്രക്ഷോഭം, 1946 പുന്നപ്ര-വയലാർ, സ്വതന്ത്ര തിരുവിതാംകൂർ',
      scrolls: [
        KeralaHistoryScroll(
          badge: '🚩 Scroll 1',
          titleMl: 'നിവർത്തന പ്രക്ഷോഭം & സ്വാതന്ത്ര്യ സമരം',
          titleEn: 'Nivarthana Agitation & People’s Struggles',
          eraYear: '1932 – 1947',
          storyMl:
              'നിയമസഭയിൽ ജനസംഖ്യാനുപാതിക പ്രാതിനിധ്യം ആവശ്യപ്പെട്ട് 1932-ൽ സി. കേശവൻ, എൻ.വി. ജോസഫ്, പി.കെ. കുഞ്ഞ് എന്നിവർ ചേർന്ന് നിവർത്തന പ്രക്ഷോഭം നയിച്ചു. സർ സി.പി. രാമസ്വാമി അയ്യരുടെ "അമേരിക്കൻ മോഡൽ" ഭരണത്തിനെതിരെ 1946 ഒക്ടോബറിൽ പുന്നപ്ര-വയലാർ സമരം നടന്നു.',
          storyEn:
              'Nivarthana Agitation (1932) led by C. Kesavan, N.V. Joseph, and P.K. Kunju demanded proportional representation. In Oct 1946, Punnapra-Vayalar uprising opposed Sir C.P.’s "American Model".',
          pscTipMl:
              'PSC Tip: "നിവർത്തനം" എന്ന പേര് നിർദ്ദേശിച്ചത് ഐ.സി. ചാക്കോയാണ്; കോഴഞ്ചേരി പ്രസംഗം നടത്തിയത് സി. കേശവൻ (1935).',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: '1935-ലെ പ്രസിദ്ധമായ കോഴഞ്ചേരി പ്രസംഗം നടത്തിയത് ആര്?',
          questionEn: 'Who delivered the famous Kozhencherry Speech in 1935?',
          options: ['സി. കേശവൻ', 'ടി.എം. വർഗീസ്', 'പട്ടം താണുപിള്ള'],
          correctIndex: 0,
          explanationMl: 'സി. കേശവനാണ് 1935-ൽ കോഴഞ്ചേരി പ്രസംഗം നടത്തിയത്.',
        ),
      ],
    ),
  ];
}
