import 'package:flutter/material.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/games/sentence_builder_flame_game.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/games/pocket_essential_spelling_game_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/curriculum_data/pocket_90day_useful_phrases_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_21day_secret_keys_vault.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/spoken/pocket_90day_spoken_simulator_data.dart';

/// 🌙 Arabic Day 1 Curriculum Adapter for Exact English Day 1 UIs
/// Primary display & word/letter banks use authentic Arabic script,
/// with phonetic Aranglish + Native translations shown as helper subtitles.
class ArabicDay1EnglishUiData {
  /// 1️⃣ Sentence Builder Rounds (Arabic Word Bank Tiles)
  static const List<SentenceChallengeRound> day1SentenceRounds = [
    SentenceChallengeRound(
      id: 101,
      sentence: 'أَنَا بِخَيْر',
      translationMl: 'Ana bikhair — ഞാൻ സുഖമായിരിക്കുന്നു',
      translationHi: 'Ana bikhair — मैं ठीक हूँ',
      translationTa: 'Ana bikhair — நான் நலமாக இருக்கிறேன்',
      hint: 'Ana bikhair — I am fine',
      tiles: [
        SentenceTileData(
            id: 'a1_1', word: 'أَنَا', colorType: SentenceTileColor.magenta),
        SentenceTileData(
            id: 'a1_2', word: 'بِخَيْر', colorType: SentenceTileColor.green),
      ],
    ),
    SentenceChallengeRound(
      id: 102,
      sentence: 'كَيْفَ حَالُكَ؟',
      translationMl: 'Kayfa haluk? — നിങ്ങൾക്ക് എങ്ങനെയുണ്ട്?',
      translationHi: 'Kayfa haluk? — आप कैसे हैं?',
      translationTa: 'Kayfa haluk? — நீங்கள் எப்படி இருக்கிறீர்கள்?',
      hint: 'Kayfa haluk? — How are you?',
      tiles: [
        SentenceTileData(
            id: 'a2_1', word: 'كَيْفَ', colorType: SentenceTileColor.cyan),
        SentenceTileData(
            id: 'a2_2', word: 'حَالُكَ؟', colorType: SentenceTileColor.magenta),
      ],
    ),
    SentenceChallengeRound(
      id: 103,
      sentence: 'اِسْمِي عَلِي',
      translationMl: 'Ismi Ali — എന്റെ പേര് അലി എന്നാണ്',
      translationHi: 'Ismi Ali — मेरा नाम अली है',
      translationTa: 'Ismi Ali — என் பெயர் அலி',
      hint: 'Ismi Ali — My name is Ali',
      tiles: [
        SentenceTileData(
            id: 'a3_1', word: 'اِسْمِي', colorType: SentenceTileColor.green),
        SentenceTileData(
            id: 'a3_2', word: 'عَلِي', colorType: SentenceTileColor.cyan),
      ],
    ),
    SentenceChallengeRound(
      id: 104,
      sentence: 'مِنْ أَيْنَ أَنْتَ؟',
      translationMl: 'Min ayna anta? — നിങ്ങൾ എവിടെ നിന്നാണ് വരുന്നത്?',
      translationHi: 'Min ayna anta? — आप कहाँ से हैं?',
      translationTa: 'Min ayna anta? — நீங்கள் எங்கிருந்து வருகிறீர்கள்?',
      hint: 'Min ayna anta? — Where are you from?',
      tiles: [
        SentenceTileData(
            id: 'a4_1', word: 'مِنْ', colorType: SentenceTileColor.cyan),
        SentenceTileData(
            id: 'a4_2', word: 'أَيْنَ', colorType: SentenceTileColor.magenta),
        SentenceTileData(
            id: 'a4_3', word: 'أَنْتَ؟', colorType: SentenceTileColor.green),
      ],
    ),
    SentenceChallengeRound(
      id: 105,
      sentence: 'أَنَا مِنْ كِيرَالَا',
      translationMl: 'Ana min Kerala — ഞാൻ കേരളത്തിൽ നിന്നാണ്',
      translationHi: 'Ana min Kerala — मैं केरल से हूँ',
      translationTa: 'Ana min Kerala — நான் கேரளாவிலிருந்து வருகிறேன்',
      hint: 'Ana min Kerala — I am from Kerala',
      tiles: [
        SentenceTileData(
            id: 'a5_1', word: 'أَنَا', colorType: SentenceTileColor.magenta),
        SentenceTileData(
            id: 'a5_2', word: 'مِنْ', colorType: SentenceTileColor.cyan),
        SentenceTileData(
            id: 'a5_3', word: 'كِيرَالَا', colorType: SentenceTileColor.green),
      ],
    ),
    SentenceChallengeRound(
      id: 106,
      sentence: 'شُكْرًا جَزِيلًا',
      translationMl: 'Shukran jazeelan — വളരെയധികം നന്ദി',
      translationHi: 'Shukran jazeelan — बहुत बहुत धन्यवाद',
      translationTa: 'Shukran jazeelan — மிக்க நன்றி',
      hint: 'Shukran jazeelan — Thank you very much',
      tiles: [
        SentenceTileData(
            id: 'a6_1', word: 'شُكْرًا', colorType: SentenceTileColor.green),
        SentenceTileData(
            id: 'a6_2', word: 'جَزِيلًا', colorType: SentenceTileColor.cyan),
      ],
    ),
  ];

