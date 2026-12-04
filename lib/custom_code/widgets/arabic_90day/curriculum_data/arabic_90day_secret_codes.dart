import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:google_fonts/google_fonts.dart';

class ArabicSecretCodeEntry {
  final int day;
  final String cefr;
  final String titleEn;
  final String titleMl;
  final String secretTitleAr;
  final String memoryHookMl;
  final String corePatternAr;
  final String translit;
  final String meaningMl;
  final List<Map<String, String>> examples;
  final String quickQuizQuestionMl;
  final List<String> quickQuizOptions;
  final int quickQuizCorrectIndex;

  const ArabicSecretCodeEntry({
    required this.day,
    required this.cefr,
    required this.titleEn,
    required this.titleMl,
    required this.secretTitleAr,
    required this.memoryHookMl,
    required this.corePatternAr,
    required this.translit,
    required this.meaningMl,
    required this.examples,
    required this.quickQuizQuestionMl,
    required this.quickQuizOptions,
    required this.quickQuizCorrectIndex,
  });
}

class Arabic90DaySecretCodes {
  Arabic90DaySecretCodes._();

  static const List<ArabicSecretCodeEntry> _days1To21 = [
    ArabicSecretCodeEntry(
      day: 1,
      cefr: 'A1',
      titleEn: 'The 6 Non-Connector Letters (ا د ذ ر ز و)',
      titleMl: 'മുന്നോട്ട് കൂടിച്ചേരാത്ത 6 അക്ഷരങ്ങൾ',
      secretTitleAr: 'سِرُّ الْحُرُوفِ السِّتَّةِ',
      memoryHookMl:
          '28 അക്ഷരങ്ങളിൽ 22 എണ്ണവും അടുത്ത അക്ഷരത്തോട് കൈ പിടിക്കും. എന്നാൽ "ا د ذ ر ز و" എന്നീ 6 അക്ഷരങ്ങൾ വലതുവശത്ത് മാത്രം ചേരും, ഇടതുവശത്തേക്ക് ഒരിക്കലും ചേരില്ല!',
      corePatternAr: 'ا • د • ذ • ر • ز • و',
      translit: 'Alif, Daal, Dhaal, Raa, Zaay, Waaw',
      meaningMl: 'വലത് കൈ മാത്രം പിടിക്കുന്ന 6 അക്ഷരങ്ങൾ',
      examples: [
        {'ar': 'دَرْس', 'tr': 'Dars', 'ml': 'പാഠം (د ഉം ر ഉം അടുത്തതിൽ ചേരുന്നില്ല)'},
        {'ar': 'وَرْد', 'tr': 'Ward', 'ml': 'റോസാപ്പൂവ് (و, ر, د മൂന്നും വിട്ടുനിൽക്കുന്നു)'},
      ],
      quickQuizQuestionMl: 'താഴെ പറയുന്നവയിൽ ഇടതുവശത്തേക്ക് ചേരാത്ത അക്ഷരം ഏത്?',
      quickQuizOptions: ['ب', 'د', 'س', 'م'],
      quickQuizCorrectIndex: 1,
    ),
    ArabicSecretCodeEntry(
      day: 2,
      cefr: 'A1',
      titleEn: 'Harakat 3-Vowel Music (َ ِ ُ)',
      titleMl: 'ഹറക്കത്ത്: അ-ഇ-ഉ ശബ്ദ രഹസ്യം',
      secretTitleAr: 'سِرُّ الْحَرَكَاتِ الثَّلَاثِ',
      memoryHookMl:
          'മുകളിലെ വര = "അ" (Fatha), താഴത്തെ വര = "ഇ" (Kasra), മുകളിലെ ചെറിയ വാവ് = "ഉ" (Damma). ഏത് അക്ഷരത്തിനും ഈ 3 സ്വരങ്ങൾ മതി!',
      corePatternAr: 'بَ (Ba) • بِ (Bi) • بُ (Bu)',
      translit: 'Fatha = a • Kasra = i • Damma = u',
      meaningMl: 'മുകളിൽ അ, താഴെ ഇ, വാവ് ഉ',
      examples: [
        {'ar': 'كَتَبَ', 'tr': 'Kataba', 'ml': 'അവൻ എഴുതി (മൂന്നും ഫത്ഹ്)'},
        {'ar': 'شَرِبَ', 'tr': 'Shariba', 'ml': 'അവൻ കുടിച്ചു (ഫത്ഹ് + കസ്ർ + ഫത്ഹ്)'},
      ],
      quickQuizQuestionMl: 'അക്ഷരത്തിന് താഴെ ഇടുന്ന "ഇ" ശബ്ദമുള്ള ഹറക്കത്ത് ഏത്?',
      quickQuizOptions: ['Fatha (َ)', 'Kasra (ِ)', 'Damma (ُ)', 'Sukun (ْ)'],
      quickQuizCorrectIndex: 1,
    ),
    ArabicSecretCodeEntry(
      day: 3,
      cefr: 'A1',
      titleEn: 'Sun & Moon Letters (الشَّمْسِيَّةُ وَالْقَمَرِيَّةُ)',
      titleMl: 'അൽ-ശംസിയ്യ & അൽ-ഖമരിയ്യ രഹസ്യം',
      secretTitleAr: 'الْـ الشَّمْسِيَّةُ وَالْقَمَرِيَّةُ',
      memoryHookMl:
          'الْ (Al) ചേരുമ്പോൾ ചന്ദ്രൻ (الْقَمَر) പോലെ "ൽ" വ്യക്തമായി കേട്ടാൽ ഖമരിയ്യ. സൂര്യൻ (الشَّمْس) പോലെ "ൽ" മറഞ്ഞ് അടുത്ത അക്ഷരം ഇരട്ടിച്ചാൽ (അശ്-ശംസ്) ശംസിയ്യ!',
      corePatternAr: 'الشَّمْس (Ash-Shams) vs الْقَمَر (Al-Qamar)',
      translit: 'Ash-Shams (L silent) vs Al-Qamar (L clear)',
      meaningMl: 'ശദ്ദ് വന്നാൽ L മിണ്ടില്ല; സുകൂൻ വന്നാൽ L വ്യക്തം',
      examples: [
        {'ar': 'السَّلَامُ', 'tr': 'As-Salām', 'ml': 'സമാധാനം (L നിശബ്ദം)'},
        {'ar': 'الْكِتَابُ', 'tr': 'Al-Kitāb', 'ml': 'പുസ്തകം (L വ്യക്തം)'},
      ],
      quickQuizQuestionMl: '"الشَّمْس" എങ്ങനെയാണ് ഉച്ചരിക്കേണ്ടത്?',
      quickQuizOptions: ['Al-Shams', 'Ash-Shams', 'As-Shams', 'Sha-Alms'],
      quickQuizCorrectIndex: 1,
    ),
    ArabicSecretCodeEntry(
      day: 4,
      cefr: 'A1',
      titleEn: 'فَعَلَ 6-Form Past Verb Master Key',
      titleMl: 'ഫഅല (فَعَلَ) 6-രൂപ ക്രിയാ രഹസ്യം',
      secretTitleAr: 'مِفْتَاحُ فَعَلَ الْمَاضِي',
      memoryHookMl:
          'അറബിയിലെ 90% ക്രിയകളും ഈ 6 താളത്തിൽ തിരിയും: فَعَلَ (അവൻ) → فَعَلَا (അവർ 2) → فَعَلُوا (അവർ) | فَعَلَتْ (അവൾ) → فَعَلَتَا (അവർ 2 സ്ത്രീ) → فَعَلْنَ (ആ സ്ത്രീകൾ)!',
      corePatternAr: 'فَعَلَ • فَعَلَا • فَعَلُوا | فَعَلَتْ • فَعَلَتَا • فَعَلْنَ',
      translit: 'Fa‘ala • Fa‘alā • Fa‘alū | Fa‘alat • Fa‘alatā • Fa‘alna',
      meaningMl: 'ഒരു വാക്ക് പഠിച്ചാൽ 6 വാചകം ഉണ്ടാക്കാം',
      examples: [
        {'ar': 'كَتَبَ / كَتَبُوا', 'tr': 'Kataba / Katabū', 'ml': 'അവൻ എഴുതി / അവർ എഴുതി'},
        {'ar': 'كَتَبَتْ / كَتَبْنَ', 'tr': 'Katabat / Katabna', 'ml': 'അവൾ എഴുതി / ആ സ്ത്രീകൾ എഴുതി'},
      ],
      quickQuizQuestionMl: '"അവൾ ചെയ്തു" എന്നതിന് فَعَلَ രൂപത്തിൽ ഏതാണ് ശരി?',
      quickQuizOptions: ['فَعَلُوا', 'فَعَلَتْ', 'فَعَلْنَ', 'فَعَلَا'],
      quickQuizCorrectIndex: 1,
    ),
    ArabicSecretCodeEntry(
      day: 5,
      cefr: 'A1',
      titleEn: 'أ-ت-ي-ن Present Tense Prefix Code',
      titleMl: 'അ-ത-യ-ന (أ-ت-ي-ن) വർത്തമാനകാല രഹസ്യം',
      secretTitleAr: 'حُرُوفُ الْمُضَارَعَةِ (أَتَيْنَ)',
      memoryHookMl:
          'ക്രിയയുടെ മുന്നിൽ أ (ഞാൻ), ت (നീ), ي (അവൻ), ن (ഞങ്ങൾ) ചേർത്താൽ ഉടനെ Present Tense ആകും! ഉദാ: أَكْتُبُ (ഞാൻ എഴുതുന്നു), نَكْتُبُ (ഞങ്ങൾ എഴുതുന്നു).',
      corePatternAr: 'أَفْعَلُ (I) • تَفْعَلُ (You) • يَفْعَلُ (He) • نَفْعَلُ (We)',
      translit: 'A- (I) • Ta- (You) • Ya- (He) • Na- (We)',
      meaningMl: 'أ-ت-ي-ن മുന്നിൽ ചേർത്താൽ ഇപ്പോൾ നടക്കുന്നത്',
      examples: [
        {'ar': 'أَذْهَبُ', 'tr': 'Adhhabu', 'ml': 'ഞാൻ പോകുന്നു'},
        {'ar': 'نَذْهَبُ', 'tr': 'Nadhhabu', 'ml': 'ഞങ്ങൾ പോകുന്നു'},
      ],
      quickQuizQuestionMl: '"ഞങ്ങൾ എഴുതുന്നു" (We write) എന്നതിന് മുന്നിൽ ചേർക്കുന്ന അക്ഷരം ഏത്?',
      quickQuizOptions: ['أ', 'ت', 'ي', 'ن'],
      quickQuizCorrectIndex: 3,
    ),
    ArabicSecretCodeEntry(
      day: 6,
      cefr: 'A1',
      titleEn: 'Ta Marbuta (ة) Feminine Code',
      titleMl: 'താ മർബൂത (ة) സ്ത്രീലിംഗ രഹസ്യം',
      secretTitleAr: 'تَاءُ التَّأْنِيثِ الْمَرْبُوطَةُ (ة)',
      memoryHookMl:
          'വാക്കിന്റെ അവസാനം "ة" (രണ്ട് പുള്ളിയുള്ള വട്ടം) കണ്ടാൽ അത് 99% സമയവും സ്ത്രീലിംഗം (Feminine) ആണ്! ഉദാ: سَيَّارَة (കാർ), مَدْرَسَة (സ്കൂൾ).',
      corePatternAr: 'طَالِب (Male) → طَالِبَة (Female)',
      translit: 'Ṭālib → Ṭālibah',
      meaningMl: 'അവസാനം "ة" വന്നാൽ സ്ത്രീലിംഗം',
      examples: [
        {'ar': 'مُعَلِّم / مُعَلِّمَة', 'tr': 'Mu‘allim / Mu‘allimah', 'ml': 'അധ്യാപകൻ / അധ്യാപിക'},
        {'ar': 'جَمِيل / جَمِيلَة', 'tr': 'Jamīl / Jamīlah', 'ml': 'സുന്ദരൻ / സുന്ദരി'},
      ],
      quickQuizQuestionMl: '"طَالِبَة" എന്ന വാക്കിലെ അവസാനത്തെ "ة" എന്തിനെ സൂചിപ്പിക്കുന്നു?',
      quickQuizOptions: ['ബഹുവചനം', 'സ്ത്രീലിംഗം', 'ഭൂതകാലം', 'ചോദ്യം'],
      quickQuizCorrectIndex: 1,
    ),
    ArabicSecretCodeEntry(
      day: 7,
      cefr: 'A1',
      titleEn: 'Possession Suffixes (-ِي / -ُكَ / -ُهُ)',
      titleMl: '"എന്റെ / നിന്റെ / അവന്റെ" ഷോർട്ട്കോഡ്',
      secretTitleAr: 'ضَمَائِرُ الْمِلْكِيَّةِ',
      memoryHookMl:
          'ഒരു വാക്കിന്റെ അവസാനം "ـي" ചേർത്താൽ "എന്റെ", "ـكَ" ചേർത്താൽ "നിന്റെ", "ـهُ" ചേർത്താൽ "അവന്റെ"! വേറെ വാക്ക് വേണ്ട.',
      corePatternAr: 'كِتَابِي (My) • كِتَابُكَ (Your) • كِتَابُهُ (His)',
      translit: 'Kitābī • Kitābuka • Kitābuhu',
      meaningMl: 'ـي = എന്റെ | ـكَ = നിന്റെ | ـهُ = അവന്റെ',
      examples: [
        {'ar': 'اسْمِي', 'tr': 'Ismī', 'ml': 'എന്റെ പേര്'},
        {'ar': 'بَيْتُكَ', 'tr': 'Baytuka', 'ml': 'നിന്റെ വീട്'},
      ],
      quickQuizQuestionMl: '"എന്റെ പേര്" എന്നതിന് അറബിയിൽ എന്തു പറയും?',
      quickQuizOptions: ['اسْمُكَ', 'اسْمِي', 'اسْمُهُ', 'اسْمُنَا'],
      quickQuizCorrectIndex: 1,
    ),
    ArabicSecretCodeEntry(
      day: 8,
      cefr: 'A1',
      titleEn: 'عِنْدِي (I have) Survival Formula',
      titleMl: '"എന്റെ പക്കൽ ഉണ്ട്" (عِنْدِي) ഫോർമുല',
      secretTitleAr: 'صِيغَةُ الْمِلْكِ: عِنْدِي',
      memoryHookMl:
          'English-ലെ "I have" എന്നതിന് അറബിയിൽ ഒരൊറ്റ വാക്ക് മതി: عِنْدِي (ഇൻദീ). ഇല്ല എന്നാണെങ്കിൽ മുന്നിൽ "مَا" ചേർക്കുക: مَا عِنْدِي!',
      corePatternAr: 'عِنْدِي ... (I have) / مَا عِنْدِي ... (I don’t have)',
      translit: '‘Indī ... / Mā ‘indī ...',
      meaningMl: 'ഉണ്ട് = عِنْدِي | ഇല്ല = مَا عِنْدِي',
      examples: [
        {'ar': 'عِنْدِي سَيَّارَة', 'tr': '‘Indī sayyārah', 'ml': 'എനിക്ക് ഒരു കാർ ഉണ്ട്'},
        {'ar': 'مَا عِنْدِي وَقْت', 'tr': 'Mā ‘indī waqt', 'ml': 'എനിക്ക് സമയമില്ല'},
      ],
      quickQuizQuestionMl: '"എനിക്ക് സമയമില്ല" എന്നതിന്റെ ശരിയായ രൂപം ഏത്?',
      quickQuizOptions: ['عِنْدِي وَقْت', 'مَا عِنْدِي وَقْت', 'أُرِيدُ وَقْت', 'أَيْنَ وَقْت'],
      quickQuizCorrectIndex: 1,
    ),
    ArabicSecretCodeEntry(
      day: 9,
      cefr: 'A1',
      titleEn: 'أُرِيدُ (I want) + مِنْ فَضْلِكَ (Please)',
      titleMl: 'ഏത് കടയിലും ഉപയോഗിക്കാവുന്ന "അുരീദു" കോഡ്',
      secretTitleAr: 'سِرُّ الطَّلَبِ الْمُؤَدَّبِ',
      memoryHookMl:
          '"എനിക്ക് ... വേണം" എന്ന് മാന്യമായി പറയാൻ أُرِيدُ (ഉരീദു) + സാധനം + مِنْ فَضْلِكَ (ദയവായി) എന്ന് ചേർത്താൽ മതി!',
      corePatternAr: 'أُرِيدُ + [Thing] + مِنْ فَضْلِكَ',
      translit: 'Urīdu + [Thing] + min faḍlik',
      meaningMl: 'എനിക്ക് ... ദയവായി തരൂ',
      examples: [
        {'ar': 'أُرِيدُ مَاءً مِنْ فَضْلِكَ', 'tr': 'Urīdu mā’an min faḍlik', 'ml': 'ദയവായി എനിക്ക് വെള്ളം തരൂ'},
        {'ar': 'أُرِيدُ الْفَاتُورَةَ', 'tr': 'Urīdu al-fātūrah', 'ml': 'എനിക്ക് ബിൽ വേണം'},
      ],
      quickQuizQuestionMl: 'അറബിയിൽ "ദയവായി" (Please) എന്നതിന് എന്തു പറയും?',
      quickQuizOptions: ['شُكْرًا', 'مِنْ فَضْلِكَ', 'عَفْوًا', 'نَعَمْ'],
      quickQuizCorrectIndex: 1,
    ),
    ArabicSecretCodeEntry(
      day: 10,
      cefr: 'A1',
      titleEn: '5 Golden Question Words',
      titleMl: '5 പ്രധാന ചോദ്യവാക്കുകൾ',
      secretTitleAr: 'أَدَوَاتُ الِاسْتِفْهَامِ',
      memoryHookMl:
          'ഈ 5 വാക്കുകൾ അറിഞ്ഞാൽ ഏത് ചോദ്യവും ചോദിക്കാം: مَا (എന്ത്), أَيْنَ (എവിടെ), مَتَى (എപ്പോൾ), كَيْفَ (എങ്ങനെ), بِكَمْ (എത്ര വില).',
      corePatternAr: 'مَا • أَيْنَ • مَتَى • كَيْفَ • بِكَمْ',
      translit: 'Mā • Ayna • Matā • Kayfa • Bikam',
      meaningMl: 'എന്ത് • എവിടെ • എപ്പോൾ • എങ്ങനെ • എത്ര',
      examples: [
        {'ar': 'أَيْنَ الْمَطَارُ؟', 'tr': 'Ayna al-maṭār?', 'ml': 'എയർപോർട്ട് എവിടെയാണ്?'},
        {'ar': 'بِكَمْ هَذَا؟', 'tr': 'Bikam hādhā?', 'ml': 'ഇതിന് എത്ര വിലയാകും?'},
      ],
      quickQuizQuestionMl: '"എവിടെ?" (Where?) എന്നതിന്റെ അറബി വാക്ക് ഏത്?',
      quickQuizOptions: ['مَتَى', 'أَيْنَ', 'كَيْفَ', 'مَا'],
      quickQuizCorrectIndex: 1,
    ),
    ArabicSecretCodeEntry(
      day: 11,
      cefr: 'A1',
      titleEn: 'Prepositions (فِي • إِلَى • عَلَى • مِنْ)',
      titleMl: 'സ്ഥലവും ദിശയും കാണിക്കുന്ന 4 വാക്കുകൾ',
      secretTitleAr: 'حُرُوفُ الْجَرِّ الْأَسَاسِيَّةُ',
      memoryHookMl:
          'فِي = ഉള്ളിൽ (in), إِلَى = ലേക്ക് (to), عَلَى = മുകളിൽ (on), مِنْ = നിന്ന് (from). ഇവ കഴിഞ്ഞാൽ വരുന്ന വാക്കിന്റെ അവസാനം കസ്ർ (-i) വരും!',
      corePatternAr: 'فِي (In) • إِلَى (To) • عَلَى (On) • مِنْ (From)',
      translit: 'Fī • Ilā • ‘Alā • Min',
      meaningMl: 'ഉള്ളിൽ • ലേക്ക് • മുകളിൽ • നിന്ന്',
      examples: [
        {'ar': 'فِي الْبَيْتِ', 'tr': 'Fī al-bayti', 'ml': 'വീട്ടിൽ'},
        {'ar': 'إِلَى الْعَمَلِ', 'tr': 'Ilā al-‘amali', 'ml': 'ജോലിയിലേക്ക്'},
      ],
      quickQuizQuestionMl: '"ലേക്ക്" (To) എന്നർത്ഥം വരുന്ന വാക്ക് ഏത്?',
      quickQuizOptions: ['مِنْ', 'فِي', 'إِلَى', 'عَلَى'],
      quickQuizCorrectIndex: 2,
    ),
    ArabicSecretCodeEntry(
      day: 12,
      cefr: 'A1',
      titleEn: 'Numbers 1–20 & Telling Time',
      titleMl: 'സംഖ്യകൾ 1–20 & സമയം പറയുന്ന രീതി',
      secretTitleAr: 'الْأَرْقَامُ وَالسَّاعَةُ',
      memoryHookMl:
          'സമയം ചോദിക്കാൻ "كَمِ السَّاعَةُ؟" (കം അസ്സആഅ?). ഉത്തരം പറയാൻ "السَّاعَةُ..." + സംഖ്യ പറഞ്ഞാൽ മതി.',
      corePatternAr: 'كَمِ السَّاعَةُ؟ ← السَّاعَةُ الثَّالِثَةُ',
      translit: 'Kam as-sā‘ah? → As-sā‘ah ath-thālithah',
      meaningMl: 'സമയം എത്രയായി? → 3 മണി',
      examples: [
        {'ar': 'وَاحِد • اِثْنَان • ثَلَاثَة', 'tr': 'Wāḥid • Ithnān • Thalāthah', 'ml': '1 • 2 • 3'},
        {'ar': 'خَمْسَة دَقَائِق', 'tr': 'Khamsah daqā’iq', 'ml': '5 മിനിറ്റ്'},
      ],
      quickQuizQuestionMl: '"സമയം എത്രയായി?" എന്ന് അറബിയിൽ എങ്ങനെ ചോദിക്കും?',
      quickQuizOptions: ['بِكَمْ هَذَا؟', 'كَمِ السَّاعَةُ؟', 'أَيْنَ السَّاعَةُ؟', 'مَا اسْمُكَ؟'],
      quickQuizCorrectIndex: 1,
    ),
    ArabicSecretCodeEntry(
      day: 13,
      cefr: 'A1',
      titleEn: 'Dual Form (-َانِ) — Arabic Special!',
      titleMl: 'ദ്വിവചനം (രണ്ടെണ്ണം) കാണിക്കുന്ന "-ആനി" കോഡ്',
      secretTitleAr: 'سِرُّ الْمُثَنَّى (-َانِ)',
      memoryHookMl:
          'ഇംഗ്ലീഷിൽ ഒന്നും പിന്നെ ബഹുവചനവുമേ ഉള്ളൂ. എന്നാൽ അറബിയിൽ "2 എണ്ണം" കാണിക്കാൻ അവസാനം "-َانِ" ചേർത്താൽ മതി!',
      corePatternAr: 'كِتَاب (1) → كِتَابَانِ (2 books)',
      translit: 'Kitāb → Kitābāni',
      meaningMl: 'അവസാനം -َانِ ചേർത്താൽ 2 എണ്ണം',
      examples: [
        {'ar': 'قَلَمَانِ', 'tr': 'Qalamāni', 'ml': 'രണ്ട് പേനകൾ'},
        {'ar': 'يَوْمَانِ', 'tr': 'Yawmāni', 'ml': 'രണ്ട് ദിവസങ്ങൾ'},
      ],
      quickQuizQuestionMl: '"രണ്ട് പുസ്തകങ്ങൾ" എന്നതിന് ശരിയായ രൂപം ഏത്?',
      quickQuizOptions: ['كِتَاب', 'كِتَابَانِ', 'كُتُب', 'كِتَابِي'],
      quickQuizCorrectIndex: 1,
    ),
    ArabicSecretCodeEntry(
      day: 14,
      cefr: 'A1',
      titleEn: 'Sound Plurals (-ُونَ / -َات)',
      titleMl: 'ബഹുവചനം: "-ഊന" & "-ആത്ത്" കോഡ്',
      secretTitleAr: 'الْجَمْعُ السَّالِمُ (-ُونَ / -َات)',
      memoryHookMl:
          'പുരുഷ ബഹുവചനത്തിന് "-ُونَ" (ഉദാ: مُسْلِمُونَ), സ്ത്രീ ബഹുവചനത്തിന് "-َات" (ഉദാ: سَيَّارَات - കാറുകൾ) ചേർക്കുക!',
      corePatternAr: 'مُعَلِّمُونَ (Male Pl.) • سَيَّارَات (Fem/Object Pl.)',
      translit: 'Mu‘allimūna • Sayyārāt',
      meaningMl: '-ഊന (പു) / -ആത്ത് (സ്ത്രീ & വസ്തുക്കൾ)',
      examples: [
        {'ar': 'مُهَنْدِسُونَ', 'tr': 'Muhandisūna', 'ml': 'എഞ്ചിനീയർമാർ'},
        {'ar': 'سَاعَات', 'tr': 'Sā‘āt', 'ml': 'മണിക്കൂറുകൾ / വാച്ചുകൾ'},
      ],
      quickQuizQuestionMl: 'سَيَّارَة (കാർ) എന്നതിന്റെ ബഹുവചനം ഏത്?',
      quickQuizOptions: ['سَيَّارَتَانِ', 'سَيَّارَات', 'سَيَّارُون', 'سَيَّارِي'],
      quickQuizCorrectIndex: 1,
    ),
    ArabicSecretCodeEntry(
      day: 15,
      cefr: 'A1',
      titleEn: 'Negation Trio (لَا • مَا • لَمْ)',
      titleMl: 'ഇല്ല/അല്ല എന്ന് പറയാനുള്ള 3 വാക്കുകൾ',
      secretTitleAr: 'أَدَوَاتُ النَّفْيِ',
      memoryHookMl:
          'Present tense-ൽ "ല" (لَا أَفْهَمُ = മനസ്സിലാകുന്നില്ല), Past tense-ൽ "മാ" (مَا ذَهَبَ = പോയില്ല) ഉപയോഗിക്കുക.',
      corePatternAr: 'لَا + Present | مَا + Past',
      translit: 'Lā afhamu (I don’t understand) | Mā dhahaba (He didn’t go)',
      meaningMl: 'ഇപ്പോൾ ഇല്ല = لَا | മുൻപ് ഇല്ല = مَا',
      examples: [
        {'ar': 'لَا أَعْرِفُ', 'tr': 'Lā a‘rifu', 'ml': 'എനിക്കറിയില്ല'},
        {'ar': 'مَا كَتَبَ', 'tr': 'Mā kataba', 'ml': 'അവൻ എഴുതിയില്ല'},
      ],
      quickQuizQuestionMl: '"എനിക്കറിയില്ല" (I don’t know) എന്ന് പറയാൻ ഏതാണ് ശരി?',
      quickQuizOptions: ['لَا أَعْرِفُ', 'نَعَمْ أَعْرِفُ', 'سَأَعْرِفُ', 'أَعْرِفُ'],
      quickQuizCorrectIndex: 0,
    ),
    ArabicSecretCodeEntry(
      day: 16,
      cefr: 'A1',
      titleEn: 'Instant Future Prefix (سَـ / سَوْفَ)',
      titleMl: 'ഭവിഷ്യൽക്കാലം: മുന്നിൽ ഒരു "സ" (سَـ) ചേർത്താൽ മതി!',
      secretTitleAr: 'حَرْفُ الِاسْتِقْبَالِ (سَـ)',
      memoryHookMl:
          'Present tense ക്രിയയുടെ മുന്നിൽ ഒരൊറ്റ "سَـ" (Sa-) ചേർത്താൽ അത് ഉടനെ Future Tense ("ചെയ്യും") ആകും!',
      corePatternAr: 'أَذْهَبُ (I go) → سَأَذْهَبُ (I will go)',
      translit: 'Adhhabu → Sa-adhhabu',
      meaningMl: 'സ + വർത്തമാനകാലം = ഭാവികാലം',
      examples: [
        {'ar': 'سَأَتَّصِلُ بِكَ', 'tr': 'Sa-attaṣilu bika', 'ml': 'ഞാൻ നിന്നെ വിളിക്കാം'},
        {'ar': 'سَنَبْدَأُ غَدًا', 'tr': 'Sa-nabda’u ghadan', 'ml': 'ഞങ്ങൾ നാളെ തുടങ്ങും'},
      ],
      quickQuizQuestionMl: '"ഞാൻ നാളെ പോകും" എന്നതിന് أَذْهَبُ എങ്ങനെ മാറ്റും?',
      quickQuizOptions: ['مَا أَذْهَبُ', 'سَأَذْهَبُ', 'لَا أَذْهَبُ', 'ذَهَبْتُ'],
      quickQuizCorrectIndex: 1,
    ),
    ArabicSecretCodeEntry(
      day: 17,
      cefr: 'A1',
      titleEn: 'Adjective Agreement (النَّعْتُ)',
      titleMl: 'നാമവും വിശേഷണവും ഒന്നിച്ചു നിൽക്കുന്ന രഹസ്യം',
      secretTitleAr: 'تَطَابُقُ الصِّفَةِ وَالْمَوْصُوفِ',
      memoryHookMl:
          'ഇംഗ്ലീഷിൽ "Big house" എന്ന് ആദ്യം വിശേഷണം പറയും. അറബിയിൽ ആദ്യം "വീട്" പിന്നെ "വലുത്" (بَيْتٌ كَبِيرٌ)! രണ്ടിനും ال ഉണ്ടെങ്കിൽ രണ്ടിനും വേണം.',
      corePatternAr: 'الْبَيْتُ الْكَبِيرُ (The big house)',
      translit: 'Al-baytu al-kabīr',
      meaningMl: 'ആദ്യം വസ്തു, പിന്നെ ഗുണം',
      examples: [
        {'ar': 'قَهْوَةٌ حَارَّةٌ', 'tr': 'Qahwatun ḥārrah', 'ml': 'ചൂടുള്ള കാപ്പി'},
        {'ar': 'الْيَوْمُ الْجَمِيلُ', 'tr': 'Al-yawmu al-jamīl', 'ml': 'മനോഹരമായ ദിവസം'},
      ],
      quickQuizQuestionMl: 'അറബിയിൽ "പുതിയ പുസ്തകം" എന്നതിൽ ഏതാണ് ആദ്യം വരുക?',
      quickQuizOptions: ['ജദീദ് (പുതിയ)', 'കിതാബ് (പുസ്തകം)', 'രണ്ടും ഒന്നിച്ച്', 'ഇല്ല'],
      quickQuizCorrectIndex: 1,
    ),
    ArabicSecretCodeEntry(
      day: 18,
      cefr: 'A1',
      titleEn: 'Nominal Sentence (الجُمْلَةُ الاِسْمِيَّةُ)',
      titleMl: '"ആണ്" (is/am/are) ഇല്ലാത്ത അറബി വാചകം',
      secretTitleAr: 'الْمُبْتَدَأُ وَالْخَبَرُ',
      memoryHookMl:
          'അറബിയിൽ "is / am / are" എന്ന വാക്ക് വേണ്ട! "الْجَوُّ جَمِيلٌ" (കാലാവസ്ഥ + മനോഹരം) എന്ന് മാത്രം പറഞ്ഞാൽ "കാലാവസ്ഥ മനോഹരമാണ്" എന്നായി!',
      corePatternAr: 'الْـ + [Subject] + [Adjective]',
      translit: 'Al-jawwu jamīl = The weather [is] nice',
      meaningMl: '"is/am/are" ഇല്ലാതെ തന്നെ വാചകം പൂർണ്ണം',
      examples: [
        {'ar': 'أَنَا جَاهِزٌ', 'tr': 'Anā jāhiz', 'ml': 'ഞാൻ തയ്യാറാണ്'},
        {'ar': 'الْمَكْتَبُ قَرِيبٌ', 'tr': 'Al-maktabu qarīb', 'ml': 'ഓഫീസ് അടുത്താണ്'},
      ],
      quickQuizQuestionMl: '"ഞാൻ സന്തുഷ്ടനാണ്" എന്ന് പറയാൻ ഏതാണ് ശരി?',
      quickQuizOptions: ['أَنَا سَعِيدٌ', 'أَنَا يَكُونُ سَعِيدٌ', 'سَعِيدٌ أَنَا لَا', 'مَا أَنَا'],
      quickQuizCorrectIndex: 0,
    ),
    ArabicSecretCodeEntry(
      day: 19,
      cefr: 'A1',
      titleEn: 'Command Verb (فِعْلُ الْأَمْرِ)',
      titleMl: 'ആജ്ഞാവാചകങ്ങൾ (വരൂ, ഇരിക്കൂ, എഴുതൂ)',
      secretTitleAr: 'أُسْلُوبُ الْأَمْرِ',
      memoryHookMl:
          'മുന്നിൽ اِ / أُ ചേർത്ത് അവസാനം സുകൂൻ (ْ) ഇട്ടാൽ കൽപ്പനയായി! ഉദാ: اُكْتُبْ (എഴുതൂ), اِذْهَبْ (പോകൂ), تَفَضَّلْ (ദയവായി വരൂ/ഇരിക്കൂ).',
      corePatternAr: 'تَفَضَّلْ • اِجْلِسْ • اُكْتُبْ',
      translit: 'Tafaḍḍal • Ijlis • Uktub',
      meaningMl: 'വരൂ/സ്വാഗതം • ഇരിക്കൂ • എഴുതൂ',
      examples: [
        {'ar': 'تَفَضَّلْ يَا أَخِي', 'tr': 'Tafaḍḍal yā akhī', 'ml': 'സഹോദരാ, ദയവായി വരൂ'},
        {'ar': 'اِفْتَحِ الْبَابَ', 'tr': 'Iftaḥ al-bāb', 'ml': 'വാതിൽ തുറക്കൂ'},
      ],
      quickQuizQuestionMl: '"ദയവായി വരൂ / എടുത്തോളൂ" എന്ന് ആതിഥ്യമര്യാദയോടെ പറയാൻ:',
      quickQuizOptions: ['تَفَضَّلْ', 'شُكْرًا', 'بِكَمْ', 'أَيْنَ'],
      quickQuizCorrectIndex: 0,
    ),
    ArabicSecretCodeEntry(
      day: 20,
      cefr: 'A1',
      titleEn: 'Gulf Spoken Bridge (الْخَلِيجِيَّةُ)',
      titleMl: 'ഗൾഫ് സംസാര അറബിയിലെ സൂപ്പർ ഷോർട്ട്കട്ടുകൾ',
      secretTitleAr: 'جِسْرُ اللَّهْجَةِ الْخَلِيجِيَّةِ',
      memoryHookMl:
          'ഗൾഫ് നാടുകളിൽ أُرِيدُ എന്നതിന് പകരം "أَبْغَى / أَبِي" (എനിക്ക് വേണം), كَيْفَ حَالُكَ എന്നതിന് "شْلُونَك / كَيْفَك", OK എന്നതിന് "تَمَام / زَيْن" ഉപയോഗിക്കുന്നു!',
      corePatternAr: 'أَبْغَى (I want) • كَيْفَك (How r u) • تَمَام (OK)',
      translit: 'Abghā • Kayfak • Tamām',
      meaningMl: 'ഗൾഫ് ജോലിസ്ഥലത്തെ നിത്യോപയോഗ വാക്കുകൾ',
      examples: [
        {'ar': 'تَمَام، شُكْرًا', 'tr': 'Tamām, shukran', 'ml': 'ശരി, നന്ദി'},
        {'ar': 'مَا فِي مُشْكِلَة', 'tr': 'Mā fī mushkilah', 'ml': 'ഒരു കുഴപ്പവുമില്ല'},
      ],
      quickQuizQuestionMl: '"ഒരു കുഴപ്പവുമില്ല" (No problem) എന്നതിന് ഗൾഫിൽ സാധാരണ പറയുന്നത്:',
      quickQuizOptions: ['مَا فِي مُشْكِلَة', 'بِكَمْ هَذَا', 'أَيْنَ الْبَيْت', 'مَا عِنْدِي'],
      quickQuizCorrectIndex: 0,
    ),
    ArabicSecretCodeEntry(
      day: 21,
      cefr: 'A1+',
      titleEn: '21-Day Master Fluency Fusion',
      titleMl: '21-ദിവസത്തെ മാസ്റ്റർ അറബിക് ഫ്യൂഷൻ',
      secretTitleAr: 'خُلَاصَةُ الْإِتْقَانِ (٢١ يَوْمًا)',
      memoryHookMl:
          'അലിഫ്-ബാഅ് + فَعَلَ (Past) + أ-ت-ي-ن (Present) + سَـ (Future) + عِنْدِي + أُرِيدُ എന്നിവ ചേർത്താൽ നിങ്ങൾക്ക് ഏത് സാഹചര്യത്തിലും ആത്മവിശ്വാസത്തോടെ സംസാരിക്കാം!',
      corePatternAr: 'أَنَا + أَذْهَبُ / ذَهَبْتُ / سَأَذْهَبُ + إِلَى ...',
      translit: 'Anā adhhabu / dhahabtu / sa-adhhabu ilā ...',
      meaningMl: '3 കാലങ്ങളിലും സ്വന്തമായി വാചകങ്ങൾ നിർമ്മിക്കാം',
      examples: [
        {'ar': 'ذَهَبْتُ إِلَى الْمَكْتَبِ أَمْسِ', 'tr': 'Dhahabtu ilā al-maktab ams', 'ml': 'ഞാൻ ഇന്നലെ ഓഫീസിൽ പോയി'},
        {'ar': 'سَأَذْهَبُ غَدًا إِنْ شَاءَ اللَّهُ', 'tr': 'Sa-adhhabu ghadan in shā’ Allāh', 'ml': 'ഇൻഷാ അല്ലാഹ്, ഞാൻ നാളെ പോകും'},
      ],
      quickQuizQuestionMl: '21 ദിവസത്തിന് ശേഷം നിങ്ങൾ കൈവരിച്ച പ്രധാന ക്രിയാ-പാറ്റേൺ ഏത്?',
      quickQuizOptions: ['فَعَلَ & أ-ت-ي-ن', 'ഇംഗ്ലീഷ് മാത്രം', 'അക്കങ്ങൾ മാത്രം', 'ഒന്നുമില്ല'],
      quickQuizCorrectIndex: 0,
    ),
  ];

