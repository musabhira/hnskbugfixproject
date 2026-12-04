/// Comprehensive 90-Day Arabic Curriculum Data (Alif-Baa, Harakat, Vocab,
/// فَعَلَ Past & أ-ت-ي-ن Present Verb Conjugation, RTL Sentence Builder, Spoken Arabic).
class ArabicLetterInfo {
  final int index;
  final String letter;
  final String initial;
  final String medial;
  final String finalForm;
  final bool connectsNext;
  final String nameAr;
  final String nameEn;
  final String nameMl;
  final String sound;
  final String exampleWord;
  final String exampleTranslit;
  final String exampleMeaningMl;

  const ArabicLetterInfo({
    required this.index,
    required this.letter,
    required this.initial,
    required this.medial,
    required this.finalForm,
    required this.connectsNext,
    required this.nameAr,
    required this.nameEn,
    required this.nameMl,
    required this.sound,
    required this.exampleWord,
    required this.exampleTranslit,
    required this.exampleMeaningMl,
  });
}

class ArabicHarakatInfo {
  final String mark;
  final String nameEn;
  final String nameMl;
  final String exampleWithBaa;
  final String exampleSound;
  final String noteMl;

  const ArabicHarakatInfo({
    required this.mark,
    required this.nameEn,
    required this.nameMl,
    required this.exampleWithBaa,
    required this.exampleSound,
    required this.noteMl,
  });
}

class ArabicNumberItem {
  final int value;
  final String numeralAr;
  final String wordAr;
  final String translit;
  final String meaningMl;

  const ArabicNumberItem({
    required this.value,
    required this.numeralAr,
    required this.wordAr,
    required this.translit,
    required this.meaningMl,
  });
}

class ArabicVocabItem {
  final String wordAr;
  final String translit;
  final String meaningEn;
  final String meaningMl;
  final String category;
  final String exampleAr;
  final String exampleMl;

  const ArabicVocabItem({
    required this.wordAr,
    required this.translit,
    required this.meaningEn,
    required this.meaningMl,
    required this.category,
    required this.exampleAr,
    required this.exampleMl,
  });
}

class ArabicVerbForm {
  final String pronounAr;
  final String pronounMl;
  final String formAr;
  final String translit;
  final String meaningMl;
  final String patternTag;

  const ArabicVerbForm({
    required this.pronounAr,
    required this.pronounMl,
    required this.formAr,
    required this.translit,
    required this.meaningMl,
    required this.patternTag,
  });
}

class ArabicVerbRoot {
  final String rootAr;
  final String basePastAr;
  final String basePresentAr;
  final String meaningEn;
  final String meaningMl;
  final List<ArabicVerbForm> pastSixForms;
  final List<ArabicVerbForm> presentFourForms;

  const ArabicVerbRoot({
    required this.rootAr,
    required this.basePastAr,
    required this.basePresentAr,
    required this.meaningEn,
    required this.meaningMl,
    required this.pastSixForms,
    required this.presentFourForms,
  });
}

class ArabicSentenceRound {
  final String sentenceAr;
  final List<String> tokens;
  final String translit;
  final String meaningEn;
  final String meaningMl;

  const ArabicSentenceRound({
    required this.sentenceAr,
    required this.tokens,
    required this.translit,
    required this.meaningEn,
    required this.meaningMl,
  });
}

class ArabicSpokenLine {
  final String arabic;
  final String translit;
  final String english;
  final String malayalam;
  final String situation;

  const ArabicSpokenLine({
    required this.arabic,
    required this.translit,
    required this.english,
    required this.malayalam,
    required this.situation,
  });
}

class ArabicDayTheme {
  final int day;
  final String titleEn;
  final String titleMl;
  final String cefr;
  final String focusAr;

  const ArabicDayTheme({
    required this.day,
    required this.titleEn,
    required this.titleMl,
    required this.cefr,
    required this.focusAr,
  });
}

class Arabic90DayCurriculumData {
  Arabic90DayCurriculumData._();

  /// Normalizes Arabic text for speech recognition & tolerant quiz matching:
  /// strips Harakat/Tashkeel, Tatweel, normalizes Alef/Hamza & Ta Marbuta.
  static String normalizeArabic(String input) {
    return input
        .replaceAll(RegExp(r'[\u064B-\u065F\u0670\u0640]'), '')
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ى', 'ي')
        .replaceAll('ة', 'ه')
        .replaceAll(RegExp(r'[،؟.!?,؛:\s]+'), ' ')
        .trim();
  }

