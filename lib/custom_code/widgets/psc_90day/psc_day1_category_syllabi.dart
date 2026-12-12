import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_day1_kerala_history_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/psc_90day/psc_study_plan.dart';

/// 📚 Category-Specific Day 1 Chapters & 90-Day Syllabus Blueprints
/// Ensures every PSC / Competitive Exam category (Teaching, Driver, Degree,
/// Plus Two, 10th, 7th, High Court, Kerala Bank, Devaswom, SSC/RRB, Foundation)
/// gets its own distinct Day 1 curriculum and 90-day preparation plan.
class PscCategoryDay1Syllabi {
  PscCategoryDay1Syllabi._();

  // Verified Wikimedia Commons Image URLs for Visual Briefs & MCQs
  static const _imgEdakkal =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Edakkal_Cave.jpg?width=800';
  static const _imgFortKochi =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Fort_Kochi.jpg?width=800';
  static const _imgPadmanabhaswamy =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Padmanabhaswamy_Temple,_Thiruvananthapuram,_Kerala.jpg?width=800';
  static const _imgVadakkunnathan =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Vadakkunnathan_Temple.jpg?width=800';
  static const _imgBekal =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Bekal_Fort_Kerala.jpg?width=800';
  static const _imgNarayanaGuru =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Narayana_Guru.jpg?width=800';
  static const _imgAyyankali =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Ayyankali_with_his_family_c._1901-1908.png?width=800';
  static const _imgVaikom =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Vaikom_Temple.JPG?width=800';
  static const _imgGuruvayur =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Guruvayur_Temple_-_view_from_Vadakke_Nada_(21209139446).jpg?width=800';
  static const _imgParliament =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Sansad_Bhavan_New_Delhi.jpg?width=800';
  static const _imgSupremeCourt =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Supreme_Court_of_India,_New_Delhi.jpg?width=800';
  static const _imgEravikulam =
      'https://commons.wikimedia.org/wiki/Special:FilePath/Eravikulam_National_Park_04.jpg?width=800';

  static String? _getVisualForChapter(String category, int day, int chapter) {
    if (category == 'Devaswom') {
      const imgs = [
        _imgPadmanabhaswamy,
        _imgVadakkunnathan,
        _imgGuruvayur,
        _imgVaikom
      ];
      return imgs[(day + chapter) % imgs.length];
    }
    if (category == 'Degree Level' || category == 'High Court') {
      const imgs = [
        _imgParliament,
        _imgSupremeCourt,
        _imgFortKochi,
        _imgPadmanabhaswamy
      ];
      return imgs[(day + chapter) % imgs.length];
    }
    if (category == 'Plus Two (+2)') {
      const imgs = [
        _imgEravikulam,
        _imgParliament,
        _imgBekal,
        _imgNarayanaGuru
      ];
      return imgs[(day + chapter) % imgs.length];
    }
    if (category == '7th Level' ||
        category == '10th Level' ||
        category == 'Foundation') {
      const imgs = [
        _imgEdakkal,
        _imgNarayanaGuru,
        _imgAyyankali,
        _imgVaikom,
        _imgBekal,
        _imgEravikulam
      ];
      return imgs[(day + chapter) % imgs.length];
    }
    return null;
  }

  /// Builds the chapter for a day-page chapter step (4–17) from the
  /// exam-specific [PscStudyPlan]: the title, subject and tags always come
  /// from the same plan topic, so the MCQs served for the step match its title.
  static KeralaHistoryChapterData? getChapterForDayAndCategory({
    required int day,
    required String category,
    required int chapter,
  }) {
    final d = day.clamp(1, 90);
    final topic = PscStudyPlan.topicForStep(category, d, chapter);
    final phase = PscStudyPlan.phaseLabelForDay(category, d);
    final titleMl = d == 1 ? topic.titleMl : '${phase.$1}: ${topic.titleMl}';
    final titleEn = d == 1 ? topic.titleEn : '${phase.$2}: ${topic.titleEn}';
    final subjectLabel = PscStudyPlan.subjectLabel(topic.subject);
    final img = _getVisualForChapter(category, d, chapter);

    // Legacy hand-written questions are kept only as an offline fallback
    // (e.g. on web, where the gzipped bank cannot be decoded).
    final pool = _categoryDay1Pools[category] ?? const [];
    final legacyQuiz = pool.isEmpty
        ? const <KeralaHistoryQuizQ>[]
        : pool[(d + chapter - 2) % pool.length].quiz;

    return KeralaHistoryChapterData(
      chapter: chapter,
      titleMl: titleMl,
      titleEn: titleEn,
      subtitleMl: 'Day $d/90 • $category • ${subjectLabel.$1}',
      coverImageUrl: img,
      subject: topic.subject,
      tags: topic.tags,
      scrolls: [
        KeralaHistoryScroll(
          badge: '📘 Day $d • ${subjectLabel.$2}',
          titleMl: topic.titleMl,
          titleEn: topic.titleEn,
          eraYear: d == 1 ? category : phase.$2,
          imageUrl: img,
          storyMl:
              '$category സിലബസിലെ "${topic.titleMl}" (${subjectLabel.$1}) അധ്യായം. പരീക്ഷയിൽ ആവർത്തിച്ചു വരുന്ന വസ്തുതകൾ അടുത്ത ഘട്ടത്തിലെ 20 MCQ ചോദ്യങ്ങളിലൂടെ പരിശീലിക്കാം.',
          storyEn:
              '"${topic.titleEn}" (${subjectLabel.$2}) is a high-yield chapter of the $category syllabus. Practise its 20 topic-matched MCQs in the next step.',
          pscTipMl:
              'Exam Tip: തെറ്റിയ ചോദ്യങ്ങളുടെ വിശദീകരണം വായിക്കുക — അവ Mistake Vault-ൽ (Step 18) വീണ്ടും വരും!',
        ),
      ],
      quiz: legacyQuiz,
    );
  }

  static KeralaHistoryChapterData? getDay1ChapterForCategory({
    required String category,
    required int chapter,
  }) =>
      getChapterForDayAndCategory(day: 1, category: category, chapter: chapter);