  static final List<ArabicSecretCodeEntry> _masterTemplates22To90 = [
    const ArabicSecretCodeEntry(
      day: 22,
      cefr: 'A2',
      titleEn: 'Idafa (الْإِضَافَةُ) — "Of" Construction',
      titleMl: 'രണ്ട് നാമങ്ങൾ ചേർക്കുന്ന ഇളാഫത്ത് കോഡ്',
      secretTitleAr: 'سِرُّ الْإِضَافَةِ',
      memoryHookMl:
          '"ഓഫീസ് മാനേജർ" (Manager of the office) എന്നതിന് ആദ്യ വാക്കിൽ "ال" ഇടരുത്, രണ്ടാമത്തെ വാക്കിൽ "ال" ഇടുക: مُدِيرُ الْمَكْتَبِ!',
      corePatternAr: '[Word 1 without ال] + [الـ + Word 2]',
      translit: 'Mudīr al-maktab',
      meaningMl: 'ആദ്യ വാക്കിൽ ال ഇല്ല, രണ്ടാമത്തേതിൽ ال ഉണ്ട്',
      examples: [
        {'ar': 'بَابُ الْبَيْتِ', 'tr': 'Bābu al-bayt', 'ml': 'വീടിന്റെ വാതിൽ'},
        {'ar': 'مِفْتَاحُ السَّيَّارَةِ', 'tr': 'Miftāḥu as-sayyārah', 'ml': 'കാറിന്റെ താക്കോൽ'},
      ],
      quickQuizQuestionMl: '"വീടിന്റെ വാതിൽ" എന്നതിന്റെ ശരിയായ ഇളാഫത്ത് രൂപം:',
      quickQuizOptions: ['الْبَابُ الْبَيْتُ', 'بَابُ الْبَيْتِ', 'بَابٌ بَيْتٌ', 'الْبَيْتُ بَابُ'],
      quickQuizCorrectIndex: 1,
    ),
    const ArabicSecretCodeEntry(
      day: 23,
      cefr: 'A2',
      titleEn: 'Comparative & Superlative (أَفْعَلُ)',
      titleMl: '"കൂടുതൽ വലുത് / ഏറ്റവും വലുത്" (أَفْعَلُ) പാറ്റേൺ',
      secretTitleAr: 'اسْمُ التَّفْضِيلِ (أَفْعَلُ)',
      memoryHookMl:
          'ഏത് ഗുണത്തിനും മുന്നിൽ "أَ" ചേർത്ത് أَفْعَلُ താളത്തിൽ ആക്കിയാൽ "കൂടുതൽ ..." ആകും! ഉദാ: كَبِير (വലുത്) → أَكْبَر (കൂടുതൽ വലുത്).',
      corePatternAr: 'كَثِير → أَكْثَر | جَمِيل → أَجْمَل | سَرِيع → أَسْرَع',
      translit: 'Kabīr → Akbar | Jamīl → Ajmal',
      meaningMl: 'أَفْعَلُ + مِنْ = ... നെക്കാൾ കൂടുതൽ',
      examples: [
        {'ar': 'هَذَا أَفْضَلُ مِنْ ذَلِكَ', 'tr': 'Hādhā afḍalu min dhālik', 'ml': 'ഇത് അതിനേക്കാൾ മികച്ചതാണ്'},
        {'ar': 'أَسْرَعُ طَرِيق', 'tr': 'Asra‘u ṭarīq', 'ml': 'ഏറ്റവും വേഗതയുള്ള വഴി'},
      ],
      quickQuizQuestionMl: 'جَمِيل (മനോഹരം) എന്നതിന്റെ "കൂടുതൽ മനോഹരം" രൂപം:',
      quickQuizOptions: ['جَمِيلَة', 'أَجْمَل', 'جَمِيلُون', 'مَجْمُول'],
      quickQuizCorrectIndex: 1,
    ),
    const ArabicSecretCodeEntry(
      day: 24,
      cefr: 'A2',
      titleEn: 'The 3-Letter Root Engine (الْجَذْرُ)',
      titleMl: '3 അക്ഷരങ്ങളിൽ നിന്ന് 10 വാക്കുകൾ ഉണ്ടാക്കുന്ന മാജിക്',
      secretTitleAr: 'مَكِينَةُ الْجَذْرِ الثُّلَاثِيِّ',
      memoryHookMl:
          'كَتَبَ (ക-ത-ബ) എന്ന 3 അക്ഷരങ്ങളിൽ നിന്ന്: كِتَاب (പുസ്തകം), مَكْتَب (ഓഫീസ്), كَاتِب (എഴുത്തുകാരൻ), مَكْتَبَة (ലൈബ്രറി)!',
      corePatternAr: 'ك-ت-ب ← كِتَاب • مَكْتَب • كَاتِب • مَكْتَبَة',
      translit: 'K-T-B → Kitāb • Maktab • Kātib • Maktabah',
      meaningMl: 'മുന്നിൽ "مَـ" ചേർത്താൽ ആ സ്ഥലം കിട്ടും!',
      examples: [
        {'ar': 'دَرَسَ ← مَدْرَسَة', 'tr': 'Darasa → Madrasah', 'ml': 'പഠിച്ചു → സ്കൂൾ'},
        {'ar': 'سَجَدَ ← مَسْجِد', 'tr': 'Sajada → Masjid', 'ml': 'നമസ്കരിച്ചു → പള്ളി'},
      ],
      quickQuizQuestionMl: 'دَرَسَ (പഠിച്ചു) എന്നതിൽ നിന്ന് "പഠിക്കുന്ന സ്ഥലം" ഏതാണ്?',
      quickQuizOptions: ['مَدْرَسَة', 'دَرْس', 'دَارِس', 'تَدْرِيس'],
      quickQuizCorrectIndex: 0,
    ),
    const ArabicSecretCodeEntry(
      day: 25,
      cefr: 'B1',
      titleEn: 'كَانَ (Was) Past-State Transformer',
      titleMl: '"ആയിരുന്നു" (كَانَ) വാചകങ്ങളുടെ രഹസ്യം',
      secretTitleAr: 'كَانَ وَأَخَوَاتُهَا',
      memoryHookMl:
          'സാധാരണ വാചകത്തിന് മുന്നിൽ كَانَ (അവൻ ആയിരുന്നു) അല്ലെങ്കിൽ كُنْتُ (ഞാൻ ആയിരുന്നു) ചേർത്താൽ അത് ഭൂതകാല അവസ്ഥയാകും!',
      corePatternAr: 'كَانَ الْجَوُّ جَمِيلًا | كُنْتُ فِي الْعَمَلِ',
      translit: 'Kāna al-jawwu jamīlan | Kuntu fī al-‘amal',
      meaningMl: 'ഞാൻ ... ആയിരുന്നു = كُنْتُ',
      examples: [
        {'ar': 'كُنْتُ مَشْغُولًا', 'tr': 'Kuntu mashghūlan', 'ml': 'ഞാൻ തിരക്കിലായിരുന്നു'},
        {'ar': 'كَانَ الاجْتِمَاعُ مُفِيدًا', 'tr': 'Kāna al-ijtimā‘u mufīdan', 'ml': 'മീറ്റിംഗ് ഉപകാരപ്രദമായിരുന്നു'},
      ],
      quickQuizQuestionMl: '"ഞാൻ തിരക്കിലായിരുന്നു" എന്ന് പറയാൻ:',
      quickQuizOptions: ['أَنَا مَشْغُول', 'كُنْتُ مَشْغُولًا', 'سَأَكُونُ مَشْغُولًا', 'لَا مَشْغُول'],
      quickQuizCorrectIndex: 1,
    ),
    const ArabicSecretCodeEntry(
      day: 26,
      cefr: 'B1',
      titleEn: 'Connectors (لِأَنَّ / لَكِنَّ / إِذَا)',
      titleMl: 'സംസാരം ഒഴുക്കുള്ളതാക്കുന്ന 3 കണക്ടറുകൾ',
      secretTitleAr: 'رَوَابِطُ الْجُمَلِ',
      memoryHookMl:
          'لِأَنَّ = കാരണം (because), لَكِنَّ = പക്ഷെ (but), إِذَا = എങ്കിൽ (if). ഇവ ഉപയോഗിച്ചാൽ വലിയ വാചകങ്ങൾ അനായാസം പറയാം!',
      corePatternAr: 'لِأَنَّ (Because) • لَكِنَّ (But) • إِذَا (If)',
      translit: 'Li’anna • Lākinna • Idhā',
      meaningMl: 'കാരണം • പക്ഷെ • എങ്കിൽ',
      examples: [
        {'ar': 'لَمْ أَذْهَبْ لِأَنَّنِي مَرِيضٌ', 'tr': 'Lam adhhab li’annanī marīḍ', 'ml': 'ഞാൻ പോയില്ല, കാരണം എനിക്ക് സുഖമില്ലായിരുന്നു'},
        {'ar': 'إِذَا تَمَكَّنْتَ، اِتَّصِلْ بِي', 'tr': 'Idhā tamakkanta, ittaṣil bī', 'ml': 'സാധിക്കുമെങ്കിൽ എന്നെ വിളിക്കൂ'},
      ],
      quickQuizQuestionMl: '"കാരണം" (Because) എന്നതിന്റെ അറബി വാക്ക് ഏത്?',
      quickQuizOptions: ['لَكِنَّ', 'لِأَنَّ', 'إِذَا', 'مَتَى'],
      quickQuizCorrectIndex: 1,
    ),
    const ArabicSecretCodeEntry(
      day: 27,
      cefr: 'B2',
      titleEn: 'Active Participle (فَاعِل) Spoken Shortcut',
      titleMl: 'ഗൾഫുകാരുടെ ഫേവറിറ്റ് "ഫാഇൽ" (فَاعِل) ഷോർട്ട്കട്ട്',
      secretTitleAr: 'اسْمُ الْفَاعِلِ فِي الْمُحَادَثَةِ',
      memoryHookMl:
          'അറബി സംസാരത്തിൽ പ്രവൃത്തി ഇപ്പോൾ ചെയ്യുന്നയാളെ കാണിക്കാൻ فَاعِل (രണ്ടാമത്തെ അക്ഷരം "ാ") ഉപയോഗിക്കുന്നു: ذَاهِب (പോകുന്നവൻ), فَاهِم (മനസ്സിലാക്കുന്നവൻ), قَادِم (വരുന്നവൻ)!',
      corePatternAr: 'ذَهَبَ → ذَاهِب | فَهِمَ → فَاهِم | عَرَفَ → عَارِف',
      translit: 'Dhāhib (going) • Fāhim (understanding) • ‘Ārif (knowing)',
      meaningMl: 'വലിയ ക്രിയയ്ക്ക് പകരം എളുപ്പത്തിൽ സംസാരിക്കാം',
      examples: [
        {'ar': 'أَنَا فَاهِم كُلَّ شَيْءٍ', 'tr': 'Anā fāhim kull shay’', 'ml': 'എനിക്ക് എല്ലാം മനസ്സിലാകുന്നുണ്ട്'},
        {'ar': 'أَنَا ذَاهِبٌ إِلَى دُبَيّ', 'tr': 'Anā dhāhib ilā Dubayy', 'ml': 'ഞാൻ ദുബായിലേക്ക് പോവുകയാണ്'},
      ],
      quickQuizQuestionMl: '"എനിക്ക് മനസ്സിലാകുന്നുണ്ട്" എന്നതിന് فَاعِل രൂപം ഏത്?',
      quickQuizOptions: ['أَنَا فَاهِم', 'أَنَا مَفْهُوم', 'أَنَا فَعَلْتُ', 'أَنَا فَهْم'],
      quickQuizCorrectIndex: 0,
    ),
  ];