  static const List<ArabicLetterInfo> alphabet28 = [
    ArabicLetterInfo(
      index: 1,
      letter: 'ا',
      initial: 'ا',
      medial: 'ـا',
      finalForm: 'ـا',
      connectsNext: false,
      nameAr: 'أَلِف',
      nameEn: 'Alif',
      nameMl: 'അലിഫ്',
      sound: 'aa / a',
      exampleWord: 'أَسَد',
      exampleTranslit: 'Asad',
      exampleMeaningMl: 'സിംഹം',
    ),
    ArabicLetterInfo(
      index: 2,
      letter: 'ب',
      initial: 'بـ',
      medial: 'ـبـ',
      finalForm: 'ـب',
      connectsNext: true,
      nameAr: 'بَاء',
      nameEn: 'Baa',
      nameMl: 'ബാഅ്',
      sound: 'b',
      exampleWord: 'بَيْت',
      exampleTranslit: 'Bayt',
      exampleMeaningMl: 'വീട്',
    ),
    ArabicLetterInfo(
      index: 3,
      letter: 'ت',
      initial: 'تـ',
      medial: 'ـتـ',
      finalForm: 'ـت',
      connectsNext: true,
      nameAr: 'تَاء',
      nameEn: 'Taa',
      nameMl: 'താഅ്',
      sound: 't (soft)',
      exampleWord: 'تُفَّاح',
      exampleTranslit: 'Tuffāḥ',
      exampleMeaningMl: 'ആപ്പിൾ',
    ),
    ArabicLetterInfo(
      index: 4,
      letter: 'ث',
      initial: 'ثـ',
      medial: 'ـثـ',
      finalForm: 'ـث',
      connectsNext: true,
      nameAr: 'ثَاء',
      nameEn: 'Thaa',
      nameMl: 'ഥാഅ്',
      sound: 'th (as in think)',
      exampleWord: 'ثَلْج',
      exampleTranslit: 'Thalj',
      exampleMeaningMl: 'മഞ്ഞ് / ഐസ്',
    ),
    ArabicLetterInfo(
      index: 5,
      letter: 'ج',
      initial: 'جـ',
      medial: 'ـجـ',
      finalForm: 'ـج',
      connectsNext: true,
      nameAr: 'جِيم',
      nameEn: 'Jeem',
      nameMl: 'ജീം',
      sound: 'j',
      exampleWord: 'جَمَل',
      exampleTranslit: 'Jamal',
      exampleMeaningMl: 'ഒട്ടകം',
    ),
    ArabicLetterInfo(
      index: 6,
      letter: 'ح',
      initial: 'حـ',
      medial: 'ـحـ',
      finalForm: 'ـح',
      connectsNext: true,
      nameAr: 'حَاء',
      nameEn: 'Haa',
      nameMl: 'ഹാഅ് (തൊണ്ടയിൽ നിന്ന്)',
      sound: 'ḥ (deep throat h)',
      exampleWord: 'حَلِيب',
      exampleTranslit: 'Ḥalīb',
      exampleMeaningMl: 'പാൽ',
    ),
    ArabicLetterInfo(
      index: 7,
      letter: 'خ',
      initial: 'خـ',
      medial: 'ـخـ',
      finalForm: 'ـخ',
      connectsNext: true,
      nameAr: 'خَاء',
      nameEn: 'Khaa',
      nameMl: 'ഖാഅ്',
      sound: 'kh',
      exampleWord: 'خُبْز',
      exampleTranslit: 'Khubz',
      exampleMeaningMl: 'റൊട്ടി',
    ),
    ArabicLetterInfo(
      index: 8,
      letter: 'د',
      initial: 'د',
      medial: 'ـد',
      finalForm: 'ـد',
      connectsNext: false,
      nameAr: 'دَال',
      nameEn: 'Daal',
      nameMl: 'ദാൽ',
      sound: 'd',
      exampleWord: 'دَرْس',
      exampleTranslit: 'Dars',
      exampleMeaningMl: 'പാഠം',
    ),
    ArabicLetterInfo(
      index: 9,
      letter: 'ذ',
      initial: 'ذ',
      medial: 'ـذ',
      finalForm: 'ـذ',
      connectsNext: false,
      nameAr: 'ذَال',
      nameEn: 'Dhaal',
      nameMl: 'ദാൽ (മൃദുവായി)',
      sound: 'dh (as in this)',
      exampleWord: 'ذَهَب',
      exampleTranslit: 'Dhahab',
      exampleMeaningMl: 'സ്വർണ്ണം',
    ),
    ArabicLetterInfo(
      index: 10,
      letter: 'ر',
      initial: 'ر',
      medial: 'ـر',
      finalForm: 'ـر',
      connectsNext: false,
      nameAr: 'رَاء',
      nameEn: 'Raa',
      nameMl: 'റാഅ്',
      sound: 'r (rolled)',
      exampleWord: 'رَجُل',
      exampleTranslit: 'Rajul',
      exampleMeaningMl: 'പുരുഷൻ',
    ),
    ArabicLetterInfo(
      index: 11,
      letter: 'ز',
      initial: 'ز',
      medial: 'ـز',
      finalForm: 'ـز',
      connectsNext: false,
      nameAr: 'زَاي',
      nameEn: 'Zaay',
      nameMl: 'സായ്',
      sound: 'z',
      exampleWord: 'زَهْرَة',
      exampleTranslit: 'Zahrah',
      exampleMeaningMl: 'പൂവ്',
    ),
    ArabicLetterInfo(
      index: 12,
      letter: 'س',
      initial: 'سـ',
      medial: 'ـسـ',
      finalForm: 'ـس',
      connectsNext: true,
      nameAr: 'سِين',
      nameEn: 'Seen',
      nameMl: 'സീൻ',
      sound: 's',
      exampleWord: 'سَيَّارَة',
      exampleTranslit: 'Sayyārah',
      exampleMeaningMl: 'കാർ',
    ),
    ArabicLetterInfo(
      index: 13,
      letter: 'ش',
      initial: 'شـ',
      medial: 'ـشـ',
      finalForm: 'ـش',
      connectsNext: true,
      nameAr: 'شِين',
      nameEn: 'Sheen',
      nameMl: 'ഷീൻ',
      sound: 'sh',
      exampleWord: 'شَمْس',
      exampleTranslit: 'Shams',
      exampleMeaningMl: 'സൂര്യൻ',
    ),
    ArabicLetterInfo(
      index: 14,
      letter: 'ص',
      initial: 'صـ',
      medial: 'ـصـ',
      finalForm: 'ـص',
      connectsNext: true,
      nameAr: 'صَاد',
      nameEn: 'Saad',
      nameMl: 'സ്വാദ്',
      sound: 'ṣ (heavy s)',
      exampleWord: 'صَبَاح',
      exampleTranslit: 'Ṣabāḥ',
      exampleMeaningMl: 'രാവിലെ',
    ),
    ArabicLetterInfo(
      index: 15,
      letter: 'ض',
      initial: 'ضـ',
      medial: 'ـضـ',
      finalForm: 'ـض',
      connectsNext: true,
      nameAr: 'ضَاد',
      nameEn: 'Daad',
      nameMl: 'ളാദ്',
      sound: 'ḍ (heavy d)',
      exampleWord: 'ضَوْء',
      exampleTranslit: 'Ḍaw’',
      exampleMeaningMl: 'വെളിച്ചം',
    ),
    ArabicLetterInfo(
      index: 16,
      letter: 'ط',
      initial: 'طـ',
      medial: 'ـطـ',
      finalForm: 'ـط',
      connectsNext: true,
      nameAr: 'طَاء',
      nameEn: 'Taa (heavy)',
      nameMl: 'ത്വാഅ്',
      sound: 'ṭ (heavy t)',
      exampleWord: 'طَالِب',
      exampleTranslit: 'Ṭālib',
      exampleMeaningMl: 'വിദ്യാർത്ഥി',
    ),
    ArabicLetterInfo(
      index: 17,
      letter: 'ظ',
      initial: 'ظـ',
      medial: 'ـظـ',
      finalForm: 'ـظ',
      connectsNext: true,
      nameAr: 'ظَاء',
      nameEn: 'Dhaa (heavy)',
      nameMl: 'ളാഅ്',
      sound: 'ẓ (heavy dh)',
      exampleWord: 'ظَرْف',
      exampleTranslit: 'Ẓarf',
      exampleMeaningMl: 'കവർ / സാഹചര്യം',
    ),
    ArabicLetterInfo(
      index: 18,
      letter: 'ع',
      initial: 'عـ',
      medial: 'ـعـ',
      finalForm: 'ـع',
      connectsNext: true,
      nameAr: 'عَيْن',
      nameEn: 'Ayn',
      nameMl: 'ഐൻ',
      sound: '‘a (deep throat)',
      exampleWord: 'عَمَل',
      exampleTranslit: '‘Amal',
      exampleMeaningMl: 'ജോലി',
    ),
    ArabicLetterInfo(
      index: 19,
      letter: 'غ',
      initial: 'غـ',
      medial: 'ـغـ',
      finalForm: 'ـغ',
      connectsNext: true,
      nameAr: 'غَيْن',
      nameEn: 'Ghayn',
      nameMl: 'ഗൈൻ',
      sound: 'gh',
      exampleWord: 'غُرْفَة',
      exampleTranslit: 'Ghurfah',
      exampleMeaningMl: 'മുറി',
    ),
    ArabicLetterInfo(
      index: 20,
      letter: 'ف',
      initial: 'فـ',
      medial: 'ـفـ',
      finalForm: 'ـف',
      connectsNext: true,
      nameAr: 'فَاء',
      nameEn: 'Faa',
      nameMl: 'ഫാഅ്',
      sound: 'f',
      exampleWord: 'فِنْجَان',
      exampleTranslit: 'Finjān',
      exampleMeaningMl: 'കപ്പ്',
    ),
    ArabicLetterInfo(
      index: 21,
      letter: 'ق',
      initial: 'قـ',
      medial: 'ـقـ',
      finalForm: 'ـق',
      connectsNext: true,
      nameAr: 'قَاف',
      nameEn: 'Qaaf',
      nameMl: 'ഖാഫ്',
      sound: 'q (deep k)',
      exampleWord: 'قَلَم',
      exampleTranslit: 'Qalam',
      exampleMeaningMl: 'പേന',
    ),
    ArabicLetterInfo(
      index: 22,
      letter: 'ك',
      initial: 'كـ',
      medial: 'ـكـ',
      finalForm: 'ـك',
      connectsNext: true,
      nameAr: 'كَاف',
      nameEn: 'Kaaf',
      nameMl: 'കാഫ്',
      sound: 'k',
      exampleWord: 'كِتَاب',
      exampleTranslit: 'Kitāb',
      exampleMeaningMl: 'പുസ്തകം',
    ),
    ArabicLetterInfo(
      index: 23,
      letter: 'ل',
      initial: 'لـ',
      medial: 'ـلـ',
      finalForm: 'ـل',
      connectsNext: true,
      nameAr: 'لَام',
      nameEn: 'Laam',
      nameMl: 'ലാം',
      sound: 'l',
      exampleWord: 'لُغَة',
      exampleTranslit: 'Lughah',
      exampleMeaningMl: 'ഭാഷ',
    ),
    ArabicLetterInfo(
      index: 24,
      letter: 'م',
      initial: 'مـ',
      medial: 'ـمـ',
      finalForm: 'ـم',
      connectsNext: true,
      nameAr: 'مِيم',
      nameEn: 'Meem',
      nameMl: 'മീം',
      sound: 'm',
      exampleWord: 'مَاء',
      exampleTranslit: 'Mā’',
      exampleMeaningMl: 'വെള്ളം',
    ),
    ArabicLetterInfo(
      index: 25,
      letter: 'ن',
      initial: 'نـ',
      medial: 'ـنـ',
      finalForm: 'ـن',
      connectsNext: true,
      nameAr: 'نُون',
      nameEn: 'Noon',
      nameMl: 'നൂൻ',
      sound: 'n',
      exampleWord: 'نَجْم',
      exampleTranslit: 'Najm',
      exampleMeaningMl: 'നക്ഷത്രം',
    ),
    ArabicLetterInfo(
      index: 26,
      letter: 'ه',
      initial: 'هـ',
      medial: 'ـهـ',
      finalForm: 'ـه',
      connectsNext: true,
      nameAr: 'هَاء',
      nameEn: 'Haa (light)',
      nameMl: 'ഹാഅ് (മൃദു)',
      sound: 'h',
      exampleWord: 'هَاتِف',
      exampleTranslit: 'Hātif',
      exampleMeaningMl: 'ഫോൺ',
    ),
    ArabicLetterInfo(
      index: 27,
      letter: 'و',
      initial: 'و',
      medial: 'ـو',
      finalForm: 'ـو',
      connectsNext: false,
      nameAr: 'وَاو',
      nameEn: 'Waaw',
      nameMl: 'വാവ്',
      sound: 'w / oo',
      exampleWord: 'وَرْد',
      exampleTranslit: 'Ward',
      exampleMeaningMl: 'റോസാപ്പൂവ്',
    ),
    ArabicLetterInfo(
      index: 28,
      letter: 'ي',
      initial: 'يـ',
      medial: 'ـيـ',
      finalForm: 'ـي',
      connectsNext: true,
      nameAr: 'يَاء',
      nameEn: 'Yaa',
      nameMl: 'യാഅ്',
      sound: 'y / ee',
      exampleWord: 'يَد',
      exampleTranslit: 'Yad',
      exampleMeaningMl: 'കൈ',
    ),
  ];