  static final Map<String, List<KeralaHistoryChapterData>> _categoryDay1Pools =
      {
    '10th Level': [
      const KeralaHistoryChapterData(
        chapter: 1,
        titleMl: '10th: കേരള നവോത്ഥാനവും സ്വാതന്ത്ര്യ സമരവും',
        titleEn: '10th Level: Kerala Renaissance & Freedom Struggle',
        subtitleMl: 'നവോത്ഥാന പ്രസ്ഥാനങ്ങൾ, ഭരണഘടന & 10th പ്രിലിംസ് അടിസ്ഥാനം',
        scrolls: [
          KeralaHistoryScroll(
            badge: '📘 10th Level • Ch 1',
            titleMl: 'കേരള നവോത്ഥാനത്തിലെ നാഴികക്കല്ലുകൾ',
            titleEn: 'Milestones of Kerala Renaissance',
            eraYear: '1888–1936',
            imageUrl: _imgVaikom,
            storyMl:
                '1888-ൽ ശ്രീനാരായണ ഗുരു അരുവിപ്പുറം പ്രതിഷ്ഠ നടത്തി. 1903-ൽ SNDP യോഗം, 1907-ൽ അയ്യങ്കാളിയുടെ സാധുജന പരിപാലന സംഘം എന്നിവ രൂപീകരിച്ചു. 1924–25-ലെ വൈക്കം സത്യാഗ്രഹവും 1936 നവംബർ 12-ലെ ക്ഷേത്രപ്രവേശന വിളംബരവും പ്രധാനമാണ്.',
            storyEn:
                'Sree Narayana Guru performed Aruvippuram Consecration in 1888 and founded SNDP in 1903. Ayyankali founded Sadhujana Paripalana Sangham in 1907. Vaikom Satyagraha (1924–25) and Temple Entry Proclamation (Nov 12, 1936) are top 10th-level PYQs.',
            pscTipMl:
                '10th Prelims-ൽ വർഷങ്ങളും സ്ഥാപകരും കൃത്യമായി ചോദിക്കാറുണ്ട്.',
          ),
        ],
        quiz: [
          KeralaHistoryQuizQ(
            questionMl: 'ക്ഷേത്രപ്രവേശന വിളംബരം പുറപ്പെടുവിച്ച വർഷം ഏത്?',
            questionEn: 'In which year was the Temple Entry Proclamation issued?',
            options: ['1924', '1931', '1936', '1947'],
            correctIndex: 2,
            explanationMl:
                '1936 നവംബർ 12-ന് ശ്രീ ചിത്തിര തിരുനാൾ ബാലരാമവർമ്മയാണ് വിളംബരം പുറപ്പെടുവിച്ചത്.',
          ),
          KeralaHistoryQuizQ(
            questionMl: 'സാധുജന പരിപാലന സംഘം (1907) സ്ഥാപിച്ചത് ആര്?',
            questionEn: 'Who founded Sadhujana Paripalana Sangham in 1907?',
            options: [
              'ശ്രീനാരായണ ഗുരു',
              'അയ്യങ്കാളി',
              'ചട്ടമ്പി സ്വാമികൾ',
              'വക്കം മൗലവി'
            ],
            correctIndex: 1,
            explanationMl:
                '1907-ൽ അയ്യങ്കാളിയാണ് സാധുജന പരിപാലന സംഘം സ്ഥാപിച്ചത്.',
          ),
        ],
      ),
      const KeralaHistoryChapterData(
        chapter: 2,
        titleMl: '10th: ഭരണഘടന & സയൻസ് അടിസ്ഥാനങ്ങൾ',
        titleEn: '10th Level: Constitution & Science Basics',
        subtitleMl: 'മൗലികാവകാശങ്ങൾ, വൈറ്റമിനുകൾ, SI യൂണിറ്റുകൾ',
        scrolls: [
          KeralaHistoryScroll(
            badge: '⚗️ 10th Level • Ch 2',
            titleMl: 'ഭരണഘടന & ജനറൽ സയൻസ് ഹൈലൈറ്റുകൾ',
            titleEn: 'Constitution & Science Highlights',
            eraYear: 'Part III • General Science',
            imageUrl: _imgParliament,
            storyMl:
                'ഭരണഘടനയുടെ 3-ാം ഭാഗത്ത് (Article 12–35) മൗലികാവകാശങ്ങൾ പ്രതിപാദിക്കുന്നു. Article 32-നെ ഡോ. ബി.ആർ. അംബേദ്കർ "ഭരണഘടനയുടെ ഹൃദയവും ആത്മാവും" എന്ന് വിശേഷിപ്പിച്ചു. വൈറ്റമിൻ C യുടെ കുറവുമൂലം സ്കർവി രോഗമുണ്ടാകുന്നു.',
            storyEn:
                'Part III (Articles 12–35) covers Fundamental Rights. Dr. B.R. Ambedkar called Article 32 the Heart and Soul of the Constitution. Vitamin C deficiency causes Scurvy.',
            pscTipMl:
                'Article 17 (അയിത്ത നിർമ്മാർജ്ജനം) & Article 21A (വിദ്യാഭ്യാസ അവകാശം) സ്ഥിരം ചോദ്യങ്ങളാണ്.',
          ),
        ],
        quiz: [
          KeralaHistoryQuizQ(
            questionMl:
                'അയിത്ത നിർമ്മാർജ്ജനവുമായി ബന്ധപ്പെട്ട ഭരണഘടനാ അനുച്ഛേദം ഏത്?',
            questionEn: 'Which Constitutional Article abolishes Untouchability?',
            options: ['Article 14', 'Article 17', 'Article 19', 'Article 21'],
            correctIndex: 1,
            explanationMl: 'Article 17 അയിത്താചരണം നിയമവിരുദ്ധമാക്കുന്നു.',
          ),
        ],
      ),
    ],
    'LDC Mains': [
      const KeralaHistoryChapterData(
        chapter: 1,
        titleMl: 'LDC Mains: കേരള ഭരണവും പഞ്ചായത്തീരാജും',
        titleEn: 'LDC Mains: Kerala Governance & Panchayati Raj',
        subtitleMl: '73, 74 ഭേദഗതികൾ, പഞ്ചായത്ത് രാജ് ആക്ട്, ഇ-ഗവേണൻസ്',
        scrolls: [
          KeralaHistoryScroll(
            badge: '🏛️ LDC Mains • Ch 1',
            titleMl: 'തദ്ദേശ സ്വയംഭരണവും ഭരണഘടനാ ഭേദഗതികളും',
            titleEn: 'Local Self Government & Amendments',
            eraYear: '1992–1994',
            imageUrl: _imgSupremeCourt,
            storyMl:
                '1992-ലെ 73-ാം ഭരണഘടനാ ഭേദഗതി പഞ്ചായത്തീരാജിനും 74-ാം ഭേദഗതി മുനിസിപ്പാലിറ്റികൾക്കും ഭരണഘടനാ പദവി നൽകി. 1994 ഏപ്രിൽ 23-ന് കേരള പഞ്ചായത്ത് രാജ് ആക്ട് നിലവിൽ വന്നു.',
            storyEn:
                'The 73rd Amendment (1992) gave constitutional status to Panchayati Raj and the 74th Amendment to Municipalities. The Kerala Panchayat Raj Act came into force on April 23, 1994.',
            pscTipMl:
                '11-ാം പട്ടികയിൽ 29 വിഷയങ്ങളും 12-ാം പട്ടികയിൽ 18 വിഷയങ്ങളുമുണ്ട്.',
          ),
        ],
        quiz: [
          KeralaHistoryQuizQ(
            questionMl:
                'ഭരണഘടനയുടെ ഏത് ഭേദഗതിയാണ് പഞ്ചായത്തീരാജിന് ഭരണഘടനാ പദവി നൽകിയത്?',
            questionEn:
                'Which Amendment gave constitutional status to Panchayati Raj?',
            options: [
              '42-ാം ഭേദഗതി',
              '73-ാം ഭേദഗതി',
              '74-ാം ഭേദഗതി',
              '86-ാം ഭേദഗതി'
            ],
            correctIndex: 1,
            explanationMl:
                '1992-ലെ 73-ാം ഭരണഘടനാ ഭേദഗതിയാണ് പഞ്ചായത്തീരാജിന് പദവി നൽകിയത്.',
          ),
          KeralaHistoryQuizQ(
            questionMl:
                'ഭരണഘടനയുടെ 11-ാം പട്ടികയിൽ എത്ര വിഷയങ്ങൾ ഉൾപ്പെടുന്നു?',
            questionEn: 'How many subjects are listed in the 11th Schedule?',
            options: ['18', '22', '29', '32'],
            correctIndex: 2,
            explanationMl: '11-ാം പട്ടികയിൽ (പഞ്ചായത്തുകൾ) 29 വിഷയങ്ങളാണുള്ളത്.',
          ),
        ],
      ),
      const KeralaHistoryChapterData(
        chapter: 2,
        titleMl: 'LDC Mains: ഇന്ത്യൻ സമ്പദ്‌വ്യവസ്ഥ & ഇംഗ്ലീഷ്-മലയാളം',
        titleEn: 'LDC Mains: Economy, RBI & Language',
        subtitleMl: 'RBI, GST, പഞ്ചവത്സര പദ്ധതികൾ & ഇംഗ്ലീഷ് ഗ്രാമർ',
        scrolls: [
          KeralaHistoryScroll(
            badge: '📊 LDC Mains • Ch 2',
            titleMl: 'RBI, GST & ധനകാര്യ കമ്മീഷൻ',
            titleEn: 'RBI, GST & Finance Commission',
            eraYear: '1935 • 2017',
            imageUrl: _imgParliament,
            storyMl:
                'റിസർവ് ബാങ്ക് ഓഫ് ഇന്ത്യ 1935 ഏപ്രിൽ 1-ന് സ്ഥാപിതമായി (ദേശസാൽക്കരണം: 1949 ജനുവരി 1). 2017 ജൂലൈ 1-ന് 101-ാം ഭേദഗതിയിലൂടെ GST ഇന്ത്യയിൽ നിലവിൽ വന്നു.',
            storyEn:
                'RBI was established on April 1, 1935 and nationalized on January 1, 1949. GST was implemented on July 1, 2017 via the 101st Constitutional Amendment.',
            pscTipMl:
                'Article 280 പ്രകാരം രാഷ്ട്രപതിയാണ് ധനകാര്യ കമ്മീഷനെ നിയമിക്കുന്നത്.',
          ),
        ],
        quiz: [
          KeralaHistoryQuizQ(
            questionMl: 'ഇന്ത്യയിൽ GST നിലവിൽ വന്ന ഭരണഘടനാ ഭേദഗതി ഏത്?',
            questionEn: 'Which Constitutional Amendment introduced GST in India?',
            options: [
              '100-ാം ഭേദഗതി',
              '101-ാം ഭേദഗതി',
              '102-ാം ഭേദഗതി',
              '103-ാം ഭേദഗതി'
            ],
            correctIndex: 1,
            explanationMl:
                '101-ാം ഭരണഘടനാ ഭേദഗതിയിലൂടെയാണ് 2017 ജൂലൈ 1-ന് GST നിലവിൽ വന്നത്.',
          ),
        ],
      ),
    ],
    '7th Level': [
      const KeralaHistoryChapterData(
        chapter: 1,
        titleMl: 'കേരളം: അടിസ്ഥാന വിവരങ്ങൾ & ജില്ലകൾ',
        titleEn: 'LGS Day 1: Kerala Basics & Districts',
        subtitleMl: '14 ജില്ലകൾ, സംസ്ഥാന ചിഹ്നങ്ങൾ, നദികൾ & LGS പ്രാഥമിക GK',
        scrolls: [
          KeralaHistoryScroll(
            badge: '📗 LGS Scroll 1',
            titleMl: 'കേരള രൂപീകരണവും 14 ജില്ലകളും',
            titleEn: 'Formation of Kerala & 14 Districts',
            eraYear: '1956 Nov 1',
            storyMl:
                '1956 നവംബർ 1-ന് കേരള സംസ്ഥാനം രൂപീകൃതമായി. തുടക്കത്തിൽ 5 ജില്ലകളാണ് ഉണ്ടായിരുന്നത് (തിരുവനന്തപുരം, കൊല്ലം, കോട്ടയം, തൃശൂർ, മലബാർ). ഏറ്റവും വലിയ ജില്ല ഇടുക്കിയും ചെറുത് ആലപ്പുഴയുമാണ്.',
            storyEn:
                'Kerala was formed on Nov 1, 1956 with 5 districts. Today it has 14 districts. Idukki is the largest by area and Alappuzha is the smallest.',
            pscTipMl:
                'LGS Tip: ഏറ്റവും ഒടുവിൽ രൂപീകരിച്ച ജില്ല = കാസർഗോഡ് (1984 മേയ് 24).',
          ),
          KeralaHistoryScroll(
            badge: '🌴 LGS Scroll 2',
            titleMl: 'കേരളത്തിന്റെ സംസ്ഥാന ചിഹ്നങ്ങൾ',
            titleEn: 'State Symbols of Kerala',
            eraYear: 'State GK',
            storyMl:
                'സംസ്ഥാന മൃഗം: ആന, സംസ്ഥാന പക്ഷി: മലമുഴക്കി വേഴാമ്പൽ, സംസ്ഥാന പുഷ്പം: കണിക്കൊന്ന, സംസ്ഥാന വൃക്ഷം: തെങ്ങ്, സംസ്ഥാന മത്സ്യം: കരിമീൻ.',
            storyEn:
                'Animal: Elephant, Bird: Great Hornbill, Flower: Golden Shower (Kanikkonna), Tree: Coconut, Fish: Pearl Spot (Karimeen).',
            pscTipMl:
                'LGS Tip: സംസ്ഥാന ചിത്രശലഭം = ബുദ്ധമയൂരി (Papilio buddha).',
          ),
        ],
        quiz: [
          KeralaHistoryQuizQ(
            questionMl: 'കേരളത്തിൽ വിസ്തീർണ്ണം ഏറ്റവും കുറഞ്ഞ ജില്ല ഏത്?',
            questionEn: 'Which is the smallest district in Kerala by area?',
            options: ['ആലപ്പുഴ', 'വയനാട്', 'കാസർഗോഡ്', 'കോട്ടയം'],
            correctIndex: 0,
            explanationMl:
                'ആലപ്പുഴയാണ് വിസ്തീർണ്ണം ഏറ്റവും കുറഞ്ഞ ജില്ല (1,414 ച.കി.മീ).',
          ),
          KeralaHistoryQuizQ(
            questionMl: 'കേരളത്തിന്റെ സംസ്ഥാന മത്സ്യം ഏത്?',
            questionEn: 'Which is the State Fish of Kerala?',
            options: ['മത്തി', 'കരിമീൻ', 'വരാൽ', 'തിലോപ്പിയ'],
            correctIndex: 1,
            explanationMl:
                'കരിമീൻ (Pearl Spot) ആണ് കേരളത്തിന്റെ സംസ്ഥാന മത്സ്യം.',
          ),
        ],
      ),
    ],
    'Plus Two (+2)': [
      const KeralaHistoryChapterData(
        chapter: 1,
        titleMl: 'ഭരണഘടനയും യൂണിഫോം സർവീസ് നിയമങ്ങളും',
        titleEn: '+2 Day 1: Constitution & Uniformed Forces',
        subtitleMl:
            'CPO, WCPO, Fireman, Excise, Forest എന്നിവയ്ക്കുള്ള മൗലികാവകാശങ്ങൾ',
        scrolls: [
          KeralaHistoryScroll(
            badge: '👮 +2 Scroll 1',
            titleMl: 'മൗലികാവകാശങ്ങൾ (Part III • Art 12–35)',
            titleEn: 'Fundamental Rights (Articles 12–35)',
            eraYear: 'Part III',
            storyMl:
                'ഇന്ത്യൻ ഭരണഘടനയുടെ മാഗ്നാകാർട്ട എന്നറിയപ്പെടുന്നത് Part III-ലെ മൗലികാവകാശങ്ങളാണ്. അമേരിക്കൻ ഭരണഘടനയിൽ നിന്നാണ് ഇവ കടമെടുത്തത്. Article 21 ജീവനും വ്യക്തിസ്വാതന്ത്ര്യവും ഉറപ്പാക്കുന്നു.',
            storyEn:
                'Part III (Articles 12–35) is called the Magna Carta of India, borrowed from the US Constitution. Article 21 guarantees Right to Life and Personal Liberty.',
            pscTipMl:
                '+2 Tip: Article 32-നെ "ഭരണഘടനയുടെ ഹൃദയവും ആത്മാവും" എന്ന് അംബേദ്കർ വിശേഷിപ്പിച്ചു.',
          ),
          KeralaHistoryScroll(
            badge: '🌲 +2 Scroll 2',
            titleMl: 'കേരളത്തിലെ ദേശീയോദ്യാനങ്ങളും വന്യജീവി സങ്കേതങ്ങളും',
            titleEn: 'National Parks & Wildlife Sanctuaries in Kerala',
            eraYear: 'Forest & Excise',
            storyMl:
                'കേരളത്തിലെ ആദ്യ ദേശീയോദ്യാനം ഇരവികുളം (1978) ആണ്. ഏറ്റവും വലുതും ഇരവികുളമാണ്, ഏറ്റവും ചെറുത് പാമ്പാടുംചോലയാണ്. ആനമുടി ഇരവികുളത്താണ് സ്ഥിതി ചെയ്യുന്നത്.',
            storyEn:
                'Eravikulam (1978) is Kerala\'s first and largest National Park; Pampadum Shola is the smallest. Anamudi Peak lies in Eravikulam.',
            pscTipMl:
                '+2 Tip: സൈലന്റ് വാലി ദേശീയോദ്യാനത്തിലൂടെ ഒഴുകുന്ന നദി = കുന്തിപ്പുഴ.',
          ),
        ],
        quiz: [
          KeralaHistoryQuizQ(
            questionMl:
                'ഭരണഘടനയുടെ ഹൃദയവും ആത്മാവും എന്ന് ഡോ. അംബേദ്കർ വിശേഷിപ്പിച്ച അനുച്ഛേദം?',
            questionEn:
                'Which Article did Dr. Ambedkar call the "Heart and Soul" of the Constitution?',
            options: ['Article 14', 'Article 19', 'Article 21', 'Article 32'],
            correctIndex: 3,
            explanationMl:
                'Article 32 (Right to Constitutional Remedies) ആണ് ഭരണഘടനയുടെ ഹൃദയവും ആത്മാവും.',
          ),
          KeralaHistoryQuizQ(
            questionMl: 'കേരളത്തിലെ ഏറ്റവും ചെറിയ ദേശീയോദ്യാനം ഏത്?',
            questionEn: 'Which is the smallest National Park in Kerala?',
            options: [
              'മതികെട്ടാൻചോല',
              'പാമ്പാടുംചോല',
              'ആനമുടിചോല',
              'സൈലന്റ് വാലി'
            ],
            correctIndex: 1,
            explanationMl:
                'ഇടുക്കിയിലെ പാമ്പാടുംചോലയാണ് (1.318 sq.km) ഏറ്റവും ചെറിയ ദേശീയോദ്യാനം.',
          ),
        ],
      ),
    ],
    'Degree Level': [
      const KeralaHistoryChapterData(
        chapter: 1,
        titleMl: 'ഭരണഘടന: ആമുഖം, ഷെഡ്യൂളുകൾ & Basic Structure',
        titleEn: 'Degree Day 1: Preamble, Schedules & Polity',
        subtitleMl:
            'Secretariat, University Asst, SI, LSGS, KAS പ്രിലിംസ് & മെയിൻസ്',
        scrolls: [
          KeralaHistoryScroll(
            badge: '🏛️ Degree Scroll 1',
            titleMl: 'ആമുഖവും 42-ാം ഭേദഗതിയും (1976)',
            titleEn: 'The Preamble & 42nd Amendment (1976)',
            eraYear: '1976',
            storyMl:
                '1946 ഡിസംബർ 13-ന് നെഹ്റു അവതരിപ്പിച്ച ലക്ഷ്യപ്രമേയമാണ് (Objectives Resolution) ആമുഖമായി മാറിയത്. 1976-ലെ 42-ാം ഭേദഗതിയിലൂടെ Socialist, Secular, Integrity എന്നീ മൂന്ന് പദങ്ങൾ കൂട്ടിച്ചേർത്തു.',
            storyEn:
                'Based on Nehru\'s Objectives Resolution (Dec 13, 1946). The 42nd Amendment (1976) added Socialist, Secular, and Integrity to the Preamble.',
            pscTipMl:
                'Degree Tip: ആമുഖം ഒരേയൊരു തവണ മാത്രമേ ഭേദഗതി ചെയ്തിട്ടുള്ളൂ (1976).',
          ),
          KeralaHistoryScroll(
            badge: '⚖️ Degree Scroll 2',
            titleMl: 'ഭരണഘടനയിലെ പ്രധാന ഷെഡ്യൂളുകൾ (1–12)',
            titleEn: 'Key Constitutional Schedules (1–12)',
            eraYear: 'Schedules',
            storyMl:
                '7-ാം ഷെഡ്യൂൾ: കേന്ദ്ര-സംസ്ഥാന ലിസ്റ്റുകൾ. 8-ാം ഷെഡ്യൂൾ: 22 ഔദ്യോഗിക ഭാഷകൾ. 10-ാം ഷെഡ്യൂൾ: കൂറുമാറ്റ നിരോധന നിയമം (1985). 11-ാം ഷെഡ്യൂൾ: പഞ്ചായത്തീരാജ് (73-ാം ഭേദഗതി).',
            storyEn:
                '7th: Union/State/Concurrent Lists. 8th: 22 Official Languages. 10th: Anti-Defection Law (52nd Amendment, 1985). 11th: Panchayati Raj.',
            pscTipMl:
                'Degree Tip: 12-ാം ഷെഡ്യൂൾ (മുനിസിപ്പാലിറ്റികൾ) = 74-ാം ഭരണഘടനാ ഭേദഗതി (1992).',
          ),
        ],
        quiz: [
          KeralaHistoryQuizQ(
            questionMl:
                'ഭരണഘടനയുടെ ആമുഖത്തിൽ "Socialist, Secular, Integrity" എന്നീ പദങ്ങൾ കൂട്ടിച്ചേർത്ത ഭേദഗതി?',
            questionEn:
                'Which amendment added Socialist, Secular, and Integrity to the Preamble?',
            options: [
              '42nd Amendment (1976)',
              '44th Amendment (1978)',
              '52nd Amendment (1985)',
              '86th Amendment (2002)'
            ],
            correctIndex: 0,
            explanationMl:
                '1976-ലെ 42-ാം ഭേദഗതിയിലൂടെയാണ് ഈ മൂന്ന് പദങ്ങൾ ചേർത്തത്.',
          ),
          KeralaHistoryQuizQ(
            questionMl:
                'കൂറുമാറ്റ നിരോധന നിയമം (Anti-Defection Law) ഏത് ഷെഡ്യൂളിലാണ്?',
            questionEn:
                'The Anti-Defection Law is contained in which Schedule?',
            options: [
              '7th Schedule',
              '8th Schedule',
              '10th Schedule',
              '11th Schedule'
            ],
            correctIndex: 2,
            explanationMl:
                '1985-ലെ 52-ാം ഭേദഗതി പ്രകാരം 10-ാം ഷെഡ്യൂളിൽ ഉൾപ്പെടുത്തി.',
          ),
        ],
      ),
    ],
    'Teaching': [
      const KeralaHistoryChapterData(
        chapter: 1,
        titleMl: 'ശിശുമനഃശാസ്ത്രം: പിയാഷെ, വൈഗോട്സ്കി & കോൾബർഗ്',
        titleEn: 'Teaching Day 1: Child Psychology & Pedagogy',
        subtitleMl:
            'KTET I/II/III, LP-UP, HSA എന്നിവയ്ക്കുള്ള മനഃശാസ്ത്ര അടിത്തറ',
        scrolls: [
          KeralaHistoryScroll(
            badge: '👩‍🏫 KTET Scroll 1',
            titleMl: 'ജീൻ പിയാഷെയുടെ വൈജ്ഞാനിക വികാസ ഘട്ടങ്ങൾ',
            titleEn: 'Jean Piaget\'s 4 Stages of Cognitive Development',
            eraYear: 'Pedagogy',
            storyMl:
                '1. Sensorimotor (0–2 yrs): ഇന്ദ്രിയചാലക ഘട്ടം. 2. Preoperational (2–7 yrs): പ്രാഗ്-മനോവ്യാപാര ഘട്ടം. 3. Concrete Operational (7–11 yrs): മൂർത്ത മനോവ്യാപാര ഘട്ടം (Conservation). 4. Formal Operational (11+ yrs): അമൂർത്ത ചിന്ത.',
            storyEn:
                'Sensorimotor (0–2), Preoperational (2–7, egocentrism), Concrete Operational (7–11, conservation & reversibility), Formal Operational (11+, abstract logic).',
            pscTipMl:
                'KTET Tip: Object Permanence = Sensorimotor; Conservation = Concrete Operational.',
          ),
          KeralaHistoryScroll(
            badge: '🧠 KTET Scroll 2',
            titleMl: 'വൈഗോട്സ്കി (ZPD) & ബ്ലൂംസ് ടാക്സോണമി',
            titleEn: 'Vygotsky\'s ZPD & Bloom\'s Taxonomy',
            eraYear: 'Constructivism',
            storyMl:
                'ലേവ് വൈഗോട്സ്കിയുടെ സാമൂഹിക-സാംസ്കാരിക സിദ്ധാന്തത്തിലെ പ്രധാന ആശയങ്ങളാണ് ZPD (Zone of Proximal Development), Scaffolding, MKO (More Knowledgeable Other).',
            storyEn:
                'Lev Vygotsky\'s Sociocultural Theory highlights ZPD, Scaffolding (temporary support), and MKO. Bloom\'s domains: Cognitive, Affective, Psychomotor.',
            pscTipMl:
                'HSA Tip: Revised Bloom\'s Taxonomy (2001) highest level = Creating.',
          ),
        ],
        quiz: [
          KeralaHistoryQuizQ(
            questionMl:
                'പിയാഷെയുടെ ഏത് ഘട്ടത്തിലാണ് കുട്ടിയിൽ "Conservation" (സംരക്ഷണബോധം) വികസിക്കുന്നത്?',
            questionEn: 'In which stage of Piaget does "Conservation" develop?',
            options: [
              'Sensorimotor',
              'Preoperational',
              'Concrete Operational',
              'Formal Operational'
            ],
            correctIndex: 2,
            explanationMl:
                'Concrete Operational Stage-ൽ (7–11 വയസ്സ്) ആണ് സംരക്ഷണബോധം വികസിക്കുന്നത്.',
          ),
          KeralaHistoryQuizQ(
            questionMl:
                'Zone of Proximal Development (ZPD) എന്ന ആശയം അവതരിപ്പിച്ചത് ആര്?',
            questionEn: 'Who proposed the Zone of Proximal Development (ZPD)?',
            options: [
              'Jean Piaget',
              'Lev Vygotsky',
              'Lawrence Kohlberg',
              'Jerome Bruner'
            ],
            correctIndex: 1,
            explanationMl:
                'റഷ്യൻ മനഃശാസ്ത്രജ്ഞനായ ലേവ് വൈഗോട്സ്കിയാണ് ZPD അവതരിപ്പിച്ചത്.',
          ),
        ],
      ),
    ],
    'High Court': [
      const KeralaHistoryChapterData(
        chapter: 1,
        titleMl: 'ഇന്ത്യൻ നീതിന്യായ വ്യവസ്ഥ & റിട്ടുകൾ',
        titleEn: 'High Court Day 1: Judiciary & Writs',
        subtitleMl:
            'High Court Assistant & OA: Art 214–231, Writs & Legal Terms',
        scrolls: [
          KeralaHistoryScroll(
            badge: '⚖️ HC Scroll 1',
            titleMl: 'ഹൈക്കോടതിയും 5 റിട്ടുകളും (Article 226)',
            titleEn: 'High Court Jurisdiction & 5 Writs (Art 226)',
            eraYear: 'Art 214–226',
            storyMl:
                'ഭരണഘടനയിലെ Article 214 ഓരോ സംസ്ഥാനത്തിനും ഒരു ഹൈക്കോടതി വ്യവസ്ഥ ചെയ്യുന്നു. Article 226 പ്രകാരം ഹൈക്കോടതിക്ക് 5 റിട്ടുകൾ പുറപ്പെടുവിക്കാം: Habeas Corpus, Mandamus, Prohibition, Certiorari, Quo Warranto.',
            storyEn:
                'Article 214 establishes High Courts. Under Art 226, High Courts issue 5 Writs: Habeas Corpus, Mandamus, Prohibition, Certiorari, Quo Warranto.',
            pscTipMl:
                'HC Tip: കേരള ഹൈക്കോടതിയുടെ ആസ്ഥാനം = എറണാകുളം (സ്ഥാപിതമായത് 1956 നവംബർ 1).',
          ),
        ],
        quiz: [
          KeralaHistoryQuizQ(
            questionMl:
                'ഹൈക്കോടതിക്ക് റിട്ടുകൾ പുറപ്പെടുവിക്കാൻ അധികാരം നൽകുന്ന ഭരണഘടനാ അനുച്ഛേദം?',
            questionEn: 'Which Article empowers High Courts to issue Writs?',
            options: [
              'Article 32',
              'Article 124',
              'Article 214',
              'Article 226'
            ],
            correctIndex: 3,
            explanationMl:
                'Article 226 ഹൈക്കോടതിക്കും Article 32 സുപ്രീം കോടതിക്കും റിട്ട് അധികാരം നൽകുന്നു.',
          ),
          KeralaHistoryQuizQ(
            questionMl: '"To have the body of" എന്നർത്ഥം വരുന്ന റിട്ട് ഏത്?',
            questionEn: 'Which writ literally means "to have the body of"?',
            options: [
              'Mandamus',
              'Habeas Corpus',
              'Certiorari',
              'Quo Warranto'
            ],
            correctIndex: 1,
            explanationMl:
                'അന്യായമായി തടങ്കലിൽ വെച്ചയാളെ ഹാജരാക്കാൻ Habeas Corpus പുറപ്പെടുവിക്കുന്നു.',
          ),
        ],
      ),
    ],
    'Kerala Bank': [
      const KeralaHistoryChapterData(
        chapter: 1,
        titleMl: 'കേരള സഹകരണ നിയമം 1969 & കേരള ബാങ്ക്',
        titleEn: 'Kerala Bank Day 1: Co-op Act & Banking',
        subtitleMl: 'Clerk/Cashier, OA, Asst Manager, CSEB Jr Clerk സിലബസ്',
        scrolls: [
          KeralaHistoryScroll(
            badge: '🏦 Bank Scroll 1',
            titleMl: 'കേരള സഹകരണ സംഘം നിയമം (1969) & കേരള ബാങ്ക്',
            titleEn: 'Kerala Co-op Societies Act 1969 & Kerala Bank',
            eraYear: '1969 / 2019',
            storyMl:
                '1969-ലെ കേരള സഹകരണ സംഘം നിയമം (Act 21 of 1969) 1969 മേയ് 15-ന് പ്രാബല്യത്തിൽ വന്നു. 13 ജില്ലാ സഹകരണ ബാങ്കുകളെ സംസ്ഥാന സഹകരണ ബാങ്കിൽ ലയിപ്പിച്ച് 2019 നവംബർ 29-ന് കേരള ബാങ്ക് രൂപീകരിച്ചു.',
            storyEn:
                'Kerala Co-operative Societies Act 1969 came into force on May 15, 1969. Kerala Bank was formed on Nov 29, 2019 by merging 13 District Co-op Banks with KSCB.',
            pscTipMl:
                'Bank Tip: അന്താരാഷ്ട്ര സഹകരണ ദിനം = ജൂലൈയിലെ ആദ്യ ശനിയാഴ്ച.',
          ),
        ],
        quiz: [
          KeralaHistoryQuizQ(
            questionMl:
                'കേരള ബാങ്ക് (Kerala Bank) ഔദ്യോഗികമായി രൂപീകൃതമായ തീയതി ഏത്?',
            questionEn: 'When was Kerala Bank officially formed?',
            options: ['2018 Nov 1', '2019 Nov 29', '2020 Jan 1', '2017 Dec 10'],
            correctIndex: 1,
            explanationMl:
                '2019 നവംബർ 29-ന് 13 DCB-കളെ ലയിപ്പിച്ച് കേരള ബാങ്ക് രൂപീകരിച്ചു.',
          ),
          KeralaHistoryQuizQ(
            questionMl: 'സഹകരണ പ്രസ്ഥാനത്തിന്റെ പിതാവ് എന്നറിയപ്പെടുന്നത് ആര്?',
            questionEn:
                'Who is known as the Father of the Co-operative Movement?',
            options: [
              'Robert Owen',
              'Adam Smith',
              'Verghese Kurien',
              'Rochdale Pioneers'
            ],
            correctIndex: 0,
            explanationMl: 'റോബർട്ട് ഓവൻ ആണ് സഹകരണ പ്രസ്ഥാനത്തിന്റെ പിതാവ്.',
          ),
        ],
      ),
    ],
    'Devaswom': [
      const KeralaHistoryChapterData(
        chapter: 1,
        titleMl: 'ദേവസ്വം ബോർഡുകളും കേരള ക്ഷേത്ര കലകളും',
        titleEn: 'Devaswom Day 1: Boards & Temple Heritage',
        subtitleMl:
            'Devaswom LDC, LD Typist, OA/Peon, Room Boy എന്നിവയ്ക്കുള്ള GK',
        scrolls: [
          KeralaHistoryScroll(
            badge: '🛕 Devaswom Scroll 1',
            titleMl: 'കേരളത്തിലെ 5 ദേവസ്വം ബോർഡുകൾ',
            titleEn: '5 Devaswom Boards of Kerala',
            eraYear: 'Heritage',
            storyMl:
                'കേരളത്തിൽ 5 ദേവസ്വം ബോർഡുകളുണ്ട്: തിരുവിതാംകൂർ (ആസ്ഥാനം: നന്തൻകോട്, തിരുവനന്തപുരം), കൊച്ചി (തൃശൂർ), മലബാർ (കോഴിക്കോട്), ഗുരുവായൂർ, കൂടൽമാണിക്യം (ഇരിങ്ങാലക്കുട).',
            storyEn:
                'Kerala has 5 Devaswom Boards: Travancore (Thiruvananthapuram), Cochin (Thrissur), Malabar (Kozhikode), Guruvayur, and Koodalmanikyam (Irinjalakuda).',
            pscTipMl:
                'Devaswom Tip: തിരുവിതാംകൂർ-കൊച്ചി ഹിന്ദു മതസ്ഥാപന നിയമം = 1950.',
          ),
        ],
        quiz: [
          KeralaHistoryQuizQ(
            questionMl: 'തിരുവിതാംകൂർ ദേവസ്വം ബോർഡിന്റെ ആസ്ഥാനം എവിടെയാണ്?',
            questionEn:
                'Where is the headquarters of Travancore Devaswom Board?',
            options: [
              'കോട്ടയം',
              'നന്തൻകോട് (തിരുവനന്തപുരം)',
              'തൃശൂർ',
              'പത്തനംതിട്ട'
            ],
            correctIndex: 1,
            explanationMl:
                'തിരുവനന്തപുരത്തെ നന്തൻകോടാണ് തിരുവിതാംകൂർ ദേവസ്വം ബോർഡിന്റെ ആസ്ഥാനം.',
          ),
          KeralaHistoryQuizQ(
            questionMl:
                'യുനെസ്കോയുടെ പൈതൃക പട്ടികയിൽ ഇടംപിടിച്ച കേരളീയ ക്ഷേത്ര കല ഏത്?',
            questionEn:
                'Which Kerala temple art is recognized by UNESCO as Intangible Cultural Heritage?',
            options: ['കഥകളി', 'കൂടിയാട്ടം', 'തിരുവാതിര', 'തെയ്യം'],
            correctIndex: 1,
            explanationMl:
                '2001-ൽ കൂടിയാട്ടം (Koodiyattam) യുനെസ്കോ പൈതൃക പട്ടികയിൽ ഇടംപിടിച്ചു.',
          ),
        ],
      ),
    ],
    'Driver': [
      const KeralaHistoryChapterData(
        chapter: 1,
        titleMl: 'മോട്ടോർ വാഹന നിയമം & ട്രാഫിക് ചിഹ്നങ്ങൾ',
        titleEn: 'Driver Day 1: MV Act & Traffic Signs',
        subtitleMl:
            'Police, Forest, Fireman, Prison & Civil Driver പ്രാഥമിക സിലബസ്',
        scrolls: [
          KeralaHistoryScroll(
            badge: '🚐 Driver Scroll 1',
            titleMl: 'മോട്ടോർ വാഹന നിയമം 1988 & ഭേദഗതി 2019',
            titleEn: 'Motor Vehicles Act 1988 & 2019 Amendment',
            eraYear: 'MV Act',
            storyMl:
                'ഇന്ത്യയിൽ മോട്ടോർ വാഹന നിയമം നിലവിൽ വന്നത് 1988-ൽ (പ്രാബല്യം 1989 ജൂലൈ 1) ആണ്. ട്രാഫിക് ചിഹ്നങ്ങൾ 3 തരം: 1. Mandatory Signs (വൃത്താകൃതി / Circle), 2. Cautionary Signs (ത്രികോണാകൃതി / Triangle), 3. Informatory Signs (ചതുരാകൃതി / Rectangle).',
            storyEn:
                'MV Act 1988 took effect on July 1, 1989 (amended in 2019). 3 Sign Types: Mandatory (Circular), Cautionary (Triangular), Informatory (Rectangular).',
            pscTipMl:
                'Driver Tip: "STOP" & "GIVE WAY" എന്നിവ ഒഴികെ എല്ലാ Mandatory ചിഹ്നങ്ങളും വൃത്താകൃതിയിലാണ്.',
          ),
        ],
        quiz: [
          KeralaHistoryQuizQ(
            questionMl:
                'മുന്നറിയിപ്പ് ചിഹ്നങ്ങൾ (Cautionary Traffic Signs) ഏത് ആകൃതിയിലാണ്?',
            questionEn: 'What shape are Cautionary (Warning) Traffic Signs?',
            options: [
              'വൃത്തം (Circle)',
              'ത്രികോണം (Triangle)',
              'ചതുരം (Rectangle)',
              'അഷ്ടഭുജം (Octagon)'
            ],
            correctIndex: 1,
            explanationMl:
                'മുന്നറിയിപ്പ് ചിഹ്നങ്ങൾ (Cautionary Signs) ത്രികോണാകൃതിയിലാണ്.',
          ),
          KeralaHistoryQuizQ(
            questionMl: 'ഇന്ത്യൻ മോട്ടോർ വാഹന നിയമം പാസാക്കിയ വർഷം ഏത്?',
            questionEn:
                'In which year was the Motor Vehicles Act passed in India?',
            options: ['1982', '1988', '1992', '2001'],
            correctIndex: 1,
            explanationMl: '1988-ലാണ് മോട്ടോർ വാഹന നിയമം പാസാക്കിയത്.',
          ),
        ],
      ),
    ],
    'SSC & RRB': [
      const KeralaHistoryChapterData(
        chapter: 1,
        titleMl: 'റെയിൽവേ സോണുകൾ, ക്വാണ്ട് & റീസണിംഗ്',
        titleEn: 'SSC & RRB Day 1: Railways, Quant & Reasoning',
        subtitleMl: 'RRB ALP, NTPC, Group D, SSC CGL, CHSL, MTS, GD സിലബസ്',
        scrolls: [
          KeralaHistoryScroll(
            badge: '🚆 RRB Scroll 1',
            titleMl: 'ഇന്ത്യൻ റെയിൽവേ സോണുകളും ആദ്യ ട്രെയിനും',
            titleEn: 'Indian Railways Zones & Key Facts',
            eraYear: '1853 Apr 16',
            storyMl:
                'ഇന്ത്യയിലെ ആദ്യ ട്രെയിൻ 1853 ഏപ്രിൽ 16-ന് ബോംബെ (Bori Bunder) മുതൽ താനെ വരെ 34 കി.മീ ഓടി. കേരളം ദക്ഷിണ റെയിൽവേയുടെ (ആസ്ഥാനം: ചെന്നൈ) കീഴിലാണ്; പാലക്കാട്, തിരുവനന്തപുരം ഡിവിഷനുകൾ കേരളത്തിലുണ്ട്.',
            storyEn:
                'India\'s first train ran on April 16, 1853 from Bori Bunder to Thane (34 km). Kerala falls under Southern Railway (HQ: Chennai) with Palakkad & TVM divisions.',
            pscTipMl:
                'SSC/RRB Tip: Percentage x% of y = y% of x; Speed = Distance / Time (× 5/18 for m/s).',
          ),
        ],
        quiz: [
          KeralaHistoryQuizQ(
            questionMl:
                'ദക്ഷിണ റെയിൽവേയുടെ (Southern Railway) ആസ്ഥാനം എവിടെയാണ്?',
            questionEn: 'Where is the headquarters of Southern Railway?',
            options: ['ബംഗളൂരു', 'ചെന്നൈ', 'സെക്കന്തരാബാദ്', 'തിരുവനന്തപുരം'],
            correctIndex: 1,
            explanationMl: 'ചെന്നൈ ആണ് ദക്ഷിണ റെയിൽവേയുടെ ആസ്ഥാനം.',
          ),
          KeralaHistoryQuizQ(
            questionMl: '72 km/hr എന്നത് എത്ര m/s ആണ്?',
            questionEn: 'Convert 72 km/hr into m/s:',
            options: ['15 m/s', '18 m/s', '20 m/s', '25 m/s'],
            correctIndex: 2,
            explanationMl: '72 × (5/18) = 20 m/s.',
          ),
        ],
      ),
    ],
    'Foundation': [
      const KeralaHistoryChapterData(
        chapter: 1,
        titleMl: 'SCERT അടിസ്ഥാനം: സൗരയൂഥം, ഇംഗ്ലീഷ് & കണക്ക്',
        titleEn: 'Foundation Day 1: SCERT, English & Maths',
        subtitleMl: 'SCERT 5–10 പാഠപുസ്തകങ്ങൾ, English Grammar & Maths Basics',
        scrolls: [
          KeralaHistoryScroll(
            badge: '📚 SCERT Scroll 1',
            titleMl: 'സൗരയൂഥവും ഭൂമിയുടെ ചലനങ്ങളും',
            titleEn: 'Solar System & Earth Basics (SCERT)',
            eraYear: 'SCERT 5–8',
            storyMl:
                'സൂര്യനോട് ഏറ്റവും അടുത്ത ഗ്രഹം ബുധൻ (Mercury), ഏറ്റവും ചൂടേറിയതും തിളക്കമുള്ളതുമായ ഗ്രഹം ശുക്രൻ (Venus), ഏറ്റവും വലിയ ഗ്രഹം വ്യാഴം (Jupiter). ഭൂമിയുടെ ഒരേയൊരു ഉപഗ്രഹമാണ് ചന്ദ്രൻ.',
            storyEn:
                'Closest to Sun: Mercury. Hottest & brightest: Venus (Morning/Evening Star). Largest: Jupiter. Earth rotates West to East.',
            pscTipMl:
                'Foundation Tip: Every sentence in English needs a Subject + Finite Verb.',
          ),
        ],
        quiz: [
          KeralaHistoryQuizQ(
            questionMl: 'സൗരയൂഥത്തിലെ ഏറ്റവും ചൂടേറിയ ഗ്രഹം ഏത്?',
            questionEn: 'Which is the hottest planet in the Solar System?',
            options: [
              'ബുധൻ (Mercury)',
              'ശുക്രൻ (Venus)',
              'ചൊവ്വ (Mars)',
              'വ്യാഴം (Jupiter)'
            ],
            correctIndex: 1,
            explanationMl:
                'കാർബൺ ഡയോക്സൈഡ് അന്തരീക്ഷം കാരണം ശുക്രനാണ് (Venus) ഏറ്റവും ചൂടേറിയ ഗ്രഹം.',
          ),
        ],
      ),
    ],
  };