  static ArabicSecretCodeEntry getForDay(int day) {
    final d = day.clamp(1, 90);
    if (d <= 21) {
      return _days1To21[d - 1];
    }
    final tpl = _masterTemplates22To90[(d - 22) % _masterTemplates22To90.length];
    final cefr = d <= 45 ? 'A2' : (d <= 70 ? 'B1' : 'B2');
    return ArabicSecretCodeEntry(
      day: d,
      cefr: cefr,
      titleEn: 'Day $d: ${tpl.titleEn}',
      titleMl: 'ദിവസം $d: ${tpl.titleMl}',
      secretTitleAr: tpl.secretTitleAr,
      memoryHookMl: tpl.memoryHookMl,
      corePatternAr: tpl.corePatternAr,
      translit: tpl.translit,
      meaningMl: tpl.meaningMl,
      examples: tpl.examples,
      quickQuizQuestionMl: tpl.quickQuizQuestionMl,
      quickQuizOptions: tpl.quickQuizOptions,
      quickQuizCorrectIndex: tpl.quickQuizCorrectIndex,
    );
  }
}

class ArabicSecretCodeFullScreenPage extends StatefulWidget {
  final int day;
  const ArabicSecretCodeFullScreenPage({super.key, required this.day});

  @override
  State<ArabicSecretCodeFullScreenPage> createState() =>
      _ArabicSecretCodeFullScreenPageState();
}