  static const List<ArabicHarakatInfo> harakatList = [
    ArabicHarakatInfo(
      mark: 'ـَ',
      nameEn: 'Fatha',
      nameMl: 'ഫത്ഹ് (അ-കാരം)',
      exampleWithBaa: 'بَ',
      exampleSound: 'Ba',
      noteMl: 'അക്ഷരത്തിന് മുകളിൽ ഇടുന്ന ചെറിയ വര; "അ" ശബ്ദം നൽകുന്നു.',
    ),
    ArabicHarakatInfo(
      mark: 'ـِ',
      nameEn: 'Kasra',
      nameMl: 'കസ്ർ (ഇ-കാരം)',
      exampleWithBaa: 'بِ',
      exampleSound: 'Bi',
      noteMl: 'അക്ഷരത്തിന് താഴെ ഇടുന്ന ചെറിയ വര; "ഇ" ശബ്ദം നൽകുന്നു.',
    ),
    ArabicHarakatInfo(
      mark: 'ـُ',
      nameEn: 'Damma',
      nameMl: 'ളമ്മ് (ഉ-കാരം)',
      exampleWithBaa: 'بُ',
      exampleSound: 'Bu',
      noteMl: 'അക്ഷരത്തിന് മുകളിൽ ചെറിയ വാവ് പോലെ; "ഉ" ശബ്ദം നൽകുന്നു.',
    ),
    ArabicHarakatInfo(
      mark: 'ـْ',
      nameEn: 'Sukun',
      nameMl: 'സുകൂൻ (നിശബ്ദം)',
      exampleWithBaa: 'بْ',
      exampleSound: 'B (stop)',
      noteMl: 'സ്വരമില്ലാതെ അക്ഷരത്തെ നിർത്തുന്നു (ഉദാ: مَسْجِد - മസ്ജിദ്).',
    ),
    ArabicHarakatInfo(
      mark: 'ـّ',
      nameEn: 'Shadda',
      nameMl: 'ശദ്ദ് (ഇരട്ടിപ്പ്)',
      exampleWithBaa: 'بَّ',
      exampleSound: 'Bba',
      noteMl: 'അക്ഷരത്തെ ഇരട്ടിപ്പിച്ച് ഉച്ചരിക്കാൻ (ഉദാ: مُحَمَّد).',
    ),
    ArabicHarakatInfo(
      mark: 'ـً',
      nameEn: 'Tanween Fath',
      nameMl: 'തൻവീൻ ഫത്ഹ് (-അൻ)',
      exampleWithBaa: 'بًا',
      exampleSound: 'Ban',
      noteMl: 'വാക്കിന്റെ അവസാനം "-അൻ" ശബ്ദം നൽകുന്നു (ഉദാ: شُكْرًا).',
    ),
  ];

  static const List<ArabicNumberItem> numbers1To20 = [
    ArabicNumberItem(value: 1, numeralAr: '١', wordAr: 'وَاحِد', translit: 'Wāḥid', meaningMl: 'ഒന്ന്'),
    ArabicNumberItem(value: 2, numeralAr: '٢', wordAr: 'اِثْنَان', translit: 'Ithnān', meaningMl: 'രണ്ട്'),
    ArabicNumberItem(value: 3, numeralAr: '٣', wordAr: 'ثَلَاثَة', translit: 'Thalāthah', meaningMl: 'മൂന്ന്'),
    ArabicNumberItem(value: 4, numeralAr: '٤', wordAr: 'أَرْبَعَة', translit: 'Arba‘ah', meaningMl: 'നാല്'),
    ArabicNumberItem(value: 5, numeralAr: '٥', wordAr: 'خَمْسَة', translit: 'Khamsah', meaningMl: 'അഞ്ച്'),
    ArabicNumberItem(value: 6, numeralAr: '٦', wordAr: 'سِتَّة', translit: 'Sittah', meaningMl: 'ആറ്'),
    ArabicNumberItem(value: 7, numeralAr: '٧', wordAr: 'سَبْعَة', translit: 'Sab‘ah', meaningMl: 'ഏഴ്'),
    ArabicNumberItem(value: 8, numeralAr: '٨', wordAr: 'ثَمَانِيَة', translit: 'Thamāniyah', meaningMl: 'എട്ട്'),
    ArabicNumberItem(value: 9, numeralAr: '٩', wordAr: 'تِسْعَة', translit: 'Tis‘ah', meaningMl: 'ഒമ്പത്'),
    ArabicNumberItem(value: 10, numeralAr: '١٠', wordAr: 'عَشَرَة', translit: '‘Asharah', meaningMl: 'പത്ത്'),
    ArabicNumberItem(value: 11, numeralAr: '١١', wordAr: 'أَحَدَ عَشَرَ', translit: 'Aḥada ‘ashar', meaningMl: 'പതിനൊന്ന്'),
    ArabicNumberItem(value: 12, numeralAr: '١٢', wordAr: 'اِثْنَا عَشَرَ', translit: 'Ithnā ‘ashar', meaningMl: 'പന്ത്രണ്ട്'),
    ArabicNumberItem(value: 13, numeralAr: '١٣', wordAr: 'ثَلَاثَةَ عَشَرَ', translit: 'Thalāthata ‘ashar', meaningMl: 'പതിമൂന്ന്'),
    ArabicNumberItem(value: 14, numeralAr: '١٤', wordAr: 'أَرْبَعَةَ عَشَرَ', translit: 'Arba‘ata ‘ashar', meaningMl: 'പതിനാല്'),
    ArabicNumberItem(value: 15, numeralAr: '١٥', wordAr: 'خَمْسَةَ عَشَرَ', translit: 'Khamsata ‘ashar', meaningMl: 'പതിനഞ്ച്'),
    ArabicNumberItem(value: 16, numeralAr: '١٦', wordAr: 'سِتَّةَ عَشَرَ', translit: 'Sittata ‘ashar', meaningMl: 'പതിനാറ്'),
    ArabicNumberItem(value: 17, numeralAr: '١٧', wordAr: 'سَبْعَةَ عَشَرَ', translit: 'Sab‘ata ‘ashar', meaningMl: 'പതിനേഴ്'),
    ArabicNumberItem(value: 18, numeralAr: '١٨', wordAr: 'ثَمَانِيَةَ عَشَرَ', translit: 'Thamāniyata ‘ashar', meaningMl: 'പതിനെട്ട്'),
    ArabicNumberItem(value: 19, numeralAr: '١٩', wordAr: 'تِسْعَةَ عَشَرَ', translit: 'Tis‘ata ‘ashar', meaningMl: 'പത്തൊമ്പത്'),
    ArabicNumberItem(value: 20, numeralAr: '٢٠', wordAr: 'عِشْرُون', translit: '‘Ishrūn', meaningMl: 'ഇരുപത്'),
  ];