  /// 2️⃣ Essential Spelling Master Words (Pure Arabic Script + Phonetic Subtitle)
  /// Clean un-vowelized base letters so Arabic letter tiles join naturally!
  static const List<EssentialWordModel> day1SpellingWords = [
    EssentialWordModel(
      word: 'سلام',
      phonetic: 'salam  •  /sa-laam/',
      color: Color(0xFF10B981),
      meaningMl: 'സമാധാനം / ഹലോ',
      hindiMeaning: 'शांति / नमस्ते',
      tamilMeaning: 'அமைதி / வணக்கம்',
      teluguMeaning: 'శాంతి / హలో',
      kannadaMeaning: 'ಶಾಂತಿ / ನಮಸ್ಕಾರ',
      exampleSentence: 'As-salamu alaykum!',
    ),
    EssentialWordModel(
      word: 'شكرا',
      phonetic: 'shukran  •  /shuk-ran/',
      color: Color(0xFF38BDF8),
      meaningMl: 'നന്ദി (Thank you)',
      hindiMeaning: 'धन्यवाद',
      tamilMeaning: 'நன்றி',
      teluguMeaning: 'ధన్యవాదాలు',
      kannadaMeaning: 'ಧನ್ಯವಾದ',
      exampleSentence: 'Shukran, my friend.',
    ),
    EssentialWordModel(
      word: 'أنا',
      phonetic: 'ana  •  /a-na/',
      color: Color(0xFFA855F7),
      meaningMl: 'ഞാൻ (I)',
      hindiMeaning: 'मैं',
      tamilMeaning: 'நான்',
      teluguMeaning: 'నేను',
      kannadaMeaning: 'ನಾನು',
      exampleSentence: 'Ana bikhair (I am fine).',
    ),
    EssentialWordModel(
      word: 'أنت',
      phonetic: 'anta  •  /an-ta/',
      color: Color(0xFFF59E0B),
      meaningMl: 'നീ / നിങ്ങൾ (You)',
      hindiMeaning: 'तुम / आप',
      tamilMeaning: 'நீ / நீங்கள்',
      teluguMeaning: 'నువ్వు / మీరు',
      kannadaMeaning: 'ನೀನು / ನೀವು',
      exampleSentence: 'Min ayna anta?',
    ),
    EssentialWordModel(
      word: 'نعم',
      phonetic: 'naaam  •  /na-am/',
      color: Color(0xFF10B981),
      meaningMl: 'അതെ (Yes)',
      hindiMeaning: 'हाँ',
      tamilMeaning: 'ஆம்',
      teluguMeaning: 'అవును',
      kannadaMeaning: 'ಹೌದು',
      exampleSentence: 'Naaam, ana fahim.',
    ),
    EssentialWordModel(
      word: 'خير',
      phonetic: 'khair  •  /khair/',
      color: Color(0xFFEF4444),
      meaningMl: 'നന്മ / സുഖം (Good)',
      hindiMeaning: 'अच्छा',
      tamilMeaning: 'நல்லது',
      teluguMeaning: 'మంచిది',
      kannadaMeaning: 'ಒಳ್ಳೆಯದು',
      exampleSentence: 'Sabah al-khair (Good morning).',
    ),
    EssentialWordModel(
      word: 'بيت',
      phonetic: 'bayt  •  /bayt/',
      color: Color(0xFF06B6D4),
      meaningMl: 'വീട് (House)',
      hindiMeaning: 'घर',
      tamilMeaning: 'வீடு',
      teluguMeaning: 'ఇల్లు',
      kannadaMeaning: 'ಮನೆ',
      exampleSentence: 'Hatha bayti (This is my house).',
    ),
    EssentialWordModel(
      word: 'ماء',
      phonetic: 'maa  •  /maa/',
      color: Color(0xFF3B82F6),
      meaningMl: 'വെള്ളം (Water)',
      hindiMeaning: 'पानी',
      tamilMeaning: 'தண்ணீர்',
      teluguMeaning: 'నీరు',
      kannadaMeaning: 'ನೀರು',
      exampleSentence: 'Ureedu maa min fadlak.',
    ),
  ];