class _ArabicSecretCodeFullScreenPageState
    extends State<ArabicSecretCodeFullScreenPage> {
  final FlutterTts _tts = FlutterTts();
  int? _selectedOption;

  @override
  void initState() {
    super.initState();
    _initTts();
  }

  Future<void> _initTts() async {
    try {
      await _tts.setLanguage('ar-SA');
      await _tts.setSpeechRate(0.45);
      await _tts.setPitch(1.0);
    } catch (_) {}
  }

  Future<void> _speak(String text) async {
    HapticFeedback.selectionClick();
    try {
      await _tts.stop();
      await _tts.setLanguage('ar-SA');
      await _tts.speak(text);
    } catch (_) {}
  }

  @override
  void dispose() {
    _tts.stop();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final code = Arabic90DaySecretCodes.getForDay(widget.day);
    const emerald = Color(0xFF10B981);
    const gold = Color(0xFFFFCE00);

    return Scaffold(
      backgroundColor: const Color(0xFF07110E),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0B1C16),
        foregroundColor: Colors.white,
        elevation: 0,
        title: Text(
          '🇸🇦 Secret Code • Day ${code.day} (${code.cefr})',
          style: GoogleFonts.outfit(
            fontWeight: FontWeight.w800,
            fontSize: 16,
          ),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF0D2E22), Color(0xFF091B15)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: emerald.withValues(alpha: 0.45)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: gold.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(color: gold.withValues(alpha: 0.5)),
                      ),
                      child: Text(
                        'DAY ${code.day} • ${code.cefr}',
                        style: GoogleFonts.outfit(
                          color: gold,
                          fontWeight: FontWeight.w900,
                          fontSize: 11,
                        ),
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () => _speak(code.corePatternAr),
                      icon: const Icon(Icons.volume_up_rounded,
                          color: emerald),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Directionality(
                  textDirection: TextDirection.rtl,
                  child: Text(
                    code.secretTitleAr,
                    style: GoogleFonts.notoSansArabic(
                      color: gold,
                      fontWeight: FontWeight.w800,
                      fontSize: 20,
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  code.titleEn,
                  style: GoogleFonts.outfit(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 17,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  code.titleMl,
                  style: GoogleFonts.notoSansMalayalam(
                    color: Colors.white70,
                    fontSize: 13.5,
                  ),
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.35),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: Colors.white12),
                  ),
                  child: Column(
                    children: [
                      Directionality(
                        textDirection: TextDirection.rtl,
                        child: Text(
                          code.corePatternAr,
                          textAlign: TextAlign.center,
                          style: GoogleFonts.notoSansArabic(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 18,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        code.translit,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.outfit(
                          color: emerald,
                          fontWeight: FontWeight.w700,
                          fontSize: 12.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        code.meaningMl,
                        textAlign: TextAlign.center,
                        style: GoogleFonts.notoSansMalayalam(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF0E1D18),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: Colors.white12),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '🧠 Memory Hook (മലയാളത്തിൽ എളുപ്പവഴി)',
                  style: GoogleFonts.outfit(
                    color: gold,
                    fontWeight: FontWeight.w800,
                    fontSize: 13.5,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  code.memoryHookMl,
                  style: GoogleFonts.notoSansMalayalam(
                    color: Colors.white,
                    fontSize: 13.5,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            '🔊 Examples (ടാപ്പ് ചെയ്ത് കേൾക്കുക)',
            style: GoogleFonts.outfit(
              color: Colors.white,
              fontWeight: FontWeight.w800,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          ...code.examples.map((ex) => Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: InkWell(
                  onTap: () => _speak(ex['ar'] ?? ''),
                  borderRadius: BorderRadius.circular(14),
                  child: Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0F211B),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: emerald.withValues(alpha: 0.3)),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.volume_up_rounded,
                            color: emerald, size: 22),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Directionality(
                                textDirection: TextDirection.rtl,
                                child: Text(
                                  ex['ar'] ?? '',
                                  style: GoogleFonts.notoSansArabic(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 17,
                                  ),
                                ),
                              ),
                              Text(
                                ex['tr'] ?? '',
                                style: GoogleFonts.outfit(
                                  color: emerald,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              Text(
                                ex['ml'] ?? '',
                                style: GoogleFonts.notoSansMalayalam(
                                  color: Colors.white70,
                                  fontSize: 12.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              )),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFF0E1D18),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: gold.withValues(alpha: 0.35)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '⚡ Quick Check',
                  style: GoogleFonts.outfit(
                    color: gold,
                    fontWeight: FontWeight.w900,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  code.quickQuizQuestionMl,
                  style: GoogleFonts.notoSansMalayalam(
                    color: Colors.white,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 10),
                ...List.generate(code.quickQuizOptions.length, (i) {
                  final selected = _selectedOption == i;
                  final isCorrect = i == code.quickQuizCorrectIndex;
                  Color border = Colors.white12;
                  Color bg = Colors.white.withValues(alpha: 0.04);
                  if (_selectedOption != null) {
                    if (isCorrect) {
                      border = emerald;
                      bg = emerald.withValues(alpha: 0.18);
                    } else if (selected) {
                      border = Colors.redAccent;
                      bg = Colors.redAccent.withValues(alpha: 0.16);
                    }
                  }
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: InkWell(
                      onTap: () {
                        HapticFeedback.selectionClick();
                        setState(() => _selectedOption = i);
                      },
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                            horizontal: 14, vertical: 11),
                        decoration: BoxDecoration(
                          color: bg,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: border),
                        ),
                        child: Text(
                          code.quickQuizOptions[i],
                          style: GoogleFonts.outfit(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