  static const List<ArabicVerbRoot> coreVerbs = [
    ArabicVerbRoot(
      rootAr: 'ف-ع-ل',
      basePastAr: 'فَعَلَ',
      basePresentAr: 'يَفْعَلُ',
      meaningEn: 'to do',
      meaningMl: 'ചെയ്യുക (Master Scale)',
      pastSixForms: [
        ArabicVerbForm(pronounAr: 'هُوَ', pronounMl: 'അവൻ', formAr: 'فَعَلَ', translit: 'Fa‘ala', meaningMl: 'അവൻ ചെയ്തു', patternTag: '1M-Sg'),
        ArabicVerbForm(pronounAr: 'هُمَا (م)', pronounMl: 'അവർ 2 (പു)', formAr: 'فَعَلَا', translit: 'Fa‘alā', meaningMl: 'അവർ രണ്ടുപേർ ചെയ്തു', patternTag: '2M-Dual'),
        ArabicVerbForm(pronounAr: 'هُمْ', pronounMl: 'അവർ (പു)', formAr: 'فَعَلُوا', translit: 'Fa‘alū', meaningMl: 'അവർ ചെയ്തു', patternTag: '3M-Pl'),
        ArabicVerbForm(pronounAr: 'هِيَ', pronounMl: 'അവൾ', formAr: 'فَعَلَتْ', translit: 'Fa‘alat', meaningMl: 'അവൾ ചെയ്തു', patternTag: '1F-Sg'),
        ArabicVerbForm(pronounAr: 'هُمَا (ث)', pronounMl: 'അവർ 2 (സ്ത്രീ)', formAr: 'فَعَلَتَا', translit: 'Fa‘alatā', meaningMl: 'ആ രണ്ട് സ്ത്രീകൾ ചെയ്തു', patternTag: '2F-Dual'),
        ArabicVerbForm(pronounAr: 'هُنَّ', pronounMl: 'അവർ (സ്ത്രീ)', formAr: 'فَعَلْنَ', translit: 'Fa‘alna', meaningMl: 'ആ സ്ത്രീകൾ ചെയ്തു', patternTag: '3F-Pl'),
      ],
      presentFourForms: [
        ArabicVerbForm(pronounAr: 'أَنَا', pronounMl: 'ഞാൻ', formAr: 'أَفْعَلُ', translit: 'Af‘alu', meaningMl: 'ഞാൻ ചെയ്യുന്നു', patternTag: 'أ'),
        ArabicVerbForm(pronounAr: 'أَنْتَ', pronounMl: 'നീ', formAr: 'تَفْعَلُ', translit: 'Taf‘alu', meaningMl: 'നീ ചെയ്യുന്നു', patternTag: 'ت'),
        ArabicVerbForm(pronounAr: 'هُوَ', pronounMl: 'അവൻ', formAr: 'يَفْعَلُ', translit: 'Yaf‘alu', meaningMl: 'അവൻ ചെയ്യുന്നു', patternTag: 'ي'),
        ArabicVerbForm(pronounAr: 'نَحْنُ', pronounMl: 'ഞങ്ങൾ', formAr: 'نَفْعَلُ', translit: 'Naf‘alu', meaningMl: 'ഞങ്ങൾ ചെയ്യുന്നു', patternTag: 'ن'),
      ],
    ),
    ArabicVerbRoot(
      rootAr: 'ك-ت-ب',
      basePastAr: 'كَتَبَ',
      basePresentAr: 'يَكْتُبُ',
      meaningEn: 'to write',
      meaningMl: 'എഴുതുക',
      pastSixForms: [
        ArabicVerbForm(pronounAr: 'هُوَ', pronounMl: 'അവൻ', formAr: 'كَتَبَ', translit: 'Kataba', meaningMl: 'അവൻ എഴുതി', patternTag: 'فَعَلَ'),
        ArabicVerbForm(pronounAr: 'هُمَا (م)', pronounMl: 'അവർ 2 (പു)', formAr: 'كَتَبَا', translit: 'Katabā', meaningMl: 'അവർ 2 പേർ എഴുതി', patternTag: 'فَعَلَا'),
        ArabicVerbForm(pronounAr: 'هُمْ', pronounMl: 'അവർ (പു)', formAr: 'كَتَبُوا', translit: 'Katabū', meaningMl: 'അവർ എഴുതി', patternTag: 'فَعَلُوا'),
        ArabicVerbForm(pronounAr: 'هِيَ', pronounMl: 'അവൾ', formAr: 'كَتَبَتْ', translit: 'Katabat', meaningMl: 'അവൾ എഴുതി', patternTag: 'فَعَلَتْ'),
        ArabicVerbForm(pronounAr: 'هُمَا (ث)', pronounMl: 'അവർ 2 (സ്ത്രീ)', formAr: 'كَتَبَتَا', translit: 'Katabatā', meaningMl: 'ആ 2 സ്ത്രീകൾ എഴുതി', patternTag: 'فَعَلَتَا'),
        ArabicVerbForm(pronounAr: 'هُنَّ', pronounMl: 'അവർ (സ്ത്രീ)', formAr: 'كَتَبْنَ', translit: 'Katabna', meaningMl: 'ആ സ്ത്രീകൾ എഴുതി', patternTag: 'فَعَلْنَ'),
      ],
      presentFourForms: [
        ArabicVerbForm(pronounAr: 'أَنَا', pronounMl: 'ഞാൻ', formAr: 'أَكْتُبُ', translit: 'Aktubu', meaningMl: 'ഞാൻ എഴുതുന്നു', patternTag: 'أ'),
        ArabicVerbForm(pronounAr: 'أَنْتَ', pronounMl: 'നീ', formAr: 'تَكْتُبُ', translit: 'Taktubu', meaningMl: 'നീ എഴുതുന്നു', patternTag: 'ت'),
        ArabicVerbForm(pronounAr: 'هُوَ', pronounMl: 'അവൻ', formAr: 'يَكْتُبُ', translit: 'Yaktubu', meaningMl: 'അവൻ എഴുതുന്നു', patternTag: 'ي'),
        ArabicVerbForm(pronounAr: 'نَحْنُ', pronounMl: 'ഞങ്ങൾ', formAr: 'نَكْتُبُ', translit: 'Naktubu', meaningMl: 'ഞങ്ങൾ എഴുതുന്നു', patternTag: 'ن'),
      ],
    ),
    ArabicVerbRoot(
      rootAr: 'ذ-ه-ب',
      basePastAr: 'ذَهَبَ',
      basePresentAr: 'يَذْهَبُ',
      meaningEn: 'to go',
      meaningMl: 'പോകുക',
      pastSixForms: [
        ArabicVerbForm(pronounAr: 'هُوَ', pronounMl: 'അവൻ', formAr: 'ذَهَبَ', translit: 'Dhahaba', meaningMl: 'അവൻ പോയി', patternTag: 'فَعَلَ'),
        ArabicVerbForm(pronounAr: 'هُمَا (م)', pronounMl: 'അവർ 2 (പു)', formAr: 'ذَهَبَا', translit: 'Dhahabā', meaningMl: 'അവർ 2 പേർ പോയി', patternTag: 'فَعَلَا'),
        ArabicVerbForm(pronounAr: 'هُمْ', pronounMl: 'അവർ (പു)', formAr: 'ذَهَبُوا', translit: 'Dhahabū', meaningMl: 'അവർ പോയി', patternTag: 'فَعَلُوا'),
        ArabicVerbForm(pronounAr: 'هِيَ', pronounMl: 'അവൾ', formAr: 'ذَهَبَتْ', translit: 'Dhahabat', meaningMl: 'അവൾ പോയി', patternTag: 'فَعَلَتْ'),
        ArabicVerbForm(pronounAr: 'هُمَا (ث)', pronounMl: 'അവർ 2 (സ്ത്രീ)', formAr: 'ذَهَبَتَا', translit: 'Dhahabatā', meaningMl: 'ആ 2 സ്ത്രീകൾ പോയി', patternTag: 'فَعَلَتَا'),
        ArabicVerbForm(pronounAr: 'هُنَّ', pronounMl: 'അവർ (സ്ത്രീ)', formAr: 'ذَهَبْنَ', translit: 'Dhahabna', meaningMl: 'ആ സ്ത്രീകൾ പോയി', patternTag: 'فَعَلْنَ'),
      ],
      presentFourForms: [
        ArabicVerbForm(pronounAr: 'أَنَا', pronounMl: 'ഞാൻ', formAr: 'أَذْهَبُ', translit: 'Adhhabu', meaningMl: 'ഞാൻ പോകുന്നു', patternTag: 'أ'),
        ArabicVerbForm(pronounAr: 'أَنْتَ', pronounMl: 'നീ', formAr: 'تَذْهَبُ', translit: 'Tadhhabu', meaningMl: 'നീ പോകുന്നു', patternTag: 'ت'),
        ArabicVerbForm(pronounAr: 'هُوَ', pronounMl: 'അവൻ', formAr: 'يَذْهَبُ', translit: 'Yadhhabu', meaningMl: 'അവൻ പോകുന്നു', patternTag: 'ي'),
        ArabicVerbForm(pronounAr: 'نَحْنُ', pronounMl: 'ഞങ്ങൾ', formAr: 'نَذْهَبُ', translit: 'Nadhhabu', meaningMl: 'ഞങ്ങൾ പോകുന്നു', patternTag: 'ن'),
      ],
    ),
    ArabicVerbRoot(
      rootAr: 'ق-ر-أ',
      basePastAr: 'قَرَأَ',
      basePresentAr: 'يَقْرَأُ',
      meaningEn: 'to read',
      meaningMl: 'വായിക്കുക',
      pastSixForms: [
        ArabicVerbForm(pronounAr: 'هُوَ', pronounMl: 'അവൻ', formAr: 'قَرَأَ', translit: 'Qara’a', meaningMl: 'അവൻ വായിച്ചു', patternTag: 'فَعَلَ'),
        ArabicVerbForm(pronounAr: 'هُمَا (م)', pronounMl: 'അവർ 2 (പു)', formAr: 'قَرَأَا', translit: 'Qara’ā', meaningMl: 'അവർ 2 പേർ വായിച്ചു', patternTag: 'فَعَلَا'),
        ArabicVerbForm(pronounAr: 'هُمْ', pronounMl: 'അവർ (പു)', formAr: 'قَرَأُوا', translit: 'Qara’ū', meaningMl: 'അവർ വായിച്ചു', patternTag: 'فَعَلُوا'),
        ArabicVerbForm(pronounAr: 'هِيَ', pronounMl: 'അവൾ', formAr: 'قَرَأَتْ', translit: 'Qara’at', meaningMl: 'അവൾ വായിച്ചു', patternTag: 'فَعَلَتْ'),
        ArabicVerbForm(pronounAr: 'هُمَا (ث)', pronounMl: 'അവർ 2 (സ്ത്രീ)', formAr: 'قَرَأَتَا', translit: 'Qara’atā', meaningMl: 'ആ 2 സ്ത്രീകൾ വായിച്ചു', patternTag: 'فَعَلَتَا'),
        ArabicVerbForm(pronounAr: 'هُنَّ', pronounMl: 'അവർ (സ്ത്രീ)', formAr: 'قَرَأْنَ', translit: 'Qara’na', meaningMl: 'ആ സ്ത്രീകൾ വായിച്ചു', patternTag: 'فَعَلْنَ'),
      ],
      presentFourForms: [
        ArabicVerbForm(pronounAr: 'أَنَا', pronounMl: 'ഞാൻ', formAr: 'أَقْرَأُ', translit: 'Aqra’u', meaningMl: 'ഞാൻ വായിക്കുന്നു', patternTag: 'أ'),
        ArabicVerbForm(pronounAr: 'أَنْتَ', pronounMl: 'നീ', formAr: 'تَقْرَأُ', translit: 'Taqra’u', meaningMl: 'നീ വായിക്കുന്നു', patternTag: 'ت'),
        ArabicVerbForm(pronounAr: 'هُوَ', pronounMl: 'അവൻ', formAr: 'يَقْرَأُ', translit: 'Yaqra’u', meaningMl: 'അവൻ വായിക്കുന്നു', patternTag: 'ي'),
        ArabicVerbForm(pronounAr: 'نَحْنُ', pronounMl: 'ഞങ്ങൾ', formAr: 'نَقْرَأُ', translit: 'Naqra’u', meaningMl: 'ഞങ്ങൾ വായിക്കുന്നു', patternTag: 'ن'),
      ],
    ),
    ArabicVerbRoot(
      rootAr: 'ش-ر-ب',
      basePastAr: 'شَرِبَ',
      basePresentAr: 'يَشْرَبُ',
      meaningEn: 'to drink',
      meaningMl: 'കുടിക്കുക',
      pastSixForms: [
        ArabicVerbForm(pronounAr: 'هُوَ', pronounMl: 'അവൻ', formAr: 'شَرِبَ', translit: 'Shariba', meaningMl: 'അവൻ കുടിച്ചു', patternTag: 'فَعِلَ'),
        ArabicVerbForm(pronounAr: 'هُمَا (م)', pronounMl: 'അവർ 2 (പു)', formAr: 'شَرِبَا', translit: 'Sharibā', meaningMl: 'അവർ 2 പേർ കുടിച്ചു', patternTag: 'فَعِلَا'),
        ArabicVerbForm(pronounAr: 'هُمْ', pronounMl: 'അവർ (പു)', formAr: 'شَرِبُوا', translit: 'Sharibū', meaningMl: 'അവർ കുടിച്ചു', patternTag: 'فَعِلُوا'),
        ArabicVerbForm(pronounAr: 'هِيَ', pronounMl: 'അവൾ', formAr: 'شَرِبَتْ', translit: 'Sharibat', meaningMl: 'അവൾ കുടിച്ചു', patternTag: 'فَعِلَتْ'),
        ArabicVerbForm(pronounAr: 'هُمَا (ث)', pronounMl: 'അവർ 2 (സ്ത്രീ)', formAr: 'شَرِبَتَا', translit: 'Sharibatā', meaningMl: 'ആ 2 സ്ത്രീകൾ കുടിച്ചു', patternTag: 'فَعِلَتَا'),
        ArabicVerbForm(pronounAr: 'هُنَّ', pronounMl: 'അവർ (സ്ത്രീ)', formAr: 'شَرِبْنَ', translit: 'Sharibna', meaningMl: 'ആ സ്ത്രീകൾ കുടിച്ചു', patternTag: 'فَعِلْنَ'),
      ],
      presentFourForms: [
        ArabicVerbForm(pronounAr: 'أَنَا', pronounMl: 'ഞാൻ', formAr: 'أَشْرَبُ', translit: 'Ashrabu', meaningMl: 'ഞാൻ കുടിക്കുന്നു', patternTag: 'أ'),
        ArabicVerbForm(pronounAr: 'أَنْتَ', pronounMl: 'നീ', formAr: 'تَشْرَبُ', translit: 'Tashrabu', meaningMl: 'നീ കുടിക്കുന്നു', patternTag: 'ت'),
        ArabicVerbForm(pronounAr: 'هُوَ', pronounMl: 'അവൻ', formAr: 'يَشْرَبُ', translit: 'Yashrabu', meaningMl: 'അവൻ കുടിക്കുന്നു', patternTag: 'ي'),
        ArabicVerbForm(pronounAr: 'نَحْنُ', pronounMl: 'ഞങ്ങൾ', formAr: 'نَشْرَبُ', translit: 'Nashrabu', meaningMl: 'ഞങ്ങൾ കുടിക്കുന്നു', patternTag: 'ن'),
      ],
    ),
  ];