  /// 📋 Complete 90-Day Syllabus Plan per Category (6 Phases × 15 Days = 90 Days)
  static List<String> get90DayPlanForCategory(String category) =>
      PscStudyPlan.planSummary(category);

  /// 🎯 Expands each chapter's quiz to 20 high-yield bilingual MCQs
  /// combining chapter core questions + category-relevant & PYQ bank questions.
  static List<KeralaHistoryQuizQ> getExpandedMcqsForChapter({
    int day = 1,
    required int chapter,
    required String category,
    required List<KeralaHistoryQuizQ> baseQuiz,
  }) {
    final List<KeralaHistoryQuizQ> result = (day == 1 && chapter == 1)
        ? List<KeralaHistoryQuizQ>.from(baseQuiz)
        : [];
    final seen = result.map((q) => q.questionEn).toSet();

    final pool = <KeralaHistoryQuizQ>[
      if (category == 'Plus Two (+2)' ||
          category == 'Degree Level' ||
          category == 'High Court')
        ..._polityAndForceBank,
      if (category == 'Teaching') ..._teachingMcqBank,
      if (category == 'Driver') ..._driverMcqBank,
      if (category == 'SSC & RRB') ..._sscRrbMcqBank,
      if (category == 'Kerala Bank') ..._bankMcqBank,
      if (category == 'Devaswom') ..._devaswomMcqBank,
      ..._generalPscPyqBank,
      ..._polityAndForceBank,
      ...baseQuiz,
    ];

    int idx = ((day - 1) * 11) + ((chapter - 1) * 5);
    int guard = 0;
    while (result.length < 20 && guard < pool.length * 2) {
      final candidate = pool[idx % pool.length];
      if (!seen.contains(candidate.questionEn)) {
        seen.add(candidate.questionEn);
        result.add(candidate);
      }
      idx++;
      guard++;
    }
    return result;
  }

