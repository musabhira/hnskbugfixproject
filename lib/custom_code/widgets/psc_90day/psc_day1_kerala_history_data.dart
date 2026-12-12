// Kerala PSC Day 1 — Detailed Kerala History Chapter Data (Chapters 1–18)
// Includes real historical/landmark images and 4–5 PSC MCQs per chapter
// for the Flame-powered interactive history explorer & MCQ battle.
import 'package:pocket_mates_app/custom_code/services/pocket_psc_exam_catalog.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_day1_category_syllabi.dart';

class KeralaHistoryScroll {
  final String badge;
  final String titleMl;
  final String titleEn;
  final String eraYear;
  final String storyMl;
  final String storyEn;
  final String pscTipMl;
  final String? imageUrl;

  const KeralaHistoryScroll({
    required this.badge,
    required this.titleMl,
    required this.titleEn,
    required this.eraYear,
    required this.storyMl,
    required this.storyEn,
    required this.pscTipMl,
    this.imageUrl,
  });
}

class KeralaHistoryQuizQ {
  final String questionMl;
  final String questionEn;
  final List<String> options;
  final int correctIndex;
  final String explanationMl;
  final String? imageUrl;

  /// Question-bank subject key (e.g. `kh`, `pol`, `math`); null for legacy
  /// hand-written questions. See `PscStudyPlan`.
  final String? subject;

  /// Optional topic tag inside [subject] (e.g. `np`, `vitamins`).
  final String? tag;

  const KeralaHistoryQuizQ({
    required this.questionMl,
    required this.questionEn,
    required this.options,
    required this.correctIndex,
    required this.explanationMl,
    this.imageUrl,
    this.subject,
    this.tag,
  });
}

class KeralaHistoryChapterData {
  final int chapter;
  final String titleMl;
  final String titleEn;
  final String subtitleMl;
  final String? coverImageUrl;
  final List<KeralaHistoryScroll> scrolls;
  final List<KeralaHistoryQuizQ> quiz;

  /// Question-bank subject this chapter draws its MCQs from (null = legacy
  /// static chapter, served from [quiz]).
  final String? subject;

  /// Preferred question tags inside [subject].
  final List<String> tags;

  const KeralaHistoryChapterData({
    required this.chapter,
    required this.titleMl,
    required this.titleEn,
    required this.subtitleMl,
    this.coverImageUrl,
    required this.scrolls,
    required this.quiz,
    this.subject,
    this.tags = const [],
  });
}

class PscDay1KeralaHistoryData {
  static KeralaHistoryChapterData getChapter(int chapter) {
    return getChapterForDay(1, chapter);
  }

  static KeralaHistoryChapterData getChapterForDay(int day, int chapter) {
    final d = day.clamp(1, 90);
    final c = chapter.clamp(1, 18);
    final cat = PocketPscExamCatalog.currentExam.category;
    final catChapter = PscCategoryDay1Syllabi.getChapterForDayAndCategory(
      day: d,
      category: cat,
      chapter: c,
    );
    if (catChapter != null) return catChapter;
    final shifted = ((c - 1 + (d - 1) * 3) % _chapters.length);
    return _chapters[shifted];
  }

  static const _imgEdakkal =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Edakkal_Cave.jpg?width=800';
  static const _imgFortKochi =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Fort_Kochi.jpg?width=800';
  static const _imgPadmanabhaswamy =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Padmanabhaswamy_Temple,_Thiruvananthapuram,_Kerala.jpg?width=800';
  static const _imgVadakkunnathan =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Vadakkunnathan_Temple.jpg?width=800';
  static const _imgKappad =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Kappad_Beach.jpg?width=800';
  static const _imgDutchPalace =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Dutch_Palace_front_entry.jpg?width=800';
  static const _imgPadmanabhapuram =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Padmanabhapuram_Palace(1).jpg?width=800';
  static const _imgBekal =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Bekal_Fort_Kerala.jpg?width=800';
  static const _imgPazhassi =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Tomb_of_Veera_Pazhassi.JPG?width=800';
  static const _imgNarayanaGuru =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Narayana_Guru.jpg?width=800';
  static const _imgAyyankali =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Ayyankali_with_his_family_c._1901-1908.png?width=800';
  static const _imgVaikom =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Vaikom_Temple.JPG?width=800';
  static const _imgGuruvayur =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Guruvayur_Temple_-_view_from_Vadakke_Nada_(21209139446).jpg?width=800';