  static const List<ArabicVocabItem> _vocabBank = [
    ArabicVocabItem(wordAr: 'السَّلَامُ عَلَيْكُمْ', translit: 'As-salāmu ‘alaykum', meaningEn: 'Peace be upon you', meaningMl: 'നിങ്ങൾക്ക് സമാധാനമുണ്ടാകട്ടെ', category: 'Greetings', exampleAr: 'السَّلَامُ عَلَيْكُمْ يَا أَخِي', exampleMl: 'സഹോദരാ, അസ്സലാമു അലൈക്കും'),
    ArabicVocabItem(wordAr: 'صَبَاحُ الْخَيْرِ', translit: 'Ṣabāḥ al-khayr', meaningEn: 'Good morning', meaningMl: 'സുപ്രഭാതം', category: 'Greetings', exampleAr: 'صَبَاحُ الْخَيْرِ، كَيْفَ حَالُكَ؟', exampleMl: 'സുപ്രഭാതം, സുഖമാണോ?'),
    ArabicVocabItem(wordAr: 'شُكْرًا جَزِيلًا', translit: 'Shukran jazīlan', meaningEn: 'Thank you very much', meaningMl: 'വളരെ നന്ദി', category: 'Greetings', exampleAr: 'شُكْرًا جَزِيلًا عَلَى مُسَاعَدَتِكَ', exampleMl: 'നിങ്ങളുടെ സഹായത്തിന് വളരെ നന്ദി'),
    ArabicVocabItem(wordAr: 'عَفْوًا', translit: '‘Afwan', meaningEn: 'You are welcome / Excuse me', meaningMl: 'സാരമില്ല / ക്ഷമിക്കണം', category: 'Greetings', exampleAr: 'عَفْوًا، أَيْنَ الْمَطَارُ؟', exampleMl: 'ക്ഷമിക്കണം, എയർപോർട്ട് എവിടെയാണ്?'),
    ArabicVocabItem(wordAr: 'نَعَمْ / لَا', translit: 'Na‘am / Lā', meaningEn: 'Yes / No', meaningMl: 'അതെ / അല്ല', category: 'Basics', exampleAr: 'نَعَمْ، أَنَا جَاهِزٌ', exampleMl: 'അതെ, ഞാൻ തയ്യാറാണ്'),
    ArabicVocabItem(wordAr: 'مَاء', translit: 'Mā’', meaningEn: 'Water', meaningMl: 'വെള്ളം', category: 'Food', exampleAr: 'أُرِيدُ مَاءً بَارِدًا', exampleMl: 'എനിക്ക് തണുത്ത വെള്ളം വേണം'),
    ArabicVocabItem(wordAr: 'قَهْوَة', translit: 'Qahwah', meaningEn: 'Coffee', meaningMl: 'കാപ്പി', category: 'Food', exampleAr: 'قَهْوَةٌ عَرَبِيَّةٌ مِنْ فَضْلِكَ', exampleMl: 'ദയവായി ഒരു അറബിക് കാപ്പി'),
    ArabicVocabItem(wordAr: 'خُبْز', translit: 'Khubz', meaningEn: 'Bread', meaningMl: 'റൊട്ടി', category: 'Food', exampleAr: 'هَذَا الْخُبْزُ طَازَجٌ', exampleMl: 'ഈ റൊട്ടി പുതിയതാണ്'),
    ArabicVocabItem(wordAr: 'بَيْت', translit: 'Bayt', meaningEn: 'House', meaningMl: 'വീട്', category: 'Home', exampleAr: 'بَيْتِي قَرِيبٌ مِنَ الْمَسْجِدِ', exampleMl: 'എന്റെ വീട് പള്ളിക്കടുത്താണ്'),
    ArabicVocabItem(wordAr: 'عَمَل', translit: '‘Amal', meaningEn: 'Work / Job', meaningMl: 'ജോലി', category: 'Work', exampleAr: 'أَذْهَبُ إِلَى الْعَمَلِ صَبَاحًا', exampleMl: 'ഞാൻ രാവിലെ ജോലിക്ക് പോകുന്നു'),
    ArabicVocabItem(wordAr: 'كِتَاب', translit: 'Kitāb', meaningEn: 'Book', meaningMl: 'പുസ്തകം', category: 'Study', exampleAr: 'قَرَأْتُ كِتَابًا جَدِيدًا', exampleMl: 'ഞാൻ ഒരു പുതിയ പുസ്തകം വായിച്ചു'),
    ArabicVocabItem(wordAr: 'قَلَم', translit: 'Qalam', meaningEn: 'Pen', meaningMl: 'പേന', category: 'Study', exampleAr: 'كَتَبْتُ بِالْقَلَمِ الْأَزْرَقِ', exampleMl: 'ഞാൻ നീല പേന കൊണ്ട് എഴുതി'),
    ArabicVocabItem(wordAr: 'سَيَّارَة', translit: 'Sayyārah', meaningEn: 'Car', meaningMl: 'കാർ', category: 'Travel', exampleAr: 'السَّيَّارَةُ سَرِيعَةٌ', exampleMl: 'കാർ വേഗതയുള്ളതാണ്'),
    ArabicVocabItem(wordAr: 'مَطَار', translit: 'Maṭār', meaningEn: 'Airport', meaningMl: 'വിമാനത്താവളം', category: 'Travel', exampleAr: 'وَصَلْنَا إِلَى الْمَطَارِ', exampleMl: 'ഞങ്ങൾ എയർപോർട്ടിൽ എത്തി'),
    ArabicVocabItem(wordAr: 'مُسْتَشْفَى', translit: 'Mustashfā', meaningEn: 'Hospital', meaningMl: 'ആശുപത്രി', category: 'City', exampleAr: 'الْمُسْتَشْفَى قَرِيبٌ جِدًّا', exampleMl: 'ആശുപത്രി വളരെ അടുത്താണ്'),
    ArabicVocabItem(wordAr: 'سُوق', translit: 'Sūq', meaningEn: 'Market', meaningMl: 'മാർക്കറ്റ്', category: 'City', exampleAr: 'ذَهَبْتُ إِلَى السُّوقِ', exampleMl: 'ഞാൻ മാർക്കറ്റിൽ പോയി'),
    ArabicVocabItem(wordAr: 'كَمِ السَّاعَةُ؟', translit: 'Kam as-sā‘ah?', meaningEn: 'What time is it?', meaningMl: 'സമയം എത്രയായി?', category: 'Time', exampleAr: 'السَّاعَةُ الْآنَ الثَّالِثَةُ', exampleMl: 'ഇപ്പോൾ സമയം 3 മണിയാണ്'),
    ArabicVocabItem(wordAr: 'بِكَمْ هَذَا؟', translit: 'Bikam hādhā?', meaningEn: 'How much is this?', meaningMl: 'ഇതിന് എത്ര വിലയാകും?', category: 'Shopping', exampleAr: 'بِكَمْ هَذَا الْقَمِيصُ؟', exampleMl: 'ഈ ഷർട്ടിന് എത്ര രൂപയാണ്?'),
    ArabicVocabItem(wordAr: 'الْيَوْمَ', translit: 'Al-yawm', meaningEn: 'Today', meaningMl: 'ഇന്ന്', category: 'Time', exampleAr: 'الْيَوْمَ الطَّقْسُ جَمِيلٌ', exampleMl: 'ഇന്ന് കാലാവസ്ഥ മനോഹരമാണ്'),
    ArabicVocabItem(wordAr: 'غَدًا', translit: 'Ghadan', meaningEn: 'Tomorrow', meaningMl: 'നാളെ', category: 'Time', exampleAr: 'سَأُسَافِرُ غَدًا', exampleMl: 'ഞാൻ നാളെ യാത്ര തിരിക്കും'),
    ArabicVocabItem(wordAr: 'صَدِيق', translit: 'Ṣadīq', meaningEn: 'Friend', meaningMl: 'സുഹൃത്ത്', category: 'People', exampleAr: 'هُوَ صَدِيقِي الْمُفَضَّلُ', exampleMl: 'അവൻ എന്റെ പ്രിയ സുഹൃത്താണ്'),
    ArabicVocabItem(wordAr: 'أُسْرَة', translit: 'Usrah', meaningEn: 'Family', meaningMl: 'കുടുംബം', category: 'People', exampleAr: 'أُحِبُّ أُسْرَتِي كَثِيرًا', exampleMl: 'ഞാൻ എന്റെ കുടുംബത്തെ സ്നേഹിക്കുന്നു'),
    ArabicVocabItem(wordAr: 'مَدْرَسَة', translit: 'Madrasah', meaningEn: 'School', meaningMl: 'സ്കൂൾ', category: 'Study', exampleAr: 'الْمَدْرَسَةُ كَبِيرَةٌ', exampleMl: 'സ്കൂൾ വലുതാണ്'),
    ArabicVocabItem(wordAr: 'حَقِيبَة', translit: 'Ḥaqībah', meaningEn: 'Bag', meaningMl: 'ബാഗ്', category: 'Travel', exampleAr: 'أَيْنَ حَقِيبَتِي؟', exampleMl: 'എന്റെ ബാഗ് എവിടെയാണ്?'),
    ArabicVocabItem(wordAr: 'جَوَازُ سَفَرٍ', translit: 'Jawāz safar', meaningEn: 'Passport', meaningMl: 'പാസ്‌പോർട്ട്', category: 'Travel', exampleAr: 'هَذَا جَوَازُ سَفَرِي', exampleMl: 'ഇതാണ് എന്റെ പാസ്‌പോർട്ട്'),
    ArabicVocabItem(wordAr: 'فُنْدُق', translit: 'Funduq', meaningEn: 'Hotel', meaningMl: 'ഹോട്ടൽ', category: 'Travel', exampleAr: 'حَجَزْتُ غُرْفَةً فِي الْفُنْدُقِ', exampleMl: 'ഞാൻ ഹോട്ടലിൽ ഒരു മുറി ബുക്ക് ചെയ്തു'),
    ArabicVocabItem(wordAr: 'طَعَام', translit: 'Ṭa‘ām', meaningEn: 'Food', meaningMl: 'ഭക്ഷണം', category: 'Food', exampleAr: 'الطَّعَامُ لَذِيذٌ جِدًّا', exampleMl: 'ഭക്ഷണം വളരെ രുചികരമാണ്'),
    ArabicVocabItem(wordAr: 'مَكْتَب', translit: 'Maktab', meaningEn: 'Office / Desk', meaningMl: 'ഓഫീസ് / മേശ', category: 'Work', exampleAr: 'الْمُدِيرُ فِي الْمَكْتَبِ', exampleMl: 'മാനേജർ ഓഫീസിലുണ്ട്'),
    ArabicVocabItem(wordAr: 'اجْتِمَاع', translit: 'Ijtimā‘', meaningEn: 'Meeting', meaningMl: 'മീറ്റിംഗ്', category: 'Work', exampleAr: 'عِنْدِي اجْتِمَاعٌ مُهِمٌّ', exampleMl: 'എനിക്ക് ഒരു പ്രധാന മീറ്റിംഗ് ഉണ്ട്'),
    ArabicVocabItem(wordAr: 'حَاسُوب', translit: 'Ḥāsūb', meaningEn: 'Computer', meaningMl: 'കമ്പ്യൂട്ടർ', category: 'Work', exampleAr: 'أَعْمَلُ عَلَى الْحَاسُوبِ', exampleMl: 'ഞാൻ കമ്പ്യൂട്ടറിൽ ജോലി ചെയ്യുന്നു'),
  ];