  static const List<KeralaHistoryQuizQ> _polityAndForceBank = [
    KeralaHistoryQuizQ(
      questionMl: 'കേരള പോലീസ് അടിയന്തര സഹായത്തിനുള്ള ടോൾ ഫ്രീ നമ്പർ ഏത്?',
      questionEn:
          'What is the Kerala Police Emergency toll-free helpline number?',
      options: ['100 / 112', '108', '1098', '181'],
      correctIndex: 0,
      explanationMl: '112 (ERSS) / 100 ആണ് പോലീസ് അടിയന്തര സഹായ നമ്പർ.',
    ),
    KeralaHistoryQuizQ(
      questionMl: 'ഇന്ത്യൻ ഭരണഘടന നിലവിൽ വന്ന തീയതി ഏത്?',
      questionEn:
          'On which date did the Constitution of India come into force?',
      options: ['1947 Aug 15', '1949 Nov 26', '1950 Jan 26', '1952 Jan 26'],
      correctIndex: 2,
      explanationMl: '1950 ജനുവരി 26-നാണ് ഇന്ത്യൻ ഭരണഘടന പ്രാബല്യത്തിൽ വന്നത്.',
    ),
    KeralaHistoryQuizQ(
      questionMl:
          'മൗലിക കർത്തവ്യങ്ങൾ (Fundamental Duties) ഏത് അനുച്ഛേദത്തിലാണ്?',
      questionEn: 'Which Article contains the Fundamental Duties?',
      options: ['Article 44', 'Article 51A', 'Article 36', 'Article 32'],
      correctIndex: 1,
      explanationMl:
          'Part IVA-യിലെ Article 51A-യിലാണ് 11 മൗലിക കർത്തവ്യങ്ങൾ ഉള്ളത്.',
    ),
    KeralaHistoryQuizQ(
      questionMl: 'രാജ്യസഭയുടെ അധ്യക്ഷൻ (Ex-officio Chairman) ആരാണ്?',
      questionEn: 'Who is the Ex-officio Chairman of the Rajya Sabha?',
      options: ['രാഷ്ട്രപതി', 'ഉപരാഷ്ട്രപതി', 'പ്രധാനമന്ത്രി', 'സ്പീക്കർ'],
      correctIndex: 1,
      explanationMl: 'ഇന്ത്യൻ ഉപരാഷ്ട്രപതിയാണ് രാജ്യസഭയുടെ അധ്യക്ഷൻ.',
    ),
    KeralaHistoryQuizQ(
      questionMl: 'വോട്ടവകാശ പ്രായം 21-ൽ നിന്ന് 18 ആക്കി കുറച്ച ഭേദഗതി?',
      questionEn: 'Which amendment lowered the voting age from 21 to 18?',
      options: [
        '42nd Amendment',
        '44th Amendment',
        '61st Amendment',
        '73rd Amendment'
      ],
      correctIndex: 2,
      explanationMl:
          '1988-ലെ 61-ാം ഭരണഘടനാ ഭേദഗതിയിലൂടെയാണ് വോട്ടവകാശ പ്രായം 18 ആക്കിയത്.',
    ),
    KeralaHistoryQuizQ(
      questionMl: 'പഞ്ചായത്തീരാജ് സംവിധാനം ഉൾപ്പെടുത്തിയ ഭരണഘടനാ ഭേദഗതി?',
      questionEn: 'Which Constitutional Amendment introduced Panchayati Raj?',
      options: [
        '71st Amendment',
        '73rd Amendment',
        '74th Amendment',
        '86th Amendment'
      ],
      correctIndex: 1,
      explanationMl:
          '1992-ലെ 73-ാം ഭേദഗതിയിലൂടെയാണ് പഞ്ചായത്തീരാജ് (11-ാം ഷെഡ്യൂൾ) വന്നത്.',
    ),
  ];