  static const List<KeralaHistoryChapterData> _chapters = [
    // Chapter 1
    KeralaHistoryChapterData(
      chapter: 1,
      titleMl: 'പ്രാചീന കേരളം & ശിലായുഗം',
      titleEn: 'Ancient Kerala & Stone Age',
      subtitleMl: 'എടക്കൽ ഗുഹകൾ, മഹാശിലായുഗ സ്മാരകങ്ങൾ, പരശുരാമ ഐതിഹ്യം',
      coverImageUrl: _imgEdakkal,
      scrolls: [
        KeralaHistoryScroll(
          badge: '📜 Scroll 1',
          titleMl: 'ശിലായുഗവും എടക്കൽ ഗുഹകളും',
          titleEn: 'Prehistoric Kerala & Edakkal Caves',
          eraYear: '6000 BCE – 1000 BCE',
          imageUrl: _imgEdakkal,
          storyMl:
              'കേരളത്തിലെ മനുഷ്യവാസത്തിന്റെ ഏറ്റവും പഴക്കമുള്ള തെളിവുകൾ വയനാട്ടിലെ അമ്പുകുത്തി മലയിലെ എടക്കൽ ഗുഹകളിൽ നിന്നാണ് ലഭിച്ചത്. നവീന ശിലായുഗത്തിലെ (Neolithic Age) ചിത്രലിപികൾ ഇവിടെ കൊത്തിവെച്ചിരിക്കുന്നു. 1890-ൽ മലബാർ പോലീസ് സൂപ്രണ്ടായിരുന്ന ഫ്രെഡ് ഫോസെറ്റാണ് (Fred Fawcett) എടക്കൽ ഗുഹകൾ കണ്ടെത്തിയത്.',
          storyEn:
              'The earliest evidence of human settlement in Kerala comes from the Edakkal Caves in Wayanad (Ambukuthi Hills). Its Neolithic petroglyphs were discovered in 1890 by Fred Fawcett.',
          pscTipMl:
              'PSC Tip: കേരളത്തിൽ പ്രാചീന ശിലായുഗ അവശിഷ്ടങ്ങൾ ആദ്യം കണ്ടെത്തിയത് പാലക്കാട് (കാഞ്ഞിരപ്പുഴ); മറയൂരിൽ മുനിയറകൾ (Dolmens) കാണപ്പെടുന്നു.',
        ),
        KeralaHistoryScroll(
          badge: '🪨 Scroll 2',
          titleMl: 'മഹാശിലായുഗ സ്മാരകങ്ങൾ (Megaliths)',
          titleEn: 'Megalithic Monuments of Kerala',
          eraYear: '1000 BCE – 300 CE',
          imageUrl: _imgEdakkal,
          storyMl:
              'കേരളത്തിൽ ഇരുമ്പുയുഗം അഥവാ മഹാശിലായുഗ സംസ്കാരം സമ്പന്നമായിരുന്നു. നന്നങ്ങാടി (Urn Burials), കുടക്കല്ല് (Umbrella Stones), തൊപ്പിക്കല്ല് (Hat Stones), മുനിയറ (Dolmens) എന്നിവ പ്രധാന സ്മാരകങ്ങളാണ്. തൃശൂരിലെ അരിയന്നൂർ, ചേരമങ്ങാട് എന്നിവിടങ്ങളിൽ കുടക്കല്ലുകൾ കാണാം.',
          storyEn:
              'Kerala had a rich Megalithic / Iron Age culture featuring Nannangadi (urn burials), Kudakkallu (umbrella stones), Thoppikkallu (hat stones), and Muniyara (dolmens).',
          pscTipMl:
              'PSC Tip: തൃശൂരിലെ പോർക്കളം, പാലക്കാട്ടെ മലമ്പുഴ, ഇടുക്കിയിലെ മറയൂർ എന്നിവ മഹാശിലായുഗ കേന്ദ്രങ്ങളാണ്.',
        ),
        KeralaHistoryScroll(
          badge: '🌊 Scroll 3',
          titleMl: 'ഐതിഹ്യങ്ങളും അശോക ശാസനവും',
          titleEn: 'Legends & Ashoka’s Rock Edict',
          eraYear: '3rd Century BCE',
          imageUrl: _imgPadmanabhaswamy,
          storyMl:
              'കേരളോല്പത്തി പ്രകാരം പരശുരാമൻ മഴുവെറിഞ്ഞ് ഗോകർണം മുതൽ കന്യാകുമാരി വരെയുള്ള ഭൂമി വീണ്ടെടുത്തു എന്നാണ് ഐതിഹ്യം. അശോകന്റെ രണ്ടാം ശിലാശാസനത്തിൽ കേരളത്തെ "കേരളപുത്ര" (Keralaputra) എന്നാണ് പരാമർശിച്ചിരിക്കുന്നത്.',
          storyEn:
              'According to Keralolpathi, Parasurama reclaimed Kerala from the sea. Emperor Ashoka’s 2nd Rock Edict refers to Kerala as "Keralaputra".',
          pscTipMl:
              'PSC Tip: അശോകന്റെ ശിലാശാസനത്തിൽ പരാമർശിക്കുന്ന കേരളത്തിലെ രാജവംശം = കേരളപുത്ര (ചേരന്മാർ).',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'എടക്കൽ ഗുഹകൾ കണ്ടെത്തിയ ബ്രിട്ടീഷ് ഉദ്യോഗസ്ഥൻ ആര്?',
          questionEn: 'Who discovered the Edakkal Caves in 1890?',
          options: [
            'ഫ്രെഡ് ഫോസെറ്റ്',
            'വില്യം ലോഗൻ',
            'ഹെർമൻ ഗുണ്ടർട്ട്',
            'റോബർട്ട് ബ്രിസ്റ്റോ'
          ],
          correctIndex: 0,
          explanationMl:
              '1890-ൽ ഫ്രെഡ് ഫോസെറ്റാണ് വയനാട്ടിലെ എടക്കൽ ഗുഹകൾ കണ്ടെത്തിയത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'എടക്കൽ ഗുഹകൾ ഏത് മലനിരകളിലാണ് സ്ഥിതി ചെയ്യുന്നത്?',
          questionEn: 'In which hills are the Edakkal Caves located?',
          options: ['അഗസ്ത്യമല', 'അമ്പുകുത്തി മല', 'നീലഗിരി', 'ആനമുടി'],
          correctIndex: 1,
          explanationMl: 'വയനാട്ടിലെ അമ്പുകുത്തി മലയിലാണ് എടക്കൽ ഗുഹകൾ.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              'അശോകന്റെ രണ്ടാം ശിലാശാസനത്തിൽ കേരളം ഏത് പേരിലാണ് അറിയപ്പെട്ടത്?',
          questionEn: 'How was Kerala mentioned in Ashoka’s 2nd Rock Edict?',
          options: ['മൂഷികവംശം', 'കേരളപുത്ര', 'മാഹോദയപുരം', 'വഞ്ചി'],
          correctIndex: 1,
          explanationMl:
              'അശോകന്റെ 2-ാം ശിലാശാസനത്തിൽ "കേരളപുത്ര" എന്നാണ് രേഖപ്പെടുത്തിയിരിക്കുന്നത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              'കേരളത്തിൽ മുനിയറകൾ (Dolmens) ധാരാളമായി കാണപ്പെടുന്ന പ്രദേശം ഏത്?',
          questionEn: 'Where are Dolmens (Muniyara) famously found in Kerala?',
          options: ['മറയൂർ', 'ബേക്കൽ', 'വർക്കല', 'കുമരകം'],
          correctIndex: 0,
          explanationMl:
              'ഇടുക്കി ജില്ലയിലെ മറയൂരിലാണ് മുനിയറകൾ ധാരാളമായി കാണപ്പെടുന്നത്.',
        ),
      ],
    ),

    // Chapter 2
    KeralaHistoryChapterData(
      chapter: 2,
      titleMl: 'സംഘകാലം & ചേര സാമ്രാജ്യം',
      titleEn: 'Sangam Age & Early Cheras',
      subtitleMl: 'മുസിരിസ് തുറമുഖം, പതിറ്റുപ്പത്ത്, ചെങ്കുട്ടുവൻ',
      coverImageUrl: _imgFortKochi,
      scrolls: [
        KeralaHistoryScroll(
          badge: '👑 Scroll 1',
          titleMl: 'ഒന്നാം ചേര സാമ്രാജ്യം & തലസ്ഥാനം',
          titleEn: 'First Chera Empire & Capital',
          eraYear: '1st – 4th Century CE',
          imageUrl: _imgVadakkunnathan,
          storyMl:
              'സംഘകാലത്ത് കേരളം ഭരിച്ചിരുന്ന പ്രബല രാജവംശമായിരുന്നു ചേരന്മാർ. ഇവരുടെ തലസ്ഥാനം "വഞ്ചി" (തിരുവഞ്ചിക്കുളം) ആയിരുന്നു. അമ്പും വില്ലും (Bow & Arrow) ആയിരുന്നു രാജകീയ ചിഹ്നം. ഉദയൻ ചേരലാതനാണ് ആദ്യ ചേര രാജാവ്.',
          storyEn:
              'The Cheras ruled ancient Kerala during the Sangam Age from Vanchi. Their emblem was the Bow and Arrow, and Uthiyan Cheralathan was the earliest known Chera king.',
          pscTipMl:
              'PSC Tip: ചേര രാജാക്കന്മാരെക്കുറിച്ചുള്ള പ്രധാന സംഘകാല കൃതി = പതിറ്റുപ്പത്ത്.',
        ),
        KeralaHistoryScroll(
          badge: '⚓ Scroll 2',
          titleMl: 'മുസിരിസ് & കുരുമുളക് വ്യാപാരം',
          titleEn: 'Muziris Port & Spice Trade',
          eraYear: '1st Century CE',
          imageUrl: _imgFortKochi,
          storyMl:
              'കൊടുങ്ങല്ലൂരിന് സമീപമുള്ള മുസിരിസ് പ്രാചീന ലോകത്തിലെ ഏറ്റവും വലിയ സുഗന്ധവ്യഞ്ജന തുറമുഖമായിരുന്നു. കുരുമുളക് "യവനപ്രിയ" എന്നറിയപ്പെട്ടു. പട്ടണം ഉദ്ഖനനത്തിലൂടെ മുസിരിസിന്റെ അവശിഷ്ടങ്ങൾ കണ്ടെത്തി.',
          storyEn:
              'Muziris near Kodungallur was the premier port for black pepper ("Yavanapriya") traded with Rome. Pattanam excavations uncovered Muziris.',
          pscTipMl:
              'PSC Tip: കുരുമുളകിന്റെ പുരാതന സംസ്കൃത/യവന നാമം = യവനപ്രിയ.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'ചേര രാജവംശത്തിന്റെ രാജകീയ ചിഹ്നം എന്തായിരുന്നു?',
          questionEn: 'What was the royal emblem of the Chera dynasty?',
          options: ['മത്സ്യം', 'അമ്പും വില്ലും', 'കടുവ', 'സിംഹം'],
          correctIndex: 1,
          explanationMl: 'അമ്പും വില്ലും ആയിരുന്നു ചേരന്മാരുടെ ചിഹ്നം.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'ചിലപ്പതികാരം രചിച്ചത് ആരാണ്?',
          questionEn: 'Who authored Silappadikaram?',
          options: ['ഇളങ്കോവടികൾ', 'തിരുവള്ളുവർ', 'കുലശേഖര ആഴ്വാർ', 'കപിലർ'],
          correctIndex: 0,
          explanationMl:
              'ചേരൻ ചെങ്കുട്ടുവന്റെ സഹോദരൻ ഇളങ്കോവടികളാണ് ചിലപ്പതികാരം രചിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              '"യവനപ്രിയ" എന്ന് വിളിക്കപ്പെട്ടിരുന്ന സുഗന്ധവ്യഞ്ജനം ഏത്?',
          questionEn: 'Which spice was known as "Yavanapriya"?',
          options: ['ഏലം', 'കുരുമുളക്', 'കറുവാപ്പട്ട', 'ഇഞ്ചി'],
          correctIndex: 1,
          explanationMl:
              'കുരുമുളകിനെയാണ് യവനപ്രിയ (ഗ്രീക്കുകാർക്ക് പ്രിയപ്പെട്ടത്) എന്ന് വിളിച്ചിരുന്നത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              'പുരാതന മുസിരിസ് തുറമുഖത്തിന്റെ അവശിഷ്ടങ്ങൾ കണ്ടെത്തിയ പട്ടണം ഏത് ജില്ലയിലാണ്?',
          questionEn:
              'In which district is the Pattanam (Muziris) excavation site located?',
          options: ['തൃശൂർ', 'എറണാകുളം', 'കോഴിക്കോട്', 'കൊല്ലം'],
          correctIndex: 1,
          explanationMl: 'എറണാകുളം ജില്ലയിലെ വടക്കൻ പറവൂരിനടുത്താണ് പട്ടണം.',
        ),
      ],
    ),

    // Chapter 3
    KeralaHistoryChapterData(
      chapter: 3,
      titleMl: 'രണ്ടാം ചേര സാമ്രാജ്യം & മഹോദയപുരം',
      titleEn: 'Second Chera Empire (Kulasekharas)',
      subtitleMl: 'കൊല്ലവർഷം, തരിസാപ്പള്ളി ശാസനം, ജൂത ശാസനം',
      coverImageUrl: _imgVadakkunnathan,
      scrolls: [
        KeralaHistoryScroll(
          badge: '🏛️ Scroll 1',
          titleMl: 'കുലശേഖര സാമ്രാജ്യം & കൊല്ലവർഷം',
          titleEn: 'Kulasekhara Empire & Kollam Era',
          eraYear: '800 CE – 1102 CE',
          imageUrl: _imgVadakkunnathan,
          storyMl:
              'കുലശേഖര ആഴ്വാർ സ്ഥാപിച്ച രണ്ടാം ചേര സാമ്രാജ്യത്തിന്റെ തലസ്ഥാനം മഹോദയപുരം (കൊടുങ്ങല്ലൂർ) ആയിരുന്നു. AD 825-ൽ കൊല്ലവർഷം ആരംഭിച്ചു. AD 830-ലെ വാഴപ്പള്ളി ശാസനമാണ് കേരളത്തിലെ ആദ്യത്തെ ലഭ്യമായ ലിഖിതം.',
          storyEn:
              'Founded by Kulasekhara Alwar with capital at Mahodayapuram. The Kollam Era began in 825 CE. Vazhappally inscription (830 CE) is Kerala’s earliest available inscription.',
          pscTipMl: 'PSC Tip: കൊല്ലവർഷം ആരംഭിച്ചത് = AD 825 (ചിങ്ങം 1).',
        ),
        KeralaHistoryScroll(
          badge: '📜 Scroll 2',
          titleMl: 'തരിസാപ്പള്ളി & ജൂത ചെപ്പേടുകൾ',
          titleEn: 'Tarisapalli & Jewish Copper Plates',
          eraYear: '849 CE & 1000 CE',
          imageUrl: _imgDutchPalace,
          storyMl:
              'സ്ഥാണു രവിവർമ്മയുടെ കാലത്ത് 849-ൽ അയ്യനടികൾ തിരുവടികൾ നൽകിയ "തരിസാപ്പള്ളി ചെപ്പേട്" ക്രിസ്ത്യൻ വ്യാപാരികൾക്കുള്ള രേഖയാണ്. 1000 CE-ൽ ഭാസ്കര രവിവർമ്മൻ ജോസഫ് റബ്ബാന് "ജൂത ശാസനം" നൽകി.',
          storyEn:
              'Tarisapalli Copper Plates (849 CE) granted rights to Christian merchants, and the Jewish Copper Plate (1000 CE) was given to Joseph Rabban by Bhaskara Ravi Varman.',
          pscTipMl: 'PSC Tip: ജൂത ശാസനം നൽകിയത് = ഭാസ്കര രവിവർമ്മൻ (AD 1000).',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'കൊല്ലവർഷം (മലയാള വർഷം) ആരംഭിച്ച വർഷം ഏത്?',
          questionEn: 'When did the Kollam Era begin?',
          options: ['AD 825', 'AD 849', 'AD 1000', 'AD 788'],
          correctIndex: 0,
          explanationMl: 'AD 825-ലാണ് കൊല്ലവർഷം ആരംഭിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'ജോസഫ് റബ്ബാന് ജൂത ശാസനം നൽകിയ ചേര രാജാവ് ആര്?',
          questionEn: 'Who issued the Jewish Copper Plate to Joseph Rabban?',
          options: [
            'രാജശേഖര വർമ്മ',
            'ഭാസ്കര രവിവർമ്മൻ',
            'സ്ഥാണു രവിവർമ്മ',
            'രാമവർമ്മ കുലശേഖരൻ'
          ],
          correctIndex: 1,
          explanationMl: 'AD 1000-ൽ ഭാസ്കര രവിവർമ്മനാണ് ജൂത ശാസനം നൽകിയത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'രണ്ടാം ചേര സാമ്രാജ്യത്തിന്റെ തലസ്ഥാനം ഏതായിരുന്നു?',
          questionEn: 'What was the capital of the Second Chera Empire?',
          options: ['തിരുവനന്തപുരം', 'മഹോദയപുരം', 'കോഴിക്കോട്', 'പാലക്കാട്'],
          correctIndex: 1,
          explanationMl: 'മഹോദയപുരം (കൊടുങ്ങല്ലൂർ) ആയിരുന്നു തലസ്ഥാനം.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              'കേരളത്തിൽ കണ്ടെടുക്കപ്പെട്ടതിൽ ഏറ്റവും പഴക്കമുള്ള ശാസനം ഏത്?',
          questionEn: 'Which is the earliest available inscription in Kerala?',
          options: [
            'തരിസാപ്പള്ളി ശാസനം',
            'വാഴപ്പള്ളി ശാസനം',
            'ജൂത ശാസനം',
            'ഹജൂർ ചെപ്പേട്'
          ],
          correctIndex: 1,
          explanationMl: 'AD 830-ലെ വാഴപ്പള്ളി ശാസനമാണ് ഏറ്റവും പഴക്കമുള്ളത്.',
        ),
      ],
    ),

    // Chapter 4
    KeralaHistoryChapterData(
      chapter: 4,
      titleMl: 'വിദേശ സഞ്ചാരികൾ & വ്യാപാരം',
      titleEn: 'Foreign Travellers in Kerala',
      subtitleMl: 'സുലൈമാൻ, മാർക്കോ പോളോ, ഇബ്ൻ ബത്തൂത്ത, നിക്കോളോ കോണ്ടി',
      coverImageUrl: _imgKappad,
      scrolls: [
        KeralaHistoryScroll(
          badge: '🧭 Scroll 1',
          titleMl: 'അറബ്, ചൈനീസ് & യൂറോപ്യൻ സഞ്ചാരികൾ',
          titleEn: 'Famous Travellers to Kerala',
          eraYear: '9th – 15th Century',
          imageUrl: _imgKappad,
          storyMl:
              'AD 851-ൽ അറബ് സഞ്ചാരി സുലൈമാനും, 1292-ൽ വെനീഷ്യൻ സഞ്ചാരി മാർക്കോ പോളോയും (കൊല്ലം), 14-ാം നൂറ്റാണ്ടിൽ ഇബ്ൻ ബത്തൂത്തയും (കോഴിക്കോട്), 1442-ൽ പേർഷ്യൻ സഞ്ചാരി അബ്ദുൾ റസാഖും കേരളം സന്ദർശിച്ചു.',
          storyEn:
              'Sulaiman (851 CE), Marco Polo (1292 CE at Kollam), Ibn Battuta (Kozhikode), and Abdul Razzaq (1442) left rich historical accounts of Kerala.',
          pscTipMl:
              'PSC Tip: മാർക്കോ പോളോ കൊല്ലത്തെ "കോയിലം" (Coilum) എന്ന് വിളിച്ചു.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: '1292-ൽ കൊല്ലം സന്ദർശിച്ച വെനീഷ്യൻ സഞ്ചാരി ആര്?',
          questionEn: 'Which Venetian traveller visited Kollam in 1292?',
          options: [
            'ഇബ്ൻ ബത്തൂത്ത',
            'മാർക്കോ പോളോ',
            'നിക്കോളോ കോണ്ടി',
            'സുലൈമാൻ'
          ],
          correctIndex: 1,
          explanationMl: 'മാർക്കോ പോളോ 1292-ൽ കൊല്ലം സന്ദർശിച്ചു.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'AD 851-ൽ കേരളം സന്ദർശിച്ച അറബ് സഞ്ചാരി ആര്?',
          questionEn: 'Which Arab traveller visited Kerala in 851 CE?',
          options: ['അൽ ബറൂണി', 'സുലൈമാൻ', 'ഇബ്ൻ ബത്തൂത്ത', 'അൽ മസൂദി'],
          correctIndex: 1,
          explanationMl: 'സുലൈമാനാണ് AD 851-ൽ എത്തിയ പ്രമുഖ അറബ് സഞ്ചാരി.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              '1442-ൽ സാമൂതിരിയുടെ സദസ്സ് സന്ദർശിച്ച പേർഷ്യൻ സഞ്ചാരി ആര്?',
          questionEn:
              'Which Persian ambassador visited Zamorin’s court in 1442?',
          options: ['അബ്ദുൾ റസാഖ്', 'മാ ഹുവാൻ', 'വാർത്തെമ', 'ഡൊമിംഗോ പേസ്'],
          correctIndex: 0,
          explanationMl:
              'പേർഷ്യൻ സഞ്ചാരി അബ്ദുൾ റസാഖാണ് 1442-ൽ കോഴിക്കോട് എത്തിയത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              'കേരളത്തിലെ കായലുകളെയും കോഴിക്കോടിനെയും കുറിച്ച് എഴുതിയ മൊറോക്കൻ സഞ്ചാരി?',
          questionEn: 'Which Moroccan traveller praised Kozhikode port?',
          options: ['മാർക്കോ പോളോ', 'ഇബ്ൻ ബത്തൂത്ത', 'ഫാഹിയാൻ', 'മെഗസ്തനീസ്'],
          correctIndex: 1,
          explanationMl:
              'മൊറോക്കൻ സഞ്ചാരിയായ ഇബ്ൻ ബത്തൂത്ത കോഴിക്കോടിനെ പ്രശംസിച്ചു.',
        ),
      ],
    ),

    // Chapter 5
    KeralaHistoryChapterData(
      chapter: 5,
      titleMl: 'വേണാട് & കൊച്ചി രാജവംശം',
      titleEn: 'Venad & Kochi Kingdoms',
      subtitleMl: 'സ്വരൂപങ്ങൾ, രവിവർമ്മ കുലശേഖരൻ, ശക്തൻ തമ്പുരാൻ',
      coverImageUrl: _imgPadmanabhapuram,
      scrolls: [
        KeralaHistoryScroll(
          badge: '🏰 Scroll 1',
          titleMl: 'വേണാടും കൊച്ചിയും',
          titleEn: 'Venad & Sakthan Thampuran',
          eraYear: '12th – 18th Century',
          imageUrl: _imgPadmanabhapuram,
          storyMl:
              'വേണാട് "തൃപ്പാപ്പൂർ സ്വരൂപം" എന്നും കൊച്ചി "പെരുമ്പടപ്പ് സ്വരൂപം" എന്നും അറിയപ്പെട്ടു. കൊച്ചി രാജാവായിരുന്ന ശക്തൻ തമ്പുരാനാണ് (രാമവർമ്മ ഒമ്പതാമൻ) തൃശൂർ നഗരവും തൃശൂർ പൂരവും ആരംഭിച്ചത്.',
          storyEn:
              'Venad was known as Thrippappoor Swaroopam and Kochi as Perumpadappu Swaroopam. Sakthan Thampuran built Thrissur and started Thrissur Pooram.',
          pscTipMl: 'PSC Tip: തൃശൂർ പൂരം ആരംഭിച്ചത് = ശക്തൻ തമ്പുരാൻ.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'തൃശൂർ പൂരം ആരംഭിച്ച കൊച്ചി രാജാവ് ആര്?',
          questionEn: 'Which Kochi ruler initiated Thrissur Pooram?',
          options: [
            'മാർത്താണ്ഡവർമ്മ',
            'ശക്തൻ തമ്പുരാൻ',
            'രവിവർമ്മ കുലശേഖരൻ',
            'ധർമ്മരാജ'
          ],
          correctIndex: 1,
          explanationMl: 'ശക്തൻ തമ്പുരാനാണ് തൃശൂർ പൂരം ആരംഭിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'വേണാട് രാജവംശം ഏത് സ്വരൂപമായാണ് അറിയപ്പെട്ടത്?',
          questionEn: 'By which Swaroopam name was Venad known?',
          options: [
            'നെടിയിരുപ്പ് സ്വരൂപം',
            'തൃപ്പാപ്പൂർ സ്വരൂപം',
            'പെരുമ്പടപ്പ് സ്വരൂപം',
            'കോലത്തുനാട്'
          ],
          correctIndex: 1,
          explanationMl: 'വേണാട് തൃപ്പാപ്പൂർ സ്വരൂപം എന്നാണ് അറിയപ്പെട്ടത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'കൊച്ചി രാജവംശത്തിന്റെ സ്വരൂപം ഏതാണ്?',
          questionEn: 'What was the Swaroopam name of the Kochi kingdom?',
          options: [
            'പെരുമ്പടപ്പ് സ്വരൂപം',
            'തൃപ്പാപ്പൂർ സ്വരൂപം',
            'ഇളയിടത്ത് സ്വരൂപം',
            'ദേശിങ്ങനാട്'
          ],
          correctIndex: 0,
          explanationMl: 'പെരുമ്പടപ്പ് സ്വരൂപം ആണ് കൊച്ചി.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              '"സംഗ്രാമധീരൻ" എന്ന് വിശേഷിപ്പിക്കപ്പെട്ട വേണാട് രാജാവ് ആര്?',
          questionEn: 'Which Venad ruler had the title "Sangramadhira"?',
          options: [
            'ഉദയമാർത്താണ്ഡവർമ്മ',
            'രവിവർമ്മ കുലശേഖരൻ',
            'ബാലരാമവർമ്മ',
            'ആദിത്യവർമ്മ'
          ],
          correctIndex: 1,
          explanationMl: 'രവിവർമ്മ കുലശേഖരനാണ് സംഗ്രാമധീരൻ എന്നറിയപ്പെട്ടത്.',
        ),
      ],
    ),

    // Chapter 6
    KeralaHistoryChapterData(
      chapter: 6,
      titleMl: 'സാമൂതിരി & മാമാങ്കം',
      titleEn: 'Zamorin & Mamankam',
      subtitleMl:
          'നെടിയിരുപ്പ് സ്വരൂപം, തിരുനാവായ മാമാങ്കം, കുഞ്ഞാലി മരയ്ക്കാർ',
      coverImageUrl: _imgKappad,
      scrolls: [
        KeralaHistoryScroll(
          badge: '⚔️ Scroll 1',
          titleMl: 'സാമൂതിരിയും മാമാങ്കവും',
          titleEn: 'Zamorin, Kunjali & Mamankam',
          eraYear: '12th – 18th Century',
          imageUrl: _imgKappad,
          storyMl:
              'കോഴിക്കോട് സാമൂതിരിമാർ "നെടിയിരുപ്പ് സ്വരൂപം" എന്നറിയപ്പെട്ടു. കുഞ്ഞാലി മരയ്ക്കാർമാർ സാമൂതിരിയുടെ നാവികത്തലവന്മാരായിരുന്നു. തിരുനാവായയിൽ 12 വർഷത്തിലൊരിക്കൽ നടന്നിരുന്ന മാമാങ്കം അവസാനമായി 1755-ലാണ് നടന്നത്.',
          storyEn:
              'The Zamorins (Nediyiruppu Swaroopam) were defended by the Kunjali Marakkars. The last 12-yearly Mamankam festival at Tirunavaya took place in 1755.',
          pscTipMl:
              'PSC Tip: അവസാന മാമാങ്കം = 1755 (ഭാരതപ്പുഴ തീരത്ത് തിരുനാവായയിൽ).',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'അവസാന മാമാങ്കം തിരുനാവായയിൽ നടന്ന വർഷം ഏത്?',
          questionEn: 'In which year was the last Mamankam held?',
          options: ['1741', '1755', '1792', '1663'],
          correctIndex: 1,
          explanationMl: '1755-ലാണ് അവസാന മാമാങ്കം നടന്നത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'മാമാങ്കം ഏത് നദിയുടെ തീരത്താണ് നടന്നിരുന്നത്?',
          questionEn: 'On which river bank was Mamankam celebrated?',
          options: ['പെരിയാർ', 'ഭാരതപ്പുഴ', 'പമ്പ', 'ചാലിയാർ'],
          correctIndex: 1,
          explanationMl:
              'ഭാരതപ്പുഴയുടെ തീരത്തുള്ള തിരുനാവായയിലാണ് മാമാങ്കം നടന്നിരുന്നത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              'സാമൂതിരിയുടെ നാവികപ്പടത്തലവന്മാർ ഏത് പേരിലാണ് അറിയപ്പെട്ടത്?',
          questionEn: 'Who were the naval admirals of the Zamorin?',
          options: [
            'കുഞ്ഞാലി മരയ്ക്കാർ',
            'ചാവേറുകൾ',
            'കാർത്താക്കൾ',
            'നായന്മാർ'
          ],
          correctIndex: 0,
          explanationMl:
              'കുഞ്ഞാലി മരയ്ക്കാർമാരായിരുന്നു സാമൂതിരിയുടെ നാവികത്തലവന്മാർ.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'സാമൂതിരി രാജവംശത്തിന്റെ സ്വരൂപം ഏതാണ്?',
          questionEn: 'What was the Swaroopam name of the Zamorins?',
          options: [
            'നെടിയിരുപ്പ് സ്വരൂപം',
            'തൃപ്പാപ്പൂർ സ്വരൂപം',
            'പെരുമ്പടപ്പ് സ്വരൂപം',
            'ആറങ്ങോട്ട് സ്വരൂപം'
          ],
          correctIndex: 0,
          explanationMl: 'നെടിയിരുപ്പ് സ്വരൂപം ആണ് സാമൂതിരിമാരുടേത്.',
        ),
      ],
    ),

    // Chapter 7
    KeralaHistoryChapterData(
      chapter: 7,
      titleMl: 'പോർച്ചുഗീസ് & ഡച്ച് അധിനിവേശം',
      titleEn: 'Portuguese & Dutch Arrival',
      subtitleMl: 'വാസ്കോ ഡ ഗാമ 1498, ഫോർട്ട് കൊച്ചി, ഹോർത്തൂസ് മലബാറിക്കസ്',
      coverImageUrl: _imgDutchPalace,
      scrolls: [
        KeralaHistoryScroll(
          badge: '⛵ Scroll 1',
          titleMl: 'പോർച്ചുഗീസുകാരും ഡച്ചുകാരും',
          titleEn: 'Da Gama (1498) & Hortus Malabaricus',
          eraYear: '1498 – 1795',
          imageUrl: _imgDutchPalace,
          storyMl:
              '1498 മെയ് 20-ന് വാസ്കോ ഡ ഗാമ "സാവോ ഗബ്രിയേൽ" കപ്പലിൽ കാപ്പാട് വന്നിറങ്ങി. 1503-ൽ കൊച്ചിയിൽ ഫോർട്ട് മാനുവൽ നിർമ്മിച്ചു. പിന്നീട് 1663-ൽ ഡച്ചുകാർ കൊച്ചി പിടിച്ചു; ഹെൻട്രിക് വാൻ റീഡ് ഇട്ടി അച്യുതന്റെ സഹായത്തോടെ "ഹോർത്തൂസ് മലബാറിക്കസ്" തയ്യാറാക്കി.',
          storyEn:
              'Vasco da Gama landed at Kappad on May 20, 1498. The Dutch captured Kochi in 1663 and compiled Hortus Malabaricus with physician Itty Achuthan.',
          pscTipMl:
              'PSC Tip: ഹോർത്തൂസ് മലബാറിക്കസിൽ സഹായിച്ച മലയാളി വൈദ്യൻ = ഇട്ടി അച്യുതൻ.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'വാസ്കോ ഡ ഗാമ കാപ്പാട് വന്നിറങ്ങിയ തീയതി ഏത്?',
          questionEn: 'When did Vasco da Gama land at Kappad?',
          options: [
            '1498 മെയ് 20',
            '1500 ഓഗസ്റ്റ് 15',
            '1503 ജനുവരി 1',
            '1492 ഒക്ടോബർ 12'
          ],
          correctIndex: 0,
          explanationMl: '1498 മെയ് 20-നാണ് വാസ്കോ ഡ ഗാമ കാപ്പാട് എത്തിയത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              'ഹോർത്തൂസ് മലബാറിക്കസ് തയ്യാറാക്കാൻ സഹായിച്ച മലയാളി വൈദ്യൻ ആര്?',
          questionEn:
              'Which Kerala physician helped compile Hortus Malabaricus?',
          options: ['ഇട്ടി അച്യുതൻ', 'രാമൻ തമ്പി', 'അപ്പു വൈദ്യൻ', 'അയ്യപ്പൻ'],
          correctIndex: 0,
          explanationMl: 'ഇട്ടി അച്യുതനാണ് വാൻ റീഡിനെ സഹായിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              'ഇന്ത്യയിലെ ആദ്യത്തെ യൂറോപ്യൻ കോട്ടയായ ഫോർട്ട് മാനുവൽ എവിടെയാണ്?',
          questionEn:
              'Where was Fort Manuel (first European fort in India) built?',
          options: ['കോഴിക്കോട്', 'കൊച്ചി', 'കണ്ണൂർ', 'കൊല്ലം'],
          correctIndex: 1,
          explanationMl:
              '1503-ൽ പോർച്ചുഗീസുകാർ കൊച്ചിയിലാണ് ഫോർട്ട് മാനുവൽ നിർമ്മിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'വാസ്കോ ഡ ഗാമയുടെ കപ്പലിന്റെ പേരെന്തായിരുന്നു?',
          questionEn: 'What was the name of Vasco da Gama’s flagship?',
          options: ['സാന്താ മരിയ', 'സാവോ ഗബ്രിയേൽ', 'വിക്ടോറിയ', 'മേരി'],
          correctIndex: 1,
          explanationMl:
              'സാവോ ഗബ്രിയേൽ (Sao Gabriel) ആയിരുന്നു കപ്പലിന്റെ പേര്.',
        ),
      ],
    ),

    // Chapter 8
    KeralaHistoryChapterData(
      chapter: 8,
      titleMl: 'മാർത്താണ്ഡവർമ്മ & കുളച്ചൽ യുദ്ധം',
      titleEn: 'Marthanda Varma & Battle of Colachel',
      subtitleMl: '1741 കുളച്ചൽ യുദ്ധം, തൃപ്പടിദാനം 1750, ഡിലനോയ്',
      coverImageUrl: _imgPadmanabhaswamy,
      scrolls: [
        KeralaHistoryScroll(
          badge: '⚔️ Scroll 1',
          titleMl: 'കുളച്ചൽ യുദ്ധവും തൃപ്പടിദാനവും',
          titleEn: 'Battle of Colachel & Thrippadidanam',
          eraYear: '1741 & 1750',
          imageUrl: _imgPadmanabhaswamy,
          storyMl:
              'ആധുനിക തിരുവിതാംകൂറിന്റെ ശില്പിയായ മാർത്താണ്ഡവർമ്മ 1741 ഓഗസ്റ്റ് 10-ന് കുളച്ചൽ യുദ്ധത്തിൽ ഡച്ചുകാരെ തോൽപ്പിച്ചു. പിടിക്കപ്പെട്ട ഡിലനോയ് "വലിയ കപ്പിത്താൻ" ആയി. 1750 ജനുവരി 3-ന് തൃപ്പടിദാനം നടത്തി രാജ്യം പത്മനാഭസ്വാമിക്ക് സമർപ്പിച്ചു.',
          storyEn:
              'Marthanda Varma defeated the Dutch at Colachel (Aug 10, 1741) and dedicated Travancore to Sri Padmanabhaswamy via Thrippadidanam (Jan 3, 1750).',
          pscTipMl: 'PSC Tip: തിരുവിതാംകൂറിന്റെ "വലിയ കപ്പിത്താൻ" = ഡിലനോയ്.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'കുളച്ചൽ യുദ്ധം നടന്ന വർഷം ഏത്?',
          questionEn: 'In which year was the Battle of Colachel fought?',
          options: ['1729', '1741', '1750', '1755'],
          correctIndex: 1,
          explanationMl:
              '1741-ലാണ് മാർത്താണ്ഡവർമ്മ ഡച്ചുകാരെ തോൽപ്പിച്ച കുളച്ചൽ യുദ്ധം.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'മാർത്താണ്ഡവർമ്മ തൃപ്പടിദാനം നടത്തിയ വർഷം ഏത്?',
          questionEn: 'When did Marthanda Varma perform Thrippadidanam?',
          options: ['1741', '1750', '1758', '1729'],
          correctIndex: 1,
          explanationMl: '1750 ജനുവരി 3-നായിരുന്നു തൃപ്പടിദാനം.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              'തിരുവിതാംകൂർ സൈന്യത്തിന്റെ "വലിയ കപ്പിത്താൻ" എന്നറിയപ്പെട്ടത് ആര്?',
          questionEn: 'Who became "Valiya Kappithan" of Travancore’s army?',
          options: ['വാൻ റീഡ്', 'ഡിലനോയ്', 'അൽബുക്കർക്ക്', 'കാർലോസ്'],
          correctIndex: 1,
          explanationMl:
              'ഡച്ച് സൈന്യാധിപനായിരുന്ന ഡിലനോയ് ആണ് വലിയ കപ്പിത്താൻ ആയത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'ആധുനിക തിരുവിതാംകൂറിന്റെ ശില്പി എന്നറിയപ്പെടുന്നത് ആര്?',
          questionEn: 'Who is known as the Maker of Modern Travancore?',
          options: [
            'ധർമ്മരാജ',
            'മാർത്താണ്ഡവർമ്മ',
            'സ്വാതിതിരുനാൾ',
            'ശ്രീ ചിത്തിരതിരുനാൾ'
          ],
          correctIndex: 1,
          explanationMl:
              'അനിഴം തിരുനാൾ മാർത്താണ്ഡവർമ്മയാണ് ആധുനിക തിരുവിതാംകൂറിന്റെ ശില്പി.',
        ),
      ],
    ),

    // Chapter 9
    KeralaHistoryChapterData(
      chapter: 9,
      titleMl: 'ടിപ്പു സുൽത്താൻ & മലബാർ',
      titleEn: 'Tipu Sultan & Malabar',
      subtitleMl: 'നെടുങ്കോട്ട, ശ്രീരംഗപട്ടണം ഉടമ്പടി 1792, ബേക്കൽ കോട്ട',
      coverImageUrl: _imgBekal,
      scrolls: [
        KeralaHistoryScroll(
          badge: '🐅 Scroll 1',
          titleMl: 'മൈസൂർ ആക്രമണവും 1792 ഉടമ്പടിയും',
          titleEn: 'Mysore Invasion & 1792 Treaty',
          eraYear: '1766 – 1792',
          imageUrl: _imgBekal,
          storyMl:
              'ഹൈദരാലിയും ടിപ്പു സുൽത്താനും മലബാർ കീഴടക്കി. 1789-ൽ ടിപ്പു തിരുവിതാംകൂറിലെ നെടുങ്കോട്ട ആക്രമിച്ചു. തുടർന്ന് നടന്ന മൂന്നാം ആംഗ്ലോ-മൈസൂർ യുദ്ധത്തിനൊടുവിൽ 1792-ലെ ശ്രീരംഗപട്ടണം ഉടമ്പടി പ്രകാരം മലബാർ ബ്രിട്ടീഷുകാർക്ക് ലഭിച്ചു.',
          storyEn:
              'Tipu’s attack on Nedumkotta (1789) led to the 3rd Anglo-Mysore War and the 1792 Treaty of Seringapatam, ceding Malabar to the British.',
          pscTipMl:
              'PSC Tip: 1792-ലെ ശ്രീരംഗപട്ടണം ഉടമ്പടി പ്രകാരം മലബാർ ബ്രിട്ടീഷ് ഭരണത്തിലായി.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'മലബാർ ബ്രിട്ടീഷുകാർക്ക് ലഭിച്ച ഉടമ്പടി ഏത്?',
          questionEn: 'Which treaty ceded Malabar to the British in 1792?',
          options: [
            'മാവേലിക്കര ഉടമ്പടി',
            'ശ്രീരംഗപട്ടണം ഉടമ്പടി',
            'തൃപ്പടിദാനം',
            'മംഗലാപുരം ഉടമ്പടി'
          ],
          correctIndex: 1,
          explanationMl:
              '1792-ലെ ശ്രീരംഗപട്ടണം ഉടമ്പടിയിലൂടെയാണ് മലബാർ ബ്രിട്ടീഷുകാർക്ക് ലഭിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              'ടിപ്പു സുൽത്താൻ 1789-ൽ ആക്രമിച്ച തിരുവിതാംകൂറിന്റെ പ്രതിരോധ മതിൽ ഏത്?',
          questionEn: 'Which Travancore defence line did Tipu attack in 1789?',
          options: [
            'നെടുങ്കോട്ട',
            'ബേക്കൽ കോട്ട',
            'പാലക്കാട് കോട്ട',
            'ആഞ്ചുതെങ്ങ്'
          ],
          correctIndex: 0,
          explanationMl:
              'നെടുങ്കോട്ട (Travancore Lines) ആക്രമിച്ചതാണ് യുദ്ധത്തിന് കാരണമായത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              'കേരളത്തിലെ ഏറ്റവും വലിയ കോട്ടയായ ബേക്കൽ കോട്ട ഏത് ജില്ലയിലാണ്?',
          questionEn: 'In which district is Bekal Fort located?',
          options: ['കണ്ണൂർ', 'കാസർഗോഡ്', 'പാലക്കാട്', 'മലപ്പുറം'],
          correctIndex: 1,
          explanationMl: 'കാസർഗോഡ് ജില്ലയിലാണ് ബേക്കൽ കോട്ട.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              'ടിപ്പു സുൽത്താന്റെ പിതാവും മലബാർ ആക്രമിച്ച ആദ്യ മൈസൂർ ഭരണാധികാരിയും ആര്?',
          questionEn: 'Who was Tipu Sultan’s father who first invaded Malabar?',
          options: ['ഹൈദരാലി', 'കൃഷ്ണരാജ വൊഡയാർ', 'ചിക്കദേവരായ', 'സഫ്ദർ അലി'],
          correctIndex: 0,
          explanationMl: 'ഹൈദരാലിയാണ് 1766-ൽ ആദ്യമായി മലബാർ ആക്രമിച്ചത്.',
        ),
      ],
    ),

    // Chapter 10
    KeralaHistoryChapterData(
      chapter: 10,
      titleMl: 'വേലുത്തമ്പി ദളവ & പഴശ്ശിരാജ',
      titleEn: 'Veluthampi Dalawa & Pazhassi Raja',
      subtitleMl: 'കുണ്ടറ വിളംബരം 1809, കേരള സിംഹം, കുറിച്ചിയ കലാപം',
      coverImageUrl: _imgPazhassi,
      scrolls: [
        KeralaHistoryScroll(
          badge: '🦁 Scroll 1',
          titleMl: 'കേരള സിംഹവും കുണ്ടറ വിളംബരവും',
          titleEn: 'Pazhassi Raja & Kundara Proclamation',
          eraYear: '1793 – 1809',
          imageUrl: _imgPazhassi,
          storyMl:
              'കേരളവർമ്മ പഴശ്ശിരാജ വയനാട്ടിൽ ബ്രിട്ടീഷുകാർക്കെതിരെ ഗറില്ലാ യുദ്ധം നയിച്ച് 1805 നവംബർ 30-ന് വീരമൃത്യു വരിച്ചു. 1809 ജനുവരി 11-ന് വേലുത്തമ്പി ദളവ ബ്രിട്ടീഷുകാർക്കെതിരെ പ്രസിദ്ധമായ കുണ്ടറ വിളംബരം പുറപ്പെടുവിച്ചു.',
          storyEn:
              'Pazhassi Raja fought guerrilla warfare in Wayanad until Nov 30, 1805. On Jan 11, 1809, Veluthampi Dalawa issued the Kundara Proclamation.',
          pscTipMl:
              'PSC Tip: കുണ്ടറ വിളംബരം = 1809 ജനുവരി 11; പഴശ്ശി സ്മാരകം = മാനന്തവാടി.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'കുണ്ടറ വിളംബരം പുറപ്പെടുവിച്ചത് ആര്?',
          questionEn: 'Who issued the Kundara Proclamation in 1809?',
          options: [
            'പഴശ്ശിരാജ',
            'വേലുത്തമ്പി ദളവ',
            'പാലിയത്തച്ചൻ',
            'ഉമ്മിണി തമ്പി'
          ],
          correctIndex: 1,
          explanationMl:
              '1809 ജനുവരി 11-ന് വേലുത്തമ്പി ദളവയാണ് കുണ്ടറ വിളംബരം പുറപ്പെടുവിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              '"കേരള സിംഹം" എന്നറിയപ്പെടുന്ന സ്വാതന്ത്ര്യ സമര പോരാളി ആര്?',
          questionEn: 'Who is known as the "Lion of Kerala"?',
          options: [
            'വേലുത്തമ്പി ദളവ',
            'പഴശ്ശിരാജ',
            'കുഞ്ഞാലി മരയ്ക്കാർ',
            'ചെമ്പിൽ അരയൻ'
          ],
          correctIndex: 1,
          explanationMl: 'കേരളവർമ്മ പഴശ്ശിരാജയാണ് കേരള സിംഹം.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'കുണ്ടറ വിളംബരം പുറപ്പെടുവിച്ച വർഷം ഏത്?',
          questionEn: 'In which year was the Kundara Proclamation issued?',
          options: ['1805', '1809', '1812', '1799'],
          correctIndex: 1,
          explanationMl: '1809 ജനുവരി 11-നായിരുന്നു കുണ്ടറ വിളംബരം.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'പഴശ്ശിരാജയുടെ ശവകുടീരം എവിടെയാണ് സ്ഥിതി ചെയ്യുന്നത്?',
          questionEn: 'Where is the tomb of Pazhassi Raja located?',
          options: ['മാനന്തവാടി', 'കൽപ്പറ്റ', 'തലശ്ശേരി', 'മട്ടന്നൂർ'],
          correctIndex: 0,
          explanationMl: 'വയനാട്ടിലെ മാനന്തവാടിയിലാണ് പഴശ്ശിരാജയുടെ ശവകുടീരം.',
        ),
      ],
    ),

    // Chapter 11
    KeralaHistoryChapterData(
      chapter: 11,
      titleMl: 'ചാന്നാർ ലഹള & ക്ഷേത്രപ്രവേശനം',
      titleEn: 'Channar Revolt & Temple Entry',
      subtitleMl: 'മേൽമുണ്ട് സമരം 1859, ക്ഷേത്രപ്രവേശന വിളംബരം 1936',
      coverImageUrl: _imgPadmanabhaswamy,
      scrolls: [
        KeralaHistoryScroll(
          badge: '🔥 Scroll 1',
          titleMl: 'ചാന്നാർ ലഹളയും 1936 വിളംബരവും',
          titleEn: 'Channar Revolt & Temple Entry 1936',
          eraYear: '1859 & 1936',
          imageUrl: _imgPadmanabhaswamy,
          storyMl:
              'തിരുവിതാംകൂറിലെ ചാന്നാർ സ്ത്രീകളുടെ മാറുമറയ്ക്കാനുള്ള അവകാശത്തിനായി നടന്ന സമരമാണ് ചാന്നാർ ലഹള (1813–1859). പിന്നീട് 1936 നവംബർ 12-ന് ശ്രീ ചിത്തിരതിരുനാൾ മഹാരാജാവ് ചരിത്രപ്രസിദ്ധമായ ക്ഷേത്രപ്രവേശന വിളംബരം പുറപ്പെടുവിച്ചു.',
          storyEn:
              'The Channar Revolt (1813–1859) won upper-cloth rights. On Nov 12, 1936, Maharaja Chithira Thirunal issued the Temple Entry Proclamation.',
          pscTipMl:
              'PSC Tip: ആധുനിക തിരുവിതാംകൂറിന്റെ മാഗ്നാകാർട്ട = ക്ഷേത്രപ്രവേശന വിളംബരം (1936 നവംബർ 12).',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl:
              'തിരുവിതാംകൂർ ക്ഷേത്രപ്രവേശന വിളംബരം പുറപ്പെടുവിച്ച തീയതി?',
          questionEn:
              'When was the Travancore Temple Entry Proclamation issued?',
          options: [
            '1936 നവംബർ 12',
            '1924 മാർച്ച് 30',
            '1931 നവംബർ 1',
            '1947 ഓഗസ്റ്റ് 15'
          ],
          correctIndex: 0,
          explanationMl:
              '1936 നവംബർ 12-നാണ് ക്ഷേത്രപ്രവേശന വിളംബരം പുറപ്പെടുവിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              'ക്ഷേത്രപ്രവേശന വിളംബരം പുറപ്പെടുവിച്ച തിരുവിതാംകൂർ രാജാവ് ആര്?',
          questionEn:
              'Which Travancore Maharaja issued the Temple Entry Proclamation?',
          options: [
            'ശ്രീമൂലം തിരുനാൾ',
            'ശ്രീ ചിത്തിരതിരുനാൾ',
            'ആയില്യം തിരുനാൾ',
            'വിശാഖം തിരുനാൾ'
          ],
          correctIndex: 1,
          explanationMl:
              'ശ്രീ ചിത്തിരതിരുനാൾ ബാലരാമവർമ്മയാണ് വിളംബരം പുറപ്പെടുവിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              'ചാന്നാർ ലഹളയ്ക്ക് അനുകൂലമായി ഉത്തരവ് പുറപ്പെടുവിച്ച തിരുവിതാംകൂർ രാജാവ്?',
          questionEn:
              'Which ruler issued the 1859 order granting rights after Channar Revolt?',
          options: [
            'ഉത്രാടം തിരുനാൾ മാർത്താണ്ഡവർമ്മ',
            'സ്വാതിതിരുനാൾ',
            'മാർത്താണ്ഡവർമ്മ',
            'ധർമ്മരാജ'
          ],
          correctIndex: 0,
          explanationMl:
              '1859-ൽ ഉത്രാടം തിരുനാൾ മാർത്താണ്ഡവർമ്മയാണ് ഉത്തരവ് പുറപ്പെടുവിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              '"ആധുനിക തിരുവിതാംകൂറിന്റെ മാഗ്നാകാർട്ട" എന്നറിയപ്പെടുന്നത് ഏത്?',
          questionEn: 'What is called the Magna Carta of Modern Travancore?',
          options: [
            'കുണ്ടറ വിളംബരം',
            'ക്ഷേത്രപ്രവേശന വിളംബരം',
            'പണ്ടാരപ്പാട്ട വിളംബരം',
            'മലയാളി മെമ്മോറിയൽ'
          ],
          correctIndex: 1,
          explanationMl:
              '1936-ലെ ക്ഷേത്രപ്രവേശന വിളംബരത്തെയാണ് ഇങ്ങനെ വിശേഷിപ്പിക്കുന്നത്.',
        ),
      ],
    ),

    // Chapter 12
    KeralaHistoryChapterData(
      chapter: 12,
      titleMl: 'ശ്രീനാരായണ ഗുരു & SNDP',
      titleEn: 'Sree Narayana Guru & SNDP',
      subtitleMl: 'അരുവിപ്പുറം പ്രതിഷ്ഠ 1888, SNDP 1903, സർവ്വമത സമ്മേളനം 1924',
      coverImageUrl: _imgNarayanaGuru,
      scrolls: [
        KeralaHistoryScroll(
          badge: '🕉️ Scroll 1',
          titleMl: 'അരുവിപ്പുറം & SNDP യോഗം',
          titleEn: 'Aruvippuram (1888) & SNDP (1903)',
          eraYear: '1888 – 1924',
          imageUrl: _imgNarayanaGuru,
          storyMl:
              '1888-ൽ ശ്രീനാരായണ ഗുരു അരുവിപ്പുറത്ത് ശിവപ്രതിഷ്ഠ നടത്തി. 1903 മെയ് 15-ന് ഗുരു സ്ഥിരം അധ്യക്ഷനും കുമാരനാശാൻ സെക്രട്ടറിയുമായി SNDP യോഗം രൂപീകരിച്ചു. 1924-ൽ ആലുവയിൽ സർവ്വമത സമ്മേളനം നടത്തി.',
          storyEn:
              'Sree Narayana Guru consecrated Shiva at Aruvippuram (1888), founded SNDP Yogam on May 15, 1903 (Kumaran Asan as Secretary), and hosted Asia’s first All-Religions Conference at Aluva (1924).',
          pscTipMl:
              'PSC Tip: "ഒരു ജാതി, ഒരു മതം, ഒരു ദൈവം മനുഷ്യന്" എന്ന സന്ദേശം നൽകിയത് ഗുരു.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'SNDP യോഗത്തിന്റെ ആദ്യ സെക്രട്ടറി ആരായിരുന്നു?',
          questionEn: 'Who was the first General Secretary of SNDP Yogam?',
          options: [
            'ഡോ. പൽപ്പു',
            'കുമാരനാശാൻ',
            'ടി.കെ. മാധവൻ',
            'സഹോദരൻ അയ്യപ്പൻ'
          ],
          correctIndex: 1,
          explanationMl:
              'മഹാകവി കുമാരനാശാനായിരുന്നു SNDP യോഗത്തിന്റെ ആദ്യ സെക്രട്ടറി.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'ശ്രീനാരായണ ഗുരു അരുവിപ്പുറം പ്രതിഷ്ഠ നടത്തിയ വർഷം ഏത്?',
          questionEn:
              'In which year did Sree Narayana Guru perform Aruvippuram Pratishtha?',
          options: ['1888', '1903', '1912', '1924'],
          correctIndex: 0,
          explanationMl:
              '1888-ലെ ശിവരാത്രി ദിനത്തിലാണ് അരുവിപ്പുറം പ്രതിഷ്ഠ നടന്നത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'SNDP യോഗം രൂപീകൃതമായ വർഷം ഏത്?',
          questionEn: 'When was SNDP Yogam founded?',
          options: [
            '1903 മെയ് 15',
            '1888 ഫെബ്രുവരി',
            '1914 ഒക്ടോബർ 31',
            '1907'
          ],
          correctIndex: 0,
          explanationMl: '1903 മെയ് 15-നാണ് SNDP യോഗം രൂപീകൃതമായത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              '1924-ൽ ശ്രീനാരായണ ഗുരു സർവ്വമത സമ്മേളനം സംഘടിപ്പിച്ചത് എവിടെയാണ്?',
          questionEn:
              'Where did Guru organize the All-Religions Conference in 1924?',
          options: ['ശിവഗിരി', 'ആലുവ', 'അരുവിപ്പുറം', 'ചെമ്പഴന്തി'],
          correctIndex: 1,
          explanationMl:
              'ആലുവ അദ്വൈതാശ്രമത്തിലാണ് 1924-ലെ സർവ്വമത സമ്മേളനം നടന്നത്.',
        ),
      ],
    ),

    // Chapter 13
    KeralaHistoryChapterData(
      chapter: 13,
      titleMl: 'അയ്യങ്കാളി & സാധുജന പരിപാലന സംഘം',
      titleEn: 'Ayyankali & SJPS',
      subtitleMl:
          'വില്ലുവണ്ടി സമരം 1893, സാധുജന പരിപാലന സംഘം 1907, കല്ലുമാല 1915',
      coverImageUrl: _imgAyyankali,
      scrolls: [
        KeralaHistoryScroll(
          badge: '🐂 Scroll 1',
          titleMl: 'വില്ലുവണ്ടി സമരവും അയ്യങ്കാളിയും',
          titleEn: 'Villuvandi Strike & Kallumala Agitation',
          eraYear: '1893 – 1915',
          imageUrl: _imgAyyankali,
          storyMl:
              '1893-ൽ വെങ്ങാനൂരിൽ അയ്യങ്കാളി വില്ലുവണ്ടി സമരം നയിച്ചു. 1907-ൽ സാധുജന പരിപാലന സംഘം സ്ഥാപിച്ചു. 1912-ൽ ശ്രീമൂലം പ്രജാസഭയിൽ അംഗമായി. 1915-ൽ കൊല്ലം പെരിനാട്ടിൽ കല്ലുമാല സമരം നയിച്ചു.',
          storyEn:
              'Ayyankali led the 1893 Villuvandi strike, founded SJPS in 1907, became a member of Sree Moolam Prajasabha (1912), and led the 1915 Kallumala agitation.',
          pscTipMl:
              'PSC Tip: ഗാന്ധിജി അയ്യങ്കാളിയെ "പുലയരാജാവ്" എന്ന് വിളിച്ചു.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'സാധുജന പരിപാലന സംഘം അയ്യങ്കാളി സ്ഥാപിച്ച വർഷം?',
          questionEn: 'In which year did Ayyankali found SJPS?',
          options: ['1893', '1907', '1915', '1912'],
          correctIndex: 1,
          explanationMl:
              '1907-ലാണ് അയ്യങ്കാളി സാധുജന പരിപാലന സംഘം സ്ഥാപിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              '1893-ൽ അയ്യങ്കാളി വില്ലുവണ്ടി യാത്ര നടത്തിയത് എവിടെ നിന്ന്?',
          questionEn:
              'From where did Ayyankali launch the Villuvandi strike in 1893?',
          options: ['വെങ്ങാനൂർ', 'പെരിനാട്', 'വൈക്കം', 'ആലുവ'],
          correctIndex: 0,
          explanationMl:
              'തിരുവനന്തപുരത്തെ വെങ്ങാനൂരിൽ നിന്നാണ് വില്ലുവണ്ടി യാത്ര ആരംഭിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: '1915-ലെ കല്ലുമാല സമരം നടന്നത് എവിടെയാണ്?',
          questionEn: 'Where did the 1915 Kallumala agitation take place?',
          options: ['പെരിനാട് (കൊല്ലം)', 'വൈക്കം', 'ചേർത്തല', 'തിരുവല്ല'],
          correctIndex: 0,
          explanationMl:
              'കൊല്ലം ജില്ലയിലെ പെരിനാട്ടിലാണ് കല്ലുമാല സമരം നടന്നത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'അയ്യങ്കാളിയെ "പുലയരാജാവ്" എന്ന് വിശേഷിപ്പിച്ചത് ആര്?',
          questionEn: 'Who called Ayyankali "Pulayaraja"?',
          options: [
            'മഹാത്മാഗാന്ധി',
            'ശ്രീനാരായണ ഗുരു',
            'ചട്ടമ്പിസ്വാമികൾ',
            'ജവഹർലാൽ നെഹ്റു'
          ],
          correctIndex: 0,
          explanationMl:
              'മഹാത്മാഗാന്ധിയാണ് അയ്യങ്കാളിയെ പുലയരാജാവ് എന്ന് വിശേഷിപ്പിച്ചത്.',
        ),
      ],
    ),

    // Chapter 14
    KeralaHistoryChapterData(
      chapter: 14,
      titleMl: 'ചട്ടമ്പിസ്വാമികൾ & വക്കം മൗലവി',
      titleEn: 'Chattambi Swamikal & Vakkom Moulavi',
      subtitleMl: 'പ്രാചീന മലയാളം, സ്വദേശാഭിമാനി 1905, രാമകൃഷ്ണപിള്ള',
      coverImageUrl: _imgNarayanaGuru,
      scrolls: [
        KeralaHistoryScroll(
          badge: '📰 Scroll 1',
          titleMl: 'നവോത്ഥാന കൃതികളും പത്രങ്ങളും',
          titleEn: 'Pracheena Malayalam & Swadeshabhimani',
          eraYear: '1853 – 1932',
          imageUrl: _imgNarayanaGuru,
          storyMl:
              'ചട്ടമ്പിസ്വാമികൾ "പ്രാചീന മലയാളം", "വേദാധികാര നിരൂപണം" എന്നിവ രചിച്ചു. വക്കം അബ്ദുൾ ഖാദർ മൗലവി 1905-ൽ "സ്വദേശാഭിമാനി" പത്രം ആരംഭിച്ചു (പത്രാധിപർ: കെ. രാമകൃഷ്ണപിള്ള).',
          storyEn:
              'Chattambi Swamikal wrote Pracheena Malayalam. Vakkom Moulavi launched Swadeshabhimani in 1905 with K. Ramakrishna Pillai as editor.',
          pscTipMl:
              'PSC Tip: "കേരള മുസ്ലിം നവോത്ഥാനത്തിന്റെ പിതാവ്" = വക്കം മൗലവി.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: '1905-ൽ സ്വദേശാഭിമാനി പത്രം ആരംഭിച്ചത് ആര്?',
          questionEn: 'Who started Swadeshabhimani newspaper in 1905?',
          options: [
            'വക്കം അബ്ദുൾ ഖാദർ മൗലവി',
            'കെ. കേളപ്പൻ',
            'സഹോദരൻ അയ്യപ്പൻ',
            'ടി.കെ. മാധവൻ'
          ],
          correctIndex: 0,
          explanationMl:
              'വക്കം അബ്ദുൾ ഖാദർ മൗലവിയാണ് സ്വദേശാഭിമാനി പത്രം ആരംഭിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: '"പ്രാചീന മലയാളം" എന്ന കൃതി രചിച്ചത് ആര്?',
          questionEn: 'Who authored "Pracheena Malayalam"?',
          options: [
            'ചട്ടമ്പിസ്വാമികൾ',
            'ശ്രീനാരായണ ഗുരു',
            'വാഗ്ഭടാനന്ദൻ',
            'ബ്രഹ്മാനന്ദ ശിവയോഗി'
          ],
          correctIndex: 0,
          explanationMl: 'ചട്ടമ്പിസ്വാമികളാണ് പ്രാചീന മലയാളം രചിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'സ്വദേശാഭിമാനി പത്രത്തിന്റെ പത്രാധിപർ ആരായിരുന്നു?',
          questionEn: 'Who was the editor of Swadeshabhimani?',
          options: [
            'കെ. രാമകൃഷ്ണപിള്ള',
            'സി.വി. കുഞ്ഞുരാമൻ',
            'കേസരി ബാലകൃഷ്ണപിള്ള',
            'ജി.പി. പിള്ള'
          ],
          correctIndex: 0,
          explanationMl: 'സ്വദേശാഭിമാനി രാമകൃഷ്ണപിള്ളയായിരുന്നു പത്രാധിപർ.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              'കേരള മുസ്ലിം നവോത്ഥാനത്തിന്റെ പിതാവ് എന്നറിയപ്പെടുന്നത് ആര്?',
          questionEn:
              'Who is known as the Father of Muslim Renaissance in Kerala?',
          options: [
            'വക്കം അബ്ദുൾ ഖാദർ മൗലവി',
            'മക്തി തങ്ങൾ',
            'ചാലിലകത്ത് കുഞ്ഞഹമ്മദ് ഹാജി',
            'ഇ. മൊയ്തു മൗലവി'
          ],
          correctIndex: 0,
          explanationMl:
              'വക്കം അബ്ദുൾ ഖാദർ മൗലവിയാണ് കേരള മുസ്ലിം നവോത്ഥാനത്തിന്റെ പിതാവ്.',
        ),
      ],
    ),

    // Chapter 15
    KeralaHistoryChapterData(
      chapter: 15,
      titleMl: 'മന്നത്ത് പത്മനാഭൻ & വി.ടി. ഭട്ടതിരിപ്പാട്',
      titleEn: 'Mannathu Padmanabhan & V.T. Bhattathiripad',
      subtitleMl: 'NSS 1914, സവർണ്ണജാഥ 1924, അടുക്കളയിൽ നിന്ന് അരങ്ങത്തേക്ക്',
      coverImageUrl: _imgVaikom,
      scrolls: [
        KeralaHistoryScroll(
          badge: '🎭 Scroll 1',
          titleMl: 'NSS & സവർണ്ണജാഥ',
          titleEn: 'NSS & Social Reform Plays',
          eraYear: '1914 – 1930',
          imageUrl: _imgVaikom,
          storyMl:
              '1914 ഒക്ടോബർ 31-ന് മന്നത്ത് പത്മനാഭൻ പെരുന്നയിൽ നായർ സർവീസ് സൊസൈറ്റി (NSS) സ്ഥാപിച്ചു. 1924-ൽ സവർണ്ണജാഥ നയിച്ചു. വി.ടി. ഭട്ടതിരിപ്പാട് "അടുക്കളയിൽ നിന്ന് അരങ്ങത്തേക്ക്" (1929) നാടകം രചിച്ചു.',
          storyEn:
              'Mannathu Padmanabhan founded NSS on Oct 31, 1914 and led the Savarna Jatha (1924). V.T. Bhattathiripad wrote "Adukkalayil Ninnu Arangathekku" (1929).',
          pscTipMl:
              'PSC Tip: മന്നത്ത് പത്മനാഭന്റെ ആത്മകഥ = എന്റെ ജീവിതസ്മരണകൾ.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl:
              '"അടുക്കളയിൽ നിന്ന് അരങ്ങത്തേക്ക്" എന്ന നാടകം രചിച്ചത് ആര്?',
          questionEn: 'Who wrote "Adukkalayil Ninnu Arangathekku"?',
          options: [
            'വി.ടി. ഭട്ടതിരിപ്പാട്',
            'മന്നത്ത് പത്മനാഭൻ',
            'തോപ്പിൽ ഭാസി',
            'എം.ആർ.ബി.'
          ],
          correctIndex: 0,
          explanationMl:
              'വി.ടി. ഭട്ടതിരിപ്പാടാണ് ഈ വിപ്ലവകരമായ നാടകം രചിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'നായർ സർവീസ് സൊസൈറ്റി (NSS) സ്ഥാപിതമായ വർഷം ഏത്?',
          questionEn: 'When was NSS founded by Mannathu Padmanabhan?',
          options: ['1914 ഒക്ടോബർ 31', '1903 മെയ് 15', '1907', '1924'],
          correctIndex: 0,
          explanationMl: '1914 ഒക്ടോബർ 31-നാണ് NSS സ്ഥാപിതമായത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              'വൈക്കം സത്യാഗ്രഹത്തോടനുബന്ധിച്ച് "സവർണ്ണജാഥ" നയിച്ചത് ആര്?',
          questionEn: 'Who led the Savarna Jatha during Vaikom Satyagraha?',
          options: [
            'ടി.കെ. മാധവൻ',
            'മന്നത്ത് പത്മനാഭൻ',
            'കെ. കേളപ്പൻ',
            'എ.കെ. ഗോപാലൻ'
          ],
          correctIndex: 1,
          explanationMl: 'മന്നത്ത് പത്മനാഭനാണ് സവർണ്ണജാഥ നയിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'വി.ടി. ഭട്ടതിരിപ്പാടിന്റെ ആത്മകഥയുടെ പേരെന്താണ്?',
          questionEn: 'What is the autobiography of V.T. Bhattathiripad?',
          options: [
            'കണ്ണീരും കിനാവും',
            'എന്റെ ജീവിതസ്മരണകൾ',
            'ആത്മകഥ',
            'കഴിഞ്ഞകാലം'
          ],
          correctIndex: 0,
          explanationMl:
              '"കണ്ണീരും കിനാവും" ആണ് വി.ടി. ഭട്ടതിരിപ്പാടിന്റെ ആത്മകഥ.',
        ),
      ],
    ),

    // Chapter 16
    KeralaHistoryChapterData(
      chapter: 16,
      titleMl: 'വൈക്കം & ഗുരുവായൂർ സത്യാഗ്രഹം',
      titleEn: 'Vaikom & Guruvayur Satyagrahas',
      subtitleMl: 'ടി.കെ. മാധവൻ, കെ. കേളപ്പൻ (കേരള ഗാന്ധി), പി. കൃഷ്ണപിള്ള',
      coverImageUrl: _imgGuruvayur,
      scrolls: [
        KeralaHistoryScroll(
          badge: '🕊️ Scroll 1',
          titleMl: 'വൈക്കം (1924) & ഗുരുവായൂർ (1931)',
          titleEn: 'Vaikom & Guruvayur Satyagrahas',
          eraYear: '1924 & 1931',
          imageUrl: _imgGuruvayur,
          storyMl:
              '1924 മാർച്ച് 30-ന് ടി.കെ. മാധവന്റെ നേതൃത്വത്തിൽ വൈക്കം സത്യാഗ്രഹം ആരംഭിച്ചു. 1931 നവംബർ 1-ന് കെ. കേളപ്പന്റെ നേതൃത്വത്തിൽ ഗുരുവായൂർ സത്യാഗ്രഹം തുടങ്ങി; എ.കെ. ഗോപാലൻ വോളണ്ടിയർ ക്യാപ്റ്റനായിരുന്നു.',
          storyEn:
              'Vaikom Satyagraha started on March 30, 1924 (T.K. Madhavan). Guruvayur Satyagraha started on Nov 1, 1931 (K. Kelappan, with A.K. Gopalan as captain).',
          pscTipMl: 'PSC Tip: "കേരള ഗാന്ധി" = കെ. കേളപ്പൻ.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: 'വൈക്കം സത്യാഗ്രഹം ആരംഭിച്ച വർഷം ഏത്?',
          questionEn: 'In which year did the Vaikom Satyagraha start?',
          options: ['1921', '1924', '1931', '1936'],
          correctIndex: 1,
          explanationMl: '1924 മാർച്ച് 30-നാണ് വൈക്കം സത്യാഗ്രഹം ആരംഭിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'ഗുരുവായൂർ സത്യാഗ്രഹത്തിന്റെ നേതാവ് ആരായിരുന്നു?',
          questionEn: 'Who led the Guruvayur Satyagraha?',
          options: [
            'ടി.കെ. മാധവൻ',
            'കെ. കേളപ്പൻ',
            'മന്നത്ത് പത്മനാഭൻ',
            'സി. കേശവൻ'
          ],
          correctIndex: 1,
          explanationMl:
              'കേരള ഗാന്ധി എന്നറിയപ്പെടുന്ന കെ. കേളപ്പനായിരുന്നു നേതാവ്.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              'ഗുരുവായൂർ സത്യാഗ്രഹത്തിലെ വോളണ്ടിയർ ക്യാപ്റ്റൻ ആരായിരുന്നു?',
          questionEn: 'Who was the volunteer captain of Guruvayur Satyagraha?',
          options: [
            'എ.കെ. ഗോപാലൻ',
            'പി. കൃഷ്ണപിള്ള',
            'ഇ.എം.എസ്.',
            'ടി.വി. തോമസ്'
          ],
          correctIndex: 0,
          explanationMl: 'എ.കെ. ഗോപാലൻ (AKG) ആയിരുന്നു വോളണ്ടിയർ ക്യാപ്റ്റൻ.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              'ഗുരുവായൂർ സത്യാഗ്രഹത്തിനിടെ ക്ഷേത്രമണി അടിച്ച നേതാവ് ആര്?',
          questionEn: 'Who rang the temple bell during Guruvayur Satyagraha?',
          options: [
            'പി. കൃഷ്ണപിള്ള',
            'കെ. കേളപ്പൻ',
            'കൃഷ്ണൻകുട്ടി',
            'ടി.കെ. മാധവൻ'
          ],
          correctIndex: 0,
          explanationMl: 'പി. കൃഷ്ണപിള്ളയാണ് ക്ഷേത്രമണി അടിച്ചത്.',
        ),
      ],
    ),

    // Chapter 17
    KeralaHistoryChapterData(
      chapter: 17,
      titleMl: 'മലയാളി & ഈഴവ മെമ്മോറിയൽ',
      titleEn: 'Malayali & Ezhava Memorials',
      subtitleMl: 'ജി.പി. പിള്ള, 1891 മലയാളി മെമ്മോറിയൽ, ഡോ. പൽപ്പു 1896',
      coverImageUrl: _imgPadmanabhaswamy,
      scrolls: [
        KeralaHistoryScroll(
          badge: '✍️ Scroll 1',
          titleMl: 'തിരുവിതാംകൂറിലെ മെമ്മോറിയലുകൾ',
          titleEn: '1891 Malayali & 1896 Ezhava Memorials',
          eraYear: '1891 & 1896',
          imageUrl: _imgPadmanabhaswamy,
          storyMl:
              '1891 ജനുവരി 1-ന് ശ്രീമൂലം തിരുനാളിന് മലയാളി മെമ്മോറിയൽ സമർപ്പിച്ചു (ജി.പി. പിള്ള, കെ.പി. ശങ്കരമേനോൻ). 1896-ൽ ഡോ. പൽപ്പുവിന്റെ നേതൃത്വത്തിൽ 13,176 പേർ ഒപ്പിട്ട ഈഴവ മെമ്മോറിയൽ സമർപ്പിച്ചു.',
          storyEn:
              'Malayali Memorial (Jan 1, 1891) was led by G.P. Pillai. In 1896, Dr. Palpu led the Ezhava Memorial with 13,176 signatures.',
          pscTipMl:
              'PSC Tip: മലയാളി മെമ്മോറിയലിൽ ആദ്യം ഒപ്പിട്ടത് = കെ.പി. ശങ്കരമേനോൻ.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: '1896-ലെ ഈഴവ മെമ്മോറിയലിന് നേതൃത്വം നൽകിയത് ആര്?',
          questionEn: 'Who led the Ezhava Memorial of 1896?',
          options: ['ഡോ. പൽപ്പു', 'കുമാരനാശാൻ', 'സി. കേശവൻ', 'ജി.പി. പിള്ള'],
          correctIndex: 0,
          explanationMl:
              'ഡോ. പൽപ്പുവിന്റെ നേതൃത്വത്തിലാണ് 1896-ൽ ഈഴവ മെമ്മോറിയൽ സമർപ്പിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'മലയാളി മെമ്മോറിയൽ സമർപ്പിച്ച വർഷം ഏത്?',
          questionEn: 'In which year was the Malayali Memorial submitted?',
          options: ['1888', '1891', '1896', '1903'],
          correctIndex: 1,
          explanationMl: '1891 ജനുവരി 1-നാണ് മലയാളി മെമ്മോറിയൽ സമർപ്പിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'മലയാളി മെമ്മോറിയലിൽ ആദ്യമായി ഒപ്പിട്ട വ്യക്തി ആര്?',
          questionEn: 'Who was the first signatory of the Malayali Memorial?',
          options: [
            'ജി.പി. പിള്ള',
            'കെ.പി. ശങ്കരമേനോൻ',
            'ഡോ. പൽപ്പു',
            'സി.വി. രാമൻപിള്ള'
          ],
          correctIndex: 1,
          explanationMl: 'കെ.പി. ശങ്കരമേനോനാണ് ആദ്യമായി ഒപ്പിട്ടത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'ഈഴവ മെമ്മോറിയലിൽ എത്ര പേരാണ് ഒപ്പിട്ടിരുന്നത്?',
          questionEn: 'How many people signed the 1896 Ezhava Memorial?',
          options: ['10,028', '13,176', '15,000', '8,500'],
          correctIndex: 1,
          explanationMl: '13,176 പേരാണ് ഈഴവ മെമ്മോറിയലിൽ ഒപ്പിട്ടത്.',
        ),
      ],
    ),

    // Chapter 18
    KeralaHistoryChapterData(
      chapter: 18,
      titleMl: 'നിവർത്തന പ്രക്ഷോഭം & പുന്നപ്ര-വയലാർ',
      titleEn: 'Nivarthana & Punnapra-Vayalar',
      subtitleMl:
          '1932 നിവർത്തന പ്രക്ഷോഭം, 1935 കോഴഞ്ചേരി പ്രസംഗം, 1946 പുന്നപ്ര-വയലാർ',
      coverImageUrl: _imgFortKochi,
      scrolls: [
        KeralaHistoryScroll(
          badge: '🚩 Scroll 1',
          titleMl: 'നിവർത്തന പ്രക്ഷോഭവും പുന്നപ്ര-വയലാറും',
          titleEn: 'Nivarthana (1932) & Punnapra-Vayalar (1946)',
          eraYear: '1932 – 1946',
          imageUrl: _imgFortKochi,
          storyMl:
              '1932-ൽ സി. കേശവൻ, എൻ.വി. ജോസഫ്, പി.കെ. കുഞ്ഞ് എന്നിവർ ചേർന്ന് നിവർത്തന പ്രക്ഷോഭം നയിച്ചു. 1935-ൽ സി. കേശവൻ കോഴഞ്ചേരി പ്രസംഗം നടത്തി. 1946 ഒക്ടോബറിൽ പുന്നപ്ര-വയലാർ സമരം നടന്നു.',
          storyEn:
              'Nivarthana Agitation (1932) was led by C. Kesavan, N.V. Joseph, and P.K. Kunju. C. Kesavan delivered the Kozhencherry speech in 1935. Punnapra-Vayalar occurred in Oct 1946.',
          pscTipMl:
              'PSC Tip: "നിവർത്തനം" എന്ന പേര് നിർദ്ദേശിച്ചത് = ഐ.സി. ചാക്കോ.',
        ),
      ],
      quiz: [
        KeralaHistoryQuizQ(
          questionMl: '1935-ലെ പ്രസിദ്ധമായ കോഴഞ്ചേരി പ്രസംഗം നടത്തിയത് ആര്?',
          questionEn: 'Who delivered the famous Kozhencherry Speech in 1935?',
          options: [
            'സി. കേശവൻ',
            'ടി.എം. വർഗീസ്',
            'പട്ടം താണുപിള്ള',
            'എൻ.വി. ജോസഫ്'
          ],
          correctIndex: 0,
          explanationMl: 'സി. കേശവനാണ് 1935-ൽ കോഴഞ്ചേരി പ്രസംഗം നടത്തിയത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: '"നിവർത്തനം" എന്ന പേര് നിർദ്ദേശിച്ചത് ആര്?',
          questionEn: 'Who coined the term "Nivarthanam"?',
          options: [
            'ഐ.സി. ചാക്കോ',
            'സി. കേശവൻ',
            'ജി.പി. പിള്ള',
            'കേസരി ബാലകൃഷ്ണപിള്ള'
          ],
          correctIndex: 0,
          explanationMl: 'ഐ.സി. ചാക്കോയാണ് നിവർത്തനം എന്ന പേര് നിർദ്ദേശിച്ചത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl: 'പുന്നപ്ര-വയലാർ സമരം നടന്ന വർഷം ഏത്?',
          questionEn: 'In which year did the Punnapra-Vayalar uprising happen?',
          options: ['1938', '1942', '1946', '1948'],
          correctIndex: 2,
          explanationMl: '1946 ഒക്ടോബറിലാണ് പുന്നപ്ര-വയലാർ സമരം നടന്നത്.',
        ),
        KeralaHistoryQuizQ(
          questionMl:
              'തിരുവിതാംകൂർ സ്റ്റേറ്റ് കോൺഗ്രസിന്റെ ആദ്യ പ്രസിഡന്റ് ആരായിരുന്നു?',
          questionEn:
              'Who was the first President of Travancore State Congress?',
          options: ['പട്ടം താണുപിള്ള', 'സി. കേശവൻ', 'ടി.എം. വർഗീസ്', 'കേളപ്പൻ'],
          correctIndex: 0,
          explanationMl: 'പട്ടം താണുപിള്ളയായിരുന്നു ആദ്യ പ്രസിഡന്റ്.',
        ),
      ],
    ),
  ];
}