  /// 3️⃣ Vocabulary Car Drive Checkpoints (Arabic Script + Phonetic Helper)
  static const List<Map<String, dynamic>> day1VocabCheckpoints = [
    {
      'word': 'سَلَام',
      'meaningEn': 'Salam — Peace / Hello',
      'meaningMl': 'സലാം — സമാധാനം / ഹലോ',
      'meaningNative': 'Salam — സലാം (ഹലോ)',
      'emoji': '👋',
      'sentence': 'السَّلَامُ عَلَيْكُمْ (As-salamu alaykum)',
      'sentenceMl': 'നിങ്ങൾക്ക് സമാധാനം ഉണ്ടാകട്ടെ',
    },
    {
      'word': 'شُكْرًا',
      'meaningEn': 'Shukran — Thank you',
      'meaningMl': 'ശുക്‌റൻ — നന്ദി',
      'meaningNative': 'Shukran — നന്ദി',
      'emoji': '🙏',
      'sentence': 'شُكْرًا جَزِيلًا (Shukran jazeelan)',
      'sentenceMl': 'വളരെയധികം നന്ദി',
    },
    {
      'word': 'عَفْوًا',
      'meaningEn': 'Afwan — Welcome / Excuse me',
      'meaningMl': 'അഫ്‌വൻ — സ്വാഗതം / ക്ഷമിക്കണം',
      'meaningNative': 'Afwan — ക്ഷമിക്കണം',
      'emoji': '😊',
      'sentence': 'عَفْوًا، لَا مُشْكِلَة (Afwan, la mushkila)',
      'sentenceMl': 'സാരമില്ല, പ്രശ്നമില്ല',
    },
    {
      'word': 'أَنَا',
      'meaningEn': 'Ana — I / Me',
      'meaningMl': 'അന — ഞാൻ',
      'meaningNative': 'Ana — ഞാൻ',
      'emoji': '🙋',
      'sentence': 'أَنَا بِخَيْر (Ana bikhair)',
      'sentenceMl': 'ഞാൻ സുഖമായിരിക്കുന്നു',
    },
    {
      'word': 'أَنْتَ',
      'meaningEn': 'Anta — You (m)',
      'meaningMl': 'അന്ത — നീ / നിങ്ങൾ',
      'meaningNative': 'Anta — നിങ്ങൾ',
      'emoji': '👉',
      'sentence': 'كَيْفَ أَنْتَ؟ (Kayfa anta?)',
      'sentenceMl': 'നിനക്ക് എങ്ങനെയുണ്ട്?',
    },
    {
      'word': 'نَعَمْ',
      'meaningEn': 'Naaam — Yes',
      'meaningMl': 'നഅം — അതെ',
      'meaningNative': 'Naaam — അതെ',
      'emoji': '✅',
      'sentence': 'نَعَمْ، شُكْرًا (Naaam, shukran)',
      'sentenceMl': 'അതെ, നന്ദി',
    },
    {
      'word': 'لَا',
      'meaningEn': 'Laa — No',
      'meaningMl': 'ലാ — ഇല്ല / അല്ല',
      'meaningNative': 'Laa — ഇല്ല',
      'emoji': '❌',
      'sentence': 'لَا، شُكْرًا (Laa, shukran)',
      'sentenceMl': 'ഇല്ല, നന്ദി',
    },
    {
      'word': 'كَيْفَ',
      'meaningEn': 'Kayfa — How',
      'meaningMl': 'കൈഫ — എങ്ങനെ',
      'meaningNative': 'Kayfa — എങ്ങനെ',
      'emoji': '❓',
      'sentence': 'كَيْفَ حَالُكَ؟ (Kayfa haluk?)',
      'sentenceMl': 'എങ്ങനെയുണ്ട്?',
    },
    {
      'word': 'بِخَيْر',
      'meaningEn': 'Bikhair — Fine / Well',
      'meaningMl': 'ബിഖൈർ — സുഖം',
      'meaningNative': 'Bikhair — സുഖം',
      'emoji': '🌟',
      'sentence': 'أَنَا بِخَيْر (Ana bikhair)',
      'sentenceMl': 'ഞാൻ സുഖമാണ്',
    },
    {
      'word': 'صَبَاح',
      'meaningEn': 'Sabah — Morning',
      'meaningMl': 'സബാഹ് — രാവിലെ',
      'meaningNative': 'Sabah — രാവിലെ',
      'emoji': '🌅',
      'sentence': 'صَبَاحُ الخَيْر (Sabah al-khair)',
      'sentenceMl': 'സുപ്രഭാതം',
    },
    {
      'word': 'مَسَاء',
      'meaningEn': 'Masa — Evening',
      'meaningMl': 'മസാഅ് — വൈകുന്നേരം',
      'meaningNative': 'Masa — വൈകുന്നേരം',
      'emoji': '🌆',
      'sentence': 'مَسَاءُ الخَيْر (Masa al-khair)',
      'sentenceMl': 'ശുഭസായാഹ്നം',
    },
    {
      'word': 'مَاء',
      'meaningEn': 'Maa — Water',
      'meaningMl': 'മാഅ് — വെള്ളം',
      'meaningNative': 'Maa — വെള്ളം',
      'emoji': '💧',
      'sentence': 'أَعْطِنِي مَاء (Aatini maa)',
      'sentenceMl': 'എനിക്ക് വെള്ളം തരൂ',
    },
    {
      'word': 'بَيْت',
      'meaningEn': 'Bayt — House / Home',
      'meaningMl': 'ബൈത് — വീട്',
      'meaningNative': 'Bayt — വീട്',
      'emoji': '🏠',
      'sentence': 'بَيْتِي كَبِير (Bayti kabeer)',
      'sentenceMl': 'എന്റെ വീട് വലുതാണ്',
    },
    {
      'word': 'كِتَاب',
      'meaningEn': 'Kitab — Book',
      'meaningMl': 'കിതാബ് — പുസ്തകം',
      'meaningNative': 'Kitab — പുസ്തകം',
      'emoji': '📖',
      'sentence': 'هَذَا كِتَاب جَمِيل (Hatha kitab jameel)',
      'sentenceMl': 'ഇത് നല്ലൊരു പുസ്തകമാണ്',
    },
    {
      'word': 'صَدِيق',
      'meaningEn': 'Sadeeq — Friend',
      'meaningMl': 'സദീഖ് — സുഹൃത്ത്',
      'meaningNative': 'Sadeeq — സുഹൃത്ത്',
      'emoji': '🤝',
      'sentence': 'أَنْتَ صَدِيقِي (Anta sadeeqi)',
      'sentenceMl': 'നീ എന്റെ സുഹൃത്താണ്',
    },
    {
      'word': 'جَمِيل',
      'meaningEn': 'Jameel — Beautiful',
      'meaningMl': 'ജമീൽ — മനോഹരം',
      'meaningNative': 'Jameel — മനോഹരം',
      'emoji': '✨',
      'sentence': 'اليَوْمُ جَمِيل (Al-yawm jameel)',
      'sentenceMl': 'ഇന്ന് മനോഹരമായ ദിവസമാണ്',
    },
  ];