  static const List<KeralaHistoryQuizQ> _teachingMcqBank = [
    KeralaHistoryQuizQ(
      questionMl:
          'ക്ലാസിക്കൽ കണ്ടീഷനിംഗ് (Classical Conditioning) സിദ്ധാന്തത്തിന്റെ ഉപജ്ഞാതാവ്?',
      questionEn: 'Who proposed Classical Conditioning theory?',
      options: [
        'B.F. Skinner',
        'Ivan Pavlov',
        'Albert Bandura',
        'E.L. Thorndike'
      ],
      correctIndex: 1,
      explanationMl:
          'ഇവാൻ പാവ്‌ലോവ് ആണ് Classical Conditioning അവതരിപ്പിച്ചത്.',
    ),
    KeralaHistoryQuizQ(
      questionMl: 'ലോറൻസ് കോൾബർഗ് ആവിഷ്കരിച്ച സിദ്ധാന്തം ഏത്?',
      questionEn: 'Which theory was proposed by Lawrence Kohlberg?',
      options: [
        'Moral Development',
        'Cognitive Development',
        'Multiple Intelligence',
        'Operant Conditioning'
      ],
      correctIndex: 0,
      explanationMl:
          'ധാർമ്മിക വികാസ സിദ്ധാന്തം (Moral Development Theory) ആണ് കോൾബർഗ് ആവിഷ്കരിച്ചത്.',
    ),
    KeralaHistoryQuizQ(
      questionMl: 'Multiple Intelligence സിദ്ധാന്തത്തിന്റെ ഉപജ്ഞാതാവ് ആര്?',
      questionEn: 'Who propounded the Theory of Multiple Intelligences?',
      options: [
        'Howard Gardner',
        'Charles Spearman',
        'Alfred Binet',
        'Sternberg'
      ],
      correctIndex: 0,
      explanationMl:
          'ഹോവാർഡ് ഗാർഡ്നർ ആണ് Multiple Intelligence Theory അവതരിപ്പിച്ചത്.',
    ),
    KeralaHistoryQuizQ(
      questionMl:
          'RTE Act (വിദ്യാഭ്യാസ അവകാശ നിയമം) ഇന്ത്യയിൽ പ്രാബല്യത്തിൽ വന്നത്?',
      questionEn:
          'When did the Right to Education (RTE) Act come into force in India?',
      options: ['2009 Aug 26', '2010 April 1', '2005 May 1', '2012 Jan 1'],
      correctIndex: 1,
      explanationMl: '2010 ഏപ്രിൽ 1-നാണ് RTE Act 2009 പ്രാബല്യത്തിൽ വന്നത്.',
    ),
  ];