  static const List<ArabicSentenceRound> _sentenceBank = [
    ArabicSentenceRound(
      sentenceAr: 'أَنَا أَتَعَلَّمُ اللُّغَةَ الْعَرَبِيَّةَ',
      tokens: ['أَنَا', 'أَتَعَلَّمُ', 'اللُّغَةَ', 'الْعَرَبِيَّةَ'],
      translit: 'Anā ata‘allamu al-lughata al-‘arabiyyah',
      meaningEn: 'I am learning the Arabic language',
      meaningMl: 'ഞാൻ അറബി ഭാഷ പഠിക്കുകയാണ്',
    ),
    ArabicSentenceRound(
      sentenceAr: 'كَتَبَ الطَّالِبُ الدَّرْسَ',
      tokens: ['كَتَبَ', 'الطَّالِبُ', 'الدَّرْسَ'],
      translit: 'Kataba aṭ-ṭālibu ad-darsa',
      meaningEn: 'The student wrote the lesson',
      meaningMl: 'വിദ്യാർത്ഥി പാഠം എഴുതി',
    ),
    ArabicSentenceRound(
      sentenceAr: 'ذَهَبَتْ أُخْتِي إِلَى السُّوقِ',
      tokens: ['ذَهَبَتْ', 'أُخْتِي', 'إِلَى', 'السُّوقِ'],
      translit: 'Dhahabat ukhtī ilā as-sūq',
      meaningEn: 'My sister went to the market',
      meaningMl: 'എന്റെ സഹോദരി മാർക്കറ്റിൽ പോയി',
    ),
    ArabicSentenceRound(
      sentenceAr: 'شَرِبُوا الْقَهْوَةَ فِي الصَّبَاحِ',
      tokens: ['شَرِبُوا', 'الْقَهْوَةَ', 'فِي', 'الصَّبَاحِ'],
      translit: 'Sharibū al-qahwata fī aṣ-ṣabāḥ',
      meaningEn: 'They drank coffee in the morning',
      meaningMl: 'അവർ രാവിലെ കാപ്പി കുടിച്ചു',
    ),
    ArabicSentenceRound(
      sentenceAr: 'أُرِيدُ مَاءً بَارِدًا مِنْ فَضْلِكَ',
      tokens: ['أُرِيدُ', 'مَاءً', 'بَارِدًا', 'مِنْ فَضْلِكَ'],
      translit: 'Urīdu mā’an bāridan min faḍlik',
      meaningEn: 'I want cold water please',
      meaningMl: 'ദയവായി എനിക്ക് തണുത്ത വെള്ളം തരൂ',
    ),
    ArabicSentenceRound(
      sentenceAr: 'أَيْنَ مَحَطَّةُ الْقِطَارِ؟',
      tokens: ['أَيْنَ', 'مَحَطَّةُ', 'الْقِطَارِ؟'],
      translit: 'Ayna maḥaṭṭatu al-qiṭār?',
      meaningEn: 'Where is the train station?',
      meaningMl: 'ട്രെയിൻ സ്റ്റേഷൻ എവിടെയാണ്?',
    ),
    ArabicSentenceRound(
      sentenceAr: 'نَحْنُ نَذْهَبُ إِلَى الْمَكْتَبِ',
      tokens: ['نَحْنُ', 'نَذْهَبُ', 'إِلَى', 'الْمَكْتَبِ'],
      translit: 'Naḥnu nadhhabu ilā al-maktab',
      meaningEn: 'We are going to the office',
      meaningMl: 'ഞങ്ങൾ ഓഫീസിലേക്ക് പോകുകയാണ്',
    ),
    ArabicSentenceRound(
      sentenceAr: 'قَرَأَتَا الْكِتَابَ الْجَدِيدَ',
      tokens: ['قَرَأَتَا', 'الْكِتَابَ', 'الْجَدِيدَ'],
      translit: 'Qara’atā al-kitāba al-jadīd',
      meaningEn: 'The two women read the new book',
      meaningMl: 'ആ രണ്ട് സ്ത്രീകൾ പുതിയ പുസ്തകം വായിച്ചു',
    ),
  ];