  /// 4️⃣ Useful Arabic Phrases (Arabic Word Tiles)
  static const DayUsefulPhrases day1UsefulPhrases = DayUsefulPhrases(
    day: 1,
    anchorTheme: 'Arabic Question Starters (مَنْ / كَيْفَ)',
    anchorWord: 'كَيْفَ',
    emoji: '💬',
    descriptionEn: 'Master essential daily Arabic question & greeting starters!',
    descriptionMl: 'ദിവസവും ഉപയോഗിക്കുന്ന പ്രധാന അറബി ചോദ്യങ്ങളും ആശംസകളും പഠിക്കാം!',
    phrases: [
      UsefulPhraseItem(
        phraseEn: 'كَيْفَ حَالُكَ يَا صَدِيقِي؟',
        meaningMl: 'Kayfa haluk ya sadeeqi? — സുഹൃത്തേ, നിങ്ങൾക്ക് എങ്ങനെയുണ്ട്?',
        meaningTa: 'Kayfa haluk ya sadeeqi? — நண்பரே, எப்படி இருக்கிறீர்கள்?',
        meaningHi: 'Kayfa haluk ya sadeeqi? — मेरे दोस्त, आप कैसे हैं?',
        meaningKn: 'Kayfa haluk ya sadeeqi? — ಗೆಳೆಯ, ಹೇಗಿದ್ದೀಯಾ?',
        anchorWord: 'كَيْفَ',
        tip: 'كَيْفَ (Kayfa) = How — start any greeting with it!',
      ),
      UsefulPhraseItem(
        phraseEn: 'مَنْ هُوَ هَذَا الرَّجُلُ؟',
        meaningMl: 'Man huwa hatha al-rajul? — ഈ മനുഷ്യൻ ആരാണ്?',
        meaningTa: 'Man huwa hatha al-rajul? — இந்த மனிதர் யார்?',
        meaningHi: 'Man huwa hatha al-rajul? — यह आदमी कौन है?',
        meaningKn: 'Man huwa hatha al-rajul? — ಈ ವ್ಯಕ್ತಿ ಯಾರು?',
        anchorWord: 'مَنْ',
        tip: 'مَنْ (Man) = Who — used to ask about any person!',
      ),
      UsefulPhraseItem(
        phraseEn: 'مِنْ أَيْنَ أَنْتَ قَادِم؟',
        meaningMl: 'Min ayna anta qadim? — നിങ്ങൾ എവിടെ നിന്നാണ് വരുന്നത്?',
        meaningTa: 'Min ayna anta qadim? — நீங்கள் எங்கிருந்து வருகிறீர்கள்?',
        meaningHi: 'Min ayna anta qadim? — आप कहाँ से आ रहे हैं?',
        meaningKn: 'Min ayna anta qadim? — ನೀವು ಎಲ್ಲಿಂದ ಬರುತ್ತಿದ್ದೀರಿ?',
        anchorWord: 'مِنْ',
        tip: 'مِنْ أَيْنَ (Min ayna) = From where.',
      ),
      UsefulPhraseItem(
        phraseEn: 'أَنَا بِخَيْر الحَمْدُ لِلّٰه',
        meaningMl: 'Ana bikhair alhamdulillah — ഞാൻ സുഖമായിരിക്കുന്നു',
        meaningTa: 'Ana bikhair alhamdulillah — நான் நலமாக இருக்கிறேன்',
        meaningHi: 'Ana bikhair alhamdulillah — मैं बिल्कुल ठीक हूँ',
        meaningKn: 'Ana bikhair alhamdulillah — ನಾನು ಚೆನ್ನಾಗಿದ್ದೇನೆ',
        anchorWord: 'أَنَا',
        tip: 'Reply with أَنَا بِخَيْر (Ana bikhair) when asked Kayfa haluk!',
      ),
    ],
  );