  static const List<KeralaHistoryQuizQ> _driverMcqBank = [
    KeralaHistoryQuizQ(
      questionMl:
          'ഹെൽമെറ്റ് ധരിക്കാതെ ഇരുചക്രവാഹനം ഓടിക്കുന്നതിനുള്ള പിഴ (MV Act 2019)?',
      questionEn:
          'What is the penalty for riding without a helmet under MV Act 2019?',
      options: [
        '₹500',
        '₹1,000 + 3 months license suspension',
        '₹2,000',
        '₹200'
      ],
      correctIndex: 1,
      explanationMl: '₹1,000 പിഴയും 3 മാസത്തേക്ക് ലൈസൻസ് സസ്പെൻഷനുമാണ് ശിക്ഷ.',
    ),
    KeralaHistoryQuizQ(
      questionMl:
          'ട്രാഫിക് ലൈറ്റിലെ Amber (മഞ്ഞ) വെളിച്ചം എന്തിനെ സൂചിപ്പിക്കുന്നു?',
      questionEn: 'What does the Amber (Yellow) traffic light indicate?',
      options: [
        'വേഗത്തിൽ പോവുക',
        'നിർത്താൻ തയ്യാറാവുക / Stop if safe',
        'വലത്തോട്ട് തിരിയുക',
        'ഹോൺ അടിക്കുക'
      ],
      correctIndex: 1,
      explanationMl:
          'വാഹനം നിർത്താൻ തയ്യാറാവുക എന്നാണ് മഞ്ഞ വെളിച്ചം സൂചിപ്പിക്കുന്നത്.',
    ),
    KeralaHistoryQuizQ(
      questionMl: 'ഇന്ത്യയിൽ വാഹനങ്ങൾ റോഡിന്റെ ഏത് വശം ചേർന്നാണ് ഓടിക്കേണ്ടത്?',
      questionEn:
          'On which side of the road should vehicles be driven in India?',
      options: ['വലതുവശം (Right)', 'ഇടതുവശം (Left)', 'നടുവിൽ', 'ഏതു വശവും'],
      correctIndex: 1,
      explanationMl:
          'ഇന്ത്യയിൽ ഇടതുവശം (Keep Left) ചേർന്നാണ് വാഹനങ്ങൾ ഓടിക്കേണ്ടത്.',
    ),
  ];

