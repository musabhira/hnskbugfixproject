import 'package:flutter/material.dart';
import 'package:pocket_mates_app/custom_code/widgets/arabic_90day/curriculum_data/arabic_day_ui_bundle.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/games/sentence_builder_flame_game.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/games/pocket_essential_spelling_game_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/curriculum_data/pocket_90day_useful_phrases_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_21day_secret_keys_vault.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/spoken/pocket_90day_spoken_simulator_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/curriculum_data/pocket_90day_verb_timeline_data.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_chat_reply_builder_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_negative_sentence_builder_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_mini_speech_practice_page.dart';
import 'package:pocket_mates_app/custom_code/widgets/learning_60day/pocket_fortress_defense_service.dart';

/// 🌙 Arabic Days 86–90 Curriculum Bundles (Sovereign Mastery & Graduation)
class ArabicDays86To90EnglishUiData {
  static ArabicDayUiBundle? forDay(int day) {
    switch (day) {
      case 86:
        return day86;
      case 87:
        return day87;
      case 88:
        return day88;
      case 89:
        return day89;
      case 90:
        return day90;
      default:
        return null;
    }
  }

  // ===========================================================================
  // DAY 86: FLUENCY MARATHON: TRAVEL, WORK & DAILY LIFE (ماراثون الطلاقة ١)
  // ===========================================================================
  static const ArabicDayUiBundle day86 = ArabicDayUiBundle(
    day: 86,
    step1Title: 'Fluency Marathon 1 Spelling',
    step3Title: 'Travel, Work & Daily Vocab',
    step11Title: 'Day 86 Secret Key: Seamless Transitions',
    step13Title: 'Narrative & Schedule Grammar',
    spellingWords: [
      EssentialWordModel(
        word: 'طلاقة',
        phonetic: 'talaqah  •  /ta-laa-qah/',
        color: Color(0xFF10B981),
        meaningMl: 'ഒഴുക്ക് / വാക്ചാതുര്യം (Fluency)',
        hindiMeaning: 'प्रवाह / धाराप्रवाह बोलना',
        tamilMeaning: 'சரளமாகப் பேசுதல்',
        teluguMeaning: 'ధారాళంగా మాట్లాడటం',
        kannadaMeaning: 'ನಿರರ್ಗಳತೆ',
        exampleSentence:
            'Yatahaddathu al-arabiyya bitalaqah (He speaks Arabic fluently).',
      ),
      EssentialWordModel(
        word: 'إقامة',
        phonetic: 'iqamah  •  /i-qaa-mah/',
        color: Color(0xFF38BDF8),
        meaningMl: 'താമസം / റെസിഡൻസി (Residence / Stay)',
        hindiMeaning: 'निवास / ठहराव',
        tamilMeaning: 'தங்குமிடம் / வசிப்பிடம்',
        teluguMeaning: 'నివాసం / బస',
        kannadaMeaning: 'ವಾಸಸ್ಥಳ / ತಂಗುವಿಕೆ',
        exampleSentence:
            'Jaddadtu tasreeh al-iqamah al-yawm (I renewed the residence permit today).',
      ),
      EssentialWordModel(
        word: 'جدول',
        phonetic: 'jadwal  •  /jad-wal/',
        color: Color(0xFFA855F7),
        meaningMl: 'പട്ടിക / സമയക്രമം (Schedule / Timetable)',
        hindiMeaning: 'समय-सारणी / अनुसूची',
        tamilMeaning: 'அட்டவணை',
        teluguMeaning: 'పట్టిక / షెడ్యూల్',
        kannadaMeaning: 'ವೇಳಾಪಟ್ಟಿ',
        exampleSentence:
            'Jadwali al-yawmi muzdahim jiddan (My daily schedule is very busy).',
      ),
      EssentialWordModel(
        word: 'تأشيرة',
        phonetic: "ta'sheerah  •  /taʔ-shee-rah/",
        color: Color(0xFFF59E0B),
        meaningMl: 'വിസ (Visa)',
        hindiMeaning: 'वीज़ा',
        tamilMeaning: 'விசா / நுழைவு இசைவு',
        teluguMeaning: 'వీసా',
        kannadaMeaning: 'ವೀಸಾ',
        exampleSentence:
            "Hasaltu ala ta'sheerat al-amal (I obtained the work visa).",
      ),
      EssentialWordModel(
        word: 'مواصلات',
        phonetic: 'muwasalat  •  /mu-waa-sa-laat/',
        color: Color(0xFFEC4899),
        meaningMl: 'ഗതാഗതം (Transportation)',
        hindiMeaning: 'परिवहन / यातायात',
        tamilMeaning: 'போக்குவரத்து',
        teluguMeaning: 'రవాణా',
        kannadaMeaning: 'ಸಾರಿಗೆ',
        exampleSentence:
            'Al-muwasalat al-ammah munaddamah huna (Public transport is organized here).',
      ),
      EssentialWordModel(
        word: 'تكلفة',
        phonetic: 'taklifah  •  /tak-li-fah/',
        color: Color(0xFF06B6D4),
        meaningMl: 'ചെലവ് (Cost / Expense)',
        hindiMeaning: 'लागत / खर्च',
        tamilMeaning: 'செலவு',
        teluguMeaning: 'ఖర్చు / వ్యయం',
        kannadaMeaning: 'ವೆಚ್ಚ',
        exampleSentence:
            'Taklifat al-maeeshah mutawassitah (The cost of living is moderate).',
      ),
      EssentialWordModel(
        word: 'التزام',
        phonetic: 'iltizam  •  /il-ti-zaam/',
        color: Color(0xFF6366F1),
        meaningMl: 'പ്രതിബദ്ധത / കൃത്യനിഷ്ഠ (Commitment)',
        hindiMeaning: 'प्रतिबद्धता / जिम्मेदारी',
        tamilMeaning: 'அர்ப்பணிப்பு / உறுதிப்பாடு',
        teluguMeaning: 'నిబద్ధత',
        kannadaMeaning: 'ಬದ್ಧತೆ',
        exampleSentence:
            'Al-iltizam bil-mawaeed muhimm (Commitment to appointments is important).',
      ),
      EssentialWordModel(
        word: 'ترتيب',
        phonetic: 'tarteeb  •  /tar-teeb/',
        color: Color(0xFF14B8A6),
        meaningMl: 'ക്രമീകരണം (Arrangement / Order)',
        hindiMeaning: 'व्यवस्था / क्रम',
        tamilMeaning: 'ஏற்பாடு / ஒழுங்கு',
        teluguMeaning: 'ఏర్పాటు / క్రమం',
        kannadaMeaning: 'ವ್ಯವಸ್ಥೆ / ಕ್ರಮ',
        exampleSentence:
            'Qumnah bitarteeb kulli shay qabla al-safar (We arranged everything before travel).',
      ),
      EssentialWordModel(
        word: 'معاملة',
        phonetic: 'muamalah  •  /mu-aa-ma-lah/',
        color: Color(0xFFF97316),
        meaningMl: 'ഇടപാട് / നടപടിക്രമം (Transaction / Paperwork)',
        hindiMeaning: 'लेन-देन / कागज़ी कार्रवाई',
        tamilMeaning: 'பரிவர்த்தனை / நடைமுறை',
        teluguMeaning: 'లావాదేవీ / ప్రక్రియ',
        kannadaMeaning: 'ವ್ಯವಹಾರ / ಪ್ರಕ್ರಿಯೆ',
        exampleSentence:
            'Anhaytu al-muamalah al-hukumiyyah bisurah (I finished the government paperwork quickly).',
      ),
      EssentialWordModel(
        word: 'روتين',
        phonetic: 'roteen  •  /roo-teen/',
        color: Color(0xFF8B5CF6),
        meaningMl: 'ദിനചര്യ (Routine)',
        hindiMeaning: 'दिनचर्या',
        tamilMeaning: 'தினசரி வழக்கம்',
        teluguMeaning: 'దినచర్య',
        kannadaMeaning: 'ದಿನಚರಿ',
        exampleSentence:
            'Ughayyiru roteeni fi al-utlah (I change my routine on the weekend).',
      ),
    ],
    sentenceRounds: [
      SentenceChallengeRound(
        id: 8601,
        sentence: 'أُنَظِّمُ جَدْوَلِي اليَوْمِيَّ قَبْلَ الذَّهَابِ إِلَى العَمَلِ',
        translationMl:
            'Unaddhimu jadwali al-yawmi qabla al-dhahab ila al-amal — ജോലിക്ക് പോകുന്നതിന് മുമ്പ് ഞാൻ എന്റെ ദൈനംദിന ഷെഡ്യൂൾ ക്രമീകരിക്കുന്നു',
        translationHi:
            'Unaddhimu jadwali al-yawmi qabla al-dhahab ila al-amal — काम पर जाने से पहले मैं अपना दैनिक शेड्यूल व्यवस्थित करता हूँ',
        translationTa:
            'Unaddhimu jadwali al-yawmi qabla al-dhahab ila al-amal — வேலைக்குச் செல்வதற்கு முன் என் தினசரி அட்டவணையை ஒழுங்குபடுத்துகிறேன்',
        hint:
            'Unaddhimu jadwali al-yawmi qabla al-dhahab ila al-amal — I organize my daily schedule before going to work',
        tiles: [
          SentenceTileData(
              id: 'd86_1_1',
              word: 'أُنَظِّمُ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd86_1_2',
              word: 'جَدْوَلِي اليَوْمِيَّ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd86_1_3',
              word: 'قَبْلَ الذَّهَابِ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd86_1_4',
              word: 'إِلَى العَمَلِ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 8602,
        sentence: 'حَجَزْتُ تَذْكِرَةَ السَّفَرِ وَجَهَّزْتُ التَّأْشِيرَةَ',
        translationMl:
            "Hajaztu tadhkirat al-safar wa jahhaztu al-ta'sheerah — ഞാൻ യാത്രാ ടിക്കറ്റ് ബുക്ക് ചെയ്യുകയും വിസ തയ്യാറാക്കുകയും ചെയ്തു",
        translationHi:
            "Hajaztu tadhkirat al-safar wa jahhaztu al-ta'sheerah — मैंने यात्रा का टिकट बुक किया और वीज़ा तैयार किया",
        translationTa:
            "Hajaztu tadhkirat al-safar wa jahhaztu al-ta'sheerah — நான் பயண டிக்கெட்டை முன்பதிவு செய்து விசாவைத் தயார் செய்தேன்",
        hint:
            "Hajaztu tadhkirat al-safar wa jahhaztu al-ta'sheerah — I booked the travel ticket and prepared the visa",
        tiles: [
          SentenceTileData(
              id: 'd86_2_1',
              word: 'حَجَزْتُ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd86_2_2',
              word: 'تَذْكِرَةَ السَّفَرِ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd86_2_3',
              word: 'وَجَهَّزْتُ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd86_2_4',
              word: 'التَّأْشِيرَةَ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 8603,
        sentence: 'أَفْضَلُ وَسِيلَةٍ لِلْمُوَاصَلَاتِ هِيَ القِطَارُ السَّرِيعُ',
        translationMl:
            'Afdalu waseelatin lil-muwasalat hiya al-qitar al-saree — ഗതാഗതത്തിന് ഏറ്റവും നല്ല മാർഗ്ഗം അതിവേഗ ട്രെയിനാണ്',
        translationHi:
            'Afdalu waseelatin lil-muwasalat hiya al-qitar al-saree — परिवहन का सबसे अच्छा साधन तेज़ ट्रेन है',
        translationTa:
            'Afdalu waseelatin lil-muwasalat hiya al-qitar al-saree — போக்குவரத்திற்குச் சிறந்த வழி அதிவேக ரயில் ஆகும்',
        hint:
            'Afdalu waseelatin lil-muwasalat hiya al-qitar al-saree — The best means of transport is the express train',
        tiles: [
          SentenceTileData(
              id: 'd86_3_1',
              word: 'أَفْضَلُ وَسِيلَةٍ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd86_3_2',
              word: 'لِلْمُوَاصَلَاتِ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd86_3_3',
              word: 'هِيَ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd86_3_4',
              word: 'القِطَارُ السَّرِيعُ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 8604,
        sentence: 'أَنْهَيْتُ جَمِيعَ المُعَامَلَاتِ فِي وَقْتٍ قِيَاسِيٍّ',
        translationMl:
            'Anhaytu jami al-muamalat fi waqt qiyasi — റെക്കോർഡ് സമയത്തിനുള്ളിൽ ഞാൻ എല്ലാ ഇടപാടുകളും പൂർത്തിയാക്കി',
        translationHi:
            'Anhaytu jami al-muamalat fi waqt qiyasi — मैंने रिकॉर्ड समय में सभी प्रक्रियाएं पूरी कर लीं',
        translationTa:
            'Anhaytu jami al-muamalat fi waqt qiyasi — சாதனை நேரத்தில் அனைத்து நடைமுறைகளையும் முடித்துவிட்டேன்',
        hint:
            'Anhaytu jami al-muamalat fi waqt qiyasi — I completed all transactions in record time',
        tiles: [
          SentenceTileData(
              id: 'd86_4_1',
              word: 'أَنْهَيْتُ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd86_4_2',
              word: 'جَمِيعَ المُعَامَلَاتِ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd86_4_3',
              word: 'فِي وَقْتٍ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd86_4_4',
              word: 'قِيَاسِيٍّ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 8605,
        sentence: 'الِالْتِزَامُ بِالمَوَاعِيدِ يَعْكِسُ احْتِرَافِيَّةَ العَمَلِ',
        translationMl:
            'Al-iltizam bil-mawaeed ya\'kisu ihtirafiyyat al-amal — സമയനിഷ്ഠ ജോലിയിലെ പ്രൊഫഷണലിസം പ്രതിഫലിപ്പിക്കുന്നു',
        translationHi:
            'Al-iltizam bil-mawaeed ya\'kisu ihtirafiyyat al-amal — समय की पाबंदी काम की व्यावसायिकता को दर्शाती है',
        translationTa:
            'Al-iltizam bil-mawaeed ya\'kisu ihtirafiyyat al-amal — நேரந்தவறாமை வேலையின் தொழில்முறையைப் பிரதிபலிக்கிறது',
        hint:
            'Al-iltizam bil-mawaeed ya\'kisu ihtirafiyyat al-amal — Commitment to appointments reflects professionalism at work',
        tiles: [
          SentenceTileData(
              id: 'd86_5_1',
              word: 'الِالْتِزَامُ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd86_5_2',
              word: 'بِالمَوَاعِيدِ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd86_5_3',
              word: 'يَعْكِسُ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd86_5_4',
              word: 'احْتِرَافِيَّةَ العَمَلِ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
    ],
    vocabCheckpoints: [
      {
        'word': 'طَلَاقَة',
        'meaningEn': 'Talaqah — Fluency / Eloquence',
        'meaningMl': 'ത്വലാഖ — ഒഴുക്കോടെയുള്ള സംസാരം',
        'meaningNative': 'Talaqah — ഒഴുക്ക്',
        'emoji': '🎙️',
        'sentence': 'يَتَحَدَّثُ بِطَلَاقَةٍ تَامَّة (Yatahaddathu bitalaqah tammah)',
        'sentenceMl': 'അവൻ പൂർണ്ണമായ ഒഴുക്കോടെ സംസാരിക്കുന്നു'
      },
      {
        'word': 'إِقَامَة',
        'meaningEn': 'Iqamah — Residence / Stay',
        'meaningMl': 'ഇഖാമ — താമസം',
        'meaningNative': 'Iqamah — താമസം',
        'emoji': '🪪',
        'sentence': 'إِقَامَتِي سَارِيَةُ المَفْعُول (Iqamati sariyat al-mafool)',
        'sentenceMl': 'എന്റെ ഇഖാമ സാധുവാണ്'
      },
      {
        'word': 'جَدْوَل',
        'meaningEn': 'Jadwal — Schedule / Timetable',
        'meaningMl': 'ജദ്‌വൽ — സമയക്രമം',
        'meaningNative': 'Jadwal — പട്ടിക',
        'emoji': '📅',
        'sentence': 'رَاجَعْتُ جَدْوَلَ الرِّحْلَات (Rajaatu jadwal al-rihlat)',
        'sentenceMl': 'ഞാൻ യാത്രാ പട്ടിക പരിശോധിച്ചു'
      },
      {
        'word': 'تَأْشِيرَة',
        'meaningEn': "Ta'sheerah — Visa",
        'meaningMl': 'തഅ്ശീറ — വിസ',
        'meaningNative': "Ta'sheerah — വിസ",
        'emoji': '🛂',
        'sentence': 'قَدَّمْتُ طَلَبَ التَّأْشِيرَة (Qaddamtu talab al-ta\'sheerah)',
        'sentenceMl': 'ഞാൻ വിസ അപേക്ഷ സമർപ്പിച്ചു'
      },
      {
        'word': 'مُوَاصَلَات',
        'meaningEn': 'Muwasalat — Transportation',
        'meaningMl': 'മുവാസലാത്ത് — ഗതാഗതം',
        'meaningNative': 'Muwasalat — ഗതാഗതം',
        'emoji': '🚆',
        'sentence': 'المُوَاصَلَاتُ سَرِيعَةٌ وَآمِنَة (Al-muwasalat sareeah wa aminah)',
        'sentenceMl': 'ഗതാഗതം വേഗതയേറിയതും സുരക്ഷിതവുമാണ്'
      },
      {
        'word': 'تَكْلِفَة',
        'meaningEn': 'Taklifah — Cost / Expense',
        'meaningMl': 'തക്‌ലിഫ — ചെലവ്',
        'meaningNative': 'Taklifah — ചെലവ്',
        'emoji': '💳',
        'sentence': 'حَسَبْنَا التَّكْلِفَةَ الإِجْمَالِيَّة (Hasabna al-taklifah al-ijmaliyyah)',
        'sentenceMl': 'ഞങ്ങൾ ആകെ ചെലവ് കണക്കാക്കി'
      },
      {
        'word': 'اِلْتِزَام',
        'meaningEn': 'Iltizam — Commitment / Punctuality',
        'meaningMl': 'ഇൽതിസാം — കൃത്യനിഷ്ഠ',
        'meaningNative': 'Iltizam — പ്രതിബദ്ധത',
        'emoji': '⏱️',
        'sentence': 'أَشْكُرُكَ عَلَى التِزَامِكَ (Ashkuruka ala iltizamika)',
        'sentenceMl': 'നിന്റെ കൃത്യനിഷ്ഠയ്ക്ക് നന്ദി'
      },
      {
        'word': 'تَرْتِيب',
        'meaningEn': 'Tarteeb — Arrangement / Order',
        'meaningMl': 'തർത്തീബ് — ക്രമീകരണം',
        'meaningNative': 'Tarteeb — ക്രമീകരണം',
        'emoji': '🗂️',
        'sentence': 'هَذَا تَرْتِيبٌ مُمْتَاز (Hadha tarteeb mumtaz)',
        'sentenceMl': 'ഇത് മികച്ചൊരു ക്രമീകരണമാണ്'
      },
      {
        'word': 'مُعَامَلَة',
        'meaningEn': 'Muamalah — Official procedure / Transaction',
        'meaningMl': 'മുആമല — ഔദ്യോഗിക ഇടപാട്',
        'meaningNative': 'Muamalah — ഇടപാട്',
        'emoji': '📄',
        'sentence': 'المُعَامَلَةُ قَيْدَ الإِجْرَاء (Al-muamalah qayd al-ijraa)',
        'sentenceMl': 'നടപടിക്രമം പുരോഗമിക്കുകയാണ്'
      },
      {
        'word': 'رُوتِين',
        'meaningEn': 'Roteen — Daily routine',
        'meaningMl': 'റൂത്തീൻ — ദിനചര്യ',
        'meaningNative': 'Roteen — ദിനചര്യ',
        'emoji': '🔄',
        'sentence': 'الرُّوتِينُ الصَّبَاحِيُّ نَشِيط (Al-roteen al-sabahi nasheet)',
        'sentenceMl': 'പ്രഭാത ദിനചര്യ ഉന്മേഷദായകമാണ്'
      },
      {
        'word': 'حَجْزٌ مُؤَكَّد',
        'meaningEn': 'Hajz Muakkad — Confirmed booking',
        'meaningMl': 'ഹജ്സ് മുഅക്കദ് — ഉറപ്പിച്ച ബുക്കിംഗ്',
        'meaningNative': 'Hajz Muakkad — ഉറപ്പിച്ച ബുക്കിംഗ്',
        'emoji': '✈️',
        'sentence': 'لَدَيَّ حَجْزٌ مُؤَكَّدٌ لِلْغَد (Ladayya hajz muakkad lil-ghad)',
        'sentenceMl': 'നാളത്തേക്ക് എനിക്ക് ഉറപ്പിച്ച ബുക്കിംഗ് ഉണ്ട്'
      },
      {
        'word': 'وَقْتٌ قِيَاسِيّ',
        'meaningEn': 'Waqt Qiyasi — Record time',
        'meaningMl': 'വഖ്ത് ഖിയാസി — റെക്കോർഡ് സമയം',
        'meaningNative': 'Waqt Qiyasi — റെക്കോർഡ് സമയം',
        'emoji': '⚡',
        'sentence': 'أَنْجَزْنَا المَهَمَّةَ فِي وَقْتٍ قِيَاسِيّ (Anjazna al-mahammah fi waqt qiyasi)',
        'sentenceMl': 'ഞങ്ങൾ ദൗത്യം റെക്കോർഡ് സമയത്തിൽ പൂർത്തിയാക്കി'
      },
    ],
    spokenPlan: DaySpokenSimulatorPlan(
      day: 86,
      topicTitle: 'Spoken Arabic — Day 86 Fluency Marathon: Travel, Work & Daily Life',
      topicTitleMl: 'സ്പോക്കൺ അറബിക് — ദിവസം 86 ഫ്ലുവൻസി മാരത്തൺ: യാത്രയും ജോലിയും ജീവിതവും',
      scenarioContext:
          'Navigate airport check-in, daily work schedules, and government paperwork smoothly in rapid-fire fluent Arabic!',
      exchanges: [
        SpokenDialogueExchange(
          stepIndex: 1,
          avatarPrompt:
              'كَيْفَ تَسْتَعِدُّ لِرِحْلَةِ العَمَلِ غَدًا؟ (Kayfa tastaeiddu lirihlat al-amal ghadan?)',
          avatarPromptMl: 'നാളത്തെ ബിസിനസ്സ് യാത്രയ്ക്കായി നീ എങ്ങനെയാണ് തയ്യാറെടുക്കുന്നത്?',
          responseOptions: [
            'أَكَّدْتُ الحَجْزَ وَجَهَّزْتُ التَّأْشِيرَةَ وَالجَدْوَلَ (Akkadtu al-hajz wa jahhaztu al-ta\'sheerah wal-jadwal)',
            'أُحِبُّ الشَّايَ الأَخْضَرَ كَثِيرًا (Uhibbu al-shay al-akhdar katheeran)',
            'السَّمَاءُ زَرْقَاءُ اليَوْمَ (Al-samaa zarqaa al-yawm)',
          ],
          bestResponseIndex: 0,
          speechTip:
              'Combine multiple actions cleanly using "وَ" (and): أَكَّدْتُ... وَجَهَّزْتُ...',
        ),
        SpokenDialogueExchange(
          stepIndex: 2,
          avatarPrompt:
              'مَا وَسِيلَةُ المُوَاصَلَاتِ الَّتِي تَعْتَمِدُ عَلَيْهَا يَوْمِيًّا؟ (Ma waseelat al-muwasalat allati ta\'tamidu alayha yawmiyyan?)',
          avatarPromptMl: 'ദിവസവും നീ ആശ്രയിക്കുന്ന ഗതാഗത മാർഗ്ഗം ഏതാണ്?',
          responseOptions: [
            'أَسْتَخْدِمُ المِتْرُو لِأَنَّهُ يَوَفِّرُ الوَقْتَ وَالتَّكْلِفَةَ (Astakhdimu al-metro liannahu yuwaffiru al-waqt wal-taklifah)',
            'المَطْعَمُ مَفْتُوحٌ حَتَّى المَسَاءِ (Al-matam maftuh hatta al-masaa)',
            'اِشْتَرَيْتُ حَقِيبَةً سَوْدَاءَ (Ishtaraytu haqeebatan sawdaa)',
          ],
          bestResponseIndex: 0,
          speechTip:
              'Use "لِأَنَّهُ يُوَفِّرُ" (because it saves) to give fluent practical reasons.',
        ),
        SpokenDialogueExchange(
          stepIndex: 3,
          avatarPrompt:
              'هَلْ أَنْهَيْتَ مُعَامَلَةَ تَجْدِيدِ الإِقَامَةِ؟ (Hal anhayta muamalat tajdeed al-iqamah?)',
          avatarPromptMl: 'ഇഖാമ പുതുക്കാനുള്ള നടപടിക്രമങ്ങൾ നീ പൂർത്തിയാക്കിയോ?',
          responseOptions: [
            'نَعَمْ، قَدَّمْتُ الأَوْرَاقَ وَتَمَّ التَّرْتِيبُ بِسُرْعَةٍ (Naam, qaddamtu al-awraq wa tamma al-tarteeb bisurah)',
            'اللَّوْنُ الأَبْيَضُ مُرِيحٌ لِلْعَيْنِ (Al-lawn al-abyad mureeh lil-ayn)',
            'أَنَا نَائِمٌ فِي الغُرْفَةِ (Ana naim fi al-ghurfah)',
          ],
          bestResponseIndex: 0,
          speechTip:
              '"تَمَّ التَّرْتِيبُ" (the arrangement was completed) is natural formal-spoken Arabic.',
        ),
        SpokenDialogueExchange(
          stepIndex: 4,
          avatarPrompt:
              'كَيْفَ تَتَعَامَلُ مَعَ ضَغْطِ الجَدْوَلِ اليَوْمِيِّ؟ (Kayfa tataamalu maa daght al-jadwal al-yawmi?)',
          avatarPromptMl: 'ദൈനംദിന ഷെഡ്യൂളിന്റെ സമ്മർദ്ദം നീ എങ്ങനെയാണ് കൈകാര്യം ചെയ്യുന്നത്?',
          responseOptions: [
            'أُرَتِّبُ الأَوْلَوِيَّاتِ وَأَلْتَزِمُ بِالمَوَاعِيدِ المَحْدَّدَةِ (Urattibu al-awlawiyyat wa altazimu bil-mawaeed al-muhaddadah)',
            'القَلَمُ عَلَى الطَّاوِلَةِ (Al-qalam ala al-tawilah)',
            'أَلْعَبُ كُرَةَ السَّلَّةِ أَحْيَانًا (Alabu kurat al-sallah ahyanan)',
          ],
          bestResponseIndex: 0,
          speechTip:
              '"أُرَتِّبُ الأَوْلَوِيَّاتِ" = I prioritize / arrange priorities.',
        ),
        SpokenDialogueExchange(
          stepIndex: 5,
          avatarPrompt:
              'مَا تَكْلِفَةُ الإِقَامَةِ فِي المَدِينَةِ تَقْرِيبًا؟ (Ma taklifat al-iqamah fi al-madinah taqreeban?)',
          avatarPromptMl: 'നഗരത്തിലെ താമസച്ചെലവ് ഏകദേശം എത്രയാണ്?',
          responseOptions: [
            'التَّكْلِفَةُ مُعْتَدِلَةٌ إِذَا نَظَّمْنَا المِيزَانِيَّةَ جَيِّدًا (Al-taklifah mu\'tadilah idha nadhdamna al-mizaniyyah jayyidan)',
            'المَطَارُ يَقَعُ شَمَالَ المَدِينَةِ (Al-matar yaqau shamal al-madinah)',
            'أَخِي يَعْمَلُ مُهَنْدِسًا (Akhi ya\'malu muhandisan)',
          ],
          bestResponseIndex: 0,
          speechTip:
              'Conditional fluency: "إِذَا نَظَّمْنَا..." (if we organize...).',
        ),
        SpokenDialogueExchange(
          stepIndex: 6,
          avatarPrompt:
              'هَلْ تَشْعُرُ بِالتَّحَسُّنِ فِي طَلَاقَتِكَ العَرَبِيَّةِ؟ (Hal tashuru bil-tahassun fi talaqatika al-arabiyyah?)',
          avatarPromptMl: 'നിന്റെ അറബിക് സംസാര ഒഴുക്കിൽ പുരോഗതി തോന്നുന്നുണ്ടോ?',
          responseOptions: [
            'بِالتَّأْكِيدِ، أَصْبَحْتُ أَتَحَدَّثُ بِثِقَةٍ فِي العَمَلِ وَالسَّفَرِ (Bil-ta\'keed, asbahtu atahaddathu bithiqah fi al-amal wal-safar)',
            'نَسِيتُ مِفْتَاحَ السَّيَّارَةِ (Nasitu miftah al-sayyarah)',
            'اليَوْمُ الثُّلَاثَاءُ (Al-yawm al-thulathaa)',
          ],
          bestResponseIndex: 0,
          speechTip:
              '"أَصْبَحْتُ أَتَحَدَّثُ بِثِقَةٍ" = I have come to speak with confidence.',
        ),
      ],
    ),
    usefulPhrases: DayUsefulPhrases(
      day: 86,
      anchorTheme: 'Daily & Travel Fluency Anchors (مِنَ الأَفْضَلِ / قَيْدَ الإِجْرَاء / بِطَلَاقَة)',
      anchorWord: 'طَلَاقَة',
      emoji: '✈️',
      descriptionEn:
          'Connect travel, office routines, and official errands seamlessly at native speed!',
      descriptionMl:
          'യാത്ര, ജോലി, ഔദ്യോഗിക കാര്യങ്ങൾ എന്നിവ സ്വാഭാവികമായി അറബിയിൽ ബന്ധിപ്പിച്ച് സംസാരിക്കാം!',
      phrases: [
        UsefulPhraseItem(
          phraseEn: 'مِنَ الأَفْضَلِ أَنْ نُؤَكِّدَ الحَجْزَ مُبَكِّرًا',
          meaningMl:
              'Min al-afdal an nuakkida al-hajz mubakkiran — ബുക്കിംഗ് നേരത്തെ ഉറപ്പാക്കുന്നതാണ് നല്ലത്',
          meaningTa:
              'Min al-afdal an nuakkida al-hajz mubakkiran — முன்பதிவை முன்கூட்டியே உறுதிப்படுத்துவது நல்லது',
          meaningHi:
              'Min al-afdal an nuakkida al-hajz mubakkiran — बुकिंग पहले से कन्फर्म करना बेहतर है',
          meaningKn:
              'Min al-afdal an nuakkida al-hajz mubakkiran — ಬುಕಿಂಗ್ ಅನ್ನು ಮುಂಚಿತವಾಗಿ ಖಚಿತಪಡಿಸುವುದು ಉತ್ತಮ',
          anchorWord: 'مِنَ الأَفْضَلِ',
          tip: 'مِنَ الأَفْضَلِ أَنْ... = It is better to...',
        ),
        UsefulPhraseItem(
          phraseEn: 'المُعَامَلَةُ مَا زَالَتْ قَيْدَ الإِجْرَاء',
          meaningMl:
              'Al-muamalah ma zalat qayd al-ijraa — നടപടിക്രമം ഇപ്പോഴും പുരോഗമിക്കുകയാണ്',
          meaningTa:
              'Al-muamalah ma zalat qayd al-ijraa — நடைமுறை இன்னும் செயல்பாட்டில் உள்ளது',
          meaningHi:
              'Al-muamalah ma zalat qayd al-ijraa — प्रक्रिया अभी भी जारी है',
          meaningKn:
              'Al-muamalah ma zalat qayd al-ijraa — ಪ್ರಕ್ರಿಯೆ ಇನ್ನೂ ಪ್ರಗತಿಯಲ್ಲಿದೆ',
          anchorWord: 'قَيْدَ الإِجْرَاء',
          tip: 'قَيْدَ الإِجْرَاء = In progress / Under processing.',
        ),
        UsefulPhraseItem(
          phraseEn: 'أَلْتَزِمُ بِجَدْوَلِي اليَوْمِيِّ دُونَ تَأْخِير',
          meaningMl:
              'Altazimu bijadwali al-yawmi duna ta\'kheer — താമസമില്ലാതെ ഞാൻ എന്റെ ദൈനംദിന ഷെഡ്യൂൾ പാലിക്കുന്നു',
          meaningTa:
              'Altazimu bijadwali al-yawmi duna ta\'kheer — தாமதமின்றி என் தினசரி அட்டவணையைப் பின்பற்றுகிறேன்',
          meaningHi:
              'Altazimu bijadwali al-yawmi duna ta\'kheer — मैं बिना देरी किए अपने दैनिक शेड्यूल का पालन करता हूँ',
          meaningKn:
              'Altazimu bijadwali al-yawmi duna ta\'kheer — ವಿಳಂಬವಿಲ್ಲದೆ ನಾನು ನನ್ನ ದೈನಂದಿನ ವೇಳಾಪಟ್ಟಿಯನ್ನು ಪಾಲಿಸುತ್ತೇನೆ',
          anchorWord: 'دُونَ تَأْخِير',
          tip: 'دُونَ تَأْخِير = Without delay.',
        ),
        UsefulPhraseItem(
          phraseEn: 'كَمْ تَبْلُغُ التَّكْلِفَةُ الإِجْمَالِيَّة؟',
          meaningMl:
              'Kam tablughu al-taklifah al-ijmaliyyah? — ആകെ ചെലവ് എത്ര വരും?',
          meaningTa:
              'Kam tablughu al-taklifah al-ijmaliyyah? — மொத்த செலவு எவ்வளவு ஆகும்?',
          meaningHi:
              'Kam tablughu al-taklifah al-ijmaliyyah? — कुल लागत कितनी होगी?',
          meaningKn:
              'Kam tablughu al-taklifah al-ijmaliyyah? — ಒಟ್ಟು ವೆಚ್ಚ ಎಷ್ಟಾಗುತ್ತದೆ?',
          anchorWord: 'التَّكْلِفَةُ',
          tip: 'كَمْ تَبْلُغُ...؟ = How much does... amount to?',
        ),
        UsefulPhraseItem(
          phraseEn: 'بِفَضْلِ التَّرْتِيبِ الجَيِّدِ سَارَ كُلُّ شَيْءٍ بِسَلَاسَة',
          meaningMl:
              'Bifadl al-tarteeb al-jayyid sara kullu shay bisalasah — നല്ല ക്രമീകരണം കാരണം എല്ലാം സുഗമമായി നടന്നു',
          meaningTa:
              'Bifadl al-tarteeb al-jayyid sara kullu shay bisalasah — நல்ல ஏற்பாட்டின் காரணமாக எல்லாம் சீராக நடந்தது',
          meaningHi:
              'Bifadl al-tarteeb al-jayyid sara kullu shay bisalasah — अच्छी व्यवस्था की वजह से सब कुछ सुचारू रूप से चला',
          meaningKn:
              'Bifadl al-tarteeb al-jayyid sara kullu shay bisalasah — ಉತ್ತಮ ವ್ಯವಸ್ಥೆಯಿಂದಾಗಿ ಎಲ್ಲವೂ ಸುಗಮವಾಗಿ ನಡೆಯಿತು',
          anchorWord: 'بِسَلَاسَة',
          tip: 'بِسَلَاسَة = Smoothly / Effortlessly.',
        ),
        UsefulPhraseItem(
          phraseEn: 'يَتَحَدَّثُ العَرَبِيَّةَ بِطَلَاقَةٍ وَوُضُوح',
          meaningMl:
              'Yatahaddathu al-arabiyyah bitalaqah wa wuduh — അവൻ വ്യക്തതയോടെയും ഒഴുക്കോടെയും അറബി സംസാരിക്കുന്നു',
          meaningTa:
              'Yatahaddathu al-arabiyyah bitalaqah wa wuduh — அவர் அரபியைச் சரளமாகவும் தெளிவாகவும் பேசுகிறார்',
          meaningHi:
              'Yatahaddathu al-arabiyyah bitalaqah wa wuduh — वह अरबी धाराप्रवाह और स्पष्ट रूप से बोलते हैं',
          meaningKn:
              'Yatahaddathu al-arabiyyah bitalaqah wa wuduh — ಅವರು ಅರೇಬಿಕ್ ಅನ್ನು ನಿರರ್ಗಳವಾಗಿ ಮತ್ತು ಸ್ಪಷ್ಟವಾಗಿ ಮಾತನಾಡುತ್ತಾರೆ',
          anchorWord: 'بِطَلَاقَةٍ',
          tip: 'بِطَلَاقَةٍ وَوُضُوح = Fluently and clearly.',
        ),
      ],
    ),
    readingPassages: [
      {
        'part': 1,
        'title': 'يَوْمٌ فِي حَيَاةِ مُحْتَرِف (A Day in a Professional Life) 💼',
        'bannerEmoji': '⏰ 🚆 💼',
        'paragraphEn':
            'يَبْدَأُ رُوتِينِي اليَوْمِيُّ فِي السَّادِسَةِ صَبَاحًا. أُرَاجِعُ جَدْوَلَ المَوَاعِيدِ أَثْنَاءَ اسْتِخْدَامِ المُوَاصَلَاتِ، لِذَلِكَ أَصِلُ إِلَى المَكْتَبِ دُونَ تَأْخِير.\n'
                '(Yabdau roteeni al-yawmi fi al-sadisah sabahan. Urajiu jadwal al-mawaeed athnaa istikhdam al-muwasalat, lidhalika asilu ila al-maktab duna ta\'kheer.)\n'
                'മലയാളം: എന്റെ ദിനചര്യ രാവിലെ ആറ് മണിക്ക് ആരംഭിക്കുന്നു. യാത്ര ചെയ്യുന്നതിനിടയിൽ തന്നെ ഞാൻ സമയക്രമം പരിശോധിക്കുന്നു, അതിനാൽ താമസമില്ലാതെ ഓഫീസിൽ എത്തുന്നു.',
        'readAloudTarget':
            'Yabdau roteeni al-yawmi fi al-sadisah sabahan. Urajiu jadwal al-mawaeed athnaa istikhdam al-muwasalat.',
      },
      {
        'part': 2,
        'title': 'تَجْهِيزُ السَّفَرِ وَالإِقَامَة (Travel & Residency Prep) 🛂',
        'bannerEmoji': '🛂 ✈️ 🗂️',
        'paragraphEn':
            'قَبْلَ أَيِّ رِحْلَةِ عَمَلٍ، أَتَأَكَّدُ مِنْ صَلَاحِيَّةِ التَّأْشِيرَةِ وَتَصْرِيحِ الإِقَامَةِ. التَّرْتِيبُ المُسْبَقُ يَمْنَعُ أَيَّ عَقَبَاتٍ فِي المَطَار.\n'
                '(Qabla ayyi rihlat amal, ataakkadu min salahiyyat al-ta\'sheerah wa tasreeh al-iqamah. Al-tarteeb al-musbaq yamnau ayya aqabat fi al-matar.)\n'
                'മലയാളം: ഏതൊരു ബിസിനസ്സ് യാത്രയ്ക്കും മുമ്പ് വിസയുടെയും ഇഖാമയുടെയും കാലാവധി ഞാൻ ഉറപ്പുവരുത്തുന്നു. മുൻകൂട്ടിയുള്ള ക്രമീകരണം വിമാനത്താവളത്തിലെ തടസ്സങ്ങൾ ഒഴിവാക്കുന്നു.',
        'readAloudTarget':
            'Qabla ayyi rihlat amal, ataakkadu min salahiyyat al-ta\'sheerah wa tasreeh al-iqamah.',
      },
      {
        'part': 3,
        'title': 'إِنْجَازُ المُعَامَلَاتِ بِذَكَاء (Smart Paperwork Handling) 📄',
        'bannerEmoji': '📄 ⚡ ✅',
        'paragraphEn':
            'اليَوْمَ أَصْبَحَتْ مُعْظَمُ المُعَامَلَاتِ رَقْمِيَّةً، مِمَّا قَلَّلَ التَّكْلِفَةَ وَالوَقْتَ. بِلَمْسَةٍ وَاحِدَةٍ يُمْكِنُكَ تَجْدِيدُ الوَثَائِقِ وَمُتَابَعَةُ الطَّلَبِ.\n'
                '(Al-yawm asbahat mu\'dham al-muamalat raqmiyyah, mimma qallala al-taklifah wal-waqt. Bilamsah wahidah yumkinuka tajdeed al-wathaiq wa mutabaat al-talab.)\n'
                'മലയാളം: ഇന്ന് മിക്ക ഇടപാടുകളും ഡിജിറ്റലായി മാറിയിരിക്കുന്നു, ഇത് ചെലവും സമയവും കുറച്ചു. ഒരു ടച്ചിലൂടെ രേഖകൾ പുതുക്കാനും അപേക്ഷ പിന്തുടരാനും കഴിയും.',
        'readAloudTarget':
            'Al-yawm asbahat mu\'dham al-muamalat raqmiyyah, mimma qallala al-taklifah wal-waqt.',
      },
      {
        'part': 4,
        'title': 'الطَّلَاقَةُ فِي المَوَاقِفِ الحَقِيقِيَّة (Real-Life Fluency) 🎙️',
        'bannerEmoji': '🎙️ 🌍 🌟',
        'paragraphEn':
            'الطَّلَاقَةُ لَا تَعْنِي الكَلَامَ بِسُرْعَةٍ فَقَطْ، بَلْ تَعْنِي القُدْرَةَ عَلَى التَّعْبِيرِ عَنْ أَفْكَارِكَ بِوُضُوحٍ فِي السَّفَرِ وَالعَمَلِ وَالحَيَاةِ اليَوْمِيَّةِ.\n'
                '(Al-talaqah la ta\'ni al-kalam bisurah faqat, bal ta\'ni al-qudrah ala al-ta\'beer an afkarika biwuduh fi al-safar wal-amal wal-hayah al-yawmiyyah.)\n'
                'മലയാളം: ഒഴുക്ക് എന്നത് വേഗത്തിൽ സംസാരിക്കൽ മാത്രമല്ല, യാത്രയിലും ജോലിയിലും ദൈനംദിന ജീവിതത്തിലും നിങ്ങളുടെ ആശയങ്ങൾ വ്യക്തമായി പ്രകടിപ്പിക്കാനുള്ള കഴിവാണ്.',
        'readAloudTarget':
            'Al-talaqah ta\'ni al-qudrah ala al-ta\'beer an afkarika biwuduh fi al-safar wal-amal.',
      },
    ],
    verbTimelines: [
      VerbTimelineItem(
        id: 8621,
        baseVerb: 'نَظَّمَ',
        meaningMl: 'ക്രമീകരിക്കുക (To organize — Naddhama)',
        past: 'نَظَّمَ',
        present: 'يُنَظِّمُ',
        future: 'سَيُنَظِّمُ',
        pastSentence: 'نَظَّمَ جَدْوَلَ الرِّحْلَةِ (Naddhama jadwal al-rihlah)',
        presentSentence: 'يُنَظِّمُ أَوْرَاقَهُ كُلَّ صَبَاحٍ (Yunaddhimu awraqahu kulla sabah)',
        futureSentence: 'سَيُنَظِّمُ المَلَفَّاتِ غَدًا (Sayunaddhimu al-malaffat ghadan)',
        rhythmChant: 'نَظَّمَ → يُنَظِّمُ → سَيُنَظِّمُ',
        grammarTrapMl: 'Form II verb (فَعَّلَ → يُفَعِّلُ): doubled middle letter ذّ/ظّ.',
      ),
      VerbTimelineItem(
        id: 8622,
        baseVerb: 'جَدَّدَ',
        meaningMl: 'പുതുക്കുക (To renew — Jaddada)',
        past: 'جَدَّدَ',
        present: 'يُجَدِّدُ',
        future: 'سَيُجَدِّدُ',
        pastSentence: 'جَدَّدَ الإِقَامَةَ أَمْسِ (Jaddada al-iqamah ams)',
        presentSentence: 'يُجَدِّدُ العَقْدَ سَنَوِيًّا (Yujaddidu al-aqd sanawiyyan)',
        futureSentence: 'سَيُجَدِّدُ التَّأْشِيرَةَ قَرِيبًا (Sayujaddidu al-ta\'sheerah qareeban)',
        rhythmChant: 'جَدَّدَ → يُجَدِّدُ → سَيُجَدِّدُ',
        grammarTrapMl: 'Form II verb: يُجَدِّدُ (renews) vs جَدِيد (new).',
      ),
      VerbTimelineItem(
        id: 8623,
        baseVerb: 'اِلْتَزَمَ',
        meaningMl: 'പാലിക്കുക / പ്രതിബദ്ധത കാണിക്കുക (To commit — Iltazama)',
        past: 'اِلْتَزَمَ',
        present: 'يَلْتَزِمُ',
        future: 'سَيَلْتَزِمُ',
        pastSentence: 'اِلْتَزَمَ بِالمَوْعِدِ (Iltazama bil-maw\'id)',
        presentSentence: 'يَلْتَزِمُ بِقَوَانِينِ المُرُورِ (Yaltazimu biqawaneen al-murur)',
        futureSentence: 'سَيَلْتَزِمُ بِالخِطَّةِ (Sayaltazimu bil-khittah)',
        rhythmChant: 'اِلْتَزَمَ → يَلْتَزِمُ → سَيَلْتَزِمُ',
        grammarTrapMl: 'Always followed by preposition بِـ (with/to)!',
      ),
      VerbTimelineItem(
        id: 8624,
        baseVerb: 'وَفَّرَ',
        meaningMl: 'ലാഭിക്കുക / നൽകുക (To save / provide — Waffara)',
        past: 'وَفَّرَ',
        present: 'يُوَفِّرُ',
        future: 'سَيُوَفِّرُ',
        pastSentence: 'وَفَّرَ وَقْتًا كَثِيرًا (Waffara waqtan katheeran)',
        presentSentence: 'يُوَفِّرُ المِتْرُو التَّكْلِفَةَ (Yuwaffiru al-metro al-taklifah)',
        futureSentence: 'سَيُوَفِّرُ المَالَ لِلسَّفَرِ (Sayuwaffiru al-mal lil-safar)',
        rhythmChant: 'وَفَّرَ → يُوَفِّرُ → سَيُوَفِّرُ',
        grammarTrapMl: 'وَفَّرَ means both "saved (time/money)" and "provided".',
      ),
      VerbTimelineItem(
        id: 8625,
        baseVerb: 'أَنْهَى',
        meaningMl: 'പൂർത്തിയാക്കുക (To finish / complete — Anha)',
        past: 'أَنْهَى',
        present: 'يُنْهِي',
        future: 'سَيُنْهِي',
        pastSentence: 'أَنْهَى المُعَامَلَةَ صَبَاحًا (Anha al-muamalah sabahan)',
        presentSentence: 'يُنْهِي عَمَلَهُ فِي الخَامِسَةِ (Yunhi amalahu fi al-khamisah)',
        futureSentence: 'سَيُنْهِي التَّقْرِيرَ اليَوْمَ (Sayunhi al-taqreer al-yawm)',
        rhythmChant: 'أَنْهَى → يُنْهِي → سَيُنْهِي',
        grammarTrapMl: 'Defective Form IV verb: ends in ى in past, ي in present!',
      ),
      VerbTimelineItem(
        id: 8626,
        baseVerb: 'تَأَكَّدَ',
        meaningMl: 'ഉറപ്പുവരുത്തുക (To make sure — Taakkada)',
        past: 'تَأَكَّدَ',
        present: 'يَتَأَكَّدُ',
        future: 'سَيَتَأَكَّدُ',
        pastSentence: 'تَأَكَّدَ مِنَ الحَجْزِ (Taakkada min al-hajz)',
        presentSentence: 'يَتَأَكَّدُ مِنَ التَّفَاصِيلِ (Yataakkadu min al-tafaseel)',
        futureSentence: 'سَيَتَأَكَّدُ قَبْلَ الإِقْلَاعِ (Sayataakkadu qabla al-iqla)',
        rhythmChant: 'تَأَكَّدَ → يَتَأَكَّدُ → سَيَتَأَكَّدُ',
        grammarTrapMl: 'Pair تَأَكَّدَ with مِنْ (from/of) when checking something.',
      ),
    ],
    chatReplyScenarios: [
      ChatReplyScenario(
        id: 8631,
        avatarPrompt:
            'هَلْ جَدْوَلُكَ مَفْتُوحٌ غَدًا صَبَاحًا؟ (Hal jadwaluka maftuh ghadan sabahan?)',
        avatarPromptMl: 'നാളെ രാവിലെ നിന്റെ ഷെഡ്യൂൾ ഫ്രീയാണോ?',
        expectedReply: 'نَعَمْ أَنَا مُتَاحٌ قَبْلَ الظُّهْرِ',
        expectedReplyMl: 'Naam ana mutah qabla al-dhuhr — അതെ, ഉച്ചയ്ക്ക് മുമ്പ് ഞാൻ ലഭ്യമാണ്',
        wordBank: ['نَعَمْ', 'أَنَا', 'مُتَاحٌ', 'قَبْلَ', 'الظُّهْرِ'],
        topicTag: 'Schedule',
      ),
      ChatReplyScenario(
        id: 8632,
        avatarPrompt:
            'مَا وَضْعُ مُعَامَلَةِ التَّأْشِيرَةِ؟ (Ma wad\'u muamalat al-ta\'sheerah?)',
        avatarPromptMl: 'വിസ നടപടിക്രമങ്ങളുടെ അവസ്ഥ എന്താണ്?',
        expectedReply: 'المُعَامَلَةُ مَا زَالَتْ قَيْدَ الإِجْرَاءِ',
        expectedReplyMl:
            'Al-muamalah ma zalat qayd al-ijraa — നടപടിക്രമം ഇപ്പോഴും പുരോഗമിക്കുകയാണ്',
        wordBank: ['المُعَامَلَةُ', 'مَا', 'زَالَتْ', 'قَيْدَ', 'الإِجْرَاءِ'],
        topicTag: 'Paperwork',
      ),
      ChatReplyScenario(
        id: 8633,
        avatarPrompt:
            'كَيْفَ تَصِلُ إِلَى المَطَارِ عَادَةً؟ (Kayfa tasilu ila al-matar adatan?)',
        avatarPromptMl: 'നീ സാധാരണ എങ്ങനെയാണ് വിമാനത്താവളത്തിൽ എത്തുന്നത്?',
        expectedReply: 'أَسْتَخْدِمُ القِطَارَ لِتَوْفِيرِ الوَقْتِ',
        expectedReplyMl:
            'Astakhdimu al-qitar litawfeer al-waqt — സമയം ലാഭിക്കാൻ ഞാൻ ട്രെയിൻ ഉപയോഗിക്കുന്നു',
        wordBank: ['أَسْتَخْدِمُ', 'القِطَارَ', 'لِتَوْفِيرِ', 'الوَقْتِ'],
        topicTag: 'Transit',
      ),
      ChatReplyScenario(
        id: 8634,
        avatarPrompt:
            'هَلْ تَمَّ تَأْكِيدُ الحَجْزِ الفُنْدُقِيِّ؟ (Hal tamma ta\'keed al-hajz al-funduqi?)',
        avatarPromptMl: 'ഹോട്ടൽ ബുക്കിംഗ് കൺഫേം ആയോ?',
        expectedReply: 'نَعَمْ تَأَكَّدْتُ مِنَ الحَجْزِ أَمْسِ',
        expectedReplyMl:
            'Naam taakkadtu min al-hajz ams — അതെ, ഞാൻ ഇന്നലെ ബുക്കിംഗ് ഉറപ്പുവരുത്തി',
        wordBank: ['نَعَمْ', 'تَأَكَّدْتُ', 'مِنَ', 'الحَجْزِ', 'أَمْسِ'],
        topicTag: 'Travel',
      ),
      ChatReplyScenario(
        id: 8635,
        avatarPrompt:
            'كَمْ تَبْلُغُ تَكْلِفَةُ التَّنَقُّلِ الشَّهْرِيَّةُ؟ (Kam tablughu taklifat al-tanaqqul al-shahriyyah?)',
        avatarPromptMl: 'മാസത്തെ യാത്രാ ചെലവ് എത്ര വരും?',
        expectedReply: 'التَّكْلِفَةُ مُعْتَدِلَةٌ بِفَضْلِ المُوَاصَلَاتِ العَامَّةِ',
        expectedReplyMl:
            'Al-taklifah mu\'tadilah bifadl al-muwasalat al-ammah — പൊതുഗതാഗതം കാരണം ചെലവ് മിതമാണ്',
        wordBank: [
          'التَّكْلِفَةُ',
          'مُعْتَدِلَةٌ',
          'بِفَضْلِ',
          'المُوَاصَلَاتِ',
          'العَامَّةِ'
        ],
        topicTag: 'Budget',
      ),
      ChatReplyScenario(
        id: 8636,
        avatarPrompt:
            'مَتَى سَتُنْهِي تَرْتِيبَاتِ السَّفَرِ؟ (Mata satunhi tarteebat al-safar?)',
        avatarPromptMl: 'യാത്രാ ക്രമീകരണങ്ങൾ നീ എപ്പോൾ പൂർത്തിയാക്കും?',
        expectedReply: 'سَأُنْهِي كُلَّ التَّرْتِيبَاتِ هَذَا المَسَاءَ',
        expectedReplyMl:
            'Sa-unhi kulla al-tarteebat hadha al-masaa — ഇന്ന് വൈകുന്നേരം ഞാൻ എല്ലാ ക്രമീകരണങ്ങളും പൂർത്തിയാക്കും',
        wordBank: ['سَأُنْهِي', 'كُلَّ', 'التَّرْتِيبَاتِ', 'هَذَا', 'المَسَاءَ'],
        topicTag: 'Planning',
      ),
    ],
    negativeRounds: [
      NegativeSentenceRound(
        id: 8641,
        positiveSentence: 'أَنْهَيْتُ المُعَامَلَةَ اليَوْمَ (Anhaytu al-muamalah al-yawm)',
        positiveSentenceMl: 'ഞാൻ ഇന്ന് ഇടപാട് പൂർത്തിയാക്കി',
        negativeSentence: 'لَمْ أُنْهِ المُعَامَلَةَ اليَوْمَ',
        negativeSentenceMl:
            'Lam unhi al-muamalah al-yawm — ഞാൻ ഇന്ന് ഇടപാട് പൂർത്തിയാക്കിയില്ല',
        ruleTipEn:
            'With "لَمْ", defective verbs like يُنْهِي drop the final ي → أُنْهِ.',
        ruleTipMl: '"ലമ്" ചേരുമ്പോൾ يُنْهِي എന്നതിലെ അവസാന ي പോകുന്നു (أُنْهِ).',
        wordBank: ['لَمْ', 'أُنْهِ', 'المُعَامَلَةَ', 'اليَوْمَ'],
      ),
      NegativeSentenceRound(
        id: 8642,
        positiveSentence: 'أَسْتَخْدِمُ السَّيَّارَةَ فِي الزِّحَامِ (Astakhdimu al-sayyarah fi al-ziham)',
        positiveSentenceMl: 'തിരക്കിൽ ഞാൻ കാർ ഉപയോഗിക്കുന്നു',
        negativeSentence: 'لَا أَسْتَخْدِمُ السَّيَّارَةَ فِي الزِّحَامِ',
        negativeSentenceMl:
            'Laa astakhdimu al-sayyarah fi al-ziham — തിരക്കിൽ ഞാൻ കാർ ഉപയോഗിക്കാറില്ല',
        ruleTipEn: 'Use "لَا" before present tense verbs for habitual negation.',
        ruleTipMl: 'പതിവ് ശീലങ്ങൾ നിഷേധിക്കാൻ വർത്തമാനകാല ക്രിയയ്ക്ക് മുന്നിൽ "لَا" ചേർക്കുക.',
        wordBank: ['لَا', 'أَسْتَخْدِمُ', 'السَّيَّارَةَ', 'فِي', 'الزِّحَامِ'],
      ),
      NegativeSentenceRound(
        id: 8643,
        positiveSentence: 'سَأُغَيِّرُ جَدْوَلِي غَدًا (Sa-ughayyiru jadwali ghadan)',
        positiveSentenceMl: 'നാളെ ഞാൻ എന്റെ ഷെഡ്യൂൾ മാറ്റും',
        negativeSentence: 'لَنْ أُغَيِّرَ جَدْوَلِي غَدًا',
        negativeSentenceMl:
            'Lan ughayyira jadwali ghadan — നാളെ ഞാൻ എന്റെ ഷെഡ്യൂൾ മാറ്റില്ല',
        ruleTipEn: 'Replace "سَـ" with "لَنْ" + subjunctive (Fatha ending) for future.',
        ruleTipMl: 'ഭാവി നിഷേധിക്കാൻ "لَنْ" ഉപയോഗിച്ച് അവസാനം ഫത്ഹ് നൽകുക.',
        wordBank: ['لَنْ', 'أُغَيِّرَ', 'جَدْوَلِي', 'غَدًا'],
      ),
      NegativeSentenceRound(
        id: 8644,
        positiveSentence: 'التَّأْشِيرَةُ جَاهِزَةٌ الآنَ (Al-ta\'sheerah jahizah al-an)',
        positiveSentenceMl: 'വിസ ഇപ്പോൾ തയ്യാറാണ്',
        negativeSentence: 'لَيْسَتِ التَّأْشِيرَةُ جَاهِزَةً الآنَ',
        negativeSentenceMl:
            "Laysat al-ta'sheerah jahizatan al-an — വിസ ഇപ്പോൾ തയ്യാറല്ല",
        ruleTipEn: 'Use "لَيْسَتْ" for feminine nouns like التَّأْشِيرَةُ.',
        ruleTipMl: 'സ്ത്രീലിംഗ നാമമായ التَّأْشِيرَةُ നിഷേധിക്കാൻ "لَيْسَتْ" ഉപയോഗിക്കുക.',
        wordBank: ['لَيْسَتِ', 'التَّأْشِيرَةُ', 'جَاهِزَةً', 'الآنَ'],
      ),
      NegativeSentenceRound(
        id: 8645,
        positiveSentence: 'تَأَكَّدْتُ مِنَ المَوْعِدِ (Taakkadtu min al-maw\'id)',
        positiveSentenceMl: 'ഞാൻ സമയം ഉറപ്പുവരുത്തി',
        negativeSentence: 'مَا تَأَكَّدْتُ مِنَ المَوْعِدِ',
        negativeSentenceMl:
            "Maa taakkadtu min al-maw'id — ഞാൻ സമയം ഉറപ്പുവരുത്തിയില്ല",
        ruleTipEn: 'Use "مَا" before past tense verbs for direct past negation.',
        ruleTipMl: 'ഭൂതകാല ക്രിയയ്ക്ക് മുന്നിൽ "مَا" ചേർത്ത് നിഷേധിക്കാം.',
        wordBank: ['مَا', 'تَأَكَّدْتُ', 'مِنَ', 'المَوْعِدِ'],
      ),
      NegativeSentenceRound(
        id: 8646,
        positiveSentence: 'الحَجْزُ مُؤَكَّدٌ (Al-hajz muakkad)',
        positiveSentenceMl: 'ബുക്കിംഗ് ഉറപ്പാണ്',
        negativeSentence: 'لَيْسَ الحَجْزُ مُؤَكَّدًا',
        negativeSentenceMl: 'Laysa al-hajz muakkadan — ബുക്കിംഗ് ഉറപ്പല്ല',
        ruleTipEn: 'Use "لَيْسَ" for masculine nominal sentences.',
        ruleTipMl: 'പുല്ലിംഗ നാമവാക്യങ്ങൾക്ക് "لَيْسَ" ഉപയോഗിക്കുക.',
        wordBank: ['لَيْسَ', 'الحَجْزُ', 'مُؤَكَّدًا'],
      ),
    ],
    miniSpeechTopics: [
      MiniSpeechTopic(
        id: 8651,
        title: 'رُوتِينِي الصَّبَاحِيّ (My Morning Routine)',
        emoji: '☀️',
        passageEn:
            'أَسْتَيْقِظُ بَاكِرًا وَأُرَتِّبُ جَدْوَلِي اليَوْمِيَّ، ثُمَّ أَسْتَقِلُّ القِطَارَ إِلَى العَمَلِ دُونَ تَأْخِير.\n'
            '(Astayqidhu bakiran wa urattibu jadwali al-yawmi, thumma astaqillu al-qitar ila al-amal duna ta\'kheer.)',
        passageMl:
            'ഞാൻ നേരത്തെ ഉണർന്ന് എന്റെ ദൈനംദിന ഷെഡ്യൂൾ ക്രമീകരിക്കുന്നു, തുടർന്ന് താമസമില്ലാതെ ട്രെയിനിൽ ജോലിക്ക് പോകുന്നു.',
        speechTipEn: 'Link sequence smoothly with "ثُمَّ" (then) and "دُونَ تَأْخِير" (without delay).',
        speechTipMl: '"ഥുമ്മ" (പിന്നെ), "ദൂന തഅ്ഖീർ" (താമസമില്ലാതെ) എന്നിവ ഒഴുക്കോടെ പറയുക.',
      ),
      MiniSpeechTopic(
        id: 8652,
        title: 'تَخْطِيطُ السَّفَر (Travel Planning)',
        emoji: '✈️',
        passageEn:
            'قَبْلَ السَّفَرِ أَتَأَكَّدُ مِنَ التَّأْشِيرَةِ وَالحَجْزِ الفُنْدُقِيِّ، لِأَنَّ التَّرْتِيبَ المُسْبَقَ يُوَفِّرُ الوَقْتَ.\n'
            '(Qabla al-safar ataakkadu min al-ta\'sheerah wal-hajz al-funduqi, lianna al-tarteeb al-musbaq yuwaffiru al-waqt.)',
        passageMl:
            'യാത്രയ്ക്ക് മുമ്പ് ഞാൻ വിസയും ഹോട്ടൽ ബുക്കിംഗും ഉറപ്പുവരുത്തുന്നു, കാരണം മുൻകൂട്ടിയുള്ള ക്രമീകരണം സമയം ലാഭിക്കുന്നു.',
        speechTipEn: 'Emphasize "التَّرْتِيبَ المُسْبَقَ" (advance arrangement).',
        speechTipMl: '"അൽ-തർത്തീബ് അൽ-മുസ്ബഖ്" വ്യക്തമായി ഉച്ചരിക്കുക.',
      ),
      MiniSpeechTopic(
        id: 8653,
        title: 'إِنْجَازُ المُعَامَلَات (Handling Errands)',
        emoji: '📄',
        passageEn:
            'بِفَضْلِ الخَدَمَاتِ الرَّقْمِيَّةِ، أَنْهَيْتُ تَجْدِيدَ الإِقَامَةِ وَجَمِيعَ المُعَامَلَاتِ فِي وَقْتٍ قِيَاسِيٍّ.\n'
            '(Bifadl al-khadamat al-raqmiyyah, anhaytu tajdeed al-iqamah wa jami al-muamalat fi waqt qiyasi.)',
        passageMl:
            'ഡിജിറ്റൽ സേവനങ്ങൾ കാരണം ഇഖാമ പുതുക്കലും എല്ലാ ഇടപാടുകളും റെക്കോർഡ് സമയത്തിൽ ഞാൻ പൂർത്തിയാക്കി.',
        speechTipEn: 'Start confidently with "بِفَضْلِ..." (Thanks to...).',
        speechTipMl: '"ബിഫദ്ലി..." (കാരണം/അനുഗ്രഹത്താൽ) എന്നത് ആത്മവിശ്വാസത്തോടെ പറയുക.',
      ),
      MiniSpeechTopic(
        id: 8654,
        title: 'إِدَارَةُ التَّكْلِفَة (Managing Living Costs)',
        emoji: '💳',
        passageEn:
            'اسْتِخْدَامُ المُوَاصَلَاتِ العَامَّةِ يُقَلِّلُ التَّكْلِفَةَ اليَوْمِيَّةَ وَيُسَاعِدُ عَلَى الِالْتِزَامِ بِالمِيزَانِيَّةِ.\n'
            '(Istikhdam al-muwasalat al-ammah yuqallilu al-taklifah al-yawmiyyah wa yusaidu ala al-iltizam bil-mizaniyyah.)',
        passageMl:
            'പൊതുഗതാഗതം ഉപയോഗിക്കുന്നത് ദൈനംദിന ചെലവ് കുറയ്ക്കുകയും ബജറ്റ് പാലിക്കാൻ സഹായിക്കുകയും ചെയ്യുന്നു.',
        speechTipEn: 'Keep a steady pace across the two long nouns: المُوَاصَلَاتِ / المِيزَانِيَّةِ.',
        speechTipMl: 'വലിയ വാക്കുകൾക്കിടയിൽ ശ്വാസം എടുത്ത് വ്യക്തമായി ഉച്ചരിക്കുക.',
      ),
      MiniSpeechTopic(
        id: 8655,
        title: 'سِرُّ الطَّلَاقَة (The Secret of Fluency)',
        emoji: '🎙️',
        passageEn:
            'التَّدْرِيبُ اليَوْمِيُّ وَاسْتِخْدَامُ العَرَبِيَّةِ فِي المَوَاقِفِ الحَيَاتِيَّةِ يَصْنَعَانِ الطَّلَاقَةَ الحَقِيقِيَّةَ.\n'
            '(Al-tadreeb al-yawmi wa istikhdam al-arabiyyah fi al-mawaqif al-hayatiyyah yasnaan al-talaqah al-haqeeqiyyah.)',
        passageMl:
            'ദൈനംദിന പരിശീലനവും ജീവിത സാഹചര്യങ്ങളിൽ അറബി ഉപയോഗിക്കുന്നതും യഥാർത്ഥ ഒഴുക്ക് സൃഷ്ടിക്കുന്നു.',
        speechTipEn: 'Notice the dual verb "يَصْنَعَانِ" (both create).',
        speechTipMl: '"യസ്നആനി" (രണ്ടും ചേർന്ന് സൃഷ്ടിക്കുന്നു) എന്ന ദ്വിവചന ക്രിയ ശ്രദ്ധിക്കുക.',
      ),
    ],
    grammarTimelines: [
      VerbTimelineItem(
        id: 8661,
        baseVerb: 'قَبْلَ أَنْ • بَعْدَ أَنْ • أَثْنَاءَ',
        meaningMl: 'Time-Linkers — Before • After • During',
        past: 'بَعْدَ أَنْ',
        present: 'أَثْنَاءَ',
        future: 'قَبْلَ أَنْ',
        pastLabel: 'After (+ verb)',
        presentLabel: 'During (+ noun)',
        futureLabel: 'Before (+ verb)',
        pastSentence: 'بَعْدَ أَنْ أَنْهَيْتُ العَمَلَ (Ba\'da an anhaytu al-amal)',
        presentSentence: 'أَثْنَاءَ الرِّحْلَةِ الصَّبَاحِيَّةِ (Athnaa al-rihlah al-sabahiyyah)',
        futureSentence: 'قَبْلَ أَنْ أُسَافِرَ غَدًا (Qabla an usafira ghadan)',
        rhythmChant: 'قَبْلَ أَنْ → أَثْنَاءَ → بَعْدَ أَنْ',
        grammarTrapMl: 'أَثْنَاءَ is followed by a noun; قَبْلَ أَنْ / بَعْدَ أَنْ take a verb!',
      ),
      VerbTimelineItem(
        id: 8662,
        baseVerb: 'بِفَضْلِ • بِسَبَبِ • لِتَوْفِيرِ',
        meaningMl: 'Fluency Cause & Purpose — Thanks to • Because of • In order to save',
        past: 'بِسَبَبِ',
        present: 'بِفَضْلِ',
        future: 'لِتَوْفِيرِ',
        pastLabel: 'Cause',
        presentLabel: 'Positive Credit',
        futureLabel: 'Purpose',
        pastSentence: 'تَأَخَّرْنَا بِسَبَبِ الزِّحَامِ (Bisabab al-ziham)',
        presentSentence: 'نَجَحْنَا بِفَضْلِ التَّرْتِيبِ (Bifadl al-tarteeb)',
        futureSentence: 'أَسْتَخْدِمُ القِطَارَ لِتَوْفِيرِ الوَقْتِ (Litawfeer al-waqt)',
        rhythmChant: 'بِسَبَبِ → بِفَضْلِ → لِتَوْفِيرِ',
        grammarTrapMl: 'Use بِفَضْلِ for positive outcomes and بِسَبَبِ for neutral/negative causes.',
      ),
      VerbTimelineItem(
        id: 8663,
        baseVerb: 'مَا زَالَ • أَصْبَحَ',
        meaningMl: 'State-of-Affairs Verbs — Still • Has Become',
        past: 'مَا زَالَ',
        present: 'قَيْدَ الإِجْرَاءِ',
        future: 'أَصْبَحَ جَاهِزًا',
        pastLabel: 'Ongoing',
        presentLabel: 'Status',
        futureLabel: 'Completed State',
        pastSentence: 'مَا زَالَ الطَّلَبُ قَيْدَ الدِّرَاسَةِ (Ma zala al-talab qayd al-dirasah)',
        presentSentence: 'المُعَامَلَةُ قَيْدَ الإِجْرَاءِ (Al-muamalah qayd al-ijraa)',
        futureSentence: 'أَصْبَحَ الجَوَازُ جَاهِزًا (Asbaha al-jawaz jahizan)',
        rhythmChant: 'مَا زَالَ (Still) → أَصْبَحَ (Became)',
        grammarTrapMl: 'Both مَا زَالَ and أَصْبَحَ put their predicate in accusative (-an)!',
      ),
      VerbTimelineItem(
        id: 8664,
        baseVerb: 'مِنَ الأَفْضَلِ أَنْ + مُضَارِع',
        meaningMl: 'Advisory Subjunctive — It is better that...',
        past: 'كَانَ مِنَ الأَفْضَلِ',
        present: 'مِنَ الأَفْضَلِ أَنْ',
        future: 'سَيَكُونُ أَفْضَلَ',
        pastLabel: 'Past Advice',
        presentLabel: 'Present Advice',
        futureLabel: 'Future Benefit',
        pastSentence: 'كَانَ مِنَ الأَفْضَلِ أَنْ نَحْجِزَ (An nahjiza)',
        presentSentence: 'مِنَ الأَفْضَلِ أَنْ نُلْتَزِمَ بِالوَقْتِ (An naltazima)',
        futureSentence: 'سَيَكُونُ التَّرْتِيبُ أَفْضَلَ غَدًا (Sayakunu afdal)',
        rhythmChant: 'مِنَ الأَفْضَلِ أَنْ + Verb with Fatha',
        grammarTrapMl: 'Always end the verb after أَنْ with Fatha (نَحْجِزَ / نُلْتَزِمَ).',
      ),
    ],
    secretKey: SecretKeyMnemonic(
      day: 86,
      code: 'قَبْلَ أَنْ (Before) + بِفَضْلِ (Thanks to) + دُونَ تَأْخِير (Without delay)',
      topic: 'The Daily Fluency Flow Engine',
      breakdown:
          'Anchor your sentence in time (قَبْلَ أَنْ / أَثْنَاءَ) → Explain why (بِفَضْلِ / لِتَوْفِيرِ) → Close crisply (دُونَ تَأْخِير)',
      exampleEn:
          'قَبْلَ السَّفَرِ، أَتَأَكَّدُ مِنَ التَّأْشِيرَةِ بِفَضْلِ التَّرْتِيبِ المُسْبَقِ لِأَصِلَ دُونَ تَأْخِير!',
      tipMl:
          'സമയബന്ധി (قَبْلَ أَنْ) + കാരണം (بِفَضْلِ) + ഫലം (دُونَ تَأْخِير) — ഇതാണ് Day 86 ഫ്ലുവൻസി കീ!',
      color: Color(0xFF10B981),
    ),
    secretDrills: [
      (
        q: '1. Which Arabic word means "Fluency"?',
        opts: ['طَلَاقَة (Talaqah)', 'إِقَامَة (Iqamah)', 'تَكْلِفَة (Taklifah)', 'جَدْوَل (Jadwal)'],
        ans: 0
      ),
      (
        q: '2. What does "قَيْدَ الإِجْرَاء" (Qayd al-ijraa) mean?',
        opts: ['Under processing / In progress', 'Cancelled', 'Completed yesterday', 'Too expensive'],
        ans: 0
      ),
      (
        q: '3. Which word means "Visa"?',
        opts: ['تَأْشِيرَة (Ta\'sheerah)', 'مُعَامَلَة (Muamalah)', 'مُوَاصَلَات (Muwasalat)', 'تَرْتِيب (Tarteeb)'],
        ans: 0
      ),
      (
        q: '4. How do you say "Without delay" in Arabic?',
        opts: ['دُونَ تَأْخِير', 'بِفَضْلِ الوَقْت', 'قَيْدَ السَّفَر', 'فِي جَدْوَل'],
        ans: 0
      ),
      (
        q: '5. Which verb means "To renew"?',
        opts: ['جَدَّدَ (Jaddada)', 'وَفَّرَ (Waffara)', 'أَنْهَى (Anha)', 'نَظَّمَ (Naddhama)'],
        ans: 0
      ),
      (
        q: '6. Which preposition follows "اِلْتَزَمَ" (to commit)?',
        opts: ['بِـ (bi)', 'عَنْ (an)', 'فَوْقَ (fawqa)', 'بَيْنَ (bayna)'],
        ans: 0
      ),
      (
        q: '7. What does "بِفَضْلِ" (Bifadl) express?',
        opts: ['Thanks to (positive cause)', 'Despite', 'Without', 'Instead of'],
        ans: 0
      ),
      (
        q: '8. How do you negate "أَنْهَيْتُ" using "لَمْ"?',
        opts: ['لَمْ أُنْهِ', 'لَمْ أَنْهَى', 'لَمْ يُنْهِي', 'لَمْ أُنْهِينَ'],
        ans: 0
      ),
    ],
    houseAttackQuestions: [
      HouseShieldQuestion(
        id: 'ar86_atk_1',
        question: 'Which phrase means "The transaction is still under processing"?',
        options: [
          'المُعَامَلَةُ مَا زَالَتْ قَيْدَ الإِجْرَاءِ',
          'التَّأْشِيرَةُ فِي المَطَارِ',
          'الجَدْوَلُ مُمْتَازٌ جِدًّا',
          'المُوَاصَلَاتُ سَرِيعَةٌ',
        ],
        correctIndex: 0,
        explanation: 'قَيْدَ الإِجْرَاءِ means "in progress / under processing".',
        category: 'phrase',
        trapType: 'phrase_bridge',
        gameFormat: 'chat_reply',
      ),
      HouseShieldQuestion(
        id: 'ar86_atk_2',
        question: 'Choose the correct negative of "سَأُغَيِّرُ جَدْوَلِي":',
        options: [
          'لَنْ أُغَيِّرَ جَدْوَلِي',
          'لَمْ أُغَيِّرَ جَدْوَلِي',
          'مَا سَأُغَيِّرُ جَدْوَلِي',
          'لَيْسَ أُغَيِّرُ جَدْوَلِي',
        ],
        correctIndex: 0,
        explanation: 'Future actions with سَـ are negated using لَنْ + Fatha ending.',
        category: 'grammar',
        trapType: 'grammar_sentry',
        gameFormat: 'negative_builder',
      ),
      HouseShieldQuestion(
        id: 'ar86_atk_3',
        question: 'What is the present tense of "أَنْهَى" (He finished)?',
        options: ['يُنْهِي (Yunhi)', 'يَنْهَى', 'أُنْهِى', 'مُنْتَهٍ'],
        correctIndex: 0,
        explanation: 'Form IV defective verb أَنْهَى conjugates to يُنْهِي in present.',
        category: 'tense',
        trapType: 'tense_fortress',
        gameFormat: 'verb_timeline',
      ),
      HouseShieldQuestion(
        id: 'ar86_atk_4',
        question: 'What does "تَكْلِفَة" (Taklifah) mean?',
        options: ['Cost / Expense', 'Schedule', 'Fluency', 'Visa'],
        correctIndex: 0,
        explanation: 'تَكْلِفَة means cost or expense.',
        category: 'vocab',
        trapType: 'vocab_gate',
        gameFormat: 'sentence_builder',
      ),
      HouseShieldQuestion(
        id: 'ar86_atk_5',
        question: 'Which phrase means "It is better to confirm early"?',
        options: [
          'مِنَ الأَفْضَلِ أَنْ نُؤَكِّدَ مُبَكِّرًا',
          'لِأَنَّ الحَجْزَ بَعِيدٌ',
          'أَثْنَاءَ السَّفَرِ الطَّوِيلِ',
          'دُونَ تَكْلِفَةٍ إِضَافِيَّةٍ',
        ],
        correctIndex: 0,
        explanation: 'مِنَ الأَفْضَلِ أَنْ... means "It is better to...".',
        category: 'grammar',
        trapType: 'grammar_sentry',
        gameFormat: 'chat_reply',
      ),
      HouseShieldQuestion(
        id: 'ar86_atk_6',
        question: 'Which word means "Arrangement / Order"?',
        options: ['تَرْتِيب (Tarteeb)', 'رُوتِين (Roteen)', 'إِقَامَة (Iqamah)', 'طَلَاقَة (Talaqah)'],
        correctIndex: 0,
        explanation: 'تَرْتِيب means arrangement or order.',
        category: 'vocab',
        trapType: 'vocab_gate',
        gameFormat: 'sentence_builder',
      ),
    ],
  );

  // ===========================================================================
  // DAY 87: FLUENCY MARATHON: BUSINESS, TECH & SOCIETY (ماراثون الطلاقة ٢)
  // ===========================================================================
  static const ArabicDayUiBundle day87 = ArabicDayUiBundle(
    day: 87,
    step1Title: 'Fluency Marathon 2 Spelling',
    step3Title: 'Business, Tech & Society Vocab',
    step11Title: 'Day 87 Secret Key: Executive Synthesis',
    step13Title: 'Analytical & Passive Grammar',
    spellingWords: [
      EssentialWordModel(
        word: 'ابتكار',
        phonetic: 'ibtikar  •  /ib-ti-kaar/',
        color: Color(0xFF38BDF8),
        meaningMl: 'നൂതനാശയം / കണ്ടുപിടിത്തം (Innovation)',
        hindiMeaning: 'नवाचार / नया आविष्कार',
        tamilMeaning: 'புத்தாக்கம்',
        teluguMeaning: 'ఆవిష్కరణ',
        kannadaMeaning: 'ನಾವೀನ್ಯತೆ',
        exampleSentence:
            'Al-ibtikar huwa asasu al-numuww (Innovation is the foundation of growth).',
      ),
      EssentialWordModel(
        word: 'استثمار',
        phonetic: 'istithmar  •  /is-tith-maar/',
        color: Color(0xFF10B981),
        meaningMl: 'നിക്ഷേപം (Investment)',
        hindiMeaning: 'निवेश',
        tamilMeaning: 'முதலீடு',
        teluguMeaning: 'పెట్టుబడి',
        kannadaMeaning: 'ಹೂಡಿಕೆ',
        exampleSentence:
            'Al-istithmar fi al-taqah al-nazifah muhimm (Investment in clean energy is important).',
      ),
      EssentialWordModel(
        word: 'منصة',
        phonetic: 'minassah  •  /mi-nas-sah/',
        color: Color(0xFFA855F7),
        meaningMl: 'വേദി / പ്ലാറ്റ്‌ഫോം (Platform)',
        hindiMeaning: 'मंच / प्लेटफ़ॉर्म',
        tamilMeaning: 'தளம்',
        teluguMeaning: 'వేదిక / ప్లాట్‌ఫారమ్',
        kannadaMeaning: 'ವೇದಿಕೆ / ಪ್ಲಾಟ್‌ಫಾರ್ಮ್',
        exampleSentence:
            'Atlaqna minassah raqmiyyah jadeedah (We launched a new digital platform).',
      ),
      EssentialWordModel(
        word: 'استدامة',
        phonetic: 'istidamah  •  /is-ti-daa-mah/',
        color: Color(0xFF14B8A6),
        meaningMl: 'സുസ്ഥിരത (Sustainability)',
        hindiMeaning: 'स्थिरता / टिकाऊपन',
        tamilMeaning: 'நிலைத்தன்மை',
        teluguMeaning: 'స్థిరత్వం',
        kannadaMeaning: 'ಸುಸ್ಥಿರತೆ',
        exampleSentence:
            'Al-istidamah hadafun alamiyyun (Sustainability is a global goal).',
      ),
      EssentialWordModel(
        word: 'تحول',
        phonetic: 'tahawwul  •  /ta-haw-wul/',
        color: Color(0xFFF59E0B),
        meaningMl: 'പരിവർത്തനം / മാറ്റം (Transformation)',
        hindiMeaning: 'परिवर्तन / रूपांतरण',
        tamilMeaning: 'மாற்றம் / உருமாற்றம்',
        teluguMeaning: 'మార్పు / పరివర్తన',
        kannadaMeaning: 'ರೂಪಾಂತರ',
        exampleSentence:
            'Al-tahawwul al-raqmi yusahhilu al-khidmah (Digital transformation simplifies service).',
      ),
      EssentialWordModel(
        word: 'إنتاجية',
        phonetic: 'intajiyyah  •  /in-taa-jiy-yah/',
        color: Color(0xFFEC4899),
        meaningMl: 'ഉൽപ്പാദനക്ഷമത (Productivity)',
        hindiMeaning: 'उत्पादकता',
        tamilMeaning: 'உற்பத்தித்திறன்',
        teluguMeaning: 'ఉత్పాదకత',
        kannadaMeaning: 'ಉತ್ಪಾದಕತೆ',
        exampleSentence:
            'Zadat intajiyyat al-fareeq hatha al-shahra (Team productivity increased this month).',
      ),
      EssentialWordModel(
        word: 'تأثير',
        phonetic: "ta'theer  •  /taʔ-theer/",
        color: Color(0xFF06B6D4),
        meaningMl: 'സ്വാധീനം / ഫലം (Impact / Influence)',
        hindiMeaning: 'प्रभाव / असर',
        tamilMeaning: 'தாக்கம்',
        teluguMeaning: 'ప్రభావం',
        kannadaMeaning: 'ಪ್ರಭಾವ',
        exampleSentence:
            "Lil-tiknolojiya ta'theer kabeer ala al-mujtama (Technology has a big impact on society).",
      ),
      EssentialWordModel(
        word: 'مسؤولية',
        phonetic: "mas'uliyyah  •  /mas-ʔoo-liy-yah/",
        color: Color(0xFF6366F1),
        meaningMl: 'ഉത്തരവാദിത്തം (Responsibility)',
        hindiMeaning: 'ज़िम्मेदारी',
        tamilMeaning: 'பொறுப்பு',
        teluguMeaning: 'బాధ్యత',
        kannadaMeaning: 'ಜವಾಬ್ದಾರಿ',
        exampleSentence:
            "Al-mas'uliyyah al-ijtimaiyyah daruriyyah (Social responsibility is essential).",
      ),
      EssentialWordModel(
        word: 'بيانات',
        phonetic: 'bayanat  •  /ba-yaa-naat/',
        color: Color(0xFFF97316),
        meaningMl: 'വിവരങ്ങൾ / ഡാറ്റ (Data)',
        hindiMeaning: 'डेटा / आंकड़े',
        tamilMeaning: 'தரவு',
        teluguMeaning: 'డేటా / సమాచారం',
        kannadaMeaning: 'ದತ್ತಾಂಶ',
        exampleSentence:
            'Tahlil al-bayanat yusa\'iduna ala al-qarar (Data analysis helps us decide).',
      ),
      EssentialWordModel(
        word: 'تنافسية',
        phonetic: 'tanafusiyyah  •  /ta-naa-fu-siy-yah/',
        color: Color(0xFF8B5CF6),
        meaningMl: 'മത്സരക്ഷമത (Competitiveness)',
        hindiMeaning: 'प्रतिस्पर्धात्मकता',
        tamilMeaning: 'போட்டித்தன்மை',
        teluguMeaning: 'పోటీతత్వం',
        kannadaMeaning: 'ಸ್ಪರ್ಧಾತ್ಮಕತೆ',
        exampleSentence:
            'Al-jawdah tarfau al-tanafusiyyah (Quality raises competitiveness).',
      ),
    ],
    sentenceRounds: [
      SentenceChallengeRound(
        id: 8701,
        sentence: 'يُسَاهِمُ التَّحَوُّلُ الرَّقْمِيُّ فِي رَفْعِ الإِنْتَاجِيَّةِ',
        translationMl:
            'Yusahimu al-tahawwul al-raqmi fi raf\' al-intajiyyah — ഡിജിറ്റൽ പരിവർത്തനം ഉൽപ്പാദനക്ഷമത ഉയർത്താൻ സഹായിക്കുന്നു',
        translationHi:
            'Yusahimu al-tahawwul al-raqmi fi raf\' al-intajiyyah — डिजिटल परिवर्तन उत्पादकता बढ़ाने में योगदान देता है',
        translationTa:
            'Yusahimu al-tahawwul al-raqmi fi raf\' al-intajiyyah — டிஜிட்டல் மாற்றம் உற்பத்தித்திறனை உயர்த்த உதவுகிறது',
        hint:
            'Yusahimu al-tahawwul al-raqmi fi raf\' al-intajiyyah — Digital transformation contributes to raising productivity',
        tiles: [
          SentenceTileData(
              id: 'd87_1_1',
              word: 'يُسَاهِمُ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd87_1_2',
              word: 'التَّحَوُّلُ الرَّقْمِيُّ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd87_1_3',
              word: 'فِي رَفْعِ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd87_1_4',
              word: 'الإِنْتَاجِيَّةِ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 8702,
        sentence: 'أَطْلَقَتِ الشَّرِكَةُ مَنَصَّةً ذَكِيَّةً لِتَحْلِيلِ البَيَانَاتِ',
        translationMl:
            'Atlaqat al-sharikah minassah dhakiyyah litahlil al-bayanat — ഡാറ്റ വിശകലനത്തിനായി കമ്പനി ഒരു സ്മാർട്ട് പ്ലാറ്റ്ഫോം ആരംഭിച്ചു',
        translationHi:
            'Atlaqat al-sharikah minassah dhakiyyah litahlil al-bayanat — कंपनी ने डेटा विश्लेषण के लिए एक स्मार्ट प्लेटफ़ॉर्म लॉन्च किया',
        translationTa:
            'Atlaqat al-sharikah minassah dhakiyyah litahlil al-bayanat — தரவு பகுப்பாய்விற்காக நிறுவனம் ஒரு ஸ்மார்ட் தளத்தைத் தொடங்கியது',
        hint:
            'Atlaqat al-sharikah minassah dhakiyyah litahlil al-bayanat — The company launched a smart platform for data analysis',
        tiles: [
          SentenceTileData(
              id: 'd87_2_1',
              word: 'أَطْلَقَتِ الشَّرِكَةُ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd87_2_2',
              word: 'مَنَصَّةً ذَكِيَّةً',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd87_2_3',
              word: 'لِتَحْلِيلِ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd87_2_4',
              word: 'البَيَانَاتِ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 8703,
        sentence: 'الِاسْتِثْمَارُ فِي الِابْتِكَارِ يَضْمَنُ الِاسْتِدَامَةَ',
        translationMl:
            'Al-istithmar fi al-ibtikar yadmanu al-istidamah — നൂതനാശയങ്ങളിലെ നിക്ഷേപം സുസ്ഥിരത ഉറപ്പാക്കുന്നു',
        translationHi:
            'Al-istithmar fi al-ibtikar yadmanu al-istidamah — नवाचार में निवेश स्थिरता सुनिश्चित करता है',
        translationTa:
            'Al-istithmar fi al-ibtikar yadmanu al-istidamah — புத்தாக்கத்தில் முதலீடு செய்வது நிலைத்தன்மையை உறுதி செய்கிறது',
        hint:
            'Al-istithmar fi al-ibtikar yadmanu al-istidamah — Investing in innovation guarantees sustainability',
        tiles: [
          SentenceTileData(
              id: 'd87_3_1',
              word: 'الِاسْتِثْمَارُ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd87_3_2',
              word: 'فِي الِابْتِكَارِ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd87_3_3',
              word: 'يَضْمَنُ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd87_3_4',
              word: 'الِاسْتِدَامَةَ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 8704,
        sentence: 'تَتَحَمَّلُ المُؤَسَّسَاتُ مَسْؤُولِيَّةً مُجْتَمَعِيَّةً كَبِيرَةً',
        translationMl:
            "Tatahammalu al-muassasat mas'uliyyah mujtama'iyyah kabeerah — സ്ഥാപനങ്ങൾ വലിയ സാമൂഹിക ഉത്തരവാദിത്തം വഹിക്കുന്നു",
        translationHi:
            "Tatahammalu al-muassasat mas'uliyyah mujtama'iyyah kabeerah — संस्थान बड़ी सामाजिक ज़िम्मेदारी निभाते हैं",
        translationTa:
            "Tatahammalu al-muassasat mas'uliyyah mujtama'iyyah kabeerah — நிறுவனங்கள் பெரிய சமூகப் பொறுப்பை ஏற்கின்றன",
        hint:
            "Tatahammalu al-muassasat mas'uliyyah mujtama'iyyah kabeerah — Institutions bear great social responsibility",
        tiles: [
          SentenceTileData(
              id: 'd87_4_1',
              word: 'تَتَحَمَّلُ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd87_4_2',
              word: 'المُؤَسَّسَاتُ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd87_4_3',
              word: 'مَسْؤُولِيَّةً مُجْتَمَعِيَّةً',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd87_4_4',
              word: 'كَبِيرَةً',
              colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 8705,
        sentence: 'يَعْكِسُ تَأْثِيرُ التِّقْنِيَةِ تَطَوُّرَ المُجْتَمَعِ الحَدِيثِ',
        translationMl:
            "Ya'kisu ta'theer al-tiqniyah tatawwur al-mujtama al-hadeeth — സാങ്കേതികവിദ്യയുടെ സ്വാധീനം ആധുനിക സമൂഹത്തിന്റെ പുരോഗതിയെ പ്രതിഫലിപ്പിക്കുന്നു",
        translationHi:
            "Ya'kisu ta'theer al-tiqniyah tatawwur al-mujtama al-hadeeth — तकनीक का प्रभाव आधुनिक समाज के विकास को दर्शाता है",
        translationTa:
            "Ya'kisu ta'theer al-tiqniyah tatawwur al-mujtama al-hadeeth — தொழில்நுட்பத்தின் தாக்கம் நவீன சமூகத்தின் வளர்ச்சியைப் பிரதிபலிக்கிறது",
        hint:
            "Ya'kisu ta'theer al-tiqniyah tatawwur al-mujtama al-hadeeth — Technology's impact reflects modern society's development",
        tiles: [
          SentenceTileData(
              id: 'd87_5_1',
              word: 'يَعْكِسُ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd87_5_2',
              word: 'تَأْثِيرُ التِّقْنِيَةِ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd87_5_3',
              word: 'تَطَوُّرَ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd87_5_4',
              word: 'المُجْتَمَعِ الحَدِيثِ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
    ],
    vocabCheckpoints: [
      {
        'word': 'اِبْتِكَار',
        'meaningEn': 'Ibtikar — Innovation',
        'meaningMl': 'ഇബ്തികാർ — നൂതനാശയം',
        'meaningNative': 'Ibtikar — നൂതനാശയം',
        'emoji': '💡',
        'sentence': 'نُشَجِّعُ الِابْتِكَارَ فِي العَمَل (Nushajjiu al-ibtikar fi al-amal)',
        'sentenceMl': 'ജോലിയിൽ നാം നൂതനാശയങ്ങളെ പ്രോത്സാഹിപ്പിക്കുന്നു'
      },
      {
        'word': 'اِسْتِثْمَار',
        'meaningEn': 'Istithmar — Investment',
        'meaningMl': 'ഇസ്തിഥ്മാർ — നിക്ഷേപം',
        'meaningNative': 'Istithmar — നിക്ഷേപം',
        'emoji': '📈',
        'sentence': 'هَذَا اسْتِثْمَارٌ طَوِيلُ الأَمَد (Hadha istithmar taweel al-amad)',
        'sentenceMl': 'ഇതൊരു ദീർഘകാല നിക്ഷേപമാണ്'
      },
      {
        'word': 'مَنَصَّة',
        'meaningEn': 'Minassah — Platform',
        'meaningMl': 'മിനസ്സ — പ്ലാറ്റ്‌ഫോം',
        'meaningNative': 'Minassah — വേദി',
        'emoji': '🌐',
        'sentence': 'سَجَّلْتُ فِي المَنَصَّةِ التَّعْلِيمِيَّة (Sajjaltu fi al-minassah al-ta\'limiyyah)',
        'sentenceMl': 'ഞാൻ വിദ്യാഭ്യാസ പ്ലാറ്റ്‌ഫോമിൽ രജിസ്റ്റർ ചെയ്തു'
      },
      {
        'word': 'اِسْتِدَامَة',
        'meaningEn': 'Istidamah — Sustainability',
        'meaningMl': 'ഇസ്തിദാമ — സുസ്ഥിരത',
        'meaningNative': 'Istidamah — സുസ്ഥിരത',
        'emoji': '🌱',
        'sentence': 'الِاسْتِدَامَةُ مِحْوَرُ الخِطَّة (Al-istidamah mihwar al-khittah)',
        'sentenceMl': 'സുസ്ഥിരതയാണ് പദ്ധതിയുടെ കേന്ദ്രബിന്ദു'
      },
      {
        'word': 'تَحَوُّلٌ رَقْمِيّ',
        'meaningEn': 'Tahawwul Raqmi — Digital transformation',
        'meaningMl': 'തഹവ്വുൽ റഖ്മി — ഡിജിറ്റൽ പരിവർത്തനം',
        'meaningNative': 'Tahawwul Raqmi — ഡിജിറ്റൽ മാറ്റം',
        'emoji': '💻',
        'sentence': 'نَشْهَدُ تَحَوُّلًا رَقْمِيًّا سَرِيعًا (Nashhadu tahawwulan raqmiyyan sareean)',
        'sentenceMl': 'വേഗത്തിലുള്ള ഡിജിറ്റൽ പരിവർത്തനം നാം കാണുന്നു'
      },
      {
        'word': 'إِنْتَاجِيَّة',
        'meaningEn': 'Intajiyyah — Productivity',
        'meaningMl': 'ഇന്താജിയ്യ — ഉൽപ്പാദനക്ഷമത',
        'meaningNative': 'Intajiyyah — ഉൽപ്പാദനക്ഷമത',
        'emoji': '⚙️',
        'sentence': 'اِرْتَفَعَتِ الإِنْتَاجِيَّةُ بِشَكْلٍ مَلْحُوظ (Irtafaat al-intajiyyah bishakl malhudh)',
        'sentenceMl': 'ഉൽപ്പാദനക്ഷമത ശ്രദ്ധേയമായി ഉയർന്നു'
      },
      {
        'word': 'تَأْثِير',
        'meaningEn': "Ta'theer — Impact / Effect",
        'meaningMl': 'തഅ്ഥീർ — സ്വാധീനം',
        'meaningNative': "Ta'theer — സ്വാധീനം",
        'emoji': '🌊',
        'sentence': 'تَأْثِيرُ المَشْرُوعِ إِيجَابِيّ (Ta\'theer al-mashru ijabi)',
        'sentenceMl': 'പദ്ധതിയുടെ സ്വാധീനം അനുകൂലമാണ്'
      },
      {
        'word': 'مَسْؤُولِيَّة',
        'meaningEn': "Mas'uliyyah — Responsibility",
        'meaningMl': 'മസ്ഊലിയ്യ — ഉത്തരവാദിത്തം',
        'meaningNative': "Mas'uliyyah — ഉത്തരവാദിത്തം",
        'emoji': '🛡️',
        'sentence': 'هَذِهِ مَسْؤُولِيَّتُنَا جَمِيعًا (Hadhihi mas\'uliyyatuna jamian)',
        'sentenceMl': 'ഇത് നമ്മുടെ എല്ലാവരുടെയും ഉത്തരവാദിത്തമാണ്'
      },
      {
        'word': 'بَيَانَات',
        'meaningEn': 'Bayanat — Data',
        'meaningMl': 'ബയാനാത് — ഡാറ്റ',
        'meaningNative': 'Bayanat — വിവരങ്ങൾ',
        'emoji': '📊',
        'sentence': 'نَحْمِي خُصُوصِيَّةَ البَيَانَات (Nahmi khususiyyat al-bayanat)',
        'sentenceMl': 'ഞങ്ങൾ ഡാറ്റയുടെ സ്വകാര്യത സംരക്ഷിക്കുന്നു'
      },
      {
        'word': 'تَنَافُسِيَّة',
        'meaningEn': 'Tanafusiyyah — Competitiveness',
        'meaningMl': 'തനാഫുസിയ്യ — മത്സരക്ഷമത',
        'meaningNative': 'Tanafusiyyah — മത്സരക്ഷമത',
        'emoji': '🏆',
        'sentence': 'تَعْزِيزُ التَّنَافُسِيَّةِ فِي السُّوق (Ta\'zeez al-tanafusiyyah fi al-suq)',
        'sentenceMl': 'വിപണിയിലെ മത്സരക്ഷമത വർദ്ധിപ്പിക്കൽ'
      },
      {
        'word': 'شَرَاكَة',
        'meaningEn': 'Sharakah — Partnership',
        'meaningMl': 'ശറാക്ക — പങ്കാളിത്തം',
        'meaningNative': 'Sharakah — പങ്കാളിത്തം',
        'emoji': '🤝',
        'sentence': 'وَقَّعْنَا اتِّفَاقِيَّةَ شَرَاكَة (Waqqa\'na ittifaqiyyat sharakah)',
        'sentenceMl': 'ഞങ്ങൾ ഒരു പങ്കാളിത്ത കരാറിൽ ഒപ്പുവെച്ചു'
      },
      {
        'word': 'بُنْيَةٌ تَحْتِيَّة',
        'meaningEn': 'Bunyah Tahtiyyah — Infrastructure',
        'meaningMl': 'ബുൻയ തഹ്തിയ്യ — അടിസ്ഥാന സൗകര്യം',
        'meaningNative': 'Bunyah Tahtiyyah — അടിസ്ഥാന സൗകര്യം',
        'emoji': '🏗️',
        'sentence': 'البُنْيَةُ التَّحْتِيَّةُ مُتَطَوِّرَة (Al-bunyah al-tahtiyyah mutatawwirah)',
        'sentenceMl': 'അടിസ്ഥാന സൗകര്യം വികസിതമാണ്'
      },
    ],
    spokenPlan: DaySpokenSimulatorPlan(
      day: 87,
      topicTitle: 'Spoken Arabic — Day 87 Fluency Marathon: Business, Tech & Society',
      topicTitleMl: 'സ്പോക്കൺ അറബിക് — ദിവസം 87 ഫ്ലുവൻസി മാരത്തൺ: ബിസിനസ്സും ടെക്കും സമൂഹവും',
      scenarioContext:
          'Lead a strategic conversation on digital transformation, startups, sustainability, and social impact!',
      exchanges: [
        SpokenDialogueExchange(
          stepIndex: 1,
          avatarPrompt:
              'كَيْفَ يَرْفَعُ التَّحَوُّلُ الرَّقْمِيُّ إِنْتَاجِيَّةَ الشَّرِكَةِ؟ (Kayfa yarfau al-tahawwul al-raqmi intajiyyat al-sharikah?)',
          avatarPromptMl: 'ഡിജിറ്റൽ പരിവർത്തനം കമ്പനിയുടെ ഉൽപ്പാദനക്ഷമത എങ്ങനെ ഉയർത്തുന്നു?',
          responseOptions: [
            'يُسَرِّعُ العَمَلِيَّاتِ وَيُسَاعِدُ فِي تَحْلِيلِ البَيَانَاتِ بِدِقَّةٍ (Yusarriu al-amaliyyat wa yusaidu fi tahlil al-bayanat bidiqqah)',
            'القَهْوَةُ العَرَبِيَّةُ لَذِيذَةٌ (Al-qahwah al-arabiyyah ladheedhah)',
            'الغُرْفَةُ فِي الطَّابَقِ الثَّانِي (Al-ghurfah fi al-tabiq al-thani)',
          ],
          bestResponseIndex: 0,
          speechTip:
              'Pair "يُسَرِّعُ" (speeds up) with "بِدِقَّةٍ" (accurately) for executive clarity.',
        ),
        SpokenDialogueExchange(
          stepIndex: 2,
          avatarPrompt:
              'أَيْنَ تَنْصَحُ بِتَوْجِيهِ الِاسْتِثْمَارَاتِ الجَدِيدَةِ؟ (Ayna tansahu bitawjeeh al-istithmarat al-jadeedah?)',
          avatarPromptMl: 'പുതിയ നിക്ഷേപങ്ങൾ എവിടെ കേന്ദ്രീകരിക്കാനാണ് നീ നിർദ്ദേശിക്കുന്നത്?',
          responseOptions: [
            'أَنْصَحُ بِالِاسْتِثْمَارِ فِي الِابْتِكَارِ وَمَشَارِيعِ الِاسْتِدَامَةِ (Ansahu bil-istithmar fi al-ibtikar wa mashari al-istidamah)',
            'أَسْكُنُ بِجِوَارِ المَدْرَسَةِ (Askunu bijiwar al-madrasah)',
            'اِشْتَرَيْتُ كِتَابًا عَنِ التَّارِيخِ (Ishtaraytu kitaban an al-tareekh)',
          ],
          bestResponseIndex: 0,
          speechTip: 'Use "أَنْصَحُ بِـ..." (I advise...) for strategic recommendations.',
        ),
        SpokenDialogueExchange(
          stepIndex: 3,
          avatarPrompt:
              'مَا دَوْرُ المَنَصَّاتِ الرَّقْمِيَّةِ فِي المُجْتَمَعِ اليَوْمَ؟ (Ma dawr al-minassat al-raqmiyyah fi al-mujtama al-yawm?)',
          avatarPromptMl: 'ഇന്നത്തെ സമൂഹത്തിൽ ഡിജിറ്റൽ പ്ലാറ്റ്‌ഫോമുകളുടെ പങ്ക് എന്താണ്?',
          responseOptions: [
            'تَرْبِطُ الأَفْرَادَ بِفُرَصِ التَّعْلِيمِ وَالعَمَلِ عَنْ بُعْدٍ (Tarbitu al-afrad bifuras al-ta\'leem wal-amal an bu\'d)',
            'المَطْبَخُ وَاسِعٌ وَنَظِيفٌ (Al-matbakh wasi wa nadheef)',
            'أَنَا ذَاهِبٌ إِلَى السُّوقِ (Ana dhahib ila al-suq)',
          ],
          bestResponseIndex: 0,
          speechTip: '"عَنْ بُعْدٍ" = Remotely / Online.',
        ),
        SpokenDialogueExchange(
          stepIndex: 4,
          avatarPrompt:
              'كَيْفَ تُحَافِظُ المُؤَسَّسَةُ عَلَى تَنَافُسِيَّتِهَا؟ (Kayfa tuhafidhu al-muassasah ala tanafusiyyatiha?)',
          avatarPromptMl: 'ഒരു സ്ഥാപനം എങ്ങനെയാണ് അതിന്റെ മത്സരക്ഷമത നിലനിർത്തുന്നത്?',
          responseOptions: [
            'عَبْرَ تَطْوِيرِ الجَوْدَةِ وَالِاسْتِمَاعِ إِلَى العُمَلَاءِ (Abra tatweer al-jawdah wal-istima ila al-umalaa)',
            'الشَّمْسُ سَاطِعَةٌ فِي الصَّيْفِ (Al-shams satiah fi al-sayf)',
            'أُفَضِّلُ السَّفَرَ بِالطَّائِرَةِ (Ufaddilu al-safar bil-tairah)',
          ],
          bestResponseIndex: 0,
          speechTip: '"عَبْرَ..." (Through / Via...) sounds crisp in business Arabic.',
        ),
        SpokenDialogueExchange(
          stepIndex: 5,
          avatarPrompt:
              'مَا أَهَمِّيَّةُ المَسْؤُولِيَّةِ المُجْتَمَعِيَّةِ لِلشَّرِكَاتِ؟ (Ma ahammiyyat al-mas\'uliyyah al-mujtama\'iyyah lil-sharikat?)',
          avatarPromptMl: 'കമ്പനികൾക്ക് സാമൂഹിക ഉത്തരവാദിത്തത്തിന്റെ പ്രാധാന്യം എന്താണ്?',
          responseOptions: [
            'تَبْنِي الثِّقَةَ وَتُحَقِّقُ تَأْثِيرًا إِيجَابِيًّا مُسْتَدَامًا (Tabni al-thiqah wa tuhaqqiqu ta\'theeran ijabiyyan mustadaman)',
            'أَغْلَقْتُ النَّافِذَةَ قَبْلَ قَلِيلٍ (Aghlaqtu al-nafidhah qabla qaleel)',
            'الفُطُورُ جَاهِزٌ الآنَ (Al-futur jahiz al-an)',
          ],
          bestResponseIndex: 0,
          speechTip: '"تَأْثِيرًا إِيجَابِيًّا مُسْتَدَامًا" = A sustainable positive impact.',
        ),
        SpokenDialogueExchange(
          stepIndex: 6,
          avatarPrompt:
              'هَلْ نَحْتَاجُ إِلَى شَرَاكَاتٍ جَدِيدَةٍ فِي المَرْحَلَةِ المُقْبِلَةِ؟ (Hal nahtaju ila sharakat jadeedah fi al-marhalah al-muqbilah?)',
          avatarPromptMl: 'അടുത്ത ഘട്ടത്തിൽ നമുക്ക് പുതിയ പങ്കാളിത്തങ്ങൾ ആവശ്യമുണ്ടോ?',
          responseOptions: [
            'نَعَمْ، الشَّرَاكَاتُ الذَّكِيَّةُ تُضَاعِفُ فُرَصَ النَّجَاحِ (Naam, al-sharakat al-dhakiyyah tudaifu furas al-najah)',
            'الحَافِلَةُ تَصِلُ فِي الثَّامِنَةِ (Al-hafilah tasilu fi al-thaminah)',
            'لَا أَعْرِفُ اسْمَ الشَّارِعِ (La a\'rifu ism al-shari)',
          ],
          bestResponseIndex: 0,
          speechTip: '"تُضَاعِفُ فُرَصَ النَّجَاحِ" = Doubles the chances of success.',
        ),
      ],
    ),
    usefulPhrases: DayUsefulPhrases(
      day: 87,
      anchorTheme: 'Executive & Society Anchors (يُسَاهِمُ فِي / عَبْرَ / بِشَكْلٍ مَلْحُوظ)',
      anchorWord: 'اِبْتِكَار',
      emoji: '🚀',
      descriptionEn:
          'Speak like an executive on technology, investment, sustainability, and social impact!',
      descriptionMl:
          'സാങ്കേതികവിദ്യ, നിക്ഷേപം, സുസ്ഥിരത, സമൂഹം എന്നിവയെക്കുറിച്ച് ഉന്നത നിലവാരത്തിൽ സംസാരിക്കാം!',
      phrases: [
        UsefulPhraseItem(
          phraseEn: 'يُسَاهِمُ هَذَا المَشْرُوعُ فِي دَعْمِ الِاسْتِدَامَة',
          meaningMl:
              'Yusahimu hadha al-mashru fi da\'m al-istidamah — ഈ പദ്ധതി സുസ്ഥിരതയെ പിന്തുണയ്ക്കാൻ സഹായിക്കുന്നു',
          meaningTa:
              'Yusahimu hadha al-mashru fi da\'m al-istidamah — இந்தத் திட்டம் நிலைத்தன்மையை ஆதரிக்க உதவுகிறது',
          meaningHi:
              'Yusahimu hadha al-mashru fi da\'m al-istidamah — यह परियोजना स्थिरता का समर्थन करने में योगदान देती है',
          meaningKn:
              'Yusahimu hadha al-mashru fi da\'m al-istidamah — ಈ ಯೋಜನೆಯು ಸುಸ್ಥಿರತೆಯನ್ನು ಬೆಂಬಲಿಸಲು ಕೊಡುಗೆ ನೀಡುತ್ತದೆ',
          anchorWord: 'يُسَاهِمُ فِي',
          tip: 'يُسَاهِمُ فِي = Contributes to...',
        ),
        UsefulPhraseItem(
          phraseEn: 'اِرْتَفَعَتِ الإِنْتَاجِيَّةُ بِشَكْلٍ مَلْحُوظ',
          meaningMl:
              'Irtafaat al-intajiyyah bishakl malhudh — ഉൽപ്പാദനക്ഷമത ശ്രദ്ധേയമായി ഉയർന്നു',
          meaningTa:
              'Irtafaat al-intajiyyah bishakl malhudh — உற்பத்தித்திறன் குறிப்பிடத்தக்க அளவு உயர்ந்துள்ளது',
          meaningHi:
              'Irtafaat al-intajiyyah bishakl malhudh — उत्पादकता में उल्लेखनीय वृद्धि हुई है',
          meaningKn:
              'Irtafaat al-intajiyyah bishakl malhudh — ಉತ್ಪಾದಕತೆ ಗಮನಾರ್ಹವಾಗಿ ಹೆಚ್ಚಾಗಿದೆ',
          anchorWord: 'بِشَكْلٍ مَلْحُوظ',
          tip: 'بِشَكْلٍ مَلْحُوظ = Noticeably / Significantly.',
        ),
        UsefulPhraseItem(
          phraseEn: 'نَعْتَمِدُ عَلَى البَيَانَاتِ لِاتِّخَاذِ القَرَار',
          meaningMl:
              'Na\'tamidu ala al-bayanat littikhadh al-qarar — തീരുമാനമെടുക്കാൻ ഞങ്ങൾ ഡാറ്റയെ ആശ്രയിക്കുന്നു',
          meaningTa:
              'Na\'tamidu ala al-bayanat littikhadh al-qarar — முடிவெடுக்க நாங்கள் தரவை நம்பியுள்ளோம்',
          meaningHi:
              'Na\'tamidu ala al-bayanat littikhadh al-qarar — निर्णय लेने के लिए हम डेटा पर निर्भर हैं',
          meaningKn:
              'Na\'tamidu ala al-bayanat littikhadh al-qarar — ನಿರ್ಧಾರ ತೆಗೆದುಕೊಳ್ಳಲು ನಾವು ದತ್ತಾಂಶವನ್ನು ಅವಲಂಬಿಸಿದ್ದೇವೆ',
          anchorWord: 'نَعْتَمِدُ عَلَى',
          tip: 'اِتِّخَاذُ القَرَار = Decision-making.',
        ),
        UsefulPhraseItem(
          phraseEn: 'التَّحَوُّلُ الرَّقْمِيُّ أَصْبَحَ ضَرُورَةً لَا خِيَارًا',
          meaningMl:
              'Al-tahawwul al-raqmi asbaha darurah la khiyaran — ഡിജിറ്റൽ പരിവർത്തനം ഒരു തിരഞ്ഞെടുപ്പല്ല, അനിവാര്യതയായി മാറിയിരിക്കുന്നു',
          meaningTa:
              'Al-tahawwul al-raqmi asbaha darurah la khiyaran — டிஜிட்டல் மாற்றம் ஒரு விருப்பமல்ல, அவசியமாகிவிட்டது',
          meaningHi:
              'Al-tahawwul al-raqmi asbaha darurah la khiyaran — डिजिटल परिवर्तन एक विकल्प नहीं बल्कि आवश्यकता बन गया है',
          meaningKn:
              'Al-tahawwul al-raqmi asbaha darurah la khiyaran — ಡಿಜಿಟಲ್ ರೂಪಾಂತರವು ಆಯ್ಕೆಯಲ್ಲ, ಅನಿವಾರ್ಯವಾಗಿದೆ',
          anchorWord: 'ضَرُورَةً',
          tip: 'ضَرُورَةً لَا خِيَارًا = A necessity, not an option.',
        ),
        UsefulPhraseItem(
          phraseEn: 'نَسْعَى لِتَحْقِيقِ تَأْثِيرٍ إِيجَابِيٍّ فِي المُجْتَمَع',
          meaningMl:
              'Nas\'a litahqeeq ta\'theer ijabi fi al-mujtama — സമൂഹത്തിൽ അനുകൂലമായ മാറ്റമുണ്ടാക്കാൻ ഞങ്ങൾ ശ്രമിക്കുന്നു',
          meaningTa:
              'Nas\'a litahqeeq ta\'theer ijabi fi al-mujtama — சமூகத்தில் நேர்மறையான தாக்கத்தை ஏற்படுத்த முயல்கிறோம்',
          meaningHi:
              'Nas\'a litahqeeq ta\'theer ijabi fi al-mujtama — हम समाज में सकारात्मक प्रभाव डालने का प्रयास करते हैं',
          meaningKn:
              'Nas\'a litahqeeq ta\'theer ijabi fi al-mujtama — ಸಮಾಜದಲ್ಲಿ ಸಕಾರಾತ್ಮಕ ಪ್ರಭಾವ ಬೀರಲು ನಾವು ಶ್ರಮಿಸುತ್ತೇವೆ',
          anchorWord: 'تَأْثِيرٍ',
          tip: 'نَسْعَى لِـ... = We strive to...',
        ),
        UsefulPhraseItem(
          phraseEn: 'الِابْتِكَارُ يُعَزِّزُ تَنَافُسِيَّةَ المُؤَسَّسَة',
          meaningMl:
              'Al-ibtikar yuazzizu tanafusiyyat al-muassasah — നൂതനാശയം സ്ഥാപനത്തിന്റെ മത്സരക്ഷമത വർദ്ധിപ്പിക്കുന്നു',
          meaningTa:
              'Al-ibtikar yuazzizu tanafusiyyat al-muassasah — புத்தாக்கம் நிறுவனத்தின் போட்டித்தன்மையை வலுப்படுத்துகிறது',
          meaningHi:
              'Al-ibtikar yuazzizu tanafusiyyat al-muassasah — नवाचार संस्थान की प्रतिस्पर्धात्मकता को बढ़ाता है',
          meaningKn:
              'Al-ibtikar yuazzizu tanafusiyyat al-muassasah — ನಾವೀನ್ಯತೆಯು ಸಂಸ್ಥೆಯ ಸ್ಪರ್ಧಾತ್ಮಕತೆಯನ್ನು ಹೆಚ್ಚಿಸುತ್ತದೆ',
          anchorWord: 'يُعَزِّزُ',
          tip: 'يُعَزِّزُ = Strengthens / Enhances.',
        ),
      ],
    ),
    readingPassages: [
      {
        'part': 1,
        'title': 'عَصْرُ التَّحَوُّلِ الرَّقْمِيّ (Era of Digital Transformation) 💻',
        'bannerEmoji': '💻 🌐 ⚡',
        'paragraphEn':
            'تُغَيِّرُ المَنَصَّاتُ الرَّقْمِيَّةُ شَكْلَ الأَعْمَالِ الحَدِيثَةِ. فَبِفَضْلِ تَحْلِيلِ البَيَانَاتِ، تَتَّخِذُ الشَّرِكَاتُ قَرَارَاتٍ أَسْرَعَ وَأَكْثَرَ دِقَّةً.\n'
                '(Tughayyiru al-minassat al-raqmiyyah shakl al-a\'mal al-hadeethah. Fabifadl tahlil al-bayanat, tattakhidhu al-sharikat qararat asra wa akthar diqqah.)\n'
                'മലയാളം: ഡിജിറ്റൽ പ്ലാറ്റ്‌ഫോമുകൾ ആധുനിക ബിസിനസ്സിന്റെ രൂപം മാറ്റുന്നു. ഡാറ്റ വിശകലനത്തിലൂടെ കമ്പനികൾ വേഗതയേറിയതും കൃത്യവുമായ തീരുമാനങ്ങളെടുക്കുന്നു.',
        'readAloudTarget':
            'Tughayyiru al-minassat al-raqmiyyah shakl al-a\'mal al-hadeethah. Fabifadl tahlil al-bayanat, tattakhidhu al-sharikat qararat asra.',
      },
      {
        'part': 2,
        'title': 'الِابْتِكَارُ وَالتَّنَافُسِيَّة (Innovation & Competitiveness) 🚀',
        'bannerEmoji': '💡 📈 🏆',
        'paragraphEn':
            'لَا تَسْتَمِرُّ المُؤَسَّسَاتُ إِلَّا بِالِابْتِكَارِ المُسْتَمِرِّ. الِاسْتِثْمَارُ فِي العُقُولِ الشَّابَّةِ يَرْفَعُ الإِنْتَاجِيَّةَ وَيَعْزِزُ التَّنَافُسِيَّةَ العَالَمِيَّةَ.\n'
                '(La tastamirru al-muassasat illa bil-ibtikar al-mustamirr. Al-istithmar fi al-uqul al-shabbah yarfau al-intajiyyah wa yuazzizu al-tanafusiyyah al-alamiyyah.)\n'
                'മലയാളം: തുടർച്ചയായ നൂതനാശയങ്ങളിലൂടെ മാത്രമേ സ്ഥാപനങ്ങൾ നിലനിൽക്കൂ. യുവമനസ്സുകളിലുള്ള നിക്ഷേപം ഉൽപ്പാദനക്ഷമതയും ആഗോള മത്സരക്ഷമതയും ഉയർത്തുന്നു.',
        'readAloudTarget':
            'La tastamirru al-muassasat illa bil-ibtikar al-mustamirr. Al-istithmar fi al-uqul al-shabbah yarfau al-intajiyyah.',
      },
      {
        'part': 3,
        'title': 'الِاسْتِدَامَةُ وَالمَسْؤُولِيَّة (Sustainability & Responsibility) 🌱',
        'bannerEmoji': '🌱 🛡️ 🌍',
        'paragraphEn':
            'أَصْبَحَتِ الِاسْتِدَامَةُ مِعْيَارًا رَئِيسِيًّا لِلنَّجَاحِ. المُؤَسَّسَاتُ النَّاجِحَةُ تَجْمَعُ بَيْنَ الرِّبْحِ الِاقْتِصَادِيِّ وَالمَسْؤُولِيَّةِ المُجْتَمَعِيَّةِ.\n'
                '(Asbahat al-istidamah mi\'yaran raeesiyyan lil-najah. Al-muassasat al-najihah tajmau bayna al-ribh al-iqtisadi wal-mas\'uliyyah al-mujtama\'iyyah.)\n'
                'മലയാളം: സുസ്ഥിരത വിജയത്തിന്റെ പ്രധാന മാനദണ്ഡമായി മാറിയിരിക്കുന്നു. വിജയകരമായ സ്ഥാപനങ്ങൾ സാമ്പത്തിക ലാഭവും സാമൂഹിക ഉത്തരവാദിത്തവും ഒരുമിപ്പിക്കുന്നു.',
        'readAloudTarget':
            'Asbahat al-istidamah mi\'yaran raeesiyyan lil-najah. Al-muassasat al-najihah tajmau bayna al-ribh wal-mas\'uliyyah.',
      },
      {
        'part': 4,
        'title': 'المُجْتَمَعُ وَالتَّأْثِيرُ الإِيجَابِيّ (Society & Positive Impact) 🤝',
        'bannerEmoji': '🤝 🌊 ✨',
        'paragraphEn':
            'كُلُّ تَقَدُّمٍ تِقْنِيٍّ يَحْتَاجُ إِلَى رُؤْيَةٍ إِنْسَانِيَّةٍ. عِنْدَمَا نَبْنِي شَرَاكَاتٍ قَوِيَّةً، نَصْنَعُ تَأْثِيرًا إِيجَابِيًّا يَدُومُ لِلْأَجْيَالِ القَادِمَةِ.\n'
                '(Kullu taqaddum tiqni yahtaju ila ru\'yah insaniyyah. Indama nabni sharakat qawiyyah, nasnau ta\'theeran ijabiyyan yadumu lil-ajyal al-qadimah.)\n'
                'മലയാളം: ഓരോ സാങ്കേതിക പുരോഗതിക്കും മാനുഷികമായ ഒരു കാഴ്ചപ്പാട് ആവശ്യമാണ്. നാം ശക്തമായ പങ്കാളിത്തങ്ങൾ കെട്ടിപ്പടുക്കുമ്പോൾ, വരുംതലമുറകൾക്കായി നിലനിൽക്കുന്ന അനുകൂല സ്വാധീനം സൃഷ്ടിക്കുന്നു.',
        'readAloudTarget':
            'Indama nabni sharakat qawiyyah, nasnau ta\'theeran ijabiyyan yadumu lil-ajyal al-qadimah.',
      },
    ],
    verbTimelines: [
      VerbTimelineItem(
        id: 8721,
        baseVerb: 'سَاهَمَ',
        meaningMl: 'സംഭാവന ചെയ്യുക (To contribute — Sahama)',
        past: 'سَاهَمَ',
        present: 'يُسَاهِمُ',
        future: 'سَيُسَاهِمُ',
        pastSentence: 'سَاهَمَ الفَرِيقُ فِي النَّجَاحِ (Sahama al-fareeq fi al-najah)',
        presentSentence: 'يُسَاهِمُ الِابْتِكَارُ فِي النُّمُوِّ (Yusahimu al-ibtikar fi al-numuww)',
        futureSentence: 'سَيُسَاهِمُ المَشْرُوعُ فِي التَّنْمِيَةِ (Sayusahimu al-mashru fi al-tanmiyah)',
        rhythmChant: 'سَاهَمَ → يُسَاهِمُ → سَيُسَاهِمُ',
        grammarTrapMl: 'Form III verb: always pair سَاهَمَ with preposition فِي (in)!',
      ),
      VerbTimelineItem(
        id: 8722,
        baseVerb: 'أَطْلَقَ',
        meaningMl: 'ആരംഭിക്കുക / ലോഞ്ച് ചെയ്യുക (To launch — Atlaqa)',
        past: 'أَطْلَقَ',
        present: 'يُطْلِقُ',
        future: 'سَيُطْلِقُ',
        pastSentence: 'أَطْلَقَ مَنَصَّةً جَدِيدَةً (Atlaqa minassah jadeedah)',
        presentSentence: 'يُطْلِقُ بَرْنَامَجًا ذَكِيًّا (Yutliqu barnamajan dhakiyyan)',
        futureSentence: 'سَيُطْلِقُ الخِدْمَةَ غَدًا (Sayutliqu al-khidmah ghadan)',
        rhythmChant: 'أَطْلَقَ → يُطْلِقُ → سَيُطْلِقُ',
        grammarTrapMl: 'Form IV verb: أَفْعَلَ → يُفْعِلُ (أَطْلَقَ → يُطْلِقُ).',
      ),
      VerbTimelineItem(
        id: 8723,
        baseVerb: 'عَزَّزَ',
        meaningMl: 'ശക്തിപ്പെടുത്തുക (To strengthen / enhance — Azzaza)',
        past: 'عَزَّزَ',
        present: 'يُعَزِّزُ',
        future: 'سَيُعَزِّزُ',
        pastSentence: 'عَزَّزَ التَّعَاوُنَ بَيْنَنَا (Azzaza al-taawun baynana)',
        presentSentence: 'يُعَزِّزُ التَّنَافُسِيَّةَ (Yuazzizu al-tanafusiyyah)',
        futureSentence: 'سَيُعَزِّزُ الثِّقَةَ فِي السُّوقِ (Sayuazzizu al-thiqah fi al-suq)',
        rhythmChant: 'عَزَّزَ → يُعَزِّزُ → سَيُعَزِّزُ',
        grammarTrapMl: 'Form II verb with doubled زّ: يُعَزِّزُ.',
      ),
      VerbTimelineItem(
        id: 8724,
        baseVerb: 'حَلَّلَ',
        meaningMl: 'വിശകലനം ചെയ്യുക (To analyze — Hallala)',
        past: 'حَلَّلَ',
        present: 'يُحَلِّلُ',
        future: 'سَيُحَلِّلُ',
        pastSentence: 'حَلَّلَ البَيَانَاتِ بِدِقَّةٍ (Hallala al-bayanat bidiqqah)',
        presentSentence: 'يُحَلِّلُ النَّتَائِجَ الآنَ (Yuhallilu al-nataij al-an)',
        futureSentence: 'سَيُحَلِّلُ التَّقْرِيرَ غَدًا (Sayuhallilu al-taqreer ghadan)',
        rhythmChant: 'حَلَّلَ → يُحَلِّلُ → سَيُحَلِّلُ',
        grammarTrapMl: 'Verbal noun (Masdar) is تَحْلِيل (analysis).',
      ),
      VerbTimelineItem(
        id: 8725,
        baseVerb: 'اِسْتَثْمَرَ',
        meaningMl: 'നിക്ഷേപിക്കുക (To invest — Istathmara)',
        past: 'اِسْتَثْمَرَ',
        present: 'يَسْتَثْمِرُ',
        future: 'سَيَسْتَثْمِرُ',
        pastSentence: 'اِسْتَثْمَرَ فِي التِّقْنِيَةِ (Istathmara fi al-tiqniyah)',
        presentSentence: 'يَسْتَثْمِرُ فِي الطَّاقَةِ النَّظِيفَةِ (Yastathmiru fi al-taqah al-nadheefah)',
        futureSentence: 'سَيَسْتَثْمِرُ فِي المَشْرُوعِ (Sayastathmiru fi al-mashru)',
        rhythmChant: 'اِسْتَثْمَرَ → يَسْتَثْمِرُ → سَيَسْتَثْمِرُ',
        grammarTrapMl: 'Form X verb (اِسْتَفْعَلَ → يَسْتَفْعِلُ): verbal noun is اِسْتِثْمَار.',
      ),
      VerbTimelineItem(
        id: 8726,
        baseVerb: 'تَحَمَّلَ',
        meaningMl: 'ഉത്തരവാദിത്തം വഹിക്കുക (To bear / take on — Tahammala)',
        past: 'تَحَمَّلَ',
        present: 'يَتَحَمَّلُ',
        future: 'سَيَتَحَمَّلُ',
        pastSentence: 'تَحَمَّلَ المَسْؤُولِيَّةَ (Tahammala al-mas\'uliyyah)',
        presentSentence: 'يَتَحَمَّلُ التَّكْلِفَةَ (Yatahammalu al-taklifah)',
        futureSentence: 'سَيَتَحَمَّلُ القِيَادَةَ (Sayatahammalu al-qiyadah)',
        rhythmChant: 'تَحَمَّلَ → يَتَحَمَّلُ → سَيَتَحَمَّلُ',
        grammarTrapMl: 'Form V verb: تَـ + doubled middle letter (تَحَمَّلَ).',
      ),
    ],
    chatReplyScenarios: [
      ChatReplyScenario(
        id: 8731,
        avatarPrompt:
            'مَا هَدَفُ المَنَصَّةِ الجَدِيدَةِ؟ (Ma hadaf al-minassah al-jadeedah?)',
        avatarPromptMl: 'പുതിയ പ്ലാറ്റ്‌ഫോമിന്റെ ലക്ഷ്യം എന്താണ്?',
        expectedReply: 'تَهْدِفُ إِلَى رَفْعِ الإِنْتَاجِيَّةِ',
        expectedReplyMl:
            "Tahdifu ila raf' al-intajiyyah — ഉൽപ്പാദനക്ഷമത ഉയർത്തുക എന്നതാണ് ഇതിന്റെ ലക്ഷ്യം",
        wordBank: ['تَهْدِفُ', 'إِلَى', 'رَفْعِ', 'الإِنْتَاجِيَّةِ'],
        topicTag: 'Tech',
      ),
      ChatReplyScenario(
        id: 8732,
        avatarPrompt:
            'كَيْفَ نَتَّخِذُ قَرَارًا دَقِيقًا؟ (Kayfa nattakhidhu qararan daqeeqan?)',
        avatarPromptMl: 'നമുക്ക് എങ്ങനെ കൃത്യമായ തീരുമാനമെടുക്കാം?',
        expectedReply: 'نَعْتَمِدُ عَلَى تَحْلِيلِ البَيَانَاتِ',
        expectedReplyMl:
            "Na'tamidu ala tahlil al-bayanat — നാം ഡാറ്റ വിശകലനത്തെ ആശ്രയിക്കുന്നു",
        wordBank: ['نَعْتَمِدُ', 'عَلَى', 'تَحْلِيلِ', 'البَيَانَاتِ'],
        topicTag: 'Data',
      ),
      ChatReplyScenario(
        id: 8733,
        avatarPrompt:
            'مَا سِرُّ تَنَافُسِيَّةِ الشَّرِكَةِ؟ (Ma sirr tanafusiyyat al-sharikah?)',
        avatarPromptMl: 'കമ്പനിയുടെ മത്സരക്ഷമതയുടെ രഹസ്യം എന്താണ്?',
        expectedReply: 'الِابْتِكَارُ المُسْتَمِرُّ يُعَزِّزُ التَّنَافُسِيَّةَ',
        expectedReplyMl:
            'Al-ibtikar al-mustamirr yuazzizu al-tanafusiyyah — തുടർച്ചയായ നൂതനാശയം മത്സരക്ഷമത വർദ്ധിപ്പിക്കുന്നു',
        wordBank: ['الِابْتِكَارُ', 'المُسْتَمِرُّ', 'يُعَزِّزُ', 'التَّنَافُسِيَّةَ'],
        topicTag: 'Strategy',
      ),
      ChatReplyScenario(
        id: 8734,
        avatarPrompt:
            'هَلِ الِاسْتِدَامَةُ مُهِمَّةٌ لِلْمُسْتَقْبَلِ؟ (Hal al-istidamah muhimmah lil-mustaqbal?)',
        avatarPromptMl: 'ഭാവിയിലേക്ക് സുസ്ഥിരത പ്രധാനമാണോ?',
        expectedReply: 'نَعَمْ الِاسْتِدَامَةُ ضَرُورَةٌ لَا خِيَارًا',
        expectedReplyMl:
            'Naam al-istidamah darurah la khiyaran — അതെ, സുസ്ഥിരത ഒരു അനിവാര്യതയാണ്',
        wordBank: ['نَعَمْ', 'الِاسْتِدَامَةُ', 'ضَرُورَةٌ', 'لَا', 'خِيَارًا'],
        topicTag: 'Society',
      ),
      ChatReplyScenario(
        id: 8735,
        avatarPrompt:
            'مَنْ يَتَحَمَّلُ مَسْؤُولِيَّةَ التَّنْفِيذِ؟ (Man yatahammalu mas\'uliyyat al-tanfeedh?)',
        avatarPromptMl: 'നടപ്പാക്കുന്നതിന്റെ ഉത്തരവാദിത്തം ആരാണ് വഹിക്കുന്നത്?',
        expectedReply: 'الفَرِيقُ يَتَحَمَّلُ المَسْؤُولِيَّةَ الكَامِلَةَ',
        expectedReplyMl:
            "Al-fareeq yatahammalu al-mas'uliyyah al-kamilah — ടീം പൂർണ്ണ ഉത്തരവാദിത്തം വഹിക്കുന്നു",
        wordBank: ['الفَرِيقُ', 'يَتَحَمَّلُ', 'المَسْؤُولِيَّةَ', 'الكَامِلَةَ'],
        topicTag: 'Leadership',
      ),
      ChatReplyScenario(
        id: 8736,
        avatarPrompt:
            'مَا نَتِيجَةُ الِاسْتِثْمَارِ فِي التِّقْنِيَةِ؟ (Ma nateejat al-istithmar fi al-tiqniyah?)',
        avatarPromptMl: 'സാങ്കേതികവിദ്യയിലെ നിക്ഷേപത്തിന്റെ ഫലം എന്താണ്?',
        expectedReply: 'يَصْنَعُ تَأْثِيرًا إِيجَابِيًّا كَبِيرًا',
        expectedReplyMl:
            "Yasnau ta'theeran ijabiyyan kabeeran — ഇത് വലിയൊരു അനുകൂല സ്വാധീനം സൃഷ്ടിക്കുന്നു",
        wordBank: ['يَصْنَعُ', 'تَأْثِيرًا', 'إِيجَابِيًّا', 'كَبِيرًا'],
        topicTag: 'Impact',
      ),
    ],
    negativeRounds: [
      NegativeSentenceRound(
        id: 8741,
        positiveSentence: 'أَطْلَقَتِ الشَّرِكَةُ المَنَصَّةَ (Atlaqat al-sharikah al-minassah)',
        positiveSentenceMl: 'കമ്പനി പ്ലാറ്റ്‌ഫോം ലോഞ്ച് ചെയ്തു',
        negativeSentence: 'لَمْ تُطْلِقِ الشَّرِكَةُ المَنَصَّةَ',
        negativeSentenceMl:
            'Lam tutliq al-sharikah al-minassah — കമ്പനി പ്ലാറ്റ്‌ഫോം ലോഞ്ച് ചെയ്തില്ല',
        ruleTipEn: 'Use "لَمْ" + feminine present jussive (تُطْلِقْ) for past negation.',
        ruleTipMl: 'സ്ത്രീലിംഗ ഭൂതകാല നിഷേധത്തിന് "لَمْ" + تُطْلِقْ ഉപയോഗിക്കുക.',
        wordBank: ['لَمْ', 'تُطْلِقِ', 'الشَّرِكَةُ', 'المَنَصَّةَ'],
      ),
      NegativeSentenceRound(
        id: 8742,
        positiveSentence: 'نَعْتَمِدُ عَلَى التَّخْمِينِ (Na\'tamidu ala al-takhmeen)',
        positiveSentenceMl: 'ഞങ്ങൾ ഊഹത്തെ ആശ്രയിക്കുന്നു',
        negativeSentence: 'لَا نَعْتَمِدُ عَلَى التَّخْمِينِ',
        negativeSentenceMl:
            "Laa na'tamidu ala al-takhmeen — ഞങ്ങൾ ഊഹത്തെ ആശ്രയിക്കുന്നില്ല",
        ruleTipEn: 'Use "لَا" before present tense plural verbs like نَعْتَمِدُ.',
        ruleTipMl: 'വർത്തമാനകാല ക്രിയയ്ക്ക് മുന്നിൽ "لَا" ചേർക്കുക.',
        wordBank: ['لَا', 'نَعْتَمِدُ', 'عَلَى', 'التَّخْمِينِ'],
      ),
      NegativeSentenceRound(
        id: 8743,
        positiveSentence: 'سَيَتَحَمَّلُ التَّكْلِفَةَ وَحْدَهُ (Sayatahammalu al-taklifah wahdahu)',
        positiveSentenceMl: 'അവൻ ഒറ്റയ്ക്ക് ചെലവ് വഹിക്കും',
        negativeSentence: 'لَنْ يَتَحَمَّلَ التَّكْلِفَةَ وَحْدَهُ',
        negativeSentenceMl:
            'Lan yatahammala al-taklifah wahdahu — അവൻ ഒറ്റയ്ക്ക് ചെലവ് വഹിക്കില്ല',
        ruleTipEn: 'Use "لَنْ" + Fatha ending (يَتَحَمَّلَ) to negate future.',
        ruleTipMl: 'ഭാവി നിഷേധിക്കാൻ "لَنْ" + ഫത്ഹ് അവസാനം നൽകുക.',
        wordBank: ['لَنْ', 'يَتَحَمَّلَ', 'التَّكْلِفَةَ', 'وَحْدَهُ'],
      ),
      NegativeSentenceRound(
        id: 8744,
        positiveSentence: 'الِاسْتِدَامَةُ خِيَارٌ ثَانَوِيٌّ (Al-istidamah khiyar thanawi)',
        positiveSentenceMl: 'സുസ്ഥിരത ഒരു രണ്ടാംതരം തിരഞ്ഞെടുപ്പാണ്',
        negativeSentence: 'لَيْسَتِ الِاسْتِدَامَةُ خِيَارًا ثَانَوِيًّا',
        negativeSentenceMl:
            'Laysat al-istidamah khiyaran thanawiyyan — സുസ്ഥിരത ഒരു രണ്ടാംതരം തിരഞ്ഞെടുപ്പല്ല',
        ruleTipEn: 'Use "لَيْسَتْ" to negate feminine nouns like الِاسْتِدَامَةُ.',
        ruleTipMl: 'സ്ത്രീലിംഗ നാമങ്ങൾക്ക് "لَيْسَتْ" ഉപയോഗിക്കുക.',
        wordBank: ['لَيْسَتِ', 'الِاسْتِدَامَةُ', 'خِيَارًا', 'ثَانَوِيًّا'],
      ),
      NegativeSentenceRound(
        id: 8745,
        positiveSentence: 'حَلَّلَ البَيَانَاتِ أَمْسِ (Hallala al-bayanat ams)',
        positiveSentenceMl: 'അവൻ ഇന്നലെ ഡാറ്റ വിശകലനം ചെയ്തു',
        negativeSentence: 'مَا حَلَّلَ البَيَانَاتِ أَمْسِ',
        negativeSentenceMl:
            'Maa hallala al-bayanat ams — അവൻ ഇന്നലെ ഡാറ്റ വിശകലനം ചെയ്തില്ല',
        ruleTipEn: 'Use "مَا" before past tense verbs like حَلَّلَ.',
        ruleTipMl: 'ഭൂതകാല ക്രിയയ്ക്ക് മുന്നിൽ "مَا" ചേർക്കുക.',
        wordBank: ['مَا', 'حَلَّلَ', 'البَيَانَاتِ', 'أَمْسِ'],
      ),
      NegativeSentenceRound(
        id: 8746,
        positiveSentence: 'التَّأْثِيرُ مَحْدُودٌ (Al-ta\'theer mahdud)',
        positiveSentenceMl: 'സ്വാധീനം പരിമിതമാണ്',
        negativeSentence: 'لَيْسَ التَّأْثِيرُ مَحْدُودًا',
        negativeSentenceMl:
            "Laysa al-ta'theer mahdudan — സ്വാധീനം പരിമിതമല്ല",
        ruleTipEn: 'Use "لَيْسَ" for masculine nominal statements.',
        ruleTipMl: 'പുല്ലിംഗ നാമവാക്യങ്ങൾക്ക് "لَيْسَ" ഉപയോഗിക്കുക.',
        wordBank: ['لَيْسَ', 'التَّأْثِيرُ', 'مَحْدُودًا'],
      ),
    ],
    miniSpeechTopics: [
      MiniSpeechTopic(
        id: 8751,
        title: 'أَهَمِّيَّةُ الِابْتِكَار (Importance of Innovation)',
        emoji: '💡',
        passageEn:
            'الِابْتِكَارُ هُوَ المُحَرِّكُ الرَّئِيسِيُّ لِلنُّمُوِّ، فَهُوَ يَفْتَحُ أَبْوَابَ المُسْتَقْبَلِ وَيُعَزِّزُ التَّنَافُسِيَّةَ.\n'
            '(Al-ibtikar huwa al-muharrik al-raeesi lil-numuww, fahuwa yaftahu abwab al-mustaqbal wa yuazzizu al-tanafusiyyah.)',
        passageMl:
            'വളർച്ചയുടെ പ്രധാന ചാലകശക്തി നൂതനാശയമാണ്, അത് ഭാവിയുടെ വാതിലുകൾ തുറക്കുകയും മത്സരക്ഷമത വർദ്ധിപ്പിക്കുകയും ചെയ്യുന്നു.',
        speechTipEn: 'Connect smoothly with "فَهُوَ" (for it / so it).',
        speechTipMl: '"ഫഹുവ" (അതിനാൽ അത്) ഒഴുക്കോടെ ചേർക്കുക.',
      ),
      MiniSpeechTopic(
        id: 8752,
        title: 'دَوْرُ البَيَانَاتِ (Role of Data)',
        emoji: '📊',
        passageEn:
            'لَا نَتَّخِذُ القَرَارَاتِ عَشْوَائِيًّا، بَلْ نَعْتَمِدُ عَلَى تَحْلِيلِ البَيَانَاتِ لِرَفْعِ الإِنْتَاجِيَّةِ.\n'
            '(La nattakhidhu al-qararat ashwaiyyan, bal na\'tamidu ala tahlil al-bayanat liraf\' al-intajiyyah.)',
        passageMl:
            'ഞങ്ങൾ അശ്രദ്ധമായി തീരുമാനങ്ങളെടുക്കുന്നില്ല, മറിച്ച് ഉൽപ്പാദനക്ഷമത ഉയർത്താൻ ഡാറ്റ വിശകലനത്തെ ആശ്രയിക്കുന്നു.',
        speechTipEn: 'Use "بَلْ" (rather / instead) to show contrast.',
        speechTipMl: '"ബൽ" (മറിച്ച്) എന്നതിൽ അല്പം ഊന്നൽ നൽകുക.',
      ),
      MiniSpeechTopic(
        id: 8753,
        title: 'الِاسْتِدَامَةُ وَالمُجْتَمَع (Sustainability & Society)',
        emoji: '🌱',
        passageEn:
            'الِاسْتِثْمَارُ فِي الِاسْتِدَامَةِ مَسْؤُولِيَّةٌ مُجْتَمَعِيَّةٌ تَصْنَعُ تَأْثِيرًا إِيجَابِيًّا لِلْجَمِيعِ.\n'
            '(Al-istithmar fi al-istidamah mas\'uliyyah mujtama\'iyyah tasnau ta\'theeran ijabiyyan lil-jami.)',
        passageMl:
            'സുസ്ഥിരതയിലുള്ള നിക്ഷേപം എല്ലാവർക്കും അനുകൂലമായ സ്വാധീനം സൃഷ്ടിക്കുന്ന ഒരു സാമൂഹിക ഉത്തരവാദിത്തമാണ്.',
        speechTipEn: 'Articulate "الِاسْتِثْمَارُ" and "الِاسْتِدَامَةُ" clearly.',
        speechTipMl: '"അൽ-ഇസ്തിഥ്മാർ", "അൽ-ഇസ്തിദാമ" എന്നിവ വ്യക്തമായി ഉച്ചരിക്കുക.',
      ),
      MiniSpeechTopic(
        id: 8754,
        title: 'المَنَصَّاتُ الرَّقْمِيَّة (Digital Platforms)',
        emoji: '🌐',
        passageEn:
            'أَطْلَقْنَا مَنَصَّةً ذَكِيَّةً تُسَاهِمُ فِي التَّحَوُّلِ الرَّقْمِيِّ وَتُسَهِّلُ التَّوَاصُلَ مَعَ العُمَلَاءِ.\n'
            '(Atlaqna minassah dhakiyyah tusahimu fi al-tahawwul al-raqmi wa tusahhilu al-tawasul maa al-umalaa.)',
        passageMl:
            'ഡിജിറ്റൽ പരിവർത്തനത്തിന് സഹായിക്കുകയും ഉപഭോക്താക്കളുമായുള്ള ആശയവിനിമയം എളുപ്പമാക്കുകയും ചെയ്യുന്ന ഒരു സ്മാർട്ട് പ്ലാറ്റ്‌ഫോം ഞങ്ങൾ ആരംഭിച്ചു.',
        speechTipEn: 'Keep the rhythm even across تُسَاهِمُ and تُسَهِّلُ.',
        speechTipMl: 'തുസാഹിമു, തുസഹ്ഹിലു എന്നീ ക്രിയകൾ ഒരേ താളത്തിൽ പറയുക.',
      ),
      MiniSpeechTopic(
        id: 8755,
        title: 'قُوَّةُ الشَّرَاكَات (Power of Partnerships)',
        emoji: '🤝',
        passageEn:
            'الشَّرَاكَاتُ الإِسْتْرَاتِيجِيَّةُ تَجْمَعُ الخِبْرَاتِ وَتُضَاعِفُ فُرَصَ النَّجَاحِ فِي الأَسْوَاقِ العَالَمِيَّةِ.\n'
            '(Al-sharakat al-istratijiyyah tajmau al-khibirat wa tudaifu furas al-najah fi al-aswaq al-alamiyyah.)',
        passageMl:
            'തന്ത്രപരമായ പങ്കാളിത്തങ്ങൾ അനുഭവസമ്പത്ത് ഒരുമിപ്പിക്കുകയും ആഗോള വിപണികളിൽ വിജയസാധ്യത ഇരട്ടിയാക്കുകയും ചെയ്യുന്നു.',
        speechTipEn: 'Pause briefly after الإِسْتْرَاتِيجِيَّةُ.',
        speechTipMl: 'അൽ-ഇസ്ത്രാതീജിയ്യ കഴിഞ്ഞു ചെറിയൊരു ഇടവേള നൽകുക.',
      ),
    ],
    grammarTimelines: [
      VerbTimelineItem(
        id: 8761,
        baseVerb: 'يُسَاهِمُ فِي • يُعَزِّزُ',
        meaningMl: 'Executive Impact Verbs — Contributes to • Enhances',
        past: 'سَاهَمَ فِي',
        present: 'يُسَاهِمُ فِي',
        future: 'سَيُعَزِّزُ',
        pastLabel: 'Contributed',
        presentLabel: 'Contributes',
        futureLabel: 'Will Enhance',
        pastSentence: 'سَاهَمَ فِي التَّطْوِيرِ (Sahama fi al-tatweer)',
        presentSentence: 'يُسَاهِمُ فِي الإِنْتَاجِيَّةِ (Yusahimu fi al-intajiyyah)',
        futureSentence: 'سَيُعَزِّزُ التَّنَافُسِيَّةَ (Sayuazzizu al-tanafusiyyah)',
        rhythmChant: 'سَاهَمَ فِي → يُسَاهِمُ فِي → سَيُعَزِّزُ',
        grammarTrapMl: 'سَاهَمَ requires فِي + noun; عَزَّزَ takes a direct object!',
      ),
      VerbTimelineItem(
        id: 8762,
        baseVerb: 'عَبْرَ • بِفَضْلِ • لِأَجْلِ',
        meaningMl: 'Strategic Prepositions — Via • Thanks to • For the sake of',
        past: 'بِفَضْلِ',
        present: 'عَبْرَ',
        future: 'لِأَجْلِ',
        pastLabel: 'Credit',
        presentLabel: 'Channel/Method',
        futureLabel: 'Goal',
        pastSentence: 'بِفَضْلِ الِابْتِكَارِ نَجَحْنَا (Bifadl al-ibtikar)',
        presentSentence: 'عَبْرَ المَنَصَّةِ الرَّقْمِيَّةِ (Abra al-minassah)',
        futureSentence: 'نَعْمَلُ لِأَجْلِ الِاسْتِدَامَةِ (Liajl al-istidamah)',
        rhythmChant: 'بِفَضْلِ → عَبْرَ → لِأَجْلِ',
        grammarTrapMl: 'All three put the following noun in the genitive (-i ending).',
      ),
      VerbTimelineItem(
        id: 8763,
        baseVerb: 'لَا... بَلْ...',
        meaningMl: 'Contrastive Correction — Not X, rather Y',
        past: 'لَمْ نَتَوَقَّفْ بَلْ',
        present: 'لَا نَخْمِنُ بَلْ',
        future: 'لَنْ نَتَرَدَّدَ بَلْ',
        pastLabel: 'Past Contrast',
        presentLabel: 'Present Contrast',
        futureLabel: 'Future Contrast',
        pastSentence: 'لَمْ نَتَوَقَّفْ بَلْ وَاصَلْنَا (Bal wasalna)',
        presentSentence: 'لَا نَخْمِنُ بَلْ نُحَلِّلُ البَيَانَاتِ (Bal nuhallilu)',
        futureSentence: 'لَنْ نَتَرَدَّدَ بَلْ سَنَبْتَكِرُ (Bal sanabtakiru)',
        rhythmChant: 'لَا / لَمْ / لَنْ ... بَلْ ...',
        grammarTrapMl: 'Use بَلْ ("rather") to pivot from a negation to a strong positive!',
      ),
      VerbTimelineItem(
        id: 8764,
        baseVerb: 'مَصْدَرُ الإِسْتِفْعَال (اِسْتِثْمَار / اِسْتِدَامَة)',
        meaningMl: 'Form X Nouns — Isti- pattern for concepts',
        past: 'اِسْتَثْمَرَ',
        present: 'يَسْتَثْمِرُ',
        future: 'اِسْتِثْمَارٌ',
        pastLabel: 'Past Verb',
        presentLabel: 'Present Verb',
        futureLabel: 'Masdar (Noun)',
        pastSentence: 'اِسْتَثْمَرَ فِي التِّقْنِيَةِ (Istathmara)',
        presentSentence: 'يَسْتَثْمِرُ فِي الشَّبَابِ (Yastathmiru)',
        futureSentence: 'الِاسْتِثْمَارُ مُثْمِرٌ (Al-istithmar muthmir)',
        rhythmChant: 'اِسْتَفْعَلَ → يَسْتَفْعِلُ → اِسْتِفْعَال',
        grammarTrapMl: 'اِسْتَـ verbs form concepts like اِسْتِثْمَار (investment) and اِسْتِدَامَة (sustainability).',
      ),
    ],
    secretKey: SecretKeyMnemonic(
      day: 87,
      code: 'يُسَاهِمُ فِي (Contributes to) + عَبْرَ (Via) + بِشَكْلٍ مَلْحُوظ (Significantly)',
      topic: 'The Executive Impact Formula',
      breakdown:
          'State action (يُسَاهِمُ فِي) → Name the channel (عَبْرَ المَنَصَّةِ) → Quantify impact (بِشَكْلٍ مَلْحُوظ)',
      exampleEn:
          'يُسَاهِمُ التَّحَوُّلُ الرَّقْمِيُّ عَبْرَ المَنَصَّاتِ الذَّكِيَّةِ فِي رَفْعِ الإِنْتَاجِيَّةِ بِشَكْلٍ مَلْحُوظ!',
      tipMl:
          'സംഭാവന (يُسَاهِمُ فِي) + മാർഗ്ഗം (عَبْرَ) + ഫലം (بِشَكْلٍ مَلْحُوظ) — ഇതാണ് Day 87 എക്സിക്യൂട്ടീവ് കീ!',
      color: Color(0xFF38BDF8),
    ),
    secretDrills: [
      (
        q: '1. Which Arabic word means "Innovation"?',
        opts: ['اِبْتِكَار (Ibtikar)', 'اِسْتِدَامَة (Istidamah)', 'بَيَانَات (Bayanat)', 'مَنَصَّة (Minassah)'],
        ans: 0
      ),
      (
        q: '2. What does "بِشَكْلٍ مَلْحُوظ" mean?',
        opts: ['Noticeably / Significantly', 'Slowly', 'Secretly', 'Rarely'],
        ans: 0
      ),
      (
        q: '3. Which word means "Sustainability"?',
        opts: ['اِسْتِدَامَة (Istidamah)', 'اِسْتِثْمَار (Istithmar)', 'إِنْتَاجِيَّة (Intajiyyah)', 'تَنَافُسِيَّة (Tanafusiyyah)'],
        ans: 0
      ),
      (
        q: '4. Which preposition follows "يُسَاهِمُ" (contributes)?',
        opts: ['فِي (fi)', 'مِنْ (min)', 'عَلَى (ala)', 'إِلَى (ila)'],
        ans: 0
      ),
      (
        q: '5. What does "عَبْرَ" (Abra) mean?',
        opts: ['Via / Through', 'Against', 'Before', 'Without'],
        ans: 0
      ),
      (
        q: '6. Which word means "Productivity"?',
        opts: ['إِنْتَاجِيَّة (Intajiyyah)', 'مَسْؤُولِيَّة (Mas\'uliyyah)', 'تَحَوُّل (Tahawwul)', 'تَأْثِير (Ta\'theer)'],
        ans: 0
      ),
      (
        q: '7. What is the Masdar (verbal noun) of "اِسْتَثْمَرَ"?',
        opts: ['اِسْتِثْمَار (Istithmar)', 'ثَمَرَة (Thamarah)', 'مُسْتَثْمِر (Mustathmir)', 'تَثْمِير (Tathmeer)'],
        ans: 0
      ),
      (
        q: '8. What does "ضَرُورَةً لَا خِيَارًا" mean?',
        opts: ['A necessity, not an option', 'An option, not a need', 'A problem without solution', 'A temporary plan'],
        ans: 0
      ),
    ],
    houseAttackQuestions: [
      HouseShieldQuestion(
        id: 'ar87_atk_1',
        question: 'Which phrase means "We rely on data analysis"?',
        options: [
          'نَعْتَمِدُ عَلَى تَحْلِيلِ البَيَانَاتِ',
          'نُطْلِقُ مَنَصَّةً رَقْمِيَّةً',
          'نَسْتَثْمِرُ فِي السَّفَرِ',
          'نَتَحَمَّلُ التَّكْلِفَةَ',
        ],
        correctIndex: 0,
        explanation: 'نَعْتَمِدُ عَلَى تَحْلِيلِ البَيَانَاتِ means "We rely on data analysis".',
        category: 'phrase',
        trapType: 'phrase_bridge',
        gameFormat: 'chat_reply',
      ),
      HouseShieldQuestion(
        id: 'ar87_atk_2',
        question: 'Choose the correct negation of "أَطْلَقَتِ الشَّرِكَةُ المَنَصَّةَ":',
        options: [
          'لَمْ تُطْلِقِ الشَّرِكَةُ المَنَصَّةَ',
          'لَمْ أَطْلَقَتِ الشَّرِكَةُ المَنَصَّةَ',
          'لَنْ تُطْلِقِ الشَّرِكَةُ المَنَصَّةَ',
          'لَيْسَ الشَّرِكَةُ المَنَصَّةَ',
        ],
        correctIndex: 0,
        explanation: 'Past feminine negation uses لَمْ + تُطْلِقْ (jussive).',
        category: 'grammar',
        trapType: 'grammar_sentry',
        gameFormat: 'negative_builder',
      ),
      HouseShieldQuestion(
        id: 'ar87_atk_3',
        question: 'What is the present tense of "سَاهَمَ" (He contributed)?',
        options: ['يُسَاهِمُ (Yusahimu)', 'يَسْهَمُ', 'يَتَسَاهَمُ', 'مُسَاهِمٌ'],
        correctIndex: 0,
        explanation: 'Form III verb سَاهَمَ conjugates to يُسَاهِمُ.',
        category: 'tense',
        trapType: 'tense_fortress',
        gameFormat: 'verb_timeline',
      ),
      HouseShieldQuestion(
        id: 'ar87_atk_4',
        question: 'What does "تَنَافُسِيَّة" (Tanafusiyyah) mean?',
        options: ['Competitiveness', 'Sustainability', 'Responsibility', 'Transformation'],
        correctIndex: 0,
        explanation: 'تَنَافُسِيَّة means competitiveness.',
        category: 'vocab',
        trapType: 'vocab_gate',
        gameFormat: 'sentence_builder',
      ),
      HouseShieldQuestion(
        id: 'ar87_atk_5',
        question: 'Which connector pivots from negation to a positive alternative ("rather")?',
        options: ['بَلْ (Bal)', 'عَبْرَ (Abra)', 'بِفَضْلِ (Bifadl)', 'قَيْدَ (Qayd)'],
        correctIndex: 0,
        explanation: 'بَلْ means "rather / instead" after a negation.',
        category: 'grammar',
        trapType: 'grammar_sentry',
        gameFormat: 'chat_reply',
      ),
      HouseShieldQuestion(
        id: 'ar87_atk_6',
        question: 'Which Arabic word means "Platform"?',
        options: ['مَنَصَّة (Minassah)', 'بَيَانَات (Bayanat)', 'شَرَاكَة (Sharakah)', 'طَلَاقَة (Talaqah)'],
        correctIndex: 0,
        explanation: 'مَنَصَّة means platform.',
        category: 'vocab',
        trapType: 'vocab_gate',
        gameFormat: 'sentence_builder',
      ),
    ],
  );

  // ===========================================================================
  // DAY 88: MASTERY SYNTHESIS: GRAMMAR & IDIOMS (إتقان القواعد والتعبيرات)
  // ===========================================================================
  static const ArabicDayUiBundle day88 = ArabicDayUiBundle(
    day: 88,
    step1Title: 'Grammar & Idioms Spelling',
    step3Title: 'Mastery Idioms & Connectors',
    step11Title: 'Day 88 Secret Key: Idafa, Conditionals & Idioms',
    step13Title: 'Mastery Syntax Synthesis',
    spellingWords: [
      EssentialWordModel(
        word: 'تعبير',
        phonetic: "ta'beer  •  /taʕ-beer/",
        color: Color(0xFFA855F7),
        meaningMl: 'പ്രയോഗം / ആവിഷ്കാരം (Expression / Idiom)',
        hindiMeaning: 'अभिव्यक्ति / मुहावरा',
        tamilMeaning: 'வெளிப்பாடு / மரபுத்தொடர்',
        teluguMeaning: 'వ్యక్తీకరణ / జాతీయం',
        kannadaMeaning: 'ಅಭಿವ್ಯಕ್ತಿ / ನುಡಿಗಟ್ಟು',
        exampleSentence:
            "Hadha ta'beer arabi fasih (This is an eloquent Arabic expression).",
      ),
      EssentialWordModel(
        word: 'سياق',
        phonetic: 'siyaq  •  /si-yaaq/',
        color: Color(0xFF38BDF8),
        meaningMl: 'സന്ദർഭം (Context)',
        hindiMeaning: 'संदर्भ / प्रसंग',
        tamilMeaning: 'சூழல் / பின்னணி',
        teluguMeaning: 'సందర్భం',
        kannadaMeaning: 'ಸಂದರ್ಭ',
        exampleSentence:
            'Nafhamu al-ma\'na min al-siyaq (We understand the meaning from context).',
      ),
      EssentialWordModel(
        word: 'بلاغة',
        phonetic: 'balaghah  •  /ba-laa-ghah/',
        color: Color(0xFFF59E0B),
        meaningMl: 'വാക്ചാതുര്യം / സാഹിത്യഭംഗി (Eloquence / Rhetoric)',
        hindiMeaning: 'वाक्पटुता / अलंकार',
        tamilMeaning: 'சொல்வளம் / இலக்கிய நயம்',
        teluguMeaning: 'వాక్చాతుర్యం',
        kannadaMeaning: 'ವಾಕ್ಚಾತುರ್ಯ',
        exampleSentence:
            'Al-ijaz min usus al-balaghah (Brevity is one of the pillars of eloquence).',
      ),
      EssentialWordModel(
        word: 'شرط',
        phonetic: 'shart  •  /shart/',
        color: Color(0xFF10B981),
        meaningMl: 'നിബന്ധന / ഉപാധി (Condition)',
        hindiMeaning: 'शर्त',
        tamilMeaning: 'நிபந்தனை',
        teluguMeaning: 'షరతు',
        kannadaMeaning: 'ಷರತ್ತು',
        exampleSentence:
            'Uslub al-shart yarbitu al-sabab bil-nateejah (Conditional style links cause and result).',
      ),
      EssentialWordModel(
        word: 'إضافة',
        phonetic: 'idafah  •  /i-daa-fah/',
        color: Color(0xFFEC4899),
        meaningMl: 'കൂട്ടിച്ചേർക്കൽ / ഇളാഫ (Possessive / Addition)',
        hindiMeaning: 'जोड़ / संबंध कारक',
        tamilMeaning: 'சேர்க்கை / உடைமைத் தொடர்',
        teluguMeaning: 'చేరిక / సంబంధం',
        kannadaMeaning: 'ಸೇರ್ಪಡೆ / ಸಂಬಂಧ',
        exampleSentence:
            'Al-idafah tarbitu bayna ismayn (Idafah links two nouns together).',
      ),
      EssentialWordModel(
        word: 'تشبيه',
        phonetic: 'tashbeeh  •  /tash-beeh/',
        color: Color(0xFF06B6D4),
        meaningMl: 'ഉപമ (Simile / Metaphor)',
        hindiMeaning: 'उपमा / तुलना',
        tamilMeaning: 'உவமை',
        teluguMeaning: 'ఉపమానం',
        kannadaMeaning: 'ಉಪಮೆ',
        exampleSentence:
            'Istakhdama al-katib tashbeehan jameelan (The writer used a beautiful simile).',
      ),
      EssentialWordModel(
        word: 'مثل',
        phonetic: 'mathal  •  /ma-thal/',
        color: Color(0xFF6366F1),
        meaningMl: 'പഴഞ്ചൊല്ല് / ഉദാഹരണം (Proverb / Example)',
        hindiMeaning: 'कहावत / उदाहरण',
        tamilMeaning: 'பழமொழி / உதாரணம்',
        teluguMeaning: 'సామెత / ఉదాహరణ',
        kannadaMeaning: 'ಗಾದೆ / ಉದಾಹರಣೆ',
        exampleSentence:
            'Al-mathal al-arabi yahmilu hikmah (The Arabic proverb carries wisdom).',
      ),
      EssentialWordModel(
        word: 'دقة',
        phonetic: 'diqqah  •  /diq-qah/',
        color: Color(0xFF14B8A6),
        meaningMl: 'കൃത്യത (Precision / Accuracy)',
        hindiMeaning: 'सटीकता / शुद्धता',
        tamilMeaning: 'துல்லியம்',
        teluguMeaning: 'ఖచ్చితత్వం',
        kannadaMeaning: 'ನಿಖರತೆ',
        exampleSentence:
            'Ikhtiyar al-kalimat yazeedu al-diqqah (Word choice increases precision).',
      ),
      EssentialWordModel(
        word: 'صياغة',
        phonetic: 'siyaghah  •  /si-yaa-ghah/',
        color: Color(0xFFF97316),
        meaningMl: 'വാക്യഘടന / രൂപപ്പെടുത്തൽ (Formulation / Phrasing)',
        hindiMeaning: 'निर्माण / वाक्य-रचना',
        tamilMeaning: 'வாக்கிய அமைப்பு',
        teluguMeaning: 'వాక్య నిర్మాణం',
        kannadaMeaning: 'ವಾಕ್ಯ ರಚನೆ',
        exampleSentence:
            'Siyaghat al-jumlah sahihah wa salisah (The phrasing of the sentence is correct and smooth).',
      ),
      EssentialWordModel(
        word: 'استنتاج',
        phonetic: 'istintaj  •  /is-tin-taaj/',
        color: Color(0xFF8B5CF6),
        meaningMl: 'നിഗമനം (Conclusion / Deduction)',
        hindiMeaning: 'निष्कर्ष',
        tamilMeaning: 'முடிவு / அனுமானம்',
        teluguMeaning: 'ముగింపు / నిర్ధారణ',
        kannadaMeaning: 'ತೀರ್ಮಾನ',
        exampleSentence:
            'Hadha istintaj mantiqi jiddan (This is a very logical conclusion).',
      ),
    ],
    sentenceRounds: [
      SentenceChallengeRound(
        id: 8801,
        sentence: 'مَنْ يَجْتَهِدْ فِي التَّعَلُّمِ يَحْصُدْ ثَمَرَةَ النَّجَاحِ',
        translationMl:
            'Man yajtahid fi al-taallum yahsud thamarat al-najah — പഠനത്തിൽ ആര് കഠിനാധ്വാനം ചെയ്യുന്നുവോ അവൻ വിജയത്തിന്റെ ഫലം കൊയ്യും',
        translationHi:
            'Man yajtahid fi al-taallum yahsud thamarat al-najah — जो सीखने में मेहनत करता है, वह सफलता का फल पाता है',
        translationTa:
            'Man yajtahid fi al-taallum yahsud thamarat al-najah — கற்றலில் யார் கடினமாக உழைக்கிறார்களோ அவர்கள் வெற்றியின் பலனை அறுவடை செய்வார்கள்',
        hint:
            'Man yajtahid fi al-taallum yahsud thamarat al-najah — Whoever strives in learning reaps the fruit of success',
        tiles: [
          SentenceTileData(
              id: 'd88_1_1',
              word: 'مَنْ يَجْتَهِدْ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd88_1_2',
              word: 'فِي التَّعَلُّمِ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd88_1_3',
              word: 'يَحْصُدْ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd88_1_4',
              word: 'ثَمَرَةَ النَّجَاحِ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 8802,
        sentence: 'الْوَقْتُ كَالسَّيْفِ إِنْ لَمْ تَقْطَعْهُ قَطَعَكَ',
        translationMl:
            'Al-waqt kal-sayf in lam taqta\'hu qataaka — സമയം വാളുപോലെയാണ്, നീ അതിനെ മുറിച്ചില്ലെങ്കിൽ അത് നിന്നെ മുറിക്കും',
        translationHi:
            'Al-waqt kal-sayf in lam taqta\'hu qataaka — समय तलवार की तरह है, यदि तुम उसे नहीं काटोगे तो वह तुम्हें काट देगा',
        translationTa:
            'Al-waqt kal-sayf in lam taqta\'hu qataaka — நேரம் வாளைப் போன்றது, நீ அதை வெட்டாவிட்டால் அது உன்னை வெட்டிவிடும்',
        hint:
            'Al-waqt kal-sayf in lam taqta\'hu qataaka — Time is like a sword; if you do not cut it, it cuts you',
        tiles: [
          SentenceTileData(
              id: 'd88_2_1',
              word: 'الْوَقْتُ كَالسَّيْفِ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd88_2_2',
              word: 'إِنْ لَمْ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd88_2_3',
              word: 'تَقْطَعْهُ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd88_2_4',
              word: 'قَطَعَكَ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 8803,
        sentence: 'يَدٌ وَاحِدَةٌ لَا تُصَفِّقُ فِي العَمَلِ الجَمَاعِيِّ',
        translationMl:
            'Yadun wahidah la tusaffiqu fi al-amal al-jamai — കൂട്ടായ പ്രവർത്തനത്തിൽ ഒരു കൈ കൊണ്ട് കയ്യടിക്കാൻ കഴിയില്ല',
        translationHi:
            'Yadun wahidah la tusaffiqu fi al-amal al-jamai — सामूहिक कार्य में एक हाथ से ताली नहीं बजती',
        translationTa:
            'Yadun wahidah la tusaffiqu fi al-amal al-jamai — கூட்டு முயற்சியில் ஒரு கையால் தட்ட முடியாது',
        hint:
            'Yadun wahidah la tusaffiqu fi al-amal al-jamai — One hand cannot clap in teamwork',
        tiles: [
          SentenceTileData(
              id: 'd88_3_1',
              word: 'يَدٌ وَاحِدَةٌ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd88_3_2',
              word: 'لَا تُصَفِّقُ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd88_3_3',
              word: 'فِي العَمَلِ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd88_3_4',
              word: 'الجَمَاعِيِّ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 8804,
        sentence: 'بِحَسَبِ السِّيَاقِ تَتَغَيَّرُ صِيَاغَةُ الجُمْلَةِ',
        translationMl:
            'Bihasab al-siyaq tataghayyaru siyaghat al-jumlah — സന്ദർഭത്തിനനുസരിച്ച് വാക്യത്തിന്റെ ഘടന മാറുന്നു',
        translationHi:
            'Bihasab al-siyaq tataghayyaru siyaghat al-jumlah — संदर्भ के अनुसार वाक्य की संरचना बदलती है',
        translationTa:
            'Bihasab al-siyaq tataghayyaru siyaghat al-jumlah — சூழலுக்கு ஏற்ப வாக்கிய அமைப்பு மாறுகிறது',
        hint:
            'Bihasab al-siyaq tataghayyaru siyaghat al-jumlah — Depending on context, sentence phrasing changes',
        tiles: [
          SentenceTileData(
              id: 'd88_4_1',
              word: 'بِحَسَبِ السِّيَاقِ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd88_4_2',
              word: 'تَتَغَيَّرُ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd88_4_3',
              word: 'صِيَاغَةُ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd88_4_4',
              word: 'الجُمْلَةِ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 8805,
        sentence: 'مَهْمَا كَانَتِ الصُّعُوبَةُ فَالْحَلُّ مُمْكِنٌ بِالإِصْرَارِ',
        translationMl:
            'Mahma kanat al-suubah fal-hall mumkin bil-israr — ബുദ്ധിമുട്ട് എന്തുതന്നെയായാലും നിശ്ചയദാർഢ്യത്തിലൂടെ പരിഹാരം സാധ്യമാണ്',
        translationHi:
            'Mahma kanat al-suubah fal-hall mumkin bil-israr — कठिनाई चाहे जो भी हो, दृढ़ संकल्प से समाधान संभव है',
        translationTa:
            'Mahma kanat al-suubah fal-hall mumkin bil-israr — சிரமம் எதுவாக இருந்தாலும், உறுதியால் தீர்வு சாத்தியம்',
        hint:
            'Mahma kanat al-suubah fal-hall mumkin bil-israr — Whatever the difficulty, a solution is possible with persistence',
        tiles: [
          SentenceTileData(
              id: 'd88_5_1',
              word: 'مَهْمَا كَانَتِ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd88_5_2',
              word: 'الصُّعُوبَةُ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd88_5_3',
              word: 'فَالْحَلُّ مُمْكِنٌ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd88_5_4',
              word: 'بِالإِصْرَارِ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
    ],
    vocabCheckpoints: [
      {
        'word': 'تَعْبِير',
        'meaningEn': "Ta'beer — Expression / Idiom",
        'meaningMl': 'തഅ്ബീർ — പ്രയോഗം',
        'meaningNative': "Ta'beer — പ്രയോഗം",
        'emoji': '💬',
        'sentence': 'هَذَا تَعْبِيرٌ مَجَازِيٌّ رَائِع (Hadha ta\'beer majazi rai)',
        'sentenceMl': 'ഇതൊരു മനോഹരമായ ആലങ്കാരിക പ്രയോഗമാണ്'
      },
      {
        'word': 'سِيَاق',
        'meaningEn': 'Siyaq — Context',
        'meaningMl': 'സിയാഖ് — സന്ദർഭം',
        'meaningNative': 'Siyaq — സന്ദർഭം',
        'emoji': '🧩',
        'sentence': 'خَارِجَ السِّيَاقِ يَتَغَيَّرُ المَعْنَى (Kharij al-siyaq yataghayyaru al-ma\'na)',
        'sentenceMl': 'സന്ദർഭത്തിന് പുറത്ത് അർത്ഥം മാറുന്നു'
      },
      {
        'word': 'بَلَاغَة',
        'meaningEn': 'Balaghah — Eloquence / Rhetoric',
        'meaningMl': 'ബലാഗ — വാക്ചാതുര്യം',
        'meaningNative': 'Balaghah — വാക്ചാതുര്യം',
        'emoji': '📜',
        'sentence': 'تَعَلَّمْنَا أَسْرَارَ البَلَاغَة (Taallamna asrar al-balaghah)',
        'sentenceMl': 'ഞങ്ങൾ വാക്ചാതുര്യത്തിന്റെ രഹസ്യങ്ങൾ പഠിച്ചു'
      },
      {
        'word': 'شَرْط',
        'meaningEn': 'Shart — Condition',
        'meaningMl': 'ശർത്ത് — നിബന്ധന',
        'meaningNative': 'Shart — നിബന്ധന',
        'emoji': '⚖️',
        'sentence': 'لِكُلِّ اتِّفَاقٍ شَرْطٌ وَاضِح (Likulli ittifaq shart wadih)',
        'sentenceMl': 'ഓരോ കരാറിനും വ്യക്തമായ നിബന്ധനയുണ്ട്'
      },
      {
        'word': 'إِضَافَة',
        'meaningEn': 'Idafah — Possessive construct / Addition',
        'meaningMl': 'ഇളാഫ — സംബന്ധ രൂപം',
        'meaningNative': 'Idafah — കൂട്ടിച്ചേർക്കൽ',
        'emoji': '🔗',
        'sentence': 'تَرْكِيبُ الإِضَافَةِ دَقِيقٌ جِدًّا (Tarkeeb al-idafah daqeeq jiddan)',
        'sentenceMl': 'ഇളാഫ ഘടന വളരെ കൃത്യമാണ്'
      },
      {
        'word': 'تَشْبِيه',
        'meaningEn': 'Tashbeeh — Simile',
        'meaningMl': 'തശ്ബീഹ് — ഉപമ',
        'meaningNative': 'Tashbeeh — ഉപമ',
        'emoji': '🎨',
        'sentence': 'التَّشْبِيهُ يُقَرِّبُ الصُّورَةَ (Al-tashbeeh yuqarribu al-surah)',
        'sentenceMl': 'ഉപമ ആശയത്തെ കൂടുതൽ വ്യക്തമാക്കുന്നു'
      },
      {
        'word': 'مَثَل',
        'meaningEn': 'Mathal — Proverb / Example',
        'meaningMl': 'മഥൽ — പഴഞ്ചൊല്ല്',
        'meaningNative': 'Mathal — പഴഞ്ചൊല്ല്',
        'emoji': '🏺',
        'sentence': 'يَقُولُ المَثَلُ: الصَّبْرُ مِفْتَاحُ الفَرَج (Yaqulu al-mathal...)',
        'sentenceMl': 'പഴഞ്ചൊല്ല് പറയുന്നു: ക്ഷമയാണ് ആശ്വാസത്തിന്റെ താക്കോൽ'
      },
      {
        'word': 'دِقَّة',
        'meaningEn': 'Diqqah — Precision / Accuracy',
        'meaningMl': 'ദിഖ്ഖ — കൃത്യത',
        'meaningNative': 'Diqqah — കൃത്യത',
        'emoji': '🎯',
        'sentence': 'نَصِيغُ الأَفْكَارَ بِدِقَّة (Naseeghu al-afkar bidiqqah)',
        'sentenceMl': 'നാം ആശയങ്ങൾ കൃത്യതയോടെ രൂപപ്പെടുത്തുന്നു'
      },
      {
        'word': 'صِيَاغَة',
        'meaningEn': 'Siyaghah — Phrasing / Formulation',
        'meaningMl': 'സിയാഗ — വാക്യഘടന',
        'meaningNative': 'Siyaghah — രൂപപ്പെടുത്തൽ',
        'emoji': '✍️',
        'sentence': 'أَعَدْتُ صِيَاغَةَ الفِقْرَةِ (A\'adtu siyaghat al-fiqrah)',
        'sentenceMl': 'ഞാൻ ഖണ്ഡിക വീണ്ടും എഴുതി'
      },
      {
        'word': 'اِسْتِنْتَاج',
        'meaningEn': 'Istintaj — Conclusion / Inference',
        'meaningMl': 'ഇസ്തിന്താജ് — നിഗമനം',
        'meaningNative': 'Istintaj — നിഗമനം',
        'emoji': '🧠',
        'sentence': 'وَصَلْنَا إِلَى اسْتِنْتَاجٍ مُهِمّ (Wasalna ila istintaj muhimm)',
        'sentenceMl': 'ഞങ്ങൾ ഒരു പ്രധാന നിഗമനത്തിലെത്തി'
      },
      {
        'word': 'بَيْتُ القَصِيد',
        'meaningEn': 'Bayt al-Qaseed — The core point / Essence',
        'meaningMl': 'ബൈത്തുൽ ഖസീദ് — കാതലായ കാര്യം',
        'meaningNative': 'Bayt al-Qaseed — പ്രധാന ആശയം',
        'emoji': '💎',
        'sentence': 'هَذَا هُوَ بَيْتُ القَصِيدِ (Hadha huwa bayt al-qaseed)',
        'sentenceMl': 'ഇതാണ് കാര്യത്തിന്റെ കാതൽ'
      },
      {
        'word': 'عَلَى قَدَمٍ وَسَاق',
        'meaningEn': 'Ala qadamin wa saq — In full swing',
        'meaningMl': 'അലാ ഖദമിൻ വ സാഖ് — തകൃതിയായി നടക്കുന്നു',
        'meaningNative': 'Ala qadamin wa saq — തകൃതിയായി',
        'emoji': '🔥',
        'sentence': 'تَجْرِي التَّحْضِيرَاتُ عَلَى قَدَمٍ وَسَاق (Tajri al-tahdeerat...)',
        'sentenceMl': 'തയ്യാറെടുപ്പുകൾ തകൃതിയായി നടക്കുന്നു'
      },
    ],
    spokenPlan: DaySpokenSimulatorPlan(
      day: 88,
      topicTitle: 'Spoken Arabic — Day 88 Mastery Synthesis: Grammar & Idioms',
      topicTitleMl: 'സ്പോക്കൺ അറബിക് — ദിവസം 88 വ്യാകരണവും ശൈലികളും',
      scenarioContext:
          'Weave authentic Arabic proverbs, idioms, and conditional structures into natural high-level dialogue!',
      exchanges: [
        SpokenDialogueExchange(
          stepIndex: 1,
          avatarPrompt:
              'مَا مَعْنَى المَثَلِ: يَدٌ وَاحِدَةٌ لَا تُصَفِّقُ؟ (Ma ma\'na al-mathal: yadun wahidah la tusaffiqu?)',
          avatarPromptMl: 'ഒരു കൈ കൊണ്ട് കയ്യടിക്കാൻ കഴിയില്ല എന്ന പഴഞ്ചൊല്ലിന്റെ അർത്ഥം എന്താണ്?',
          responseOptions: [
            'يَعْنِي أَنَّ النَّجَاحَ يَحْتَاجُ إِلَى التَّعَاوُنِ وَالعَمَلِ الجَمَاعِيِّ (Ya\'ni anna al-najah yahtaju ila al-taawun wal-amal al-jamai)',
            'المَطْبَخُ فِي الطَّابَقِ الأَوَّلِ (Al-matbakh fi al-tabiq al-awwal)',
            'أَشْرَبُ المَاءَ البَارِدَ (Ashrabu al-maa al-barid)',
          ],
          bestResponseIndex: 0,
          speechTip: 'Explain idioms clearly using "يَعْنِي أَنَّ..." (It means that...).',
        ),
        SpokenDialogueExchange(
          stepIndex: 2,
          avatarPrompt:
              'مَا بَيْتُ القَصِيدِ فِي حَدِيثِنَا اليَوْمَ؟ (Ma bayt al-qaseed fi hadeethina al-yawm?)',
          avatarPromptMl: 'ഇന്നത്തെ നമ്മുടെ സംസാരത്തിലെ കാതലായ കാര്യം എന്താണ്?',
          responseOptions: [
            'بَيْتُ القَصِيدِ هُوَ أَنَّ الإِتْقَانَ يَأْتِي بِالْمُمَارَسَةِ (Bayt al-qaseed huwa anna al-itqan ya\'ti bil-mumarasah)',
            'أُحِبُّ القِرَاءَةَ فِي المَسَاءِ (Uhibbu al-qiraah fi al-masaa)',
            'الْحَقِيبَةُ ثَقِيلَةٌ قَلِيلًا (Al-haqeebah thaqeelah qaleelan)',
          ],
          bestResponseIndex: 0,
          speechTip: '"بَيْتُ القَصِيدِ" (the essence/heart of the matter) elevates your Arabic instantly!',
        ),
        SpokenDialogueExchange(
          stepIndex: 3,
          avatarPrompt:
              'كَيْفَ تَصِفُ التَّحْضِيرَاتِ لِلْمُؤْتَمَرِ؟ (Kayfa tasifu al-tahdeerat lil-mu\'tamar?)',
          avatarPromptMl: 'കോൺഫറൻസിനായുള്ള തയ്യാറെടുപ്പുകളെ നീ എങ്ങനെ വിവരിക്കും?',
          responseOptions: [
            'تَجْرِي التَّحْضِيرَاتُ عَلَى قَدَمٍ وَسَاقٍ وَبِدِقَّةٍ عَالِيَةٍ (Tajri al-tahdeerat ala qadamin wa saq wa bidiqqah aliyah)',
            'السَّيَّارَةُ الحَمْرَاءُ سَرِيعَةٌ (Al-sayyarah al-hamraa sareeah)',
            'نِمْتُ مُبَكِّرًا أَمْسِ (Nimtu mubakkiran ams)',
          ],
          bestResponseIndex: 0,
          speechTip: '"عَلَى قَدَمٍ وَسَاقٍ" = Actively / In full swing.',
        ),
        SpokenDialogueExchange(
          stepIndex: 4,
          avatarPrompt:
              'مَا نَتِيجَةُ مَنْ يَجْتَهِدْ فِي التَّعَلُّمِ؟ (Ma nateejat man yajtahid fi al-taallum?)',
          avatarPromptMl: 'പഠനത്തിൽ കഠിനാധ്വാനം ചെയ്യുന്നവന് എന്ത് ഫലം ലഭിക്കും?',
          responseOptions: [
            'مَنْ يَجْتَهِدْ يَحْصُدْ ثَمَرَةَ النَّجَاحِ وَالتَّفَوُّقِ (Man yajtahid yahsud thamarat al-najah wal-tafawwuq)',
            'المَدِينَةُ جَمِيلَةٌ فِي الشِّتَاءِ (Al-madinah jameelah fi al-shitaa)',
            'اشْتَرَيْتُ تَذْكِرَةَ العَوْدَةِ (Ishtaraytu tadhkirat al-awdah)',
          ],
          bestResponseIndex: 0,
          speechTip: 'Notice both conditional verbs take sukun (jussive): يَجْتَهِدْ ... يَحْصُدْ.',
        ),
        SpokenDialogueExchange(
          stepIndex: 5,
          avatarPrompt:
              'كَيْفَ نَفْهَمُ التَّعْبِيرَاتِ البَلَاغِيَّةَ بِشَكْلٍ صَحِيحٍ؟ (Kayfa nafhamu al-ta\'beerat al-balaghiyyah bishakl saheeh?)',
          avatarPromptMl: 'സാഹിത്യ പ്രയോഗങ്ങൾ നമുക്ക് എങ്ങനെ ശരിയായി മനസ്സിലാക്കാം?',
          responseOptions: [
            'نَفْهَمُهَا بِحَسَبِ السِّيَاقِ وَتَرْكِيبِ الجُمْلَةِ (Nafhamuha bihasab al-siyaq wa tarkeeb al-jumlah)',
            'الفُنْدُقُ قَرِيبٌ مِنَ البَحْرِ (Al-funduq qareeb min al-bahr)',
            'لَا أَشْرَبُ العَصِيرَ الآنَ (La ashrabu al-aseer al-an)',
          ],
          bestResponseIndex: 0,
          speechTip: '"بِحَسَبِ السِّيَاقِ" = According to the context.',
        ),
        SpokenDialogueExchange(
          stepIndex: 6,
          avatarPrompt:
              'مَا اسْتِنْتَاجُكَ بَعْدَ هَذِهِ المَرْحَلَةِ المُتَقَدِّمَةِ؟ (Ma istintajuka ba\'da hadhihi al-marhalah al-mutaqaddimah?)',
          avatarPromptMl: 'ഈ ഉയർന്ന ഘട്ടത്തിന് ശേഷമുള്ള നിന്റെ നിഗമനം എന്താണ്?',
          responseOptions: [
            'اسْتِنْتَاجِي أَنَّ اللُّغَةَ جِسْرٌ بَيْنَ الثَّقَافَاتِ (Istintaji anna al-lughah jisr bayna al-thaqafat)',
            'القَلَمُ الأَزْرَقُ مَكْسُورٌ (Al-qalam al-azraq maksur)',
            'أُحِبُّ السَّفَرَ فِي الصَّيْفِ (Uhibbu al-safar fi al-sayf)',
          ],
          bestResponseIndex: 0,
          speechTip: '"اللُّغَةُ جِسْرٌ" (Language is a bridge) is a classic Arabic metaphor (تَشْبِيه).',
        ),
      ],
    ),
    usefulPhrases: DayUsefulPhrases(
      day: 88,
      anchorTheme: 'Classic Idioms & Syntax Anchors (بَيْتُ القَصِيد / عَلَى قَدَمٍ وَسَاق / مَنْ يَجْتَهِدْ)',
      anchorWord: 'بَيْتُ القَصِيد',
      emoji: '🏺',
      descriptionEn:
          'Sound truly native with timeless Arabic idioms, metaphors, and sharp conditional grammar!',
      descriptionMl:
          'തനി അറബി പഴഞ്ചൊല്ലുകളും ശൈലികളും കൃത്യമായ വ്യാകരണവും ഉപയോഗിച്ച് സംസാരിക്കാം!',
      phrases: [
        UsefulPhraseItem(
          phraseEn: 'هَذَا هُوَ بَيْتُ القَصِيدِ فِي المَوْضُوع',
          meaningMl:
              'Hadha huwa bayt al-qaseed fi al-mawdu — ഇതാണ് വിഷയത്തിലെ ഏറ്റവും കാതലായ കാര്യം',
          meaningTa:
              'Hadha huwa bayt al-qaseed fi al-mawdu — இதுதான் இவ்விஷயத்தின் மையக் கருத்தாகும்',
          meaningHi:
              'Hadha huwa bayt al-qaseed fi al-mawdu — यही इस विषय का मुख्य सार है',
          meaningKn:
              'Hadha huwa bayt al-qaseed fi al-mawdu — ಇದೇ ಈ ವಿಷಯದ ಮುಖ್ಯ ಸಾರವಾಗಿದೆ',
          anchorWord: 'بَيْتُ القَصِيد',
          tip: 'بَيْتُ القَصِيد = The crux / heart of the matter.',
        ),
        UsefulPhraseItem(
          phraseEn: 'تَجْرِي الأَعْمَالُ عَلَى قَدَمٍ وَسَاق',
          meaningMl:
              'Tajri al-a\'mal ala qadamin wa saq — പ്രവർത്തനങ്ങൾ തകൃതിയായി നടക്കുന്നു',
          meaningTa:
              'Tajri al-a\'mal ala qadamin wa saq — பணிகள் முழு வீச்சில் நடைபெற்று வருகின்றன',
          meaningHi:
              'Tajri al-a\'mal ala qadamin wa saq — कार्य पूरे ज़ोरों पर चल रहा है',
          meaningKn:
              'Tajri al-a\'mal ala qadamin wa saq — ಕೆಲಸಗಳು ಭರದಿಂದ ಸಾಗುತ್ತಿವೆ',
          anchorWord: 'عَلَى قَدَمٍ وَسَاق',
          tip: 'عَلَى قَدَمٍ وَسَاق = In full swing / Tirelessly.',
        ),
        UsefulPhraseItem(
          phraseEn: 'الصَّبْرُ مِفْتَاحُ الفَرَج',
          meaningMl:
              'Al-sabr miftah al-faraj — ക്ഷമയാണ് ആശ്വാസത്തിന്റെ താക്കോൽ',
          meaningTa:
              'Al-sabr miftah al-faraj — பொறுமையே நிம்மதியின் திறவுகோல்',
          meaningHi:
              'Al-sabr miftah al-faraj — धैर्य ही सफलता और राहत की कुंजी है',
          meaningKn:
              'Al-sabr miftah al-faraj — ತಾಳ್ಮೆಯೇ ನೆಮ್ಮದಿಯ ಕೀಲಿಕೈ',
          anchorWord: 'مِفْتَاحُ الفَرَج',
          tip: 'A beloved Arabic proverb used for encouragement.',
        ),
        UsefulPhraseItem(
          phraseEn: 'عَلَى حَدِّ تَعْبِيرِهِ، الفُرْصَةُ نَادِرَة',
          meaningMl:
              'Ala hadd ta\'beerihi, al-fursah nadirah — അദ്ദേഹത്തിന്റെ വാക്കുകളിൽ പറഞ്ഞാൽ, ഈ അവസരം അപൂർവ്വമാണ്',
          meaningTa:
              'Ala hadd ta\'beerihi, al-fursah nadirah — அவரது வார்த்தைகளில் கூறுவதானால், இந்த வாய்ப்பு அரிதானது',
          meaningHi:
              'Ala hadd ta\'beerihi, al-fursah nadirah — उनके शब्दों में कहें तो यह अवसर दुर्लभ है',
          meaningKn:
              'Ala hadd ta\'beerihi, al-fursah nadirah — ಅವರ ಮಾತಿನಂತೆ ಹೇಳುವುದಾದರೆ, ಈ ಅವಕಾಶ ಅಪರೂಪ',
          anchorWord: 'عَلَى حَدِّ تَعْبِيرِهِ',
          tip: 'عَلَى حَدِّ تَعْبِيرِهِ = In his words / As he put it.',
        ),
        UsefulPhraseItem(
          phraseEn: 'بِغَضِّ النَّظَرِ عَنِ الصُّعُوبَات، سَنَنْجَح',
          meaningMl:
              'Bighadd al-nadhar an al-suubat, sananjah — ബുദ്ധിമുട്ടുകൾ കണക്കിലെടുക്കാതെ നാം വിജയിക്കും',
          meaningTa:
              'Bighadd al-nadhar an al-suubat, sananjah — சிரமங்களைப் பொருட்படுத்தாமல் நாம் வெற்றி பெறுவோம்',
          meaningHi:
              'Bighadd al-nadhar an al-suubat, sananjah — कठिनाइयों के बावजूद हम सफल होंगे',
          meaningKn:
              'Bighadd al-nadhar an al-suubat, sananjah — ಕಷ್ಟಗಳನ್ನು ಲೆಕ್ಕಿಸದೆ ನಾವು ಯಶಸ್ವಿಯಾಗುತ್ತೇವೆ',
          anchorWord: 'بِغَضِّ النَّظَرِ',
          tip: 'بِغَضِّ النَّظَرِ عَنْ = Regardless of...',
        ),
        UsefulPhraseItem(
          phraseEn: 'مَنْ جَدَّ وَجَدَ وَمَنْ زَرَعَ حَصَد',
          meaningMl:
              'Man jadda wajada wa man zaraa hasada — കഠിനാധ്വാനം ചെയ്തവൻ കണ്ടെത്തി, വിതച്ചവൻ കൊയ്തു',
          meaningTa:
              'Man jadda wajada wa man zaraa hasada — உழைத்தவன் பெற்றான், விதைத்தவன் அறுவடை செய்தான்',
          meaningHi:
              'Man jadda wajada wa man zaraa hasada — जिसने मेहनत की उसने पाया, जिसने बोया उसने काटा',
          meaningKn:
              'Man jadda wajada wa man zaraa hasada — ಶ್ರಮಿಸಿದವನು ಪಡೆದನು, ಬಿತ್ತಿದವನು ಕೊಯ್ದನು',
          anchorWord: 'مَنْ جَدَّ',
          tip: 'The ultimate Arabic mastery proverb!',
        ),
      ],
    ),
    readingPassages: [
      {
        'part': 1,
        'title': 'سِحْرُ البَلَاغَةِ وَالإِيجَاز (Magic of Eloquence & Brevity) 📜',
        'bannerEmoji': '📜 ✨ 💎',
        'paragraphEn':
            'تَتَمَيَّزُ العَرَبِيَّةُ بِالبَلَاغَةِ وَالدِّقَّةِ؛ فَقَدْ يَجْمَعُ تَعْبِيرٌ وَاحِدٌ مَعْنًى عَمِيقًا فِي كَلِمَاتٍ قَلِيلَةٍ، مِثْلَ: خَيْرُ الكَلَامِ مَا قَلَّ وَدَلّ.\n'
                '(Tatamayyazu al-arabiyyah bil-balaghah wal-diqqah; faqad yajmau ta\'beer wahid ma\'nan ameeqan fi kalimat qaleelah, mithl: khayr al-kalam ma qalla wa dall.)\n'
                'മലയാളം: വാക്ചാതുര്യവും കൃത്യതയുമാണ് അറബിയുടെ സവിശേഷത; കുറഞ്ഞ വാക്കുകളിൽ ആഴത്തിലുള്ള അർത്ഥം ഒതുക്കാൻ ഒരു പ്രയോഗത്തിന് കഴിയും, ഉദാഹരണത്തിന്: ചുരുങ്ങിയതും അർത്ഥവത്തുമായ വാക്കുകളാണ് ഏറ്റവും ഉത്തമം.',
        'readAloudTarget':
            'Tatamayyazu al-arabiyyah bil-balaghah wal-diqqah. Khayr al-kalam ma qalla wa dall.',
      },
      {
        'part': 2,
        'title': 'قُوَّةُ السِّيَاقِ وَالصِّيَاغَة (Power of Context & Phrasing) 🧩',
        'bannerEmoji': '🧩 ✍️ 🎯',
        'paragraphEn':
            'المُتَحَدِّثُ المُتْقِنُ يَخْتَارُ الصِّيَاغَةَ المُنَاسِبَةَ بِحَسَبِ السِّيَاقِ. فَأُسْلُوبُ الشَّرْطِ مَثَلًا يَرْبِطُ السَّبَبَ بِالنَّتِيجَةِ بِدِقَّةٍ لُغَوِيَّةٍ.\n'
                '(Al-mutahaddith al-mutqin yakhtaru al-siyaghah al-munasibah bihasab al-siyaq. Fauslub al-shart mathalan yarbitu al-sabab bil-nateejah bidiqqah lughawiyyah.)\n'
                'മലയാളം: പ്രാവീണ്യമുള്ള പ്രാസംഗികൻ സന്ദർഭത്തിനനുസരിച്ച് ഉചിതമായ വാക്യഘടന തിരഞ്ഞെടുക്കുന്നു. ഉദാഹരണത്തിന്, ശർത്ത് (ഉപാധി) ശൈലി കാരണത്തെയും ഫലത്തെയും ഭാഷാപരമായ കൃത്യതയോടെ ബന്ധിപ്പിക്കുന്നു.',
        'readAloudTarget':
            'Al-mutahaddith al-mutqin yakhtaru al-siyaghah al-munasibah bihasab al-siyaq.',
      },
      {
        'part': 3,
        'title': 'التَّشْبِيهُ وَالأَمْثَال (Similes & Proverbs) 🏺',
        'bannerEmoji': '🏺 🎨 🌟',
        'paragraphEn':
            'تَمْتَلِئُ العَرَبِيَّةُ بِالأَمْثَالِ الحَكِيمَةِ وَالتَّشْبِيهَاتِ الحَيَّةِ. فَعِنْدَمَا نَقُولُ: الْوَقْتُ كَالسَّيْفِ، نُصَوِّرُ قِيمَةَ الوَقْتِ بِصُورَةٍ لَا تُنْسَى.\n'
                '(Tamtaliu al-arabiyyah bil-amthal al-hakeemah wal-tashbeehat al-hayyah. Faindama naqul: al-waqt kal-sayf, nusawwiru qeemat al-waqt bisurah la tunsa.)\n'
                'മലയാളം: ജ്ഞാനപൂർണ്ണമായ പഴഞ്ചൊല്ലുകളാലും ജീവസ്സുറ്റ ഉപമകളാലും അറബി സമ്പന്നമാണ്. "സമയം വാളുപോലെയാണ്" എന്ന് പറയുമ്പോൾ നാം സമയത്തിന്റെ വില മറക്കാനാവാത്ത ചിത്രമായി വരച്ചുകാട്ടുന്നു.',
        'readAloudTarget':
            'Tamtaliu al-arabiyyah bil-amthal al-hakeemah wal-tashbeehat al-hayyah.',
      },
      {
        'part': 4,
        'title': 'مِنَ القَاعِدَةِ إِلَى الإِبْدَاع (From Grammar to Mastery) 🚀',
        'bannerEmoji': '🔗 🧠 🚀',
        'paragraphEn':
            'الإِضَافَةُ وَالنَّعْتُ وَأَدَوَاتُ الرَّبْطِ لَيْسَتْ قَوَاعِدَ جَافَّةً، بَلْ هِيَ أَدَوَاتٌ تَمْنَحُ كَلَامَكَ تَمَاسُكًا وَتَجْعَلُ اسْتِنْتَاجَكَ مُقْنِعًا.\n'
                '(Al-idafah wal-na\'t wa adawat al-rabt laysat qawaid jaffah, bal hiya adawat tamnahu kalamaka tamasukan wa tajalu istintajaka muqni\'an.)\n'
                'മലയാളം: ഇളാഫയും വിശേഷണവും ബന്ധിപ്പിക്കുന്ന പദങ്ങളും വരണ്ട നിയമങ്ങളല്ല, മറിച്ച് നിങ്ങളുടെ സംസാരത്തിന് കെട്ടുറപ്പ് നൽകുകയും നിഗമനത്തെ ബോധ്യപ്പെടുത്തുന്നതാക്കുകയും ചെയ്യുന്ന ഉപകരണങ്ങളാണ്.',
        'readAloudTarget':
            'Al-idafah wa adawat al-rabt tamnahu kalamaka tamasukan wa tajalu istintajaka muqni\'an.',
      },
    ],
    verbTimelines: [
      VerbTimelineItem(
        id: 8821,
        baseVerb: 'صَاغَ',
        meaningMl: 'രൂപപ്പെടുത്തുക (To formulate / phrase — Sagha)',
        past: 'صَاغَ',
        present: 'يَصُوغُ',
        future: 'سَيَصُوغُ',
        pastSentence: 'صَاغَ الجُمْلَةَ بِبَلَاغَةٍ (Sagha al-jumlah bibalaghah)',
        presentSentence: 'يَصُوغُ الفِكْرَةَ بِدِقَّةٍ (Yasughu al-fikrah bidiqqah)',
        futureSentence: 'سَيَصُوغُ البَيَانَ غَدًا (Sayasughu al-bayan ghadan)',
        rhythmChant: 'صَاغَ → يَصُوغُ → سَيَصُوغُ',
        grammarTrapMl: 'Hollow verb (أجوف): middle ا becomes و in present (صَاغَ → يَصُوغُ).',
      ),
      VerbTimelineItem(
        id: 8822,
        baseVerb: 'اِسْتَنْتَجَ',
        meaningMl: 'നിഗമനത്തിലെത്തുക (To conclude / deduce — Istantaja)',
        past: 'اِسْتَنْتَجَ',
        present: 'يَسْتَنْتِجُ',
        future: 'سَيَسْتَنْتِجُ',
        pastSentence: 'اِسْتَنْتَجَ الحَقِيقَةَ (Istantaja al-haqeeqah)',
        presentSentence: 'يَسْتَنْتِجُ المَعْنَى مِنَ السِّيَاقِ (Yastantiju al-ma\'na min al-siyaq)',
        futureSentence: 'سَيَسْتَنْتِجُ الحَلَّ (Sayastantiju al-hall)',
        rhythmChant: 'اِسْتَنْتَجَ → يَسْتَنْتِجُ → سَيَسْتَنْتِجُ',
        grammarTrapMl: 'Form X verb: verbal noun is اِسْتِنْتَاج (deduction).',
      ),
      VerbTimelineItem(
        id: 8823,
        baseVerb: 'عَبَّرَ',
        meaningMl: 'പ്രകടിപ്പിക്കുക (To express — Abbara)',
        past: 'عَبَّرَ',
        present: 'يُعَبِّرُ',
        future: 'سَيُعَبِّرُ',
        pastSentence: 'عَبَّرَ عَنْ رَأْيِهِ بِوُضُوحٍ (Abbara an ra\'yihi biwuduh)',
        presentSentence: 'يُعَبِّرُ المَثَلُ عَنِ الحِكْمَةِ (Yuabbiru al-mathal an al-hikmah)',
        futureSentence: 'سَيُعَبِّرُ بِطَلَاقَةٍ (Sayuabbiru bitalaqah)',
        rhythmChant: 'عَبَّرَ → يُعَبِّرُ → سَيُعَبِّرُ',
        grammarTrapMl: 'Always pair عَبَّرَ with preposition عَنْ (about/of)!',
      ),
      VerbTimelineItem(
        id: 8824,
        baseVerb: 'رَبَطَ',
        meaningMl: 'ബന്ധിപ്പിക്കുക (To link / connect — Rabata)',
        past: 'رَبَطَ',
        present: 'يَرْبِطُ',
        future: 'سَيَرْبِطُ',
        pastSentence: 'رَبَطَ السَّبَبَ بِالنَّتِيجَةِ (Rabata al-sabab bil-nateejah)',
        presentSentence: 'يَرْبِطُ الكَلِمَاتِ بِسَلَاسَةٍ (Yarbitu al-kalimat bisalasah)',
        futureSentence: 'سَيَرْبِطُ الأَفْكَارَ مَعًا (Sayarbitu al-afkar maan)',
        rhythmChant: 'رَبَطَ → يَرْبِطُ → سَيَرْبِطُ',
        grammarTrapMl: 'Pair رَبَطَ with بَيْنَ (between) or بِـ (with).',
      ),
      VerbTimelineItem(
        id: 8825,
        baseVerb: 'تَمَيَّزَ',
        meaningMl: 'വേറിട്ടുനിൽക്കുക / മികവ് പുലർത്തുക (To stand out / excel — Tamayyaza)',
        past: 'تَمَيَّزَ',
        present: 'يَتَمَيَّزُ',
        future: 'سَيَتَمَيَّزُ',
        pastSentence: 'تَمَيَّزَ بِأُسْلُوبِهِ الرَّائِعِ (Tamayyaza biuslubihi al-rai)',
        presentSentence: 'يَتَمَيَّزُ التَّعْبِيرُ بِالدِّقَّةِ (Yatamayyazu al-ta\'beer bil-diqqah)',
        futureSentence: 'سَيَتَمَيَّزُ فِي الحِوَارِ (Sayatamayyazu fi al-hiwar)',
        rhythmChant: 'تَمَيَّزَ → يَتَمَيَّزُ → سَيَتَمَيَّزُ',
        grammarTrapMl: 'Pair تَمَيَّزَ with بِـ (by/with) to state the distinguishing quality.',
      ),
      VerbTimelineItem(
        id: 8826,
        baseVerb: 'اِجْتَهَدَ',
        meaningMl: 'കഠിനാധ്വാനം ചെയ്യുക (To strive / work hard — Ijtahada)',
        past: 'اِجْتَهَدَ',
        present: 'يَجْتَهِدُ',
        future: 'سَيَجْتَهِدُ',
        pastSentence: 'اِجْتَهَدَ فَنَجَحَ (Ijtahada fanajaha)',
        presentSentence: 'يَجْتَهِدُ فِي إِتْقَانِ العَرَبِيَّةِ (Yajtahidu fi itqan al-arabiyyah)',
        futureSentence: 'سَيَجْتَهِدُ دَائِمًا (Sayajtahidu daiman)',
        rhythmChant: 'اِجْتَهَدَ → يَجْتَهِدُ → سَيَجْتَهِدُ',
        grammarTrapMl: 'Form VIII verb: اِفْتَعَلَ → يَفْتَعِلُ (اِجْتَهَدَ → يَجْتَهِدُ).',
      ),
    ],
    chatReplyScenarios: [
      ChatReplyScenario(
        id: 8831,
        avatarPrompt:
            'مَا خُلَاصَةُ هَذَا الحِوَارِ الطَّوِيلِ؟ (Ma khulasat hadha al-hiwar al-taweel?)',
        avatarPromptMl: 'ഈ നീണ്ട സംഭാഷണത്തിന്റെ ചുരുക്കം എന്താണ്?',
        expectedReply: 'بَيْتُ القَصِيدِ هُوَ التَّعَاوُنُ',
        expectedReplyMl:
            'Bayt al-qaseed huwa al-taawun — സഹകരണമാണ് ഇതിലെ കാതലായ കാര്യം',
        wordBank: ['بَيْتُ', 'القَصِيدِ', 'هُوَ', 'التَّعَاوُنُ'],
        topicTag: 'Idiom',
      ),
      ChatReplyScenario(
        id: 8832,
        avatarPrompt:
            'كَيْفَ تَسِيرُ تَحْضِيرَاتُ الحَفْلِ؟ (Kayfa taseeru tahdeerat al-hafl?)',
        avatarPromptMl: 'ചടങ്ങിന്റെ തയ്യാറെടുപ്പുകൾ എങ്ങനെ പോകുന്നു?',
        expectedReply: 'تَسِيرُ عَلَى قَدَمٍ وَسَاقٍ',
        expectedReplyMl:
            'Taseeru ala qadamin wa saq — തകൃതിയായി നടക്കുന്നു',
        wordBank: ['تَسِيرُ', 'عَلَى', 'قَدَمٍ', 'وَسَاقٍ'],
        topicTag: 'Idiom',
      ),
      ChatReplyScenario(
        id: 8833,
        avatarPrompt:
            'هَلْ نَتَوَقَّفُ بِسَبَبِ الصُّعُوبَاتِ؟ (Hal natawaqqafu bisabab al-suubat?)',
        avatarPromptMl: 'ബുദ്ധിമുട്ടുകൾ കാരണം നാം നിർത്തണോ?',
        expectedReply: 'بِغَضِّ النَّظَرِ عَنِ الصُّعُوبَاتِ سَنَسْتَمِرُّ',
        expectedReplyMl:
            'Bighadd al-nadhar an al-suubat sanastamirr — ബുദ്ധിമുട്ടുകൾ കാര്യമാക്കാതെ നാം തുടരും',
        wordBank: ['بِغَضِّ', 'النَّظَرِ', 'عَنِ', 'الصُّعُوبَاتِ', 'سَنَسْتَمِرُّ'],
        topicTag: 'Connector',
      ),
      ChatReplyScenario(
        id: 8834,
        avatarPrompt:
            'مَاذَا يَحْدُثُ إِذَا اجْتَهَدْنَا؟ (Matha yahduthu idha ijtahadna?)',
        avatarPromptMl: 'നാം കഠിനാധ്വാനം ചെയ്താൽ എന്ത് സംഭവിക്കും?',
        expectedReply: 'مَنْ يَجْتَهِدْ يَحْصُدْ ثَمَرَةَ النَّجَاحِ',
        expectedReplyMl:
            'Man yajtahid yahsud thamarat al-najah — കഠിനാധ്വാനം ചെയ്യുന്നവൻ വിജയഫലം കൊയ്യും',
        wordBank: ['مَنْ', 'يَجْتَهِدْ', 'يَحْصُدْ', 'ثَمَرَةَ', 'النَّجَاحِ'],
        topicTag: 'Conditional',
      ),
      ChatReplyScenario(
        id: 8835,
        avatarPrompt:
            'كَيْفَ عَرَفْتَ مَعْنَى الكَلِمَةِ؟ (Kayfa arafta ma\'na al-kalimah?)',
        avatarPromptMl: 'വാക്കിന്റെ അർത്ഥം നിനക്ക് എങ്ങനെ മനസ്സിലായി?',
        expectedReply: 'اسْتَنْتَجْتُ المَعْنَى مِنَ السِّيَاقِ',
        expectedReplyMl:
            "Istantajtu al-ma'na min al-siyaq — സന്ദർഭത്തിൽ നിന്ന് ഞാൻ അർത്ഥം മനസ്സിലാക്കി",
        wordBank: ['اسْتَنْتَجْتُ', 'المَعْنَى', 'مِنَ', 'السِّيَاقِ'],
        topicTag: 'Context',
      ),
      ChatReplyScenario(
        id: 8836,
        avatarPrompt:
            'بِمَاذَا تَتَمَيَّزُ صِيَاغَتُكَ؟ (Bimadha tatamayyazu siyaghatuka?)',
        avatarPromptMl: 'നിന്റെ വാക്യഘടനയുടെ പ്രത്യേകത എന്താണ്?',
        expectedReply: 'تَتَمَيَّزُ بِالبَلَاغَةِ وَالدِّقَّةِ',
        expectedReplyMl:
            'Tatamayyazu bil-balaghah wal-diqqah — വാക്ചാതുര്യവും കൃത്യതയുമാണ് അതിന്റെ പ്രത്യേകത',
        wordBank: ['تَتَمَيَّزُ', 'بِالبَلَاغَةِ', 'وَالدِّقَّةِ'],
        topicTag: 'Style',
      ),
    ],
    negativeRounds: [
      NegativeSentenceRound(
        id: 8841,
        positiveSentence: 'يَدٌ وَاحِدَةٌ تُصَفِّقُ (Yadun wahidah tusaffiqu)',
        positiveSentenceMl: 'ഒരു കൈ കയ്യടിക്കുന്നു',
        negativeSentence: 'يَدٌ وَاحِدَةٌ لَا تُصَفِّقُ',
        negativeSentenceMl:
            'Yadun wahidah laa tusaffiqu — ഒരു കൈ കയ്യടിക്കുന്നില്ല',
        ruleTipEn: 'Use "لَا" before present tense verbs in proverbs for universal truths.',
        ruleTipMl: 'സാർവത്രിക സത്യങ്ങൾ പറയുന്ന പഴഞ്ചൊല്ലുകളിൽ "لَا" ഉപയോഗിക്കുന്നു.',
        wordBank: ['يَدٌ', 'وَاحِدَةٌ', 'لَا', 'تُصَفِّقُ'],
      ),
      NegativeSentenceRound(
        id: 8842,
        positiveSentence: 'صَاغَ الجُمْلَةَ بِعَجَلَةٍ (Sagha al-jumlah biajalah)',
        positiveSentenceMl: 'അവൻ തിടുക്കത്തിൽ വാക്യം എഴുതി',
        negativeSentence: 'لَمْ يَصُغِ الجُمْلَةَ بِعَجَلَةٍ',
        negativeSentenceMl:
            'Lam yasugh al-jumlah biajalah — അവൻ തിടുക്കത്തിൽ വാക്യം എഴുതിയില്ല',
        ruleTipEn: 'Hollow verbs drop the weak letter with "لَمْ": يَصُوغُ → لَمْ يَصُغْ.',
        ruleTipMl: '"ലമ്" ചേരുമ്പോൾ يَصُوغُ എന്നതിലെ و പോകുന്നു (يَصُغْ).',
        wordBank: ['لَمْ', 'يَصُغِ', 'الجُمْلَةَ', 'بِعَجَلَةٍ'],
      ),
      NegativeSentenceRound(
        id: 8843,
        positiveSentence: 'سَأُغَيِّرُ المَعْنَى خَارِجَ السِّيَاقِ (Sa-ughayyiru al-ma\'na kharij al-siyaq)',
        positiveSentenceMl: 'സന്ദർഭത്തിന് പുറത്ത് ഞാൻ അർത്ഥം മാറ്റും',
        negativeSentence: 'لَنْ أُغَيِّرَ المَعْنَى خَارِجَ السِّيَاقِ',
        negativeSentenceMl:
            "Lan ughayyira al-ma'na kharij al-siyaq — സന്ദർഭത്തിന് പുറത്ത് ഞാൻ അർത്ഥം മാറ്റില്ല",
        ruleTipEn: 'Use "لَنْ" + Fatha ending to negate future actions.',
        ruleTipMl: 'ഭാവി നിഷേധിക്കാൻ "لَنْ" + ഫത്ഹ് ഉപയോഗിക്കുക.',
        wordBank: ['لَنْ', 'أُغَيِّرَ', 'المَعْنَى', 'خَارِجَ', 'السِّيَاقِ'],
      ),
      NegativeSentenceRound(
        id: 8844,
        positiveSentence: 'القَوَاعِدُ جَافَّةٌ (Al-qawaid jaffah)',
        positiveSentenceMl: 'വ്യാകരണം വരണ്ടതാണ്',
        negativeSentence: 'لَيْسَتِ القَوَاعِدُ جَافَّةً',
        negativeSentenceMl:
            'Laysat al-qawaid jaffatan — വ്യാകരണം വരണ്ടതല്ല',
        ruleTipEn: 'Non-human plurals (القَوَاعِدُ) take feminine singular "لَيْسَتْ"!',
        ruleTipMl: 'മനുഷ്യരല്ലാത്ത ബഹുവചനങ്ങൾക്ക് (القَوَاعِدُ) ഏകവചന സ്ത്രീലിംഗം "لَيْسَتْ" ഉപയോഗിക്കുന്നു!',
        wordBank: ['لَيْسَتِ', 'القَوَاعِدُ', 'جَافَّةً'],
      ),
      NegativeSentenceRound(
        id: 8845,
        positiveSentence: 'عَبَّرَ عَنِ الفِكْرَةِ (Abbara an al-fikrah)',
        positiveSentenceMl: 'അവൻ ആശയം പ്രകടിപ്പിച്ചു',
        negativeSentence: 'مَا عَبَّرَ عَنِ الفِكْرَةِ',
        negativeSentenceMl:
            'Maa abbara an al-fikrah — അവൻ ആശയം പ്രകടിപ്പിച്ചില്ല',
        ruleTipEn: 'Use "مَا" before past tense verbs like عَبَّرَ.',
        ruleTipMl: 'ഭൂതകാല ക്രിയയ്ക്ക് മുന്നിൽ "مَا" ചേർക്കുക.',
        wordBank: ['مَا', 'عَبَّرَ', 'عَنِ', 'الفِكْرَةِ'],
      ),
      NegativeSentenceRound(
        id: 8846,
        positiveSentence: 'الِاسْتِنْتَاجُ صَعْبٌ (Al-istintaj sa\'b)',
        positiveSentenceMl: 'നിഗമനം പ്രയാസമാണ്',
        negativeSentence: 'لَيْسَ الِاسْتِنْتَاجُ صَعْبًا',
        negativeSentenceMl:
            "Laysa al-istintaj sa'ban — നിഗമനം പ്രയാസമല്ല",
        ruleTipEn: 'Use "لَيْسَ" for masculine nominal statements.',
        ruleTipMl: 'പുല്ലിംഗ നാമവാക്യങ്ങൾക്ക് "لَيْسَ" ഉപയോഗിക്കുക.',
        wordBank: ['لَيْسَ', 'الِاسْتِنْتَاجُ', 'صَعْبًا'],
      ),
    ],
    miniSpeechTopics: [
      MiniSpeechTopic(
        id: 8851,
        title: 'حِكْمَةُ الأَمْثَال (Wisdom of Proverbs)',
        emoji: '🏺',
        passageEn:
            'الأَمْثَالُ العَرَبِيَّةُ تَحْمِلُ خُلَاصَةَ التَّجْرِبَةِ الإِنْسَانِيَّةِ، فَقَدْ قِيلَ: مَنْ جَدَّ وَجَدَ وَمَنْ زَرَعَ حَصَدَ.\n'
            '(Al-amthal al-arabiyyah tahmilu khulasat al-tajribah al-insaniyyah, faqad qeela: man jadda wajada wa man zaraa hasada.)',
        passageMl:
            'അറബി പഴഞ്ചൊല്ലുകൾ മനുഷ്യാനുഭവങ്ങളുടെ സാരാംശം വഹിക്കുന്നു; കഠിനാധ്വാനം ചെയ്തവൻ കണ്ടെത്തി, വിതച്ചവൻ കൊയ്തു എന്ന് പറയപ്പെടുന്നു.',
        speechTipEn: 'Pause briefly before reciting the proverb for dramatic clarity.',
        speechTipMl: 'പഴഞ്ചൊല്ല് പറയുന്നതിന് മുമ്പ് അല്പം നിർത്തി വ്യക്തമായി ഉച്ചരിക്കുക.',
      ),
      MiniSpeechTopic(
        id: 8852,
        title: 'أُسْلُوبُ الشَّرْط (Conditional Precision)',
        emoji: '⚖️',
        passageEn:
            'عِنْدَمَا نَسْتَخْدِمُ أُسْلُوبَ الشَّرْطِ مِثْلَ: مَنْ يَجْتَهِدْ يَحْصُدْ، نَرْبِطُ السَّبَبَ بِالنَّتِيجَةِ بِإِيجَازٍ بَلِيغٍ.\n'
            '(Indama nastakhdimu uslub al-shart mithl: man yajtahid yahsud, narbitu al-sabab bil-nateejah bi-ijaz baleegh.)',
        passageMl:
            'മൻ യജ്തഹിദ് യഹ്സുദ് പോലുള്ള ഉപാധി ശൈലി ഉപയോഗിക്കുമ്പോൾ, കാരണത്തെയും ഫലത്തെയും നാം ചുരുങ്ങിയ വാക്കുകളിൽ ബന്ധിപ്പിക്കുന്നു.',
        speechTipEn: 'Pronounce the final sukun clearly on يَجْتَهِدْ and يَحْصُدْ.',
        speechTipMl: 'യജ്തഹിദ്, യഹ്സുദ് എന്നിവയുടെ അവസാനത്തെ സുകൂൻ വ്യക്തമാക്കുക.',
      ),
      MiniSpeechTopic(
        id: 8853,
        title: 'قِيمَةُ الوَقْت (Value of Time)',
        emoji: '⏳',
        passageEn:
            'يَقُولُ الحُكَمَاءُ: الْوَقْتُ كَالسَّيْفِ إِنْ لَمْ تَقْطَعْهُ قَطَعَكَ، وَلِذَلِكَ نَسْتَثْمِرُ كُلَّ لَحْظَةٍ فِي التَّطَوُّرِ.\n'
            '(Yaqulu al-hukamaa: al-waqt kal-sayf in lam taqta\'hu qataaka, wa lidhalika nastathmiru kulla lahdhah fi al-tatawwur.)',
        passageMl:
            'ജ്ഞാനികൾ പറയുന്നു: സമയം വാളുപോലെയാണ്, നീ അതിനെ മുറിച്ചില്ലെങ്കിൽ അത് നിന്നെ മുറിക്കും; അതിനാൽ ഓരോ നിമിഷവും നാം വളർച്ചയ്ക്കായി വിനിയോഗിക്കുന്നു.',
        speechTipEn: 'Use a firm, confident tone on كَالسَّيْفِ (like a sword).',
        speechTipMl: '"കസ്സയ്ഫ്" (വാളുപോലെ) എന്ന് ഉറച്ച ശബ്ദത്തിൽ പറയുക.',
      ),
      MiniSpeechTopic(
        id: 8854,
        title: 'فَنُّ الصِّيَاغَة (The Art of Phrasing)',
        emoji: '✍️',
        passageEn:
            'لَا يَكْفِي أَنْ تَمْلِكَ الفِكْرَةَ، بَلْ يَجِبُ أَنْ تَصُوغَهَا بِدِقَّةٍ وَتَخْتَارَ التَّعْبِيرَ المُنَاسِبَ لِلسِّيَاقِ.\n'
            '(La yakfi an tamlika al-fikrah, bal yajibu an tasughaha bidiqqah wa takhtara al-ta\'beer al-munasib lil-siyaq.)',
        passageMl:
            'ആശയം ഉണ്ടായാൽ മാത്രം പോരാ, അത് കൃത്യതയോടെ രൂപപ്പെടുത്തുകയും സന്ദർഭത്തിന് അനുയോജ്യമായ പ്രയോഗം തിരഞ്ഞെടുക്കുകയും വേണം.',
        speechTipEn: 'Notice the subjunctive after أَنْ: تَصُوغَهَا / تَخْتَارَ.',
        speechTipMl: 'അൻ എന്നതിന് ശേഷമുള്ള ഫത്ഹ് ഉച്ചാരണം ശ്രദ്ധിക്കുക.',
      ),
      MiniSpeechTopic(
        id: 8855,
        title: 'جَمَالُ الإِضَافَة (Beauty of Idafah)',
        emoji: '🔗',
        passageEn:
            'تَرْكِيبُ الإِضَافَةِ مِثْلَ: مِفْتَاحُ النَّجَاحِ وَبَيْتُ القَصِيدِ، يَمْنَحُ العَرَبِيَّةَ رَشَاقَةً وَجَمَالًا فَرِيدًا.\n'
            '(Tarkeeb al-idafah mithl: miftah al-najah wa bayt al-qaseed, yamnahu al-arabiyyah rashaqatan wa jamalan fareedan.)',
        passageMl:
            'മിഫ്താഹുൽ നജാഹ്, ബൈത്തുൽ ഖസീദ് പോലുള്ള ഇളാഫ ഘടനകൾ അറബി ഭാഷയ്ക്ക് സവിശേഷമായ ഭംഗിയും ഒഴുക്കും നൽകുന്നു.',
        speechTipEn: 'Keep the two nouns of an Idafah tightly connected with no pause between them.',
        speechTipMl: 'ഇളാഫയിലെ രണ്ട് വാക്കുകൾക്കിടയിൽ ഇടവേളയില്ലാതെ ചേർത്ത് പറയുക.',
      ),
    ],
    grammarTimelines: [
      VerbTimelineItem(
        id: 8861,
        baseVerb: 'مَنْ / إِنْ + مَجْزُوم (Conditional Jussive)',
        meaningMl: 'Two-Part Conditional — Whoever / If X happens, Y happens',
        past: 'مَنْ جَدَّ وَجَدَ',
        present: 'مَنْ يَجْتَهِدْ يَحْصُدْ',
        future: 'إِنْ تَعْمَلْ تَنْجَحْ',
        pastLabel: 'Past Proverb',
        presentLabel: 'Present Jussive',
        futureLabel: 'If + Result',
        pastSentence: 'مَنْ جَدَّ وَجَدَ (Man jadda wajada)',
        presentSentence: 'مَنْ يَجْتَهِدْ يَحْصُدْ نَجَاحًا (Man yajtahid yahsud)',
        futureSentence: 'إِنْ تَعْمَلْ بِإِخْلَاصٍ تَنْجَحْ (In ta\'mal tanjah)',
        rhythmChant: 'مَنْ / إِنْ + Verb (sukun) → Result Verb (sukun)',
        grammarTrapMl: 'Conditional tools مَنْ and إِنْ trigger sukun (jussive) on both verbs!',
      ),
      VerbTimelineItem(
        id: 8862,
        baseVerb: 'الإِضَافَة (المُضَاف + المُضَاف إِلَيْهِ)',
        meaningMl: 'Possessive Chain — Noun 1 (no Al-) + Noun 2 (with -i)',
        past: 'مِفْتَاحُ الفَرَجِ',
        present: 'بَيْتُ القَصِيدِ',
        future: 'ثَمَرَةُ النَّجَاحِ',
        pastLabel: 'Key of Relief',
        presentLabel: 'Heart of Poem',
        futureLabel: 'Fruit of Success',
        pastSentence: 'الصَّبْرُ مِفْتَاحُ الفَرَجِ (Miftahu al-faraji)',
        presentSentence: 'هَذَا بَيْتُ القَصِيدِ (Baytu al-qaseedi)',
        futureSentence: 'حَصَدَ ثَمَرَةَ النَّجَاحِ (Thamarata al-najahi)',
        rhythmChant: 'Noun 1 (no الـ) + Noun 2 (الـ + Kasra)',
        grammarTrapMl: 'The first noun of an Idafah NEVER takes الـ (Al-) or tanween (-un/-an)!',
      ),
      VerbTimelineItem(
        id: 8863,
        baseVerb: 'بِحَسَبِ • بِغَضِّ النَّظَرِ عَنْ • عَلَى حَدِّ',
        meaningMl: 'Mastery Discourse Markers — According to • Regardless of • According to',
        past: 'عَلَى حَدِّ تَعْبِيرِهِ',
        present: 'بِحَسَبِ السِّيَاقِ',
        future: 'بِغَضِّ النَّظَرِ عَنْ',
        pastLabel: 'Attribution',
        presentLabel: 'Context',
        futureLabel: 'Concession',
        pastSentence: 'عَلَى حَدِّ تَعْبِيرِهِ (Ala hadd ta\'beerihi)',
        presentSentence: 'بِحَسَبِ السِّيَاقِ الحَالِيِّ (Bihasab al-siyaq)',
        futureSentence: 'بِغَضِّ النَّظَرِ عَنِ العَقَبَاتِ (Bighadd al-nadhar)',
        rhythmChant: 'بِحَسَبِ → بِغَضِّ النَّظَرِ → عَلَى حَدِّ',
        grammarTrapMl: 'Use بِغَضِّ النَّظَرِ عَنْ before any obstacle to show determination.',
      ),
      VerbTimelineItem(
        id: 8864,
        baseVerb: 'كَـ (Simile) • مِثْلَ (Like)',
        meaningMl: 'Simile & Metaphor Tools — Like / As',
        past: 'كَالسَّيْفِ',
        present: 'كَالنُّورِ',
        future: 'مِثْلَ البَحْرِ',
        pastLabel: 'Attached كَـ',
        presentLabel: 'Attached كَـ',
        futureLabel: 'Separate مِثْلَ',
        pastSentence: 'الوَقْتُ كَالسَّيْفِ (Al-waqt kal-sayf)',
        presentSentence: 'العِلْمُ كَالنُّورِ (Al-ilm kal-nur)',
        futureSentence: 'عَطَاؤُهُ مِثْلَ البَحْرِ (Mithla al-bahr)',
        rhythmChant: 'كَـ + Noun (-i)  |  مِثْلَ + Noun (-i)',
        grammarTrapMl: 'Attach كَـ directly to the noun (كَالسَّيْفِ) and end the noun with Kasra (-i)!',
      ),
    ],
    secretKey: SecretKeyMnemonic(
      day: 88,
      code: 'الإِضَافَة (Idafah) + الشَّرْط (Conditional) + المَثَل (Idiom)',
      topic: 'The Eloquence & Synthesis Triangle',
      breakdown:
          'Tighten nouns with Idafah (بَيْتُ القَصِيدِ) → Link cause/result with Conditional (مَنْ يَجْتَهِدْ يَحْصُدْ) → Color with Idioms (عَلَى قَدَمٍ وَسَاق)',
      exampleEn:
          'بَيْتُ القَصِيدِ: مَنْ يَجْتَهِدْ فِي العَمَلِ عَلَى قَدَمٍ وَسَاقٍ يَحْصُدْ ثَمَرَةَ النَّجَاحِ!',
      tipMl:
          'ഇളാഫ (بَيْتُ القَصِيدِ) + ഉപാധി (مَنْ يَجْتَهِدْ) + ശൈലി (عَلَى قَدَمٍ وَسَاق) — ഇതാണ് Day 88 മാസ്റ്ററി കീ!',
      color: Color(0xFFA855F7),
    ),
    secretDrills: [
      (
        q: '1. What does "بَيْتُ القَصِيدِ" mean?',
        opts: ['The heart / crux of the matter', 'A big house', 'A long journey', 'A forgotten word'],
        ans: 0
      ),
      (
        q: '2. What does "عَلَى قَدَمٍ وَسَاق" mean?',
        opts: ['In full swing', 'Very slowly', 'On foot only', 'Completely stopped'],
        ans: 0
      ),
      (
        q: '3. Which Arabic word means "Context"?',
        opts: ['سِيَاق (Siyaq)', 'تَشْبِيه (Tashbeeh)', 'شَرْط (Shart)', 'دِقَّة (Diqqah)'],
        ans: 0
      ),
      (
        q: '4. In an Idafah like "مِفْتَاحُ الفَرَجِ", what is true of the first word?',
        opts: ['It never takes الـ (Al-)', 'It always takes الـ', 'It must be a verb', 'It ends with sukun'],
        ans: 0
      ),
      (
        q: '5. Complete the proverb: "الْوَقْتُ كَالسَّيْفِ إِنْ لَمْ تَقْطَعْهُ..."',
        opts: ['قَطَعَكَ (qataaka)', 'نَسِيَكَ', 'تَرَكَكَ', 'سَبَقَكَ'],
        ans: 0
      ),
      (
        q: '6. What does "بِغَضِّ النَّظَرِ عَنْ" mean?',
        opts: ['Regardless of', 'Because of', 'In front of', 'Instead of'],
        ans: 0
      ),
      (
        q: '7. Which verb means "To formulate / phrase"?',
        opts: ['صَاغَ (Sagha)', 'رَبَطَ (Rabata)', 'عَبَّرَ (Abbara)', 'اِجْتَهَدَ (Ijtahada)'],
        ans: 0
      ),
      (
        q: '8. How do you negate "يَصُوغُ" using "لَمْ"?',
        opts: ['لَمْ يَصُغْ', 'لَمْ يَصُوغُ', 'لَمْ صَاغَ', 'لَمْ تَصُوغْ'],
        ans: 0
      ),
    ],
    houseAttackQuestions: [
      HouseShieldQuestion(
        id: 'ar88_atk_1',
        question: 'Which idiom means "In full swing"?',
        options: [
          'عَلَى قَدَمٍ وَسَاق',
          'بَيْتُ القَصِيدِ',
          'يَدٌ وَاحِدَةٌ',
          'خَيْرُ الكَلَامِ',
        ],
        correctIndex: 0,
        explanation: 'عَلَى قَدَمٍ وَسَاق means "in full swing".',
        category: 'phrase',
        trapType: 'phrase_bridge',
        gameFormat: 'chat_reply',
      ),
      HouseShieldQuestion(
        id: 'ar88_atk_2',
        question: 'Choose the correct negation of "القَوَاعِدُ جَافَّةٌ":',
        options: [
          'لَيْسَتِ القَوَاعِدُ جَافَّةً',
          'لَيْسُوا القَوَاعِدُ جَافَّةً',
          'لَمْ القَوَاعِدُ جَافَّةً',
          'لَا القَوَاعِدُ جَافَّةً',
        ],
        correctIndex: 0,
        explanation: 'Non-human plurals take feminine singular لَيْسَتْ.',
        category: 'grammar',
        trapType: 'grammar_sentry',
        gameFormat: 'negative_builder',
      ),
      HouseShieldQuestion(
        id: 'ar88_atk_3',
        question: 'What is the present tense of hollow verb "صَاغَ" (He phrased)?',
        options: ['يَصُوغُ (Yasughu)', 'يَصِيغُ', 'يَصَاغُ', 'صَائِغٌ'],
        correctIndex: 0,
        explanation: 'صَاغَ conjugates to يَصُوغُ in the present tense.',
        category: 'tense',
        trapType: 'tense_fortress',
        gameFormat: 'verb_timeline',
      ),
      HouseShieldQuestion(
        id: 'ar88_atk_4',
        question: 'What does "اِسْتِنْتَاج" (Istintaj) mean?',
        options: ['Conclusion / Deduction', 'Proverb', 'Simile', 'Context'],
        correctIndex: 0,
        explanation: 'اِسْتِنْتَاج means conclusion or deduction.',
        category: 'vocab',
        trapType: 'vocab_gate',
        gameFormat: 'sentence_builder',
      ),
      HouseShieldQuestion(
        id: 'ar88_atk_5',
        question: 'In "مَنْ يَجْتَهِدْ يَحْصُدْ", what mood are both verbs in?',
        options: ['Jussive (Sukun ending)', 'Past tense', 'Future with سَـ', 'Imperative'],
        correctIndex: 0,
        explanation: 'Conditional مَنْ puts both verbs into the jussive mood.',
        category: 'grammar',
        trapType: 'grammar_sentry',
        gameFormat: 'chat_reply',
      ),
      HouseShieldQuestion(
        id: 'ar88_atk_6',
        question: 'Which Arabic word means "Eloquence / Rhetoric"?',
        options: ['بَلَاغَة (Balaghah)', 'إِضَافَة (Idafah)', 'سِيَاق (Siyaq)', 'مَثَل (Mathal)'],
        correctIndex: 0,
        explanation: 'بَلَاغَة means eloquence or rhetoric.',
        category: 'vocab',
        trapType: 'vocab_gate',
        gameFormat: 'sentence_builder',
      ),
    ],
  );

  // ===========================================================================
  // DAY 89: GRAND SIMULATION: FULL REAL-WORLD CONVERSATIONS (المحاكاة الكبرى)
  // ===========================================================================
  static const ArabicDayUiBundle day89 = ArabicDayUiBundle(
    day: 89,
    step1Title: 'Grand Simulation Spelling',
    step3Title: 'Real-World Diplomacy & Action Vocab',
    step11Title: 'Day 89 Secret Key: Multi-Turn Mastery',
    step13Title: 'Real-Time Simulation Grammar',
    spellingWords: [
      EssentialWordModel(
        word: 'محاكاة',
        phonetic: 'muhakah  •  /mu-haa-kaah/',
        color: Color(0xFF06B6D4),
        meaningMl: 'അനുകരണം / സിമുലേഷൻ (Simulation)',
        hindiMeaning: 'सिमुलेशन / अनुकरण',
        tamilMeaning: 'உருவகப்படுத்துதல்',
        teluguMeaning: 'అనుకరణ / సిమ్యులేషన్',
        kannadaMeaning: 'ಅನುಕರಣೆ / ಸಿಮ್ಯುಲೇಶನ್',
        exampleSentence:
            'Hadhihi muhakah kamilah lil-waqi (This is a full simulation of reality).',
      ),
      EssentialWordModel(
        word: 'تفاوض',
        phonetic: 'tafawud  •  /ta-faa-wud/',
        color: Color(0xFF38BDF8),
        meaningMl: 'ചർച്ച / വിലപേശൽ (Negotiation)',
        hindiMeaning: 'बातचीत / मोलभाव',
        tamilMeaning: 'பேச்சுவார்த்தை',
        teluguMeaning: 'చర్చలు / సంప్రదింపులు',
        kannadaMeaning: 'ಸಂಧಾನ / ಮಾತುಕತೆ',
        exampleSentence:
            'Al-tafawud al-hadi yaqoodu ila ittifaq (Calm negotiation leads to agreement).',
      ),
      EssentialWordModel(
        word: 'مقابلة',
        phonetic: 'muqabalah  •  /mu-qaa-ba-lah/',
        color: Color(0xFF10B981),
        meaningMl: 'അഭിമുഖം (Interview)',
        hindiMeaning: 'साक्षात्कार / इंटरव्यू',
        tamilMeaning: 'நேர்காணல்',
        teluguMeaning: 'ఇంటర్వ్యూ / ముఖాముఖి',
        kannadaMeaning: 'ಸಂದರ್ಶನ',
        exampleSentence:
            'Najaha fi al-muqabalah al-shakhsiyyah (He succeeded in the personal interview).',
      ),
      EssentialWordModel(
        word: 'طوارئ',
        phonetic: 'tawari  •  /ta-waa-riʔ/',
        color: Color(0xFFEF4444),
        meaningMl: 'അടിയന്തരാവസ്ഥ (Emergency)',
        hindiMeaning: 'आपातकाल',
        tamilMeaning: 'அவசர நிலை',
        teluguMeaning: 'అత్యవసర పరిస్థితి',
        kannadaMeaning: 'ತುರ್ತು ಪರಿಸ್ಥಿತಿ',
        exampleSentence:
            'Tasarrafna bihikmah fi halat al-tawari (We acted wisely in the emergency).',
      ),
      EssentialWordModel(
        word: 'توضيح',
        phonetic: 'tawdeeh  •  /taw-deeh/',
        color: Color(0xFFF59E0B),
        meaningMl: 'വിശദീകരണം (Clarification)',
        hindiMeaning: 'स्पष्टीकरण',
        tamilMeaning: 'விளக்கம்',
        teluguMeaning: 'వివరణ',
        kannadaMeaning: 'ಸ್ಪಷ್ಟೀಕರಣ',
        exampleSentence:
            'Arju tawdeeh hadhihi al-nuqtah (Please clarify this point).',
      ),
      EssentialWordModel(
        word: 'توصية',
        phonetic: 'tawsiyah  •  /taw-si-yah/',
        color: Color(0xFFA855F7),
        meaningMl: 'ശുപാർശ (Recommendation)',
        hindiMeaning: 'सिफ़ारिश / अनुशंसा',
        tamilMeaning: 'பரிந்துரை',
        teluguMeaning: 'సిఫార్సు',
        kannadaMeaning: 'ಶಿಫಾರಸು',
        exampleSentence:
            'Qaddamtu tawsiyah amaliyyah lil-mudeer (I gave a practical recommendation to the manager).',
      ),
      EssentialWordModel(
        word: 'مبادرة',
        phonetic: 'mubadarah  •  /mu-baa-da-rah/',
        color: Color(0xFFEC4899),
        meaningMl: 'മുൻകൈ / സംരംഭം (Initiative)',
        hindiMeaning: 'पहल',
        tamilMeaning: 'முன்முயற்சி',
        teluguMeaning: 'చొరవ',
        kannadaMeaning: 'ಉಪಕ್ರಮ',
        exampleSentence:
            'Akhadha al-mubadarah lihall al-mushkilah (He took the initiative to solve the problem).',
      ),
      EssentialWordModel(
        word: 'تنسيق',
        phonetic: 'tanseeq  •  /tan-seeq/',
        color: Color(0xFF14B8A6),
        meaningMl: 'ഏകോപനം (Coordination)',
        hindiMeaning: 'समन्वय / तालमेल',
        tamilMeaning: 'ஒருங்கிணைப்பு',
        teluguMeaning: 'సమన్వయం',
        kannadaMeaning: 'ಸಮನ್ವಯ',
        exampleSentence:
            'Al-tanseeq bayna al-firaq mumtaz (Coordination between the teams is excellent).',
      ),
      EssentialWordModel(
        word: 'ثقة',
        phonetic: 'thiqah  •  /thi-qah/',
        color: Color(0xFF6366F1),
        meaningMl: 'ആത്മവിശ്വാസം / വിശ്വാസം (Confidence / Trust)',
        hindiMeaning: 'आत्मविश्वास / भरोसा',
        tamilMeaning: 'நம்பிக்கை',
        teluguMeaning: 'నమ్మకం / ఆత్మవిశ్వాసం',
        kannadaMeaning: 'ಆತ್ಮವಿಶ್ವಾಸ / ನಂಬಿಕೆ',
        exampleSentence:
            'Atahaddathu bithiqah amama al-jumhur (I speak with confidence before the audience).',
      ),
      EssentialWordModel(
        word: 'مرونة',
        phonetic: 'murunah  •  /mu-roo-nah/',
        color: Color(0xFFF97316),
        meaningMl: 'വഴക്കം (Flexibility)',
        hindiMeaning: 'लचीलापन',
        tamilMeaning: 'நெகிழ்வுத்தன்மை',
        teluguMeaning: 'సరళత / ఫ్లెక్సిబిలిటీ',
        kannadaMeaning: 'ಹೊಂದಾಣಿಕೆ',
        exampleSentence:
            'Al-murunah fi al-hiwar muhimmah jiddan (Flexibility in dialogue is very important).',
      ),
    ],
    sentenceRounds: [
      SentenceChallengeRound(
        id: 8901,
        sentence: 'أُقَدِّمُ نَفْسِي بِثِقَةٍ فِي المُقَابَلَةِ الشَّخْصِيَّةِ',
        translationMl:
            'Uqaddimu nafsi bithiqah fi al-muqabalah al-shakhsiyyah — വ്യക്തിഗത അഭിമുഖത്തിൽ ഞാൻ ആത്മവിശ്വാസത്തോടെ സ്വയം പരിചയപ്പെടുത്തുന്നു',
        translationHi:
            'Uqaddimu nafsi bithiqah fi al-muqabalah al-shakhsiyyah — मैं व्यक्तिगत साक्षात्कार में आत्मविश्वास से अपना परिचय देता हूँ',
        translationTa:
            'Uqaddimu nafsi bithiqah fi al-muqabalah al-shakhsiyyah — நேர்காணலில் நான் நம்பிக்கையுடன் என்னை அறிமுகப்படுத்துகிறேன்',
        hint:
            'Uqaddimu nafsi bithiqah fi al-muqabalah al-shakhsiyyah — I introduce myself with confidence in the personal interview',
        tiles: [
          SentenceTileData(
              id: 'd89_1_1',
              word: 'أُقَدِّمُ نَفْسِي',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd89_1_2',
              word: 'بِثِقَةٍ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd89_1_3',
              word: 'فِي المُقَابَلَةِ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd89_1_4',
              word: 'الشَّخْصِيَّةِ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 8902,
        sentence: 'نَحْتَاجُ إِلَى مَرُونَةٍ وَتَنْسِيقٍ أَثْنَاءَ التَّفَاوُضِ',
        translationMl:
            'Nahtaju ila murunah wa tanseeq athnaa al-tafawud — ചർച്ചകൾക്കിടയിൽ നമുക്ക് വഴക്കവും ഏകോപനവും ആവശ്യമാണ്',
        translationHi:
            'Nahtaju ila murunah wa tanseeq athnaa al-tafawud — बातचीत के दौरान हमें लचीलेपन और समन्वय की आवश्यकता है',
        translationTa:
            'Nahtaju ila murunah wa tanseeq athnaa al-tafawud — பேச்சுவார்த்தையின் போது நமக்கு நெகிழ்வுத்தன்மையும் ஒருங்கிணைப்பும் தேவை',
        hint:
            'Nahtaju ila murunah wa tanseeq athnaa al-tafawud — We need flexibility and coordination during negotiation',
        tiles: [
          SentenceTileData(
              id: 'd89_2_1',
              word: 'نَحْتَاجُ إِلَى',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd89_2_2',
              word: 'مَرُونَةٍ وَتَنْسِيقٍ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd89_2_3',
              word: 'أَثْنَاءَ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd89_2_4',
              word: 'التَّفَاوُضِ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 8903,
        sentence: 'تَصَرَّفَ الفَرِيقُ بِسُرْعَةٍ فِي حَالَةِ الطَّوَارِئِ',
        translationMl:
            'Tasarrafa al-fareeq bisurah fi halat al-tawari — അടിയന്തര സാഹചര്യത്തിൽ ടീം വേഗത്തിൽ പ്രവർത്തിച്ചു',
        translationHi:
            'Tasarrafa al-fareeq bisurah fi halat al-tawari — आपात स्थिति में टीम ने तेजी से कार्रवाई की',
        translationTa:
            'Tasarrafa al-fareeq bisurah fi halat al-tawari — அவசர நிலையில் குழு விரைவாகச் செயல்பட்டது',
        hint:
            'Tasarrafa al-fareeq bisurah fi halat al-tawari — The team acted quickly in the emergency',
        tiles: [
          SentenceTileData(
              id: 'd89_3_1',
              word: 'تَصَرَّفَ الفَرِيقُ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd89_3_2',
              word: 'بِسُرْعَةٍ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd89_3_3',
              word: 'فِي حَالَةِ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd89_3_4',
              word: 'الطَّوَارِئِ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 8904,
        sentence: 'هَلْ يُمْكِنُكَ تَوْضِيحُ التَّوْصِيَةِ الأَخِيرَةِ لِلْفَرِيقِ؟',
        translationMl:
            'Hal yumkinuka tawdeeh al-tawsiyah al-akheerah lil-fareeq? — അവസാനത്തെ ശുപാർശ ടീമിന് വിശദീകരിക്കാമോ?',
        translationHi:
            'Hal yumkinuka tawdeeh al-tawsiyah al-akheerah lil-fareeq? — क्या आप टीम को अंतिम सिफारिश स्पष्ट कर सकते हैं?',
        translationTa:
            'Hal yumkinuka tawdeeh al-tawsiyah al-akheerah lil-fareeq? — இறுதிப் பரிந்துரையைக் குழுவிற்கு விளக்க முடியுமா?',
        hint:
            'Hal yumkinuka tawdeeh al-tawsiyah al-akheerah lil-fareeq? — Can you clarify the final recommendation for the team?',
        tiles: [
          SentenceTileData(
              id: 'd89_4_1',
              word: 'هَلْ يُمْكِنُكَ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd89_4_2',
              word: 'تَوْضِيحُ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd89_4_3',
              word: 'التَّوْصِيَةِ الأَخِيرَةِ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd89_4_4',
              word: 'لِلْفَرِيقِ؟',
              colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 8905,
        sentence: 'أَخَذَتِ القَائِدَةُ المُبَادَرَةَ فِي المُحَاكَاةِ الكُبْرَى',
        translationMl:
            'Akhadhat al-qaidah al-mubadarah fi al-muhakah al-kubra — മഹാ സിമുലേഷനിൽ നേതാവ് മുൻകൈയെടുത്തു',
        translationHi:
            'Akhadhat al-qaidah al-mubadarah fi al-muhakah al-kubra — महा सिमुलेशन में लीडर ने पहल की',
        translationTa:
            'Akhadhat al-qaidah al-mubadarah fi al-muhakah al-kubra — பெரிய உருவகப்படுத்துதலில் தலைவர் முன்முயற்சி எடுத்தார்',
        hint:
            'Akhadhat al-qaidah al-mubadarah fi al-muhakah al-kubra — The leader took the initiative in the grand simulation',
        tiles: [
          SentenceTileData(
              id: 'd89_5_1',
              word: 'أَخَذَتِ القَائِدَةُ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd89_5_2',
              word: 'المُبَادَرَةَ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd89_5_3',
              word: 'فِي المُحَاكَاةِ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd89_5_4',
              word: 'الكُبْرَى',
              colorType: SentenceTileColor.cyan),
        ],
      ),
    ],
    vocabCheckpoints: [
      {
        'word': 'مُحَاكَاة',
        'meaningEn': 'Muhakah — Simulation',
        'meaningMl': 'മുഹാകാത് — സിമുലേഷൻ',
        'meaningNative': 'Muhakah — സിമുലേഷൻ',
        'emoji': '🎭',
        'sentence': 'نَتَدَرَّبُ عَبْرَ مُحَاكَاةٍ حَيَّة (Natadarrabu abra muhakah hayyah)',
        'sentenceMl': 'തത്സമയ സിമുലേഷനിലൂടെ നാം പരിശീലിക്കുന്നു'
      },
      {
        'word': 'تَفَاوُض',
        'meaningEn': 'Tafawud — Negotiation',
        'meaningMl': 'തഫാവുദ് — ചർച്ച',
        'meaningNative': 'Tafawud — ചർച്ച',
        'emoji': '🤝',
        'sentence': 'بَدَأَتْ جَوْلَةُ التَّفَاوُض (Badaat jawlat al-tafawud)',
        'sentenceMl': 'ചർച്ചയുടെ ഘട്ടം ആരംഭിച്ചു'
      },
      {
        'word': 'مُقَابَلَة',
        'meaningEn': 'Muqabalah — Interview',
        'meaningMl': 'മുഖാബല — അഭിമുഖം',
        'meaningNative': 'Muqabalah — അഭിമുഖം',
        'emoji': '💼',
        'sentence': 'لَدَيَّ مُقَابَلَةُ عَمَلٍ غَدًا (Ladayya muqabalat amal ghadan)',
        'sentenceMl': 'എനിക്ക് നാളെ ഒരു ജോലി അഭിമുഖം ഉണ്ട്'
      },
      {
        'word': 'طَوَارِئ',
        'meaningEn': 'Tawari — Emergency',
        'meaningMl': 'തവാരിഅ് — അടിയന്തരാവസ്ഥ',
        'meaningNative': 'Tawari — അടിയന്തരാവസ്ഥ',
        'emoji': '🚨',
        'sentence': 'لَدَيْنَا خِطَّةُ طَوَارِئَ جَاهِزَة (Ladayna khittat tawari jahizah)',
        'sentenceMl': 'നമ്മുടെ പക്കൽ ഒരു അടിയന്തര പദ്ധതി തയ്യാറാണ്'
      },
      {
        'word': 'تَوْضِيح',
        'meaningEn': 'Tawdeeh — Clarification',
        'meaningMl': 'തൗദീഹ് — വിശദീകരണം',
        'meaningNative': 'Tawdeeh — വിശദീകരണം',
        'emoji': '🔍',
        'sentence': 'شُكْرًا عَلَى هَذَا التَّوْضِيح (Shukran ala hadha al-tawdeeh)',
        'sentenceMl': 'ഈ വിശദീകരണത്തിന് നന്ദി'
      },
      {
        'word': 'تَوْصِيَة',
        'meaningEn': 'Tawsiyah — Recommendation',
        'meaningMl': 'തൗസിയ — ശുപാർശ',
        'meaningNative': 'Tawsiyah — ശുപാർശ',
        'emoji': '📝',
        'sentence': 'أَخَذْنَا بِتَوْصِيَتِكَ العَمَلِيَّة (Akhadhna bitawsiyatika al-amaliyyah)',
        'sentenceMl': 'ഞങ്ങൾ നിന്റെ പ്രായോഗിക ശുപാർശ സ്വീകരിച്ചു'
      },
      {
        'word': 'مُبَادَرَة',
        'meaningEn': 'Mubadarah — Initiative',
        'meaningMl': 'മുബാദറ — മുൻകൈ',
        'meaningNative': 'Mubadarah — മുൻകൈ',
        'emoji': '🚀',
        'sentence': 'هَذِهِ مُبَادَرَةٌ مُتَمَيِّزَة (Hadhihi mubadarah mutamayyizah)',
        'sentenceMl': 'ഇതൊരു മികച്ച സംരംഭമാണ്'
      },
      {
        'word': 'تَنْسِيق',
        'meaningEn': 'Tanseeq — Coordination',
        'meaningMl': 'തൻസീഖ് — ഏകോപനം',
        'meaningNative': 'Tanseeq — ഏകോപനം',
        'emoji': '🔗',
        'sentence': 'نَعْمَلُ بِتَنْسِيقٍ مُسْتَمِرّ (Na\'malu bitanseeq mustamirr)',
        'sentenceMl': 'ഞങ്ങൾ തുടർച്ചയായ ഏകോപനത്തോടെ പ്രവർത്തിക്കുന്നു'
      },
      {
        'word': 'ثِقَة',
        'meaningEn': 'Thiqah — Confidence / Trust',
        'meaningMl': 'ഥിഖ — ആത്മവിശ്വാസം',
        'meaningNative': 'Thiqah — ആത്മവിശ്വാസം',
        'emoji': '🦁',
        'sentence': 'ثِقَتُكَ بِنَفْسِكَ تُقْنِعُ الآخَرِين (Thiqatuka binafsika tuqniu al-akhareen)',
        'sentenceMl': 'നിന്റെ ആത്മവിശ്വാസം മറ്റുള്ളവരെ ബോധ്യപ്പെടുത്തുന്നു'
      },
      {
        'word': 'مَرُونَة',
        'meaningEn': 'Murunah — Flexibility',
        'meaningMl': 'മുറൂന — വഴക്കം',
        'meaningNative': 'Murunah — വഴക്കം',
        'emoji': '🤸',
        'sentence': 'تَعَامَلَ مَعَ المَوْقِفِ بِمَرُونَة (Taamala maa al-mawqif bimurunah)',
        'sentenceMl': 'അവൻ സാഹചര്യത്തെ വഴക്കത്തോടെ കൈകാര്യം ചെയ്തു'
      },
      {
        'word': 'مِنْ فَضْلِكَ وَضِّحْ',
        'meaningEn': 'Min fadlika waddih — Please clarify',
        'meaningMl': 'ദയവായി വിശദീകരിക്കൂ',
        'meaningNative': 'Min fadlika waddih — വിശദീകരിക്കൂ',
        'emoji': '💡',
        'sentence': 'مِنْ فَضْلِكَ وَضِّحِ النُّقْطَةَ الثَّانِيَة (Min fadlika waddih al-nuqtah al-thaniyah)',
        'sentenceMl': 'ദയവായി രണ്ടാമത്തെ പോയിന്റ് വിശദീകരിക്കൂ'
      },
      {
        'word': 'نُقْطَةُ التِقَاء',
        'meaningEn': 'Nuqtat Iltiqaa — Common ground',
        'meaningMl': 'നുഖ്തത്തു ഇൽതിഖാഅ് — പൊതുവായ ധാരണ',
        'meaningNative': 'Nuqtat Iltiqaa — പൊതുവായ ധാരണ',
        'emoji': '🌉',
        'sentence': 'وَجَدْنَا نُقْطَةَ التِقَاءٍ بَيْنَنَا (Wajadna nuqtat iltiqaa baynana)',
        'sentenceMl': 'ഞങ്ങൾക്കിടയിൽ പൊതുവായ ഒരു ധാരണ കണ്ടെത്തി'
      },
    ],
    spokenPlan: DaySpokenSimulatorPlan(
      day: 89,
      topicTitle: 'Spoken Arabic — Day 89 Grand Simulation: Full Real-World Conversations',
      topicTitleMl: 'സ്പോക്കൺ അറബിക് — ദിവസം 89 മഹാ സിമുലേഷൻ: യഥാർത്ഥ സംഭാഷണങ്ങൾ',
      scenarioContext:
          'Handle 6 high-stakes real-world simulations in Arabic: job interview, contract negotiation, emergency response, team coordination, client clarification, and executive recommendation!',
      exchanges: [
        SpokenDialogueExchange(
          stepIndex: 1,
          avatarPrompt:
              'أَهْلًا بِكَ فِي المُقَابَلَةِ! حَدِّثْنَا عَنْ أَبْرَزِ نِقَاطِ قُوَّتِكَ. (Ahlan bika fi al-muqabalah! Haddithna an abraz niqat quwwatika.)',
          avatarPromptMl: 'അഭിമുഖത്തിലേക്ക് സ്വാഗതം! നിന്റെ പ്രധാന ശക്തികളെക്കുറിച്ച് പറയൂ.',
          responseOptions: [
            'أَتَمَيَّزُ بِالمُبَادَرَةِ وَالقُدْرَةِ عَلَى التَّنْسِيقِ مَعَ الفَرِيقِ (Atamayyazu bil-mubadarah wal-qudrah ala al-tanseeq maa al-fareeq)',
            'الغُرْفَةُ مُكَيَّفَةٌ وَجَمِيلَةٌ (Al-ghurfah mukayyafah wa jameelah)',
            'أَنَا أُحِبُّ السَّبَاحَةَ (Ana uhibbu al-sibahah)',
          ],
          bestResponseIndex: 0,
          speechTip:
              '"أَتَمَيَّزُ بِـ..." (I stand out in / My strength is...) is the gold-standard interview opener.',
        ),
        SpokenDialogueExchange(
          stepIndex: 2,
          avatarPrompt:
              'السِّعْرُ المُقْتَرَحُ أَعْلَى مِنْ مِيزَانِيَّتِنَا، هَلْ هُنَاكَ مَرُونَةٌ؟ (Al-si\'r al-muqtarah a\'la min mizaniyyatina, hal hunaka murunah?)',
          avatarPromptMl: 'നിർദ്ദേശിച്ച വില ഞങ്ങളുടെ ബജറ്റിനേക്കാൾ കൂടുതലാണ്, എന്തെങ്കിലും വഴക്കമുണ്ടോ?',
          responseOptions: [
            'نَعَمْ، يُمْكِنُنَا التَّفَاوُضُ عَلَى خُطَّةِ دَفْعٍ مَرِنَةٍ (Naam, yumkinuna al-tafawud ala khittat daf\' marinah)',
            'المَطْعَمُ يَغْلِقُ فِي العَاشِرَةِ (Al-matam yaghliqu fi al-ashirah)',
            'اللَّوْنُ الأَخْضَرُ جَمِيلٌ (Al-lawn al-akhdar jameel)',
          ],
          bestResponseIndex: 0,
          speechTip: 'Offer options smoothly with "يُمْكِنُنَا التَّفَاوُضُ عَلَى..." (We can negotiate on...).',
        ),
        SpokenDialogueExchange(
          stepIndex: 3,
          avatarPrompt:
              'لَقَدْ حَدَثَ تَأْخِيرٌ طَارِئٌ فِي الشَّحْنَةِ، مَا الخِطَّةُ البَدِيلَةُ؟ (Laqad hadatha ta\'kheer tari fi al-shahnah, ma al-khittah al-badeelah?)',
          avatarPromptMl: 'ഷിപ്പ്‌മെന്റിൽ അപ്രതീക്ഷിതമായ താമസമുണ്ടായി, എന്താണ് ബദൽ പദ്ധതി?',
          responseOptions: [
            'سَنُفَعِّلُ خِطَّةَ الطَّوَارِئِ فَوْرًا وَنُبْلِغُ العَمِيلَ بِشَفَافِيَّةٍ (Sanufailu khittat al-tawari fawran wa nublighu al-ameel bishafafiyyah)',
            'أَقْرَأُ الجَرِيدَةَ كُلَّ يَوْمٍ (Aqrau al-jareedah kulla yawm)',
            'الطَّقْسُ بَارِدٌ قَلِيلًا (Al-taqs barid qaleelan)',
          ],
          bestResponseIndex: 0,
          speechTip: '"فَوْرًا" (immediately) + "بِشَفَافِيَّةٍ" (transparently) shows calm crisis leadership.',
        ),
        SpokenDialogueExchange(
          stepIndex: 4,
          avatarPrompt:
              'لَمْ أَفْهَمِ البَنْدَ الثَّالِثَ، هَلْ يُمْكِنُكَ التَّوْضِيحُ؟ (Lam afham al-band al-thalith, hal yumkinuka al-tawdeeh?)',
          avatarPromptMl: 'മൂന്നാമത്തെ വ്യവസ്ഥ എനിക്ക് മനസ്സിലായില്ല, വിശദീകരിക്കാമോ?',
          responseOptions: [
            'بِكُلِّ سُرُورٍ، المَقْصُودُ هُوَ تَحْدِيدُ مَوْعِدِ التَّسْلِيمِ النِّهَائِيِّ (Bikulli surur, al-maqsud huwa tahdeed maw\'id al-tasleem al-nihai)',
            'اشْتَرَيْتُ سَاعَةً جَدِيدَةً (Ishtaraytu saatan jadeedah)',
            'المَكْتَبَةُ قَرِيبَةٌ جِدًّا (Al-maktabah qareebah jiddan)',
          ],
          bestResponseIndex: 0,
          speechTip: '"بِكُلِّ سُرُورٍ، المَقْصُودُ هُوَ..." = With pleasure, what is meant is...',
        ),
        SpokenDialogueExchange(
          stepIndex: 5,
          avatarPrompt:
              'كَيْفَ نَضْمَنُ التَّنْسِيقَ بَيْنَ الفِرَقِ المُخْتَلِفَةِ؟ (Kayfa nadmanu al-tanseeq bayna al-firaq al-mukhtalifah?)',
          avatarPromptMl: 'വ്യത്യസ്ത ടീമുകൾ തമ്മിലുള്ള ഏകോപനം നമുക്ക് എങ്ങനെ ഉറപ്പാക്കാം?',
          responseOptions: [
            'نَعْقِدُ اجْتِمَاعًا أُسْبُوعِيًّا وَنَتَابِعُ الأَهْدَافَ عَبْرَ المَنَصَّةِ (Na\'qidu ijtimaan usbu\'iyyan wa nutabiu al-ahdaf abra al-minassah)',
            'الحَدِيقَةُ مَلِيئَةٌ بِالأَشْجَارِ (Al-hadeeqah maleeah bil-ashjar)',
            'أَنَا ذَاهِبٌ إِلَى البَيْتِ (Ana dhahib ila al-bayt)',
          ],
          bestResponseIndex: 0,
          speechTip: '"نَعْقِدُ اجْتِمَاعًا" = We hold a meeting.',
        ),
        SpokenDialogueExchange(
          stepIndex: 6,
          avatarPrompt:
              'مَا تَوْصِيَتُكَ النِّهَائِيَّةُ بَعْدَ هَذِهِ المُحَاكَاةِ؟ (Ma tawsiyatuka al-nihaiyyah ba\'da hadhihi al-muhakah?)',
          avatarPromptMl: 'ഈ സിമുലേഷന് ശേഷമുള്ള നിന്റെ അവസാന ശുപാർശ എന്താണ്?',
          responseOptions: [
            'أُوصِي بِالبَدْءِ فَوْرًا مَعَ الحِفَاظِ عَلَى المَرُونَةِ وَالثِّقَةِ (Usi bil-bad\' fawran maa al-hifadh ala al-murunah wal-thiqah)',
            'السَّفَرُ بِالقِطَارِ مُمْتِعٌ (Al-safar bil-qitar mumti)',
            'تَنَاوَلْتُ الغَدَاءَ مَعَ صَدِيقِي (Tanawaltu al-ghadaa maa sadeeqi)',
          ],
          bestResponseIndex: 0,
          speechTip: '"أُوصِي بِـ..." = I recommend...',
        ),
      ],
    ),
    usefulPhrases: DayUsefulPhrases(
      day: 89,
      anchorTheme: 'Real-World Mastery Anchors (بِكُلِّ سُرُور / أُوصِي بِـ / نُقْطَةُ التِقَاء)',
      anchorWord: 'مُحَاكَاة',
      emoji: '🌐',
      descriptionEn:
          'Navigate interviews, negotiations, emergencies, and live meetings with effortless confidence!',
      descriptionMl:
          'അഭിമുഖങ്ങൾ, ചർച്ചകൾ, അടിയന്തര സാഹചര്യങ്ങൾ, മീറ്റിംഗുകൾ എന്നിവ ആത്മവിശ്വാസത്തോടെ കൈകാര്യം ചെയ്യാം!',
      phrases: [
        UsefulPhraseItem(
          phraseEn: 'أَتَمَيَّزُ بِالمُبَادَرَةِ وَحَلِّ المُشْكِلَات',
          meaningMl:
              'Atamayyazu bil-mubadarah wa hall al-mushkilat — മുൻകൈയെടുക്കുന്നതിലും പ്രശ്നപരിഹാരത്തിലുമാണ് എന്റെ മികവ്',
          meaningTa:
              'Atamayyazu bil-mubadarah wa hall al-mushkilat — முன்முயற்சி மற்றும் சிக்கல் தீர்ப்பதில் நான் சிறந்து விளங்குகிறேன்',
          meaningHi:
              'Atamayyazu bil-mubadarah wa hall al-mushkilat — पहल करने और समस्या सुलझाने में मेरी विशेषता है',
          meaningKn:
              'Atamayyazu bil-mubadarah wa hall al-mushkilat — ಉಪಕ್ರಮ ಮತ್ತು ಸಮಸ್ಯೆ ಪರಿಹಾರದಲ್ಲಿ ನಾನು ಪರಿಣತಿ ಹೊಂದಿದ್ದೇನೆ',
          anchorWord: 'أَتَمَيَّزُ بِـ',
          tip: 'أَتَمَيَّزُ بِـ... = My distinguishing strength is...',
        ),
        UsefulPhraseItem(
          phraseEn: 'يُمْكِنُنَا التَّفَاوُضُ لِلْوُصُولِ إِلَى نُقْطَةِ التِقَاء',
          meaningMl:
              'Yumkinuna al-tafawud lil-wusul ila nuqtat iltiqaa — പൊതുവായ ഒരു ധാരണയിലെത്താൻ നമുക്ക് ചർച്ച ചെയ്യാം',
          meaningTa:
              'Yumkinuna al-tafawud lil-wusul ila nuqtat iltiqaa — பொதுவான உடன்பாட்டை எட்ட நாம் பேச்சுவார்த்தை நடத்தலாம்',
          meaningHi:
              'Yumkinuna al-tafawud lil-wusul ila nuqtat iltiqaa — आम सहमति पर पहुँचने के लिए हम बातचीत कर सकते हैं',
          meaningKn:
              'Yumkinuna al-tafawud lil-wusul ila nuqtat iltiqaa — ಸಾಮಾನ್ಯ ಒಪ್ಪಂದಕ್ಕೆ ಬರಲು ನಾವು ಮಾತುಕತೆ ನಡೆಸಬಹುದು',
          anchorWord: 'نُقْطَةِ التِقَاء',
          tip: 'نُقْطَةُ التِقَاء = Common ground.',
        ),
        UsefulPhraseItem(
          phraseEn: 'بِكُلِّ سُرُورٍ، المَقْصُودُ هُوَ التَّوْضِيحُ الكَامِل',
          meaningMl:
              'Bikulli surur, al-maqsud huwa al-tawdeeh al-kamil — സന്തോഷത്തോടെ, പൂർണ്ണമായ വ്യക്തത വരുത്തുക എന്നതാണ് ഉദ്ദേശ്യം',
          meaningTa:
              'Bikulli surur, al-maqsud huwa al-tawdeeh al-kamil — மகிழ்ச்சியுடன், முழுமையான விளக்கம் அளிப்பதே நோக்கம்',
          meaningHi:
              'Bikulli surur, al-maqsud huwa al-tawdeeh al-kamil — खुशी से, इसका उद्देश्य पूर्ण स्पष्टीकरण है',
          meaningKn:
              'Bikulli surur, al-maqsud huwa al-tawdeeh al-kamil — ಸಂತೋಷದಿಂದ, ಇದರ ಉದ್ದೇಶ ಸಂಪೂರ್ಣ ಸ್ಪಷ್ಟೀಕರಣವಾಗಿದೆ',
          anchorWord: 'المَقْصُودُ هُوَ',
          tip: 'المَقْصُودُ هُوَ... = What is meant is...',
        ),
        UsefulPhraseItem(
          phraseEn: 'نَتَعَامَلُ مَعَ الطَّوَارِئِ بِهُدُوءٍ وَمَرُونَة',
          meaningMl:
              'Nataamalu maa al-tawari bihudu wa murunah — അടിയന്തര സാഹചര്യങ്ങളെ ഞങ്ങൾ ശാന്തതയോടെയും വഴക്കത്തോടെയും നേരിടുന്നു',
          meaningTa:
              'Nataamalu maa al-tawari bihudu wa murunah — அவசர நிலைகளை அமைதியாகவும் நெகிழ்வுத்தன்மையுடனும் கையாள்கிறோம்',
          meaningHi:
              'Nataamalu maa al-tawari bihudu wa murunah — हम आपात स्थितियों को शांति और लचीलेपन से संभालते हैं',
          meaningKn:
              'Nataamalu maa al-tawari bihudu wa murunah — ನಾವು ತುರ್ತು ಪರಿಸ್ಥಿತಿಗಳನ್ನು ಶಾಂತವಾಗಿ ಮತ್ತು ಹೊಂದಾಣಿಕೆಯಿಂದ ನಿರ್ವಹಿಸುತ್ತೇವೆ',
          anchorWord: 'مَرُونَة',
          tip: 'بِهُدُوءٍ وَمَرُونَة = Calmly and flexibly.',
        ),
        UsefulPhraseItem(
          phraseEn: 'أُوصِي بِتَعْزِيزِ التَّنْسِيقِ بَيْنَ الأَقْسَام',
          meaningMl:
              'Usi bita\'zeez al-tanseeq bayna al-aqsam — വകുപ്പുകൾ തമ്മിലുള്ള ഏകോപനം ശക്തിപ്പെടുത്താൻ ഞാൻ ശുപാർശ ചെയ്യുന്നു',
          meaningTa:
              'Usi bita\'zeez al-tanseeq bayna al-aqsam — துறைகளுக்கு இடையிலான ஒருங்கிணைப்பை வலுப்படுத்தப் பரிந்துரைக்கிறேன்',
          meaningHi:
              'Usi bita\'zeez al-tanseeq bayna al-aqsam — मैं विभागों के बीच समन्वय बढ़ाने की सिफारिश करता हूँ',
          meaningKn:
              'Usi bita\'zeez al-tanseeq bayna al-aqsam — ವಿಭಾಗಗಳ ನಡುವಿನ ಸಮನ್ವಯವನ್ನು ಬಲಪಡಿಸಲು ನಾನು ಶಿಫಾರಸು ಮಾಡುತ್ತೇನೆ',
          anchorWord: 'أُوصِي بِـ',
          tip: 'أُوصِي بِـ + Masdar/Noun = I recommend...',
        ),
        UsefulPhraseItem(
          phraseEn: 'لَوْلَا التَّنْسِيقُ الجَيِّدُ لَمَا نَجَحْنَا',
          meaningMl:
              'Lawla al-tanseeq al-jayyid lama najahna — നല്ല ഏകോപനം ഇല്ലായിരുന്നുവെങ്കിൽ നാം വിജയിക്കുമായിരുന്നില്ല',
          meaningTa:
              'Lawla al-tanseeq al-jayyid lama najahna — நல்ல ஒருங்கிணைப்பு இல்லையென்றால் நாம் வெற்றி பெற்றிருக்க மாட்டோம்',
          meaningHi:
              'Lawla al-tanseeq al-jayyid lama najahna — अच्छे समन्वय के बिना हम सफल नहीं होते',
          meaningKn:
              'Lawla al-tanseeq al-jayyid lama najahna — ಉತ್ತಮ ಸಮನ್ವಯವಿಲ್ಲದಿದ್ದರೆ ನಾವು ಯಶಸ್ವಿಯಾಗುತ್ತಿರಲಿಲ್ಲ',
          anchorWord: 'لَوْلَا',
          tip: 'لَوْلَا X لَمَا Y = Were it not for X, Y would not have happened!',
        ),
      ],
    ),
    readingPassages: [
      {
        'part': 1,
        'title': 'فِي غُرْفَةِ المُقَابَلَة (Inside the Interview Room) 💼',
        'bannerEmoji': '💼 🦁 🗣️',
        'paragraphEn':
            'فِي المُقَابَلَةِ الشَّخْصِيَّةِ، لَا تَسْرُدْ سِيرَتَكَ فَقَطْ، بَلْ تَحَدَّثْ بِثِقَةٍ عَنْ مُبَادَرَاتِكَ وَكَيْفَ تَنَسَّقْتَ مَعَ فَرِيقِكَ لِتَحْقِيقِ النَّتَائِجِ.\n'
                '(Fi al-muqabalah al-shakhsiyyah, la tasrud sirataka faqat, bal tahaddath bithiqah an mubadaratika wa kayfa tanassaqta maa fareeqika litahqeeq al-nataij.)\n'
                'മലയാളം: വ്യക്തിഗത അഭിമുഖത്തിൽ നിങ്ങളുടെ ബയോഡാറ്റ വെറുതെ വായിക്കുകയല്ല, മറിച്ച് നിങ്ങളുടെ മുൻകൈകളെക്കുറിച്ചും ഫലങ്ങൾ നേടാൻ ടീമുമായി എങ്ങനെ ഏകോപിപ്പിച്ചു എന്നതിനെക്കുറിച്ചും ആത്മവിശ്വാസത്തോടെ സംസാരിക്കുക.',
        'readAloudTarget':
            'Fi al-muqabalah al-shakhsiyyah, tahaddath bithiqah an mubadaratika wa kayfa tanassaqta maa fareeqika.',
      },
      {
        'part': 2,
        'title': 'طَاوِلَةُ التَّفَاوُض (The Negotiation Table) 🤝',
        'bannerEmoji': '🤝 ⚖️ 🌉',
        'paragraphEn':
            'التَّفَاوُضُ النَّاجِحُ يَقُومُ عَلَى المَرُونَةِ وَالِاسْتِمَاعِ. عِنْدَمَا نُوَضِّحُ مَصَالِحَنَا بِهُدُوءٍ، نَجِدُ نُقْطَةَ التِقَاءٍ تُرْضِي جَمِيعَ الأَطْرَافِ.\n'
                '(Al-tafawud al-najih yaqumu ala al-murunah wal-istima. Indama nuwaddihu masalihana bihudu, najidu nuqtat iltiqaa turdi jami al-atraf.)\n'
                'മലയാളം: വിജയകരമായ ചർച്ച വഴക്കത്തിലും ശ്രദ്ധയോടെ കേൾക്കുന്നതിലും അധിഷ്ഠിതമാണ്. നമ്മുടെ താൽപ്പര്യങ്ങൾ ശാന്തമായി വ്യക്തമാക്കുമ്പോൾ, എല്ലാ കക്ഷികൾക്കും തൃപ്തികരമായ പൊതുധാരണ കണ്ടെത്താനാകും.',
        'readAloudTarget':
            'Al-tafawud al-najih yaqumu ala al-murunah wal-istima. Najidu nuqtat iltiqaa turdi jami al-atraf.',
      },
      {
        'part': 3,
        'title': 'إِدَارَةُ الطَّوَارِئ (Crisis & Emergency Response) 🚨',
        'bannerEmoji': '🚨 ⚡ 🛡️',
        'paragraphEn':
            'فِي حَالَةِ الطَّوَارِئِ، تَظْهَرُ قُوَّةُ التَّنْسِيقِ. فَالْقَائِدُ الهَادِئُ يُقَدِّمُ تَوْضِيحًا سَرِيعًا، وَيُصْدِرُ تَوْصِيَةً وَاضِحَةً تَمْنَعُ الِارْتِبَاكَ.\n'
                '(Fi halat al-tawari, tadhharu quwwat al-tanseeq. Fal-qaid al-hadia yuqaddimu tawdeehan sareean, wa yusdiru tawsiyatan wadihah tamnau al-irtibak.)\n'
                'മലയാളം: അടിയന്തര സാഹചര്യങ്ങളിലാണ് ഏകോപനത്തിന്റെ കരുത്ത് തെളിയുന്നത്. ശാന്തനായ നേതാവ് വേഗത്തിൽ വിശദീകരണം നൽകുകയും ആശയക്കുഴപ്പം തടയുന്ന വ്യക്തമായ ശുപാർശ പുറപ്പെടുവിക്കുകയും ചെയ്യുന്നു.',
        'readAloudTarget':
            'Fi halat al-tawari, yuqaddimu al-qaid tawdeehan sareean wa yusdiru tawsiyatan wadihah.',
      },
      {
        'part': 4,
        'title': 'سِرُّ المُحَاكَاةِ الكُبْرَى (Secret of the Grand Simulation) 🎭',
        'bannerEmoji': '🎭 🌟 🏆',
        'paragraphEn':
            'هَدَفُ المُحَاكَاةِ الكُبْرَى هُوَ التَّحَوُّلُ مِنَ الحِفْظِ إِلَى التَّفْكِيرِ بِالعَرَبِيَّةِ. لَوْلَا المُمَارَسَةُ الحَيَّةُ لَمَا وَصَلْنَا إِلَى هَذِهِ الطَّلَاقَةِ.\n'
                '(Hadaf al-muhakah al-kubra huwa al-tahawwul min al-hifdh ila al-tafkeer bil-arabiyyah. Lawla al-mumarasah al-hayyah lama wasalna ila hadhihi al-talaqah.)\n'
                'മലയാളം: മനഃപാഠമാക്കലിൽ നിന്ന് അറബിയിൽ ചിന്തിക്കുന്നതിലേക്ക് മാറുക എന്നതാണ് മഹാ സിമുലേഷന്റെ ലക്ഷ്യം. തത്സമയ പരിശീലനം ഇല്ലായിരുന്നുവെങ്കിൽ നമുക്ക് ഈ ഒഴുക്കിൽ എത്താൻ കഴിയുമായിരുന്നില്ല.',
        'readAloudTarget':
            'Hadaf al-muhakah al-kubra huwa al-tahawwul min al-hifdh ila al-tafkeer bil-arabiyyah.',
      },
    ],
    verbTimelines: [
      VerbTimelineItem(
        id: 8921,
        baseVerb: 'تَفَاوَضَ',
        meaningMl: 'ചർച്ച ചെയ്യുക / വിലപേശുക (To negotiate — Tafawada)',
        past: 'تَفَاوَضَ',
        present: 'يَتَفَاوَضُ',
        future: 'سَيَتَفَاوَضُ',
        pastSentence: 'تَفَاوَضَ عَلَى الشُّرُوطِ (Tafawada ala al-shurut)',
        presentSentence: 'يَتَفَاوَضُ بِمَرُونَةٍ (Yatafawadu bimurunah)',
        futureSentence: 'سَيَتَفَاوَضُ غَدًا (Sayatafawadu ghadan)',
        rhythmChant: 'تَفَاوَضَ → يَتَفَاوَضُ → سَيَتَفَاوَضُ',
        grammarTrapMl: 'Form VI verb (تَفَاعَلَ → يَتَفَاعَلُ): mutual action with مَعَ or عَلَى.',
      ),
      VerbTimelineItem(
        id: 8922,
        baseVerb: 'وَضَّحَ',
        meaningMl: 'വ്യക്തമാക്കുക (To clarify — Waddaha)',
        past: 'وَضَّحَ',
        present: 'يُوَضِّحُ',
        future: 'سَيُوَضِّحُ',
        pastSentence: 'وَضَّحَ الفِكْرَةَ لِلْجَمِيعِ (Waddaha al-fikrah lil-jami)',
        presentSentence: 'يُوَضِّحُ البَنْدَ الثَّالِثَ (Yuwaddihu al-band al-thalith)',
        futureSentence: 'سَيُوَضِّحُ التَّفَاصِيلَ (Sayuwaddihu al-tafaseel)',
        rhythmChant: 'وَضَّحَ → يُوَضِّحُ → سَيُوَضِّحُ',
        grammarTrapMl: 'Form II verb: verbal noun is تَوْضِيح (clarification).',
      ),
      VerbTimelineItem(
        id: 8923,
        baseVerb: 'أَوْصَى',
        meaningMl: 'ശുപാർശ ചെയ്യുക (To recommend — Awsa)',
        past: 'أَوْصَى',
        present: 'يُوصِي',
        future: 'سَيُوصِي',
        pastSentence: 'أَوْصَى بِاتِّخَاذِ الخُطْوَةِ (Awsa bittikhadh al-khutwah)',
        presentSentence: 'يُوصِي بِالتَّنْسِيقِ المُسْتَمِرِّ (Yusi bil-tanseeq al-mustamirr)',
        futureSentence: 'سَيُوصِي بِالِاسْتِثْمَارِ (Sayusi bil-istithmar)',
        rhythmChant: 'أَوْصَى → يُوصِي → سَيُوصِي',
        grammarTrapMl: 'Always pair أَوْصَى with بِـ (with/by)!',
      ),
      VerbTimelineItem(
        id: 8924,
        baseVerb: 'نَسَّقَ',
        meaningMl: 'ഏകോപിപ്പിക്കുക (To coordinate — Nassaqa)',
        past: 'نَسَّقَ',
        present: 'يُنَسِّقُ',
        future: 'سَيُنَسِّقُ',
        pastSentence: 'نَسَّقَ مَعَ الفَرِيقِ (Nassaqa maa al-fareeq)',
        presentSentence: 'يُنَسِّقُ المَوَاعِيدَ (Yunassiqu al-mawaeed)',
        futureSentence: 'سَيُنَسِّقُ الِاجْتِمَاعَ (Sayunassiqu al-ijtima)',
        rhythmChant: 'نَسَّقَ → يُنَسِّقُ → سَيُنَسِّقُ',
        grammarTrapMl: 'Form II verb: verbal noun is تَنْسِيق (coordination).',
      ),
      VerbTimelineItem(
        id: 8925,
        baseVerb: 'تَصَرَّفَ',
        meaningMl: 'പെരുമാറുക / പ്രവർത്തിക്കുക (To act / behave — Tasarrafa)',
        past: 'تَصَرَّفَ',
        present: 'يَتَصَرَّفُ',
        future: 'سَيَتَصَرَّفُ',
        pastSentence: 'تَصَرَّفَ بِحِكْمَةٍ (Tasarrafa bihikmah)',
        presentSentence: 'يَتَصَرَّفُ بِثِقَةٍ فِي الطَّوَارِئِ (Yatasarrafu bithiqah)',
        futureSentence: 'سَيَتَصَرَّفُ بِسُرْعَةٍ (Sayatasarrafu bisurah)',
        rhythmChant: 'تَصَرَّفَ → يَتَصَرَّفُ → سَيَتَصَرَّفُ',
        grammarTrapMl: 'Form V verb: تَصَرَّفَ بِـ + adverbial noun (بِحِكْمَةٍ / بِسُرْعَةٍ).',
      ),
      VerbTimelineItem(
        id: 8926,
        baseVerb: 'بَادَرَ',
        meaningMl: 'മുൻകൈയെടുക്കുക (To take initiative — Badara)',
        past: 'بَادَرَ',
        present: 'يُبَادِرُ',
        future: 'سَيُبَادِرُ',
        pastSentence: 'بَادَرَ إِلَى المُسَاعَدَةِ (Badara ila al-musaadah)',
        presentSentence: 'يُبَادِرُ بِطَرْحِ الحُلُولِ (Yubadiru bitarh al-hulul)',
        futureSentence: 'سَيُبَادِرُ غَدًا (Sayubadiru ghadan)',
        rhythmChant: 'بَادَرَ → يُبَادِرُ → سَيُبَادِرُ',
        grammarTrapMl: 'Form III verb: فَاعَلَ → يُفَاعِلُ (بَادَرَ → يُبَادِرُ).',
      ),
    ],
    chatReplyScenarios: [
      ChatReplyScenario(
        id: 8931,
        avatarPrompt:
            'مَا أَبْرَزُ مِيزَةٍ لَدَيْكَ فِي العَمَلِ؟ (Ma abraz meezah ladayka fi al-amal?)',
        avatarPromptMl: 'ജോലിയിൽ നിന്റെ ഏറ്റവും വലിയ പ്രത്യേകത എന്താണ്?',
        expectedReply: 'أَتَمَيَّزُ بِالمُبَادَرَةِ وَالتَّنْسِيقِ',
        expectedReplyMl:
            'Atamayyazu bil-mubadarah wal-tanseeq — മുൻകൈയെടുക്കുന്നതിലും ഏകോപനത്തിലുമാണ് എന്റെ മികവ്',
        wordBank: ['أَتَمَيَّزُ', 'بِالمُبَادَرَةِ', 'وَالتَّنْسِيقِ'],
        topicTag: 'Interview',
      ),
      ChatReplyScenario(
        id: 8932,
        avatarPrompt:
            'هَلْ هُنَاكَ مَرُونَةٌ فِي المَوْعِدِ؟ (Hal hunaka murunah fi al-maw\'id?)',
        avatarPromptMl: 'സമയത്തിൽ എന്തെങ്കിലും വഴക്കമുണ്ടോ?',
        expectedReply: 'نَعَمْ يُمْكِنُنَا التَّفَاوُضُ بِمَرُونَةٍ',
        expectedReplyMl:
            'Naam yumkinuna al-tafawud bimurunah — അതെ, നമുക്ക് വഴക്കത്തോടെ ചർച്ച ചെയ്യാം',
        wordBank: ['نَعَمْ', 'يُمْكِنُنَا', 'التَّفَاوُضُ', 'بِمَرُونَةٍ'],
        topicTag: 'Negotiation',
      ),
      ChatReplyScenario(
        id: 8933,
        avatarPrompt:
            'مَاذَا تَفْعَلُونَ فِي حَالَةِ الطَّوَارِئِ؟ (Matha taf\'aluna fi halat al-tawari?)',
        avatarPromptMl: 'അടിയന്തര സാഹചര്യത്തിൽ നിങ്ങൾ എന്ത് ചെയ്യും?',
        expectedReply: 'نَتَصَرَّفُ بِهُدُوءٍ وَنُفَعِّلُ الخِطَّةَ',
        expectedReplyMl:
            'Natasarrafu bihudu wa nufailu al-khittah — ഞങ്ങൾ ശാന്തമായി പ്രവർത്തിക്കുകയും പദ്ധതി നടപ്പാക്കുകയും ചെയ്യുന്നു',
        wordBank: ['نَتَصَرَّفُ', 'بِهُدُوءٍ', 'وَنُفَعِّلُ', 'الخِطَّةَ'],
        topicTag: 'Emergency',
      ),
      ChatReplyScenario(
        id: 8934,
        avatarPrompt:
            'هَلْ يُمْكِنُكَ تَوْضِيحُ الفِكْرَةِ أَكْثَرَ؟ (Hal yumkinuka tawdeeh al-fikrah akthar?)',
        avatarPromptMl: 'ആശയം കുറച്ചുകൂടി വ്യക്തമാക്കാമോ?',
        expectedReply: 'بِكُلِّ سُرُورٍ سَأُوَضِّحُهَا الآنَ',
        expectedReplyMl:
            'Bikulli surur sa-uwaddihuha al-an — സന്തോഷത്തോടെ, ഞാൻ ഇപ്പോൾ അത് വിശദീകരിക്കാം',
        wordBank: ['بِكُلِّ', 'سُرُورٍ', 'سَأُوَضِّحُهَا', 'الآنَ'],
        topicTag: 'Clarify',
      ),
      ChatReplyScenario(
        id: 8935,
        avatarPrompt:
            'بِمَاذَا تُوصِي لِتَحْسِينِ الأَدَاءِ؟ (Bimadha tusi litahseen al-adaa?)',
        avatarPromptMl: 'പ്രകടനം മെച്ചപ്പെടുത്താൻ നീ എന്താണ് ശുപാർശ ചെയ്യുന്നത്?',
        expectedReply: 'أُوصِي بِتَعْزِيزِ التَّنْسِيقِ اليَوْمِيِّ',
        expectedReplyMl:
            "Usi bita'zeez al-tanseeq al-yawmi — ദൈനംദിന ഏകോപനം ശക്തിപ്പെടുത്താൻ ഞാൻ ശുപാർശ ചെയ്യുന്നു",
        wordBank: ['أُوصِي', 'بِتَعْزِيزِ', 'التَّنْسِيقِ', 'اليَوْمِيِّ'],
        topicTag: 'Recommend',
      ),
      ChatReplyScenario(
        id: 8936,
        avatarPrompt:
            'كَيْفَ نَجَحَ الفَرِيقُ فِي المُحَاكَاةِ؟ (Kayfa najaha al-fareeq fi al-muhakah?)',
        avatarPromptMl: 'സിമുലേഷനിൽ ടീം എങ്ങനെ വിജയിച്ചു?',
        expectedReply: 'نَجَحْنَا بِفَضْلِ الثِّقَةِ وَالمَرُونَةِ',
        expectedReplyMl:
            'Najahna bifadl al-thiqah wal-murunah — ആത്മവിശ്വാസവും വഴക്കവും കാരണമാണ് ഞങ്ങൾ വിജയിച്ചത്',
        wordBank: ['نَجَحْنَا', 'بِفَضْلِ', 'الثِّقَةِ', 'وَالمَرُونَةِ'],
        topicTag: 'Simulation',
      ),
    ],
    negativeRounds: [
      NegativeSentenceRound(
        id: 8941,
        positiveSentence: 'أَوْصَى بِتَأْجِيلِ الِاجْتِمَاعِ (Awsa bita\'jeel al-ijtima)',
        positiveSentenceMl: 'അവൻ മീറ്റിംഗ് നീട്ടിവെക്കാൻ ശുപാർശ ചെയ്തു',
        negativeSentence: 'لَمْ يُوصِ بِتَأْجِيلِ الِاجْتِمَاعِ',
        negativeSentenceMl:
            "Lam yusi bita'jeel al-ijtima — അവൻ മീറ്റിംഗ് നീട്ടിവെക്കാൻ ശുപാർശ ചെയ്തില്ല",
        ruleTipEn: 'Defective verb يُوصِي drops the final ي after "لَمْ" → لَمْ يُوصِ.',
        ruleTipMl: '"ലമ്" ചേരുമ്പോൾ يُوصِي എന്നതിലെ അവസാന ي പോകുന്നു (يُوصِ).',
        wordBank: ['لَمْ', 'يُوصِ', 'بِتَأْجِيلِ', 'الِاجْتِمَاعِ'],
      ),
      NegativeSentenceRound(
        id: 8942,
        positiveSentence: 'نَتَفَاوَضُ تَحْتَ الضَّغْطِ (Natafawadu tahta al-daght)',
        positiveSentenceMl: 'ഞങ്ങൾ സമ്മർദ്ദത്തിൽ ചർച്ച ചെയ്യുന്നു',
        negativeSentence: 'لَا نَتَفَاوَضُ تَحْتَ الضَّغْطِ',
        negativeSentenceMl:
            'Laa natafawadu tahta al-daght — ഞങ്ങൾ സമ്മർദ്ദത്തിൽ ചർച്ച ചെയ്യുന്നില്ല',
        ruleTipEn: 'Use "لَا" before present tense verbs.',
        ruleTipMl: 'വർത്തമാനകാല ക്രിയയ്ക്ക് മുന്നിൽ "لَا" ചേർക്കുക.',
        wordBank: ['لَا', 'نَتَفَاوَضُ', 'تَحْتَ', 'الضَّغْطِ'],
      ),
      NegativeSentenceRound(
        id: 8943,
        positiveSentence: 'سَيَتَرَدَّدُ فِي الطَّوَارِئِ (Sayataraddadu fi al-tawari)',
        positiveSentenceMl: 'അടിയന്തരാവസ്ഥയിൽ അവൻ മടിച്ചുനിൽക്കും',
        negativeSentence: 'لَنْ يَتَرَدَّدَ فِي الطَّوَارِئِ',
        negativeSentenceMl:
            'Lan yataraddada fi al-tawari — അടിയന്തരാവസ്ഥയിൽ അവൻ മടിച്ചുനിൽക്കില്ല',
        ruleTipEn: 'Use "لَنْ" + Fatha ending for future negation.',
        ruleTipMl: 'ഭാവി നിഷേധിക്കാൻ "لَنْ" + ഫത്ഹ് ഉപയോഗിക്കുക.',
        wordBank: ['لَنْ', 'يَتَرَدَّدَ', 'فِي', 'الطَّوَارِئِ'],
      ),
      NegativeSentenceRound(
        id: 8944,
        positiveSentence: 'المُقَابَلَةُ مُقْلِقَةٌ (Al-muqabalah muqliqah)',
        positiveSentenceMl: 'അഭിമുഖം ആശങ്കാജനകമാണ്',
        negativeSentence: 'لَيْسَتِ المُقَابَلَةُ مُقْلِقَةً',
        negativeSentenceMl:
            'Laysat al-muqabalah muqliqatan — അഭിമുഖം ആശങ്കാജനകമല്ല',
        ruleTipEn: 'Use "لَيْسَتْ" for feminine nouns like المُقَابَلَةُ.',
        ruleTipMl: 'സ്ത്രീലിംഗ നാമമായ المُقَابَلَةُ നിഷേധിക്കാൻ "لَيْسَتْ" ഉപയോഗിക്കുക.',
        wordBank: ['لَيْسَتِ', 'المُقَابَلَةُ', 'مُقْلِقَةً'],
      ),
      NegativeSentenceRound(
        id: 8945,
        positiveSentence: 'وَضَّحَ البَنْدَ الثَّالِثَ (Waddaha al-band al-thalith)',
        positiveSentenceMl: 'അവൻ മൂന്നാമത്തെ വ്യവസ്ഥ വ്യക്തമാക്കി',
        negativeSentence: 'مَا وَضَّحَ البَنْدَ الثَّالِثَ',
        negativeSentenceMl:
            'Maa waddaha al-band al-thalith — അവൻ മൂന്നാമത്തെ വ്യവസ്ഥ വ്യക്തമാക്കിയില്ല',
        ruleTipEn: 'Use "مَا" before past tense verbs like وَضَّحَ.',
        ruleTipMl: 'ഭൂതകാല ക്രിയയ്ക്ക് മുന്നിൽ "مَا" ചേർക്കുക.',
        wordBank: ['مَا', 'وَضَّحَ', 'البَنْدَ', 'الثَّالِثَ'],
      ),
      NegativeSentenceRound(
        id: 8946,
        positiveSentence: 'التَّنْسِيقُ صَعْبٌ (Al-tanseeq sa\'b)',
        positiveSentenceMl: 'ഏകോപനം പ്രയാസമാണ്',
        negativeSentence: 'لَيْسَ التَّنْسِيقُ صَعْبًا',
        negativeSentenceMl:
            "Laysa al-tanseeq sa'ban — ഏകോപനം പ്രയാസമല്ല",
        ruleTipEn: 'Use "لَيْسَ" for masculine nominal sentences.',
        ruleTipMl: 'പുല്ലിംഗ നാമവാക്യങ്ങൾക്ക് "لَيْسَ" ഉപയോഗിക്കുക.',
        wordBank: ['لَيْسَ', 'التَّنْسِيقُ', 'صَعْبًا'],
      ),
    ],
    miniSpeechTopics: [
      MiniSpeechTopic(
        id: 8951,
        title: 'التَّعْرِيفُ فِي المُقَابَلَة (Interview Pitch)',
        emoji: '💼',
        passageEn:
            'أَتَمَيَّزُ بِالمُبَادَرَةِ وَالتَّنْسِيقِ، وَأَتَعَامَلُ مَعَ التَّحَدِّيَاتِ بِثِقَةٍ وَمَرُونَةٍ لِتَحْقِيقِ أَفْضَلِ النَّتَائِجِ.\n'
            '(Atamayyazu bil-mubadarah wal-tanseeq, wa ataamalu maa al-tahaddiyat bithiqah wa murunah litahqeeq afdal al-nataij.)',
        passageMl:
            'മുൻകൈയെടുക്കുന്നതിലും ഏകോപനത്തിലുമാണ് എന്റെ മികവ്, മികച്ച ഫലങ്ങൾ നേടാൻ ആത്മവിശ്വാസത്തോടും വഴക്കത്തോടും കൂടി ഞാൻ വെല്ലുവിളികളെ നേരിടുന്നു.',
        speechTipEn: 'Deliver this opening with calm eye contact and steady pacing.',
        speechTipMl: 'ശാന്തവും ആത്മവിശ്വാസമുള്ളതുമായ ശബ്ദത്തിൽ ഇത് അവതരിപ്പിക്കുക.',
      ),
      MiniSpeechTopic(
        id: 8952,
        title: 'مَوْقِفُ التَّفَاوُض (Negotiation Stance)',
        emoji: '🤝',
        passageEn:
            'نُقَدِّرُ شَرَاكَتَكُمْ، وَلِذَلِكَ نَعْرِضُ خِطَّةً مَرِنَةً تَحْفَظُ مَصَالِحَ الطَّرَفَيْنِ وَتَقُودُ إِلَى نُقْطَةِ التِقَاءٍ.\n'
            '(Nuqaddiru sharakatakum, wa lidhalika na\'ridu khittatan marinatan tahfadhu masalih al-tarafayn wa taqudu ila nuqtat iltiqaa.)',
        passageMl:
            'നിങ്ങളുടെ പങ്കാളിത്തത്തെ ഞങ്ങൾ വിലമതിക്കുന്നു, അതിനാൽ ഇരുപക്ഷത്തിന്റെയും താൽപ്പര്യങ്ങൾ സംരക്ഷിക്കുകയും പൊതുധാരണയിലേക്ക് നയിക്കുകയും ചെയ്യുന്ന വഴക്കമുള്ളൊരു പദ്ധതി ഞങ്ങൾ മുന്നോട്ടുവെക്കുന്നു.',
        speechTipEn: 'Open warmly with "نُقَدِّرُ شَرَاكَتَكُمْ" (We appreciate your partnership).',
        speechTipMl: '"നുഖദ്ദിറു ശറാകതക്കും" എന്ന് സൗഹാർദ്ദപരമായി തുടങ്ങുക.',
      ),
      MiniSpeechTopic(
        id: 8953,
        title: 'الِاسْتِجَابَةُ لِلطَّوَارِئ (Emergency Response)',
        emoji: '🚨',
        passageEn:
            'فِي حَالَةِ الطَّوَارِئِ نَتَصَرَّفُ بِهُدُوءٍ، نُبْلِغُ الجِهَاتِ المَعْنِيَّةَ، وَنُوَضِّحُ الخُطُوَاتِ البَدِيلَةَ فَوْرًا.\n'
            '(Fi halat al-tawari natasarrafu bihudu, nublighu al-jihat al-ma\'niyyah, wa nuwaddihu al-khutuwat al-badeelah fawran.)',
        passageMl:
            'അടിയന്തര സാഹചര്യത്തിൽ നാം ശാന്തമായി പ്രവർത്തിക്കുന്നു, ബന്ധപ്പെട്ടവരെ അറിയിക്കുന്നു, ബദൽ നടപടികൾ ഉടൻ വ്യക്തമാക്കുന്നു.',
        speechTipEn: 'Keep the three action verbs crisp: نَتَصَرَّفُ، نُبْلِغُ، نُوَضِّحُ.',
        speechTipMl: 'മൂന്ന് ക്രിയകളും കൃത്യമായ താളത്തിൽ പറയുക.',
      ),
      MiniSpeechTopic(
        id: 8954,
        title: 'تَوْضِيحٌ دَقِيق (Crisp Clarification)',
        emoji: '🔍',
        passageEn:
            'لِتَفَادِي أَيِّ لَبْسٍ، المَقْصُودُ بِهَذِهِ التَّوْصِيَةِ هُوَ تَعْزِيزُ التَّنْسِيقِ اليَوْمِيِّ بَيْنَ جَمِيعِ الأَقْسَامِ.\n'
            '(Litafadi ayyi labs, al-maqsud bihadhihi al-tawsiyah huwa ta\'zeez al-tanseeq al-yawmi bayna jami al-aqsam.)',
        passageMl:
            'എന്തെങ്കിലും ആശയക്കുഴപ്പം ഒഴിവാക്കാൻ, എല്ലാ വകുപ്പുകളും തമ്മിലുള്ള ദൈനംദിന ഏകോപനം ശക്തിപ്പെടുത്തുക എന്നതാണ് ഈ ശുപാർശയുടെ ഉദ്ദേശ്യം.',
        speechTipEn: '"لِتَفَادِي أَيِّ لَبْسٍ" = To avoid any misunderstanding.',
        speechTipMl: '"ലിതഫാദി അയ്യി ലബ്സിൻ" (ആശയക്കുഴപ്പം ഒഴിവാക്കാൻ) വ്യക്തമായി പറയുക.',
      ),
      MiniSpeechTopic(
        id: 8955,
        title: 'قِيمَةُ المُحَاكَاة (Value of Simulation)',
        emoji: '🎭',
        passageEn:
            'لَوْلَا المُحَاكَاةُ الحَقِيقِيَّةُ لَمَا اكْتَسَبْنَا الثِّقَةَ الكَامِلَةَ فِي التَّحَدُّثِ بِالعَرَبِيَّةِ أَمَامَ الجَمِيعِ.\n'
            '(Lawla al-muhakah al-haqeeqiyyah lama iktasabna al-thiqah al-kamilah fi al-tahadduth bil-arabiyyah amama al-jami.)',
        passageMl:
            'യഥാർത്ഥ സിമുലേഷൻ ഇല്ലായിരുന്നുവെങ്കിൽ എല്ലാവരുടെയും മുന്നിൽ അറബിയിൽ സംസാരിക്കാനുള്ള പൂർണ്ണ ആത്മവിശ്വാസം നമുക്ക് ലഭിക്കുമായിരുന്നില്ല.',
        speechTipEn: 'Emphasize "لَوْلَا... لَمَا..." to show strong conviction.',
        speechTipMl: '"ലൗലാ... ലമാ..." എന്ന ഘടന ഊന്നിപ്പറയുക.',
      ),
    ],
    grammarTimelines: [
      VerbTimelineItem(
        id: 8961,
        baseVerb: 'لَوْلَا + اِسْم ← لَمَا + مَاضٍ',
        meaningMl: 'Counterfactual Conditional — Were it not for X, Y would not have...',
        past: 'لَوْلَا التَّنْسِيقُ لَمَا نَجَحْنَا',
        present: 'لَوْلَا الثِّقَةُ لَمَا تَقَدَّمْنَا',
        future: 'لَوْلَا المَرُونَةُ لَمَا اتَّفَقْنَا',
        pastLabel: 'Coordination',
        presentLabel: 'Confidence',
        futureLabel: 'Flexibility',
        pastSentence: 'لَوْلَا التَّنْسِيقُ لَمَا نَجَحْنَا (Lawla al-tanseeq lama najahna)',
        presentSentence: 'لَوْلَا الثِّقَةُ لَمَا تَقَدَّمْنَا (Lawla al-thiqah lama taqaddamna)',
        futureSentence: 'لَوْلَا المَرُونَةُ لَمَا اتَّفَقْنَا (Lawla al-murunah lama ittafaqna)',
        rhythmChant: 'لَوْلَا + Noun → لَمَا + Past Verb',
        grammarTrapMl: 'لَوْلَا is always followed by a noun, and the result clause starts with لَمَا!',
      ),
      VerbTimelineItem(
        id: 8962,
        baseVerb: 'أُوصِي بِـ • أَتَمَيَّزُ بِـ • نُوَضِّحُ',
        meaningMl: 'Simulation Discourse Verbs — Recommend • Excel in • Clarify',
        past: 'أَوْصَيْتُ بِـ',
        present: 'أُوصِي بِـ',
        future: 'سَأُوَضِّحُ',
        pastLabel: 'Recommended',
        presentLabel: 'Recommend',
        futureLabel: 'Will Clarify',
        pastSentence: 'أَوْصَيْتُ بِالحَلِّ المَرِنِ (Awsaytu bil-hall al-marin)',
        presentSentence: 'أُوصِي بِالتَّنْسِيقِ الفَوْرِيِّ (Usi bil-tanseeq al-fawri)',
        futureSentence: 'سَأُوَضِّحُ النُّقْطَةَ غَدًا (Sa-uwaddihu al-nuqtah)',
        rhythmChant: 'أَوْصَيْتُ بِـ → أُوصِي بِـ → سَأُوَضِّحُ',
        grammarTrapMl: 'أُوصِي takes بِـ; سَأُوَضِّحُ takes a direct object without بِـ.',
      ),
      VerbTimelineItem(
        id: 8963,
        baseVerb: 'بِكُلِّ سُرُور • لِتَفَادِي أَيِّ لَبْس',
        meaningMl: 'Polite Diplomatic Framing — With pleasure • To avoid any confusion',
        past: 'شُكْرًا لِتَوْضِيحِكَ',
        present: 'بِكُلِّ سُرُورٍ',
        future: 'لِتَفَادِي أَيِّ لَبْسٍ',
        pastLabel: 'Appreciation',
        presentLabel: 'Willingness',
        futureLabel: 'Clarity Guard',
        pastSentence: 'شُكْرًا لِتَوْضِيحِكَ السَّرِيعِ (Shukran litawdeehika)',
        presentSentence: 'بِكُلِّ سُرُورٍ، المَقْصُودُ هُوَ... (Bikulli surur)',
        futureSentence: 'لِتَفَادِي أَيِّ لَبْسٍ نُؤَكِّدُ... (Litafadi ayyi labs)',
        rhythmChant: 'بِكُلِّ سُرُورٍ → المَقْصُودُ هُوَ → لِتَفَادِي أَيِّ لَبْسٍ',
        grammarTrapMl: 'Use لِتَفَادِي + noun ("to avoid...") in negotiations and crisis calls.',
      ),
      VerbTimelineItem(
        id: 8964,
        baseVerb: 'بِـ + مَصْدَر (Adverbial Manner)',
        meaningMl: 'Executive Manner Adverbs — Calmly • Flexibly • Transparently',
        past: 'بِثِقَةٍ',
        present: 'بِمَرُونَةٍ',
        future: 'بِشَفَافِيَّةٍ',
        pastLabel: 'With confidence',
        presentLabel: 'With flexibility',
        futureLabel: 'With transparency',
        pastSentence: 'تَحَدَّثَ بِثِقَةٍ (Tahaddatha bithiqah)',
        presentSentence: 'يَتَفَاوَضُ بِمَرُونَةٍ (Yatafawadu bimurunah)',
        futureSentence: 'سَنَتَعَامَلُ بِشَفَافِيَّةٍ (Sanataamalu bishafafiyyah)',
        rhythmChant: 'بِثِقَةٍ • بِمَرُونَةٍ • بِشَفَافِيَّةٍ',
        grammarTrapMl: 'Attach بِـ to any abstract noun with -in tanween to create an instant adverb!',
      ),
    ],
    secretKey: SecretKeyMnemonic(
      day: 89,
      code: 'لَوْلَا (Were it not for) + بِمَرُونَةٍ (Flexibly) + نُقْطَةُ التِقَاء (Common ground)',
      topic: 'The Grand Simulation Protocol',
      breakdown:
          'Acknowledge & clarify (بِكُلِّ سُرُورٍ) → Negotiate or act (بِمَرُونَةٍ وَتَنْسِيقٍ) → Reach resolution (نُقْطَةُ التِقَاء / أُوصِي بِـ)',
      exampleEn:
          'بِكُلِّ سُرُورٍ، نَتَفَاوَضُ بِمَرُونَةٍ لِنَجِدَ نُقْطَةَ التِقَاءٍ؛ فَلَوْلَا التَّنْسِيقُ لَمَا نَجَحْنَا!',
      tipMl:
          'വ്യക്തത (بِكُلِّ سُرُورٍ) + വഴക്കം (بِمَرُونَةٍ) + പൊതുധാരണ (نُقْطَةُ التِقَاء) — ഇതാണ് Day 89 സിമുലേഷൻ കീ!',
      color: Color(0xFF06B6D4),
    ),
    secretDrills: [
      (
        q: '1. Which Arabic word means "Negotiation"?',
        opts: ['تَفَاوُض (Tafawud)', 'مُقَابَلَة (Muqabalah)', 'طَوَارِئ (Tawari)', 'مُحَاكَاة (Muhakah)'],
        ans: 0
      ),
      (
        q: '2. What does "نُقْطَةُ التِقَاء" mean?',
        opts: ['Common ground', 'Dead end', 'Starting line', 'Emergency exit'],
        ans: 0
      ),
      (
        q: '3. Which word means "Flexibility"?',
        opts: ['مَرُونَة (Murunah)', 'ثِقَة (Thiqah)', 'تَوْصِيَة (Tawsiyah)', 'تَوْضِيح (Tawdeeh)'],
        ans: 0
      ),
      (
        q: '4. What does "لَوْلَا... لَمَا..." express?',
        opts: ['Were it not for X, Y would not have...', 'Because of X, Y will...', 'Before X, do Y', 'Despite X, do Y'],
        ans: 0
      ),
      (
        q: '5. Which preposition follows "أُوصِي" (I recommend)?',
        opts: ['بِـ (bi)', 'عَنْ (an)', 'مِنْ (min)', 'فَوْقَ (fawqa)'],
        ans: 0
      ),
      (
        q: '6. What does "لِتَفَادِي أَيِّ لَبْسٍ" mean?',
        opts: ['To avoid any confusion', 'To delay the meeting', 'To end the contract', 'To increase the price'],
        ans: 0
      ),
      (
        q: '7. Which word means "Initiative"?',
        opts: ['مُبَادَرَة (Mubadarah)', 'تَنْسِيق (Tanseeq)', 'مُحَاكَاة (Muhakah)', 'مُقَابَلَة (Muqabalah)'],
        ans: 0
      ),
      (
        q: '8. How do you negate "يُوصِي" using "لَمْ"?',
        opts: ['لَمْ يُوصِ', 'لَمْ يُوصِي', 'لَمْ أَوْصَى', 'لَمْ تَوْصِي'],
        ans: 0
      ),
    ],
    houseAttackQuestions: [
      HouseShieldQuestion(
        id: 'ar89_atk_1',
        question: 'Which phrase means "I recommend strengthening daily coordination"?',
        options: [
          'أُوصِي بِتَعْزِيزِ التَّنْسِيقِ اليَوْمِيِّ',
          'أَتَمَيَّزُ بِالمُقَابَلَةِ الشَّخْصِيَّةِ',
          'نَتَصَرَّفُ فِي السَّفَرِ',
          'لَمْ أَفْهَمِ البَنْدَ',
        ],
        correctIndex: 0,
        explanation: 'أُوصِي بِـ means "I recommend...".',
        category: 'phrase',
        trapType: 'phrase_bridge',
        gameFormat: 'chat_reply',
      ),
      HouseShieldQuestion(
        id: 'ar89_atk_2',
        question: 'Choose the correct negation of "أَوْصَى بِالتَّأْجِيلِ":',
        options: [
          'لَمْ يُوصِ بِالتَّأْجِيلِ',
          'لَمْ يُوصِي بِالتَّأْجِيلِ',
          'لَنْ يُوصِ بِالتَّأْجِيلِ',
          'لَيْسَ أَوْصَى بِالتَّأْجِيلِ',
        ],
        correctIndex: 0,
        explanation: 'With لَمْ, defective verb يُوصِي drops the final ي → يُوصِ.',
        category: 'grammar',
        trapType: 'grammar_sentry',
        gameFormat: 'negative_builder',
      ),
      HouseShieldQuestion(
        id: 'ar89_atk_3',
        question: 'What is the present tense of "تَفَاوَضَ" (He negotiated)?',
        options: ['يَتَفَاوَضُ (Yatafawadu)', 'يُفَاوِضُ', 'يَفْوَضُ', 'مُتَفَاوِضٌ'],
        correctIndex: 0,
        explanation: 'Form VI verb تَفَاوَضَ conjugates to يَتَفَاوَضُ.',
        category: 'tense',
        trapType: 'tense_fortress',
        gameFormat: 'verb_timeline',
      ),
      HouseShieldQuestion(
        id: 'ar89_atk_4',
        question: 'What does "طَوَارِئ" (Tawari) mean?',
        options: ['Emergency', 'Interview', 'Clarification', 'Flexibility'],
        correctIndex: 0,
        explanation: 'طَوَارِئ means emergency.',
        category: 'vocab',
        trapType: 'vocab_gate',
        gameFormat: 'sentence_builder',
      ),
      HouseShieldQuestion(
        id: 'ar89_atk_5',
        question: 'Which structure means "Were it not for coordination, we would not have succeeded"?',
        options: [
          'لَوْلَا التَّنْسِيقُ لَمَا نَجَحْنَا',
          'بِسَبَبِ التَّنْسِيقِ نَجَحْنَا',
          'أَثْنَاءَ التَّنْسِيقِ نَجَحْنَا',
          'عَبْرَ التَّنْسِيقِ نَجَحْنَا',
        ],
        correctIndex: 0,
        explanation: 'لَوْلَا ... لَمَا ... expresses a counterfactual conditional.',
        category: 'grammar',
        trapType: 'grammar_sentry',
        gameFormat: 'chat_reply',
      ),
      HouseShieldQuestion(
        id: 'ar89_atk_6',
        question: 'Which Arabic word means "Recommendation"?',
        options: ['تَوْصِيَة (Tawsiyah)', 'تَوْضِيح (Tawdeeh)', 'تَنْسِيق (Tanseeq)', 'مُحَاكَاة (Muhakah)'],
        correctIndex: 0,
        explanation: 'تَوْصِيَة means recommendation.',
        category: 'vocab',
        trapType: 'vocab_gate',
        gameFormat: 'sentence_builder',
      ),
    ],
  );

  // ===========================================================================
  // DAY 90: DAY 90 GRADUATION: SOVEREIGN ARABIC MASTERY (التخرج وإتقان العربية)
  // ===========================================================================
  static const ArabicDayUiBundle day90 = ArabicDayUiBundle(
    day: 90,
    step1Title: 'Graduation Mastery Spelling',
    step3Title: 'Sovereign Graduation Vocab',
    step11Title: 'Day 90 Secret Key: Sovereign Mastery Seal',
    step13Title: 'Graduation Rhetoric & Legacy',
    spellingWords: [
      EssentialWordModel(
        word: 'تخرج',
        phonetic: 'takharruj  •  /ta-khar-ruj/',
        color: Color(0xFFFFD700),
        meaningMl: 'ബിരുദദാനം / വിജയകരമായ പൂർത്തീകരണം (Graduation)',
        hindiMeaning: 'स्नातक / दीक्षांत समारोह',
        tamilMeaning: 'பட்டமளிப்பு / நிறைவு',
        teluguMeaning: 'పట్టభద్రత / స్నాతకోత్సవం',
        kannadaMeaning: 'ಪದವಿ ಪ್ರದಾನ',
        exampleSentence:
            'Nahtafilu biyawm al-takharruj al-yawm (We celebrate graduation day today).',
      ),
      EssentialWordModel(
        word: 'إتقان',
        phonetic: 'itqan  •  /it-qaan/',
        color: Color(0xFF10B981),
        meaningMl: 'പ്രാവീണ്യം / പൂർണ്ണത (Mastery / Perfection)',
        hindiMeaning: 'निपुणता / महारत',
        tamilMeaning: 'தேர்ச்சி / முழுமை',
        teluguMeaning: 'నైపుణ్యం / ప్రావీణ్యం',
        kannadaMeaning: 'ಪರಿಣತಿ / ಪಾಂಡಿತ್ಯ',
        exampleSentence:
            'Itqan al-lughah al-arabiyyah injaz adheem (Mastering Arabic is a great achievement).',
      ),
      EssentialWordModel(
        word: 'إنجاز',
        phonetic: 'injaz  •  /in-jaaz/',
        color: Color(0xFF38BDF8),
        meaningMl: 'നേട്ടം (Achievement / Accomplishment)',
        hindiMeaning: 'उपलब्धि',
        tamilMeaning: 'சாதனை',
        teluguMeaning: 'విజయం / సాధన',
        kannadaMeaning: 'ಸಾಧನೆ',
        exampleSentence:
            'Nafkharu bihadha al-injaz al-kabir (We are proud of this great achievement).',
      ),
      EssentialWordModel(
        word: 'فصاحة',
        phonetic: 'fasahah  •  /fa-saa-hah/',
        color: Color(0xFFA855F7),
        meaningMl: 'ശുദ്ധമായ സംസാരം / വാക്സാമർത്ഥ്യം (Eloquence)',
        hindiMeaning: 'वाक्पटुता / स्पष्ट भाषा',
        tamilMeaning: 'தெளிவான பேச்சுத்திறன்',
        teluguMeaning: 'స్పష్టమైన వాక్చాతుర్యం',
        kannadaMeaning: 'ಸ್ಪಷ್ಟ ವಾಕ್ಚಾತುರ್ಯ',
        exampleSentence:
            'Al-fasahah tajalu hadithaka muaththiran (Eloquence makes your speech impactful).',
      ),
      EssentialWordModel(
        word: 'سيادة',
        phonetic: 'siyadah  •  /si-yaa-dah/',
        color: Color(0xFFF59E0B),
        meaningMl: 'ആധിപത്യം / പരമാധികാരം (Sovereignty / Mastery)',
        hindiMeaning: 'संप्रभुता / अधिकार',
        tamilMeaning: 'இறையாண்மை / மேலாதிக்கம்',
        teluguMeaning: 'సార్వభౌమత్వం / ఆధిపత్యం',
        kannadaMeaning: 'ಸಾರ್ವಭೌಮತ್ವ',
        exampleSentence:
            'Wasalna ila siyadat al-lughah bithabat (We reached mastery of the language steadily).',
      ),
      EssentialWordModel(
        word: 'استمرارية',
        phonetic: 'istimrariyyah  •  /is-tim-raa-riy-yah/',
        color: Color(0xFF14B8A6),
        meaningMl: 'തുടർച്ച (Continuity / Consistency)',
        hindiMeaning: 'निरंतरता',
        tamilMeaning: 'தொடர்ச்சி',
        teluguMeaning: 'కొనసాగింపు / నిరంతరత',
        kannadaMeaning: 'ನಿರಂತರತೆ',
        exampleSentence:
            'Al-istimrariyyah hiya sirr al-tafawwuq (Consistency is the secret of excellence).',
      ),
      EssentialWordModel(
        word: 'تفوق',
        phonetic: 'tafawwuq  •  /ta-faw-wuq/',
        color: Color(0xFFEC4899),
        meaningMl: 'മികവ് / ഉന്നത വിജയം (Excellence)',
        hindiMeaning: 'उत्कृष्टता',
        tamilMeaning: 'சிறப்பு / மேன்மை',
        teluguMeaning: 'శ్రేష్ఠత',
        kannadaMeaning: 'ಶ್ರೇಷ್ಠತೆ',
        exampleSentence:
            'Al-tafawwuq thamarat al-juhd al-yawmi (Excellence is the fruit of daily effort).',
      ),
      EssentialWordModel(
        word: 'شغف',
        phonetic: 'shaghaf  •  /sha-ghaf/',
        color: Color(0xFFEF4444),
        meaningMl: 'അഭിനിവേശം / ആവേശം (Passion)',
        hindiMeaning: 'जुनून / लगन',
        tamilMeaning: 'ஆர்வம் / பேராசை',
        teluguMeaning: 'అభిరుచి / తపన',
        kannadaMeaning: 'ಉತ್ಸಾಹ / ಹಂಬಲ',
        exampleSentence:
            'Taallamna al-arabiyyah bishaghaf wa hubb (We learned Arabic with passion and love).',
      ),
      EssentialWordModel(
        word: 'آفاق',
        phonetic: 'afaq  •  /aa-faaq/',
        color: Color(0xFF06B6D4),
        meaningMl: 'ചക്രവാളങ്ങൾ (Horizons)',
        hindiMeaning: 'क्षितिज / नए आयाम',
        tamilMeaning: 'தொடுவானம் / புதிய எல்லைகள்',
        teluguMeaning: 'దిగంతాలు / కొత్త అవకాశాలు',
        kannadaMeaning: 'ದಿಗಂತಗಳು',
        exampleSentence:
            'Fatahat al-arabiyyah lana afaqan jadeedah (Arabic opened new horizons for us).',
      ),
      EssentialWordModel(
        word: 'امتنان',
        phonetic: 'imtinan  •  /im-ti-naan/',
        color: Color(0xFF6366F1),
        meaningMl: 'കൃതജ്ഞത / നന്ദി (Gratitude)',
        hindiMeaning: 'कृतज्ञता / आभार',
        tamilMeaning: 'நன்றியுணர்வு',
        teluguMeaning: 'కృతజ్ఞత',
        kannadaMeaning: 'ಕೃತಜ್ಞತೆ',
        exampleSentence:
            'Uabbbiru an imtinani al-ameeq lil-jami (I express my deep gratitude to everyone).',
      ),
    ],
    sentenceRounds: [
      SentenceChallengeRound(
        id: 9001,
        sentence: 'أَتَمَمْنَا رِحْلَةَ التِّسْعِينَ يَوْمًا بِإِتْقَانٍ وَنَجَاحٍ',
        translationMl:
            'Atmamna rihlat al-tiseen yawman bi-itqan wa najah — നാം 90 ദിവസത്തെ യാത്ര പ്രാവീണ്യത്തോടും വിജയത്തോടും കൂടി പൂർത്തിയാക്കി',
        translationHi:
            'Atmamna rihlat al-tiseen yawman bi-itqan wa najah — हमने नब्बे दिनों की यात्रा निपुणता और सफलता के साथ पूरी की',
        translationTa:
            'Atmamna rihlat al-tiseen yawman bi-itqan wa najah — தொண்ணூறு நாள் பயணத்தைத் தேர்ச்சியுடனும் வெற்றியுடனும் முடித்தோம்',
        hint:
            'Atmamna rihlat al-tiseen yawman bi-itqan wa najah — We completed the 90-day journey with mastery and success',
        tiles: [
          SentenceTileData(
              id: 'd90_1_1',
              word: 'أَتَمَمْنَا',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd90_1_2',
              word: 'رِحْلَةَ التِّسْعِينَ يَوْمًا',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd90_1_3',
              word: 'بِإِتْقَانٍ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd90_1_4',
              word: 'وَنَجَاحٍ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 9002,
        sentence: 'فَتَحَتِ العَرَبِيَّةُ أَمَامَنَا آفَاقًا وَاسِعَةً لِلْمُسْتَقْبَلِ',
        translationMl:
            'Fatahat al-arabiyyah amamana afaqan wasiah lil-mustaqbal — ഭാവിയിലേക്ക് അറബി ഭാഷ നമുക്ക് മുന്നിൽ വിശാലമായ ചക്രവാളങ്ങൾ തുറന്നു',
        translationHi:
            'Fatahat al-arabiyyah amamana afaqan wasiah lil-mustaqbal — अरबी ने हमारे सामने भविष्य के लिए विशाल क्षितिज खोल दिए हैं',
        translationTa:
            'Fatahat al-arabiyyah amamana afaqan wasiah lil-mustaqbal — அரபி மொழி நமக்கு எதிர்காலத்திற்கான பரந்த எல்லைகளைத் திறந்துள்ளது',
        hint:
            'Fatahat al-arabiyyah amamana afaqan wasiah lil-mustaqbal — Arabic opened wide horizons before us for the future',
        tiles: [
          SentenceTileData(
              id: 'd90_2_1',
              word: 'فَتَحَتِ العَرَبِيَّةُ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd90_2_2',
              word: 'أَمَامَنَا',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd90_2_3',
              word: 'آفَاقًا وَاسِعَةً',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd90_2_4',
              word: 'لِلْمُسْتَقْبَلِ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 9003,
        sentence: 'الِاسْتِمْرَارِيَّةُ وَالشَّغَفُ هُمَا سِرُّ هَذَا الإِنْجَازِ',
        translationMl:
            'Al-istimrariyyah wal-shaghaf huma sirr hadha al-injaz — തുടർച്ചയും അഭിനിവേശവുമാണ് ഈ നേട്ടത്തിന്റെ രഹസ്യം',
        translationHi:
            'Al-istimrariyyah wal-shaghaf huma sirr hadha al-injaz — निरंतरता और जुनून ही इस उपलब्धि का रहस्य हैं',
        translationTa:
            'Al-istimrariyyah wal-shaghaf huma sirr hadha al-injaz — தொடர்ச்சியும் ஆர்வமுமே இந்தச் சாதனையின் ரகசியம்',
        hint:
            'Al-istimrariyyah wal-shaghaf huma sirr hadha al-injaz — Consistency and passion are the secret of this achievement',
        tiles: [
          SentenceTileData(
              id: 'd90_3_1',
              word: 'الِاسْتِمْرَارِيَّةُ وَالشَّغَفُ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd90_3_2',
              word: 'هُمَا',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd90_3_3',
              word: 'سِرُّ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd90_3_4',
              word: 'هَذَا الإِنْجَازِ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 9004,
        sentence: 'نَحْتَفِلُ اليَوْمَ بِالتَّخَرُّجِ وَسِيَادَةِ اللُّغَةِ العَرَبِيَّةِ',
        translationMl:
            'Nahtafilu al-yawm bil-takharruj wa siyadat al-lughah al-arabiyyah — ഇന്ന് നാം ബിരുദദാനവും അറബി ഭാഷാ പ്രാവീണ്യവും ആഘോഷിക്കുന്നു',
        translationHi:
            'Nahtafilu al-yawm bil-takharruj wa siyadat al-lughah al-arabiyyah — आज हम स्नातक और अरबी भाषा की महारत का जश्न मना रहे हैं',
        translationTa:
            'Nahtafilu al-yawm bil-takharruj wa siyadat al-lughah al-arabiyyah — இன்று நாம் பட்டமளிப்பையும் அரபி மொழிப் புலமையையும் கொண்டாடுகிறோம்',
        hint:
            'Nahtafilu al-yawm bil-takharruj wa siyadat al-lughah al-arabiyyah — Today we celebrate graduation and mastery of Arabic',
        tiles: [
          SentenceTileData(
              id: 'd90_4_1',
              word: 'نَحْتَفِلُ اليَوْمَ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd90_4_2',
              word: 'بِالتَّخَرُّجِ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd90_4_3',
              word: 'وَسِيَادَةِ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd90_4_4',
              word: 'اللُّغَةِ العَرَبِيَّةِ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
      SentenceChallengeRound(
        id: 9005,
        sentence: 'سَنُوَاصِلُ التَّحَدُّثَ بِفَصَاحَةٍ وَثِقَةٍ كُلَّ يَوْمٍ',
        translationMl:
            'Sanuwasilu al-tahadduth bifasahah wa thiqah kulla yawm — എല്ലാ ദിവസവും വാക്സാമർത്ഥ്യത്തോടും ആത്മവിശ്വാസത്തോടും കൂടി നാം സംസാരിക്കുന്നത് തുടരും',
        translationHi:
            'Sanuwasilu al-tahadduth bifasahah wa thiqah kulla yawm — हम हर दिन स्पष्टता और आत्मविश्वास के साथ बोलना जारी रखेंगे',
        translationTa:
            'Sanuwasilu al-tahadduth bifasahah wa thiqah kulla yawm — நாம் ஒவ்வொரு நாளும் தெளிவுடனும் நம்பிக்கையுடனும் தொடர்ந்து பேசுவோம்',
        hint:
            'Sanuwasilu al-tahadduth bifasahah wa thiqah kulla yawm — We will continue speaking with eloquence and confidence every day',
        tiles: [
          SentenceTileData(
              id: 'd90_5_1',
              word: 'سَنُوَاصِلُ',
              colorType: SentenceTileColor.magenta),
          SentenceTileData(
              id: 'd90_5_2',
              word: 'التَّحَدُّثَ',
              colorType: SentenceTileColor.cyan),
          SentenceTileData(
              id: 'd90_5_3',
              word: 'بِفَصَاحَةٍ وَثِقَةٍ',
              colorType: SentenceTileColor.green),
          SentenceTileData(
              id: 'd90_5_4',
              word: 'كُلَّ يَوْمٍ',
              colorType: SentenceTileColor.cyan),
        ],
      ),
    ],
    vocabCheckpoints: [
      {
        'word': 'تَخَرُّج',
        'meaningEn': 'Takharruj — Graduation',
        'meaningMl': 'തഖറ്രുജ് — ബിരുദദാനം',
        'meaningNative': 'Takharruj — ബിരുദദാനം',
        'emoji': '🎓',
        'sentence': 'مُبَارَكٌ لَكُمُ التَّخَرُّج (Mubarak lakum al-takharruj)',
        'sentenceMl': 'നിങ്ങൾക്ക് ബിരുദദാന ആശംസകൾ'
      },
      {
        'word': 'إِتْقَان',
        'meaningEn': 'Itqan — Mastery / Excellence',
        'meaningMl': 'ഇത്ഖാൻ — പ്രാവീണ്യം',
        'meaningNative': 'Itqan — പ്രാവീണ്യം',
        'emoji': '👑',
        'sentence': 'وَصَلْنَا إِلَى مَرْحَلَةِ الإِتْقَان (Wasalna ila marhalat al-itqan)',
        'sentenceMl': 'നാം പ്രാവീണ്യത്തിന്റെ ഘട്ടത്തിലെത്തി'
      },
      {
        'word': 'إِنْجَاز',
        'meaningEn': 'Injaz — Achievement',
        'meaningMl': 'ഇൻജാസ് — നേട്ടം',
        'meaningNative': 'Injaz — നേട്ടം',
        'emoji': '🏆',
        'sentence': 'هَذَا إِنْجَازٌ تَفْخَرُ بِهِ (Hadha injaz tafkharu bihi)',
        'sentenceMl': 'ഇത് നിനക്ക് അഭിമാനിക്കാവുന്ന നേട്ടമാണ്'
      },
      {
        'word': 'فَصَاحَة',
        'meaningEn': 'Fasahah — Eloquence',
        'meaningMl': 'ഫസാഹ — വാക്സാമർത്ഥ്യം',
        'meaningNative': 'Fasahah — വാക്സാമർത്ഥ്യം',
        'emoji': '🎙️',
        'sentence': 'تَحَدَّثَ بِفَصَاحَةٍ مُبْهِرَة (Tahaddatha bifasahah mubhirah)',
        'sentenceMl': 'അവൻ അതിശയിപ്പിക്കുന്ന വാക്സാമർത്ഥ്യത്തോടെ സംസാരിച്ചു'
      },
      {
        'word': 'سِيَادَة',
        'meaningEn': 'Siyadah — Sovereignty / Command',
        'meaningMl': 'സിയാദ — ആധിപത്യം / പ്രാവീണ്യം',
        'meaningNative': 'Siyadah — പ്രാവീണ്യം',
        'emoji': '⚔️',
        'sentence': 'سِيَادَةُ اللُّغَةِ تَأْتِي بِالمُمَارَسَة (Siyadat al-lughah ta\'ti bil-mumarasah)',
        'sentenceMl': 'ഭാഷയിലുള്ള ആധിപത്യം പരിശീലനത്തിലൂടെയാണ് വരുന്നത്'
      },
      {
        'word': 'اِسْتِمْرَارِيَّة',
        'meaningEn': 'Istimrariyyah — Consistency / Continuity',
        'meaningMl': 'ഇസ്തിംറാരിയ്യ — തുടർച്ച',
        'meaningNative': 'Istimrariyyah — തുടർച്ച',
        'emoji': '♾️',
        'sentence': 'الِاسْتِمْرَارِيَّةُ تَصْنَعُ الفَارِق (Al-istimrariyyah tasnau al-fariq)',
        'sentenceMl': 'തുടർച്ചയാണ് മാറ്റമുണ്ടാക്കുന്നത്'
      },
      {
        'word': 'تَفَوُّق',
        'meaningEn': 'Tafawwuq — Excellence / Distinction',
        'meaningMl': 'തഫവ്വുഖ് — മികവ്',
        'meaningNative': 'Tafawwuq — മികവ്',
        'emoji': '⭐',
        'sentence': 'حَقَّقْنَا التَّفَوُّقَ بِجَدَارَة (Haqqaqna al-tafawwuq bijadarah)',
        'sentenceMl': 'അർഹമായ രീതിയിൽ നാം മികവ് നേടി'
      },
      {
        'word': 'شَغَف',
        'meaningEn': 'Shaghaf — Passion',
        'meaningMl': 'ശഗഫ് — അഭിനിവേശം',
        'meaningNative': 'Shaghaf — അഭിനിവേശം',
        'emoji': '❤️',
        'sentence': 'الشَّغَفُ يَقُودُ إِلَى الإِبْدَاع (Al-shaghaf yaqudu ila al-ibda)',
        'sentenceMl': 'അഭിനിവേശം സർഗ്ഗാത്മകതയിലേക്ക് നയിക്കുന്നു'
      },
      {
        'word': 'آفَاق',
        'meaningEn': 'Afaq — Horizons',
        'meaningMl': 'ആഫാഖ് — ചക്രവാളങ്ങൾ',
        'meaningNative': 'Afaq — ചക്രവാളങ്ങൾ',
        'emoji': '🌅',
        'sentence': 'تَتَفَتَّحُ أَمَامَكَ آفَاقٌ جَدِيدَة (Tatafattahu amamaka afaq jadeedah)',
        'sentenceMl': 'നിനക്ക് മുന്നിൽ പുതിയ ചക്രവാളങ്ങൾ തുറക്കുന്നു'
      },
      {
        'word': 'اِمْتِنَان',
        'meaningEn': 'Imtinan — Gratitude',
        'meaningMl': 'ഇംതിനാൻ — കൃതജ്ഞത',
        'meaningNative': 'Imtinan — നന്ദി',
        'emoji': '🙏',
        'sentence': 'نُقَدِّمُ خَالِصَ الِامْتِنَان (Nuqaddimu khalis al-imtinan)',
        'sentenceMl': 'ഞങ്ങൾ ഹൃദയംഗമമായ നന്ദി രേഖപ്പെടുത്തുന്നു'
      },
      {
        'word': 'فَخْر',
        'meaningEn': 'Fakhr — Pride',
        'meaningMl': 'ഫഖ്ർ — അഭിമാനം',
        'meaningNative': 'Fakhr — അഭിമാനം',
        'emoji': '🎖️',
        'sentence': 'هَذَا مَصْدَرُ فَخْرٍ كَبِير (Hadha masdar fakhr kabeer)',
        'sentenceMl': 'ഇത് വലിയ അഭിമാനത്തിന് കാരണമാണ്'
      },
      {
        'word': 'بِدَايَةٌ جَدِيدَة',
        'meaningEn': 'Bidayah Jadeedah — A new beginning',
        'meaningMl': 'ബിദായ ജദീദ — പുതിയ തുടക്കം',
        'meaningNative': 'Bidayah Jadeedah — പുതിയ തുടക്കം',
        'emoji': '✨',
        'sentence': 'التَّخَرُّجُ هُوَ بِدَايَةٌ جَدِيدَة (Al-takharruj huwa bidayah jadeedah)',
        'sentenceMl': 'ബിരുദദാനം ഒരു പുതിയ തുടക്കമാണ്'
      },
    ],
    spokenPlan: DaySpokenSimulatorPlan(
      day: 90,
      topicTitle: 'Spoken Arabic — Day 90 Graduation: Sovereign Arabic Mastery',
      topicTitleMl: 'സ്പോക്കൺ അറബിക് — ദിവസം 90 ബിരുദദാനം: അറബിക് മാസ്റ്ററി',
      scenarioContext:
          'Deliver your Day 90 Graduation reflection, celebrate your 90-day achievement, and declare your sovereign Arabic fluency!',
      exchanges: [
        SpokenDialogueExchange(
          stepIndex: 1,
          avatarPrompt:
              'مُبَارَكٌ لَكَ التَّخَرُّجُ! كَيْفَ تَصِفُ شُعُورَكَ اليَوْمَ؟ (Mubarak laka al-takharruj! Kayfa tasifu shuuraka al-yawm?)',
          avatarPromptMl: 'ബിരുദദാന ആശംസകൾ! ഇന്നത്തെ നിന്റെ വികാരം നീ എങ്ങനെ വിവരിക്കും?',
          responseOptions: [
            'أَشْعُرُ بِفَخْرٍ عَظِيمٍ وَامْتِنَانٍ بَعْدَ إِتْمَامِ التِّسْعِينَ يَوْمًا (Ashuru bifakhr adheem wa imtinan ba\'da itmam al-tiseen yawman)',
            'المَطَارُ بَعِيدٌ عَنِ المَدِينَةِ (Al-matar baeed an al-madinah)',
            'أُرِيدُ كُوبًا مِنَ المَاءِ (Ureedu kuban min al-maa)',
          ],
          bestResponseIndex: 0,
          speechTip: 'Speak with pride and warmth: بِفَخْرٍ عَظِيمٍ وَامْتِنَانٍ!',
        ),
        SpokenDialogueExchange(
          stepIndex: 2,
          avatarPrompt:
              'مَا الَّذِي سَاعَدَكَ عَلَى الوُصُولِ إِلَى هَذَا الإِتْقَانِ؟ (Ma alladhi saadaka ala al-wusul ila hadha al-itqan?)',
          avatarPromptMl: 'ഈ പ്രാവീണ്യത്തിൽ എത്താൻ നിന്നെ സഹായിച്ചത് എന്താണ്?',
          responseOptions: [
            'الِاسْتِمْرَارِيَّةُ اليَوْمِيَّةُ وَالشَّغَفُ بِتَعَلُّمِ اللُّغَةِ العَرَبِيَّةِ (Al-istimrariyyah al-yawmiyyah wal-shaghaf bitaallum al-lughah al-arabiyyah)',
            'السَّاعَةُ العَاشِرَةُ صَبَاحًا (Al-saah al-ashirah sabahan)',
            'اِشْتَرَيْتُ قَمِيصًا جَدِيدًا (Ishtaraytu qameesan jadeedan)',
          ],
          bestResponseIndex: 0,
          speechTip: 'Pair "الِاسْتِمْرَارِيَّةُ" (consistency) with "الشَّغَفُ" (passion).',
        ),
        SpokenDialogueExchange(
          stepIndex: 3,
          avatarPrompt:
              'مَاذَا غَيَّرَتِ اللُّغَةُ العَرَبِيَّةُ فِي حَيَاتِكَ؟ (Matha ghayyarat al-lughah al-arabiyyah fi hayatika?)',
          avatarPromptMl: 'അറബി ഭാഷ നിന്റെ ജീവിതത്തിൽ എന്ത് മാറ്റമാണ് വരുത്തിയത്?',
          responseOptions: [
            'فَتَحَتْ لِي آفَاقًا جَدِيدَةً فِي العَمَلِ وَالثَّقَافَةِ وَالتَّوَاصُلِ (Fatahat li afaqan jadeedah fi al-amal wal-thaqafah wal-tawasul)',
            'البَحْرُ هَادِئٌ هَذَا الصَّبَاحَ (Al-bahr hadia hadha al-sabah)',
            'لَا أَعْرِفُ أَيْنَ المِفْتَاحُ (La a\'rifu ayna al-miftah)',
          ],
          bestResponseIndex: 0,
          speechTip: '"فَتَحَتْ لِي آفَاقًا جَدِيدَةً" = Opened new horizons for me.',
        ),
        SpokenDialogueExchange(
          stepIndex: 4,
          avatarPrompt:
              'هَلْ تَتَحَدَّثُ الآنَ بِفَصَاحَةٍ وَثِقَةٍ فِي المَوَاقِفِ الحَقِيقِيَّةِ؟ (Hal tatahadathu al-an bifasahah wa thiqah fi al-mawaqif al-haqeeqiyyah?)',
          avatarPromptMl: 'യഥാർത്ഥ ജീവിത സാഹചര്യങ്ങളിൽ നീ ഇപ്പോൾ വ്യക്തതയോടും ആത്മവിശ്വാസത്തോടും സംസാരിക്കാറുണ്ടോ?',
          responseOptions: [
            'نَعَمْ، أُفَكِّرُ بِالعَرَبِيَّةِ وَأُعَبِّرُ عَنْ أَفْكَارِي بِطَلَاقَةٍ تَامَّةٍ (Naam, ufakkiru bil-arabiyyah wa uabbiru an afkari bitalaqah tammah)',
            'الغَدَاءُ سَاخِنٌ وَلَذِيذٌ (Al-ghadaa sakhin wa ladheedh)',
            'الحَافِلَةُ تَتَوَقَّفُ هُنَا (Al-hafilah tatawaqqafu huna)',
          ],
          bestResponseIndex: 0,
          speechTip: '"أُفَكِّرُ بِالعَرَبِيَّةِ" (I think in Arabic) is the true mark of sovereignty!',
        ),
        SpokenDialogueExchange(
          stepIndex: 5,
          avatarPrompt:
              'مَا نَصِيحَتُكَ لِمَنْ يَبْدَأُ رِحْلَةَ التِّسْعِينَ يَوْمًا؟ (Ma naseehatuka liman yabdau rihlat al-tiseen yawman?)',
          avatarPromptMl: '90 ദിവസത്തെ യാത്ര ആരംഭിക്കുന്നവർക്ക് നിന്റെ ഉപദേശം എന്താണ്?',
          responseOptions: [
            'تَمَسَّكْ بِالشَّغَفِ وَلَا تَتَوَقَّفْ، فَمَنْ يَجْتَهِدْ يَحْصُدِ التَّفَوُّقَ (Tamassak bil-shaghaf wa la tatawaqqaf, faman yajtahid yahsud al-tafawwuq)',
            'المُسْتَشْفَى قَرِيبٌ مِنَ السُّوقِ (Al-mustashfa qareeb min al-suq)',
            'يَوْمُ الجُمُعَةِ عُطْلَةٌ (Yawm al-jumuah utlah)',
          ],
          bestResponseIndex: 0,
          speechTip: 'Imperative + conditional wisdom: تَمَسَّكْ... فَمَنْ يَجْتَهِدْ يَحْصُدْ!',
        ),
        SpokenDialogueExchange(
          stepIndex: 6,
          avatarPrompt:
              'مَا خُطْوَتُكَ المُقْبِلَةُ بَعْدَ هَذَا التَّخَرُّجِ الكَبِيرِ؟ (Ma khutwatuka al-muqbilah ba\'da hadha al-takharruj al-kabeer?)',
          avatarPromptMl: 'ഈ വലിയ ബിരുദദാനത്തിന് ശേഷമുള്ള നിന്റെ അടുത്ത ചുവട് എന്താണ്?',
          responseOptions: [
            'التَّخَرُّجُ بِدَايَةٌ جَدِيدَةٌ، وَسَأُوَاصِلُ الإِبْدَاعَ وَالتَّفَوُّقَ بِالعَرَبِيَّةِ (Al-takharruj bidayah jadeedah, wa sa-uwasilu al-ibda wal-tafawwuq bil-arabiyyah)',
            'نَسِيتُ هَاتِفِي فِي المَكْتَبِ (Nasitu hatifi fi al-maktab)',
            'السَّمَاءُ تُمْطِرُ اليَوْمَ (Al-samaa tumtiru al-yawm)',
          ],
          bestResponseIndex: 0,
          speechTip: 'Close your 90-day journey powerfully: التَّخَرُّجُ بِدَايَةٌ جَدِيدَةٌ!',
        ),
      ],
    ),
    usefulPhrases: DayUsefulPhrases(
      day: 90,
      anchorTheme: 'Graduation & Sovereign Legacy Anchors (مُبَارَكٌ التَّخَرُّج / بِفَخْرٍ وَامْتِنَان / بِدَايَةٌ جَدِيدَة)',
      anchorWord: 'تَخَرُّج',
      emoji: '🎓',
      descriptionEn:
          'Celebrate your 90-day Arabic mastery with eloquent graduation expressions and proud reflections!',
      descriptionMl:
          '90 ദിവസത്തെ അറബിക് പഠന വിജയവും ബിരുദദാനവും അഭിമാനത്തോടെയും ആത്മവിശ്വാസത്തോടെയും ആഘോഷിക്കാം!',
      phrases: [
        UsefulPhraseItem(
          phraseEn: 'أَتَمَمْنَا رِحْلَةَ التِّسْعِينَ يَوْمًا بِفَخْرٍ وَإِتْقَان',
          meaningMl:
              'Atmamna rihlat al-tiseen yawman bifakhr wa itqan — അഭിമാനത്തോടും പ്രാവീണ്യത്തോടും കൂടി നാം 90 ദിവസത്തെ യാത്ര പൂർത്തിയാക്കി',
          meaningTa:
              'Atmamna rihlat al-tiseen yawman bifakhr wa itqan — பெருமையுடனும் தேர்ச்சியுடனும் தொண்ணூறு நாள் பயணத்தை முடித்தோம்',
          meaningHi:
              'Atmamna rihlat al-tiseen yawman bifakhr wa itqan — हमने गर्व और निपुणता के साथ नब्बे दिनों की यात्रा पूरी की',
          meaningKn:
              'Atmamna rihlat al-tiseen yawman bifakhr wa itqan — ಹೆಮ್ಮೆ ಮತ್ತು ಪರಿಣತಿಯೊಂದಿಗೆ ನಾವು ತೊಂಬತ್ತು ದಿನಗಳ ಪ್ರಯಾಣವನ್ನು ಪೂರ್ಣಗೊಳಿಸಿದ್ದೇವೆ',
          anchorWord: 'بِفَخْرٍ وَإِتْقَان',
          tip: 'بِفَخْرٍ وَإِتْقَان = With pride and mastery.',
        ),
        UsefulPhraseItem(
          phraseEn: 'الِاسْتِمْرَارِيَّةُ تَصْنَعُ الفَارِقَ الحَقِيقِيّ',
          meaningMl:
              'Al-istimrariyyah tasnau al-fariq al-haqeeqi — തുടർച്ചയാണ് യഥാർത്ഥ മാറ്റമുണ്ടാക്കുന്നത്',
          meaningTa:
              'Al-istimrariyyah tasnau al-fariq al-haqeeqi — தொடர்ச்சியே உண்மையான மாற்றத்தை உருவாக்குகிறது',
          meaningHi:
              'Al-istimrariyyah tasnau al-fariq al-haqeeqi — निरंतरता ही असली अंतर पैदा करती है',
          meaningKn:
              'Al-istimrariyyah tasnau al-fariq al-haqeeqi — ನಿರಂತರತೆಯೇ ನಿಜವಾದ ಬದಲಾವಣೆಯನ್ನು ತರುತ್ತದೆ',
          anchorWord: 'الِاسْتِمْرَارِيَّةُ',
          tip: 'تَصْنَعُ الفَارِقَ = Makes the difference.',
        ),
        UsefulPhraseItem(
          phraseEn: 'فَتَحَتْ لَنَا العَرَبِيَّةُ آفَاقًا جَدِيدَةً',
          meaningMl:
              'Fatahat lana al-arabiyyah afaqan jadeedah — അറബി ഭാഷ നമുക്കായി പുതിയ ചക്രവാളങ്ങൾ തുറന്നു',
          meaningTa:
              'Fatahat lana al-arabiyyah afaqan jadeedah — அரபி மொழி நமக்குப் புதிய எல்லைகளைத் திறந்துள்ளது',
          meaningHi:
              'Fatahat lana al-arabiyyah afaqan jadeedah — अरबी ने हमारे लिए नए क्षितिज खोले हैं',
          meaningKn:
              'Fatahat lana al-arabiyyah afaqan jadeedah — ಅರೇಬಿಕ್ ನಮಗೆ ಹೊಸ ದಿಗಂತಗಳನ್ನು ತೆರೆದಿದೆ',
          anchorWord: 'آفَاقًا جَدِيدَةً',
          tip: 'فَتَحَتْ آفَاقًا = Opened horizons.',
        ),
        UsefulPhraseItem(
          phraseEn: 'نُعَبِّرُ عَنْ خَالِصِ الِامْتِنَانِ وَالتَّقْدِير',
          meaningMl:
              'Nuabbiru an khalis al-imtinan wal-taqdeer — ഹൃദയംഗമമായ നന്ദിയും ആദരവും ഞങ്ങൾ രേഖപ്പെടുത്തുന്നു',
          meaningTa:
              'Nuabbiru an khalis al-imtinan wal-taqdeer — மனமார்ந்த நன்றியையும் பாராட்டையும் தெரிவித்துக்கொள்கிறோம்',
          meaningHi:
              'Nuabbiru an khalis al-imtinan wal-taqdeer — हम हार्दिक आभार और सम्मान व्यक्त करते हैं',
          meaningKn:
              'Nuabbiru an khalis al-imtinan wal-taqdeer — ನಾವು ಹೃತ್ಪೂರ್ವಕ ಕೃತಜ್ಞತೆ ಮತ್ತು ಗೌರವವನ್ನು ವ್ಯಕ್ತಪಡಿಸುತ್ತೇವೆ',
          anchorWord: 'الِامْتِنَانِ',
          tip: 'خَالِصُ الِامْتِنَانِ = Sincere gratitude.',
        ),
        UsefulPhraseItem(
          phraseEn: 'التَّخَرُّجُ لَيْسَ النِّهَايَةَ، بَلْ بِدَايَةٌ جَدِيدَة',
          meaningMl:
              'Al-takharruj laysa al-nihayah, bal bidayah jadeedah — ബിരുദദാനം അവസാനമല്ല, മറിച്ച് ഒരു പുതിയ തുടക്കമാണ്',
          meaningTa:
              'Al-takharruj laysa al-nihayah, bal bidayah jadeedah — பட்டமளிப்பு முடிவல்ல, அது ஒரு புதிய தொடக்கம்',
          meaningHi:
              'Al-takharruj laysa al-nihayah, bal bidayah jadeedah — स्नातक अंत नहीं है, बल्कि एक नई शुरुआत है',
          meaningKn:
              'Al-takharruj laysa al-nihayah, bal bidayah jadeedah — ಪದವಿ ಅಂತ್ಯವಲ್ಲ, ಬದಲಾಗಿ ಒಂದು ಹೊಸ ಆರಂಭ',
          anchorWord: 'بِدَايَةٌ جَدِيدَة',
          tip: 'لَيْسَ X، بَلْ Y = Not X, rather Y.',
        ),
        UsefulPhraseItem(
          phraseEn: 'أَتَحَدَّثُ العَرَبِيَّةَ بِفَصَاحَةٍ وَسِيَادَةٍ تَامَّة',
          meaningMl:
              'Atahaddathu al-arabiyyah bifasahah wa siyadah tammah — പൂർണ്ണമായ വാക്സാമർത്ഥ്യത്തോടും ആധിപത്യത്തോടും കൂടി ഞാൻ അറബി സംസാരിക്കുന്നു',
          meaningTa:
              'Atahaddathu al-arabiyyah bifasahah wa siyadah tammah — முழுமையான தெளிவுடனும் புலமையுடனும் நான் அரபி பேசுகிறேன்',
          meaningHi:
              'Atahaddathu al-arabiyyah bifasahah wa siyadah tammah — मैं पूर्ण स्पष्टता और महारत के साथ अरबी बोलता हूँ',
          meaningKn:
              'Atahaddathu al-arabiyyah bifasahah wa siyadah tammah — ನಾನು ಸಂಪೂರ್ಣ ಸ್ಪಷ್ಟತೆ ಮತ್ತು ಪ್ರಭುತ್ವದೊಂದಿಗೆ ಅರೇಬಿಕ್ ಮಾತನಾಡುತ್ತೇನೆ',
          anchorWord: 'سِيَادَةٍ',
          tip: 'بِفَصَاحَةٍ وَسِيَادَةٍ = With eloquence and sovereign command.',
        ),
      ],
    ),
    readingPassages: [
      {
        'part': 1,
        'title': 'رِحْلَةُ التِّسْعِينَ يَوْمًا (The 90-Day Journey) 🌅',
        'bannerEmoji': '🌅 🛤️ 🏆',
        'paragraphEn':
            'بَدَأَتْ رِحْلَتُنَا بِحَرْفٍ وَكَلِمَةٍ، وَهِيَ تَتَوَّجُ اليَوْمَ بِالطَّلَاقَةِ وَالإِتْقَانِ. لَقَدْ أَثْبَتَتِ الِاسْتِمْرَارِيَّةُ أَنَّ كُلَّ خُطْوَةٍ صَغِيرَةٍ تَصْنَعُ إِنْجَازًا عَظِيمًا.\n'
                '(Badaat rihlatuna biharf wa kalimah, wa hiya tatawwaju al-yawm bil-talaqah wal-itqan. Laqad athbatat al-istimrariyyah anna kulla khutwah sagheerah tasnau injazan adheeman.)\n'
                'മലയാളം: ഒരു അക്ഷരത്തിലും വാക്കിലുമാണ് നമ്മുടെ യാത്ര ആരംഭിച്ചത്, ഇന്ന് അത് ഒഴുക്കിലും പ്രാവീണ്യത്തിലും കിരീടമണിയുന്നു. ഓരോ ചെറിയ ചുവടും വലിയൊരു നേട്ടം സൃഷ്ടിക്കുമെന്ന് തുടർച്ച തെളിയിച്ചു.',
        'readAloudTarget':
            'Badaat rihlatuna biharf wa kalimah, wa hiya tatawwaju al-yawm bil-talaqah wal-itqan.',
      },
      {
        'part': 2,
        'title': 'سِيَادَةُ اللُّغَةِ وَالفَصَاحَة (Sovereignty & Eloquence) 👑',
        'bannerEmoji': '👑 🎙️ ✨',
        'paragraphEn':
            'الإِتْقَانُ لَيْسَ مُجَرَّدَ مَعْرِفَةِ القَوَاعِدِ، بَلْ هُوَ القُدْرَةُ عَلَى التَّفْكِيرِ وَالتَّعْبِيرِ بِفَصَاحَةٍ وَثِقَةٍ فِي الحَيَاةِ وَالعَمَلِ وَالسَّفَرِ.\n'
                '(Al-itqan laysa mujarrad ma\'rifat al-qawaid, bal huwa al-qudrah ala al-tafkeer wal-ta\'beer bifasahah wa thiqah fi al-hayah wal-amal wal-safar.)\n'
                'മലയാളം: പ്രാവീണ്യം എന്നത് വെറും വ്യാകരണമറിയലല്ല, മറിച്ച് ജീവിതത്തിലും ജോലിയിലും യാത്രയിലും വാക്സാമർത്ഥ്യത്തോടും ആത്മവിശ്വാസത്തോടും കൂടി ചിന്തിക്കാനും പ്രകടിപ്പിക്കാനുമുള്ള കഴിവാണ്.',
        'readAloudTarget':
            'Al-itqan huwa al-qudrah ala al-tafkeer wal-ta\'beer bifasahah wa thiqah.',
      },
      {
        'part': 3,
        'title': 'آفَاقٌ جَدِيدَةٌ وَشَغَفٌ مُتَجَدِّد (New Horizons & Renewed Passion) 🌍',
        'bannerEmoji': '🌍 ❤️ 🚀',
        'paragraphEn':
            'بِإِتْقَانِ العَرَبِيَّةِ، تَنَفَتَّحُ أَمَامَنَا آفَاقٌ عَالَمِيَّةٌ لِلْعَمَلِ وَالصَّدَاقَةِ وَالمَعْرِفَةِ. الشَّغَفُ الَّذِي قَادَنَا إِلَى التَّخَرُّجِ سَيَبْقَى شُعْلَةً لِلتَّفَوُّقِ الدَّائِمِ.\n'
                '(Bi-itqan al-arabiyyah, tanfattihu amamana afaq alamiyyah lil-amal wal-sadaqah wal-ma\'rifah. Al-shaghaf alladhi qadana ila al-takharruj sayabqa shu\'latan lil-tafawwuq al-daim.)\n'
                'മലയാളം: അറബിയിലുള്ള പ്രാവീണ്യത്തിലൂടെ ജോലിക്കും സൗഹൃദത്തിനും അറിവിനുമായി ആഗോള ചക്രവാളങ്ങൾ നമുക്ക് മുന്നിൽ തുറക്കുന്നു. ബിരുദദാനത്തിലേക്ക് നമ്മെ നയിച്ച അഭിനിവേശം എന്നും മികവിന്റെ ദീപമായി നിലനിൽക്കും.',
        'readAloudTarget':
            'Bi-itqan al-arabiyyah, tanfattihu amamana afaq alamiyyah lil-amal wal-sadaqah wal-ma\'rifah.',
      },
      {
        'part': 4,
        'title': 'خِطَابُ التَّخَرُّجِ وَالِامْتِنَان (Graduation Address & Gratitude) 🎓',
        'bannerEmoji': '🎓 🙏 🌟',
        'paragraphEn':
            'نَحْتَفِلُ اليَوْمَ بِفَخْرٍ وَامْتِنَانٍ، وَنُؤَكِّدُ أَنَّ التَّخَرُّجَ لَيْسَ نِهَايَةَ الطَّرِيقِ، بَلْ بِدَايَةٌ جَدِيدَةٌ نَحْمِلُ فِيهَا العَرَبِيَّةَ بِسِيَادَةٍ وَإِبْدَاعٍ.\n'
                '(Nahtafilu al-yawm bifakhr wa imtinan, wa nuakkidu anna al-takharruj laysa nihayat al-tareeq, bal bidayah jadeedah nahmilu fiha al-arabiyyah bisiyadah wa ibda.)\n'
                'മലയാളം: ഇന്ന് നാം അഭിമാനത്തോടും കൃതജ്ഞതയോടും കൂടി ആഘോഷിക്കുന്നു, ബിരുദദാനം വഴിയുടെ അവസാനമല്ല, മറിച്ച് പ്രാവീണ്യത്തോടും സർഗ്ഗാത്മകതയോടും കൂടി അറബിയെ ചേർത്തുപിടിക്കുന്ന പുതിയൊരു തുടക്കമാണെന്ന് നാം ഉറപ്പിക്കുന്നു.',
        'readAloudTarget':
            'Nahtafilu al-yawm bifakhr wa imtinan. Al-takharruj bidayah jadeedah nahmilu fiha al-arabiyyah bisiyadah.',
      },
    ],
    verbTimelines: [
      VerbTimelineItem(
        id: 9021,
        baseVerb: 'أَتَمَّ',
        meaningMl: 'പൂർത്തിയാക്കുക (To complete / accomplish — Atamma)',
        past: 'أَتَمَّ',
        present: 'يُتِمُّ',
        future: 'سَيُتِمُّ',
        pastSentence: 'أَتَمَّ رِحْلَةَ التِّسْعِينَ يَوْمًا (Atamma rihlat al-tiseen yawman)',
        presentSentence: 'يُتِمُّ المَهَمَّةَ بِإِتْقَانٍ (Yutimmu al-mahammah bi-itqan)',
        futureSentence: 'سَيُتِمُّ المَشْرُوعَ بِفَخْرٍ (Sayutimmu al-mashru bifakhr)',
        rhythmChant: 'أَتَمَّ → يُتِمُّ → سَيُتِمُّ',
        grammarTrapMl: 'Doubled Form IV verb (أَفْعَلَ): verbal noun is إِتْمَام (completion).',
      ),
      VerbTimelineItem(
        id: 9022,
        baseVerb: 'اِحْتَفَلَ',
        meaningMl: 'ആഘോഷിക്കുക (To celebrate — Ihtafala)',
        past: 'اِحْتَفَلَ',
        present: 'يَحْتَفِلُ',
        future: 'سَيَحْتَفِلُ',
        pastSentence: 'اِحْتَفَلَ بِالتَّخَرُّجِ (Ihtafala bil-takharruj)',
        presentSentence: 'يَحْتَفِلُ الجَمِيعُ بِالإِنْجَازِ (Yahtafilu al-jami bil-injaz)',
        futureSentence: 'سَيَحْتَفِلُ مَعَ عَائِلَتِهِ (Sayahtafilu maa a\'ilatihi)',
        rhythmChant: 'اِحْتَفَلَ → يَحْتَفِلُ → سَيَحْتَفِلُ',
        grammarTrapMl: 'Always pair اِحْتَفَلَ with preposition بِـ (with/by)!',
      ),
      VerbTimelineItem(
        id: 9023,
        baseVerb: 'تَخَرَّجَ',
        meaningMl: 'ബിരുദം നേടുക / പൂർത്തിയാക്കുക (To graduate — Takharraja)',
        past: 'تَخَرَّجَ',
        present: 'يَتَخَرَّجُ',
        future: 'سَيَتَخَرَّجُ',
        pastSentence: 'تَخَرَّجَ بِتَفَوُّقٍ (Takharraja bitafawwuq)',
        presentSentence: 'يَتَخَرَّجُ اليَوْمَ بِفَخْرٍ (Yatakharraju al-yawm bifakhr)',
        futureSentence: 'سَيَتَخَرَّجُ هَذَا الأُسْبُوعَ (Sayatakharraju hadha al-usbu)',
        rhythmChant: 'تَخَرَّجَ → يَتَخَرَّجُ → سَيَتَخَرَّجُ',
        grammarTrapMl: 'Form V verb: verbal noun is تَخَرُّج (graduation).',
      ),
      VerbTimelineItem(
        id: 9024,
        baseVerb: 'أَتْقَنَ',
        meaningMl: 'പ്രാവീണ്യം നേടുക (To master — Atqana)',
        past: 'أَتْقَنَ',
        present: 'يُتْقِنُ',
        future: 'سَيُتْقِنُ',
        pastSentence: 'أَتْقَنَ اللُّغَةَ العَرَبِيَّةَ (Atqana al-lughah al-arabiyyah)',
        presentSentence: 'يُتْقِنُ الحِوَارَ بِفَصَاحَةٍ (Yutqinu al-hiwar bifasahah)',
        futureSentence: 'سَيُتْقِنُ كُلَّ مَهَارَةٍ (Sayutqinu kulla maharah)',
        rhythmChant: 'أَتْقَنَ → يُتْقِنُ → سَيُتْقِنُ',
        grammarTrapMl: 'Form IV verb: verbal noun is إِتْقَان (mastery).',
      ),
      VerbTimelineItem(
        id: 9025,
        baseVerb: 'فَخَرَ',
        meaningMl: 'അഭിമാനിക്കുക (To be proud — Fakhara)',
        past: 'فَخَرَ',
        present: 'يَفْخَرُ',
        future: 'سَيَفْخَرُ',
        pastSentence: 'فَخَرَ بِإِنْجَازِهِ (Fakhara bi-injazihi)',
        presentSentence: 'يَفْخَرُ بِطَلَاقَتِهِ (Yafkharu bitalaqatihi)',
        futureSentence: 'سَيَفْخَرُ بِالمُسْتَقْبَلِ (Sayafkharu bil-mustaqbal)',
        rhythmChant: 'فَخَرَ → يَفْخَرُ → سَيَفْخَرُ',
        grammarTrapMl: 'Pair فَخَرَ with preposition بِـ (proud of).',
      ),
      VerbTimelineItem(
        id: 9026,
        baseVerb: 'وَاصَلَ',
        meaningMl: 'തുടരുക (To continue — Wasala)',
        past: 'وَاصَلَ',
        present: 'يُوَاصِلُ',
        future: 'سَيُوَاصِلُ',
        pastSentence: 'وَاصَلَ التَّدْرِيبَ بِلَا تَوَقُّفٍ (Wasala al-tadreeb bila tawaqquf)',
        presentSentence: 'يُوَاصِلُ التَّفَوُّقَ يَوْمِيًّا (Yuwasilu al-tafawwuq yawmiyyan)',
        futureSentence: 'سَيُوَاصِلُ الإِبْدَاعَ (Sayuwasilu al-ibda)',
        rhythmChant: 'وَاصَلَ → يُوَاصِلُ → سَيُوَاصِلُ',
        grammarTrapMl: 'Form III verb: وَاصَلَ (continued) vs وَصَلَ (arrived).',
      ),
    ],
    chatReplyScenarios: [
      ChatReplyScenario(
        id: 9031,
        avatarPrompt:
            'مُبَارَكٌ لَكَ التَّخَرُّجُ! مَا شُعُورُكَ الآنَ؟ (Mubarak laka al-takharruj! Ma shuuruka al-an?)',
        avatarPromptMl: 'ബിരുദദാന ആശംസകൾ! ഇപ്പോൾ നിന്റെ വികാരം എന്താണ്?',
        expectedReply: 'أَشْعُرُ بِفَخْرٍ عَظِيمٍ وَامْتِنَانٍ',
        expectedReplyMl:
            'Ashuru bifakhr adheem wa imtinan — എനിക്ക് വലിയ അഭിമാനവും കൃതജ്ഞതയും തോന്നുന്നു',
        wordBank: ['أَشْعُرُ', 'بِفَخْرٍ', 'عَظِيمٍ', 'وَامْتِنَانٍ'],
        topicTag: 'Pride',
      ),
      ChatReplyScenario(
        id: 9032,
        avatarPrompt:
            'مَا سِرُّ إِتْقَانِكَ لِلْعَرَبِيَّةِ؟ (Ma sirr itqanika lil-arabiyyah?)',
        avatarPromptMl: 'അറബിയിലുള്ള നിന്റെ പ്രാവീണ്യത്തിന്റെ രഹസ്യം എന്താണ്?',
        expectedReply: 'الِاسْتِمْرَارِيَّةُ وَالشَّغَفُ هُمَا السِّرُّ',
        expectedReplyMl:
            'Al-istimrariyyah wal-shaghaf huma al-sirr — തുടർച്ചയും അഭിനിവേശവുമാണ് രഹസ്യം',
        wordBank: ['الِاسْتِمْرَارِيَّةُ', 'وَالشَّغَفُ', 'هُمَا', 'السِّرُّ'],
        topicTag: 'Secret',
      ),
      ChatReplyScenario(
        id: 9033,
        avatarPrompt:
            'مَاذَا فَتَحَتْ لَكَ اللُّغَةُ العَرَبِيَّةُ؟ (Matha fatahat laka al-lughah al-arabiyyah?)',
        avatarPromptMl: 'അറബി ഭാഷ നിനക്കായി എന്താണ് തുറന്നു തന്നത്?',
        expectedReply: 'فَتَحَتْ لِي آفَاقًا وَاسِعَةً',
        expectedReplyMl:
            'Fatahat li afaqan wasiah — അത് എനിക്ക് വിശാലമായ ചക്രവാളങ്ങൾ തുറന്നു തന്നു',
        wordBank: ['فَتَحَتْ', 'لِي', 'آفَاقًا', 'وَاسِعَةً'],
        topicTag: 'Horizons',
      ),
      ChatReplyScenario(
        id: 9034,
        avatarPrompt:
            'هَلِ التَّخَرُّجُ نِهَايَةُ الرِّحْلَةِ؟ (Hal al-takharruj nihayat al-rihlah?)',
        avatarPromptMl: 'ബിരുദദാനം യാത്രയുടെ അവസാനമാണോ?',
        expectedReply: 'لَا بَلْ هُوَ بِدَايَةٌ جَدِيدَةٌ',
        expectedReplyMl:
            'La bal huwa bidayah jadeedah — അല്ല, മറിച്ച് ഇതൊരു പുതിയ തുടക്കമാണ്',
        wordBank: ['لَا', 'بَلْ', 'هُوَ', 'بِدَايَةٌ', 'جَدِيدَةٌ'],
        topicTag: 'Future',
      ),
      ChatReplyScenario(
        id: 9035,
        avatarPrompt:
            'كَيْفَ تَتَحَدَّثُ العَرَبِيَّةَ اليَوْمَ؟ (Kayfa tatahadathu al-arabiyyah al-yawm?)',
        avatarPromptMl: 'ഇന്ന് നീ എങ്ങനെയാണ് അറബി സംസാരിക്കുന്നത്?',
        expectedReply: 'أَتَحَدَّثُ بِفَصَاحَةٍ وَثِقَةٍ تَامَّةٍ',
        expectedReplyMl:
            'Atahaddathu bifasahah wa thiqah tammah — പൂർണ്ണമായ വാക്സാമർത്ഥ്യത്തോടും ആത്മവിശ്വാസത്തോടും കൂടി ഞാൻ സംസാരിക്കുന്നു',
        wordBank: ['أَتَحَدَّثُ', 'بِفَصَاحَةٍ', 'وَثِقَةٍ', 'تَامَّةٍ'],
        topicTag: 'Mastery',
      ),
      ChatReplyScenario(
        id: 9036,
        avatarPrompt:
            'مَا كَلِمَتُكَ الأَخِيرَةُ فِي يَوْمِ التَّخَرُّجِ؟ (Ma kalimatuka al-akheerah fi yawm al-takharruj?)',
        avatarPromptMl: 'ബിരുദദാന ദിനത്തിൽ നിന്റെ അവസാന വാക്ക് എന്താണ്?',
        expectedReply: 'شُكْرًا مِنَ القَلْبِ وَإِلَى الأَمَامِ',
        expectedReplyMl:
            'Shukran min al-qalb wa ila al-amam — ഹൃദയത്തിൽ നിന്ന് നന്ദി, മുന്നോട്ട്!',
        wordBank: ['شُكْرًا', 'مِنَ', 'القَلْبِ', 'وَإِلَى', 'الأَمَامِ'],
        topicTag: 'Graduation',
      ),
    ],
    negativeRounds: [
      NegativeSentenceRound(
        id: 9041,
        positiveSentence: 'التَّخَرُّجُ نِهَايَةُ الطَّرِيقِ (Al-takharruj nihayat al-tareeq)',
        positiveSentenceMl: 'ബിരുദദാനം വഴിയുടെ അവസാനമാണ്',
        negativeSentence: 'لَيْسَ التَّخَرُّجُ نِهَايَةَ الطَّرِيقِ',
        negativeSentenceMl:
            'Laysa al-takharruj nihayat al-tareeq — ബിരുദദാനം വഴിയുടെ അവസാനമല്ല',
        ruleTipEn: 'Use "لَيْسَ" to negate masculine nominal sentences like التَّخَرُّجُ.',
        ruleTipMl: 'പുല്ലിംഗ നാമവാക്യങ്ങൾ നിഷേധിക്കാൻ "لَيْسَ" ഉപയോഗിക്കുക.',
        wordBank: ['لَيْسَ', 'التَّخَرُّجُ', 'نِهَايَةَ', 'الطَّرِيقِ'],
      ),
      NegativeSentenceRound(
        id: 9042,
        positiveSentence: 'أَتَوَقَّفُ عَنِ التَّعَلُّمِ (Atawaqqafu an al-taallum)',
        positiveSentenceMl: 'ഞാൻ പഠനം നിർത്തുന്നു',
        negativeSentence: 'لَا أَتَوَقَّفُ عَنِ التَّعَلُّمِ',
        negativeSentenceMl:
            'Laa atawaqqafu an al-taallum — ഞാൻ പഠനം നിർത്തുന്നില്ല',
        ruleTipEn: 'Use "لَا" before present tense verbs.',
        ruleTipMl: 'വർത്തമാനകാല ക്രിയയ്ക്ക് മുന്നിൽ "لَا" ചേർക്കുക.',
        wordBank: ['لَا', 'أَتَوَقَّفُ', 'عَنِ', 'التَّعَلُّمِ'],
      ),
      NegativeSentenceRound(
        id: 9043,
        positiveSentence: 'سَأَنْسَى هَذِهِ الرِّحْلَةَ (Sa-ansa hadhihi al-rihlah)',
        positiveSentenceMl: 'ഞാൻ ഈ യാത്ര മറക്കും',
        negativeSentence: 'لَنْ أَنْسَى هَذِهِ الرِّحْلَةَ',
        negativeSentenceMl:
            'Lan ansa hadhihi al-rihlah — ഞാൻ ഈ യാത്ര മറക്കില്ല',
        ruleTipEn: 'Use "لَنْ" to negate future commitments strongly ("will never").',
        ruleTipMl: 'ഭാവി നിഷേധിക്കാൻ "لَنْ" ഉപയോഗിക്കുക ("ഒരിക്കലും മറക്കില്ല").',
        wordBank: ['لَنْ', 'أَنْسَى', 'هَذِهِ', 'الرِّحْلَةَ'],
      ),
      NegativeSentenceRound(
        id: 9044,
        positiveSentence: 'اِسْتَسْلَمْنَا أَمَامَ الصُّعُوبَاتِ (Istaslamna amama al-suubat)',
        positiveSentenceMl: 'ബുദ്ധിമുട്ടുകൾക്ക് മുന്നിൽ നാം കീഴടങ്ങി',
        negativeSentence: 'لَمْ نَسْتَسْلِمْ أَمَامَ الصُّعُوبَاتِ',
        negativeSentenceMl:
            'Lam nastaslim amama al-suubat — ബുദ്ധിമുട്ടുകൾക്ക് മുന്നിൽ നാം കീഴടങ്ങിയില്ല',
        ruleTipEn: 'Use "لَمْ" + jussive (سكون) for past negation.',
        ruleTipMl: '"ലമ്" + സുകൂൻ ഭൂതകാല നിഷേധം നൽകുന്നു.',
        wordBank: ['لَمْ', 'نَسْتَسْلِمْ', 'أَمَامَ', 'الصُّعُوبَاتِ'],
      ),
      NegativeSentenceRound(
        id: 9045,
        positiveSentence: 'ضَاعَ جُهْدُنَا (Daa juhduna)',
        positiveSentenceMl: 'നമ്മുടെ പ്രയത്നം പാഴായി',
        negativeSentence: 'مَا ضَاعَ جُهْدُنَا',
        negativeSentenceMl:
            'Maa daa juhduna — നമ്മുടെ പ്രയത്നം പാഴായില്ല',
        ruleTipEn: 'Use "مَا" before past tense verbs like ضَاعَ.',
        ruleTipMl: 'ഭൂതകാല ക്രിയയ്ക്ക് മുന്നിൽ "مَا" ചേർക്കുക.',
        wordBank: ['مَا', 'ضَاعَ', 'جُهْدُنَا'],
      ),
      NegativeSentenceRound(
        id: 9046,
        positiveSentence: 'المُهِمَّةُ مُسْتَحِيلَةٌ (Al-muhimmah mustaheelah)',
        positiveSentenceMl: 'ദൗത്യം അസാധ്യമാണ്',
        negativeSentence: 'لَيْسَتِ المُهِمَّةُ مُسْتَحِيلَةً',
        negativeSentenceMl:
            'Laysat al-muhimmah mustaheelatan — ദൗത്യം അസാധ്യമല്ല',
        ruleTipEn: 'Use "لَيْسَتْ" for feminine nominal statements.',
        ruleTipMl: 'സ്ത്രീലിംഗ നാമവാക്യങ്ങൾക്ക് "لَيْسَتْ" ഉപയോഗിക്കുക.',
        wordBank: ['لَيْسَتِ', 'المُهِمَّةُ', 'مُسْتَحِيلَةً'],
      ),
    ],
    miniSpeechTopics: [
      MiniSpeechTopic(
        id: 9051,
        title: 'كَلِمَةُ التَّخَرُّج (Graduation Speech)',
        emoji: '🎓',
        passageEn:
            'اليَوْمَ نَحْتَفِلُ بِإِتْمَامِ تِسْعِينَ يَوْمًا مِنَ الشَّغَفِ وَالِاسْتِمْرَارِيَّةِ، وَنَحْمِلُ اللُّغَةَ العَرَبِيَّةَ بِفَخْرٍ وَسِيَادَةٍ.\n'
            '(Al-yawm nahtafilu bi-itmam tiseen yawman min al-shaghaf wal-istimrariyyah, wa nahmilu al-lughah al-arabiyyah bifakhr wa siyadah.)',
        passageMl:
            'ഇന്ന് നാം 90 ദിവസത്തെ അഭിനിവേശത്തിന്റെയും തുടർച്ചയുടെയും പൂർത്തീകരണം ആഘോഷിക്കുന്നു, അഭിമാനത്തോടും പ്രാവീണ്യത്തോടും കൂടി നാം അറബി ഭാഷയെ നെഞ്ചേറ്റുന്നു.',
        speechTipEn: 'Speak slowly, warmly, and clearly like a keynote graduate!',
        speechTipMl: 'ഒരു ബിരുദദാന പ്രസംഗം പോലെ വ്യക്തമായും അഭിമാനത്തോടെയും പറയുക.',
      ),
      MiniSpeechTopic(
        id: 9052,
        title: 'رِسَالَةُ الِامْتِنَان (Message of Gratitude)',
        emoji: '🙏',
        passageEn:
            'أُقَدِّمُ خَالِصَ الِامْتِنَانِ لِكُلِّ مَنْ سَاعَدَنِي فِي هَذِهِ الرِّحْلَةِ، فَلَوْلَا الدَّعْمُ المُسْتَمِرُّ لَمَا حَقَّقْتُ هَذَا التَّفَوُّقَ.\n'
            '(Uqaddimu khalis al-imtinan likulli man saadani fi hadhihi al-rihlah, falawla al-da\'m al-mustamirr lama haqqaqtu hadha al-tafawwuq.)',
        passageMl:
            'ഈ യാത്രയിൽ എന്നെ സഹായിച്ച എല്ലാവർക്കും ഞാൻ ഹൃദയംഗമമായ നന്ദി അർപ്പിക്കുന്നു; തുടർച്ചയായ പിന്തുണ ഇല്ലായിരുന്നുവെങ്കിൽ എനിക്ക് ഈ മികവ് നേടാൻ കഴിയുമായിരുന്നില്ല.',
        speechTipEn: 'Use genuine warmth on "خَالِصَ الِامْتِنَانِ" (sincere gratitude).',
        speechTipMl: '"ഖാലിസൽ ഇംതിനാൻ" എന്നത് ഹൃദയസ്പർശിയായി പറയുക.',
      ),
      MiniSpeechTopic(
        id: 9053,
        title: 'إِتْقَانٌ وَفَصَاحَة (Mastery & Eloquence)',
        emoji: '👑',
        passageEn:
            'أَصْبَحَتِ العَرَبِيَّةُ جُزْءًا مِنْ حَيَاتِي اليَوْمِيَّةِ؛ أَقْرَأُهَا بِسَلَاسَةٍ وَأَتَحَدَّثُ بِهَا بِفَصَاحَةٍ وَثِقَةٍ.\n'
            '(Asbahat al-arabiyyah juz\'an min hayati al-yawmiyyah; aqrauha bisalasah wa atahaddathu biha bifasahah wa thiqah.)',
        passageMl:
            'അറബി എന്റെ ദൈനംദിന ജീവിതത്തിന്റെ ഭാഗമായി മാറിയിരിക്കുന്നു; ഞാൻ അത് സുഗമമായി വായിക്കുകയും വാക്സാമർത്ഥ്യത്തോടും ആത്മവിശ്വാസത്തോടും കൂടി സംസാരിക്കുകയും ചെയ്യുന്നു.',
        speechTipEn: 'Enjoy the smooth rhythm of بِسَلَاسَةٍ ... بِفَصَاحَةٍ وَثِقَةٍ.',
        speechTipMl: 'ബിസലാസതിൻ, ബിഫസാഹതിൻ എന്നീ വാക്കുകളുടെ താളം ആസ്വദിച്ചു പറയുക.',
      ),
      MiniSpeechTopic(
        id: 9054,
        title: 'آفَاقُ المُسْتَقْبَل (Future Horizons)',
        emoji: '🌅',
        passageEn:
            'مَعَ نِهَايَةِ التِّسْعِينَ يَوْمًا، تَنْفَتِحُ أَمَامِي آفَاقٌ جَدِيدَةٌ فِي الأَعْمَالِ وَالثَّقَافَةِ وَالتَّوَاصُلِ العَالَمِيِّ.\n'
            '(Maa nihayat al-tiseen yawman, tanfatihu amami afaq jadeedah fi al-a\'mal wal-thaqafah wal-tawasul al-alami.)',
        passageMl:
            '90 ദിവസത്തിന്റെ അവസാനത്തോടെ, ബിസിനസ്സിലും സംസ്കാരത്തിലും ആഗോള ആശയവിനിമയത്തിലും എനിക്ക് മുന്നിൽ പുതിയ ചക്രവാളങ്ങൾ തുറക്കുന്നു.',
        speechTipEn: 'Project your voice upward slightly on "آفَاقٌ جَدِيدَةٌ" (new horizons).',
        speechTipMl: '"ആഫാഖുൻ ജദീദ" (പുതിയ ചക്രവാളങ്ങൾ) ആവേശത്തോടെ പറയുക.',
      ),
      MiniSpeechTopic(
        id: 9055,
        title: 'بِدَايَةٌ جَدِيدَة (A New Beginning)',
        emoji: '🚀',
        passageEn:
            'التَّخَرُّجُ لَيْسَ النِّهَايَةَ، بَلْ بِدَايَةٌ جَدِيدَةٌ لِرِحْلَةٍ أَجْمَلَ مَعَ اللُّغَةِ العَرَبِيَّةِ الخَالِدَةِ.\n'
            '(Al-takharruj laysa al-nihayah, bal bidayah jadeedah lirihlah ajmal maa al-lughah al-arabiyyah al-khalidah.)',
        passageMl:
            'ബിരുദദാനം അവസാനമല്ല, മറിച്ച് അനശ്വരമായ അറബി ഭാഷയോടൊപ്പമുള്ള കൂടുതൽ മനോഹരമായ ഒരു യാത്രയുടെ പുതിയ തുടക്കമാണ്.',
        speechTipEn: 'End on a resonant, triumphant note on الخَالِدَةِ (eternal/timeless).',
        speechTipMl: 'അവസാന വാക്ക് ഉറച്ചതും വിജയശ്രീലാളിതവുമായ ശബ്ദത്തിൽ പൂർത്തിയാക്കുക.',
      ),
    ],
    grammarTimelines: [
      VerbTimelineItem(
        id: 9061,
        baseVerb: 'أَتَمَّ • أَتْقَنَ • أَنْجَزَ',
        meaningMl: 'Form IV Mastery Verbs — Completed • Mastered • Accomplished',
        past: 'أَتَمَمْنَا',
        present: 'نُتْقِنُ',
        future: 'سَنُنْجِزُ',
        pastLabel: 'Completed',
        presentLabel: 'Master',
        futureLabel: 'Will Accomplish',
        pastSentence: 'أَتَمَمْنَا التِّسْعِينَ يَوْمًا (Atmamna al-tiseen yawman)',
        presentSentence: 'نُتْقِنُ العَرَبِيَّةَ بِثِقَةٍ (Nutqinu al-arabiyyah)',
        futureSentence: 'سَنُنْجِزُ المَزِيدَ غَدًا (Sanunjizu al-mazeed)',
        rhythmChant: 'أَتَمَمْنَا → نُتْقِنُ → سَنُنْجِزُ',
        grammarTrapMl: 'Form IV verbs take أَـ in past (أَتْقَنَ) and يُـ/نُـ in present (نُتْقِنُ).',
      ),
      VerbTimelineItem(
        id: 9062,
        baseVerb: 'لَيْسَ ... بَلْ ...',
        meaningMl: 'Graduation Rhetoric — Not X, rather Y',
        past: 'لَمْ نَتَوَقَّفْ بَلْ',
        present: 'لَيْسَ النِّهَايَةَ بَلْ',
        future: 'لَنْ نَكْتَفِيَ بَلْ',
        pastLabel: 'Past',
        presentLabel: 'Present',
        futureLabel: 'Future',
        pastSentence: 'لَمْ نَتَوَقَّفْ بَلْ وَاصَلْنَا (Bal wasalna)',
        presentSentence: 'لَيْسَ النِّهَايَةَ بَلْ بِدَايَةٌ جَدِيدَةٌ (Bal bidayah jadeedah)',
        futureSentence: 'لَنْ نَكْتَفِيَ بَلْ سَنُبْدِعُ (Bal sanubdiu)',
        rhythmChant: 'لَيْسَ ... بَلْ ...',
        grammarTrapMl: 'Remember: لَيْسَ puts its predicate (النِّهَايَةَ) in accusative (-a)!',
      ),
      VerbTimelineItem(
        id: 9063,
        baseVerb: 'بِفَخْرٍ • بِفَصَاحَةٍ • بِسِيَادَةٍ',
        meaningMl: 'Sovereign Graduation Adverbs — With pride • Eloquence • Sovereignty',
        past: 'بِشَغَفٍ',
        present: 'بِفَصَاحَةٍ',
        future: 'بِسِيَادَةٍ',
        pastLabel: 'Journey',
        presentLabel: 'Speech',
        futureLabel: 'Mastery',
        pastSentence: 'تَعَلَّمْنَا بِشَغَفٍ (Taallamna bishaghaf)',
        presentSentence: 'نَتَحَدَّثُ بِفَصَاحَةٍ (Natahaddathu bifasahah)',
        futureSentence: 'نَمْضِي بِسِيَادَةٍ (Namdi bisiyadah)',
        rhythmChant: 'بِشَغَفٍ → بِفَصَاحَةٍ → بِسِيَادَةٍ',
        grammarTrapMl: 'Preposition بِـ + indefinite abstract noun (-in) = powerful adverbial style.',
      ),
      VerbTimelineItem(
        id: 9064,
        baseVerb: 'رِحْلَةُ ٩٠ يَوْمًا (Numbers + Mastery Seal)',
        meaningMl: 'Number & Noun Agreement — 90 Days • 14 Steps • Sovereign Seal',
        past: 'يَوْمٌ وَاحِدٌ',
        present: 'أَرْبَعَ عَشْرَةَ خُطْوَةً',
        future: 'تِسْعُونَ يَوْمًا',
        pastLabel: 'Day 1',
        presentLabel: '14 Steps',
        futureLabel: '90 Days',
        pastSentence: 'بَدَأْنَا بِيَوْمٍ وَاحِدٍ (Biyawm wahid)',
        presentSentence: 'أَتْمَمْنَا أَرْبَعَ عَشْرَةَ خُطْوَةً (Arbaa asharata khutwah)',
        futureSentence: 'أَنْهَيْنَا تِسْعِينَ يَوْمًا (Tiseen yawman)',
        rhythmChant: '1 (يَوْمٌ) → 11-99 (يَوْمًا -an)',
        grammarTrapMl: 'Numbers 11–99 (like تِسْعِينَ) take singular accusative (-an): تِسْعِينَ يَوْمًا!',
      ),
    ],
    secretKey: SecretKeyMnemonic(
      day: 90,
      code: 'شَغَف (Passion) + اِسْتِمْرَارِيَّة (Consistency) = سِيَادَة (Sovereign Mastery)',
      topic: 'The Day 90 Sovereign Mastery Seal',
      breakdown:
          'Celebrate completion (أَتَمَمْنَا بِإِتْقَانٍ) → Honor the process (الِاسْتِمْرَارِيَّةُ وَالشَّغَفُ) → Launch forward (التَّخَرُّجُ بِدَايَةٌ جَدِيدَةٌ)',
      exampleEn:
          'أَتَمَمْنَا رِحْلَةَ التِّسْعِينَ يَوْمًا بِفَخْرٍ وَامْتِنَانٍ؛ التَّخَرُّجُ لَيْسَ النِّهَايَةَ بَلْ بِدَايَةٌ جَدِيدَةٌ!',
      tipMl:
          'അഭിനിവേശം (شَغَف) + തുടർച്ച (اِسْتِمْرَارِيَّة) = സമ്പൂർണ്ണ പ്രാവീണ്യം (سِيَادَة) — അഭിനന്ദനങ്ങൾ, നിങ്ങൾ 90 ദിവസം വിജയകരമായി പൂർത്തിയാക്കി!',
      color: Color(0xFFFFD700),
    ),
    secretDrills: [
      (
        q: '1. Which Arabic word means "Graduation"?',
        opts: ['تَخَرُّج (Takharruj)', 'إِتْقَان (Itqan)', 'شَغَف (Shaghaf)', 'آفَاق (Afaq)'],
        ans: 0
      ),
      (
        q: '2. What does "إِتْقَان" (Itqan) mean?',
        opts: ['Mastery / Perfection', 'Beginning', 'Gratitude', 'Horizons'],
        ans: 0
      ),
      (
        q: '3. Which Arabic word means "Consistency / Continuity"?',
        opts: ['اِسْتِمْرَارِيَّة (Istimrariyyah)', 'فَصَاحَة (Fasahah)', 'سِيَادَة (Siyadah)', 'إِنْجَاز (Injaz)'],
        ans: 0
      ),
      (
        q: '4. What does "التَّخَرُّجُ بِدَايَةٌ جَدِيدَةٌ" mean?',
        opts: ['Graduation is a new beginning', 'Graduation is the final end', 'Graduation is postponed', 'Graduation is optional'],
        ans: 0
      ),
      (
        q: '5. Which preposition follows "اِحْتَفَلَ" (to celebrate)?',
        opts: ['بِـ (bi)', 'عَنْ (an)', 'مِنْ (min)', 'إِلَى (ila)'],
        ans: 0
      ),
      (
        q: '6. What does "اِمْتِنَان" (Imtinan) mean?',
        opts: ['Gratitude', 'Pride', 'Eloquence', 'Passion'],
        ans: 0
      ),
      (
        q: '7. After the number 90 (تِسْعِينَ), what form does the noun take?',
        opts: ['Singular accusative (يَوْمًا)', 'Plural genitive (أَيَّامٍ)', 'Dual nominative (يَوْمَانِ)', 'Plural nominative (أَيَّامٌ)'],
        ans: 0
      ),
      (
        q: '8. How do you say "We will never forget this journey"?',
        opts: ['لَنْ نَنْسَى هَذِهِ الرِّحْلَةَ', 'لَمْ نَنْسَى هَذِهِ الرِّحْلَةَ', 'لَيْسَ نَنْسَى هَذِهِ الرِّحْلَةَ', 'مَا سَنَنْسَى هَذِهِ الرِّحْلَةَ'],
        ans: 0
      ),
    ],
    houseAttackQuestions: [
      HouseShieldQuestion(
        id: 'ar90_atk_1',
        question: 'Which phrase means "Graduation is not the end, rather a new beginning"?',
        options: [
          'التَّخَرُّجُ لَيْسَ النِّهَايَةَ بَلْ بِدَايَةٌ جَدِيدَةٌ',
          'التَّخَرُّجُ فِي المَدْرَسَةِ الكَبِيرَةِ',
          'لَمْ نُتِمَّ الرِّحْلَةَ بَعْدُ',
          'السَّفَرُ طَوِيلٌ جِدًّا',
        ],
        correctIndex: 0,
        explanation: 'لَيْسَ ... بَلْ ... means "is not X, rather Y".',
        category: 'phrase',
        trapType: 'phrase_bridge',
        gameFormat: 'chat_reply',
      ),
      HouseShieldQuestion(
        id: 'ar90_atk_2',
        question: 'Choose the correct negation of "اِسْتَسْلَمْنَا أَمَامَ الصُّعُوبَاتِ":',
        options: [
          'لَمْ نَسْتَسْلِمْ أَمَامَ الصُّعُوبَاتِ',
          'لَمْ اِسْتَسْلَمْنَا أَمَامَ الصُّعُوبَاتِ',
          'لَنْ نَسْتَسْلِمْ أَمَامَ الصُّعُوبَاتِ',
          'لَيْسَ نَسْتَسْلِمُ أَمَامَ الصُّعُوبَاتِ',
        ],
        correctIndex: 0,
        explanation: 'Past negation uses لَمْ + present jussive (نَسْتَسْلِمْ).',
        category: 'grammar',
        trapType: 'grammar_sentry',
        gameFormat: 'negative_builder',
      ),
      HouseShieldQuestion(
        id: 'ar90_atk_3',
        question: 'What is the present tense of "أَتْقَنَ" (He mastered)?',
        options: ['يُتْقِنُ (Yutqinu)', 'يَتْقَنُ', 'يَتَأَتْقَنُ', 'مُتْقِنٌ'],
        correctIndex: 0,
        explanation: 'Form IV verb أَتْقَنَ conjugates to يُتْقِنُ.',
        category: 'tense',
        trapType: 'tense_fortress',
        gameFormat: 'verb_timeline',
      ),
      HouseShieldQuestion(
        id: 'ar90_atk_4',
        question: 'What does "آفَاق" (Afaq) mean?',
        options: ['Horizons', 'Achievements', 'Gratitude', 'Eloquence'],
        correctIndex: 0,
        explanation: 'آفَاق is the plural of أُفُق and means horizons.',
        category: 'vocab',
        trapType: 'vocab_gate',
        gameFormat: 'sentence_builder',
      ),
      HouseShieldQuestion(
        id: 'ar90_atk_5',
        question: 'Which noun case follows the number 90 in "تِسْعِينَ يَوْمًا"?',
        options: [
          'Singular accusative (يَوْمًا)',
          'Plural nominative',
          'Singular genitive',
          'Dual accusative',
        ],
        correctIndex: 0,
        explanation: 'Numbers 11–99 always take a singular accusative noun (-an).',
        category: 'grammar',
        trapType: 'grammar_sentry',
        gameFormat: 'chat_reply',
      ),
      HouseShieldQuestion(
        id: 'ar90_atk_6',
        question: 'Which Arabic word means "Eloquence"?',
        options: ['فَصَاحَة (Fasahah)', 'شَغَف (Shaghaf)', 'تَخَرُّج (Takharruj)', 'فَخْر (Fakhr)'],
        correctIndex: 0,
        explanation: 'فَصَاحَة means eloquence.',
        category: 'vocab',
        trapType: 'vocab_gate',
        gameFormat: 'sentence_builder',
      ),
    ],
  );
}