  /// 5️⃣ Arabic Day 1 Secret Code
  static const SecretKeyMnemonic day1SecretKey = SecretKeyMnemonic(
    day: 1,
    code: 'أَنَا • أَنْتَ • كَيْفَ',
    topic: 'Arabic Pronouns & Daily Greeting Engine',
    breakdown:
        'أَنَا (Ana - I) • أَنْتَ/أَنْتِ (Anta/Anti - You) • كَيْفَ (Kayfa - How)',
    exampleEn: 'أَنَا بِخَيْر! كَيْفَ حَالُكَ؟  (Ana bikhair! Kayfa haluk?)',
    tipMl: 'അന ബിഖൈർ! കൈഫ ഹാലുക്? — ഞാൻ സുഖമാണ്! നിങ്ങൾക്ക് എങ്ങനെയുണ്ട്?',
    color: Color(0xFF10B981),
  );

  static const List<({String q, List<String> opts, int ans})> day1SecretDrills = [
    (q: '1. What does "أَنَا" (Ana) mean in Arabic?', opts: ['I / Me', 'You', 'He', 'They'], ans: 0),
    (q: '2. How do you ask "How are you?" in Arabic?', opts: ['كَيْفَ حَالُكَ؟ (Kayfa haluk?)', 'شُكْرًا (Shukran)', 'أَنَا بِخَيْر (Ana bikhair)', 'بَيْت (Bayt)'], ans: 0),
    (q: '3. What is the Arabic word for "Who"?', opts: ['مَنْ (Man)', 'مَاء (Maa)', 'نَعَمْ (Naaam)', 'لَا (Laa)'], ans: 0),
    (q: '4. "___ بِخَيْر" means "I am fine".', opts: ['أَنَا (Ana)', 'أَنْتَ (Anta)', 'مَنْ (Man)', 'كَيْفَ (Kayfa)'], ans: 0),
    (q: '5. How do you say "Thank you" in Arabic?', opts: ['شُكْرًا (Shukran)', 'عَفْوًا (Afwan)', 'سَلَام (Salam)', 'صَبَاح (Sabah)'], ans: 0),
    (q: '6. "مِنْ ___ أَنْتَ؟" asks "Where are you from?"', opts: ['أَيْنَ (ayna)', 'كَيْفَ (kayfa)', 'مَنْ (man)', 'سَلَام (salam)'], ans: 0),
    (q: '7. Which word means "Yes" in Arabic?', opts: ['نَعَمْ (Naaam)', 'لَا (Laa)', 'بِخَيْر (Bikhair)', 'كِتَاب (Kitab)'], ans: 0),
    (q: '8. "صَبَاحُ ___" means "Good morning".', opts: ['الخَيْر (al-khair)', 'مَاء (maa)', 'بَيْت (bayt)', 'أَنَا (ana)'], ans: 0),
    (q: '9. What does "أَنْتَ" (Anta) mean?', opts: ['You (masculine)', 'I / Me', 'Water', 'Book'], ans: 0),
    (q: '10. Which Secret Code unlocks Day 1 Greetings?', opts: ['أَنَا • أَنْتَ • كَيْفَ', 'H.S.I', 'D.O.E', 'P.S.C'], ans: 0),
  ];