  static const List<KeralaHistoryQuizQ> _sscRrbMcqBank = [
    KeralaHistoryQuizQ(
      questionMl: '2, 6, 12, 20, 30, ? എന്ന ശ്രേണിയിലെ അടുത്ത സംഖ്യ ഏത്?',
      questionEn: 'Find the next number in the series: 2, 6, 12, 20, 30, ?',
      options: ['36', '40', '42', '44'],
      correctIndex: 2,
      explanationMl:
          'വ്യത്യാസം +4, +6, +8, +10, +12 എന്ന ക്രമത്തിലാണ് (30 + 12 = 42).',
    ),
    KeralaHistoryQuizQ(
      questionMl:
          'SI Unit of Electric Current (വൈദ്യുത പ്രവാഹത്തിന്റെ യൂണിറ്റ്) ഏത്?',
      questionEn: 'What is the SI unit of Electric Current?',
      options: ['Volt', 'Ohm', 'Ampere', 'Watt'],
      correctIndex: 2,
      explanationMl: 'ആമ്പിയർ (Ampere) ആണ് വൈദ്യുത പ്രവാഹത്തിന്റെ SI യൂണിറ്റ്.',
    ),
    KeralaHistoryQuizQ(
      questionMl: 'ഒരു സംഖ്യയുടെ 25% എന്നത് 50 ആയാൽ ആ സംഖ്യ ഏത്?',
      questionEn: 'If 25% of a number is 50, what is the number?',
      options: ['150', '200', '250', '125'],
      correctIndex: 1,
      explanationMl: '50 × (100 / 25) = 200.',
    ),
  ];

  static const List<KeralaHistoryQuizQ> _bankMcqBank = [
    KeralaHistoryQuizQ(
      questionMl: 'റിസർവ് ബാങ്ക് ഓഫ് ഇന്ത്യ (RBI) ദേശസാൽക്കരിച്ച വർഷം ഏത്?',
      questionEn:
          'In which year was the Reserve Bank of India (RBI) nationalized?',
      options: ['1935', '1947', '1949', '1955'],
      correctIndex: 2,
      explanationMl: '1949 ജനുവരി 1-നാണ് RBI ദേശസാൽക്കരിച്ചത്.',
    ),
    KeralaHistoryQuizQ(
      questionMl: 'NABARD സ്ഥാപിതമായ വർഷം ഏത്?',
      questionEn: 'In which year was NABARD established?',
      options: ['1980', '1982', '1985', '1991'],
      correctIndex: 1,
      explanationMl:
          '1982 ജൂലൈ 12-നാണ് ശിവരാമൻ കമ്മിറ്റി ശുപാർശ പ്രകാരം NABARD സ്ഥാപിതമായത്.',
    ),
  ];