  static const List<ArabicSpokenLine> _spokenBank = [
    ArabicSpokenLine(
      arabic: 'السَّلَامُ عَلَيْكُمْ، أَنَا بِخَيْرٍ وَالْحَمْدُ لِلَّهِ',
      translit: 'As-salāmu ‘alaykum, anā bikhayr wal-ḥamdu lillāh',
      english: 'Peace be upon you, I am fine, praise be to God.',
      malayalam: 'അസ്സലാമു അലൈക്കും, എനിക്ക് സുഖമാണ്, അൽഹംദുലില്ലാഹ്.',
      situation: 'Greeting',
    ),
    ArabicSpokenLine(
      arabic: 'مَا اسْمُكَ؟ أَنَا اسْمِي أَحْمَدُ',
      translit: 'Mā ismuka? Anā ismī Aḥmad',
      english: 'What is your name? My name is Ahmad.',
      malayalam: 'നിങ്ങളുടെ പേരെന്താണ്? എന്റെ പേര് അഹ്മദ്.',
      situation: 'Introduction',
    ),
    ArabicSpokenLine(
      arabic: 'أُرِيدُ قَهْوَةً وَمَاءً مِنْ فَضْلِكَ',
      translit: 'Urīdu qahwatan wa mā’an min faḍlik',
      english: 'I would like coffee and water, please.',
      malayalam: 'ദയവായി ഒരു കാപ്പിയും വെള്ളവും തരൂ.',
      situation: 'Cafe / Restaurant',
    ),
    ArabicSpokenLine(
      arabic: 'بِكَمْ هَذَا الْكِتَابُ؟',
      translit: 'Bikam hādhā al-kitāb?',
      english: 'How much is this book?',
      malayalam: 'ഈ പുസ്തകത്തിന് എത്ര വിലയാകും?',
      situation: 'Shopping',
    ),
    ArabicSpokenLine(
      arabic: 'أَنَا ذَاهِبٌ إِلَى الْعَمَلِ الْآنَ',
      translit: 'Anā dhāhibun ilā al-‘amal al-ān',
      english: 'I am going to work now.',
      malayalam: 'ഞാൻ ഇപ്പോൾ ജോലിക്ക് പോവുകയാണ്.',
      situation: 'Daily Routine',
    ),
    ArabicSpokenLine(
      arabic: 'شُكْرًا جَزِيلًا، مَعَ السَّلَامَةِ',
      translit: 'Shukran jazīlan, ma‘a as-salāmah',
      english: 'Thank you very much, goodbye.',
      malayalam: 'വളരെ നന്ദി, യാത്ര പറയുന്നു.',
      situation: 'Farewell',
    ),
  ];