  /// 6️⃣ Spoken Arabic Practice Simulator Plan (Step 5)
  static const DaySpokenSimulatorPlan day1SpokenPlan = DaySpokenSimulatorPlan(
    day: 1,
    topicTitle: 'Spoken Arabic — Day 1 Greetings & Intro',
    topicTitleMl: 'സ്പോക്കൺ അറബിക് — ദിവസം 1 പരിചയപ്പെടൽ',
    scenarioContext: 'Practice real daily Spoken Arabic greetings with CyberCat!',
    exchanges: [
      SpokenDialogueExchange(
        stepIndex: 1,
        avatarPrompt: 'السَّلَامُ عَلَيْكُمْ! (As-salamu alaykum)',
        avatarPromptMl: 'നിങ്ങൾക്ക് സമാധാനം ഉണ്ടാകട്ടെ! (ഹലോ)',
        responseOptions: [
          'وَعَلَيْكُمُ السَّلَام (Wa alaykum as-salam)',
          'شُكْرًا (Shukran)',
          'لَا (Laa)',
        ],
        bestResponseIndex: 0,
        speechTip: 'Reply "Wa alaykum as-salam" when someone greets you with Salam.',
      ),
      SpokenDialogueExchange(
        stepIndex: 2,
        avatarPrompt: 'كَيْفَ حَالُكَ؟ (Kayfa haluk?)',
        avatarPromptMl: 'നിങ്ങൾക്ക് എങ്ങനെയുണ്ട്?',
        responseOptions: [
          'أَنَا بِخَيْر، الحَمْدُ لِلّٰه (Ana bikhair, Alhamdulillah)',
          'بَيْتِي كَبِير (Bayti kabeer)',
          'صَبَاحُ الخَيْر (Sabah al-khair)',
        ],
        bestResponseIndex: 0,
        speechTip: 'Say "Ana bikhair" = I am fine!',
      ),
      SpokenDialogueExchange(
        stepIndex: 3,
        avatarPrompt: 'مَا اسْمُكَ؟ (Ma ismuk?)',
        avatarPromptMl: 'നിങ്ങളുടെ പേരെന്താണ്?',
        responseOptions: [
          'اِسْمِي عَلِي (Ismi Ali)',
          'نَعَمْ (Naaam)',
          'عَفْوًا (Afwan)',
        ],
        bestResponseIndex: 0,
        speechTip: 'Use "Ismi ..." (اِسْمِي) to say "My name is ...".',
      ),
      SpokenDialogueExchange(
        stepIndex: 4,
        avatarPrompt: 'مِنْ أَيْنَ أَنْتَ؟ (Min ayna anta?)',
        avatarPromptMl: 'നിങ്ങൾ എവിടെ നിന്നാണ് വരുന്നത്?',
        responseOptions: [
          'أَنَا مِنْ كِيرَالَا (Ana min Kerala)',
          'شُكْرًا جَزِيلًا (Shukran jazeelan)',
          'مَسَاءُ الخَيْر (Masa al-khair)',
        ],
        bestResponseIndex: 0,
        speechTip: '"Ana min ..." (أَنَا مِنْ) means "I am from ...".',
      ),
      SpokenDialogueExchange(
        stepIndex: 5,
        avatarPrompt: 'تَشَرَّفْنَا! (Tasharrafna — Nice to meet you!)',
        avatarPromptMl: 'കണ്ടതിൽ സന്തോഷം!',
        responseOptions: [
          'شُكْرًا، وَأَنَا أَيْضًا (Shukran, wa ana aydan)',
          'مَاء (Maa)',
          'لَا مُشْكِلَة (La mushkila)',
        ],
        bestResponseIndex: 0,
        speechTip: '"Shukran, wa ana aydan" = Thank you, me too!',
      ),
    ],
  );