  static const List<KeralaHistoryQuizQ> _devaswomMcqBank = [
    KeralaHistoryQuizQ(
      questionMl: 'ഗുരുവായൂർ ദേവസ്വം ആക്ട് നിലവിൽ വന്ന വർഷം ഏത്?',
      questionEn: 'In which year was the Guruvayur Devaswom Act enacted?',
      options: ['1950', '1971', '1978', '1984'],
      correctIndex: 2,
      explanationMl: '1978-ലാണ് ഗുരുവായൂർ ദേവസ്വം ആക്ട് നിലവിൽ വന്നത്.',
    ),
    KeralaHistoryQuizQ(
      questionMl: 'തൃശൂർ പൂരത്തിന് തുടക്കം കുറിച്ച കൊച്ചി രാജാവ് ആരാണ്?',
      questionEn: 'Which Cochin ruler started the famous Thrissur Pooram?',
      options: [
        'മാർത്താണ്ഡവർമ്മ',
        'ശക്തൻ തമ്പുരാൻ',
        'പാലിയത്തച്ചൻ',
        'സ്വാതിതിരുനാൾ'
      ],
      correctIndex: 1,
      explanationMl: 'ശക്തൻ തമ്പുരാനാണ് (രാമവർമ്മ IX) തൃശൂർ പൂരം ആരംഭിച്ചത്.',
    ),
  ];

  static const List<KeralaHistoryQuizQ> _generalPscPyqBank = [
    KeralaHistoryQuizQ(
      questionMl: 'കേരളത്തിലെ ഏറ്റവും നീളം കൂടിയ നദി ഏത്?',
      questionEn: 'Which is the longest river in Kerala?',
      options: ['ഭാരതപ്പുഴ', 'പെരിയാർ', 'പമ്പ', 'ചാലിയാർ'],
      correctIndex: 1,
      explanationMl:
          'പെരിയാർ (244 കി.മീ) ആണ് കേരളത്തിലെ ഏറ്റവും നീളം കൂടിയ നദി.',
      imageUrl: _imgEravikulam,
    ),
    KeralaHistoryQuizQ(
      questionMl: 'കേരള നവോത്ഥാനത്തിന്റെ പിതാവ് എന്നറിയപ്പെടുന്നത് ആര്?',
      questionEn: 'Who is known as the Father of Kerala Renaissance?',
      options: [
        'അയ്യങ്കാളി',
        'ശ്രീനാരായണ ഗുരു',
        'ചട്ടമ്പി സ്വാമികൾ',
        'വക്കം മൗലവി'
      ],
      correctIndex: 1,
      explanationMl:
          'ശ്രീനാരായണ ഗുരുവിനെയാണ് കേരള നവോത്ഥാനത്തിന്റെ പിതാവ് എന്ന് വിളിക്കുന്നത്.',
      imageUrl: _imgNarayanaGuru,
    ),
    KeralaHistoryQuizQ(
      questionMl: '1924-ലെ വൈക്കം സത്യാഗ്രഹം എന്തിനുവേണ്ടിയായിരുന്നു?',
      questionEn: 'The Vaikom Satyagraha (1924) was launched for:',
      options: [
        'നികുതി ഇളവ്',
        'വഴിനടക്കാനുള്ള സ്വാതന്ത്ര്യം',
        'ഭൂപരിഷ്കരണം',
        'വിദ്യാഭ്യാസ അവകാശം'
      ],
      correctIndex: 1,
      explanationMl:
          'വൈക്കം ക്ഷേത്രത്തിന് ചുറ്റുമുള്ള പൊതുവഴികളിൽ സഞ്ചാര സ്വാതന്ത്ര്യത്തിനായി 1924-ൽ നടന്നു.',
      imageUrl: _imgVaikom,
    ),
    KeralaHistoryQuizQ(
      questionMl: 'ഇന്ത്യയിലെ ആദ്യ സമ്പൂർണ്ണ സാക്ഷരതാ നഗരം ഏത്?',
      questionEn:
          'Which was the first 100% literate city/municipality in India?',
      options: ['തിരുവനന്തപുരം', 'കോട്ടയം', 'കൊച്ചി', 'തൃശൂർ'],
      correctIndex: 1,
      explanationMl:
          '1989-ൽ കോട്ടയം ഇന്ത്യയിലെ ആദ്യ സമ്പൂർണ്ണ സാക്ഷരതാ നഗരമായി.',
    ),
    KeralaHistoryQuizQ(
      questionMl: 'കേരളത്തിലെ ആദ്യ വനിതാ ഗവർണർ ആരായിരുന്നു?',
      questionEn: 'Who was the first woman Governor of Kerala?',
      options: [
        'ജ്യോതി വെങ്കിടാചലം',
        'ഫാത്തിമ ബീവി',
        'ലക്ഷ്മി എൻ. മേനോൻ',
        'കെ.ആർ. ഗൗരിയമ്മ'
      ],
      correctIndex: 0,
      explanationMl:
          'ജ്യോതി വെങ്കിടാചലം (1977) ആയിരുന്നു കേരളത്തിലെ ആദ്യ വനിതാ ഗവർണർ.',
    ),
    KeralaHistoryQuizQ(
      questionMl: 'മനുഷ്യശരീരത്തിലെ ഏറ്റവും വലിയ ഗ്രന്ഥി ഏത്?',
      questionEn: 'Which is the largest gland in the human body?',
      options: ['പാൻക്രിയാസ്', 'കരൾ (Liver)', 'തൈറോയ്ഡ്', 'പിറ്റ്യൂട്ടറി'],
      correctIndex: 1,
      explanationMl: 'കരൾ (Liver) ആണ് മനുഷ്യശരീരത്തിലെ ഏറ്റവും വലിയ ഗ്രന്ഥി.',
    ),
    KeralaHistoryQuizQ(
      questionMl: 'വൈറ്റമിൻ C-യുടെ കുറവുമൂലം ഉണ്ടാകുന്ന രോഗം ഏത്?',
      questionEn: 'Deficiency of Vitamin C causes which disease?',
      options: ['റിക്റ്റ്സ്', 'സ്കർവി (Scurvy)', 'ബെറിബെറി', 'നിശാന്ധത'],
      correctIndex: 1,
      explanationMl:
          'വൈറ്റമിൻ C (അസ്കോർബിക് ആസിഡ്) കുറഞ്ഞാൽ സ്കർവി ഉണ്ടാകുന്നു.',
    ),
    KeralaHistoryQuizQ(
      questionMl:
          'ഇന്ത്യയുടെ ദേശീയ പതാകയുടെ നീളവും വീതിയും തമ്മിലുള്ള അനുപാതം?',
      questionEn:
          'What is the ratio of width to length of the Indian National Flag?',
      options: ['2:3', '3:4', '1:2', '2:5'],
      correctIndex: 0,
      explanationMl:
          'ഇന്ത്യൻ ദേശീയ പതാകയുടെ വീതിയും നീളവും തമ്മിലുള്ള അനുപാതം 2:3 ആണ്.',
    ),
    KeralaHistoryQuizQ(
      questionMl: 'കേരളത്തിലെ ആദ്യ ജലവൈദ്യുത പദ്ധതി ഏത്?',
      questionEn: 'Which is the first hydroelectric project in Kerala?',
      options: ['ഇടുക്കി', 'പള്ളിവാസൽ', 'ശബരിഗിരി', 'കുറ്റ്യാടി'],
      correctIndex: 1,
      explanationMl:
          'ഇടുക്കി ജില്ലയിലെ പള്ളിവാസൽ (1940) ആണ് കേരളത്തിലെ ആദ്യ ജലവൈദ്യുത പദ്ധതി.',
    ),
    KeralaHistoryQuizQ(
      questionMl: 'പശ്ചിമഘട്ടത്തിലെ ഏറ്റവും ഉയരം കൂടിയ കൊടുമുടി ഏത്?',
      questionEn: 'Which is the highest peak in the Western Ghats?',
      options: ['അഗസ്ത്യകൂടം', 'ആനമുടി', 'ദൊഡ്ഡബെട്ട', 'മീശപ്പുലിമല'],
      correctIndex: 1,
      explanationMl:
          'ഇടുക്കിയിലെ ആനമുടി (2,695 മീറ്റർ) ആണ് പശ്ചിമഘട്ടത്തിലെ ഏറ്റവും ഉയരം കൂടിയ കൊടുമുടി.',
    ),
    KeralaHistoryQuizQ(
      questionMl: 'ഇന്ത്യൻ സ്വാതന്ത്ര്യ സമരത്തിലെ "കേരള ഗാന്ധി" ആര്?',
      questionEn: 'Who is known as "Kerala Gandhi"?',
      options: [
        'കെ. കേളപ്പൻ',
        'ടി.കെ. മാധവൻ',
        'എ.കെ. ഗോപാലൻ',
        'മുഹമ്മദ് അബ്ദുറഹ്മാൻ'
      ],
      correctIndex: 0,
      explanationMl: 'കെ. കേളപ്പനെയാണ് കേരള ഗാന്ധി എന്ന് വിളിക്കുന്നത്.',
    ),
    KeralaHistoryQuizQ(
      questionMl: 'സൂര്യപ്രകാശം ഭൂമിയിലെത്താൻ എടുക്കുന്ന സമയം ഏകദേശം എത്ര?',
      questionEn: 'Approximately how long does sunlight take to reach Earth?',
      options: [
        '4 മിനിറ്റ്',
        '8 മിനിറ്റ് 20 സെക്കൻഡ്',
        '12 മിനിറ്റ്',
        '1 മണിക്കൂർ'
      ],
      correctIndex: 1,
      explanationMl:
          'ഏകദേശം 8 മിനിറ്റ് 20 സെക്കൻഡ് (500 സെക്കൻഡ്) എടുക്കുന്നു.',
    ),
  ];
}