  static ArabicDayTheme getDayTheme(int day) {
    final d = day.clamp(1, 90);
    if (d == 1) {
      return const ArabicDayTheme(
        day: 1,
        titleEn: 'Alif-Baa & 28 Letters',
        titleMl: 'അലിഫ്-ബാഅ് & 28 അക്ഷരങ്ങൾ',
        cefr: 'A1',
        focusAr: 'أ ب ت ث — الأَبْجَدِيَّةُ الْعَرَبِيَّةُ',
      );
    }
    if (d <= 7) {
      return ArabicDayTheme(
        day: d,
        titleEn: 'Harakat, Letter Forms & Greetings',
        titleMl: 'ഹറക്കത്തുകൾ, അക്ഷര രൂപങ്ങൾ & ആശംസകൾ',
        cefr: 'A1',
        focusAr: 'فَتْحَة • كَسْرَة • ضَمَّة • سُكُون',
      );
    }
    if (d <= 21) {
      return ArabicDayTheme(
        day: d,
        titleEn: '21-Day Survival & فَعَلَ Core',
        titleMl: '21-ദിവസത്തെ സർവൈവൽ & ഫഅല ക്രിയാരൂപങ്ങൾ',
        cefr: 'A1+',
        focusAr: 'فَعَلَ • فَعَلَا • فَعَلُوا • فَعَلَتْ',
      );
    }
    if (d <= 45) {
      return ArabicDayTheme(
        day: d,
        titleEn: 'Present Tense أ-ت-ي-ن & Daily Dialogues',
        titleMl: 'വർത്തമാനകാലം (അ-ത-യ-ന) & സംഭാഷണം',
        cefr: 'A2',
        focusAr: 'أَفْعَلُ • تَفْعَلُ • يَفْعَلُ • نَفْعَلُ',
      );
    }
    if (d <= 70) {
      return ArabicDayTheme(
        day: d,
        titleEn: 'Gulf Workplace, Travel & Fluency',
        titleMl: 'ഗൾഫ് ജോലിസ്ഥലം, യാത്ര & ഒഴുക്കൻ സംസാരം',
        cefr: 'B1',
        focusAr: 'التَّوَاصُلُ الْيَوْمِيُّ وَالْعَمَلُ',
      );
    }
    return ArabicDayTheme(
      day: d,
      titleEn: 'Arabic Mastery & Secret Fluency',
      titleMl: 'അറബിക് മാസ്റ്ററി & പ്രൊഫഷണൽ സംഭാഷണം',
      cefr: 'B2',
      focusAr: 'إِتْقَانُ اللُّغَةِ الْعَرَبِيَّةِ',
    );
  }

  static List<ArabicVocabItem> getVocabForDay(int day) {
    final start = ((day - 1) * 5) % _vocabBank.length;
    final out = <ArabicVocabItem>[];
    for (int i = 0; i < 6; i++) {
      out.add(_vocabBank[(start + i) % _vocabBank.length]);
    }
    return out;
  }

  static ArabicVerbRoot getVerbForDay(int day) {
    return coreVerbs[(day - 1) % coreVerbs.length];
  }

  static List<ArabicSentenceRound> getSentenceRoundsForDay(int day) {
    final start = (day - 1) % _sentenceBank.length;
    return [
      _sentenceBank[start],
      _sentenceBank[(start + 1) % _sentenceBank.length],
      _sentenceBank[(start + 2) % _sentenceBank.length],
    ];
  }

  static List<ArabicSpokenLine> getSpokenLinesForDay(int day) {
    final start = (day - 1) % _spokenBank.length;
    return [
      _spokenBank[start],
      _spokenBank[(start + 1) % _spokenBank.length],
      _spokenBank[(start + 2) % _spokenBank.length],
    ];
  }
}