  /// 7️⃣ Arabic Reading Hall Passages (Step 7 — English Reading Room UI)
  static const List<Map<String, dynamic>> day1ReadingPassages = [
    {
      'part': 1,
      'title': 'فِي الصَّبَاحِ الجَمِيل (A Beautiful Morning) 🌅',
      'bannerEmoji': '🌅 🏡 ☕',
      'paragraphEn':
          'السَّلَامُ عَلَيْكُمْ! هَذَا صَبَاحٌ جَمِيلٌ. أَنَا فِي بَيْتِي مَعَ أُسْرَتِي.\n'
              '(As-salamu alaykum! Hatha sabah jameel. Ana fi bayti ma\'a usrati.)\n'
              'മലയാളം: നിങ്ങൾക്ക് സമാധാനം! ഇത് മനോഹരമായ പ്രഭാതമാണ്. ഞാൻ എന്റെ വീട്ടിൽ കുടുംബത്തോടൊപ്പമാണ്.',
      'readAloudTarget': 'As-salamu alaykum! Hatha sabah jameel.',
    },
    {
      'part': 2,
      'title': 'صَدِيقِي عَلِي (My Friend Ali) 🤝',
      'bannerEmoji': '🤝 📚 💬',
      'paragraphEn':
          'هَذَا صَدِيقِي عَلِي. هُوَ طَالِبٌ ذَكِيٌّ. نَحْنُ نَقْرَأُ الكِتَابَ مَعًا.\n'
              '(Hatha sadeeqi Ali. Huwa talib thaki. Nahnu naqra al-kitab ma\'an.)\n'
              'മലയാളം: ഇത് എന്റെ സുഹൃത്ത് അലിയാണ്. അവൻ മിടുക്കനായ വിദ്യാർത്ഥിയാണ്. ഞങ്ങൾ ഒരുമിച്ച് പുസ്തകം വായിക്കുന്നു.',
      'readAloudTarget': 'Hatha sadeeqi Ali. Nahnu naqra al-kitab.',
    },
    {
      'part': 3,
      'title': 'شُكْرًا لِلّٰه (Gratitude & Joy) 🌟',
      'bannerEmoji': '🌟 💧 🙏',
      'paragraphEn':
          'أَنَا بِخَيْرٍ وَالحَمْدُ لِلّٰهِ. شُكْرًا جَزِيلًا يَا صَدِيقِي! إِلَى اللِّقَاءِ!\n'
              '(Ana bikhair walhamdulillah. Shukran jazeelan ya sadeeqi! Ila al-liqa!)\n'
              'മലയാളം: ഞാൻ സുഖമായിരിക്കുന്നു, അൽഹംദുലില്ലാഹ്. വളരെയധികം നന്ദി സുഹൃത്തേ! വീണ്ടും കാണാം!',
      'readAloudTarget': 'Ana bikhair walhamdulillah. Shukran jazeelan!',
    },
  ];
}
